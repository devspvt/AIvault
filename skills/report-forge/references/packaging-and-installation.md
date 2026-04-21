# Packaging and Installation Guide

This guide explains how to package and install `construct-report-skill` as a reusable cross-platform skill.

## Required package files

A production-ready package should include at minimum:

- `SKILL.md`
- `README.md`
- `install.sh`
- documentation under `references/`
- `assets/title-page-template.tex` containing the canonical institutional title-page block

Optional additions may include:
- validation scripts
- exported examples
- assets or templates

If the generalized report format depends on a logo or similar visual identity element, bundle that file inside the package rather than relying on a workspace-level asset. For this skill package, the bundled logo path is `assets/jiit_logo.jpeg`. The canonical institutional title page must also be bundled as `assets/title-page-template.tex` so agents can reproduce it exactly even when `main.tex` is unavailable.

## Packaging expectations

The package should be self-contained and understandable without external context. The main skill file should define the workflow clearly, while the reference documents should hold deeper guidance so `SKILL.md` stays focused and usable. Static resources needed by generated templates, such as a title-page logo, should live under an internal directory like `assets/` and be referenced via package-relative paths. The canonical title-page snippet is not optional support material; it is a required source-of-truth asset and must be used verbatim.

## Canonical title-page packaging policy

For this skill package, agents must treat the institutional title page as canonical content, not as a style to imitate. Therefore:

- always include `assets/title-page-template.tex` in the package
- keep `assets/jiit_logo.jpeg` bundled and referenced consistently
- instruct agents to copy the title-page block exactly from `main.tex` or `assets/title-page-template.tex` only
- forbid substitutions, reinterpretation, made-up institution headers, and custom cover-page reconstruction
- require the agent to stop and request the canonical source if both canonical files are unavailable

## Cross-platform install strategy

The installer should:
- support auto-detection where possible
- allow explicit platform selection
- support dry-run behavior
- copy the entire skill directory to the destination skill path
- print the final installed location

## Supported target patterns

Common targets include:
- universal: `~/.agents/skills/`
- Claude Code: `~/.claude/skills/`
- Cursor: `.cursor/rules/`
- GitHub Copilot: `.github/skills/`
- Windsurf: `.windsurf/rules/` or user-level equivalent
- Cline: `.clinerules/`
- Gemini CLI: `~/.gemini/skills/`
- Kiro: `.kiro/skills/`
- Trae: `.trae/rules/`
- Roo Code: `.roo/rules/`
- Goose: `~/.config/goose/skills/`
- OpenCode: `~/.config/opencode/skills/`

## Installation policy for this skill

If the current environment exposes a universal skills path such as `~/.agents/skills/`, installation there is typically the safest default because it is broadly reusable across compatible tools.

## Post-install expectation

After installation, a user should be able to open a new compatible agent session and invoke:

`/construct-report-skill <request>`

## Validation before install

Before installing, confirm that:
- the skill directory is complete
- the generalized LaTeX template has been created
- the template compiles to PDF
- any bundled support assets required by the template are present at their documented internal paths, including `assets/title-page-template.tex` and `assets/jiit_logo.jpeg`
- the package documentation is present and coherent

Installation is the final step, not the first.
