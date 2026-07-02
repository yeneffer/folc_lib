-- ============================================================================
-- FolcLib — Migration 0006: buckets de Storage e politicas de acesso
-- publico (leitura/escrita) para upload de arquivos direto do navegador
-- (contribuicoes e miniaturas do acervo). O app nao propaga a sessao do
-- GoTrue para o cliente supabase-js do navegador, entao esses uploads
-- sempre acontecem como role "anon" — por isso as politicas liberam bucket
-- por bucket em vez de exigir autenticacao.
-- ============================================================================

insert into storage.buckets (id, name, public)
values
  ('contents', 'contents', true),
  ('contributions', 'contributions', true)
on conflict (id) do nothing;

create policy "Leitura publica buckets do app"
  on storage.objects for select
  using (bucket_id in ('contents', 'contributions'));

create policy "Upload publico buckets do app"
  on storage.objects for insert
  with check (bucket_id in ('contents', 'contributions'));
