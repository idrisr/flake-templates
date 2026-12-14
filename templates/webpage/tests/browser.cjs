// Optional browser checks: requires Playwright and an already-running preview.
const assert = require("node:assert/strict");
const { chromium } = require(process.env.PLAYWRIGHT_MODULE || "playwright");

(async () => {
  const browser = await chromium.launch();
  try {
    const url = process.env.SITE_URL || "http://127.0.0.1:62744";
    const page = await browser.newPage({ colorScheme: "light" });
    const errors = [];
    page.on("pageerror", (error) => errors.push(error.message));
    await page.goto(url);
    await page.waitForFunction(() => document.querySelectorAll("#sample-chart rect").length === 4);
    await page.waitForFunction(() => document.querySelector("mjx-container svg"));
    assert.equal(await page.locator(".content-box").count(), 4);
    const background = () => page.evaluate(() => getComputedStyle(document.documentElement).backgroundColor);
    assert.equal(await background(), "rgb(250, 251, 252)");
    await page.emulateMedia({ colorScheme: "dark" });
    assert.equal(await background(), "rgb(22, 26, 33)");
    await page.locator("#theme-toggle").click(); // auto -> light
    assert.equal(await background(), "rgb(250, 251, 252)");
    await page.locator("#theme-toggle").click(); // light -> dark
    await page.reload();
    assert.equal(await background(), "rgb(22, 26, 33)");
    await page.locator("#theme-toggle").click(); // dark -> auto
    await page.emulateMedia({ colorScheme: "light" });
    assert.equal(await background(), "rgb(250, 251, 252)");

    for (const width of [1280, 375, 320]) {
      await page.setViewportSize({ width, height: 720 });
      await page.evaluate(() => window.scrollTo(0, 1200));
      const nav = await page.locator(".site-header").boundingBox();
      assert.equal(nav.y, 0, `Navigation moved at viewport width ${width}`);
      assert.equal(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth), true,
        `Horizontal overflow at viewport width ${width}`);
      assert.equal(await page.locator("#theme-toggle").isVisible(), true);
    }
    assert.deepEqual(errors, []);

    // CDN failures and blocked storage must not break ordinary content/themes.
    const fallback = await browser.newPage();
    await fallback.route("https://cdn.jsdelivr.net/**", (route) => route.abort());
    await fallback.addInitScript(() => {
      Object.defineProperty(window, "localStorage", { get() { throw new Error("Storage disabled"); } });
    });
    await fallback.goto(url);
    assert.equal(await fallback.locator(".chart-fallback").isVisible(), true);
    await fallback.locator("#theme-toggle").click();
    assert.equal(await fallback.locator("html").getAttribute("data-theme"), "light");

    const noScript = await browser.newPage({ javaScriptEnabled: false, colorScheme: "dark" });
    await noScript.goto(url);
    assert.equal(await noScript.locator("#theme-toggle").isVisible(), false);
    assert.equal(await noScript.locator(".chart-fallback").isVisible(), true);
    assert.equal(await noScript.evaluate(() => getComputedStyle(document.documentElement).backgroundColor), "rgb(22, 26, 33)");
    console.log("Browser tests passed: math, D3, themes, persistence, pinned mobile nav, and offline fallbacks.");
  } finally {
    await browser.close();
  }
})().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
