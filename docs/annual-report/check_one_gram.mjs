// What the written law allows for one gram of cannabis, first offence, adult, from the profiles'
// possession penalty tables. Counts ranked countries only. Prints JSON; changes nothing.
//   node docs/annual-report/check_one_gram.mjs [grams]
import fs from "node:fs";
import path from "node:path";
import { load } from "js-yaml";
import { penaltyRow } from "../../src/lib/penalties.js";

const root = path.resolve(import.meta.dirname, "../..");
const amount = Number(process.argv[2] ?? 1);
const files = fs.readdirSync(path.join(root, "countries"), { withFileTypes: true })
  .map((f) => (f.isDirectory() ? `${f.name}/index.yaml` : f.name))
  .filter((f) => f.endsWith(".yaml") && fs.existsSync(path.join(root, "countries", f)));
// Profiles whose table alone does not answer the question, read by hand on 24 December 2026.
// The case is one gram of herbal cannabis, an adult's first offence, carried in public.
const READ = {
  ca: "legal", mk: "tolerated", al: "tolerated", ec: "tolerated", cr: "tolerated", la: "tolerated", th: "tolerated", // carrying your own small amount is not punished
  bo: "civil", es: "civil", br: "civil", hr: "civil", vn: "civil", // fine, notice, compulsory treatment, counselling or detention outside criminal law
  cl: "criminal_no_prison", ad: "criminal_no_prison", be: "criminal_no_prison", bg: "criminal_no_prison", fm: "criminal_no_prison", gy: "criminal_no_prison", ie: "criminal_no_prison", pa: "criminal_no_prison", sm: "criminal_no_prison", ve: "criminal_no_prison",
  sv: "tolerated", // the Constitutional Chamber took own use out of criminal punishment in 2012
  fi: "prison", dk: "prison", no: "prison", // the statute allows prison; the usual outcome is a fine
  gr: "prison", mg: "prison", za: "prison", ae: "prison", ls: "prison", sl: "prison", mw: "prison", mm: "prison", fj: "prison", ws: "prison", vu: "prison",
  au: "varies", us: "varies", ba: "varies", // depends on the state or entity
  hn: "unclear",
};
const out = { amount, ranked: 0, legal: [], tolerated: [], civil: [], criminal_no_prison: [], prison: [], life_or_death: [], varies: [], unclear: [] };
const terms = {};
for (const f of files) {
  const d = load(fs.readFileSync(path.join(root, "countries", f), "utf8"));
  if (d.disputed || d.dependency) continue;
  out.ranked++;
  const id = f.split(/[./]/)[0];
  const rows = (d.segments?.possession?.penalties ?? []).map(penaltyRow).filter((r) => r.repeat === 1);
  const size = (a) => a?.grams;
  if (READ[id]) { out[READ[id]].push(id); continue; }
  // Rows about an amount that includes ours; where the law sets no amount, the first (smallest) step.
  let hit = rows.filter((r) => (r.upto || r.over) && (size(r.over) ?? 0) < amount && (size(r.upto) ?? Infinity) >= amount);
  if (!hit.length && rows.length) hit = [rows[0]];
  if (!hit.length) { out.unclear.push(id); continue; }
  const days = Math.max(...hit.map((r) => r.prison?.days ?? r.prisonMin?.days ?? 0));
  if (hit.some((r) => r.death || r.life)) out.life_or_death.push(id);
  else if (days && hit.at(-1).treatment === "criminal") { out.prison.push(id); terms[id] = days; }
  else out[{ legal: "legal", tolerated: "tolerated", civil: "civil", criminal: "criminal_no_prison" }[hit.at(-1).treatment]].push(id);
}
const longest = Object.entries(terms).sort((a, b) => b[1] - a[1]);
const counts = Object.fromEntries(Object.entries(out).filter(([, v]) => Array.isArray(v)).map(([k, v]) => [k, v.length]));
console.log(JSON.stringify({ counts, ...out, prison_two_years_or_more: longest.filter(([, d]) => d >= 730).length, prison_five_years_or_more: longest.filter(([, d]) => d >= 1825).length, longest: longest.slice(0, 15) }, null, 1));
