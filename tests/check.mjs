// Opens the built pages in headless Chromium and checks the main flows.
// Usage: node tests/check.mjs [screenshot-dir]
import { createRequire } from 'node:module';
import { mkdirSync } from 'node:fs';
import assert from 'node:assert/strict';
const { chromium } = createRequire(import.meta.url)('playwright');
const base = new URL('../docs/', import.meta.url).href;
const shots = process.argv[2];
if (shots) mkdirSync(shots, { recursive: true });

const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 1280, height: 900 } });
const errors = [];
page.on('pageerror', (e) => errors.push(e.message));
const visible = (sel) => page.locator(`${sel} article:visible h3`).allTextContents();
const shot = async (name) => shots && page.screenshot({ path: `${shots}/${name}.png` });

await page.goto(`${base}index.html`);
await shot('trainer');
const html = await page.content();
for (const secret of ['Master Ball Vault', 'League Council', 'Pidgey Mail Room', 'Looker', 'Clavell', 'Geeta', 'Game Corner'])
  assert(!html.includes(secret), `trainer page leaks: ${secret}`);

// The map comes first and fits on the first screen. Help by need is a separate part below it.
const map = await page.locator('#map').boundingBox();
assert(map.y + map.height <= 900, 'the map does not fit on the first screen');
assert((await page.locator('#help').boundingBox()).y > map.y + map.height);
assert.equal(await page.locator('#offices article:visible').count(), 0);

const places = (await visible('#nearby')).length;
assert(places > 0);
await page.click('.building[data-building=gym]');
assert((await visible('#offices')).includes('Campus Safety'));
assert(!(await visible('#offices')).includes('Poké Mart'));
assert.equal((await visible('#nearby')).length, places, 'the map must not filter the help list');
await page.waitForTimeout(500);
await shot('building');
await page.click('#clear');

await page.click('#need-rocket');
assert((await visible('#nearby')).includes('Saffron Fighting Dojo'));
assert((await visible('#on-campus')).includes('Campus Safety'));
assert.equal((await visible('#offices')).length, 0, 'the help list must not filter the map');
await page.click('button[data-region=Alola]');
assert.deepEqual(await visible('#nearby'), ['International Police Tip Line']);
await page.click('button[data-region=Alola]');
await page.locator('#help').evaluate((x) => x.scrollIntoView());
await shot('need');
await page.locator('#on-campus article:visible .place').first().click();
assert((await visible('#offices')).length > 0);
await page.click('#clear');
await page.click('#clear-help');
await page.fill('#q2', 'goldenrod');
assert.deepEqual(await visible('#nearby'), ['Goldenrod Department Store']);
await page.click('#clear-help');
await page.click('#all');
assert((await visible('#offices')).length >= 24);
await page.click('#clear');

await page.fill('#q', 'cynthia');
assert.deepEqual(await visible('#departments'), ['Humanities, Social Science and Education']);
assert.equal(await page.locator('#departments li:visible').count(), 1);
await page.fill('#q', 'G31');
assert.equal(await page.locator('#departments li:visible', { hasText: 'Misty' }).count(), 1);
for (const region of ['Kanto', 'Johto', 'Hoenn', 'Sinnoh', 'Unova', 'Kalos', 'Alola', 'Galar', 'Paldea']) {
  await page.fill('#q', region);
  assert((await page.locator('#departments li:visible').count()) >= 5, `too few trainers from ${region}`);
}
await page.fill('#q', 'hoenn');
await page.locator('#departments').scrollIntoViewIfNeeded();
await page.waitForTimeout(800);
await shot('search');
await page.fill('#q', 'zzz');
assert(await page.locator('#none').isVisible());
await page.click('#clear');

await page.focus('.building[data-building=lab]');
await page.keyboard.press('Enter');
assert.equal(await page.getAttribute('.building[data-building=lab]', 'aria-pressed'), 'true');
await page.click('#clear');
await page.locator('[data-go=tower]').first().click();
assert.equal(await page.getAttribute('.building[data-building=tower]', 'aria-pressed'), 'true');
await page.waitForTimeout(500);
await shot('whole-campus');

// A link can open a building, and the back button returns to the one before.
const chosen = () => page.locator('.building[aria-pressed=true]').evaluateAll((x) => x.map((p) => p.dataset.building));
await page.goto('about:blank');
await page.goto(`${base}index.html#gym`);
assert.deepEqual(await chosen(), ['gym']);
assert((await visible('#offices')).includes('Campus Safety'));
await page.click('.building[data-building=lab]');
assert(page.url().endsWith('#lab'));
await page.goBack();
assert.deepEqual(await chosen(), ['gym']);
await page.click('#clear');
assert(!page.url().includes('#'));
await page.goBack();
assert.deepEqual(await chosen(), ['gym']);
await page.click('.jump a[href="#help"]');
assert.deepEqual(await chosen(), ['gym'], 'a section link must not clear the building');
await page.goto('about:blank');
await page.goto(`${base}index.html#tower`);
assert(await page.locator('.building[data-building=tower]').isVisible());
assert.deepEqual(await chosen(), ['tower']);
await page.goto('about:blank');
await page.goto(`${base}index.html#nowhere`);
assert.deepEqual(await chosen(), []);

assert((await page.locator('#about').textContent()).includes('Jamil'));
await page.goto(`${base}leaders.html`);
await page.click('#all');
assert((await visible('#offices')).includes('Purchasing and Master Ball Vault'));
assert.equal(await page.locator('img').count(), 0);
assert.equal(await page.locator('.people li').count(), await page.locator('.people .badge').count());

for (const width of [390, 360]) {
  await page.setViewportSize({ width, height: 844 });
  await page.goto(`${base}index.html`);
  const wide = await page.evaluate(() => document.documentElement.scrollWidth - innerWidth);
  assert(wide <= 0, `page is ${wide}px too wide at ${width}px`);
}
await shot('phone');
await page.locator('#map').scrollIntoViewIfNeeded();
await shot('phone-map');
await page.setViewportSize({ width: 1280, height: 900 });
await page.emulateMedia({ colorScheme: 'dark' });
await page.goto(`${base}index.html`);
await shot('dark');
assert.deepEqual(errors, []);
await browser.close();
console.log('All checks passed.');
