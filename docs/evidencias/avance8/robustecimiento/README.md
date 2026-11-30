
# Evidencias de robustecimiento funcional

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Responsable del área:** Edgar Romero  
**Fecha:** 29 de noviembre de 2026

## 1. Objetivo

Respaldar mediante capturas de pantalla las pruebas realizadas sobre la aplicación, considerando errores de ingreso, solicitudes duplicadas, problemas de conexión y consultas de registros inexistentes.

El detalle de los resultados se encuentra en:

[Pruebas funcionales](../../../pruebas-funcionales.md)

## 2. Entorno de pruebas

| Antecedente | Información |
| --- | --- |
| Fecha | 29 de noviembre de 2026 |
| Navegador | Brave |
| Plataforma | Vercel |
| Base de datos | Supabase |
| Rol utilizado | Analista |
| Datos utilizados | Ficticios |
| Evento de prueba | 7001 |
| Pozo | DEMO-01 |

Aplicación evaluada:

https://proyecto-pozos-q38m7oc7i-proyecto-pozos.vercel.app/

## 3. Evidencias

### PF-01. Campo obligatorio vacío

- [Validación del formulario](EF_01_campo_obligatorio_vacio.png)
- [Validación del servidor](EF_01B_validacion_servidor.png)

Se comprobó que el formulario y el servidor rechazan una gestión cuando el comentario está vacío.

### PF-02. Doble envío

- [Control de doble envío](EF_02_control_duplicados.png)
- [Control de duplicados desde el servidor](EF_02B_control_duplicados_servidor.png)
- [Verificación del registro](EF_02C_verificacion_registro_unico.png)

Se comprobó el bloqueo del botón durante el guardado y el reconocimiento de solicitudes repetidas con el mismo folio.

### PF-03. Longitud excesiva

- [Validación del formulario](EF_03_longitud_excesiva.png)
- [Validación del servidor](EF_03B_validacion_longitud_servidor.png)

Se comprobó el rechazo de comentarios superiores a 300 caracteres.

### PF-04. Problemas de conexión

- [Error de conexión](EF_04A_error_conexion.png)
- [Recuperación de conexión](EF_04B_recuperacion_conexion.png)
- [Error de carga del listado](EF_04C_error_carga_listado.png)

Se comprobó que la aplicación conserva los datos ingresados cuando no existe conexión y permite recuperar el funcionamiento al restablecerla.

No se logró confirmar la interrupción de una solicitud de guardado en curso, ya que los envíos finalizaron antes de que se aplicara la desconexión.

### PF-05. Registro inexistente

- [Consulta de registro inexistente](EF_05_registro_inexistente.png)
- [Validación de respuestas del servidor](EF_05B_validacion_consulta_servidor.png)

Se comprobaron las respuestas 404 para un registro inexistente y 422 para un folio con formato incorrecto.

## 4. Resumen de resultados

| Prueba | Resultado observado |
| --- | --- |
| PF-01. Campo obligatorio vacío | Validación correcta |
| PF-02. Doble envío | Control correcto |
| PF-03. Longitud excesiva | Validación correcta |
| PF-04. Problemas de conexión | Verificación parcial |
| PF-05. Registro inexistente | Respuestas correctas |

## 5. Estados de interfaz

| Estado | Resultado observado |
| --- | --- |
| Carga | Se observó el procesamiento del guardado y el bloqueo temporal del botón. |
| Vacío | Verificado previamente durante la integración; pendiente de comprobación independiente. |
| Error | Se mostraron mensajes de validación y problemas de conexión. |
| Éxito | Se confirmó el registro de gestiones mediante mensajes y folios. |

## 6. Pruebas complementarias

| ID | Comprobación | Estado |
| --- | --- | --- |
| PF-06 | Registrar una gestión válida | Observada durante las pruebas |
| PF-07 | Consultar y verificar persistencia | Observada en el listado |
| PF-08 | Cerrar una gestión | Verificada durante la integración |
| PF-09 | Anular sin motivo | Pendiente de verificación independiente |
| PF-10 | Anular con motivo válido | Verificada durante la integración |
| PF-11 | Registrar sobre evento sin respaldo | Pendiente de verificación independiente |
| PF-12 | Filtrar gestiones por estado | Pendiente de verificación independiente |
| PF-13 | Consultar resumen operativo | Observada durante las pruebas |

## 7. Resumen de evidencias

| Indicador | Cantidad |
| --- | --- |
| Pruebas obligatorias abordadas | 5 |
| Pruebas con resultados favorables | 4 |
| Pruebas parcialmente verificadas | 1 |
| Capturas incorporadas | 12 |

Las evidencias corresponden a las pruebas realizadas sobre la aplicación desplegada y complementan las verificaciones automatizadas del proyecto.

Los resultados generales se incorporarán en:

[Robustecimiento funcional](../../../robustecimiento.md)
