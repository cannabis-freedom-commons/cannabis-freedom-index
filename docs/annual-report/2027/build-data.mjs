// Collects the figures the report uses into data/report.json and stops when a sentence in the text
// is no longer true. Run it through report.mjs (see README.md), which first exports the site's data.
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { load } from "js-yaml";
import { geoNaturalEarth1, geoPath } from "d3-geo";
import { feature } from "topojson-client";
const here = import.meta.dirname, root = path.join(here, "../../..");
const csv = (f) => {
  const rows = []; let row = [], cell = "", q = false;
  const s = fs.readFileSync(f, "utf8");
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (q) { if (c === '"' && s[i + 1] === '"') { cell += c; i++; } else if (c === '"') q = false; else cell += c; }
    else if (c === '"') q = true;
    else if (c === ",") { row.push(cell); cell = ""; }
    else if (c === "\n") { row.push(cell.replace(/\r$/, "")); rows.push(row); row = []; cell = ""; }
    else cell += c;
  }
  if (cell || row.length) rows.push([...row, cell]);
  const [head, ...body] = rows; return body.map((r) => Object.fromEntries(head.map((h, i) => [h, r[i]])));
};
const data = path.join(root, process.argv[2] ?? ".cache/page-review/data");
const ranked = (r) => r.disputed !== "true" && !r.dependency_of;
const scores = csv(path.join(data, "scores.csv")).filter(ranked);
const panel = csv(path.join(data, "panel.csv")).filter(ranked);
const last = Math.max(...panel.map((r) => +r.year)), first = last - 10;
const byIdYear = new Map(panel.map((r) => [r.id + r.year, r])), at = (id, y) => byIdYear.get(id + y);
const up = scores.filter(({ id }) => +at(id, last).possession > +at(id, first).possession);
const legal = scores.filter((r) => r.recreational === "Legal");
const hand = JSON.parse(fs.readFileSync(path.join(here, "data/legal-12.json"), "utf8"));
const fail = [];
if (legal.map((r) => r.id).sort().join() !== hand.rows.map((r) => r.id).sort().join()) fail.push(`Legal list changed: ${legal.map((r) => r.id)}`);
const rows = hand.rows.map((r) => {
  const id = r.id.toLowerCase(), one = path.join(root, "countries", `${id}.yaml`);
  const d = load(fs.readFileSync(fs.existsSync(one) ? one : path.join(root, "countries", id, "index.yaml"), "utf8"));
  const cap = (d.segments.possession.penalties ?? []).find((p) => p.treatment === "legal" && p.upto)?.upto;
  if (r.carry[2] && cap && parseFloat(cap) !== r.carry[2]) fail.push(`${r.id}: profile says ${cap}, table says ${r.carry[2]} g`);
  const sources = hand.sources[r.id].map((k) => { const s = d.sources[k]; if (!s) fail.push(`${r.id}: no source ${k}`); return { title: s?.title, url: s?.url }; });
  return { ...r, name: d.name, visitors: d.context.visitors?.status, sources };
});
if (fail.length) { console.error(fail.join("\n")); process.exit(1); }
const people = (l) => l.reduce((n, r) => n + +r.population, 0);
const uy = csv(path.join(root, "datasets/oud-uruguay-cannabis-sourcing.csv")).at(-1);
const count = (act, ...s) => rows.filter((r) => s.includes(r[act][0])).length;

// ---------- Chapter 1: every year's rises and falls, the averages and the map
const SEG = ["possession", "cultivation", "enforcement", "sharing", "consumption", "access"];
const byYear = new Map();
for (const r of panel) { if (!byYear.has(+r.year)) byYear.set(+r.year, new Map()); byYear.get(+r.year).set(r.id, r); }
const one1 = (v) => (Math.round(v * 10) / 10).toFixed(1), r1 = (v) => Math.round(v * 10) / 10;
const mean = (l) => l.reduce((a, b) => a + b, 0) / l.length;
const years = [];
for (let y = 1996; y <= last; y++) {
  const now = [...byYear.get(y).values()], was = byYear.get(y - 1);
  const moved = now.map((r) => ({ name: r.name, id: r.id, from: +was.get(r.id).score, to: +r.score })).filter((r) => r.from !== r.to);
  // a rise that came from legal access alone, with the other five freedoms unchanged
  const accessOnly = moved.filter((r) => r.to > r.from && SEG.every((k) => (+byYear.get(y).get(r.id)[k] !== +was.get(r.id)[k]) === (k === "access"))).length;
  years.push({ year: y, access: accessOnly, gained: moved.reduce((n, r) => n + Math.max(0, r.to - r.from), 0), lost: moved.reduce((n, r) => n + Math.max(0, r.from - r.to), 0), up: moved.filter((r) => r.to > r.from).length, down: moved.filter((r) => r.to < r.from).length, moved: y === last ? moved.sort((a, b) => (b.to - b.from) - (a.to - a.from)) : undefined });
}
const span = (a, b, k) => years.filter((r) => r.year >= a && r.year <= b).reduce((n, r) => n + r[k], 0);
const pop = new Map(scores.map((r) => [r.id, +r.population]));
const worldPop = people(scores);
const regions = Object.entries(Object.groupBy(scores, (r) => r.region)).map(([name, l]) => ({ name, n: l.length, mean: mean(l.map((r) => +r.score_exact)) })).sort((a, b) => b.mean - a.mean);
const world = {
  mean: mean(scores.map((r) => +r.score_exact)), mean_decade_ago: mean([...byYear.get(first).values()].map((r) => +r.score)),
  by_people: scores.reduce((n, r) => n + +r.score_exact * pop.get(r.id), 0) / worldPop,
  under_10: scores.filter((r) => +r.score_exact < 10).length, over_50: scores.filter((r) => +r.score_exact > 50).map((r) => r.name), zero: scores.filter((r) => +r.score_exact === 0).length,
  death: scores.filter((r) => r.recreational === "Death penalty").length, regions, years,
  early: { up: span(2017, 2019, "up"), down: span(2017, 2019, "down") }, late: { up: span(last - 2, last, "up"), down: span(last - 2, last, "down") },
  windows: Array.from({ length: last - 2018 }, (_, i) => 2019 + i).map((y) => ({ from: y - 2, to: y, up: span(y - 2, y, "up"), access: span(y - 2, y, "access"), down: span(y - 2, y, "down") })),
  freedoms: SEG.map((k) => ({ name: k, from: mean([...byYear.get(first).values()].map((r) => +r[k])), to: mean([...byYear.get(last).values()].map((r) => +r[k])) })),
};
const must = (ok, text) => { if (!ok) fail.push(`No longer true, change the text: ${text}`); };
must(world.windows.every((r, i, l) => !i || r.up < l[i - 1].up), "every three years in a row since 2017-19 had fewer rises than the last (text)");
must(years.filter((r) => r.year >= 1998).every((r) => span(r.year - 2, r.year, "up") <= world.early.up), "2017-19 had the most rises of any three years (text)");
const fell = years.filter((r) => r.down > r.up).map((r) => r.year);
must(fell.includes(2025) && !fell.some((y) => y > 2005 && y !== 2025), "2025 was the first year since 2005 with more falls than rises (text)");
const scoreIn = (id, y) => +at(id, y).score;
must(scoreIn("TH", 2022) === 63.5 && scoreIn("TH", 2025) === 34 && scoreIn("CA", 2022) === 53, "Thailand 63.5 to 34, above Canada in 2022 (text)");
must(scoreIn("GE", 2024) === 22 && scoreIn("GE", 2025) === 15.5, "Georgia 22 to 15.5 (text)");
must(world.freedoms.toSorted((a, b) => (a.to - a.from) - (b.to - b.from))[0].name === "sharing", "sharing moved the least (text)");
must(world.over_50.join() === "Canada,Uruguay", "only Canada and Uruguay score above 50 (text)");
const RAMP = ["#95bfa4", "#6ca681", "#478f62", "#1f7042", "#0b4424"];
const bin = (v) => Math.min(4, Math.floor(v / 10));
{
  const atlas = JSON.parse(fs.readFileSync(path.join(root, "node_modules/world-atlas/countries-50m.json"), "utf8"));
  const extra = JSON.parse(fs.readFileSync(path.join(root, "src/data/territories.geo.json"), "utf8"));
  const all = csv(path.join(data, "scores.csv")), byId = new Map(all.map((r) => [r.id, r])), byNum = new Map(all.filter((r) => r.iso_numeric).map((r) => [+r.iso_numeric, r]));
  const alias = { Kosovo: "XK", Somaliland: "XS", "N. Cyprus": "XN" };
  const shapes = feature(atlas, atlas.objects.countries).features.filter((f) => f.id !== "010").map((f) => ({ f, c: alias[f.properties.name] ? byId.get(alias[f.properties.name]) : byNum.get(+f.id) }));
  shapes.push(...extra.features.map((f) => ({ f, c: byId.get(f.id) })).filter((s) => s.c));
  const W = 1000, H = 480, projection = geoNaturalEarth1().fitSize([W, H], { type: "FeatureCollection", features: shapes.map((s) => s.f) });
  const draw = geoPath(projection).digits(1), fill = (c) => (c ? RAMP[bin(+c.score_exact)] : "#e4e2dc");
  const dots = shapes.filter((s) => s.c && draw.area(s.f) < 7).map((s) => [draw.centroid(s.f), fill(s.c)]).filter(([[x]]) => Number.isFinite(x));
  fs.writeFileSync(path.join(here, "data/world.svg"), `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}">`
    + shapes.map((s) => `<path d="${draw(s.f)}" fill="${fill(s.c)}" stroke="#fff" stroke-width=".5" stroke-linejoin="round"/>`).join("")
    + dots.map(([[x, y], f]) => `<circle cx="${x.toFixed(1)}" cy="${y.toFixed(1)}" r="2.2" fill="${f}" stroke="#fff" stroke-width=".6"/>`).join("") + "</svg>\n");
}
world.bins = RAMP.map((color, i) => ({ color, label: ["Under 10", "10 to under 20", "20 to under 30", "30 to under 40", "40 or more"][i], n: scores.filter((r) => bin(+r.score_exact) === i).length }));

// ---------- Chapter 4: one gram, tickets, executions
const gram = JSON.parse(execFileSync("node", [path.join(root, "docs/annual-report/check_one_gram.mjs")], { encoding: "utf8" }));
// How many people live under each answer, and the same as if the world were 100 people
const GROUPS = ["prison", "detention", "criminal_no_prison", "civil", "varies", "unclear", "tolerated", "legal"];
const answer = new Map(GROUPS.flatMap((k) => gram[k].map((id) => [id.toUpperCase(), k])));
const prisonPeople = people(scores.filter((r) => answer.get(r.id) === "prison"));
must(Math.round(prisonPeople / 1e8) === 50 && Math.round((prisonPeople / worldPop) * 10) === 6, "five billion people, six in ten (text)");
must(scores.every((r) => answer.has(r.id)) && answer.size === scores.length, "every ranked country has a one-gram answer (text)");
const living = GROUPS.map((k) => { const p = people(scores.filter((r) => answer.get(r.id) === k)); return { group: k, countries: gram[k].length, people: p, share: p / worldPop }; });
const hundred = living.map((g) => ({ ...g, exact: g.share * 100, of_100: Math.floor(g.share * 100) }));
for (const g of hundred.toSorted((a, b) => (b.exact % 1) - (a.exact % 1)).slice(0, 100 - hundred.reduce((n, g) => n + g.of_100, 0))) g.of_100++;

// Offences of using cannabis or having it for oneself, as the police report them to the EU drugs agency
const offences = csv(path.join(root, "datasets/euda-cannabis-use-offences.csv"));
const caughtYear = 2024, caughtRows = offences.filter((r) => +r.year === caughtYear && +r.offences > 0).map((r) => ({ id: r.country, name: r.euda_name, offences: +r.offences })).sort((a, b) => b.offences - a.offences);
const lastYear = (c) => Math.max(...offences.filter((r) => r.country === c && +r.offences > 0).map((r) => +r.year));
const caught = { year: caughtYear, countries: caughtRows.length, rows: caughtRows, germany_before: +offences.find((r) => r.country === "de" && +r.year === caughtYear - 1).offences };
must(caughtRows[0].id === "es", "Spain has the largest figure (police page)");
must(["fr", "gb", "pl", "nl"].every((c) => lastYear(c) <= 2017), "France, the UK, Poland and the Netherlands sent no figure since 2017 (text)");

const deaths = JSON.parse(fs.readFileSync(path.join(here, "data/executions-2026.json"), "utf8"));
const killed = (f) => deaths.cases.filter(f).reduce((n, c) => n + c.people, 0);
const executions = { total: killed(() => true), saudi: killed((c) => c.country === "Saudi Arabia"), iran: killed((c) => c.country === "Iran"), singapore: killed((c) => c.country === "Singapore"), ethiopian: killed((c) => c.nationality === "Ethiopian"), cases: deaths.cases };
const tickets = csv(path.join(root, "datasets/possession-fine-hours.csv")).filter((r) => +r.year === last).map((r) => ({ country: { jm: "Jamaica", bb: "Barbados", pw: "Palau" }[r.country], hours: (+r.fine * +r.wage_hours) / +r.wage, fine: +r.fine })).sort((a, b) => a.hours - b.hours);

// ---------- Spain and Malta
const series = (f, key, val) => Object.fromEntries(csv(path.join(root, "datasets", f)).filter((r) => r.country === "es").map((r) => [r[key], +r[val]]));
const price = series("euda-cannabis-prices.csv", "year", "herb_eur"), wage = series("eurostat-minimum-wages.csv", "year", "monthly_eur");
const cpiRows = fs.readFileSync(path.join(root, "datasets/wb-consumer-prices.csv"), "utf8").split("\n").filter((l) => l.startsWith("es,")).map((l) => l.trim().split(","));
const cpi = Object.fromEntries(cpiRows.map((r) => [r[1], +r[3]]));
const spain = Array.from({ length: 11 }, (_, i) => 2014 + i).map((y) => ({ year: y, price: price[y], wage: wage[y], grams: wage[y] / price[y], euros: (price[y] / price[2014]) * 100, real: ((price[y] / cpi[y]) / (price[2014] / cpi[2014])) * 100, work: ((price[y] / wage[y]) / (price[2014] / wage[2014])) * 100 }));
const mt = csv(path.join(root, "datasets/malta-cannabis-seizures.csv")).find((r) => r.year === "2024");
const kg = { herb: +mt.herb_g / 1000, resin: +mt.resin_g / 1000, port: +mt.resin_freeport_g / 1000 };
const malta = { ...kg, rest: kg.resin - kg.port, seizures: +mt.resin_count, with: kg.resin / (kg.resin + kg.herb), without: (kg.resin - kg.port) / (kg.resin - kg.port + kg.herb) };

// ---------- 2025 and 2026: who moved, and on which freedom
const moves = (y) => scores.map(({ id, name }) => ({ id, name, a: at(id, y - 1), b: at(id, y) })).filter(({ a, b }) => +a.score !== +b.score)
  .map(({ id, name, a, b }) => ({ id, name, from: +a.score, to: +b.score, now: scoreIn(id, last), freedoms: SEG.map((k) => ({ name: k, from: +a[k], to: +b[k] })) })).sort((p, q) => (q.to - q.from) - (p.to - p.from));
const moved26 = moves(last), fell25 = moves(last - 1).filter((m) => m.to < m.from).reverse();
const flat = (m, k) => { const f = m.freedoms.find((x) => x.name === k); return f.from === f.to; };
must(moved26.map((m) => m.id).join() === "GD,CZ,UA,MD", "four scores moved in 2026 (year pages)");
must(moved26.slice(0, 2).every((m) => flat(m, "sharing") && flat(m, "access")), "Grenada and Czechia kept their sharing and access ratings (year pages)");
must(fell25.length === 7 && fell25.every((m) => m.now === m.to), "the seven countries that fell in 2025 kept the lower score in 2026 (recovery page)");
const means = [last - 2, last - 1, last].map((y) => ({ year: y, mean: mean([...byYear.get(y).values()].map((r) => +r.score)) }));
must(one1(means[0].mean) === "13.4" && one1(means[1].mean) === "13.2" && one1(means[2].mean) === "13.4", "the average went 13.4, 13.2, 13.4 (recovery page)");

// ---------- Sharing: every change of that rating since the decade began
const sharing = [];
for (let y = first + 1; y <= last; y++) for (const { id, name } of scores) { const d = +at(id, y).sharing - +at(id, y - 1).sharing; if (d) sharing.push({ year: y, id, name, from: +at(id, y - 1).sharing, to: +at(id, y).sharing }); }
must(Math.max(...sharing.filter((m) => m.to > m.from).map((m) => m.year)) === 2022 && sharing.filter((m) => m.year === 2022).map((m) => m.id).join() === "TH", "sharing last improved in 2022, in Thailand (sharing page)");
const upFlat = up.filter(({ id }) => years.filter((r) => r.year > first).every((r) => at(id, r.year).sharing === at(id, r.year - 1).sharing));

// ---------- Can other weights turn a rise into a fall? Only if one freedom rises while another falls.
const mixed = [];
for (let y = first + 1; y <= last; y++) for (const { id } of scores) { const d = SEG.map((k) => +at(id, y)[k] - +at(id, y - 1)[k]); if (d.some((v) => v > 0) && d.some((v) => v < 0)) mixed.push(id + y); }
must(!mixed.length, "in the past ten years no country had one freedom rise while another fell in the same year (How sure are we?)");
const rubric = { compared: scores.length * (last - first), rises: span(first + 1, last, "up"), falls: span(first + 1, last, "down") };

// ---------- Where people get it: Canada, Uruguay, Germany
const canada = csv(path.join(root, "datasets/health-canada-cannabis-sourcing.csv")).map((r) => ({ year: +r.year, legal: r.legal ? +r.legal : null, social: +r.social, illegal: +r.illegal, grown: +r.grown, other: +r.other }));
const uyGroups = [
  ["Someone shared it", +uy.shared_legal, +uy.shared_unregistered + +uy.shared_flower + +uy.shared_pressed],
  ["Bought it themselves", +uy.pharmacy, +uy.bought_grower_club + +uy.bought_flower + +uy.bought_pressed],
  ["Grew it", +uy.registered_grow, +uy.unregistered_grow],
  ["Someone bought it for them", 0, +uy.proxy_grower_club_pharmacy + +uy.proxy_flower + +uy.proxy_pressed],
  ["Club member", +uy.club, 0],
].map(([name, legal, illegal]) => ({ name, legal: r1(legal), illegal: r1(illegal), all: r1(legal + illegal) }));
must(Math.abs(uyGroups.reduce((n, g) => n + g.all, +uy.unknown) - 100) < 0.11, "Uruguay's sources add up to 100%");
must(canada[0].social === 60 && canada.at(-1).social === 15 && canada.at(-1).legal === 72, "Canada: friends 60% to 15%, legal shops 72%");
const profile = (id) => { const f = path.join(root, "countries", `${id}.yaml`); return load(fs.readFileSync(fs.existsSync(f) ? f : path.join(root, "countries", id, "index.yaml"), "utf8")); };
const beside = ["CZ", "DE", "CO", "GD"].map((id) => ({ id, score: scoreIn(id, last), freedoms: SEG.map((k) => +at(id, last)[k]) }));
must(scoreIn("CZ", last) === 44 && scoreIn("DE", last) === 43.5 && at("DE", last).access === "3" && at("MT", last).access === "4", "Czechia 44, Germany 43.5, access 3 in Germany and 4 in Malta (neighbours page)");
must(scoreIn("CO", last) === scoreIn("GD", last), "Colombia ties with Grenada (half-legal page)");
must(profile("co").recreational === "decriminalised" && profile("bz").recreational === "decriminalised", "Colombia and Belize are not labelled Legal (half-legal page)");
// scores next to the changes that moved none
const still = Object.fromEntries(["FR", "ID", "US", "VN", "IE", "DE"].map((id) => [id, scoreIn(id, last)]));
must(Object.keys(still).every((id) => scoreIn(id, last) === scoreIn(id, last - 1)), "France, Indonesia, the US, Vietnam, Ireland and Germany kept their scores (year pages)");

// ---------- Do the findings survive other weights? (docs/annual-report/check_weights.mjs)
const weights = JSON.parse(execFileSync("node", [path.join(root, "docs/annual-report/check_weights.mjs"), data], { encoding: "utf8", maxBuffer: 1 << 24 }));
must(weights.half.slower === 1 && weights.any.slower === 1, "the slowdown holds under every set of weights (How sure are we?)");
must(weights.half.top_two_worst <= 3, "Canada and Uruguay stay in the top three when weights move by up to half (How sure are we?)");
must(scores.every((r) => +at(r.id, last).score === +r.score_exact), "the yearly panel ends on today's scores (the country table)");
must(weights.by_size.every((r) => r.late.up < r.early.up && r.late.down > r.early.down), "fewer rises and more falls at every size of change (How sure are we?)");

// ---------- The history entries the text links to, with their sources
// The report fonts have Latin and Greek letters only. A title in another alphabet is shown in English here.
const english = { "https://ana.ir/fa/news/1066416/": "Ana News Agency — Death penalty for drug offences cut from eight cases to two (30 June 2026, in Persian)",
  "https://old.adilet.zan.kz/rus/docs/P1900000470": "Kazakhstan — Government resolution 470 of 2019, list of narcotic drugs, psychotropic substances and precursors, as amended on 24 February 2026 (in Russian)" };
const shown = (s) => {
  const title = english[s.url] ?? s.title;
  if (/(?![\p{Script=Latin}\p{Script=Greek}])\p{L}/u.test(title)) fail.push(`the report fonts cannot show this title, add an English one: ${title}`);
  return { title, url: s.url };
};
const text = fs.readdirSync(path.join(here, "chapters")).filter((f) => f.endsWith(".typ")).map((f) => fs.readFileSync(path.join(here, "chapters", f), "utf8")).join("\n");
const ids = [...new Set([...text.matchAll(/"([a-z][a-z0-9-]+-(?:19|20)\d\d)"/g)].map((m) => m[1]))];
const history = new Map(load(fs.readFileSync(path.join(root, "changes.yaml"), "utf8")).map((e) => [e.id, e]));
const events = {};
for (const id of ids) {
  const e = history.get(id);
  if (!e) { fail.push(`No history entry ${id}`); continue; }
  const all = (e.sources ?? []).filter((s) => s.url), best = all.filter((s) => !/wikipedia\.org/.test(s.url));
  events[id] = { title: e.title, date: String(e.date instanceof Date ? e.date.toISOString().slice(0, 10) : e.date), sources: (best.length ? best : all).slice(0, 2).map(shown) };
}
// The rises that came from legal access alone: how many were laws on medical cannabis?
const accessEvents = (a, b) => { const l = []; for (let y = a; y <= b; y++) for (const { id, name } of scores) {
  const [n, w] = [at(id, y), at(id, y - 1)];
  if (+n.score <= +w.score || !SEG.every((k) => (+n[k] !== +w[k]) === (k === "access"))) continue;
  const why = [...history.values()].filter((e) => e.before && e.country === id.toLowerCase() && String(e.date instanceof Date ? e.date.toISOString() : e.date).startsWith(String(y)));
  l.push({ year: y, id, name, medical: why.some((e) => e.category === "medical"), entries: why.map((e) => e.id) });
} return l; };
const accessRises = { early: accessEvents(2017, 2019), late: accessEvents(last - 2, last) };
must(accessRises.early.length === 22 && accessRises.early.filter((r) => r.medical).length === 20 && accessRises.late.length === 4 && accessRises.late.filter((r) => r.medical).length === 3, "20 of the 22 early access rises and 3 of the 4 late ones were medical cannabis (slowdown page)");
const medicine = Object.fromEntries(Object.entries(Object.groupBy(scores, (r) => r.medical)).map(([k, l]) => [k, l.length]));
if (fail.length) { console.error(fail.join("\n")); process.exit(1); }

const out = {
  world, gram: { counts: gram.counts, milder: gram.milder_practice.map((id) => id.toUpperCase()), five_years: gram.prison_five_years_or_more, living: hundred.map(({ exact, ...g }) => g) }, caught, executions, tickets, spain, malta, weights, events, moved26, fell25, means, sharing, rubric, canada, beside, still, access_rises: accessRises, medicine,
  generated: new Date().toISOString().slice(0, 10), year: last,
  countries: scores.map((r) => ({ id: r.id, name: r.name, score: +r.score_exact, legal: r.recreational === "Legal", freedoms: SEG.map((k) => +r[k]), gram: answer.get(r.id), change: +r.score_exact - +at(r.id, first).score })).sort((a, b) => b.score - a.score || a.name.localeCompare(b.name)),
  az: scores.map((r) => [r.id, r.name]).sort((a, b) => a[1].localeCompare(b[1], "en")).map(([id]) => id),
  rows, legal_people_millions: people(legal) / 1e6, legal_people_share: people(legal) / people(scores),
  counts: { ranked: scores.length, legal: legal.length, get: count("get", "yes", "some"), carry: count("carry", "yes", "some"), grow: count("grow", "yes", "some"), give: count("give", "yes", "some"), give_crime: count("give", "no"), use: count("use", "yes", "some"), use_fine: count("use", "fine"), visitors: rows.filter((r) => r.visitors === "open").length,
    all_five: rows.filter((r) => ["get", "carry", "grow", "give", "use"].every((a) => ["yes", "some"].includes(r[a][0]))).length },
  decade: { from: first, up: up.length, both: up.filter(({ id }) => +at(id, last).sharing > +at(id, first).sharing).map((r) => r.name).sort(), same: up.filter(({ id }) => +at(id, last).sharing === +at(id, first).sharing).length, never_moved: upFlat.length },
  uruguay: { groups: uyGroups, unknown: +uy.unknown, year: +uy.year, total: +uy.legal_total, routes: [["Shared, from a legal source", +uy.shared_legal], ["Pharmacy", +uy.pharmacy], ["Club", +uy.club], ["Own registered plants", +uy.registered_grow]] },
};
fs.writeFileSync(path.join(here, "data/report.json"), JSON.stringify(out, null, 1) + "\n");
console.log(JSON.stringify({ ...out, countries: out.countries.length, rows: rows.length, events: ids.length, weights: { ...weights, half: { ...weights.half, ranges: undefined } }, world: { ...world, years: undefined, moved: years.at(-1).moved } }, null, 1));
