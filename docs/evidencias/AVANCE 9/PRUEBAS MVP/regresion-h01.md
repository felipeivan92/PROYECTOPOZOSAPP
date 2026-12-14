# Avance 9 — Revisión independiente de la corrección H01 (REG01)

**Proyecto:** Aqua Trace, Equipo 7  
**Responsable de ejecución manual:** Edgar Romero  
**Fecha:** 13 de diciembre de 2026 (Chile)  
**Apoyo:** ChatGPT, revisión del repositorio, consultas SQL de solo lectura y consolidación documental.  
**Alcance:** regresión dirigida de H01 (Issue #39); no equivale a repetir el plan completo de 25 casos.

## 1. Versión evaluada

- [PR #40](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/40), rama `avance9/mejora-h01`, destino `dev`.
- Commit `26575fda5992b367ab7cfbcb3f35078583607877`.
- [Preview utilizado](https://proyecto-pozos-app-git-avance9-mejora-h01-proyecto-pozos.vercel.app), confirmado por la URL visible en las capturas de escritorio.
- [Issue #39 — H01](https://github.com/felipeivan92/PROYECTOPOZOSAPP/issues/39): los comentarios extensos desplazaban los controles de gestión.
- [GitHub Actions #52](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49164317267), job 151240187843: 68 pruebas aprobadas, 0 fallidas, 0 omitidas, 0 canceladas; Node.js 24.22.3. Resultado contrastado con el registro del job, no una nueva ejecución local.
- PR abierto, no fusionado al preparar este informe. La priorización MUST está pendiente de decisión del equipo.

## 2. Datos y recorrido

Se utilizó una gestión ficticia nueva, propiedad de la cuenta Analista Smoke. No se instruyó modificar registros de Pablo ni históricos. Se empleó el mismo folio durante creación, cierre y anulación.

| Campo | Valor |
| --- | --- |
| Folio | `4fca4ee6-b269-44bb-9be7-79ca5aab25ef` |
| Evento | 7001, DEMO-01 |
| Acción | Validar evento |
| Resultado | Ticket requerido |
| Comentario esperado | `REG01H01X0` repetido 30 veces (300 caracteres, sin espacios ni saltos) |
| Creación | 13/12/2026 22:31:04, Chile |
| Estado final | Anulada |
| Motivo | Fin de prueba de regresion H01. |
| Última actualización | 13/12/2026 22:37:40, Chile |
| Rol actualizador final | Supervisor |

## 3. Resultados de regresión dirigida

Se conserva la numeración de `docs/pruebas.md`, que difiere de la enumeración informal recibida por mensajería.

| Caso / control | Resultado observado | Estado | Evidencia |
| --- | --- | --- | --- |
| P09-12: comentario de 300 caracteres | Contador 300/300, creación exitosa con folio; SQL confirma igualdad exacta con el texto esperado, sin espacios y sin truncamiento. | Satisfactorio | REG01_P09-12_01, 02, 03; SQL |
| H01 escritorio — Analista | El comentario se ajusta en varias líneas; se ven estado y evidencia del evento, sin columna de acciones de Supervisor. | Satisfactorio visual | REG01_P09-12_03 |
| H01 escritorio — Supervisor | Cerrar y Anular visibles junto al comentario extenso, dentro de la tabla. | Satisfactorio visual | REG01_H01_01 |
| P09-13: cierre | La gestión pasa de Registrada a Cerrada; se conserva folio abreviado, evento, decisión y comentario. Permanece disponible Anular. | Satisfactorio | REG01_P09-13_01 |
| P09-15: anulación | La gestión pasa a Anulada, muestra motivo y ya no ofrece Cerrar ni Anular. SQL confirma el estado y la integridad final. | Satisfactorio | REG01_P09-15_01; SQL |
| P09-15: intento de reapertura | Se entregó un script PATCH sobre el mismo folio para esperar HTTP 409 y comprobar que el registro permanezca idéntico. Edgar informa que guardó la captura final; no se inspeccionó su resultado al redactar este informe. | Pendiente de cotejo de evidencia (409, Sin_cambios=true, OK) | REG01_P09-15_02 |
| P09-16: presentación móvil | La gestión anulada se presenta en tarjeta; comentario ajustado, estado, motivo y botón Ver evento visibles. | Satisfactorio en alcance visual | REG01_P09-16_01 |
| Permisos por rol | Analista sin controles Cerrar/Anular; Supervisor con controles según estado. Se confirma rol actualizador Supervisor en SQL. | Satisfactorio visual y respaldo automatizado; matriz API no repetida íntegramente | REG01_P09-12_03, REG01_H01_01, REG01_P09-13_01, REG01_P09-15_01; Actions #52 |

## 4. Contraste SQL de solo lectura

En la creación y después de la anulación se consultó exclusivamente el folio de regresión. Se obtuvo `caracteres=300`, `texto_integro=true`, `sin_espacios=true`, `pertenece_smoke=true`. El estado final fue `Anulada`, el rol actualizador `Supervisor` y el motivo coincidió con el indicado. No se realizaron escrituras mediante SQL.

Consulta reproducible para verificar el estado final:

```sql
SELECT g.folio, g.id_evento, g.estado, g.motivo_anulacion,
       g.accion, g.resultado, char_length(g.comentario) AS caracteres,
       g.comentario = repeat('REG01H01X0', 30) AS texto_integro,
       g.comentario !~ '[[:space:]]' AS sin_espacios,
       lower(u.email) = 'aqua.smoke.avance9@example.com' AS pertenece_smoke,
       p.rol AS rol_actualizador, g.fecha_hora, g.fecha_actualizacion
FROM public.gestion g
JOIN auth.users u ON u.id = g.id_usuario
LEFT JOIN public.perfil p ON p.id_usuario = g.actualizado_por
WHERE g.folio = '4fca4ee6-b269-44bb-9be7-79ca5aab25ef';
```

## 5. Inventario de evidencias

Conservar las extensiones reales de los archivos (PNG, JPEG o WEBP), sin necesidad de convertirlos. Los nombres base son:

| Evidencia | Contenido |
| --- | --- |
| REG01_P09-12_01 | Formulario y contador 300/300 |
| REG01_P09-12_02 | Confirmación de creación y folio |
| REG01_P09-12_03 | Tabla Analista, ajuste de comentario |
| REG01_H01_01 | Tabla Supervisor, Cerrar y Anular visibles |
| REG01_P09-13_01 | Estado Cerrada |
| REG01_P09-15_01 | Estado Anulada y motivo |
| REG01_P09-16_01 | Tarjeta de gestión en teléfono |
| REG01_P09-15_02 | Resultado de intento de reapertura; captura informada por Edgar, pendiente de revisión visual |

Siete capturas fueron revisadas durante la conversación. La octava fue informada como guardada, pero no se ha inspeccionado aún. No incluir credenciales, cookies, tokens ni datos identificables de participantes.

## 6. Conclusión y límites

La corrección H01 se observa satisfactoria en escritorio y teléfono para el registro de prueba: texto completo ajustado, controles de Supervisor visibles cuando corresponden, cierre y anulación realizados. La base de datos conserva íntegramente el comentario de 300 caracteres después de las transiciones. Se recomienda al equipo revisar la última evidencia de rechazo de reapertura antes de cerrar esta comprobación y decidir la aceptación formal del hallazgo.

La prueba móvil es una comprobación de presentación, no una nueva prueba de humo completa con cuenta recién creada. No se repitieron todas las combinaciones de permisos por API, no se verificó lector de pantalla ni navegación completa por teclado, ni se ejecutaron nuevamente los 25 casos manuales. Las 68 pruebas automatizadas complementan, pero no reemplazan, estas verificaciones. No se acredita un zoom medido instrumentalmente. No se verificó por auditoría global la ausencia de cambios de terceros; las operaciones de esta ronda se limitaron al nuevo folio indicado. El PR #40 no debe fusionarse ni el Issue #39 cerrarse por esta entrega sin decisión del equipo.
