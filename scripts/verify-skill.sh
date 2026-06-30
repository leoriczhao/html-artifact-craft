#!/usr/bin/env bash
set -euo pipefail

skill="${1:-html-artifact-craft/SKILL.md}"
patterns="html-artifact-craft/references/html-patterns.md"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

assert_contains() {
  local pattern="$1"
  grep -Eq "$pattern" "$skill" || fail "missing pattern: $pattern"
}

assert_file_contains() {
  local file="$1"
  local pattern="$2"
  grep -Eq "$pattern" "$file" || fail "missing pattern in $file: $pattern"
}

assert_utf8_no_bom_lf() {
  local file="$1"

  iconv -f UTF-8 -t UTF-8 "$file" >/dev/null || fail "not valid UTF-8: $file"

  local prefix
  prefix="$(head -c 3 "$file" | od -An -tx1 | tr -d ' \n')"
  [[ "$prefix" != "efbbbf" ]] || fail "file has UTF-8 BOM: $file"

  if LC_ALL=C grep -n $'\r' "$file" >/dev/null; then
    fail "file has CRLF line endings: $file"
  fi

  if perl -Mopen=:std,:encoding\(UTF-8\) -ne 'exit 1 if /\x{FFFD}|\x{9225}|\x{00E2}\x{20AC}/' "$file"; then
    :
  else
    fail "file has mojibake or replacement characters: $file"
  fi
}

[[ -f "$skill" ]] || fail "missing skill file: $skill"
[[ -f "$patterns" ]] || fail "missing patterns reference: $patterns"

while IFS= read -r file; do
  assert_utf8_no_bom_lf "$file"
done < <(find . -type f \( -name '*.md' -o -name '*.sh' -o -name '.editorconfig' -o -name '.gitattributes' \) -not -path './.git/*' | sort)

if perl -ne 'exit 1 if /[^\x00-\x7F]/' "$skill"; then
  :
else
  fail "skill file must stay ASCII-only: $skill"
fi

# Word count bounds
words="$(wc -w < "$skill")"
[[ "$words" -le 1200 ]] || fail "skill too long: ${words} words (max 1200)"
[[ "$words" -ge 200 ]] || fail "skill too short: ${words} words (min 200)"

# YAML frontmatter and metadata
assert_contains '^---$'
assert_contains '^name: html-artifact-craft$'
assert_contains '^description: Use when'

# Section headers
assert_contains '^## Overview$'
assert_contains '^## Artifact Decision Tree$'
assert_contains '^## Pre-Flight Checklist$'
assert_contains '^## Artifact Contract$'
assert_contains '^## Patterns$'
assert_contains '^## Use Markdown When$'
assert_contains '^## Example Prompt$'
assert_contains '^## Common Mistakes$'

# Core philosophy
assert_contains 'Do not use HTML just to make output prettier'
assert_contains 'HTML costs more tokens and is harder to diff'
assert_contains 'default to Markdown'

# Pre-flight and contract
assert_contains 'Environment'
assert_contains 'Differentiation'
assert_contains 'export/copy'
assert_contains 'single self-contained'
assert_contains 'readability, visualization, interaction, or sharing'

# Patterns and external reference
assert_contains 'references/html-patterns.md'
assert_contains 'severity-coded'
assert_contains 'synthesis diagram'
assert_file_contains "$patterns" 'draggable triage board'
assert_file_contains "$patterns" 'prompt editor'
assert_file_contains "$patterns" 'synthesis diagram'

# Accessibility and complexity
assert_contains 'Accessibility'
assert_contains 'Complexity cap'

printf 'html-artifact-craft skill checks passed (%s words).\n' "$words"
