#!/bin/bash

# install-skills.sh
# Installs Alen's standard skill set for new development projects.
# Targets Claude Code only, project scope, using symlinks (default).
# Usage: bash install-skills.sh            # install the skill set
#        bash install-skills.sh --update   # update installed project skills

set -e

SKILLS=(
  "https://github.com/jakubkrehel/make-interfaces-feel-better|make-interfaces-feel-better"
  "https://github.com/anthropics/skills|frontend-design"
  "https://github.com/vercel-labs/agent-skills|vercel-react-best-practices"
  "https://github.com/remotion-dev/skills|remotion-best-practices"
  "https://github.com/shadcn/ui|shadcn"
)

SKILLS_CLI="skills@latest"

if [[ "${1:-}" == "--update" ]]; then
  echo ""
  echo "🔄 Updating project skills..."
  echo ""
  bunx "$SKILLS_CLI" update -p -y
  exit $?
fi

echo ""
echo "🔧 Installing dev skills..."
echo ""

INSTALLED=0
FAILED=0

for entry in "${SKILLS[@]}"; do
  REPO="${entry%%|*}"
  SKILL="${entry##*|}"

  echo "→ Installing $SKILL..."
  if bunx "$SKILLS_CLI" add "$REPO" --skill "$SKILL" -a claude-code -a universal -y; then
    echo "  ✓ $SKILL installed"
    INSTALLED=$((INSTALLED + 1))
  else
    echo "  ✗ Failed to install $SKILL"
    FAILED=$((FAILED + 1))
  fi
  echo ""
done

echo "Done. $INSTALLED installed, $FAILED failed."
echo ""
