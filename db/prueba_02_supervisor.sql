BEGIN;

SET LOCAL ROLE authenticated;

DO $$
DECLARE
    analista UUID :=
        'd19f546b-2cae-4030-8f31-b008f3d027d6';

    supervisor UUID :=
        'd471dc97-3602-4f52-b22c-5b9c333d118b';

    folio_prueba UUID := gen_random_uuid();
    registro RECORD;

BEGIN

    -- Preparar una gestión temporal como Analista.

    PERFORM set_config(
        'request.jwt.claim.sub',
        analista::text,
        true
    );

    PERFORM set_config(
        'request.jwt.claims',
        jsonb_build_object(
            'sub', analista,
            'role', 'authenticated'
        )::text,
        true
    );

    INSERT INTO public.gestion (
        folio,
        id_evento,
        accion,
        resultado,
        comentario
    )
    VALUES (
        folio_prueba,
        7001,
        'Validar evento',
        'Sin ticket',
        'Prueba temporal RLS del Supervisor'
    );

    -- Cambiar la identidad al Supervisor.

    PERFORM set_config(
        'request.jwt.claim.sub',
        supervisor::text,
        true
    );

    PERFORM set_config(
        'request.jwt.claims',
        jsonb_build_object(
            'sub', supervisor,
            'role', 'authenticated'
        )::text,
        true
    );

    -- Prueba 1: verificar identidad y perfil.

    IF current_user <> 'authenticated'
       OR auth.uid() IS DISTINCT FROM supervisor
       OR NOT EXISTS (
           SELECT 1
           FROM public.perfil
           WHERE id_usuario = supervisor
           AND rol = 'Supervisor'
           AND activo = TRUE
       )
    THEN
        RAISE EXCEPTION
            'Identidad del Supervisor incorrecta.';
    END IF;

    -- Prueba 2: consultar una gestión del Analista.

    SELECT *
    INTO registro
    FROM public.gestion
    WHERE folio = folio_prueba;

    IF NOT FOUND
       OR registro.id_usuario IS DISTINCT FROM analista
    THEN
        RAISE EXCEPTION
            'El Supervisor no pudo consultar la gestión.';
    END IF;

    -- Prueba 3: impedir que el Supervisor cree gestiones.

    BEGIN

        INSERT INTO public.gestion (
            folio,
            id_evento,
            accion,
            resultado,
            comentario
        )
        VALUES (
            gen_random_uuid(),
            7001,
            'Validar evento',
            'Sin ticket',
            'Registro no autorizado'
        );

        RAISE EXCEPTION
            'El Supervisor pudo crear una gestión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 4: cerrar una gestión y verificar auditoría.

    UPDATE public.gestion
    SET estado = 'Cerrada'
    WHERE folio = folio_prueba
    RETURNING * INTO registro;

    IF NOT FOUND
       OR registro.estado IS DISTINCT FROM 'Cerrada'
       OR registro.actualizado_por IS DISTINCT FROM supervisor
       OR registro.fecha_actualizacion IS NULL
    THEN
        RAISE EXCEPTION
            'Error al cerrar la gestión o registrar auditoría.';
    END IF;

    -- Prueba 5: impedir modificar la decisión original.

    BEGIN

        UPDATE public.gestion
        SET comentario = 'Comentario modificado'
        WHERE folio = folio_prueba;

        RAISE EXCEPTION
            'Se permitió modificar el comentario original.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 6: impedir una transición inválida.

    BEGIN

        UPDATE public.gestion
        SET estado = 'Registrada'
        WHERE folio = folio_prueba;

        RAISE EXCEPTION
            'Se permitió una transición inválida.';

    EXCEPTION
        WHEN check_violation THEN
            NULL;
    END;

    -- Prueba 7: impedir anulación sin justificación.

    BEGIN

        UPDATE public.gestion
        SET estado = 'Anulada',
            motivo_anulacion = NULL
        WHERE folio = folio_prueba;

        RAISE EXCEPTION
            'Se permitió anular sin justificación.';

    EXCEPTION
        WHEN check_violation THEN
            NULL;
    END;

    -- Prueba 8: permitir una anulación válida.

    UPDATE public.gestion
    SET estado = 'Anulada',
        motivo_anulacion = 'Justificación ficticia de prueba'
    WHERE folio = folio_prueba
    RETURNING * INTO registro;

    IF NOT FOUND
       OR registro.estado IS DISTINCT FROM 'Anulada'
       OR registro.motivo_anulacion IS DISTINCT FROM
          'Justificación ficticia de prueba'
       OR registro.actualizado_por IS DISTINCT FROM supervisor
       OR registro.fecha_actualizacion IS NULL
       OR registro.id_usuario IS DISTINCT FROM analista
       OR registro.comentario IS DISTINCT FROM
          'Prueba temporal RLS del Supervisor'
    THEN
        RAISE EXCEPTION
            'Error durante la anulación lógica.';
    END IF;

    -- Prueba 9: impedir reabrir una gestión anulada.

    BEGIN

        UPDATE public.gestion
        SET estado = 'Cerrada',
            motivo_anulacion = NULL
        WHERE folio = folio_prueba;

        RAISE EXCEPTION
            'Se permitió reabrir una gestión anulada.';

    EXCEPTION
        WHEN check_violation THEN
            NULL;
    END;

    -- Prueba 10: impedir eliminación física.

    BEGIN

        DELETE FROM public.gestion
        WHERE folio = folio_prueba;

        RAISE EXCEPTION
            'Se permitió eliminar físicamente una gestión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    RAISE NOTICE
        '10 de 10 pruebas SQL del Supervisor aprobadas';

END;
$$;

SELECT
    '10 de 10 pruebas SQL del Supervisor aprobadas'
    AS resultado;

-- Revertir todos los cambios temporales.

ROLLBACK;
