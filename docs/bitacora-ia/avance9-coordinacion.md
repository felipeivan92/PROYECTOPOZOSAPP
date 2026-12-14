
# Bitácora de IA · Coordinación y preparación del MVP

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 9  
**Responsable:** Felipe Hernández Álvarez  
**Fecha:** 12 de diciembre de 2026  
**Herramienta utilizada:** ChatGPT  
**Estado:** Registro consolidado; publicación definitiva pendiente.


## 1. Objetivo

Documentar el uso de inteligencia artificial durante
la preparación, coordinación y verificación técnica
del MVP de Aqua Trace.

La IA se utiliza como herramienta de apoyo para
revisar antecedentes, proponer procedimientos,
elaborar consultas SQL y preparar documentación.

Las decisiones y autorizaciones corresponden al
responsable humano y al equipo. La IA puede
ejecutar operaciones mediante conexiones autorizadas,
bajo supervisión y control del responsable.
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

### Uso 13 · Preparación de cuenta Smoke

- **Objetivo:** disponer de una cuenta independiente
  para ejecutar la prueba de humo P09-16.
- **Instrucción:** preparar una cuenta adicional
  sin utilizar las reservadas para participantes.
- **Propuesta de IA:** crear una cuenta con perfil
  Analista y verificar su estado inicial.
- **Decisión humana:** habilitar la cuenta Smoke
  exclusivamente para las pruebas técnicas.
- **Verificación y resultado:** se comprobaron
  diez cuentas activas y confirmadas antes
  de iniciar las pruebas independientes.

### Uso 14 · Conexión de plataformas y respaldo

- **Objetivo:** verificar el entorno técnico antes
  de aplicar la migración del MVP.
- **Instrucción:** conectar GitHub, Supabase y Vercel,
  comprobar el entorno y generar un respaldo.
- **Propuesta de IA:** utilizar pg_dump para generar
  un respaldo lógico y pg_restore --list para
  verificar la legibilidad de su catálogo.
- **Decisión humana:** autorizar las conexiones,
  proteger las credenciales y generar el respaldo.
- **Verificación y resultado:** respaldo generado
  correctamente, con un tamaño de 410.464 bytes.

No se ejecutó una restauración completa de prueba.

Durante el procedimiento se identificó un riesgo
de exposición de credenciales. El responsable
confirmó que la contraseña fue protegida antes
de autorizar la migración.

### Uso 15 · Aplicación controlada de migración SQL 003

- **Objetivo:** habilitar los antecedentes y eventos
  ficticios requeridos por el MVP.
- **Instrucción:** aplicar la migración original
  después de verificar el respaldo y comunicar
  la intervención al equipo.
- **Propuesta de IA:** comparar el estado anterior
  y posterior de la base de datos.
- **Decisión humana:** autorizar expresamente
  la ejecución de la migración.
- **Ejecución:** la IA aplicó la migración mediante
  la conexión autorizada a Supabase.
- **Verificación y resultado:** migración registrada
  con identificador 20261213024024.

Se verificaron cinco eventos, ocho columnas nuevas,
dos restricciones validadas y la conservación de
las 19 gestiones, diez perfiles, identificadores
de usuarios, políticas RLS y privilegios revisados.

### Uso 16 · Validación preliminar del MVP

- **Objetivo:** comprobar visualmente el funcionamiento
  del MVP posterior a la migración.
- **Instrucción:** revisar las capturas obtenidas
  utilizando los perfiles Analista y Supervisor.
- **Propuesta de IA:** verificar eventos priorizados,
  filtros, respaldo insuficiente, restricciones
  por rol y trazabilidad.
- **Decisión humana:** ejecutar las comprobaciones
  sin modificar las gestiones históricas.
- **Verificación y resultado:** se incorporaron
  nueve nuevas capturas, alcanzando un total
  de 19 evidencias gráficas de preparación.

Se observó que el panel de detalle conserva
el evento previamente seleccionado cuando cambia
el filtro de prioridad.

Esta observación queda pendiente de evaluación
durante las pruebas y sesiones con usuarios.

### Uso 17 · Consolidación documental y coordinación

- **Objetivo:** mantener la trazabilidad del entorno
  y coordinar las actividades pendientes.
- **Instrucción:** verificar commits, rutas, nombres
  de archivos y actualizar la documentación.
- **Propuesta de IA:** corregir evidencias faltantes,
  normalizar nombres, actualizar el índice,
  consolidar las consultas SQL y preparar
  el informe de validación y la pauta del stakeholder.
- **Decisión humana:** incorporar los cambios
  documentales mediante commits en dev.
- **Verificación y resultado:** se comprobaron
  los archivos y commits correspondientes en GitHub.

Se confirmó que los cambios documentales no
modificaron el código funcional integrado.

Las pruebas independientes se mantienen bajo
responsabilidad de Edgar y la validación con
usuarios bajo responsabilidad de Pablo.


### Uso 18 · Consolidación de pruebas independientes

- **Objetivo:** revisar los resultados de QA
  entregados por Edgar.
- **Instrucción:** verificar las evidencias,
  resultados, limitaciones y commits.
- **Propuesta de IA:** aceptar la cobertura
  alternativa de P09-02 y P09-03 y el alcance
  limitado de P09-25, conservando las reservas.
- **Decisión humana:** Felipe autorizó
  expresamente ambas decisiones.
- **Verificación y resultado:** se consolidaron
  los 25 casos abordados y se registró el
  hallazgo H01 mediante el Issue #39.

No se declaró el cumplimiento íntegro
de los 25 escenarios originales.

### Uso 19 · Comprobaciones complementarias del MVP

- **Objetivo:** verificar los estados transitorios
  de carga y recuperación del panel.
- **Instrucción:** revisar el código y las capturas
  obtenidas durante las pruebas.
- **Propuesta de IA:** simular conexiones lentas
  mediante las herramientas del navegador.
- **Decisión humana:** ejecutar las comprobaciones
  utilizando la cuenta QA, sin modificar los
  datos compartidos.
- **Verificación y resultado:** se obtuvieron
  tres evidencias gráficas adicionales,
  alcanzando un total de 22.

También se verificó mediante una consulta
de solo lectura en Supabase la existencia
y estado de las cinco cuentas de participantes.

### Uso 20 · Revisión complementaria de seguridad

- **Objetivo:** identificar y documentar una
  posible exposición de credenciales.
- **Instrucción:** revisar el historial de GitHub
  y las evidencias eliminadas de la rama
  de validación con usuarios.
- **Propuesta de IA:** confirmar la exposición,
  rotar las credenciales afectadas y documentar
  los riesgos residuales.
- **Decisión humana:** Felipe confirmó que la
  imagen contenía contraseñas y que estas
  habían sido modificadas.
- **Verificación y resultado:** se comprobó
  la eliminación del archivo de la rama y
  se documentó la rotación informada.

La IA no verificó independientemente el
cambio de contraseñas ni la revocación
de sesiones anteriores.

El tratamiento del historial Git permanece
pendiente.

### Uso 21 · Simulación de entrevista con stakeholder

- **Fecha:** 13 de diciembre de 2026.
- **Herramienta:** ChatGPT.
- **Objetivo:** identificar posibles necesidades
  organizacionales, condiciones de adopción
  y oportunidades de mejora.
- **Instrucción:** asumir el perfil hipotético
  de un supervisor operacional relacionado
  con el monitoreo de recursos hídricos y
  responder las preguntas de la entrevista.
- **Antecedentes proporcionados:** contexto
  del proyecto, historias de usuario,
  funcionalidades del MVP, pauta de entrevista
  y resultados de las pruebas técnicas.
- **Propuesta de IA:** generar ocho respuestas
  hipotéticas, contrastar P09-21 e identificar
  siete hipótesis de mejora.
- **Decisión humana:** Felipe determinó
  realizar la simulación debido a las
  restricciones de tiempo que impidieron
  concretar la entrevista real.
- **Verificación y resultado:** se documentó
  el ejercicio utilizando el código SIM-S01
  y se incorporaron sus limitaciones al
  informe de validación.

La simulación no constituye una entrevista
efectiva ni evidencia empírica de aceptación
organizacional.

No se generaron consentimientos, grabaciones
ni testimonios atribuidos a participantes
reales.

Las hipótesis serán consideradas antecedentes
complementarios para el análisis del equipo.

Documento de respaldo:
[Simulación SIM-S01](../evidencias/AVANCE%209/STAKEHOLDER/simulacion-stakeholder-ia.md).

### Uso 22 · Consolidación y priorización MoSCoW

- **Objetivo:** consolidar los hallazgos
  técnicos y las observaciones de usuarios.
- **Instrucción:** revisar los resultados
  y organizar las propuestas de mejora.
- **Propuesta de IA:** consolidar 15 mejoras
  distribuidas en las cuatro categorías.
- **Decisión humana:** aprobar M01, M02
  y M12 como prioridades imprescindibles.
- **Resultado:** priorización documentada
  en el informe y tablero GitHub Projects.

### Uso 23 · Revisión de la regresión H01

- **Objetivo:** comprobar la corrección M01.
- **Instrucción:** revisar los cambios,
  pruebas y evidencias entregados por el equipo.
- **Propuesta de IA:** verificar controles,
  comentarios extensos y permisos por rol.
- **Decisión humana:** integrar los cambios
  y las evidencias de regresión.
- **Resultado:** PR #40 y PR #41 integrados.
  REG01 satisfactoria dentro de su alcance.

### Uso 24 · Seguridad de sesiones e historial

- **Objetivo:** mitigar la incidencia de
  exposición de credenciales de evaluación.
- **Instrucción:** verificar las sesiones
  anteriores y evaluar el riesgo residual.
- **Propuesta de IA:** revocación selectiva
  y comprobación de los registros conservados.
- **Decisión humana:** autorizar expresamente
  la revocación de dos sesiones de U01.
- **Resultado:** dos sesiones revocadas
  mediante Supabase y conservación de las
  cantidades de usuarios, perfiles, eventos
  y gestiones.

La IA también verificó el historial Git
y documentó el riesgo residual M03.

No se ejecutó una reescritura del historial.

### Uso 25 · Implementación y regresión M12

- **Objetivo:** mejorar la comunicación
  ante respaldo insuficiente.
- **Instrucción:** incorporar un aviso
  explicativo sin modificar las restricciones.
- **Propuesta de IA:** ajustar HTML, CSS,
  JavaScript y pruebas automatizadas.
- **Decisión humana:** implementar los
  cambios, ejecutar verificaciones visuales
  e integrar el PR #44.
- **Resultado:** 68 pruebas automatizadas
  aprobadas y regresión REG02 documentada.

### Uso 26 · Consolidación documental

- **Objetivo:** preparar el cierre del Avance 9.
- **Instrucción:** actualizar los informes,
  evidencias y registros de coordinación.
- **Propuesta de IA:** consolidar resultados,
  redactar conclusiones y preparar un mensaje
  de retroalimentación para los participantes.
- **Decisión humana:** incorporar los
  documentos y gestionar la comunicación.
- **Resultado:** informes actualizados
  mediante commits verificados en GitHub.

Se mantiene pendiente la confirmación
individual de la retroalimentación y la
verificación final de la versión consolidada.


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

La IA verificó archivos y commits mediante la
conexión autorizada a GitHub y revisó las capturas
compartidas durante la conversación.

Mediante las conexiones autorizadas a Supabase
y Vercel, también realizó consultas de solo lectura,
aplicó la migración SQL 003 previa autorización
expresa del responsable y generó un enlace
temporal de acceso al despliegue protegido.

El responsable humano conservó el control de las
decisiones, autorizaciones y cambios del entorno.

Los commits de documentación y evidencias fueron
realizados por el responsable humano y verificados
posteriormente mediante la IA.


## 5. Resguardos y limitaciones

- Se utilizan exclusivamente datos ficticios.
- Las credenciales no deben publicarse en el
  repositorio. Se confirmó una incidencia de
  exposición en una evidencia gráfica, con
  rotación de las contraseñas afectadas.
  Los riesgos residuales se documentaron
  en el plan de pruebas.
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
| Usos de IA documentados | 26 |
| Cuentas de evaluación y pruebas nuevas | 7 |
| Cuentas totales activas verificadas | 10 |
| Controles SQL posteriores a reactivación | 12/12 |
| Evidencias gráficas de preparación | 22 |
| Respaldo previo a migración | Generado y verificado |
| Migración SQL 003 | Aplicada |
| Eventos ficticios disponibles | 5 |
| Gestiones conservadas durante la migración | 19/19 |
| Pruebas automatizadas iniciales | 66/66 |
| Pruebas automatizadas posteriores | 68/68 |
| Casos de prueba planificados | 25 |
| Pruebas independientes | Aceptadas con reservas |
| Sesiones con usuarios | 5 de 5 reportadas |
| Reunión con stakeholder | No realizada |
| Simulación mediante IA | SIM-S01 completada |
| Propuestas MoSCoW | 15 |
| Prioridades MUST ejecutadas | 3 de 3 |
| Regresiones dirigidas | REG01 y REG02 |
| Sesiones anteriores revocadas | 2 |
| Riesgo residual M03 | Evaluado y documentado |
| Retroalimentación posterior | Gestionada |



## 7. Actividades pendientes

- [x] Completar el flujo principal.
- [x] Consolidar las pruebas con reservas.
- [x] Consolidar los resultados reportados por Pablo.
- [ ] Realizar entrevista con stakeholder real.
- [x] Documentar la simulación SIM-S01.
- [x] Analizar los hallazgos reportados.
- [x] Priorizar las mejoras mediante MoSCoW.
- [x] Implementar y verificar las tres MUST.
- [x] Gestionar la retroalimentación posterior.
- [ ] Confirmar su entrega individual.
- [x] Evaluar el riesgo residual M03.
- [ ] Ejecutar el tratamiento del historial Git.
- [x] Actualizar esta bitácora.
- [ ] Verificar la versión consolidada.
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

## 9. Cierre de coordinación

La inteligencia artificial apoyó la
preparación técnica, la revisión de
evidencias, la implementación de mejoras
y la consolidación documental del Avance 9.

Las decisiones de priorización,
autorización e integración permanecieron
bajo control humano.

Se ejecutaron las tres prioridades MUST
y sus verificaciones correspondientes.

La simulación de stakeholder mediante IA
no sustituye una entrevista real.

Se mantienen documentadas las limitaciones
metodológicas y de seguridad, junto con
las actividades pendientes de verificación
final y publicación.

