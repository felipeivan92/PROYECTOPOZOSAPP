SELECT
    (
        SELECT COUNT(*)
        FROM public.perfil
    ) AS total_perfiles,

    (
        SELECT COUNT(*)
        FROM public.evento
    ) AS total_eventos,

    (
        SELECT COUNT(*)
        FROM public.gestion
    ) AS total_gestiones,

    (
        SELECT rol
        FROM public.perfil
        WHERE id_usuario =
            'd19f546b-2cae-4030-8f31-b008f3d027d6'
    ) AS rol_analista,

    (
        SELECT rol
        FROM public.perfil
        WHERE id_usuario =
            'd471dc97-3602-4f52-b22c-5b9c333d118b'
    ) AS rol_supervisor,

    (
        SELECT COUNT(*)
        FROM public.perfil
        WHERE activo = TRUE
    ) AS perfiles_activos,

    (
        SELECT COUNT(*)
        FROM pg_policies
        WHERE schemaname = 'public'
        AND tablename IN (
            'perfil', 'evento', 'gestion'
        )
    ) AS politicas_rls;
