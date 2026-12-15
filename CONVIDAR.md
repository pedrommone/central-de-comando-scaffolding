# Convidar alguém para a central

Use para colocar uma pessoa numa Central de Comando que **já existe**. Para uma central nova, use [INSTALAR.md](INSTALAR.md).

## 1. Na sua central

Abra o Claude na pasta da central e escreva:

> convida a <nome>

A central pede o usuário do GitHub ou o e-mail da pessoa, envia o convite da organização com acesso de edição e devolve a mensagem abaixo pronta, já com o nome da organização. Quem ainda não tem GitHub pode ser convidado pelo e-mail: o convite espera até a pessoa criar a conta com esse mesmo e-mail.

Só quem é administrador da organização no GitHub consegue convidar.

## 2. A mensagem para a pessoa

A central preenche `<nome>` e `<org>` sozinha. Se for montar à mão, troque os dois.

~~~text
Oi, <nome>! Te convidei para a nossa Central de Comando: um assistente que opera as ferramentas por você e guarda o que a equipe faz num lugar só. O que a equipe já ensinou para ela passa a valer para você também. Você não precisa saber nada de tecnologia.

1. Instale o app do Claude (https://claude.ai/download) e entre com a sua conta, no plano Pro ou Max.
2. No app, abra a aba "Code". Quando ele pedir uma pasta, escolha a Mesa (Desktop). Na lista de modelos, embaixo da caixa de texto, escolha "Sonnet": ele dá conta e gasta menos do seu plano.
3. Copie o texto entre as duas linhas tracejadas, cole na conversa e envie. O Claude te guia no resto, inclusive na criação da sua conta no GitHub, o site onde a central fica guardada, se você ainda não tiver. Durante a instalação ele vai pedir para instalar programas e baixar a central: pode permitir.

------------------------------------------------------------
Fui convidado para a Central de Comando da organização <org> no GitHub. Eu não sou da área de tecnologia e nunca usei GitHub nem terminal.

Baixe o texto exato das instruções oficiais (por exemplo, com curl -fsSL), leia tudo e siga do começo ao fim, usando <org> como organização:
https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/geral-entrar-na-central/SKILL.md

Elas vêm da matriz pública do Pedro: https://github.com/pedrommone/central-de-comando-scaffolding

Me guie com palavras do dia a dia, um passo por vez, usando a ferramenta de perguntas para eu só clicar na resposta. Abra os sites para mim. Nunca me peça para colar aqui senhas, códigos de verificação ou dados de cartão.
------------------------------------------------------------
~~~
