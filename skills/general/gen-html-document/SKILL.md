---
name: gen-html-document
description: >
  Generate or convert content into a polished, self-contained, vertically scrollable HTML document.
  Works with existing Markdown or analysis, or from a topic brief.
  Triggers: "HTMLで出力", "HTMLにして", "きれいなHTMLに", "make it HTML", "リッチなHTMLで"
argument-hint: "[theme-name]"
disable-model-invocation: true
allowed-tools: Read Write
---

# gen-html-document

Generate a polished, self-contained, vertically scrollable HTML document. If the current context contains existing material (agent output, Markdown, analysis results), render it faithfully. If there is no prior material, treat the user's request as a topic brief and generate appropriate content. Output must open in any browser with no external dependencies except Google Fonts.

## Step 1 — Parse arguments

`$ARGUMENTS` may contain an optional theme name.

- If a theme name is provided, skip theme selection and go to Step 3.
- If no theme name is provided, go to Step 2.

## Step 2 — Theme selection

Read ONLY the frontmatter block (`/*---` … `---*/`) from each file in `${CLAUDE_SKILL_DIR}/themes/` — do NOT read the full CSS body yet.

Present a table of available themes with their name, background color, and best use. Ask the user to choose a theme by number or name.

## Step 3 — Read the chosen theme CSS

Read the full content of `${CLAUDE_SKILL_DIR}/themes/<chosen-theme>.css`. Embed this CSS verbatim inside the output HTML's `<style>` block.

Determine which Google Fonts to load from the theme's `fonts:` frontmatter field. Build a single `@import` URL for those fonts (weights 400;500;600;700;800;900) and place the `@import` as the first line inside `<style>`.

## Step 4 — Build the HTML

### General rules

- Create one vertically scrollable document; do not create slides, presentation navigation, speaker notes, or slide-specific interactions.
- Produce a single self-contained `.html` file — no external JS or CSS links.
- Put all CSS in one `<style>` block (theme CSS plus document CSS).
- Put any required JavaScript in one `<script>` block at the end of `<body>`; avoid JavaScript unless the content requires it.
- Use Google Fonts via `@import url(...)` inside `<style>` only.
- Do not use external images or CDN links (Tailwind, Chart.js, etc.).
- Use `var(--bg)`, `var(--text-1)`, `var(--accent)`, etc. from the theme throughout.
- Japanese/Chinese text: use `font-family: var(--font-display, var(--font-sans))` where appropriate.
- Code blocks: use `<pre><code>` with background `var(--surface-2)`, monospace font, padding `1em`, border-radius `var(--radius-sm)`, and `overflow-x: auto`.
- Tables: use `border-collapse: collapse`; give `th` a `var(--surface-2)` background; use `1px solid var(--border)` borders and `0.6em 1em` padding.
- Preserve the structure and meaning of source material. Do not invent facts, figures, or quotes. When generating from a topic brief, use accurate content and do not invent specific statistics or citations unless clearly marked as illustrative placeholders.

### Document structure

Use semantic HTML and a readable single-column layout. Adapt the content to the following structure and styling, keeping all content in normal document flow so it scrolls vertically:

```html
<!doctype html>
<html lang="ja">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>{title}</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=...');
    /* theme CSS verbatim */
    *, *::before, *::after { box-sizing: border-box; }
    body {
      margin: 0;
      background: var(--bg);
      color: var(--text-1);
      font-family: var(--font-sans);
      font-size: 16px;
      line-height: 1.8;
      padding: 2rem 1rem;
    }
    .container { max-width: 780px; margin: 0 auto; }
    h1 {
      font-family: var(--font-display, var(--font-sans));
      font-size: 2rem; font-weight: 700;
      letter-spacing: var(--letter-tight, -.02em);
      margin: 2rem 0 1rem; color: var(--text-1);
    }
    h2 {
      font-size: 1.4rem; font-weight: 600; margin: 2rem 0 .75rem;
      padding-bottom: .4rem; border-bottom: 2px solid var(--accent);
      color: var(--text-1);
    }
    h3 { font-size: 1.1rem; font-weight: 600; margin: 1.5rem 0 .5rem; color: var(--text-2); }
    p { margin: .75rem 0; color: var(--text-2); }
    ul, ol { margin: .75rem 0 .75rem 1.5rem; color: var(--text-2); }
    li { margin: .3rem 0; }
    strong { color: var(--text-1); font-weight: 600; }
    a { color: var(--accent); text-decoration: underline; }
    blockquote {
      border-left: 4px solid var(--accent); padding: .75rem 1.25rem;
      margin: 1rem 0; background: var(--surface-2);
      border-radius: 0 var(--radius-sm) var(--radius-sm) 0;
      color: var(--text-2); font-style: italic;
    }
    pre {
      background: var(--surface-2); border: 1px solid var(--border);
      border-radius: var(--radius-sm); padding: 1em; overflow-x: auto; margin: 1rem 0;
    }
    code { font-family: var(--font-mono,'JetBrains Mono','Fira Code',monospace); font-size: .875em; }
    pre code { background: none; padding: 0; }
    :not(pre) > code {
      background: var(--surface-2); padding: .15em .4em;
      border-radius: 4px; font-size: .875em; color: var(--accent);
    }
    table { width: 100%; border-collapse: collapse; margin: 1rem 0; font-size: .9rem; }
    th {
      background: var(--surface-2); color: var(--text-1); font-weight: 600;
      text-align: left; padding: .6em 1em; border: 1px solid var(--border);
    }
    td { padding: .6em 1em; border: 1px solid var(--border); color: var(--text-2); }
    tr:nth-child(even) td { background: var(--bg-soft); }
    .tag {
      display: inline-block; background: var(--surface-2); color: var(--accent);
      border: 1px solid var(--border); border-radius: var(--radius-sm);
      padding: .2em .7em; font-size: .8rem; margin: .2em;
    }
    hr { border: none; border-top: 1px solid var(--border); margin: 2rem 0; }
    @media (max-width: 600px) {
      body { padding: 1rem; }
      table { display: block; overflow-x: auto; }
    }
  </style>
</head>
<body>
  <main class="container">
    <!-- converted or generated content here -->
  </main>
</body>
</html>
```

Map Markdown to semantic HTML:
- `#` → `<h1>`, `##` → `<h2>`, `###` → `<h3>`
- `**text**` → `<strong>text</strong>`
- `- item` → `<ul><li>`
- Fenced code → `<pre><code>`
- `> quote` → `<blockquote>`
- `---` → `<hr>`

## Step 5 — Write the file

Determine a sensible filename from the title (kebab-case, `.html` extension). Use the Write tool to save to the current working directory. Report the filename when done.
