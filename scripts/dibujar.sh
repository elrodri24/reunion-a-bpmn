#!/usr/bin/env bash
# Uso: bash scripts/dibujar.sh <proceso.json>
# Dibuja con bpmn-generator en modo estricto y valida con bpmnlint.
set -euo pipefail
cd "$(dirname "$0")/.."

ENTRADA="${1:?Uso: bash scripts/dibujar.sh <proceso.json>}"
ENTRADA="$(realpath "$ENTRADA")"
NOMBRE="$(basename "$ENTRADA" .json)"
SALIDA="$PWD/salidas/$NOMBRE"
mkdir -p salidas

(cd "$HOME/.claude/skills/bpmn-generator/scripts" && node bpmn/pipeline.js "$ENTRADA" "$SALIDA" --strict)

echo
echo "Dibujo: salidas/$NOMBRE.bpmn y salidas/$NOMBRE.svg"
echo "Validando con bpmnlint..."
bpmnlint "salidas/$NOMBRE.bpmn" && echo "bpmnlint: sin errores"
