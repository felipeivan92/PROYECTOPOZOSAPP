# Guía de uso de Aqua Trace

**Proyecto:** Aqua Trace — Sistema de apoyo al monitoreo y trazabilidad de pozos\
**Equipo:** 7 · Ingeniería Digital en Acción · USACH\
**Versión:** MVP integrado del Avance 9\
**Aplicación:** https://proyecto-pozos-app.vercel.app

## 1. Propósito y alcance
Esta guía explica cómo consultar eventos ficticios, revisar antecedentes y registrar o supervisar gestiones. Está dirigida a usuarios Analista y Supervisor. El MVP utiliza datos ficticios: no ingresar datos operacionales reales, nombres de personas, contraseñas ni información confidencial.

## 2. Perfiles
| Perfil | Acciones |
|---|---|
| Analista | Consultar eventos, revisar antecedentes, registrar gestiones con respaldo suficiente y consultar sus propias gestiones. |
| Supervisor | Consultar eventos y todas las gestiones, cerrar gestiones y anularlas con justificación. No registra nuevas gestiones. |
| Administrador | Existe en el modelo de perfiles, pero no tiene acceso operativo a GESTION en el alcance actual. |
| Sin sesión/perfil inactivo | Sin acceso al panel ni a las operaciones protegidas. |

Los permisos se verifican en el servidor y Supabase; ocultar un botón no es un control de seguridad.

> Las capturas de esta guía se tomaron durante las pruebas del Avance 9, algunas en un entorno Preview y antes de las últimas mejoras (M01 y M12). La pantalla actual puede diferir en detalles.

## 3. Iniciar sesión
1. Abrir https://proyecto-pozos-app.vercel.app.
2. Ingresar las credenciales de una cuenta de evaluación habilitada.
3. Seleccionar **Iniciar sesión**.
4. Si el usuario y el perfil están autorizados, se abrirá el panel.
5. Si falla, solicitar apoyo al responsable de evaluación. Nunca compartir contraseñas en el repositorio ni en capturas.

Las credenciales las entrega el responsable de evaluación; no existe registro propio ni recuperación de contraseña desde la aplicación. La sesión dura como máximo una hora.

![Pantalla de inicio de sesión](evidencias/AVANCE%209/PRUEBAS%20MVP/P09-22_01.png)

*Captura real del Avance 9, con datos ficticios: pantalla de inicio de sesión.*

## 4. Revisar eventos priorizados
En **Eventos priorizados**:
1. Revisar el listado.
2. Filtrar por prioridad Alta, Media o Baja.
3. Seleccionar **Actualizar eventos** para consultar nuevamente.
4. Presionar **Revisar** en el evento elegido.
5. Consultar los antecedentes mostrados.

La lista se ordena por prioridad y luego por identificador. Los eventos de prioridad baja también pueden revisarse.

![Listado de eventos priorizados](evidencias/AVANCE%209/PREPARACION/A9_11_MVP_Analista_Eventos_Priorizados.png)

*Captura real del Avance 9, con datos ficticios: listado de eventos priorizados.*

![Filtro por prioridad Alta](evidencias/AVANCE%209/PREPARACION/A9_13_MVP_Filtro_Prioridad_Alta.png)

*Captura real del Avance 9, con datos ficticios: filtro por prioridad alta.*

## 5. Antecedentes y eventos ficticios
El detalle presenta código de pozo, código de obra, fecha, tipo de anomalía, prioridad, valor medido, límite, lecturas DGA y LI-COR, evidencia y estado del respaldo. Si falta un dato, se informa como no disponible; no debe suponerse ni completarse.

| Evento | Escenario | Prioridad | Respaldo |
|---|---|---|---|
| 7001 | Sobreflujo de caudal | Alta | Suficiente |
| 7002 | Dato faltante | Alta | Insuficiente |
| 7003 | Umbral en revisión | Media | Suficiente |
| 7004 | Lectura duplicada | Baja | Suficiente |
| 7005 | Dato faltante / contraste DGA ausente | Media | Insuficiente |

Son datos demostrativos, no mediciones ni umbrales operacionales reales.

![Antecedentes del evento 7001](evidencias/AVANCE%209/PRUEBAS%20MVP/P09-04_01.png)

*Captura real del Avance 9, con datos ficticios: antecedentes del evento 7001.*

## 6. Registrar una gestión como Analista
1. Seleccionar un evento con respaldo suficiente, por ejemplo 7001.
2. Revisar sus antecedentes.
3. En **Acción realizada**, elegir Validar evento, Descartar evento o Registrar observación.
4. Seleccionar un resultado compatible.
5. Escribir un comentario claro, no vacío y de hasta 300 caracteres.
6. Seleccionar **Guardar gestión**.
7. Esperar la confirmación y conservar el folio.

El servidor vuelve a validar la autorización y el respaldo. Si la aplicación no puede confirmar el guardado, los datos quedan en el formulario. Al presionar otra vez **Guardar gestión** sin cambiarlos ni recargar la página, se reutiliza el mismo folio y no se duplica el registro.

![Formulario completado por un Analista](evidencias/AVANCE%209/PRUEBAS%20MVP/P09-16_02.png.jpeg)

*Captura real del Avance 9, con datos ficticios: formulario completado por un analista.*

## 7. Respaldo insuficiente
Para eventos como 7002 y 7005:
1. Leer el aviso **Respaldo insuficiente**.
2. Revisar qué antecedente falta.
3. No intentar registrar una gestión mientras falte respaldo.
4. Esperar los antecedentes mediante el procedimiento que defina la organización.
5. Seleccionar **Actualizar eventos** cuando el entorno de prueba haya sido actualizado.

El bloqueo es una regla deliberada; no se deben inventar valores ni eludirla.

![Aviso de respaldo insuficiente en el evento 7002](evidencias/AVANCE%209/PRUEBAS%20MVP/REG02_M12_01.png)

*Captura real del Avance 9, con datos ficticios: aviso de respaldo insuficiente en el evento 7002.*

## 8. Trazabilidad e historial
La sección **Trazabilidad del evento seleccionado** relaciona el evento con las gestiones visibles según el rol. En **Gestiones registradas** se muestran folio, fecha, evento, acción, resultado, comentario, estado y evidencia. Se puede filtrar por estado y seleccionar **Actualizar**. La API entrega hasta 100 gestiones y esta vista no tiene paginación.

El Analista consulta sus gestiones; el Supervisor puede consultar todas.

![Trazabilidad de un evento vista por el Supervisor](evidencias/AVANCE%209/PREPARACION/A9_18_MVP_Supervisor_Trazabilidad_Evento.png)

*Captura real del Avance 9, con datos ficticios: trazabilidad de un evento vista por el supervisor.*

## 9. Cerrar una gestión como Supervisor
1. Iniciar sesión como Supervisor.
2. Localizar una gestión en estado Registrada.
3. Seleccionar **Cerrar**.
4. Actualizar y comprobar el estado Cerrada.

El registro original se conserva.

![Gestión cerrada por el Supervisor](evidencias/AVANCE%209/PRUEBAS%20MVP/P09-13_01.png)

*Captura real del Avance 9, con datos ficticios: gestión cerrada por el supervisor.*

## 10. Anular una gestión como Supervisor
1. Localizar una gestión que admita anulación.
2. Seleccionar **Anular**.
3. Ingresar un motivo no vacío de hasta 300 caracteres.
4. Seleccionar **Confirmar anulación**.
5. Verificar el estado Anulada y el motivo.

La anulación es definitiva en el flujo actual. No elimina físicamente el registro ni permite reabrirlo.

El botón **Cancelar** cierra el formulario sin anular.

![Gestión anulada con su motivo](evidencias/AVANCE%209/PRUEBAS%20MVP/P09-15_01.png)

*Captura real del Avance 9, con datos ficticios: gestión anulada con su motivo.*

## 11. Cerrar sesión
Seleccionar **Cerrar sesión**. Al volver a una ruta protegida sin sesión, la aplicación debe dirigir al usuario al inicio de sesión.

## 12. Problemas frecuentes
| Situación | Acción |
|---|---|
| Credenciales incorrectas | Confirmar que la cuenta de prueba esté habilitada. |
| Acceso denegado | Verificar perfil activo y rol. |
| Eventos no cargan | Actualizar eventos y comprobar el servicio. |
| Respaldo insuficiente | No registrar; faltan antecedentes obligatorios. |
| Comentario inválido | Ingresar texto no vacío y respetar 300 caracteres. |
| Gestión no aparece | Actualizar y revisar el filtro de estado. |
| Guardado no confirmado | Reintentar sin cambiar los datos ni recargar; luego revisar el listado. |
| Sesión expirada | Volver a iniciar sesión (dura como máximo una hora). |
| Botón Guardar deshabilitado | Con rol Supervisor es esperado; con rol Analista, revisar el respaldo del evento. |
| Demasiados intentos de ingreso | Esperar unos minutos antes de volver a intentar. |
| No aparece Cerrar/Anular | Verificar rol Supervisor y estado de la gestión. |

## 13. Limitaciones
El MVP no importa archivos CSV/Excel, no se conecta directamente a DGA o LI-COR, no detecta automáticamente anomalías en datos operacionales reales, no emite tickets externos, no pagina el historial y no administra usuarios Administrador desde el panel.

## 14. Evidencias
Las capturas anteriores pertenecen al Avance 9. Las capturas propias del Avance 10 y su estado se registran en [`evidencias/AVANCE 10`](evidencias/AVANCE%2010/README.md).

## Glosario de términos

| Término | Significado |
|---|---|
| Evento | Situación identificada en los datos de monitoreo de un pozo que requiere revisión. |
| Anomalía | Lectura o condición que se aparta del comportamiento esperado. |
| Respaldo | Antecedentes disponibles para revisar un evento y justificar una decisión. |
| Gestión | Registro de la acción y decisión tomada por el Analista. |
| Folio | Identificador único de una gestión registrada. |
| Trazabilidad | Historial que permite conocer qué se hizo, cuándo y quién lo realizó. |
| Ticket | Registro formal de una situación que requiere atención o seguimiento. El MVP no genera tickets externos. |
| Anulación | Invalidación justificada de una gestión, conservando su registro original. |
| DGA | Dirección General de Aguas. |
| LI-COR | Referencia a una fuente de antecedentes de monitoreo representada mediante datos ficticios en el MVP. |
