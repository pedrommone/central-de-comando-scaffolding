---
name: geral-criar-github
description: Ajuda uma pessoa leiga, um passo por vez e sem termos técnicos, a criar a conta gratuita no GitHub e a ligar o GitHub a este computador. É usada pelas skills geral-instalar e geral-entrar-na-central. Use também quando a pessoa disser "não tenho GitHub", "esqueci como entro no GitHub" ou "troquei de computador".
---

# Criar e conectar o GitHub

O GitHub é onde a central fica guardada na internet, com o histórico de tudo. O normal é cada pessoa ter uma conta própria e gratuita. Se a equipe usa uma conta só, ninguém cria conta: vá direto ao passo 3, na parte "Com a conta da equipe". Nos outros casos, diga a ela: "O GitHub é o site onde a central fica guardada. Você cria a conta uma vez e quase não volta lá: quem usa no dia a dia sou eu."

## Como falar com a pessoa

- Ela nunca usou GitHub nem terminal. Fale como quem explica para alguém que só usa WhatsApp e e-mail: frases curtas, palavras do dia a dia, uma ideia por frase.
- Um passo por mensagem: onde clicar, o que vai aparecer e para que serve, em meia frase.
- Use sempre a ferramenta de perguntas (`AskUserQuestion`) para perguntar e para confirmar. No fim de cada passo, ofereça "Feito", "Não achei" e "Apareceu outra coisa". Texto solto só para o que ela precisa escrever, como nome e e-mail.
- Abra cada site no navegador dela (`open` no Mac, `Start-Process` ou `start` no Windows), em vez de mandar o endereço para ela digitar.
- Os comandos você roda, sem mostrar nem explicar. Diga só o que está fazendo: "Estou preparando o seu computador, leva uns dois minutos."
- As telas do GitHub estão em inglês: diga o texto do botão em inglês e o que ele significa.
- Se ela travar, peça um print da tela.
- Nunca peça para colar aqui senhas, códigos de verificação ou dados de cartão.
- Não use as palavras repositório, fork, clone, commit, push, token ou terminal. Se precisar falar destas coisas, diga assim:
  - GitHub: "o site onde a central fica guardada, como um cofre na internet que lembra de todas as versões";
  - organização: "o espaço da empresa dentro desse site";
  - Git e GitHub CLI: "dois programas gratuitos que ligam este computador ao GitHub";
  - matriz: "o modelo do Pedro".
- Não ensine, não sugira e não puxe o assunto da verificação em duas etapas. Se o próprio GitHub exigir na tela, diga só: "É uma proteção do site. Siga o que a tela pede e me avise quando passar." Depois, continue de onde parou.

## 1. Já tem conta?

Pergunte "Você já tem conta no GitHub?", com as opções "Não tenho", "Tenho e sei entrar", "Tenho, mas esqueci a senha" e "Não sei".

- Não tem: passo 2.
- Tem e sabe entrar: passo 3.
- Esqueceu a senha: abra https://github.com/password_reset para ela e guie a recuperação.
- Não sabe: abra https://github.com/password_reset para ela, com o e-mail de trabalho. Se o site não achar a conta, siga para o passo 2.

## 2. Criar a conta

1. Abra https://github.com/signup para ela.
2. "Enter your email" (seu e-mail): o e-mail de trabalho dela. Se ela recebeu convite para uma central, precisa ser o mesmo e-mail do convite.
3. "Create a password" (crie uma senha): uma senha forte e só dela. Sugira guardar no gerenciador de senhas do navegador ou do celular.
4. "Enter a username" (nome de usuário): o nome público, que a equipe vai ver. Ofereça duas ou três opções para clicar, feitas a partir do nome dela e sem acentos, como `ana-souza` ou `anasouza-design`.
5. "Email preferences" (receber e-mails de novidades): pode deixar desmarcado.
6. Resolver o desafio de verificação ("Verify") e clicar em "Create account".
7. Digitar o código que chegou no e-mail. Se não chegou, olhar o spam ou a aba Promoções.
8. Se aparecerem perguntas de boas-vindas, pode pular ("Skip personalization"). Se pedir para escolher um plano, escolher o gratuito ("Free").

Confirme qual nome de usuário ficou, com as opções que você sugeriu, e use nos próximos passos.

## 3. Conectar este computador

Esta parte é sua. Ela só confirma no site. Diga: "Agora eu ligo este computador à sua conta. Vai abrir uma página pedindo um código, e eu te passo ele aqui."

1. Veja se o Git e o GitHub CLI estão instalados: `git --version` e `gh --version`. Instale o que faltar, do jeito oficial do sistema:
   - Mac com Homebrew: `brew install git gh`.
   - Mac sem Homebrew: `xcode-select --install` instala o Git (abre uma janela, e ela clica em "Instalar"). O GitHub CLI vem do instalador oficial em https://cli.github.com.
   - Windows: `winget install --id Git.Git -e` e `winget install --id GitHub.cli -e`. Se o comando não for encontrado logo depois, peça para ela abrir uma sessão nova.
   - Se o computador pedir a senha dele, avise que é ela quem digita.
2. Rode `gh auth login --hostname github.com --git-protocol https --web --clipboard`. Ele espera a autorização, então rode em segundo plano se precisar. Mostre o código de 8 letras, abra https://github.com/login/device para ela e guie: colar o código, clicar em "Continue" e depois em "Authorize github".
3. Rode `gh auth setup-git`.
4. Configure o nome e o e-mail privado no Git:
   - `git config --global user.name "<nome dela>"`
   - `git config --global user.email "<id>+<usuario>@users.noreply.github.com"`, com o `<id>` de `gh api user --jq .id`.
5. Confira com `gh auth status` e diga: "Pronto, este computador já está ligado à sua conta."

### Com a conta da equipe

Siga os mesmos cinco itens, com estas diferenças:

- **Antes do item 2**, pergunte "Você consegue falar com <quem convidou> agora? Leva dois minutos.", com as opções "Sim" e "Agora não". Se não der, pare e diga: "Sem problema. Quando puderem, volte nesta conversa e escreva 'pode continuar'."
- **No item 2**, não abra o site neste computador. Mostre a mensagem pronta para ela mandar a <quem convidou>: "Meu código para entrar na central é <código>. Escreva na sua central: libera o computador de <nome>. Ele vale por 15 minutos." Espere a liberação. Se o código vencer ou ela pedir outro, rode o comando de novo.
- **Nunca** peça a senha da conta, nem por mensagem. Quem confirma é quem já usa a conta.
- **No item 4**, o `user.name` é o nome **dela**, e nunca o da conta. É por ele que a central sabe quem está falando e quem fez cada coisa.
- **No item 5**, confira com `gh api user --jq .login` se a conta ligada é a da equipe. Se aparecer outra, rode `gh auth switch --hostname github.com --user <usuario>`. Diga: "Pronto, este computador já está ligado à conta da equipe."
