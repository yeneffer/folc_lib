-- ============================================================================
-- FolcLib — Migration 0003: seed inicial
-- Categorias (RF08) e FAQ (NF02) sao inseridos em qualquer ambiente.
-- Usuarios de teste e conteudo de exemplo sao seed de desenvolvimento: como
-- profiles.id referencia auth.users, criamos as linhas correspondentes em
-- auth.users com os mesmos UUIDs fixos antes de inserir os profiles — o
-- mesmo que aconteceria via Auth/signup em producao. Esta migration nao deve
-- ser aplicada a um projeto Supabase de producao real.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Categorias (RF08)
-- ----------------------------------------------------------------------------
insert into public.categories (nome, slug, tipo) values
  ('Costumes',     'costumes',     'tema'),
  ('Folclore',     'folclore',     'tema'),
  ('Gastronomica', 'gastronomica', 'tema'),
  ('Lendas',       'lendas',       'formato'),
  ('Musica',       'musica',       'formato'),
  ('Receitas',     'receitas',     'formato')
on conflict (slug) do nothing;

-- ----------------------------------------------------------------------------
-- FAQ (NF02)
-- ----------------------------------------------------------------------------
insert into public.faq (pergunta, resposta, ordem) values
  ('O que e a plataforma FolcLib?',
   'E uma plataforma educacional colaborativa sobre cultura e folclore brasileiro, com acervo multimidia para alunos, professores e a comunidade.', 1),
  ('Preciso criar conta para acessar o acervo?',
   'Nao. Visitantes podem explorar o acervo publico. O cadastro libera recursos personalizados como trilhas, recomendacoes e turmas.', 2),
  ('Como contribuo com um conteudo?',
   'Acesse o menu "Colaborar", preencha o formulario e anexe os arquivos. O conteudo passa por curadoria antes de ser publicado.', 3),
  ('Como funciona a curadoria?',
   'Avaliadores verificam veracidade, representatividade e adequacao cultural de cada conteudo antes da publicacao.', 4),
  ('Encontrei um erro. Como reporto?',
   'Use a opcao "Relatar erro" disponivel no site, descrevendo o problema. A equipe sera notificada.', 5)
on conflict (pergunta) do nothing;

-- ----------------------------------------------------------------------------
-- Usuarios de teste + conteudo de exemplo (seed de desenvolvimento)
-- ----------------------------------------------------------------------------

-- auth.users correspondente a cada profile (UUIDs fixos para reprodutibilidade).
-- Senha de todos os usuarios de teste: "12345678".
-- confirmation_token/recovery_token/email_change_token precisam ser string
-- vazia (nao NULL): o GoTrue sempre espera string ao ler essas colunas, e
-- elas nao tem default nesta versao do schema auth (rodando antes das
-- migrations internas do GoTrue, que so ocorrem quando o container gotrue
-- sobe pela primeira vez).
insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password,
  confirmed_at, confirmation_token, recovery_token, email_change_token,
  created_at, updated_at
) values
  ('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111111', 'authenticated', 'authenticated', 'aluno@folclib.test',       extensions.crypt('12345678', extensions.gen_salt('bf')), now(), '', '', '', now(), now()),
  ('00000000-0000-0000-0000-000000000000', '22222222-2222-2222-2222-222222222222', 'authenticated', 'authenticated', 'professor@folclib.test',   extensions.crypt('12345678', extensions.gen_salt('bf')), now(), '', '', '', now(), now()),
  ('00000000-0000-0000-0000-000000000000', '33333333-3333-3333-3333-333333333333', 'authenticated', 'authenticated', 'avaliador@folclib.test',   extensions.crypt('12345678', extensions.gen_salt('bf')), now(), '', '', '', now(), now()),
  ('00000000-0000-0000-0000-000000000000', '44444444-4444-4444-4444-444444444444', 'authenticated', 'authenticated', 'colaborador@folclib.test', extensions.crypt('12345678', extensions.gen_salt('bf')), now(), '', '', '', now(), now())
on conflict (id) do nothing;

do $$
begin
  -- Um usuario por perfil (UUIDs fixos para reprodutibilidade)
  insert into public.profiles (id, nome, email, role) values
    ('11111111-1111-1111-1111-111111111111', 'Aluno Teste',       'aluno@folclib.test',       'aluno'),
    ('22222222-2222-2222-2222-222222222222', 'Professor Teste',   'professor@folclib.test',   'professor'),
    ('33333333-3333-3333-3333-333333333333', 'Avaliador Teste',   'avaliador@folclib.test',   'avaliador'),
    ('44444444-4444-4444-4444-444444444444', 'Colaborador Teste', 'colaborador@folclib.test', 'colaborador')
  on conflict (id) do nothing;

  -- Conteudo de exemplo (aprovado) ligado a categorias
  insert into public.contents (id, titulo, descricao, tipo, status, autor_id, origem_cultural, estado, pedagogico, published_at)
  values
    ('aaaaaaaa-0000-0000-0000-000000000001', 'Lenda do Saci-Perere',
     'Conheca a lenda do Saci, figura marcante do folclore brasileiro.',
     'lenda', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Sudeste', 'SP', true, now()),
    ('aaaaaaaa-0000-0000-0000-000000000002', 'Receita de Acaraje',
     'Quitute baiano de origem afro-brasileira.',
     'receita', 'aprovado', '44444444-4444-4444-4444-444444444444', 'Nordeste', 'BA', false, now())
  on conflict (id) do nothing;

  insert into public.content_categories (content_id, category_id)
  select c.id, cat.id
  from public.contents c
  join public.categories cat on (
    (c.tipo = 'lenda'   and cat.slug = 'folclore') or
    (c.tipo = 'receita' and cat.slug = 'gastronomica')
  )
  where c.id in (
    'aaaaaaaa-0000-0000-0000-000000000001',
    'aaaaaaaa-0000-0000-0000-000000000002'
  )
  on conflict do nothing;

  raise notice 'Seed local aplicado: 4 usuarios de teste e 2 conteudos de exemplo.';
end $$;
