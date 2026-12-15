---
name: geral-atualizar-da-matriz
description: Traz as melhorias da matriz do Pedro para esta central, que é um fork privado dela. Atualiza o núcleo (CLAUDE.md, README, INSTALAR, CONVIDAR, LICENSE, .gitignore, .gitattributes, settings, hooks e skills geral-*) e preserva os processos, o contexto, os aprendizados, as entregas e as skills da equipe. A central já faz isso sozinha ao abrir. Use quando a pessoa pedir "atualiza a central", "puxa as novidades do Pedro" ou "atualiza da matriz", perguntar "a central está atualizada?", quando ela aceitar a sugestão de atualizar, ou quando chamarem /geral-atualizar-da-matriz.
---

# Atualizar da matriz

Matriz: https://github.com/pedrommone/central-de-comando-scaffolding

Ao abrir a sessão, a central já tenta se atualizar sozinha com `.claude/hooks/atualizar-da-matriz.sh`. Esta skill serve para quando a pessoa pede na hora e para quando algo impediu a atualização automática.

Se algo impedir, o aviso de abertura diz o motivo e manda sugerir a atualização, no máximo uma vez por semana. Se a pessoa escolher "Outro dia", não insista.

O último commit recebido da matriz fica anotado em `.claude/versao-da-matriz`, com a data e a novidade. O script compara essa anotação com a matriz para saber se algo mudou. Não edite esse arquivo. Se ele não existir, a central ainda não recebeu nenhuma atualização, e vale o histórico.

- Conteúdo da equipe, que nunca é trocado: `contexto.md`, `aprendizados.md`, `skills-instaladas.md`, `entregas/`, as pastas de `.claude/skills/` que não começam com `geral-` e qualquer arquivo que só existe aqui.
- Núcleo, que fica igual ao da matriz: todo o resto que vem dela.

## Passo a passo

1. Rode `git pull --rebase --autostash` e confira que não há nada sem guardar. Se houver, guarde antes.
2. Rode `bash .claude/hooks/atualizar-da-matriz.sh` e siga o que ele responder:
   - **Já está em dia:** diga isso à pessoa e pare.
   - **Recebeu melhorias:** explique em linguagem simples, em até cinco itens, o que muda para quem usa. Já está guardado para a equipe toda.
   - **O núcleo foi mudado nesta central:** siga a próxima seção.
   - **Não tem o histórico da matriz:** siga a próxima seção, comparando com `git diff FETCH_HEAD HEAD` nos arquivos do núcleo.
   - **Não conseguiu:** resolva o motivo que ele deu e rode de novo uma vez. Se falhar outra vez, diga à pessoa que a central continua funcionando como antes e tenta de novo na próxima abertura.
3. Sugira que ela abra uma conversa nova, para tudo valer desde o começo.

## Quando o núcleo foi mudado aqui

A troca deixa o núcleo igual ao da matriz. Antes dela, salve o que a equipe quis mudar:

1. Veja o que mudou: rode `git fetch https://github.com/pedrommone/central-de-comando-scaffolding.git main` e depois `git diff $(git merge-base HEAD FETCH_HEAD) HEAD -- <arquivos da lista>`.
2. Separe o que é regra ou preferência da equipe do que foi mexida sem querer ou que a matriz já resolve.
3. Mostre à pessoa, em linguagem simples, o que a equipe tinha mudado e proponha levar para as anotações da equipe (`contexto.md`) ou para o processo certo. Confirme pela ferramenta de perguntas.
   - Se for uma skill `geral-*` criada pela equipe, mude o nome da pasta e o `name` para `<area>-<processo>`.
4. Com a confirmação, grave no lugar novo, guarde e rode `bash .claude/hooks/atualizar-da-matriz.sh trocar`.
5. Registre em `aprendizados.md` o que saiu do núcleo e para onde foi, e guarde.

## Regras

- Nunca envie nada para a matriz.
- Não faça o merge à mão: o script monta a versão nova à parte e só troca a pasta depois que o GitHub da equipe aceita.
