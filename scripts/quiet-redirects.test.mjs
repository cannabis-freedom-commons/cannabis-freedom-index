import test from "node:test";
import assert from "node:assert/strict";
import { quietRedirect } from "./quiet-redirects.mjs";

const astro = (to) => `<!doctype html><title>Redirecting to: ${to}</title><meta http-equiv="refresh" content="0;url=${to}"><meta name="robots" content="noindex"><link rel="canonical" href="https://cannabisfreedom.fyi${to}"><body></body>`;

test("a forwarding page goes straight to the final address, with the slash", () => {
  const html = quietRedirect(astro("/report/2027"));
  assert.match(html, /location\.replace\("\/report\/2027\/"\+location\.search\+location\.hash\)/);
  assert.match(html, /http-equiv="refresh" content="0;url=\/report\/2027\/"/);
  assert.match(html, /canonical" href="https:\/\/cannabisfreedom\.fyi\/report\/2027\/"/);
  assert.doesNotMatch(html, /Redirecting/);
});

test("an ordinary page is left alone", () => assert.equal(quietRedirect("<!doctype html><html><title>Report</title></html>"), null));
