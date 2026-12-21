# Aqua Trace · Apoyo al monitoreo y trazabilidad de pozos

Equipo 7 · Ingeniería Digital en Acción (vespertino) · USACH · Profesora: Andrea Arredondo Navarrete

**Aplicación:** https://proyecto-pozos-app.vercel.app

## Problema que resuelve
Revisar a mano las lecturas de muchos pozos hace que una anomalía pueda detectarse tarde y que se pierda el rastro de qué se decidió y con qué respaldo. Aqua Trace ordena los eventos por prioridad, muestra sus antecedentes y deja cada decisión asociada a su evento, autor y fecha.

## Funcionalidades implementadas
- Inicio y cierre de sesión, con roles Analista y Supervisor.
- Eventos priorizados, con filtro y detalle de antecedentes (incluye lecturas DGA y LI-COR ficticias).
- Registro de gestiones con folio; bloqueo cuando el respaldo es insuficiente.
- Trazabilidad por evento, cierre y anulación justificada.

## Estado actual del MVP
Publicado en producción al cierre del Avance 9 (PR #45), con 68/68 pruebas automatizadas y 6/6 comprobaciones manuales reportadas. Usa **solo datos ficticios** y no está autorizado para operación real.

## Tecnologías
HTML, CSS y JavaScript · Node.js 24 · Vercel Functions · Supabase Auth · PostgreSQL con RLS.

## Cómo comenzar
1. Abrir la aplicación e iniciar sesión con una cuenta de evaluación (se entregan por separado).
2. Seguir la [guía de uso](docs/guia-uso.md).
3. Para instalar o mantener el proyecto, seguir la [guía técnica](docs/guia-tecnica.md).

## Documentación del Avance 10
- [Guía de uso](docs/guia-uso.md)
- [Guía técnica y de mantenimiento](docs/guia-tecnica.md)
- [Arquitectura actual](docs/arquitectura.md)
- [Arquitectura histórica del Avance 7](docs/arquitectura-poc-avance7.md)
- [Roadmap de continuidad](docs/roadmap.md)
- [Continuidad organizacional, adopción y piloto](docs/continuidad-organizacional.md)
- [Cierre de la validación del Avance 9](docs/validacion-cierre-avance9.md)
- [Evidencias del Avance 10](docs/evidencias/AVANCE%2010/README.md)

## Mantenimiento
No hay un responsable permanente designado. Existe una [propuesta para la etapa académica](docs/continuidad-organizacional.md), pendiente de ratificación.

## Limitaciones actuales
- Sin entrevista real con stakeholder; la simulación con IA no es validación organizacional.
- Tiempos individuales y puntajes SUS pendientes de confirmación.
- M03 permanece como riesgo residual de seguridad.
- Sin conexión a DGA o LI-COR, importación de CSV/Excel ni tickets externos.
- `npm run dev` ejecuta la arquitectura histórica SQLite, no el MVP integrado.

---

# Historial del proyecto por avance

Las secciones siguientes conservan la documentación de cada avance y describen el estado de su momento.

## Qué es la solución

La propuesta consiste en una plataforma de apoyo para la revisión de datos de monitoreo de pozos de Codelco Chuquicamata. Su propósito es facilitar la detección oportuna de anomalías, centralizar la información necesaria para revisar cada evento y mantener la trazabilidad de las acciones y tickets asociados.

La solución busca disminuir la revisión manual de grandes volúmenes de datos y presentar al analista información priorizada para apoyar su trabajo. Los datos originales no se modifican automáticamente y la validación humana se mantiene antes de gestionar o enviar un ticket.

### Problema observado

El problema se presenta durante la revisión periódica de los datos de monitoreo de pozos y la preparación de antecedentes asociados a la DGA. El ingeniero o analista de monitoreo de Unisource debe revisar registros provenientes de múltiples pozos, identificar anomalías y relacionarlas con su evidencia y gestión correspondiente.

Cuando una anomalía no se detecta oportunamente, su gestión puede iniciarse fuera del plazo operacional definido para el proceso, generando revisiones posteriores, regularizaciones y mayor dificultad para mantener la trazabilidad de lo ocurrido.

El problema fue identificado a partir de la experiencia directa de un integrante del equipo en el proceso de monitoreo. Al trabajar con información horaria, cada pozo puede generar 24 registros diarios por variable, a los que se suman otras variables, pozos y antecedentes necesarios para revisar cada evento.

### Datos y detección de anomalías

La solución proyectada considera la incorporación de datos mediante archivos exportados desde las fuentes de monitoreo, principalmente en formatos CSV o Excel. Para la evaluación del MVP del Avance 9 se utilizarán datos ficticios, sin implementar todavía la importación de archivos ni la conexión directa con los sistemas de origen.
Una anomalía corresponde a una condición detectada mediante reglas definidas y verificables sobre los datos. Entre ellas se consideran registros faltantes, valores duplicados, lecturas en cero, superación de umbrales, inconsistencias entre caudal y totalizador y cambios bruscos en las variables monitoreadas.

El sistema busca identificar y priorizar estas condiciones para facilitar su revisión, pero la validación final y la decisión sobre su gestión permanecen en el responsable del proceso.

### Cómo se evaluará el resultado

Para comprobar si la solución mejora el proceso actual se utilizarán indicadores medibles:

- Tiempo requerido para revisar las anomalías de un período.
- Porcentaje de anomalías que mantienen evidencia asociada.
- Porcentaje de tickets vinculados al evento que los originó.
- Tiempo transcurrido entre la detección de una anomalía y su revisión.

Antes de comparar el MVP con el proceso actual se medirá una línea base del tiempo que requiere hoy la revisión manual.

Como meta de diseño, el MVP deberá mantener trazabilidad entre el 100 % de los tickets registrados y la anomalía, pozo, evidencia y gestión que les dieron origen.

### Capas de la solución

La capa dominante es el conocimiento, ya que transforma los datos de monitoreo en anomalías priorizadas que pueden ser revisadas por el analista.

La solución incorpora además una capa de automatización, encargada de aplicar reglas para detectar y clasificar condiciones anómalas sin revisar manualmente todos los registros.

Finalmente, existe una capa de registro que conserva la evidencia, las acciones realizadas, el estado de cada evento y los tickets asociados, permitiendo mantener la trazabilidad de la gestión.

### Qué es un ticket

Un ticket es el registro formal utilizado para gestionar una anomalía que, después de ser revisada por el analista, requiere una acción o seguimiento.

El ticket queda relacionado con el pozo, la fecha del evento, el tipo de anomalía, la evidencia disponible, la gestión realizada y su estado.

El sistema no toma automáticamente la decisión final de generar un ticket. El analista revisa la evidencia y valida previamente si corresponde continuar con la gestión.

## Para quién es

El usuario directo es el ingeniero o analista de monitoreo de Unisource Ingeniería, responsable de revisar los datos de los pozos, analizar las anomalías detectadas y registrar su gestión y trazabilidad.

El receptor de la información es el profesional responsable del control hídrico en el área de Aguas y Relaves de Codelco Chuquicamata, quien utiliza los antecedentes consolidados para apoyar el seguimiento del recurso hídrico y el cumplimiento asociado a la DGA.

El supervisor o jefatura responsable del servicio de monitoreo de Unisource valida las acciones operacionales realizadas sobre los eventos. El acceso y uso de los datos debe mantenerse bajo las autorizaciones definidas por Codelco como responsable de la información monitoreada.

## Arquitectura del Avance 8

El Avance 8 amplía la prueba de concepto del Avance 7, incorporando autenticación, control de acceso por rol, robustecimiento funcional y registro de gestiones con campos de auditoría.

La aplicación utiliza HTML, CSS y JavaScript para la interfaz, Node.js 24 para el backend, Vercel Functions para los servicios de aplicación y PostgreSQL mediante Supabase para la persistencia de datos.

| Componente | Función | Ubicación |
| --- | --- | --- |
| Interfaz privada | Panel para registrar y consultar gestiones. Solo se entrega a usuarios autenticados con perfil activo y rol autorizado. | `src/private/panel.html`, `api/panel.mjs` |
| Autenticación | Inicio, verificación y cierre de sesión con Supabase Auth. Cookies con atributos HttpOnly, Secure y SameSite. | `src/auth.mjs`, `src/sesion.mjs`, `api/auth.mjs` |
| Autorización | Verificación de identidad, perfil activo y rol en el servidor. | `src/autorizacion.mjs` |
| API de gestión | Registro, consulta, cierre y anulación de gestiones con validación de datos y permisos. | `api/gestion.mjs`, `src/gestion-rest.mjs` |
| Base de datos | PostgreSQL con RLS, permisos mínimos por columna, control de transiciones y auditoría. | `db/001_esquema_inicial.sql`, `db/002_seguridad_y_validaciones.sql` |
| Publicación | Vercel, con rutas internas protegidas mediante el controlador del panel. | `vercel.json` |
| Pruebas automatizadas | Verificación de autenticación, autorización y robustecimiento. | `src/*.test.mjs` |
| Integración continua | Ejecución de pruebas mediante GitHub Actions. | `.github/workflows/` |

### Flujo de una solicitud

1. El usuario inicia sesión mediante Supabase Auth y la aplicación establece cookies seguras de sesión.
2. El servidor comprueba la sesión, el perfil activo y el rol antes de entregar el panel o atender una solicitud a la API.
3. Las operaciones de datos se realizan utilizando la identidad del usuario autenticado.
4. PostgreSQL aplica las políticas RLS, los permisos por columna y las restricciones correspondientes.
5. La base de datos asigna la identidad del creador, el estado inicial, las fechas y los campos de auditoría que correspondan.

El diseño aplica el principio de denegación por defecto. Ocultar botones en el navegador no constituye por sí solo un mecanismo de seguridad.

### Roles y permisos

| Rol | Operaciones permitidas |
| --- | --- |
| Analista | Registrar gestiones sobre eventos con respaldo suficiente y consultar sus propias gestiones. |
| Supervisor | Consultar todas las gestiones, cerrarlas y anularlas. No puede registrar nuevas gestiones. |
| Administrador | Sin acceso operativo a las gestiones en el alcance actual. |
| Sin sesión | Sin acceso al panel interno ni a las operaciones protegidas. |

El Analista y el Supervisor pueden consultar el resumen operativo agregado.

Las transiciones permitidas son:

- Registrada a Cerrada.
- Registrada a Anulada.
- Cerrada a Anulada.

La anulación requiere justificación, es definitiva y conserva el registro original. No se permite su eliminación física mediante la aplicación.

El detalle de los roles, permisos y políticas se encuentra en [docs/permisos.md](docs/permisos.md).

### Robustecimiento funcional

La aplicación incorpora validaciones en el formulario y el servidor, complementadas por restricciones de integridad en la base de datos.

Se rechazan comentarios vacíos o de más de 300 caracteres, se reconocen solicitudes repetidas con el mismo folio, se conservan los datos del formulario cuando no se confirma el guardado por problemas de conexión y se informa al usuario frente a registros inexistentes.

El detalle de las reglas de validación se encuentra en [docs/robustecimiento.md](docs/robustecimiento.md).

## Cómo se instala y se ejecuta

### Preparación del entorno

1. Clonar el repositorio y abrir una terminal en su raíz.
2. Instalar Node.js 24.
3. Crear un proyecto de demostración en Supabase.
4. Revisar y ejecutar los archivos SQL de implementación en el orden indicado.
5. Configurar las variables de entorno en Vercel.
6. Crear las cuentas ficticias de evaluación en Supabase Auth y sus perfiles asociados con los roles correspondientes.
7. Ejecutar las pruebas automatizadas.

Archivos de implementación:

- [Esquema inicial](db/001_esquema_inicial.sql)
- [Seguridad y validaciones](db/002_seguridad_y_validaciones.sql)
- [Eventos del MVP (Avance 9)](db/003_eventos_mvp.sql)

Estos archivos están destinados a configurar un entorno nuevo. No deben ejecutarse nuevamente sobre una base existente sin revisar previamente su configuración.

### Variables de entorno

| Variable | Descripción |
| --- | --- |
| `SUPABASE_URL` | Dirección del proyecto Supabase. |
| `SUPABASE_PUBLISHABLE_KEY` | Clave publicable utilizada por el servidor para conectarse a Supabase. |

Las variables se configuran en Vercel para los entornos Preview y Production.

La aplicación utiliza la sesión del usuario para realizar las operaciones sujetas a las políticas RLS.

El archivo [.env.example](.env.example) contiene los nombres de las variables de referencia.

Las variables `TURSO_DATABASE_URL` y `TURSO_AUTH_TOKEN` corresponden a la arquitectura anterior del Avance 7 y se conservan como referencia histórica.

Las contraseñas, tokens de acceso y claves secretas no deben incorporarse al repositorio.

### Ejecución de pruebas automatizadas

Desde una terminal ubicada en la raíz del repositorio, utilizando Node.js 24, ejecutar:

```bash
npm test
```

Las pruebas verifican los mecanismos de autenticación, autorización, validación de datos y operaciones sobre las gestiones mediante servicios simulados y casos de prueba automatizados.

También se ejecutan mediante GitHub Actions.

El comando `npm run dev` corresponde al servidor local de la arquitectura anterior del Avance 7. Este modo no representa actualmente el entorno integrado de autenticación y seguridad del Avance 8.

Para evaluar el funcionamiento real de la versión actual se utiliza la aplicación desplegada en Vercel y conectada a Supabase.

### Publicación de la aplicación

- **Dominio de producción:** https://proyecto-pozos-app.vercel.app
- **Rama de producción:** `main`
- **Entorno de integración:** Vercel Preview.

La publicación definitiva del Avance 8 fue realizada mediante la integración hacia `dev` con el PR #30 y posteriormente hacia `main` con el PR #31.

La aplicación permite acceder a su página de inicio de sesión sin requerir una cuenta de Vercel.


El acceso al panel interno requiere una cuenta autorizada de Aqua Trace.

La validación definitiva de producción fue realizada el
30 de noviembre de 2026, con 13 comprobaciones
satisfactorias sobre el commit 9f59c5e.

## Evaluación de la aplicación

La evaluación utiliza exclusivamente cuentas y datos ficticios.

**Dirección de acceso:**

https://proyecto-pozos-app.vercel.app

Las siguientes instrucciones corresponden a la versión definitiva del Avance 8, disponible en producción.


Las credenciales de evaluación se entregan directamente a la profesora por correo electrónico.

### Caso 1. Registro de una gestión como Analista

1. Abrir la dirección publicada en Vercel.
2. Iniciar sesión con la cuenta de Analista.
3. Seleccionar el evento 7001 - Sobreflujo de caudal.
4. Seleccionar Validar evento como acción realizada.
5. Seleccionar Ticket requerido como resultado.
6. Ingresar un comentario ficticio, por ejemplo: Se revisó la evidencia del evento de prueba.
7. Presionar Guardar gestión.
8. Comprobar el mensaje de confirmación y el folio.
9. Revisar la gestión en el listado de registros.

**Resultado esperado:** la gestión queda almacenada con estado Registrada, asociada al usuario autenticado.

### Caso 2. Validación de un campo obligatorio

1. Mantener iniciada la sesión de Analista.
2. Seleccionar el evento 7001.
3. Seleccionar una acción y un resultado válidos.
4. Dejar vacío el comentario.
5. Presionar Guardar gestión.

**Resultado esperado:** la aplicación informa que debe ingresarse el comentario y no almacena una gestión inválida.

### Caso 3. Evento sin respaldo suficiente

1. Seleccionar el evento 7002 - Dato faltante.
2. Revisar el estado y la evidencia disponible.
3. Comprobar la disponibilidad del formulario de registro.

**Resultado esperado:** el sistema informa que se requieren antecedentes adicionales y no permite registrar una gestión para dicho evento.

### Caso 4. Cierre y anulación como Supervisor

1. Identificar el folio de la gestión creada durante el caso 1.
2. Cerrar la sesión de Analista.
3. Iniciar sesión con la cuenta de Supervisor.
4. Buscar la gestión correspondiente en el listado.
5. Presionar Cerrar.
6. Comprobar el estado Cerrada.
7. Presionar Anular sobre la misma gestión.
8. Ingresar un motivo ficticio de anulación.
9. Presionar Confirmar anulación.
10. Comprobar el estado Anulada.

**Resultado esperado:** la gestión conserva su folio y decisión original.

La anulación es lógica y definitiva. El registro no se elimina físicamente de la base de datos.

El Supervisor no está autorizado para crear nuevas gestiones.

### Caso 5. Cierre de sesión

1. Presionar Cerrar sesión.
2. Intentar acceder nuevamente a la dirección principal sin autenticarse.

**Resultado esperado:** la aplicación redirige al inicio de sesión y no permite acceder al panel interno.

### Consideraciones de evaluación

- Utilizar únicamente información ficticia.
- No ingresar datos personales ni operacionales.
- Conservar los folios generados durante las pruebas.
- No eliminar físicamente las gestiones.
- El comentario y el motivo de anulación admiten hasta 300 caracteres.
- Los registros anulados pueden consultarse, pero no pueden reabrirse.

Estos cinco casos permiten recorrer las principales funcionalidades de la aplicación. Las pruebas independientes de robustecimiento y seguridad se documentan por separado.

## En qué estado está

El proyecto cuenta con los siguientes avances:

- Definición del desafío y propuesta de valor.
- Identificación de usuarios y beneficiarios.
- Alcance preliminar y roadmap.
- Historias de usuario y wireframes.
- Prototipo navegable del flujo principal.
- Diseño de prueba de usuarios.
- Arquitectura de la prueba de concepto.
- Registro y persistencia de gestiones.
- Operaciones de consulta, cierre y anulación.
- Validaciones de datos.
- Autenticación y gestión de sesiones.
- Autorización según roles y pertenencia.
- Políticas RLS y permisos por columna.
- Resumen operativo y campos de auditoría.
- Pruebas automatizadas.
- Verificaciones reales de integración.
\
El Avance 8 se concentró en el objeto GESTION y sus tablas asociadas. El Avance 9 amplía este alcance hacia la validación del flujo principal definido en las cuatro historias de usuario del Avance 4.

El desarrollo integrado fue verificado en Vercel Preview y Supabase.

La detección automática de anomalías, la carga de archivos operacionales y la emisión de tickets externos corresponden a futuras ampliaciones de la solución y quedan fuera del alcance de evaluación del MVP definido para el Avance 9.


Las pruebas independientes fueron integradas y el video
de seguridad fue revisado visualmente. Se confirmó su
disponibilidad y el cumplimiento de la duración exigida.

La validación definitiva de producción fue completada
con resultados satisfactorios dentro del alcance definido.

## Quiénes la desarrollan

Equipo N° 7:

- Omar Carvajal Sepúlveda.
- Felipe Hernández Álvarez.
- Edgar Romero Sayritupac.
- Pablo Urrutia Albornoz.

## Avance 4 · Historias de usuario y wireframes

- [Historias de usuario](docs/historias.md)
- [Wireframes del flujo principal](docs/wireframes/)
- [Archivo editable en Figma](https://www.figma.com/design/xj8Y7bch5eofbDyEB6uYeH/WF-15_11_F?node-id=42-288&t=DO14ON8HD4QOk3zK-1)

## Avance 5 · Prototipo navegable y análisis ético

- [Prototipo navegable en Figma](https://www.figma.com/proto/xj8Y7bch5eofbDyEB6uYeH/WF-AquaTrace-AO15112026?node-id=42-288&p=f&t=gDEEILfUkMw6wbEt-0&scaling=min-zoom&content-scaling=fixed&starting-point-node-id=42%3A288&page-id=0%3A1)
- [Documentación del prototipo](docs/prototipo.md)
- [Análisis ético del prototipo](docs/etica.md)

## Documentación complementaria

- [Retroalimentación del Avance 3](docs/unidad1/retroalimentacion_avance3.md)
- [Herramientas de la solución](docs/herramientas.md)
- [Roadmap actualizado](docs/roadmap.md)

## Avance 6 · Diseño de prueba de usuarios

- [Diseño de prueba de usuarios](docs/prueba-usuarios.md)
- [Pauta de validación](docs/pauta-validacion.md)

## Avance 7 · Arquitectura y prueba de concepto

- [Diagrama de componentes, camino delgado y casos de prueba](docs/arquitectura-poc-avance7.md)

- [Video de la prueba de concepto del Avance 7](https://drive.google.com/file/d/18-KrztY35g75AMe-iVTkiagLQ9COtO_B/view)

Esta documentación describe la arquitectura original de la PoC basada en Turso.

## Avance 8 · Robustecimiento funcional, seguridad y permisos

El Avance 8 amplía la acción principal de la prueba de concepto, incorporando controles de validación, operaciones sobre el dato y mecanismos de seguridad según los roles del sistema.

El objeto evaluado corresponde a GESTION y sus tablas asociadas: perfil y evento.

### Parte A. Robustecimiento funcional

- Creación, consulta, actualización de estado y anulación lógica de gestiones.
- Validación de datos.
- Control de solicitudes duplicadas.
- Manejo de errores y estados de la interfaz.
- Conservación de los datos ingresados ante errores de conexión.
- Pruebas independientes de robustecimiento.

[Documento de robustecimiento funcional](docs/robustecimiento.md)

### Parte B. Seguridad y permisos

- Autenticación mediante Supabase Auth.
- Protección de rutas internas.
- Autorización en el servidor.
- Verificación de rol y pertenencia.
- Políticas de seguridad a nivel de fila (RLS).
- Permisos mínimos por columna.
- Control de transiciones de estado.
- Conservación de registros y campos de auditoría.
- Pruebas independientes de seguridad.

[Documento de permisos y seguridad](docs/permisos.md)

### Resultados técnicos

| Tipo de verificación | Ejecutadas | Aprobadas |
| --- | ---: | ---: |
| Pruebas automatizadas integradas | 56 | 56 |
| Comprobaciones SQL de seguridad | 26 | 26 |
| Verificaciones reales de integración | 5 | 5 |
| Validación definitiva de producción | 13 | 13 |


Las verificaciones reales fueron realizadas en Vercel Preview y Supabase con cuentas y datos ficticios.

Los resultados corresponden a diferentes niveles de comprobación y no sustituyen las pruebas independientes requeridas por la pauta.

La integración de seguridad y documentación se realizó mediante el Pull Request #26, aprobado e integrado el 29 de noviembre de 2026.

- [Pull Request de cierre de seguridad](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/26)
- [Ejecución de GitHub Actions posterior a la integración](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46330883932)


### Documentación y evidencias

| Documento | Enlace |
| --- | --- |
| Reglas de validación y robustecimiento | [Consultar](docs/robustecimiento.md) |
| Matriz de roles y políticas RLS | [Consultar](docs/permisos.md) |
| Verificación real de integración | [Consultar](docs/verificacion_integracion.md) |
| Evidencias del Avance 8 | [Consultar](docs/evidencias/avance8/README.md) |
| Implementación y consultas SQL | [Consultar](db/) |
| Bitácora de IA de robustecimiento | [Consultar](docs/bitacora-ia/avance8-robustecimiento.md) |
| Bitácora de IA de seguridad | [Consultar](docs/bitacora-ia/avance8-seguridad.md) |
| Protocolo de validación de producción | [Consultar](docs/validacion_produccion.md) |
| Consultas SQL de validación de producción | [Consultar](db/prueba_08_validacion_produccion.sql) |
| Evidencias de producción | [Consultar](docs/evidencias/avance8/produccion/README.md) |


La validación definitiva de producción se realizó
el 30 de noviembre de 2026, después de integrar
el Avance 8 hacia main mediante el PR #31.

Se obtuvieron resultados satisfactorios en las
13 comprobaciones planificadas, respaldadas
mediante 20 capturas de pantalla.

El Avance 8 cuenta con un total de 77 evidencias
gráficas documentadas, distribuidas entre el
desarrollo, la integración, las pruebas independientes
y la validación definitiva de producción.


### Distribución de responsabilidades

| Integrante | Responsabilidad |
| --- | --- |
| Omar Carvajal | Robustecimiento funcional e integración. |
| Felipe Hernández | Autenticación, seguridad, permisos y verificación real de integración. |
| Edgar Romero | Pruebas independientes de robustecimiento funcional. |
| Pablo Urrutia | Pruebas independientes de seguridad y permisos. |


### Pruebas independientes

Las pruebas independientes fueron realizadas sobre la
aplicación desplegada en Vercel Preview y conectada
a Supabase, utilizando cuentas y datos ficticios.

| Prueba | Resultado |
| --- | --- |
| PF-01. Campo obligatorio vacío | Satisfactorio. HTTP 422. |
| PF-02. Doble envío | Satisfactorio. Control de solicitudes repetidas con el mismo folio. |
| PF-03. Comentario excesivo | Satisfactorio. HTTP 422. |
| PF-04. Interrupción de conexión | Verificación parcial. |
| PF-05. Registro inexistente | Satisfactorio. HTTP 404 y 422. |
| PS-01. Acceso sin autenticación | Satisfactorio. HTTP 303 y 401. |
| PS-02. Consulta de registros ajenos | Satisfactorio. HTTP 200, 404 y 200 según el usuario. |
| PS-03. Operación no autorizada | Satisfactorio. HTTP 403. |
| PS-04. Revisión de credenciales | Sin secretos detectados dentro del alcance revisado. Cobertura histórica limitada. |

#### Robustecimiento funcional

Responsable: Edgar Romero.

Se obtuvieron cuatro resultados satisfactorios y
una verificación parcial, respaldados mediante
doce capturas de pantalla.

En PF-04 se comprobó la conservación de datos
ante problemas de conexión y la recuperación
del funcionamiento. La interrupción durante
una solicitud de guardado en curso no fue concluyente.


La ausencia de registros inválidos fue comprobada
durante VP-06, mediante dos solicitudes rechazadas
con HTTP 422 y una consulta SQL que confirmó
que ninguno de los folios fue almacenado.

Documentación:

- [Informe de pruebas funcionales](docs/pruebas-funcionales.md)
- [Evidencias de robustecimiento](docs/evidencias/avance8/robustecimiento/README.md)
- [Bitácora de IA de pruebas funcionales](docs/bitacora-ia/avance8-pruebas-funcionales.md)
- [Pull Request de integración #29](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/29)

#### Seguridad y permisos

Responsable: Pablo Urrutia.

El informe independiente presenta cuatro pruebas
aprobadas por su ejecutor, respaldadas mediante
dieciocho capturas de pantalla.

En la revisión de cierre se consideran satisfactorias
las pruebas PS-01, PS-02 y PS-03.

Para PS-04 no se identificaron secretos reales
dentro del alcance revisado. Se mantiene como
limitación la cobertura de la revisión del
historial Git.

Documentación:

- [Informe de pruebas independientes de seguridad](docs/pruebas-seguridad.md)
- [Evidencias gráficas de seguridad](registros/)
- [Pull Request de integración #28](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/28)


### Video de demostración del Avance 8

El video presenta las pruebas independientes
de seguridad y permisos realizadas por Pablo Urrutia.

- [Video demostrativo de pruebas de seguridad](https://drive.google.com/file/d/14VuUBOnGW3WZ0Ipx7tYBuTwTI_cqT4zc/view?usp=sharing)

**Duración:** 2 minutos y 30 segundos aproximadamente.

| Prueba | Descripción | Intervalo aproximado |
| --- | --- | --- |
| PS-01 | Acceso sin autenticación | 00:18 - 00:50 |
| PS-02 | Consulta de registros ajenos | 00:50 - 01:43 |
| PS-03 | Operación no autorizada | 01:43 - 02:05 |
| PS-04 | Revisión de credenciales | 02:05 - 02:30 |

La revisión visual del video permitió identificar
las cuatro pruebas y sus referencias temporales.

Para PS-04 se mantiene la limitación relacionada
con la cobertura del historial Git.


El responsable confirmó el acceso público al enlace
y el cumplimiento de la duración establecida
en la pauta de evaluación.


### Estado de publicación

- Desarrollo funcional: implementado.
- Seguridad y permisos: implementados.
- Integración real en Preview: verificada.
- Cierre de seguridad: integrado mediante PR #26.
- Pruebas independientes de seguridad: integradas mediante PR #28.
- Pruebas independientes funcionales: integradas mediante PR #29.
- Consolidación documental: integrada mediante PR #27.
- Integración hacia dev: completada mediante PR #30.
- Publicación hacia main: completada mediante PR #31.
- Video de seguridad: revisado, accesible y conforme a la pauta.
- Consultas SQL de producción VP-06 y VP-10: ejecutadas y respaldadas.
- Validación definitiva de producción: 13 comprobaciones satisfactorias.
- Protección de despliegues históricos: Standard Protection habilitado.
- Evidencias gráficas de producción: 20.
- Evidencias gráficas totales del Avance 8: 77.

**Aplicación disponible en producción:**

https://proyecto-pozos-app.vercel.app

**Fecha de validación:** 30 de noviembre de 2026.

**Commit funcional validado:** 9f59c5e.

- [Resultados de validación de producción](docs/validacion_produccion.md)
- [Evidencias de producción](docs/evidencias/avance8/produccion/README.md)

Se mantienen las limitaciones documentadas en
PF-04 y PS-04. Los resultados obtenidos no
constituyen una auditoría exhaustiva de seguridad.

La aplicación utiliza exclusivamente datos ficticios.
Las credenciales de evaluación serán entregadas
a la profesora por correo electrónico.

## Avance 9 · Validación del MVP e iteración

El Avance 9 tiene como objetivo validar el flujo
principal de Aqua Trace mediante pruebas técnicas,
sesiones con usuarios del perfil objetivo y una
reunión con un stakeholder.

Se mantiene la arquitectura, autenticación,
seguridad y persistencia desarrolladas durante
el Avance 8.

### Alcance del MVP

El flujo principal considera las siguientes
historias de usuario:

| Historia | Funcionalidad |
| --- | --- |
| HU-01 | Revisar y validar una anomalía. |
| HU-02 | Visualizar anomalías priorizadas. |
| HU-03 | Registrar el resultado de la revisión. |
| HU-04 | Verificar el cierre y la trazabilidad. |

El MVP utiliza eventos, antecedentes y cuentas
ficticias para demostrar el flujo principal.

Quedan fuera del alcance de esta versión:

- Conexión directa con DGA y LI-COR.
- Importación automática de archivos operacionales.
- Detección automática de nuevas anomalías.
- Generación de tickets en sistemas externos.
- Procesamiento de información operacional real.

Estas funcionalidades corresponden a futuras
ampliaciones de la solución.

### Preparación técnica del entorno

El 12 de diciembre de 2026 se realizó la
reactivación del proyecto existente en Supabase,
la configuración de cuentas de evaluación y
la comprobación de conectividad con Vercel.

| Indicador | Resultado |
| --- | --- |
| Cuentas activas y confirmadas | 9/9 |
| Cuentas nuevas para participantes | 5 |
| Cuenta independiente para pruebas QA | 1 |
| Controles posteriores a reactivación | 12/12 |
| Gestiones históricas conservadas en cantidad | 19 |
| Evidencias gráficas de preparación | 7 |
| Conectividad Vercel y Supabase | Operativa |

Los controles SQL permitieron comprobar
la conservación de cantidades, estados,
una gestión histórica de referencia y la
configuración básica de seguridad.

Estas comprobaciones no sustituyen las
pruebas definitivas del MVP ni constituyen
una auditoría exhaustiva de seguridad.

### Plan de pruebas

Se definieron cinco criterios de aceptación
asociados a las cuatro historias de usuario
del flujo principal.

| Categoría | Casos planificados |
| --- | ---: |
| Criterios de aceptación | 15 |
| Prueba de humo | 1 |
| Riesgos éticos | 5 |
| Pruebas de rotura | 4 |
| Total | 25 |

El plan contempla la ejecución previa a las
sesiones con usuarios, el registro de fallas
mediante Issues y las pruebas de regresión
posteriores a las correcciones.

### Definición de terminado

La primera ejecución de QA permitió
aceptar 9 de las 11 condiciones de la
definición de terminado.

- [x] Historias del flujo principal operativas.
- [ ] Criterios de aceptación satisfechos íntegramente.
- [ ] Plan de pruebas cerrado sin reservas.
- [x] Estados de carga gestionados.
- [x] Estados de error gestionados.
- [x] Permisos verificados en sesiones ensayadas.
- [x] Despliegue de evaluación operativo.
- [x] Ausencia de fallas bloqueantes confirmadas.
- [x] Cuentas de evaluación configuradas.
- [x] Datos ficticios disponibles.
- [x] Versión de evaluación técnica identificada.

Las reservas de QA se mantienen
documentadas en el plan de pruebas.

La versión utilizada efectivamente
por los participantes externos permanece
pendiente de confirmación.

### Validación con usuarios y stakeholder

Se realizarán cinco sesiones con usuarios externos
del perfil objetivo y al menos una reunión
con un stakeholder.

Las sesiones utilizarán la misma versión
del MVP, sin introducir modificaciones
entre participantes.

Los resultados serán analizados considerando
las conductas observadas, las declaraciones,
la severidad de los problemas y las evidencias.

Las mejoras se priorizarán mediante MoSCoW.

Durante esta iteración se implementarán
únicamente las mejoras acordadas como MUST,
seguidas de pruebas de regresión y
retroalimentación a los participantes.

### Distribución propuesta de responsabilidades

| Integrante | Responsabilidad principal |
| --- | --- |
| Omar Carvajal | Completar el MVP e implementar mejoras MUST. |
| Felipe Hernández | Coordinación, seguridad, stakeholder, integración y publicación. |
| Edgar Romero | Ejecución del plan de pruebas y verificación de mejoras. |
| Pablo Urrutia | Coordinación de sesiones, análisis de resultados y tablero MoSCoW. |

El análisis de hallazgos y la priorización
de mejoras corresponden al equipo completo.

### Documentación y evidencias

| Documento | Enlace |
| --- | --- |
| Plan de pruebas del MVP | [Consultar](docs/pruebas.md) |
| Informe de validación | [Consultar](docs/validacion.md) |
| Pauta de sesiones con usuarios | [Consultar](docs/pauta-validacion.md) |
| Pauta de reunión con stakeholder | [Consultar](docs/pauta-stakeholder.md) |
| Evidencias de preparación | [Consultar](docs/evidencias/AVANCE%209/PREPARACION/README.md) |
| Consultas SQL de preparación | [Consultar](db/prueba_09_preparacion_mvp.sql) |
| Historias de usuario | [Consultar](docs/historias.md) |
| Análisis ético | [Consultar](docs/etica.md) |
| Seguridad y permisos | [Consultar](docs/permisos.md) |
| Bitácora de IA del Avance 9 | [Consultar](docs/bitacora-ia/avance9-coordinacion.md) |
| Informe de validación con usuarios | [Consultar](docs/informe_de_validacion_con_usuarios_mvp_Aquatrace.md) |
| Registro IA de validación con usuarios | [Consultar](docs/bitacora-ia/bitacora_ia.md#uso-10---validación-con-usuarios-del-mvp-y-priorización-moscow-avance-9) |
| Resultados de QA | [Consultar](docs/evidencias/AVANCE%209/PRUEBAS%20MVP/resultados-ejecucion.md) |
| Regresión independiente M01 / H01 | [Consultar](docs/evidencias/AVANCE%209/PRUEBAS%20MVP/regresion-h01.md) |
| Regresión M12 | [Consultar](docs/evidencias/AVANCE%209/PRUEBAS%20MVP/regresion-m12.md) |
| Verificación de seguridad M02 | [Consultar](docs/pruebas.md#16-verificación-de-seguridad-m02) |
| Evaluación del riesgo residual M03 | [Consultar](docs/pruebas.md#17-evaluación-del-riesgo-residual-m03) |
| Simulación de stakeholder | [Consultar](docs/evidencias/AVANCE%209/STAKEHOLDER/simulacion-stakeholder-ia.md) |
| Tablero oficial MoSCoW | [Consultar](https://github.com/users/felipeivan92/projects/1/views/1) |
| Evidencias de priorización MoSCoW | [Consultar](docs/evidencias/AVANCE%209/MOSCOW/README.md) |

### Estado del Avance 9

| Entregable | Estado |
| --- | --- |
| Preparación técnica del entorno | Completada |
| MVP del flujo principal | Implementado e integrado |
| Plan de pruebas | Completado |
| Ejecución del plan de pruebas | Aceptada con reservas |
| Instrumentos de validación | Preparados |
| Cuentas de evaluación | Configuradas |
| Sesiones con usuarios | 5 de 5 reportadas |
| Reunión con stakeholder | No realizada; simulación IA documentada |
| Hallazgos e insights | Consolidados |
| Priorización MoSCoW | 15 propuestas consolidadas |
| Prioridades MUST | 3 de 3 ejecutadas |
| Implementación M01 / H01 | PR #40 integrado |
| Implementación M02 | Revocación selectiva verificada |
| Implementación M12 | PR #44 integrado |
| Regresiones REG01 y REG02 | Satisfactorias dentro de su alcance |
| Pruebas automatizadas | 68/68 aprobadas en main |
| Retroalimentación inicial | Reportada para 5 participantes |
| Retroalimentación posterior | Gestionada; entrega pendiente de confirmación |
| Bitácora de IA | 26 usos de coordinación documentados |
| Riesgo residual M03 | Evaluado; tratamiento pendiente |
| Conclusiones de validación | Documentadas |
| Verificación final | Satisfactoria: 68/68 pruebas automatizadas y 6/6 comprobaciones manuales |
| Publicación definitiva | Completada mediante PR #45 |

### Cierre del Avance 9

**Fecha:** 14 de diciembre de 2026.
**Responsable:** Felipe Hernández.
**Versión funcional publicada:** 61908a9.
**Pull Request definitivo:** #45.
**Rama:** main.

La integración definitiva fue realizada
a las 01:46 horas de Chile.

El despliegue de producción fue verificado
mediante Vercel, con estado READY.

Las 68 pruebas automatizadas ejecutadas
en main resultaron satisfactorias.

El coordinador confirmó las siguientes
comprobaciones manuales en producción:

- Inicio de sesión.
- Visualización de los cinco eventos.
- Aviso de respaldo insuficiente en evento 7002.
- Formulario habilitado en evento 7001.
- Visualización de gestiones.
- Cierre de sesión.

Resultado: 6 de 6 comprobaciones satisfactorias.

El coordinador confirmó el acceso restringido
a las evidencias institucionales y el estado
Done de las tres prioridades MUST.

Se aceptó mantener M03 como riesgo residual
pendiente de tratamiento.

Se conservan las limitaciones metodológicas
y de seguridad documentadas anteriormente.

Este registro complementa los informes
elaborados antes de la publicación definitiva.

### Referencias de cierre

- [Aplicación en producción](https://proyecto-pozos-app.vercel.app/).
- [Pull Request definitivo](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/45).
- [Pruebas automatizadas finales](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49214630311).



La validación con usuarios reporta los siguientes
resultados:

- Registro de gestión en evento respaldado: 5/5.
- Bloqueo correcto de evento sin respaldo: 5/5.
- Consulta de trazabilidad y cierre de sesión: 5/5.

Se identificaron dificultades recurrentes
relacionadas con la comprensión de restricciones,
la orientación al usuario y la trazabilidad
por autor.

La versión evaluada, los tiempos individuales
y los puntajes SUS permanecen pendientes
de confirmación.


### Protección de los participantes

Las grabaciones y consentimientos informados
se conservarán exclusivamente en la carpeta
institucional de Google Drive con acceso restringido.

No se incorporarán datos personales,
contraseñas, firmas ni grabaciones identificables
al repositorio.

La evidencia identificable será eliminada
dentro del plazo de conservación comprometido
y, como máximo, el 31 de enero de 2027.
