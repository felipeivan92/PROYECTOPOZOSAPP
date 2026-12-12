
# Bitácora de IA · Coordinación y preparación del MVP

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 9  
**Responsable:** Felipe Hernández Álvarez  
**Fecha:** 12 de diciembre de 2026  
**Herramienta utilizada:** ChatGPT  
**Estado:** Registro parcial, en desarrollo.

## 1. Objetivo

Documentar el uso de inteligencia artificial durante
la preparación, coordinación y verificación técnica
del MVP de Aqua Trace.

La IA se utiliza como herramienta de apoyo para
revisar antecedentes, proponer procedimientos,
elaborar consultas SQL y preparar documentación.

Las decisiones, configuraciones y ejecuciones
sobre los sistemas corresponden al responsable
humano y al equipo de trabajo.

## 2. Criterio de registro

Cada uso se documenta considerando:

1. Objetivo.
2. Instrucción entregada a la IA.
3. Propuesta generada.
4. Decisión humana.
5. Verificación, resultado y limitaciones.

Las instrucciones se presentan como resúmenes
de las conversaciones y no como transcripciones
textuales de todos los mensajes.

Una propuesta generada mediante IA no constituye
por sí sola una prueba ejecutada ni un resultado
verificado.

## 3. Registro de usos de IA

### Uso 01 · Revisión de requisitos del Avance 9

- **Objetivo:** identificar los requisitos de la
  entrega y contrastarlos con el estado del proyecto.
- **Instrucción:** continuar con el Avance 9,
  revisar la pauta oficial y recuperar los avances
  existentes en GitHub.
- **Propuesta de IA:** organizar las actividades
  en preparación del MVP, pruebas, validación con
  usuarios, stakeholder, priorización e iteración.
- **Decisión humana:** continuar sobre la arquitectura
  existente y crear una rama específica desde dev.
- **Verificación y resultado:** se comprobó la creación
  de la rama avance9/validacion-mvp y la conservación
  de la versión publicada del Avance 8.

### Uso 02 · Revisión del flujo principal

- **Objetivo:** identificar diferencias entre las
  historias de usuario y la aplicación existente.
- **Instrucción:** revisar el repositorio y establecer
  las funcionalidades necesarias para el MVP.
- **Propuesta de IA:** completar la priorización
  de eventos, presentación de antecedentes,
  comparación de evidencia y trazabilidad.
- **Decisión humana:** continuar utilizando las
  funcionalidades existentes y limitar el alcance
  a datos ficticios y al flujo principal.
- **Verificación y resultado:** se identificaron
  funcionalidades implementadas y pendientes.
  La revisión del código permitió reconocer
  que ya existía una comparación ficticia
  de DGA y LI-COR presentada como texto.

La revisión no acredita que las funcionalidades
pendientes hayan sido implementadas.

### Uso 03 · Elaboración del plan de pruebas

- **Objetivo:** preparar las pruebas técnicas
  anteriores a las sesiones con usuarios.
- **Instrucción:** elaborar un plan que considere
  las historias de usuario y los criterios de
  aceptación del MVP.
- **Propuesta de IA:** cinco criterios de aceptación
  y quince casos de prueba, incluyendo flujos
  completos, caminos alternativos y casos límite.
- **Decisión humana:** incorporar el plan en
  docs/pruebas.md mediante un commit.
- **Verificación y resultado:** se comprobó
  la existencia del documento en GitHub.

### Uso 04 · Revisión de los apuntes 7.1 y 7.2

- **Objetivo:** complementar el plan según la
  metodología de la asignatura.
- **Instrucción:** revisar los apuntes entregados
  y contrastarlos con el plan existente.
- **Propuesta de IA:** incorporar una prueba de
  humo, cinco verificaciones de riesgos éticos,
  cuatro pruebas de rotura, el formato de registro
  de fallas y el procedimiento de regresión.
- **Decisión humana:** ampliar el plan inicial
  de quince a veinticinco casos de prueba.
- **Verificación y resultado:** se comprobó
  en GitHub la incorporación de los 25 casos.

Los 25 casos constituyen una propuesta de cobertura
del equipo, no una cantidad fija exigida
por la asignatura.

Su incorporación documental no implica
que hayan sido ejecutados.

### Uso 05 · Distribución de responsabilidades

- **Objetivo:** organizar el trabajo de los
  cuatro integrantes y evitar duplicidad.
- **Instrucción:** preparar una pauta individual
  de las actividades de cada integrante.
- **Propuesta de IA:** distribuir las tareas
  de desarrollo, pruebas, validación con usuarios,
  coordinación, seguridad e integración.
- **Decisión humana:** utilizar la propuesta
  como base para coordinar el trabajo.
- **Verificación y resultado:** se elaboraron
  instrucciones individuales y un calendario
  interno propuesto.

La asignación definitiva y los compromisos
de cada integrante requieren confirmación grupal.

### Uso 06 · Preparación de instrumentos de validación

- **Objetivo:** preparar los documentos necesarios
  para las sesiones con usuarios y stakeholder.
- **Instrucción:** continuar con la documentación
  de validación utilizando los antecedentes
  de los avances anteriores.
- **Propuesta de IA:** elaborar el informe central
  de validación, actualizar la pauta de usuarios
  y preparar la reunión con stakeholder.
- **Decisión humana:** incorporar los tres documentos
  en la rama de trabajo del Avance 9.
- **Verificación y resultado:** se comprobó
  la existencia de los siguientes archivos:

  - docs/validacion.md.
  - docs/pauta-validacion.md.
  - docs/pauta-stakeholder.md.

Se mantienen pendientes los resultados,
hallazgos y conclusiones de las sesiones.

### Uso 07 · Reactivación de Supabase

- **Objetivo:** recuperar la disponibilidad
  del entorno de evaluación.
- **Instrucción:** revisar el mensaje mostrado
  por Supabase al acceder al proyecto pausado.
- **Propuesta de IA:** reactivar el proyecto
  existente sin reconstruir la base de datos
  ni contratar un plan de pago.
- **Decisión humana:** utilizar la opción
  Resume project y conservar el entorno existente.
- **Verificación y resultado:** el responsable
  ejecutó satisfactoriamente una consulta SQL
  después de reactivar el proyecto.

La causa exacta de la pausa no fue auditada.
Se registra como una limitación de disponibilidad
del entorno gratuito.

### Uso 08 · Configuración de cuentas de evaluación

- **Objetivo:** disponer de cuentas independientes
  para las sesiones y las pruebas técnicas.
- **Instrucción:** preparar los usuarios necesarios
  sin modificar los perfiles anteriores.
- **Propuesta de IA:** crear cinco cuentas de
  participantes y una cuenta independiente QA,
  todas con rol Analista.
- **Decisión humana:** crear los usuarios desde
  Supabase Authentication y ejecutar las consultas
  SQL de asignación de perfiles.
- **Verificación y resultado:** las capturas
  compartidas por el responsable permitieron
  comprobar nueve cuentas activas y confirmadas,
  incluyendo las tres cuentas del Avance 8.

Las seis cuentas nuevas no presentaban gestiones
ni inicios de sesión previos al momento
de la comprobación inicial.

Las contraseñas se administran fuera de GitHub.

### Uso 09 · Verificación posterior a reactivación

- **Objetivo:** comprobar la conservación de los
  registros y la configuración básica de seguridad.
- **Instrucción:** verificar el estado de Supabase
  después de configurar las nuevas cuentas.
- **Propuesta de IA:** ejecutar doce controles
  SQL de solo lectura sobre cantidades, estados,
  registros de referencia, políticas RLS y
  permisos de eliminación física.
- **Decisión humana:** ejecutar la consulta 26
  y conservar la evidencia del resultado.
- **Verificación y resultado:** se revisó la captura
  entregada por el responsable, obteniendo doce
  controles satisfactorios de doce planificados.

Se conservaban 19 gestiones, distribuidas en:

- 15 registradas.
- 1 cerrada.
- 3 anuladas.

La comprobación no constituye una revisión
individual de todos los registros ni una
auditoría exhaustiva de seguridad.

### Uso 10 · Verificación de conectividad

- **Objetivo:** comprobar la comunicación entre
  Vercel y Supabase después de la reactivación.
- **Instrucción:** revisar el funcionamiento
  de Aqua Trace utilizando la cuenta QA.
- **Propuesta de IA:** comprobar el panel,
  la disponibilidad de eventos, el formulario,
  el listado propio y la protección de la API.
- **Decisión humana:** realizar la comprobación
  sobre la aplicación desplegada y compartir
  un video y capturas de pantalla.
- **Verificación y resultado:** la revisión visual
  permitió comprobar el funcionamiento del panel,
  el bloqueo del evento sin respaldo suficiente,
  el listado propio vacío y el mensaje de
  autenticación requerida después del cierre
  de sesión.

El video comienza con la sesión iniciada.
No se revisó su contenido de audio.

La captura de la API no muestra expresamente
el código HTTP 401.

Esta comprobación no sustituye la prueba
de humo definitiva del MVP.

### Uso 11 · Consolidación de evidencias y SQL

- **Objetivo:** mantener la trazabilidad de
  las actividades ejecutadas en Supabase.
- **Instrucción:** preparar el respaldo
  documental de las evidencias y consultas.
- **Propuesta de IA:** crear un índice de
  evidencias y un archivo SQL versionado
  con las consultas 22 a 26.
- **Decisión humana:** incorporar las capturas,
  el índice y las consultas en GitHub.
- **Verificación y resultado:** se comprobó
  la existencia de siete capturas y del archivo
  db/prueba_09_preparacion_mvp.sql.

Las consultas de escritura 23 y 24 se
conservaron comentadas para evitar
ejecuciones accidentales.

La carpeta publicada utiliza la ruta
docs/evidencias/AVANCE 9/PREPARACION/.

El video técnico no fue publicado en GitHub.
La revisión remota de las capturas comprobó
sus nombres y tamaños, pero no permitió
confirmar la anonimización de todas ellas.

### Uso 12 · Actualización del README

- **Objetivo:** consolidar el alcance y el
  estado actual del Avance 9.
- **Instrucción:** actualizar el README
  principal con los antecedentes preparados.
- **Propuesta de IA:** incorporar las historias
  de usuario, el plan de pruebas, la definición
  de terminado, las responsabilidades y
  los enlaces a las evidencias.
- **Decisión humana:** incorporar los cambios
  sin eliminar la documentación del Avance 8.
- **Verificación y resultado:** se comprobó
  la incorporación de las modificaciones
  mediante el commit 89a97cb.

Se mantienen pendientes los resultados de
las pruebas definitivas, sesiones, hallazgos
e implementación de mejoras.

## 4. Control humano del trabajo

La IA propuso documentos, consultas SQL,
procedimientos y criterios de revisión.

El responsable humano realizó las siguientes
actividades:

- Creación de la rama de trabajo.
- Incorporación de archivos y commits.
- Reactivación de Supabase.
- Creación de cuentas de evaluación.
- Asignación de perfiles.
- Ejecución de consultas SQL.
- Comprobaciones sobre la aplicación.
- Obtención y publicación de evidencias.

La IA verificó archivos mediante consultas
al repositorio y revisó las capturas
compartidas durante la conversación.

No ejecutó directamente las operaciones
administrativas de Supabase ni los commits.

## 5. Resguardos y limitaciones

- Se utilizan exclusivamente datos ficticios.
- Las credenciales se mantienen fuera
  del repositorio.
- No se generan resultados ficticios
  de sesiones con usuarios.
- No se generan testimonios ni hallazgos
  atribuidos a participantes inexistentes.
- La IA puede apoyar la organización de
  observaciones anonimizadas, pero no
  sustituye la evidencia original.
- La priorización MoSCoW deberá ser
  acordada por el equipo completo.
- Los consentimientos y grabaciones
  identificables se conservarán en el
  entorno institucional restringido.
- No se incorporarán datos personales
  de los participantes a herramientas de IA.
- Las comprobaciones preliminares no
  sustituyen el plan definitivo de pruebas.

## 6. Resultados de la etapa de preparación

| Indicador | Resultado |
| --- | --- |
| Usos de IA documentados | 12 |
| Cuentas de evaluación y pruebas nuevas | 6 |
| Cuentas totales activas | 9 |
| Controles SQL posteriores a reactivación | 12/12 |
| Evidencias gráficas de preparación | 7 |
| Casos de prueba planificados | 25 |
| Pruebas definitivas ejecutadas | Pendiente |
| Sesiones con usuarios | Pendiente |
| Reunión con stakeholder | Pendiente |
| Priorización MoSCoW | Pendiente |

## 7. Actividades pendientes

- [ ] Completar y verificar el flujo principal.
- [ ] Ejecutar el plan de pruebas.
- [ ] Realizar las sesiones con usuarios.
- [ ] Realizar la reunión con stakeholder.
- [ ] Analizar los hallazgos reales.
- [ ] Priorizar las mejoras con el equipo.
- [ ] Implementar y verificar las mejoras MUST.
- [ ] Registrar la retroalimentación.
- [ ] Actualizar esta bitácora.
- [ ] Integrar y publicar el Avance 9.

## 8. Documentación relacionada

- [README principal](../../README.md).
- [Plan de pruebas](../pruebas.md).
- [Informe de validación](../validacion.md).
- [Pauta de usuarios](../pauta-validacion.md).
- [Pauta de stakeholder](../pauta-stakeholder.md).
- [Evidencias de preparación](../evidencias/AVANCE%209/PREPARACION/README.md).
- [Consultas SQL de preparación](../../db/prueba_09_preparacion_mvp.sql).
- [Bitácora de seguridad del Avance 8](avance8-seguridad.md).

## 9. Cierre parcial

La inteligencia artificial permitió apoyar
la preparación técnica y documental del Avance 9.

Las comprobaciones realizadas permitieron
recuperar el entorno de evaluación y configurar
las cuentas necesarias para las pruebas.

La validación del MVP y las decisiones
sobre sus mejoras permanecen bajo
responsabilidad del equipo.

Esta bitácora será complementada después
de ejecutar las actividades restantes.
