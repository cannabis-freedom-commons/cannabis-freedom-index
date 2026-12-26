import test from "node:test";
import assert from "node:assert/strict";
import { cite, citeTitle } from "../src/lib/page-citation.js";

const date = new Date(2026, 11, 26);
const site = "https://cannabisfreedom.fyi/";

test("a page is cited by its own title and address", () => {
  const c = cite({ title: citeTitle("Germany", "country/de/"), url: `${site}country/de/`, year: "2026", date });
  assert.equal(c.text, "Cannabis Freedom Index (2026). Cannabis law in Germany. Retrieved 26 December 2026, from https://cannabisfreedom.fyi/country/de/");
  assert.match(c.bibtex, /^@misc\{cfi2026-country-de,\n/);
  assert.match(c.bibtex, /title = \{\{Cannabis law in Germany\}\}/);
});

test("the whole site is cited without a page title", () => {
  const c = cite({ url: site, year: "2026", date });
  assert.equal(c.text, "Cannabis Freedom Index (2026). Retrieved 26 December 2026, from https://cannabisfreedom.fyi/");
  assert.match(c.bibtex, /^@misc\{cfi2026,\n/);
});

test("titles keep their own closing mark and are escaped for BibTeX", () => {
  const c = cite({ title: "Can I?", url: `${site}can-i/`, year: "2026", date });
  assert.match(c.text, /Can I\? Retrieved/);
  assert.match(cite({ title: "Law & 5% THC", url: site, year: "2026", date }).bibtex, /Law \\& 5\\% THC/);
});

test("titles are worded for a citation", () => {
  assert.equal(citeTitle("Ganja · Words", "culture/words/ganja/"), "Ganja");
  assert.equal(citeTitle("History", "history/"), "History");
  assert.equal(citeTitle(undefined, ""), undefined);
});

test("the Wikipedia template names the page and the site", () => {
  const w = (o) => cite({ year: "2026", date, ...o }).wikipedia;
  assert.equal(w({ title: "Cannabis law in Germany", url: `${site}country/de/` }),
    "{{cite web |title=Cannabis law in Germany |url=https://cannabisfreedom.fyi/country/de/ |website=Cannabis Freedom Index |date=2026 |access-date=26 December 2026}}");
  assert.match(w({ url: site }), /title=Cannabis Freedom Index .*website=cannabisfreedom\.fyi /);
  assert.match(w({ title: "A | B", url: site }), /title=A \{\{!\}\} B \|url/);
});
