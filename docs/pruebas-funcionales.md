
# Pruebas independientes de robustecimiento funcional

**Proyecto:** Aqua Trace
**Equipo:** 7
**Avance:** 8
**Responsable:** Edgar Romero
**Rama:** avance8/pruebas-funcionales
**Estado:** Preparación de pruebas.

## 1. Objetivo

Comprobar que las funcionalidades desarrolladas durante
el Avance 8 respondan correctamente ante condiciones
normales de uso y situaciones de error.

Las pruebas serán realizadas de manera independiente
por Edgar Romero, sobre la versión integrada y autorizada
por el equipo.

## 2. Antecedentes

Omar desarrolló las operaciones CRUD, las validaciones
y los estados de interfaz de la aplicación.

Felipe desarrolló la autenticación, autorización y
los controles de seguridad de la base de datos.

Las pruebas automatizadas realizadas durante el desarrollo
permitieron comprobar el funcionamiento del código
mediante servicios simulados.

El presente documento prepara las pruebas independientes
sobre la aplicación desplegada en Vercel y conectada
a Supabase.

## 3. Condiciones previas

Antes de ejecutar las pruebas se requiere:

- Confirmación del funcionamiento real de la aplicación.
- Enlace de Vercel autorizado por Felipe.
- Cuentas ficticias de Analista y Supervisor.
- Identificación del commit y despliegue evaluados.
- Disponibilidad de los eventos ficticios de prueba.
- Navegador con herramientas de desarrollador.

No se utilizarán datos operacionales reales.

## 4. Datos de prueba

Evento 7001:
- Pozo: DEMO-01.
- Anomalía: Sobreflujo de caudal.
- Respaldo suficiente.

Evento 7002:
- Pozo: DEMO-02.
- Anomalía: Dato faltante.
- Respaldo insuficiente.

Para las pruebas obligatorias de registro se utilizará
el evento 7001.

Datos válidos de referencia:

- Acción: Validar evento.
- Resultado: Ticket requerido.
- Comentario: Prueba funcional Avance 8.

Cada prueba utilizará un comentario identificable
para facilitar la revisión de sus resultados.

## 5. Pruebas obligatorias

### PF-01. Campo obligatorio vacío

Objetivo:

Verificar que el sistema no permita guardar una gestión
sin completar los campos obligatorios.

Procedimiento:

1. Iniciar sesión como Analista.
2. Seleccionar el evento 7001.
3. Seleccionar una acción y resultado válidos.
4. Dejar el comentario vacío.
5. Presionar Guardar gestión.
6. Revisar el mensaje de validación.
7. Comprobar que no se creó una gestión.
8. Repetir el intento mediante una solicitud directa
   a la API para comprobar la validación del servidor.

Resultado esperado:

El formulario impide el envío y muestra el mensaje:

"Escribe por qué tomaste esta decisión."

La solicitud directa debe responder con código 422.

No debe almacenarse ningún registro inválido.

Resultado observado: Pendiente.

Evidencia prevista:
EF_01_campo_obligatorio_vacio.png

### PF-02. Doble clic en el botón de envío

Objetivo:

Comprobar que dos envíos consecutivos no generen
registros duplicados.

Procedimiento:

1. Iniciar sesión como Analista.
2. Revisar el listado de gestiones existentes.
3. Completar el formulario con datos válidos.
4. Escribir el comentario:
   Prueba PF-02 doble envío.
5. Presionar dos veces consecutivas Guardar gestión.
6. Revisar el mensaje de confirmación.
7. Actualizar el listado.
8. Comprobar la cantidad de registros generados.
9. Verificar que repetir una solicitud con el mismo
   folio y los mismos datos no cree otro registro.

Resultado esperado:

Debe existir una sola gestión asociada al intento
de registro y un único folio.

Resultado observado: Pendiente.

Evidencia prevista:
EF_02_control_duplicados.png

### PF-03. Comentario de longitud excesiva

Objetivo:

Verificar que el sistema rechace comentarios que
superen el máximo de 300 caracteres.

Procedimiento:

1. Iniciar sesión como Analista.
2. Seleccionar el evento 7001.
3. Completar la acción y el resultado.
4. Ingresar un comentario de 301 caracteres.
5. Intentar guardar la gestión.
6. Revisar el contador y el mensaje de validación.
7. Comprobar que no se almacenó el registro.
8. Repetir el intento mediante una solicitud directa
   a la API.

Resultado esperado:

El formulario muestra el error correspondiente:

"Usa un comentario válido de hasta 300 caracteres."

La solicitud directa debe responder con código 422.

No debe almacenarse ningún registro inválido.

Resultado observado: Pendiente.

Evidencia prevista:
EF_03_longitud_excesiva.png

### PF-04. Interrupción de la conexión

Objetivo:

Comprobar el comportamiento de la aplicación cuando
se pierde la conexión durante el registro.

Procedimiento:

1. Iniciar sesión como Analista.
2. Completar el formulario con datos válidos.
3. Escribir el comentario:
   Prueba PF-04 interrupción de conexión.
4. Abrir las herramientas del navegador con F12.
5. Seleccionar la pestaña Network.
6. Configurar una conexión lenta.
7. Iniciar el guardado e interrumpir la conexión
   mientras la solicitud se encuentra pendiente.
8. Revisar el mensaje mostrado por la aplicación.
9. Comprobar que los datos del formulario se conservan.
10. Restablecer la conexión.
11. Reintentar el guardado sin recargar la página.
12. Comprobar que no se generaron duplicados.

Resultado esperado:

La aplicación informa que no pudo confirmar el guardado,
conserva los datos y permite volver a intentarlo.

Después del reintento debe existir una sola gestión.

Si la solicitud termina antes de interrumpir la conexión,
se deberá repetir la prueba.

Resultado observado: Pendiente.

Evidencias previstas:

- EF_04A_error_conexion.png
- EF_04B_recuperacion_conexion.png

### PF-05. Consulta de un registro inexistente

Objetivo:

Verificar que el sistema responda correctamente
cuando se solicita un registro que no existe.

Procedimiento:

1. Iniciar sesión como Analista.
2. Abrir una nueva pestaña en el mismo navegador.
3. Consultar la ruta de la API de gestión utilizando
   un folio válido que no corresponda a un registro.
4. Revisar el código de respuesta y el mensaje.
5. Repetir la consulta utilizando un folio con
   formato inválido.

Resultado esperado:

Para el folio válido inexistente, la API debe responder
con código 404 y el mensaje:

"No se encontró la gestión."

Para un folio con formato inválido debe responder 422.

La aplicación no debe mostrar información interna
ni datos de otros usuarios.

Resultado observado: Pendiente.

Evidencia prevista:
EF_05_registro_inexistente.png

## 6. Registro de resultados

| Intento | Resultado |
| --- | --- |
| PF-01. Campo obligatorio vacío | Pendiente de ejecución. |
| PF-02. Doble clic al enviar | Pendiente de ejecución. |
| PF-03. Texto de longitud excesiva | Pendiente de ejecución. |
| PF-04. Interrupción de conexión | Pendiente de ejecución. |
| PF-05. Registro inexistente | Pendiente de ejecución. |

## 7. Tratamiento de incidencias

Si una prueba falla, se registrará el problema,
los pasos realizados y la evidencia correspondiente.

Los problemas funcionales serán comunicados a Omar
y los problemas relacionados con seguridad a Felipe.

Una vez aplicada la corrección, Edgar volverá
a ejecutar la prueba.

Los resultados definitivos serán incorporados
en docs/robustecimiento.md.

## 8. Estado de las pruebas

Las pruebas descritas corresponden a la planificación
del trabajo independiente de Edgar.

Su ejecución queda pendiente de la confirmación
del funcionamiento real de Aqua Trace por parte de Felipe.

No se consideran aprobadas hasta comprobar sus resultados
en la aplicación integrada.
