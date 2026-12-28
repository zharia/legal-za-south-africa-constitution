"use strict";
const assert = require("node:assert/strict");
const { chromium } = require("playwright");
const axePath = require.resolve("axe-core/axe.min.js");

(async () => {
  const base = process.env.ATLAS_BASE_URL ||
    "http://127.0.0.1:4173/legal-za-south-africa-constitution/explore/";
  const browser = await chromium.launch({ headless: true, args: ["--no-sandbox"] });
  const page = await browser.newPage({ viewport: { width: 1440, height: 1000 } });
  const pageErrors = [];
  page.on("pageerror", error => pageErrors.push(error.message));
  page.on("console", message => {
    if (message.type() === "error" && !message.text().includes("favicon")) {
      pageErrors.push(message.text());
    }
  });

  try {
    await page.goto(base, { waitUntil: "domcontentloaded", timeout: 60000 });
    await page.waitForFunction(
      () => document.querySelector("#atlas-status")?.textContent.includes("244 sections"),
      { timeout: 45000 }
    );
    await page.waitForSelector("#atlas-chart canvas", { timeout: 30000 });

    const semanticCount = await page.locator("#atlas-semantic-list button").count();
    assert.equal(semanticCount, 244, "semantic section list must expose all 244 sections");

    const initialCounts = await page.locator("#atlas-status").innerText();
    assert.match(initialCounts, /192 defined-term occurrences/);
    assert.match(initialCounts, /18 enacted Amendment Acts/);
    assert.match(initialCounts, /101 amendment effects/);

    await page.locator('[data-atlas-view="structure"]').click();
    assert.equal(await page.locator('[data-atlas-view="structure"]').getAttribute("aria-pressed"), "true");
    const structureType = await page.evaluate(() =>
      window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].type
    );
    assert.equal(structureType, "sunburst");

    await page.locator('[data-atlas-view="read"]').click();
    await page.waitForSelector("#atlas-reader-view pre");
    const initialText = await page.locator("#atlas-reader-view pre").innerText();
    assert.match(initialText, /9\. Equality/);
    assert.match(initialText, /Everyone is equal before the law/);

    await page.locator("#atlas-search").fill("Constitutional Court");
    await page.waitForSelector(".atlas-search-result");
    await page.locator(".atlas-search-result").first().click();
    await page.waitForFunction(() => new URL(location.href).searchParams.get("section") !== "9");
    assert.match(await page.locator("#atlas-reader-view pre").innerText(), /Constitutional Court/i);

    await page.locator('[data-atlas-view="amendments"]').click();
    const timelineType = await page.evaluate(() =>
      window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].type
    );
    assert.equal(timelineType, "scatter");

    await page.locator('[data-atlas-view="matrix"]').click();
    const matrixType = await page.evaluate(() =>
      window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].type
    );
    assert.equal(matrixType, "heatmap");

    await page.locator('[data-atlas-view="chord"]').click();
    const chordType = await page.evaluate(() =>
      window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].type
    );
    assert.equal(chordType, "chord", "chapter relationship view must use native ECharts chord series");

    await page.locator("#atlas-search").fill("Definitions");
    await page.locator(".atlas-search-result").first().click();
    await page.locator('[data-atlas-view="atlas"]').click();
    let graphLinks = await page.evaluate(() => window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].links);
    assert.ok(graphLinks.some(link => link.kind === "defined_term_occurrence"), "section 239 should expose defined-term occurrence links");
    await page.locator("#atlas-defined-terms").uncheck();
    graphLinks = await page.evaluate(() => window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0].links);
    assert.ok(!graphLinks.some(link => link.kind === "defined_term_occurrence"), "defined-term toggle must remove those edges");
    await page.locator("#atlas-defined-terms").check();
    await page.locator("#atlas-reset").click();
    await page.locator("#atlas-chapter-filter").selectOption("1");
    await page.locator("#atlas-chapter-filter").selectOption("all");
    let graphOption = await page.evaluate(() => window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0]);
    assert.ok(graphOption.links.some(link => link.kind === "amendment_effect"), "overview graph should include amendment-effect edges");
    await page.locator("#atlas-amendment-effects").uncheck();
    graphOption = await page.evaluate(() => window.echarts.getInstanceByDom(document.querySelector("#atlas-chart")).getOption().series[0]);
    assert.ok(!graphOption.links.some(link => link.kind === "amendment_effect"), "amendment-effect toggle must remove those edges");
    await page.locator("#atlas-amendment-effects").check();
    await page.locator("#atlas-depth").selectOption("2");
    await page.locator("#atlas-semantic-list button").first().focus();
    await page.keyboard.press("Enter");
    await page.waitForFunction(() => new URL(location.href).searchParams.get("section") === "1");
    const bundleBytes = await page.evaluate(async () => {
      const url = document.querySelector("[data-constitutional-atlas]").dataset.bundleUrl;
      return (await (await fetch(url)).arrayBuffer()).byteLength;
    });
    assert.ok(bundleBytes <= 1500000, "Atlas data bundle exceeds 1.5 MB: " + bundleBytes);

    await page.setViewportSize({ width: 390, height: 844 });
    await page.waitForTimeout(300);
    const mobileWidths = await page.evaluate(() => ({
      viewport: document.documentElement.clientWidth,
      document: document.documentElement.scrollWidth
    }));
    assert.ok(mobileWidths.document <= mobileWidths.viewport + 2,
      "mobile Atlas must not introduce horizontal page overflow");

    await page.locator('[data-atlas-view="read"]').click();
    assert.equal(await page.locator("#atlas-reader-view").isVisible(), true);
    await page.addScriptTag({ path: axePath });
    await page.locator('[data-atlas-view="atlas"]').click();
    const graphAccessibility = await page.evaluate(async () => axe.run(document.querySelector(".atlas-page"), { runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa", "wcag22aa"] } }));
    assert.equal(graphAccessibility.violations.length, 0, "Graph-view accessibility violations: " + JSON.stringify(graphAccessibility.violations.map(v => ({ id: v.id, impact: v.impact, nodes: v.nodes.map(n => ({ target: n.target, html: n.html, summary: n.failureSummary })) }))));
    await page.locator('[data-atlas-view="read"]').click();
    const readerAccessibility = await page.evaluate(async () => axe.run(document.querySelector(".atlas-page"), { runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa", "wcag22aa"] } }));
    assert.equal(readerAccessibility.violations.length, 0, "Reader-view accessibility violations: " + JSON.stringify(readerAccessibility.violations.map(v => ({ id: v.id, impact: v.impact, nodes: v.nodes.map(n => ({ target: n.target, html: n.html, summary: n.failureSummary })) }))));

    // Main navigation must remain fully usable when its chapter index exceeds the viewport.
    const homeUrl = new URL("../", base).href;
    await page.setViewportSize({ width: 1440, height: 800 });
    await page.goto(homeUrl, { waitUntil: "domcontentloaded", timeout: 60000 });
    await page.locator(".menu-trigger").click();
    await page.waitForFunction(() => document.querySelectorAll("#menu-chapters .menu-chapter").length === 14,
      { timeout: 15000 });
    const desktopMenuScroll = await page.locator("#menu-chapters").evaluate(el => ({
      client: el.clientHeight, scroll: el.scrollHeight,
      overflowY: getComputedStyle(el).overflowY
    }));
    assert.equal(desktopMenuScroll.overflowY, "auto", "desktop chapter index must have a vertical scroll container");
    assert.ok(desktopMenuScroll.scroll > desktopMenuScroll.client + 100,
      "desktop chapter index must expose overflow instead of clipping provisions");
    await page.locator("#menu-chapters").evaluate(el => { el.scrollTop = el.scrollHeight; });
    assert.ok(await page.locator("#menu-chapters").evaluate(el => el.scrollTop > 0),
      "desktop chapter index must scroll to its final chapters");

    await page.setViewportSize({ width: 390, height: 640 });
    const mobileMenuScroll = await page.locator(".menu-constitution").evaluate(el => ({
      client: el.clientHeight, scroll: el.scrollHeight,
      overflowY: getComputedStyle(el).overflowY
    }));
    assert.equal(mobileMenuScroll.overflowY, "auto", "mobile chapter column must scroll vertically");
    assert.ok(mobileMenuScroll.scroll > mobileMenuScroll.client + 100,
      "short mobile viewport must retain access to the complete chapter list and appendices");
    await page.locator(".menu-constitution").evaluate(el => { el.scrollTop = el.scrollHeight; });
    assert.ok(await page.locator(".menu-constitution").evaluate(el => el.scrollTop > 0),
      "mobile chapter column must scroll to its final entries");
    assert.equal(await page.locator(".menu-appendix-links a").last().isVisible(), true,
      "appendix navigation must remain reachable after scrolling");
    await page.locator(".menu-close").click();
    assert.equal(await page.locator("#site-menu").isVisible(), false, "menu close control must still work");

    assert.equal(pageErrors.length, 0, "browser console/page errors: " + pageErrors.join(" | "));

    console.log("Atlas browser journeys passed: source search, reader, six views, native chord, defined-term toggle, URL state and mobile layout.");
  } finally {
    await browser.close();
  }
})().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
