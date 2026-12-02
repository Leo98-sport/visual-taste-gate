#!/usr/bin/env bash
# ============================================================================
# visual-taste-gate installer
# Links (not copies) the skill into your agent's skill directory so a
# `git pull` keeps it up to date.
#
#   ./install.sh              # Claude Code
#   ./install.sh --codex      # Codex
#   ./install.sh --all-agents # both
#   ./install.sh --workbuddy  # WorkBuddy
#
# On Windows (Git Bash) it makes a real symlink, or a directory junction when
# symlinks are not permitted, and reports an older copied folder instead of
# skipping it silently.
# ============================================================================
set -euo pipefail

SKILL="visual-taste-gate"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_AGENTS=()

while [ $# -gt 0 ]; do
  case "$1" in
    --codex)     TARGET_AGENTS+=("codex"); shift ;;
    --workbuddy) TARGET_AGENTS+=("workbuddy"); shift ;;
    --all-agents) TARGET_AGENTS=("claude" "codex"); shift ;;
    *) TARGET_AGENTS+=("claude"); shift ;;
  esac
done

link_into() {
  local dest_dir="$1" label="$2"
  local dest="$dest_dir/$SKILL"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "  ! $label: an older copied folder exists at $dest"
    echo "    Remove it first if you want the linked version:"
    echo "      rm -rf \"$dest\" && ./install.sh"
    return 1
  fi

  mkdir -p "$dest_dir"
  # The skill dir is the repo's skills/ folder (multi-ecosystem layout).
  rm -rf "$dest"
  if ln -s "$SRC/skills/$SKILL" "$dest" 2>/dev/null; then
    echo "  + $label: linked $dest"
  else
    # Windows without developer mode: fall back to a junction (dir hardlink).
    if command -v cmd.exe >/dev/null 2>&1 &&
       cmd.exe //c "mklink /J \"$(cygpath -w "$dest")\" \"$(cygpath -w "$SRC/skills/$SKILL")\"" >/dev/null 2>&1; then
      echo "  + $label: junctioned $dest (Windows)"
    else
      echo "  x $label: could not link $dest"
      return 1
    fi
  fi
}

echo "Installing $SKILL from $SRC"

for agent in "${TARGET_AGENTS[@]}"; do
  case "$agent" in
    claude)
      link_into "$HOME/.claude/skills" "Claude Code" || true
      ;;
    codex)
      link_into "$HOME/.codex/skills" "Codex" || true
      ;;
    workbuddy)
      link_into "$HOME/.workbuddy/skills" "WorkBuddy" || true
      ;;
  esac
done

echo "Done. Ask your agent for a design critique, or say \"审美关卡\" / \"taste gate\"."
