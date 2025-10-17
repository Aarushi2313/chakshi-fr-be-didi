import { createClient, SupabaseClient } from '@supabase/supabase-js';

// ========================================
// BACKEND SUPABASE CLIENT (NODE.JS ONLY)
// ========================================
// This file is for BACKEND use only - uses Node.js process.env
// For FRONTEND, use separate config in frontend/src/lib/supabaseClient.js

const supabaseUrl = process.env.SUPABASE_URL || '';
const supabaseAnonKey = process.env.SUPABASE_ANON_KEY || '';
const supabaseServiceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY || '';

// Public client (uses anon key - limited access)
export const supabaseClient: SupabaseClient | null =
  supabaseUrl && supabaseAnonKey
    ? createClient(supabaseUrl, supabaseAnonKey)
    : null;

// Admin client (uses service role key - full database access)
export const supabaseAdmin: SupabaseClient | null =
  supabaseUrl && supabaseServiceRoleKey
    ? createClient(supabaseUrl, supabaseServiceRoleKey, {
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