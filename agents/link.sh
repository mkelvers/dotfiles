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
  for s in "$@"; do link "$here/skills/$s" "$dir/$(basename "$s")"; done
}

skills ~/.claude/skills architecture diagnosing-bugs git playwright-cli typescript unslop workflow

skills ~/.codex/skills architecture diagnosing-bugs git playwright-cli typescript unslop workflow
skills ~/.codex/skills openai/openai-docs

skills ~/.config/opencode/skills git typescript

link "$here/AGENTS.md" ~/.claude/CLAUDE.md
link "$here/AGENTS.md" ~/.codex/AGENTS.md
