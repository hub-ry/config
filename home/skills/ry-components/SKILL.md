---
name: ry-components
description: Build plain-HTML editorial websites in Ryan Hubbart's visual style using his component registry, tokens, and WebGL photographic backgrounds. Use whenever building, restyling, or prototyping any website or demo for Ryan.
---

# ry/components

Framework-free HTML, CSS, and Web Components copied or linked directly into any project. Zero Tailwind or npm runtime dependency.

## Instant link (local dev)

When the local registry server is running (`npm run serve` in `~/github/components`, default `http://127.0.0.1:4321`), link straight into any `<head>` to put a page in Ryan's style immediately:

```html
<link rel="stylesheet" href="http://127.0.0.1:4321/r/plain.css">
<script defer src="http://127.0.0.1:4321/r/embed.js"></script>
```

Local machine-readable registry: `http://127.0.0.1:4321/r/index.json` and `http://127.0.0.1:4321/r/<name>.json`.

## Copy into a project (for deployment)

- Full bundle: `node ~/github/components/ui/install.mjs /path/to/site`
- Selective install (auto-resolves `requires`): `node ~/github/components/ui/install.mjs /path/to/site theme page-header rack spread metrics-table`
- Remote raw registry: `https://raw.githubusercontent.com/hub-ry/components/main/r/index.json`

## Components

| name | use | key class / element |
| --- | --- | --- |
| `theme` | light/dark tokens, reading column, links, footer | `.ry-light`, `.ry-dark`, `.ry-page`, `.ry-link` |
| `page-header` | left-aligned title + inline `/` nav | `.ry-head`, `aria-current="page"` |
| `plaster` | WebGL 2 photographic background (37 variants) | `<ry-plaster variant="ash-aperture">` |
| `rack` | equal 4:5 photo/clothing catalog grid | `.ry-rack`, `--columns` |
| `spread` | prose-left / proof-right editorial spread | `.ry-spread`, `.ry-spread-pair`, `.ry-spread-media` |
| `metrics-table` | tabular-nums benchmark/evaluation table | `.ry-metrics` |
| `filter-bar` | flat search/select filter bar + pagination | `.ry-filters`, `.ry-pager` |
| `callout` | flat 1px bordered note or aside | `.ry-callout` |
| `lemon-mark` | decorative inline lemon SVG | `<lemon-mark pose="0\|1\|2">` |

## Tokens & Rules

- **Light (default `.ry-light`):** Ash Aperture `#ebe9e4`, paper `#f3ede4`, surface `#fdfbf7`, ink `#1c1917`, muted `#42364f`, hairlines `#d4ccc0`, classic links `#0000ee` / visited `#191970`.
- **Dark (`.ry-dark`):** Midnight `#04082b`, paper `#12141a`, ink `#ece7df`, links `#7fa2ff`.
- **Type:** `"Times New Roman", Times, Georgia, serif` body (`62ch` measure), `Arial, sans-serif` captions, `tabular-nums` on data. `.ry-page` defaults to `565px`; override `--column-width` for multi-column pages.
- **Never add** rounded cards, pill badges, drop shadows, glassmorphism, gradient buttons, or cursor-chasing animations. Separate sections with `1px solid var(--rule)` hairlines and keep links underlined blue.
