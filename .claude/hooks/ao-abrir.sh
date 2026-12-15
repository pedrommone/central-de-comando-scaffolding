#!/usr/bin/env bash
# Ao abrir a sessão: puxa o que a equipe guardou, traz as melhorias da matriz e conta o resultado ao Claude.
# reloadSkills faz os processos que acabaram de chegar valerem já nesta sessão.

# Roda da memória, porque a sincronização pode trocar este próprio arquivo.
if [ -z "$ABRIR_NA_MEMORIA" ]; then
  export ABRIR_NA_MEMORIA=1
  exec bash -c "$(cat "$0")" "$0" "$@"
fi

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0

aviso="$(
  if git pull --rebase --autostash -q >/dev/null 2>&1; then
    echo "Central sincronizada com o GitHub."
    bash .claude/hooks/atualizar-da-matriz.sh ao-abrir 2>/dev/null
  else
    echo "Aviso: não consegui puxar as novidades do GitHub. Rode git pull --rebase --autostash antes de mexer em arquivos e, se falhar de novo, explique à pessoa em linguagem simples."
  fi
  echo "Pessoa nesta sessão: $(git config user.name)"
)"

# Texto para JSON: escapa barras e aspas, e junta as linhas com \n.
texto="$(printf '%s' "$aviso" | tr '\t\r' '  ' | sed 's/\\/\\\\/g; s/"/\\"/g' | awk '{ printf "%s%s", (NR > 1 ? "\\n" : ""), $0 }')"
printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s","reloadSkills":true}}\n' "$texto"
