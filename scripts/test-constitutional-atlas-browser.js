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
    assert.equal(await page.locator("#atlas-structure-browser").isVisible(), true,
      "structure view must show the navigable chapter index");
    assert.equal(await page.locator(".atlas-chapter-card").count(), 14,
      "structure view must expose all fourteen chapters");
    assert.equal(await page.locator(".atlas-provision-link").count(), 33,
      "selected Bill of Rights chapter must expose all 33 provisions");
    assert.equal(await page.locator("#atlas-chart").isVisible(), false,
      "the cluttered sunburst chart must not be rendered in structure view");

    await page.locator('[data-atlas-view="read"]').click();
    await page.waitForSelector("#atlas-reader-view .atlas-provision-content");
    const initialText = await page.locator("#atlas-reader-view .atlas-provision-content").innerText();
    assert.equal(await page.locator("#atlas-reader-heading").innerText(), "\u00a7 9 \u2014 Equality");
    assert.equal(await page.locator("#atlas-reader-heading").innerText(), "\u00a7 9 \u2014 Equality");

    await page.locator("#atlas-search").fill("Constitutional Court");
    await page.waitForSelector(".atlas-search-result");
    await page.locator(".atlas-search-result").first().click();
    await page.waitForFunction(() => new URL(location.href).searchParams.get("section") !== "9");
    assert.match(await page.locator("#atlas-reader-view .atlas-provision-content").innerText(), /Constitutional Court/i);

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


    // Deep-linked structure selection must lead to the exact provision in the in-app reader.
    const section28Url = new URL(base);
    section28Url.search = "?view=structure&section=28";
    await page.goto(section28Url.href, { waitUntil: "domcontentloaded", timeout: 60000 });
    await page.waitForSelector('.atlas-provision-link[data-section-id="section-28"]');
    assert.equal(await page.locator('.atlas-provision-link[data-section-id="section-28"]').getAttribute("aria-current"), "true",
      "deep-linked section 28 must be selected in its chapter");
    assert.match(await page.locator("#atlas-selected-chapter-title").innerText(), /Chapter 2.*Bill of rights/i);
    await page.locator('.atlas-provision-link[data-section-id="section-28"]').click();
    await page.waitForFunction(() => new URL(location.href).searchParams.get("view") === "read");
    assert.equal(new URL(page.url()).searchParams.get("section"), "28",
      "reading navigation must preserve the exact section number in the URL");
    assert.equal(await page.locator("#atlas-reader-heading").innerText(), "§ 28 — Children");
    const section28Text = await page.locator("#atlas-reader-view .atlas-provision-content").innerText();
    assert.match(section28Text, /Every child has the right/);
    assert.match(section28Text, /A child's best interests are of paramount importance/);
    assert.equal(await page.locator("#atlas-reader-view pre").count(), 0,
      "reader must render constitutional prose and lists, not raw Markdown");
    assert.ok(await page.locator("#atlas-reader-view .atlas-provision-content > ol").count() > 0,
      "subsections must render as semantic ordered lists");
    assert.ok(await page.locator("#atlas-reader-view .atlas-provision-content ol[type=a]").count() > 0,
      "lettered paragraphs must render as nested alphabetic lists");
    const section28SourceHref = await page.locator("#atlas-reader-view a").first().getAttribute("href");
    assert.match(section28SourceHref, /en\/02\.md#L184-L202$/,
      "source provenance must point to the exact pinned lines for section 28");

    // Provisions containing tabular constitutional material must render an actual table.
    const section37Url = new URL(base);
    section37Url.search = "?view=read&section=37";
    await page.goto(section37Url.href, { waitUntil: "domcontentloaded", timeout: 60000 });
    await page.waitForSelector("#atlas-reader-view .atlas-provision-content");
    assert.ok(await page.locator("#atlas-reader-view .atlas-provision-table").count() > 0,
      "section 37's non-derogable-rights table must render as a semantic table");
    assert.match(await page.locator("#atlas-reader-view .atlas-provision-table").innerText(), /Non-Derogable Rights|Section number/i);

    assert.equal(pageErrors.length, 0, "browser console/page errors: " + pageErrors.join(" | "));

    console.log("Atlas browser journeys passed: source search, reader, six views, native chord, defined-term toggle, URL state and mobile layout.");
  } finally {
    await browser.close();
  }
})().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
