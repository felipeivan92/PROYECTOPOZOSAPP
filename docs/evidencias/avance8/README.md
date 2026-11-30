
# Evidencias - Avance 8

**Proyecto:** Aqua Trace  
**Equipo:** 7

En esta carpeta se reúnen las evidencias de las pruebas
realizadas durante el desarrollo, integración y
validación definitiva del Avance 8.

El objetivo es respaldar el funcionamiento de la
aplicación, los controles de seguridad y las
verificaciones realizadas en Vercel Preview,
Vercel Production y Supabase.


## 1. Seguridad y autenticación

Las siguientes capturas corresponden a las pruebas realizadas
durante el desarrollo de autenticación y seguridad de Felipe,
utilizando GitHub Actions y Node.js 24.

| Evidencia | Descripción |
| --- | --- |
| [A8_01](A8_01_resumen_pruebas_autenticacion.png) | Resumen de pruebas de autenticación. |
| [A8_02](A8_02_resultados_pruebas_autenticacion.png) | Resultados individuales de las ocho pruebas de autenticación. |
| [A8_03](A8_03_pruebas_proteccion_panel.png) | Resumen de pruebas integradas de seguridad. |
| [A8_04](A8_04_resultados_integrados_seguridad.png) | Resultados de las quince pruebas automatizadas. |

Estas evidencias corresponden a etapas iniciales del
desarrollo y se conservan como respaldo histórico.

## 2. Seguridad y políticas RLS en Supabase

Las siguientes evidencias respaldan la implementación
de permisos y las comprobaciones SQL realizadas
directamente en Supabase.

| Evidencia | Descripción |
| --- | --- |
| [A8_05](A8_05_politicas_RLS_implementadas.png) | Políticas RLS implementadas en la base de datos. |
| [A8_06](A8_06_permisos_por_columna.png) | Permisos de acceso y modificación por columna. |
| [A8_07](A8_07_controles_seguridad_supabase.png) | Verificación de controles de seguridad. |
| [A8_08](A8_08_pruebas_RLS_analista.png) | Resultado de las seis pruebas SQL del Analista. |
| [A8_09](A8_09_pruebas_RLS_supervisor.png) | Resultado de las diez pruebas SQL del Supervisor. |
| [A8_10](A8_10_pruebas_pertenencia_resumen.png) | Cinco pruebas de pertenencia y resumen operativo. |
| [A8_11](A8_11_pruebas_acceso_anonimo.png) | Cinco pruebas de acceso anónimo. |
| [A8_12](A8_12_integridad_posterior_pruebas.png) | Verificación de integridad posterior a las pruebas. |
| [A8_13](A8_13_pruebas_autorizacion_compartida.png) | Pruebas de autorización compartida. |

### Resultados de pruebas SQL

| Grupo de pruebas | Ejecutadas | Aprobadas |
| --- | --- | --- |
| Analista | 6 | 6 |
| Supervisor | 10 | 10 |
| Pertenencia y resumen | 5 | 5 |
| Acceso anónimo | 5 | 5 |
| Total | 26 | 26 |

### Consultas SQL respaldadas

- [Pruebas del Analista](../../../db/prueba_01_analista.sql)
- [Pruebas del Supervisor](../../../db/prueba_02_supervisor.sql)
- [Pruebas de pertenencia](../../../db/prueba_03_pertenencia.sql)
- [Pruebas de acceso anónimo](../../../db/prueba_04_acceso_anonimo.sql)
- [Verificación de integridad](../../../db/prueba_05_integridad.sql)
- [Verificación del resumen operativo](../../../db/prueba_06_resumen_operativo.sql)
- [Verificación de persistencia y auditoría](../../../db/prueba_07_persistencia_auditoria.sql)

Las consultas se conservan como respaldo de las
comprobaciones originales. Algunas dependen de las
cuentas ficticias y condiciones iniciales del entorno.

No deben ejecutarse nuevamente sobre una base de datos
compartida sin revisar previamente sus condiciones
y los posibles efectos sobre los datos existentes.

## 3. Verificación real de integración

Las siguientes evidencias corresponden a las
verificaciones realizadas en Vercel Preview y Supabase.

| Evidencia | Verificación | Descripción |
| --- | --- | --- |
| [A8_14](A8_14_verificacion_resumen_operativo.png) | VI-01 | Configuración y permisos del resumen operativo. |
| [A8_15A](A8_15A_acceso_sin_autenticacion.png) | VI-02 | Protección del panel sin sesión. |
| [A8_15B](A8_15B_api_sin_autenticacion.png) | VI-02 | Rechazo del acceso no autenticado a la API. |
| [A8_15C](A8_15C_archivo_privado_no_disponible.png) | VI-02 | Archivo HTML privado no disponible públicamente. |
| [A8_16](A8_16_sesion_analista.png) | VI-03 | Inicio de sesión con perfil Analista. |
| [A8_17](A8_17_registro_gestion_real.png) | VI-03 | Registro real de gestión y actualización del resumen operativo. |
| [A8_19](A8_19_sesion_supervisor.png) | VI-04 | Inicio de sesión con perfil Supervisor. |
| [A8_20](A8_20_cierre_gestion.png) | VI-04 | Cierre de la gestión. |
| [A8_21](A8_21_anulacion_gestion.png) | VI-04 | Anulación lógica de la gestión. |
| [A8_22](A8_22_cierre_sesion.png) | VI-05 | Protección posterior al cierre de sesión. |
| [A8_23](A8_23_persistencia_datos.png) | VI-05 | Persistencia de la gestión y campos de auditoría. |

La numeración A8_18 no corresponde a un archivo
independiente, debido a que la actualización del
resumen operativo se encuentra respaldada en A8_17.

### Resultados de integración

| Verificación | Resultado |
| --- | --- |
| VI-01 - Resumen operativo | Aprobado |
| VI-02 - Acceso sin autenticación | Aprobado |
| VI-03 - Sesión de Analista | Aprobado |
| VI-04 - Sesión de Supervisor | Aprobado |
| VI-05 - Cierre de sesión y persistencia | Aprobado |

[Consultar documento completo de verificación](../../verificacion_integracion.md)

## 4. Apoyo a seguridad e integración

Después de integrar el desarrollo de Felipe con el de Omar,
se incorporaron dos pruebas adicionales para comprobar
que el Analista y el Supervisor pueden acceder al panel
privado cuando cuentan con una sesión y un perfil autorizado.

| Evidencia | Descripción |
| --- | --- |
| [AS_01](AS_01_pruebas_acceso_autorizado.png) | Pruebas adicionales de acceso autorizado. |
| [A8_24](A8_24_integracion_apoyo_seguridad.png) | Respaldo de la integración del apoyo a seguridad. |
| [A8_25](A8_25_configuracion_analista_b.png) | Configuración del segundo Analista para pruebas independientes. |

### Resultado de las pruebas automatizadas

| Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- |
| 56 | 56 | 0 |

[Ejecución de GitHub Actions posterior al PR 24](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46211391672)


## 5. Resumen de respaldos

| Grupo | Imágenes |
| --- | ---: |
| Seguridad y autenticación | 4 |
| Seguridad y políticas RLS | 9 |
| Verificación real de integración | 11 |
| Apoyo a seguridad e integración | 3 |
| Pruebas independientes funcionales | 12 |
| Pruebas independientes de seguridad | 18 |

| Validación definitiva de producción | 20 |
| Total | 77 |

Las primeras 27 imágenes corresponden al desarrollo
y las verificaciones de integración.

Otras 30 imágenes corresponden a las pruebas
independientes realizadas por Edgar y Pablo.

Las últimas 20 imágenes corresponden a la
validación definitiva de producción realizada
el 30 de noviembre de 2026.


Las pruebas automatizadas, las comprobaciones SQL,
las verificaciones reales y las pruebas independientes
corresponden a diferentes niveles de evaluación.

## 6. Pruebas independientes del equipo

Las pruebas independientes fueron realizadas utilizando
la aplicación desplegada en Vercel Preview y conectada
a Supabase, con cuentas y datos ficticios.

### 6.1. Robustecimiento funcional

**Responsable:** Edgar Romero.

| Indicador | Resultado |
| --- | ---: |
| Pruebas ejecutadas | 5 |
| Resultados satisfactorios | 4 |
| Verificaciones parciales | 1 |
| Capturas de respaldo | 12 |

La prueba PF-04 presenta una verificación parcial.
La interrupción durante una solicitud de guardado
en curso no fue concluyente.

Documentación:

- [Informe de pruebas funcionales](../../pruebas-funcionales.md)
- [Evidencias de robustecimiento](robustecimiento/README.md)
- [Bitácora de IA](../../bitacora-ia/avance8-pruebas-funcionales.md)
- [Pull Request #29](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/29)

### 6.2. Seguridad y permisos

**Responsable:** Pablo Urrutia.

| Indicador | Resultado |
| --- | ---: |
| Pruebas ejecutadas | 4 |
| Resultados satisfactorios | 3 |
| Resultados con limitaciones de alcance | 1 |
| Capturas de respaldo | 18 |

En PS-04 no se identificaron secretos reales
dentro del alcance revisado. Se mantiene como
limitación la cobertura del historial Git.

Documentación:

- [Informe de pruebas de seguridad](../../pruebas-seguridad.md)
- [Evidencias gráficas](../../../registros/)
- [Pull Request #28](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/28)
- [Video de pruebas de seguridad](https://drive.google.com/file/d/14VuUBOnGW3WZ0Ipx7tYBuTwTI_cqT4zc/view?usp=sharing)


El video tiene una duración aproximada de 2 minutos
y 30 segundos y fue revisado visualmente.

Los intervalos de las cuatro pruebas se encuentran
documentados en el [documento de permisos](../../permisos.md).

El responsable confirmó el acceso público al enlace
y el cumplimiento de la duración exigida
por la pauta de evaluación.



Las limitaciones identificadas se conservan como
parte de los resultados de evaluación del Avance 8.


## 7. Documentos relacionados

- [Permisos y seguridad](../../permisos.md)
- [Robustecimiento funcional](../../robustecimiento.md)
- [Verificación de integración](../../verificacion_integracion.md)
- [Bitácora de IA de seguridad](../../bitacora-ia/avance8-seguridad.md)
- [Bitácora de IA de robustecimiento](../../bitacora-ia/avance8-robustecimiento.md)

## 8. Consideraciones

Las pruebas automatizadas no reemplazan las pruebas
reales de integración ni las pruebas independientes
exigidas en el Avance 8.

Las verificaciones iniciales fueron realizadas en
Vercel Preview y posteriormente complementadas
con la validación definitiva de producción
del 30 de noviembre de 2026.


Las evidencias deben corresponder a pruebas efectivamente
realizadas y no deben contener contraseñas, tokens
ni claves secretas.

Los registros ficticios generados durante las pruebas
deben conservarse como respaldo.


## 9. Validación definitiva de producción

El 30 de noviembre de 2026 se realizó la
validación definitiva del Avance 8 sobre
la aplicación publicada en Vercel Production.

**Responsable:** Felipe Hernández.

**Commit funcional validado:** 9f59c5e.

**Pull Request de publicación:** 31.

La validación incluyó trece comprobaciones
relacionadas con el despliegue, autenticación,
permisos, validación de datos, persistencia,
auditoría y disponibilidad de la documentación.

### 9.1. Resultados

| Indicador | Resultado |
| --- | ---: |
| Comprobaciones planificadas | 13 |
| Comprobaciones ejecutadas | 13 |
| Comprobaciones satisfactorias | 13 |
| Resultados desfavorables observados | 0 |
| Comprobaciones pendientes | 0 |
| Capturas de respaldo | 20 |

### 9.2. Documentos de respaldo

- [Validación definitiva de producción](../../validacion_produccion.md)
- [Índice de evidencias de producción](produccion/README.md)
- [Consultas SQL de producción](../../../db/prueba_08_validacion_produccion.sql)
- [Pull Request de publicación #31](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/31)

### 9.3. Consultas SQL

| Consulta | Objetivo | Estado |
| --- | --- | --- |
| 1 | Verificar ausencia de registros inválidos. | Ejecutada |
| 2 | Comprobar persistencia y auditoría. | Ejecutada |
| 3A | Verificar activación de RLS. | Complementaria |
| 3B | Revisar políticas de seguridad. | Complementaria |
| 3C | Verificar restricciones de eliminación física. | Complementaria |

Las consultas 1 y 2 contienen los folios reales
utilizados durante las pruebas VP-06 y VP-10.

Ambas fueron ejecutadas mediante consultas de
solo lectura en Supabase.

Las consultas 3A, 3B y 3C se conservan para
futuras verificaciones complementarias y no
fueron ejecutadas durante esta etapa.

### 9.4. Consideraciones finales

Las 20 capturas de producción complementan las
57 evidencias recopiladas durante el desarrollo,
la integración y las pruebas independientes.

Se conservan las limitaciones identificadas
en PF-04 y PS-04.

La revisión de despliegues históricos corresponde
a una muestra de los despliegues disponibles.

La validación definitiva no reemplaza las pruebas
independientes ni constituye una auditoría
exhaustiva de seguridad.

