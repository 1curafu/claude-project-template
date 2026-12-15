#!/usr/bin/env bash
# Copy the Claude project template into a folder, fill the basic placeholders, append the chosen profiles to AGENTS.md
# and seed the Claude Code project memory. Never overwrites an existing file.
# Usage: tools/new-project.sh <target folder> "<Project Name>" <profile[,profile…]> [owner language]
#   profiles: web ios android backend library data noncode
set -euo pipefail

TEMPLATE="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:?target folder}"; NAME="${2:?project name}"; PROFILES="${3:?profile list}"; LANG_="${4:-Russian}"
TODAY="$(date +%Y-%m-%d)"

mkdir -p "$TARGET"; TARGET="$(cd "$TARGET" && pwd)"

copy() {  # copy one template file unless the target already has it
  local rel="$1" dst="$TARGET/$1"
  if [[ -e "$dst" ]]; then echo "skip (exists): $rel"; return; fi
  mkdir -p "$(dirname "$dst")"; cp "$TEMPLATE/$rel" "$dst"; echo "add: $rel"
}

for rel in CLAUDE.md AGENTS.md .gitignore.example tools/chat-size.py \
  $(cd "$TEMPLATE" && find docs reports -type f | sort); do
  copy "$rel"
done

# Append the chosen profiles to AGENTS.md "Quality gates".
IFS=',' read -ra PROFS <<< "$PROFILES"
printf '\n## Profile gates (from profiles/, referenced by "Quality gates" above)\n' >> "$TARGET/AGENTS.md"
for p in "${PROFS[@]}"; do
  f="$TEMPLATE/profiles/$p.md"
  [[ -f "$f" ]] || { echo "unknown profile: $p (web ios android backend library data noncode)" >&2; exit 1; }
  { printf '\n'; sed 's/^# Profile:/### Profile:/; s/^## /#### /' "$f"; } >> "$TARGET/AGENTS.md"
done

# Fill the placeholders every project has; the rest stay as {{…}} for the first chat to fill.
for f in CLAUDE.md AGENTS.md docs/STATE.md docs/superpowers/plans/roadmap.md; do
  [[ -f "$TARGET/$f" ]] || continue
  sed -i.bak -e "s/{{PROJECT_NAME}}/$NAME/g" -e "s/{{DATE}}/$TODAY/g" -e "s/{{PROFILE}}/$PROFILES/g" \
    -e "s/{{OWNER_LANGUAGE}}/$LANG_/g" -e "s/{{MAIN_BRANCH}}/main/g" -e "s/{{INTEGRATION_BRANCH}}/develop/g" "$TARGET/$f"
  rm -f "$TARGET/$f.bak"
done

# Seed the Claude Code project memory (~/.claude/projects/<slug>/memory).
SLUG="$(printf '%s' "$TARGET" | tr '/.' '--')"
MEM="$HOME/.claude/projects/$SLUG/memory"
mkdir -p "$MEM"
for f in "$TEMPLATE"/memory-seed/*.md; do
  dst="$MEM/$(basename "$f")"
  if [[ -e "$dst" ]]; then echo "skip memory (exists): $(basename "$f")"; continue; fi
  sed "s/{{OWNER_LANGUAGE}}/$LANG_/g" "$f" > "$dst"
done
echo "memory: $MEM"

if [[ ! -d "$TARGET/.git" ]]; then git -C "$TARGET" init -q -b main; echo "git: initialised (main); create develop after the first commit"; fi
echo; echo "Left to fill:"; grep -rln '{{' "$TARGET/CLAUDE.md" "$TARGET/AGENTS.md" 2>/dev/null || true
