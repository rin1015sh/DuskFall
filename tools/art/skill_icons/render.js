// node render.js <html> <png> <너비> <높이> — bake.py가 부른다
const { chromium } = require('playwright');
(async () => {
  const [, , html, png, w, h] = process.argv;
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: +w, height: +h }, deviceScaleFactor: 1 });
  await p.goto('file://' + html);
  await p.screenshot({ path: png, omitBackground: true });
  await b.close();
})();
