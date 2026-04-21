# construct-report-skill

`construct-report-skill` is a reusable, cross-platform skill package for generating professional LaTeX reports from an existing source report design. It is built to preserve the structural quality of `main.tex` while generalizing the report body into a reusable template that can be adapted for arbitrary projects. The title page is locked to the canonical source only: agents must use the exact block from `main.tex` or the bundled fallback file `assets/title-page-template.tex`, with no substitutions or reinterpretation.

## What this skill does

This skill teaches an AI agent to:

- study an existing LaTeX report and extract its design language
- preserve the title page exactly when the task requires it, using only the canonical block from `main.tex` or `assets/title-page-template.tex`
- stop and request the canonical title-page source if neither canonical file is available
- never fabricate a similar, inspired, or custom institutional cover page
- generalize the rest of the report into a reusable LaTeX template
- preserve typography, spacing, section hierarchy, table styling, screenshot layout style, listing presentation, and pagination philosophy
- prefer structured table-driven sections over weak bullet-heavy formatting
- support selective section inclusion such as only introduction, objectives, screenshots, and conclusion
- compile the LaTeX source into a PDF and refine layout iteratively until the output is clean

## Package contents

- `SKILL.md` — primary skill instructions
- `install.sh` — cross-platform installer with auto-detection and dry-run support
- `assets/title-page-template.tex` — bundled canonical title-page block copied from `main.tex` for exact reuse when `main.tex` is unavailable
- `assets/jiit_logo.jpeg` — bundled JIIT logo asset referenced by the canonical title-page block and generalized report templates
- `references/design-extraction.md` — how to derive reusable formatting rules from an existing report
- `references/template-patterns.md` — generalized section-construction patterns and LaTeX guidance
- `references/pagination-playbook.md` — iterative layout cleanup guidance
- `references/packaging-and-installation.md` — packaging, validation, and install notes

## Canonical title-page enforcement

The institutional title page is not a design suggestion. It is a canonical block that must be reproduced exactly from one of these sources, in order of preference:

1. `main.tex` in the current workspace
2. `construct-report-skill/assets/title-page-template.tex` inside this skill package

Mandatory behavior:

- use the exact canonical block only
- do not create inspired, similar, alternative, or cleaned-up substitutes
- do not invent institution names, department headers, submission labels, or other cover-page text
- if neither canonical source is available, stop and request it instead of improvising
- keep the bundled logo reference consistent with `assets/jiit_logo.jpeg`

## Installation

### Automatic installation on the current machine

Run:

```bash
./construct-report-skill/install.sh
```

### Dry run

```bash
./construct-report-skill/install.sh --dry-run
```

### Force a platform target

```bash
./construct-report-skill/install.sh --platform universal
./construct-report-skill/install.sh --platform claude
./construct-report-skill/install.sh --platform cursor
./construct-report-skill/install.sh --platform copilot
./construct-report-skill/install.sh --platform windsurf
./construct-report-skill/install.sh --platform cline
./construct-report-skill/install.sh --platform gemini
./construct-report-skill/install.sh --platform kiro
./construct-report-skill/install.sh --platform trae
./construct-report-skill/install.sh --platform roo-code
./construct-report-skill/install.sh --platform goose
./construct-report-skill/install.sh --platform opencode
```

### Install to all detected supported targets

```bash
./construct-report-skill/install.sh --all
```

## Manual installation

Copy the `construct-report-skill` directory into one of the following locations:

- Universal: `~/.agents/skills/construct-report-skill`
- Claude Code: `~/.claude/skills/construct-report-skill`
- Cursor: `.cursor/rules/construct-report-skill`
- GitHub Copilot: `.github/skills/construct-report-skill`
- Windsurf: `.windsurf/rules/construct-report-skill`
- Cline: `.clinerules/construct-report-skill`
- Gemini CLI: `~/.gemini/skills/construct-report-skill`
- Kiro: `.kiro/skills/construct-report-skill`
- Trae: `.trae/rules/construct-report-skill`
- Roo Code: `.roo/rules/construct-report-skill`
- Goose: `~/.config/goose/skills/construct-report-skill`
- OpenCode: `~/.config/opencode/skills/construct-report-skill`

## Invocation examples

Once installed, open a new compatible agent session and invoke:

```text
/construct-report-skill Create a generalized report template from main.tex while preserving the title page exactly
```

```text
/construct-report-skill Build a report containing only introduction, objectives, screenshots, and conclusion
```

```text
/construct-report-skill Compile the template and fix pagination until the PDF is clean
```

## Recommended workflow

1. Keep the existing report source available in the workspace when possible.
2. Ask the agent to analyze the source report first.
3. Require exact title-page preservation if institution-specific formatting must remain unchanged.
4. Instruct the agent to use `main.tex` as the canonical title-page source, or `construct-report-skill/assets/title-page-template.tex` when `main.tex` is absent.
5. If neither canonical source is available, require the agent to stop and request it rather than inventing a substitute.
6. When the generalized template should use the bundled institutional logo, reference `assets/jiit_logo.jpeg` from within the skill package and mirror that relative path in any generated support files.
7. Ask for a reusable template output such as `general.tex`.
8. Require a compiled PDF such as `general.pdf`.
9. Require iterative pagination cleanup if layout looks weak.
10. Use the references in this package when you want deeper guidance on extraction, structure, or page-balance decisions.

## Validation expectations

A successful output from this skill should satisfy the following:

- source report studied before generalization
- title page reproduced exactly from `main.tex` or `assets/title-page-template.tex` only when required
- no fabricated, inspired, or substitute institutional title page introduced
- execution stops and requests the canonical source if it is missing
- professional non-bulleted objectives and architecture retained
- comments added for major report sections and formatting patterns
- selective section inclusion documented and implemented
- PDF compiles without fatal errors
- layout inspected and refined instead of assumed acceptable

## Compatibility notes

This package is shell-based for installation and is intended to be portable across macOS, Linux, and environments that support POSIX `sh`. The skill contents themselves are plain Markdown, documentation files, and bundled static assets, so the package is easy to copy, version, and distribute while keeping title-page resources self-contained. The canonical institutional title-page source ships inside the package so agents do not need to improvise when `main.tex` is absent.

## License

MIT
