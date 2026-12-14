---
name: geral-criar-github
description: Ensina uma pessoa leiga, passo a passo e em português simples, a criar a conta gratuita no GitHub, ligar a verificação em duas etapas e conectar o GitHub a este computador. É usada pelas skills geral-instalar e geral-entrar-na-central. Use também quando a pessoa disser "não tenho GitHub", "esqueci como entro no GitHub", "o GitHub pediu verificação em duas etapas" ou "troquei de computador".
---

# Criar e conectar o GitHub

O GitHub é onde a central fica guardada na internet, com o histórico de tudo. Cada pessoa precisa de uma conta própria e gratuita.

## Como falar com a pessoa

- Um passo por vez. Diga onde clicar e o que escrever, e espere ela responder "feito".
- As telas do GitHub estão em inglês: diga o texto do botão em inglês e o que ele significa.
- Se ela travar, peça um print da tela.
- Senhas e códigos ela digita só no site. Nunca peça para colar aqui.
- Os comandos você roda. Nunca peça para ela digitar comandos.

## 1. Já tem conta?

Pergunte. Se ela tem conta e sabe entrar, vá para o passo 3. Se tem conta mas esqueceu a senha, guie a recuperação em https://github.com/password_reset.

## 2. Criar a conta

1. Abrir https://github.com/signup.
2. "Enter your email" (seu e-mail): o e-mail de trabalho dela. Se ela recebeu convite para uma central, precisa ser o mesmo e-mail do convite.
3. "Create a password" (crie uma senha): uma senha forte e só dela. Sugira guardar no gerenciador de senhas do navegador ou do celular.
4. "Enter a username" (nome de usuário): o nome público, que a equipe vai ver. Sugira duas ou três opções simples a partir do nome dela, sem acentos, como `ana-souza` ou `anasouza-design`.
5. "Email preferences" (receber e-mails de novidades): pode deixar desmarcado.
6. Resolver o desafio de verificação ("Verify") e clicar em "Create account".
7. Digitar o código que chegou no e-mail. Se não chegou, olhar o spam ou a aba Promoções.
8. Se aparecerem perguntas de boas-vindas, pode pular ("Skip personalization"). Se pedir para escolher um plano, escolher o gratuito ("Free").

Pergunte o nome de usuário que ela escolheu e use nos próximos passos.

## 3. Verificação em duas etapas

O GitHub exige uma segunda confirmação além da senha. Configure agora para ela não ficar bloqueada depois.

1. Abrir https://github.com/settings/security e clicar em "Enable two-factor authentication" (ligar a verificação em duas etapas). Se já estiver ligada, vá para o passo 4.
2. Recomende o jeito mais simples para ela:
   - o app GitHub Mobile no celular (App Store ou Google Play), entrando com a conta; ou
   - um app autenticador que ela já use (Google Authenticator, Microsoft Authenticator, 1Password), lendo o QR code da tela.
3. Ela digita o código de 6 números que aparece no app.
4. "Recovery codes" (códigos de recuperação): são a chave de emergência se ela perder o celular. Peça para clicar em "Download" e guardar o arquivo num lugar seguro, como o gerenciador de senhas. Nunca dentro da pasta da central.

## 4. Conectar este computador

Esta parte é sua. Ela só confirma no site.

1. Veja se o Git e o GitHub CLI estão instalados: `git --version` e `gh --version`. Instale o que faltar, do jeito oficial do sistema:
   - Mac com Homebrew: `brew install git gh`.
   - Mac sem Homebrew: `xcode-select --install` instala o Git (abre uma janela, e ela clica em "Instalar"). O GitHub CLI vem do instalador oficial em https://cli.github.com.
   - Windows: `winget install --id Git.Git -e` e `winget install --id GitHub.cli -e`. Se o comando não for encontrado logo depois, peça para ela abrir uma sessão nova.
   - Se o computador pedir a senha dele, avise que é ela quem digita.
2. Rode `gh auth login --hostname github.com --git-protocol https --web --clipboard`. Ele espera a autorização, então rode em segundo plano se precisar. Mostre o código de 8 letras e guie: abrir https://github.com/login/device, colar o código, clicar em "Continue" e depois em "Authorize github".
3. Rode `gh auth setup-git`.
4. Configure o nome e o e-mail privado no Git:
   - `git config --global user.name "<nome dela>"`
   - `git config --global user.email "<id>+<usuario>@users.noreply.github.com"`, com o `<id>` de `gh api user --jq .id`.
5. Confira com `gh auth status` e diga: "Seu GitHub está pronto e ligado a este computador."
