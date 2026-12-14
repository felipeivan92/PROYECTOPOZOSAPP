
# Pauta de reunión con stakeholder · Aqua Trace

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 9  
**Responsable propuesto:** Felipe Hernández  
**Duración planificada:** 25 minutos  
**Estado:** Pauta preparada. Entrevista real no realizada por restricciones de tiempo. Simulación complementaria mediante IA completada.

Presentar el MVP funcional de Aqua Trace a una
persona relacionada con la supervisión o toma
de decisiones del proceso de monitoreo.

La reunión busca identificar las condiciones
necesarias para una eventual adopción del sistema,
sus restricciones y las mejoras justificadas
por las necesidades del proceso.

No corresponde a una prueba de usabilidad
ni reemplaza las sesiones con usuarios.

## 2. Perfil del stakeholder

Se considera preferentemente una persona
que desempeñe funciones de supervisión,
jefatura o coordinación en actividades
de monitoreo, aguas o procesos operacionales.

También podrá participar una persona con
responsabilidades equivalentes que pueda
evaluar las condiciones de adopción del MVP.

Se identificará mediante el código S01.

## 3. Preparación previa

- [x] MVP desplegado y operativo.
- [x] Primera ronda del plan de pruebas ejecutada y aceptada con reservas.
- [ ] Definición de terminado verificada íntegramente: 9 de 11 controles comprobados.
- [x] Versión preliminar de evaluación identificada.
- [ ] Versión definitiva de demostración confirmada antes de la reunión.
- [ ] Cuentas de demostración autorizadas.
- [x] Datos ficticios preparados.
- [x] Historias de usuario disponibles.
- [x] Criterios de aceptación disponibles.
- [ ] Validación con cinco usuarios completada.
- [ ] Facilitador y registrador definidos.
- [ ] Stakeholder S01 confirmado.
- [ ] Consentimiento informado cuando corresponda.
- [ ] Acceso al despliegue verificado antes de la reunión.

No se utilizarán datos operacionales reales
ni se expondrán credenciales durante la reunión.

## 4. Bienvenida y contexto · 3 min

Gracias por participar en esta reunión.

Aqua Trace es una aplicación académica
orientada a apoyar la revisión, validación
y trazabilidad de anomalías de monitoreo.

Actualmente buscamos evaluar si la solución
responde a las necesidades del proceso y qué
condiciones serían necesarias para utilizarla
en una operación real.

La aplicación utiliza datos ficticios y no
se encuentra conectada directamente a las
plataformas DGA o LI-COR.

Nos interesa conocer tanto los aspectos útiles
como las limitaciones y restricciones que
identifique durante la demostración.

## 5. Historias de usuario acordadas · 3 min

Antes de iniciar la demostración se recordarán
las historias que definen el alcance del MVP.

| Historia | Necesidad |
| --- | --- |
| HU-01 | Revisar y validar una anomalía. |
| HU-02 | Visualizar anomalías priorizadas. |
| HU-03 | Registrar el resultado de la revisión. |
| HU-04 | Verificar el cierre y la trazabilidad. |

Se utilizarán los criterios CA-01 a CA-05
documentados en docs/pruebas.md como referencia.

La evaluación deberá distinguir las funcionalidades
comprometidas de aquellas que corresponden
a una futura ampliación del proyecto.

## 6. Demostración del MVP · 8 min

La demostración se realizará utilizando
la aplicación desplegada en Vercel.

### 6.1. Perfil Analista

- Iniciar sesión.
- Visualizar los eventos disponibles.
- Identificar un evento prioritario.
- Revisar los antecedentes de la anomalía.
- Comparar la evidencia ficticia DGA y LI-COR.
- Registrar una decisión.
- Consultar el folio y la gestión registrada.

### 6.2. Evento sin respaldo suficiente

- Seleccionar un evento con antecedentes incompletos.
- Mostrar su estado Pendiente.
- Comprobar que no permite registrar una gestión
  cuando el respaldo es insuficiente.

### 6.3. Perfil Supervisor

- Iniciar sesión con el rol Supervisor.
- Consultar las gestiones registradas.
- Mostrar las operaciones autorizadas.
- Demostrar el cierre de una gestión ficticia.
- Consultar su estado actualizado.

La demostración se realizará sobre registros
creados específicamente para la evaluación.

No se modificarán registros históricos
ni se alterará la versión durante la reunión.

### 6.4. Escenarios de demostración preparados

| Evento | Prioridad | Respaldo | Propósito |
| --- | --- | --- | --- |
| 7001 | Alta | Suficiente | Revisión de anomalía y registro de decisión. |
| 7002 | Alta | Insuficiente | Demostrar el bloqueo preventivo. |
| 7003 | Media | Suficiente | Mostrar un valor igual al límite. |
| 7004 | Baja | Suficiente | Demostrar disponibilidad de eventos de menor prioridad. |
| 7005 | Media | Insuficiente | Mostrar ausencia de un antecedente indispensable. |

Para la demostración del flujo completo se utilizará
el evento 7001 y una gestión ficticia creada
específicamente para la reunión.

El Supervisor consultará y cerrará únicamente
esa nueva gestión, conservando su folio y
trazabilidad.

No se modificarán las gestiones históricas ni
los registros generados por Edgar o los
participantes externos.

La versión definitiva de demostración deberá
confirmarse después de las pruebas independientes
y antes de realizar la reunión.

La preparación técnica se encuentra documentada
en el [registro de evidencias](evidencias/AVANCE%209/PREPARACION/README.md).

## 7. Preguntas de validación · 9 min

### Utilidad

1. ¿En qué parte del proceso actual podría
   utilizarse una herramienta como Aqua Trace?

2. ¿Qué actividades podría facilitar y cuáles
   deberían mantenerse fuera de la aplicación?

### Confianza y trazabilidad

3. ¿Qué antecedentes necesita para confiar
   en una decisión registrada por un analista?

4. ¿La información mostrada permitiría realizar
   un seguimiento adecuado de las gestiones?
   ¿Qué antecedentes adicionales necesitaría?

### Adopción y responsabilidades

5. ¿Qué condiciones deberían cumplirse antes
   de incorporar esta solución al proceso real?

6. ¿Quién debería hacerse responsable de su uso,
   mantenimiento y supervisión?

### Riesgos y exclusión

7. ¿Cómo debería incorporarse una observación
   del personal de terreno que no aparezca
   en los registros digitales?

8. ¿Qué restricciones técnicas, organizacionales
   o de seguridad considera relevantes?

El facilitador podrá profundizar en las respuestas
sin inducir una valoración favorable del sistema.

## 8. Clasificación de solicitudes

Cada solicitud recibida se clasificará conforme
a la metodología del apunte 7.2.

| Categoría | Tratamiento |
| --- | --- |
| Información nueva | Incorporar al registro de hallazgos. |
| Preferencia | Evaluar y priorizar según evidencia e impacto. |
| Deshacer una decisión previa | Analizar el motivo, costo y alcance afectado. |

La solicitud del stakeholder no implica
automáticamente su implementación.

El equipo evaluará cada solicitud considerando
la evidencia disponible, el alcance del MVP,
el impacto y el esfuerzo requerido.

## 9. Registro de la reunión

| Parámetro | Registro |
| --- | --- |
| Código | S01 |
| Perfil profesional | Pendiente |
| Relación con el proceso | Pendiente |
| Fecha | Pendiente |
| Duración real | Pendiente |
| Versión demostrada | Pendiente |
| Facilitador | Pendiente |
| Registrador | Pendiente |
| Estado | No realizada por restricciones de tiempo. Simulación complementaria SIM-S01 documentada. |

### 9.1. Solicitudes recibidas

| ID | Solicitud | Categoría | Evidencia | Decisión | Justificación |
| --- | --- | --- | --- | --- | --- |
| Pendiente | Pendiente | Pendiente | Pendiente | Pendiente | Pendiente |

### 9.2. Condiciones de adopción

| ID | Condición identificada | Impacto sobre el proyecto | Respuesta del equipo |
| --- | --- | --- | --- |
| Pendiente | Pendiente | Pendiente | Pendiente |

### 9.3. Observaciones adicionales

La entrevista real no pudo concretarse por
restricciones de tiempo.

Como actividad complementaria se realizó
una simulación mediante ChatGPT, utilizando
los antecedentes del proyecto y las ocho
preguntas de esta pauta.

Los resultados se encuentran documentados en:
[Simulación SIM-S01](evidencias/AVANCE%209/STAKEHOLDER/simulacion-stakeholder-ia.md).

Las respuestas generadas no constituyen
evidencia empírica ni aprobación organizacional.

## 10. Cierre · 2 min

Agradecemos su participación y las observaciones
entregadas durante la demostración.

El equipo analizará los antecedentes obtenidos
junto con los resultados de las sesiones
con usuarios.

Las mejoras serán priorizadas considerando
la evidencia, su impacto y el esfuerzo necesario.

Posteriormente informaremos las modificaciones
realizadas y las solicitudes que no puedan
incorporarse en esta versión, indicando
sus fundamentos.

## 11. Resguardo de evidencias

Los antecedentes identificables y las grabaciones,
cuando exista autorización para realizarlas,
se conservarán exclusivamente en la carpeta
institucional de Google Drive con acceso restringido.

No se publicarán datos personales, credenciales
ni grabaciones identificables en GitHub.

El registro incorporado al repositorio utilizará
el código S01 y antecedentes anonimizados.

La evidencia identificable se eliminará dentro
del plazo de conservación comprometido y,
como máximo, el 31 de enero de 2027.

## 12. Integración de resultados

Los resultados obtenidos se incorporarán en:

- docs/validacion.md.
- Registro de hallazgos.
- Tablero de mejoras MoSCoW.
- Registro de retroalimentación.
- Bitácora de IA, cuando corresponda.

Las conclusiones se elaborarán después de realizar
la reunión y no se anticiparán resultados.

## 13. Referencias

- Apunte 7.2: Validación con usuarios y stakeholders.
- [Historias de usuario](historias.md).
- [Plan de pruebas](pruebas.md).
- [Análisis ético](etica.md).
- [Seguridad y permisos](permisos.md).
- [Informe de validación](validacion.md).
