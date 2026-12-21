#!/usr/bin/env bash
# Comprueba la instalación con un proceso ficticio. No usa Claude ni gasta tokens.
set -uo pipefail
cd "$(dirname "$0")/.."
FALLAS=0
revisar() { if eval "$2" >/dev/null 2>&1; then echo "OK     $1"; else echo "FALTA  $1"; FALLAS=1; fi; }

revisar "Claude Code"  "command -v claude"
revisar "Node 20+"     "node -e 'process.exit(process.versions.node.split(\".\")[0] >= 20 ? 0 : 1)'"
revisar "Python 3.9+"  "python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))'"
revisar "bpmnlint"     "command -v bpmnlint"
for s in summarize-meeting human-gate bpmn-generator; do
  revisar "skill $s" "test -f '$HOME/.claude/skills/$s/SKILL.md'"
done
revisar "skill reunion-a-proceso-texto" "test -f .claude/skills/reunion-a-proceso-texto/SKILL.md"

if [ "$FALLAS" -ne 0 ]; then
  echo; echo "Falta algo. Ejecuta: bash .devcontainer/setup.sh"; exit 1
fi
echo
bash scripts/dibujar.sh ejemplos/pago-proveedores.json
