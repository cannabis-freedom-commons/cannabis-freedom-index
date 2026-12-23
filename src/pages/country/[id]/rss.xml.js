// One country's feed, /country/<id>/rss.xml: every dated entry of its history, newest first,
// whether or not it moved the score.
import { SITE, dateTime } from "../../../lib/exports.js";
import { places, changes } from "../../../lib/countries.js";
import { feedXml, xmlResponse } from "../../../lib/feed.js";

export const getStaticPaths = () => places.map((c) => ({ params: { id: c.slug }, props: { c } }));

export function GET({ site, props: { c } }) {
  const root = (site?.href ?? SITE + "/").replace(/\/$/, "") + import.meta.env.BASE_URL;
  return xmlResponse(feedXml({
    title: `Cannabis law in ${c.name}`,
    description: `Laws, rulings and events in ${c.name}, from the Cannabis Freedom Index.`,
    root, self: `country/${c.slug}/rss.xml`, page: `country/${c.slug}/`,
    entries: changes.filter((ch) => ch.country === c && !ch.estimate).slice(0, 40), dateTime,
  }));
}
