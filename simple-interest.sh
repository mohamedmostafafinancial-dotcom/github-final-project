#!/usr/bin/env bash
set -u

usage() {
  printf 'Usage: bash simple-interest.sh [PRINCIPAL ANNUAL_RATE_PERCENT YEARS]\n'
}

prompt() {
  printf '%s' "$1" >&2
  IFS= read -r "$2" || { printf '\nError: missing input.\n' >&2; exit 2; }
}

case $# in
  0)
    prompt 'Principal amount: ' principal
    prompt 'Annual interest rate (%): ' rate
    prompt 'Time in years: ' years
    ;;
  1)
    if [[ $1 == -h || $1 == --help ]]; then usage; exit 0; fi
    usage >&2; exit 2
    ;;
  3) principal=$1; rate=$2; years=$3 ;;
  *) usage >&2; exit 2 ;;
esac

# Limit input size and keep number conversion independent of system locale.
number='^[0-9]{1,6}([.][0-9]{1,4})?$'
for input in "$principal" "$rate" "$years"; do
  if [[ ! $input =~ $number ]]; then
    printf 'Error: enter non-negative decimal numbers, up to 6 digits before and 4 after the decimal point.\n' >&2
    exit 2
  fi
done

LC_ALL=C awk -v p="$principal" -v r="$rate" -v t="$years" 'BEGIN {
  printf "Simple interest: %.2f\n", p * t * r / 100
}'
