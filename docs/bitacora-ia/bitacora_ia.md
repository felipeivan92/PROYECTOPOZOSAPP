# Bitácora de uso de IA — PozosApp

**Equipo 7 · Ingeniería Digital en Acción, Vespertino · USACH**  
**Profesora:** Andrea Arredondo Navarrete.  
**Revisión documental:** 1 de noviembre de 2026, hora de Chile.

## Alcance y criterio de registro

PozosApp es una propuesta de apoyo al monitoreo y trazabilidad de pozos de Codelco Chuquicamata. Actualmente el proyecto cuenta con una prueba de concepto funcional del flujo de registro de gestión, desplegada en Vercel y conectada a una base de demostración en Turso. Esta PoC utiliza únicamente datos ficticios y representa un camino delgado del sistema; no corresponde todavía al MVP completo ni utiliza datos operacionales reales.

La IA participó en las propuestas y en la redacción de esta bitácora. Una respuesta generada no constituye por sí sola una verificación. Se distinguen antecedentes declarados en la bitácora anterior, cambios comprobados en GitHub y asuntos pendientes de validación humana.

**Los prompts originales y las respuestas completas de los usos 1 a 5 no están disponibles entre las fuentes consultadas.** Sus instrucciones se conservan como resúmenes históricos, no como citas textuales ni transcripciones reconstruidas. Tampoco se asignan fechas de conversación o revisiones personales sin respaldo. El historial anterior puede consultarse en la [versión previa de la bitácora](https://github.com/felipeivan92/PROYECTOPOZOSAPP/blob/22560c66c008aa8e9871d96f68a611542215bf51/docs/bitacora-ia/bitacora_ia.md).

## Uso 1 — Revisión de requisitos del Avance 3

- **Objetivo:** identificar archivos, carpetas y condiciones de la entrega.
- **Instrucción, resumen histórico:** revisar las instrucciones oficiales del Avance 3 y ordenar lo necesario para preparar el repositorio.
- **Propuesta de IA, según el registro anterior:** lista con ramas `main` y `dev`, README, entregables de Unidad 1, bitácora, estructura de datos, `.gitignore` y `.env.example`.
- **Decisión humana declarada:** conservar una estructura mínima, el paso de `dev` a `main` mediante PR y la participación de más de un integrante; no inventar una aplicación ejecutable ni implementar anticipadamente la base de datos.
- **Verificación y límite:** la bitácora anterior afirmaba una comparación con las instrucciones oficiales, pero no adjuntaba una matriz ni el documento que permitiera repetirla. Esa comprobación histórica no puede darse por acreditada solo por esa frase. Sí se comprobó ahora la existencia de ambas ramas y del [PR #3](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/3), de `dev` a `main`, fusionado el 2 de octubre de 2026 en Chile.
- **Resultado:** entrega documental versionada. La estructura del repositorio acredita archivos y flujo de integración, no el cumplimiento exhaustivo de una rúbrica no consultada directamente.

## Uso 2 — Diseño preliminar de datos

- **Objetivo:** representar los conceptos del caso de uso mediante entidades y relaciones.
- **Instrucción, resumen histórico:** proponer la estructura a partir del Avance 2, sin agregar supuestos ajenos al caso.
- **Propuesta de IA, según el registro anterior:** `USUARIO`, `POZO`, `DATO_MONITOREO`, `EVENTO`, `EVIDENCIA`, `GESTION` y `TICKET`.
- **Decisión humana declarada:** usar `EVENTO.tipo_anomalia` en lugar de separar `EVENTO` y `ANOMALIA`; mantener `GESTION` separada para conservar el historial de acciones. El registro también aclaraba que el documento utilizado entonces reunía Avance 1 en páginas 1–2 y Avance 2 en las restantes. Esto se conserva como antecedente del archivo de trabajo de esa interacción, no como descripción de los PDF separados actuales.
- **Verificación actual:** el modelo permite seguir las relaciones pozo–dato, evento–evidencia, evento–gestión, usuario–gestión y evento–ticket. Esa correspondencia es verificable en el diagrama y el diccionario; no demuestra que todas las reglas del caso de uso estén resueltas.
- **Resultado:** modelo documental preliminar. La detección posterior de claves duplicadas y los pendientes de esta bitácora muestran que aceptar las entidades no bastaba para validar sus ejemplos y restricciones.

### Corrección humana comprobada: claves duplicadas de TICKET

El [commit `ad07121c`](https://github.com/felipeivan92/PROYECTOPOZOSAPP/commit/ad07121c066bc8f480b5ffccd6814f5602ee46dd) incorporó origen y referencia de datos, criterio de detección y plazo de gestión. Su diff también agregó ejemplos de tickets sin retirar los anteriores: quedaron **dos filas con `id_ticket = 9001` y dos con `id_ticket = 9002`**.

El [commit `36a2e595`](https://github.com/felipeivan92/PROYECTOPOZOSAPP/commit/36a2e595ed3f115c7b1de15df3536d61ace3d3d2), realizado por `felipeivan92` el 2 de octubre de 2026 en Chile, eliminó estas filas:

| id_ticket | id_evento | codigo_ticket eliminado | Estado |
|---|---|---|---|
| 9001 | 7001 | TK-2026-001 | Abierto |
| 9002 | 7002 | TK-2026-002 | Abierto |

Se conservaron `TICKET-EJ-001` y `TICKET-EJ-002`, ambos con estado `Generado`. El resultado comprobado es un ejemplo por clave primaria. No fue una limpieza de una base implementada.

**Origen de la atribución:** la retroalimentación docente aportada por Omar atribuye a Felipe la detección. El autor del commit y su diff respaldan la modificación; no permiten reconstruir la conversación ni el momento exacto de detección. No existe evidencia consultada que permita atribuir a la IA esa detección. Este caso muestra una corrección humana concreta que faltaba en la bitácora.

## Uso 3 — Preparación de archivos

- **Objetivo:** ordenar la primera entrega en GitHub.
- **Instrucción, resumen histórico:** preparar los archivos utilizando las instrucciones del Avance 3 y los avances del Equipo 7.
- **Propuesta de IA, según el registro anterior:** README principal, README de `src/`, bitácora, modelo preliminar, `.gitignore` y `.env.example`.
- **Decisión humana declarada:** conservar solo lo necesario, excluir credenciales reales y declarar el carácter preliminar de los datos.
- **Verificación:** el [PR #3](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/3) permite inspeccionar los cambios de entrega y sus intervenciones. Registra un comentario de conformidad de `purrutiaa` y una revisión `APPROVED` de `omarcarvajal95`; esta última aparece después de la hora de fusión, por lo que no se presenta como aprobación previa al merge.
- **Resultado y límite:** entrega documental integrada. La declaración histórica de exclusión de credenciales se conserva, pero esta revisión no constituye una auditoría de seguridad ni acredita una revisión completa de secretos.

## Uso 4 — Precisiones asociadas al Avance 1

- **Objetivo:** precisar problema, actores, ingreso de datos y definición de anomalías.
- **Instrucción, resumen histórico:** contrastar la retroalimentación del Avance 1 con README, caso de uso y modelo.
- **Propuesta de IA, según el registro anterior:** identificar quién experimenta el problema, cuándo ocurre, sus consecuencias, la evidencia disponible y reglas de detección.
- **Decisión humana declarada:** precisar roles y datos; conservar los avances ya evaluados como antecedentes históricos.
- **Verificación actual:** el [registro del Avance 1](../unidad1/retroalimentacion_avance1.md) distingue analista de Unisource, receptor de Codelco y supervisor, y describe ingreso CSV/Excel y anomalías. El README conserva la validación humana. El diff de `ad07121c` demuestra la incorporación de `origen_dato`, `referencia_origen`, `criterio_deteccion` y `fecha_hora_limite_gestion`.
- **Resultado y límite:** precisiones documentadas. Los archivos del propio equipo permiten contrastar consistencia interna; no reemplazan el correo docente original ni validan por sí solos el proceso operacional. No se atribuyen estas modificaciones a la evaluación formal del 30 de octubre.

## Uso 5 — Mejoras documentales del 18 de octubre

- **Objetivo histórico:** precisar indicadores, capas de la solución, herramientas y prioridades.
- **Instrucción, resumen histórico:** contrastar la retroalimentación disponible entonces con README, datos, documentación y pantallas.
- **Propuesta de IA, según el registro anterior:** indicadores medibles, separación entre conocimiento, automatización y registro, documentación de herramientas y priorización del roadmap.
- **Decisión humana declarada:** conservar mejoras existentes y agregar lo pendiente, manteniendo el alcance.
- **Verificación:** el [PR #5](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/5), titulado «Incorpora retroalimentación del Avance 3», fue fusionado el **18 de octubre de 2026**. El README actual contiene indicadores de tiempo de revisión, evidencia, trazabilidad y demora entre detección y revisión. La meta de trazabilidad del 100 % es una meta de diseño; no un resultado medido.
- **Resultado:** mejoras documentales integradas, con [herramientas](../herramientas.md), [roadmap](../roadmap.md) y [registro denominado retroalimentación del Avance 3](../unidad1/retroalimentacion_avance3.md).

**Aclaración cronológica:** se conserva el título histórico del PR y del archivo. Su existencia el 18 de octubre no demuestra que respondieran al correo formal recibido el 30 de octubre. La relación entre esa documentación previa y la evaluación posterior requiere aclaración del equipo. La versión anterior de esta bitácora no distinguía ambas fechas.

### Estado comprobado del PR #8

El [PR #8](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/8), abierto para actualizar Figma, sigue **abierto, como borrador y sin fusionar**, de `dev` hacia `main`, al revisar el 1 de noviembre. Aunque registra una aprobación histórica de Felipe, eso no equivale a una fusión.

Su diff actual incluye tres archivos y ya no se limita al enlace Figma: también contiene cambios en el modelo y en el README de Unidad 1. El enlace actualizado está en el README de wireframes de `dev`; el README principal conserva otro enlace. El equipo debe validar cuál es el definitivo y su acceso. Esta tarea no altera ese PR.

## Evaluación formal del Avance 3 y pendientes del modelo

Según los antecedentes proporcionados por Omar del correo **«Ingeniería Digital en Acción Vespertino: Avance 3, equipo 7 - Nota 5,9»**, del **30 de octubre de 2026**, la evaluación fue **5,9 (19,5/23 puntos)** y la bitácora obtuvo **1,5/3 puntos**. Se señaló la falta de prompts originales, evidencia de pensamiento crítico, registro de la corrección de Felipe y verificaciones reproducibles.

El correo original no se recuperó en la búsqueda realizada en la sesión disponible; estos datos se identifican como antecedentes aportados por el solicitante, pendientes de contraste directo con el correo. No se presenta el archivo de retroalimentación del 18 de octubre como copia de ese mensaje.

La siguiente revisión distingue el problema observado en la evaluación y lo que existe ahora. **No se modifica el modelo en esta tarea.**

| Observación | Estado comprobado y pendiente |
|---|---|
| Ausencia de UMBRAL | En `main` sigue ausente. En `dev` ya existe entidad, relación, diccionario y ejemplos, incorporados en el [commit 45e8b9de](https://github.com/felipeivan92/PROYECTOPOZOSAPP/commit/45e8b9de1585e4d4a76266641a0cc39240ccba78) del 1 de noviembre. Pendiente revisión humana e integración; su presencia documental no implica una tabla implementada. |
| EVIDENCIA.id_dato obligatorio para lecturas faltantes | Sigue obligatorio en `main`; en `dev` figura opcional desde el [commit 22560c66](https://github.com/felipeivan92/PROYECTOPOZOSAPP/commit/22560c66c008aa8e9871d96f68a611542215bf51) del 1 de noviembre. Pendiente validar cardinalidad, ejemplos e integración. |
| EVENTO.requiere_ticket obligatorio antes de decidir | Continúa como sí/no obligatorio. Pendiente representar una decisión aún no tomada y acordar cuándo se completa. No se adopta aquí una solución de diseño. |
| Estados de EVENTO frente a GESTION y TICKET | Los eventos 7001 y 7002 aparecen «En revisión» y «Pendiente», mientras las gestiones dicen «Ticket requerido» y existen tickets «Generado». Pendiente acordar reglas de transición y un ejemplo temporal coherente. |
| Listas sin catálogo y denominaciones inconsistentes | Pendiente definir valores permitidos para variables, prioridades, estados, acciones, resultados y orígenes, y uniformar nombres. Los ejemplos aislados no constituyen catálogos completos. |
| Coherencia de la evidencia de 7002 | En `dev`, DATO_MONITOREO 5002 registra cero y EVENTO 7002 indica «Lectura en cero», pero EVIDENCIA 8002 ahora describe ausencia de lectura. Pendiente separar ambos escenarios o corregir el ejemplo mediante otra revisión del modelo. |

Estos pendientes deben resolverse con criterios del caso de uso y revisión del equipo. No se inventan umbrales operacionales, decisiones del analista ni pruebas de ejecución.

## Uso 6 — Revisión actual de la bitácora con IA

**Fecha:** 1 de noviembre de 2026.  
**Herramienta:** ChatGPT en modo Work, con conector GitHub para consulta y Chrome conectado para las operaciones que requieran la sesión del usuario.

**Objetivo:** corregir únicamente esta bitácora, conservar el historial verificable y preparar una rama desde `dev` con PR para revisión.

**Instrucción disponible:** la solicitud actual de Omar está disponible en esta conversación. Extractos textuales:

> No inventes instrucciones textuales, fechas, conversaciones ni revisiones realizadas por integrantes.

> Agrega el registro de la revisión actual, identificando esta solicitud como una nueva interacción de IA y dejando pendiente la aprobación humana que todavía no haya ocurrido.

**Resumen del resto de la solicitud (no transcripción):** revisar ramas, PR, README, datos, Unidad 1 y commits; documentar los duplicados de TICKET, la evaluación y los pendientes; editar solo este archivo; crear rama, commit y PR hacia `dev`; verificar el guardado y no fusionar.

**Propuesta elaborada por la IA:** esta versión diferencia resúmenes de prompts, decisiones declaradas, evidencia del historial y validaciones pendientes. Reemplaza afirmaciones generales de verificación por fuentes concretas y límites de lo que permiten concluir.

**Decisiones humanas disponibles:** Omar autorizó el alcance, la rama y el PR. La aceptación del contenido por otro integrante **todavía está pendiente**. No se registra aprobación del equipo por anticipado.

**Verificación realizada en esta interacción:** lectura de la bitácora vigente, README, modelo de `dev`, sección de EVIDENCIA de `main`, documentos Markdown de Unidad 1, listado de sus PDF, estados de ramas y PR, diffs de los commits citados y PR #3, #5 y #8. La existencia de los PDF Avance 1 y 2 fue comprobada, pero no se realizó una nueva revisión de su contenido completo. No se utilizó una propuesta adjunta de bitácora como evidencia de hechos históricos.

**Fuentes independientes de la respuesta de IA:** diffs y metadatos de GitHub para cambios y fechas; antecedentes de evaluación aportados por Omar, con la limitación de acceso al correo indicada arriba. Los documentos del equipo se usan para consistencia interna, sin presentarlos como validación externa de la operación.

**Resultado documental:** versión propuesta para guardado en `docs/correccion-bitacora-ia`, mediante un commit que solo modifica `docs/bitacora-ia/bitacora_ia.md`, y PR hacia `dev`. El enlace y SHA resultantes quedarán en GitHub y en la entrega de esta interacción; este texto no anticipa una fusión ni una aprobación.

## Validación humana requerida antes de aprobar

- Contrastar con el correo original la nota, puntaje, fecha, observaciones y atribución a Felipe.
- Aclarar por qué los documentos del 18 de octubre se denominan retroalimentación del Avance 3; no cambiar las fechas del historial.
- Recuperar, si existen, prompts y respuestas originales de los usos 1–5. Incorporarlos como evidencia, sin reconstruirlos de memoria como citas.
- Revisar los pendientes del modelo en una tarea separada y validar el enlace Figma definitivo.
- Un integrante distinto del autor del PR debe revisar el diff, comprobar que solo cambió esta bitácora y registrar una revisión formal **Approve** si está conforme. Un comentario informal no sustituye esa revisión.

La asistencia de IA queda declarada. La responsabilidad de validar y aprobar esta documentación corresponde al Equipo 7.
### Cómo se verificó
Cada modificación fue contrastada con la retroalimentación docente y con los archivos actualmente versionados en GitHub, verificando que los cambios mantuvieran coherencia con el caso de uso y el alcance definido para el proyecto.


## Uso 6 - Revisión final del modelo y trazabilidad

### Objetivo

Hacer una última revisión del modelo de datos después de aplicar las observaciones de la profesora, la idea era comprobar que los ejemplos fueran coherentes entre sí y que se pudiera seguir un caso completo desde la medición de un pozo hasta la generación de un ticket.

### Prompt utilizado

Revisa nuestro proyecto PROYECTOPOZOSAPP después de las correcciones realizadas a partir de la retroalimentación de la profesora.

Queremos comprobar que el modelo de datos y los ejemplos sean coherentes de principio a fin, recorre un caso desde el pozo y su medición, pasando por el límite utilizado para detectar la anomalía, el evento, la evidencia y la gestión, hasta llegar al ticket.

Revisa especialmente las tablas POZO, UMBRAL, DATO_MONITOREO, EVENTO, EVIDENCIA, GESTION y TICKET.

Comprueba que:

- los límites utilizados para detectar anomalías estén realmente almacenados;
- una evidencia pueda registrarse aunque el problema sea un dato faltante;
- la decisión de generar un ticket ocurra después de la revisión del analista;
- los estados del evento sean coherentes con las gestiones y tickets existentes;
- los valores usados en los ejemplos coincidan con las listas definidas;
- los dos casos de ejemplo cuenten la misma historia en todas las tablas;
- desde un ticket sea posible reconstruir qué pozo, anomalía, evidencia y gestión le dieron origen.

No cambies automáticamente el modelo, mas bien indica primero las inconsistencias que encuentres y explica de forma simple por qué deberían corregirse. No inventes datos que no estén respaldados por los archivos del proyecto.

### Qué nos respondió la IA

La revisión mostró que los dos ejemplos ya se podían seguir prácticamente de principio a fin.

En el primer caso se pudo relacionar el pozo 101 con su límite de caudal de 0,60 L/s, una medición de 0,72 L/s, el evento de sobreflujo, la evidencia utilizada, la gestión realizada y el ticket generado.

En el segundo caso se revisó un dato faltante. Como la lectura de las 10:00 no existe, la evidencia puede registrar directamente esa ausencia sin tener que apuntar a un dato que no existe.

También aparecieron algunos detalles menores que todavía no coincidían entre sí, principalmente nombres utilizados en los ejemplos, una relación del modelo y una referencia antigua a `requiere_ticket` en la documentación de los wireframes.

### Qué aceptamos o corregimos

No aplicamos todo automáticamente. Primero revisamos si las observaciones tenían sentido con el modelo que ya habíamos definido.

Se corrigió el nombre Sobreflujo de caudal para utilizar el mismo término en todo el modelo.

También se ajustó la relación entre DATO_MONITOREO y EVIDENCIA, ya que en un caso de dato faltante puede existir una evidencia aunque no exista un registro de monitoreo asociado.

Además, se eliminó de la documentación de los wireframes una referencia antigua a `requiere_ticket`, porque después de las correcciones la decisión de generar un ticket queda asociada a la revisión y gestión realizada por el analista.

### Cómo lo comprobamos

Para revisar que las tablas realmente estuvieran relacionadas, seguimos manualmente los dos ejemplos.

Primer caso:

POZO 101 → UMBRAL 3001 → DATO_MONITOREO 5001 → EVENTO 7001 → EVIDENCIA 8001 → GESTION 8501 → TICKET 9001

Segundo caso:

POZO 102 → lectura esperada de las 10:00 ausente → EVENTO 7002 → EVIDENCIA 8002 sin id_dato → GESTION 8502 → TICKET 9002

Con este recorrido pudimos comprobar que desde el ticket se puede volver al evento que lo originó y desde ahí identificar el pozo, la evidencia y la gestión realizada.

## Uso 7 - Revisión de sesgo de la prueba de usuarios

### Objetivo

Revisar las tareas y preguntas preparadas para el Avance 6 antes de utilizarlas, principalmente para comprobar que no estuvieran guiando a las personas hacia la respuesta esperada por el equipo.

### Prompt utilizado

Revisa los archivos `docs/prueba-usuarios.md` y `docs/pauta-validacion.md` del Avance 6 de Aqua Trace.

Quiero comprobar que la prueba de usuarios no esté guiando a los participantes hacia la respuesta que esperamos.

Revisa específicamente:

- que las tareas no indiquen qué botón, pantalla o recorrido debe utilizar la persona;
- que los escenarios no adelanten cuál debería ser la decisión correcta;
- que las preguntas de contexto se refieran a experiencias pasadas y no a opiniones hipotéticas;
- que los criterios de éxito sean observables durante la prueba;
- que los umbrales estén definidos antes de ejecutar las sesiones;
- que la pauta completa pueda realizarse en menos de 20 minutos;
- que el consentimiento explique qué se registra, para qué se utiliza, quién tendrá acceso y cuánto tiempo se conservará;
- que la prueba pueda mostrar que una hipótesis del equipo es incorrecta.

No reescribas automáticamente los documentos. Primero indica qué partes podrían introducir sesgo, ser ambiguas o no cumplir la pauta, y explica de manera simple por qué.

### Respuesta obtenida

La revisión no detectó problemas importantes en la estructura de la prueba.

Las tareas 1 y 2 no indican botones, pantallas ni recorridos y permiten que la persona decida cómo avanzar. Las preguntas de contexto también se encuentran formuladas sobre situaciones pasadas y no sobre opiniones hipotéticas.

Los criterios de éxito pueden observarse durante la sesión y los umbrales quedaron definidos antes de realizar las pruebas. La duración planificada es de 19 minutos y el consentimiento informa qué se registrará, para qué se utilizará la evidencia, quién tendrá acceso y durante cuánto tiempo se conservará.

Se detectó un detalle en la tercera tarea. El escenario indicaba previamente que el evento contaba con antecedentes suficientes, lo que podía entregar una pista sobre la condición del caso antes de que la persona realizara la tarea.

### Qué aceptamos y qué corregimos

El equipo consideró válida la observación sobre la tercera tarea.

Se eliminó del escenario la frase que indicaba que el evento contaba con antecedentes suficientes. De esta manera, la persona recibe solamente el contexto necesario y debe interpretar por sí misma la información presentada en el prototipo.

No se modificaron las tareas 1 y 2 porque en la revisión no se identificaron indicaciones sobre botones, pantallas o decisiones esperadas.

### Cómo lo verificamos

Después del ajuste se volvieron a leer las tres tareas considerando qué información recibiría una persona que no conoce el diseño del prototipo.

Se comprobó que:

- ninguna tarea indica qué botón utilizar;
- no se menciona la pantalla a la que debe dirigirse;
- la segunda tarea no informa previamente si la evidencia es suficiente o insuficiente;
- la tercera tarea ya no indica previamente cuál es la condición de los antecedentes;
- las preguntas de contexto se refieren a experiencias anteriores;
- los umbrales permanecen definidos antes de ejecutar la prueba;
- y la suma de los tiempos de la pauta se mantiene en 19 minutos.

Con esta revisión se buscó que la prueba permita observar dificultades reales y no únicamente confirmar el recorrido esperado por el equipo.

## Uso 8 - Revisión de las observaciones del Avance 5 sobre el prototipo

### Objetivo

Ordenar las observaciones de la profesora sobre el Avance 5 en una lista clara de los cambios que había que hacer en Figma. Como el archivo tenía muchas pantallas, se quiso saber con exactitud qué modificar en cada una, por ejemplo cambiar el color de los botones hasta llegar a 4,5:1 de contraste y volver a medir.

### Prompt utilizado

Por favor, revisa el archivo PDF de nuestro wireframe y las observaciones enviadas por la profesora sobre el Avance 5: [Insertar aquí las observaciones de la profesora] El objetivo de esta revisión es estructurar con claridad los cambios exactos que debo realizar en Figma, ya que son muchas pantallas y necesito saber qué modificaciones considerar.

(En el lugar indicado entre corchetes se pegó el correo de la profesora con sus observaciones del Avance 5.)

### Qué nos respondió la IA

La IA ordenó las observaciones de la profesora en una lista de cambios concretos para Figma: qué pantallas eliminar (inicio de sesión, recuperación de contraseña, inicio, perfil de usuario, seguimiento del ticket y cierre de sesión), qué estados agregar (carga, vacío y error del formulario), qué etiquetas pasar a lenguaje del analista, qué color de acción unificar y qué botones cambiar de color hasta llegar a 4,5:1 de contraste para luego volver a medir.

### Qué aceptamos o corregimos

La IA sugirió ideas, pero las decisiones las tomó el equipo. Se mantuvo en el prototipo únicamente la información que el analista de monitoreo había indicado que necesitaba. Se eliminaron las pantallas sin historia de usuario, se agregaron los estados y el error del formulario, se redactaron las etiquetas en lenguaje del analista y se unificó el color de acción en un solo azul.

### Cómo lo comprobamos

Se compararon los cambios con el correo de la profesora, punto por punto, y se recorrió el prototipo para comprobar que cada camino alternativo se pudiera seguir.

Los textos de las secciones de contraste, sistema mínimo y actualización de `etica.md` y `prototipo.md` se redactaron con apoyo de la IA, a partir de las mediciones y de lo que el equipo describió, y el equipo los revisó antes de subirlos.

Para el contraste se pidió a la IA medir los colores de los botones en la exportación del prototipo. Midió 2,54:1 para el texto blanco sobre el turquesa anterior, cifra que coincide con el 2,5:1 que había medido la profesora. Después del cambio, el azul de acción dio 6,70:1, sobre el mínimo de 4,5:1.

## Uso 9 - Desarrollo, revisión y despliegue de la PoC (Avance 7)

### Objetivo

Apoyar la construcción, revisión y publicación de la prueba de concepto (PoC) correspondiente al Avance 7, procurando que una gestión recorriera de manera completa y verificable la interfaz, el backend y la base de datos (`pantalla → backend → validación → base de datos → respuesta visible`), asegurando que los casos inválidos fueran rechazados antes de persistir.

### Prompt / Encargo entregado al agente de IA

Se entregó un encargo estructurado (Contexto, Intención, Restricciones y Verificación solicitada) para trabajar sobre el repositorio `PROYECTOPOZOSAPP` tomando como camino delgado el registro de una gestión sobre una anomalía con respaldo suficiente:

* **Contexto:** Aqua Trace apoya el monitoreo y trazabilidad de anomalías en pozos. Para el Avance 7 se requería demostrar una única acción completa de punta a punta, con persistencia real y respuesta visible (folio asociado al evento), incorporando además las observaciones previas de la profesora respecto a mensajes de error en formularios, lenguaje de etiquetas y contraste visual.
* **Intención:** construir y comprobar un camino delgado que permitiera seleccionar un evento ficticio, registrar acción, resultado de revisión y comentario, validar en backend, persistir en base de datos, devolver un folio visible y comprobar al menos un caso exitoso y casos de error.
* **Restricciones:** utilizar únicamente datos ficticios; mantener credenciales fuera del repositorio mediante variables de entorno; no depender solo de validaciones en frontend; bloquear eventos sin respaldo suficiente; exigir comentario obligatorio de máximo 300 caracteres; mantener fuera del alcance carga de archivos, autenticación real, detección automática o emisión real de tickets; publicar desde `main` con acceso público sin inicio de sesión; y asegurar reproducibilidad desde el `README.md`.
* **Verificación solicitada:** probar caso exitoso (`7001`), comentario vacío, bloqueo de evento sin respaldo (`7002`), persistencia real en base de datos, devolución de folio, URL pública operativa, ausencia de secretos en el repo, ejecución local (`npm run dev`), pruebas automatizadas (`npm test`) y consistencia visual con `docs/prototipo.md`.

### Respuesta obtenida

La IA generó la estructura completa del camino delgado en el repositorio:

- **Frontend:** `src/public/index.html`, `src/public/app.js`, `src/public/estilo.css` y `src/public/decisiones.js` (lista compartida de combinaciones válidas entre acción y resultado).
- **Backend y validación:** `src/gestion.mjs` (reglas de negocio, validación de longitud y respaldo) y `api/gestion.mjs` (función serverless para Vercel).
- **Persistencia y datos ficticios:** `src/datos.sql` (esquema `evento` y `gestion` con los casos `7001` con respaldo suficiente y `7002` sin respaldo suficiente) y `src/local.mjs` (servidor local con SQLite para pruebas sin dependencias externas).
- **Configuración y pruebas:** `vercel.json`, `.env.example`, `.gitignore`, `package.json` y `src/gestion.test.mjs` (pruebas automatizadas).

Para el evento `7001`, el flujo permite registrar una gestión válida, persistirla y devolver un folio visible. Para el evento `7002`, el sistema mantiene el estado `Pendiente` y bloquea el registro por falta de respaldo suficiente.

### Qué aceptamos y qué corregimos (Decisiones y criterio crítico del equipo)

Ante las observaciones previas de la profesora sobre la necesidad de evidenciar criterio propio y no aceptar automáticamente las salidas de la IA, el equipo tomó y documentó las siguientes decisiones técnicas y de diseño durante esta etapa:

1. **Delimitación estricta del alcance (camino delgado):** aceptamos mantener una única acción funcional de punta a punta en lugar de abarcar múltiples pantallas o funciones incompletas. Se rechazó incorporar carga de archivos, detección automática, autenticación real o generación efectiva de tickets, manteniéndolos fuera de la PoC para no comprometer la trazabilidad ni la calidad del flujo principal.
2. **Validación obligatoria en el servidor (no confiar solo en el navegador):** aunque el frontend deshabilita controles o valida campos, el equipo exigió y verificó que `src/gestion.mjs` y `api/gestion.mjs` validen de forma independiente el método HTTP, formato JSON, existencia del evento, folio, compatibilidad entre acción y resultado, obligatoriedad y tope de 300 caracteres del comentario, y suficiencia de respaldo antes de ejecutar cualquier `INSERT`, evitando bypass mediante peticiones directas al endpoint.
3. **Resguardo de credenciales y separación de entornos:** se rechazó incluir cadenas de conexión o tokens en el código fuente o en commits. Las credenciales de producción (`TURSO_DATABASE_URL` y `TURSO_AUTH_TOKEN`) se configuraron exclusivamente en Vercel; `.env.example` conserva solo los nombres de las variables y `.gitignore` excluye archivos `.env` y bases locales `.sqlite`.
4. **Corrección en el orden de inicialización de la base de datos en Turso:** durante la puesta en marcha en Turso, el equipo detectó que la ejecución conjunta inicial de sentencias SQL no creaba las tablas esperadas antes de insertar datos. Se corrigió el procedimiento ejecutando primero la creación de tablas (`evento` y `gestion`) y posteriormente la inserción de los registros ficticios de prueba (`7001` y `7002`).
5. **Ajuste de etiquetas de interfaz y vinculación de errores de formulario:** siguiendo la retroalimentación docente previa sobre el prototipo, se reemplazaron etiquetas genéricas por términos propios del flujo del analista y se vinculó el mensaje de error del comentario (`Escribe por qué tomaste esta decisión.`) directamente al campo correspondiente en lugar de mostrar un aviso genérico.
6. **Depuración de la secuencia de pruebas funcionales:** durante las pruebas manuales, el equipo distinguió un error provocado por una combinación inválida de acción/resultado de la prueba específica de comentario vacío, ajustando el orden de selección en la prueba para verificar de manera aislada el mensaje exacto de comentario obligatorio.
7. **Corrección de inconsistencia visual y contraste accesible:** durante la revisión contra `docs/prototipo.md`, el equipo detectó que la implementación inicial de la PoC utilizaba `#0B586C` en el botón principal, contradiciendo el color `#1D4ED8` definido en el sistema de diseño del prototipo. Se corrigió `src/public/estilo.css` para unificar el color de acción en `#1D4ED8` sobre fondo `#f0f5f7`, verificando un contraste de **6,70:1** con texto blanco (superior al umbral WCAG AA de **4,5:1**).

### Cómo lo verificamos

1. **Entorno local y pruebas automatizadas:** se ejecutaron `npm test` (validando guardado exitoso, idempotencia por folio, rechazos por comentario vacío o >300 caracteres, bloqueo por respaldo insuficiente y manejo de fallos de conexión) y `npm run dev` sobre SQLite local sin credenciales externas.
2. **Despliegue y persistencia en producción (Turso + Vercel):** se verificó el despliegue público desde `main` en `https://proyecto-pozos-app.vercel.app` sin requerir inicio de sesión, ejecutando tres escenarios comprobables:
   - **Caso exitoso (Evento `7001`):** selección de acción y resultado compatibles con comentario válido; generación de folio visible en pantalla y comprobación directa en Turso mediante `SELECT * FROM gestion;` confirmando la persistencia real del registro.
   - **Validación de comentario vacío (Evento `7001`):** envío con combinación válida de acción/resultado y comentario vacío; rechazo en backend y despliegue del mensaje `Escribe por qué tomaste esta decisión.`.
   - **Bloqueo por respaldo insuficiente (Evento `7002`):** selección del evento `7002`; despliegue de estado `Pendiente`, mensaje `Se requieren antecedentes adicionales para continuar.` y bloqueo de guardado.
3. **Auditoría visual y de repositorio:** se verificó en el CSS desplegado la aplicación de `#1D4ED8` en el botón de acción principal y `#f0f5f7` en el fondo, así como la ausencia de credenciales reales en el historial de Git.
4. **Evidencia audiovisual:** se grabó un video de demostración con pantalla y voz sincronizada recorriendo el acceso público a la PoC, el registro exitoso del evento `7001` con su folio, el rechazo por comentario vacío y el bloqueo del evento `7002`.

### Resultado

La PoC quedó operativa y verificada en `https://proyecto-pozos-app.vercel.app`, demostrando de extremo a extremo el flujo `pantalla → backend → validación → base de datos → respuesta visible`. El caso válido (`7001`) persiste en Turso asociado a un folio único, los casos inválidos o sin respaldo (`7002`) son rechazados antes de escribir en la base, los datos son íntegramente ficticios y las decisiones humanas de diseño, seguridad y alcance quedaron trazadas en el repositorio.

Uso 10 - Validación con usuarios del MVP, sistematización de hallazgos y priorización MoSCoW (Avance 9)

Objetivo
Sistematizar la tabulación de observaciones y respuestas de las cinco sesiones de validación realizadas con profesionales de Unisource Ingeniería, documentar los hallazgos agrupados en `docs/validacion.md` (anonimizando identidades) y estructurar la priorización de mejoras en el tablero MoSCoW.

Prompts principales utilizados
Se utilizaron dos instrucciones principales de apoyo para ordenar y documentar los resultados obtenidos en las pruebas:
1. Sistematización preliminar de la tabulación de resultados y registro de incidencia técnica en P02:
   «esta es la tabulación de los datos. Mencionar que en el caso de [Participante P02], erróneamente olvidé activar el micrófono, por ende mi voz nunca se escucha en el video, pero lo más importante son las respuestas del usuario, ya que la prueba fue la misma para todos. Podrías tener esa consideración. aparte menciona que fue a las 10:00 AM y no se pudo volver a grabar la prueba. hazme un análisis de la tabulación de datos, mencionando lo ocurrido con el usuario 02»
2. Estructuración de reporte técnico para el repositorio:
   «podrías documentar todo este analisis, en un archivo .md para poder subirlo a github»

Qué nos respondió la IA
- A partir de la planilla de tabulación de los 5 participantes (`P01`–`P05`), ordenó los resultados separando comportamientos observados de percepciones declaradas, redactó una nota metodológica sobre la ausencia de audio del facilitador en la sesión `P02` y agrupó los patrones recurrentes en tres hallazgos principales (`H-01` sobre fricción conceptual en el evento `7002` sin respaldo, `H-02` sobre ausencia de guía explícita ante bloqueos y `H-03` sobre visibilidad de identidad y autoría en el historial).
- Elaboró una propuesta inicial de `docs/validacion.md` junto con una clasificación preliminar de mejoras bajo el esquema MoSCoW (`Must Have`, `Should Have`, `Could Have` y `Won't Have`).

Qué aceptamos y qué corregimos (Decisiones y criterio crítico del autor)
La IA asistió en el ordenamiento inicial de los datos, pero la planificación, la ejecución en terreno, las decisiones metodológicas y los ajustes documentales definitivos fueron realizados directamente por el autor (**Pablo Urrutia Albornoz**):
1. Diseño y conducción operacional de las sesiones: se ejecutaron las 5 sesiones de 20 minutos de forma individual mediante **Google Meet**, asumiendo personalmente el rol de facilitador y registrador diferido sobre las grabaciones para ajustarse a la disponibilidad horaria de los participantes de Unisource Ingeniería y evitar intimidarlos durante la prueba.
2. Criterio de validez metodológica ante incidente de audio en `P02`: al detectar que durante la sesión `P02` (realizada a las 10:00 AM) el micrófono del facilitador permaneció desactivado por error y confirmar que el participante no contaba con horario laboral para repetirla, se decidió conservar la sesión como evidencia válida, fundamentando que el guion aplicado fue idéntico al de toda la muestra y que la grabación conserva íntegras tanto la interacción en pantalla como todas las respuestas verbales del usuario.
3. Corrección y alineación estricta de `docs/validacion.md` con la pauta ejecutada: se auditó el borrador generado por la IA y se corrigieron manualmente el canal de convocatoria (Google Meet), la estructura de roles (facilitador único) y la tabla real de ejecución de sesiones para asegurar consistencia total entre la pauta aplicada, las grabaciones y el informe versionado en GitHub.
4. Criterio de agrupación y priorización MoSCoW: se mantuvo la regla de considerar hallazgos estructurales únicamente a los patrones repetidos en 3 o más participantes (`H-01` en 5/5, `H-02` en 4/5 y `H-03` en 4/5). Bajo este criterio, se priorizó como *Must Have* la retroalimentación explícita ante eventos sin respaldo (`7002`) y se descartó (*Won't Have*) la generación automática de tickets sin respaldo sugerida aisladamente por `P01`, preservando la regla de negocio central del sistema.
5. Anonimización total y resguardo de confidencialidad: aunque las planillas internas de tabulación y consentimientos contenían nombres reales para control administrativo, se eliminó toda información personal identificable antes de publicar `docs/validacion.md` en GitHub, reemplazándola por los códigos `P01` a `P05` y resguardando consentimientos firmados y videos exclusivamente en Google Drive institucional.

Cómo lo verificamos
- Se contrastó fila por fila la planilla de tabulación de los cinco participantes (`P01`–`P05`) contra el contenido de `docs/validacion.md`, comprobando que cada frecuencia (`5/5`, `4/5`) y evidencia citada correspondiera fielmente a lo registrado en las sesiones.
- Se verificó mediante lectura completa de `docs/validacion.md` y de los archivos a integrar en la rama `avance9/validacion-usuarios` que no existiera ningún nombre real de participante, correo personal, firma ni archivo de video dentro del repositorio GitHub.
- Se comprobó la correspondencia directa entre los códigos de hallazgos (`H-01`, `H-02`, `H-03`) documentados en `docs/validacion.md` y las tarjetas creadas en el tablero MoSCoW de GitHub Projects.
