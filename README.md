# LEN — DJ press kit

One-page electronic press kit, served by GitHub Pages.
Edit `index.html` and commit; the site updates within a minute or two.

## Keeping it current

In `index.html`, near the bottom:
- `latest`: the newest set or episode, shown first in the YouTube section.
- `upcoming`: next gigs. Leave it empty to hide the box.
- `gigs`: past gigs, with an optional `'Mon YYYY'` date.

Images live in `img/`. `img/og.jpg` (1200×630) is the preview shown when the link is pasted into an email, DM or form. Replace it and `img/hero-bread-and-butter.jpg` with proper press photos when you have them.

## One-page PDF

`LEN-EPK.pdf` is generated from `onepager.html`. After editing it, re-render with Chromium/Playwright (A4, print backgrounds on), for example:

```js
const { chromium } = require('playwright');
(async () => { const b = await chromium.launch(); const p = await b.newPage();
  await p.goto('file://' + process.cwd() + '/onepager.html'); await p.waitForTimeout(2000);
  await p.pdf({ path: 'LEN-EPK.pdf', format: 'A4', printBackground: true, preferCSSPageSize: true }); await b.close(); })();
```
