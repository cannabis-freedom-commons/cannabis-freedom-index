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
// The standard is the most the written law allows, so a country where a court may choose a fine still
// counts under prison. Prison includes any other custody under criminal law, such as weekend arrest.
// Profiles whose table alone does not answer the question, read by hand on 24 to 26 December 2026.
// The case is one gram of herbal cannabis, an adult's first offence, carried in public.
const READ = {
  ca: "legal", mk: "tolerated", al: "tolerated", ec: "tolerated", cr: "tolerated", th: "tolerated", // carrying your own small amount is not punished
  la: "civil", // Penal Code art. 320: under 5 g for own use, "regarded as victims and … sent for treatment"
  bo: "civil", es: "civil", br: "civil", hr: "civil", vn: "civil", // fine, notice, compulsory treatment, counselling or detention outside criminal law
  cl: "criminal_no_prison", gy: "criminal_no_prison", ie: "criminal_no_prison", sm: "criminal_no_prison", ve: "criminal_no_prison",
  sv: "tolerated", // the Constitutional Chamber took own use out of criminal punishment in 2012
  fi: "prison", dk: "prison", no: "prison", // the statute allows prison; the usual outcome is a fine
  nl: "prison", // Opium Act art. 11(1): custody of up to one month; prosecutors normally let up to 5 g go (Aanwijzing Opiumwet)
  bg: "prison", // Criminal Code art. 354a(3): one to six years; only a case the court finds minor ends in a fine, (5)
  be: "prison", // Royal Decree of 6 September 2017, art. 61 § 2, 2°: on the public highway the stricter level applies, six months to three years
  is: "prison", // Act 65/1974, art. 5: fines or prison up to six years; the usual outcome is a fine
  ar: "prison", // Law 23.737, art. 14: one month to two years for own use; courts dismiss many cases since Arriola (2009)
  pa: "prison", // Criminal Code arts. 54 and 320: day-fines, community work or weekend arrest, served in a prison
  ad: "prison", // Criminal Code arts. 47-50 and 545: arrest and a fine
  gr: "prison", mg: "prison", za: "prison", ae: "prison", ls: "prison", sl: "prison", mw: "prison", mm: "prison", fj: "prison", ws: "prison", vu: "prison",
  ch: "tolerated", // up to 10 g is not punishable, but cannabis is not legal there
  au: "varies", us: "varies", ba: "varies", fm: "varies", // depends on the state or entity
  hn: "unclear",
};
// Counted under prison because the statute allows it, although official policy or practice, as our profiles
// describe it, normally ends one gram without custody.
const MILDER = ["dk", "fi", "is", "nl", "no", "se"];
// Not a crime in these countries, but the police or a court may still lock someone up for days or weeks.
const DETENTION = ["az", "cn", "ee", "hr", "ru", "tm", "ua", "uz"];
const out = { amount, ranked: 0, legal: [], tolerated: [], civil: [], detention: [], criminal_no_prison: [], prison: [], life_or_death: [], varies: [], unclear: [] };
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
out.detention = out.civil.filter((id) => DETENTION.includes(id));
out.civil = out.civil.filter((id) => !DETENTION.includes(id));
if (out.detention.length !== DETENTION.length) throw new Error("a country with detention is no longer in the civil group: " + DETENTION);
if (MILDER.some((id) => !out.prison.includes(id))) throw new Error("a country with a milder official practice is no longer in the prison group");
const longest = Object.entries(terms).sort((a, b) => b[1] - a[1]);
const counts = Object.fromEntries(Object.entries(out).filter(([, v]) => Array.isArray(v)).map(([k, v]) => [k, v.length]));
console.log(JSON.stringify({ counts, ...out, milder_practice: MILDER, prison_two_years_or_more: longest.filter(([, d]) => d >= 730).length, prison_five_years_or_more: longest.filter(([, d]) => d >= 1825).length, longest: longest.slice(0, 15) }, null, 1));
