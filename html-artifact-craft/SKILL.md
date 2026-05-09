---
name: html-artifact-craft
description: Use when an output would be browsed rather than read linearly, plain Markdown would reduce understanding, and the user benefits from side-by-side comparison, visual structure, SVG diagrams, annotated code or diffs, interactive tuning, custom editing controls, exportable results, or easy link sharing.
---

# HTML Artifact Craft

## Overview

Use HTML artifacts when format changes the work: the user can read faster, compare options, inspect structure, interact with controls, export decisions, or share a link. Do not use HTML just to make output prettier.

HTML costs more tokens and is harder to diff. Use it when readability, visualization, interaction, or sharing outweigh that cost.

## Artifact Job Gate

Before choosing HTML, name the artifact's job:

| Job | Use HTML For |
| --- | --- |
| Compare | Options, tradeoffs, design directions, side-by-side variants |
| Explain | Architecture, data flow, code paths, research synthesis |
| Review | PRs, diffs, severity-coded findings, document annotations |
| Prototype | UI states, animations, layouts, responsive behavior |
| Edit | Tickets, JSON/YAML/config, prompts, datasets, annotations |
| Tune | Colors, easing, thresholds, prompts, game or system parameters |
| Share | Reports, plans, leadership updates, one-read explainers |

If the job is only "answer the question" or "list steps", use Markdown.

## Artifact Contract

Every HTML artifact should have:

1. A clear purpose in the title and first screen.
2. Visual hierarchy that helps scanning: sections, cards, tables, tabs, or diagrams.
3. The source context needed to trust the output: file names, PR scope, assumptions, or data origin.
4. A task-appropriate layout: grid for comparison, annotated diff for review, diagram plus snippets for explanation, form/editor for structured changes.
5. For interactive tools, an export/copy path back to Claude Code: copy prompt, copy JSON, copy Markdown, copy diff, or download data.

Default to a single self-contained HTML file with inline CSS and JS. Use external or local assets only when they are explicitly needed and stable.

## Use Markdown When

Use Markdown for:

- Short answers, command output, checklists, and simple sequential explanations.
- Git-tracked docs where readable diffs matter more than visual presentation.
- API/reference docs that users will copy, grep, or edit directly.
- Cases where the user asked for Markdown, a PR comment, or text to paste elsewhere.

## Patterns

| Need | Pattern |
| --- | --- |
| Compare approaches | Grid of cards, each labeled with its tradeoff |
| Explain code | SVG flow, annotated snippets, file path index |
| Review a PR | Render diff with margin notes and severity colors |
| Plan implementation | Sections for scope, data flow, mockups, risks, tests |
| Prototype design | Live preview with sliders and copy-parameters button |
| Edit structured data | Form or draggable board with validation and copy-diff |
| Research report | TOC, summary cards, evidence sections, diagrams |

## Example Prompt

```text
Create a single self-contained HTML artifact explaining this PR. Focus on the streaming/backpressure logic. Include an SVG data-flow diagram, the 3-4 most important code snippets with annotations, the actual diff grouped by concern, severity-coded review notes, and a copy-as-Markdown button for the final findings.
```

## Article Prompt Shapes

Use these shapes from Thariq's article when they match the job:

- Compare several distinct product or UI directions in one HTML grid, with each option labeled by tradeoff.
- Create an implementation plan as HTML with mockups, data flow, important snippets, risks, and tests.
- Explain a PR with rendered diffs, margin notes, and severity-coded findings.
- Prototype an interaction with sliders/options and a copy button for the chosen parameters.
- Explain a code path with a flow diagram, annotated snippets, and gotchas.
- Build a draggable triage board that exports the final ordering and rationales.
- Build a config editor that groups fields, shows dependencies, warns on invalid states, and exports only the diff.
- Build a prompt editor with variable highlighting, live sample renders, a token counter, and copy output.

## Common Mistakes

| Mistake | Fix |
| --- | --- |
| Styled Markdown in an HTML shell | Add layout, visual grouping, diagrams, or interaction. |
| HTML for a simple answer | Use Markdown. |
| Missing export from an editor | Add copy as prompt/JSON/Markdown/diff. |
| Unclear source context | Show files, data origin, assumptions, and scope. |
| Too much visual chrome | Keep styling quiet and make the content easier to inspect. |
| Huge unfocused diagrams | Diagram the decision or flow the user needs now. |

