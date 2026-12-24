// What other sites and feed readers take from the index: the RSS feeds (src/lib/feed.js) and the
// score card to embed (src/lib/badge.js).
import test from "node:test";
import assert from "node:assert/strict";
import { feedXml } from "../src/lib/feed.js";
import { badgeSvg, badgeWidth } from "../src/lib/badge.js";
import { trackerReports, enforcementOf } from "../src/lib/tracker.js";

const entry = { id: "x-1", date: "2026-05", title: 'A "first" <law> & more', description: "It < that.", kind: { label: "Easing" }, source: ["Gazette & Co"] };
const feed = (entries) => feedXml({ title: "Cannabis law in X", description: "d", root: "https://example.org/", self: "country/x/rss.xml", page: "country/x/", entries, dateTime: () => "2026-05-01T00:00:00Z" });

test("a feed item is escaped, dated and says whether the score moved", () => {
  const still = feed([entry]), moved = feed([{ ...entry, score: { before: 12, after: 9 } }]);
  assert.match(still, /<title>A &quot;first&quot; &lt;law&gt; &amp; more<\/title>/);
  assert.match(still, /<pubDate>Fri, 01 May 2026 00:00:00 GMT<\/pubDate>/);
  assert.match(still, /<link>https:\/\/example\.org\/history\/x-1\/<\/link>/);
  assert.doesNotMatch(still, /Index score/);
  assert.match(moved, /Index score 12 → 9 \(−3\)\./);
});

test("the score card escapes the name, shows the score and makes room for long names", () => {
  const svg = badgeSvg({ name: "Trinidad & Tobago", score: 39, raw: 38.7 });
  assert.match(svg, /Trinidad &amp; Tobago/);
  assert.match(svg, />39<\/text>/);
  assert.match(svg, /Tolerant/);
  assert.doesNotMatch(svg, /& /);
  assert.ok(badgeWidth("Saint Vincent and the Grenadines") > badgeWidth("Chad"));
});

test("reports from the Enforcement Tracker carry no citation marks into the profiles", () => {
  assert.ok(trackerReports.length > 0);
  for (const r of trackerReports) assert.doesNotMatch(`${r.title} ${r.summary}`, /\[@/, r.id);
  const japan = enforcementOf("jp");
  assert.ok(japan.length > 0);
  for (const r of japan) assert.doesNotMatch(r.summary, /\[@/, r.id);
});
