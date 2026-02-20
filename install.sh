#!/bin/bash
# ============================================================
# Droid Superpowers — Installer
# Inspired by obra/superpowers, built natively for Factory Droid CLI
# ============================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color
BOLD='\033[1m'

echo ""
echo -e "${BLUE}${BOLD}⚡ Droid Superpowers — Installer${NC}"
echo -e "${BLUE}   Inspired by obra/superpowers${NC}"
echo ""

# ── Choose install location ──────────────────────────────────

echo -e "${BOLD}Where would you like to install?${NC}"
echo ""
echo "  1) Personal  (~/.factory)      — available in all projects"
echo "  2) Project   (./.factory)      — shared with teammates via git"
echo ""
read -p "Choose [1/2] (default: 1): " INSTALL_CHOICE

case "$INSTALL_CHOICE" in
  2)
    TARGET_DIR="./.factory"
    AGENTS_TARGET="./AGENTS.md"
    echo -e "${GREEN}Installing to project directory: ${TARGET_DIR}${NC}"
    ;;
  *)
    TARGET_DIR="$HOME/.factory"
    AGENTS_TARGET="$HOME/AGENTS.md"
    echo -e "${GREEN}Installing to personal directory: ${TARGET_DIR}${NC}"
    ;;
esac

# ── Check for existing files ─────────────────────────────────

if [ -d "$TARGET_DIR/droids" ] || [ -d "$TARGET_DIR/skills" ] || [ -d "$TARGET_DIR/commands" ]; then
  echo ""
  echo -e "${YELLOW}⚠  Existing .factory config detected.${NC}"
  echo "   This will ADD files to your existing setup (won't delete anything)."
  read -p "   Continue? [y/N]: " CONFIRM
  if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
  fi
fi

# ── Create directories ───────────────────────────────────────

echo ""
echo -e "${BOLD}Creating directories...${NC}"
mkdir -p "$TARGET_DIR/droids"
mkdir -p "$TARGET_DIR/commands"
mkdir -p "$TARGET_DIR/hooks"
mkdir -p "$TARGET_DIR/skills/brainstorming"
mkdir -p "$TARGET_DIR/skills/writing-plans"
mkdir -p "$TARGET_DIR/skills/subagent-driven-development"
mkdir -p "$TARGET_DIR/skills/systematic-debugging"
mkdir -p "$TARGET_DIR/skills/verification-before-completion"
mkdir -p "$TARGET_DIR/skills/using-git-worktrees"
mkdir -p "$TARGET_DIR/skills/tdd-workflow"
mkdir -p "$TARGET_DIR/docs/specs"
mkdir -p "$TARGET_DIR/docs/plans"

# ── Copy files ───────────────────────────────────────────────

echo -e "${BOLD}Installing droids (subagents)...${NC}"
cp "$SCRIPT_DIR/.factory/droids/"*.md "$TARGET_DIR/droids/"
echo "  ✓ spec-writer, plan-writer, task-executor, code-reviewer, debugger, verifier"

echo -e "${BOLD}Installing skills...${NC}"
for skill_dir in "$SCRIPT_DIR/.factory/skills/"*/; do
  skill_name=$(basename "$skill_dir")
  cp "$skill_dir/SKILL.md" "$TARGET_DIR/skills/$skill_name/SKILL.md"
  echo "  ✓ $skill_name"
done

echo -e "${BOLD}Installing slash commands...${NC}"
cp "$SCRIPT_DIR/.factory/commands/"*.md "$TARGET_DIR/commands/"
echo "  ✓ /brainstorm, /plan, /execute, /debug, /verify, /review, /worktree"

echo -e "${BOLD}Installing hooks...${NC}"
cp "$SCRIPT_DIR/.factory/hooks/"* "$TARGET_DIR/hooks/"
chmod +x "$TARGET_DIR/hooks/"*.sh 2>/dev/null || true
echo "  ✓ pre-edit-verify, post-edit-lint, post-bash-check"

# ── AGENTS.md ────────────────────────────────────────────────

if [ -f "$AGENTS_TARGET" ]; then
  echo ""
  echo -e "${YELLOW}⚠  AGENTS.md already exists at ${AGENTS_TARGET}${NC}"
  echo "   Superpowers AGENTS.md saved as AGENTS.superpowers.md"
  echo "   You may want to merge the two files manually."
  cp "$SCRIPT_DIR/AGENTS.md" "${AGENTS_TARGET%.md}.superpowers.md"
else
  cp "$SCRIPT_DIR/AGENTS.md" "$AGENTS_TARGET"
  echo -e "${BOLD}Installed AGENTS.md${NC}"
fi

# ── Enable custom droids ─────────────────────────────────────

SETTINGS_FILE="$HOME/.factory/settings.json"
if [ -f "$SETTINGS_FILE" ]; then
  if ! grep -q '"enableCustomDroids"' "$SETTINGS_FILE"; then
    echo ""
    echo -e "${YELLOW}Note: You may need to enable custom droids in Factory settings.${NC}"
    echo "  Run /settings in Droid → Experimental → Enable Custom Droids"
    echo "  Or add \"enableCustomDroids\": true to ~/.factory/settings.json"
  fi
else
  echo ""
  echo -e "${YELLOW}Note: Enable custom droids in Factory:${NC}"
  echo "  Run /settings in Droid → Experimental → Enable Custom Droids"
fi

# ── Done ─────────────────────────────────────────────────────

echo ""
echo -e "${GREEN}${BOLD}⚡ Droid Superpowers installed successfully!${NC}"
echo ""
echo -e "${BOLD}What's included:${NC}"
echo ""
echo "  ${BOLD}6 Custom Droids (Subagents):${NC}"
echo "    spec-writer     — Produces specs from brainstorm output"
echo "    plan-writer     — Breaks specs into implementation tasks"
echo "    task-executor   — Implements single tasks with TDD"
echo "    code-reviewer   — Two-stage review (correctness + quality)"
echo "    debugger        — 4-phase systematic debugging"
echo "    verifier        — Final verification gate"
echo ""
echo "  ${BOLD}7 Slash Commands:${NC}"
echo "    /brainstorm     — Start the design process"
echo "    /plan           — Create an implementation plan"
echo "    /execute        — Run subagent-driven development"
echo "    /debug          — Activate systematic debugging"
echo "    /verify         — Run full verification"
echo "    /review         — Trigger code review"
echo "    /worktree       — Set up isolated workspace"
echo ""
echo "  ${BOLD}7 Skills:${NC}"
echo "    brainstorming, writing-plans, subagent-driven-development,"
echo "    systematic-debugging, verification-before-completion,"
echo "    using-git-worktrees, tdd-workflow"
echo ""
echo "  ${BOLD}3 Hooks:${NC}"
echo "    pre-edit-verify — Enforces design-first workflow"
echo "    post-edit-lint  — Auto-formats after edits"
echo "    post-bash-check — Routes test failures to debugger"
echo ""
echo -e "${BOLD}Quick start:${NC} Open Droid and type ${GREEN}/brainstorm build a REST API for user auth${NC}"
echo ""
