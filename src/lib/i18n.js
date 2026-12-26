// The essentials of a profile in other languages: /es/, /fr/, /pt/ and /de/ (docs/TRANSLATIONS.md).
// This file holds the fixed words: the page's own labels, the general quick answers of
// answers.js, statuses, and how amounts, prison terms and fines are written. What a profile says
// itself (its summary, own answers, the names of its penalty steps) is in translations/<id>.yaml.
// Both look a text up by its English original, so a text that has changed since it was
// translated is not found and is shown in English instead of in an outdated translation.

import { punishmentLines } from "./penalties.js";

export const LANGS = { es: "Español", fr: "Français", pt: "Português", de: "Deutsch" };

const UI = {
  es: {
    always: "en todos los casos", rank: "#{r} de {n} en el mundo",
    siteTitle: "Leyes del cannabis por país", intro: "Qué está permitido, qué puede pasar y cuáles son las penas, país por país. Cuanto más alta es la puntuación (de 0 a 100), más libertad.",
    question: "¿Es legal el cannabis?", of100: "de 100", recreational: "Uso recreativo", medical: "Uso medicinal", answers: "Respuestas rápidas",
    possession: "Penas por posesión", cultivation: "Penas por cultivo", amount: "Cantidad", happens: "Qué ocurre", punishment: "Prisión u otra pena", fine: "Multa",
    notes: "Las notas, condiciones y fuentes de cada pena están solo en la versión en inglés.", full: "Perfil completo en inglés", all: "Todos los países en español", updated: "Perfil actualizado el",
    ai: "Traducido con inteligencia artificial y no revisado por un hablante nativo. En caso de duda vale la versión en inglés. No es asesoramiento jurídico.",
    stale: "Parte del texto ha cambiado desde la traducción y aparece en inglés.", other: "En otros idiomas", english: "Inglés", country: "País", score: "Puntuación",
    coverage: "Hay {n} países traducidos. El resto está en inglés.",
  },
  fr: {
    always: "dans tous les cas", rank: "#{r} sur {n} dans le monde",
    siteTitle: "Les lois sur le cannabis par pays", intro: "Ce qui est permis, ce que vous risquez et les peines prévues, pays par pays. Plus le score (de 0 à 100) est élevé, plus la liberté est grande.",
    question: "Le cannabis est-il légal ?", of100: "sur 100", recreational: "Usage récréatif", medical: "Usage médical", answers: "Réponses rapides",
    possession: "Peines pour détention", cultivation: "Peines pour culture", amount: "Quantité", happens: "Ce qui se passe", punishment: "Prison ou autre peine", fine: "Amende",
    notes: "Les notes, conditions et sources de chaque peine ne figurent que dans la version anglaise.", full: "Profil complet en anglais", all: "Tous les pays en français", updated: "Profil mis à jour le",
    ai: "Traduit par intelligence artificielle, sans relecture par une personne de langue maternelle. En cas de doute, la version anglaise fait foi. Ceci n'est pas un conseil juridique.",
    stale: "Une partie du texte a changé depuis la traduction et apparaît en anglais.", other: "Dans d'autres langues", english: "Anglais", country: "Pays", score: "Score",
    coverage: "{n} pays sont traduits. Les autres sont en anglais.",
  },
  pt: {
    always: "em todos os casos", rank: "#{r} em {n} no mundo",
    siteTitle: "As leis da canábis por país", intro: "O que é permitido, o que pode acontecer e quais são as penas, país a país. Quanto mais alta a pontuação (de 0 a 100), maior a liberdade.",
    question: "A canábis é legal?", of100: "em 100", recreational: "Uso recreativo", medical: "Uso medicinal", answers: "Respostas rápidas",
    possession: "Penas por posse", cultivation: "Penas por cultivo", amount: "Quantidade", happens: "O que acontece", punishment: "Prisão ou outra pena", fine: "Multa",
    notes: "As notas, condições e fontes de cada pena estão só na versão inglesa.", full: "Perfil completo em inglês", all: "Todos os países em português", updated: "Perfil atualizado em",
    ai: "Traduzido por inteligência artificial e não revisto por um falante nativo. Em caso de dúvida vale a versão inglesa. Não é aconselhamento jurídico.",
    stale: "Parte do texto mudou desde a tradução e aparece em inglês.", other: "Noutras línguas", english: "Inglês", country: "País", score: "Pontuação",
    coverage: "Há {n} países traduzidos. Os restantes estão em inglês.",
  },
  de: {
    always: "in jedem Fall", rank: "#{r} von {n} weltweit",
    siteTitle: "Cannabis-Gesetze nach Ländern", intro: "Was erlaubt ist, was passieren kann und welche Strafen gelten, Land für Land. Je höher die Punktzahl (0 bis 100), desto mehr Freiheit.",
    question: "Ist Cannabis legal?", of100: "von 100", recreational: "Freizeitkonsum", medical: "Medizinische Nutzung", answers: "Kurz beantwortet",
    possession: "Strafen für Besitz", cultivation: "Strafen für Anbau", amount: "Menge", happens: "Was passiert", punishment: "Haft oder andere Strafe", fine: "Geldstrafe",
    notes: "Anmerkungen, Bedingungen und Quellen zu den einzelnen Strafen stehen nur in der englischen Fassung.", full: "Vollständiges Profil auf Englisch", all: "Alle Länder auf Deutsch", updated: "Profil aktualisiert am",
    ai: "Mit künstlicher Intelligenz übersetzt und nicht von Muttersprachlern geprüft. Im Zweifel gilt die englische Fassung. Keine Rechtsberatung.",
    stale: "Ein Teil des Textes hat sich seit der Übersetzung geändert und steht auf Englisch da.", other: "In anderen Sprachen", english: "Englisch", country: "Land", score: "Punkte",
    coverage: "{n} Länder sind übersetzt. Die übrigen gibt es auf Englisch.",
  },
};
export const ui = (lang) => UI[lang];
export const colon = (lang) => (lang === "fr" ? "\u00a0:" : ":"); // French sets a space before it

// [English, Spanish, French, Portuguese, German]
const WORDS = [
  // statuses and score bands
  ["Legal", "Legal", "Légal", "Legal", "Legal"],
  ["Partly legal / tolerated", "Parcialmente legal o tolerado", "Partiellement légal ou toléré", "Parcialmente legal ou tolerado", "Teilweise legal oder geduldet"],
  ["Decriminalized", "Despenalizado", "Dépénalisé", "Descriminalizado", "Entkriminalisiert"],
  ["Illegal", "Ilegal", "Illégal", "Ilegal", "Illegal"],
  ["Death penalty", "Pena de muerte", "Peine de mort", "Pena de morte", "Todesstrafe"],
  ["Limited", "Limitado", "Limité", "Limitado", "Eingeschränkt"],
  ["None verified", "Ninguno verificado", "Aucun vérifié", "Nenhum verificado", "Nicht belegt"],
  ["Free", "Libre", "Libre", "Livre", "Frei"],
  ["Legal with limits", "Legal con límites", "Légal avec des limites", "Legal com limites", "Legal mit Grenzen"],
  ["Tolerant", "Tolerante", "Tolérant", "Tolerante", "Tolerant"],
  ["Restrictive", "Restrictivo", "Restrictif", "Restritivo", "Restriktiv"],
  ["Prohibition", "Prohibición", "Interdiction", "Proibição", "Verbot"],
  ["Severe prohibition", "Prohibición severa", "Interdiction sévère", "Proibição severa", "Strenges Verbot"],
  // what happens (penalties.js)
  ["Tolerated", "Tolerado", "Toléré", "Tolerado", "Geduldet"],
  ["Administrative", "Administrativo", "Administratif", "Administrativo", "Ordnungswidrigkeit"],
  ["Criminal", "Penal", "Pénal", "Penal", "Strafbar"],
  // quick answers (answers.js)
  ["Can I carry it?", "¿Puedo llevarlo encima?", "Puis-je en avoir sur moi ?", "Posso ter comigo?", "Darf ich es bei mir haben?"],
  ["Can I grow it?", "¿Puedo cultivarlo?", "Puis-je en cultiver ?", "Posso cultivar?", "Darf ich es anbauen?"],
  ["Can I buy it?", "¿Puedo comprarlo?", "Puis-je en acheter ?", "Posso comprar?", "Kann ich es kaufen?"],
  ["Can I use it in public?", "¿Puedo consumirlo en público?", "Puis-je en consommer en public ?", "Posso consumir em público?", "Darf ich es in der Öffentlichkeit konsumieren?"],
  ["What if I'm caught?", "¿Y si me pillan?", "Et si je me fais prendre ?", "E se for apanhado?", "Was, wenn ich erwischt werde?"],
  ["Yes", "Sí", "Oui", "Sim", "Ja"],
  ["No", "No", "Non", "Não", "Nein"],
  ["Legal up to a limit", "Legal hasta un límite", "Légal jusqu'à une certaine limite", "Legal até um limite", "Bis zu einer Grenze legal"],
  ["Usually no criminal charge for a small amount, but it can still be seized or penalised", "Por poca cantidad normalmente no hay cargos penales, pero pueden quitártelo o sancionarte", "En général pas de poursuites pénales pour une petite quantité, mais elle peut être saisie ou sanctionnée", "Por pequena quantidade normalmente não há acusação penal, mas pode ser apreendida ou sancionada", "Bei einer kleinen Menge meist kein Strafverfahren, sie kann aber eingezogen oder geahndet werden"],
  ["Even a small amount can bring a fine or a charge", "Incluso poca cantidad puede acabar en multa o cargos", "Même une petite quantité peut valoir une amende ou des poursuites", "Mesmo uma pequena quantidade pode dar multa ou acusação", "Schon eine kleine Menge kann eine Geldstrafe oder ein Verfahren bringen"],
  ["It is a crime", "Es delito", "C'est un délit", "É crime", "Es ist eine Straftat"],
  ["A few plants at home are legal", "Unas pocas plantas en casa son legales", "Quelques plants chez soi sont légaux", "Algumas plantas em casa são legais", "Einige Pflanzen zu Hause sind legal"],
  ["A few plants are treated far more leniently than dealing", "Unas pocas plantas se tratan con mucha más indulgencia que el tráfico", "Quelques plants sont traités bien moins sévèrement que le trafic", "Algumas plantas são tratadas com muito mais brandura do que o tráfico", "Einige Pflanzen werden weit milder behandelt als Handel"],
  ["In licensed shops", "En tiendas con licencia", "Dans des magasins sous licence", "Em lojas licenciadas", "In lizenzierten Läden"],
  ["From a legal or tolerated source, with limits", "De una fuente legal o tolerada, con límites", "Auprès d'une source légale ou tolérée, avec des limites", "De uma fonte legal ou tolerada, com limites", "Aus einer legalen oder geduldeten Quelle, mit Einschränkungen"],
  ["On prescription, without great difficulty", "Con receta, sin gran dificultad", "Sur ordonnance, sans grande difficulté", "Com receita, sem grande dificuldade", "Auf Rezept, ohne große Schwierigkeiten"],
  ["On prescription only", "Solo con receta", "Sur ordonnance seulement", "Só com receita", "Nur auf Rezept"],
  ["There is no legal source", "No hay ninguna fuente legal", "Il n'y a aucune source légale", "Não há nenhuma fonte legal", "Es gibt keine legale Quelle"],
  ["Wherever smoking is allowed", "Donde esté permitido fumar", "Partout où il est permis de fumer", "Onde for permitido fumar", "Überall, wo Rauchen erlaubt ist"],
  ["In some places, with many restrictions", "En algunos lugares, con muchas restricciones", "À certains endroits, avec de nombreuses restrictions", "Em alguns locais, com muitas restrições", "An manchen Orten, mit vielen Einschränkungen"],
  ["In private only", "Solo en privado", "En privé seulement", "Só em privado", "Nur im Privaten"],
  ["Not in public, and even at home the law does not protect it", "En público no, y ni siquiera en casa lo protege la ley", "Pas en public, et même chez soi la loi ne le protège pas", "Em público não, e nem em casa a lei o protege", "Nicht in der Öffentlichkeit, und selbst zu Hause schützt das Gesetz es nicht"],
  ["Use itself is a crime", "El consumo en sí es delito", "L'usage lui-même est un délit", "O próprio consumo é crime", "Schon der Konsum ist eine Straftat"],
  ["Nothing", "Nada", "Rien", "Nada", "Nichts"],
  ["If you stay within the limits", "Si respetas los límites", "Si vous respectez les limites", "Se respeitar os limites", "Wenn Sie die Grenzen einhalten"],
  ["A light penalty", "Una sanción leve", "Une sanction légère", "Uma sanção leve", "Eine leichte Strafe"],
  ["For a small amount, usually a fine, a referral to treatment or nothing at all; prison is rare", "Por poca cantidad, normalmente una multa, una derivación a tratamiento o nada; la cárcel es rara", "Pour une petite quantité, en général une amende, une orientation vers un traitement ou rien ; la prison est rare", "Por pequena quantidade, normalmente uma multa, encaminhamento para tratamento ou nada; a prisão é rara", "Bei einer kleinen Menge meist eine Geldstrafe, ein Verweis an eine Behandlung oder gar nichts; Haft ist selten"],
  ["Fine or prison", "Multa o prisión", "Amende ou prison", "Multa ou prisão", "Geldstrafe oder Haft"],
  ["Usually a fine; prison is possible", "Normalmente una multa; la prisión es posible", "En général une amende ; la prison est possible", "Normalmente uma multa; a prisão é possível", "Meist eine Geldstrafe; Haft ist möglich"],
  ["Prison", "Prisión", "Prison", "Prisão", "Haft"],
  ["Personal use can lead to prison or compulsory detention", "El consumo personal puede llevar a prisión o internamiento obligatorio", "L'usage personnel peut mener en prison ou à un internement obligatoire", "O consumo pessoal pode levar à prisão ou a internamento obrigatório", "Eigenkonsum kann zu Haft oder Zwangsunterbringung führen"],
  ["Severe punishment", "Castigo severo", "Peine sévère", "Punição severa", "Schwere Strafe"],
  ["Long sentences or worse", "Penas largas o algo peor", "De longues peines ou pire", "Penas longas ou pior", "Lange Haftstrafen oder Schlimmeres"],
];
const COL = { es: 1, fr: 2, pt: 3, de: 4 };
const words = Object.fromEntries(Object.keys(LANGS).map((l) => [l, new Map(WORDS.map((w) => [w[0], w[COL[l]]]))]));

const tidy = (s) => String(s).replace(/\s+/g, " ").trim();
// A text in `lang`: { text, en } where `en` marks one that has no current translation and stays
// in English. `own` is the country's list from translations/<id>.yaml.
export function translate(lang, english, own = []) {
  const key = tidy(english);
  const found = own.find((r) => r.en === key)?.[lang] ?? words[lang].get(key);
  return found ? { text: found, en: false } : { text: key, en: true };
}

// ── amounts, terms and fines ──
const UNITS = {
  es: { day: ["día", "días"], week: ["semana", "semanas"], month: ["mes", "meses"], year: ["año", "años"], plants: ["planta", "plantas"] },
  fr: { day: ["jour", "jours"], week: ["semaine", "semaines"], month: ["mois", "mois"], year: ["an", "ans"], plants: ["plant", "plants"] },
  pt: { day: ["dia", "dias"], week: ["semana", "semanas"], month: ["mês", "meses"], year: ["ano", "anos"], plants: ["planta", "plantas"] },
  de: { day: ["Tag", "Tage"], week: ["Woche", "Wochen"], month: ["Monat", "Monate"], year: ["Jahr", "Jahre"], plants: ["Pflanze", "Pflanzen"] },
};
const PHRASE = {
  es: { upto: (x) => `Hasta ${x}`, over: (x) => `Más de ${x}`, both: (a, b) => `Más de ${a} y hasta ${b}`, least: (x) => `Al menos ${x}`, any: "Cualquier cantidad", anyPlant: "Cualquier planta", repeat: (n) => `${n}.ª infracción`,
    life: "Cadena perpetua", lifePossible: "Posible cadena perpetua", death: "Pena de muerte", or: "o", to: (a) => `De ${a} a cadena perpetua`, cane: (n, extra) => `${extra ? "y " : ""}${n} golpes de vara` },
  fr: { upto: (x) => `Jusqu'à ${x}`, over: (x) => `Plus de ${x}`, both: (a, b) => `Plus de ${a} et jusqu'à ${b}`, least: (x) => `Au moins ${x}`, any: "Toute quantité", anyPlant: "Tout plant", repeat: (n) => `${n}e infraction`,
    life: "Réclusion à perpétuité", lifePossible: "Réclusion à perpétuité possible", death: "Peine de mort", or: "ou", to: (a) => `De ${a} à la perpétuité`, cane: (n, extra) => `${extra ? "et " : ""}${n} coups de canne` },
  pt: { upto: (x) => `Até ${x}`, over: (x) => `Mais de ${x}`, both: (a, b) => `Mais de ${a} e até ${b}`, least: (x) => `Pelo menos ${x}`, any: "Qualquer quantidade", anyPlant: "Qualquer planta", repeat: (n) => `${n}.ª infração`,
    life: "Prisão perpétua", lifePossible: "Prisão perpétua possível", death: "Pena de morte", or: "ou", to: (a) => `De ${a} a prisão perpétua`, cane: (n, extra) => `${extra ? "e " : ""}${n} vergastadas` },
  de: { upto: (x) => `Bis zu ${x}`, over: (x) => `Über ${x}`, both: (a, b) => `Über ${a} und bis zu ${b}`, least: (x) => `Mindestens ${x}`, any: "Jede Menge", anyPlant: "Jede Pflanze", repeat: (n) => `${n}. Vergehen`,
    life: "Lebenslange Haft", lifePossible: "Lebenslange Haft möglich", death: "Todesstrafe", or: "oder", to: (a) => `${a} bis lebenslang`, cane: (n, extra) => `${extra ? "und " : ""}${n} Stockhiebe` },
};
const number = (lang, n) => new Intl.NumberFormat(lang, { maximumFractionDigits: 2 }).format(n);
const counted = (lang, value, unit) => { const u = UNITS[lang][unit]; return `${number(lang, value)} ${value === 1 ? u[0] : u[1]}`; };
const amountOf = (lang, a) => a.unit === "plants" ? counted(lang, a.value, "plants") : a.unit === "oz" || a.unit === "lb" ? `${number(lang, a.value)} ${a.unit} (${Math.round(a.grams)} g)` : `${number(lang, a.value)} ${a.unit}`;
const split = (d) => { const [n, u] = d.text.split(" "); return [+n, u.replace(/s$/, "")]; };
const term = (lang, d) => counted(lang, ...split(d));

export function amountText(lang, r, own) {
  const p = PHRASE[lang];
  let out;
  if (r.label) out = translate(lang, r.label, own);
  else {
    const any = r.over && r.over.value === 0 && !r.upto;
    out = { en: false, text: any ? (r.over.unit === "plants" ? p.anyPlant : p.any) : r.over && r.upto ? p.both(amountOf(lang, r.over), amountOf(lang, r.upto)) : r.upto ? p.upto(amountOf(lang, r.upto)) : r.over ? p.over(amountOf(lang, r.over)) : "" };
  }
  return { ...out, repeat: r.repeat > 1 ? p.repeat(r.repeat) : null };
}
// the same steps as punishmentText in penalties.js
export function termText(lang, r) {
  const p = PHRASE[lang], low = (s) => s[0].toLowerCase() + s.slice(1);
  if (r.death) {
    const rest = [r.life && low(p.life), r.prison && low(termText(lang, { ...r, death: false, life: null }))].filter(Boolean);
    return rest.length ? `${[p.death, ...rest.slice(0, -1)].join(", ")} ${p.or} ${rest.at(-1)}` : p.death;
  }
  if (r.life === "mandatory") return p.life;
  if (r.life === "possible") return r.prison ? `${termText(lang, { ...r, life: null })} ${p.or} ${low(p.life)}` : r.prisonMin ? p.to(term(lang, r.prisonMin)) : p.lifePossible;
  if (!r.prison) return r.prisonMin ? p.least(term(lang, r.prisonMin)) : null;
  if (!r.prisonMin) return p.upto(term(lang, r.prison));
  if (r.prisonMin.days === r.prison.days) return term(lang, r.prison);
  const [a, ua] = split(r.prisonMin), [, ub] = split(r.prison);
  return ua === ub ? `${number(lang, a)}–${term(lang, r.prison)}` : `${term(lang, r.prisonMin)} – ${term(lang, r.prison)}`;
}
export const translatedPunishmentLines = (lang, r) => punishmentLines(r, termText(lang, r), PHRASE[lang].cane);
export function fineText(lang, r, currency) {
  const money = (n) => new Intl.NumberFormat(lang, { style: "currency", currency, minimumFractionDigits: 0, maximumFractionDigits: Number.isInteger(n) ? 0 : 2 }).format(n);
  const p = PHRASE[lang];
  return r.fine && r.fineMin ? `${money(r.fineMin)} – ${money(r.fine)}` : r.fine ? p.upto(money(r.fine)) : r.fineMin ? p.least(money(r.fineMin)) : null;
}
export const placeName = (lang, id, fallback) => { try { return new Intl.DisplayNames([lang], { type: "region" }).of(id.toUpperCase()) ?? fallback; } catch { return fallback; } };
export const dateIn = (lang, iso) => new Intl.DateTimeFormat(lang, { dateStyle: "long", timeZone: "UTC" }).format(new Date(iso));
