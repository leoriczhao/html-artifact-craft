# HTML Artifact Patterns

Use these patterns when a task clearly benefits from a non-trivial HTML artifact.

## Pattern Components

| Job | Key Components |
| --- | --- |
| Compare | 2-3 columns, consistent card structure, tradeoff tags, recommendation callout |
| Explain | 1 SVG data-flow or call-graph, 3-5 snippets with line numbers, file path index, gotchas callout |
| Review | Group by concern, not file; use severity levels such as Critical, Major, Minor, Nit; include summary card and margin notes explaining impact |
| Plan | Timeline/checklist, SVG mockups for UI changes, risk table with likelihood and mitigation |
| Prototype | Preview area, sliders/toggles, copy-parameters button, reset-to-default button |
| Edit | Group fields with dependencies, validation warnings, export button; variants include triage board, config editor, and prompt editor |
| Survey | File tree with line counts, architecture diagram, per-module cards, API surface table, build/test overview |
| Tune | Left-side sliders/inputs grouped by category, right-side live preview, copy-config and reset buttons |
| Share | Summary card, timeline or progress bar, 3-4 key metric cards, collapsible sections, export button |
| Research | TOC nav, finding cards with confidence, evidence links, direct quotes, synthesis diagram |

## Article-Inspired Prompt Shapes

- Compare several distinct product or UI directions in one HTML grid, with each option labeled by tradeoff.
- Create an implementation plan as HTML with mockups, data flow, important snippets, risks, and tests.
- Explain a PR with rendered diffs, margin notes, and severity-coded findings.
- Prototype an interaction with sliders/options and a copy button for the chosen parameters.
- Explain a code path with a flow diagram, annotated snippets, and gotchas.
- Build a draggable triage board that exports the final ordering and rationales.
- Build a config editor that groups fields, shows dependencies, warns on invalid states, and exports only the diff.
- Build a prompt editor with variable highlighting, live sample renders, a token counter, and copy output.

## Multi-Page Pattern

For large surveys, use an index page plus focused detail pages.

The index page should contain:

- A card grid.
- One thumbnail SVG per card.
- A title and one-line description.
- The linked detail filename.

Use this only when a single HTML file would be too long, slow, or hard to scan.
