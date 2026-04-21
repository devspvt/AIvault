# Pagination Playbook

This guide documents the iterative process required to keep a LaTeX report visually clean after generalization.

## Core idea

A successful compile is not the same as a successful layout. The report should be reviewed for page balance, section separation, white-space discipline, and screenshot/listing behavior.

## Iterative loop

Always use this loop when refining a report template:

1. compile
2. inspect
3. diagnose
4. adjust
5. recompile

Repeat until the result looks intentional.

## Common pagination issues and fixes

### 1. Section bleed across pages

Symptoms:
- a section heading appears at the bottom of a page with little or no body text under it
- a subsection begins in an obviously cramped space

Fixes:
- insert a strategic `\clearpage` before a large section
- shorten the preceding content slightly
- move an oversized listing or image to a more appropriate location

### 2. Excessive white space

Symptoms:
- large empty areas at page bottoms or between blocks
- visibly uneven vertical rhythm

Fixes:
- remove unnecessary manual `\vspace`
- reduce image heights
- shorten code excerpts
- rebalance adjacent content
- rely on global spacing rules instead of repeated manual spacing hacks

### 3. Screenshot imbalance

Symptoms:
- side-by-side screenshots with mismatched heights
- a large empty area below a short image pair
- captions sitting awkwardly far from images

Fixes:
- use similar image heights for paired screenshots
- turn a problematic pair into stacked or single-image layout
- move screenshots to a fresh page if needed

### 4. Listings dominating the page

Symptoms:
- one code block occupies too much vertical space
- a subsection becomes mostly code with little narrative context

Fixes:
- reduce the excerpt to representative logic only
- split the explanation into shorter prose plus smaller listings
- use a different excerpt that demonstrates the concept more efficiently

### 5. Table imbalance

Symptoms:
- a structured table pushes too close to the bottom margin
- very long right-column descriptions create awkward block height

Fixes:
- tighten wording
- split the section intro from the table more cleanly
- move the section to a fresh page when the table is central and should remain visually intact

### 6. Overpadded TOC or references pages

Symptoms:
- the table-of-contents page looks too airy compared with the rest of the report
- references appear cramped onto a previous page or visually attached to the prior section

Fixes:
- reduce spacing locally around the TOC instead of changing document-wide spacing
- insert `\clearpage` before references when a clean section break improves readability
- shorten surrounding content slightly if the front matter feels bloated

### 7. Repetitive or low-value listings

Symptoms:
- a code block contains lines that merely initialize state already obvious from context
- the listing is taller than necessary and distracts from the actual algorithm or design point

Fixes:
- remove repetitive initialization boilerplate
- keep the excerpt centered on the concept being discussed
- push detail into prose when the code line itself teaches nothing new

## Preventive practices

- prefer concise prose over inflated filler paragraphs
- choose representative listings, not exhaustive ones
- use structured tables for categorized content
- keep screenshot groups intentional
- keep page-break decisions explicit in image-heavy or code-heavy sections
- use `\raggedbottom` to avoid forced stretching artifacts
- keep widow/orphan control enabled for professional page endings

## Acceptance standard

A report can be considered clean when:
- no major section heading is stranded
- no obvious white-space holes distract the reader
- screenshot and code sections feel balanced
- page breaks appear deliberate rather than accidental
