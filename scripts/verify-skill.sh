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

# YAML frontmatter delimiters
assert_contains '^---$'

# Word count bounds
words="$(wc -w < "$skill")"
[[ "$words" -le 1200 ]] || fail "skill too long: ${words} words (max 1200)"
[[ "$words" -ge 200 ]] || fail "skill too short: ${words} words (min 200)"

# Frontmatter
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

# Decision tree
assert_contains 'Tiebreaker'
assert_contains 'default to Markdown'

# Pre-flight
assert_contains 'Environment'
assert_contains 'Differentiation'

# Contract
assert_contains 'export/copy'
assert_contains 'single self-contained'
assert_contains 'readability, visualization, interaction, or sharing'

# Patterns (spot-check key patterns exist)
assert_contains 'draggable'
assert_contains 'prompt editor'
assert_contains 'severity-coded'
assert_contains 'synthesis diagram'

# Accessibility and complexity
assert_contains 'Accessibility'
assert_contains 'Complexity cap'

printf 'html-artifact-craft skill checks passed (%s words).\n' "$words"
