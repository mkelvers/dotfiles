#!/bin/sh
# Symlink shared skills and instructions from this folder into each agent's config dir.
set -e
here=$(cd "$(dirname "$0")" && pwd)

link() { # target link
  mkdir -p "$(dirname "$2")"
  [ -L "$2" ] || [ ! -e "$2" ] || { echo "skip (exists, not a symlink): $2" >&2; return; }
  ln -sfn "$1" "$2"
}

skills() { # dir skill...
  dir=$1; shift
  for s in "$@"; do link "$here/skills/$s" "$dir/$s"; done
}

skills ~/.claude/skills context7-mcp playwright-cli typescript-design unslop codebase-design diagnosing-bugs domain-modeling improve-codebase-architecture improve-typescript-codebase research resolving-merge-conflicts

skills ~/.codex/skills codebase-design diagnosing-bugs domain-modeling improve-codebase-architecture improve-typescript-codebase openai-docs playwright-cli research resolving-merge-conflicts typescript-design unslop

skills ~/.config/opencode/skills git typescript-design

link "$here/AGENTS.md" ~/.claude/CLAUDE.md
link "$here/AGENTS.md" ~/.codex/AGENTS.md
