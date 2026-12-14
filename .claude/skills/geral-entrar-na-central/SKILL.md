---
name: geral-entrar-na-central
description: Coloca uma pessoa convidada dentro da Central de Comando da equipe dela. Cria e conecta o GitHub, aceita o convite da organização e deixa a pasta de trabalho na Mesa. Normalmente é baixada pelo prompt de CONVIDAR.md, que já traz o nome da organização. Use também quando pedirem "fui convidado para a central", "entrei na equipe" ou "quero a central da equipe neste computador".
---

# Entrar na central da equipe

- Matriz: https://github.com/pedrommone/central-de-comando-scaffolding
- Outras skills da matriz, para baixar com `curl -fsSL`: `https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/<skill>/SKILL.md`

## Como falar com a pessoa

- Português simples, sem jargão. Se um termo técnico for inevitável, explique em uma frase.
- Os comandos você roda. Nunca peça para ela digitar comandos.
- O que só ela pode fazer (criar conta, digitar senha, clicar num site), passe um passo por vez e espere ela responder "feito".
- As telas do GitHub estão em inglês: diga o texto do botão em inglês e o que ele significa.
- Se ela travar, peça um print da tela.
- Nunca peça para colar aqui senhas, códigos de verificação ou dados de cartão.

Antes do primeiro passo, explique em três frases: a central da equipe é uma pasta na Mesa ligada ao GitHub da empresa; ela pede o que precisa em português e o Claude faz; o que ela fizer fica guardado para a equipe toda, e o que a equipe já ensinou à central passa a valer para ela também. Leva uns 15 minutos.

## 1. Qual é a organização?

O prompt do convite traz o nome da organização (`<org>`). Se não trouxer, pergunte quem convidou e peça o nome que aparece no e-mail do GitHub ("invited you to join the <org> organization").

## 2. GitHub

Baixe a skill `geral-criar-github` da matriz e siga inteira. Se ela ainda não tem conta, a conta precisa ser criada com o mesmo e-mail em que recebeu o convite.

## 3. Aceitar o convite

1. Guie: abrir https://github.com/orgs/<org>/invitation e clicar em "Join <org>" (entrar na organização). O botão "Join @<org>" do e-mail do GitHub leva ao mesmo lugar.
2. Se a página disser que não há convite, confira qual conta está conectada com `gh api user --jq .login`. Peça para quem convidou conferir o usuário ou e-mail usado no convite e espere o convite chegar antes de seguir.
3. Confira com `gh api repos/<org>/central-de-comando --jq .permissions.push`, que deve responder `true`. Se responder `false`, peça para quem convidou escrever na central dele "dá acesso de edição para <usuário>".

## 4. Pasta de trabalho na Mesa

1. Descubra o caminho da Mesa. No Mac é `~/Desktop`. No Windows, confira se é `%USERPROFILE%\Desktop` ou se está dentro do OneDrive.
2. Se já existir uma pasta `central-de-comando` na Mesa, pergunte antes de mexer.
3. Rode `gh repo clone <org>/central-de-comando "<Mesa>/central-de-comando"`.
4. Confira que `git -C "<Mesa>/central-de-comando" pull` funciona.

## 5. Primeira conversa

Guie a pessoa:

1. Abrir uma sessão nova do Claude Code escolhendo a pasta `central-de-comando` da Mesa. No app do Claude, é na aba "Code".
2. Se o Claude perguntar se ela confia na pasta, responder que sim.
3. Escrever `/geral-comecar`. A central se apresenta, conhece a pessoa e mostra os processos que a equipe já tem.

## No fim

Diga, em até três frases:

- Para pedir qualquer coisa, abra o Claude na pasta `central-de-comando` da Mesa e escreva do seu jeito.
- Se a central errar, corrija: ela anota e não repete.
- Para saber o que a equipe já decidiu sobre algo, é só perguntar.
