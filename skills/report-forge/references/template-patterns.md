# Template Patterns Guide

This guide explains how to construct a generalized LaTeX report template that preserves the visual and structural quality of an existing source report.

## Core template principles

1. Preserve design language, not project specificity.
2. Keep the title page exact only by copying the canonical source from `main.tex` or `assets/title-page-template.tex` when it is in scope.
3. Prefer structured content over bullets for professional tone.
4. Keep comments detailed enough that another agent can extend the template confidently.
5. Support partial report construction through simple section toggles.

## Canonical title-page usage

When a report must preserve the institutional title page, do not design a fresh cover page and do not improvise. Copy the exact canonical block from `main.tex` or, if `main.tex` is unavailable, from `assets/title-page-template.tex`. If neither file is available, stop and request the canonical source. Never invent institution headers or substitute wording.

## Recommended section order

A generalized technical report usually follows this sequence:

1. Title page
2. Table of contents
3. Introduction
4. Objectives
5. System architecture
6. Implementation
7. Screenshots or results
8. Future prospects
9. Conclusion
10. Acknowledgement
11. References

This order mirrors the rhythm of many academic and technical project reports.

## Section construction patterns

### Introduction

Use compact justified paragraphs.

The introduction should:
- establish domain context
- describe why the problem matters
- narrow to the exact work being reported

Avoid bullets here.

### Objectives

Use a two-column table:
- left column: concise bold objective label
- right column: explanation of the objective

This is better than a bullet list because it gives each objective a clear semantic label and visual alignment.

### System architecture

Use the same two-column table pattern as objectives.

This creates continuity and allows component responsibilities to be scanned quickly.

### Implementation

Use subsection-based structure with short explanatory paragraphs followed by code listings.

For each subsection:
- name the component or feature
- explain its purpose briefly
- show a representative code excerpt
- keep the excerpt short enough to avoid distorting page flow
- trim boilerplate that does not help explain the underlying idea

Good trims include:
- repetitive queue or container initialization lines when the main logic is the loop body
- declarations already explained in surrounding prose
- extra setup code that only increases vertical length without adding insight

### Screenshots

A reliable pattern is:
- one wide centered screenshot first
- two half-width screenshots below using minipages

Use italicized captions and consistent vertical spacing.

### Future prospects

Prefer one concise paragraph describing realistic next steps.

### Conclusion

Use one compact paragraph summarizing achievements and significance.

### Acknowledgement

Keep brief and formal.

### References

Choose the reference style based on the user's instruction.

Preferred patterns:
- numbered structured table when consistency with the rest of the design matters
- URL-only rows when the user explicitly wants links without titles or commentary
- a small non-repetitive source set when the user dislikes repeated domains

When using external references for programming or CS reports, prefer reputable sources such as:
- cppreference
- Stack Overflow
- GeeksforGeeks
- official project docs or API docs
- one or two additional high-signal sources when needed

Do not keep repeated links from the same domain unless the user specifically wants depth from that source.

## Table of contents and running header patterns

When a report needs a lighter front matter page, a good pattern is:
- rename the TOC with `\renewcommand{\contentsname}{...}` when requested
- reduce local vertical spacing only around the TOC rather than globally
- keep the TOC on its own page if the surrounding layout benefits from it

Running headers should stay minimal. If a repeated header label adds no value, prefer removing it rather than filling the top margin with decorative text.

## Selective section inclusion

A reusable template should make partial reports easy.

Recommended approach:
- define boolean switches such as `\ifincludeintroduction`
- wrap each major section in its own conditional block
- set defaults to true
- allow users to disable sections at the top of the file

This works well for generating short reports such as:
- introduction + objectives + screenshots + conclusion
- architecture + implementation + references only

## Helpful reusable macros

Recommended helpers include:
- two-column structured table wrappers
- reference table wrappers
- placeholder image macro
- a title-page logo macro or variable that points to a bundled internal asset path such as `assets/jiit_logo.jpeg` while keeping the canonical title-page block itself unchanged

These reduce duplication and help maintain consistent styling across sections.

## Bundled logo asset guidance

If the reusable package ships with an institutional logo, keep that file inside the skill package so the template remains self-contained.

Recommended pattern:
- place the logo at `assets/jiit_logo.jpeg`
- preserve the canonical title-page block from `assets/title-page-template.tex` exactly when that block is required
- if a generalized template needs a documented helper path, define a reusable LaTeX macro such as `\newcommand{\InstitutionLogoPath}{assets/jiit_logo.jpeg}` near the top of the template without altering the canonical source block
- use `\includegraphics` through that macro in generalized support files, not as a reason to rewrite the canonical title-page snippet
- if support files or examples are added later, keep them aligned to the same internal relative asset path

This makes the packaged template portable and prevents accidental dependence on workspace-level image files.

## Commenting standard

Comments in the template should explain:
- why a section exists
- when to use it
- what formatting pattern to follow
- how to adapt it without breaking visual consistency

The comments should teach construction, not merely label blocks.
