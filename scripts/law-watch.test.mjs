// The weekly law watch (law-watch.mjs): what it keeps, where it places a headline, and that a
// headline written by a stranger cannot do anything in the issue it ends up in. No network.
import test from "node:test";
import assert from "node:assert/strict";
import { FEEDS, loadPlaces, parseFeed, placeOf, report, safe, sameStory, sift } from "./law-watch.mjs";

const { places, patterns } = loadPlaces();
const en = FEEDS[0];
const item = (title, more = {}) => ({ title, publisher: "The Paper", url: "https://example.org/a", date: "2026-12-20", feed: en, ...more });

test("a feed item is read without the publisher in its title", () => {
  const [x] = parseFeed('<rss><item><title>Malta passes cannabis law &amp; more - Times of Malta</title><link>https://example.org/x</link><pubDate>Mon, 21 Dec 2026 08:00:00 GMT</pubDate><source url="https://timesofmalta.com">Times of Malta</source></item></rss>');
  assert.deepEqual(x, { title: "Malta passes cannabis law & more", publisher: "Times of Malta", url: "https://example.org/x", date: "2026-12-21" });
});

test("headlines are placed in the right country", () => {
  for (const [title, id] of [
    ["South Sudan court rules on cannabis", "ss"],
    ["Nebraska approves medical cannabis regulations", "us"],
    ["German cannabis law faces review", "de"],
    ["Tschechien beschließt Cannabis-Gesetz", "cz"],
    ["Marruecos aprueba una ley de cannabis", "ma"],
    ["Le Maroc adopte une loi sur le cannabis", "ma"],
  ]) assert.equal(placeOf(title, patterns), id, title);
  assert.equal(placeOf("Sejm o ustawie: marihuana", patterns, "pl"), "pl", "an unplaced headline falls back to its edition's country");
  assert.equal(placeOf("Cannabis law debate goes on", patterns), null);
});

test("law news stays, crime news and repeats go", () => {
  const kept = sift([
    item("Malta passes cannabis law on clubs"),
    item("Malta passes new cannabis law on social clubs", { publisher: "Other" }),
    item("Police seize 200 kg of cannabis under drug law in Kenya"),
    item("Kenya court rules cannabis ban constitutional"),
    item("Ten recipes with olive oil"),
    item("Ghana cannabis licence rules published"),
  ], { patterns, seen: ["Ghana cannabis licence rules published"] });
  assert.deepEqual(kept.map((x) => [x.place, x.done, x.others]), [["mt", true, 1], ["ke", true, 0]]);
});

test("ruling something out is not a ruling", () => {
  assert.equal(sift([item("UK rules out legalising cannabis")], { patterns })[0].done, false);
});

test("a long list still fits in a GitHub issue", () => {
  const many = Array.from({ length: 900 }, (_, i) => ({ ...item(`Law ${i}`, { url: `https://example.org/${"x".repeat(400)}${i}` }), place: [...places.keys()][i % 60], done: i % 2 === 0, others: 0 }));
  assert.ok(report(many, { places, from: "2026-12-14", to: "2026-12-21" }).length <= 60000);
});

test("different stories are not merged", () => {
  assert.ok(!sameStory("Malta passes cannabis law", "Thailand tightens cannabis rules"));
});

test("a headline cannot carry markup, mentions or links into the issue", () => {
  const nasty = safe("[click](https://evil.example) @someone fixes #12 <img src=x> `rm`");
  assert.ok(!/[[\]<>`]|https?:|@s|#1/.test(nasty), nasty);
  const text = report(sift([item("Malta cannabis law @everyone", { url: "javascript:alert(1)" })], { patterns }), { places, from: "2026-12-14", to: "2026-12-21" });
  assert.ok(!text.includes("javascript:") && !text.includes("@everyone"));
  assert.match(text, /### Malta/);
  assert.match(text, /Profiles due for a check/);
});
