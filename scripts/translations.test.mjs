// The translated essentials (docs/TRANSLATIONS.md): every fixed word exists in every language, every
// translated text has all languages and the same figures as its English, and amounts, terms and fines
// read correctly. A translation whose English has changed is not an error: the page shows the English
// (node scripts/data-status.cjs translations lists them).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import * as yaml from "js-yaml";
import { LANGS, ui, translate, amountText, termText, translatedPunishmentLines, fineText } from "../src/lib/i18n.js";
import { QUESTIONS, ANSWER_LABEL } from "../src/lib/answers.js";
import { TREATMENT, penaltyRow } from "../src/lib/penalties.js";
import { TIERS } from "../src/lib/tiers.js";

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const langs = Object.keys(LANGS);
const files = fs.readdirSync(path.join(root, "translations")).filter((f) => f.endsWith(".yaml"));

test("the fixed words of answers, penalties and score bands exist in every language", () => {
  const fixed = [
    ...QUESTIONS.flatMap((q) => [q.q, ...q.steps.flatMap((s) => [s.text, s.label])]), ...Object.values(ANSWER_LABEL),
    ...Object.values(TREATMENT).map((t) => t.label), ...TIERS.map((t) => t.name),
    // REC_LABEL and MED_LABEL of countries.js, which only the site build can load
    ...[...fs.readFileSync(path.join(root, "src/lib/countries.js"), "utf8").matchAll(/export const (?:REC|MED)_LABEL = \{([^}]*)\}/g)].flatMap((m) => [...m[1].matchAll(/: "([^"]+)"/g)].map((x) => x[1])),
  ].filter(Boolean);
  assert.ok(fixed.length > 45);
  const missing = langs.flatMap((l) => fixed.filter((x) => translate(l, x).en).map((x) => `${l}: ${x}`));
  assert.deepEqual(missing, []);
  const keys = Object.keys(ui("es")).sort();
  for (const l of langs) assert.deepEqual(Object.keys(ui(l)).sort(), keys, l);
});

// 1,000 = 1.000 = 1 000; 0.3 = 0,3
const figures = (s) => (s.replace(/(\d)[., \u00a0\u202f](?=\d{3}(?!\d))/g, "$1").replace(/(\d),(\d)/g, "$1.$2").match(/\d+(?:\.\d+)?/g) ?? []).sort().join(" ");
test("every translated text has all languages and the same figures as the English", () => {
  const wrong = [];
  for (const f of files) {
    const rows = yaml.load(fs.readFileSync(path.join(root, "translations", f), "utf8"));
    assert.ok(["yaml", "index"].some((k) => fs.existsSync(path.join(root, "countries", k === "yaml" ? f : f.replace(".yaml", "/index.yaml")))), `${f}: no such country`);
    for (const r of rows) for (const l of langs) {
      if (!r[l]) wrong.push(`${f} ${l}: missing "${r.en}"`);
      else if (figures(r[l]) !== figures(r.en)) wrong.push(`${f} ${l}: figures differ in "${r[l]}"`);
    }
  }
  assert.deepEqual(wrong, []);
});

test("a text that changed since it was translated is shown in English", () => {
  const own = [{ en: "Up to 5 g", es: "Hasta 5 g" }];
  assert.deepEqual(translate("es", "Up to  5 g", own), { text: "Hasta 5 g", en: false });
  assert.deepEqual(translate("es", "Up to 3 g", own), { text: "Up to 3 g", en: true });
});

test("amounts, terms, caning and fines read correctly", () => {
  const row = (x) => penaltyRow({ treatment: "criminal", ...x });
  assert.equal(amountText("de", row({ over: "1 plant", upto: "5 plants" })).text, "Über 1 Pflanze und bis zu 5 Pflanzen");
  assert.equal(amountText("es", row({ over: "0 g" })).text, "Cualquier cantidad");
  assert.equal(amountText("fr", row({ upto: "2.5 g", repeat: 2 })).repeat, "2e infraction");
  assert.equal(termText("es", row({ prison_min: "6 months", prison: "1 year" })), "6 meses – 1 año");
  assert.equal(termText("fr", row({ prison_min: "2 years", prison: "5 years" })), "2–5 ans");
  assert.equal(termText("de", row({ prison: "20 years", life: "possible" })), "Bis zu 20 Jahre oder lebenslange Haft");
  assert.equal(termText("pt", row({ death: true, life: "possible" })), "Pena de morte ou prisão perpétua");
  assert.equal(termText("de", row({})), null);
  assert.deepEqual(translatedPunishmentLines("es", row({ caning: [3, 9] })), ["3–9 golpes de vara"]);
  assert.deepEqual(translatedPunishmentLines("es", row({ prison: "1 year", caning: [3, 9] })), ["Hasta 1 año", "y 3–9 golpes de vara"]);
  assert.match(fineText("de", row({ fine: 30000 }), "EUR"), /^Bis zu 30\.000\s€$/);
});
