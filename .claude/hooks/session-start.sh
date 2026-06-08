#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

SKILL_DIR="$HOME/.claude/skills/agent-skill-creator"

if [ ! -d "$SKILL_DIR/.git" ]; then
  git clone https://github.com/FrancyJGLisboa/agent-skill-creator.git "$SKILL_DIR"
else
  git -C "$SKILL_DIR" pull --ff-only 2>/dev/null || true
fi

sh "$SKILL_DIR/install.sh"
