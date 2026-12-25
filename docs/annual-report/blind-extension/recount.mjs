import { readFileSync } from "node:fs";
import { compare } from "./score.mjs";

for (const { title, total, rows } of compare(readFileSync(new URL("./answers.csv", import.meta.url), "utf8"))) {
  console.log("\n" + title + " (" + total + " questions)");
  console.log("Reference | Matched | Differed | Unresolved | No excerpt | Readers split");
  for (const r of rows) {
    console.log([r.name, r.matched, r.misses.length, total - r.answered, r.missing, r.split].join(" | "));
  }
}
