---
name: geral-convidar-pessoa
description: Convida uma pessoa para a central desta equipe. Envia o convite da organização no GitHub com acesso de edição à central e escreve a mensagem pronta, com o prompt de entrada, para mandar por WhatsApp ou e-mail. Use quando pedirem "convida a Ana", "quero colocar alguém na central", "adiciona a Beatriz na equipe", "dá acesso de edição para fulano" ou chamarem /geral-convidar-pessoa.
---

# Convidar uma pessoa

Só quem é administrador da organização no GitHub pode convidar.

## 1. Organização e permissão

1. Descubra a organização e o repositório: `gh repo view --json owner,name --jq '.owner.login + "/" + .name'`.
2. Confira o papel de quem está pedindo: `gh api user/memberships/orgs/<org> --jq .role`. Se não for `admin`, diga quem pode convidar (veja o responsável em `contexto.md`) e pare.
3. Se algum comando abaixo der erro de permissão, rode `gh auth refresh -h github.com -s admin:org` e guie a autorização: abra https://github.com/login/device para ela, passe o código e peça para clicar em "Authorize" (autorizar).

## 2. Quem será convidado

Pergunte o nome da pessoa e, com a ferramenta de perguntas, "Ela já tem conta no GitHub?" ("Não", "Sim", "Não sei"). Com "Não" ou "Não sei", use o e-mail. Você precisa de:

- o nome de usuário no GitHub, se ela já tem conta; ou
- o e-mail dela, se ainda não tem conta. O convite fica esperando até ela criar a conta com esse mesmo e-mail.

Antes de enviar, confirme com a ferramenta de perguntas: "Vou convidar <nome> (<usuário ou e-mail>) para a nossa central. Ela vai poder ver e mudar tudo o que está guardado. Pode?", com as opções "Pode" e "Ainda não".

## 3. Equipe com acesso à central

O acesso vem de uma equipe do GitHub chamada `central`, com permissão de edição no repositório.

1. Veja se ela existe: `gh api orgs/<org>/teams/central --jq .id`.
2. Se não existir, crie e dê acesso:
   - `gh api -X POST orgs/<org>/teams -f name=central -f privacy=closed --jq .id`
   - `gh api -X PUT orgs/<org>/teams/central/repos/<org>/<repo> -f permission=push`

## 4. Enviar o convite

- Com usuário: `gh api -X POST orgs/<org>/invitations -F invitee_id=$(gh api users/<usuario> --jq .id) -F 'team_ids[]=<id da equipe>'`
- Com e-mail: `gh api -X POST orgs/<org>/invitations -f email=<email> -F 'team_ids[]=<id da equipe>'`
- Se a pessoa já é da organização mas não edita a central: `gh api -X PUT orgs/<org>/teams/central/memberships/<usuario>`

O convite vale por 7 dias. Os pendentes aparecem em `gh api orgs/<org>/invitations`. Para reenviar, cancele o antigo e mande de novo.

## 5. Mensagem pronta

Pegue a mensagem de [CONVIDAR.md](../../../CONVIDAR.md), troque `<org>` pelo nome da organização e `<nome>` pelo nome da pessoa. Mostre a mensagem inteira num bloco fácil de copiar e diga: "Copie e mande para <nome> pelo WhatsApp ou por e-mail."

Não envie a mensagem você mesmo, a menos que a pessoa peça e exista uma ferramenta conectada para isso.

## 6. Registrar

1. Adicione a pessoa em "Pessoas" no `contexto.md`, com "convidada em AAAA-MM-DD por <quem convidou>".
2. Anote em `aprendizados.md` e guarde no GitHub com a mensagem `Convida <nome>`.
