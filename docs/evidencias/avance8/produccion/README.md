
# Evidencias de validación de producción

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Fecha:** 30 de noviembre de 2026  
**Entorno:** Vercel Production y Supabase  
**Commit validado:** 9f59c5e  
**Responsable:** Felipe Hernández

## 1. Objetivo

Respaldar las comprobaciones realizadas sobre
la versión definitiva del Avance 8, publicada
mediante el Pull Request #31.

## 2. Índice de evidencias

| Evidencia | Descripción |
| --- | --- |
| [VP-01](VP_01_despliegue_produccion.png) | Identificación del despliegue definitivo. |
| [VP-02](VP_02_inicio_sesion.png) | Acceso público al inicio de sesión. |
| [VP-03A](VP_03A_panel_sin_autenticacion.png) | Protección del panel privado. |
| [VP-03B](VP_03B_api_sin_autenticacion.png) | Rechazo HTTP 401 de la API. |
| [VP-04](VP_04_sesion_analista.png) | Inicio de sesión como Analista. |
| [VP-05](VP_05_registro_gestion.png) | Registro válido de una gestión. |
| [VP-06A](VP_06A_validacion_api.png) | Rechazo HTTP 422 de solicitudes inválidas. |
| [VP-06B](VP_06B_detalle_folios.png) | Identificación de folios rechazados. |
| [VP-06C](VP_06C_verificacion_sql.png) | Ausencia de registros inválidos en Supabase. |
| [VP-07](VP_07_evento_sin_respaldo.png) | Bloqueo de evento sin respaldo suficiente. |
| [VP-08](VP_08_sesion_supervisor.png) | Inicio de sesión como Supervisor. |
| [VP-09A](VP_09A_cierre_gestion.png) | Cierre de la gestión de prueba. |
| [VP-09B](VP_09B_anulacion_gestion.png) | Anulación lógica de la gestión. |
| [VP-10](VP_10_persistencia_auditoria.png) | Persistencia y auditoría en Supabase. |
| [VP-11A](VP_11A_cierre_sesion.png) | Retorno al inicio de sesión. |
| [VP-11B](VP_11B_api_posterior_cierre.png) | Rechazo HTTP 401 posterior al cierre. |
| [VP-12A](VP_12A_proteccion_vercel.png) | Configuración de Standard Protection. |
| [VP-12B1](VP_12B1_preview_protegido.png) | Protección del entorno Preview. |
| [VP-12B2](VP_12B2_despliegue_historico_protegido.png) | Protección de un despliegue histórico. |
| [VP-12C](VP_12C_produccion_accesible.png) | Acceso público al dominio definitivo. |

## 3. Resultados

| Indicador | Resultado |
| --- | ---: |
| Comprobaciones planificadas | 13 |
| Comprobaciones ejecutadas | 13 |
| Resultados satisfactorios | 13 |
| Resultados desfavorables observados | 0 |
| Evidencias gráficas | 20 |

La comprobación VP-13 corresponde a la revisión
de disponibilidad de los documentos publicados
en la rama main y del video de seguridad.

## 4. Documentación relacionada

- [Protocolo de validación de producción](../../../validacion_produccion.md)
- [Consultas SQL de producción](../../../../db/prueba_08_validacion_produccion.sql)
- [Índice general de evidencias](../README.md)
- [Permisos y seguridad](../../../permisos.md)
- [PR 31 - Publicación definitiva](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/31)

## 5. Consideraciones

Las comprobaciones fueron realizadas utilizando
cuentas y datos ficticios.

La validación de producción complementa las
pruebas automatizadas, las comprobaciones SQL
y las pruebas independientes del equipo.

Se mantienen las limitaciones documentadas
en las pruebas PF-04 y PS-04.

Las evidencias corresponden al commit validado
y no constituyen una auditoría exhaustiva
de seguridad de la aplicación.
