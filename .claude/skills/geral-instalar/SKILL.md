---
name: geral-instalar
description: Instala uma Central de Comando nova para uma pessoa ou empresa. Prepara o computador, cria e conecta o GitHub, cria a organização, faz um fork privado da matriz do Pedro e deixa a pasta de trabalho na Mesa. Normalmente é baixada pelo prompt de INSTALAR.md, antes de a central existir no computador. Use também quando pedirem "monta uma central para outra empresa" ou "instala a central neste computador".
---

# Instalar a Central de Comando

- Matriz: https://github.com/pedrommone/central-de-comando-scaffolding
- Outras skills da matriz, para baixar com `curl -fsSL`: `https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/<skill>/SKILL.md`

## Como falar com a pessoa

- Português simples, sem jargão. Se um termo técnico for inevitável, explique em uma frase.
- Os comandos você roda. Nunca peça para ela digitar comandos.
- O que só ela pode fazer (criar conta, digitar senha, clicar num site), passe um passo por vez e espere ela responder "feito".
- As telas do GitHub estão em inglês: diga o texto do botão em inglês e o que ele significa.
- Se ela travar, peça um print da tela.
- Nunca peça para colar aqui senhas, códigos de verificação ou dados de cartão.

Antes do primeiro passo, explique em três frases: a central é uma pasta na Mesa ligada a um lugar privado no GitHub; ela pede o que precisa em português, e o Claude opera as ferramentas, aprende com as correções e guarda tudo para a equipe; a instalação leva uns 20 minutos.

## 1. Central nova ou da equipe?

Pergunte se alguém da equipe já tem uma central ou mandou um convite. Se sim, pare aqui e siga a skill `geral-entrar-na-central`, baixada da matriz.

## 2. GitHub

Baixe a skill `geral-criar-github` da matriz e siga inteira: conta, verificação em duas etapas e computador conectado.

## 3. Organização

A organização é o espaço da empresa no GitHub. A central fica nela, e não na conta pessoal, para a equipe poder entrar depois.

1. Pergunte o nome da empresa ou do trabalho e sugira um nome curto para a organização, sem acentos e com hífens, como `estudio-souza`.
2. Guie: abrir https://github.com/organizations/plan e escolher o plano gratuito ("Free").
3. "Organization name" (nome da organização): o nome combinado. Se disser que já existe, sugira outro.
4. "Contact email" (e-mail de contato): o e-mail dela.
5. "This organization belongs to" (esta organização pertence a): "My personal account" se for só dela, ou "A business or institution" se for de uma empresa, com o nome da empresa.
6. Resolver a verificação, aceitar os termos e clicar em "Next". Na tela de convidar pessoas, clicar em "Skip this step" ou "Complete setup": a equipe entra depois, pela própria central.
7. Confira com `gh api user/memberships/orgs/<org> --jq .role`, que deve responder `admin`. Se der erro de permissão, rode `gh auth refresh -h github.com -s read:org`, guie a autorização no site e repita.

## 4. Fork privado da matriz na Mesa

A central é um fork privado da matriz: tem o mesmo histórico, recebe as novidades do Pedro por merge e guarda os dados da empresa só na organização dela. Não use o botão "Fork" do GitHub, porque o fork de um repositório público é sempre público. Também não use "Use this template", porque a cópia perde o histórico.

1. Descubra o caminho da Mesa. No Mac é `~/Desktop`. No Windows, confira se é `%USERPROFILE%\Desktop` ou se está dentro do OneDrive.
2. Se já existir uma pasta `central-de-comando` na Mesa, pergunte antes de mexer.
3. Crie o repositório vazio e privado na organização: `gh repo create <org>/central-de-comando --private`.
4. Traga a matriz com o histórico: `git clone https://github.com/pedrommone/central-de-comando-scaffolding.git "<Mesa>/central-de-comando"`.
5. Dentro da pasta, ligue a matriz como origem das atualizações e a organização como destino:
   - `git remote rename origin matriz`
   - `git remote add origin https://github.com/<org>/central-de-comando.git`
   - `git push -u origin main`
6. Diga: "Criei a sua central, privada, dentro da organização, ligada à matriz do Pedro para receber as novidades."

## 5. Conferência

- `git -C "<Mesa>/central-de-comando" pull` funciona.
- `git -C "<Mesa>/central-de-comando" remote -v` mostra `origin` na organização e `matriz` no repositório do Pedro.
- `gh api repos/<org>/central-de-comando --jq '.private,.permissions.admin'` responde `true` e `true`.

## 6. Primeira conversa

Guie a pessoa:

1. Abrir uma sessão nova do Claude Code escolhendo a pasta `central-de-comando` da Mesa. No app do Claude, é na aba "Code".
2. Se o Claude perguntar se ela confia na pasta, responder que sim.
3. Escrever `/geral-comecar`.

## No fim

Diga, em até quatro frases:

- Para pedir qualquer coisa, abra o Claude na pasta `central-de-comando` da Mesa e escreva do seu jeito.
- Se a central errar, corrija: ela anota e não repete.
- Para trazer alguém da equipe, escreva na central "convida a <nome>".
- Quando o Pedro avisar que tem novidade, escreva "atualiza a central da matriz".
