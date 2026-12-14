---
name: geral-atualizar-da-matriz
description: Traz as melhorias da matriz do Pedro para esta central. Substitui só os arquivos do núcleo (CLAUDE.md, README, CONVITE, LICENSE, .gitignore, settings, hooks e skills geral-*) e preserva os processos, o contexto, os aprendizados, as entregas e as skills da equipe. Use quando a pessoa pedir "atualiza a central", "puxa as novidades do Pedro" ou "atualiza da matriz", ou quando chamarem /geral-atualizar-da-matriz.
---

# Atualizar da matriz

Matriz: https://github.com/pedrommone/central-de-comando-scaffolding

Núcleo (os caminhos que esta skill substitui):

```
CLAUDE.md README.md CONVITE.md LICENSE .gitignore .claude/settings.json .claude/hooks ':(glob).claude/skills/geral-*/**'
```

## Passo a passo

1. Rode `git pull --rebase --autostash` e confira que não há mudanças sem commit. Se houver, guarde-as antes.
2. Garanta o remoto: se `git remote get-url matriz` falhar, rode `git remote add matriz https://github.com/pedrommone/central-de-comando-scaffolding.git`.
3. Rode `git fetch matriz main`.
4. Compare: `git diff --stat HEAD matriz/main -- <núcleo>`. Se não houver diferença, diga à pessoa que a central já está em dia e pare.
5. Veja o que mudou na matriz. Se `.claude/matriz-versao` existir, use `git log --oneline $(cat .claude/matriz-versao)..matriz/main`. Se não existir, use os últimos dez commits de `matriz/main`.
6. Veja se alguém mexeu no núcleo aqui. Se `.claude/matriz-versao` existir, compare com `git diff $(cat .claude/matriz-versao) HEAD -- <núcleo>`. Se houver personalização, mostre à pessoa e proponha passá-la para o `contexto.md` antes de substituir. Só continue com a confirmação dela.
7. Explique em linguagem simples, em até cinco itens, o que muda para quem usa.
8. Aplique: `git checkout matriz/main -- <núcleo>`.
9. Apague as pastas `.claude/skills/geral-*` que não existem mais em `matriz/main`.
10. Grave a versão aplicada: `git rev-parse matriz/main > .claude/matriz-versao`.
11. Anote a atualização em `aprendizados.md` e guarde no GitHub com a mensagem `Atualiza o núcleo da matriz (<commit curto>)`.
12. Avise a pessoa que as mudanças valem a partir da próxima sessão e sugira que ela feche e abra o Claude nesta pasta.
