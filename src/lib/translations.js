// translations/<country id>.yaml: lists of { en, es, fr, pt, de } (docs/TRANSLATIONS.md). A country
// has a page in the other languages when it has a file here.
import * as yaml from "js-yaml";
import { places } from "./countries.js";
import { LANGS } from "./i18n.js";

const files = import.meta.glob("../../translations/*.yaml", { query: "?raw", import: "default", eager: true });
export const translations = new Map(Object.entries(files).map(([file, raw]) => [file.match(/([a-z]+)\.yaml$/)[1], yaml.load(raw)]));
export const translatedPlaces = places.filter((c) => translations.has(c.slug));

// hreflang links of a page that exists in every language: [language, path after the base]
export const alternates = (path) => [["en", path], ...Object.keys(LANGS).map((l) => [l, `${l}/${path}`])];
export const alternatesOf = (c) => (translations.has(c.slug) ? alternates(`country/${c.slug}/`) : null);
