import { test } from 'node:test';
import assert from 'node:assert/strict';
import { ordenarPorPrioridad, textoDato, textoMedicion, fechaEvento } from './public/eventos-ui.js';

test('priorización visible ordena sin ocultar eventos ni modificar la fuente', () => {
  const entrada = [
    { id_evento: 7, prioridad: 'Baja' }, { id_evento: 2, prioridad: 'Alta' },
    { id_evento: 4, prioridad: 'Media' }, { id_evento: 1, prioridad: 'Alta' }
  ];
  assert.deepEqual(ordenarPorPrioridad(entrada).map(f => f.id_evento), [1, 2, 4, 7]);
  assert.deepEqual(entrada.map(f => f.id_evento), [7, 2, 4, 1]);
  assert.deepEqual(ordenarPorPrioridad(entrada.slice(0, 1)).map(f => f.id_evento), [7]);
  assert.deepEqual(ordenarPorPrioridad(entrada.filter(f => f.prioridad !== 'Alta')).map(f => f.id_evento), [4, 7]);
});

test('antecedentes faltantes se muestran como no disponibles, no como cero', () => {
  assert.equal(textoDato(null), 'Antecedente no disponible');
  assert.equal(textoMedicion(null, 'L/s'), 'Antecedente no disponible');
  assert.equal(textoMedicion(0, 'L/s'), '0 L/s');
  assert.match(textoMedicion(0.6, 'L/s'), /0,6 L\/s/);
  assert.equal(fechaEvento(null), 'Antecedente no disponible');
});

test('trazabilidad muestra solo el evento seleccionado y limpia datos si falla la consulta', async t => {
  const { mostrarTrazabilidad } = await import('./public/eventos-ui.js');
  const filas = [];
  const lista = { replaceChildren: () => filas.splice(0), append: item => filas.push(item.textContent) };
  const aviso = {};
  globalThis.document = {
    querySelector: id => id === '#trazabilidad-lista' ? lista : aviso,
    createElement: () => ({})
  };
  t.after(() => { delete globalThis.document; });
  const registros = [{ id_evento: 1, folio: 'A', estado: 'Cerrada', accion: 'Validar evento', resultado: 'OK' },
    { id_evento: 2, folio: 'B' }];
  mostrarTrazabilidad(registros, '1');
  assert.deepEqual(filas, ['Folio A · Cerrada · Validar evento / OK']);
  mostrarTrazabilidad(registros, '1', false);
  assert.equal(filas.length, 0);
});
