
# Evidencias de robustecimiento funcional

**Proyecto:** Aqua Trace
**Equipo:** 7
**Avance:** 8
**Responsable:** Edgar Romero
**Estado:** Pendiente de ejecución.

## 1. Objetivo

Registrar los resultados de las pruebas independientes
de robustecimiento funcional realizadas sobre Aqua Trace.

Las evidencias permitirán comprobar el comportamiento
de la aplicación ante errores de ingreso, solicitudes
duplicadas, problemas de conexión y consultas inválidas.

El procedimiento de cada prueba se encuentra en:

[Pruebas funcionales](../../../pruebas-funcionales.md)

## 2. Entorno de pruebas

| Antecedente | Información |
| --- | --- |
| Fecha de ejecución | Pendiente |
| Dirección de Vercel | Pendiente |
| Commit evaluado | Pendiente |
| Navegador utilizado | Pendiente |
| Responsable | Edgar Romero |
| Datos utilizados | Ficticios |

## 3. Evidencias de pruebas obligatorias

| ID | Prueba | Archivo previsto | Estado |
| --- | --- | --- | --- |
| PF-01 | Campo obligatorio vacío | EF_01_campo_obligatorio_vacio.png | Pendiente |
| PF-02 | Doble envío | EF_02_control_duplicados.png | Pendiente |
| PF-03 | Longitud excesiva | EF_03_longitud_excesiva.png | Pendiente |
| PF-04 | Interrupción de conexión | EF_04A_error_conexion.png | Pendiente |
| PF-04 | Recuperación de conexión | EF_04B_recuperacion_conexion.png | Pendiente |
| PF-05 | Registro inexistente | EF_05_registro_inexistente.png | Pendiente |

Se podrán incorporar capturas adicionales para respaldar
las solicitudes directas a la API y comprobar que los
registros inválidos no fueron almacenados.

## 4. Pruebas complementarias

| ID | Comprobación | Resultado |
| --- | --- | --- |
| PF-06 | Registrar una gestión válida | Pendiente |
| PF-07 | Consultar y verificar persistencia | Pendiente |
| PF-08 | Cerrar una gestión | Pendiente |
| PF-09 | Anular sin motivo | Pendiente |
| PF-10 | Anular con motivo válido | Pendiente |
| PF-11 | Registrar sobre evento sin respaldo | Pendiente |
| PF-12 | Filtrar gestiones por estado | Pendiente |
| PF-13 | Consultar resumen operativo | Pendiente |

## 5. Estados de interfaz

| Estado | Resultado esperado | Resultado observado |
| --- | --- | --- |
| Carga | Informa que la operación está en proceso. | Pendiente |
| Vacío | Informa que no existen registros disponibles. | Pendiente |
| Error | Muestra un mensaje claro y conserva los datos ingresados cuando corresponde. | Pendiente |
| Éxito | Confirma que la operación se realizó correctamente. | Pendiente |

## 6. Registro de incidencias

| ID | Problema observado | Evidencia | Responsable de corrección | Estado |
| --- | --- | --- | --- | --- |
| Sin evaluar | Pruebas pendientes de ejecución | Pendiente | Por definir | Pendiente |

Cuando se detecte un problema, se deberá registrar
lo ocurrido y comunicarlo al responsable de la
funcionalidad correspondiente.

Después de una corrección se repetirá la prueba
y se actualizará su resultado.

## 7. Resumen de resultados

| Indicador | Cantidad |
| --- | --- |
| Pruebas obligatorias planificadas | 5 |
| Pruebas obligatorias ejecutadas | 0 |
| Pruebas aprobadas | 0 |
| Pruebas fallidas | 0 |
| Pruebas pendientes | 5 |

## 8. Consideraciones

Las pruebas se realizarán sobre la versión integrada
de Aqua Trace, una vez que Felipe confirme su
funcionamiento en Vercel y Supabase.

Las capturas deberán mostrar los resultados reales
de cada prueba y no deberán contener contraseñas,
tokens ni información confidencial.

Los resultados definitivos serán incorporados en:

[Robustecimiento funcional](../../../robustecimiento.md)

Las pruebas automatizadas realizadas durante el desarrollo
no reemplazan estas verificaciones independientes.
