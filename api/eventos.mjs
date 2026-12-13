import { crearApiEventos } from '../src/eventos-rest.mjs';
import { identificar } from '../src/autorizacion.mjs';
import { solicitarSupabase } from '../src/supabase.mjs';

// Protección de sesión y rol idéntica a la del módulo de gestión.
// Las políticas RLS de Supabase continúan controlando la lectura de eventos.
export default {
  fetch: crearApiEventos({ solicitar: solicitarSupabase, identificar })
};
