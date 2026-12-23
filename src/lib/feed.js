// RSS feeds of the history: the score changes of every country (/rss.xml) and everything that
// happened in one country (/country/<id>/rss.xml).
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const signed = (n) => `${n >= 0 ? "+" : "−"}${Math.abs(n)}`;

// `entries` are history entries as countries.js builds them, newest first; `root` ends in "/";
// `self` and `page` are the addresses under it of the feed and of the page it follows.
export function feedXml({ title, description, root, self, page, entries, dateTime }) {
  const items = entries.map((ch) => {
    const link = `${root}history/${ch.id}/`;
    const moved = ch.score ? ` Index score ${ch.score.before} → ${ch.score.after} (${signed(ch.score.after - ch.score.before)}).` : "";
    return `    <item>
      <title>${esc(ch.score ? `${ch.title} (${ch.score.before} → ${ch.score.after})` : ch.title)}</title>
      <link>${link}</link>
      <guid isPermaLink="true">${link}</guid>
      <pubDate>${new Date(dateTime(ch.date)).toUTCString()}</pubDate>
      <category>${esc(ch.kind.label)}</category>
      <description>${esc(`${ch.description}${moved} Source: ${ch.source[0]}.`)}</description>
    </item>`;
  });
  return `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom">
  <channel>
    <title>${esc(title)}</title>
    <link>${root}${page}</link>
    <atom:link href="${root}${self}" rel="self" type="application/rss+xml"/>
    <description>${esc(description)}</description>
    <language>en</language>
${items.join("\n")}
  </channel>
</rss>
`;
}
export const xmlResponse = (xml) => new Response(xml, { headers: { "Content-Type": "application/rss+xml; charset=utf-8" } });
