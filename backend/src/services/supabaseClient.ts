import { createClient, SupabaseClient } from '@supabase/supabase-js';

// ========================================
// FRONTEND (VITE) CLIENT
// ========================================
const supabaseUrlFrontend = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const supabaseClient: SupabaseClient | null =
  supabaseUrlFrontend && supabaseAnonKey
    ? createClient(supabaseUrlFrontend, supabaseAnonKey)
    : null;

// ========================================
// BACKEND (NODE) ADMIN CLIENT
// ========================================
const supabaseUrlBackend = process.env.SUPABASE_URL;
const supabaseServiceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

export const supabaseAdmin: SupabaseClient | null =
  supabaseUrlBackend && supabaseServiceRoleKey
    ? createClient(supabaseUrlBackend, supabaseServiceRoleKey, {
        auth: {
          autoRefreshToken: false,
          persistSession: false,
        },
      })
    : null;

// ========================================
// HELPER: VERIFY SUPABASE JWT (Server-side)
// ========================================
export const verifySupabaseJWT = async (token: string) => {
  if (!supabaseAdmin) {
    throw new Error('Supabase admin client not configured');
  }

  try {
    const { data: user, error } = await supabaseAdmin.auth.getUser(token);
    if (error || !user.user) {
      throw new Error('Invalid token');
    }
    return user.user;
  } catch (err) {
    throw new Error('Token verification failed');
  }
};
