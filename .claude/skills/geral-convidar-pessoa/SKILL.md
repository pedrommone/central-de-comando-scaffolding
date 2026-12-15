---
name: geral-convidar-pessoa
description: Convida uma pessoa para a central desta equipe, com uma conta própria do GitHub ou com a mesma conta que a equipe já usa. Envia o convite, termina sempre com o prompt pronto para a pessoa colar no Claude Code e libera o computador de quem vai usar a mesma conta. Use quando pedirem "convida a Ana", "quero colocar alguém na central", "adiciona a Beatriz na equipe", "dá acesso de edição para fulano", "vamos usar a mesma conta", "libera o computador da Ana", "a Ana me mandou um código" ou chamarem /geral-convidar-pessoa.
---

# Convidar uma pessoa

Se a pessoa pediu para liberar um computador ou recebeu um código, vá direto para o passo 8.

## 1. Conta própria ou a mesma conta?

Pergunte o nome de quem vai entrar e, com a ferramenta de perguntas, "Como <nome> vai entrar na central?":

- "Com uma conta só dela" (recomendado): ela cria uma conta gratuita no GitHub, uma vez só. Dá para tirar uma pessoa sem mexer com as outras.
- "Com a mesma conta que eu uso": ninguém cria conta nova.
- "Qual é a diferença?": explique com as frases acima e as de baixo, e pergunte de novo.

Se o `contexto.md` disser que a equipe usa uma conta só, ofereça essa opção primeiro.

**Conta só dela:** siga do passo 2 ao 7.

**Mesma conta:** antes, conte em linguagem simples e confirme com "Pode" e "Prefiro uma conta só dela":

- <nome> vai poder ver e mudar tudo o que a sua conta do GitHub alcança, e não só a central;
- para tirar uma pessoa depois, é preciso desligar todos os computadores e ligar de novo os que ficam;
- a conta aguenta até dez computadores ligados;
- as regras do GitHub não permitem que várias pessoas usem o mesmo login. A escolha é de quem cuida da central.

Com o "Pode", descubra o nome da conta (`gh api user --jq .login`) e vá para o passo 6. Não precisa de convite nem de ser administrador.

## 2. Organização e permissão

Só quem é administrador da organização no GitHub pode convidar com conta própria.

1. Descubra a organização e o repositório: `gh repo view --json owner,name --jq '.owner.login + "/" + .name'`.
2. Confira o papel de quem está pedindo: `gh api user/memberships/orgs/<org> --jq .role`. Se não for `admin`, diga quem pode convidar (veja o responsável em `contexto.md`) e pare.
3. Se algum comando abaixo der erro de permissão, rode `gh auth refresh -h github.com -s admin:org` e guie a autorização: abra https://github.com/login/device para ela, passe o código e peça para clicar em "Authorize" (autorizar).

## 3. Quem será convidado

Com a ferramenta de perguntas, pergunte "Ela já tem conta no GitHub?" ("Não", "Sim", "Não sei"). Com "Não" ou "Não sei", use o e-mail. Você precisa de:

- o nome de usuário no GitHub, se ela já tem conta; ou
- o e-mail dela, se ainda não tem conta. O convite fica esperando até ela criar a conta com esse mesmo e-mail.

Antes de enviar, confirme com a ferramenta de perguntas: "Vou convidar <nome> (<usuário ou e-mail>) para a nossa central. Ela vai poder ver e mudar tudo o que está guardado. Pode?", com as opções "Pode" e "Ainda não".

## 4. Equipe com acesso à central

O acesso vem de uma equipe do GitHub chamada `central`, com permissão de edição no repositório.

1. Veja se ela existe: `gh api orgs/<org>/teams/central --jq .id`.
2. Se não existir, crie e dê acesso:
   - `gh api -X POST orgs/<org>/teams -f name=central -f privacy=closed --jq .id`
   - `gh api -X PUT orgs/<org>/teams/central/repos/<org>/<repo> -f permission=push`

## 5. Enviar o convite

- Com usuário: `gh api -X POST orgs/<org>/invitations -F invitee_id=$(gh api users/<usuario> --jq .id) -F 'team_ids[]=<id da equipe>'`
- Com e-mail: `gh api -X POST orgs/<org>/invitations -f email=<email> -F 'team_ids[]=<id da equipe>'`
- Se a pessoa já é da organização mas não edita a central: `gh api -X PUT orgs/<org>/teams/central/memberships/<usuario>`

O convite vale por 7 dias. Os pendentes aparecem em `gh api orgs/<org>/invitations`. Para reenviar, cancele o antigo e mande de novo.

## 6. Registrar

Guarde antes de entregar o prompt, para ele ser a última coisa da conversa.

1. Adicione a pessoa em "Pessoas" no `contexto.md`, com "convidada em AAAA-MM-DD por <quem convidou>". Com a mesma conta, acrescente "usa a conta da equipe" e anote em "Ferramentas e acessos": "GitHub: a equipe usa uma conta só (<usuario>)".
2. Anote em `aprendizados.md` e guarde no GitHub com a mensagem `Convida <nome>`.

## 7. Entregar o prompt

**O convite sempre termina com o prompt pronto para <nome> colar no Claude Code e sair usando.** Vale para conta própria, mesma conta, convite reenviado, pessoa que já estava na organização e troca de computador. Nunca termine só com "convite enviado".

1. Pegue a mensagem inteira de [CONVIDAR.md](../../../CONVIDAR.md), com o passo a passo e o prompt, e troque:
   - `<org>` e `<repo>` pelo endereço **desta** central, que você vê com `gh repo view --json owner,name --jq '.owner.login + "/" + .name'`. A pessoa entra no repositório que a equipe já usa, e nunca num novo;
   - `<nome>` pelo nome da pessoa;
   - `<conta>` por "vou usar uma conta só minha" ou por "vou usar a mesma conta da equipe, <usuario>. Quem libera o meu computador é <quem convidou>".
2. Confira que não sobrou nada entre `<` e `>`.
3. Escreva uma frase antes: "Copie e mande para <nome> pelo WhatsApp ou por e-mail." Com a mesma conta, acrescente: "Quando ela estiver instalando, vai te mandar um código. Aí é só escrever aqui 'libera o computador de <nome>'. Não precisa passar a sua senha."
4. Mostre a mensagem completa num bloco fácil de copiar, como **última coisa da resposta**. Não resuma, não mande só o link e não escreva nada depois.

Só não entregue o prompt se o acesso não saiu (por exemplo, quem pediu não é administrador), porque ele não funcionaria. Nesse caso, diga o que falta e entregue assim que resolver.

Não envie a mensagem você mesmo, a menos que a pessoa peça e exista uma ferramenta conectada para isso.

## 8. Liberar o computador de quem usa a mesma conta

O computador novo mostra um código de 8 letras, e quem tem a conta confirma no site. Assim a senha não sai das mãos dela. Quem digita esse código dá acesso à conta, então confira antes.

1. Pergunte "Esse código acabou de chegar, e foi <nome> mesmo quem mandou?", com as opções "Sim, estamos nos falando agora" e "Não tenho certeza". Sem certeza, não siga: peça para ligar para ela antes.
2. Abra https://github.com/login/device no navegador da pessoa e guie, um passo por vez:
   - conferir se a conta que aparece na tela é `<usuario>`;
   - digitar o código, clicar em "Continue" (continuar) e depois em "Authorize github" (autorizar).
   - Se o site avisar para não usar código de outra pessoa, explique: "É um aviso contra golpe. Aqui pode, porque foi você que combinou com <nome>."
3. O código vale 15 minutos. Se passou, peça para <nome> escrever "gera outro código" na conversa dela.
4. Diga: "Pronto. Pode avisar <nome> que está liberado."

### Tirar alguém da conta compartilhada

Não dá para desligar um computador só. Confirme com a pessoa e guie: abrir https://github.com/settings/applications, clicar em "GitHub CLI" e em "Revoke" (retirar o acesso). Todos os computadores saem, inclusive este. Depois, ligue de novo este e os que ficam, com o passo 3 de `geral-criar-github`, e sugira uma conta própria para cada um.
