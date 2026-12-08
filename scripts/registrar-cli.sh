#!/usr/bin/env bash
# Evidência do driver cli: roda um comando e grava comando, saída (stdout+stderr) e código de saída.
#
#   registrar NN-pessoa-o-que <comando> [args...]
#
# Grava em $QA_EVIDENCIAS (padrão: ../evidencias ao lado deste arquivo)/NN-pessoa-o-que.txt,
# mostra a saída na tela e devolve o mesmo código de saída do comando. Não sobrescreve evidência existente.
set -uo pipefail

[ $# -ge 2 ] || { sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 64; }
nome=$1; shift
dir=${QA_EVIDENCIAS:-$(dirname "$(realpath "$0")")/../evidencias}
mkdir -p "$dir"
arq="$dir/$nome.txt"
[ -e "$arq" ] && { echo "ERRO: $arq já existe; escolha outro número." >&2; exit 65; }

{
  echo "# quando: $(date '+%F %T %Z')"
  echo "# onde:   $(pwd)"
  printf '# comando:'; printf ' %q' "$@"; echo
  echo "# ----- saída (stdout e stderr) -----"
} > "$arq"

"$@" 2>&1 | tee -a "$arq"
code=${PIPESTATUS[0]}
echo "# ----- código de saída: $code -----" >> "$arq"
echo "[evidência: $(realpath "$arq") | código de saída: $code]"
exit "$code"
