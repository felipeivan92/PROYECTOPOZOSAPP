// Avance 9 · consulta de eventos sin alterar la autorización del Avance 8.
// Dependencias inyectadas para pruebas sin red.
const COLUMNAS = [
  'id_evento', 'codigo_pozo', 'codigo_obra', 'fecha_evento',
  'tipo_anomalia', 'valor_medido', 'limite', 'valor_dga',
  'valor_licor', 'unidad_medida', 'prioridad', 'evidencia',
  'respaldo_suficiente'
].join(',');
const ORDEN = { Alta: 0, Media: 1, Baja: 2 };
const ID_MAX = 2147483647;

const respuesta = (datos, status, headers = {}) => Response.json(datos, {
  status,
  headers: { 'Cache-Control': 'no-store', ...headers }
});

export function ordenarEventos(filas) {
  return [...filas].sort((a, b) =>
    (ORDEN[a.prioridad] ?? 3) - (ORDEN[b.prioridad] ?? 3) ||
    Number(a.id_evento) - Number(b.id_evento));
}

export function crearApiEventos({ solicitar, identificar }) {
  return async function eventos(request) {
    if (request.method !== 'GET') {
      return respuesta({ mensaje: 'Método no permitido.' }, 405, { Allow: 'GET' });
    }
    let sesion;
    try {
      sesion = await identificar(request);
    } catch {
      return respuesta({ mensaje: 'No fue posible verificar la sesión.' }, 503);
    }
    if (!sesion?.ok) {
      return respuesta({ mensaje: sesion?.mensaje ?? 'Debes iniciar sesión.' }, sesion?.status ?? 401);
    }
    if (!['Analista', 'Supervisor'].includes(sesion.rol)) {
      return respuesta({ mensaje: 'No tienes permisos para esta operación.' }, 403);
    }
    const url = new URL(request.url);
    const parametroId = url.searchParams.get('id_evento');
    let id;
    if (parametroId !== null) {
      if (!/^[1-9][0-9]*$/.test(parametroId) || Number(parametroId) > ID_MAX) {
        return respuesta({ mensaje: 'El identificador del evento no es válido.' }, 422);
      }
      id = Number(parametroId);
    }
    const parametros = { select: COLUMNAS, limit: id ? '1' : '200' };
    if (id) parametros.id_evento = 'eq.' + id;
    let consulta;
    try {
      consulta = await solicitar('/rest/v1/evento', { token: sesion.token, parametros });
    } catch {
      return respuesta({ mensaje: 'No pudimos cargar los eventos. Intenta nuevamente.' }, 503);
    }
    if (!consulta?.ok) {
      if (consulta?.status === 401) return respuesta({ mensaje: 'Tu sesión no es válida o ha expirado.' }, 401);
      if (consulta?.status === 403) return respuesta({ mensaje: 'No tienes permisos para esta operación.' }, 403);
      return respuesta({ mensaje: 'No pudimos cargar los eventos. Intenta nuevamente.' }, 503);
    }
    if (!Array.isArray(consulta.datos)) {
      return respuesta({ mensaje: 'La respuesta de eventos no tiene el formato esperado.' }, 503);
    }
    const eventos = ordenarEventos(consulta.datos);
    if (id) {
      if (!eventos.length) return respuesta({ mensaje: 'No se encontró el evento.' }, 404);
      return respuesta({ evento: eventos[0] }, 200);
    }
    return respuesta({ eventos }, 200);
  };
}
