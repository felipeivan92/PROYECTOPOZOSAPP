# Protocolo de apoyo para las pruebas de API

Proyecto Aqua Trace — Avance 9

Este protocolo permite agrupar comprobaciones del [plan de pruebas](../../../pruebas.md) con datos ficticios. Fue preparado con apoyo de IA tras revisar `api/gestion.mjs`, `src/gestion-rest.mjs`, `src/gestion.mjs` y `src/public/decisiones.js` en la base `1fbbb47`.

Estado: preparado, sin ejecución sobre el MVP definitivo. Revisar los contratos de la API si Omar modifica la aplicación.

## 1. Antes de ejecutar

- Identificar la versión desplegada, completar la prueba de humo P09-16 y confirmar con el equipo el entorno autorizado.
- Utilizar exclusivamente las cuentas ficticias QA, Analista B y Supervisor autorizadas. No usar las cuentas U01 a U05.
- Abrir la aplicación en el navegador, iniciar sesión con el rol indicado y abrir la consola de desarrollador (F12, Console).
- Ejecutar un bloque a la vez. No compartir cookies, credenciales ni capturas que las incluyan.
- Los bloques de creación, cierre y anulación cambian el estado de registros ficticios. Solo ejecutarlos en el entorno autorizado y sobre los folios nuevos generados por estas pruebas. No modificar registros históricos. No repetir envíos si la respuesta es incierta sin consultar primero su folio.

## 2. Funciones auxiliares

Ejecutar después de iniciar sesión. Si se recarga o cambia de cuenta, volver a ejecutar este bloque. Las respuestas se resumen sin imprimir identificadores de usuario ni credenciales.

```javascript
window.qaA9 = {
  async pedir(metodo = 'GET', datos, consulta = '') {
    const opciones = { method: metodo, credentials: 'same-origin', cache: 'no-store' };
    if (datos !== undefined) {
      opciones.headers = { 'Content-Type': 'application/json' };
      opciones.body = JSON.stringify(datos);
    }
    const r = await fetch('/api/gestion' + consulta, opciones);
    const b = await r.json();
    return { status: r.status, cuerpo: b };
  },
  async rol(esperado) {
    const r = await this.pedir();
    if (r.status !== 200 || r.cuerpo.rol !== esperado) {
      throw new Error('La sesión no corresponde al rol requerido: ' + esperado);
    }
  },
  datos(evento, comentario) {
    return { folio: crypto.randomUUID(), id_evento: evento,
      accion: 'Validar evento', resultado: 'Ticket requerido', comentario };
  },
  consulta(folio) {
    return '?folio=' + encodeURIComponent(folio);
  },
  mostrar(caso, esperado, respuesta, extra = {}) {
    console.table([{ caso, esperado, obtenido: respuesta.status,
      mensaje: respuesta.cuerpo.mensaje || '', ...extra }]);
  }
};
```

La comparación del código HTTP no basta por sí sola. Registrar además el comportamiento observado, el contenido esperado y la persistencia cuando corresponda.

## 3. Analista QA: rechazos P09-08 y P09-11

P09-08: evento 7002 sin respaldo suficiente, HTTP 409. P09-11: comentario vacío, HTTP 422. En ambos casos se espera ausencia del folio en la consulta posterior (HTTP 404). El formulario vacío también se verifica en la interfaz.

```javascript
await qaA9.rol('Analista');
for (const t of [
  { caso: 'P09-08', esperado: 409, datos: qaA9.datos(7002, 'Prueba ficticia A9 P09-08') },
  { caso: 'P09-11', esperado: 422, datos: qaA9.datos(7001, '') }
]) {
  console.log('Folio de prueba:', t.datos.folio);
  const r = await qaA9.pedir('POST', t.datos);
  qaA9.mostrar(t.caso, t.esperado, r);
  const q = await qaA9.pedir('GET', undefined, qaA9.consulta(t.datos.folio));
  qaA9.mostrar(t.caso + ' consulta', 404, q);
  if (r.status !== t.esperado || q.status !== 404) {
    throw new Error('Resultado inesperado. Detener y conservar evidencia.');
  }
}
```

Guardar los folios para la comprobación independiente de ausencia en Supabase. Si una solicitud inválida genera un registro, tratarla como falla y detener el bloque.

## 4. Analista QA: límite de 300 caracteres (P09-12)

Este bloque crea una gestión ficticia nueva. Ejecutar una sola vez en el entorno autorizado. La prueba P09-10 de flujo completo debe realizarse además desde la interfaz.

```javascript
await qaA9.rol('Analista');
const prefijoA9 = 'Prueba ficticia A9 P09-12: ';
const comentarioA9 = prefijoA9.padEnd(300, 'x');
const registroA9 = qaA9.datos(7001, comentarioA9);
console.log('Conservar folio:', registroA9.folio);
const creadoA9 = await qaA9.pedir('POST', registroA9);
qaA9.mostrar('P09-12', 201, creadoA9);
if (creadoA9.status !== 201) throw new Error('Revisar el folio antes de reintentar.');
const detalleA9 = await qaA9.pedir('GET', undefined, qaA9.consulta(registroA9.folio));
qaA9.mostrar('P09-12 consulta', 200, detalleA9, {
  caracteres: Array.from(detalleA9.cuerpo.gestion?.comentario || '').length,
  textoIntegro: detalleA9.cuerpo.gestion?.comentario === comentarioA9,
  estado: detalleA9.cuerpo.gestion?.estado || ''
});
```

Se espera HTTP 201, consulta 200, 300 caracteres, texto íntegro y estado Registrada. Conservar el folio de esta gestión ficticia para las siguientes comprobaciones. No usar el folio histórico del Avance 8.

## 5. Consulta por rol: P09-14 y P09-23

Consultar el folio nuevo primero desde el Analista propietario, después desde el otro Analista autorizado y finalmente desde el Supervisor. Cerrar sesión entre cuentas y volver a ejecutar las funciones auxiliares. Sustituir el texto `PEGAR_FOLIO_QA` por el folio generado en el bloque anterior.

```javascript
// Cambiar ambos valores según la sesión que se está comprobando.
await qaA9.rol('Analista');
const consultaA9 = await qaA9.pedir('GET', undefined, qaA9.consulta('PEGAR_FOLIO_QA'));
qaA9.mostrar('P09-23 / propietario', 200, consultaA9);
```

| Sesión | Código esperado |
| --- | ---: |
| Analista propietario | 200 |
| Otro Analista (P09-14 y P09-23) | 404, sin datos de la gestión |
| Supervisor | 200 |

Para cada sesión ajustar el rol, la etiqueta y el código esperado del ejemplo. Verificar que la respuesta rechazada no contiene la gestión.

## 6. Supervisor: P09-24

Con sesión Supervisor, probar una creación prohibida. Se espera HTTP 403. Guardar el folio y verificar que no existe (HTTP 404); la comprobación SQL posterior puede respaldar la ausencia del registro.

```javascript
await qaA9.rol('Supervisor');
const prohibidoA9 = qaA9.datos(7001, 'Prueba ficticia A9 P09-24');
console.log('Folio de prueba:', prohibidoA9.folio);
const rechazoA9 = await qaA9.pedir('POST', prohibidoA9);
qaA9.mostrar('P09-24', 403, rechazoA9);
const noCreadoA9 = await qaA9.pedir('GET', undefined, qaA9.consulta(prohibidoA9.folio));
qaA9.mostrar('P09-24 consulta', 404, noCreadoA9);
```

Si se obtiene un resultado inesperado, conservar la evidencia y no continuar con operaciones de actualización hasta revisarlo.

## 7. Supervisor: cierre y anulación (P09-13 y P09-15)

Usar únicamente la gestión nueva de P09-12. Antes del cierre, comprobar que el folio coincide, que el evento es 7001, que el comentario comienza por `Prueba ficticia A9 P09-12:` y que está Registrada.

Realizar el cierre desde la interfaz y verificar el folio, evento, acción, resultado, comentario y respaldo asociado. El estado esperado es Cerrada. Luego anular esa misma gestión ficticia con motivo `Fin de prueba ficticia Avance 9`. Confirmar que el estado sea Anulada.

Para comprobar que no puede reabrirse, ejecutar el siguiente bloque únicamente después de la anulación comprobada:

```javascript
await qaA9.rol('Supervisor');
const folioAnuladoA9 = 'PEGAR_FOLIO_QA';
const antesA9 = await qaA9.pedir('GET', undefined, qaA9.consulta(folioAnuladoA9));
const gA9 = antesA9.cuerpo.gestion;
if (antesA9.status !== 200 || gA9?.estado !== 'Anulada' || gA9.id_evento !== 7001 ||
    !gA9.comentario?.startsWith('Prueba ficticia A9 P09-12:')) {
  throw new Error('No corresponde a la gestión ficticia anulada. Detener.');
}
const transicionA9 = await qaA9.pedir('PATCH', { folio: folioAnuladoA9, estado: 'Cerrada' });
qaA9.mostrar('P09-15', 409, transicionA9);
const despuesA9 = await qaA9.pedir('GET', undefined, qaA9.consulta(folioAnuladoA9));
qaA9.mostrar('P09-15 consulta', 200, despuesA9, {
  estado: despuesA9.cuerpo.gestion?.estado || '',
  registroSinCambios: JSON.stringify(gA9) === JSON.stringify(despuesA9.cuerpo.gestion)
});
```

Se espera HTTP 409 y que la consulta posterior muestre el mismo registro Anulada, sin cambios. Si difiere, conservar evidencia y revisar. No eliminar registros de la base.

## 8. Sin sesión: P09-20 y P09-22

Cerrar sesión. Comprobar manualmente que el panel privado redirige al inicio de sesión. En la consola, desde el mismo sitio, ejecutar:

```javascript
const anonA9 = await fetch('/api/gestion', { cache: 'no-store' });
const cuerpoAnonA9 = await anonA9.json();
console.table([{ caso: 'P09-20 / P09-22', esperado: 401,
  obtenido: anonA9.status, mensaje: cuerpoAnonA9.mensaje || '',
  contieneGestiones: 'gestiones' in cuerpoAnonA9 || 'gestion' in cuerpoAnonA9 }]);
```

Se espera HTTP 401, sin contenido de gestiones. Registrar también el comportamiento visual del panel.

## 9. Cierre de ejecución

Registrar fecha, versión, entorno, ejecutor efectivo, código esperado, código obtenido, resultado observable y evidencia. La ausencia de un folio en la API no equivale por sí sola a demostrar su ausencia en la base; contrastar los folios de solicitudes rechazadas mediante una consulta SQL de solo lectura. No publicar identificadores personales ni secretos.

Los casos visuales, escenarios no disponibles, prueba de humo, procedimiento complementario de terreno y revisión de secretos requieren comprobaciones adicionales. Este protocolo no cubre por sí solo los 25 casos del plan ni acredita resultados aprobados.
