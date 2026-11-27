# Academia Comercial Sem Limite Telecom — autenticação e banco central

Esta atualização substitui o login demonstrativo por autenticação no servidor, contas individuais e armazenamento PostgreSQL de usuários e resultados das provas. O projeto é entregue como código-fonte para implantação no Windows. **Não está instalado nem publicado automaticamente.**

## Arquitetura

- `public/`: interface responsiva e conteúdo dos cinco módulos.
- `server.js`: API Express, sessões e autorização por função.
- `server/schema.sql`: tabelas de usuários e tentativas de provas.
- `server/scripts/create-admin.js`: criação inicial do administrador.
- PostgreSQL: senhas guardadas com bcrypt; sessões guardadas no PostgreSQL.

## Importante sobre GitHub Pages

GitHub Pages só hospeda arquivos estáticos e **não executa Node.js nem conecta esta aplicação ao PostgreSQL**. Para login real, cadastros e notas centralizados, envie o projeto ao GitHub como repositório privado e execute-o no servidor Windows (ou outro host que execute Node.js). Não publique a pasta `public` no Pages como se fosse a versão protegida.

## Requisitos

- Windows 10/11 64 bits ou Windows Server.
- Node.js 22 LTS recomendado.
- PostgreSQL 14 ou superior.
- HTTPS válido na frente da aplicação para produção.
- Porta 5432 do PostgreSQL acessível somente localmente; nunca publicar na internet.

## Instalação no Windows (resumo)

1. Crie um banco PostgreSQL chamado `academia_sem_limite` e um usuário dedicado `academia_app` com senha forte. Não reutilize a senha do usuário `postgres`.
2. Execute o conteúdo de `server/schema.sql` nesse banco usando pgAdmin ou `psql`.
3. Copie `.env.example` para `.env` e preencha `DATABASE_URL`, `SESSION_SECRET`, `ADMIN_NAME`, `ADMIN_EMAIL` e `ADMIN_PASSWORD`. A senha do administrador deve ter pelo menos 12 caracteres.
4. Abra PowerShell na pasta do projeto e execute:

```powershell
npm install
npm run create-admin
npm start
```

5. Teste localmente em `http://127.0.0.1:3000`. Para produção, configure um proxy HTTPS (IIS com ARR/URL Rewrite ou outro reverse proxy) e só então disponibilize o domínio. A aplicação escuta em `127.0.0.1:3000`; não abra a porta 3000 na internet.
6. Depois de criar o administrador, remova as variáveis `ADMIN_PASSWORD` e demais variáveis de bootstrap do `.env` ou mantenha apenas o mínimo necessário. Nunca envie `.env` ao GitHub.

## Primeiro acesso

Use o e-mail e senha definidos para o administrador. Dentro do painel, cadastre cada vendedor com nome, e-mail, telefone e senha inicial. Entregue a senha por canal seguro. Cada pessoa entra com seu próprio e-mail e senha.

## Atualizar no GitHub

1. Abra o repositório privado `treinamento-semlimite`.
2. Faça upload do conteúdo desta pasta, incluindo `public/`, `server/`, `server.js`, `package.json`, `.env.example`, `.gitignore` e `README.md`.
3. Não envie `.env`, `node_modules`, backups do banco ou senhas.
4. Confirme em `Commit changes`.
5. No servidor Windows, obtenha a versão atualizada do repositório (Git pull ou baixe o ZIP), faça backup antes de substituir os arquivos, execute `npm install` se `package.json` mudou e reinicie o processo Node.

## Segurança e limitações desta entrega

- Login com sessão HTTP-only, SameSite Lax, expiração de 8 horas e limitação de tentativas.
- Senhas armazenadas com bcrypt. A senha inicial é definida pelo administrador. Não há fluxo de recuperação de senha nesta versão.
- O administrador gerencia contas de vendedor e consulta notas. O vendedor consulta apenas seus próprios resultados.
- A pontuação e a correção das respostas são calculadas no servidor; o gabarito fica no backend, não no JavaScript público.
- Antes do uso real, faça backup, teste contas, revise HTTPS, firewall, política de privacidade e recuperação de senha.
- O projeto não altera serviços PostgreSQL já existentes nem configura IIS, DNS, NAT ou firewall automaticamente.
