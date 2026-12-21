#!/usr/bin/env bash
# Checks tools/new-project.sh in temporary folders; touches neither ~/.claude nor any real project.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
FAILED=0
check() { if eval "$2"; then echo "ok    $1"; else echo "FAIL  $1"; FAILED=1; fi; }
new() { HOME="$TMP/home" "$ROOT/tools/new-project.sh" "$@" > "$TMP/log" 2>&1; }
mkdir -p "$TMP/home"

NAME='Tom & Co / Test \1 | x'; P="$TMP/my_app two"
new "$P" "$NAME" web,backend; code=$?
check "a name with / & \\ and | works" '[[ $code -eq 0 ]] && grep -qF "**$NAME**" "$P/CLAUDE.md" && grep -qF "# $NAME" "$P/docs/STATE.md"'
check "both profiles are in AGENTS.md" '[[ $(grep -c "^### Profile:" "$P/AGENTS.md") -eq 2 ]]'
check "no branch, date or language placeholder is left" '! grep -rnE "\{\{(PROJECT_NAME|DATE|PROFILE|OWNER_LANGUAGE|MAIN_BRANCH|INTEGRATION_BRANCH)\}\}" "$P"'
check "no .DS_Store is copied" '[[ -z "$(find "$P" -name .DS_Store)" ]]'
SLUG="$(cd "$P" && pwd -P | sed "s/[^A-Za-z0-9]/-/g")"
check "memory lands in the folder Claude Code uses" '[[ -f "$TMP/home/.claude/projects/$SLUG/memory/MEMORY.md" ]]'
check "every memory note is in the index" 'for f in "$ROOT"/memory-seed/*.md; do n="$(basename "$f")"; [[ "$n" == MEMORY.md ]] || grep -qF "($n)" "$ROOT/memory-seed/MEMORY.md" || exit 1; done'
check "chat-size.py looks in the same folder" 'echo "{\"type\":\"assistant\",\"message\":{\"usage\":{\"input_tokens\":5}}}" > "$TMP/home/.claude/projects/$SLUG/a.jsonl"; (cd "$P" && HOME="$TMP/home" python3 tools/chat-size.py) | grep -q "baseline 5 "'

echo "my own line" >> "$P/AGENTS.md"; before="$(cat "$P/AGENTS.md" "$P/CLAUDE.md")"
new "$P" "$NAME" web,backend
check "a second run changes nothing" '[[ "$before" == "$(cat "$P/AGENTS.md" "$P/CLAUDE.md")" ]]'

mkdir -p "$TMP/old"; echo "keep {{DATE}} me" > "$TMP/old/CLAUDE.md"; new "$TMP/old" Old ios
check "an existing file is left alone" '[[ "$(cat "$TMP/old/CLAUDE.md")" == "keep {{DATE}} me" ]]'

mkdir "$TMP/cwd"; echo 'open("PWNED", "w"); from _datetime import *' > "$TMP/cwd/datetime.py"
(cd "$TMP/cwd" && new "$TMP/safe" Safe web)
check "a datetime.py in the current folder is not run" '[[ -f "$TMP/safe/CLAUDE.md" && ! -e "$TMP/cwd/PWNED" ]]'

new "$TMP/bad" Bad webb; code=$?
check "an unknown profile stops before anything is created" '[[ $code -ne 0 && ! -e "$TMP/bad" ]]'

models() { grep -oE '\*\*[A-Z][a-z]+ [0-9.]+( Neon)?\*\*' "$1" | sort -u; }
check "README and model-policy.md name the same model versions" 'diff <(models "$ROOT/README.md") <(models "$ROOT/docs/architecture/model-policy.md")'
RANKED='(Opus|Sonnet|Haiku|Fable|Astra|Sol) [0-9]+\.[0-9]+|Gemini [0-9]+ Neon'
check "the README ranking uses the same versions" 'R="$(sed -n "/^### Model ranking/,/^### Who is good/p" "$ROOT/README.md" | grep "^| " | sed "s/equal to Opus [0-9.]*//" | grep -oE "$RANKED" | sort -u)"; [[ -n "$R" && "$R" == "$(models "$ROOT/README.md" | tr -d "*")" ]]'
check "every file and link README names exists" 'python3 -I "$ROOT/tools/check-readme.py" "$ROOT"'

CLONE="$TMP/clone"; mkdir "$CLONE"; (cd "$ROOT" && tar -cf - --exclude .git --exclude .DS_Store .) | tar -xf - -C "$CLONE"
HOME="$TMP/home" "$CLONE/tools/new-project.sh" "$CLONE" Cloned web > "$TMP/log" 2>&1; code=$?
check "a repo made from the template is filled in place" '[[ $code -eq 0 ]] && grep -qF "**Cloned**" "$CLONE/CLAUDE.md" && grep -q "^### Profile: web" "$CLONE/AGENTS.md"'
git -C "$CLONE" remote add origin https://github.com/someone/claude-project-template.git
HOME="$TMP/home" "$CLONE/tools/new-project.sh" "$CLONE" Again web > "$TMP/log" 2>&1; code=$?
check "the template itself is refused" '[[ $code -ne 0 ]]'
exit $FAILED
