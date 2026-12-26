// Citations of the site and its pages, for the "Cite" popup in the top bar (components/Cite.astro).
// Runs in the browser, so that the access date is the reader's own.
export const SITE = "Cannabis Freedom Index";

const day = (d) => d.toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" });
const stop = (s) => (/[.?!…]$/.test(s) ? s : `${s}.`);
const tex = (s) => s.replace(/[\\{}]/g, "").replace(/[&%$#_]/g, "\\$&").replace(/~/g, "\\textasciitilde{}").replace(/\^/g, "\\textasciicircum{}");

/** The wording a page is cited under. A country page is titled only "Germany", which says too little on its own. */
export function citeTitle(title, path) {
  if (!title) return undefined;
  if (/^country\/[^/]/.test(path)) return `Cannabis law in ${title}`;
  if (path.startsWith("culture/")) return title.split(" · ")[0];
  return title;
}

/** `title` is left out when the whole site is cited. `year` is the year of the edition being read. */
export function cite({ title, url, year, date = new Date() }) {
  const path = new URL(url).pathname.split("/").filter(Boolean).join("-").replace(/[^A-Za-z0-9-]/g, "");
  return {
    text: `${SITE} (${year}). ${title ? `${stop(title)} ` : ""}Retrieved ${day(date)}, from ${url}`,
    // double braces: the author is one organisation, and the title keeps its capitals
    bibtex: [
      `@misc{cfi${year}${title && path ? `-${path}` : ""},`,
      `  author = {{${SITE}}},`,
      `  title = {{${tex(title ?? SITE)}}},`,
      `  year = {${year}},`,
      `  url = {${url}},`,
      `  note = {Accessed ${day(date)}}`,
      "}",
    ].join("\n"),
    // a bar would end the parameter, so it is written as Wikipedia's {{!}}
    wikipedia: `{{cite web |title=${(title ?? SITE).replace(/\|/g, "{{!}}")} |url=${url} |website=${title ? SITE : new URL(url).host} |date=${year} |access-date=${day(date)}}}`,
  };
}
