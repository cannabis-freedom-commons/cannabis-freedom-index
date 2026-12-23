// The donation addresses (src/lib/donations.js): a mistyped one would lose people's money.
import test from "node:test";
import assert from "node:assert/strict";
import { keccak_256 } from "@noble/hashes/sha3.js";
import { DONATIONS } from "../src/lib/donations.js";

// EIP-55: the capital letters of an Ethereum address are a checksum of the address itself
const withChecksum = (address) => {
  const hex = address.slice(2).toLowerCase();
  const hash = Buffer.from(keccak_256(new TextEncoder().encode(hex))).toString("hex");
  return "0x" + [...hex].map((x, i) => (parseInt(hash[i], 16) > 7 ? x.toUpperCase() : x)).join("");
};
const checks = {
  ethereum: (address) => /^0x[0-9a-fA-F]{40}$/.test(address) && withChecksum(address) === address,
};

test("every donation address is valid", () => {
  for (const d of DONATIONS) {
    assert.ok(checks[d.id], `${d.id}: add a check for this kind of address`);
    assert.ok(checks[d.id](d.address), `${d.id}: ${d.address} is mistyped or lost its capital letters`);
    assert.ok(d.explorer.endsWith(`/${d.address}`), `${d.id}: the explorer link shows another address`);
  }
});

test("a wrong character in an Ethereum address is caught", () => {
  const good = "0x5aAeb6053F3E94C9b9A09f33669435E7Ef1BeAed"; // an example from EIP-55
  assert.ok(checks.ethereum(good));
  assert.ok(!checks.ethereum(good.replace("5aAeb", "5aAec")));
  assert.ok(!checks.ethereum(good.toLowerCase()));
});
