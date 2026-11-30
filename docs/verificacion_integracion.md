
# Verificación de integración · Aqua Trace

**Equipo:** 7  
**Avance:** 8  
**Responsable de ejecución:** Felipe Hernández  
**Rama de aplicación:** avance8/robustecimiento  
**Estado:** Verificación real completada en Vercel Preview.

## 1. Objetivo

Comprobar que los componentes de seguridad y robustecimiento
funcional trabajen correctamente en conjunto, utilizando
la aplicación desplegada en Vercel y la base de datos
de Supabase.

Estas verificaciones permiten entregar una versión funcional
a Edgar y Pablo para realizar sus pruebas independientes.

## 2. Antecedentes

Omar integró la rama de seguridad con su desarrollo
funcional mediante el Pull Request número 23.

La aplicación incorpora autenticación, autorización,
operaciones CRUD, validaciones y políticas RLS.

Posteriormente, en la rama avance8/apoyo-seguridad,
se agregaron dos pruebas automatizadas para comprobar
el acceso permitido al panel de Analista y Supervisor.

Este desarrollo fue incorporado mediante el Pull Request
número 24.

### Resultados de pruebas automatizadas

| Pruebas ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- |
| 56 | 56 | 0 |

[Ejecución de GitHub Actions](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46211391672)

Estos resultados corresponden a pruebas automatizadas
de desarrollo y complementan las verificaciones reales
realizadas en Supabase y Vercel.

## 3. Entorno de verificación

| Antecedente | Información |
| --- | --- |
| URL de Vercel Preview | https://proyecto-pozos-q38m7oc7i-proyecto-pozos.vercel.app/ |
| Commit evaluado en Preview | 34b0cb4 |
| Commit posterior a la integración del PR 24 | 0da00f6 |
| Fecha de ejecución | 28 de noviembre de 2026 |
| Fecha de actualización de capturas VI-02 | 29 de noviembre de 2026 |
| Base de datos | Entorno de pruebas de Aqua Trace en Supabase |
| Datos utilizados | Ficticios |
| Responsable | Felipe Hernández |

Las verificaciones corresponden al entorno Preview y no
constituyen una validación del despliegue definitivo
de producción.

## 4. Verificaciones de integración

### VI-01. Resumen operativo en Supabase

**Objetivo:**

Comprobar que la función resumen_gestiones existe
y tiene los permisos correspondientes.

**Procedimiento:**

1. Ingresar al SQL Editor de Supabase.
2. Ejecutar la consulta db/prueba_06_resumen_operativo.sql.
3. Revisar la configuración y los permisos.
4. Guardar una captura del resultado.

**Resultado esperado y observado:**

| Comprobación | Esperado | Observado |
| --- | --- | --- |
| Existencia de la función | Una fila | Una fila |
| Esquema | public | public |
| SECURITY DEFINER | Habilitado | Habilitado |
| Volatilidad | STABLE | STABLE |
| search_path | Vacío | Vacío |
| Ejecución por authenticated | Permitida | Permitida |
| Ejecución por anon | Denegada | Denegada |

**Resultado:** Aprobado.

**Respaldos:**

- [A8_14 - Verificación del resumen operativo](evidencias/avance8/A8_14_verificacion_resumen_operativo.png)
- [Consulta SQL](../db/prueba_06_resumen_operativo.sql)

### VI-02. Acceso sin autenticación

**Objetivo:**

Comprobar que el panel y la API no permiten el acceso
a usuarios sin sesión.

**Procedimiento:**

1. Abrir la versión integrada de Vercel Preview
   en una ventana de incógnito.
2. Acceder directamente a las rutas protegidas.
3. Consultar la API sin iniciar sesión.
4. Comprobar que el HTML privado no esté disponible
   como archivo público.

**Resultado observado:**

| Ruta | Resultado |
| --- | --- |
| / | Redirección al inicio de sesión |
| /panel | Redirección al inicio de sesión |
| /index.html | Redirección al inicio de sesión |
| /api/panel | Redirección al inicio de sesión |
| /api/gestion | HTTP 401 |
| /src/private/panel.html | HTTP 404 |
| /panel.html | HTTP 404 |

Las siete rutas comprobadas presentaron el
comportamiento esperado.

Las capturas de respaldo fueron obtenidas nuevamente
el 29 de noviembre de 2026.

**Resultado:** Aprobado.

**Respaldos:**

- [A8_15A - Acceso sin autenticación](evidencias/avance8/A8_15A_acceso_sin_autenticacion.png)
- [A8_15B - API sin autenticación](evidencias/avance8/A8_15B_api_sin_autenticacion.png)
- [A8_15C - Archivo privado no disponible](evidencias/avance8/A8_15C_archivo_privado_no_disponible.png)

### VI-03. Sesión real de Analista

**Objetivo:**

Verificar que el Analista pueda registrar y consultar
sus propias gestiones.

**Procedimiento:**

1. Iniciar sesión con la cuenta de Analista.
2. Seleccionar el evento ficticio 7001.
3. Seleccionar Validar evento como acción.
4. Seleccionar Ticket requerido como resultado.
5. Ingresar el comentario de prueba.
6. Guardar la gestión.
7. Registrar el folio generado.
8. Comprobar el listado y el resumen operativo.
9. Verificar que no dispone de acciones de cierre
   ni anulación.

**Resultado observado:**

| Campo | Información |
| --- | --- |
| Evento | 7001 |
| Acción | Validar evento |
| Resultado | Ticket requerido |
| Comentario | Prueba VI-03 de integración real. |
| Estado inicial | Registrada |
| Folio | 8f755943-e9a5-4503-b387-b3f57df4ef9b |
| Fecha local | 28-11-2026 21:57:02 |
| Rol creador | Analista |

La gestión fue registrada correctamente y apareció
en el listado del Analista.

El resumen operativo se actualizó de cero a una
gestión registrada.

El Analista no disponía de las acciones de cierre
ni anulación.

**Resultado:** Aprobado.

**Respaldos:**

- [A8_16 - Sesión de Analista](evidencias/avance8/A8_16_sesion_analista.png)
- [A8_17 - Registro de gestión y resumen operativo](evidencias/avance8/A8_17_registro_gestion_real.png)

### VI-04. Sesión real de Supervisor

**Objetivo:**

Comprobar que el Supervisor pueda consultar y actualizar
las gestiones sin modificar la decisión original.

**Procedimiento:**

1. Cerrar la sesión de Analista.
2. Iniciar sesión como Supervisor.
3. Buscar la gestión creada durante VI-03.
4. Comprobar que el registro de nuevas gestiones
   no está habilitado para este rol.
5. Cerrar la gestión.
6. Verificar el cambio de estado.
7. Anular la gestión indicando un motivo ficticio.
8. Comprobar que se conserva el registro original.

**Resultado observado:**

| Comprobación | Resultado |
| --- | --- |
| Acceso al panel | Permitido |
| Consulta de la gestión del Analista | Permitida |
| Registro de nuevas gestiones | No habilitado |
| Estado inicial | Registrada |
| Estado intermedio | Cerrada |
| Estado final | Anulada |
| Conservación del folio original | Confirmada |
| Conservación del comentario original | Confirmada |

Motivo de anulación:

Prueba VI-04 de anulación y conservación del registro.

El Supervisor pudo cerrar y anular la gestión.

La anulación no eliminó físicamente el registro
y el resumen operativo reflejó su nuevo estado.

**Resultado:** Aprobado.

**Respaldos:**

- [A8_19 - Sesión de Supervisor](evidencias/avance8/A8_19_sesion_supervisor.png)
- [A8_20 - Cierre de gestión](evidencias/avance8/A8_20_cierre_gestion.png)
- [A8_21 - Anulación de gestión](evidencias/avance8/A8_21_anulacion_gestion.png)

### VI-05. Cierre de sesión y persistencia

**Objetivo:**

Comprobar que las sesiones se cierren correctamente
y que las gestiones permanezcan almacenadas.

**Procedimiento:**

1. Cerrar la sesión de Supervisor.
2. Intentar ingresar nuevamente al panel.
3. Comprobar que la API rechaza el acceso sin sesión.
4. Iniciar nuevamente sesión como Analista.
5. Consultar el folio generado durante VI-03.
6. Verificar que conserva su estado Anulada.
7. Confirmar en Supabase la existencia del registro
   y sus campos de auditoría.
8. Cerrar nuevamente la sesión.

**Resultado observado:**

El acceso al panel y a la API fue rechazado después
del cierre de sesión.

Al iniciar nuevamente sesión como Analista, la gestión
continuaba disponible con estado Anulada.

La consulta directa a Supabase confirmó los siguientes
datos:

| Campo | Resultado |
| --- | --- |
| Folio | 8f755943-e9a5-4503-b387-b3f57df4ef9b |
| Estado | Anulada |
| Rol creador | Analista |
| Rol actualizador | Supervisor |
| Fecha de creación UTC | 29-11-2026 00:57:02 |
| Fecha de actualización UTC | 29-11-2026 01:03:18 |
| Motivo de anulación | Conservado |
| Comentario original | Conservado |
| Auditoría coherente | true |

La diferencia entre las fechas locales y las fechas
almacenadas en Supabase corresponde a la zona horaria.

Los campos de auditoría permiten identificar al creador
y al último usuario que actualizó la gestión. No
constituyen un historial completo de modificaciones.

**Resultado:** Aprobado.

**Respaldos:**

- [A8_22 - Cierre de sesión](evidencias/avance8/A8_22_cierre_sesion.png)
- [A8_23 - Persistencia de datos](evidencias/avance8/A8_23_persistencia_datos.png)
- [Consulta SQL de persistencia y auditoría](../db/prueba_07_persistencia_auditoria.sql)

## 5. Resumen de resultados

| ID | Verificación | Resultado |
| --- | --- | --- |
| VI-01 | Resumen operativo en Supabase | Aprobado |
| VI-02 | Acceso sin autenticación | Aprobado |
| VI-03 | Sesión real de Analista | Aprobado |
| VI-04 | Sesión real de Supervisor | Aprobado |
| VI-05 | Cierre de sesión y persistencia | Aprobado |

| Total | Aprobadas | Fallidas |
| --- | --- | --- |
| 5 | 5 | 0 |

## 6. Registro de incidencias y consideraciones

Durante la preparación de las pruebas fue necesario
habilitar el acceso al entorno Preview de Vercel.

Una vez disponible el acceso, se realizaron las cinco
verificaciones de integración.

No quedaron verificaciones VI pendientes ni fallidas.

La configuración del despliegue definitivo de producción
y la revisión del acceso a despliegues anteriores deberán
comprobarse antes de la entrega final.

Las gestiones generadas durante las pruebas se conservan
como respaldo. No deben eliminarse físicamente.

## 7. Liberación para pruebas independientes

El 28 de noviembre de 2026 se confirmó que la aplicación
se encontraba en condiciones de ser evaluada por Edgar
y Pablo.

Posteriormente se habilitó una segunda cuenta de Analista
para facilitar la comprobación independiente del
aislamiento de registros entre usuarios con el mismo rol.

Los perfiles ficticios habilitados son:

| Perfil | Rol |
| --- | --- |
| Analista Demo | Analista |
| Analista B | Analista |
| Supervisor Demo | Supervisor |

[ A8_25 - Configuración del segundo Analista ](evidencias/avance8/A8_25_configuracion_analista_b.png)

| Responsable | Actividad | Estado |
| --- | --- | --- |
| Felipe | Verificación real de integración | Completada |
| Edgar | Pruebas independientes funcionales | Liberado para evaluación |
| Pablo | Pruebas independientes de seguridad | Liberado para evaluación |

Las pruebas de integración realizadas por Felipe no
reemplazan las pruebas independientes de robustecimiento
y seguridad exigidas en el Avance 8.

Los resultados independientes se documentarán en sus
respectivos archivos y serán revisados antes de la
integración definitiva.

Las contraseñas, tokens y claves secretas no deberán
incorporarse al repositorio ni a las evidencias.

## 8. Conclusión

Las cinco verificaciones realizadas permitieron comprobar
el funcionamiento integrado de la autenticación,
los permisos, el registro de gestiones, las transiciones
de estado y la persistencia de los datos.

La aplicación quedó habilitada para las pruebas
independientes del equipo en el entorno Preview.
