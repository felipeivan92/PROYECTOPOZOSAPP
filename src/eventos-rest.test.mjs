import { test } from 'node:test';
import assert from 'node:assert/strict';
import { crearApiEventos, ordenarEventos } from './eventos-rest.mjs';

const demo = [
  { id_evento: 7004, prioridad: 'Baja', respaldo_suficiente: true },
  { id_evento: 7002, prioridad: 'Alta', respaldo_suficiente: false },
  { id_evento: 7003, prioridad: 'Media', respaldo_suficiente: true },
  { id_evento: 7001, prioridad: 'Alta', respaldo_suficiente: true }
];
function entorno(rol = 'Analista') {
  const llamadas = [];
  const identificar = async req => {
    if (!req.headers.get('authorization')) return { ok: false, status: 401, mensaje: 'Debes iniciar sesión.' };
    return { ok: true, rol, token: 'sesion-ficticia' };
  };
  const solicitar = async (ruta, opts) => {
    llamadas.push({ ruta, opts });
    const id = opts.parametros.id_evento?.slice(3);
    return { ok: true, datos: id ? demo.filter(e => String(e.id_evento) === id) : demo };
  };
  return { api: crearApiEventos({ identificar, solicitar }), llamadas };
}
const pedir = (api, path = '', token = true, method = 'GET') => api(new Request('http://localhost/api/eventos' + path, {
  method,
  headers: token ? { authorization: 'Bearer sesion-ficticia' } : {}
}));

test('prioridades Alta > Media > Baja sin excluir eventos de respaldo insuficiente', async () => {
  const { api, llamadas } = entorno();
  const r = await pedir(api);
  assert.equal(r.status, 200);
  const { eventos } = await r.json();
  assert.deepEqual(eventos.map(e => e.id_evento), [7001, 7002, 7003, 7004]);
  assert.equal(eventos.find(e => e.id_evento === 7002).respaldo_suficiente, false);
  assert.deepEqual(demo.map(e => e.id_evento), [7004, 7002, 7003, 7001]); // no mutación
  assert.equal(llamadas[0].opts.token, 'sesion-ficticia');
  assert.equal(llamadas[0].ruta, '/rest/v1/evento');
  assert.match(llamadas[0].opts.parametros.select, /fecha_evento/);
  assert.match(llamadas[0].opts.parametros.select, /valor_licor/);
});

test('si no existe Alta conserva los eventos Media y Baja; funciona con un solo evento', () => {
  assert.deepEqual(ordenarEventos(demo.slice(0, 1)).map(e => e.id_evento), [7004]);
  assert.deepEqual(ordenarEventos(demo.filter(e => e.prioridad !== 'Alta')).map(e => e.id_evento), [7003, 7004]);
});

test('solo usuarios autenticados con rol operativo pueden leer', async () => {
  const { api, llamadas } = entorno();
  assert.equal((await pedir(api, '', false)).status, 401);
  assert.equal(llamadas.length, 0);
  assert.equal((await pedir(entorno('Administrador').api)).status, 403);
  assert.equal((await pedir(entorno('Supervisor').api)).status, 200);
});

test('detalle existente, ausente e identificador inválido', async () => {
  const { api } = entorno();
  assert.equal((await (await pedir(api, '?id_evento=7001')).json()).evento.id_evento, 7001);
  assert.equal((await pedir(api, '?id_evento=9999')).status, 404);
  for (const id of ['0', '-1', 'hola', '1.5', '2147483648']) {
    assert.equal((await pedir(api, '?id_evento=' + id)).status, 422);
  }
});

test('sin datos, método no permitido y falla de Supabase', async () => {
  const { api } = entorno();
  assert.equal((await pedir(api, '', true, 'POST')).status, 405);
  const v = crearApiEventos({ identificar: async () => ({ ok: true, token: 'x', rol: 'Analista' }),
    solicitar: async () => ({ ok: true, datos: [] }) });
  assert.deepEqual(await (await pedir(v)).json(), { eventos: [] });
  const f = crearApiEventos({ identificar: async () => ({ ok: true, token: 'x', rol: 'Analista' }),
    solicitar: async () => { throw new Error('Sin conexión'); } });
  assert.equal((await pedir(f)).status, 503);
});
