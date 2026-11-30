
# Validación definitiva de producción · Aqua Trace

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 8  
**Responsable de coordinación:** Felipe Hernández  
**Entorno:** Vercel Production y Supabase  
**Estado:** Validación ejecutada con resultados satisfactorios.  
**Fecha:** 30 de noviembre de 2026

## 1. Objetivo

Comprobar el funcionamiento de la versión definitiva
del Avance 8 después de integrar los cambios del
equipo hacia main.

Esta verificación complementa las pruebas
automatizadas, las comprobaciones SQL y las
pruebas independientes del equipo.

## 2. Condiciones previas

- [x] Pull Requests del equipo integrados.
- [x] README actualizado.
- [x] Video de seguridad incorporado.
- [x] Pruebas automatizadas satisfactorias.
- [x] Integración hacia dev y main.
- [x] Despliegue de producción en estado Ready.
- [x] Conexión funcional con Supabase.
- [x] Cuentas ficticias de evaluación habilitadas.

## 3. Identificación del despliegue

| Parámetro | Valor |
| --- | --- |
| Dirección pública | https://proyecto-pozos-app.vercel.app |
| Rama | main |
| Commit validado | 9f59c5eadf24bb43688bf7e8b49f3c699968f16d |
| Pull Request | 31 |
| Fecha de publicación | 30 de noviembre de 2026 |
| Fecha de validación | 30 de noviembre de 2026 |
| Base de datos | Supabase |
| Ejecutor | Felipe Hernández |

## 4. Resultados del protocolo

| Código | Comprobación | Resultado obtenido | Estado |
| --- | --- | --- | --- |
| VP-01 | Identificación del despliegue | Producción en estado Ready, rama main y commit 9f59c5e. | Satisfactorio |
| VP-02 | Acceso público en incógnito | Inicio de sesión de Aqua Trace accesible sin cuenta de Vercel. | Satisfactorio |
| VP-03 | Acceso sin autenticación | Redirección al inicio de sesión y HTTP 401 en la API. | Satisfactorio |
| VP-04 | Inicio de sesión como Analista | Acceso al formulario y listado de gestiones propias. | Satisfactorio |
| VP-05 | Registro válido | Gestión creada correctamente para el evento 7001. | Satisfactorio |
| VP-06 | Validación de datos inválidos | Dos respuestas HTTP 422 y ausencia de registros inválidos en Supabase. | Satisfactorio |
| VP-07 | Evento sin respaldo suficiente | Formulario bloqueado para el evento 7002. | Satisfactorio |
| VP-08 | Inicio de sesión como Supervisor | Consulta de gestiones y acciones de supervisión disponibles. Creación deshabilitada en la interfaz. | Satisfactorio |
| VP-09 | Cierre y anulación | Transiciones realizadas conservando los datos originales. | Satisfactorio |
| VP-10 | Persistencia y auditoría | Registro conservado con estado Anulada y auditoría coherente. | Satisfactorio |
| VP-11 | Cierre de sesión | Retorno al inicio de sesión y HTTP 401 posterior al cierre. | Satisfactorio |
| VP-12 | Despliegues históricos | Standard Protection habilitado, con acceso público al dominio definitivo. | Satisfactorio |
| VP-13 | Revisión documental | Disponibilidad de documentos y video comprobada. | Satisfactorio |

Los resultados corresponden a las comprobaciones
realizadas por el responsable y a sus evidencias.

VP-07 y VP-08 incluyen verificaciones de interfaz,
complementadas por las pruebas de servidor y RLS
realizadas previamente.

## 5. Datos de prueba

| Elemento | Valor |
| --- | --- |
| Evento válido | 7001 |
| Evento sin respaldo | 7002 |
| Rol de registro | Analista |
| Rol de supervisión | Supervisor |
| Comentario | Validación definitiva de producción del Avance 8. |
| Motivo de anulación | Registro ficticio utilizado para validar producción. |
| Folio generado | 9ee1033c-eed4-4e26-86c2-72efc0017217 |

Se utilizaron exclusivamente cuentas y datos ficticios.

### Evolución del resumen operativo

| Etapa | Registradas | Cerradas | Anuladas | Total |
| --- | ---: | ---: | ---: | ---: |
| Antes del registro | 15 | 1 | 2 | 18 |
| Después del registro | 16 | 1 | 2 | 19 |
| Después del cierre | 15 | 2 | 2 | 19 |
| Después de la anulación | 15 | 1 | 3 | 19 |

La gestión de prueba permanece almacenada
como respaldo de la validación.

## 6. Verificación de datos inválidos

Se realizaron dos solicitudes autenticadas mediante
la API, utilizando folios UUID v4 diferentes.

| Prueba | Folio | HTTP | Registros encontrados |
| --- | --- | ---: | ---: |
| Comentario vacío | 811e080a-846b-47c7-807d-45b003a895fa | 422 | 0 |
| Comentario de 301 caracteres | 5f5f8252-f4e9-46b8-92db-73b83cd12c16 | 422 | 0 |

Ambas solicitudes fueron rechazadas por el servidor.

La consulta SQL posterior confirmó que ninguno
de los folios fue almacenado en la tabla gestion.

Esta comprobación complementa las pruebas de
Edgar y no reemplaza sus resultados independientes.

## 7. Persistencia y auditoría

La consulta ejecutada en Supabase confirmó
los siguientes resultados:

| Campo | Resultado |
| --- | --- |
| Registros encontrados | 1 |
| Evento | 7001 |
| Pozo | DEMO-01 |
| Acción | Validar evento |
| Resultado | Ticket requerido |
| Estado final | Anulada |
| Rol creador | Analista |
| Rol actualizador | Supervisor |
| Fecha de creación | 30-11-2026 00:32:23 |
| Última actualización | 30-11-2026 00:53:10 |
| auditoria_coherente | true |
| estado_y_auditoria_coherentes | true |

El folio, comentario original y motivo de anulación
fueron conservados correctamente.

Las fechas se presentan en la zona horaria
America/Santiago.

No se eliminaron registros ni se modificaron
manualmente los datos para preparar evidencias.

Los campos de auditoría identifican al creador
y al último usuario que modificó la gestión,
pero no constituyen un historial completo de cambios.

## 8. Protección de despliegues históricos

Se habilitó Vercel Authentication mediante
la modalidad Standard Protection.

Se comprobó el acceso restringido a un despliegue
Preview y, según la verificación del responsable,
a un despliegue histórico.

También se confirmó que el dominio definitivo
continúa accesible sin una cuenta de Vercel.

No se eliminaron despliegues ni se contrataron
servicios adicionales.

## 9. Evidencias y consultas

Se incorporaron 20 capturas correspondientes
a la validación definitiva de producción.

- [Índice de evidencias de producción](evidencias/avance8/produccion/README.md)
- [Consultas SQL de producción](../db/prueba_08_validacion_produccion.sql)
- [Índice general de evidencias](evidencias/avance8/README.md)
- [Documento de permisos](permisos.md)
- [Pull Request de publicación #31](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/31)

Las consultas SQL ejecutadas durante esta etapa
corresponden a VP-06 y VP-10.

Las consultas complementarias 3A, 3B y 3C
se conservan como respaldo para futuras
verificaciones de seguridad.

## 10. Limitaciones

- PF-04: verificación parcial de la interrupción
  de conexión durante el guardado.
- PS-04: cobertura limitada de la revisión
  del historial Git.
- La auditoría registra al creador y al último
  usuario que modificó la gestión.
- La comprobación de despliegues históricos
  corresponde a una muestra de los despliegues.
- La validación no constituye una auditoría
  exhaustiva de seguridad.

## 11. Resultado final

| Indicador | Resultado |
| --- | ---: |
| Comprobaciones planificadas | 13 |
| Comprobaciones ejecutadas | 13 |
| Comprobaciones satisfactorias | 13 |
| Resultados desfavorables observados | 0 |
| Comprobaciones pendientes | 0 |
| Evidencias gráficas | 20 |

## 12. Conclusión

La validación definitiva permitió comprobar
el funcionamiento de Aqua Trace en producción,
incluyendo la autenticación, las restricciones
operativas de los roles, el registro de gestiones,
el rechazo de datos inválidos y la persistencia
de las operaciones realizadas.

Las trece comprobaciones planificadas fueron
ejecutadas con resultados satisfactorios
dentro del alcance definido.

Se mantienen las limitaciones identificadas
durante las pruebas independientes del equipo.

Las credenciales de evaluación se mantienen
fuera del repositorio y deberán ser entregadas
a la profesora por correo electrónico.
