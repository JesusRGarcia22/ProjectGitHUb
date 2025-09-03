#!/usr/bin/env bash
# Simple Interest Calculator
# Formula: I = P * R * T ; where R is annual percentage rate
set -euo pipefail

usage() {
  echo "Uso: $0 <principal P> <tasa anual R en %> <tiempo T en años>"
  echo "Ejemplo: $0 1000 5 2  # => Interés simple: 100.00"
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" || $# -ne 3 ]]; then
  [[ $# -ne 3 ]] && echo "Error: se requieren 3 parámetros." 1>&2
  usage
  exit 1
fi

P="$1"
R="$2"
T="$3"

# Validación numérica básica
re='^-?[0-9]+([.][0-9]+)?$'
for v in "$P" "$R" "$T"; do
  if ! [[ $v =~ $re ]]; then
    echo "Error: parámetros deben ser numéricos (se permiten decimales)." 1>&2
    exit 2
  fi
done

# Cálculo: I = P * (R/100) * T
interest=$(awk -v P="$P" -v R="$R" -v T="$T" 'BEGIN{ printf "%.2f", P*(R/100.0)*T }')
echo "Interés simple: $interest"
