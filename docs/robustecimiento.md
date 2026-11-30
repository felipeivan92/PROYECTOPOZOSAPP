
# Robustecimiento funcional · Aqua Trace

**Equipo:** 7  
**Avance:** 8, Parte A  
**Responsable del desarrollo:** Omar Carvajal  
**Responsable del área de pruebas funcionales:** Edgar Romero  
**Rama de desarrollo:** avance8/robustecimiento  
**Última actualización:** 29 de noviembre de 2026  

**Estado del documento:** Desarrollo funcional implementado e integrado con la capa de seguridad. Se realizaron pruebas automatizadas y verificaciones sobre la aplicación desplegada en Vercel, conectada a Supabase.

## 1. Alcance

El robustecimiento se aplica al objeto GESTION, correspondiente al registro de decisiones sobre eventos de monitoreo de pozos.

No se amplía el alcance a otras partes de la plataforma.

La autenticación, autorización y las políticas RLS se encuentran documentadas en [Permisos](permisos.md).

La administración de usuarios queda fuera del alcance de este avance.

Se mantienen los dos eventos ficticios:

- Evento 7001: DEMO-01, sobreflujo de caudal, con respaldo suficiente.
- Evento 7002: DEMO-02, dato faltante, con respaldo insuficiente.

El evento 7002 no permite registrar una gestión mientras no existan antecedentes suficientes.

## 2. Operaciones CRUD sobre GESTION

| Operación | Ruta | Descripción | Rol autorizado | Estado |
| --- | --- | --- | --- | --- |
| Crear | `POST /api/gestion` | Registra una gestión con estado Registrada y genera un folio UUID v4. | Analista | Implementada y verificada en Vercel. |
| Consultar | `GET /api/gestion` y `GET /api/gestion?folio=` | Permite consultar gestiones, aplicar filtros por estado y buscar por folio. El listado muestra hasta 100 registros, ordenados desde el más reciente, e informa el rol del usuario. | Analista: propias. Supervisor: todas. | Implementada y verificada mediante consultas reales. |
| Resumen operativo | `GET /api/gestion?resumen=1` | Entrega cantidades por evento, acción, resultado y estado mediante la función `resumen_gestiones`. No incluye folios, usuarios ni comentarios. | Analista y Supervisor | Implementado y verificado en Supabase y Vercel. |
| Actualizar | `PATCH /api/gestion` | Permite cambiar una gestión de Registrada a Cerrada sin modificar la decisión original. | Supervisor | Implementada y verificada durante la integración. |
| Anular | `PATCH /api/gestion` | Realiza una baja lógica, conservando el registro y el motivo de anulación. | Supervisor | Implementada y verificada durante la integración. |
| Eliminar | `DELETE /api/gestion` | Operación no permitida. Responde HTTP 405. | Ninguno | Rechazo implementado y verificado mediante pruebas automatizadas. |

La identidad y el rol del usuario se obtienen de la sesión autenticada mediante `identificar`, definido en `src/autorizacion.mjs`.

Las operaciones POST y PATCH requieren que el origen de la solicitud corresponda al sitio de la aplicación mediante `origenPermitido`.

La base de datos asigna el identificador del usuario, la fecha de creación, el estado inicial y los campos de auditoría. Estos datos no son asignados desde el formulario.

## 3. Tabla de validaciones

Las validaciones se aplican tanto en el formulario como en el servidor, utilizando los mensajes definidos en `src/gestion.mjs`, `src/gestion-rest.mjs` y `src/public/app.js`.

| Campo | Obligatorio | Tipo | Largo o rango | Mensaje de validación |
| --- | --- | --- | --- | --- |
| id_evento | Sí | Entero | Entre 1 y 2147483647. Debe existir en la tabla evento. | El evento o el folio de la solicitud no es válido. / No se encontró el evento. |
| respaldo_suficiente | Sí | Booleano | Debe ser verdadero. | Se requieren antecedentes adicionales para continuar. |
| folio | Sí | UUID v4 | 36 caracteres, formato UUID v4. | El evento o el folio de la solicitud no es válido. / El folio de la solicitud no es válido. |
| accion | Sí | Lista cerrada | Validar evento, Descartar evento o Registrar observación. | Selecciona una acción y un resultado compatibles. |
| resultado | Sí | Lista cerrada | Debe ser compatible con la acción seleccionada. | Selecciona una acción y un resultado compatibles. |
| comentario | Sí | Texto | Mínimo 1 carácter después de quitar espacios. | Escribe por qué tomaste esta decisión. |
| comentario | Sí | Texto | Máximo 300 caracteres Unicode. No admite caracteres nulos. | Usa un comentario válido de hasta 300 caracteres. |
| id_usuario | Sí | UUID | Asignado por la base de datos según la sesión. La API descarta el valor recibido desde el cliente. | Debes iniciar sesión. |
| estado | Sí, al actualizar | Lista cerrada | Registrada, Cerrada o Anulada. | La transición de estado no está permitida. |
| motivo_anulacion | Sí, al anular | Texto | Mínimo 1 carácter después de quitar espacios. | Escribe el motivo de la anulación. |
| motivo_anulacion | Sí, al anular | Texto | Máximo 300 caracteres Unicode. No admite caracteres nulos. | Usa un motivo válido de hasta 300 caracteres. |

### Compatibilidad entre acciones y resultados

| Acción | Resultado permitido |
| --- | --- |
| Validar evento | Ticket requerido |
| Validar evento | Sin ticket |
| Descartar evento | Evento descartado |
| Registrar observación | Sin ticket |

### Mensajes generales de la API

| Situación | Código HTTP | Mensaje |
| --- | --- | --- |
| Método no permitido | 405 | Método no permitido. |
| Intento de eliminación | 405 | No se permite eliminar gestiones. Usa la anulación. |
| Formato distinto de JSON | 415 | El formato debe ser JSON. |
| Solicitud ilegible | 400 | No se pudo leer la solicitud. |
| Origen no autorizado | 403 | Origen de solicitud no autorizado. |
| Operación no permitida para el rol | 403 | No tienes permisos para esta operación. |
| Registro inexistente o ajeno al Analista | 404 | No se encontró la gestión. |
| Folio inválido | 422 | El folio de la solicitud no es válido. |
| Estado de filtro inválido | 422 | El estado indicado no es válido. |
| Cambio simultáneo de estado | 409 | La gestión cambió mientras se procesaba. Actualiza la pantalla e intenta nuevamente. |
| Falla al guardar | 503 | No pudimos confirmar el guardado. Tus datos siguen en el formulario. Intenta nuevamente. |
| Falla al consultar | 503 | No pudimos cargar las gestiones. Intenta nuevamente. |
| Falla al actualizar | 503 | No pudimos confirmar el cambio. Intenta nuevamente. |
| Falla al consultar el resumen | 503 | No pudimos cargar el resumen. Intenta nuevamente. |
| Sesión ausente o inválida | 401 | Debes iniciar sesión. / Tu sesión no es válida o ha expirado. |

Si un folio existente se utiliza con datos diferentes a los originales, la aplicación responde:

"Ese folio corresponde a otra solicitud."

Ante una pérdida de conexión también puede existir un error de red sin respuesta HTTP del servidor. La interfaz informa al usuario y conserva los datos cuando no puede confirmar el guardado.

## 4. Transiciones de estado

| Estado inicial | Estado final | Rol autorizado | Condición |
| --- | --- | --- | --- |
| Sin registro | Registrada | Analista | Evento con respaldo suficiente. |
| Registrada | Cerrada | Supervisor | Sin condición adicional. |
| Registrada | Anulada | Supervisor | Motivo obligatorio. |
| Cerrada | Anulada | Supervisor | Motivo obligatorio. |

El estado Anulada es definitivo y no permite nuevas modificaciones.

La anulación corresponde a una baja lógica. El registro no se elimina físicamente y conserva los datos originales.

Durante la integración se comprobó el registro de una gestión como Analista y su posterior cierre y anulación como Supervisor.

## 5. Validaciones en tres capas

| Capa | Controles implementados |
| --- | --- |
| Formulario | Campos obligatorios, combinación de acciones y resultados, contador de caracteres, validación de comentarios y motivos, bloqueo del botón durante el guardado. |
| Servidor | Método HTTP, formato JSON, origen, folio, evento, comentario, respaldo suficiente, permisos por rol, transiciones de estado, motivo de anulación e idempotencia. |
| Base de datos | Restricciones de integridad, políticas RLS, permisos por columna, asignación de identidad y auditoría de modificaciones. |

El contador considera caracteres Unicode, de acuerdo con el criterio de longitud utilizado por PostgreSQL. Los campos de texto tienen un límite de 600 unidades UTF-16 para permitir el ingreso y la validación de caracteres Unicode.

Las restricciones y políticas de la base de datos se encuentran versionadas en:

- [Esquema inicial](../db/001_esquema_inicial.sql)
- [Seguridad y validaciones](../db/002_seguridad_y_validaciones.sql)

Durante las pruebas realizadas en Vercel se comprobó que las validaciones de comentario obligatorio y longitud máxima también se aplican al enviar solicitudes directamente a la API.

El control de duplicados utiliza el folio de la solicitud, verificando la coincidencia de los datos y la pertenencia del registro. Esto permite reconocer reintentos de una misma operación.

## 6. Estados de interfaz

| Estado | Cuándo aparece | Comportamiento | Verificación |
| --- | --- | --- | --- |
| Carga | Durante el guardado, actualización o consulta. | Se informa el procesamiento y se bloquean temporalmente los controles correspondientes. | Verificado mediante navegador automatizado. Durante las pruebas reales se observó el bloqueo del botón de guardado. |
| Vacío | Cuando no existen gestiones o el filtro no devuelve resultados. | Se informa que no hay registros disponibles. | Verificado mediante navegador automatizado y durante la integración real. |
| Error | Datos inválidos, problemas de conexión o errores del servidor. | Se muestra un mensaje comprensible y se conservan los datos cuando corresponde. | Verificado mediante pruebas automatizadas y pruebas reales. |
| Éxito | Cuando una operación termina correctamente. | Se confirma el registro, cierre o anulación de la gestión. | Verificado mediante pruebas automatizadas y durante la integración real. |

Los mensajes utilizados incluyen:

- Cargando gestiones…
- Guardando gestión…
- Guardando cambio…
- Aún no hay gestiones registradas.
- No hay gestiones en estado X.
- Gestión actualizada.
- Gestión anulada.

Si la sesión vence durante la carga del listado, el panel redirige al inicio de sesión. Si vence durante el guardado, se informa el error y se conservan los datos ingresados.

Los colores de los mensajes se mantienen:

- Error: #A1202E.
- Éxito: #15603E.

Los textos provenientes de los registros se insertan mediante `textContent`, evitando interpretarlos como HTML.

## 7. Pruebas de robustez

Se utilizaron tres niveles de verificación:

- Pruebas automatizadas del servidor contra un Supabase simulado.
- Pruebas de interfaz mediante un navegador automatizado y un servidor local simulado.
- Pruebas sobre la aplicación desplegada en Vercel y conectada a Supabase.

### 7.1. Resultados de las pruebas obligatorias

| N.º | Prueba | Intento | Resultado esperado | Verificación automática | Resultado observado en Vercel |
| --- | --- | --- | --- | --- | --- |
| 1 | Campo obligatorio vacío | Guardar una gestión sin comentario desde el formulario y la API. | Rechazo del dato inválido. | Aprobada. Respuesta 422 y ausencia de registros inválidos en la prueba simulada. | El formulario solicitó justificar la decisión. La API respondió 422. |
| 2 | Doble clic en el botón de envío | Presionar dos veces Guardar gestión y repetir una solicitud con el mismo folio. | Registrar una sola gestión por solicitud. | Aprobada. El doble clic y el reintento no generaron duplicados. | Se bloqueó el botón durante el procesamiento. La API respondió 201 en el primer envío y 200 en el segundo, utilizando el mismo folio. |
| 3 | Texto de longitud excesiva | Ingresar un comentario de 301 caracteres desde el formulario y la API. | Rechazar el comentario superior al límite permitido. | Aprobada. Respuesta 422 y ausencia de registros inválidos en la prueba simulada. También se verificó el conteo de 300 emojis. | El contador mostró 301/300 y se rechazó el guardado. La API respondió 422. |
| 4 | Interrupción de conexión | Simular problemas de conexión durante las operaciones de registro y consulta. | Conservar los datos y permitir reintentar el guardado sin duplicados. | Aprobada mediante una falla simulada del servidor local. Se conservaron los datos y se registró una sola gestión al reintentar. | Se comprobó la conservación de datos al intentar guardar sin conexión y la recuperación del listado. La interrupción de una solicitud de guardado en curso no fue concluyente. |
| 5 | Dirección de registro inexistente | Consultar un folio inexistente y otro con formato incorrecto. | Respuestas claras sin información interna. | Aprobada. Respuestas 404 y 422. | Se obtuvieron las respuestas 404 y 422 con los mensajes correspondientes. |

### 7.2. Evidencias de las pruebas funcionales

| Prueba | Evidencias |
| --- | --- |
| PF-01 | [Formulario](evidencias/avance8/robustecimiento/EF_01_campo_obligatorio_vacio.png) y [servidor](evidencias/avance8/robustecimiento/EF_01B_validacion_servidor.png). |
| PF-02 | [Doble envío](evidencias/avance8/robustecimiento/EF_02_control_duplicados.png), [respuestas de la API](evidencias/avance8/robustecimiento/EF_02B_control_duplicados_servidor.png) y [verificación del registro](evidencias/avance8/robustecimiento/EF_02C_verificacion_registro_unico.png). |
| PF-03 | [Formulario](evidencias/avance8/robustecimiento/EF_03_longitud_excesiva.png) y [servidor](evidencias/avance8/robustecimiento/EF_03B_validacion_longitud_servidor.png). |
| PF-04 | [Error de conexión](evidencias/avance8/robustecimiento/EF_04A_error_conexion.png), [recuperación](evidencias/avance8/robustecimiento/EF_04B_recuperacion_conexion.png) y [error de carga](evidencias/avance8/robustecimiento/EF_04C_error_carga_listado.png). |
| PF-05 | [Registro inexistente](evidencias/avance8/robustecimiento/EF_05_registro_inexistente.png) y [respuestas del servidor](evidencias/avance8/robustecimiento/EF_05B_validacion_consulta_servidor.png). |

El detalle de los procedimientos y resultados se encuentra en:

[Pruebas funcionales](pruebas-funcionales.md)

[Índice de evidencias](evidencias/avance8/robustecimiento/README.md)

### 7.3. Pruebas automatizadas

El 28 de noviembre de 2026 se ejecutaron 54 pruebas automatizadas sobre un clon limpio del commit `a16cf94`, utilizando Node.js 22.

Estas pruebas incluyen:

- 24 pruebas de autenticación y autorización.
- 28 pruebas de gestión.
- 2 pruebas de integración de la API de gestión.

Las 54 pruebas finalizaron correctamente. El flujo de GitHub Actions también se ejecutó con Node.js 24.

Posteriormente, el PR #24 incorporó dos pruebas adicionales de acceso autorizado al panel, alcanzando un total de 56 pruebas automatizadas aprobadas en el desarrollo integrado.

Entre las comprobaciones se incluyen las transiciones de estado, los permisos por rol, la anulación sin eliminación física, el motivo obligatorio, las modificaciones simultáneas, el conteo Unicode, el rango del identificador de evento y el resumen operativo.

También se verificó que una gestión ajena no pueda ser devuelta como resultado de un reintento y que la API rechace solicitudes sin sesión.

Durante el desarrollo existió una ejecución fallida en el commit intermedio `41a9040`, debido a que la API incorporó el rol antes de actualizarse la prueba correspondiente. El siguiente commit corrigió esa situación.

### 7.4. Pruebas automatizadas de interfaz

Durante el desarrollo se ejecutaron 58 comprobaciones mediante un navegador automatizado, obteniendo resultados satisfactorios.

Se verificaron los estados de carga, vacío, error y éxito; las diferencias de interfaz entre Analista y Supervisor; el cierre de gestiones; la anulación con motivo obligatorio; la conservación de datos ante errores de conexión; la ausencia de eliminación física y la redirección al inicio de sesión.

Estas pruebas utilizaron un servidor local con Supabase simulado.

### 7.5. Verificaciones reales de integración

Se realizaron cinco verificaciones de integración sobre la aplicación real:

- VI-01: existencia y permisos del resumen operativo en Supabase.
- VI-02: protección de rutas sin autenticación.
- VI-03: acceso y registro de una gestión como Analista.
- VI-04: consulta, cierre y anulación como Supervisor.
- VI-05: cierre de sesión, persistencia y auditoría.

Las cinco verificaciones fueron confirmadas durante la integración.

La gestión utilizada en la prueba conservó el folio, la decisión original, el comentario, el motivo de anulación y los datos de auditoría.

Los antecedentes se encuentran en:

[Verificación de integración](verificacion_integracion.md)

### 7.6. Repetición de pruebas automatizadas

Para ejecutar las pruebas:

1. Clonar la rama `avance8/robustecimiento`.
2. Utilizar preferentemente Node.js 24.
3. Ejecutar `npm test`.

El comando ejecuta las pruebas contenidas en `src/*.test.mjs`.

Las pruebas automatizadas complementan las verificaciones realizadas sobre Vercel y no reemplazan las pruebas independientes solicitadas en el avance.

## 8. Observaciones y limitaciones

- El listado muestra como máximo las 100 gestiones más recientes y no dispone de paginación.
- La aplicación utiliza únicamente los eventos ficticios 7001 y 7002.
- El servidor local y el guion original de las pruebas automatizadas de interfaz no están versionados en el repositorio.
- Durante la carga inicial, el panel puede mostrar temporalmente el formulario antes de identificar el rol. El servidor y la base de datos mantienen las restricciones de acceso.
- En las pruebas de pérdida de conexión se comprobó la conservación del formulario y la recuperación del servicio. No se consiguió confirmar la interrupción de una solicitud de guardado en curso mediante la simulación del navegador.
- Los intentos adicionales de registro realizados con folios diferentes se consideran operaciones separadas.
- Queda pendiente respaldar la comprobación específica de ausencia de registros inválidos y confirmar la identidad del ejecutor independiente.
- Las pruebas independientes de seguridad se documentan por separado en el área de permisos.

## 9. Conclusión

El robustecimiento permitió mejorar el registro, consulta y actualización de gestiones, incorporando validaciones de datos y controles para las situaciones de error.

Las verificaciones realizadas muestran que los controles no dependen únicamente de la interfaz, ya que el servidor también rechaza solicitudes inválidas y reconoce los reintentos realizados con un mismo folio.

La integración con Supabase permitió comprobar la persistencia de los registros y la conservación de los datos originales después de una anulación.

Las pruebas, evidencias y limitaciones observadas quedan documentadas para facilitar la revisión y continuidad del proyecto.
