#!/usr/bin/env bash
set -euo pipefail

if ! command -v figlet >/dev/null 2>&1; then
  printf 'Erro: figlet não está instalado.\n' >&2
  exit 1
fi

title=$(figlet 'Skills' | lolcat)
subtitle='Do básico ao avançado'

mapfile -t title_lines <<< "$title"
lines=("${title_lines[@]}" '' "$subtitle")

cols=$(tput cols 2>/dev/null || printf '%s' "${COLUMNS:-80}")
rows=$(tput lines 2>/dev/null || printf '%s' "${LINES:-24}")

vertical_padding=$(( (rows - ${#lines[@]}) / 2 ))
(( vertical_padding < 0 )) && vertical_padding=0

for ((i = 0; i < vertical_padding; i++)); do
  printf '\n'
done

for line in "${lines[@]}"; do
  width=${#line}
  horizontal_padding=$(( (cols - width) / 2 ))
  (( horizontal_padding < 0 )) && horizontal_padding=0
  printf '%*s%s\n' "$horizontal_padding" '' "$line"
done

bottom_padding=$(( rows - vertical_padding - ${#lines[@]} - 1 ))
(( bottom_padding < 0 )) && bottom_padding=0

for ((i = 0; i < bottom_padding; i++)); do
  printf '\n'
done
