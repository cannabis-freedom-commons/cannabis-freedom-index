// The weekly law watch: reads news feeds in many languages for headlines about cannabis law, sorts
// them by country and writes a list for a person to work through. It changes no data: a headline is
// a lead, never a source (docs/LAW-WATCH.md says what to do with one).
//   node scripts/law-watch.mjs                 print the list for the last 7 days
//   node scripts/law-watch.mjs --days 14       a longer window
//   node scripts/law-watch.mjs --out list.md   write it to a file; writes nothing when there is nothing
//   node scripts/law-watch.mjs --seen old.md   leave out headlines already in an earlier list
// .github/workflows/law-watch.yml runs it every Monday and opens an issue with the result.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import * as yaml from "js-yaml";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

// One feed per language and edition. `q` is the search; `plant` and `law` must both match the
// headline itself, because a search also finds pages that only mention the words somewhere.
// `home` is where an unplaced headline of that edition most likely belongs; left out for languages
// spoken in many countries.
const PLANT = /cannabis|marijuana|marihuana|\bhemp\b|\bweed\b|\bganja\b|\bTHC\b|\bCBD\b/i;
const LAW_EN = /\b(laws?|legal\w*|legisl\w*|bills?|acts?|decriminali[sz]\w*|court|ruling|rules?|regulat\w*|parliament|senate|congress|cabinet|minister|president|governor|decree|ban(s|ned)?|vot\w+|amend\w*|reform\w*|penalt\w*|schedul\w*|reschedul\w*|referendum|licen[cs]\w*)\b/i;
export const FEEDS = [
  { hl: "en", gl: "US", q: "(cannabis OR marijuana) (law OR bill OR court OR decriminalize OR legalize)", plant: PLANT, law: LAW_EN },
  { hl: "en-GB", gl: "GB", q: "cannabis (law OR bill OR parliament OR minister OR court)", plant: PLANT, law: LAW_EN },
  { hl: "en-IN", gl: "IN", q: "(cannabis OR ganja OR hemp) (law OR High Court OR policy OR NDPS)", plant: PLANT, law: LAW_EN },
  { hl: "en-ZA", gl: "ZA", q: "(cannabis OR dagga) (law OR bill OR regulations OR court)", plant: /cannabis|dagga|hemp|marijuana/i, law: LAW_EN },
  { hl: "en-NG", gl: "NG", q: "(cannabis OR marijuana OR hemp) (law OR bill OR legalise) Africa", plant: PLANT, law: LAW_EN },
  { hl: "en", gl: "JM", q: "(cannabis OR ganja) (law OR bill OR amendment) Caribbean", plant: PLANT, law: LAW_EN },
  { hl: "es", gl: "ES", q: "(cannabis OR marihuana) (ley OR decreto OR tribunal OR congreso)", plant: /cannabis|marihuana|cáñamo/i, law: /\b(ley(es)?|legal\w*|legisl\w*|decreto|tribunal|supremo|congreso|senado|proyecto|regul\w*|despenaliz\w*|prohib\w*|reforma|ministerio|licencias?)\b/i },
  { hl: "es-419", gl: "MX", q: "(cannabis OR marihuana) (ley OR Suprema Corte OR congreso OR reglamento)", plant: /cannabis|marihuana|mariguana|cáñamo/i, law: /\b(ley(es)?|legal\w*|legisl\w*|decreto|corte|congreso|senado|proyecto|regula\w*|reglamento|despenaliz\w*|prohib\w*|reforma)\b/i },
  { hl: "pt-BR", gl: "BR", q: "(cannabis OR maconha) (lei OR STF OR Anvisa OR projeto)", plant: /cannabis|maconha|cânhamo/i, law: /\b(leis?|legal\w*|legisl\w*|STF|STJ|Anvisa|projetos?|regul\w*|descriminaliz\w*|decreto|senado|câmara|proib\w*)\b/i, home: "br" },
  { hl: "fr", gl: "FR", q: "cannabis (loi OR décret OR légalisation OR dépénalisation OR parlement)", plant: /cannabis|chanvre/i, law: /(^|[^\p{L}])(lois?|légal\p{L}*|législ\p{L}*|décrets?|dépénalis\p{L}*|parlement|sénat|assemblée|conseil d.état|interdi\p{L}*|réglement\p{L}*|réforme)(?!\p{L})/iu },
  { hl: "de", gl: "DE", q: "Cannabis (Gesetz OR Bundestag OR Urteil OR Legalisierung OR Verordnung)", plant: /cannabis|hanf/i, law: /gesetz|bundestag|bundesrat|urteil|gericht|legalis|verordnung|verbot|reform/i },
  { hl: "it", gl: "IT", q: "cannabis (legge OR decreto OR Corte OR Cassazione OR referendum)", plant: /cannabis|canapa/i, law: /\b(legg[ei]|legal\w*|decreto|corte|cassazione|consulta|tar|referendum|divieto|senato|camera)\b/i, home: "it" },
  { hl: "nl", gl: "NL", q: "(cannabis OR wiet OR hennep) (wet OR Kamer OR rechter OR wietproef)", plant: /cannabis|wiet|hennep|coffeeshop/i, law: /\b(wet\w*|kamer|rechter|raad van state|verbod|legalis\w*|wietproef|kabinet|minister)\b/i, home: "nl" },
  { hl: "pl", gl: "PL", q: "(marihuana OR konopie) (ustawa OR sejm OR sąd OR depenalizacja)", plant: /marihuan|konop|cannabis/i, law: /ustaw|sejm|senat|sąd|depenaliz|legaliz|rozporządz|przepis/i, home: "pl" },
  { hl: "cs", gl: "CZ", q: "(konopí OR marihuana) (zákon OR sněmovna OR soud OR vláda)", plant: /konop|marihuan|cannabis/i, law: /zákon|sněmovn|senát|soud|vlád|legaliz|novel|vyhlášk/i, home: "cz" },
  { hl: "el", gl: "GR", q: "κάνναβη (νόμος OR νομοσχέδιο OR βουλή OR δικαστήριο)", plant: /κάνναβ|κανναβ/i, law: /νόμο|νομοσχ|βουλή|δικαστ|νομιμοπ|απαγόρ/i, home: "gr" },
  { hl: "tr", gl: "TR", q: "(kenevir OR esrar) (kanun OR yasa OR yönetmelik OR mahkeme)", plant: /kenevir|esrar/i, law: /kanun|yasa|yönetmelik|mahkeme|meclis|yargıtay/i, home: "tr" },
  { hl: "th", gl: "TH", q: "กัญชา (กฎหมาย OR พ.ร.บ. OR ประกาศ OR กฎกระทรวง)", plant: /กัญชา|กัญชง/, law: /กฎ|พ\.ร\.บ|ประกาศ|ครม|สภา|ศาล/, home: "th" },
  { hl: "id", gl: "ID", q: "ganja (undang-undang OR DPR OR Mahkamah OR legalisasi)", plant: /ganja/i, law: /undang|\bUU\b|\bDPR\b|mahkamah|\bMK\b|legalis|revisi/i, home: "id" },
  { hl: "ja", gl: "JP", q: "大麻 (法 OR 改正 OR 裁判 OR 規制)", plant: /大麻/, law: /法改正|改正|規制|法律|取締法|栽培規制法|最高裁|違憲|施行/, home: "jp" },
  { hl: "ko", gl: "KR", q: "대마 (법 OR 개정안 OR 헌법재판소 OR 합법화)", plant: /대마/, law: /법안|개정|합법|헌재|헌법재판소|규제|국회/, home: "kr" },
  { hl: "ar", gl: "EG", q: "(القنب OR الحشيش) (قانون OR مجلس النواب OR مرسوم OR تقنين)", plant: /القنب|الحشيش|الكيف/, law: /قانون|مرسوم|تقنين|البرلمان|مجلس النواب|المحكمة/ },
];

// What a headline says has happened. The order matters: the first match wins.
const DONE = /\b(sign(s|ed)|pass(es|ed)|approv(es|ed)|enact(s|ed)|adopt(s|ed)|takes? effect|in force|comes? into (force|effect)|rul(es|ed|ing)(?! out)|strikes? down|struck down|overturn(s|ed)|repeal(s|ed)|legali[sz]es|decriminali[sz]es|bans|gazett\w+|aprueb\w+|aprobó|promulg\w+|publica(do)?|entra en vigor|aprova\w*|sanciona\w*|adopte\w*|promulgu\w*|entre en vigueur|verabschiedet|beschließt|beschlossen|tritt in kraft|urteil|approvat\w*|uchwali\w*|schválil\w*|ψήφισ\w*)\b|施行|成立|通過|통과|시행|ประกาศ|أقر|صادق/iu;
// Everyday crime news belongs to the tracker, not here (AGENTS.md)
const CRIME = /\b(seiz\w+|arrest\w*|smuggl\w+|busted|haul|jailed|stabb\w+|detenid\w+|incaut\w+|decomis\w+|apreend\w+|pres[oa]s?|saisi\w*|interpell\w+|festgenommen|razzia|sequestr\w+|arrestat\w+)\b|逮捕|容疑|검거|체포|yasa dışı/iu;

// Adjectives that name a country in English headlines, where the country's own name is missing
const ADJECTIVES = { de: "German|Bundestag", nl: "Dutch", fr: "French", es: "Spanish", it: "Italian", pt: "Portuguese", gr: "Greek", pl: "Polish", cz: "Czech", ch: "Swiss", th: "Thai", jp: "Japanese", kr: "South Korean", in: "Indian", il: "Israeli|Knesset", br: "Brazilian", mx: "Mexican", ar: "Argentin(?:e|ian)", co: "Colombian", cl: "Chilean", ca: "Canadian|Health Canada", au: "Australian|Queensland|NSW", nz: "Kiwi", gb: "UK|British|Scottish|England|Westminster", ie: "Irish|Dáil", za: "South African", ma: "Moroccan", mw: "Malawian", gh: "Ghanaian", ke: "Kenyan", ng: "Nigerian|NDLEA", ug: "Ugandan", jm: "Jamaican", us: "U\\.S\\.|Gov\\.|Governor|Circuit|Mass\\.|NJ|State cannabis|DEA|FDA|IRS|Congress|SCOTUS|Trump|Schedule III", ph: "Philippine|Filipino", my: "Malaysian", id: "Indonesian", vn: "Vietnamese", ua: "Ukrainian", tr: "Turkish", lb: "Lebanese", se: "Swedish", no: "Norwegian", dk: "Danish", fi: "Finnish", si: "Slovenian", mt: "Maltese", bm: "Bermudian", bb: "Barbadian|Bajan" };
// Names that are also ordinary words or part of another name
const SKIP_NAMES = new Set(["Georgia", "Jersey", "Niger", "Guinea", "Congo", "Dominica", "Chad", "Mali", "Oman"]);

const escapeRe = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
// \b knows only Latin letters without accents, so word edges are written out for every script
const word = (alternatives) => new RegExp(`(?<![\\p{L}\\p{N}])(?:${alternatives})(?![\\p{L}\\p{N}])`, "u");

// Every place of the index with the patterns that find it in a headline, longest names first, so
// that "South Sudan" is not read as Sudan.
export function loadPlaces(root = ROOT) {
  const dir = path.join(root, "countries");
  const places = [];
  for (const f of fs.readdirSync(dir)) {
    const federation = !f.endsWith(".yaml");
    const id = f.replace(/\.yaml$/, "");
    const data = yaml.load(fs.readFileSync(path.join(dir, federation ? `${id}/index.yaml` : f), "utf8"));
    const updated = data.updated instanceof Date ? data.updated.toISOString().slice(0, 10) : String(data.updated).slice(0, 10);
    const units = federation ? fs.readdirSync(path.join(dir, id)).filter((x) => x !== "index.yaml").map((x) => yaml.load(fs.readFileSync(path.join(dir, id, x), "utf8")).name) : [];
    places.push({ id, name: data.name, updated, recreational: data.recreational, medical: data.medical, units });
  }
  const languages = [...new Set(FEEDS.map((f) => f.hl.split("-")[0]))];
  const names = languages.map((l) => new Intl.DisplayNames([l], { type: "region", fallback: "none" }));
  const patterns = [];
  for (const p of places) {
    const all = new Set([p.name, ...p.units]);
    for (const n of names) { try { const x = n.of(p.id.toUpperCase()); if (x && x.length > 2) all.add(x); } catch { /* a code of our own, such as Somaliland's */ } }
    for (const x of all) if (!SKIP_NAMES.has(x) || x === p.name && !p.units.length && x !== "Georgia" && x !== "Jersey") patterns.push({ id: p.id, length: x.length, re: word(escapeRe(x)) });
    if (ADJECTIVES[p.id]) patterns.push({ id: p.id, length: 1, re: word(ADJECTIVES[p.id]) });
  }
  patterns.sort((a, b) => b.length - a.length);
  return { places: new Map(places.map((p) => [p.id, p])), patterns };
}

export const placeOf = (title, patterns, home) => patterns.find((p) => p.re.test(title))?.id ?? home ?? null;

const decode = (s) => s.replace(/<!\[CDATA\[([\s\S]*?)\]\]>/g, "$1").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, '"').replace(/&#39;|&apos;/g, "'").replace(/&nbsp;/g, " ").replace(/&amp;/g, "&").replace(/\s+/g, " ").trim();
export function parseFeed(xml) {
  return [...xml.matchAll(/<item>([\s\S]*?)<\/item>/g)].map(([, item]) => {
    const tag = (name) => decode(item.match(new RegExp(`<${name}\\b[^>]*>([\\s\\S]*?)</${name}>`))?.[1] ?? "");
    const publisher = tag("source");
    let title = tag("title");
    if (publisher && title.endsWith(` - ${publisher}`)) title = title.slice(0, -publisher.length - 3);
    const date = new Date(tag("pubDate"));
    return { title, publisher, url: tag("link"), date: Number.isNaN(+date) ? null : date.toISOString().slice(0, 10) };
  });
}

// Two headlines tell the same story when most of their longer words are the same.
const tokens = (title) => new Set(title.toLowerCase().normalize("NFKD").match(/[\p{L}\p{N}]{4,}/gu) ?? []);
export function sameStory(a, b) {
  const A = tokens(a), B = tokens(b);
  if (!A.size || !B.size) return a === b;
  const both = [...A].filter((x) => B.has(x)).length;
  return both / Math.min(A.size, B.size) >= 0.6 && both >= 2;
}

// Keep headlines about law, drop crime reports and repeats, and place each in a country.
export function sift(items, { patterns, seen = [] }) {
  const kept = [];
  for (const x of items) {
    if (!x.feed.plant.test(x.title) || !x.feed.law.test(x.title)) continue;
    const done = DONE.test(x.title);
    if (CRIME.test(x.title) && !done) continue;
    if (seen.some((t) => sameStory(t, x.title))) continue;
    const place = placeOf(x.title, patterns, x.feed.home);
    const twin = kept.find((k) => k.place === place && sameStory(k.title, x.title));
    if (twin) { twin.others += 1; twin.done ||= done; continue; }
    kept.push({ ...x, place, done, others: 0 });
  }
  return kept;
}

// Headlines are written by strangers and end up in an issue: no links of theirs, no mentions, no markup.
export const safe = (s) => s.replace(/[\u0000-\u001f\u200b-\u200f\u202a-\u202e\u2066-\u2069]/g, "").replace(/[\\`*_{}[\]<>|~]/g, "").replace(/@(?=\w)/g, "@\u200b").replace(/#(?=\d)/g, "#\u200b").replace(/https?:\/\//g, "").slice(0, 220).trim();
const safeUrl = (u) => (/^https:\/\/[^\s()<>"]+$/.test(u) ? u.replace(/\?oc=5$/, "") : null);

// GitHub refuses an issue over 65,536 characters, and the feed's links are long: when a list would
// not fit, fewer headlines are shown per country.
const UNPLACED = 12, DUE = 10, MAX_LENGTH = 60000;
export function report(kept, options) {
  for (const perPlace of [6, 4, 3, 2, 1]) {
    const text = draw(kept, { ...options, perPlace });
    if (text.length <= MAX_LENGTH || perPlace === 1) return text.slice(0, MAX_LENGTH);
  }
}
function draw(kept, { places, from, to, failed = [], perPlace }) {
  const line = (x) => { const url = safeUrl(x.url), text = safe(x.title); return `- [ ] ${url ? `[${text}](${url})` : text} · ${safe(x.publisher)}${x.date ? `, ${x.date}` : ""}${x.others ? ` · ${x.others} more like it` : ""}`; };
  const groups = [...Map.groupBy(kept.filter((x) => x.place), (x) => x.place)]
    .map(([id, list]) => ({ p: places.get(id), list: list.sort((a, b) => b.done - a.done || b.others - a.others) }))
    .sort((a, b) => a.p.name.localeCompare(b.p.name));
  const section = (heading, groupsShown, pick) => {
    const parts = groupsShown.map((g) => ({ ...g, list: g.list.filter(pick) })).filter((g) => g.list.length);
    if (!parts.length) return [];
    return [`## ${heading}`, "", ...parts.flatMap((g) => [
      `### ${g.p.name}`, "",
      `On the site: recreational ${g.p.recreational}, medical ${g.p.medical}; profile reviewed ${g.p.updated} · [profile](https://cannabisfreedom.fyi/country/${g.p.id}/)`, "",
      ...g.list.slice(0, perPlace).map(line), ...(g.list.length > perPlace ? [`- … and ${g.list.length - perPlace} more`] : []), "",
    ])];
  };
  const loose = kept.filter((x) => !x.place).sort((a, b) => b.done - a.done || b.others - a.others);
  const due = [...places.values()].sort((a, b) => a.updated.localeCompare(b.updated) || a.name.localeCompare(b.name)).slice(0, DUE);
  return [
    `Headlines about cannabis law from ${from} to ${to}, collected by \`scripts/law-watch.mjs\`. Each is a lead, not a source: read the law or the official page before changing anything, as in [docs/LAW-WATCH.md](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/blob/main/docs/LAW-WATCH.md).`, "",
    ...section("The law may have changed", groups, (x) => x.done),
    ...section("Proposals, debates and the rest", groups, (x) => !x.done),
    ...(loose.length ? ["## Country not recognised", "", ...loose.slice(0, UNPLACED).map(line), ...(loose.length > UNPLACED ? [`- … and ${loose.length - UNPLACED} more`] : []), ""] : []),
    "## Profiles due for a check", "", "The ones reviewed longest ago:", "",
    ...due.map((p) => `- [ ] [${p.name}](https://cannabisfreedom.fyi/country/${p.id}/), reviewed ${p.updated}`), "",
    ...(failed.length ? [`Feeds that could not be read this time: ${failed.join(", ")}.`, ""] : []),
  ].join("\n");
}

async function read(feed, days) {
  const url = `https://news.google.com/rss/search?q=${encodeURIComponent(`${feed.q} when:${days}d`)}&hl=${feed.hl}&gl=${feed.gl}&ceid=${feed.gl}:${feed.hl}`;
  const res = await fetch(url, { headers: { "User-Agent": "Mozilla/5.0 (compatible; law-watch)" }, signal: AbortSignal.timeout(20000) });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return parseFeed(await res.text()).map((x) => ({ ...x, feed }));
}

async function main() {
  const arg = (name) => { const i = process.argv.indexOf(name); return i > 0 ? process.argv[i + 1] : null; };
  const days = Math.min(60, Math.max(1, Number(arg("--days") ?? 7) || 7));
  const items = [], failed = [];
  // four at a time: quick, and easy on the feeds
  const queue = [...FEEDS];
  await Promise.all(Array.from({ length: 4 }, async () => {
    for (let feed; (feed = queue.shift());) {
      try { items.push(...await read(feed, days)); } catch (e) { failed.push(`${feed.hl}-${feed.gl} (${safe(String(e.message))})`); }
    }
  }));
  // no feed at all means the watch is broken: fail loudly instead of reporting a quiet week
  if (failed.length === FEEDS.length) { console.error(`No feed could be read: ${failed.join(", ")}`); process.exit(1); }
  const from = new Date(Date.now() - days * 864e5).toISOString().slice(0, 10), to = new Date().toISOString().slice(0, 10);
  const recent = items.filter((x) => !x.date || x.date >= from);
  const { places, patterns } = loadPlaces();
  const seenFile = arg("--seen");
  const seen = seenFile && fs.existsSync(seenFile) ? [...fs.readFileSync(seenFile, "utf8").matchAll(/^- \[[ x]\] \[?(.+?)(?:\]\(| · )/gm)].map((m) => m[1]) : [];
  const kept = sift(recent, { patterns, seen });
  console.error(`${items.length} headlines read, ${kept.length} kept, ${failed.length} of ${FEEDS.length} feeds failed`);
  if (!kept.length) return;
  const text = report(kept, { places, from, to, failed });
  const out = arg("--out");
  if (out) fs.writeFileSync(out, text); else console.log(text);
}
if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) await main();
