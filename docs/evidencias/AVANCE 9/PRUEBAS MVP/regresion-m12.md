
# REG02 - Regresión de la mejora M12

**Proyecto:** Aqua Trace.
**Equipo:** 7.
**Avance:** 9.
**Fecha:** 14 de diciembre de 2026.
**Responsable:** Felipe Hernández.
**Prioridad:** MUST.

## 1. Objetivo

Verificar la incorporación del aviso explícito
ante respaldo insuficiente, derivado de los
hallazgos HUVAL01 y HUVAL02.

La mejora busca orientar al usuario sin
alterar las reglas de negocio existentes.

## 2. Versión evaluada

- Rama: avance9/mejora-m12.
- Commit funcional: f9824e1.
- Pull Request: #44.
- Entorno: Vercel Preview.
- Datos ficticios de evaluación.

[Despliegue evaluado](https://proyecto-pozos-7repc11cn-proyecto-pozos.vercel.app/).

## 3. Verificación visual

| Caso | Resultado esperado | Resultado observado | Estado |
| --- | --- | --- | --- |
| REG02-01 | Aviso visible en evento 7002 | Aviso visible y selectores deshabilitados | Satisfactorio |
| REG02-02 | Aviso oculto en evento 7001 | Formulario habilitado y aviso oculto | Satisfactorio |

## 4. Evidencias gráficas

### REG02-01 - Respaldo insuficiente

![Evento 7002](REG02_M12_01.png)

Se observa el aviso destacado, la explicación
de la restricción y la orientación al usuario.

### REG02-02 - Respaldo suficiente

![Evento 7001](REG02_M12_02.png)

Se observa el formulario habilitado,
sin el aviso de respaldo insuficiente.

## 5. Pruebas automatizadas

Se ampliaron las pruebas existentes del
archivo src/flujo-panel.test.mjs.

Se verificó la visibilidad del aviso
según la disponibilidad de respaldo,
la selección del evento y el rol.

| Indicador | Resultado |
| --- | ---: |
| Pruebas ejecutadas | 68 |
| Pruebas aprobadas | 68 |
| Pruebas fallidas | 0 |

Versión de Node.js: 24.22.3.

[Ejecución GitHub Actions](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49210204922).

## 6. Restricciones conservadas

- Bloqueo de registro sin respaldo suficiente.
- Permisos de Analista y Supervisor.
- Validaciones del backend.
- Políticas RLS.
- Corrección H01.
- Estructura de Supabase.

## 7. Resultado y limitaciones

La regresión dirigida resulta satisfactoria
dentro del alcance evaluado.

La captura REG02-01 no muestra el botón
Guardar gestión. El bloqueo del formulario
se comprueba adicionalmente mediante las
pruebas automatizadas.

No se acredita una nueva ronda de validación
con usuarios externos, una evaluación móvil
específica ni una comprobación mediante
lector de pantalla.

La reducción efectiva de la confusión de
los participantes deberá evaluarse mediante
retroalimentación posterior.

La integración definitiva se realizará
mediante el PR #44, previa aprobación
de las comprobaciones correspondientes.
