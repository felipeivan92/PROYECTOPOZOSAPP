
# Bitácora de IA - Avance 8

## Seguridad y autenticación de Aqua Trace

**Responsable de seguridad:** Felipe Hernández  
**Equipo:** 7  
**Ramas de trabajo:**
- avance8/seguridad
- avance8/robustecimiento
- avance8/apoyo-seguridad
- avance8/cierre-seguridad
- avance8/cierre-produccion

**Última actualización:** 30 de noviembre de 2026.  
**Estado:** Seguridad integrada y validada en producción. Resultados y evidencias consolidados, con limitaciones documentadas.


## 1. Objetivo

Implementar mecanismos de autenticación, gestión de sesiones,
protección de rutas y autorización de usuarios sobre el objeto
GESTION de Aqua Trace.

Se busca que cada usuario pueda realizar únicamente las
operaciones correspondientes a su rol, manteniendo la
trazabilidad de las decisiones registradas.

## 2. Instrucciones entregadas a la IA

### 2.1. Desarrollo inicial de seguridad

Durante el desarrollo de Felipe se solicitó apoyo para:

- Configurar Supabase y sus mecanismos de seguridad.
- Separar el desarrollo de seguridad del robustecimiento
  funcional.
- Mantener intacta la entrega correspondiente al Avance 7.
- Conservar la paleta de colores corregida según las
  observaciones de la profesora.
- Incorporar pruebas automatizadas y verificar los commits.
- Identificar las actividades que requieren coordinación
  grupal.

### 2.2. Encargo de apoyo a seguridad

Durante la jornada del 28 de noviembre se solicitó apoyo
a la IA para identificar y desarrollar las actividades
que podían adelantarse desde GitHub sin disponer de los
accesos administrativos de Felipe.

El encargo se resume en los siguientes cuatro elementos:

**Contexto:**

La aplicación ya contaba con la integración del desarrollo
de seguridad de Felipe y el robustecimiento funcional
de Omar. Sin embargo, quedaban documentos, pruebas y
evidencias pendientes de completar.

**Intención:**

Adelantar las actividades que podían realizarse desde
GitHub, dejando preparadas las verificaciones que requieren
acceso a Supabase y Vercel.

**Restricciones:**

- No modificar directamente la rama main.
- No alterar el trabajo funcional realizado por Omar.
- No modificar la base de datos ni sus credenciales.
- Conservar el trabajo anterior de Felipe.
- No declarar aprobadas pruebas que no se hayan ejecutado.
- Utilizar una redacción clara y coherente con los
  documentos del equipo.

**Verificación:**

Revisar los archivos existentes, comprobar cada commit
en GitHub, ejecutar las pruebas automatizadas y respaldar
los resultados mediante evidencias.

### 2.3. Encargo de implementación de seguridad en Supabase

Este registro corresponde a una síntesis retrospectiva
del trabajo realizado con apoyo de IA durante la
implementación de seguridad.

No constituye una transcripción literal del prompt
original, cuyo texto completo no se encuentra
respaldado en esta bitácora.

#### Campo 1. Objetivo

Implementar las políticas de acceso y los mecanismos
de seguridad sobre GESTION y sus tablas asociadas,
de acuerdo con los roles y permisos definidos
para Aqua Trace.

#### Campo 2. Instrucción entregada

**Contexto:**

Aqua Trace permite registrar decisiones relacionadas
con eventos de monitoreo de pozos.

Durante el Avance 8 se requiere incorporar
autenticación, autorización y políticas RLS que
protejan la acción principal de la prueba de concepto.

La especificación funcional de referencia corresponde
a la matriz de roles y permisos del proyecto:

| Rol | Crear | Consultar | Actualizar | Dar de baja |
| --- | --- | --- | --- | --- |
| Analista | Solo propios | Solo propios | Ninguno | Ninguno |
| Supervisor | Ninguno | Todos | Todos | Todos |
| Administrador | Ninguno | Ninguno | Ninguno | Ninguno |
| Usuario no autenticado | Ninguno | Ninguno | Ninguno | Ninguno |

La consulta de gestiones se refiere a su información
individual. El resumen operativo agregado puede ser
consultado por los roles operativos autorizados.

[Matriz de permisos y justificaciones](../permisos.md)

**Intención:**

Implementar la seguridad en Supabase y en el servidor
de forma que cada usuario pueda realizar únicamente
las operaciones autorizadas para su rol.

Generar las consultas SQL necesarias para establecer
las políticas, restricciones y comprobaciones de acceso.

**Restricciones:**

- Mantener el alcance sobre GESTION, perfil y evento.
- Aplicar denegación por defecto.
- Verificar identidad, rol y pertenencia del registro.
- No utilizar el ocultamiento de botones como único
  mecanismo de autorización.
- No exponer contraseñas ni claves secretas.
- Conservar los datos originales de las gestiones.
- No permitir la eliminación física de registros.
- Mantener el trabajo separado mediante ramas.
- Utilizar exclusivamente datos y cuentas ficticias.
- No declarar aprobadas pruebas sin haberlas ejecutado.

**Verificación:**

Revisar el código SQL antes de aplicarlo, comprobar
la existencia de las políticas RLS y sus permisos,
realizar pruebas con los roles Analista, Supervisor
y anon, y respaldar los resultados obtenidos.

Comprobar posteriormente el funcionamiento
integrado de la aplicación en Vercel y Supabase.

#### Campo 3. Respuesta obtenida

Con apoyo de IA se elaboró la implementación
de seguridad en dos archivos SQL versionados:

- [001_esquema_inicial.sql](../../db/001_esquema_inicial.sql)
- [002_seguridad_y_validaciones.sql](../../db/002_seguridad_y_validaciones.sql)

La solución incorpora:

- Restricciones de integridad en PostgreSQL.
- Asignación automática de la identidad del usuario.
- Validación del formato UUID v4 para el folio.
- Cinco políticas de seguridad a nivel de fila.
- Permisos mínimos por columna.
- Control de transiciones de estado.
- Asignación automática de campos de auditoría.
- Resumen operativo restringido.
- Revocación de permisos para usuarios no autorizados.

También se elaboraron consultas para comprobar
el comportamiento de las políticas implementadas.

#### Campo 4. Elementos aceptados y corregidos

**Elementos aceptados:**

- Aplicar controles de acceso directamente en Supabase.
- Mantener la autorización en el servidor.
- Limitar la creación de gestiones al Analista.
- Permitir al Supervisor consultar, cerrar y anular
  gestiones.
- Conservar la decisión original después de una anulación.
- Utilizar un resumen agregado sin identidades,
  comentarios ni folios individuales.
- Realizar las comprobaciones SQL mediante registros
  temporales y transacciones con ROLLBACK.

**Ajustes y decisiones durante la implementación:**

El esquema inicial ya contemplaba la asignación
automática del estado y la fecha de creación.

La asignación automática de id_usuario mediante
auth.uid() se incorporó posteriormente en el archivo
002_seguridad_y_validaciones.sql.

Este ajuste permite que la identidad del creador sea
determinada por la base de datos, en lugar de aceptar
libremente un identificador enviado por el usuario.

También se restringieron los campos que pueden
insertarse y actualizarse, evitando modificaciones
directas a la identidad del creador y a la decisión
original.

Las comprobaciones de pertenencia se realizaron
inicialmente mediante una modificación temporal
del rol del segundo perfil, revertida con ROLLBACK.

Posteriormente se habilitó una segunda cuenta real
de Analista para las pruebas independientes.

Estas decisiones corresponden al trabajo registrado
en el repositorio y en las evidencias disponibles.
No se atribuyen errores específicos a la respuesta
original de IA cuando no existe respaldo de ellos.

#### Campo 5. Método de verificación

El responsable ejecutó directamente en Supabase
las comprobaciones de seguridad.

| Grupo | Ejecutadas | Aprobadas |
| --- | --- | --- |
| Analista | 6 | 6 |
| Supervisor | 10 | 10 |
| Pertenencia y resumen | 5 | 5 |
| Acceso anónimo | 5 | 5 |
| Total | 26 | 26 |

Se verificó posteriormente la integridad de la
base de datos, comprobando la conservación de los
perfiles originales, eventos y políticas RLS.

Los resultados se respaldaron mediante consultas
SQL y capturas incorporadas al repositorio.

- [Consultas SQL versionadas](../../db/)
- [Evidencias de seguridad](../evidencias/avance8/README.md)

La ejecución fue realizada por el responsable
del desarrollo y no reemplaza las pruebas
independientes exigidas por la pauta.

## 3. Respuesta obtenida

### 3.1. Desarrollo de seguridad

La IA propuso una arquitectura de autenticación basada en
Supabase Auth, funciones de servidor en Vercel y cookies
seguras para administrar las sesiones.

Durante el desarrollo se incorporaron:

- Módulo de conexión con Supabase.
- Módulo de autenticación.
- Gestión de cookies de sesión.
- API de autenticación.
- Interfaz de inicio de sesión.
- Controlador de acceso al panel interno.
- Módulo de cierre de sesión.
- Módulo compartido de autorización.
- Políticas RLS y permisos por columna.
- Control de transiciones de estado y auditoría.
- Función de resumen operativo.
- Pruebas automatizadas mediante GitHub Actions.

### 3.2. Integración funcional

Omar integró la rama de seguridad con su desarrollo
mediante el Pull Request número 23.

La integración incorporó las operaciones CRUD, las
validaciones funcionales y la conexión de la API
con Supabase.

https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/23

### 3.3. Apoyo al desarrollo de seguridad

Se creó la rama avance8/apoyo-seguridad a partir de
avance8/robustecimiento para complementar el trabajo
sin intervenir directamente las ramas anteriores.

En esta rama se realizaron las siguientes actividades:

- Actualización del documento de permisos.
- Incorporación de las políticas RLS en lenguaje SQL
  dentro de la documentación.
- Preparación de la consulta de verificación del
  resumen operativo.
- Incorporación de dos pruebas de acceso autorizado
  al panel privado.
- Actualización de GitHub Actions.
- Preparación del procedimiento de verificación real.
- Incorporación de la captura de las pruebas aprobadas.
- Actualización del índice de evidencias.

## 4. Elementos aceptados y corregidos

### 4.1. Decisiones aceptadas

- Utilizar ramas independientes para organizar el trabajo.
- Mantener las credenciales fuera del repositorio.
- Utilizar la clave publicable de Supabase para no omitir RLS.
- Verificar la identidad y el perfil desde el servidor.
- Aplicar el principio de denegación por defecto.
- Mantener el azul de acción #1D4ED8 y el fondo #F0F5F7.
- Evitar modificaciones directas sobre main.
- Mantener separados los resultados de pruebas simuladas
  y las verificaciones reales.

### 4.2. Correcciones durante el desarrollo inicial

Durante la revisión del archivo auth.test.mjs se detectó
una línea de texto incorporada accidentalmente al copiar
el código. Se eliminó mediante un commit específico antes
de ejecutar las pruebas.

También se amplió el flujo de GitHub Actions para incorporar
las pruebas de protección del panel y posteriormente
las pruebas del módulo compartido de autorización.

### 4.3. Correcciones realizadas durante el apoyo

Al revisar la documentación se observó que algunas
actividades seguían figurando como pendientes, aunque
ya estaban implementadas en el código.

Se actualizó el documento de permisos utilizando las
políticas SQL versionadas por Felipe.

También se observó que las pruebas del panel comprobaban
el rechazo de accesos indebidos, pero no verificaban
el ingreso correcto de los usuarios autorizados.

Se incorporaron dos pruebas adicionales, una para el
Analista y otra para el Supervisor.

Finalmente, se actualizó GitHub Actions para ejecutar
las pruebas en la rama de apoyo.

## 5. Método de verificación

Los archivos y commits fueron revisados directamente
en GitHub.

Las pruebas automatizadas se ejecutaron mediante
GitHub Actions utilizando Node.js 24.

### 5.1. Resultados iniciales de seguridad

| Grupo de pruebas | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| Autenticación | 8 | 8 | 0 |
| Protección del panel | 7 | 7 | 0 |
| Total inicial | 15 | 15 | 0 |

### 5.2. Ampliación de las pruebas de seguridad

| Grupo de pruebas | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| Autenticación | 8 | 8 | 0 |
| Protección del panel | 7 | 7 | 0 |
| Autorización compartida | 9 | 9 | 0 |
| Total | 24 | 24 | 0 |

### 5.3. Resultados de la versión integrada

| Etapa | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| Integración inicial de Omar | 54 | 54 | 0 |
| Integración con pruebas adicionales | 56 | 56 | 0 |

Las 54 pruebas iniciales fueron informadas por Omar.
Las 56 pruebas posteriores fueron comprobadas mediante
GitHub Actions y respaldadas con una captura.

Estos resultados corresponden a etapas sucesivas
del desarrollo y no deben sumarse entre sí.

### 5.4. Evidencias de ejecución

Pruebas iniciales de autenticación:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46104505197

Pruebas integradas de seguridad:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46105836119

Verificación posterior al módulo de cierre de sesión:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46106275275

Pruebas del módulo compartido de autorización:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46114376018

Pruebas de la versión integrada:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46155172397

Pruebas de la rama de apoyo:

https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46170121687

### 5.5. Capturas de verificación

| Evidencia | Descripción |
| --- | --- |
| [A8_01](../evidencias/avance8/A8_01_resumen_pruebas_autenticacion.png) | Resumen de las pruebas de autenticación. |
| [A8_02](../evidencias/avance8/A8_02_resultados_pruebas_autenticacion.png) | Resultados de las ocho pruebas de autenticación. |
| [A8_03](../evidencias/avance8/A8_03_pruebas_proteccion_panel.png) | Resumen de las pruebas de protección del panel. |
| [A8_04](../evidencias/avance8/A8_04_resultados_integrados_seguridad.png) | Resultados de las quince pruebas iniciales. |
| [AS_01](../evidencias/avance8/AS_01_pruebas_acceso_autorizado.png) | Resultados de las 56 pruebas automatizadas, incluyendo el acceso permitido de ambos roles. |


Las comprobaciones SQL realizadas por Felipe
se encuentran respaldadas mediante las consultas
versionadas y sus respectivas evidencias.

### 5.6. Comprobaciones de seguridad en Supabase

| Grupo | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| RLS del Analista | 6 | 6 | 0 |
| RLS del Supervisor | 10 | 10 | 0 |
| Pertenencia y resumen operativo | 5 | 5 | 0 |
| Acceso anónimo | 5 | 5 | 0 |
| Total | 26 | 26 | 0 |

Las consultas originales fueron incorporadas
al repositorio sin volver a ejecutarlas sobre
la base de datos compartida.

Estas consultas se mantienen como respaldo
histórico y requieren revisar sus condiciones
antes de una nueva ejecución.

### 5.7. Verificación real de integración

El 28 de noviembre de 2026 se realizaron
las comprobaciones de integración en Vercel
Preview y Supabase.

| ID | Verificación | Resultado |
| --- | --- | --- |
| VI-01 | Resumen operativo | Aprobado |
| VI-02 | Acceso sin autenticación | Aprobado |
| VI-03 | Sesión real de Analista | Aprobado |
| VI-04 | Sesión real de Supervisor | Aprobado |
| VI-05 | Cierre de sesión y persistencia | Aprobado |

Se comprobó el registro de una gestión real
con datos ficticios, su cierre, su anulación
lógica y la conservación de sus datos originales.

El responsable verificó los campos de auditoría
directamente en Supabase.

Las evidencias de acceso sin autenticación
fueron actualizadas el 29 de noviembre.

[Documento de verificación de integración](../verificacion_integracion.md)

### 5.8. Integración del apoyo a seguridad

La rama avance8/apoyo-seguridad fue incorporada
mediante el Pull Request número 24.

- [Pull Request 24](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/24)
- [Ejecución posterior de GitHub Actions](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46211391672)

| Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- |
| 56 | 56 | 0 |

### 5.9. Cierre documental

El 29 de noviembre de 2026 se creó la rama
avance8/cierre-seguridad para respaldar los
resultados obtenidos durante el desarrollo.

Con apoyo de IA se realizaron las siguientes
actividades:

| Actividad | Verificación |
| --- | --- |
| Incorporación de evidencias | 27 imágenes respaldadas. |
| Versionamiento de consultas SQL | Siete consultas de verificación disponibles. |
| Actualización del documento de integración | Cinco verificaciones documentadas. |
| Actualización del índice de evidencias | Enlaces a capturas y consultas SQL. |
| Actualización del documento de permisos | Resultados y actividades pendientes actualizados. |
| Actualización de la bitácora | Registro de implementación y verificación. |

Durante la preparación de las evidencias se
detectó una extensión duplicada en el archivo
A8_17_registro_gestion_real.png.

El nombre fue corregido antes de realizar
el commit correspondiente.

También se detectó que una de las consultas
SQL entregadas para su respaldo correspondía
a una copia de las pruebas del Supervisor.

Se solicitó nuevamente la consulta correcta
y se evitó incorporar archivos duplicados.

El responsable realizó los commits y la IA
apoyó la comprobación posterior de los archivos
incorporados a GitHub.

Las modificaciones documentales no implicaron
cambios sobre los datos existentes en Supabase.

### 5.10. Consolidación de las pruebas independientes

El 29 de noviembre de 2026 se incorporaron los
resultados de las pruebas independientes realizadas
por Edgar Romero y Pablo Urrutia.

Con apoyo de IA se revisó la coherencia entre los
informes de pruebas, el README principal, el documento
de permisos y el índice de evidencias.

Durante esta revisión se conservaron las limitaciones
identificadas:

- PF-04: verificación parcial de la interrupción
  de conexión durante el guardado.
- PS-04: cobertura limitada de la revisión
  del historial Git.

Se evitó presentar estas comprobaciones como
resultados completamente satisfactorios.

El responsable realizó las modificaciones y los
commits correspondientes. La IA apoyó la revisión
posterior de los archivos incorporados a GitHub.

Documentación relacionada:

- [Pruebas funcionales](../pruebas-funcionales.md)
- [Pruebas de seguridad](../pruebas-seguridad.md)
- [Índice de evidencias](../evidencias/avance8/README.md)
- [PR 28](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/28)
- [PR 29](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/29)


### 5.11. Revisión del video de seguridad

Se adjuntó el archivo pruebas-seguridad.mp4 a la IA
para apoyar la revisión visual de las pruebas.

Mediante el análisis de fotogramas se identificaron
los siguientes intervalos aproximados:

| Prueba | Intervalo |
| --- | --- |
| PS-01 | 00:18 - 00:50 |
| PS-02 | 00:50 - 01:43 |
| PS-03 | 01:43 - 02:05 |
| PS-04 | 02:05 - 02:30 |

La duración total del archivo es de aproximadamente
2 minutos y 30 segundos.

Se incorporaron las referencias temporales al README
y al documento de permisos.

La revisión visual mantiene la limitación de PS-04
respecto de la cobertura del historial Git.

La IA no verificó el audio ni la disponibilidad
pública del enlace de Google Drive.

### 5.12. Validación definitiva de producción

**Fecha:** 30 de noviembre de 2026.

**Tipo de registro:** síntesis retrospectiva
de la interacción con IA.

**Rama de cierre:** avance8/cierre-produccion.

**Commit funcional validado:** 9f59c5e.

#### Solicitud realizada a la IA

Apoyar la validación definitiva de Aqua Trace,
organizando las comprobaciones necesarias
después de publicar el Avance 8 en producción.

#### Apoyo proporcionado

La IA colaboró en las siguientes actividades:

- Preparación del protocolo de validación.
- Organización de las 13 comprobaciones.
- Definición de las evidencias requeridas.
- Preparación de consultas SQL de solo lectura.
- Interpretación de respuestas HTTP.
- Revisión de los resultados de persistencia.
- Orientación sobre Standard Protection en Vercel.
- Revisión de los archivos incorporados a GitHub.
- Actualización de la documentación de cierre.

#### Actividades realizadas por el responsable

El responsable ejecutó manualmente las pruebas
en Vercel y Supabase, utilizando cuentas
y registros ficticios.

También realizó la configuración de protección
de despliegues, la captura de evidencias y
los commits correspondientes.

#### Resultados obtenidos

| Indicador | Resultado |
| --- | ---: |
| Comprobaciones ejecutadas | 13 |
| Resultados satisfactorios | 13 |
| Resultados desfavorables observados | 0 |
| Evidencias de producción | 20 |
| Consultas SQL ejecutadas en esta etapa | 2 |

Las solicitudes inválidas fueron rechazadas
mediante HTTP 422 y no generaron registros
en la base de datos.

La gestión válida fue creada, cerrada y
posteriormente anulada, conservando su
información original y campos de auditoría.

Las consultas complementarias 3A, 3B y 3C
quedaron disponibles para futuras verificaciones.

#### Revisión y control humano

La IA no ejecutó directamente las pruebas en
producción ni realizó modificaciones sobre
Supabase o la configuración de Vercel.

El responsable conservó el control sobre las
operaciones, la ejecución de pruebas y la
publicación de los cambios.

La revisión de IA se apoyó en las capturas,
los resultados compartidos por el responsable
y la consulta de los archivos de GitHub.

No se inspeccionó de forma independiente
la totalidad del contenido de las capturas.

#### Documentación relacionada

- [Validación definitiva de producción](../validacion_produccion.md)
- [Evidencias de producción](../evidencias/avance8/produccion/README.md)
- [Consultas SQL de producción](../../db/prueba_08_validacion_produccion.sql)
- [PR 30 - Integración hacia dev](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/30)
- [PR 31 - Publicación hacia main](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/31)


## 6. Limitaciones actuales

- Las pruebas automatizadas utilizan servicios
  simulados y no representan por sí solas una
  validación completa del entorno real.

- Las comprobaciones SQL respaldadas dependen
  de las condiciones y cuentas del entorno
  utilizado durante su ejecución original.

- Las verificaciones iniciales en Vercel Preview
  fueron complementadas con 13 comprobaciones
  de producción. Estas verificaciones se limitan
  al alcance del protocolo ejecutado.

- La revisión de despliegues históricos se realizó
  sobre una muestra y no sobre la totalidad de
  los despliegues existentes.



- Los campos de auditoría permiten identificar
  al creador y al último usuario que modificó
  la gestión. No constituyen un historial
  completo de cambios.

- GitHub Actions presentó una advertencia
  relacionada con las versiones utilizadas
  de checkout y setup-node.

- La prueba independiente PF-04 presenta una
  verificación parcial de la interrupción
  de conexión durante el guardado.

- La prueba PS-04 no constituye una revisión
  exhaustiva de todo el historial Git.


- El responsable confirmó el acceso público al
  video y el cumplimiento de la duración exigida.
  La IA no verificó de manera independiente
  el acceso público ni el audio del archivo.


- No se dispone del texto literal completo
  de todos los encargos originales a la IA.
  Los registros retrospectivos se identifican
  como síntesis y no como transcripciones.



## 7. Seguimiento de actividades

### Felipe Hernández

- [x] Implementar autenticación y autorización.
- [x] Implementar políticas RLS.
- [x] Ejecutar comprobaciones SQL.
- [x] Verificar resumen_gestiones en Supabase.
- [x] Comprobar el acceso sin autenticación.
- [x] Verificar las sesiones reales de ambos roles.
- [x] Comprobar el cierre de sesión y la persistencia.
- [x] Incorporar las consultas SQL y sus capturas.
- [x] Habilitar perfiles ficticios de evaluación.
- [x] Confirmar la liberación del entorno Preview.
- [x] Actualizar los documentos de seguridad.
- [x] Incorporar el registro retrospectivo de RLS.
- [x] Integrar la rama de cierre de seguridad mediante PR 26.
- [x] Consolidar los resultados independientes.
- [x] Verificar la conexión funcional en producción.
- [x] Revisar el acceso a despliegues anteriores.
- [x] Habilitar Standard Protection en Vercel.
- [x] Ejecutar las 13 comprobaciones de producción.
- [x] Incorporar las 20 evidencias de producción.
- [x] Respaldar las consultas SQL ejecutadas.
- [x] Consolidar los resultados de producción.
- [ ] Participar en la revisión grupal definitiva.


### Edgar Romero

- [x] Ejecutar y documentar las pruebas funcionales.
- [x] Incorporar las evidencias correspondientes.
- [x] Integrar los resultados mediante PR 29.

### Pablo Urrutia

- [x] Ejecutar y documentar las pruebas de seguridad.
- [x] Incorporar las evidencias correspondientes.
- [x] Incorporar el enlace al video demostrativo.
- [x] Integrar los resultados mediante PR 28.

### Equipo

- [x] Consolidar los resultados independientes.
- [x] Documentar las limitaciones identificadas.
- [x] Incorporar los enlaces al README.
- [x] Preparar el protocolo de validación de producción.
- [x] Revisar visualmente el video demostrativo.
- [x] Identificar los intervalos de cada prueba.
- [x] Comprobar la duración total del archivo.
- [x] Comprobar el acceso público al video.
- [x] Confirmar el cumplimiento de la duración exigida.
- [x] Integrar la versión funcional hacia dev y main.
- [x] Validar el despliegue definitivo en Vercel.
- [x] Incorporar las evidencias de producción.
- [ ] Completar la revisión grupal definitiva.
- [ ] Integrar el cierre documental hacia dev y main.
- [ ] Entregar las credenciales ficticias de evaluación
  a la profesora por correo electrónico.



## 8. Conclusión

El apoyo de IA permitió organizar el desarrollo,
elaborar propuestas de código y consultas SQL,
identificar comprobaciones necesarias y preparar
la documentación del avance.

El responsable de seguridad revisó las propuestas,
ejecutó las comprobaciones reales y respaldó
los resultados obtenidos.

| Tipo de verificación | Resultado |
| --- | --- |
| Pruebas automatizadas integradas | 56 de 56 aprobadas |
| Comprobaciones SQL de seguridad | 26 de 26 aprobadas |
| Verificaciones reales en Preview | 5 de 5 aprobadas |
| Pruebas independientes funcionales | 4 satisfactorias y 1 parcial |
| Pruebas independientes de seguridad | 3 satisfactorias y 1 con alcance limitado |
| Validación definitiva de producción | 13 de 13 satisfactorias |
| Evidencias de desarrollo e integración | 27 |
| Evidencias de pruebas independientes | 30 |
| Evidencias de producción | 20 |
| Total de evidencias gráficas | 77 |

Estos resultados corresponden a diferentes
niveles de comprobación y no deben sumarse
como si fueran una única ejecución.

La validación definitiva de producción fue
realizada el 30 de noviembre de 2026.

El responsable ejecutó las pruebas, revisó
los resultados y realizó los commits.

La IA apoyó la planificación, revisión de
resultados, preparación de consultas SQL y
consolidación de la documentación.

Se mantienen las limitaciones de PF-04 y PS-04.

Las pruebas realizadas no constituyen una
auditoría exhaustiva de seguridad.
