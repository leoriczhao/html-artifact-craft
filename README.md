# HTML Artifact Craft

`html-artifact-craft` is a Codex/Claude skill for deciding when to use a standalone HTML artifact instead of Markdown, then shaping that artifact around the job it needs to do: compare, explain, review, prototype, edit, tune, or share.

It is inspired by Thariq Shihipar's article, "Using Claude Code: The Unreasonable Effectiveness of HTML":

https://x.com/trq212/status/2052809885763747935

## Install

Copy the skill folder into your agent skills directory:

```bash
cp -R html-artifact-craft ~/.agents/skills/
```

For Claude Code:

```bash
cp -R html-artifact-craft ~/.claude/skills/
```

For a project-local Claude Code install:

```bash
mkdir -p .claude/skills
cp -R html-artifact-craft .claude/skills/
```

For Codex:

```bash
cp -R html-artifact-craft ~/.codex/skills/
```

## Verify

```bash
bash scripts/verify-skill.sh
```
