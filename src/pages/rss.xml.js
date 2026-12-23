// RSS feed of changes that moved a country's score, newest first.
import { SITE, scoreChanges, dateTime } from "../lib/exports.js";
import { feedXml, xmlResponse } from "../lib/feed.js";

export function GET({ site }) {
  const root = (site?.href ?? SITE + "/").replace(/\/$/, "") + import.meta.env.BASE_URL;
  return xmlResponse(feedXml({
    title: "Cannabis Freedom Index: score changes",
    description: "Laws and rulings that moved a country's score on the Cannabis Freedom Index.",
    root, self: "rss.xml", page: "score-changes/", entries: scoreChanges.slice(0, 50), dateTime,
  }));
}
