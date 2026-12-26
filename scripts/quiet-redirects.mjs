// GitHub Pages cannot answer with a real redirect, so Astro writes a small page that forwards the visitor.
// As Astro writes it, that page is white and shows a line of text for a moment. This integration rewrites
// each one: the site's own background in the visitor's theme, nothing to read, and gone at once.
// It also adds the final slash, which saves a second hop, and keeps the #place and ?query of the address.
import { readdir, readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

const attr = (s) => s.replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;");
const slash = (u) => (/[?#]|\/$|\.[a-z0-9]+$/i.test(u) ? u : `${u}/`);

export function quietRedirect(html) {
  const to = html.match(/^<!doctype html><title>Redirecting to: [^<]*<\/title><meta http-equiv="refresh" content="\d+;url=([^"]+)">/i)?.[1];
  const canonical = html.match(/<link rel="canonical" href="([^"]+)">/)?.[1];
  if (!to || !canonical) return null; // not one of Astro's forwarding pages
  const plain = (s) => slash(s.replace(/&amp;/g, "&"));
  const url = plain(to), js = JSON.stringify(url).replace(/</g, "\\u003c");
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Cannabis Freedom Index</title>`
    + `<script>location.replace(${js}+location.search+location.hash);var t;try{t=localStorage.getItem("cfi-theme")}catch(e){}`
    + `if(t)document.documentElement.dataset.theme=t</script>`
    + `<noscript><meta http-equiv="refresh" content="0;url=${attr(url)}"></noscript>`
    + `<meta name="robots" content="noindex"><meta name="viewport" content="width=device-width"><link rel="canonical" href="${attr(plain(canonical))}">`
    + `<style>html{background:#0c0c0b;color:#f2f0e9;color-scheme:dark}@media(prefers-color-scheme:light){html:not([data-theme=dark]){background:#f4f2eb;color:#11110f;color-scheme:light}}`
    + `html[data-theme=light]{background:#f4f2eb;color:#11110f;color-scheme:light}a{color:inherit}</style></head>`
    + `<body><noscript><a href="${attr(url)}">Continue to the page</a></noscript></body></html>`;
}

export default function quietRedirects() {
  return {
    name: "quiet-redirects",
    hooks: {
      "astro:build:done": async ({ dir, logger }) => {
        const root = fileURLToPath(dir);
        const files = (await readdir(root, { recursive: true })).filter((f) => f.endsWith("index.html"));
        let n = 0;
        for (let i = 0; i < files.length; i += 64) await Promise.all(files.slice(i, i + 64).map(async (f) => {
          const file = path.join(root, f), html = await readFile(file, "utf8");
          const quiet = html.length < 4000 && quietRedirect(html);
          if (quiet) { await writeFile(file, quiet); n++; }
        }));
        logger.info(`${n} forwarding pages without a white flash`);
      },
    },
  };
}
