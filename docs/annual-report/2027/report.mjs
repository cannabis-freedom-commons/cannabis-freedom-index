// Builds the report and keeps its versions. How to use it: README.md
//   node docs/annual-report/2027/report.mjs            new figures from the site's data, then the PDF
//   node docs/annual-report/2027/report.mjs pdf        only the PDF, after a change to the text or design
//   node docs/annual-report/2027/report.mjs save       freeze the current version in versions/<number>/
//   node docs/annual-report/2027/report.mjs diff 0.1   what changed since a saved version (or: diff 0.1 0.2)
import fs from "node:fs";
import path from "node:path";
import { execFileSync, spawnSync } from "node:child_process";
import { createHash } from "node:crypto";
import { gzipSync } from "node:zlib";

const here = import.meta.dirname, root = path.join(here, "../../..");
const file = "state-of-cannabis-freedom-2027.pdf";
const exports = path.join(root, ".cache/page-review/data");
const { version, final } = JSON.parse(fs.readFileSync(path.join(here, "version.json"), "utf8"));
const [command = "all", from, to] = process.argv.slice(2);
const run = (cmd, args, options) => execFileSync(cmd, args, { cwd: root, stdio: "inherit", ...options });
const saved = (v) => path.join(here, "versions", v);
const text = (pdf) => execFileSync("pdftotext", ["-layout", pdf, "-"], { encoding: "utf8", maxBuffer: 1 << 26 });

const figures = () => {
  run("node", ["scripts/build-pages.mjs", "data/scores.csv", "data/panel.csv"], { stdio: ["ignore", "ignore", "inherit"] });
  run("node", [path.join(here, "build-data.mjs")], { stdio: ["ignore", "ignore", "inherit"] });
};
const pdf = () => {
  const typst = (...args) => run("typst", ["compile", "--root", path.dirname(here), "--font-path", path.join(here, "../draft/fonts"), "--ignore-system-fonts", ...args]);
  typst(path.join(here, "main.typ"), path.join(here, file));
  typst("--pages", "1", "--ppi", "160", path.join(here, "main.typ"), path.join(here, "cover.png"));
  console.log(`Version ${version}: ${path.relative(root, path.join(here, file))}`);
};

if (command === "all") { figures(); pdf(); }
else if (command === "pdf") pdf();
else if (command === "save") {
  const dir = saved(version);
  if (fs.existsSync(dir)) throw new Error(`Version ${version} is already saved and stays as it is. Raise the number in version.json first.`);
  if (!fs.readFileSync(path.join(here, "VERSIONS.md"), "utf8").includes(`## ${version} `)) throw new Error(`Write what changed under "## ${version} · <date>" in VERSIONS.md first.`);
  if (JSON.parse(fs.readFileSync(path.join(here, "history.json"), "utf8"))[0].version !== version) throw new Error(`Tell readers what changed: add ${version} to the top of history.json first.`);
  figures(); pdf();
  fs.mkdirSync(dir, { recursive: true });
  fs.copyFileSync(path.join(here, file), path.join(dir, file));
  fs.copyFileSync(path.join(here, "data/report.json"), path.join(dir, "report.json"));
  fs.writeFileSync(path.join(dir, "text.txt"), text(path.join(here, file)));
  const inputs = {};
  for (const f of ["scores.csv", "panel.csv"]) {
    const raw = fs.readFileSync(path.join(exports, f));
    inputs[f] = createHash("sha256").update(raw).digest("hex");
    fs.writeFileSync(path.join(dir, `${f}.gz`), gzipSync(raw, { level: 9 }));
  }
  const git = (...args) => execFileSync("git", args, { cwd: root, encoding: "utf8" }).trim();
  fs.writeFileSync(path.join(dir, "about.json"), JSON.stringify({ version, final, saved: new Date().toISOString().slice(0, 10), commit: git("rev-parse", "HEAD"), uncommitted_changes: git("status", "--porcelain", "--", "countries", "changes.yaml", "segments.yaml", "datasets", "docs/annual-report") !== "", sha256: inputs }, null, 1) + "\n");
  console.log(`Saved versions/${version}/. Raise the number in version.json before the next change.`);
} else if (command === "diff") {
  if (!from) throw new Error("Which version? For example: report.mjs diff 0.1");
  const read = (v) => (v ? path.join(saved(v), "report.json") : path.join(here, "data/report.json"));
  const flat = (x, key = "", out = new Map()) => { if (x && typeof x === "object") for (const [k, v] of Object.entries(x)) flat(v, key ? `${key}.${k}` : k, out); else out.set(key, x); return out; };
  const load = (f) => { const d = JSON.parse(fs.readFileSync(f, "utf8")); d.countries = Object.fromEntries(d.countries.map((c) => [c.id, c])); for (const k of ["events", "az", "generated"]) delete d[k]; delete d.weights?.half?.ranges; return flat(d); };
  const a = load(read(from)), b = load(read(to));
  const changed = [...a].filter(([k, v]) => b.has(k) && b.get(k) !== v);
  console.log(`Figures that changed from ${from} to ${to ?? "the working version"}: ${changed.length}`);
  for (const [k, v] of changed) console.log(`  ${k}: ${v} → ${b.get(k)}`);
  const words = (v) => { const f = path.join(root, ".cache", `report-${v ?? "now"}.txt`); fs.mkdirSync(path.dirname(f), { recursive: true }); fs.writeFileSync(f, text(v ? path.join(saved(v), file) : path.join(here, file))); return f; };
  console.log("\nText:");
  spawnSync("git", ["--no-pager", "diff", "--no-index", "--stat", words(from), words(to)], { stdio: "inherit" });
  console.log(`Read it with: git diff --no-index --word-diff .cache/report-${from}.txt .cache/report-${to ?? "now"}.txt`);
} else throw new Error(`Unknown command ${command}`);
