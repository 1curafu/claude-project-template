#!/usr/bin/env bash
# Copy the Claude project template into a folder, fill the basic placeholders, append the chosen profiles to AGENTS.md
# and seed the Claude Code project memory. A file that was already there is never changed; a second run changes nothing.
# Usage: tools/new-project.sh <target folder> "<Project Name>" <profile[,profile…]> [owner language]
#   profiles: web ios android backend library data noncode
# In a repo made with GitHub's "Use this template", run it with that repo as the target folder: its files are filled in place.
set -euo pipefail

TEMPLATE="$(cd "$(dirname "$0")/.." && pwd -P)"
TARGET="${1:?target folder}"; NAME="${2:?project name}"; PROFILES="${3:?profile list}"; LANG_="${4:-Russian}"

# Check everything before the first file is written.
IFS=',' read -ra PROFS <<< "$PROFILES"
for p in "${PROFS[@]}"; do
  [[ -n "$p" && -f "$TEMPLATE/profiles/$p.md" ]] || { echo "unknown profile: '$p' (web ios android backend library data noncode)" >&2; exit 1; }
done

mkdir -p "$TARGET"; TARGET="$(cd "$TARGET" && pwd -P)"
IN_PLACE=0; [[ "$TARGET" == "$TEMPLATE" ]] && IN_PLACE=1
if (( IN_PLACE )) && git -C "$TARGET" remote get-url origin 2>/dev/null | grep -qE '/claude-project-template(\.git)?$'; then
  echo "this is the template itself; give another target folder" >&2; exit 1
fi

OURS=()  # files this run may fill: the ones it added, or all of them in a repo made from the template
while IFS= read -r rel; do
  dst="$TARGET/$rel"
  if (( IN_PLACE )); then OURS+=("$dst"); continue; fi
  if [[ -e "$dst" ]]; then echo "skip (exists): $rel"; continue; fi
  mkdir -p "$(dirname "$dst")"; cp "$TEMPLATE/$rel" "$dst"; OURS+=("$dst"); echo "add: $rel"
done < <(cd "$TEMPLATE" && { printf '%s\n' CLAUDE.md AGENTS.md .gitignore.example tools/chat-size.py; find docs reports -type f ! -name .DS_Store | sort; })

is_ours() { local f; for f in ${OURS[@]+"${OURS[@]}"}; do [[ "$f" == "$1" ]] && return 0; done; return 1; }

if ! is_ours "$TARGET/AGENTS.md"; then
  echo "AGENTS.md was already there: add the gates from profiles/ by hand if they are missing"
elif ! grep -q '^## Profile gates' "$TARGET/AGENTS.md"; then
  { printf '\n## Profile gates (from profiles/, referenced by "Quality gates" above)\n'
    for p in "${PROFS[@]}"; do printf '\n'; sed 's/^## /#### /; s/^# Profile:/### Profile:/' "$TEMPLATE/profiles/$p.md"; done
  } >> "$TARGET/AGENTS.md"
fi

# Fill the placeholders every project has; the rest stay as {{…}} for the first chat. Python, so any character in a name is safe.
export NAME PROFILES LANG_
fill() {
  python3 -I - "$@" <<'PY'  # -I: never import from the current folder
import datetime, os, sys
e = os.environ
values = {"PROJECT_NAME": e["NAME"], "PROFILE": e["PROFILES"], "OWNER_LANGUAGE": e["LANG_"], "DATE": datetime.date.today().isoformat(),
          "MAIN_BRANCH": "main", "INTEGRATION_BRANCH": "develop"}
for path in sys.argv[1:]:
    if not path.endswith(".md"): continue
    with open(path, encoding="utf-8") as f: old = new = f.read()
    for key, value in values.items(): new = new.replace("{{%s}}" % key, value)
    if new != old:
        with open(path, "w", encoding="utf-8") as f: f.write(new)
PY
}
(( ${#OURS[@]} )) && fill "${OURS[@]}"

# Seed the Claude Code project memory. Claude Code names the folder after the path, with "-" for every character but letters and digits.
MEM="$HOME/.claude/projects/$(printf '%s' "$TARGET" | LC_ALL=C sed 's/[^A-Za-z0-9]/-/g')/memory"
mkdir -p "$MEM"; SEEDED=()
for f in "$TEMPLATE"/memory-seed/*.md; do
  dst="$MEM/$(basename "$f")"
  if [[ -e "$dst" ]]; then echo "skip memory (exists): $(basename "$f")"; continue; fi
  cp "$f" "$dst"; SEEDED+=("$dst")
done
(( ${#SEEDED[@]} )) && fill "${SEEDED[@]}"
echo "memory: $MEM"

if [[ ! -e "$TARGET/.git" ]]; then git -C "$TARGET" init -q -b main; echo "git: initialised (main); create develop after the first commit"; fi
echo; echo "Left to fill:"; grep -ln '{{' "$TARGET/CLAUDE.md" "$TARGET/AGENTS.md" 2>/dev/null || true
