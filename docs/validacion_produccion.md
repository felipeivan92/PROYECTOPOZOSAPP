
# Validación definitiva de producción · Aqua Trace

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Responsable de coordinación:** Felipe Hernández  
**Entorno:** Vercel Production y Supabase  
**Estado:** Pendiente de ejecución.

## 1. Objetivo

Comprobar el funcionamiento de la versión definitiva
del Avance 8 después de integrar los cambios del
equipo hacia main.

Esta verificación complementa las pruebas
automatizadas, las comprobaciones SQL y las
pruebas independientes.

## 2. Condiciones previas

- Pull Requests del equipo revisados e integrados.
- README actualizado.
- Video de seguridad incorporado.
- Pruebas automatizadas satisfactorias.
- Integración hacia dev y main.
- Despliegue de producción en estado Ready.
- Variables de Supabase configuradas.
- Cuentas ficticias de evaluación habilitadas.

## 3. Identificación del despliegue

| Parámetro | Valor |
| --- | --- |
| Dirección pública | https://proyecto-pozos-app.vercel.app |
| Rama | main |
| Commit publicado | Pendiente |
| Fecha de publicación | Pendiente |
| Fecha de validación | Pendiente |
| Base de datos | Supabase |
| Ejecutor | Pendiente |

## 4. Protocolo de validación

| Código | Comprobación | Resultado esperado | Estado |
| --- | --- | --- | --- |
| VP-01 | Identificación del despliegue | El commit publicado corresponde a main. | Pendiente |
| VP-02 | Acceso público en incógnito | Se accede al inicio de sesión sin cuenta de Vercel. | Pendiente |
| VP-03 | Acceso sin autenticación | Las rutas internas redirigen al inicio de sesión y la API responde HTTP 401. | Pendiente |
| VP-04 | Inicio de sesión como Analista | Puede ingresar y consultar sus propias gestiones. | Pendiente |
| VP-05 | Registro válido | El evento 7001 permite registrar una gestión y obtener un folio. | Pendiente |
| VP-06 | Validación de datos inválidos | Los comentarios vacíos o superiores a 300 caracteres son rechazados y no se almacenan. | Pendiente |
| VP-07 | Evento sin respaldo suficiente | El evento 7002 no permite registrar gestiones. | Pendiente |
| VP-08 | Inicio de sesión como Supervisor | Puede consultar todas las gestiones, pero no crear nuevas. | Pendiente |
| VP-09 | Cierre y anulación | La gestión cambia de estado conservando sus datos originales. | Pendiente |
| VP-10 | Persistencia y auditoría | Supabase conserva el registro, motivo y campos de auditoría. | Pendiente |
| VP-11 | Cierre de sesión | El acceso posterior requiere autenticación. | Pendiente |
| VP-12 | Despliegues históricos | Se revisa su acceso y se restringe cuando corresponda, manteniendo público el dominio definitivo. | Pendiente |
| VP-13 | Revisión documental | Los documentos, evidencias y video están disponibles. | Pendiente |

## 5. Datos de prueba

| Elemento | Valor |
| --- | --- |
| Evento válido | 7001 |
| Evento sin respaldo | 7002 |
| Rol de registro | Analista |
| Rol de supervisión | Supervisor |
| Comentario | Validación definitiva de producción del Avance 8. |
| Motivo de anulación | Registro ficticio utilizado para validar producción. |
| Folio generado | Pendiente |

Se utilizarán exclusivamente cuentas y datos ficticios.

## 6. Verificación de datos inválidos

Se realizarán dos solicitudes autenticadas mediante
la API, utilizando folios UUID v4 diferentes.

- Comentario vacío.
- Comentario de 301 caracteres.

Se espera una respuesta HTTP 422 en ambos casos.

Posteriormente se verificará mediante consultas
SQL de solo lectura que ninguno de los folios
existe en la tabla gestion.

Esta comprobación complementa las pruebas de
Edgar y no reemplaza sus resultados independientes.

## 7. Persistencia y auditoría

Se verificará el registro creado durante VP-05
mediante una consulta de solo lectura en Supabase.

Campos que deben comprobarse:

- Folio.
- Evento asociado.
- Usuario creador.
- Acción y resultado.
- Comentario original.
- Estado final.
- Motivo de anulación.
- Fecha de creación.
- Fecha de actualización.
- Usuario responsable de la última modificación.

La gestión debe conservarse con estado Anulada.

No se eliminarán registros ni se modificarán
manualmente los datos para preparar evidencias.

## 8. Evidencias

Las capturas se almacenarán en:

docs/evidencias/avance8/produccion/

Nomenclatura de referencia:

- VP_01_despliegue_produccion.png
- VP_02_inicio_sesion.png
- VP_05_registro_gestion.png
- VP_06_validacion_datos.png
- VP_09_anulacion_gestion.png
- VP_10_persistencia_auditoria.png

Las evidencias no deben mostrar contraseñas,
tokens de sesión ni claves secretas.

## 9. Criterios de aceptación

- La versión publicada corresponde a main.
- El dominio definitivo permite acceso público.
- La autenticación de Aqua Trace funciona.
- Los permisos de ambos roles son correctos.
- Las operaciones autorizadas persisten.
- Las operaciones inválidas son rechazadas.
- La documentación y evidencias están disponibles.
- Las limitaciones quedan documentadas.

Los resultados desfavorables deberán acompañarse
de una acción correctiva o limitación pendiente.

## 10. Resultado final

| Indicador | Resultado |
| --- | ---: |
| Comprobaciones planificadas | 13 |
| Comprobaciones ejecutadas | 0 |
| Comprobaciones satisfactorias | 0 |
| Comprobaciones desfavorables | 0 |
| Comprobaciones pendientes | 13 |

**Conclusión:** pendiente de ejecución sobre
el despliegue definitivo de producción.
