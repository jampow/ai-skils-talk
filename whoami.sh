#!/usr/bin/env bash
set -euo pipefail

# Edite estes valores com suas informações.
NOME='Gianpaulo M. Soares (AKA Jam-Pow!)'
IDADE='41'
PROFISSAO='Dev Frontend'

# Adicione quantas curiosidades quiser: uma por linha, entre aspas.
CURIOSIDADES=(
  'Pai da Rosa e futuro pai da Bella'
  'Punk rocker \m/'
  'Viciado em factorio'
  'tty lover'
)

if ! command -v figlet >/dev/null 2>&1; then
  printf 'Erro: figlet não está instalado.\n' >&2
  exit 1
fi

cols=$(tput cols 2>/dev/null || printf '%s' "${COLUMNS:-80}")
rows=$(tput lines 2>/dev/null || printf '%s' "${LINES:-24}")

mapfile -t title_lines <<< "$(figlet 'Quem sou eu?')"
lines=("${title_lines[@]}" '' "Nome: $NOME" "Idade: $IDADE" "Profissão: $PROFISSAO" '' 'Curiosidades:')

for curiosidade in "${CURIOSIDADES[@]}"; do
  lines+=("- $curiosidade")
done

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

# Preenche o espaço abaixo do conteúdo e deixa o cursor na última linha.
bottom_padding=$(( rows - vertical_padding - ${#lines[@]} - 1 ))
(( bottom_padding < 0 )) && bottom_padding=0

for ((i = 0; i < bottom_padding; i++)); do
  printf '\n'
done
