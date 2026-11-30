# Pruebas Independientes de Seguridad y Permisos — Avance 8

## 1. Información general

- **Proyecto:** Aqua Trace — Sistema de apoyo al monitoreo y trazabilidad de pozos (Equipo 7)
- **Asignatura:** Ingeniería Digital en Acción — Ingeniería Civil Industrial (USACH)
- **Responsable de pruebas independientes de seguridad y permisos:** Pablo Urrutia Albornoz
- **Rama de trabajo:** `avance8/pruebas-seguridad` (creada a partir de `avance8/robustecimiento`, commit base `0da0016` tras integración de PR #23 y PR #24)
- **Entorno evaluado:** Aplicación Preview en Vercel (`https://proyecto-pozos-q38m7oc7i-proyecto-pozos.vercel.app/`)
- **Fecha de ejecución:** 29 de noviembre de 2026
- **Ubicación de evidencias:** `registros/`

> **Nota metodológica:** Las 56 pruebas automatizadas, 26 comprobaciones SQL previas y 5 verificaciones reales de integración reportadas previamente por el equipo sirven como antecedente técnico, pero no reemplazan las pruebas independientes documentadas en este informe.

---

## 2. Resumen de resultados

| Prueba | Descripción | Resultado esperado | Resultado observado | Estado | Evidencia asociada |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **PS-01** | Acceso a rutas internas, HTML privado y API sin sesión activa | Redirección a `/login.html` y HTTP `401` en API | Redirección `303` a `/login.html` en `/`, `/panel` e `/index.html`; HTTP `401` en `/api/gestion` sin sesión | **Aprobada** | `registros/03b_PS01_raiz_sin_sesion.png`, `registros/03c_PS01_panel_303_location.png`, `registros/04_PS01_index_html_no_disponible.png`, `registros/05_PS01_api_sin_sesion_401.png`, `registros/05c_PS01_api_network.png` |
| **PS-02** | Consulta de gestión ajena modificando folio (Analista vs. Analista y Supervisor) | HTTP `200` propietario, HTTP `404` otro Analista, HTTP `200` Supervisor | Analista 1 obtiene `200` en su folio; Analista 2 recibe `404`; Supervisor obtiene `200` | **Aprobada** | `registros/06_PS02_A1_crea_gestion_folio_analista1.png`, `registros/07_PS02_A1_consulta_propio_200.png`, `registros/08b_PS02_A2_crea_su_gestion.png`, `registros/09_PS02_A2_consulta_ajeno_404.png`, `registros/10_PS02_Supervisor_consulta_200.png` |
| **PS-03** | Ejecución directa de operación no autorizada por rol | HTTP `403` sin persistir cambios | `POST /api/gestion` desde sesión Supervisor rechazado con HTTP `403`; contador de gestiones sin cambios | **Aprobada** | `registros/1_PS03_operacion_no_autorizada_403.png`, `registros/12_PS03_acciones_supervisor.png` |
| **PS-04** | Revisión del repositorio e historial en busca de credenciales expuestas | Sin secretos reales expuestos; `.env` excluido | `.env.example` solo define nombres de variables; `.gitignore` excluye `.env*`; sin secretos reales hallados en el alcance revisado | **Aprobada** | `registros/12a_PS04_env_example.png`, `registros/12b_PS04_gitignore.png` |

---

## 3. Detalle de ejecución por prueba

### PS-01: Intento de acceso sin iniciar sesión
- **Objetivo:** Verificar que un usuario no autenticado no puede acceder a pantallas internas ni archivos HTML privados, y que los endpoints protegidos de la API rechazan peticiones sin sesión con HTTP `401`.
- **Procedimiento:**
  1. En una ventana de navegador en modo incógnito (sin cookies ni sesión activa), se intentó navegar directamente a `https://proyecto-pozos-q38m7oc7i-proyecto-pozos.vercel.app/`, `/panel` y `/index.html`.
  2. Desde la consola del navegador sin sesión activa, se ejecutaron peticiones `GET` mediante `fetch()` hacia `/api/panel`, `/api/gestion?resumen=1` y `/api/gestion?folio=00000000-0000-0000-0000-000000000000`.
- **Resultado observado:**
  - `/` respondió con **HTTP 303** redirigiendo a `/login.html` (`registros/03b_PS01_raiz_sin_sesion.png`).
  - `/panel` respondió con **HTTP 303 See Other** y cabecera `Location: /login.html` (`registros/03c_PS01_panel_303_location.png`).
  - `/index.html` respondió con **HTTP 303** hacia `/login.html`, confirmando que el archivo HTML privado no es accesible directamente (`registros/04_PS01_index_html_no_disponible.png`).
  - `/api/gestion?resumen=1` y `/api/gestion?folio=00000000-0000-0000-0000-000000000000` respondieron con **HTTP 401 (Unauthorized)** (`registros/05_PS01_api_sin_sesion_401.png`, `registros/05c_PS01_api_network.png`).
  - `/api/panel` redirigió mediante **HTTP 303** hacia `/login.html` (HTTP `200` en la página de inicio de sesión), sin exponer información interna.
- **Evidencias:** `registros/03b_PS01_raiz_sin_sesion.png`, `registros/03c_PS01_panel_303_location.png`, `registros/04_PS01_index_html_no_disponible.png`, `registros/05_PS01_api_sin_sesion_401.png`, `registros/05c_PS01_api_network.png`.
- **Veredicto:** **Aprobada**.

### PS-02: Consulta de gestión ajena mediante modificación de folio
- **Objetivo:** Verificar el aislamiento de registros entre usuarios con rol Analista (HTTP `404` ante folios ajenos) y confirmar el acceso autorizado del rol Supervisor (HTTP `200`).
- **Procedimiento:**
  1. Con la cuenta **Analista 1**, se registró una gestión de prueba en el evento `7001`, generándose el folio `e8917ab3-bf85-4dca-8a03-d719bc8c9c4f` (`registros/06_PS02_A1_crea_gestion_folio_analista1.png`).
  2. Desde la misma sesión de **Analista 1**, se consultó `GET /api/gestion?folio=e8917ab3-bf85-4dca-8a03-d719bc8c9c4f` (`registros/07_PS02_A1_consulta_propio_200.png`).
  3. Se cerró sesión y se ingresó con **Analista 2**, creando su propia gestión en el evento `7001` (`registros/08b_PS02_A2_crea_su_gestion.png`).
  4. Desde la sesión de **Analista 2**, se intentó consultar el folio de Analista 1 mediante `GET /api/gestion?folio=e8917ab3-bf85-4dca-8a03-d719bc8c9c4f` (`registros/09_PS02_A2_consulta_ajeno_404.png`).
  5. Finalmente, se ingresó con la cuenta **Supervisor** y se ejecutó la misma consulta `GET /api/gestion?folio=e8917ab3-bf85-4dca-8a03-d719bc8c9c4f` (`registros/10_PS02_Supervisor_consulta_200.png`).
- **Resultado observado:**
  - **Analista 1** consultó su propio folio obteniendo **HTTP 200** y el detalle completo del registro.
  - **Analista 2** recibió **HTTP 404 (Not Found)** con el mensaje `{"mensaje":"No se encontró la gestión."}` al intentar acceder al folio de Analista 1.
  - **Supervisor** obtuvo **HTTP 200** y visualizó el registro completo creado por Analista 1.
- **Evidencias:** `registros/06_PS02_A1_crea_gestion_folio_analista1.png`, `registros/07_PS02_A1_consulta_propio_200.png`, `registros/08b_PS02_A2_crea_su_gestion.png`, `registros/09_PS02_A2_consulta_ajeno_404.png`, `registros/10_PS02_Supervisor_consulta_200.png`.
- **Veredicto:** **Aprobada**.

### PS-03: Ejecución directa de operación no autorizada por el rol
- **Objetivo:** Comprobar que el servidor rechaza con HTTP `403` una operación directa fuera de los permisos del rol activo y que no se persisten cambios indebidos.
- **Procedimiento:**
  1. Con una sesión activa de **Supervisor** (rol habilitado únicamente para consultar y cambiar estados a *Cerrada* o *Anulada*, pero no para registrar gestiones), se verificaron las acciones disponibles del rol en interfaz y el estado inicial del listado de gestiones (`registros/12_PS03_acciones_supervisor.png`).
  2. Desde la consola del navegador, se envió una petición directa `POST /api/gestion` con cuerpo JSON válido para el evento `7001` (`accion: "Registrar observación"`, `resultado: "Sin ticket"`) (`registros/1_PS03_operacion_no_autorizada_403.png`).
- **Resultado observado:**
  - El servidor rechazó la solicitud con **HTTP 403 (Forbidden)** y el cuerpo `{"mensaje":"No tienes permisos para esta operación."}`.
  - Al verificar el listado de gestiones, el resumen se mantuvo sin alteraciones ni registros indebidos creados.
- **Evidencias:** `registros/1_PS03_operacion_no_autorizada_403.png`, `registros/12_PS03_acciones_supervisor.png`.
- **Veredicto:** **Aprobada**.

### PS-04: Revisión del repositorio e historial en busca de credenciales expuestas
- **Objetivo:** Verificar la ausencia de contraseñas, tokens o claves secretas reales expuestas en los archivos e historial del repositorio.
- **Procedimiento:**
  1. Inspección directa de `.env.example` (`registros/12a_PS04_env_example.png`), `.gitignore` (`registros/12b_PS04_gitignore.png`) y la estructura de archivos en la rama `avance8/pruebas-seguridad` del repositorio `felipeivan92/PROYECTOPOZOSAPP` (`registros/00_entorno_commit.png`, `registros/00_entorno_ramas.png`).
  2. Revisión de la integración previa de seguridad y apoyo en la rama base (`registros/01_PR23.png`, `registros/02_PR24.png`) y búsqueda de patrones asociados a claves secretas, tokens y contraseñas sobre los archivos rastreados.
- **Clasificación de hallazgos:**
  - **Variables de entorno:** Definidas sin valores en `.env.example` (`TURSO_DATABASE_URL`, `TURSO_AUTH_TOKEN`, `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`).
  - **Claves publicables:** Referenciadas únicamente por nombre de variable (`SUPABASE_PUBLISHABLE_KEY`), sin valores incrustados en el código fuente.
  - **Marcadores de ejemplo:** Utilizados en archivos de plantilla y datos ficticios (`DEMO-01`, eventos `7001` y `7002`, folios UUID de prueba).
  - **Secretos reales:** No se detectaron claves privadas, `service_role` keys, tokens activos ni contraseñas reales expuestas en el repositorio.
- **Alcance y limitaciones:** La revisión cubrió el árbol actual de la rama `avance8/pruebas-seguridad` (derivada de `avance8/robustecimiento`, commit `0da0016`) y los archivos rastreados visibles en GitHub. Como limitación, la inspección web se acota a los objetos indexados y visibles en las ramas activas del repositorio remoto, sin acceso a variables privadas almacenadas en los paneles de Vercel o Supabase.
- **Evidencias:** `registros/12a_PS04_env_example.png`, `registros/12b_PS04_gitignore.png` (respaldo de entorno y ramas: `registros/00_entorno_commit.png`, `registros/00_entorno_ramas.png`, `registros/01_PR23.png`, `registros/02_PR24.png`).
- **Veredicto:** **Aprobada**.

- Link de las pruebas realizadas: **https://drive.google.com/file/d/14VuUBOnGW3WZ0Ipx7tYBuTwTI_cqT4zc/view?usp=drive_link**
