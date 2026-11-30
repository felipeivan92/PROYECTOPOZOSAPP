
# Bitácora de IA - Pruebas funcionales

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Responsable del área:** Edgar Romero  
**Fecha:** 29 de noviembre de 2026  
**Herramienta utilizada:** ChatGPT  
**Rama:** avance8/pruebas-funcionales

## 1. Contexto

La aplicación ya contaba con las funcionalidades de registro, consulta, cierre y anulación de gestiones, además de las validaciones y controles de acceso implementados por el equipo.

Se utilizó la IA como apoyo para preparar y ejecutar las pruebas funcionales sobre la aplicación desplegada en Vercel.

## 2. Intención

Comprobar el funcionamiento de la aplicación frente a errores de ingreso, envíos duplicados, comentarios de longitud excesiva, problemas de conexión y consultas de registros inexistentes.

También se solicitó apoyo para organizar las evidencias y actualizar la documentación del proyecto.

## 3. Restricciones

- Utilizar únicamente datos ficticios.
- No modificar directamente main ni dev.
- No intervenir el código desarrollado por otros integrantes.
- No exponer contraseñas ni credenciales.
- Registrar únicamente resultados observados.
- Mantener una redacción clara y natural.
- Avanzar paso a paso, revisando las evidencias antes de continuar.

## 4. Instrucciones entregadas a la IA

Las siguientes instrucciones resumen las solicitudes realizadas durante la conversación.

| Encargo | Intención |
| --- | --- |
| Revisar el avance existente en GitHub. | Identificar las actividades realizadas y pendientes. |
| Guiar paso a paso las pruebas PF-01 a PF-05. | Ejecutar las comprobaciones en la aplicación real. |
| Indicar los datos que se deben ingresar en cada formulario. | Utilizar ejemplos ficticios y coherentes con el proyecto. |
| Revisar las capturas obtenidas. | Comprobar los resultados antes de continuar. |
| Preparar solicitudes directas a la API. | Verificar que las validaciones también se aplican en el servidor. |
| Guiar la simulación de problemas de conexión. | Evaluar la conservación de datos y recuperación del servicio. |
| Organizar las evidencias y redactar los documentos. | Respaldar los resultados obtenidos en GitHub. |

## 5. Respuestas obtenidas

La IA entregó instrucciones para realizar las cinco pruebas funcionales, incluyendo los datos de prueba, resultados esperados, solicitudes a la API y nombres de las capturas.

Además, ayudó a interpretar los códigos HTTP y a diferenciar los errores esperados de posibles fallas de funcionamiento.

Durante las pruebas de conexión se utilizaron las herramientas de desarrollador del navegador para simular una conexión lenta y la ausencia de conexión.

## 6. Elementos aceptados y corregidos

Se aceptaron los procedimientos de prueba, la organización de las evidencias y las propuestas de documentación después de revisar los resultados observados.

Durante la prueba PF-04 se ajustó el procedimiento debido a que las solicitudes de guardado finalizaban antes de que la desconexión afectara el envío.

Se comprobó la conservación de los datos al intentar guardar sin conexión y la recuperación del funcionamiento. La interrupción de una solicitud en curso no pudo confirmarse.

Los resultados se documentaron considerando esta limitación.

## 7. Método de verificación

Las instrucciones entregadas por la IA se comprobaron mediante:

- Ejecución de pruebas en la aplicación desplegada.
- Revisión de mensajes de validación.
- Consulta de respuestas HTTP desde el navegador.
- Revisión del listado de gestiones.
- Capturas de pantalla de los resultados.
- Verificación de archivos y commits en GitHub.

La IA no reemplazó la ejecución humana de las pruebas.

## 8. Archivos actualizados

- docs/pruebas-funcionales.md
- docs/robustecimiento.md
- docs/evidencias/avance8/robustecimiento/README.md

Se incorporaron doce capturas correspondientes a las pruebas funcionales.

## 9. Reflexión

El uso de IA permitió ordenar las pruebas, interpretar las respuestas del sistema y mantener un registro de las actividades realizadas.

Las instrucciones fueron revisadas durante la ejecución y se ajustaron cuando los resultados no coincidieron completamente con lo esperado.

La revisión humana y las evidencias obtenidas fueron necesarias para comprobar los resultados reales de la aplicación.
