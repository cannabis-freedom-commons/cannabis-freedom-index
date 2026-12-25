// The report as a PDF, copied from its Typst folder.
import fs from "node:fs";
import path from "node:path";
import { report } from "../../../lib/report.js";

export const getStaticPaths = () => [{ params: { file: report.file.replace(/\.pdf$/, "") } }];

export function GET() {
  return new Response(fs.readFileSync(path.join(process.cwd(), "docs/annual-report/draft", report.file)), { headers: { "Content-Type": "application/pdf" } });
}
