import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { setImmediate as ciclo } from 'node:timers/promises';

// Regresión H01: la tabla conserva el comentario y los controles por rol y estado.
class Nodo extends EventTarget {
  children = [];
  dataset = {};
  value = '';
  append(...items) { this.children.push(...items); }
  add(item) { this.append(item); }
  replaceChildren(...items) { this.children = items; }
  querySelectorAll() { return []; }
  setAttribute() {}
  removeAttribute() {}
}

const html = readFileSync(new URL('./private/panel.html', import.meta.url), 'utf8');
const comentario = 'x'.repeat(150) + '\n' + 'palabra '.repeat(18) + 'fin';
const base = { id_evento: 7001, fecha_hora: '2026-11-20T09:00:00Z', accion: 'Validar evento',
  resultado: 'Ticket requerido', comentario };

for (const rol of ['Analista', 'Supervisor']) {
  test('H01 ' + rol + ': comentario íntegro y controles según estado', async t => {
    const nodos = new Map([...html.matchAll(/\bid="([^"]+)"/g)].map(m => ['#' + m[1], new Nodo()]));
    const original = globalThis.fetch;
    t.after(() => {
      globalThis.fetch = original;
      delete globalThis.document;
      delete globalThis.Option;
    });
    globalThis.document = { querySelector: s => nodos.get(s), createElement: () => new Nodo() };
    globalThis.Option = class extends Nodo {};
    globalThis.fetch = async url => {
      if (url === '/api/eventos') return Response.json({ eventos: [] });
      if (url === '/api/gestion?resumen=1') return Response.json({ resumen: [] });
      return Response.json({ rol, gestiones: ['Registrada', 'Cerrada', 'Anulada']
        .map(estado => ({ ...base, estado, folio: 'F-' + estado })) });
    };
    await import('./public/app.js?h01=' + rol);
    await ciclo();
    const filas = nodos.get('#filas').children;
    assert.equal(filas.length, 3);
    for (const fila of filas) {
      assert.equal(fila.children[5].textContent, comentario);
      assert.equal(fila.children[5].dataset.label, 'Comentario');
      assert.equal(fila.children[7].hidden, rol !== 'Supervisor');
    }
    assert.deepEqual(filas.map(f => f.children[7].children.map(b => b.textContent)),
      [['Cerrar', 'Anular'], ['Anular'], []]);
  });
}
