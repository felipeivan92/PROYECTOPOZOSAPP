# Evidencias de pruebas del MVP · Avance 9

Proyecto: Aqua Trace — Equipo 7  
Área: pruebas del MVP  
Responsable asignado: Edgar Romero

Este directorio reúne las evidencias del [plan de pruebas](../../../pruebas.md). La preparación del registro no constituye una ejecución de los casos.

## 1. Registro de ejecución

| Dato | Valor |
| --- | --- |
| Rama de trabajo | avance9/pruebas-mvp |
| Commit de base documental | 1fbbb47 |
| Commit funcional evaluado | Pendiente |
| Despliegue evaluado | Pendiente |
| Fecha y hora | Pendiente |
| Ejecutor efectivo | Pendiente |
| Dispositivo y navegador | Pendiente |

## 2. Orden de ejecución

1. Identificar el commit funcional y su despliegue; confirmar los escenarios de prueba con Omar.
2. Ejecutar P09-16 (prueba de humo) desde un teléfono con una cuenta nueva, sin gestiones anteriores. Si falla, corregir antes de continuar.
3. Ejecutar P09-01 a P09-15 y P09-17 a P09-25. Agrupar las pruebas de API según el [protocolo](protocolo-api.md).
4. Registrar los resultados reales en el plan de pruebas. Si una condición inicial no está disponible, dejar el caso bloqueado y explicar el motivo.
5. Reproducir las fallas antes de registrarlas como Issues. Después de las correcciones, repetir el plan y conservar las evidencias de ambas ejecuciones.

Las cuentas de participantes U01 a U05 se reservan para la validación externa. La cuenta QA ya utilizada durante la preparación no sustituye automáticamente la cuenta recién creada que exige P09-16.

## 3. Nomenclatura de evidencias

- Primera ejecución: `P09-01_01.png`, `P09-01_02.png`, etc.
- Regresión: `REG01_P09-01_01.png`, etc.
- Si una captura respalda varios casos, se puede enlazar desde todos ellos sin duplicar el archivo.

Guardar solo evidencias de datos ficticios. No incluir contraseñas, tokens, cookies, identificadores personales ni grabaciones de los participantes externos.

## 4. Estado inicial

| Indicador | Resultado |
| --- | ---: |
| Casos planificados | 25 |
| Casos ejecutados del MVP definitivo | 0 |
| Casos aprobados del MVP definitivo | 0 |
| Casos pendientes | 25 |

Como antecedente, el [workflow del PR #34](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49027238124) registró 56 pruebas automatizadas aprobadas y ninguna fallida. El resultado pertenece a la preparación del Avance 9 y no sustituye las pruebas sobre la versión funcional definitiva.

## 5. Registro de evidencias

Se completará al ejecutar cada caso, indicando código, resultado obtenido, archivo de respaldo, versión e Issue asociado cuando corresponda.
