
# Simulación de entrevista con stakeholder mediante IA

**Proyecto:** Aqua Trace
**Equipo:** 7
**Avance:** 9
**Fecha:** 13 de diciembre de 2026
**Responsable:** Felipe Hernández
**Herramienta:** ChatGPT
**Identificador:** SIM-S01
**Estado:** Simulación completada. Entrevista real no realizada.

## 1. Justificación metodológica

Debido a las restricciones de tiempo asociadas
al desarrollo y entrega del Avance 9, no fue
posible concretar la entrevista planificada
con un stakeholder externo.

Como actividad complementaria, el responsable
de integración decidió utilizar inteligencia
artificial generativa para simular la entrevista.

Se proporcionó a ChatGPT el contexto del
proyecto, la problemática identificada,
las historias de usuario, las funcionalidades
del MVP y los antecedentes de las pruebas
técnicas realizadas.

La simulación busca identificar posibles
necesidades organizacionales, restricciones,
condiciones de adopción y oportunidades
de mejora.

## 2. Perfil hipotético

| Parámetro | Registro |
| --- | --- |
| Identificador | SIM-S01 |
| Perfil simulado | Supervisor operacional |
| Área | Monitoreo de recursos hídricos |
| Participante humano externo | No |
| Método | Simulación mediante IA generativa |
| Preguntas respondidas | 8 de 8 |
| Entrevista real | No realizada |
| Consentimiento de participante | No aplica |
| Grabación de entrevista | No existe |
| Versión funcional de referencia | e5c119f |

## 3. Respuestas generadas mediante IA

### P1. Utilidad dentro del proceso actual

**Pregunta:** ¿En qué parte del proceso actual
podría utilizarse Aqua Trace?

**Respuesta simulada:**

La aplicación podría utilizarse después de la
identificación de una anomalía, cuando el
analista debe revisar los antecedentes
disponibles y determinar si corresponde
realizar alguna gestión.

La organización de los eventos y sus
antecedentes podría facilitar el trabajo
diario y el seguimiento por parte de la
supervisión.

### P2. Actividades que podría facilitar

**Pregunta:** ¿Qué actividades podría facilitar
y cuáles deberían mantenerse fuera de la
aplicación?

**Respuesta simulada:**

Podría facilitar la priorización de eventos,
la comparación de registros, la documentación
de decisiones y el seguimiento de gestiones.

Las decisiones técnicas definitivas,
intervenciones en terreno y comunicaciones
formales con organismos externos deben
permanecer bajo responsabilidad de personal
autorizado.

La aplicación debe apoyar el criterio
profesional y no reemplazarlo.

### P3. Confianza en las decisiones

**Pregunta:** ¿Qué antecedentes necesita
para confiar en una decisión registrada
por un analista?

**Respuesta simulada:**

Es necesario disponer de la identificación
del pozo, fecha y hora de las mediciones,
origen de los antecedentes, valores registrados,
límites aplicables y justificación de la
decisión.

También es importante identificar al
responsable de la revisión y el momento
en que fue efectuada.

En una implementación real sería conveniente
incorporar referencias a los registros
originales y verificar su procedencia.

### P4. Seguimiento y trazabilidad

**Pregunta:** ¿La información mostrada
permitiría realizar un seguimiento adecuado
de las gestiones? ¿Qué antecedentes adicionales
necesitaría?

**Respuesta simulada:**

Los folios y la diferenciación entre gestiones
registradas, cerradas y anuladas permitirían
realizar un seguimiento básico.

Sería conveniente identificar rápidamente
las gestiones pendientes, su antigüedad
y los responsables asociados.

También podrían incorporarse filtros por
evento, prioridad, fecha y estado.

Los controles deberían permanecer accesibles
incluso cuando existan comentarios extensos.

### P5. Condiciones de adopción

**Pregunta:** ¿Qué condiciones deberían
cumplirse antes de incorporar esta solución
al proceso real?

**Respuesta simulada:**

Sería necesario comprobar la confiabilidad
de las fuentes, definir procedimientos
de trabajo y establecer responsabilidades.

También deberían existir mecanismos de
autenticación, control de permisos,
protección de datos, respaldo de información
y continuidad operacional.

Se recomienda evaluar inicialmente una
implementación piloto controlada.

### P6. Responsabilidades

**Pregunta:** ¿Quién debería hacerse responsable
de su uso, mantenimiento y supervisión?

**Respuesta simulada:**

Los analistas deberían revisar los eventos
y registrar sus decisiones.

Los supervisores deberían verificar las
gestiones, revisar los casos pendientes
y efectuar los cierres correspondientes.

El mantenimiento técnico, la disponibilidad
del sistema y la administración de accesos
deberían quedar bajo responsabilidad del
área tecnológica o administrador designado.

### P7. Inclusión del personal de terreno

**Pregunta:** ¿Cómo debería incorporarse una
observación del personal de terreno que no
aparezca en los registros digitales?

**Respuesta simulada:**

Debe existir un procedimiento formal para
comunicar observaciones detectadas en terreno,
aunque estas no aparezcan en las plataformas
digitales.

El trabajador debería proporcionar ubicación,
fecha, hora, descripción y fotografías cuando
sea posible.

La observación debería formalizarse mediante
un canal institucional, asignarse a un
responsable y disponer de un identificador
para su seguimiento.

### P8. Restricciones y riesgos

**Pregunta:** ¿Qué restricciones técnicas,
organizacionales o de seguridad considera
relevantes?

**Respuesta simulada:**

Las principales restricciones corresponden
a la conectividad, calidad de los antecedentes,
integración con plataformas existentes
y protección de credenciales.

También deben considerarse las diferencias
en habilidades digitales y las condiciones
de conectividad del personal de terreno.

Una implementación real debería considerar
capacitación y procedimientos alternativos
ante indisponibilidad del sistema.

## 4. Contraste simulado del caso P09-21

Se evaluó hipotéticamente el procedimiento
de comunicación de una anomalía detectada
por personal de terreno mediante:

- Aviso telefónico.
- Envío de antecedentes fotográficos.
- Formalización mediante correo institucional.
- Contacto con el responsable.
- Preparación de un ticket de seguimiento.

**Respuesta simulada:**

El procedimiento podría resultar adecuado
como mecanismo inicial de comunicación.

La llamada telefónica y WhatsApp deberían
utilizarse únicamente como canales iniciales
de aviso, formalizando posteriormente
la información mediante un canal autorizado.

Se propone identificar al responsable,
establecer una prioridad, confirmar la
recepción y mantener seguimiento de la
observación.

**Resultado hipotético:** adecuado con
modificaciones.

Este ejercicio no acredita la validación
organizacional efectiva de P09-21.

No se generó un ticket real ni se realizó
una intervención operacional.

## 5. Hipótesis de mejora

| ID | Hipótesis generada mediante IA | Dimensión |
| --- | --- | --- |
| SIM-H01 | Mejorar la visibilidad de controles cuando existen comentarios extensos | Usabilidad |
| SIM-H02 | Incorporar filtros adicionales de gestiones | Eficiencia |
| SIM-H03 | Formalizar observaciones provenientes de terreno | Inclusión |
| SIM-H04 | Facilitar la verificación de procedencia de antecedentes | Confianza |
| SIM-H05 | Definir procedimientos ante problemas de conectividad | Continuidad |
| SIM-H06 | Definir responsables de administración y mantenimiento | Adopción |
| SIM-H07 | Fortalecer la protección de credenciales y accesos | Seguridad |

SIM-H01 coincide con el hallazgo H01
observado durante las pruebas de Edgar,
registrado en el Issue #39.

Esta coincidencia no constituye evidencia
empírica independiente, dado que la IA
recibió antecedentes de dichas pruebas.

Las hipótesis deberán analizarse junto
con la evidencia real disponible antes
de establecer prioridades de implementación.

## 6. Conclusión simulada

Aqua Trace podría constituir una herramienta
de apoyo para la revisión y trazabilidad
de anomalías asociadas al monitoreo de pozos.

La priorización de eventos, la separación
de responsabilidades y el registro de
decisiones representan funcionalidades
potencialmente útiles.

Una eventual implementación operacional
requeriría resolver aspectos técnicos,
organizacionales y de seguridad.

Esta conclusión corresponde exclusivamente
a una perspectiva hipotética generada
mediante inteligencia artificial.

## 7. Limitaciones metodológicas

- No participó un stakeholder real.
- No se realizó una entrevista efectiva.
- No se obtuvo aprobación organizacional.
- No existe consentimiento ni grabación.
- Las respuestas pueden presentar sesgos
  u omisiones propios de la IA.
- Los resultados no constituyen evidencia
  empírica de aceptación del MVP.
- La simulación no sustituye el requisito
  académico de validación con stakeholder.

La entrevista con un profesional real
queda pendiente para una futura etapa.

## 8. Transparencia en el uso de IA

ChatGPT fue utilizado para asumir un perfil
hipotético, responder las preguntas de la
pauta y proponer oportunidades de mejora.

El responsable de integración determinó
realizar este ejercicio debido a las
restricciones de tiempo.

La responsabilidad del análisis,
priorización y decisiones finales
permanece en los integrantes del Equipo 7.

## 9. Referencias

- [Pauta de stakeholder](../../../pauta-stakeholder.md).
- [Informe de validación](../../../validacion.md).
- [Plan de pruebas](../../../pruebas.md).
- [Issue #39](https://github.com/felipeivan92/PROYECTOPOZOSAPP/issues/39).
