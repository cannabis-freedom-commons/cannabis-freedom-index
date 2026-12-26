// Which pages changed in this deploy, for IndexNow (https://www.indexnow.org): Bing and the other
// search engines that take part then fetch those pages now instead of when they next come round.
// Google does not take part; it reads the sitemap.
//   node scripts/indexnow.mjs [dist] [payload file]      after the build, before the deploy
// It writes dist/page-hashes.json, a fingerprint of the text of every page in the sitemap, and
// compares it with the one on the live site. New, changed and removed pages go into the payload file,
// which the deploy workflow sends once the new version is up. No file is written when nothing changed.
// The key only proves that the sender runs the site: it is public by design, as public/<key>.txt.
import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";
import { pathToFileURL } from "node:url";

export const MAX_URLS = 10000; // the protocol's limit for one request

// The words a reader sees in <main>: not the footer, which names the build and so changes every
// time, and not scripts, styles or attributes, which change with the design.
export function fingerprint(html) {
  const main = html.match(/<main\b[\s\S]*<\/main>/)?.[0] ?? html.match(/<body\b[\s\S]*<\/body>/)?.[0] ?? html;
  const text = main.replace(/<(script|style)\b[\s\S]*?<\/\1>/g, " ").replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim();
  const title = html.match(/<title>([^<]*)<\/title>/)?.[1] ?? "";
  return crypto.createHash("sha256").update(`${title}\n${text}`).digest("hex").slice(0, 12);
}

// before and after: { url: fingerprint }. Without a "before" (the first run) every page is new.
export function changedUrls(before, after) {
  const old = before ?? {};
  return [...Object.keys(after).filter((u) => old[u] !== after[u]), ...Object.keys(old).filter((u) => !(u in after))];
}

export function findKey(dir) {
  const keys = fs.readdirSync(dir).filter((f) => /^[0-9a-f]{32}\.txt$/.test(f) && fs.readFileSync(path.join(dir, f), "utf8").trim() === f.slice(0, -4));
  if (keys.length !== 1) throw new Error(`Expected one IndexNow key file in ${dir}, found ${keys.length}`);
  return keys[0].slice(0, -4);
}

export function hashPages(dist, root) {
  const urls = [...fs.readFileSync(path.join(dist, "sitemap.xml"), "utf8").matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => m[1]);
  return Object.fromEntries(urls.map((url) => {
    if (!url.startsWith(root)) throw new Error(`${url} is not under ${root}: build with the same SITE and BASE_PATH`);
    return [url, fingerprint(fs.readFileSync(path.join(dist, decodeURI(url.slice(root.length)), "index.html"), "utf8"))];
  }));
}

// the live fingerprints; null when the site has none yet
async function liveHashes(url) {
  for (let attempt = 1; ; attempt++) {
    try {
      const res = await fetch(url, { signal: AbortSignal.timeout(20000) });
      if (res.status === 404) return null;
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      return await res.json();
    } catch (e) {
      if (attempt === 3) throw e;
      await new Promise((r) => setTimeout(r, 2000 * attempt));
    }
  }
}

async function main() {
  const [dist = "dist", out = "indexnow.json"] = process.argv.slice(2);
  const base = `/${(process.env.BASE_PATH ?? "").replace(/^\/+|\/+$/g, "")}/`.replace("//", "/");
  const root = (process.env.SITE || "https://cannabisfreedom.fyi").replace(/\/$/, "") + base;
  const after = hashPages(dist, root);
  fs.writeFileSync(path.join(dist, "page-hashes.json"), JSON.stringify(after));
  fs.rmSync(out, { force: true });

  let before;
  try { before = await liveHashes(`${root}page-hashes.json`); } catch (e) {
    // Unknown is not "everything changed": say nothing rather than report every page.
    console.log(`::warning::IndexNow: could not read the live page-hashes.json (${e.message}); nothing will be sent for this deploy`);
    return;
  }
  const changed = changedUrls(before, after);
  console.log(`IndexNow: ${changed.length} of ${Object.keys(after).length} pages changed${before ? "" : " (first run: all pages)"}`);
  if (changed.length > MAX_URLS) console.log(`::warning::IndexNow: only the first ${MAX_URLS} are sent`);
  if (!changed.length) return;
  const key = findKey(dist);
  fs.writeFileSync(out, JSON.stringify({ host: new URL(root).host, key, keyLocation: `${root}${key}.txt`, urlList: changed.slice(0, MAX_URLS) }));
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) await main();
