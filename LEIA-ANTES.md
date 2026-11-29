ACADEMIA COMERCIAL SEM LIMITE — ATUALIZAÇÃO 2026.11.28-R6.4 — CORREÇÃO DA SESSÃO DE RECUPERAÇÃO

O QUE ESTA ATUALIZAÇÃO ADICIONA
- Marca Sem Limite Telecom no cabeçalho.
- Trilha “Especialista em Vendas de Link Dedicado” com 6 módulos.
- Correção da contagem: o sistema passa a exigir aprovação nos 6 módulos.
- Liberação do botão “Gerar certificado PDF” somente após nota mínima de 80% em cada módulo.
- Certificado individual com nome do colaborador, média final, data e código de emissão.
- Formulário para preencher e gerar a proposta comercial oficial em PDF/ impressão, com dados do cliente, velocidade, mensalidade, instalação, prazo, validade, data, observações e contatos comerciais.\n- Documento gerado em duas páginas, seguindo a estrutura do modelo fornecido: dados do cliente, resumo, características, condições, aprovação e assinaturas.\n- Fluxo visual da proposta comercial em cinco etapas: negociar, assinar proposta, viabilidade, contrato e instalar o link.\n- Sexto módulo de treinamento dedicado ao fluxo da proposta comercial.\n- Layout de impressão em A4 paisagem; na janela de impressão, escolha “Salvar como PDF”.
- Cache atualizado para R6.1.

IMPORTANTE — ORDEM DE ATUALIZAÇÃO
1. Faça backup do repositório GitHub antes de substituir arquivos.
2. No Supabase, abra SQL Editor do projeto da Academia.
3. Execute UMA vez o arquivo:
   supabase/migrations/20261128_add_sixth_module_certificate.sql
   Esta é uma migração, não é o schema inicial. Não execute schema.sql novamente.
4. No GitHub, envie para a raiz do repositório os arquivos desta pasta, substituindo:
   index.html, sw.js, manifest.webmanifest, icon-192.png e icon-512.png.
   Envie também logo-sem-limite.png.
5. Envie a pasta supabase/migrations (ou somente o arquivo SQL para manter documentado no repositório).
6. NÃO substitua nem apague config.js. Ele contém a URL e a chave pública já configuradas.
7. Aguarde o GitHub Pages publicar e atualize o site com Ctrl+F5.

CERTIFICADO
- O certificado é uma declaração de conclusão de treinamento interno da Sem Limite Telecom.
- A carga horária de 12 horas é a carga definida para esta trilha.
- O código exibido é um código de emissão identificador; esta versão ainda não possui página pública de consulta/validação.
- Para salvar o PDF, o navegador abre a impressão. Escolha “Salvar como PDF”.
- Não é certificado de curso reconhecido pelo MEC ou por órgão externo.

SEGURANÇA
- Nunca publique a chave service_role.
- Mantenha config.js com a chave pública anon/publishable.
- Não compartilhe senhas dos colaboradores.

NOTA: a proposta é gerada no navegador para impressão/salvar como PDF. Esta versão não armazena propostas no banco Supabase nem coleta assinatura eletrônica digital.

MÓDULO CRM DE LEADS — R6.1
- Cadastro de lead com contato, empresa, telefone, e-mail, localidade, interesse e observações.
- Quadro com quatro etapas: Leads, Qualificado, Finalizado e Instalado.
- Indicadores de quantidade por etapa.
- Alteração de etapa e exclusão de registros.
- Cada vendedor visualiza e gerencia os próprios leads; administrador ativo visualiza e gerencia todos.
- Dados persistidos no Supabase com RLS.

INSTALAÇÃO DO CRM
1. Faça backup do repositório.
2. No Supabase SQL Editor, execute UMA vez:
   supabase/migrations/20261128_crm_leads_r6.sql
3. Publique os arquivos da pasta R6.1 na raiz do GitHub, substituindo os arquivos correspondentes.
4. Preserve config.js e não execute novamente schema.sql nem migrações antigas.
5. Após a publicação, entre na Academia e teste o cadastro de um lead.

Atenção: o CRM registra e acompanha leads; não envia mensagens WhatsApp automaticamente nesta versão.

CORREÇÃO R6.1
- Corrigida a posição do painel CRM: agora existe no HTML e fica disponível após o login para vendedores e administradores.
- Corrigido o fechamento de scripts dentro dos documentos de impressão (proposta e certificado), evitando que o navegador interrompa o JavaScript principal.
- Corrigido o indicador duplicado da etapa 3 no fluxo comercial.
- Cache do service worker atualizado.


CORREÇÃO R6.2 — RECUPERAÇÃO DE SENHA
- Corrige o retorno do link de recuperação do Supabase.
- Quando o Supabase envia o evento PASSWORD_RECOVERY, a Academia mostra um formulário específico para nova senha e confirmação.
- A nova senha é salva por supabase.auth.updateUser({ password }).
- Após salvar, a sessão é encerrada e o usuário retorna à tela de login para entrar com a nova senha.
- Requisito: o link de recuperação precisa ser novo e válido. Links antigos ou já utilizados podem expirar.

PUBLICAÇÃO R6.2
1. Faça backup do repositório atual.
2. Publique os arquivos desta atualização no GitHub Pages, preservando o config.js existente.
3. No Supabase Authentication > URL Configuration, mantenha Site URL apontando para a URL publicada da Academia e Redirect URLs autorizando a URL do GitHub Pages.
4. Solicite um NOVO e-mail de recuperação depois da publicação. Não reutilize o link antigo.
5. Abra o link no mesmo navegador em que a Academia está publicada. Deve aparecer a tela “Crie sua nova senha”.
6. Se o link abrir a tela de login comum, envie a URL que aparece na barra do navegador (apague qualquer token longo antes de compartilhar) e uma captura da tela. Nunca compartilhe access_token, refresh_token ou senha.


CORREÇÃO R6.3 — EXIBIÇÃO DA TELA DE NOVA SENHA
- Reforça a detecção do retorno do link de recuperação pelo fragmento type=recovery ou pelo parâmetro code.
- Mostra a tela de nova senha quando o retorno é reconhecido; se a sessão não for validada, apresenta uma mensagem explicando que é necessário solicitar um novo link.
- Atualiza a identificação do site e o cache do service worker.

PUBLICAÇÃO R6.3
1. Faça backup do repositório.
2. Publique/substitua os arquivos desta pasta na raiz do repositório GitHub Pages.
3. Preserve o arquivo config.js existente — não substitua nem apague.
4. Aguarde a publicação e abra o site com Ctrl+F5.
5. Solicite um NOVO e-mail de recuperação e abra o link completo no mesmo navegador.
6. Se aparecer mensagem de sessão não validada, envie captura da tela e a URL sem tokens; nunca compartilhe access_token, refresh_token ou senha.


CORREÇÃO R6.4 — RECUPERAÇÃO DE SENHA
- Corrige o tratamento dos tokens access_token/refresh_token recebidos no fragmento do link de recuperação.
- Suporta também o fluxo PKCE com parâmetro code, trocando-o por sessão antes de permitir a atualização da senha.
- Mantém a sessão persistente e atualiza o cache do service worker.
- Não exige SQL nem alteração no banco.

INSTALAÇÃO DESTA CORREÇÃO
1. Faça backup do repositório.
2. Extraia este ZIP e abra a pasta Academia_Sem_Limite_Atualizacao_2026_R3.
3. Envie para a raiz do repositório GitHub os arquivos index.html e sw.js, substituindo os atuais.
4. NÃO substitua nem apague config.js.
5. Aguarde o GitHub Pages publicar; depois abra o site e pressione Ctrl+Shift+R.
6. Solicite um novo e-mail de recuperação e abra o link no mesmo navegador.
7. A tela deve permitir salvar a nova senha. Se o link tiver expirado, solicite outro.
