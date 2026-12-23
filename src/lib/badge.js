// The score card other sites can embed: a small SVG picture, /badge/<id>.svg, made by the build and
// so always at the current score. It is shown through <img>, where a picture can load nothing else:
// system fonts only, no links, no scripts.
import { tierIndex, tierOf } from "./tiers.js";

const HEX = ["#a3121f", "#dc4a2a", "#f08c3a", "#f0cf4a", "#9ccc55", "#2e9e4f"]; // --t0…--t5
const INK = ["#fff", "#fff", "#1b1b16", "#1b1b16", "#1b1b16", "#fff"];
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");

export const BADGE_HEIGHT = 72;
// wide enough for the longest name at 16px semibold, about 9px a letter, and for the line under it
export const badgeWidth = (name) => Math.max(270, Math.ceil(96 + name.length * 9));
export const badgeAlt = ({ name, score }) => `Cannabis Freedom Index: ${name}, ${score} out of 100`;

export function badgeSvg({ name, score, raw }) {
  const w = badgeWidth(name), h = BADGE_HEIGHT, t = tierIndex(raw);
  const font = `font-family="system-ui,-apple-system,'Segoe UI',Roboto,Helvetica,Arial,sans-serif"`;
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}" role="img" aria-label="${esc(badgeAlt({ name, score }))}">
<rect x=".5" y=".5" width="${w - 1}" height="${h - 1}" rx="8" fill="#fbfaf5" stroke="#d5d2c4"/>
<path d="M8.5.5H72v${h - 1}H8.5a8 8 0 0 1-8-8v-${h - 17}a8 8 0 0 1 8-8z" fill="${HEX[t]}"/>
<g ${font} fill="${INK[t]}" text-anchor="middle"><text x="36" y="41" font-size="28" font-weight="700">${score}</text><text x="36" y="57" font-size="11">of 100</text></g>
<g ${font} fill="#1b1b16"><text x="84" y="27" font-size="16" font-weight="600">${esc(name)}</text><text x="84" y="44" font-size="12">${esc(tierOf(raw).name)}</text><text x="84" y="60" font-size="11" fill="#66634f">Cannabis Freedom Index</text></g>
</svg>
`;
}
