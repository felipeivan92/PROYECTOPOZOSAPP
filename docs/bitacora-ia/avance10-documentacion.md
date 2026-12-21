# Bitácora de IA · Documentación y continuidad

**Proyecto:** Aqua Trace
**Equipo:** 7
**Avance:** 10
**Sesión registrada:** cuenta de GitHub `omarcarvajal95`
**Fechas:** 20 y 21 de diciembre de 2026
**Herramienta:** Claude (Anthropic)
**Estado:** Borrador pendiente de revisión del equipo.

## Alcance del registro

Resume solo el trabajo hecho en esta sesión con Claude. Las instrucciones son resúmenes, no transcripciones. Si otros integrantes usaron IA en este avance, deben agregar sus propios usos.

## Usos

| N.º | Instrucción resumida | Qué hizo la IA | Decisión humana | Verificación y límites |
|---|---|---|---|---|
| 01 | Completar y publicar la documentación del Avance 10 en una rama propia. | Redactó o actualizó README, guías, arquitectura, roadmap, continuidad y validación de cierre. También se recibió un paquete de documentos aportado por el usuario. | Trabajar solo en `avance10/documentacion-continuidad`, con PR sin fusionar. | Enlaces relativos, búsqueda de secretos, `git diff --check` y 68 de 68 pruebas automatizadas. No se revisó la pauta oficial. |
| 02 | Explicar la subida manual y luego hacerla desde el computador del usuario. | Entregó los pasos y subió los archivos por la web de GitHub. | El usuario autorizó el control de su navegador. | Se compararon los archivos publicados con los preparados. |
| 03 | Tomar las capturas de evidencia. | Capturó A10-01 a A10-06, A10-08 y A10-09. Para A10-05 registró una gestión ficticia en producción (evento 7001, folio `b37ce869`). | El usuario pidió tomar las capturas faltantes. | El registro queda en producción. A10-07 y A10-10 las incorporó Felipe Hernández. |
| 04 | Preparar el traspaso a otro integrante. | Redactó el texto para retomar el trabajo. | El usuario lo entregó como traspaso. | No incluye correos ni contraseñas. |
| 05 | Avanzar con lo pendiente. | Revisó los cambios posteriores, repitió las verificaciones y preparó esta bitácora. | Pendiente de revisión. | La prueba de A10-10 no fue observada por la IA. |

## Incidencia

Durante la sesión se compartió en el chat la contraseña de una cuenta de prueba. No se publicó en el repositorio. Se recomendó cambiarla; el cambio no está confirmado.
## Actualización de cierre — 21/12/2026

**Herramienta:** ChatGPT (OpenAI).

**Responsable de la continuación:** Felipe Hernández.

| Actividad | Apoyo de IA | Decisión y verificación humana |
|---|---|---|
| Revisión de entregables | Contraste de la documentación con las presentaciones de las clases 8.1 y 9.1/9.2. | Se mantienen los requisitos acreditados y se explicitan los pendientes. |
| Mejoras documentales | Propuesta de glosario, mapa de actores, costos referenciales y paquete de traspaso. | Felipe incorporó los cambios mediante commits en GitHub. |
| Transferencia documental | Actualización de los registros asociados a A10-10. | Se conserva el resultado reportado y se declara pendiente la reevaluación del glosario. |
| Seguridad | Orientación para rotar la contraseña U01 mediante la API administrativa de Supabase. | Felipe autorizó y ejecutó el cambio, verificando el acceso con la nueva contraseña. |
| Verificación de sesiones | Consulta de solo lectura en Supabase. | Se verificaron cero sesiones registradas y cero refresh tokens no revocados para U01. |
| Preparación del cierre | Revisión de archivos, enlaces relativos, comprobaciones automáticas y descripción del PR #46. | Felipe actualizó la descripción. El merge queda sujeto a autorización expresa. |

### Resolución de la incidencia de seguridad

La rotación de la contraseña de U01 fue completada el 21/12/2026. Se verificó el inicio de sesión con la nueva contraseña y la ausencia de sesiones registradas y refresh tokens no revocados.

No se incluyen credenciales en esta bitácora. Los tokens de acceso previamente emitidos podrían conservar validez hasta su expiración.

Por decisión de Felipe, se mantiene la gestión ficticia del evento 7001 y la distribución propuesta de responsabilidades.

La revisión de esta bitácora por el equipo completo permanece pendiente.
