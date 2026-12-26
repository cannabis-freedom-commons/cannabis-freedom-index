import test from "node:test";
import assert from "node:assert/strict";
import { changedUrls, findKey, fingerprint } from "./indexnow.mjs";

const page = ({ title = "Kenya", text = "Up to five years", asset = "a1", build = "91b51dd" } = {}) =>
  `<html><head><title>${title}</title></head><body><main class="${asset}"><h1>Kenya</h1><p>${text}</p><script>${asset}</script></main><footer>Build ${build}</footer></body></html>`;

test("a new build or a new design is not a changed page", () => {
  assert.equal(fingerprint(page()), fingerprint(page({ build: "9506f16", asset: "b2" })));
});

test("a changed text or title is", () => {
  assert.notEqual(fingerprint(page()), fingerprint(page({ text: "Up to ten years" })));
  assert.notEqual(fingerprint(page()), fingerprint(page({ title: "Is weed legal in Kenya?" })));
});

test("new, changed and removed pages are reported, the rest are not", () => {
  assert.deepEqual(changedUrls({ same: "1", edited: "1", gone: "1" }, { same: "1", edited: "2", added: "1" }), ["edited", "added", "gone"]);
  assert.deepEqual(changedUrls({ same: "1" }, { same: "1" }), []);
  assert.deepEqual(changedUrls(null, { a: "1", b: "1" }), ["a", "b"]);
});

test("the site has exactly one key file, holding its own name", () => {
  assert.match(findKey("public"), /^[0-9a-f]{32}$/);
});
