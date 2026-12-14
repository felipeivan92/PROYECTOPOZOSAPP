# Validación con Usuarios · MVP Aqua Trace (Avance 9)

* **Proyecto:** Aqua Trace (`https://proyecto-pozos-app.vercel.app`)
* **Asignatura / Institución:** Facultad de Ingeniería – Universidad de Santiago de Chile (FING-USACH)
* **Equipo:** Equipo N° 7
* **Rama de trabajo:** `avance9/validacion-usuarios` → `avance9/validacion-mvp`
* **Respaldo institucional (Privado – Drive USACH):**
  * Consentimientos y grabaciones resguardados en el entorno institucional, según lo informado por el facilitador.
  * Acceso reservado a las personas autorizadas.
  * Las referencias públicas utilizan exclusivamente códigos anonimizados P01 a P05.
  * No se publica el enlace directo a la carpeta de evidencias privadas.

* **Tablero de priorización MoSCoW:** [Priorización MoSCoW · Aqua Trace](https://github.com/users/purrutiaa/projects/1)

---

## 1. Objetivo de la Validación

Evaluar la usabilidad, claridad de la interfaz y comprensión de las reglas de negocio del Producto Mínimo Viable (MVP) de **Aqua Trace** desplegado en producción (`https://proyecto-pozos-app.vercel.app`), observando cómo usuarios reales del proceso operacional ejecutan el flujo principal de revisión, validación y trazabilidad de gestiones sobre anomalías de pozos.

---

## 2. Metodología, Muestra y Planificación Real Ejecutada

### 2.1 Perfil y convocatoria de participantes
* **Perfil objetivo:** Analistas de monitoreo y profesionales operacionales familiarizados con el seguimiento de pozos y gestión de incidencias.
* **Organización de origen:** Unisource Ingeniería.
* **Canal formal de convocatoria:** Gestión directa a través de sesiones individuales por **Google Meet**.
* **Tamaño de muestra:** 5 participantes (`P01` a `P05`), priorizando el perfil usuario principal según los criterios acordados para esta etapa y resguardando su confidencialidad mediante anonimización en este repositorio.
* **Condiciones de prueba:** Cada participante operó con una cuenta ficticia individual de rol **Analista** (`cuenta prueba 1` a `cuenta prueba 5`) y datos estrictamente de prueba, previo envío y firma del consentimiento informado institucional (resguardado en Drive USACH).

### 2.2 Planificación de sesiones y roles asignados
Las 5 sesiones tuvieron una duración estimada de 20 minutos cada una bajo protocolo de observación no intrusiva (sin indicar nombres de botones ni entregar pistas durante las tareas), con registro levantado a partir de las grabaciones individuales:

| Sesión | ID Participante | Perfil / Cargo Operacional | Perfil de cuenta en prueba | Facilitador responsable | Duración estimada |
| :---: | :---: | :--- | :--- | :--- | :---: |
| 1 | **P01** | Ingeniero Soporte de Datos | Analista (cuenta prueba 1) | Pablo Urrutia Albornoz | 20 min |
| 2 | **P02** | Analista | Analista (cuenta prueba 2) | Pablo Urrutia Albornoz | 20 min |
| 3 | **P03** | Ingeniero | Analista (cuenta prueba 3) | Pablo Urrutia Albornoz | 20 min |
| 4 | **P04** | Ingeniera | Analista (cuenta prueba 4) | Pablo Urrutia Albornoz | 20 min |
| 5 | **P05** | Analista | Analista (cuenta prueba 5) | Pablo Urrutia Albornoz | 20 min |

### 2.3 Nota metodológica y limitación de registro (Sesión P02)
* **Incidente técnico:** Durante la ejecución de la sesión correspondiente al participante **`P02`** (realizada a las **10:00 AM** por Google Meet), el micrófono del facilitador permaneció desactivado por error durante toda la grabación, por lo que las indicaciones orales del evaluador no quedaron registradas en la pista de audio del video.
* **Justificación de validez metodológica:** Por disponibilidad horaria laboral del participante, no fue posible repetir la sesión. No obstante, el registro conserva plena validez evaluativa dado que:
  1. El guion y las tres tareas aplicadas fueron estrictamente idénticos a los del resto de las sesiones (`P01`, `P03`, `P04`, `P05`).
  2. **Tanto la pantalla compartida como el audio con todas las verbalizaciones, dudas y respuestas del participante `P02` quedaron íntegramente registrados**, permitiendo auditar su comportamiento real en la interfaz y sus respuestas en la encuesta de cierre.

---

## 3. Resultados Consolidados por Tarea (Observado vs. Declarado)

| Tarea Evaluada | Tasa de Éxito | Comportamiento Observado (Hechos) | Percepción Declarada (Citas / Síntesis) |
| :--- | :---: | :--- | :--- |
| **Tarea 1:** Revisión y registro de gestión en evento respaldado (`7001 – Sobreflujo de caudal`) | **5 / 5 (100 %)** completada sin asistencia | Los 5 participantes iniciaron sesión con sus credenciales de prueba, ubicaron el evento `7001`, seleccionaron *Validar evento* y *Ticket requerido*, redactaron una observación válida y guardaron el registro. (`P05` inició con sesión activa previa, por lo que se le indicó cerrar sesión y partir desde cero; asimismo solicitó confirmación de si estaba correcto, manteniéndose la regla de no intervención). | Valoraron positivamente la claridad de la información del evento `7001`, la visualización directa de datos de caudal y la estructura ordenada por pestañas para escalar la gestión (`P01`, `P03`, `P04`, `P05`). `P01` sugirió que registrar como *"sin ticket"* también genere un folio de respaldo ordenado. |
| **Tarea 2:** Comprensión de restricción en evento sin respaldo suficiente (`7002 – Dato faltante`) | **5 / 5 (100 %)** bloqueado por regla de negocio *(con alta fricción UX)* | Ningún participante pudo registrar una gestión. Todos detuvieron la tarea al notar que el formulario/menú de acción no se desplegaba: `P01` identificó y leyó la alerta roja de datos faltantes; `P03` intentó escribir y detuvo la tarea al ver el bloqueo; `P04` desplazó la barra vertical arriba y abajo buscando opciones de registro; `P05` verificó que los menús no se desplegaban y dio por concluida la tarea. | Aunque 4/5 participantes comprendieron que el bloqueo obedecía a la falta de antecedentes (`P01`–`P04`), **5/5 experimentaron duda o confusión operativa** sobre cómo proceder. `P01` lo calificó como una *"contradicción y loop infinito"* al no poder dejar observación ni escalar la falta de datos; `P02` señaló que sin parámetros/márgenes no tenía cómo comparar; `P03` creyó inicialmente que el sistema estaba bloqueado; `P04` indicó falta de claridad sobre si podía continuar; y **`P05` declaró explícitamente haber asumido que se trataba de un error de la aplicación**. |
| **Tarea 3:** Consulta de trazabilidad y cierre de sesión | **5 / 5 (100 %)** completada | Todos verificaron su gestión registrada en el listado: `P01` la identificó mediante el número de ticket; `P03` presionó *Actualizar* para confirmar la persistencia; `P04` y `P05` utilizaron el filtro de estados para comprobar el registro. Posteriormente cerraron sesión (`P02`, `P04` y `P05` consultaron verbalmente si restaba alguna acción antes de cerrar). | `P01` y `P04` advirtieron que en la tabla de gestiones registradas **no se visualiza el nombre del usuario responsable** (solo el código/ticket), lo que dificulta la búsqueda ante un alto volumen diario de eventos. |

---

## 4. Hallazgos Agrupados (Patrones en ≥ 3 Participantes)

Siguiendo el criterio de consolidación del estudio, se agruparon las dificultades y patrones observados en **tres o más participantes**:

### Hallazgo `H-01` · Ambigüedad operativa e interpretación errónea ante el bloqueo del evento sin respaldo (`7002`)
* **Frecuencia:** **5 / 5 participantes** (`P01`, `P02`, `P03`, `P04`, `P05`).
* **Severidad:** **Alta (3/3 – Bloqueante de comprensión operativa)**.
* **Referencia temporal en grabaciones:** Ejecución de Tarea 2 (tramo intermedio de cada sesión, aprox. `04:30 – 09:00`).
* **Evidencia observada vs. declarada:**
  * *Observado:* Los participantes inspeccionan la pantalla buscando controles habilitados (`P04` hace *scroll* repetido; `P03` intenta interactuar con campos bloqueados; `P05` prueba desplegar ítems) y abandonan la tarea por ausencia de acción disponible.
  * *Declarado:* `P01` señala que impedir el registro cuando faltan antecedentes genera un *"loop infinito"* donde la anomalía nunca es escalada ni vista por un encargado; `P03` pensó que el sistema estaba trabado; `P05` asumió que era un **fallo técnico de la aplicación**.

### Hallazgo `H-02` · Ausencia de retroalimentación prominente (modal/instructivo) que guíe el cierre o flujo alternativo ante restricciones
* **Frecuencia:** **4 / 5 participantes** (`P01`, `P02`, `P04`, `P05`).
* **Severidad:** **Media-Alta (2/3 – Dificultad moderada)**.
* **Referencia temporal en grabaciones:** Transición entre Tarea 2 y Tarea 3 / cierre de sesión (aprox. `07:00 – 13:00`).
* **Evidencia observada vs. declarada:**
  * *Observado:* Ante estados restrictivos o al finalizar una tarea, los usuarios dudan si el proceso concluyó (`P02`, `P04` y `P05` consultan al facilitador si deben ejecutar pasos adicionales).
  * *Declarado:* `P01`, `P04` y `P05` coinciden en proponer un **aviso emergente (*pop-up*), ventana modal o instructivo explícito** dentro de la plataforma que explique por qué no se puede continuar en el evento `7002` y cuál es la acción operacional esperada.

### Hallazgo `H-03` · Baja visibilidad de identidad del usuario activo y trazabilidad por autor en el historial de gestiones
* **Frecuencia:** **4 / 5 participantes** (`P01`, `P03`, `P04`, `P05`).
* **Severidad:** **Media (2/3 – Dificultad moderada en operación diaria)**.
* **Referencia temporal en grabaciones:** Ejecución de Tarea 3 (tramo final de cada sesión, aprox. `09:30 – 14:30`).
* **Evidencia observada vs. declarada:**
  * *Observado:* `P01` depende exclusivamente del folio para reconocer su gestión; `P03` recarga manualmente la vista para confirmar que el dato se guardó; `P04` y `P05` recorren los filtros de estado para validar la persistencia.
  * *Declarado:* `P01` y `P04` solicitan incorporar el **nombre/perfil del usuario conectado** en la cabecera superior (junto a *Cerrar sesión*), añadir la **columna de usuario responsable** en la tabla resumen de gestiones y habilitar un **filtro por usuario** para operar con altos volúmenes diarios.

---

## 5. Insights Clave (Afirmaciones Accionables)

1. **Los analistas comprenden el flujo de registro sobre eventos respaldados (`7001`), pero interpretan el bloqueo silencioso del evento sin respaldo (`7002`) como un error del sistema o callejón sin salida operacional**, debido a que la interfaz deshabilita las acciones sin presentar una explicación prominente sobre el motivo normativo ni el protocolo alternativo a seguir.
2. **La ausencia de identificación visible del usuario autenticado y de autoría en la tabla de gestiones reduce la confianza en la trazabilidad**, obligando a los analistas a memorizar folios o refrescar manualmente la pantalla para confirmar que su registro quedó asociado a su cuenta.
3. **La estructura visual y la organización por pestañas del MVP resultan intuitivas y autodescriptivas para el flujo principal**, permitiendo que el 100 % de los usuarios complete el ciclo de validación y consulta en el primer intento sin capacitación previa.
4. **La visualización de parámetros de referencia o tendencias en línea del caudal aumentaría la autonomía del analista**, facilitando el contraste técnico antes de decidir el escalamiento de un ticket (oportunidad identificada por `P02` y `P05`).

---

## 6. Propuestas de Mejora y Priorización MoSCoW

Las siguientes mejoras se vinculan directamente con los hallazgos de la validación y corresponden exactamente a las tarjetas del tablero público **[Priorización MoSCoW · Aqua Trace](https://github.com/users/purrutiaa/projects/1)**:

| ID Mejora | Título de la Mejora Propuesta | Hallazgo Vinculado | Categoría MoSCoW | Criterio de Priorización del Equipo |
| :---: | :--- | :---: | :---: | :--- |
| **M-01** | **Aviso explícito y guía de acción ante evento sin respaldo (`7002`)** (banner o modal explicando el motivo del bloqueo y el paso operacional siguiente). | `H-01` (5/5) · `H-02` (4/5) | **Must Have** | Severidad alta (5/5 afectados); evita que el usuario confunda una regla de negocio crítica con un fallo de software. |
| **M-02** | **Identidad de usuario activo en cabecera, autoría en tabla de gestiones y filtro por analista** (con confirmación visual inmediata). | `H-03` (4/5) | **Should Have** | Mejora la trazabilidad diaria y elimina la necesidad de memorizar folios o refrescar manualmente (`P01`, `P03`–`P05`). |
| **M-03** | **Visualización de umbrales/márgenes de referencia y gráfica de caudal en línea** en el detalle del evento. | Retroalimentación `P02`, `P05` | **Could Have** | Aporta contexto técnico antes de emitir el ticket, pero requiere integración histórica fuera del alcance inmediato del MVP. |
| **M-04** | **Generación automática de ticket o folio para eventos sin respaldo o sin ticket**. | Retroalimentación `P01` | **Won't Have** | Contradice la regla de negocio fundamental del sistema (impedir registros o tickets sin evidencia mínima validada). |

---

## 7. Registro de Retroalimentación Entregada a Participantes

Al finalizar cada sesión (Etapa C del guion), el facilitador agradeció la participación y entregó la siguiente retroalimentación aclaratoria de forma anonimizada:

* **P01:** Se agradeció su análisis detallado sobre la trazabilidad de folios *"sin ticket"* y la necesidad de visualizar el perfil de usuario. Se le aclaró que el bloqueo del evento `7002` responde intencionalmente a una regla de negocio que impide registrar gestiones sin evidencia respaldada, y que su observación sobre el *"loop infinito"* será incorporada como mejora de comunicación en la interfaz.
* **P02:** Se agradeció su participación y observaciones respecto a la necesidad de contar con parámetros y márgenes de referencia del pozo. Se le confirmó que el comportamiento del evento `7002` corresponde a una restricción deliberada del sistema ante datos faltantes y no a una falla de su ejecución.
* **P03:** Se agradeció su retroalimentación sobre la claridad de las pestañas y su sugerencia de incorporar un banco de errores frecuentes. Se le explicó que la imposibilidad de escribir en el evento `7002` obedece a la validación automática de antecedentes previos.
* **P04:** Se agradeció su sugerencia de mostrar el usuario activo en la esquina superior derecha y en la tabla de gestiones. Se le confirmó que había completado correctamente las tres tareas, explicándole el motivo normativo del bloqueo en el caso `7002`.
* **P05:** Se agradeció su valoración sobre la claridad del enlace directo a la revisión de caudal y su propuesta de incorporar una gráfica en línea. Se le aclaró que el bloqueo de los menús en el evento `7002` no correspondía a un error de la aplicación, sino a una restricción deliberada por falta de respaldo documental.

---

## 8. Lista de Verificación de Privacidad y Cumplimiento (Avance 9)

* [x] Todos los participantes están anonimizados estrictamente como `P01` a `P05` (sin nombres reales, RUT ni correos personales en este repositorio).
* [x] Los 5 consentimientos informados firmados y las 5 grabaciones de sesión están resguardados exclusivamente en el Google Drive institucional USACH.
* [x] Documentada la incidencia de audio del facilitador en la sesión `P02` (10:00 AM por Google Meet) y su validez metodológica.
* [x] Hallazgos agrupados con frecuencia ≥ 3 participantes, severidad, referencias temporales e *insights* formulados como afirmaciones.
* [x] Mejoras priorizadas bajo metodología MoSCoW y vinculadas explícitamente a sus hallazgos de origen y al tablero público en GitHub Projects.

---

## 9. Nota de integración y revisión de coordinación

**Autor del informe original:** Pablo Urrutia Albornoz.

**Responsable de integración:** Felipe Hernández.

**Fecha de integración:** 14 de diciembre de 2026.

**Documento de origen:**
[PR #42](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/42).

El informe se recupera desde el commit
2fb93d696fb0f0c724846555d943add2d65fdd85,
preservando los resultados reportados por su autor.

La integración se realiza en una rama limpia
creada desde dev, sin incorporar el historial
de la rama original.

### Aspectos pendientes de consolidación

- Confirmación de la versión evaluada.
- Resultados individuales y tiempos por tarea.
- Puntajes SUS, si fueron recopilados.
- Verificación de evidencias privadas autorizadas.
- Unificación de identificadores de hallazgos.
- Ratificación de prioridades y estimación de esfuerzo.

El tablero oficial de coordinación del equipo es:

[Aqua Trace - Avance 9 - Mejoras MoSCoW](https://github.com/users/felipeivan92/projects/1/views/1).

Los resultados y prioridades de este informe
corresponden a lo reportado por su autor y
quedan sujetos a la consolidación final.
