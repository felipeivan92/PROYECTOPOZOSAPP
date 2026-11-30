
# Pruebas de robustecimiento funcional

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Responsable del área:** Edgar Romero  
**Fecha de ejecución:** 29 de noviembre de 2026  
**Rama:** avance8/pruebas-funcionales

## 1. Objetivo

Comprobar el comportamiento de la aplicación frente a errores de ingreso, solicitudes duplicadas, problemas de conexión y consultas de registros inexistentes.

Las pruebas se realizaron sobre la aplicación desplegada en Vercel y conectada a Supabase, utilizando cuentas y datos ficticios.

## 2. Entorno de pruebas

- Aplicación: Aqua Trace.
- Navegador: Brave.
- Base de datos: Supabase.
- Rol utilizado: Analista.
- Evento de prueba: 7001.
- Pozo: DEMO-01.
- Anomalía: Sobreflujo de caudal.

Dirección de la aplicación:

https://proyecto-pozos-q38m7oc7i-proyecto-pozos.vercel.app/

## 3. Pruebas realizadas

### PF-01. Campo obligatorio vacío

Se seleccionó el evento 7001, la acción Validar evento y el resultado Ticket requerido, dejando el comentario vacío.

Al presionar Guardar gestión, la aplicación mostró el siguiente mensaje:

"Escribe por qué tomaste esta decisión."

Posteriormente se repitió el intento directamente desde la API, obteniendo una respuesta HTTP 422 con el mismo mensaje.

El formulario conservó los datos seleccionados y el servidor rechazó la solicitud.

**Resultado:** validación correcta.

Evidencias:

- [Validación del formulario](evidencias/avance8/robustecimiento/EF_01_campo_obligatorio_vacio.png)
- [Validación del servidor](evidencias/avance8/robustecimiento/EF_01B_validacion_servidor.png)

### PF-02. Doble clic en el botón de guardado

Se completó el formulario con datos válidos y se intentó presionar dos veces el botón de guardado.

Durante el procesamiento del primer envío, el botón quedó bloqueado. Una vez registrada la gestión, el formulario se limpió y el segundo intento fue rechazado por falta de datos.

También se realizaron dos solicitudes consecutivas a la API utilizando exactamente los mismos datos y el mismo folio.

La primera solicitud respondió con código HTTP 201 y la segunda con código HTTP 200, reconociendo la gestión previamente registrada.

Se verificó la aparición del registro en el listado de gestiones.

**Resultado:** control de doble envío correcto.

Evidencias:

- [Control de doble envío](evidencias/avance8/robustecimiento/EF_02_control_duplicados.png)
- [Control de duplicados en el servidor](evidencias/avance8/robustecimiento/EF_02B_control_duplicados_servidor.png)
- [Verificación del registro](evidencias/avance8/robustecimiento/EF_02C_verificacion_registro_unico.png)

### PF-03. Comentario de longitud excesiva

Se ingresó un comentario de 301 caracteres para superar el límite permitido por la aplicación.

El contador mostró 301/300 caracteres en rojo y, al intentar guardar, apareció el siguiente mensaje:

"Usa un comentario válido de hasta 300 caracteres."

Se repitió el intento directamente desde la API, obteniendo una respuesta HTTP 422.

La aplicación conservó el comentario ingresado y el servidor rechazó la solicitud.

**Resultado:** validación correcta.

Evidencias:

- [Validación de longitud en el formulario](evidencias/avance8/robustecimiento/EF_03_longitud_excesiva.png)
- [Validación de longitud en el servidor](evidencias/avance8/robustecimiento/EF_03B_validacion_longitud_servidor.png)

### PF-04. Problemas de conexión

Se utilizaron las herramientas de desarrollador del navegador para simular una pérdida de conexión.

Al intentar guardar una gestión sin conexión, la aplicación mostró el siguiente mensaje:

"No pudimos confirmar el guardado. Tus datos siguen en el formulario. Intenta nuevamente."

Se comprobó que la acción, el resultado y el comentario permanecieron en el formulario.

Después de restablecer la conexión, se pudo recuperar el funcionamiento de la aplicación y consultar las gestiones registradas.

También se comprobó que la aplicación informa cuando no puede actualizar el listado debido a problemas de conexión.

Durante los intentos de interrupción, las solicitudes de guardado finalizaron antes de que la desconexión afectara la actualización del listado. Por este motivo, no se pudo confirmar la interrupción de una solicitud de guardado en curso.

**Resultado:** manejo de pérdida de conexión y recuperación comprobados. Interrupción durante el envío no concluyente.

Evidencias:

- [Error de conexión y conservación de datos](evidencias/avance8/robustecimiento/EF_04A_error_conexion.png)
- [Recuperación de conexión](evidencias/avance8/robustecimiento/EF_04B_recuperacion_conexion.png)
- [Error de actualización del listado](evidencias/avance8/robustecimiento/EF_04C_error_carga_listado.png)

### PF-05. Consulta de un registro inexistente

Se consultó directamente la API utilizando un folio inexistente.

La aplicación respondió con código HTTP 404 y el mensaje:

"No se encontró la gestión."

También se realizó una consulta utilizando un folio con formato incorrecto, obteniendo una respuesta HTTP 422 y el mensaje:

"El folio de la solicitud no es válido."

**Resultado:** comportamiento correcto.

Evidencias:

- [Consulta de registro inexistente](evidencias/avance8/robustecimiento/EF_05_registro_inexistente.png)
- [Validación de respuestas del servidor](evidencias/avance8/robustecimiento/EF_05B_validacion_consulta_servidor.png)

## 4. Resumen de resultados

| Intento | Resultado |
| --- | --- |
| PF-01. Campo obligatorio vacío | El formulario y el servidor rechazaron el comentario vacío. |
| PF-02. Doble clic al enviar | Se controló el doble envío y el servidor reconoció las solicitudes repetidas con el mismo folio. |
| PF-03. Texto de longitud excesiva | Se rechazó el comentario de 301 caracteres en el formulario y en el servidor. |
| PF-04. Interrupción de conexión | Se comprobó la conservación de datos y la recuperación de conexión. La interrupción durante una solicitud en curso no fue concluyente. |
| PF-05. Registro inexistente | Se obtuvieron las respuestas HTTP 404 y 422, según el tipo de consulta. |

## 5. Observaciones

Las pruebas permitieron comprobar el comportamiento de las validaciones del formulario y del servidor, el control de solicitudes repetidas y el manejo de errores de conexión.

Durante los intentos de interrupción se generaron algunos registros de prueba con folios diferentes. Estos corresponden a envíos separados y no al reintento de una solicitud con el mismo folio.

Las comprobaciones realizadas se respaldan mediante doce capturas de pantalla.

La verificación específica de persistencia de los registros inválidos y la identificación del ejecutor independiente deben quedar confirmadas en la revisión final.

## 6. Conclusión

La aplicación respondió correctamente frente a los principales errores de ingreso y solicitudes inválidas evaluadas.

Se comprobó que las validaciones también se aplican en el servidor y que la aplicación conserva los datos ante problemas de conexión, permitiendo recuperar su funcionamiento.

Los resultados y las limitaciones observadas quedan respaldados en la documentación del proyecto.
