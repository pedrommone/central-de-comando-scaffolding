---
name: geral-criar-processo
description: Mapeia um processo novo com a pessoa por entrevista, monta a pasta em processos/, escolhe skills de fontes confiáveis, testa uma vez de verdade, documenta o que aconteceu e as decisões e envia para o GitHub para a equipe toda usar. Use quando um pedido não tiver processo e a pessoa aceitar mapear, ou quando ela pedir "vamos mapear isso", "transforma isso em processo", "documenta como eu faço X" ou chamar /geral-criar-processo.
---

# Criar processo

Leia [CLAUDE.md](../../../CLAUDE.md), [contexto.md](../../../contexto.md) e [processos/README.md](../../../processos/README.md) antes de começar.

Exemplo de partida: a pessoa pede "vai no Instagram da empresa e cria o post de hoje" e não existe `processos/marketing-post-instagram/`.

## 1. Confira se já existe

Procure em `processos/` um processo que cubra o pedido, mesmo com outro nome. Se houver, melhore esse em vez de criar outro.

## 2. Entreviste

Faça no máximo duas perguntas por vez, em português simples, e não pergunte o que o `contexto.md` já responde. Descubra:

- o resultado esperado e um exemplo de resultado bom (um post antigo, um arquivo, um link);
- quando acontece: todo dia, toda semana ou quando chega um pedido;
- de onde vêm as informações: arquivos, sites, pessoas;
- em quais ferramentas o trabalho acontece e se o Claude tem acesso a elas;
- quem aprova antes de sair e o que pode sair sem aprovação;
- o que nunca pode acontecer.

Se o Claude não tem acesso a uma ferramenta (por exemplo, publicar no Instagram), combine o que fica automático e o que a pessoa faz à mão, e anote.

## 3. Monte a pasta

Escolha o slug `<area>-<atividade>` em letras minúsculas, sem acentos, com hífens. Exemplo: `marketing-post-instagram`.

Crie `processos/<slug>/processo.md` a partir de [modelo-processo.md](modelo-processo.md) e `processos/<slug>/memoria.md` a partir de [modelo-memoria.md](modelo-memoria.md). Registre o que a entrevista respondeu e deixe o processo com a situação `em teste`. Não invente passos: o que faltar vira pendência.

## 4. Escolha as skills

Para cada etapa que uma skill pronta faria melhor, use `/geral-buscar-skill`. Liste no `processo.md` as skills que o processo usa e em qual etapa.

## 5. Teste

Mostre o processo em até cinco linhas e peça para a pessoa testar agora, com um pedido real. Siga o passo a passo e salve a primeira entrega em `processos/<slug>/entregas/AAAA-MM-DD-assunto.md`.

Pergunte o que ficou bom e o que ajustar. Ajuste o `processo.md` e repita até a pessoa aprovar.

## 6. Documente e envie

Quando funcionar:

1. Registre no `memoria.md` o que aconteceu no teste, as decisões tomadas e o porquê, com data e link para a entrega. Marque a entrega aprovada como bom exemplo.
2. Mude a situação do processo para `ativo` e adicione uma linha na tabela de `processos/README.md`.
3. Anote em `aprendizados.md` que o processo foi criado.
4. Guarde no GitHub como diz o [CLAUDE.md](../../../CLAUDE.md), com a mensagem `Cria o processo <slug>`.
5. Diga à pessoa que o processo já vale para a equipe toda e como pedir da próxima vez.

## Regras

- Crie processo só para o que se repete. O que acontece uma vez só vira entrega avulsa.
- Não invente passos, fontes nem dados.
- Não grave credenciais nem dados sensíveis.
