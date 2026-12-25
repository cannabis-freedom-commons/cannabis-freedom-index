// Do the report's findings and the ranking survive other weights for the six freedoms?
// node docs/annual-report/check_weights.mjs [folder with scores.csv and panel.csv]   (default: dist/data)
// Draws random weights around ours, rescores the 196 ranked countries each time and prints JSON.
// draft/build-data.mjs runs this too and puts the result into the report.
import fs from "node:fs";
import path from "node:path";

const DRAWS = 1000;
const SEG = ["possession", "cultivation", "enforcement", "sharing", "consumption", "access"], OURS = [25, 25, 20, 10, 10, 10];
const dir = process.argv[2] ?? path.join(import.meta.dirname, "../../dist/data");
const csv = (f) => {
  const rows = [[""]]; let quoted = false;
  for (const c of fs.readFileSync(path.join(dir, f), "utf8").replace(/\r\n/g, "\n")) {
    const row = rows.at(-1);
    if (c === '"') quoted = !quoted;
    else if (c === "," && !quoted) row.push("");
    else if (c === "\n" && !quoted) rows.push([""]);
    else row[row.length - 1] += c;
  }
  const [head, ...body] = rows.filter((r) => r.length > 1);
  return body.map((r) => Object.fromEntries(head.map((h, i) => [h, r[i]]))).filter((r) => r.disputed !== "true" && !r.dependency_of);
};
const points = (r) => SEG.map((k) => +r[k]);
const now = csv("scores.csv").map((r) => ({ id: r.id, name: r.name, points: points(r), score: +r.score_exact }));
const panel = new Map(csv("panel.csv").map((r) => [r.id + r.year, { year: +r.year, points: points(r) }]));
const last = Math.max(...[...panel.values()].map((r) => r.year));
const score = (p, w) => p.reduce((n, x, i) => n + x * w[i], 0) / 10;
if (now.some((c) => Math.abs(score(c.points, OURS) - c.score) > 0.001)) throw new Error("the weights here are not the ones in segments.yaml");

// yearly rises and falls in a span, counting changes of at least `min` points
const moves = (from, to, w, min = 1e-6) => {
  let up = 0, down = 0;
  for (let y = from; y <= to; y++) for (const { id } of now) {
    const d = score(panel.get(id + y).points, w) - score(panel.get(id + (y - 1)).points, w);
    if (d >= min) up++; else if (d <= -min) down++;
  }
  return { up, down };
};
const rank = (w) => { const all = now.map((c) => score(c.points, w)); return all.map((s) => 1 + all.filter((x) => x > s + 1e-9).length); };
let seed = 2027; // fixed, so that every run gives the same figures (mulberry32)
const random = () => { seed = (seed + 0x6d2b79f5) | 0; let t = Math.imul(seed ^ (seed >>> 15), 1 | seed); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 2 ** 32; };
const to100 = (w) => { const sum = w.reduce((a, b) => a + b); return w.map((x) => (x / sum) * 100); };
const at = (list, p) => list.toSorted((a, b) => a - b)[Math.round(p * (list.length - 1))];
const correlation = (a, b) => {
  const ma = a.reduce((x, y) => x + y) / a.length, mb = b.reduce((x, y) => x + y) / b.length;
  let ab = 0, aa = 0, bb = 0; a.forEach((x, i) => { ab += (x - ma) * (b[i] - mb); aa += (x - ma) ** 2; bb += (b[i] - mb) ** 2; });
  return ab / Math.sqrt(aa * bb);
};
const base = rank(OURS);
const test = (draw) => {
  const seen = now.map(() => []), rho = []; let slower = 0;
  for (let k = 0; k < DRAWS; k++) {
    const w = to100(draw()), r = rank(w);
    r.forEach((x, i) => seen[i].push(x)); rho.push(correlation(r, base));
    const a = moves(last - 9, last - 7, w), b = moves(last - 2, last, w);
    if (b.up * 2 < a.up && b.down > a.down) slower++;
  }
  const ranges = now.map((c, i) => ({ id: c.id, name: c.name, rank: base[i], low: at(seen[i], 0.05), high: at(seen[i], 0.95), worst: Math.max(...seen[i]) })).sort((a, b) => a.rank - b.rank || a.name.localeCompare(b.name));
  return { draws: DRAWS, correlation: at(rho, 0.5), first: { name: ranges[0].name, share: seen[now.findIndex((c) => c.id === ranges[0].id)].filter((x) => x === 1).length / DRAWS }, top_two_worst: Math.max(ranges[0].worst, ranges[1].worst), slower: slower / DRAWS, ranges };
};
const half = test(() => OURS.map((x) => x * (0.5 + random()))), any = test(() => OURS.map(() => -Math.log(1 - random())));
const all = now.map((c) => c.score);
const climb = now.map((c, i) => base[i] - 1 - all.filter((s, j) => j !== i && s > c.score + 2 + 1e-9).length);
console.log(JSON.stringify({
  half, any: { ...any, ranges: undefined },
  sharing_a_score: all.filter((s, i) => all.some((x, j) => j !== i && x === s)).length,
  two_points_more: { typical: at(climb, 0.5), most: Math.max(...climb) },
  by_size: [0, 2, 5, 10].map((min) => ({ min, early: moves(last - 9, last - 7, OURS, min || 1e-6), late: moves(last - 2, last, OURS, min || 1e-6) })),
}, null, 1));
