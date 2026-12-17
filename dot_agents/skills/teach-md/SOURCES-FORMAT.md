# SOURCES.md Format

`./sources/*.md` are normalized source notes for material the user names: PDFs, papers, Markdown blog articles, and YouTube transcripts. They are the primary evidence for lessons and reference documents. Knowledge in lessons must come from these notes (or from sources recorded in `RESOURCES.md`), not from parametric memory.

## Layout and naming

- One note per source, at `./sources/<dash-case-slug>.md` (e.g. `./sources/attention-is-all-you-need.md`).
- If the slug already exists for a different source, append `-2`.
- Do not copy binary originals (PDFs, etc.). Record the original's path in frontmatter; store only the normalized text in `./sources/`.

## Frontmatter

```yaml
---
title: "Source title"
type: paper | article | video | pdf | other
locator: page | timestamp | none
retrieved: 2026-12-15
# Optional - include only what is known
authors: ["Author name"]
year: 2017
url: "https://..."                 # if fetched from a URL
original: "/abs/or/rel/path.pdf"   # if a local original exists
transcript: manual | auto | pasted # type: video only
---
```

Required keys: `title`, `type`, `locator`, `retrieved`.

## Body structure

```md
# <title>

## p.1
(text of page 1)

## p.2
...
```

- `locator: page` - place a `## p.<N>` heading at the start of each page.
- `locator: timestamp` - prefix each paragraph with `[mm:ss] ` or `[h:mm:ss] `, e.g. `[12:34] What is being said`. Always place a timestamp wherever there is a gap of 30 seconds or more. Collapse consecutive cues with identical text to one occurrence. Strip VTT tags such as `<...>`.
- `locator: none` - place the original Markdown/HTML body verbatim (preserving heading structure). Do not alter anything after the frontmatter.

## Creating notes by source type

### PDF and paper PDFs

`pdftotext` is installed (`/usr/bin/pdftotext`). Run:

```sh
pdftotext -layout <file.pdf> - | awk 'BEGIN{RS="\f"} {print "## p." NR "\n"; print $0}'
```

Place the output under `# <title>` (below the frontmatter) and set `locator: page`. If text cannot be extracted from the PDF, ask the user to provide the text.

### Markdown blog articles

- URL: fetch the body with the `read` tool, save it, and record `url` and `retrieved`.
- Local `.md`: copy the body verbatim and set `locator: none`.

### Papers (HTML)

Treat like a Markdown blog article. If only the abstract is obtainable, do not create a note; tell the user.

### YouTube

Do not assume automatic fetching: `yt-dlp` is not installed. Accepted input:

1. Text copied from YouTube's transcript panel (a timestamp line such as `0:00` followed by its text line).
2. A `.vtt` or `.srt` file supplied by the user.

Normalize either to `[mm:ss] text` form and set `transcript: pasted` (or `manual` for human-written captions, `auto` for automatic captions). If no transcript is available, do not create a note; ask the user to paste the caption text. Never fill in video content from memory.

## Rules

- A note's body contains only what the source says. Do not mix in the agent's own knowledge.
- Do not rewrite the body except to fix extraction errors.
- If a source cannot be obtained (paywall, no captions, etc.), do not create a note. Record the gap under `## Gaps` in `RESOURCES.md` and tell the user what is needed.
- Notes are for private study. Keep quotations in lessons short; do not republish a full note.

## Citing notes

- From lessons and reference docs, use relative links:
  - Page: `[Author Year, p.3](../sources/<slug>.md)`
  - Video: `[Title 12:34](../sources/<slug>.md)`
- From `RESOURCES.md` (workspace root), omit `../`: `sources/<slug>.md`.
