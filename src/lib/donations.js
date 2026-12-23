// Where donations go: the one place an address is written down. /support/ shows every entry with its
// QR code. scripts/donations.test.mjs stops the build when an address is mistyped.
// Changing an address here changes where people's money goes: check it against the wallet itself.
export const DONATIONS = [
  {
    id: "ethereum",
    name: "Ethereum",
    network: "Ethereum mainnet",
    address: "0x09FFabde2f0EC99F852943D16F61542B5f5dC6A9",
    explorer: "https://etherscan.io/address/0x09FFabde2f0EC99F852943D16F61542B5f5dC6A9",
  },
];
