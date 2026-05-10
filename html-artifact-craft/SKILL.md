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
3. The source context needed to trust the output: which files were read, total scope (lines / files analyzed), any files intentionally excluded, key assumptions made. For codebase surveys, include a data provenance footer stating the read scope (e.g., "Generated from reading all 26 headers and 22 source files").
4. A task-appropriate layout: grid for comparison, annotated diff for review, diagram plus snippets for explanation, form/editor for structured changes.
5. A path back to the source of truth. For interactive editors: an export/copy button (copy prompt, copy JSON, copy Markdown, copy diff, or download data). For reference artifacts (code explanations, codebase surveys, PR reviews): a data provenance note saying what was read and when. For comparison/planning artifacts: enough file paths and line numbers that the reader can verify claims in the original code.

Default to a single self-contained HTML file with inline CSS and JS. Use external or local assets only when they are explicitly needed and stable.

### Sizing: single page vs multi-page

Start with a single self-contained HTML file. Split into multiple interlinked pages when:

- The content exceeds ~1500 lines of HTML (becomes slow to load or scroll).
- The reader needs a "scan first, dive deep later" experience — different readers care about different sections (e.g., PM reads the overview, engineers read the architecture details).
- The job is a large codebase survey (40+ files) where per-module detail pages keep each file focused.

When splitting, follow the Thariq pattern (demo at <https://thariqs.github.io/html-effectiveness/>): an index page with a card grid, each card showing a thumbnail SVG + title + one-line description + the linked filename.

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
| Survey a codebase | File tree with line counts, SVG architecture diagram, per-module deep-dive cards, API surface table, build/test overview, roadmap timeline. For large codebases, split into an index page + per-module detail pages. |
| Research report | TOC, summary cards, evidence sections, diagrams |

## Example Prompt

```text
Create a single self-contained HTML artifact explaining this PR. Focus on the streaming/backpressure logic. Include an SVG data-flow diagram, the 3-4 most important code snippets with annotations, the actual diff grouped by concern, severity-coded review notes, and a copy-as-Markdown button for the final findings.
```

## Article Prompt Shapes

Use these shapes from Thariq's article ([The unreasonable effectiveness of HTML](https://x.com/trq212/status/2052809885763747935); interactive demo gallery at <https://thariqs.github.io/html-effectiveness/>) when they match the job:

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
| Missing data provenance in a reference artifact | Add a footer or note stating which files were read, total scope, and when the analysis was run. |
| Unclear source context | Show file paths, line numbers, data origin, assumptions, and scope — not just a summary. |
| Too much visual chrome | Keep styling quiet and make the content easier to inspect. Simple media queries for mobile readability are functional, not chrome — but avoid multi-breakpoint responsive frameworks for one-shot artifacts. |
| Huge unfocused diagrams | Diagram the decision or flow the user needs now. |
| Over-engineered responsive layout | A `@media` query to restack columns on narrow screens is functional. A full responsive system with hamburger menus and animated breakpoint transitions is over-design. One or two breakpoints max. |

