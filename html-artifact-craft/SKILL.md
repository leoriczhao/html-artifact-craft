---
name: html-artifact-craft
description: Use when an output would be browsed rather than read linearly, plain Markdown would reduce understanding, and the user benefits from side-by-side comparison, visual structure, SVG diagrams, annotated code or diffs, interactive tuning, custom editing controls, exportable results, or easy link sharing.
---

# HTML Artifact Craft

## Overview

Use HTML artifacts when format changes the work: the user can read faster, compare options, inspect structure, interact with controls, export decisions, or share a link. Do not use HTML just to make output prettier.

HTML costs more tokens and is harder to diff. Use it when readability, visualization, interaction, or sharing outweigh that cost.

Only invoke when the user's environment supports opening HTML files (IDE preview, file browser, desktop agent, or file-sharing context). In terminal-only, chat-bot, or API contexts, use Markdown.

## Artifact Decision Tree

Walk through in order. First match wins; no match → use Markdown.

1. **Interaction?** (sliders, inputs, drag, edit, copy) → HTML: Prototype, Edit, or Tune.
2. **Side-by-side comparison?** (tradeoffs, PR review, A/B options) → HTML: Compare or Review.
3. **Explain a system or structure?** (architecture, data flow, codebase survey) → HTML: Explain or Survey.
4. **Stakeholder deliverable?** (report, plan, leadership update) → HTML: Share or Research. But if under ~500 words, use Markdown.
5. **None matched?** → Use Markdown.

**Tiebreaker:** When unsure, default to Markdown. An unnecessary HTML artifact costs more than a missed HTML opportunity.

## Pre-Flight Checklist

Before writing an HTML artifact, verify:

1. **Environment:** Can the user open HTML? (IDE preview, desktop, file-sharing → yes. Terminal, CI, chat-bot, API → use Markdown.)
2. **Value:** Does the visual or interactive benefit exceed the extra tokens and time cost?
3. **Differentiation:** Does the artifact do at least one thing Markdown cannot (diagram, side-by-side layout, interaction, export)?
4. **Scale:** Would Markdown cover it in under 30 seconds of reading? If yes, use Markdown.
5. **Nature:** Deliverable or conversation beat? Artifacts suit deliverables; beats suit inline Markdown.

If "no" on any of 1-3, use Markdown.

## Artifact Contract

Every HTML artifact must satisfy:

1. **Clear purpose** in the title and visible on the first screen.
2. **Visual hierarchy** that aids scanning: sections, cards, tables, tabs, or diagrams — not a wall of text.
3. **Source context** so the reader can trust the output: which files were read, total scope, files excluded, key assumptions. Scale provenance: a one-line note for small artifacts, a detailed footer for surveys (e.g., "Generated from reading all 26 headers and 22 source files").
4. **Task-appropriate layout:** grid for comparison, annotated diff for review, diagram-plus-snippets for explanation, form/editor for structured changes.
5. **Path back to source:** Editors need an export/copy button (copy prompt, JSON, Markdown, diff, or download). Reference artifacts need a provenance note. Comparison/planning artifacts need file paths and line numbers.

Default to a single self-contained HTML file with inline CSS and minimal JS. Use external or local assets only when explicitly needed and stable.

### Accessibility and complexity

- **Accessibility:** Body text contrast ≥ 4.5:1, body font ≥ 14px (code ≥ 12px), keyboard-reachable interactive elements, semantic HTML over div-only layouts.
- **Complexity cap:** Most effective artifacts are 150-400 lines. Over 600 lines → split or simplify. Avoid frameworks, routers, or state managers; vanilla JS event listeners suffice.

### Sizing: single page vs multi-page

Start with a single self-contained HTML file. Split into multiple interlinked pages when:

- Content exceeds ~1500 lines (slow to load or scroll).
- Different readers care about different sections (e.g., PM reads overview, engineers read architecture details).
- The job is a large codebase survey (40+ files) where per-module detail pages keep each file focused.

When splitting, follow the Thariq pattern (demo at <https://thariqs.github.io/html-effectiveness/>): an index page with a card grid, each card showing a thumbnail SVG + title + one-line description + linked filename.

## Patterns

Each pattern maps a job to a concrete structure. Use the "Key Components" column as a checklist.

| Job | Pattern | Key Components |
| --- | --- | --- |
| **Compare** | Side-by-side card grid with tradeoff labels | 2-3 columns, consistent card structure, tradeoff tags, recommendation callout |
| **Explain** | SVG diagram + annotated snippets + file index | 1 SVG (data-flow or call-graph), 3-5 snippets with line numbers, file path index, "Gotchas" callout |
| **Review** | Diff grouped by concern with severity-coded notes | Group by concern (not file), severity: 🔴Critical 🟠Major 🟡Minor ⚪Nit, summary card, margin notes explaining impact |
| **Plan** | Structured sections: scope, data flow, mockups, risks, tests | Timeline/checklist, SVG mockups for UI changes, risk table with likelihood + mitigation |
| **Prototype** | Live preview with controls and export | Preview area, sliders/toggles, copy-parameters and reset-to-default buttons |
| **Edit** | Form, draggable board, or editor with validation + copy-diff | Field grouping with dependencies, validation warnings, export button. Variants: triage board (drag-to-rank), config editor (grouped fields), prompt editor (variable highlighting + token counter) |
| **Survey** | File tree, SVG architecture diagram, per-module cards, API table, build/test overview | File tree with line counts, SVG architecture diagram, per-module cards, API surface table, build/test overview. For 40+ files, split into index + detail pages |
| **Tune** | Parameter panel + live preview + export | Left: sliders/inputs grouped by category. Right: live preview. Copy-config and reset buttons |
| **Share** | Executive summary + metrics grid + collapsible details | Summary card, timeline/progress bar, 3-4 key metric cards, collapsible sections, export button |
| **Research** | TOC, finding cards with confidence, evidence, synthesis diagram | TOC nav, summary card per finding with confidence (High/Medium/Low), direct quotes + source links, synthesis diagram |

## Use Markdown When

Use Markdown for:

- Short answers, command output, checklists, and simple sequential explanations.
- Git-tracked docs where readable diffs matter more than visual presentation.
- API or reference docs that users will copy, grep, or edit directly.
- Cases where the user explicitly asked for Markdown, a PR comment, or text to paste elsewhere.

## Example Prompt

```text
Create a single self-contained HTML artifact explaining this PR. Focus on the streaming/backpressure logic. Include an SVG data-flow diagram, the 3-4 most important code snippets with annotations, the actual diff grouped by concern, severity-coded review notes, and a copy-as-Markdown button for the final findings.
```

## Common Mistakes

| Mistake | Fix |
| --- | --- |
| Styled Markdown in an HTML shell | Add layout, visual grouping, diagrams, or interaction. |
| HTML for a simple answer | Use Markdown. |
| Missing export from an editor | Add copy as prompt/JSON/Markdown/diff. |
| Missing or overbuilt data provenance | Match provenance detail to artifact complexity: one-line note for small artifacts, detailed footer for surveys. |
| Unclear source context | Show file paths, line numbers, data origin, assumptions, and scope — not just a summary. |
| Too much visual chrome | Keep styling quiet. Simple media queries for mobile readability are functional, not chrome. |
| Huge unfocused diagrams | Diagram the specific decision or flow the user needs now. |
| Over-engineered layout or JS | One or two breakpoints max. Vanilla JS only — no frameworks, routers, or state managers. |
