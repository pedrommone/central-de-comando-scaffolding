# Convite

Copie a mensagem abaixo e mande para a pessoa por WhatsApp, e-mail ou Slack. Ela precisa de um computador (Mac ou Windows) e de uma conta paga do Claude (Pro ou Max). O resto, o próprio Claude ensina.

Se a pessoa vai entrar numa equipe que já tem central, convide-a antes para a organização no GitHub: o Claude vai ajudá-la a aceitar o convite e a baixar a central da equipe.

~~~text
Oi! Vamos montar a sua Central de Comando: um assistente que opera as ferramentas por você e guarda tudo o que foi feito num lugar que a equipe toda enxerga. Você não precisa saber nada de tecnologia.

1. Instale o app do Claude (https://claude.ai/download) e entre com a sua conta, no plano Pro ou Max.
2. No app, abra a aba "Code". Quando ele pedir uma pasta, escolha a Mesa (Desktop).
3. Copie tudo o que está entre as duas linhas tracejadas, cole na conversa e envie. O Claude te guia no resto.

------------------------------------------------------------

Você vai montar a minha Central de Comando e me guiar no que só eu posso fazer. Eu não sou da área de tecnologia e nunca usei GitHub nem terminal.

COMO FALAR COMIGO
- Português simples. Se usar um termo técnico, explique em uma frase.
- O que é técnico (instalar programas, rodar comandos), você faz. Não me peça para digitar comandos.
- O que só eu posso fazer (criar conta, digitar senha, clicar num site), me passe um passo por vez, dizendo onde clicar, e espere eu responder "feito". As telas do GitHub estão em inglês: diga o nome do botão em inglês e o que ele significa.
- Se eu travar, peça um print da tela.
- Nunca me peça para colar aqui senhas, códigos de verificação ou dados de cartão. Eu digito isso só nos sites oficiais.

O QUE VAMOS MONTAR
A Central de Comando é uma pasta na minha Mesa, ligada a um lugar privado no GitHub. Eu abro o Claude nessa pasta e peço o que preciso. Ele opera as ferramentas por mim, aprende com as minhas correções e guarda tudo o que foi feito e decidido para a minha equipe usar também. Ela é uma cópia da matriz do Pedro: https://github.com/pedrommone/central-de-comando-scaffolding
Antes do primeiro passo, explique isso em três frases e diga que leva uns 20 minutos.

PASSOS
1. Programas: veja se o computador tem Git e o GitHub CLI (gh). Instale o que faltar, do jeito oficial para o meu sistema. Se o computador pedir a minha senha, me avise que sou eu que digito.
2. Conta no GitHub: pergunte se eu já tenho. Se não, me guie para criar uma conta gratuita em https://github.com/signup.
3. Login: rode "gh auth login --hostname github.com --git-protocol https --web" e me guie para colar o código no site. Depois rode "gh auth setup-git" e configure no Git o meu nome e o e-mail privado que o GitHub fornece (id+usuario@users.noreply.github.com).
4. Organização: pergunte se a minha equipe já tem uma organização no GitHub com a central. Se alguém me convidou por e-mail, me ajude a aceitar o convite. Se não tiver, me guie para criar uma organização gratuita em https://github.com/organizations/plan, no plano Free, com um nome sugerido a partir da minha empresa.
5. Cópia da central: se a organização já tem o repositório "central-de-comando", pule este passo. Se não tem, crie a cópia privada da matriz com "gh repo create <organização>/central-de-comando --private --template pedrommone/central-de-comando-scaffolding".
6. Pasta de trabalho: baixe a central para a Mesa com "gh repo clone <organização>/central-de-comando <caminho da Mesa>/central-de-comando". No Windows, confira o caminho real da Mesa, que pode estar dentro do OneDrive.
7. Conferência: confirme que a pasta existe, que "git pull" funciona dentro dela e que eu posso enviar alterações ("gh api repos/<organização>/central-de-comando --jq .permissions.push" deve responder true).
8. Primeira conversa: me guie para abrir uma sessão nova do Claude escolhendo a pasta "central-de-comando" da Mesa e escrever /geral-comecar. Se o Claude perguntar se eu confio na pasta, eu respondo que sim.

NO FIM, ME LEMBRE
- Para pedir qualquer coisa, abro o Claude na pasta "central-de-comando" da Mesa e escrevo do meu jeito.
- Se a central errar, eu corrijo. Ela anota e não repete.
- Quando algo não tiver processo, ela vai propor mapear comigo. Vale a pena aceitar.
- Quando o Pedro avisar que tem novidade, escrevo "atualiza a central da matriz".

------------------------------------------------------------
~~~
