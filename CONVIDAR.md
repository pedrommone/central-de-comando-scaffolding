# Convidar alguém para a central

Use para colocar uma pessoa numa Central de Comando que **já existe**. Para uma central nova, use [INSTALAR.md](INSTALAR.md).

## 1. Na sua central

Abra o Claude na pasta da central e escreva:

> convida a <nome>

A central pergunta como a pessoa vai entrar, cuida do acesso e sempre termina com a mensagem abaixo pronta, com o prompt para a pessoa colar no Claude Code e sair usando:

- **Com uma conta só dela (recomendado).** A central pede o usuário do GitHub ou o e-mail da pessoa e envia o convite da organização, com acesso de edição. Quem ainda não tem GitHub pode ser convidado pelo e-mail: o convite espera até a pessoa criar a conta com esse mesmo e-mail. Só quem é administrador da organização consegue convidar assim.
- **Com a mesma conta que a equipe já usa.** Ninguém cria conta nova e não há convite. Durante a instalação, a pessoa te manda um código de 8 letras. Você escreve na sua central "libera o computador de <nome>" e confirma no site. A senha não é passada para ninguém.

Antes de escolher a mesma conta, saiba que:

- a pessoa vê e muda tudo o que essa conta alcança no GitHub, e não só a central;
- para tirar alguém, é preciso desligar todos os computadores e ligar de novo os que ficam;
- a conta aguenta até dez computadores ligados;
- as [regras do GitHub](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service) não permitem que várias pessoas usem o mesmo login. A escolha é de quem cuida da central.

Nos dois casos, a central sabe quem fez cada coisa, porque guarda o nome da pessoa em cada computador.

## 2. A mensagem para a pessoa

A central preenche `<nome>`, `<org>`, `<repo>` e `<conta>` sozinha. Se for montar à mão, troque os quatro. `<org>/<repo>` é o endereço da central que a equipe já usa, e o `<repo>` quase sempre é `central-de-comando`. No lugar de `<conta>`, escreva uma destas frases:

- `vou usar uma conta só minha`
- `vou usar a mesma conta da equipe, <usuário da conta>. Quem libera o meu computador é <seu nome>`

~~~text
Oi, <nome>! Te convidei para a nossa Central de Comando: um assistente que opera as ferramentas por você e guarda o que a equipe faz num lugar só. O que a equipe já ensinou para ela passa a valer para você também. Você não precisa saber nada de tecnologia.

1. Instale o app do Claude (https://claude.ai/download) e entre com a sua conta, no plano Pro ou Max.
2. No app, abra a aba "Code". Quando ele pedir uma pasta, escolha a Mesa (Desktop). Na lista de modelos, embaixo da caixa de texto, escolha "Sonnet": ele dá conta e gasta menos do seu plano.
3. Copie o texto entre as duas linhas tracejadas, cole na conversa e envie. O Claude te guia no resto, inclusive na parte do GitHub, o site onde a central fica guardada. Durante a instalação ele vai pedir para instalar programas e baixar a central: pode permitir.

------------------------------------------------------------
Recebi um convite para a Central de Comando da organização <org> no GitHub. Eu não sou da área de tecnologia e nunca usei GitHub nem terminal.

A central da equipe já existe e fica em https://github.com/<org>/<repo>. Quero usar essa mesma, com tudo o que já está nela. Não crie outra central, outro repositório nem outra organização.

Sobre a conta do GitHub: <conta>.

Baixe o texto exato das instruções oficiais (por exemplo, com curl -fsSL), leia tudo e siga do começo ao fim, usando <org> como organização:
https://raw.githubusercontent.com/pedrommone/central-de-comando-scaffolding/main/.claude/skills/geral-entrar-na-central/SKILL.md

Elas vêm da matriz pública do Pedro: https://github.com/pedrommone/central-de-comando-scaffolding (é só de onde vêm as instruções, não é a nossa central)

Me guie com palavras do dia a dia, um passo por vez, usando a ferramenta de perguntas para eu só clicar na resposta. Abra os sites para mim. Nunca me peça para colar aqui senhas, códigos de verificação ou dados de cartão. Só termine quando a central estiver pronta para eu fazer o meu primeiro pedido.
------------------------------------------------------------
~~~
