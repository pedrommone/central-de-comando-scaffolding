#!/usr/bin/env bash
# Trava do fim da resposta: se ficou mudança sem guardar no GitHub, pede
# ao Claude, uma vez, que registre os aprendizados e envie antes de parar.

entrada="$(cat)"

# Já é a segunda tentativa de parar: libera para não entrar em laço.
if printf '%s' "$entrada" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  exit 0
fi

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

pendente=""
if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  pendente="há arquivos alterados sem commit"
elif [ -n "$(git log '@{u}..HEAD' --oneline 2>/dev/null)" ]; then
  pendente="há commits que ainda não foram enviados ao GitHub"
fi

[ -z "$pendente" ] && exit 0

motivo="Antes de terminar: $pendente. Confira se algum aprendizado desta conversa precisa ser registrado (veja Aprender sozinha no CLAUDE.md) e guarde no GitHub como diz o CLAUDE.md. Se o trabalho ainda está no meio, diga isso à pessoa numa frase e pare."
printf '{"decision":"block","reason":"%s"}\n' "$motivo"
exit 0
