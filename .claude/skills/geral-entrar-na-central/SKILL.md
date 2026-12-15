---
name: geral-entrar-na-central
description: Coloca uma pessoa convidada dentro da Central de Comando da equipe dela. Conecta o GitHub, com uma conta própria ou com a mesma conta da equipe, aceita o convite da organização e deixa a pasta de trabalho na Mesa. Normalmente é baixada pelo prompt de CONVIDAR.md, que já traz o nome da organização. Use também quando pedirem "fui convidado para a central", "entrei na equipe" ou "quero a central da equipe neste computador".
---

# Entrar na central da equipe

- Matriz: https://github.com/pedrommone/central-de-comando-scaffolding
- Outras skills da matriz, para baixar com `curl -fsSL`: `https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/<skill>/SKILL.md`

## A central já existe

A equipe já tem o repositório dela no GitHub, com os processos, o contexto e as entregas. A pessoa entra **nesse mesmo repositório**.

- Nunca crie repositório nem organização, não siga `geral-instalar` e não use a matriz como pasta de trabalho.
- Se o repositório não abrir ou responder que não existe, é falta de acesso, e não falta de central. Resolva com quem convidou (passo 3) e espere.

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

Antes do primeiro passo, explique em três frases: a central da equipe é uma pasta na Mesa, com uma cópia guardada no espaço da empresa na internet; ela pede o que precisa do jeito dela e o Claude faz; o que ela fizer fica guardado para a equipe toda, e o que a equipe já ensinou à central passa a valer para ela também. Leva uns 15 minutos.

## 1. Qual é a organização e qual é a conta?

O prompt do convite traz o nome da organização (`<org>`). Se não trouxer, pergunte quem convidou e peça o nome que aparece no e-mail do GitHub ("invited you to join the <org> organization").

O prompt também traz o endereço da central, `https://github.com/<org>/<repo>`. Se for um convite antigo, sem endereço, o `<repo>` é `central-de-comando`.

E diz qual conta do GitHub usar:

- **uma conta só dela**, ou nada escrito: siga todos os passos;
- **a mesma conta da equipe** (`<usuario>`): ela não cria conta nem recebe convite. Quem convidou libera este computador de longe.

Se ela disser que a equipe usa uma conta só, mas o prompt não trouxer qual, peça o nome da conta a quem convidou.

## 2. GitHub

Baixe a skill `geral-criar-github` da matriz.

- Conta só dela: siga inteira. Se ela ainda não tem conta, a conta precisa ser criada com o mesmo e-mail em que recebeu o convite.
- Mesma conta da equipe: vá direto ao passo 3 de lá, na parte "Com a conta da equipe".

## 3. Aceitar o convite

Com a mesma conta da equipe, não há convite: faça só o item 3.

1. Abra https://github.com/orgs/<org>/invitation para ela e guie: clicar em "Join <org>" (entrar no espaço da empresa). O botão "Join @<org>" do e-mail do GitHub leva ao mesmo lugar.
2. Se a página disser que não há convite, confira qual conta está conectada com `gh api user --jq .login`. Peça para quem convidou conferir o usuário ou e-mail usado no convite e espere o convite chegar antes de seguir.
3. Confira com `gh api repos/<org>/<repo> --jq .permissions.push`, que deve responder `true`. Se responder `false`, peça para quem convidou escrever na central dele "dá acesso de edição para <usuário>". Com a conta da equipe, se não responder `true`, confira com `gh api user --jq .login` se a conta ligada é mesmo a da equipe.

## 4. Pasta de trabalho na Mesa

1. Descubra o caminho da Mesa. No Mac é `~/Desktop`. No Windows, confira se é `%USERPROFILE%\Desktop` ou se está dentro do OneDrive.
2. Se já existir uma pasta `central-de-comando` na Mesa, veja de onde ela é com `git -C "<Mesa>/central-de-comando" remote get-url origin`. Se já for a `<org>/<repo>`, use essa mesma e só atualize. Se for outra, pergunte antes de mexer, com as opções "Guardar a antiga com outro nome" e "Não sei".
3. Rode `gh repo clone <org>/<repo> "<Mesa>/central-de-comando"`.
4. Confira que `git -C "<Mesa>/central-de-comando" pull` funciona e que `git -C "<Mesa>/central-de-comando" remote get-url origin` aponta para `<org>/<repo>`.

## 5. Primeira conversa

Guie a pessoa:

1. No app do Claude, na aba "Code", abrir uma conversa nova e escolher a pasta `central-de-comando` da Mesa.
2. Na lista de modelos, embaixo da caixa de texto, escolher "Sonnet". Explique: "Ele dá conta do trabalho e faz o seu plano render mais." Se um dia aparecer outro nome ali, é só escolher "Sonnet" de novo.
3. Se o Claude perguntar se ela confia na pasta, responder que sim.
4. Escrever "começar". A central se apresenta, conhece a pessoa e mostra os processos que a equipe já tem.

## No fim

Diga, em até três frases:

- Para pedir qualquer coisa, abra o Claude na pasta `central-de-comando` da Mesa e escreva do seu jeito.
- Se a central errar, corrija: ela anota e não repete.
- Para saber o que a equipe já decidiu sobre algo, é só perguntar.
