-- ============================================================================
-- FolcLib — Migration 0004: senhas para os roles usados pelo
-- PostgREST/GoTrue/Storage locais (docker-compose). O container
-- supabase/postgres cria os roles "authenticator", "supabase_auth_admin" e
-- "supabase_storage_admin" sem senha; conexoes via rede (nao-socket local)
-- exigem senha (scram-sha-256), entao esses servicos do compose nao
-- conseguem autenticar sem isso.
-- Nao aplicar a um projeto Supabase de producao real (la esses roles ja sao
-- gerenciados pela propria plataforma).
-- ============================================================================

alter role authenticator with password 'postgres';
alter role supabase_auth_admin with password 'postgres';
alter role supabase_storage_admin with password 'postgres';
