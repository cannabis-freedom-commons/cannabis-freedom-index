// /badge/<id>.svg: a country's score card for other sites (src/lib/badge.js, /embed/)
import { places } from "../../lib/countries.js";
import { badgeSvg } from "../../lib/badge.js";

export const getStaticPaths = () => places.map((c) => ({ params: { id: c.slug }, props: { c } }));
export const GET = ({ props: { c } }) => new Response(badgeSvg(c), { headers: { "Content-Type": "image/svg+xml; charset=utf-8" } });
