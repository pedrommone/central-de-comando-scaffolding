---
name: geral-atualizar-da-matriz
description: Traz as melhorias da matriz do Pedro para esta central. Substitui só os arquivos do núcleo (CLAUDE.md, README, INSTALAR, CONVIDAR, LICENSE, .gitignore, .gitattributes, settings, hooks e skills geral-*) e preserva os processos, o contexto, os aprendizados, as entregas e as skills da equipe. Use quando a pessoa pedir "atualiza a central", "puxa as novidades do Pedro" ou "atualiza da matriz", ou quando chamarem /geral-atualizar-da-matriz.
---

# Atualizar da matriz

Matriz: https://github.com/pedrommone/central-de-comando-scaffolding

O núcleo são estes caminhos (chamados de `<núcleo>` abaixo):

```
CLAUDE.md README.md INSTALAR.md CONVIDAR.md LICENSE .gitignore .gitattributes .claude/settings.json .claude/hooks ':(glob).claude/skills/geral-*/**'
```

## Passo a passo

1. Rode `git pull --rebase --autostash` e confira que não há nada sem guardar. Se houver, guarde antes.
2. Garanta o remoto: se `git remote get-url matriz` falhar, rode `git remote add matriz https://github.com/pedrommone/central-de-comando-scaffolding.git`.
3. Rode `git fetch matriz main`.
4. Compare: `git diff --stat HEAD matriz/main -- <núcleo>`. Se não houver diferença, diga à pessoa que a central já está em dia e pare.
5. Veja o que mudou na matriz. Se `.claude/matriz-versao` existir, use `git log --oneline $(cat .claude/matriz-versao)..matriz/main`. Se não existir, use os últimos dez commits de `matriz/main`.
6. Veja se alguém mexeu no núcleo nesta central. Se `.claude/matriz-versao` existir, compare com `git diff $(cat .claude/matriz-versao) HEAD -- <núcleo>`. Se houver personalização, mostre à pessoa e proponha passá-la para o `contexto.md` antes de substituir. Só continue com a confirmação dela.
7. Explique em linguagem simples, em até cinco itens, o que muda para quem usa.
8. Aplique só os caminhos do núcleo que existem em `matriz/main` (confira com `git ls-tree -r --name-only matriz/main`): `git checkout matriz/main -- <caminhos que existem>`.
9. Apague o que saiu da matriz: as pastas `.claude/skills/geral-*` e os arquivos do núcleo que existem aqui mas não existem mais em `matriz/main`. Um exemplo é o antigo `CONVITE.md`, que virou `INSTALAR.md` e `CONVIDAR.md`.
10. Grave a versão aplicada: `git rev-parse matriz/main > .claude/matriz-versao`.
11. Anote a atualização em `aprendizados.md` e guarde com a mensagem `geral: núcleo atualizado da matriz (<commit curto>)`.
12. Avise a pessoa que as mudanças valem a partir da próxima sessão e sugira que ela feche e abra o Claude nesta pasta.
