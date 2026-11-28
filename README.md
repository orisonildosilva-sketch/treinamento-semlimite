# Academia Comercial Sem Limite Telecom — GitHub Pages + Supabase

Esta versão foi preparada para hospedagem estática no GitHub Pages, com autenticação e dados centralizados no Supabase. Não usa Render, VPS, Node no Windows ou PostgreSQL local.

## Conteúdo
- `index.html`: interface da Academia (cinco módulos, provas, área do aluno e painel administrativo).
- `config.js`: URL do projeto e chave `anon/public` do Supabase. A chave anon é pública por definição; a segurança depende das políticas RLS deste pacote.
- `supabase/schema.sql`: tabelas, RLS, gabaritos privados e função de correção da prova.
- `supabase/functions/admin-create-user/index.ts`: função para o administrador cadastrar vendedores sem expor a chave service-role no navegador.
- `docs/CONFIGURACAO_PASSO_A_PASSO.md`: instruções de publicação.

## Importante
1. O GitHub Pages hospeda somente o front-end estático. O Supabase fornece autenticação, banco e função segura para criação de vendedores.
2. Nunca coloque a chave `service_role` em `config.js`, no HTML ou no GitHub. Ela deve ficar somente nos secrets da Edge Function no Supabase.
3. O projeto ainda precisa ser configurado no seu painel Supabase e publicado no GitHub Pages. O ZIP não publica automaticamente o site nem cria contas.
4. A URL do site será `https://orisonildosilva-sketch.github.io/treinamento-semlimite/` depois de ativar Pages na branch `main`, pasta `/ (root)`.

## Segurança
- Auth do Supabase para login individual.
- RLS para limitar perfis e resultados.
- Gabaritos mantidos no schema privado `private`.
- A função `grade_quiz` calcula nota no banco; o navegador não recebe o gabarito.
- A função `admin-create-user` valida o perfil de administrador antes de criar uma conta.
- Use somente a chave anon/public no arquivo `config.js`.
