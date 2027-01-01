# LEN — DJ press kit

One-page electronic press kit, served by GitHub Pages.
Edit `index.html` and commit; the site updates within a minute or two.

## Keeping it current

In `index.html`, near the bottom:
- `vids`: the sets in the Watch section, best first.
- `upcoming`: next gigs. Leave it empty to hide the box.
- `gigs`: past gigs, with an optional `'Mon YYYY'` date.

Web images live in `img/` (`og.jpg`, 1200×630, is the link preview). Full-size press photos and the ZIP live in `press/`. Fonts are self-hosted in `fonts/`.

## One-page PDF

`LEN-EPK.pdf` is generated from `onepager.html`. After editing it, re-render with Chromium/Playwright (A4, print backgrounds on), for example:

```js
const { chromium } = require('playwright');
(async () => { const b = await chromium.launch(); const p = await b.newPage();
  await p.goto('file://' + process.cwd() + '/onepager.html'); await p.waitForTimeout(2000);
  await p.pdf({ path: 'LEN-EPK.pdf', format: 'A4', printBackground: true, preferCSSPageSize: true }); await b.close(); })();
```

## The scrolling hero
LEN stays fixed while the words scroll past. `img/len-main.webp` is the cut-out; `img/mask-shirt.webp` and `img/mask-block.webp` decide where letters turn lavender (on the shirt) or hide (behind his head). All three must share the same framing, so replace them together. Edit the words in the `.ink.a .flow` block of `index.html`. Colours: `--l` lavender (backdrop), `--d` navy (T-shirt).
