// The yearly report, "The State of Cannabis Freedom". The text and PDF are made in
// docs/annual-report/2027; the page /report/2027/ draws its figures from the same data file.
import data from "../../docs/annual-report/2027/data/report.json";
import history from "../../docs/annual-report/2027/history.json";
import { version } from "../../docs/annual-report/2027/version.json";

// The page offers the PDF as a draft. Set this to true when the final figures are in: the page then
// loses its "preliminary" and "draft" labels, opens to search engines and enters the sitemap.
export const reportReleased = false;

// Where the site itself points to the report: the banner on the home page, the menu, the footer, the site search and
// the About page. On localhost they show before the release too, so that they can be looked at.
export const reportShown = reportReleased || Boolean(import.meta.env?.DEV);

export const report = {
  title: "The State of Cannabis Freedom",
  edition: 2027,
  path: "report/2027/", // next year: a new folder in src/pages/report/, and the redirect of /report in astro.config.mjs
  file: "state-of-cannabis-freedom-2027.pdf",
  data,
  // the number the PDF prints too, from the same file
  version,
  history, // what changed in each version, newest first; printed in the PDF too
  versionLabel: `Version ${version}${reportReleased ? "" : " (draft)"}`,
};
