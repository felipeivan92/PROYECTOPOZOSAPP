
# Evidencias de preparación · Avance 9

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Responsable:** Felipe Hernández  
**Fecha:** 12 de diciembre de 2026  
**Estado:** Preparación técnica y validación preliminar del MVP completadas. Pruebas independientes y validación con usuarios pendientes.


## 1. Objetivo

Respaldar las actividades de preparación del
entorno de evaluación del MVP de Aqua Trace,
incluyendo la configuración de cuentas,
la conservación de los registros históricos
y las comprobaciones preliminares de seguridad.

## 2. Reactivación de Supabase

Al iniciar la preparación del Avance 9,
se identificó que el proyecto de Supabase
se encontraba pausado.

Se reactivó el proyecto existente sin reconstruir
la base de datos, modificar las políticas RLS
ni cambiar las variables de entorno de Vercel.

La pausa constituye una limitación de disponibilidad
asociada al entorno gratuito utilizado.

## 3. Índice de evidencias

| Código | Actividad | Resultado | Evidencia |
| --- | --- | --- | --- |
| A9-01 | Disponibilidad de cuentas | Cinco correos disponibles, sin registros previos. | [Captura](A9_01_disponibilidad_cuentas.png) |
| A9-02 | Creación de usuarios | Cinco usuarios nuevos en Authentication. | [Captura](A9_02_creacion_usuarios.png) |
| A9-03 | Asignación de perfiles | Cinco perfiles Analista activos y sin gestiones previas. | [Captura](A9_03_verificacion_perfiles.png) |
| A9-04 | Verificación consolidada | Nueve cuentas activas y confirmadas. | [Captura](A9_04_verificacion_consolidada_cuentas.png) |
| A9-05 | Verificación posterior a reactivación | Doce controles SQL satisfactorios. | [Captura](A9_05_verificacion_posterior_reactivacion.png) |
| A9-06 | Conectividad Vercel y Supabase | Panel operativo con cuenta de pruebas, según comprobación realizada. | Video no publicado en GitHub. |
| A9-07A | Cierre de sesión | Retorno a la pantalla de inicio de sesión. | [Captura](A9_07A_cierre_sesion.png) |
| A9-07B | Protección de la API | Mensaje de autenticación requerida, sin exposición de gestiones. | [Captura](A9_07B_api_sin_autenticacion.png) |
| A9-08 | Creación de cuenta Smoke | Cuenta exclusiva para la prueba de humo. | [Captura](A9_08_creacion_cuenta_smoke.png) |
| A9-09 | Asignación de perfil Smoke | Perfil Analista activo y sin gestiones previas. | [Captura](A9_09_asignacion_perfil_smoke.png) |
| A9-10 | Verificación final de cuentas | Diez cuentas activas y confirmadas, con 19 gestiones históricas conservadas en cantidad. | [Captura](A9_10_verificacion_final_cuentas.png) |
| A9-11 | MVP Analista | Visualización de los cinco eventos priorizados. | [Captura](A9_11_MVP_Analista_Eventos_Priorizados.png) |
| A9-12 | Respaldo insuficiente | Bloqueo visual del registro de gestiones del evento 7002. | [Captura](A9_12_MVP_Analista_Bloqueo_Respaldo_Insuficiente.png) |
| A9-13 | Filtro prioridad Alta | Dos eventos visibles: 7001 y 7002. | [Captura](A9_13_MVP_Filtro_Prioridad_Alta.png) |
| A9-14 | Filtro prioridad Media | Dos eventos visibles: 7003 y 7005. | [Captura](A9_14_MVP_Filtro_Prioridad_Media.png) |
| A9-15 | Filtro prioridad Baja | Un evento visible: 7004. | [Captura](A9_15_MVP_Filtro_Prioridad_Baja.png) |
| A9-16 | Perfil Supervisor | Consulta permitida y registro de nuevas gestiones bloqueado en la interfaz. | [Captura](A9_16_MVP_Supervisor_Restriccion_Por_Rol.png) |
| A9-17A | Gestiones históricas | Consulta de 19 gestiones y acciones disponibles según estado. | [Captura](A9_17A_MVP_Supervisor_Gestiones_Historicas.png) |
| A9-17B | Gestiones históricas | Continuación del listado y conservación de los estados históricos. | [Captura](A9_17B_MVP_Supervisor_Gestiones_Historicas.png) |
| A9-18 | Trazabilidad HU-04 | Navegación hacia el evento 7001 y visualización de gestiones asociadas. | [Captura](A9_18_MVP_Supervisor_Trazabilidad_Evento.png) |
| A9-19 | Carga de eventos | Mensaje de espera y actualización deshabilitada. | [Captura](A9_19_MVP_Estado_Carga_Eventos.png) |
| A9-20 | Carga de gestiones | Mensaje de espera y solicitud pendiente. | [Captura](A9_20_MVP_Estado_Carga_Gestiones.png) |
| A9-21 | Carga completada | Recuperación del panel y respuestas HTTP 200. | [Captura](A9_21_MVP_Carga_Completada.png) |

## 4. Cuentas de evaluación

| Perfil | Cantidad | Rol |
| --- | ---: | --- |
| Participantes externos U01 a U05 | 5 | Analista |
| Evaluación QA | 1 | Analista |
| Evaluación Smoke | 1 | Analista |
| Analistas del Avance 8 | 2 | Analista |
| Supervisor del Avance 8 | 1 | Supervisor |
| Total | 10 | |

Las cinco cuentas destinadas a participantes
no registraban accesos ni gestiones al momento
de su verificación inicial.

En la verificación posterior se identificó un
inicio de sesión en la cuenta U01, realizado
por Pablo durante la preparación del entorno.
La cuenta conserva cero gestiones asociadas.

Las cuentas U02 a U05 permanecen sin accesos
previos ni gestiones registradas.

La cuenta QA se utiliza exclusivamente para
comprobaciones técnicas.

La cuenta Smoke queda reservada para la prueba
P09-16 desde un teléfono. Su perfil Analista
está activo y confirmado, sin accesos previos
ni gestiones al momento de su verificación.

Las contraseñas se administran de forma privada
y no se incorporan al repositorio.

## 5. Comprobaciones posteriores a la reactivación

| Control | Esperado | Obtenido | Resultado |
| --- | --- | --- | --- |
| Gestiones totales | 19 | 19 | Satisfactorio |
| Gestiones registradas | 15 | 15 | Satisfactorio |
| Gestiones cerradas | 1 | 1 | Satisfactorio |
| Gestiones anuladas | 3 | 3 | Satisfactorio |
| Persistencia y auditoría de gestión de referencia | 1 | 1 | Satisfactorio |
| Registros inválidos de referencia | 0 | 0 | Satisfactorio |
| Tablas con RLS habilitado | 3 | 3 | Satisfactorio |
| Políticas RLS esperadas | 5 | 5 | Satisfactorio |
| Permiso DELETE anon | false | false | Satisfactorio |
| Permiso DELETE authenticated | false | false | Satisfactorio |
| Permiso TRUNCATE anon | false | false | Satisfactorio |
| Permiso TRUNCATE authenticated | false | false | Satisfactorio |

Resultado: 12 de 12 controles satisfactorios.

## 6. Consultas ejecutadas

| Consulta | Descripción |
| --- | --- |
| 22 | Disponibilidad de cuentas Avance 9. |
| 23 | Asignación de perfiles Avance 9. |
| 24 | Asignación de perfil QA Avance 9. |
| 25 | Verificación consolidada de cuentas. |
| 26 | Verificación posterior a reactivación. |
| 27 | Asignación de perfil Smoke Avance 9. |
| 28 | Verificación final de cuentas Avance 9. |
Las consultas 22, 25, 26 y 28 son de solo lectura.

Las consultas 23, 24 y 27 incorporan exclusivamente
los perfiles de las nuevas cuentas, sin
sobrescribir perfiles existentes.

## 7. Limitaciones de la verificación

- La conservación de las 19 gestiones se verificó
  mediante cantidades, estados y un registro de
  referencia, no mediante una revisión individual
  de todos los registros históricos.
- La existencia de las políticas RLS no sustituye
  las pruebas de permisos efectivos.
- El video de conectividad comienza con la sesión
  iniciada.
- La captura de la API permite verificar el mensaje
  de autenticación requerida, pero no muestra
  explícitamente el código HTTP 401.
- El video de conectividad no se encuentra
  publicado en el repositorio.
- Las comprobaciones corresponden a la preparación
  técnica y no sustituyen las 25 pruebas del MVP.

## 8. Resultados consolidados

| Indicador | Resultado |
| --- | --- |
| Cuentas activas | 10/10 |
| Correos confirmados | 10/10 |
| Cuentas reservadas para participantes | 5/5 |
| Cuenta exclusiva para prueba de humo | 1/1 |
| Controles posteriores a reactivación | 12/12 |
| Capturas incorporadas al repositorio | 19 |
| Conectividad con Vercel | Operativa |
| Pruebas definitivas del MVP | Pendientes |

## 9. Documentación relacionada

- [Plan de pruebas](../../../pruebas.md).
- [Informe de validación](../../../validacion.md).
- [Pauta de usuarios](../../../pauta-validacion.md).
- [Pauta de stakeholder](../../../pauta-stakeholder.md).
- [Seguridad y permisos](../../../permisos.md).
- [Validación de producción del Avance 8](../../../validacion_produccion.md).
  
## 10. Validación preliminar del MVP integrado

La comprobación se realizó sobre el despliegue Preview
de Vercel correspondiente al Avance 9, posterior a la
aplicación de la migración SQL 003 en Supabase.

| Control | Resultado |
| --- | --- |
| Acceso con perfil Analista | Satisfactorio |
| Visualización de cinco eventos | Satisfactorio |
| Ordenamiento por prioridad | Satisfactorio |
| Filtros de prioridad | 4 de 4 opciones verificadas |
| Bloqueo visual por respaldo insuficiente | Satisfactorio |
| Acceso con perfil Supervisor | Satisfactorio |
| Restricción visual de registro por rol | Satisfactorio |
| Consulta de gestiones históricas | 19 gestiones |
| Gestiones registradas | 15 |
| Gestiones cerradas | 1 |
| Gestiones anuladas | 3 |
| Navegación y trazabilidad HU-04 | Satisfactorio |

### Observación de usabilidad

Al cambiar el filtro de prioridad, el panel de detalle
conserva el evento seleccionado previamente, incluso
cuando este no pertenece a la prioridad filtrada.

Se registra esta observación para su evaluación durante
las pruebas independientes y las sesiones con usuarios.

### Alcance de la comprobación

No se registraron, cerraron ni anularon gestiones durante
esta validación preliminar.

Las comprobaciones visuales no sustituyen las pruebas
independientes de la API, los permisos efectivos ni
las sesiones de validación con usuarios.


## 11. Respaldo previo a la migración SQL 003

El 12 de diciembre de 2026 se generó un respaldo
lógico de la base de datos de Supabase antes de
aplicar la migración correspondiente al Avance 9.

| Parámetro | Resultado |
| --- | --- |
| Proyecto | aqua-trace-avance8 |
| Motor | PostgreSQL 17.12 |
| Herramienta | pg_dump |
| Formato | Custom (.backup) |
| Archivo | AquaTrace_PreMigracion_A9_2026-12-12_233530.backup |
| Tamaño | 410.464 bytes |
| Generación | Exitosa |
| Verificación con pg_restore --list | Satisfactoria |
| Almacenamiento | Local y privado |
| Restauración de prueba | No realizada |

El respaldo no se incorpora al repositorio debido
a que puede contener información sensible.

La verificación confirma la legibilidad del catálogo
del archivo, pero no garantiza una restauración
completa. El respaldo lógico tampoco incluye los
archivos físicos almacenados mediante Storage.

## 12. Aplicación de la migración SQL 003

La migración fue aplicada con autorización del
responsable de integración, previa comunicación
al equipo y generación del respaldo.

| Parámetro | Resultado |
| --- | --- |
| Archivo | db/003_eventos_mvp.sql |
| Migración registrada | 003_eventos_mvp |
| Identificador Supabase | 20261213024024 |
| Fecha local | 12 de diciembre de 2026 |
| Estado | Aplicada correctamente |

Se utilizó el archivo original desarrollado por
Omar, correspondiente al commit e5c119f,
sin modificar su contenido.

### Verificación posterior

| Control | Antes | Después | Resultado |
| --- | ---: | ---: | --- |
| Eventos | 2 | 5 | Satisfactorio |
| Columnas nuevas | 0 | 8 | Satisfactorio |
| Gestiones históricas | 19 | 19 | Conservadas |
| Perfiles | 10 | 10 | Conservados |
| Usuarios | 10 | 10 | Conservados |
| Tablas con RLS | 3 | 3 | Conservadas |
| Políticas RLS | 5 | 5 | Conservadas |
| Nuevas restricciones | 0 | 2 | Validadas |

Se compararon huellas digitales antes y después
de la migración, confirmando la conservación de:

- Contenido de las gestiones históricas.
- Contenido de los perfiles existentes.
- Identificadores de los usuarios.
- Campos originales de los eventos 7001 y 7002.
- Definiciones de las políticas RLS.
- Privilegios de acceso de las tablas verificadas.

## 13. Entorno de evaluación del MVP

| Parámetro | Identificación |
| --- | --- |
| Repositorio | PROYECTOPOZOSAPP |
| Rama de integración | dev |
| Rama del Preview evaluado | avance9/flujo-principal |
| Commit del Preview | e5c119f |
| Plataforma | Vercel |
| Despliegue | dpl_4KD7VvfEodMpu3dvRtGJ9EwE5Lhi |
| Base de datos | aqua-trace-avance8 |
| Migración requerida | 003_eventos_mvp |

Se generó un Shareable Link temporal para permitir
el acceso de los evaluadores al despliegue protegido.

El enlace compartible se administra de forma privada
y no se incorpora al repositorio.

La autenticación propia de Aqua Trace se mantiene
habilitada.

La preparación técnica y las comprobaciones visuales
se completaron satisfactoriamente. Queda pendiente
la ejecución independiente del plan de pruebas y la
validación con usuarios y stakeholder.

## 14. Verificación de estados de carga

El 13 de diciembre de 2026 se realizó una
comprobación complementaria utilizando la cuenta
QA y las herramientas de desarrollo del navegador.

Se simularon conexiones 3G y Slow 4G sin
modificar el código ni la base de datos.

| Control | Resultado |
| --- | --- |
| Mensaje de carga de eventos | Satisfactorio |
| Mensaje de carga de gestiones | Satisfactorio |
| Deshabilitación temporal de botones de actualización | Satisfactorio |
| Solicitudes en estado Pending | Verificado |
| Respuestas HTTP 200 | Verificado |
| Recuperación del panel | Satisfactorio |
| Habilitación posterior de controles | Satisfactorio |

### Evidencias

- [A9-19 - Carga de eventos](A9_19_MVP_Estado_Carga_Eventos.png).
- [A9-20 - Carga de gestiones](A9_20_MVP_Estado_Carga_Gestiones.png).
- [A9-21 - Carga completada](A9_21_MVP_Carga_Completada.png).

Resultado: satisfactorio dentro del escenario
de conexión lenta ensayado.

Esta comprobación no constituye una evaluación
exhaustiva de rendimiento o interrupciones de red.

La carpeta de preparación contiene un total
de 22 evidencias gráficas.
