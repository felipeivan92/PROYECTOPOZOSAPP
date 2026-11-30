
-- Aqua Trace - Equipo 7
-- Avance 8
-- Prueba 08: Validacion definitiva de produccion
-- Responsable: Felipe Hernandez
--
-- Consultas de solo lectura.
-- No modifican registros, permisos ni politicas.

-- Fecha de validacion: 30 de noviembre de 2026.
-- Commit validado: 9f59c5e.
--
-- Los folios corresponden a las pruebas reales
-- de validacion de produccion VP-06 y VP-10.
--
-- VP-06: ambas solicitudes rechazadas con HTTP 422
-- y cero registros invalidos almacenados.
-- VP-10: gestion anulada y auditoria coherente.
--
-- Consultas 3A, 3B y 3C: verificaciones
-- complementarias no ejecutadas en esta etapa.



-- =================================================
-- CONSULTA 1
-- VP-06: Verificacion de ausencia de datos invalidos
-- =================================================

WITH solicitudes_invalidas AS (
    SELECT *
    FROM (
        VALUES
            (
                'Comentario vacio',
               '811e080a-846b-47c7-807d-45b003a895fa'::UUID
            ),
            (
                'Comentario de 301 caracteres',
                '5f5f8252-f4e9-46b8-92db-73b83cd12c16'::UUID
            )
    ) AS v(prueba, folio)
)

SELECT
    s.prueba,
    s.folio,
    COUNT(g.folio) AS registros_encontrados,

    CASE
        WHEN COUNT(g.folio) = 0
            THEN 'Sin registros invalidos'
        ELSE 'Revisar'
    END AS resultado

FROM solicitudes_invalidas s

LEFT JOIN public.gestion g
    ON g.folio = s.folio

GROUP BY
    s.prueba,
    s.folio

ORDER BY
    s.prueba;


-- =================================================
-- CONSULTA 2
-- VP-10: Persistencia y auditoria
-- =================================================

SELECT
    g.folio,
    g.id_evento,
    e.codigo_pozo,
    g.accion,
    g.resultado,
    g.comentario,
    g.estado,
    g.motivo_anulacion,

    creador.rol AS rol_creador,

    g.fecha_hora
        AT TIME ZONE 'America/Santiago'
        AS fecha_creacion_chile,

    g.fecha_actualizacion
        AT TIME ZONE 'America/Santiago'
        AS fecha_actualizacion_chile,

    actualizador.rol AS rol_actualizador,

    g.fecha_actualizacion >= g.fecha_hora
        AS auditoria_coherente,

    (
        g.estado = 'Anulada'
        AND g.motivo_anulacion IS NOT NULL
        AND creador.rol = 'Analista'
        AND actualizador.rol = 'Supervisor'
        AND g.fecha_actualizacion >= g.fecha_hora
    ) AS estado_y_auditoria_coherentes

FROM public.gestion g

LEFT JOIN public.evento e
    ON e.id_evento = g.id_evento

LEFT JOIN public.perfil creador
    ON creador.id_usuario = g.id_usuario

LEFT JOIN public.perfil actualizador
    ON actualizador.id_usuario = g.actualizado_por


WHERE g.folio =
    '9ee1033c-eed4-4e26-86c2-72efc0017217'::UUID;



-- =================================================
-- CONSULTA 3A
-- Comprobacion complementaria de RLS
-- =================================================

SELECT
    n.nspname AS esquema,
    c.relname AS tabla,
    c.relrowsecurity AS rls_habilitado

FROM pg_class c

JOIN pg_namespace n
    ON n.oid = c.relnamespace

WHERE n.nspname = 'public'

AND c.relname IN (
    'perfil',
    'evento',
    'gestion'
)

AND c.relkind = 'r'

ORDER BY c.relname;


-- =================================================
-- CONSULTA 3B
-- Politicas de seguridad existentes
-- =================================================

SELECT
    tablename AS tabla,
    policyname AS politica,
    cmd AS operacion,
    roles

FROM pg_policies

WHERE schemaname = 'public'

AND tablename IN (
    'perfil',
    'evento',
    'gestion'
)

ORDER BY
    tablename,
    policyname;


-- =================================================
-- CONSULTA 3C
-- Permisos de eliminacion fisica
-- =================================================

SELECT
    r.rol,

    has_table_privilege(
        r.rol,
        'public.gestion',
        'DELETE'
    ) AS puede_eliminar,

    has_table_privilege(
        r.rol,
        'public.gestion',
        'TRUNCATE'
    ) AS puede_vaciar_tabla

FROM (
    VALUES
        ('anon'),
        ('authenticated')
) AS r(rol);

