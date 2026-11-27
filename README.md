# Academia Comercial Sem Limite Telecom

Protótipo web responsivo da Academia Comercial Sem Limite Telecom, com interface adaptada para computador e celular.

## Conteúdo do repositório

- `index.html`: aplicação de demonstração.
- `manifest.webmanifest`: configuração para instalação como aplicativo web (PWA).
- `sw.js`: cache básico para permitir abertura da interface quando estiver offline após o primeiro acesso.
- `icon-192.png` e `icon-512.png`: ícones da aplicação.

## Publicar pelo GitHub

1. Crie um repositório **Private** chamado `academia-sem-limite` (recomendado enquanto o projeto estiver em desenvolvimento).
2. Extraia este pacote ZIP no computador.
3. Entre no repositório no GitHub e clique em **Add file → Upload files**.
4. Envie todos os arquivos e pastas desta pasta, mantendo `index.html` na raiz do repositório.
5. Clique em **Commit changes**.

Para publicar uma demonstração estática, pode-se habilitar GitHub Pages em **Settings → Pages**, escolhendo a branch principal e a pasta `/ (root)`. Isso torna o site público se o Pages estiver habilitado; não use essa opção para dados reais ou informações internas.

## Limitações importantes desta versão

Esta entrega é um **protótipo de front-end**. Os cadastros e resultados ficam no armazenamento local (`localStorage`) do navegador utilizado. Portanto:

- não há banco de dados central;
- os alunos cadastrados em um computador não aparecem automaticamente em outro;
- notas e tentativas não são sincronizadas entre dispositivos;
- a tela de administrador é demonstrativa e não substitui autenticação segura;
- não existe ainda recuperação de senha, controle de sessão ou API de backend.

**Não utilize esta versão para armazenar dados pessoais reais de vendedores/alunos nem para operar treinamento oficial em produção.** Antes disso, é necessário desenvolver backend, banco de dados, autenticação individual, autorização de administrador, validação no servidor, backups e política de privacidade.

## Desenvolvimento local

Como é uma aplicação estática, para uma visualização simples basta abrir `index.html` no navegador. Para testar PWA/service worker, sirva a pasta por HTTP local ou HTTPS; service workers não funcionam ao abrir o arquivo diretamente (`file://`).

Exemplo com Python instalado:

```powershell
py -m http.server 8080
```

Depois abra `http://localhost:8080`.

## Próxima etapa para produção

Implementar uma API de backend e banco de dados PostgreSQL para centralizar usuários, cursos, tentativas, notas e certificados. O banco não deve ser exposto diretamente à internet. Publicar a aplicação somente por HTTPS.
