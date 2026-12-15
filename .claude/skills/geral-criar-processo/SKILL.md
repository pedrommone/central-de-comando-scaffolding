---
name: geral-criar-processo
description: Mapeia um processo novo com a pessoa por entrevista e cria a skill dele em .claude/skills/<area>-<processo>/. Escolhe skills de fontes confiáveis, testa uma vez de verdade, documenta o que aconteceu e as decisões e guarda para a equipe toda usar. Também renomeia, junta ou separa processos. Use quando um pedido não bater com nenhum processo e for se repetir, ou quando a pessoa disser "faço isso sempre", "toda semana eu...", "vamos mapear isso", "quero padronizar", "cria um processo para..." ou chamar /geral-criar-processo.
---

# Criar processo

A pessoa só explica o trabalho. Você decide o nome, a estrutura e os arquivos, e conta em uma frase o que fez, sem falar de pasta nem de arquivo. Para ela, isto é "ensinar uma tarefa à central".

Exemplo de partida: a pessoa pede "vai no Instagram da empresa e cria o post de hoje" e não existe `marketing-post-instagram`.

## 1. Qual área e qual processo?

- Descubra a área ou a empresa. Se o pedido não disser, use a ferramenta de perguntas com as áreas que já existem (o começo do nome das pastas em `.claude/skills/`, menos `geral-`) e a opção "outra".
- Vai se repetir? Se não, só faça o pedido, sem criar processo.
- Já existe um processo parecido em outra área? Pergunte: "Uso o processo de <x> como base?". Se a resposta for sim, copie a pasta (sem as entregas) e adapte.
- Já existe na mesma área um processo quase igual? Acrescente uma seção `## Variações` nele em vez de criar outra pasta.

## 2. Entender

Faça no máximo três perguntas, uma de cada vez, com a ferramenta de perguntas sempre que der para sugerir opções, e não pergunte o que o `contexto.md` já responde:

1. Me mostra um exemplo real de como você faz hoje? Peça para colar o texto, mandar o arquivo ou o link.
2. O que você precisa ter em mãos para começar?
3. O que sai no final, para onde vai e quem aprova antes de sair?

Se a ferramenta não tem acesso pelo Claude (por exemplo, publicar no Instagram), combine o que fica automático e o que a pessoa faz à mão, e anote. O resto do processo vai aparecendo com o uso.

## 3. Dar o nome

O nome segue o formato `<area>-<processo>`, com letras minúsculas, números e hífen, sem acento nem espaço, e até 40 caracteres.

- `area`: a mesma escrita que a área já usa nas outras pastas, como `marketing`, `financeiro` ou o nome curto da empresa.
- `processo`: o que é entregue, como `post-instagram`, `proposta` ou `follow-up-leads`.
- `geral-` é reservado ao núcleo.
- Nunca use nome de cliente, de pessoa, data, versão ou ferramenta no nome da pasta.

## 4. Criar

1. Crie a pasta `.claude/skills/<area>-<processo>/` com:
   - o `SKILL.md`, a partir de [modelo-skill.md](modelo-skill.md);
   - o `memoria.md`, a partir de [modelo-memoria.md](modelo-memoria.md).
2. Escreva o `name` (igual ao nome da pasta) e a `description`. É a description que faz o Claude achar o processo sozinho. Comece pela área e pelos jeitos que as pessoas a chamam, diga o que o processo faz e dê de três a cinco jeitos reais de pedir.
3. Preencha o que a conversa respondeu. Não invente passos: o que faltar vira pendência. Fatos sobre a empresa vão para o `contexto.md`, e não para o processo.
4. Se a pessoa mandou um exemplo, guarde na pasta como `exemplo-*` e cite no `SKILL.md`.
5. Para cada etapa que uma skill pronta faria melhor, use `/geral-buscar-skill` e cite a skill no passo.
6. Se houver uma etapa de leitura longa ou de volume, anote nela que pode ir para um modelo menor (veja Fazer o plano render no [CLAUDE.md](../../../CLAUDE.md)). Se o processo roda sobre dezenas de itens, anote também como dividir: qual é a microtarefa e qual é o formato da resposta (veja Tarefas muito grandes).
7. Preencha "Como mostrar": se o resultado for algo que se vê, mostre numa página.

A skill nova costuma aparecer sozinha na sessão. Se não aparecer, peça para a pessoa abrir uma sessão nova nesta pasta.

## 5. Testar

Faça a primeira execução agora, com um pedido real, seguindo o `SKILL.md`. Salve a entrega em `entregas/AAAA-MM-DD-assunto.ext` e mostre como o processo diz. Pergunte o que ficou bom e o que ajustar, ajuste o `SKILL.md` e repita até a pessoa aprovar.

## 6. Documentar e guardar

Quando funcionar:

1. Registre no `memoria.md` o que aconteceu no teste, as decisões e o porquê, com data e link para a entrega.
2. Coloque a entrega aprovada em `Bons exemplos` e mude a situação para `ativo`.
3. Anote em `aprendizados.md` que o processo foi criado.
4. Guarde como diz o [CLAUDE.md](../../../CLAUDE.md), com a mensagem `<area>-<processo>: novo processo`.
5. Diga à pessoa que o processo já vale para a equipe toda e como pedir da próxima vez.

## Renomear, juntar ou separar

Só com pedido claro. Use `git mv` dentro de `.claude/skills/`, corrija o `name` e a `description`, registre a mudança no `memoria.md` e avise a pessoa.
