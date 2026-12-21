#!/usr/bin/env bash
# Instala las skills de terceros en ~/.claude/skills, con versiones fijas.
# Se puede volver a ejecutar sin problema.
set -euo pipefail

SKILLS="$HOME/.claude/skills"
STIEGES_TAG="v4.0.0"
PM_SKILLS_COMMIT="9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef"
CLAUDE_SKILLS_COMMIT="40b19f35dbeb989f87fae219f700cbc7af635a61"
BPMNLINT_VERSION="12.2.0"

mkdir -p "$SKILLS"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# copiar_skill <repo> <commit> <ruta dentro del repo> <nombre>
copiar_skill() {
  local repo="$1" commit="$2" ruta="$3" nombre="$4" dir="$TMP/$4"
  echo "==> $nombre ($repo)"
  git init -q "$dir"
  git -C "$dir" remote add origin "https://github.com/$repo.git"
  git -C "$dir" fetch -q --depth 1 --filter=blob:none origin "$commit"
  git -C "$dir" checkout -q FETCH_HEAD -- "$ruta"
  test -f "$dir/$ruta/SKILL.md"
  rm -rf "${SKILLS:?}/$nombre"
  cp -r "$dir/$ruta" "$SKILLS/$nombre"
}

copiar_skill phuryn/pm-skills "$PM_SKILLS_COMMIT" pm-execution/skills/summarize-meeting summarize-meeting
copiar_skill alirezarezvani/claude-skills "$CLAUDE_SKILLS_COMMIT" engineering/human-gate/skills/human-gate human-gate

echo "==> bpmn-generator (Stieges/bpmn-generator $STIEGES_TAG)"
rm -rf "$SKILLS/bpmn-generator"
git -c advice.detachedHead=false clone -q --depth 1 --branch "$STIEGES_TAG" \
  https://github.com/Stieges/bpmn-generator.git "$SKILLS/bpmn-generator"
(cd "$SKILLS/bpmn-generator/scripts" && npm install --omit=dev --ignore-scripts --no-audit --no-fund)

echo "==> bpmnlint $BPMNLINT_VERSION"
npm install -g --ignore-scripts --no-audit --no-fund "bpmnlint@$BPMNLINT_VERSION"

echo
echo "Instalación terminada. Siguiente paso: bash scripts/probar.sh"
