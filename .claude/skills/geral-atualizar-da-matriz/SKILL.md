---
name: geral-atualizar-da-matriz
description: Traz as melhorias da matriz do Pedro para esta central, que é um fork privado dela, por merge. Atualiza o núcleo (CLAUDE.md, README, INSTALAR, CONVIDAR, LICENSE, .gitignore, .gitattributes, settings, hooks, ajudantes e skills geral-*) e preserva os processos, o contexto, os aprendizados, as entregas e as skills da equipe. Use quando a pessoa pedir "atualiza a central", "puxa as novidades do Pedro" ou "atualiza da matriz", ou quando chamarem /geral-atualizar-da-matriz.
---

# Atualizar da matriz

Matriz: https://github.com/pedrommone/central-de-comando-scaffolding

Esta central é um fork privado da matriz, com o mesmo histórico. Por isso, as novidades chegam por merge.

- Núcleo, que vem da matriz: `CLAUDE.md README.md INSTALAR.md CONVIDAR.md LICENSE .gitignore .gitattributes .claude/settings.json .claude/hooks .claude/agents/geral-* .claude/skills/geral-*`
- Conteúdo da equipe, que nunca é trocado pelo da matriz: `contexto.md`, `aprendizados.md`, `skills-instaladas.md`, `entregas/` e as pastas de `.claude/skills/` que não começam com `geral-`

## Passo a passo

1. Rode `git pull --rebase --autostash` e confira que não há nada sem guardar. Se houver, guarde antes.
2. Garanta o remoto: se `git remote get-url matriz` falhar, rode `git remote add matriz https://github.com/pedrommone/central-de-comando-scaffolding.git`.
3. Rode `git fetch matriz main`.
4. Veja as novidades: `git log --oneline HEAD..matriz/main`. Se não houver nenhuma, diga à pessoa que a central já está em dia e pare.
5. Veja se alguém mexeu no núcleo nesta central: `git diff matriz/main...HEAD -- <núcleo>`. Se houver personalização, mostre à pessoa e proponha passá-la para o `contexto.md`, porque o núcleo vai ficar igual ao da matriz. Só continue com a confirmação dela, pela ferramenta de perguntas.
6. Explique em linguagem simples, em até cinco itens, o que muda para quem usa.
7. Junte: `git merge --no-ff --no-commit matriz/main`.
8. Resolva assim, sem perguntar:
   - arquivos do conteúdo da equipe: fique com a versão daqui (`git checkout HEAD -- <arquivo>` para os que existem aqui);
   - arquivos do núcleo em conflito: fique com a versão da matriz (`git checkout --theirs -- <arquivo>`).
9. Confira com `git status` que não sobrou conflito e faça o commit: `geral: núcleo atualizado da matriz (<commit curto de matriz/main>)`.
10. Envie com `git push origin main`. Nunca envie nada para a matriz.
11. Anote a atualização em `aprendizados.md` e guarde.
12. Avise a pessoa que as mudanças valem a partir da próxima sessão e sugira que ela feche e abra o Claude nesta pasta.
