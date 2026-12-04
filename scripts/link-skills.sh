#!/usr/bin/env bash
# Link a project's .agents/skills to the central SkillKit skills folder,
# so all AI tools (Antigravity, Codex, Claude Code, etc.) share one live copy.
#
# Usage: scripts/link-skills.sh <project-dir> [<project-dir> ...]
#
# Existing skill folders are moved (not deleted) to
# ~/Documents/AICoding/_backups/skills-<date>/<project>/ along with a diff report.

set -euo pipefail

SKILLKIT_SKILLS="$(cd "$(dirname "$0")/.." && pwd)/skills"
BACKUP_ROOT="${SKILLKIT_BACKUP_ROOT:-$HOME/Documents/AICoding/_backups}/skills-$(date +%Y-%m-%d)"

[ -d "$SKILLKIT_SKILLS" ] || { echo "SkillKit skills folder not found: $SKILLKIT_SKILLS" >&2; exit 1; }
[ $# -gt 0 ] || { echo "Usage: $0 <project-dir> [...]" >&2; exit 1; }

for project in "$@"; do
  project="$(cd "$project" && pwd)"
  name="$(basename "$project")"
  echo "== $name"

  for agent in .agents; do
    target="$project/$agent/skills"

    if [ -L "$target" ] && [ "$(readlink "$target")" = "$SKILLKIT_SKILLS" ]; then
      echo "   $agent/skills already linked"
      continue
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
      backup="$BACKUP_ROOT/$name/${agent#.}"
      mkdir -p "$(dirname "$backup")"
      [ -e "$backup" ] && backup="$backup-$(date +%H%M%S)"
      if [ -d "$target" ] && [ ! -L "$target" ]; then
        diff -rq -x .DS_Store "$SKILLKIT_SKILLS" "$target" \
          | sed "s|$SKILLKIT_SKILLS|skillkit|g; s|$target|project|g" > "$backup.diff.txt" || true
      fi
      mv "$target" "$backup"
      echo "   $agent/skills backed up to $backup"
    fi

    mkdir -p "$project/$agent"
    ln -s "$SKILLKIT_SKILLS" "$target"
    echo "   $agent/skills -> $SKILLKIT_SKILLS"
  done
done
