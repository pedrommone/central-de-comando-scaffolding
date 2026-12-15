#!/usr/bin/env bash
# Fim de cada resposta. Se ficou algo sem guardar no GitHub:
# 1a vez: pede ao Claude que registre os aprendizados e guarde com uma boa mensagem.
# 2a vez (o Claude já tentou): salva e envia sozinho, com uma mensagem genérica.
# Se um subagente ou workflow ainda está trabalhando, espera: a trava roda de novo quando ele terminar.

entrada="$(cat)"
printf '%s' "$entrada" | grep -Eq '"type"[[:space:]]*:[[:space:]]*"(subagent|workflow)"' && exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

pendente=""
if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  pendente="há arquivos alterados que não foram salvos"
elif [ -n "$(git log '@{u}..HEAD' --oneline 2>/dev/null)" ]; then
  pendente="há alterações salvas que ainda não foram enviadas ao GitHub"
fi
[ -z "$pendente" ] && exit 0

if ! printf '%s' "$entrada" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  printf '{"decision":"block","reason":"Antes de terminar: %s. Registre os aprendizados desta conversa (veja Aprender sozinha no CLAUDE.md) e guarde como diz Como guardar, com uma mensagem que diga o que mudou."}\n' "$pendente"
  exit 0
fi

pessoa="$(git config user.name)"
{
  git add -A &&
  { git diff --cached --quiet || git commit -qm "Claude: $(date '+%Y-%m-%d %H:%M') (${pessoa:-sem nome})"; } &&
  git pull --rebase --autostash -q &&
  git push -q origin HEAD:main
} >/dev/null 2>&1 || echo '{"systemMessage":"Não consegui guardar na internet agora. O trabalho está salvo neste computador e vai junto da próxima vez. Se continuar, fale com o responsável pela central."}'
exit 0
