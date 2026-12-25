// Typst cannot read web fonts, so unpack the .woff files the site already uses into .ttf.
// The site splits each font by alphabet. "latin" is the main file; the others add accented and Greek letters.
// Typst mixes up files that share a family name, so those get a name of their own, of the same length.
// theme.typ lists them after the main font.
// node docs/annual-report/draft/fonts/make-fonts.mjs
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
const here = import.meta.dirname, src = path.join(here, "../../../../node_modules/@fontsource");
const alphabets = { "instrument-serif": ["latin", "latin-ext"], inter: ["latin", "latin-ext", "greek"] };
const rename = { "latin-ext": { Inter: "IntEx", Serif: "SerEx" }, greek: { Inter: "IntGr" } };
const swap = (t, pairs) => {
  let s = t.toString("latin1");
  for (const [a, b] of Object.entries(pairs)) for (const wide of [(x) => x, (x) => [...x].join("\0")]) s = s.replaceAll(wide(a), wide(b));
  return Buffer.from(s, "latin1");
};
const checksum = (t) => { let sum = 0; for (let i = 0; i < t.length; i += 4) sum = (sum + Buffer.concat([t.subarray(i, i + 4), Buffer.alloc(3)]).readUInt32BE(0)) >>> 0; return sum; };
const want = { "instrument-serif": ["400-normal", "400-italic"], inter: ["400-normal", "400-italic", "500-normal", "600-normal"] };
for (const [family, cuts] of Object.entries(want)) for (const cut of cuts) for (const alphabet of alphabets[family]) {
  const w = fs.readFileSync(path.join(src, family, "files", `${family}-${alphabet}-${cut}.woff`));
  const n = w.readUInt16BE(12), head = Buffer.alloc(12 + 16 * n), body = [];
  const p = 2 ** Math.floor(Math.log2(n));
  head.writeUInt32BE(w.readUInt32BE(4), 0); head.writeUInt16BE(n, 4);
  head.writeUInt16BE(p * 16, 6); head.writeUInt16BE(Math.log2(p), 8); head.writeUInt16BE(n * 16 - p * 16, 10);
  let at = head.length;
  for (let i = 0; i < n; i++) {
    const e = 44 + 20 * i, [off, comp, orig, sum] = [4, 8, 12, 16].map((o) => w.readUInt32BE(e + o));
    const raw = w.subarray(off, off + comp);
    let t = comp < orig ? zlib.inflateSync(raw) : raw;
    const renamed = rename[alphabet] && w.toString("latin1", e, e + 4) === "name";
    if (renamed) t = swap(t, rename[alphabet]);
    w.copy(head, 12 + 16 * i, e, e + 4);
    head.writeUInt32BE(renamed ? checksum(t) : sum, 16 + 16 * i); head.writeUInt32BE(at, 20 + 16 * i); head.writeUInt32BE(orig, 24 + 16 * i);
    const pad = Buffer.alloc((4 - (t.length % 4)) % 4);
    body.push(t, pad); at += t.length + pad.length;
  }
  fs.writeFileSync(path.join(here, `${family}-${alphabet === "latin" ? "" : alphabet + "-"}${cut}.ttf`), Buffer.concat([head, ...body]));
}
