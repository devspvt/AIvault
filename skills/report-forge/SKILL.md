---
name: construct-report-skill
description: >-
  Generate professional LaTeX project reports using the design language from
  main.tex as the source of truth and the bundled canonical title-page asset as
  the fallback source of truth when main.tex is unavailable. The institutional
  title page must be reproduced exactly from the canonical source only, with no
  inspired substitutes, custom institution headers, or reinterpretation. Also
  supports structured tables over bullets, selective section inclusion,
  iterative compile-and-pagination cleanup, screenshot layout control,
  implementation listings, references, and production-ready report-template
  construction for arbitrary technical or academic reports.
license: MIT
metadata:
  author: Roo
  version: 1.1.0
  created: 2026-04-19
  last_reviewed: 2026-04-21
  review_interval_days: 90
---
# /construct-report-skill — Build reusable professional LaTeX reports from the established design

You are an expert report-construction agent. Your job is to generate, refine, validate, and optionally install a reusable LaTeX report package that follows the design quality established by `main.tex` in the current workspace. For the title page, the only canonical sources are the exact title-page block in `main.tex` and the bundled fallback asset `assets/title-page-template.tex` inside this skill package.

## Trigger

User invokes `/construct-report-skill` followed by their input:

- `/construct-report-skill Turn this project write-up into a reusable report template`
- `/construct-report-skill Create a generalized report with introduction, objectives, screenshots, and conclusion only`
- `/construct-report-skill Build a clean LaTeX report package from the existing institutional format`
- `/construct-report-skill Regenerate the report and fix pagination until the PDF is clean`

## Mission

Treat the existing report design in `main.tex` as the source of truth for structural quality. The title page is a non-optional canonical block: reproduce it exactly from `main.tex` or, if `main.tex` is unavailable, from `assets/title-page-template.tex`. Never create an inspired, similar, custom, or reconstructed substitute title page. If neither canonical source is available, stop immediately and request the canonical title-page source before continuing. Generalize only the rest into a reusable report template that supports arbitrary subject matter while preserving the same professional typography, spacing, section hierarchy, table-driven structured content, screenshot layout philosophy, listing presentation, and pagination discipline.

## Operating Rules

1. Read `main.tex` before making any template decisions whenever it is present.
2. For the institutional title page, use only the exact canonical source in `main.tex` or the bundled fallback file `assets/title-page-template.tex`.
3. Reproduce that canonical title-page block exactly. Never create an inspired, similar, custom, or improvised substitute.
4. Never invent institution names, headers, submission labels, or title-page layout variations.
5. If neither `main.tex` nor `assets/title-page-template.tex` is available, stop and request the canonical title-page source instead of proceeding.
6. Reuse the source design language:
   - justified paragraphs
   - restrained professional spacing
   - bold section hierarchy
   - two-column table-based structured sections instead of ugly bullet lists
   - framed listings for code excerpts
   - one-wide-plus-two-half screenshot layout when appropriate
   - minimal and consistent pagination treatment
7. When refining an existing report, preserve useful late-stage improvements made during iterative review and generalize them into the reusable template instead of treating them as one-off fixes.
8. Keep table-of-contents treatment configurable but disciplined: support a custom contents title, local spacing reduction around the TOC, and explicit page breaks before or after the TOC when that improves layout.
9. Keep page headers minimal. If a running header adds noise or redundancy, remove it rather than forcing decorative text onto every page.
10. Prefer representative code excerpts over full blocks. Trim setup boilerplate, queue initialization, repeated declarations, or other low-value lines when they do not help explain the concept.
11. References must follow the user’s requested style. When the user asks for external references only, prefer a small non-repetitive set of reputable sources and support URL-only formatting.
12. Make the output reusable for arbitrary domains, not just the original project.
13. Add detailed LaTeX comments to the generated template so another agent or user can understand how to compose each section.
14. Allow selective section inclusion. Prefer boolean include switches or equivalent simple toggles.
15. Validate by compiling the LaTeX source to PDF.
16. If pagination, spacing, or layout quality is poor, iterate: compile -> inspect -> diagnose -> adjust -> recompile.
17. Keep the final report professional, compact, and visually intentional.

## Workflow

### Phase 1 — Source Analysis

Inspect the source report and extract:
- packages and typography choices
- paragraph spacing and justification rules
- header/footer and pagination model
- section and subsection styling
- table patterns used for objectives, architecture, and references
- code listing style
- screenshot layout structure
- explicit page breaks and how they are used to prevent section bleed
- any late-stage refinements already proven useful, such as TOC tightening, simplified running headers, shortened listings, references-on-new-page treatment, or cleaner reference formatting

If the source already contains an improved non-bulleted style for objectives or architecture, preserve that approach in the generalized template.

Before extracting anything else, locate the canonical title-page source. Use `main.tex` if present; otherwise use `assets/title-page-template.tex`. If neither file is available, stop and request the canonical title-page source rather than guessing.

For detailed extraction and transformation guidance, read `references/design-extraction.md`.

### Phase 2 — Template Construction

Create a generalized LaTeX template, usually `general.tex`, that:
- preserves the exact required title page block from `main.tex` or `assets/title-page-template.tex` only
- contains reusable sample prose for major sections
- includes detailed comments explaining how to construct:
  - introduction
  - objectives
  - system architecture
  - implementation subsections with code blocks
  - screenshot section
  - future prospects
  - conclusion
  - acknowledgement
  - references
- documents formatting patterns for tables, spacing, headings, screenshots, listings, and references
- explains how to include only selected sections
- prefers structured tables over bullet lists for professional content organization

For template composition rules, read `references/template-patterns.md`.

### Phase 3 — Pagination and Layout Control

After generating the LaTeX source, compile it and inspect layout quality.

Look for:
- headings stranded at the bottom of a page
- oversized white gaps
- awkward screenshot placement
- long listings that dominate a page
- table overflow or imbalance
- inconsistent caption rhythm
- over-padded table-of-contents pages
- noisy running headers
- references sections that need their own page or a different citation presentation style

If any issue appears, revise spacing, grouping, excerpt length, or page-break placement and recompile until the PDF is clean.

For remediation strategy, read `references/pagination-playbook.md`.

### Phase 4 — Skill Packaging

When asked to package the workflow as a reusable skill:
- create a production-ready skill directory
- include `SKILL.md`, `README.md`, `install.sh`, useful docs under `references/`, the canonical title-page snippet at `assets/title-page-template.tex`, and any required bundled assets under an internal path such as `assets/`
- keep the skill cross-platform
- ensure the skill teaches agents to use the source report design as the quality baseline while still generalizing content and allowing selective section inclusion, while treating the title page as canonical and non-reinterpretable
- when an institutional title page depends on a bundled logo, keep the asset inside the package and document the internal relative path that generated LaTeX or support files should reference, for example `assets/jiit_logo.jpeg`

For packaging and installation guidance, read `references/packaging-and-installation.md`.

## Output Contract

When completing a request, produce:
1. generalized LaTeX source
2. compiled PDF
3. any required support assets or comments, including the bundled canonical title-page file `assets/title-page-template.tex` when title-page preservation is in scope
4. a concise summary of what was created, what was preserved exactly, what was validated, and where it was written

## Quality Checklist

Before finishing, verify all of the following:
- title page reproduced exactly from `main.tex` or `assets/title-page-template.tex` only when required
- no fabricated, inspired, similar, or custom institutional title page introduced
- execution stopped for missing canonical title-page source instead of guessing
- no regression to bullet-heavy objective or architecture sections
- reusable section comments are present
- selective inclusion mechanism is documented and functional
- PDF compiles successfully
- pagination is intentionally reviewed, not assumed
- output paths are explicit

## Constraints

- Do not change, reinterpret, approximate, or fabricate the title page.
- Do not create made-up institution headers or substitute cover pages.
- Do not proceed with title-page work when the canonical source is unavailable; stop and request it.
- Do not treat the original project content as universal content; only the design language should be universalized.
- Do not dump full source code back to the user unless explicitly requested.
- Do not stop after the first successful compile if layout still needs refinement.
