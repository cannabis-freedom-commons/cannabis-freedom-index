// The yearly report, "The State of Cannabis Freedom". The text and PDF are made in
// docs/annual-report/draft; the page /report/2027/ draws its figures from the same data file.
import data from "../../docs/annual-report/draft/data/report.json";

// The page offers the PDF as a draft. Set this to true when the final figures are in: the page then
// loses its "preliminary" and "draft" labels, opens to search engines, and is linked from the menu, footer, site search and sitemap.
export const reportReleased = false;

export const report = {
  title: "The State of Cannabis Freedom",
  edition: 2027,
  path: "report/2027/", // next year: a new folder in src/pages/report/, and the redirect of /report in astro.config.mjs
  file: "state-of-cannabis-freedom-2027.pdf",
  data,
};
