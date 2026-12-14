import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { setImmediate as ciclo } from 'node:timers/promises';

// Ejecuta la aplicación real con los identificadores del HTML y respuestas en memoria.
class Nodo extends EventTarget {
  children = [];
  dataset = {};
  value = '';
  append(...items) { this.children.push(...items); }
  add(item) { this.append(item); }
  replaceChildren(...items) { this.children = items; }
  querySelectorAll(selector) {
    return this.children.flatMap(n => [
      ...(selector === '[data-evento]' && n.dataset.evento ? [n] : []),
      ...n.querySelectorAll(selector)
    ]);
  }
  setAttribute() {}
  removeAttribute() {}
  reset() {}
  scrollIntoView() {}
}

const html = readFileSync(new URL('./private/panel.html', import.meta.url), 'utf8');
const completo = {
  id_evento: 7001, codigo_pozo: 'DEMO-01', prioridad: 'Alta',
  codigo_obra: 'OBRA-DEMO-01', tipo_anomalia: 'Sobreflujo de caudal',
  fecha_evento: '2026-11-20T09:00:00Z', evidencia: 'Lecturas de prueba',
  valor_medido: 0.72, limite: 0.6, unidad_medida: 'L/s',
  valor_dga: 0.72, valor_licor: 0.73, respaldo_suficiente: true
};
const parcial = { ...completo, id_evento: 7005, prioridad: 'Media',
  valor_dga: null, respaldo_suficiente: false };

for (const rol of ['Analista', 'Supervisor']) {
  test(rol + ': prioridad, evidencia, permisos y folio al cargar gestiones primero', async t => {
    const nodos = new Map([...html.matchAll(/\bid="([^"]+)"/g)].map(m => ['#' + m[1], new Nodo()]));
    const $ = id => nodos.get(id);
    const carga = Promise.withResolvers();
    const original = globalThis.fetch;
    t.after(() => {
      globalThis.fetch = original;
      delete globalThis.document;
      delete globalThis.Option;
    });
    globalThis.document = { querySelector: $, createElement: () => new Nodo() };
    globalThis.Option = class extends Nodo {
      constructor(text, value) { super(); this.textContent = text; this.value = value; }
    };
    globalThis.fetch = async url => {
      if (url === '/api/eventos') return carga.promise;
      if (url === '/api/gestion?resumen=1') return Response.json({ resumen: [] });
      assert.equal(url, '/api/gestion');
      return Response.json({ rol, gestiones: [{ folio: 'F-7001', id_evento: 7001,
        fecha_hora: completo.fecha_evento, estado: 'Cerrada', accion: 'Validar evento', resultado: 'OK' }] });
    };
    await import('./public/app.js?perfil=' + rol);
    await ciclo();
    const [enlace] = $('#filas').querySelectorAll('[data-evento]');
    assert.equal(enlace.disabled, true);
    assert.equal($('#campos').disabled, true);
    assert.equal($('#aviso-respaldo').hidden, true);
    carga.resolve(Response.json({ eventos: [parcial, completo] }));
    await ciclo();
    assert.equal(enlace.disabled, false);
    assert.equal($('#evento').value, '7001');
    assert.equal($('#valor-dga').textContent, '0,72 L/s');
    assert.equal($('#valor-licor').textContent, '0,73 L/s');
    assert.equal($('#campos').disabled, rol !== 'Analista');
    assert.equal($('#aviso-respaldo').hidden, true);
    $('#filtro-prioridad').value = 'Media';
    $('#filtro-prioridad').onchange();
    const filas = $('#filas-eventos').children;
    assert.equal(filas.length, 1);
    filas[0].children.at(-1).children[0].dispatchEvent(new Event('click'));
    assert.equal($('#evento').value, '7005');
    assert.equal($('#valor-dga').textContent, 'Antecedente no disponible');
    assert.equal($('#estado').textContent, 'Pendiente');
    assert.equal($('#campos').disabled, true);
    assert.equal($('#aviso-respaldo').hidden, false);
    assert.match($('#mensaje').textContent,
      rol === 'Analista'
        ? /Se requieren antecedentes adicionales/
        : /Registrar una gestión corresponde al Analista/);
    assert.equal($('#trazabilidad-lista').children.length, 0);
    enlace.dispatchEvent(new Event('click'));
    assert.equal($('#codigo-obra').textContent, completo.codigo_obra);
    assert.equal($('#evidencia').textContent, completo.evidencia);
    assert.match($('#trazabilidad-lista').children[0].textContent, /F-7001 · Cerrada/);
    assert.equal($('#campos').disabled, rol !== 'Analista');
    assert.equal($('#aviso-respaldo').hidden, true);
  });
}
