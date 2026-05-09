#!/usr/bin/env bash
set -euo pipefail

skill="${1:-html-artifact-craft/SKILL.md}"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

assert_contains() {
  local pattern="$1"
  rg -q "$pattern" "$skill" || fail "missing pattern: $pattern"
}

[[ -f "$skill" ]] || fail "missing skill file: $skill"

words="$(wc -w < "$skill")"
[[ "$words" -le 1000 ]] || fail "skill too long: ${words} words"

assert_contains '^name: html-artifact-craft$'
assert_contains '^description: Use when'
assert_contains '^## Artifact Job Gate$'
assert_contains '^## Artifact Contract$'
assert_contains '^## Use Markdown When$'
assert_contains '^## Article Prompt Shapes$'
assert_contains 'Do not use HTML just to make output prettier'
assert_contains 'HTML costs more tokens and is harder to diff'
assert_contains 'export/copy'
assert_contains 'single self-contained'
assert_contains 'readability, visualization, interaction, or sharing'
assert_contains 'draggable triage board'
assert_contains 'prompt editor'

printf 'html-artifact-craft skill checks passed (%s words).\n' "$words"
