
# Evidencias de preparación · Avance 9

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Responsable:** Felipe Hernández  
**Fecha:** 12 de diciembre de 2026  
**Estado:** Preparación técnica completada.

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

## 4. Cuentas de evaluación

| Perfil | Cantidad | Rol |
| --- | ---: | --- |
| Participantes externos U01 a U05 | 5 | Analista |
| Evaluación QA | 1 | Analista |
| Analistas del Avance 8 | 2 | Analista |
| Supervisor del Avance 8 | 1 | Supervisor |
| Total | 9 | |

Las cinco cuentas destinadas a participantes
se mantienen sin inicios de sesión ni gestiones
previas al momento de su verificación inicial.

La cuenta QA se utiliza exclusivamente para
comprobaciones técnicas.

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

Las consultas 22, 25 y 26 son de solo lectura.

Las consultas 23 y 24 incorporan exclusivamente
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
| Cuentas activas | 9/9 |
| Correos confirmados | 9/9 |
| Cuentas reservadas para participantes | 5/5 |
| Controles posteriores a reactivación | 12/12 |
| Capturas incorporadas al repositorio | 7 |
| Conectividad con Vercel | Operativa |
| Pruebas definitivas del MVP | Pendientes |

## 9. Documentación relacionada

- [Plan de pruebas](../../../pruebas.md).
- [Informe de validación](../../../validacion.md).
- [Pauta de usuarios](../../../pauta-validacion.md).
- [Pauta de stakeholder](../../../pauta-stakeholder.md).
- [Seguridad y permisos](../../../permisos.md).
- [Validación de producción del Avance 8](../../../validacion_produccion.md).
