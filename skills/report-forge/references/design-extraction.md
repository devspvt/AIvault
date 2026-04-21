# Design Extraction Guide

This guide explains how to analyze an existing LaTeX report and extract a reusable design language from it without overfitting to the original subject matter.

## Primary objective

Treat the source report as a design reference, not as content that must be copied wholesale. The goal is to preserve the quality of structure and presentation while generalizing the body for arbitrary reports.

## Canonical title-page rule

The institutional title page is the exception to generalization. It must be reproduced exactly from the canonical source only. Valid canonical sources are:

1. `main.tex` in the active workspace
2. `assets/title-page-template.tex` bundled inside this skill package

Never create an inspired, similar, custom, cleaned-up, or reconstructed replacement title page. Never invent institution headers, department names, submission labels, or decorative variations. If neither canonical source is available, stop and request the canonical title-page source instead of proceeding.

## What to extract from the source report

When studying a source such as `main.tex`, identify the following. Before any extraction step, first confirm that you can access the canonical title-page source in `main.tex` or `assets/title-page-template.tex`.

### 1. Typography and page geometry

Capture:
- document class and point size
- page size and margins
- font packages
- line spacing model
- paragraph indentation and paragraph spacing
- justification strategy

These settings define the visual feel of the report and must remain stable in the generalized template unless there is a compelling reason to change them.

### 2. Heading hierarchy

Identify:
- section font size and weight
- subsection font size and weight
- spacing before and after headings
- numbering style

A reusable template should preserve the same hierarchy so the report feels like the original even when the content changes.

### 3. Header/footer and pagination philosophy

Look for:
- whether the report uses a header rule
- whether the page number is centered or aligned elsewhere
- whether the header is busy or minimal
- use of `\raggedbottom`, widow/orphan control, or explicit page breaks

This is not just style; it strongly affects pagination quality.

### 4. Structured section patterns

Distinguish between sections that are paragraph-driven and sections that are better expressed as tables.

A strong source report often contains professional replacements for bullet lists, such as:
- objectives in a two-column labeled table
- architecture components in a two-column responsibility table
- references in a centered numbered table

If the source already improves on bullet formatting, preserve that improvement in the generalized template.

### 5. Listing presentation

Record:
- code font size
- listing frame style
- line wrapping behavior
- spacing above and below listings

Implementation sections should usually use representative excerpts rather than full files so that page composition stays balanced.

### 6. Screenshot rhythm

Study how screenshots are arranged:
- single wide image for the most important demonstration
- side-by-side secondary images using minipages
- caption style and spacing

This layout rhythm is reusable across many report types.

## What not to copy literally

Do not hard-code project-specific body content into a generalized template. Generalize:
- subject matter
- component names
- implementation details
- future work points
- acknowledgements
- references

Only the required title page should remain exact when explicitly mandated, and it must come from the canonical source only. No substitutions are allowed.

## Extraction outcome

A good extraction process should produce:
- a concise list of formatting rules
- reusable macros for common table patterns
- section-level guidance comments
- optional include switches for selective report construction
- clear notes about pagination discipline

## Recommended analysis sequence

1. Read the entire source report.
2. Mark unchanged structural primitives such as fonts, margins, and headings.
3. Identify recurring professional patterns such as structured two-column tables.
4. Identify layout-sensitive regions such as screenshots and code listings.
5. Preserve required exact blocks, especially an institution-specific title page copied exactly from `main.tex` or `assets/title-page-template.tex`.
6. If the canonical title-page source is missing, stop and request it instead of guessing.
7. Rewrite the rest as generalized content plus instructional comments.
