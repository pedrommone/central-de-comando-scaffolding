---
name: geral-instalar
description: Instala uma Central de Comando nova para uma pessoa ou empresa. Prepara o computador, cria e conecta o GitHub, cria a organização, faz um fork privado da matriz do Pedro e deixa a pasta de trabalho na Mesa. Normalmente é baixada pelo prompt de INSTALAR.md, antes de a central existir no computador. Use também quando pedirem "monta uma central para outra empresa" ou "instala a central neste computador".
---

# Instalar a Central de Comando

- Matriz: https://github.com/pedrommone/central-de-comando-scaffolding
- Outras skills da matriz, para baixar com `curl -fsSL`: `https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/<skill>/SKILL.md`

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

Antes do primeiro passo, explique em três frases: a central é uma pasta na Mesa, com uma cópia guardada num lugar privado na internet; ela pede o que precisa do jeito dela, e o Claude faz, aprende com as correções e guarda tudo para a equipe; a instalação leva uns 20 minutos, e ela só vai criar uma conta e clicar em alguns botões.

## 1. Central nova ou da equipe?

Pergunte "Alguém da sua equipe já usa a Central de Comando?", com as opções "Não, a minha é a primeira", "Sim, recebi um convite" e "Não sei". Se ela não souber, peça para perguntar a quem mandou a mensagem. Se a resposta for sim, pare aqui e siga a skill `geral-entrar-na-central`, baixada da matriz.

## 2. GitHub

Baixe a skill `geral-criar-github` da matriz e siga inteira: conta criada e computador conectado.

## 3. Organização

A organização é o espaço da empresa no GitHub. A central fica nela, e não na conta pessoal, para a equipe poder entrar depois. Diga à pessoa: "Agora vamos criar o espaço da sua empresa. É nele que a equipe vai entrar depois."

1. Pergunte o nome da empresa ou do trabalho. Depois, ofereça duas ou três opções de nome curto para clicar, sem acentos e com hífens, como `estudio-souza`.
2. Abra https://github.com/organizations/plan para ela e guie: escolher o plano gratuito ("Free").
3. "Organization name" (nome da organização): o nome combinado. Se disser que já existe, sugira outro.
4. "Contact email" (e-mail de contato): o e-mail dela.
5. "This organization belongs to" (este espaço pertence a): pergunte antes "Você tem empresa aberta?" e diga qual marcar. Com empresa, "A business or institution" e o nome dela. Sem empresa, "My personal account".
6. Resolver a verificação, aceitar os termos e clicar em "Next". Na tela de convidar pessoas, clicar em "Skip this step" ou "Complete setup": a equipe entra depois, pela própria central.
7. Confira com `gh api user/memberships/orgs/<org> --jq .role`, que deve responder `admin`. Se der erro de permissão, rode `gh auth refresh -h github.com -s read:org`, guie a autorização no site e repita.

## 4. Fork privado da matriz na Mesa

A central é um fork privado da matriz: tem o mesmo histórico, recebe as novidades do Pedro por merge e guarda os dados da empresa só na organização dela. Não use o botão "Fork" do GitHub, porque o fork de um repositório público é sempre público. Também não use "Use this template", porque a cópia perde o histórico.

1. Descubra o caminho da Mesa. No Mac é `~/Desktop`. No Windows, confira se é `%USERPROFILE%\Desktop` ou se está dentro do OneDrive.
2. Se já existir uma pasta `central-de-comando` na Mesa, pergunte antes de mexer, com as opções "Usar a que já existe", "Guardar a antiga com outro nome" e "Não sei".
3. Crie o repositório vazio e privado na organização: `gh repo create <org>/central-de-comando --private`.
4. Traga a matriz com o histórico: `git clone https://github.com/pedrommone/central-de-comando-scaffolding.git "<Mesa>/central-de-comando"`.
5. Dentro da pasta, ligue a matriz como origem das atualizações e a organização como destino:
   - `git remote rename origin matriz`
   - `git remote add origin https://github.com/<org>/central-de-comando.git`
   - `git log -1 --format='commit: %H%ndata: %cs%nnovidade: %s' > .claude/versao-da-matriz`, que anota de qual versão da matriz ela partiu
   - `git add .claude/versao-da-matriz` e `git commit -m "geral: central criada a partir da matriz"`
   - `git push -u origin main`
6. Diga: "A sua central está pronta. Ela é privada: só você e quem você convidar conseguem ver."

## 5. Conferência

- `git -C "<Mesa>/central-de-comando" pull` funciona.
- `git -C "<Mesa>/central-de-comando" remote -v` mostra `origin` na organização e `matriz` no repositório do Pedro.
- `gh api repos/<org>/central-de-comando --jq '.private,.permissions.admin'` responde `true` e `true`.

## 6. Primeira conversa

Guie a pessoa:

1. No app do Claude, na aba "Code", abrir uma conversa nova e escolher a pasta `central-de-comando` da Mesa.
2. Na lista de modelos, embaixo da caixa de texto, escolher "Sonnet". Explique: "Ele dá conta do trabalho e faz o seu plano render mais." Se um dia aparecer outro nome ali, é só escolher "Sonnet" de novo.
3. Se o Claude perguntar se ela confia na pasta, responder que sim.
4. Escrever "começar".

## No fim

Diga, em até quatro frases:

- Para pedir qualquer coisa, abra o Claude na pasta `central-de-comando` da Mesa e escreva do seu jeito.
- Se a central errar, corrija: ela anota e não repete.
- Para trazer alguém da equipe, escreva na central "convida a <nome>".
- As melhorias do Pedro chegam sozinhas quando você abre a central. Não precisa fazer nada.
