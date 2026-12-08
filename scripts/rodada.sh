#!/usr/bin/env bash
# Pasta da rodada do teste às cegas. Nunca apaga nada: só cria e move.
#
#   rodada.sh nova <pasta> <N>            cria a estrutura da rodada N e arquiva a anterior em rodada<N-1>/
#   rodada.sh etapa <pasta> <N> <nome>    move relatorio.md para rodada<N>/relatorio-<nome>.md e cria um novo
#   rodada.sh proxima-evidencia <pasta>   mostra o próximo número livre em evidencias/ (NN-…)
set -euo pipefail

uso() { sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }
[ $# -ge 2 ] || uso
cmd=$1; pasta=$(realpath -m "$2")

proxima() {
  local max=0 n f
  if [ -d "$pasta/evidencias" ]; then
    for f in "$pasta"/evidencias/*; do
      [ -e "$f" ] || continue
      n=$(basename "$f" | grep -oE '^[0-9]+' || true)
      [ -n "$n" ] && [ $((10#$n)) -gt "$max" ] && max=$((10#$n))
    done
  fi
  printf '%02d\n' $((max + 1))
}

move_se_existe() { # origem destino
  if [ -e "$1" ]; then
    if [ -e "$2" ]; then echo "ERRO: $2 já existe; não sobrescrevo." >&2; exit 2; fi
    mv "$1" "$2"; echo "arquivado: $1 -> $2"
  fi
}

case "$cmd" in
  nova)
    [ $# -eq 3 ] || uso
    n=$3; ant=$((n - 1))
    mkdir -p "$pasta"
    if [ "$ant" -ge 1 ] && { [ -e "$pasta/relatorio.md" ] || [ -d "$pasta/evidencias" ] || [ -e "$pasta/logins.txt" ]; }; then
      mkdir -p "$pasta/rodada$ant"
      move_se_existe "$pasta/relatorio.md" "$pasta/rodada$ant/relatorio.md"
      move_se_existe "$pasta/evidencias" "$pasta/rodada$ant/evidencias"
      move_se_existe "$pasta/logins.txt" "$pasta/rodada$ant/logins.txt"
    fi
    mkdir -p "$pasta/evidencias" "$pasta/bin" "$pasta/rodada$n"
    [ -e "$pasta/logins.txt" ] || : > "$pasta/logins.txt"
    chmod 600 "$pasta/logins.txt"
    [ -e "$pasta/relatorio.md" ] || printf '# Relatório — rodada %s\n\n(em andamento)\n' "$n" > "$pasta/relatorio.md"
    echo "rodada $n pronta em $pasta (evidencias/, bin/, logins.txt 600, relatorio.md, rodada$n/ para os relatórios das etapas)"
    ;;
  etapa)
    [ $# -eq 4 ] || uso
    n=$3; nome=$4
    mkdir -p "$pasta/rodada$n"
    move_se_existe "$pasta/relatorio.md" "$pasta/rodada$n/relatorio-$nome.md"
    printf '# Relatório — rodada %s\n\n(em andamento)\n' "$n" > "$pasta/relatorio.md"
    echo "próxima evidência: $(proxima)"
    ;;
  proxima-evidencia)
    proxima
    ;;
  *) uso ;;
esac
