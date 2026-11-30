BEGIN;

SET LOCAL ROLE anon;

SET LOCAL "request.jwt.claim.sub" = '';

SET LOCAL "request.jwt.claims" =
    '{"role":"anon"}';

DO $$
BEGIN

    -- Prueba 1: comprobar ausencia de autenticación.

    IF current_user <> 'anon'
       OR auth.uid() IS NOT NULL
    THEN
        RAISE EXCEPTION
            'La identidad anónima es incorrecta.';
    END IF;

    -- Prueba 2: impedir consultar perfiles.

    BEGIN

        PERFORM 1 FROM public.perfil;

        RAISE EXCEPTION
            'Se permitió consultar perfiles sin sesión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 3: impedir consultar eventos.

    BEGIN

        PERFORM 1 FROM public.evento;

        RAISE EXCEPTION
            'Se permitió consultar eventos sin sesión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 4: impedir consultar gestiones.

    BEGIN

        PERFORM 1 FROM public.gestion;

        RAISE EXCEPTION
            'Se permitió consultar gestiones sin sesión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 5: impedir consultar el resumen.

    BEGIN

        PERFORM 1 FROM public.resumen_gestiones();

        RAISE EXCEPTION
            'Se permitió consultar el resumen sin sesión.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    PERFORM set_config(
        'aquatrace.resultado_prueba',
        '5 de 5 pruebas de acceso anónimo aprobadas',
        true
    );

END;
$$;

SELECT current_setting(
    'aquatrace.resultado_prueba'
) AS resultado;

ROLLBACK;
