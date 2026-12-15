#!/usr/bin/env bash
# Traz as melhorias da matriz para esta central. Roda sozinho ao abrir a sessão (ao-abrir.sh)
# e quando a pessoa pede (geral-atualizar-da-matriz).
#
# O núcleo fica igual ao da matriz e o conteúdo da equipe fica como está, então nunca há conflito.
# Ou dá tudo certo, ou nada muda: a pasta só é alterada depois que o GitHub da equipe aceita o envio.
# O último commit recebido da matriz fica anotado em .claude/versao-da-matriz.
#
# Sem argumento: a pessoa pediu para atualizar. Se o núcleo foi mudado nesta central, para e avisa.
# trocar: segue mesmo que o núcleo tenha sido mudado aqui.
# ao-abrir: igual ao primeiro, mas, se algo impedir, manda sugerir a atualização só uma vez por semana.

# Roda da memória, porque a atualização pode trocar este próprio arquivo.
if [ -z "$ATUALIZAR_NA_MEMORIA" ]; then
  export ATUALIZAR_NA_MEMORIA=1
  exec bash -c "$(cat "$0")" "$0" "$@"
fi

MATRIZ="https://github.com/pedrommone/central-de-comando-scaffolding.git"
VERSAO=".claude/versao-da-matriz"
modo="$1"
export GIT_TERMINAL_PROMPT=0

# Deixa passar só o núcleo: tudo o que vem da matriz, menos o que é da equipe.
# Recebe uma lista de caminhos ou a saída de "git ls-tree -r" (o caminho vem depois do tab).
nucleo() {
  awk -F'\t' '
    $NF ~ /^(contexto|aprendizados|skills-instaladas)\.md$/ { next }
    $NF ~ /^entregas\// { next }
    $NF ~ /^\.claude\/skills\// && $NF !~ /^\.claude\/skills\/geral-/ { next }
    { print }'
}

desistir() {
  echo "Melhorias da matriz: $1 Nada mudou nesta pasta, e a central tenta de novo na próxima abertura."
  exit 0
}

# Há novidade na matriz, mas ela não entrou sozinha. $1 é o motivo.
pendente() {
  echo "Melhorias da matriz esperando para entrar: $total. Nada mudou nesta pasta. Motivo: $1"
  [ "$modo" = ao-abrir ] || exit 0
  lembrete="$(git rev-parse --git-dir)/lembrete-da-matriz"
  agora="$(date +%s)"
  ultimo="$(cat "$lembrete" 2>/dev/null)"
  case "$ultimo" in "" | *[!0-9]*) ultimo=0 ;; esac
  if [ $((agora - ultimo)) -ge 604800 ]; then
    echo "$agora" >"$lembrete"
    echo "Atenda primeiro o pedido da pessoa. Depois, sugira uma vez, com a ferramenta de perguntas: 'O modelo do Pedro tem melhorias novas. Quer que eu atualize a central agora?', com as opções 'Atualizar agora' e 'Outro dia'. Se ela aceitar, siga /geral-atualizar-da-matriz."
  else
    echo "A atualização já foi sugerida nos últimos 7 dias: não toque no assunto, a menos que a pessoa pergunte."
  fi
  exit 0
}

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
case "$(git remote get-url origin 2>/dev/null)" in
  "") exit 0 ;;
  *pedrommone/central-de-comando-scaffolding*) echo "Esta pasta é a própria matriz: não há o que atualizar."; exit 0 ;;
esac
[ "$(git symbolic-ref --short -q HEAD)" = main ] || desistir "a pasta não está na main."

url="$(git remote get-url matriz 2>/dev/null || echo "$MATRIZ")"
git fetch -q --no-tags "$url" main 2>/dev/null || desistir "não consegui consultar a matriz agora."
nova="$(git rev-parse FETCH_HEAD)"
antes="$(git rev-parse HEAD)"
marca="$(git show "$antes:$VERSAO" 2>/dev/null | sed -n 's/^commit: //p')"
if [ "$marca" = "$nova" ] || git merge-base --is-ancestor "$nova" "$antes"; then
  echo "Melhorias da matriz: a central já está em dia."
  exit 0
fi

# De onde esta central partiu: o commit anotado ou o do histórico, o que for mais novo.
base="$(git merge-base "$antes" "$nova")"
if git merge-base --is-ancestor "$marca" "$nova" 2>/dev/null && ! git merge-base --is-ancestor "$marca" "$base" 2>/dev/null; then
  base="$marca"
fi
total="$(git rev-list --count --no-merges "${base:+$base..}$nova")"

# O núcleo foi mudado nesta central? Vale para arquivo alterado, apagado ou criado com o mesmo nome de um novo.
if [ "$modo" != trocar ]; then
  [ -n "$base" ] || pendente "esta central não tem o histórico da matriz."
  mudados="$(
    {
      git diff --name-only --no-renames --diff-filter=MDT "$base" "$antes"
      git diff --name-only --no-renames --diff-filter=A "$base" "$antes" | while IFS= read -r arquivo; do
        daqui="$(git rev-parse -q --verify "$antes:$arquivo")"
        dela="$(git rev-parse -q --verify "$nova:$arquivo")" && [ "$daqui" != "$dela" ] && echo "$arquivo"
      done
    } | nucleo | sed 's/^/- /'
  )"
  if [ -n "$mudados" ]; then
    pendente "estes arquivos do núcleo foram mudados nesta central:
$mudados"
  fi
fi

# Monta a versão nova à parte, sem tocar na pasta: o que está aqui, com o núcleo da matriz e o commit anotado.
anotacao="$(git log -1 --format='commit: %H%ndata: %cs%nnovidade: %s' "$nova" | git hash-object -w --stdin)"
indice="$(git rev-parse --git-dir)/indice-da-matriz.$$"
trap 'rm -f "$indice" "$indice.lock"' EXIT
arvore="$(
  export GIT_INDEX_FILE="$indice"
  git read-tree "$antes" &&
  { [ -z "$base" ] || git ls-tree -r --name-only "$base" | nucleo | git update-index --force-remove --stdin; } &&
  git ls-tree -r "$nova" | nucleo | git update-index --add --replace --index-info &&
  git update-index --add --cacheinfo "100644,$anotacao,$VERSAO" &&
  git write-tree
)" 2>/dev/null
[ -n "$arvore" ] || pendente "não consegui montar a versão nova."
depois="$(git commit-tree "$arvore" -p "$antes" -p "$nova" -m "geral: núcleo atualizado da matriz ($(git rev-parse --short "$nova"))" 2>/dev/null)"
[ -n "$depois" ] || pendente "não consegui montar a versão nova."

# Confere se a pasta aceita a troca, envia para a equipe e só então troca aqui.
git update-index -q --refresh >/dev/null 2>&1
git read-tree -n -m -u "$antes" "$depois" 2>/dev/null || pendente "há arquivos do núcleo alterados e ainda não guardados."
git push -q origin "$depois:refs/heads/main" 2>/dev/null || {
  git fetch -q origin main 2>/dev/null && git merge-base --is-ancestor "$nova" origin/main 2>/dev/null &&
    desistir "um colega acabou de trazer as mesmas para a equipe."
  pendente "o GitHub da equipe não aceitou o envio."
}
git merge -q --ff-only "$depois" >/dev/null 2>&1 || {
  echo "Melhorias da matriz: já estão no GitHub da equipe, mas não nesta pasta. Rode git pull --rebase --autostash."
  exit 0
}

echo "A central acabou de receber melhorias do modelo do Pedro, já guardadas para a equipe toda:"
git log --no-merges --format='- %s' -n 10 "${base:+$base..}$nova"
[ "$total" -le 10 ] || echo "- e mais $((total - 10)) mudanças anteriores"
git diff --quiet "$antes" "$depois" -- CLAUDE.md || echo "O CLAUDE.md mudou: leia o arquivo de novo agora e siga a versão nova."
echo "Conte à pessoa, em uma frase simples, só o que muda para ela, e siga com o pedido dela."
