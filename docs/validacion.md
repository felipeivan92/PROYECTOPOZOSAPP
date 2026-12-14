
# Validación del MVP · Aqua Trace

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 9  
**Fecha de preparación:** 12 de diciembre de 2026  
**Estado:** Preparación técnica completada. Primera ronda de QA aceptada con reservas. Simulación complementaria de stakeholder mediante IA completada. Validación con usuarios pendiente de resultados.


## 1. Objetivo

Validar preliminarmente el MVP de Aqua Trace
mediante sesiones con usuarios del perfil objetivo
y una reunión con un stakeholder relacionado
con el proceso de monitoreo.

Se busca comprobar si el flujo principal permite
revisar una anomalía, interpretar sus antecedentes,
registrar una decisión y consultar su trazabilidad
sin depender de instrucciones del equipo desarrollador.

## 2. Alcance de la validación

Se evaluarán las siguientes historias de usuario:

- HU-01: Revisar y validar una anomalía.
- HU-02: Visualizar anomalías priorizadas.
- HU-03: Registrar el resultado de la revisión.
- HU-04: Verificar el cierre y la trazabilidad.

La validación se realizará sobre una versión
funcional desplegada en Vercel y conectada
a Supabase.

Se utilizarán exclusivamente datos ficticios
y cuentas autorizadas.

No se evaluará la conexión directa con DGA
o LI-COR, la detección automática de nuevas
anomalías ni la emisión de tickets externos.

## 3. Versión evaluada

| Parámetro | Registro |
| --- | --- |
| Aplicación | Aqua Trace |
| Entorno | Preview protegido de Vercel |
| URL de evaluación | Acceso compartido de forma privada |
| Rama del despliegue | avance9/flujo-principal |
| Commit funcional | e5c119f |
| Commit de integración en dev | d754c2e |
| Despliegue | dpl_4KD7VvfEodMpu3dvRtGJ9EwE5Lhi |
| Base de datos | Supabase - aqua-trace-avance8 |
| Migración requerida | 003_eventos_mvp aplicada |
| Fecha de validación preliminar | 13 de diciembre de 2026 |
| Plan de pruebas | docs/pruebas.md |
| Pruebas automatizadas | 66 de 66 aprobadas |
| Pruebas independientes | Primera ronda completada por Edgar e integrada en dev |
| Definición de terminado | 9 de 11 controles verificados; aceptación con reservas y cierre definitivo pendiente |
| Versión posterior a las mejoras | Pendiente |


### 3.1. Preparación del entorno

La preparación técnica del entorno de evaluación
incluyó las siguientes actividades:

- Reactivación del proyecto existente en Supabase.
- Configuración de cinco cuentas para participantes.
- Habilitación de cuentas independientes QA y Smoke.
- Generación y verificación de legibilidad del respaldo.
- Aplicación controlada de la migración SQL 003.
- Verificación de integridad de los datos históricos.
- Conservación de políticas RLS y privilegios.
- Validación preliminar de los perfiles Analista
  y Supervisor.
- Comprobación de filtros, bloqueo por respaldo
  insuficiente y trazabilidad de las gestiones.

Las evidencias y resultados se encuentran en el
[registro de preparación](evidencias/AVANCE%209/PREPARACION/README.md).

Estas actividades no sustituyen las pruebas
independientes ni las sesiones con usuarios.

### 3.2. Resultados de la primera ronda de QA

El 13 de diciembre de 2026 se consolidaron
los resultados de las pruebas independientes
del MVP y las comprobaciones complementarias.

| Indicador | Resultado |
| --- | ---: |
| Casos abordados | 25 |
| Casos satisfactorios en primera ejecución | 22 |
| Casos con cobertura alternativa aceptada | 2 |
| Revisión de seguridad aceptada con alcance limitado | 1 |
| Pruebas automatizadas aprobadas | 66/66 |
| Fallas funcionales bloqueantes confirmadas | 0 |

Se verificaron adicionalmente los estados
de carga de eventos y gestiones mediante
conexiones simuladas 3G y Slow 4G.

El hallazgo H01 permanece registrado en
el Issue #39, pendiente de priorización.

La incidencia de exposición de credenciales
fue documentada y se confirmó el cambio
de las contraseñas afectadas.

Queda pendiente verificar la revocación de
sesiones anteriores y evaluar el tratamiento
del historial Git.

La primera ronda de QA se acepta con reservas,
sin declarar el cumplimiento íntegro de todos
los escenarios originales.

Los resultados y limitaciones se encuentran
documentados en el [plan de pruebas](pruebas.md).




Todas las sesiones deberán realizarse sobre
la misma versión del MVP.

No se introducirán modificaciones durante
las sesiones ni entre participantes.

## 4. Participantes y preparación

Se considera una muestra mínima de cinco
usuarios externos al equipo, pertenecientes
al perfil de analista o ingeniero de monitoreo
de datos operacionales, o funciones equivalentes.

También se realizará una reunión con una
persona que supervise, decida o se vea afectada
por el proceso evaluado.

Los participantes se identificarán mediante códigos.

| Código | Perfil previsto | Fecha | Duración | Estado |
| --- | --- | --- | --- | --- |
| U01 | Usuario | Pendiente | Pendiente | Pendiente |
| U02 | Usuario | Pendiente | Pendiente | Pendiente |
| U03 | Usuario | Pendiente | Pendiente | Pendiente |
| U04 | Usuario | Pendiente | Pendiente | Pendiente |
| U05 | Usuario | Pendiente | Pendiente | Pendiente |
| S01 | Stakeholder | Pendiente | Pendiente | Pendiente |

Antes de cada sesión se deberá comprobar:

- Consentimiento informado firmado.
- Cuenta de evaluación recién creada.
- Datos ficticios disponibles.
- Versión desplegada identificada.
- Facilitador y registrador asignados.
- Medio de grabación preparado.
- Resguardo institucional de la evidencia.

## 5. Tareas de validación

Se conserva el diseño de prueba desarrollado
durante el Avance 6, adaptado al MVP funcional.

| Tarea | Historia | Instrucción al participante | Tiempo objetivo |
| --- | --- | --- | --- |
| T01 | HU-02 | Identifica qué evento requiere atención primero y revisa sus antecedentes. | 2 minutos |
| T02 | HU-01 | Revisa la información disponible y actúa de acuerdo con lo que encuentres. | 3 minutos |
| T03 | HU-03 y HU-04 | Registra la decisión tomada y comprueba posteriormente qué ocurrió con esa gestión. | 4 minutos |

El facilitador no indicará qué botones utilizar,
qué decisión tomar ni cuál es el recorrido correcto.

Si la persona necesita ayuda, se registrará
el momento y la intervención realizada.

Los resultados de cada tarea se clasificarán como:

- Completada sin ayuda.
- Completada con ayuda.
- No completada.

Se conservará el tiempo real empleado,
aunque supere el tiempo objetivo.

## 6. Resultados de las sesiones

### 6.1. Eficacia y eficiencia

| Participante | Tarea | Tiempo real | Resultado | Ayudas o desvíos |
| --- | --- | --- | --- | --- |
| U01 | T01 | Pendiente | Pendiente | Pendiente |
| U01 | T02 | Pendiente | Pendiente | Pendiente |
| U01 | T03 | Pendiente | Pendiente | Pendiente |
| U02 | T01 | Pendiente | Pendiente | Pendiente |
| U02 | T02 | Pendiente | Pendiente | Pendiente |
| U02 | T03 | Pendiente | Pendiente | Pendiente |
| U03 | T01 | Pendiente | Pendiente | Pendiente |
| U03 | T02 | Pendiente | Pendiente | Pendiente |
| U03 | T03 | Pendiente | Pendiente | Pendiente |
| U04 | T01 | Pendiente | Pendiente | Pendiente |
| U04 | T02 | Pendiente | Pendiente | Pendiente |
| U04 | T03 | Pendiente | Pendiente | Pendiente |
| U05 | T01 | Pendiente | Pendiente | Pendiente |
| U05 | T02 | Pendiente | Pendiente | Pendiente |
| U05 | T03 | Pendiente | Pendiente | Pendiente |

### Resultados reportados de las sesiones ejecutadas

Según el informe de Pablo Urrutia,
se realizaron cinco sesiones individuales
con participantes identificados como P01 a P05.

| Actividad ejecutada | Resultado reportado |
| --- | --- |
| Registro de gestión sobre evento 7001 | 5/5 completada |
| Revisión del evento 7002 sin respaldo | 5/5 bloqueada correctamente |
| Consulta de trazabilidad y cierre de sesión | 5/5 completada |

Los resultados corresponden a las actividades
descritas por el facilitador y no permiten
acreditar directamente el cumplimiento
de todos los criterios originales T01 a T03.

No se dispone todavía de tiempos individuales,
puntajes SUS ni una clasificación definitiva
de las intervenciones del facilitador.

La sesión P02 presenta una limitación
de registro por ausencia del audio
del facilitador.

Fuente: [Informe de validación con usuarios](informe_de_validacion_con_usuarios_mvp_Aquatrace.md).


### 6.2. Registro de observaciones

Se mantendrá separado lo que cada participante
hizo de lo que declaró durante la sesión.

| Código | Tarea | Conducta observada | Declaración | Minuto de grabación |
| --- | --- | --- | --- | --- |
| Pendiente | Pendiente | Pendiente | Pendiente | Pendiente |

Las interpretaciones del equipo se elaborarán
posteriormente durante el análisis de hallazgos.

### 6.3. Satisfacción

Se aplicará el cuestionario SUS definido
en el diseño de prueba del Avance 6.

| Participante | Puntaje SUS |
| --- | ---: |
| U01 | Pendiente |
| U02 | Pendiente |
| U03 | Pendiente |
| U04 | Pendiente |
| U05 | Pendiente |
| Promedio | Pendiente |

Se mantiene como criterio de referencia
un promedio igual o superior a 70 puntos SUS.

### 6.4. Evaluación de las tareas

Se considerará validada una tarea cuando
al menos cuatro de cinco participantes
logren completarla sin ayuda y dentro
del tiempo objetivo definido previamente.

| Tarea | Participantes que cumplen | Resultado |
| --- | --- | --- |
| T01 | Pendiente | Pendiente |
| T02 | Pendiente | Pendiente |
| T03 | Pendiente | Pendiente |

Los resultados se expresarán mediante cantidades
de participantes y no mediante porcentajes
generalizados a una población mayor.

## 7. Reunión con el stakeholder

### 7.1. Identificación

| Parámetro | Registro |
| --- | --- |
| Código | S01 |
| Perfil y relación con el proceso | Pendiente |
| Fecha | Pendiente |
| Duración | Pendiente |
| Facilitador | Pendiente |
| Registrador | Pendiente |
| Estado | Entrevista real no realizada por restricciones de tiempo. Véase simulación complementaria SIM-S01. |

### 7.2. Desarrollo de la reunión

La reunión comenzará recordando las historias
de usuario y los criterios de aceptación.

Se demostrará Aqua Trace en funcionamiento,
recorriendo la revisión de una anomalía,
el registro de la decisión y su trazabilidad.

Se buscará conocer las condiciones necesarias
para una eventual adopción de la solución.

### 7.3. Preguntas orientadoras

1. ¿En qué parte del proceso actual podría
   utilizarse esta solución?

2. ¿Qué antecedentes necesita para confiar
   en una gestión registrada?

3. ¿Qué condiciones deberían cumplirse
   antes de utilizarla en una operación real?

4. ¿Qué personas deberían tener acceso
   y qué responsabilidades deberían asumir?

5. ¿Qué ocurre cuando el personal de terreno
   detecta una situación que no aparece
   en los registros digitales?

6. ¿Qué restricciones o cambios considera
   necesarios para adoptar la solución?

### 7.4. Registro de solicitudes

Cada solicitud se clasificará como:

- Información nueva.
- Preferencia.
- Solicitud de deshacer una decisión previa.

| Código | Solicitud | Clasificación | Decisión del equipo | Justificación |
| --- | --- | --- | --- | --- |
| Pendiente | Pendiente | Pendiente | Pendiente | Pendiente |

Las solicitudes que no sean aceptadas deberán
conservar su justificación, considerando
la evidencia, el costo y el alcance afectado.
 
### 7.5. Simulación de entrevista mediante IA

Debido a las restricciones de tiempo asociadas
al desarrollo y entrega del Avance 9, no fue
posible concretar la entrevista con un
stakeholder externo.

Como actividad complementaria, el responsable
de integración decidió utilizar ChatGPT
para simular las respuestas de un profesional
del ámbito de supervisión operacional y
monitoreo de recursos hídricos.

Se utilizaron los antecedentes del proyecto,
las historias de usuario, las funcionalidades
del MVP y los resultados de las pruebas
técnicas disponibles.

| Indicador | Resultado |
| --- | --- |
| Identificador | SIM-S01 |
| Participante humano externo | No |
| Herramienta | ChatGPT |
| Preguntas respondidas | 8 de 8 |
| Hipótesis de mejora | 7 |
| Contraste simulado P09-21 | Adecuado con modificaciones |
| Validación organizacional efectiva | Pendiente |

### 7.6. Resultados preliminares de la simulación

| ID | Hipótesis de mejora | Dimensión |
| --- | --- | --- |
| SIM-H01 | Visibilidad de controles con comentarios extensos | Usabilidad |
| SIM-H02 | Filtros adicionales de gestiones | Eficiencia |
| SIM-H03 | Formalización de observaciones de terreno | Inclusión |
| SIM-H04 | Verificación de procedencia de antecedentes | Confianza |
| SIM-H05 | Procedimientos ante problemas de conectividad | Continuidad |
| SIM-H06 | Responsabilidades de administración y mantenimiento | Adopción |
| SIM-H07 | Protección de credenciales y accesos | Seguridad |

Las hipótesis serán consideradas como
antecedentes complementarios para la
priorización de mejoras.

SIM-H01 coincide con el hallazgo H01
documentado durante las pruebas de Edgar,
sin constituir una validación independiente.

### 7.7. Limitaciones metodológicas

La simulación no constituye una entrevista
real ni acredita la aceptación del MVP por
parte de una organización.

Las respuestas pueden presentar sesgos,
omisiones o interpretaciones propias de
la inteligencia artificial.

No se contabiliza SIM-S01 como participante
externo ni como evidencia empírica.

Se reconoce que la entrevista real constituye
una actividad no ejecutada del Avance 9.

El análisis y la priorización de las mejoras
permanecen bajo responsabilidad del equipo.

Documento de respaldo:
[Simulación de entrevista con stakeholder mediante IA](evidencias/AVANCE%209/STAKEHOLDER/simulacion-stakeholder-ia.md).


### 7.8. Condiciones de adopción

Las condiciones de adopción generadas mediante SIM-S01 son hipotéticas. Su validación con una organización real permanece pendiente.

## 8. Hallazgos e insights

Las observaciones se analizarán dentro
de las 24 horas posteriores a las sesiones.

Se agruparán los problemas similares
observados en participantes distintos.

Se considerará un patrón cuando el mismo
problema se observe en tres o más participantes.

Los problemas aislados se conservarán como
observaciones y no se presentarán como patrones.

Las fallas técnicas críticas se registrarán
por separado, aunque sean detectadas una sola vez.

### 8.1. Registro de hallazgos

Cada hallazgo deberá contener:

1. Qué falla.
2. A cuántos participantes les ocurre.
3. Cuánto estorba.
4. Dónde está la evidencia.

La severidad se clasificará como:

- Bloquea.
- Entorpece.
- Estético.

| ID | Qué falla | Participantes afectados | Severidad | Evidencia y minuto |
| --- | --- | --- | --- | --- |
| H01 | Los comentarios extensos desplazan los controles de gestión fuera del área visible | Observado en QA; cantidad de usuarios afectados pendiente | Entorpece | [Issue #39](https://github.com/felipeivan92/PROYECTOPOZOSAPP/issues/39) |

H01 corresponde a una observación técnica
de Edgar, no a un patrón confirmado mediante
sesiones con usuarios externos.

### Hallazgos reportados durante la validación con usuarios

| ID | Qué falla | Frecuencia reportada | Severidad | Referencia temporal aproximada |
| --- | --- | --- | --- | --- |
| HUVAL01 | Confusión ante el bloqueo de eventos sin respaldo | 5/5 | Alta en comprensión operativa | 04:30 a 09:00 |
| HUVAL02 | Falta de orientación explícita para continuar | 4/5 | Entorpece | 07:00 a 13:00 |
| HUVAL03 | Baja visibilidad de identidad y autoría de gestiones | 4/5 | Entorpece | 09:30 a 14:30 |

Los identificadores HUVAL01 a HUVAL03
corresponden respectivamente a H-01,
H-02 y H-03 del informe original de Pablo.

Las frecuencias y referencias temporales
fueron reportadas por el facilitador.

HUVAL01 no constituye una falla funcional
del bloqueo, sino una dificultad de comprensión.

En HUVAL03, las solicitudes explícitas de
identificación y autoría corresponden a
P01 y P04.

Fuente: [Informe de validación con usuarios](informe_de_validacion_con_usuarios_mvp_Aquatrace.md).



### 8.2. Insights

Los insights explicarán por qué ocurre
el problema observado y se redactarán
como afirmaciones sustentadas en evidencia.

| ID | Hallazgo asociado | Insight | Fundamento |
| --- | --- | --- | --- |
| I01 | HUVAL01 y HUVAL02 | La falta de orientación ante restricciones genera confusión sobre cómo continuar. | 5/5 participantes reportados con dudas ante el bloqueo. |
| I02 | HUVAL03 | Una identificación más visible del usuario puede fortalecer la confianza en la trazabilidad. | Observaciones de consulta y solicitudes explícitas de P01 y P04. |
| I03 | Flujo principal | La estructura del MVP facilita el registro y la consulta de gestiones respaldadas. | 5/5 completaron las actividades según el informe. |
| I04 | Observaciones P02 y P05 | Un mayor contexto técnico podría facilitar la toma de decisiones. | Solicitudes de parámetros de referencia y tendencias. |

Los insights se sustentan en los resultados
reportados por el facilitador. La revisión
independiente de las grabaciones permanece
pendiente.


## 9. Priorización de mejoras

El equipo clasificará las mejoras utilizando
la metodología MoSCoW.

| Categoría | Criterio |
| --- | --- |
| MUST | Imprescindible para sostener el flujo principal. |
| SHOULD | Importante, planificada para una siguiente intervención. |
| COULD | Deseable, de menor prioridad. |
| WON'T | No se implementará en esta versión. |

La priorización considerará:

- Impacto: severidad y cantidad de personas afectadas.
- Esfuerzo: sesiones de trabajo necesarias.
- Evidencia disponible.
- Alcance del MVP.
- Decisión acordada por el equipo.

El esfuerzo será estimado por el equipo completo.

### 9.1. Tablero de mejoras

**Enlace a GitHub Projects:**
[Aqua Trace - Avance 9 - Mejoras MoSCoW](https://github.com/users/felipeivan92/projects/1/views/1).

El tablero fue creado el 13 de diciembre de 2026
y actualizado el 14 de diciembre de 2026.

| Categoría | Tarjetas |
| --- | ---: |
| MUST | 3 |
| SHOULD | 7 |
| COULD | 2 |
| WON'T | 3 |
| Total | 15 |

Se incorporaron cuatro propuestas derivadas
de la validación con usuarios.

Las tres prioridades MUST fueron aprobadas
por el coordinador del equipo.

El tablero mantiene separadas las prioridades
MoSCoW y los estados de implementación.

Evidencias:

- [Tablero preliminar](evidencias/AVANCE%209/MOSCOW/A9_01_MoSCoW_Tablero_Preliminar.png).
- [Tablero consolidado](evidencias/AVANCE%209/MOSCOW/A9_02_MoSCoW_Tablero_Consolidado.png).

El tablero es privado y su acceso requiere
los permisos correspondientes.



### 9.2. Decisiones de priorización

| Mejora | Hallazgo | Impacto | Esfuerzo | MoSCoW | Justificación |
| --- | --- | --- | --- | --- | --- |
| M01 - Visibilidad de controles | H01 / Issue #39 | Entorpece | Bajo restante | MUST aprobado por coordinación | Corrección desarrollada y regresión independiente satisfactoria |
| M02 - Revocación de sesiones anteriores | Incidencia de seguridad | Alto | Bajo | MUST de seguridad aprobado | Verificar la eficacia de las medidas correctivas |
| M03 - Tratamiento del historial Git | Incidencia de seguridad | Pendiente de evaluación | Pendiente | SHOULD | Contraseñas rotadas; evaluar riesgo residual y eliminación segura |
| M04 - Filtros adicionales | SIM-H02 | Hipotético | Pendiente | SHOULD | Mejorar consulta y seguimiento |
| M05 - Formalización de avisos de terreno | P09-21 / SIM-H03 | Hipotético | Pendiente | SHOULD | Favorecer la inclusión y trazabilidad |
| M06 - Procedencia de antecedentes | SIM-H04 | Hipotético | Pendiente | SHOULD | Fortalecer la confianza en los registros |
| M07 - Continuidad ante problemas de conexión | SIM-H05 | Hipotético | Pendiente | SHOULD | Definir procedimientos alternativos |
| M08 - Responsables de mantenimiento | SIM-H06 | Hipotético | Pendiente | SHOULD | Establecer responsabilidades organizacionales |
| M09 - Antigüedad de gestiones | SIM-S01 | Hipotético | Pendiente | COULD | Facilitar el seguimiento de pendientes |
| M10 - Integración automática DGA y LI-COR | Ampliación de alcance | No evaluado | Pendiente | WON'T | Fuera del alcance del MVP actual |
| M11 - Generación automática de tickets externos | Ampliación de alcance | No evaluado | Pendiente | WON'T | Fuera del alcance del MVP actual |
| M12 - Aviso explícito ante respaldo insuficiente | HUVAL01 y HUVAL02 | Alto; 5/5 afectados según informe | Bajo a medio | MUST aprobado por coordinación | Explicar el bloqueo sin modificar la regla de negocio |
| M13 - Identidad y autoría de gestiones | HUVAL03 | Medio | Pendiente | SHOULD | Mejorar la identificación del usuario y la consulta de gestiones propias |
| M14 - Contexto técnico y tendencias de caudal | Retroalimentación P02 y P05 | Deseable | Pendiente | COULD | Complementar los antecedentes y umbrales existentes |
| M15 - Registro automático sin respaldo suficiente | Retroalimentación P01 | Contrario a regla de negocio | No aplica | WON'T | Mantener la restricción de registro ante antecedentes insuficientes |


### 9.3. Aprobación de coordinación

El 14 de diciembre de 2026, Felipe Hernández,
como coordinador del Equipo 7, aprobó
las siguientes prioridades para el Avance 9:

| Mejora | Prioridad aprobada | Responsable propuesto | Esfuerzo restante estimado |
| --- | --- | --- | --- |
| M01 | MUST | Omar / Felipe | Bajo |
| M02 | MUST de seguridad | Felipe | Bajo |
| M12 | MUST | Felipe | Bajo a medio |

La implementación inmediata se limitará
a estas tres prioridades.

Las restantes propuestas SHOULD, COULD
y WON'T se mantienen documentadas.

Las hipótesis derivadas de SIM-S01 no
constituyen evidencia empírica.

La aprobación corresponde al coordinador.
No se acredita una votación individual
ni una ratificación unánime del equipo.

Los controles de seguridad se mantienen
independientemente de las mejoras funcionales.

## 10. Implementación y verificación

En esta iteración se implementarán únicamente
las mejoras acordadas como MUST.

Cada modificación deberá conservar
su relación con el hallazgo original,
el commit y el Pull Request correspondiente.

| Mejora | Hallazgo | Commit o PR | Verificación | Resultado |
| --- | --- | --- | --- | --- |
| M01 | H01 / Issue #39 | PR #40 / 8d670c2 | REG01 | Satisfactorio |
| M02 | Incidencia de seguridad | 4587583 | Revocación selectiva y verificación SQL | Satisfactorio |
| M12 | HUVAL01 y HUVAL02 | PR #44 / 7a98d0a | REG02 | Satisfactorio |

### Evidencias de verificación

- [Regresión M01](evidencias/AVANCE%209/PRUEBAS%20MVP/regresion-h01.md).
- [Verificación de seguridad M02](pruebas.md#16-verificación-de-seguridad-m02).
- [Regresión M12](evidencias/AVANCE%209/PRUEBAS%20MVP/regresion-m12.md).

Las tres prioridades MUST aprobadas por
coordinación fueron ejecutadas.

Las regresiones dirigidas resultaron
satisfactorias dentro del alcance evaluado.

Se mantiene pendiente la comprobación
final de la versión consolidada y la
retroalimentación posterior a los usuarios.


## 11. Retroalimentación a los participantes

### Retroalimentación inicial

Según el informe de Pablo, los cinco
participantes recibieron retroalimentación
al finalizar sus respectivas sesiones.

### Retroalimentación posterior

El 14 de diciembre de 2026 se gestionó
la comunicación de las mejoras ejecutadas
durante el Avance 9.

El mensaje contempla:

- M01: ajuste visual de comentarios extensos.
- M02: refuerzo de seguridad de las sesiones.
- M12: aviso explícito de respaldo insuficiente.
- Justificación de las propuestas postergadas.
- Conservación de las reglas de negocio.

| Participante | Retroalimentación inicial | Comunicación posterior |
| --- | --- | --- |
| P01 | Reportada | Pendiente de confirmar entrega |
| P02 | Reportada | Pendiente de confirmar entrega |
| P03 | Reportada | Pendiente de confirmar entrega |
| P04 | Reportada | Pendiente de confirmar entrega |
| P05 | Reportada | Pendiente de confirmar entrega |

La comunicación fue gestionada por
coordinación. La confirmación individual
de entrega permanece pendiente.

No corresponde registrar retroalimentación
a un stakeholder real, debido a que la
entrevista SIM-S01 fue una simulación con IA.


## 12. Resguardo de evidencias

Las grabaciones y consentimientos informados
se conservarán exclusivamente en la carpeta
institucional de Google Drive con acceso restringido.

Los consentimientos deberán estar firmados
antes de las sesiones, utilizando la plantilla
oficial entregada por la asignatura.

La evidencia identificable deberá eliminarse
a más tardar el 31 de enero de 2027.

No se publicarán en GitHub:

- Nombres de participantes.
- RUT o documentos de identidad.
- Firmas.
- Correos personales.
- Contraseñas o credenciales.
- Grabaciones de las sesiones.
- Consentimientos firmados.

Las referencias a grabaciones utilizarán
el código del participante y el minuto
correspondiente, con acceso restringido
a la evidencia original.

## 13. Limitaciones conocidas

Se mantienen las limitaciones técnicas
documentadas durante el Avance 8.

Las limitaciones metodológicas, técnicas
y de seguridad identificadas durante
el Avance 9 se documentan en las
conclusiones de este informe y en
el plan de pruebas del MVP.


### 13.1. Observación preliminar de usabilidad

Durante las comprobaciones internas se observó
que el panel de detalle conserva el evento
seleccionado al cambiar el filtro de prioridad,
incluso cuando dicho evento deja de aparecer
en el listado filtrado.

Esta observación será contrastada durante las
pruebas independientes y las sesiones con usuarios.

No constituye todavía un hallazgo validado con
participantes ni una mejora priorizada.

## 14. Resultados consolidados

| Indicador | Resultado |
| --- | --- |
| Sesiones con usuarios | 5 de 5 reportadas por Pablo |
| Registro de gestión en evento respaldado | 5/5 reportado |
| Bloqueo de gestión sin respaldo | 5/5 reportado |
| Consulta de trazabilidad y cierre de sesión | 5/5 reportado |
| Cumplimiento de tiempos objetivo | No acreditado |
| Puntaje SUS | Pendiente de confirmación |
| Reuniones reales con stakeholder | 0 de 1; no realizada |
| Simulación de entrevista mediante IA | 1 completada (SIM-S01) |
| Preguntas respondidas mediante IA | 8 de 8 |
| Hipótesis de mejora generadas mediante IA | 7 |
| Validación organizacional efectiva | Pendiente |
| Hallazgos de QA | 1 hallazgo H01 documentado |
| Hallazgos de usuarios | 3 patrones reportados |
| Mejoras MUST aprobadas | 3: M01, M02 y M12 |
| Mejoras MUST ejecutadas | 3 de 3 |
| Corrección H01 / M01 | Integrada mediante PR #40 |
| Seguridad M02 | Revocación selectiva ejecutada y verificada |
| Mejora M12 | Integrada mediante PR #44 |
| Regresiones dirigidas | REG01 y REG02 satisfactorias |
| Pruebas automatizadas | 68/68 aprobadas en la rama M12 |
| Verificación final de versión consolidada | Pendiente |
| Retroalimentación inicial | Reportada para 5 participantes |
| Retroalimentación posterior a mejoras | Gestionada; entrega individual pendiente de confirmación |
| Evaluación del riesgo residual M03 | Documentada; tratamiento pendiente |

## 15. Conclusiones

El Avance 9 permitió evaluar el
funcionamiento, la usabilidad y la
seguridad del MVP de Aqua Trace.

La ejecución del plan de pruebas permitió
identificar oportunidades de mejora y
verificar el comportamiento del flujo
principal dentro del alcance evaluado.

Las cinco sesiones con usuarios reportadas
permitieron identificar dificultades
relacionadas con la comprensión de las
restricciones, la orientación al usuario
y la trazabilidad de las gestiones.

Se consolidaron 15 propuestas mediante
la metodología MoSCoW:

- 3 MUST.
- 7 SHOULD.
- 2 COULD.
- 3 WON'T.

Las tres prioridades MUST aprobadas
por coordinación fueron ejecutadas.

Las regresiones dirigidas REG01 y REG02
resultaron satisfactorias dentro de
su alcance y se registraron 68 pruebas
automatizadas aprobadas, sin fallas,
en la rama de implementación M12.

Se reforzó la seguridad mediante la
rotación de credenciales reportada y
la revocación selectiva de sesiones.

El riesgo residual asociado al historial
Git quedó documentado como M03.

### Limitaciones de la validación

No se acreditó el cumplimiento de los
tiempos objetivo ni el puntaje SUS.

La versión utilizada en las sesiones
con usuarios permanece pendiente de
confirmación.

La entrevista con stakeholder real no
se realizó. La simulación mediante IA
constituyó un ejercicio complementario,
sin validez empírica organizacional.

La retroalimentación posterior fue
gestionada, aunque su entrega individual
permanece pendiente de confirmación.

### Evaluación general

Los resultados respaldan la viabilidad
funcional del MVP dentro de las
condiciones evaluadas.

No constituyen una validación integral
del sistema ni una certificación para
su utilización operacional real.

Se recomienda continuar con las mejoras
priorizadas, completar las verificaciones
pendientes y mantener los principios de
seguridad, trazabilidad y protección
de los participantes.


## 16. Referencias

- Apunte 7.1: Pruebas y calidad del MVP.
- Apunte 7.2: Validación con usuarios y stakeholders.
- Pauta oficial del Avance 9.
- Consentimiento informado oficial.
- [Historias de usuario](historias.md).
- [Diseño de prueba de usuarios](prueba-usuarios.md).
- [Pauta de validación](pauta-validacion.md).
- [Plan de pruebas del MVP](pruebas.md).
- [Seguridad y permisos](permisos.md).
- [Análisis ético](etica.md).
