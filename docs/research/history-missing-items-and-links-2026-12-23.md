# Missing history items and links — deep research

**Date:** 2026-12-23 · **Status:** research only. Nothing in this file has been added to
production data ([`changes.yaml`](../../changes.yaml), `articles/`, `countries/`). Candidates become entries only
after the promotion checklist in §5, including reading the primary source.

**Link convention (for agents finishing this research).** Existing entry ids link to live entry pages
(`https://cannabisfreedom.fyi/history/<id>/`), where the entry’s read sources are listed; in §3B/§3C every row
also carries that entry’s first source as a direct `DB source:` link. Country codes link to live profiles
(`/country/<cc>/`); repo files link relatively. Ids in §3A/§3D/Appendix B with **no** live link are *proposals*
— they 404 by design until promoted (§5) — and each such row carries at least one external source link to open first.

**Method.** (1) Local audit of the working tree ([`changes.yaml`](../../changes.yaml), `articles/`, `countries/`,
`culture/`) with js-yaml counts and `/history/<id>/` link scans. (2) Landmark presence tests:
~40 canonical events probed by country + year, then verified by entry id. (3) Web search/fetch
passes on the surviving gaps. (4) One TinyFish deep-research run
(`01a2a4e6-140c-7d08-8fb2-b9fe093cf126`, mode `deep`, $2) aimed at estimated first bans,
late-start countries and empty profiles; its distilled candidates are in Appendix B, each re-checked
against the database before inclusion (run COMPLETED 2026-12-23T22:04:12Z; final report compared against Appendix B on
2026-12-23 — additions marked ★; evidence: 55 items, 15 external URLs, 40 own-site presence checks). Note: the working tree was dirty with other work on
2026-12-23, so counts describe the tree as found, not a clean checkout.

## 1. Database snapshot (verified by script, 2026-12-23)

| Measure | Value |
|---|---|
| History entries in [`changes.yaml`](../../changes.yaml) | 4,215 (ids unique, none missing a source) |
| Articles (`articles/<entry id>.md`) | 1,403 — 33% of entries have a long read; 2,812 have none (normal) |
| Country profiles | 224 |
| Profiles with **zero** history entries | 3 — `eh` Western Sahara, `gf` French Guiana, `mq` Martinique |
| Profiles with 1–3 entries | 4 — `gp` Guadeloupe (1), `ck` Cook Islands (2), `nc` New Caledonia (2), `tc` Turks & Caicos (2) |
| Unchecked entries (`checked` not true) | 46 — 45 `*-first-restriction-estimate` placeholders + [`morocco-kif-monopoly-estimate`](https://cannabisfreedom.fyi/history/morocco-kif-monopoly-estimate/) (§3B) |
| Single-source entries | 2,674 (63%) — `other` 502, `international` 493, `debate` 378, `tightening` 350, `medical` 211, `enforcement` 193, `culture`/`ban` 141 each, `hemp` 98, `death` 39, `legalisation` 13 |
| Entries with zero inbound `/history/` links | 2,143 (51%) — see §4.3 for the era split |
| Articles with zero outbound internal `/history/` links | 374 of 1,403 (27%), across 148 countries — Appendix A |
| Broken internal `/history/` link targets | 0 — see §4.1 (scan uses the test’s regex, lookbehind included) |
| Date span | 1200 ([`zimbabwe-pipe-bowls-1200`](https://cannabisfreedom.fyi/history/zimbabwe-pipe-bowls-1200/)) to 2026 |
| Entries by era | 2013–26: 1,670 · 2001–12: 444 · 1989–2000: 501 · 1971–88: 487 · 1961–70: 237 · 1925–60: 544 · 1900–24: 160 · 1800–99: 139 · pre-1800: 33 |

Top-covered countries: `us` 211, `in` 63, `br` 54, `gb` 52, `za` 51, global (no country) 49,
`mx` 48, `ca` 47, `ma` 42, `de`/`it` 41. Categories: `other` 790, `tightening` 631,
`international` 572, `debate` 559, `medical` 363, `easing` 288, `ban` 279, `enforcement` 240,
`culture` 208, `hemp` 158, `death` 86, `legalisation` 41.

## 2. Checked and already present (do not re-research)

Each item below was probed and confirmed by entry id in [`changes.yaml`](../../changes.yaml). Keyword absence alone
proved unreliable (e.g. “Netherlands 1976” exists as [`netherlands-toleration-1976`](https://cannabisfreedom.fyi/history/netherlands-toleration-1976/)), so every
candidate in §3 survived a country+year check.

- **Treaties:** [`hague-opium-convention-1912`](https://cannabisfreedom.fyi/history/hague-opium-convention-1912/), [`geneva-opium-convention-1925`](https://cannabisfreedom.fyi/history/geneva-opium-convention-1925/) (+ per-country
  1925/1928 accessions), [`un-single-convention-1961`](https://cannabisfreedom.fyi/history/un-single-convention-1961/), [`un-single-convention-in-force-1964`](https://cannabisfreedom.fyi/history/un-single-convention-in-force-1964/),
  [`un-single-convention-protocol-1972`](https://cannabisfreedom.fyi/history/un-single-convention-protocol-1972/), [`un-psychotropics-convention-1971`](https://cannabisfreedom.fyi/history/un-psychotropics-convention-1971/) (+ per-country
  ratifications), [`un-trafficking-convention-1988`](https://cannabisfreedom.fyi/history/un-trafficking-convention-1988/) (+ per-country), [`un-cannabis-rescheduled-2020`](https://cannabisfreedom.fyi/history/un-cannabis-rescheduled-2020/)
  ([WHO news release, 4 Dec 2020](https://www.who.int/news/item/04-12-2020-un-commission-on-narcotic-drugs-reclassifies-cannabis-to-recognize-its-therapeutic-uses); Dec 2020 Schedule IV removal; also [`nepal-cnd-vote-2020`](https://cannabisfreedom.fyi/history/nepal-cnd-vote-2020/), [`morocco-who-cannabis-scheduling-2020`](https://cannabisfreedom.fyi/history/morocco-who-cannabis-scheduling-2020/)).
- **United States:** [`us-marihuana-tax-act-1937`](https://cannabisfreedom.fyi/history/us-marihuana-tax-act-1937/), [`us-hemp-for-victory-1942`](https://cannabisfreedom.fyi/history/us-hemp-for-victory-1942/), [`us-randall-ruling-1976`](https://cannabisfreedom.fyi/history/us-randall-ruling-1976/),
  [`us-randall-federal-settlement-1978`](https://cannabisfreedom.fyi/history/us-randall-federal-settlement-1978/), [`us-california-medical-1996`](https://cannabisfreedom.fyi/history/us-california-medical-1996/) (Prop 215).
- **Landmark reforms:** [`netherlands-toleration-1976`](https://cannabisfreedom.fyi/history/netherlands-toleration-1976/), [`portugal-decriminalisation-2001`](https://cannabisfreedom.fyi/history/portugal-decriminalisation-2001/),
  [`uruguay-legalisation-2013`](https://cannabisfreedom.fyi/history/uruguay-legalisation-2013/), [`canada-cannabis-act-2018`](https://cannabisfreedom.fyi/history/canada-cannabis-act-2018/), [`germany-cannabis-act-2024`](https://cannabisfreedom.fyi/history/germany-cannabis-act-2024/),
  [`malta-legalisation-2021`](https://cannabisfreedom.fyi/history/malta-legalisation-2021/), [`luxembourg-home-grow-2023`](https://cannabisfreedom.fyi/history/luxembourg-home-grow-2023/), [`thailand-decriminalisation-2022`](https://cannabisfreedom.fyi/history/thailand-decriminalisation-2022/)
  (+ [`thailand-prescription-only-2025`](https://cannabisfreedom.fyi/history/thailand-prescription-only-2025/)), [`south-africa-constitutional-court-2018`](https://cannabisfreedom.fyi/history/south-africa-constitutional-court-2018/),
  [`south-africa-private-purposes-act-2024`](https://cannabisfreedom.fyi/history/south-africa-private-purposes-act-2024/), [`new-zealand-referendum-2020`](https://cannabisfreedom.fyi/history/new-zealand-referendum-2020/),
  [`georgia-constitutional-court-2018`](https://cannabisfreedom.fyi/history/georgia-constitutional-court-2018/), [`australia-act-legalises-2020`](https://cannabisfreedom.fyi/history/australia-act-legalises-2020/),
  [`uk-medical-cannabis-2018`](https://cannabisfreedom.fyi/history/uk-medical-cannabis-2018/), [`japan-cannabis-control-act-1948`](https://cannabisfreedom.fyi/history/japan-cannabis-control-act-1948/), [`japan-reform-passed-2023`](https://cannabisfreedom.fyi/history/japan-reform-passed-2023/).
- **Foundational statutes:** [`india-ndps-act-1985`](https://cannabisfreedom.fyi/history/india-ndps-act-1985/), [`uk-misuse-of-drugs-act-1973`](https://cannabisfreedom.fyi/history/uk-misuse-of-drugs-act-1973/) (entry is dated
  at in-force, 1973-07-01, and describes the 1971 Act — covered, see §3E),
  [`france-use-criminalised-1970`](https://cannabisfreedom.fyi/history/france-use-criminalised-1970/), [`france-fixed-fine-2020`](https://cannabisfreedom.fyi/history/france-fixed-fine-2020/), [`france-fixed-fine-2026`](https://cannabisfreedom.fyi/history/france-fixed-fine-2026/),
  [`morocco-law-13-21-2021`](https://cannabisfreedom.fyi/history/morocco-law-13-21-2021/), [`kenya-narcotics-act-1994`](https://cannabisfreedom.fyi/history/kenya-narcotics-act-1994/), [`ghana-narcotics-commission-act-2020`](https://cannabisfreedom.fyi/history/ghana-narcotics-commission-act-2020/),
  [`lesotho-first-licences-2017`](https://cannabisfreedom.fyi/history/lesotho-first-licences-2017/), [`ukraine-medical-2024`](https://cannabisfreedom.fyi/history/ukraine-medical-2024/), [`mexico-supreme-court-2021`](https://cannabisfreedom.fyi/history/mexico-supreme-court-2021/),
  [`brazil-supreme-court-2024`](https://cannabisfreedom.fyi/history/brazil-supreme-court-2024/), [`greece-medical-use-2017`](https://cannabisfreedom.fyi/history/greece-medical-use-2017/), [`poland-medical-2017`](https://cannabisfreedom.fyi/history/poland-medical-2017/),
  [`cyprus-medical-oil-2017`](https://cannabisfreedom.fyi/history/cyprus-medical-oil-2017/), [`italy-modest-quantity-1975`](https://cannabisfreedom.fyi/history/italy-modest-quantity-1975/), [`italy-hemp-law-2016`](https://cannabisfreedom.fyi/history/italy-hemp-law-2016/),
  [`spain-social-clubs-2001`](https://cannabisfreedom.fyi/history/spain-social-clubs-2001/) → [`spain-supreme-court-clubs-2015`](https://cannabisfreedom.fyi/history/spain-supreme-court-clubs-2015/) → [`spain-catalonia-club-law-2017`](https://cannabisfreedom.fyi/history/spain-catalonia-club-law-2017/)
  → [`spain-barcelona-clubs-2023`](https://cannabisfreedom.fyi/history/spain-barcelona-clubs-2023/), [`sweden-prescription-experiment-1965`](https://cannabisfreedom.fyi/history/sweden-prescription-experiment-1965/),
  [`sweden-narcotics-penal-act-1968`](https://cannabisfreedom.fyi/history/sweden-narcotics-penal-act-1968/), [`sweden-use-criminalised-1988`](https://cannabisfreedom.fyi/history/sweden-use-criminalised-1988/), [`sweden-prison-for-use-1993`](https://cannabisfreedom.fyi/history/sweden-prison-for-use-1993/),
  [`norway-reform-rejected-2021`](https://cannabisfreedom.fyi/history/norway-reform-rejected-2021/), [`norway-drug-reform-passed-2025`](https://cannabisfreedom.fyi/history/norway-drug-reform-passed-2025/), [`denmark-pusher-street-closed-2024`](https://cannabisfreedom.fyi/history/denmark-pusher-street-closed-2024/),
  [`slovenia-referendum-2024`](https://cannabisfreedom.fyi/history/slovenia-referendum-2024/), [`finland-ban-1966`](https://cannabisfreedom.fyi/history/finland-ban-1966/).

## 3. Candidate new history entries

Confidence means confidence that a datable, entry-worthy event exists — not that the wording
is settled. Every candidate still needs its primary source read before promotion (§5).

### 3A. Empty and thin profiles (territory entries are the established pattern)

Réunion (`re`, 5 entries) and French Polynesia (`pf`, incl. [`french-polynesia-cannabis-prohibition-adopted-1978`](https://cannabisfreedom.fyi/history/french-polynesia-cannabis-prohibition-adopted-1978/))
already carry territory-specific entries, so the pattern below follows house convention.

| Profile | Now | Proposed entry (id · date · category) | Basis / source to read | Confidence |
|---|---|---|---|---|
| [eh](https://cannabisfreedom.fyi/country/eh/) Western Sahara | 0 entries; profile text already cites Morocco’s 1974 narcotics law and the 2021 Rif-only law | `western-sahara-morocco-drug-law-applied` · 1974-05-21 · `ban`, unscored | Dahir 1-73-282 of 21 May 1974 on narcotic drugs — already cited in [`countries/eh.yaml`](../../countries/eh.yaml) as `law1974` (UN Digital Library PDF, [Dahir 1-73-282 of 21 May 1974 (UN PDF)](https://digitallibrary.un.org/record/458193/files/S_2001_1288-FR.pdf) ); entry still needs its territorial-application wording read, plus Spanish-Sahara era research (which Spanish instruments applied before 1975) | High (instrument/date); medium on pre-1975 layer Dahir number RESOLVED (second pass): 1-73-282 of 21 May 1974 is correct — [EUDA Morocco country overview](https://www.euda.europa.eu/publications/country-overviews/morocco/2016/html_en) plus concordant sources; the TinyFish report’s 1-74-383 is wrong. DB entry: [`morocco-narcotics-law-1974`](https://cannabisfreedom.fyi/history/morocco-narcotics-law-1974/). Full text: [UNODC SHERLOC — Dahir 1-73-282 arts. 1–8 (primary)](https://sherloc.unodc.org/cld/fr/legislation/mar/dahir_portant_loi_no._73-282_relatif_a_la_repression_de_la_toxicomanie/articles_1-8/dahir_73282.html). |
| [gf](https://cannabisfreedom.fyi/country/gf/) French Guiana | 0 entries; profile: French law applies in full, no local statute | `french-guiana-french-drug-law-1970` · 1970-12-31 · `ban` | Loi n°70-1320 du 31 déc. 1970 (use criminalised); overseas departments receive metropolitan law automatically (Constitution art. 73). Read Légifrance: Code de la santé publique L3421-1 and the 1970 law’s territorial scope | High (applicability); verify extension instrument Sources: [Santé publique France — drug-use law, art. L3421-1 (official)](https://www.santepubliquefrance.fr/en/drogues-illicites/what-does-law-say-about-drug-use) · [€500 fine since 20 Aug 2026 — AlphaDeep citing JO/Légifrance](https://www.alphadeep.fr/en/drug-fine-france-cannabis-cbd) · [Caribbean application](https://www.cannacarib.net/news/french-caribbean-cannabis-fine-500-euros-in-force/). Primary text: [Loi 70-1320 du 31 déc. 1970 (Légifrance)](https://www.legifrance.gouv.fr/loda/id/JORFTEXT000000693106). |
| [mq](https://cannabisfreedom.fyi/country/mq/) Martinique | 0 entries; same position as `gf` | `martinique-french-drug-law-1970` · 1970-12-31 · `ban` | Same as above | High / verify instrument Sources: [Santé publique France — drug-use law, art. L3421-1 (official)](https://www.santepubliquefrance.fr/en/drogues-illicites/what-does-law-say-about-drug-use) · [€500 fine since 20 Aug 2026 — AlphaDeep citing JO/Légifrance](https://www.alphadeep.fr/en/drug-fine-france-cannabis-cbd) · [Caribbean application](https://www.cannacarib.net/news/french-caribbean-cannabis-fine-500-euros-in-force/). Primary text: [Loi 70-1320 du 31 déc. 1970 (Légifrance)](https://www.legifrance.gouv.fr/loda/id/JORFTEXT000000693106). |
| [gp](https://cannabisfreedom.fyi/country/gp/) Guadeloupe | 1 entry ([`guadeloupe-medical-cannabis-project-2021`](https://cannabisfreedom.fyi/history/guadeloupe-medical-cannabis-project-2021/)); profile cites L3421-1 | `guadeloupe-french-drug-law-1970` · 1970-12-31 · `ban`; plus link the existing [`france-fixed-fine-2026`](https://cannabisfreedom.fyi/history/france-fixed-fine-2026/) from the profile | Same as above; 2026 fine: LOI n°2026-798 du 18 août 2026, art. 25 (Journal officiel, 19 Aug 2026) — verify on Légifrance before use | High / verify instrument Sources: [Santé publique France — drug-use law, art. L3421-1 (official)](https://www.santepubliquefrance.fr/en/drogues-illicites/what-does-law-say-about-drug-use) · [€500 fine since 20 Aug 2026 — AlphaDeep citing JO/Légifrance](https://www.alphadeep.fr/en/drug-fine-france-cannabis-cbd) · [Caribbean application](https://www.cannacarib.net/news/french-caribbean-cannabis-fine-500-euros-in-force/). Primary text: [Loi 70-1320 du 31 déc. 1970 (Légifrance)](https://www.legifrance.gouv.fr/loda/id/JORFTEXT000000693106). |
| [ck](https://cannabisfreedom.fyi/country/ck/) Cook Islands | 2 entries (2022 referendum review, 2024 medicinal import) | NEW candidate: Narcotics and Misuse of Drugs Act 2004 (ss. 6–9; cultivation up to 20 years per profile) — [PacLII: Crown v Valu [2013] CKHC 51 (primary court text)](https://rms.paclii.org/ck/cases/CKHC/2013/51.html); Amendment Act 2023 in force 2 Jul 2024 — [Cook Islands Ministry of Health release (official PDF)](https://www.health.gov.ck/wp-content/uploads/2024/07/Minister-MEDIA-RELEASE-MEDICINAL-CANNABIS.pdf). NZ extended the 1961 Convention in 1963 (per profile sources). | Cook Islands Parliament statutes; NZ aid/legislative mirror | Medium–High (Act text via court citations; read Act before promoting) |
| [nc](https://cannabisfreedom.fyi/country/nc/) New Caledonia | 2 entries (2024 CBD motions, 2026 hemp plan) | Leads only: the Penal Code / public-health-code drug provisions as applied in New Caledonia, and the fate of the 2024 delisting request — **to verify** | Légifrance NC codes; Congress of New Caledonia resolutions | Low until verified Second-pass search found no NC-specific dated instrument: regime is the NC version of the French Public Health Code (arts. L3421-1–7) + Penal Code books I–V applying in NC — [summary (secondary)](https://the-reefer.com/world-new-caledonia.html); narcotics list arrêté 2025-661/GNC (JO NC 15 Apr 2025) — [IsLegal NC record](https://www.islegal.info/c/ncl). Entry to write = French-code applicability in NC; extension date still to find. Subagent ★S3 NEW: Ordonnance n° 96-267 du 28 mars 1996 (Penal Code in force in overseas territories incl. NC), ratified by Loi 96-1240 du 30 déc. 1996 — [LexVira summary (secondary)](https://www.lexvira.com/en/pulse/france-penal-ratification-for-overseas-and-mayotte); CSP side: art. L3842-1 applicability confirmed, original insertion date still open — [CSP L3842-1 summary](https://www.french-business-law.com/rench-legislation-art/article-l3842-1-of-the-french-public-health-code). |
| [tc](https://cannabisfreedom.fyi/country/tc/) Turks & Caicos | 2 entries (1976 ordinance, 2024 supply aggravation) | Leads only: any medicinal-cannabis or decriminalisation reform since 2024 — **to verify** | TCI Gazette / House of Assembly bills | Low until verified Second pass: founding Control of Drugs Ordinance 4/1976 already in DB; 1980 + 2016 amendments absent (minor candidates) — [Control of Drugs (Amendment) Ordinance 1980 (UN primary PDF)](https://digitallibrary.un.org/nanna/record/86286/files/e-nl-1981-34-35-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1); no medicinal programme as of Sep 2026. |

### 3B. Replace the estimated “first restriction” placeholders (46 unchecked + 6 dated estimates)

All 46 unchecked entries in the database are placeholders of the form
`<cc>-first-restriction-estimate`, dated 1900, 1925, 1928 or 1955, plus
[`morocco-kif-monopoly-estimate`](https://cannabisfreedom.fyi/history/morocco-kif-monopoly-estimate/) (1800). Six more entries carry “estimate” ids but specific
dates (`kw` 1960-07-25, `pr` 1932-04-19, `kp` 1948, `la`, `mn`, `nr` — titles admit the date is
unsettled). These placeholders are honest stopgaps, but each one is a missing dated entry.

**Search template that already worked for neighbours:** British-colonial Dangerous Drugs
ordinances after the 1925 Geneva Convention — the database holds e.g.
[`barbados-dangerous-drugs-act-1936`](https://cannabisfreedom.fyi/history/barbados-dangerous-drugs-act-1936/), `leeward-islands-dangerous-drugs-act-1937-*` (Antigua,
Dominica, St Kitts, St Lucia, St Vincent variants), [`british-honduras-dangerous-drugs-1928`](https://cannabisfreedom.fyi/history/british-honduras-dangerous-drugs-1928/),
[`tanganyika-dangerous-drugs-ordinance-1935`](https://cannabisfreedom.fyi/history/tanganyika-dangerous-drugs-ordinance-1935/), [`nyasaland-dangerous-drugs-1932`](https://cannabisfreedom.fyi/history/nyasaland-dangerous-drugs-1932/),
[`malaya-dangerous-drugs-1952`](https://cannabisfreedom.fyi/history/malaya-dangerous-drugs-1952/). For each placeholder below, test (in order): colonial-power
ordinance implementing 1925 Geneva → first national penal/drug code → first treaty accession
with implementing law. Replace the estimate only with a read primary source; otherwise keep
the placeholder and add what was checked to the entry description.

| cc | Placeholder date | Research route (first source to open) |
|---|---|---|
| [ad](https://cannabisfreedom.fyi/country/ad/) Andorra | 1925 | Spanish/French border police practice; 1997 Penal Code antecedents DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). Second-pass BOPA-portal search found no Llei 1/2000 — operative law is the 2005 Criminal Code (already in DB); treat Llei 1/2000 as unverified unless the BOPA catalogue proves it. Portal example: [BOPA/MCA — Law 12/2021 art. 82](https://bopa.mca.ad/en/llei/12-2021/art-82). Subagent ★S3: Llei 1/2000 definitively NOT-FOUND (BOPA catalogue); NEW: Criminal Code of 11 July 1990 (BOPA 30 Jul 1990, in force 1 Sep 1990), art. 297 group/public cannabis use ≤6 months — [BOPA art. 297 (official)](https://bopa.mca.ad/en/decret/1990-07-11/es-publica-codi-penal/art-297?data=2003-01-08) · [BOPA search](https://bopa.mca.ad/en/cerca?q=estupefacients). **Retire (sixth-pass audit):** earliest dated instruments are [`andorra-1988-convention-1999`](https://cannabisfreedom.fyi/history/andorra-1988-convention-1999/) (1999) and the 1990 Criminal Code candidate above — replace the 1925 customary estimate with the 1990 code as first dated domestic law. |
| [bh](https://cannabisfreedom.fyi/country/bh/) Bahrain | 1925 | British treaty-state drug ordinances; 1973 decree-law already in DB ([`bahrain-decree-law-4-1973`](https://cannabisfreedom.fyi/history/bahrain-decree-law-4-1973/)) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **Retire (third-pass audit):** earliest dated chain [`bahrain-cannabis-controls-1954`](https://cannabisfreedom.fyi/history/bahrain-cannabis-controls-1954/) + [`bahrain-british-drug-regulation-1955`](https://cannabisfreedom.fyi/history/bahrain-british-drug-regulation-1955/) + [`bahrain-control-of-dangerous-drugs-1959`](https://cannabisfreedom.fyi/history/bahrain-control-of-dangerous-drugs-1959/) — replace 1925 estimate with 1954/55. |
| [bi](https://cannabisfreedom.fyi/country/bi/) Burundi | 1900 | Belgian mandate ordinances (1920s); [`congo-french-equatorial-africa-1926`](https://cannabisfreedom.fyi/history/congo-french-equatorial-africa-1926/) is the regional pattern DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Run-2 evidence: no primary Burundi instrument found — search UN E/NL pre-1970 series / Belgian trust-territory records. Subagent ★S2 NEW provisional: Congo ordinance-law of 22 Jan 1903 (smoking hemp) applied in Ruanda-Urundi — [US Embassy Kigali cable 1977 (archive PDF)](https://ia600607.us.archive.org/14/items/StateDeptcable1977-67631/State%20Dept%20cable%201977-67631.pdf) · [UN E/NL.1948/56 (primary PDF)](https://digitallibrary.un.org/record/1297534/files/e-nl-1948-56-e.pdf) (1933 Ord. 27bis/Hyg valid Congo+Ruanda-Urundi); corroborated by the 1981 Penal Code repeal list naming the 1903 ordinance. MEDIUM: pin mandate-applicability primary text for Urundi. Mechanism upgrade (subagent ★S6): T/L.735 applicability rule + LN Mandates minutes (hemp convictions 2 in 1934 → 14 in 1935) — [NLS LN transcription](https://digital.nls.uk/league-of-nations/archive/194471845?mode=transcription) · [UN T/L.735 (primary PDF)](https://digitallibrary.un.org/record/4025175/files/T_L.735-EN.pdf). Medium-high for Ruanda-Urundi application; transposing text still to find (Bulletin Officiel du Congo Belge). Transposition search (subagent ★S8): no separate Ruanda-Urundi transposing ordinance found in Bulletin Officiel sources (HathiTrust 1919/1925 full-view; AfricaMuseum holds *Bulletin Officiel du Ruanda-Urundi* from 1924) — promote as parallel 1903 entries dated 1903-01-22 or keep provisional. Pattern proof: Ord. 51/Hyg 1945 “valid in the Congo and Ruanda-Urundi” — [UN E/NL.1948/56 (primary PDF)](https://digitallibrary.un.org/record/1297534/files/e-nl-1948-56-e.pdf). |
| [bm](https://cannabisfreedom.fyi/country/bm/) Bermuda | 1925 | Colonial Dangerous Drugs Ordinance; DB has [`bermuda-narcotics-squad-1961`](https://cannabisfreedom.fyi/history/bermuda-narcotics-squad-1961/) as terminus DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). Correction (run-3 evidence ★★★): Bermuda Dangerous Drugs Act 1936 located — [UN E/NL.1967/08-09 (primary PDF)](https://digitallibrary.un.org/record/1296275/files/e-nl-1967-08-09-e.pdf) (1964 Amendment recites the 1936 Act; 1966 Amendment assented 10 Mar 1966). NEW candidate `bermuda-dangerous-drugs-act-1936`; retire estimate. Context: [TalkingDrugs Bermuda history (secondary)](https://www.talkingdrugs.org/colonial-turbulence-bermudas-weed-wars-with-great-britain/). |
| [bo](https://cannabisfreedom.fyi/country/bo/) Bolivia | 1925 | Pre-[`bolivia-law-1008-1988`](https://cannabisfreedom.fyi/history/bolivia-law-1008-1988/) / pre-1962 act closing: 1920s–50s sanitary codes DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **Resolved (second pass):** [`bolivia-narcotics-decree-1939`](https://cannabisfreedom.fyi/history/bolivia-narcotics-decree-1939/) + Law 171 of 10 Jan 1962 ([`bolivia-narcotics-act-1962`](https://cannabisfreedom.fyi/history/bolivia-narcotics-act-1962/)) already entered — [UN E/NL.1962/11 (primary PDF)](https://digitallibrary.un.org/nanna/record/1296276/files/e-nl-1962-11-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). Dedupe check: a second 1962 id [`bolivia-narcotics-law-1962`](https://cannabisfreedom.fyi/history/bolivia-narcotics-law-1962/) may split the same law — merge if so. Retire estimate. **NEW candidate (run-2 evidence):** Decreto Ley 11.245, Ley Nacional de Control de Sustancias Peligrosas, 20 Dec 1973 (prohibits Cannabis planting) — [UN E/NL.1975/10-11 (primary PDF)](https://digitallibrary.un.org/record/1296282/files/e-nl-1975-10-11-s.pdf); Ley 171/1962 full text: [LexiVox BO-L-171](https://www.lexivox.org/norms/BO-L-171.xhtml). |
| [cm](https://cannabisfreedom.fyi/country/cm/) Cameroon | 1900 | **Resolved (run-2 evidence):** Arrêté No. 2772 of 19 Apr 1955 promulgating French Law 53-1270 art. 6 in Cameroon already entered as [`french-cameroon-pharmacy-drug-rules-1955`](https://cannabisfreedom.fyi/history/french-cameroon-pharmacy-drug-rules-1955/) — [UN E/NL.1956/147 (primary PDF)](https://digitallibrary.un.org/record/1296336/files/e-nl-1956-147-f.pdf); base law No. 97/019 of 7 Aug 1997 in DB as [`cameroon-drug-law-1997`](https://cannabisfreedom.fyi/history/cameroon-drug-law-1997/) — [Prime Minister's exposé (official PDF)](https://www.spm.gov.cm/site/sites/default/files/expos%C3%A9_bikele.pdf). Retire estimate. DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Earliest dated entry is actually [`french-cameroons-poisonous-substances-1926`](https://cannabisfreedom.fyi/history/french-cameroons-poisonous-substances-1926/) (9 Oct 1926) — retire in favour of 1926 + 1955. |
| [cu](https://cannabisfreedom.fyi/country/cu/) Cuba | 1919 (3 sources) | Strengthen, don’t replace blindly: verify the 1919 instrument; DB also has [`cuba-rebel-territory-cannabis-ban-1958`](https://cannabisfreedom.fyi/history/cuba-rebel-territory-cannabis-ban-1958/) DB source: [DB source](https://cannabisfreedom.fyi/history/cu-first-restriction-estimate/). **Dedupe (third-pass audit):** dated [`cuba-cannabis-drug-trade-controls-1919`](https://cannabisfreedom.fyi/history/cuba-cannabis-drug-trade-controls-1919/) coexists with this estimate at the same year — verify instruments match, then retire the estimate. |
| [cv](https://cannabisfreedom.fyi/country/cv/) Cabo Verde | 1900 | Portuguese colonial pharmacy/monopoly rules DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Subagent ★S2 NEW (high): Legislative Order No. 1376, Boletim Oficial No. 16, 19 Apr 1958, prohibiting cannabis import/consumption/sale — [UN E/NL.1959/79 (primary PDF)](https://digitallibrary.un.org/record/1296351/files/e-nl-1959-79-e.pdf). |
| [dj](https://cannabisfreedom.fyi/country/dj/) Djibouti | 1900 | French Somaliland arrêtés; DB has [`djibouti-cannabis-sentence-1971`](https://cannabisfreedom.fyi/history/djibouti-cannabis-sentence-1971/) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Retire (third-pass audit):** [`djibouti-colonial-cannabis-controls-1932`](https://cannabisfreedom.fyi/history/djibouti-colonial-cannabis-controls-1932/) (16 Jun 1932) earliest dated — replace 1900 estimate. |
| [do](https://cannabisfreedom.fyi/country/do/) Dominican Republic | 1925 | US occupation (1916–24) sanitary laws; DB has [`dominican-republic-law-50-88-1988`](https://cannabisfreedom.fyi/history/dominican-republic-law-50-88-1988/) DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **1918 update (TinyFish evidence):** Executive Order 161, 1 Jul 1918 — [DNCD history (primary)](https://dncd.gob.do/index.php/sobre-nosotros/historia) — NEW candidate `dominican-republic-executive-order-161-1918`, supersedes this estimate. |
| [ec](https://cannabisfreedom.fyi/country/ec/) Ecuador | 1925 | 1930s–40s national anti-drug laws (see [`docs/research/history-ecuador-1970-law-2026-10-27.md`](./history-ecuador-1970-law-2026-10-27.md)) DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **Resolved (second pass):** 1970 Law of Control and Intervention in the Trafficking of Narcotics (art. 7 hemp ban) is first — [`ecuador-drug-law-1970`](https://cannabisfreedom.fyi/history/ecuador-drug-law-1970/); [TNI Systems Overload: Ecuador (secondary)](https://www.tni.org/files/publication-downloads/tni-systems_overload-ecuador-def.pdf). Dedupe check: second 1970 id [`ecuador-narcotics-law-1970`](https://cannabisfreedom.fyi/history/ecuador-narcotics-law-1970/). Retire estimate. **Pre-1970 chain SOLVED (run-3 ★★★):** Legislative Decree of 24 Oct 1957 (Official Register 417, 21 Jan 1958) + decree of 1 Sep 1959 (OR 940, 10 Oct 1959) → codification dated Quito 5 May 1960 (OR Supplement 1202, 20 Aug 1960); Supreme Decree 643/1963 amends art. 42 — [UN E/NL.1965/04-06 (primary PDF)](https://digitallibrary.un.org/record/1296517/files/e-nl-1965-04-06-e.pdf). NEW candidates `ecuador-legislative-decree-1957` + 1960 codification. |
| [er](https://cannabisfreedom.fyi/country/er/) Eritrea | 1900 | Italian colonial ordinances; Ethiopian annexation codes DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Subagent ★S2 NEW: Penal Code (Extension) Act 1959 (adopted 10 Sep 1959, promulgated 12 Oct 1959) extending Ethiopian Proclamation 158/1957 art. 510 — [Journal of Ethiopian Law (secondary)](http://ejol.aau.edu.et/index.php/JEL/article/download/7560/6076/12829). Italian layer NOT-FOUND (R.D. 1082/1929 colonial application unconfirmed — Rome archives action in §7). Italian layer (subagent ★S6) NOT-FOUND: “R.D. 1082/1929” premise is mis-cited (Normattiva 029U1082 returns error); real Italian chain Law 396/1923 + R.D. 2534/1923 already in DB under `it`; LN table shows treaty application to “Kingdom and Colonies” only — do not create an `er` 1923/29 entry on treaty alone. Promotable ER entry remains the 1959 Extension above; Rome archives action in §8. Archive status (subagent ★S8): *Archivio Eritrea 1880–1945* temporarily unavailable for digitisation (ASMAE official) — [Esteri fonds page](https://www.esteri.it/en/temi/uap/archivio-storico-e-biblioteca/archivio-storico-diplomatico/storia-e-fondi); Italy Law 396/1923 + R.D. 2534/1923 texts contain no “colonie” clause — [Gazzetta 396 (primary PDF)](https://www.gazzettaufficiale.it/eli/gu/1923/03/05/53/sg/pdf) · [Gazzetta 2534 (primary PDF)](https://www.gazzettaufficiale.it/eli/gu/1923/12/08/288/sg/pdf). Online NOT-FOUND stands. |
| [et](https://cannabisfreedom.fyi/country/et/) Ethiopia | 1900 | 1957 Penal Code drug provisions (DB has [`ethiopia-cannabis-pipes-1320`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-pipes-1320/), [`ethiopia-drug-permits-health-law-2010`](https://cannabisfreedom.fyi/history/ethiopia-drug-permits-health-law-2010/)) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Update (second pass):** superseded in DB by [`ethiopia-cannabis-sales-controls-1942`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-sales-controls-1942/) + [`ethiopia-penal-code-1957`](https://cannabisfreedom.fyi/history/ethiopia-penal-code-1957/) (Proclamation 158/1957, art. 510, in force May 1958) — [UNECA repository study (secondary)](https://repository.uneca.org/entities/publication/3a455c4d-1ad8-5091-bf3b-5d3bd7f6de1f); retire this estimate. Primary text for the 1942 proclamation: [UN E/NL.1952/102-103 (primary PDF)](https://digitallibrary.un.org/record/1629182/files/E_NL-1952_102-103-EN.pdf). |
| [fm](https://cannabisfreedom.fyi/country/fm/) Micronesia | 1925 | Trust Territory drug code; DB has [`micronesia-mandate-drug-rules-1930`](https://cannabisfreedom.fyi/history/micronesia-mandate-drug-rules-1930/) — likely upgrade path DB source: [DB source](https://cannabisfreedom.fyi/history/fm-first-restriction-estimate/). **Retire (third-pass audit):** [`micronesia-mandate-drug-rules-1930`](https://cannabisfreedom.fyi/history/micronesia-mandate-drug-rules-1930/) earliest dated (then TTPI 1974) — replace 1925 estimate. |
| [fo](https://cannabisfreedom.fyi/country/fo/) Faroe Islands | 1955 | Danish medicinal/trade ordinances; DB has [`faroes-euphoriant-substances-order-1956`](https://cannabisfreedom.fyi/history/faroes-euphoriant-substances-order-1956/) DB source: [DB source: Wikipedia — Cannabis in Denmark](https://en.wikipedia.org/wiki/Cannabis_in_Denmark). GL DB source: [DB source: Naalakkersuisut — Explanatory notes to the local drug-law bill, 17 Aug](https://ina.gl/media/3jgb5fzw/pkt129_em2022_euforiserende_stoffer_bem_da.pdf). **Resolved (second pass):** Danish Act No. 168 of 24 May 1955, §1 Faroe-application clause — [UN E/NL.1956/129 (primary PDF)](https://digitallibrary.un.org/record/1296489/files/e-nl-1956-129-e.pdf); operative DB entry [`faroes-euphoriant-substances-order-1956`](https://cannabisfreedom.fyi/history/faroes-euphoriant-substances-order-1956/). Retire estimate. Exact Faroe royal-decree (kongelig anordning) number/date NOT recovered in run-2 evidence (search Retsinformation/Lovtidende) — the 1956 order in DB remains the operative dated instrument. Search tool ★★★: [Lovregister for Færøerne (Rigsombudsmanden, official register PDF)](https://en.rigsombudsmanden.fo/media/wl0c2lqy/udgivet-lovregister-for-faeroeerne-2-kvt-2026.pdf) — search for the euphoriants extension instrument. Exact instrument pinned ★S3: Anordning nr. 347 af 21. december 1956 (Faroe-specific; repeals Lov nr. 53/1936) — [Retsinformation LBK 1349/2015 consolidation (primary)](https://www.retsinformation.dk/eli/lta/2015/1349) · [Lógasavn text](https://logir.fo/ViewLaw.aspx?id=1711314942). The DB 1956 order entry IS this instrument. |
| [gd](https://cannabisfreedom.fyi/country/gd/) Grenada | 1925 | Windward Islands Dangerous Drugs Ordinance pattern (cf. `leeward-islands-1937`) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **1937 update (second pass):** Dangerous Drugs Ordinance Ch.87 of 1 Mar 1937 candidate — [UN E/NL.1973/33-35 (primary reproduction)](https://digitallibrary.un.org/record/1296760/files/e-nl-1973-33-35-e.pdf); verify Grenada attribution inside the PDF. Series context: [UWI Antoine ganja speech (secondary)](https://sta.uwi.edu/uwitoday/pdfs/antoine_ganja_speech.pdf). **Refined (run-2 evidence):** enabling Ordinance No. 30 of 1936 — [UN E/NL.1956/95-96 (primary PDF)](https://digitallibrary.un.org/record/1296759/files/e-nl-1956-95-96-e.pdf) (1949 Order + 1954 Regulations made under it); Ch. 87 consolidated volume dated 1 Mar 1937 defines Indian hemp. Propose the 1936 ordinance, cross-referencing the 1937 chapter. |
| [gg](https://cannabisfreedom.fyi/country/gg/) Guernsey | 1925 | States of Guernsey drug laws; DB has [`guernsey-cannabis-licensing-law-1931`](https://cannabisfreedom.fyi/history/guernsey-cannabis-licensing-law-1931/) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **Retire (third-pass audit):** [`guernsey-cannabis-licensing-law-1931`](https://cannabisfreedom.fyi/history/guernsey-cannabis-licensing-law-1931/) (7 Mar 1931) earliest dated — replace 1925 estimate. Predecessors ★★★ (secondary): the 1931 law replaced drug laws registered in 1924 and 1927 covering Indian hemp — 1924 candidate; primary *Recueil d'Ordonnances* text to find. Correction (own pass ★S8): *Ordres en Conseil* VII (1924 law, pp. 203–221) Schedule A names opiates/cocaine/ecgonine — **no cannabis entry found**; VIII (1927) likewise names none ([project changelog primary read](https://cannabisfreedom.fyi/changelog/7042768/)). The 1924 candidate above is WITHDRAWN; Guernsey's first cannabis control remains the 1931 law. Confirmed (subagent ★S7, primary texts read): 1924 *Ordres en Conseil* VII Schedule A names opiates/cocaine/ecgonine only; 1927 supplementary likewise — NOT-FOUND as cannabis instruments (high confidence). Remaining lead: the 1924 petition's earlier 27 Aug 1921 ordinance + 1914 pharmacy/poisons rules (unexamined) — [Guernsey Legal Resources PDFs (primary)](https://guernseylegalresources.gg/CHttpHandler.ashx?fileid=275457). |
| [gi](https://cannabisfreedom.fyi/country/gi/) Gibraltar | 1928 | Colonial ordinance; check against 1925 Geneva implementation DB source: [DB source: "United Nations — Laws and regulations communicated on narcotic drugs:](https://digitallibrary.un.org/record/1296725/files/e-nl-1952-02-03-e.pdf). Third-pass leads (territory attribution to confirm in PDFs before use): [UN E/NL.1951/37 — Cap. 30 (Rev. 1935) amendment re Indian-hemp rule-power](https://digitallibrary.un.org/record/1296724/files/e-nl-1951-37-e.pdf) · [UN E/NL.1956/93 — Indian hemp incl. extract/tincture, cultivation banned](https://digitallibrary.un.org/nanna/record/1296145/files/e-nl-1956-93-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). DB first dated Gibraltar entry remains 1951. 1951 Rules confirmed primary (run-3 ★★★): [UN E/NL.1952/2-3 (primary PDF)](https://digitallibrary.un.org/record/1629178/files/E_NL-1952_2-3-EN.pdf) (Raw Opium Rules 1951 under Cap. 33 RevEd 1950 s. 4A; predecessor ordinance behind Cap. 33 still to identify). Renumbering solved ★S3: Cap. 33 (Rev. 1950) is the pre-1935 Cap. 30 ordinance renumbered (Ord. No. 3/1951 amends Cap. 30/1935 inserting s. 4A; 1951 Rules cite Cap. 33/1950) — original number/year still open; CRL 1934/1938 “Dangerous Drugs Ordinance” PDFs are NOT Gibraltar (1934 text says “Protectorate”) — do not use. Framework (subagent ★S6): Cap. 30 already controlled Indian-hemp preparations (1947 s. 9(3) Order applies Part III to extract/tincture preparations) — [UN E/NL.1947/16 (primary PDF)](https://digitallibrary.un.org/record/1296723/files/e-nl-1947-16-e.pdf); original No./year NOT-FOUND (LN Gibraltar report 1935 C.30.M.22.1937.XI + TNA CO 93 via CO 434 actions); “M.P. 379/31” stamp is weak — do not date on it. Archive status (subagent ★S7): LN annual report C.30.M.22.1937.XI / O.C./A.R.1935/58 located (UN Geneva Archives listing) but full text not retrievable; TNA CO 93 via CO 434 remains the action. CRL “Dangerous Drugs Ordinance [1926]” p. 52 likewise “Protectorate” — not Gibraltar, do not use. |
| [gl](https://cannabisfreedom.fyi/country/gl/) Greenland | 1955 | Danish Greenland drug ordinances; DB has [`greenland-drug-law-competence-1992`](https://cannabisfreedom.fyi/history/greenland-drug-law-competence-1992/) DB source: [DB source: Naalakkersuisut — Explanatory notes to the local drug-law bill, 17 Aug](https://ina.gl/media/3jgb5fzw/pkt129_em2022_euforiserende_stoffer_bem_da.pdf). **NEW candidate (run-2 evidence):** Danish Lov nr. 169 af 24 May 1955 om euforiserende stoffer applies to Greenland directly with adaptations (no separate order needed, unlike Faroe) — [Retsinformation LBK 1334 (primary)](https://retsinformation.dk/eli/lta/2019/1334) · [Jurabibliotek §4 (primary)](https://jurabibliotek.dk/lov-om-euforiserende-stoffer/paragraf/4); one secondary source gives Greenland effectivity as 30 Dec 1955 — verify. |
| [gm](https://cannabisfreedom.fyi/country/gm/) Gambia | 1900 | British West Africa ordinances (cf. [`sierra-leone-seamen-regional-trafficking-1938`](https://cannabisfreedom.fyi/history/sierra-leone-seamen-regional-trafficking-1938/)) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Run-2 evidence: no primary Gambian instrument found — search UN E/NL pre-1970 series / Colonial Office records. **Correction (third pass):** the run-2 “none found” note above is superseded — DB already has [`gambia-dangerous-drugs-ordinance-1935`](https://cannabisfreedom.fyi/history/gambia-dangerous-drugs-ordinance-1935/); retire 1900 estimate. Corroboration ★★★: [Cocaine Route Programme — Gambia (secondary)](https://cocaineroute.eu/countries/gambia) (1935 Ordinance amended 1960; Drug Control Act 2003 current). Text status (subagent ★S5): Ordinance is Cap. 31; exact commencement NOT-FOUND; UN texts give 1948 Order (no cannabis) + 1960 Amendment s. 12 extract/tincture of cannabis — [UN E/NL.1960/121 (primary PDF)](https://digitallibrary.un.org/record/1296716/files/e-nl-1960-121-e.pdf). Archive action stands (CO 87 / Gambia Gazette); beware E/NL.1948/52 “No. 35 of 1935” = Hong Kong, E/NL.1949/31 = Tanganyika. |
| [gq](https://cannabisfreedom.fyi/country/gq/) Equatorial Guinea | 1900 | Spanish colonial pharmacy rules; DB has [`equatorial-guinea-drug-decree-1993`](https://cannabisfreedom.fyi/history/equatorial-guinea-drug-decree-1993/) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). |
| [gw](https://cannabisfreedom.fyi/country/gw/) Guinea-Bissau | 1900 | Portuguese colonial rules; DB has [`guinea-bissau-narcotics-law-1976`](https://cannabisfreedom.fyi/history/guinea-bissau-narcotics-law-1976/) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Subagent ★S2 NEW (high): Order No. 1:422 Ch. V, 7 Jul 1948, art. 49 strictly prohibits Cannabis sativa import/cultivation/sale/consumption — [UN E/NL.1958/31 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297404/files/e-nl-1958-31-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). |
| [hn](https://cannabisfreedom.fyi/country/hn/) Honduras | 1925 | 1930s national drug law; DB has [`honduras-cultivation-proposal-2022`](https://cannabisfreedom.fyi/history/honduras-cultivation-proposal-2022/) etc. DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **NEW candidate (run-2 evidence):** Reglamento para el control de drogas heroicas y estupefacientes, Gaceta No. 20.156, 21 Aug 1970 (Sanitary Code art. 133; art. 24 bans cannabis/resin absolutely) — [UN E/NL.1971/23 (primary PDF)](https://digitallibrary.un.org/record/1296771/files/e-nl-1971-23-s.pdf). |
| [ht](https://cannabisfreedom.fyi/country/ht/) Haiti | 1925 | US occupation customs/sanitary law; DB has [`haiti-single-convention-1972`](https://cannabisfreedom.fyi/history/haiti-single-convention-1972/), [`haiti-narcotics-decree-1975`](https://cannabisfreedom.fyi/history/haiti-narcotics-decree-1975/) DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **Resolved (second pass):** earliest dated instrument is the 18 Dec 1975 narcotics decree (Le Moniteur 5 Jan 1976) — [`haiti-narcotics-decree-1975`](https://cannabisfreedom.fyi/history/haiti-narcotics-decree-1975/); contemporary US reporting: [NARA State Dept cable (archive PDF)](https://ia800801.us.archive.org/33/items/StateDeptcable1978-197465/State%20Dept%20cable%201978-197465.pdf). Run-2 evidence supersedes the no-instrument finding: **NEW** Loi du 16 juillet 1923 sur les toxiques/narcotiques — [pharmacy-bill preamble citing 1923 law (primary)](https://docs.haitidocs.org/prh-projet-loi-medicaments.pdf); **NEW** Act of 4 Aug 1955 (Le Moniteur 15 Sep 1955) — [UNODC SHERLOC 1955 Act (primary PDF)](https://sherloc.unodc.org/cld/uploads/res/document/act-of-4-august-1955_html/ACT-drugs-haiti.pdf). Retire estimate in favour of 1923/1955/1975 chain. Full-text access ★★★: [Bulletin des lois et actes 1923 (official compilation)](https://haitidocs.org/doc/hti-bulletin-lois-actes-1923/text) — locate the 16 Jul 1923 law in volume order. Full text retrieved ★S3: Loi du 16 juillet 1923 (promulgated 20 Jul 1923), *Bulletin* pp. 227–235, art. 3 lists “chanvre indien (cannabis indica ou sativa)”, art. 30 penalties $20–100 / 8 days–6 months — [HaitiDocs Bulletin 1923 PDF (primary)](https://docs.haitidocs.org/hti-bulletin-lois-actes-1923.pdf). Confidence high. |
| [im](https://cannabisfreedom.fyi/country/im/) Isle of Man | 1925 | Tynwald ordinances; UK Misuse of Drugs Act extension date DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **Retire (third-pass audit):** [`isle-of-man-cannabis-prescription-controls-1930`](https://cannabisfreedom.fyi/history/isle-of-man-cannabis-prescription-controls-1930/) earliest dated — replace 1925 estimate. Predecessors ★★★ (secondary): Dec 1929 consolidation (force 1 Jan 1930) replaced 1923/1926 regulations + 1928 Coca Leaves and Indian Hemp Regulations — 1923 candidate; primary Statute Book text to find (Tynwald Library). Parent framework (own pass ★S8): Pharmacy and Dangerous Drugs Acts 1923 (IoM); Order of 19 Oct 1926 amending the 1923 Regulations — [Tynwald Court report, Oct 1926](https://timedb.uk/liberty/download/file/35); Coca Leaves and Indian Hemp Regulations dated 14 Dec 1928 (SRO listing) are the explicit-hemp candidate — primary Tynwald texts still targeted. Primaries recovered (subagent ★S7): Coca Leaves and Indian Hemp Regulations 1928 in force 25 Sep 1928 (GC1215) — [Tynwald GC1215 (primary PDF)](https://tynwald.org.im/index.php/spfile?file=%2Flinks%2Ftls%2FGC%2F19201929%2F1928-GC-1215.PDF); Dangerous Drugs Regulations 1926 in force 1 Nov 1926 (GC1158; scope morphine/cocaine — no hemp in amending text) — [Tynwald GC1158 (primary PDF)](https://tynwald.org.im/index.php/spfile?file=%2Flinks%2Ftls%2FGC%2F19201929%2F1926-GC-1158.PDF). 1923 originals NOT-FOUND (GC1000 is laudanum only). NEW candidate `isle-of-man-coca-hemp-regulations-1928` dated 1928-09-25. |
| [jo](https://cannabisfreedom.fyi/country/jo/) Jordan | “1925–1961” | Mandate-era Dangerous Drugs Ordinance 1936? (verify); DB has [`jordan-drug-law-1988`](https://cannabisfreedom.fyi/history/jordan-drug-law-1988/) DB source: [DB source: United Nations — Single Convention on Narcotic Drugs, 1961, treaty sta](https://treaties.un.org/Pages/ViewDetails.aspx?src=TREATY&mtdsg_no=VI-15&chapter=6&clang=_en). **1937 update:** already in DB as [`transjordan-dangerous-drugs-law-1937`](https://cannabisfreedom.fyi/history/transjordan-dangerous-drugs-law-1937/) — [UN E/NL-1948/5 (primary)](https://digitallibrary.un.org/record/3845250/files/E_NL-1948_5-EN.pdf); retire this estimate and link the 1937 entry. |
| [km](https://cannabisfreedom.fyi/country/km/) Comoros | 1900 | French Madagascar dependency drug rules (cf. Mozambique 1941 pattern in DB research) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). DB already has [`comoros-legalisation-1975`](https://cannabisfreedom.fyi/history/comoros-legalisation-1975/) + [`comoros-ban-restored-1978`](https://cannabisfreedom.fyi/history/comoros-ban-restored-1978/) — the pre-1975 ban instrument remains the missing dated entry. |
| [kp](https://cannabisfreedom.fyi/country/kp/) North Korea | “1948–2003” (dated id) | Soviet-zone judicial practice — likely stays an explicit range; document the search DB source: [DB source: North Korea — Narcotics Control Law 2003, amended 2005 , MOJ Unificati](>-). Documented negative (sixth pass): no pre-2003 dated statute found in accessible sources — status itself is reported “unclear” ([Wikipedia: Cannabis in North Korea](https://en.wikipedia.org/wiki/Cannabis_in_North_Korea) · [QVapedia NK (secondary)](https://qvape.se/qvapedia/en/lander/asien/nordkorea/)); the 1948–2003 estimate range stands by design (2003 Narcotics Control Law is the first text expressly listing cannabis, per DB entry). |
| [kw](https://cannabisfreedom.fyi/country/kw/) Kuwait | 1960-07-25 (dated) | Verify the 1960 licensed-controls instrument against the Official Gazette; DB earliest otherwise 1960 DB source: [DB source](https://cannabisfreedom.fyi/history/kw-first-restriction-estimate/). |
| [ky](https://cannabisfreedom.fyi/country/ky/) Cayman Islands | 1925 | Jamaica dependency drug ordinances; DB has [`cayman-modern-drug-law-1973`](https://cannabisfreedom.fyi/history/cayman-modern-drug-law-1973/) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **LEAD (third pass):** dependency-applied Jamaica Ganja Law 1913 + Dangerous Drugs Laws 1924/1948 until 1962 separation — [vLex: criminalisation history in Cayman (secondary)](https://vlex.co.uk/vid/joint-liability-brief-history-1087452405); Cayman own replacement law commenced 12 Dec 1973 ([`cayman-modern-drug-law-1973`](https://cannabisfreedom.fyi/history/cayman-modern-drug-law-1973/)). Pattern as TTPI entries if promoted. 1948 layer SOLVED (subagent ★S7): Jamaica Dangerous Drugs Law 45 of 1948 (enacted 15 Apr 1948), s. 27 extending to “the Dependencies” with Cayman substitution — [UN E/NL.1973/56 (primary PDF)](https://digitallibrary.un.org/record/1297019/files/e-nl-1973-56-e.pdf); Cayman Ch. 32 (1963 Rev. Ed.) is that law. NEW candidate `cayman-jamaica-dangerous-drugs-law-1948-applied`. 1913/1924 Cayman application NOT-FOUND in primary text (low-medium). |
| [la](https://cannabisfreedom.fyi/country/la/) Laos | “undated” | French Indochina arrêtés; Souvanna-realm codes; DB has [`laos-law-on-narcotics-2007`](https://cannabisfreedom.fyi/history/laos-law-on-narcotics-2007/) DB source: [DB source](https://cannabisfreedom.fyi/history/la-first-restriction-estimate/). **Update (third-pass audit):** dated framework exists — [`laos-indochina-narcotics-schedule-1949`](https://cannabisfreedom.fyi/history/laos-indochina-narcotics-schedule-1949/) (26 Jul 1949, Indochina-wide; shared VN/KH instrument) + [`laos-league-opium-report-1938`](https://cannabisfreedom.fyi/history/laos-league-opium-report-1938/); undated estimate can retire in favour of the 1949 schedule. |
| [lr](https://cannabisfreedom.fyi/country/lr/) Liberia | 1900 | Interior/settler-era ordinances; DB has [`liberia-congo-recaptive-diamba-smoking-1890`](https://cannabisfreedom.fyi/history/liberia-congo-recaptive-diamba-smoking-1890/) (use, not law) DB source: [DB source](https://cannabisfreedom.fyi/history/lr-first-restriction-estimate/). **Resolved (run-2 evidence):** superseded by [`liberia-public-health-drug-controls-1976`](https://cannabisfreedom.fyi/history/liberia-public-health-drug-controls-1976/) (Public Health Law Title 33, 1976; cultivation first-degree felony, possession second-degree misdemeanor) — retire estimate. |
| [ly](https://cannabisfreedom.fyi/country/ly/) Libya | 1900 | Italian colonial codes; 1970s national law (verify) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Run-2 evidence: no primary Libyan instrument found — search UN E/NL pre-1970 series / Italian + trusteeship records. **Correction (third pass):** the run-2 “none found” note is superseded — DB already has [`libya-narcotics-law-1956`](https://cannabisfreedom.fyi/history/libya-narcotics-law-1956/) (23 Sep 1956); retire 1900 estimate. |
| [ma](https://cannabisfreedom.fyi/country/ma/) Morocco | 1800 (kif monopoly estimate) | Rif kif monopoly history; DB has solid 1880s–90 entries ([`morocco-hassan-regulations-1890`](https://cannabisfreedom.fyi/history/morocco-hassan-regulations-1890/), 1896 monopolies) — the 1800 estimate needs a named source or a later dated replacement DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Dated chain in DB: [`morocco-hashish-import-ban-1922`](https://cannabisfreedom.fyi/history/morocco-hashish-import-ban-1922/) (1922 dahir, Tableau B hashish), [`morocco-french-zone-ban-1954`](https://cannabisfreedom.fyi/history/morocco-french-zone-ban-1954/) + [`morocco-spanish-zone-dahir-1954`](https://cannabisfreedom.fyi/history/morocco-spanish-zone-dahir-1954/) — the 1800 monopoly estimate still needs its named source or retirement in favour of 1922 as first dated instrument. |
| [mc](https://cannabisfreedom.fyi/country/mc/) Monaco | 1925 | French pharmacy-law extension (Monaco adopts much French law) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **Update:** DB already has the 1918 poisonous-substances law and 1970 narcotics law — [Loi 890 (legimonaco, primary)](https://legimonaco.mc/tnc/loi/1970/07-01-890); retire/link this estimate. |
| [mn](https://cannabisfreedom.fyi/country/mn/) Mongolia | “1925–1986” | Soviet-model codes; DB has no pre-1986 law entry — search 1960s criminal code DB source: [DB source: Mongolia — Criminal Code 1986, articles 254–255](https://legalinfo.mn/mn/detail?lawId=7106). Pre-1986 status (subagent ★S8) NOT-FOUND: a 1961 Criminal Code exists in secondary literature, but no SHERLOC/FAOLEX/Refworld/LegalInfo translation with cannabis articles was found; 1986 Code arts. 254–255 already in DB — [LegalInfo.mn 1986 Code](https://legalinfo.mn/mn/detail?lawId=7106). Keep the 1925–1986 estimate range. |
| [mo](https://cannabisfreedom.fyi/country/mo/) Macao | 1925 | Portuguese Macao pharmacy/drug ordinances DB source: [DB source: Diário da República — Decreto n.º 44763 1962](https://diariodarepublica.pt/dr/detalhe/decreto/44763-1962-155605). **1957/1965 update:** DB has 1962 controls + 1965 code; earlier candidate Legislative Order 1384 schedule (15 Jun 1957) — [UN E/NL-1962/59-61 (primary)](https://digitallibrary.un.org/record/1297121/files/e-nl-1962-59-61-e.pdf), [UN E/NL-1967/13 (primary)](https://digitallibrary.un.org/record/1297400/files/e-nl-1967-13-e.pdf). See Appendix B ★ for the 1961 order and Law 10/2016 lead. |
| [mp](https://cannabisfreedom.fyi/country/mp/) Northern Mariana Islands | 1925 | US Navy administration then Trust Territory code; DB has [`cnmi-anti-drug-abuse-act-1991`](https://cannabisfreedom.fyi/history/cnmi-anti-drug-abuse-act-1991/) DB source: [DB source](https://cannabisfreedom.fyi/history/mp-first-restriction-estimate/). |
| [na](https://cannabisfreedom.fyi/country/na/) Namibia | 1900 | South African administration: Drugs and Drug Trafficking Act 140 of 1992 antecedents; mandate ordinances DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Update (run-2 evidence):** South African Abuse of Dependence-producing Substances Act 1971 applied to South West Africa, retained at independence — [`namibia-south-african-act-1971`](https://cannabisfreedom.fyi/history/namibia-south-african-act-1971/) in DB; no earlier SWA-specific ordinance found (secondary sourcing — upgrade primary at promotion). Framework lead ★★★: Medical, Dental and Pharmacy Act 13/1928 operative in SWA by 1952 (48 dagga prosecutions; cultivation/sale permit-only) — [UN E/NR.1952/112 (primary PDF)](https://digitallibrary.un.org/record/1631524/files/E_NR-1952_112-EN.pdf); formal proclamation date NOT found (Pretoria Gazette archives action, §7); 1922/1925 precursor application unconfirmed. Extension SOLVED (subagent ★S5): Union Proclamation No. 3 of 1929 (signed 17 Dec 1928; SWA Official Gazette Extraordinary No. 301, 4 Jan 1929, p. 5513) extending MDPA 1928 incl. Fifth Schedule “Dagga / intsangu / indian hemp” whole plant — [OG 301 (primary PDF)](http://www.lac.org.na/laws/1929/og301.pdf). NEW candidate `south-west-africa-medical-act-extended-1929` dated 1929-01-04; supersedes the proclamation-open note above. |
| [nr](https://cannabisfreedom.fyi/country/nr/) Nauru | “undated” | Australian mandate ordinances; DB has [`nauru-medicinal-import-licences-2008`](https://cannabisfreedom.fyi/history/nauru-medicinal-import-licences-2008/) DB source: [DB source](https://cannabisfreedom.fyi/history/nr-first-restriction-estimate/). **Update (third-pass audit):** [`nauru-dangerous-drugs-ordinance-1952`](https://cannabisfreedom.fyi/history/nauru-dangerous-drugs-ordinance-1952/) is earliest dated instrument (after 1931/1946 convention entries) — replace undated estimate. Primary texts ★★★: [UN E/NL.1953/53 (primary PDF)](https://digitallibrary.un.org/record/1631362/files/E_NL-1953_53-EN.pdf) · [UN E/NR.1952/21 annual report (primary)](https://digitallibrary.un.org/record/1631504/files/E_NR-1952_21-EN.pdf) (1922 predecessor opium-only; 1952 first incl. hemp preparations). |
| [pr](https://cannabisfreedom.fyi/country/pr/) Puerto Rico | 1932-04-19 (dated) | Verify the 1932 act (grow/trade ban) in the PR Laws; likely upgrade `checked` rather than replace DB source: [DB source](https://cannabisfreedom.fyi/history/pr-first-restriction-estimate/). |
| [pw](https://cannabisfreedom.fyi/country/pw/) Palau | 1925 | Trust Territory code; DB has [`palau-drug-penalties-1997`](https://cannabisfreedom.fyi/history/palau-drug-penalties-1997/) DB source: [DB source](https://cannabisfreedom.fyi/history/pw-first-restriction-estimate/). **Retire (sixth-pass audit):** earliest dated chain [`palau-us-narcotics-extension-1953`](https://cannabisfreedom.fyi/history/palau-us-narcotics-extension-1953/) (1953) + [`palau-controlled-substances-act-1974`](https://cannabisfreedom.fyi/history/palau-controlled-substances-act-1974/) — replace the 1925 estimate. |
| [py](https://cannabisfreedom.fyi/country/py/) Paraguay | 1925 | 1920s–40s national drug laws; DB has [`paraguay-ten-grams-1988`](https://cannabisfreedom.fyi/history/paraguay-ten-grams-1988/) DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **NEW candidate (run-2 evidence):** Ley No. 357/72 on illicit trafficking (amended by Ley 1340/88) — [Ley 1340/88 (DINAVISA official PDF)](https://dinavisa.gov.py/wp-content/uploads/2024/12/LEY-N%C2%B0-1340-1988.pdf). DB has only the 1972 Single-Convention entry for that year. |
| [rw](https://cannabisfreedom.fyi/country/rw/) Rwanda | 1900 | Belgian mandate ordinances DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). Parallel 1903 entry (subagent ★S6): Congo ordinance-law 22 Jan 1903 (approved 1 Mar 1903) transposed to Ruanda-Urundi under Belgian administration (mechanism T/L.735: express applicability / Governor ordinance under 1925 organic law) — [US Embassy cable 1977 (archive PDF)](https://ia600607.us.archive.org/14/items/StateDeptcable1977-67631/State%20Dept%20cable%201977-67631.pdf) · [UN T/L.735 Trusteeship (primary PDF)](https://digitallibrary.un.org/record/4025175/files/T_L.735-EN.pdf). NEW candidate parallel to `cd` entry `congo-free-state-hemp-ordinance-1903`, dated 1903-01-22 (instrument); transposing ordinance still to find. Transposition search (subagent ★S8): no distinct Ruanda-Urundi instrument/date found — same parallel-1903 treatment as `bi`; T/L.735 mechanism in row above is the legal basis. |
| [so](https://cannabisfreedom.fyi/country/so/) Somalia | 1900 | Italian/British colonial codes; DB has [`somalia-narcotics-law-1970`](https://cannabisfreedom.fyi/history/somalia-narcotics-law-1970/) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Retire (third-pass audit):** [`somalia-penal-code-drug-offences-1964`](https://cannabisfreedom.fyi/history/somalia-penal-code-drug-offences-1964/) (3 Apr 1964) earliest dated law — replace 1900 estimate. |
| [sv](https://cannabisfreedom.fyi/country/sv/) El Salvador | 1925 | 1920s–50s drug laws; DB has [`el-salvador-drug-law-1991`](https://cannabisfreedom.fyi/history/el-salvador-drug-law-1991/) DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). Run-2 evidence: no primary Salvadoran instrument recovered (UN depositary set) — estimate stands; search E/NL series for El Salvador. Subagent ★S1 leads: explicit ban Feb 1939 (“toda forma de cultivo o cosecha de marihuana”, secondary EFE/historian) — [eldiario.es (secondary)](https://www.eldiario.es/sociedad/diputado-legalizar-terapeutico-marihuana-salvador_1_1446344.html); earlier UN-dated Pharmacy Act 1927 + Regulations 11 Aug 1930 — [UN E/NR.1952/45 (primary PDF)](https://digitallibrary.un.org/record/1631548/files/E_NR-1952_45-EN.pdf) (cannabis scope unproven). Candidates: `sv-1930-regulations` if its schedule includes hemp, else the 1939 ban (find Diario Oficial Feb 1939). Corroboration (subagent ★S6): US State Dept Bulletin 29 Jul 1939 lists El Salvador marihuana laws deposited with the Bureau of Narcotics — [Archive.org Bulletin PDF](https://archive.org/download/sim_department-of-state-bulletin_1939-07-29_1_5/sim_department-of-state-bulletin_1939-07-29_1_5.pdf); next step Hemeroteca Nacional Digital / HathiTrust Feb 1939 “marihuana” search (Diario Oficial digitised 1847–2002). Access route (subagent ★S8): *Diario Oficial* digital archive 1847–2002 free online (Imprenta Nacional) — [EntreArchivos index](https://entrearchivos.com/latam/en/record-types/prensa/); HathiTrust holds only v.75 (Jul–Sep 1939) — the February 1939 volume still has to be searched for “marihuana”. |
| [tg](https://cannabisfreedom.fyi/country/tg/) Togo | 1900 | German/French mandate arrêtés DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **NEW candidates (run-2 evidence):** Decree of 4 May 1928 on poisonous substances (promulgated in Togo 13 Nov 1928; narcotics framework, penalty arts. 43–48) + Arrêté 882-49-APA of 31 Oct 1949 (synthetic opioids; cannabis via 1928 framework) — [UN E/NL.1951/36 (primary PDF)](https://digitallibrary.un.org/record/1296713/files/e-nl-1951-36-f.pdf). |
| [tl](https://cannabisfreedom.fyi/country/tl/) Timor-Leste | 1925 | Portuguese Timor ordinances; Indonesian-era law (1997 Narcotics Law applied) DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). Subagent ★S3: Portuguese era NOT-FOUND (*Boletim Oficial de Timor* 1883–1975 unindexed; metropolitan Decree 12:210/1926 no evidenced Timor promulgation) — [IALS Timor older legislation](https://resources.ials.sas.ac.uk/eagle-i/timor-leste-older-legislation) · [UN E/NL.1953/136-138 (primary PDF)](https://digitallibrary.un.org/record/1297395/files/e-nl-1953-136-138-e.pdf); NEW: Indonesia Law No. 9/1976 (26 Jul 1976) during occupation — [UN E/NL.1980/31 (primary PDF)](https://digitallibrary.un.org/nanna/record/86325/files/e-nl-1980-31-e.pdf) (Timor applicability general-annexation, medium). Archive status (subagent ★S8): *Boletim Oficial de Timor* via Tribunais.tl (no download link/index hit); AHU pre-1975 catalogue not located online — [Tribunais.tl](https://www.tribunais.tl/?q=node/34) · [IALS Timor older legislation](https://resources.ials.sas.ac.uk/eagle-i/timor-leste-older-legislation). In-person page search is the next step; estimate stands. |
| [ve](https://cannabisfreedom.fyi/country/ve/) Venezuela | 1925 | 1920s sanitary code; DB has no early-20th-century entry DB source: [DB source: J. Bouquet — Cannabis concluded , UN Bulletin on Narcotics, 1951, issu](https://www.unodc.org/unodc/en/data-and-analysis/bulletin/bulletin_1951-01-01_1_page005.html). **1934/1964 update (second pass):** 22 Jun 1964 Penal Code amendment naming marijuana already in DB ([`venezuela-cannabis-prison-code-1964`](https://cannabisfreedom.fyi/history/venezuela-cannabis-prison-code-1964/)) — [UN E/NL.1965/50 (primary PDF)](https://digitallibrary.un.org/record/1297967/files/e-nl-1965-50-e.pdf); earlier 1934 drug statute (repealed 1984) is a LEAD — find Gaceta text. Corroboration ★★★: [REDAV medicines-law inventory (secondary)](https://cidep.online/ojs/index.php/redav/article/download/13/redav-20-02-pdf/39) cites the Ley de Estupefacientes de 1934 derogated by LOSPY 1984 art. 197 (Gaceta Oficial 3.411, 17 Jul 1984). Pinned (subagent ★S1): Ley de Estupefactivos, 6 Aug 1934, Gaceta Oficial Nº 18.413 (9 Aug 1934) — [UN E/NL.1985/93 LOSPY 1984 art. 197 (primary PDF)](https://digitallibrary.un.org/record/55480/files/e-nl-1985-93-s.pdf) · [REDAV inventory (secondary)](https://cidep.online/ojs/index.php/redav/article/download/13/redav-20-02-pdf/39). Title/date HIGH; cannabis coverage MEDIUM (1934 text not retrieved; narcotics act in force continuously per 1948/1954 UN comms). 1920 decree is opium-only — excluded. |
| [xs](https://cannabisfreedom.fyi/country/xs/) Somaliland | 1900 | British Somaliland ordinances DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Retire (third-pass audit):** [`somaliland-penal-code-1964`](https://cannabisfreedom.fyi/history/somaliland-penal-code-1964/) + [`somaliland-cannabis-schedule-1970`](https://cannabisfreedom.fyi/history/somaliland-cannabis-schedule-1970/) earliest dated — replace 1900 estimate. |
| [ye](https://cannabisfreedom.fyi/country/ye/) Yemen | 1925 | Aden colony ordinances; DB has [`yemen-aden-cannabis-trade-ban-1942`](https://cannabisfreedom.fyi/history/yemen-aden-cannabis-trade-ban-1942/) — likely the first *dated* candidate to verify DB source: [DB source: Wikipedia — International Opium Convention](https://en.wikipedia.org/wiki/International_Opium_Convention). **NEW candidate (run-2 evidence):** Aden Dangerous Drugs Ordinance No. 13 of 1960 (assented 22 Dec 1960, Gazette 5 Jan 1961; repeals Cap. 41/1942; penalises Indian-hemp cultivation) — [UN E/NL.1961/26 (primary PDF)](https://digitallibrary.un.org/record/1296146/files/e-nl-1961-26-e.pdf) · [UNODC SHERLOC Ordinance 13/60 (primary PDF)](https://unodc.org/cld/uploads/res/document/yem/dangerous-drugs-ordinance-1960_html/Dangerous_Drugs_Ordinance_13-60.pdf). Pre-1942 Aden: none found — 1942 is first. |
| [zw](https://cannabisfreedom.fyi/country/zw/) Zimbabwe | 1900 | Southern Rhodesia Dangerous Drugs Ordinance (verify date); DB has [`zimbabwe-pipe-bowls-1200`](https://cannabisfreedom.fyi/history/zimbabwe-pipe-bowls-1200/) (artefact, not law) DB source: [DB source: Chris S. Duvall — The African Roots of Marijuana Duke University Press](https://www.jstor.org/stable/j.ctv11hpqx7). **Update (third pass):** chain in DB — [`southern-rhodesia-pharmacy-poisons-act-1952`](https://cannabisfreedom.fyi/history/southern-rhodesia-pharmacy-poisons-act-1952/) (Act 50/1952, in force 1 Jan 1953) + [`southern-rhodesia-dangerous-drugs-act-1956`](https://cannabisfreedom.fyi/history/southern-rhodesia-dangerous-drugs-act-1956/) — [UN E/NL.1954/41-42 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297631/files/e-nl-1954-41-42-e.pdf?withWatermark=0&withMetadata=0&version=1&registerDownload=1) · [UN E/NL.1957/17 (primary PDF)](https://digitallibrary.un.org/record/1296612/files/e-nl-1957-17-e.pdf). A 1914 Rhodesia customs measure was NOT found (the 1914 order in DB research is Mozambique). Retire 1900 estimate in favour of 1952. Act text ★★★: [ZimLII — Dangerous Drugs Act 28/1955 (commenced 15 Apr 1956)](https://zimlii.org/akn/zw/act/1955/28/eng@2016-12-31). UN text ★★★: [UN E/NL.1956/44-47 — Dangerous Drugs Act 1955 (primary PDF)](https://digitallibrary.un.org/record/1296615/files/e-nl-1956-44-47-e.pdf) (Indian hemp = dagga defined; repeals the 1952 Act re dangerous drugs). 1914 NOT-FOUND final (subagent ★S5: CO 417 / NAZ / LN routes empty; SR Gazette series begins Oct 1923); NEW pre-1952: High Commissioner Proclamation No. 42 of 1923 (Gazette 21 Sep 1923, GN 422) — 1924 permits “Extract of Indian hemp 960 grains”, LN O.C.291 “Indian Hemp is classed as a dangerous drug” — [UNODC League O.C.291 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297014/files/unodc0019e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). Candidate `southern-rhodesia-habit-forming-drugs-proclamation-1923` dated 1923-09-21 (extracts proved; whole-plant text still to read). |

### 3C. Late-start countries (≥5 entries, earliest entry after 1950)

These may be genuinely late (see Bhutan in §3E) or may hide an unentered early law. Each row
says what would settle it.

| cc | Earliest entry | What to look for |
|---|---|---|
| [bt](https://cannabisfreedom.fyi/country/bt/) Bhutan | 1988 | Resolved: no pre-1988 statute exists to find (§3E); first arrest already entered ([`bhutan-first-arrest-1989`](https://cannabisfreedom.fyi/history/bhutan-first-arrest-1989/)) DB source: [DB source: "BNCA/UNODC — Bhutan narcotics control supplement 2007 "](https://www.unodc.org/pdf/india/bnca/bnca.pdf). |
| [mh](https://cannabisfreedom.fyi/country/mh/) Marshall Islands | 1980 | Trust Territory drug code application; verdict likely “no earlier law” — document it DB source: [DB source: "United Nations Treaty Collection — Single Convention on Narcotic Drug](https://treaties.un.org/Pages/ViewDetails.aspx?src=TREATY&mtdsg_no=VI-15&chapter=6&clang=_en). |
| [bn](https://cannabisfreedom.fyi/country/bn/) Brunei | 1978 ([`brunei-misuse-of-drugs-1978`](https://cannabisfreedom.fyi/history/brunei-misuse-of-drugs-1978/)) | British North Borneo / Straits Settlements extension before 1978 DB source: [DB source: DB source](https://www.unodc.org/cld/uploads/res/document/brn/1978/the_misuse_of_drugs_act_html/Misuse_of_Drugs_Act_2001.pdf). **LEAD (third pass):** UN reproduction of a Dangerous Drugs Enactment No. 14 of 1956 with Indian-hemp part — [UN E/NL.1957/132 (primary PDF)](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf) — territory CONFIRMED Brunei (run-3 ★★★): NEW candidate `brunei-dangerous-drugs-enactment-1956` (possession of raw Indian hemp without authorisation: $10,000 and/or 5 years). North Borneo texts are a separate territory — do not merge.; a 1934 Dangerous Drugs Ordinance Part IV (Indian Hemp) also sits in UN collections — [CRL PDF](https://digitalcollections.crl.edu/nanna/record/710408/files/092.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1) (territory to confirm). Territory resolved (run-3 ★★★): the 1956 Enactment IS Brunei’s own (see above); North Borneo Opium and Chandu Ordinance 1949 ([UN E/NL.1950/67 (primary PDF)](https://digitallibrary.un.org/record/1629411/files/E_NL-1950_67-EN.pdf)) is opium-only and a different territory. Predecessor lead ★★★: Chapter 97 colonial Dangerous Drugs ordinance (Indian-hemp Part IV) predates 1956, likely Deleterious Drugs Enactment 1936 — [CRL Ch. 97 contents (primary PDF)](https://digitalcollections.crl.edu/record/710422/files/547.pdf); confirm title/commencement in Brunei Gazette (CO 531 action, §7). Predecessor SOLVED (subagent ★S4): Deleterious Drugs Enactment 1936 = Enactment No. 6 of 1936, repealed by the 1956 Enactment s. 52 — [UN E/NL.1957/132 (primary PDF)](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf). Chapter 97 hypothesis REJECTED for Brunei: CRL Ch. 97 is Dangerous Drugs Ordinance No. 21 of 1934 (“the Protectorate”, different territory). 1936 commencement + cannabis scope still open (Brunei Gazette / CO 531). |
| [om](https://cannabisfreedom.fyi/country/om/) Oman | 1974 | Sultanate drug decrees; British treaty-state ordinances DB source: [DB source: DB source](https://qanoon.om/p/1974/rd1974007/). **Settled (second pass):** 1974 Penal Code (Sultani Decree 7/1974, in force 1 Apr 1974) is the first drug-offence instrument; dedicated law is Royal Decree 17/1999 — [Decree 17/1999 (Lexis MENA)](https://www.lexismiddleeast.com/law/Oman/SultaniDecree_17_1999/en). No pre-1974 instrument found. |
| [gu](https://cannabisfreedom.fyi/country/gu/) Guam | 1972 | US Naval Government ordinances (1940s–50s) before the modern code DB source: [DB source: "Guam — Uniform Controlled Substances Act, 9 GCA chapter 67, compilati](https://col.guamcourts.gov/sites/default/files/9gc067.pdf). TTPI code expressly excluded Guam (“Mariana other than Guam”); US federal CSA applied from 1970 — LEAD federal-extension entry only if the house pattern wants one (cf. Palau 1953 extension in DB). Subagent ★S3: automatic applicability documented (CSA Pub. L. 91-513, 27 Oct 1970; 21 U.S.C. §802(26); 9 GCA §67.10(33) “including Guam”) — [9 GCA (official PDF)](https://www.guamcourts.org/compileroflaws/GCA/09gca/9gc067.PDF). Writable as `guam-federal-csa-1970` but first automatic (non-instrument) entry — editorial call (house pattern: Palau 1953 / USVI 1937 are specific instruments). |
| [is](https://cannabisfreedom.fyi/country/is/) Iceland | 1969 | Pre-1969 intoxicants/medicinal controls (1930s pharmacy law?) — verify DB source: [DB source](https://cannabisfreedom.fyi/history/iceland-ban-1969/). **Resolved negative (third pass):** 1923 “opium laws” implemented the international convention for opium only — cannabis remained legal until the 14 Oct 1969 regulation (in DB); no pre-1969 cannabis instrument exists to find. Academic context: [Retreat or Entrenchment chapter (secondary)](https://reference-global.com/download/chapter/9789176351604/10.16993/bbo.d.pdf). |
| [ws](https://cannabisfreedom.fyi/country/ws/) Samoa | 1967 ([`samoa-narcotics-act-1967`](https://cannabisfreedom.fyi/history/samoa-narcotics-act-1967/)) | NZ Mandate Samoa ordinances (1920s) DB source: [DB source: "Samoa Law Reform Commission — Review of the Narcotics Act 1967 Drugs ](https://samoalawreform.gov.ws/wp-content/uploads/2023/10/Final-Report-Eng-21.pdf). **NEW candidate (third pass):** Samoa Dangerous Drugs Regulations 1955 (NZ Serial 1955/38), under NZ Dangerous Drugs Act 1927 as applied to Western Samoa — both repealed by the 1967 Act: [UN E/NL.1969/11-12 (primary PDF)](https://digitallibrary.un.org/record/1297979/files/e-nl-1969-11-12-e.pdf). Propose `samoa-dangerous-drugs-regulations-1955`. Earlier layers (run-3 evidence ★★★): Samoa Dangerous Drugs **Order 1930** (Gazette 3 Jul 1930) + Amendment Order 1947 in force 1 Dec 1947 — [UN E/NL.1948/19 (primary PDF)](https://digitallibrary.un.org/record/1297545/files/e-nl-1948-19-e.pdf) · [UN E/NL.1956/81 (primary PDF)](https://digitallibrary.un.org/record/1297977/files/e-nl-1956-81-e.pdf). Propose 1930 as earliest dated entry (chain 1930 → 1947 → 1955 → 1967). |
| [mv](https://cannabisfreedom.fyi/country/mv/) Maldives | 1965 ([`maldives-independence-1965`](https://cannabisfreedom.fyi/history/maldives-independence-1965/), “independent without a drug law”) | Settled: first drug law is the 1977 Law on Drugs, already in DB; no earlier candidate DB source: [DB source: "Maldives Independent — Timeline: Story of Independence"](https://maldivesindependent.com/politics/timeline-story-of-independence-115638). |
| [ni](https://cannabisfreedom.fyi/country/ni/) Nicaragua | 1964 | Pre-1964 sanitary/penal drug provisions; [`docs/research/history-nicaragua-ley-285.md`](./history-nicaragua-ley-285.md) covers the 1999 law DB source: [DB source: Leybook — Ley No. 1034, Disposiciones relativas a las hierbas marihuan](https://www.leybook.com/doc/213). |
| [kw](https://cannabisfreedom.fyi/country/kw/) Kuwait | 1960 (estimate, §3B) | See §3B row DB source: [DB source: "United Nations Treaty Collection — Single Convention on Narcotic Drug](https://treaties.un.org/Pages/ViewDetails.aspx?src=TREATY&mtdsg_no=VI-15&chapter=6&clang=_en). |
| [sm](https://cannabisfreedom.fyi/country/sm/) San Marino | 1956 | Italian concordat-era drug ordinances DB source: [DB source: Wikipedia — Cannabis in San Marino](https://en.wikipedia.org/wiki/Cannabis_in_San_Marino). **Resolved (second pass):** first SM instrument is Act No. 7 of 23 Feb 1956 — [UN E/NL.1957/57 (primary)](https://digitallibrary.un.org/record/1297546/files/e-nl-1957-57-e.pdf); Law 32 of 7 Mar 1988 additions — [UN E/NL.1988/42 (primary)](https://digitallibrary.un.org/record/87229/files/e-nl-1988-42-e.pdf); Law 139 of 26 Nov 1997 repeals both — [Consiglio Grande e Generale (official)](https://www.consigliograndeegenerale.sm/on-line/documento17134280.html). Chain already in DB; no Italian-framework entry needed. |
| [ae](https://cannabisfreedom.fyi/country/ae/) UAE | 1955 | British Trucial States ordinances; see [`docs/research/history-uae-1955-1971.md`](./history-uae-1955-1971.md) — promote if its sources check out DB source: [DB source](https://cannabisfreedom.fyi/history/trucial-states-dangerous-drugs-regulation-1955/). **Resolved (second pass):** British Trucial States Dangerous Drugs Regulation 1955 is first — [UN E/NL.1956/105 (primary PDF)](https://digitallibrary.un.org/record/1297820/files/e-nl-1956-105-e.pdf); entered as [`trucial-states-dangerous-drugs-regulation-1955`](https://cannabisfreedom.fyi/history/trucial-states-dangerous-drugs-regulation-1955/) (+ Abu Dhabi 1970, Dubai 1971 in DB). |
| `fo`/`gl` Faroe / Greenland | 1955 estimates (§3B) | See §3B rows |
| [je](https://cannabisfreedom.fyi/country/je/) Jersey | 1955 | States of Jersey drug legislation; UK extension date DB source: [DB source](https://cannabisfreedom.fyi/history/jersey-dangerous-drugs-law-1954/). **Resolved (third pass):** in DB as [`jersey-dangerous-drugs-law-1954`](https://cannabisfreedom.fyi/history/jersey-dangerous-drugs-law-1954/) (adopted 28 Jan 1954, in force 1 Jan 1955; Loi 1923 opium/cocaine predecessor); cultivation offence 1965 — [Jersey Law 17/1965 (official PDF)](https://www.jerseylaw.je/laws/enacted/PDFs/L-17-1965.pdf). |
| [vn](https://cannabisfreedom.fyi/country/vn/) Vietnam | 1954 | French Indochina arrêtés; North/South codes 1950s–60s DB source: [DB source](https://cannabisfreedom.fyi/history/vietnam-ban-1968/). **NEW candidate (third pass):** Ordinances No. 1+2 of 1 Jul 1949 (Indochina narcotics schedules; Decree 49-1011 of 26 Jul 1949 adds Indian-hemp tincture/extract/resin) — [UN E/NL.1954/19 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297971/files/e-nl-1954-19-e.pdf?withWatermark=0&withMetadata=0&version=1&registerDownload=1) · [UN E/NL.1956/130 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297970/files/e-nl-1956-130-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). DB earliest is the 1954 Indian-hemp order. Run-3 lead ★★★: Decree No. 008-TT/SLU (cannabis Schedule B; use 1–5 years) — [UNODC SHERLOC Decree 008 (primary)](https://sherloc.unodc.org/cld/zh/legislation/vnm/decret_no._008-ttslu/chapitre_i/articles_3-6_9/dec_008.html); pin the year (likely 1993) and dedupe vs [`vietnam-1991-drug-penalties`](https://cannabisfreedom.fyi/history/vietnam-1991-drug-penalties/) at promotion. Date correction ★★★: Décret 008-TT/SLU is a Republic of Vietnam (pre-1975) decree — promulgation date NOT confirmed (Công Báo archives action, §7); cannabis Schedule B, use 1–5 years (SHERLOC link above). Date SOLVED (subagent ★S4): Décret-loi No. 008-TT/SLU signed Saigon 12 Aug 1972 (Nguyen Van Thieu); art. 3 Tableau B “le cannabis ou chanvre indien”, art. 4 use 1–5 years; abrogates Ordonnance 60/1955 — [SHERLOC EN text (primary)](https://sherloc.unodc.org/cld/en/legislation/vnm/decret_no._008-ttslu/chapitre_i/articles_3-6_9/dec_008.html) · [SHERLOC transmission PDF E/NL.1976/44](https://sherloc.unodc.org/cld/uploads/res/document/vnm/dec-0008_html/viet-1976-44.pdf). NEW candidate `vietnam-decret-loi-008-1972` (distinct from 1954 order / 1968 ban / 1991 penalties). |
| [kh](https://cannabisfreedom.fyi/country/kh/) Cambodia | 1951 | French protectorate arrêtés; 1950s national codes DB source: [DB source: "United Nations Treaty Collection — International Opium Convention, Ge](https://treaties.un.org/Pages/ViewDetails.aspx?src=TREATY&mtdsg_no=VI-5&chapter=6&clang=_en). **NEW candidate (third pass):** same Indochina 1949 framework (Decree 49-1011 schedule; shared VN/LA/KH instrument) — [UN E/NL.1954/19 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297971/files/e-nl-1954-19-e.pdf?withWatermark=0&withMetadata=0&version=1&registerDownload=1). DB earliest is only the 1951 convention entry; write cc-split entries per the TTPI precedent. Run-3 evidence ★★★: Indochina basic opium Order of 3 Sep 1948 — [UN E/CN.7/229/Add.1 (primary PDF)](https://digitallibrary.un.org/record/1640049/files/E_CN-7_229_Add-1-EN.pdf); Royal Decree of 30 May 1955 (poppy/chandoo; verify cannabis scope in text) — [UNODC SHERLOC Decree 30May1955 (primary PDF)](https://sherloc.unodc.org/cld/uploads/res/document/khm/decree-30-may-1955_html/cambodia-dec300555.pdf). Scope resolved ★★★ (run-3): Krâm 10/NS (30 May 1955) is opium-only — no cannabis mention in reproduced text: [UN E/NL.1956/52 (primary PDF)](https://digitallibrary.un.org/record/1296333/files/e-nl-1956-52-f.pdf). Cannabis enters KH via the 1949 Indochina schedule, not the 1955 Krâm. Citation correction (subagent ★S4): E/NL.1954/19 is a State of Vietnam order (103 YT/EV, 18 Dec 1953) — for Indochina-wide application cite [UN E/NL.1950/111-114 (primary PDF)](https://digitallibrary.un.org/record/1629404/files/E_NL-1950_111-114-EN.pdf). Decree 49-1011 promulgated by Order 234-3783 (22 Aug 1949); Schedule B = Indian-hemp tincture/extract + resin (herbal cannabis itself not listed). No KH-specific pré-1955 arrêté found. |

### 3D. Specific candidates verified in web passes

1. **`sweden-industrial-hemp-transport-2007`** · 2007-04-03 · `se` · `hemp`/`easing`.
   Högsta domstolen, NJA 2007 p. 219 (case B 414-07): approved industrial hemp (Finola, ~0.5%
   THC, ~1.6 kg dried) transported off-farm is not a narcotic. Source:
   [NJA 2007 p. 219 (lagen.nu)](https://lagen.nu/dom/nja/2007s219) (via QVapedia reference list,
   [QVapedia: Cannabis in Swedish history](https://qvape.se/qvapedia/en/historia/cannabis-i-sverige/) ). Confidence: **high**.
   No 2007 Swedish entry exists in DB today.
2. **`sweden-cbd-oil-thc-ruling-2019`** · 2019-06-18 · `se` · `tightening`/`medical`.
   Högsta domstolen, NJA 2019 p. 531 (case B 177-19): CBD oil containing THC is a narcotic
   preparation even when made from legal hemp. Source: [NJA 2019 p. 531 (lagen.nu)](https://lagen.nu/dom/nja/2019s531) .
   Confidence: **high**. Distinct from existing [`sweden-thorn-judgment-2018`](https://cannabisfreedom.fyi/history/sweden-thorn-judgment-2018/).
3. **Territory applications of [`france-fixed-fine-2026`](https://cannabisfreedom.fyi/history/france-fixed-fine-2026/)** — the France entry exists; what is
   missing is its application on `gf`/`mq`/`gp` pages (fold into §3A entries + profile links,
   not a new France entry). Lead source: LOI n°2026-798 du 18 août 2026 art. 25, Journal
   officiel 19 Aug 2026 — **verify on Légifrance**; web snippets put the simple-use fine at
   €500 (€400 early / €1,000 late) from Aug 2026. Confidence: **medium** until the JO text is read. Summaries citing JO/Légifrance: [AlphaDeep](https://www.alphadeep.fr/en/drug-fine-france-cannabis-cbd) · [CannaCarib (Caribbean)](https://www.cannacarib.net/news/french-caribbean-cannabis-fine-500-euros-in-force/).

### 3E. Checked and rejected (prevents duplicate research)

- **“Swedish Supreme Court ruling, 1966” — rejected.** No 1966 classification ruling was found.
  1966 in the record is a police-district survey (508 misusers; 28 cannabis cases) cited in the
  bill for the 1968 Narcotic Drugs Criminal Act. QVapedia’s sourced timeline
  ([QVapedia: Cannabis in Swedish history](https://qvape.se/qvapedia/en/historia/cannabis-i-sverige/)) lists 1965 prescription trial,
  1968:64, 1988 use crime, 1993 prison for use — all already in DB. The genuine Sweden gaps are
  the 2007/2019 rulings in §3D.
- **“UK Misuse of Drugs Act 1971 missing” — rejected.** [`uk-misuse-of-drugs-act-1973`](https://cannabisfreedom.fyi/history/uk-misuse-of-drugs-act-1973/) is dated
  1973-07-01 (in-force) and its description covers the Act, classes and the Wootton halving of
  the possession maximum. Royal-assent dating would split one event in two; leave as is.
- **“Pre-1988 Bhutanese drug statute” — rejected as a search target.** Sources agree cannabis
  was not treated as a drug in Bhutan before the 1970s (fodder/textile plant). DB already carries
  the full chain: [`bhutan-1988-narcotics-notification`](https://cannabisfreedom.fyi/history/bhutan-1988-narcotics-notification/) → [`bhutan-first-arrest-1989`](https://cannabisfreedom.fyi/history/bhutan-first-arrest-1989/) (1989-06-29,
  Gelephu, checked; background: [Wikipedia: Cannabis in Bhutan](https://en.wikipedia.org/wiki/Cannabis_in_Bhutan) ) → [`bhutan-penal-code-drug-offences-2004`](https://cannabisfreedom.fyi/history/bhutan-penal-code-drug-offences-2004/) → 2005 Act. An early draft of this
  research proposed the 1989 arrest as a new candidate; verification against HEAD showed it
  already exists — a duplicate caught before promotion, recorded here so it is not proposed again.
- **Famous-landmark sweeps — rejected.** §2 lists ~35 landmarks a generic timeline suggests;
  all are present. Future gap-finding should start from §3B/§3C/§4, not from canonical lists.

## 4. Missing links

### 4.1 Broken links: none found

Scanning profiles, articles and culture entries with the exact regex from
[`scripts/history-links.test.cjs`](../../scripts/history-links.test.cjs) (negative lookbehind included) finds **zero** broken internal
`/history/<id>/` targets, consistent with the green test suite (216/216 on 2026-12-23). One
apparent hit was inspected and cleared: [`articles/portugal-cannabis-pharmacopoeia-approved-1876.md`](../../articles/portugal-cannabis-pharmacopoeia-approved-1876.md)
cites an external publisher URL (`imprensanacional.pt/history/farmacopeia-portuguesa-1876/`),
which merely contains the substring `/history/`. That article nonetheless belongs in §4.2: it
has inbound-worthy neighbours but no internal history link of its own. Lesson for future audits:
reuse the test regex verbatim — a loose substring scan manufactures broken links.

### 4.2 Articles that link nowhere (374)

374 of 1,403 articles contain no internal `/history/<id>/` link at all (148 countries; full
grouped list in Appendix A, strict test-regex count — includes
[`portugal-cannabis-pharmacopoeia-approved-1876`](https://cannabisfreedom.fyi/history/portugal-cannabis-pharmacopoeia-approved-1876/), whose only `/history/` substring sits in an
external publisher URL, §4.1). Two clusters dominate: (a) very recent 2026 news articles written before
neighbouring entries existed, and (b) pre-1900 culture/medical articles whose natural targets
are same-country regulation entries. Fix pattern per article: add predecessor + successor links
(same country, adjacent in time) and, where the article discusses a treaty, the convention entry.
Highest-value examples: [`france-use-criminalised-1970`](https://cannabisfreedom.fyi/history/france-use-criminalised-1970/) (the foundational French article links
to no other entry), [`spain-social-clubs-2001`](https://cannabisfreedom.fyi/history/spain-social-clubs-2001/) (head of the clubs chain in §2), [`belgium-law-2003`](https://cannabisfreedom.fyi/history/belgium-law-2003/),
[`malta-depenalisation-2015`](https://cannabisfreedom.fyi/history/malta-depenalisation-2015/), [`mexico-supreme-court-2021`](https://cannabisfreedom.fyi/history/mexico-supreme-court-2021/), [`brazil-supreme-court-2024`](https://cannabisfreedom.fyi/history/brazil-supreme-court-2024/),
[`sweden-indian-hemp-sales-control-1876`](https://cannabisfreedom.fyi/history/sweden-indian-hemp-sales-control-1876/) (earliest Swedish entry).

### 4.3 Entries nothing links to (2,143)

2,143 of 4,215 entries have zero inbound `/history/` links from profiles, articles or culture
entries. By era: 2025–26: 336 (mostly newsworthy-but-fresh — expected, decays as profiles are
updated), 2013–24: 442, 2001–12: 235, pre-2001: 1,130. Of the pre-2001 set, 461 are
`international`-category (444 convention/protocol ids — per-country Single Convention /
Psychotropics / 1988 accessions): these are reachable via `/history/kind/` pages, so “zero
inbound” overstates their isolation, but they still deserve links from profile treaty sentences
and from the parent convention entry ([`un-single-convention-1961`](https://cannabisfreedom.fyi/history/un-single-convention-1961/) etc.). The remaining ~669
pre-2001 orphans (ban 125, tightening 127, other 214, enforcement 67, culture 54, debate 31,
easing 21, medical 12, hemp 11, death 7) are the real linking backlog: add each to its country
profile’s history/context text or to the nearest same-country article. Examples:
[`kenya-colonial-sentencing-divide-1956`](https://cannabisfreedom.fyi/history/kenya-colonial-sentencing-divide-1956/), [`italy-cannabis-referendum-inadmissible-1981`](https://cannabisfreedom.fyi/history/italy-cannabis-referendum-inadmissible-1981/),
[`guernsey-cannabis-licensing-law-1931`](https://cannabisfreedom.fyi/history/guernsey-cannabis-licensing-law-1931/), [`suriname-thc-designation-1972`](https://cannabisfreedom.fyi/history/suriname-thc-designation-1972/).

### 4.4 Single-source entries (2,674)

63% of entries rest on one source. That is weakest where it matters most: `other` (502),
`international` (493) and `tightening` (350) dominate, while `legalisation` is nearly clean
(13 single-source). Priority order for a second-read pass: scored `ban`/`tightening` entries
that move a timeline, then `medical`, then `international` accessions (INCB/UNODC depositary
lists can bulk-verify many at once). [`docs/DATA-MAINTENANCE.md`](../DATA-MAINTENANCE.md) rule applies throughout: a
source counts only after it has actually been read.

### 4.5 Profile text without history entries

`eh`, `gf`, `mq` profiles narrate laws that have no entries (§3A) — readers cannot click through
from claim to event. `gp` has the same disconnect for L3421-1. Promoting §3A closes all four.

## 5. Promotion checklist (for whoever adds these later)

1. Write the [`changes.yaml`](../../changes.yaml) entry first (id, date, category, country, tags, title, description
   with `[@n]` citations, `sources`, `checked` only after reading the source). New articles or
   `/history/<id>/` links before the entry exists will fail [`scripts/history-links.test.cjs`](../../scripts/history-links.test.cjs)
   for everyone ([`docs/DATA-MAINTENANCE.md`](../DATA-MAINTENANCE.md), “Enforcement events go to the tracker” for the
   changes/tracker boundary; pre-2000 enforcement and precedents stay in [`changes.yaml`](../../changes.yaml)).
2. Decide scored vs `unscored` with a reason; scored steps must keep the `before`-score chain
   continuous to today’s profile scores ([`scripts/history-scope.test.cjs`](../../scripts/history-scope.test.cjs)).
3. Add the article (`articles/<id>.md`) only with outbound links (§4.2 pattern).
4. Add inbound links from the country profile and neighbouring articles (§4.3).
5. `npm test`, then `node scripts/build-pages.mjs country/<id> history/<id>` and inspect
   `.cache/page-review/` ([`docs/BUILDS.md`](../BUILDS.md)). Never edit files carrying someone else’s
   uncommitted changes.

## 6. Second-pass deep dig (2026-12-23, continuation)

Own web passes on the clusters left open after Appendix B, each verdict re-checked against the
current `changes.yaml`. A second TinyFish run (`01a2a4f1-09fd-7451-9541-51c7d98152ff`, COMPLETED
2026-12-23T22:17:13Z) targeted the same clusters: its 74 evidence items and final report are
folded into §3/§6 below as ★★ rows, verified the same way against `changes.yaml`.

| Cluster | Finding (verdict + source link) |
|---|---|
| Pacific TTPI (`fm`/`pw`/`mp`/`mh`) | PRESENT for the 1974 layer: Trust Territory Controlled Substances Act, Congress of Micronesia special session 23 Jul–9 Aug 1974 (COM PL 5-110), marijuana/THC Schedule I, in TT Code 1980 — [PacLII: Trust Territory v Bermudes [1974] TTLawRp 48 (primary court text)](https://paclii.org/other/TTLawRp/1974/48.html); entries already in DB for `fm`/`pw`/`mp` (1974) and `mh` (1980). §3B estimates for these three now concern only pre-1974 instruments. Guam expressly excluded. |
| Grenada (`gd`) | NEW candidate: Dangerous Drugs Ordinance Ch. 87 of 1 Mar 1937 — [UN E/NL.1973/33-35 (primary reproduction)](https://digitallibrary.un.org/record/1296760/files/e-nl-1973-33-35-e.pdf) (verify Grenada attribution in PDF); [UWI Antoine speech (secondary)](https://sta.uwi.edu/uwitoday/pdfs/antoine_ganja_speech.pdf). §3B `gd` row updated. |
| Ethiopia (`et`) | PRESENT/retire estimate: 1942 sales controls + Penal Code Proclamation 158/1957 art. 510 (in force May 1958) already entered — [UNECA study (secondary)](https://repository.uneca.org/entities/publication/3a455c4d-1ad8-5091-bf3b-5d3bd7f6de1f). §3B `et` row updated. |
| San Marino (`sm`) | RESOLVED: Act 7/1956 → Law 32/1988 → Law 139/1997 repealing both, all in DB — [UN E/NL.1957/57](https://digitallibrary.un.org/record/1297546/files/e-nl-1957-57-e.pdf), [UN E/NL.1988/42](https://digitallibrary.un.org/record/87229/files/e-nl-1988-42-e.pdf), [Consiglio Grande e Generale (official)](https://www.consigliograndeegenerale.sm/on-line/documento17134280.html). §3C `sm` row updated. |
| Oman (`om`) | SETTLED: Penal Code Decree 7/1974 (from 1 Apr 1974) first; dedicated RD 17/1999 — [Lexis MENA](https://www.lexismiddleeast.com/law/Oman/SultaniDecree_17_1999/en). §3C `om` row updated. |
| Morocco dahir (`eh`/`ma`) | RESOLVED: 1-73-282 of 21 May 1974 correct — [EUDA Morocco overview](https://www.euda.europa.eu/publications/country-overviews/morocco/2016/html_en); DB entry [morocco-narcotics-law-1974](https://cannabisfreedom.fyi/history/morocco-narcotics-law-1974/). §3A `eh` row updated. |
| Andorra (`ad`) | NOT FOUND: no Llei 1/2000 in BOPA-portal search; 2005 Criminal Code governs (in DB) — [BOPA/MCA portal](https://bopa.mca.ad/en/llei/12-2021/art-82). Appendix B ★ row downgraded to rejected. |
| Albania (`al`) | PRESENT (adoption 21 Jul 2023, in DB) + LEAD (2024 promulgation numbering 61/2023 vs 56/2024) — [NACC (official)](https://www.nacc.gov.al/en/licensing/), [Lexology](http://www.lexology.com/library/detail.aspx?g=f9f0bcbe-1d8c-49f6-a806-d889edd3d68d). Appendix B row rewritten. |
| Macao Law 10/2016 (`mo`) | PRESENT under in-force dating (27 Jan 2017) — [macau-personal-use-penalties-2016](https://cannabisfreedom.fyi/history/macau-personal-use-penalties-2016/). Appendix B ★ row upgraded. |

| Haiti (`ht`) | PRESENT/retire estimate: 18 Dec 1975 decree first dated instrument — [NARA cable (archive)](https://ia800801.us.archive.org/33/items/StateDeptcable1978-197465/State%20Dept%20cable%201978-197465.pdf); no 1915–34 occupation instrument found. §3B `ht` row updated. |
| Bolivia (`bo`) | PRESENT/retire estimate: 1939 decree + Law 171 (10 Jan 1962) — [UN E/NL.1962/11 (primary)](https://digitallibrary.un.org/nanna/record/1296276/files/e-nl-1962-11-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). **Dedupe flag:** [`bolivia-narcotics-act-1962`](https://cannabisfreedom.fyi/history/bolivia-narcotics-act-1962/) + [`bolivia-narcotics-law-1962`](https://cannabisfreedom.fyi/history/bolivia-narcotics-law-1962/) may be one law split in two. |
| Ecuador (`ec`) | PRESENT/retire estimate: 1970 control law (art. 7 hemp ban) first — [TNI Systems Overload (secondary)](https://www.tni.org/files/publication-downloads/tni-systems_overload-ecuador-def.pdf). **Dedupe flag:** [`ecuador-drug-law-1970`](https://cannabisfreedom.fyi/history/ecuador-drug-law-1970/) + [`ecuador-narcotics-law-1970`](https://cannabisfreedom.fyi/history/ecuador-narcotics-law-1970/). |
| Faroe Islands (`fo`) | PRESENT/retire estimate: Act 168/1955 §1 + 1956 order — [UN E/NL.1956/129 (primary)](https://digitallibrary.un.org/record/1296489/files/e-nl-1956-129-e.pdf). |
| UAE (`ae`) | RESOLVED: Trucial States Dangerous Drugs Regulation 1955 first — [UN E/NL.1956/105 (primary)](https://digitallibrary.un.org/record/1297820/files/e-nl-1956-105-e.pdf); 1970/1971 local laws in DB. |
| Cook Islands (`ck`) | NEW candidate: Narcotics and Misuse of Drugs Act 2004 — [PacLII Crown v Valu [2013] CKHC 51 (primary)](https://rms.paclii.org/ck/cases/CKHC/2013/51.html); Amendment Act 2023 in force 2 Jul 2024 — [Ministry of Health release (official)](https://www.health.gov.ck/wp-content/uploads/2024/07/Minister-MEDIA-RELEASE-MEDICINAL-CANNABIS.pdf). §3A `ck` row upgraded from lead. |

| New Caledonia (`nc`) | LEAD unchanged: no NC-specific dated instrument found; French CSP (NC version) + Penal Code applicability — [summary (secondary)](https://the-reefer.com/world-new-caledonia.html), [JO NC narcotics list via IsLegal](https://www.islegal.info/c/ncl). Extension date still to find. |
| Turks & Caicos (`tc`) | Minor candidates: 1980 + 2016 amendments to the 1976 Ordinance absent — [1980 Amendment (UN primary PDF)](https://digitallibrary.un.org/nanna/record/86286/files/e-nl-1981-34-35-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1). No medicinal programme (Sep 2026). |
| Venezuela (`ve`) | 1964 Penal Code amendment PRESENT — [UN E/NL.1965/50 (primary)](https://digitallibrary.un.org/record/1297967/files/e-nl-1965-50-e.pdf); **LEAD:** 1934 drug statute (repealed 1984, named in DB 1984 entry) — Gaceta text still to find. |

| Haiti 1923 + 1955 (`ht`) ★★ | NEW ×2: Loi 16 Jul 1923 (toxiques) — [pharmacy-bill preamble (primary)](https://docs.haitidocs.org/prh-projet-loi-medicaments.pdf); Act 4 Aug 1955 — [UNODC SHERLOC (primary)](https://sherloc.unodc.org/cld/uploads/res/document/act-of-4-august-1955_html/ACT-drugs-haiti.pdf). Supersedes the earlier no-instrument finding. Full 1923 text still to retrieve (Archives Nationales d'Haïti / Bulletin des lois 1923). |
| Honduras 1970 (`hn`) ★★ | NEW: Reglamento, Gaceta 20.156, 21 Aug 1970 — [UN E/NL.1971/23 (primary)](https://digitallibrary.un.org/record/1296771/files/e-nl-1971-23-s.pdf). |
| Bolivia 1973 (`bo`) ★★ | NEW: DL 11.245, 20 Dec 1973 — [UN E/NL.1975/10-11 (primary)](https://digitallibrary.un.org/record/1296282/files/e-nl-1975-10-11-s.pdf); Ley 171/1962 text — [LexiVox](https://www.lexivox.org/norms/BO-L-171.xhtml). |
| Aden 1960 (`ye`) ★★ | NEW: Ordinance 13/1960 — [UN E/NL.1961/26 (primary)](https://digitallibrary.un.org/record/1296146/files/e-nl-1961-26-e.pdf) · [UNODC SHERLOC (primary)](https://unodc.org/cld/uploads/res/document/yem/dangerous-drugs-ordinance-1960_html/Dangerous_Drugs_Ordinance_13-60.pdf). 1942 confirmed first Aden law; no pre-1942 instrument. |
| Paraguay Ley 357/72 (`py`) ★★ | NEW: Ley 357/72 trafficking law — [Ley 1340/88 (DINAVISA official)](https://dinavisa.gov.py/wp-content/uploads/2024/12/LEY-N%C2%B0-1340-1988.pdf). |
| Greenland 1955 (`gl`) ★★ | NEW: Danish Lov 169/1955 applies directly — [Retsinformation LBK 1334 (primary)](https://retsinformation.dk/eli/lta/2019/1334) · [Jurabibliotek §4](https://jurabibliotek.dk/lov-om-euforiserende-stoffer/paragraf/4). Contrast Faroe: royal decree still not found (search Retsinformation/Lovtidende). |
| Cameroon 1955 (`cm`) ★★ | PRESENT (row was missing from §3B — restored): Arrêté 2772 (19 Apr 1955) — [UN E/NL.1956/147 (primary)](https://digitallibrary.un.org/record/1296336/files/e-nl-1956-147-f.pdf); Law 97/019 (1997) in DB. |
| Grenada 1936 (`gd`) ★★ | REFINED: Ordinance No. 30/1936 (not only Ch. 87/1937) — [UN E/NL.1956/95-96 (primary)](https://digitallibrary.un.org/record/1296759/files/e-nl-1956-95-96-e.pdf). |
| Togo 1928/1949 (`tg`) ★★ | NEW ×2: poisonous-substances decree (promulgated TG 13 Nov 1928) + Arrêté 882-49-APA (31 Oct 1949, opioids) — [UN E/NL.1951/36 (primary)](https://digitallibrary.un.org/record/1296713/files/e-nl-1951-36-f.pdf). |
| Liberia 1976 (`lr`) ★★ | PRESENT/retire estimate: Public Health Law Title 33 (1976) in DB. |
| Morocco 1922/1954 (`ma`) ★★ | PRESENT: 1922 Tableau B import ban + both 1954 zone dahirs in DB; 1800 monopoly estimate still unsourced — source it or retire to 1922. Dahir 1-73-282 confirmed (BO 3214, 5 Jun 1974) — [UNODC SHERLOC (primary)](https://sherloc.unodc.org/cld/fr/legislation/mar/dahir_portant_loi_no._73-282_relatif_a_la_repression_de_la_toxicomanie/articles_1-8/dahir_73282.html). Preceding dahirs: 2 Dec 1922 (Tableau B), 24 Apr 1954 (kif plant). |
| El Salvador / Burundi / Gambia / Libya (`sv`/`bi`/`gm`/`ly`) ★★ | NEGATIVE (run-2): no primary instrument recovered — estimates stand; next search = UN E/NL pre-1970 series per country. |
| Ecuador pre-1970 (`ec`) ★★ | LEAD: UN submission E/NL.1965/4-6 proves pre-1970 legislation existed; text not recovered — [UN record 1296517](https://digitallibrary.un.org/record/1296517). Retrieve PDF to name the instrument. |
| Albania 56/2024 (`al`) ★★ | REJECTED pending primary: run-2 final report finds Law 61/2023 confirmed ([parlament.al PDF](https://web-api.parlament.al/Files/202308302033371406ligj%20nr.%2061,%20dt.%2020.7.2023.pdf)) and 56/2024 unverifiable. Appendix B row rewritten. |
| Macao primaries (`mo`) ★★ | Boletim Oficial texts now linked: [Lei 10/2016](https://bo.dsaj.gov.mo/bo/i/2016/52/lei10.asp) · [Lei 17/2009](https://bo.dsaj.gov.mo/bo/i/2009/32/lei17.asp). |

## 7. Third-pass dig (2026-12-23, continuation 2)

Local retirement audit (earliest dated entry per estimate country, script-verified) + targeted
web passes, each verdict re-checked against the current `changes.yaml`. A third TinyFish run
(`01a2a4fc-ae55-7152-8013-ce145f3c2d60`, COMPLETED 2026-12-23T22:27:33Z) plus three ember
subagent deep-dives (LatAm / Africa / document retrievals) targeted the residue below; their
findings are folded into §3 rows as ★S/★★★ notes, each re-verified against `changes.yaml`.

### Retirements — dated entry already in DB (replace estimate, no new research needed)

`bh` 1954/55 chain · `cm` 1926 (earliest, not 1955) · `dj` 1932 · `fm` 1930 · `gg` 1931 ·
`gm` 1935 (**corrects run-2 “none found”**) · `im` 1930 · `la` 1949 Indochina schedule ·
`ly` 1956 (**corrects run-2 “none found”**) · `nr` 1952 · `so` 1964 · `xs` 1964/1970 ·
`cu` dedupe (dated 1919 entry coexists with estimate) · `zw` 1952/1956 Acts. Each §3B row
now carries the retirement note with live entry links.

### New candidates (third pass)

- **Vietnam + Cambodia 1949:** Indochina Ordinances 1+2 (1 Jul 1949) + Decree 49-1011 schedule — [UN E/NL.1954/19 (primary)](https://digitallibrary.un.org/nanna/record/1297971/files/e-nl-1954-19-e.pdf?withWatermark=0&withMetadata=0&version=1&registerDownload=1); Laos already has the 1949 schedule entry, so write cc-split VN/KH entries.
- **Jersey resolved:** 1954 Law in force 1 Jan 1955 in DB — [Jersey Law 17/1965 (official)](https://www.jerseylaw.je/laws/enacted/PDFs/L-17-1965.pdf) for the 1965 cultivation offence.
- **Zimbabwe 1914: NOT found** — 1952/1956 chain stands ([UN E/NL.1954/41-42](https://digitallibrary.un.org/nanna/record/1297631/files/e-nl-1954-41-42-e.pdf?withWatermark=0&withMetadata=0&version=1&registerDownload=1)); do not chase the Mozambique 1914 order under `zw`.

### Still open after the third pass

`ad` (customary pre-2005; estimate stands) · `bi` · `bm` (1961 first dated; colonial ordinance sought) ·
`cv` · `er` (1991 first dated) · `gi` pre-1951 coverage · `gw` (1976 first dated) · `kp` range ·
`ky` (1973 first dated) · `mn` (1986 first dated) · `sv` (negative) · `tl` (1997 first dated;
Portuguese era sought) · FO royal-decree date · HT 1923 full text · EC E/NL.1965/4-6 PDF (UN record
fetch returned empty — retrieve via another route) · VE 1934 Gaceta text · WS mandate ordinances ·
BN pre-1978 · IS 1923 opium-law cannabis coverage · GU federal-1970 pattern decision.

### Third-pass web results — Bermuda / Samoa / Iceland

- **Samoa (`ws`) NEW:** Dangerous Drugs Regulations 1955 (NZ 1955/38) under NZ Act 1927 — [UN E/NL.1969/11-12 (primary)](https://digitallibrary.un.org/record/1297979/files/e-nl-1969-11-12-e.pdf) (repeal clause in the 1967 Act).
- **Iceland (`is`) RESOLVED NEGATIVE:** 1923 opium laws did not cover cannabis (legal until 1969 regulation, in DB).
- **Bermuda (`bm`) CORRECTED (run-3 ★★★):** Dangerous Drugs Act 1936 located — [UN E/NL.1967/08-09 (primary)](https://digitallibrary.un.org/record/1296275/files/e-nl-1967-08-09-e.pdf); supersedes the negative above.

### Third-pass web results — Brunei / Gibraltar / Cayman (leads, territory attribution pending)

- **Brunei (`bn`) SOLVED (run-3 ★★★):** Dangerous Drugs Enactment 14/1956 is Brunei’s own law (Indian-hemp part) — [UN E/NL.1957/132](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf). NEW candidate. North Borneo 1949 opium ordinance is separate (opium only).
- **Gibraltar (`gi`) LEAD:** pre-1951 Cap. 30 (Rev. 1935) framework plausible — [UN E/NL.1951/37](https://digitallibrary.un.org/record/1296724/files/e-nl-1951-37-e.pdf), [UN E/NL.1956/93](https://digitallibrary.un.org/nanna/record/1296145/files/e-nl-1956-93-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1); confirm Gibraltar attribution in PDFs.
- **Cayman (`ky`) LEAD:** Jamaica Ganja Law 1913 applied via dependency — [vLex history (secondary)](https://vlex.co.uk/vid/joint-liability-brief-history-1087452405).

### Third-pass run-3 evidence (★★★, distilled while synthesis ran)

- **Bermuda 1936 NEW** — [UN E/NL.1967/08-09](https://digitallibrary.un.org/record/1296275/files/e-nl-1967-08-09-e.pdf).
- **Samoa chain 1930→1947→1955 NEW** — [UN E/NL.1948/19](https://digitallibrary.un.org/record/1297545/files/e-nl-1948-19-e.pdf), [UN E/NL.1956/81](https://digitallibrary.un.org/record/1297977/files/e-nl-1956-81-e.pdf).
- **Cambodia 1948/1955 ★★★** — [UN E/CN.7/229/Add.1](https://digitallibrary.un.org/record/1640049/files/E_CN-7_229_Add-1-EN.pdf), [SHERLOC decree](https://sherloc.unodc.org/cld/uploads/res/document/khm/decree-30-may-1955_html/cambodia-dec300555.pdf) (cannabis scope to verify).
- **Gibraltar 1951 primary confirmed ★★★** — [UN E/NL.1952/2-3](https://digitallibrary.un.org/record/1629178/files/E_NL-1952_2-3-EN.pdf).
- **Negatives corroborated ★★★:** CND 21st session (1966) lists Burundi/Gambia/Libya/Somalia/Western Samoa absent from treaty-status survey and El Salvador non-reporting — [UN E/4294 & E/CN.7/501](https://digitallibrary.un.org/record/828515/files/E_4294%26E_CN-7_501-EN.pdf). Estimates for `bi`/`gm`/`ly`/`sv` stand with this citation.
- **Zimbabwe Act text ★★★:** [ZimLII Act 28/1955](https://zimlii.org/akn/zw/act/1955/28/eng@2016-12-31).

### Third-pass run-3 evidence II (★★★)

- **Brunei 1956 NEW (territory confirmed)** — [UN E/NL.1957/132](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf).
- **Ecuador 1957→1959→1960 codification NEW** — [UN E/NL.1965/04-06](https://digitallibrary.un.org/record/1296517/files/e-nl-1965-04-06-e.pdf).
- **Haiti 1923 full-text access ★★★** — [Bulletin des lois et actes 1923](https://haitidocs.org/doc/hti-bulletin-lois-actes-1923/text).
- **Vietnam Decree 008-TT/SLU LEAD** — [SHERLOC (primary)](https://sherloc.unodc.org/cld/zh/legislation/vnm/decret_no._008-ttslu/chapitre_i/articles_3-6_9/dec_008.html); date to pin.
- **Confirmed PRESENT (no action):** Mozambique Portaria 2054 (19 Sep 1914) · Iraq Narcotic Drugs Law 68/1965 · Rhodesia Act 28/1955 text ([UN E/NL.1956/44-47](https://digitallibrary.un.org/record/1296615/files/e-nl-1956-44-47-e.pdf)).

- **Cambodia scope resolved ★★★:** Krâm 10/NS (30 May 1955) opium-only, no cannabis — [UN E/NL.1956/52](https://digitallibrary.un.org/record/1296333/files/e-nl-1956-52-f.pdf).
- **Gambia corroboration ★★★:** [Cocaine Route Programme](https://cocaineroute.eu/countries/gambia) (1935 Ordinance am. 1960).

### Subagent + run-3 final findings (★S / ★★★, all DB-verified absent unless noted)

- **Venezuela 1934 NEW** (Gaceta 18.413, 9 Aug 1934; cannabis scope medium) · **El Salvador 1930 regs / Feb 1939 ban LEADS** (§3B `sv`).
- **Burundi 1903 provisional** (mandate applicability to pin) · **Eritrea 1959 extension NEW** · **Cabo Verde 1958 NEW (high)** · **Guinea-Bissau 1948 NEW (high)** (§3B rows).
- **Timor-Leste: Portuguese NOT-FOUND + Indonesia Law 9/1976 NEW** · **New Caledonia Ord. 96-267 (1996) NEW** · **Haiti 1923 full text retrieved (high)** · **Faroe Anordning 347/1956 pinned (DB entry = this instrument)** · **Gibraltar renumbering solved** · **Andorra 1990 Code art. 297 NEW; Llei 1/2000 definitively not found** · **Guam CSA-1970 automatic applicability (editorial call)** (§3 rows).
- **Run-3 final delta ★★★:** Guernsey predecessors 1924/1927 (secondary) · Isle of Man predecessors 1923/1926/1928 (secondary) · Namibia MDPA 1928 framework operative in SWA by 1952 (proclamation date open) · Brunei Ch. 97 predecessor (likely 1936, CO 531 action) · Vietnam Decree 008-TT/SLU is pre-1975 RVN (date open, Công Báo action) · Burundi 1903 corroborated by 1981 repeal list. Archive actions: ZW 1914 (Harare/CO 417) · VN decree date (Công Báo/Texas Tech) · BN 1936 (CO 531) · GM 1935 text (CO 87) · ER Italian layer (Rome, Ministero delle Colonie) · KH pre-1955 (ANOM GGI-H) · NA proclamation (Pretoria Gazette).

## 8. Fourth-pass dig (2026-12-23, continuation 3)

Three ember subagents (Asia archives / Southern Africa / ER-SV-GI-RW texts) + own CRL/ZW/VN
passes, each verdict DB-probed before inclusion. Findings folded into §3 rows above as
★S4–S6 notes.

- **Vietnam Décret-loi 008-TT/SLU dated 12 Aug 1972** (Saigon) — [SHERLOC EN (primary)](https://sherloc.unodc.org/cld/en/legislation/vnm/decret_no._008-ttslu/chapitre_i/articles_3-6_9/dec_008.html). NEW.
- **Cambodia:** no KH-specific pré-1955 arrêté; use Indochina Decree 49-1011 via Order 234-3783 (22 Aug 1949) — [UN E/NL.1950/111-114 (primary)](https://digitallibrary.un.org/record/1629404/files/E_NL-1950_111-114-EN.pdf) (E/NL.1954/19 citation corrected: State of Vietnam order).
- **Brunei predecessor solved:** Deleterious Drugs Enactment 1936 (No. 6/1936) via 1956 s. 52 repeal; CRL Chapter 97 hypothesis rejected (No. 21/1934 “Protectorate” ordinance, other territory).
- **Zimbabwe 1914 NOT-FOUND (final)**; NEW Proclamation No. 42/1923 (21 Sep 1923) — [LN O.C.291 (primary)](https://digitallibrary.un.org/nanna/record/1297014/files/unodc0019e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1).
- **Namibia extension solved:** Proclamation No. 3/1929 (OG 301, 4 Jan 1929) — [lac.org.na OG 301 (primary)](http://www.lac.org.na/laws/1929/og301.pdf). NEW.
- **Gambia 1935 = Cap. 31**; commencement + original cannabis text still archival (CO 87 action stands).
- **Eritrea Italian layer NOT-FOUND** (R.D. 1082/1929 mis-cited; LN treaty application only) — 1959 Extension remains the promotable ER entry.
- **El Salvador Feb 1939 corroborated** (US Bulletin Jul 1939 deposit list); Diario Oficial page search is the next step.
- **Gibraltar:** Cap. 30 framework confirmed (1947 preparations order); original No./year open (LN 1935 report + CO 93 actions).
- **Rwanda/Burundi 1903:** parallel-entry mechanism documented (T/L.735); transposing ordinance text still to find.

Still open after the fourth pass: `ad` estimate retirement wording (1990 code is first dated law — estimate can retire in favour of it) · `bi`/`rw` transposition texts · `cv`/`gw` are solved candidates (1958/1948) awaiting promotion · `er` Italian layer (Rome) · `gi` original ordinance · `gm` 1935 text/commencement · `kp` range · `ky` Jamaica-1913 applicability primary · `mn` (1986 first dated) · `sv` Feb 1939 primary text · `tl` Portuguese layer (Lisbon AHU) · VN 1949 cc-split entries (LA exists; VN/KH to write) · ZW 1923 whole-plant text.

## 9. Fifth-pass dig (2026-12-23, continuation 4)

Subagent deep-dives (islands primaries GG/IM/GI/KY; archives-online BI/RW/ER/TL/SV/MN) + own
GG/IM web passes. Findings folded into §3 rows as ★S8 notes; islands subagent delta appends
on arrival.

- **Burundi/Rwanda 1903:** no separate transposing instrument found online — parallel 1903 entries (dated 1903-01-22, mechanism T/L.735) are the promotable form; *Bulletin Officiel du Ruanda-Urundi* (AfricaMuseum, from 1924) is the print follow-up.
- **Eritrea Italian layer:** ASMAE *Archivio Eritrea* temporarily unavailable for digitisation; metropolitan texts have no colonial clause — online NOT-FOUND stands.
- **Timor-Leste Portuguese layer:** *Boletim Oficial de Timor* exists (Tribunais.tl) but unindexed online; AHU catalogue not located — in-person search next.
- **El Salvador Feb 1939:** *Diario Oficial* digital archive (1847–2002) located; February 1939 pages still to search.
- **Mongolia pre-1986:** NOT-FOUND in SHERLOC/FAOLEX/Refworld/LegalInfo translations; 1925–1986 range stands.
- **Guernsey correction:** 1924/1927 laws contain NO cannabis entry on primary read — 1924 candidate withdrawn, 1931 stands.
- **Isle of Man:** 1923 parent Acts + 1926 amending Order located; 14 Dec 1928 hemp regulations are the explicit candidate (Tynwald primaries pending).

### Fifth-pass islands subagent (★S7)

- **Guernsey:** 1924/1927 confirmed NOT cannabis instruments (primary read); 1921 ordinance + 1914 pharmacy rules remain as unexamined leads.
- **Isle of Man:** Coca Leaves and Indian Hemp Regulations 1928 (force 25 Sep 1928, GC1215) NEW primary — [Tynwald GC1215](https://tynwald.org.im/index.php/spfile?file=%2Flinks%2Ftls%2FGC%2F19201929%2F1928-GC-1215.PDF); 1926 regs (GC1158) morphine/cocaine scope; 1923 originals NOT-FOUND.
- **Gibraltar:** LN 1935 report located (C.30.M.22.1937.XI), text not retrievable; CO 93 action stands; CRL 1926/1934 “Protectorate” texts excluded.
- **Cayman:** Jamaica Law 45/1948 dependency application NEW primary — [UN E/NL.1973/56](https://digitallibrary.un.org/record/1297019/files/e-nl-1973-56-e.pdf); 1913/1924 application unproven in primary text.

## 10. Sixth-pass dig (2026-12-23, continuation 5) — link backlog made actionable

Computational pass over `changes.yaml` / `articles/` / `culture/` (working tree, 4,215 entries):

- **Appendix C** (after Appendix B) lists, for every one of the 374 articles with zero outbound
  internal history links, the nearest same-country predecessor/successor entries by date —
  generated mechanically so the §4.2 fix becomes a checklist, not a research task. Article's
  own entry and same-country chain order come from `changes.yaml` dates; insert links in the
  article body/intro, then re-run the §4.2 scan (strict test regex) to confirm zero.
- **Culture audit:** only 2 of 163 culture files have zero `/history/` links
  (`culture/traditions/hash-bash.md`, `culture/traditions/the-heddawa.md`) — culture linking
  is healthy; the §4 backlog is articles/profiles only.
- **Subunit encoding:** `changes.yaml` `country` values carry no hyphenated subunit codes
  (state/province entries use the country code + tags/ids) — no subunit-country gap list to add.
- **Retirements closed:** `ad` (1990 code candidate + 1999 convention), `pw` (1953 extension
  chain), `kp` (documented negative — 1948–2003 range stands by design; 2003 law first text
  listing cannabis).

## Appendix A. Articles with zero outbound internal `/history/` links (374)

Generated 2026-12-23 from the working tree. Grouped by the entry’s country; each id is an article file `articles/<id>.md` needing predecessor/successor links (§4.2).

- `ag`: [`antigua-pardons-plan-2025`](https://cannabisfreedom.fyi/history/antigua-pardons-plan-2025/), [`antigua-rastafari-sacramental-authorizations-2023`](https://cannabisfreedom.fyi/history/antigua-rastafari-sacramental-authorizations-2023/), [`leeward-islands-dangerous-drugs-act-1937-antigua`](https://cannabisfreedom.fyi/history/leeward-islands-dangerous-drugs-act-1937-antigua/)
- `al`: [`albania-lazarat-operation-2014`](https://cannabisfreedom.fyi/history/albania-lazarat-operation-2014/), [`albania-no-licences-issued-2026`](https://cannabisfreedom.fyi/history/albania-no-licences-issued-2026/), [`albania-penal-code-1928`](https://cannabisfreedom.fyi/history/albania-penal-code-1928/)
- `ao`: [`angola-liamba-debate-2018`](https://cannabisfreedom.fyi/history/angola-liamba-debate-2018/), [`angola-livingstone-observation-1857`](https://cannabisfreedom.fyi/history/angola-livingstone-observation-1857/)
- `at`: [`austria-grimault-cigarettes-import-ban-1882`](https://cannabisfreedom.fyi/history/austria-grimault-cigarettes-import-ban-1882/), [`austria-hemp-cigarette-monopoly-clarification-1905`](https://cannabisfreedom.fyi/history/austria-hemp-cigarette-monopoly-clarification-1905/), [`austria-narcotics-act-1998`](https://cannabisfreedom.fyi/history/austria-narcotics-act-1998/), [`austria-therapy-2016`](https://cannabisfreedom.fyi/history/austria-therapy-2016/), [`austria-trnkoczy-hemp-cigarettes-pharmacy-approval-1907`](https://cannabisfreedom.fyi/history/austria-trnkoczy-hemp-cigarettes-pharmacy-approval-1907/)
- `au`: [`australia-western-australia-cannabis-poison-schedule-1899`](https://cannabisfreedom.fyi/history/australia-western-australia-cannabis-poison-schedule-1899/)
- `aw`: [`aruba-cbd-supplement-exemption-withdrawn-2020`](https://cannabisfreedom.fyi/history/aruba-cbd-supplement-exemption-withdrawn-2020/)
- `az`: [`azerbaijan-small-cultivation-administrative-2001`](https://cannabisfreedom.fyi/history/azerbaijan-small-cultivation-administrative-2001/)
- `bb`: [`barbados-dangerous-drugs-act-1936`](https://cannabisfreedom.fyi/history/barbados-dangerous-drugs-act-1936/), [`barbados-first-dispensary-2025`](https://cannabisfreedom.fyi/history/barbados-first-dispensary-2025/), [`barbados-narcotic-drugs-act-1973`](https://cannabisfreedom.fyi/history/barbados-narcotic-drugs-act-1973/)
- `be`: [`belgium-law-2003`](https://cannabisfreedom.fyi/history/belgium-law-2003/)
- `bf`: [`burkina-faso-health-code-drug-penalties-1994`](https://cannabisfreedom.fyi/history/burkina-faso-health-code-drug-penalties-1994/), [`burkina-faso-mainline-sheet-2025`](https://cannabisfreedom.fyi/history/burkina-faso-mainline-sheet-2025/)
- `bg`: [`bulgaria-personal-dose-abolished-2004`](https://cannabisfreedom.fyi/history/bulgaria-personal-dose-abolished-2004/), [`bulgaria-resin-cultivation-ban-1925`](https://cannabisfreedom.fyi/history/bulgaria-resin-cultivation-ban-1925/)
- `bh`: [`bahrain-decree-law-4-1973`](https://cannabisfreedom.fyi/history/bahrain-decree-law-4-1973/)
- `bj`: [`benin-drug-law-1997`](https://cannabisfreedom.fyi/history/benin-drug-law-1997/)
- `bm`: [`bermuda-adult-use-licensing-plan-2020`](https://cannabisfreedom.fyi/history/bermuda-adult-use-licensing-plan-2020/), [`bermuda-medical-consultation-2019`](https://cannabisfreedom.fyi/history/bermuda-medical-consultation-2019/), [`bermuda-medical-hemp-reform-timetable-2026`](https://cannabisfreedom.fyi/history/bermuda-medical-hemp-reform-timetable-2026/), [`bermuda-warrantless-drug-search-powers-1966`](https://cannabisfreedom.fyi/history/bermuda-warrantless-drug-search-powers-1966/)
- `bn`: [`brunei-misuse-of-drugs-1978`](https://cannabisfreedom.fyi/history/brunei-misuse-of-drugs-1978/)
- `br`: [`brazil-pharmacy-products-2019`](https://cannabisfreedom.fyi/history/brazil-pharmacy-products-2019/), [`brazil-quebrando-o-tabu-2011`](https://cannabisfreedom.fyi/history/brazil-quebrando-o-tabu-2011/), [`brazil-supreme-court-2024`](https://cannabisfreedom.fyi/history/brazil-supreme-court-2024/)
- `bs`: [`bahamas-cannabis-act-2024`](https://cannabisfreedom.fyi/history/bahamas-cannabis-act-2024/), [`bahamas-indian-hemp-definition-1962`](https://cannabisfreedom.fyi/history/bahamas-indian-hemp-definition-1962/)
- `bw`: [`botswana-drug-driving-ban-planned-2026`](https://cannabisfreedom.fyi/history/botswana-drug-driving-ban-planned-2026/), [`botswana-industrial-cannabis-regulations-2026`](https://cannabisfreedom.fyi/history/botswana-industrial-cannabis-regulations-2026/)
- `bz`: [`belize-caye-caulker-referendum-2025`](https://cannabisfreedom.fyi/history/belize-caye-caulker-referendum-2025/), [`belize-decriminalisation-considered-2012`](https://cannabisfreedom.fyi/history/belize-decriminalisation-considered-2012/), [`belize-eradication-1985`](https://cannabisfreedom.fyi/history/belize-eradication-1985/), [`belize-legalisation-bill-shelved-2022`](https://cannabisfreedom.fyi/history/belize-legalisation-bill-shelved-2022/), [`british-honduras-dangerous-drugs-1928`](https://cannabisfreedom.fyi/history/british-honduras-dangerous-drugs-1928/)
- `ca`: [`canada-industrial-hemp-regulations-1998`](https://cannabisfreedom.fyi/history/canada-industrial-hemp-regulations-1998/)
- `cd`: [`dr-congo-medical-2021`](https://cannabisfreedom.fyi/history/dr-congo-medical-2021/), [`dr-congo-public-health-medical-exception-2018`](https://cannabisfreedom.fyi/history/dr-congo-public-health-medical-exception-2018/)
- `cg`: [`congo-french-equatorial-africa-1926`](https://cannabisfreedom.fyi/history/congo-french-equatorial-africa-1926/), [`congo-senate-drug-law-debate-2025`](https://cannabisfreedom.fyi/history/congo-senate-drug-law-debate-2025/), [`congo-three-city-drug-survey-2004`](https://cannabisfreedom.fyi/history/congo-three-city-drug-survey-2004/)
- `ch`: [`switzerland-medical-2022`](https://cannabisfreedom.fyi/history/switzerland-medical-2022/), [`switzerland-pilot-sales-2023`](https://cannabisfreedom.fyi/history/switzerland-pilot-sales-2023/)
- `ci`: [`cote-d-ivoire-1988-convention-1991`](https://cannabisfreedom.fyi/history/cote-d-ivoire-1988-convention-1991/), [`cote-d-ivoire-single-convention-1962`](https://cannabisfreedom.fyi/history/cote-d-ivoire-single-convention-1962/), [`cote-d-ivoire-single-convention-protocol-1973`](https://cannabisfreedom.fyi/history/cote-d-ivoire-single-convention-protocol-1973/), [`ivory-coast-drug-law-1988`](https://cannabisfreedom.fyi/history/ivory-coast-drug-law-1988/)
- `cl`: [`chile-narcotics-regulation-1936`](https://cannabisfreedom.fyi/history/chile-narcotics-regulation-1936/)
- `cn`: [`china-jirzankal-study-2019`](https://cannabisfreedom.fyi/history/china-jirzankal-study-2019/)
- `co`: [`colombia-twenty-plants-2015`](https://cannabisfreedom.fyi/history/colombia-twenty-plants-2015/)
- `cr`: [`costa-rica-hemp-permits-2024`](https://cannabisfreedom.fyi/history/costa-rica-hemp-permits-2024/), [`costa-rica-home-growing-ruling-2016`](https://cannabisfreedom.fyi/history/costa-rica-home-growing-ruling-2016/), [`costa-rica-law-9161-2013`](https://cannabisfreedom.fyi/history/costa-rica-law-9161-2013/), [`costa-rica-prosecutors-circular-2010`](https://cannabisfreedom.fyi/history/costa-rica-prosecutors-circular-2010/), [`costa-rica-recreational-bill-unconstitutional-2024`](https://cannabisfreedom.fyi/history/costa-rica-recreational-bill-unconstitutional-2024/)
- `cu`: [`cuba-drug-penalties-code-1979`](https://cannabisfreedom.fyi/history/cuba-drug-penalties-code-1979/), [`cuba-marijuana-survey-1949`](https://cannabisfreedom.fyi/history/cuba-marijuana-survey-1949/), [`cuba-rebel-territory-cannabis-ban-1958`](https://cannabisfreedom.fyi/history/cuba-rebel-territory-cannabis-ban-1958/)
- `cv`: [`cabo-verde-cbd-cosmetics-circular-2024`](https://cannabisfreedom.fyi/history/cabo-verde-cbd-cosmetics-circular-2024/), [`cabo-verde-drug-law-1993`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-1993/), [`cabo-verde-drug-law-correction-1993`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-correction-1993/), [`cabo-verde-drug-law-reform-vetoed-2020`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-reform-vetoed-2020/), [`cabo-verde-licit-drug-market-1992`](https://cannabisfreedom.fyi/history/cabo-verde-licit-drug-market-1992/), [`cape-verde-coconut-water-pipe-1672`](https://cannabisfreedom.fyi/history/cape-verde-coconut-water-pipe-1672/), [`cape-verde-constitutional-court-18-2023`](https://cannabisfreedom.fyi/history/cape-verde-constitutional-court-18-2023/)
- `cw`: [`curacao-first-drug-ordinance-1929`](https://cannabisfreedom.fyi/history/curacao-first-drug-ordinance-1929/), [`curacao-medical-cannabis-bill-2019`](https://cannabisfreedom.fyi/history/curacao-medical-cannabis-bill-2019/), [`curacao-medical-cannabis-opposition-2023`](https://cannabisfreedom.fyi/history/curacao-medical-cannabis-opposition-2023/), [`curacao-opium-exemptions-advice-2024`](https://cannabisfreedom.fyi/history/curacao-opium-exemptions-advice-2024/)
- `cy`: [`cyprus-dangerous-drugs-law-1925`](https://cannabisfreedom.fyi/history/cyprus-dangerous-drugs-law-1925/), [`cyprus-volt-regulation-proposal-2025`](https://cannabisfreedom.fyi/history/cyprus-volt-regulation-proposal-2025/)
- `de`: [`germany-bromidia-prescription-advertising-rules-1907`](https://cannabisfreedom.fyi/history/germany-bromidia-prescription-advertising-rules-1907/), [`germany-constitutional-court-1994`](https://cannabisfreedom.fyi/history/germany-constitutional-court-1994/), [`germany-darmstadt-cannabis-cigarette-warning-1886`](https://cannabisfreedom.fyi/history/germany-darmstadt-cannabis-cigarette-warning-1886/), [`germany-hesse-cannabis-prescription-rules-1896`](https://cannabisfreedom.fyi/history/germany-hesse-cannabis-prescription-rules-1896/), [`germany-medical-2017`](https://cannabisfreedom.fyi/history/germany-medical-2017/), [`germany-medicines-ordinance-1890`](https://cannabisfreedom.fyi/history/germany-medicines-ordinance-1890/)
- `dj`: [`djibouti-cannabis-sentence-1971`](https://cannabisfreedom.fyi/history/djibouti-cannabis-sentence-1971/), [`djibouti-drug-offenders-excluded-pardon-1984`](https://cannabisfreedom.fyi/history/djibouti-drug-offenders-excluded-pardon-1984/), [`djibouti-free-zone-drug-exclusion-2003`](https://cannabisfreedom.fyi/history/djibouti-free-zone-drug-exclusion-2003/), [`djibouti-national-drug-committee-2000`](https://cannabisfreedom.fyi/history/djibouti-national-drug-committee-2000/)
- `dm`: [`dominica-1988-convention-1993`](https://cannabisfreedom.fyi/history/dominica-1988-convention-1993/), [`dominica-cultivation-estimate-2011`](https://cannabisfreedom.fyi/history/dominica-cultivation-estimate-2011/), [`dominica-drugs-prevention-act-1988`](https://cannabisfreedom.fyi/history/dominica-drugs-prevention-act-1988/), [`dominica-single-convention-1993`](https://cannabisfreedom.fyi/history/dominica-single-convention-1993/), [`dominica-transit-route-seizures-1994`](https://cannabisfreedom.fyi/history/dominica-transit-route-seizures-1994/), [`leeward-islands-dangerous-drugs-act-1937-dominica`](https://cannabisfreedom.fyi/history/leeward-islands-dangerous-drugs-act-1937-dominica/)
- `do`: [`dominican-republic-1988-convention-1993`](https://cannabisfreedom.fyi/history/dominican-republic-1988-convention-1993/), [`dominican-republic-law-168-1975`](https://cannabisfreedom.fyi/history/dominican-republic-law-168-1975/), [`dominican-republic-law-50-88-1988`](https://cannabisfreedom.fyi/history/dominican-republic-law-50-88-1988/), [`dominican-republic-opium-convention-protocol-1946`](https://cannabisfreedom.fyi/history/dominican-republic-opium-convention-protocol-1946/), [`dominican-republic-senate-users-bill-2026`](https://cannabisfreedom.fyi/history/dominican-republic-senate-users-bill-2026/), [`dominican-republic-single-convention-1972`](https://cannabisfreedom.fyi/history/dominican-republic-single-convention-1972/)
- `dz`: [`algeria-road-code-drug-driving-2026`](https://cannabisfreedom.fyi/history/algeria-road-code-drug-driving-2026/)
- `ec`: [`ecuador-cannabis-initiative-2026`](https://cannabisfreedom.fyi/history/ecuador-cannabis-initiative-2026/)
- `ee`: [`estonia-thirty-dose-proposal-2026`](https://cannabisfreedom.fyi/history/estonia-thirty-dose-proposal-2026/)
- `eg`: [`egypt-caillard-regulation-proposal-1892`](https://cannabisfreedom.fyi/history/egypt-caillard-regulation-proposal-1892/), [`egypt-cultivation-ban-1884`](https://cannabisfreedom.fyi/history/egypt-cultivation-ban-1884/), [`egypt-destruction-order-1877`](https://cannabisfreedom.fyi/history/egypt-destruction-order-1877/), [`egypt-drug-law-1925`](https://cannabisfreedom.fyi/history/egypt-drug-law-1925/), [`egypt-law-122-1989`](https://cannabisfreedom.fyi/history/egypt-law-122-1989/), [`egypt-sinai-eradication-1994`](https://cannabisfreedom.fyi/history/egypt-sinai-eradication-1994/)
- `er`: [`eritrea-new-code-awaits-enforcement-2024`](https://cannabisfreedom.fyi/history/eritrea-new-code-awaits-enforcement-2024/), [`eritrea-single-convention-2002`](https://cannabisfreedom.fyi/history/eritrea-single-convention-2002/)
- `es`: [`spain-hashish-controlled-1860`](https://cannabisfreedom.fyi/history/spain-hashish-controlled-1860/), [`spain-social-clubs-2001`](https://cannabisfreedom.fyi/history/spain-social-clubs-2001/)
- `et`: [`ethiopia-cannabis-investment-refused-2019`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-investment-refused-2019/), [`ethiopia-cannabis-pipes-1320`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-pipes-1320/), [`ethiopia-drug-permits-health-law-2010`](https://cannabisfreedom.fyi/history/ethiopia-drug-permits-health-law-2010/)
- `fi`: [`finland-summary-fines-2001`](https://cannabisfreedom.fyi/history/finland-summary-fines-2001/)
- `fm`: [`micronesia-cannabis-reaches-chuuk-1969`](https://cannabisfreedom.fyi/history/micronesia-cannabis-reaches-chuuk-1969/), [`micronesia-chuuk-police-cannabis-1978`](https://cannabisfreedom.fyi/history/micronesia-chuuk-police-cannabis-1978/), [`micronesia-drug-code-modernization-2024`](https://cannabisfreedom.fyi/history/micronesia-drug-code-modernization-2024/), [`micronesia-ehsa-cannabis-jurisdiction-2023`](https://cannabisfreedom.fyi/history/micronesia-ehsa-cannabis-jurisdiction-2023/), [`micronesia-kosrae-paulino-1987`](https://cannabisfreedom.fyi/history/micronesia-kosrae-paulino-1987/), [`micronesia-mandate-drug-rules-1930`](https://cannabisfreedom.fyi/history/micronesia-mandate-drug-rules-1930/), [`micronesia-trafficking-code-correction-2019`](https://cannabisfreedom.fyi/history/micronesia-trafficking-code-correction-2019/), [`micronesia-trafficking-fine-bill-2026`](https://cannabisfreedom.fyi/history/micronesia-trafficking-fine-bill-2026/)
- `fo`: [`faroes-cannabis-flower-order-2019`](https://cannabisfreedom.fyi/history/faroes-cannabis-flower-order-2019/), [`faroes-drug-record-certificates-2021`](https://cannabisfreedom.fyi/history/faroes-drug-record-certificates-2021/), [`faroes-euphoriant-substances-order-1956`](https://cannabisfreedom.fyi/history/faroes-euphoriant-substances-order-1956/), [`faroes-medical-cannabis-bill-2019`](https://cannabisfreedom.fyi/history/faroes-medical-cannabis-bill-2019/), [`faroes-police-cannabis-statistics-2025`](https://cannabisfreedom.fyi/history/faroes-police-cannabis-statistics-2025/)
- `fr`: [`france-cbd-flower-2022`](https://cannabisfreedom.fyi/history/france-cbd-flower-2022/), [`france-first-drug-law-1916`](https://cannabisfreedom.fyi/history/france-first-drug-law-1916/), [`france-medical-ban-1953`](https://cannabisfreedom.fyi/history/france-medical-ban-1953/), [`france-medicines-decree-2013`](https://cannabisfreedom.fyi/history/france-medicines-decree-2013/), [`france-paradis-artificiels-1860`](https://cannabisfreedom.fyi/history/france-paradis-artificiels-1860/), [`france-rabelais-pantagruelion-1546`](https://cannabisfreedom.fyi/history/france-rabelais-pantagruelion-1546/), [`france-use-criminalised-1970`](https://cannabisfreedom.fyi/history/france-use-criminalised-1970/)
- `ga`: [`gabon-drug-penalties-retained-2020`](https://cannabisfreedom.fyi/history/gabon-drug-penalties-retained-2020/), [`gabon-police-cannabis-seizures-2025`](https://cannabisfreedom.fyi/history/gabon-police-cannabis-seizures-2025/)
- `gb`: [`england-culpeper-hemp-herbal-1652`](https://cannabisfreedom.fyi/history/england-culpeper-hemp-herbal-1652/), [`uk-cams-trial-results-2003`](https://cannabisfreedom.fyi/history/uk-cams-trial-results-2003/), [`uk-cultivation-offence-1964`](https://cannabisfreedom.fyi/history/uk-cultivation-offence-1964/), [`uk-doctors-take-up-indian-hemp-1843`](https://cannabisfreedom.fyi/history/uk-doctors-take-up-indian-hemp-1843/), [`uk-london-drugs-commission-2025`](https://cannabisfreedom.fyi/history/uk-london-drugs-commission-2025/), [`uk-medical-cannabis-2018`](https://cannabisfreedom.fyi/history/uk-medical-cannabis-2018/)
- `gd`: [`grenada-bill-2021`](https://cannabisfreedom.fyi/history/grenada-bill-2021/), [`grenada-indian-ganja-introduction-1857`](https://cannabisfreedom.fyi/history/grenada-indian-ganja-introduction-1857/)
- `gh`: [`ghana-cannabis-licensing-launch-2026`](https://cannabisfreedom.fyi/history/ghana-cannabis-licensing-launch-2026/)
- `gl`: [`greenland-drug-law-competence-1992`](https://cannabisfreedom.fyi/history/greenland-drug-law-competence-1992/), [`greenland-hash-action-plan-proposal-2016`](https://cannabisfreedom.fyi/history/greenland-hash-action-plan-proposal-2016/), [`greenland-hash-prevention-response-2026`](https://cannabisfreedom.fyi/history/greenland-hash-prevention-response-2026/), [`greenland-legalisation-report-2024`](https://cannabisfreedom.fyi/history/greenland-legalisation-report-2024/), [`greenland-low-thc-parliament-2019`](https://cannabisfreedom.fyi/history/greenland-low-thc-parliament-2019/)
- `global`: [`cross-cultural-cannabis-conference-1973`](https://cannabisfreedom.fyi/history/cross-cultural-cannabis-conference-1973/)
- `gm`: [`gambia-autonomous-drug-agency-2005`](https://cannabisfreedom.fyi/history/gambia-autonomous-drug-agency-2005/), [`gambia-drug-strategy-rehabilitation-2019`](https://cannabisfreedom.fyi/history/gambia-drug-strategy-rehabilitation-2019/)
- `gn`: [`guinea-drug-penalties-1998`](https://cannabisfreedom.fyi/history/guinea-drug-penalties-1998/), [`guinea-mandingo-dictionary-diamba-1891`](https://cannabisfreedom.fyi/history/guinea-mandingo-dictionary-diamba-1891/)
- `gq`: [`equatorial-guinea-drug-decree-1993`](https://cannabisfreedom.fyi/history/equatorial-guinea-drug-decree-1993/)
- `gr`: [`greece-cultivation-ban-1920`](https://cannabisfreedom.fyi/history/greece-cultivation-ban-1920/)
- `gw`: [`guinea-bissau-drug-law-1993`](https://cannabisfreedom.fyi/history/guinea-bissau-drug-law-1993/), [`guinea-bissau-narcotics-law-1976`](https://cannabisfreedom.fyi/history/guinea-bissau-narcotics-law-1976/)
- `gy`: [`guyana-licensing-1861`](https://cannabisfreedom.fyi/history/guyana-licensing-1861/), [`guyana-no-jail-2022`](https://cannabisfreedom.fyi/history/guyana-no-jail-2022/)
- `hn`: [`honduras-cultivation-proposal-2022`](https://cannabisfreedom.fyi/history/honduras-cultivation-proposal-2022/), [`honduras-draft-drug-law-2012`](https://cannabisfreedom.fyi/history/honduras-draft-drug-law-2012/), [`honduras-penal-code-2020`](https://cannabisfreedom.fyi/history/honduras-penal-code-2020/)
- `hr`: [`croatia-misdemeanour-2013`](https://cannabisfreedom.fyi/history/croatia-misdemeanour-2013/)
- `ht`: [`haiti-narcotics-decree-1975`](https://cannabisfreedom.fyi/history/haiti-narcotics-decree-1975/), [`haiti-prevalence-2011`](https://cannabisfreedom.fyi/history/haiti-prevalence-2011/)
- `hu`: [`hungary-criminal-code-2013`](https://cannabisfreedom.fyi/history/hungary-criminal-code-2013/)
- `id`: [`indonesia-fidelis-case-2017`](https://cannabisfreedom.fyi/history/indonesia-fidelis-case-2017/), [`indonesia-rumphius-ambon-1741`](https://cannabisfreedom.fyi/history/indonesia-rumphius-ambon-1741/)
- `in`: [`india-baroda-hemp-monopoly-1892`](https://cannabisfreedom.fyi/history/india-baroda-hemp-monopoly-1892/), [`india-bhang-tax-1798`](https://cannabisfreedom.fyi/history/india-bhang-tax-1798/), [`india-jahangir-bang-sales-ban-1609`](https://cannabisfreedom.fyi/history/india-jahangir-bang-sales-ban-1609/), [`india-oshaughnessy-cannabis-tincture-1839`](https://cannabisfreedom.fyi/history/india-oshaughnessy-cannabis-tincture-1839/)
- `ir`: [`iran-cannabis-ban-1959`](https://cannabisfreedom.fyi/history/iran-cannabis-ban-1959/), [`iran-death-penalty-1989`](https://cannabisfreedom.fyi/history/iran-death-penalty-1989/), [`iran-tahmasp-bang-prohibition-1534`](https://cannabisfreedom.fyi/history/iran-tahmasp-bang-prohibition-1534/)
- `it`: [`italy-medical-2013`](https://cannabisfreedom.fyi/history/italy-medical-2013/)
- `jm`: [`jamaica-first-herb-house-2018`](https://cannabisfreedom.fyi/history/jamaica-first-herb-house-2018/), [`jamaica-ganja-vision-study-1975`](https://cannabisfreedom.fyi/history/jamaica-ganja-vision-study-1975/), [`jamaica-mandatory-prison-1941`](https://cannabisfreedom.fyi/history/jamaica-mandatory-prison-1941/)
- `jp`: [`japan-hemp-farms-1950`](https://cannabisfreedom.fyi/history/japan-hemp-farms-1950/), [`japan-use-criminalised-2024`](https://cannabisfreedom.fyi/history/japan-use-criminalised-2024/)
- `ke`: [`kenya-hobley-bhang-customs-1902`](https://cannabisfreedom.fyi/history/kenya-hobley-bhang-customs-1902/)
- `km`: [`comoros-drug-seizures-reported-2025`](https://cannabisfreedom.fyi/history/comoros-drug-seizures-reported-2025/), [`comoros-moheli-bubble-pipe-1626`](https://cannabisfreedom.fyi/history/comoros-moheli-bubble-pipe-1626/), [`comoros-penal-code-1995`](https://cannabisfreedom.fyi/history/comoros-penal-code-1995/), [`comoros-penal-code-2021`](https://cannabisfreedom.fyi/history/comoros-penal-code-2021/), [`comoros-single-convention-2000`](https://cannabisfreedom.fyi/history/comoros-single-convention-2000/)
- `kn`: [`saint-kitts-56-grams-2020`](https://cannabisfreedom.fyi/history/saint-kitts-56-grams-2020/), [`saint-kitts-cannabis-bill-2020`](https://cannabisfreedom.fyi/history/saint-kitts-cannabis-bill-2020/), [`saint-kitts-freedom-of-conscience-2023`](https://cannabisfreedom.fyi/history/saint-kitts-freedom-of-conscience-2023/), [`st-kitts-dangerous-drugs-1937`](https://cannabisfreedom.fyi/history/st-kitts-dangerous-drugs-1937/)
- `ky`: [`cayman-cannabis-reform-consultation-2026`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-consultation-2026/), [`cayman-cannabis-reform-referral-2025`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-referral-2025/), [`cayman-cannabis-reform-timetable-2026`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-timetable-2026/), [`cayman-decriminalisation-referendum-2025`](https://cannabisfreedom.fyi/history/cayman-decriminalisation-referendum-2025/), [`cayman-drug-vehicle-forfeiture-1978`](https://cannabisfreedom.fyi/history/cayman-drug-vehicle-forfeiture-1978/), [`cayman-modern-drug-law-1973`](https://cannabisfreedom.fyi/history/cayman-modern-drug-law-1973/)
- `lb`: [`lebanon-narcotics-decree-1934`](https://cannabisfreedom.fyi/history/lebanon-narcotics-decree-1934/)
- `lc`: [`saint-lucia-cannabis-bill-consultation-2025`](https://cannabisfreedom.fyi/history/saint-lucia-cannabis-bill-consultation-2025/), [`saint-lucia-dangerous-drugs-1926`](https://cannabisfreedom.fyi/history/saint-lucia-dangerous-drugs-1926/), [`saint-lucia-dangerous-drugs-1938`](https://cannabisfreedom.fyi/history/saint-lucia-dangerous-drugs-1938/), [`saint-lucia-home-growing-regulations-2021`](https://cannabisfreedom.fyi/history/saint-lucia-home-growing-regulations-2021/), [`saint-lucia-local-supply-2011`](https://cannabisfreedom.fyi/history/saint-lucia-local-supply-2011/), [`saint-lucia-regulated-substances-authority-2023`](https://cannabisfreedom.fyi/history/saint-lucia-regulated-substances-authority-2023/)
- `li`: [`liechtenstein-narcotics-law-1983`](https://cannabisfreedom.fyi/history/liechtenstein-narcotics-law-1983/)
- `lr`: [`liberia-congo-recaptive-diamba-smoking-1890`](https://cannabisfreedom.fyi/history/liberia-congo-recaptive-diamba-smoking-1890/), [`liberia-drug-law-bail-debate-2022`](https://cannabisfreedom.fyi/history/liberia-drug-law-bail-debate-2022/)
- `ls`: [`basutoland-penalties-1951`](https://cannabisfreedom.fyi/history/basutoland-penalties-1951/)
- `lt`: [`lithuania-criminalisation-2017`](https://cannabisfreedom.fyi/history/lithuania-criminalisation-2017/)
- `lu`: [`luxembourg-indian-hemp-controlled-1953`](https://cannabisfreedom.fyi/history/luxembourg-indian-hemp-controlled-1953/)
- `lv`: [`latvia-hemp-revival-2009`](https://cannabisfreedom.fyi/history/latvia-hemp-revival-2009/)
- `ma`: [`morocco-hassan-regulations-1890`](https://cannabisfreedom.fyi/history/morocco-hassan-regulations-1890/), [`morocco-law-13-21-2021`](https://cannabisfreedom.fyi/history/morocco-law-13-21-2021/)
- `md`: [`moldova-drug-law-2026`](https://cannabisfreedom.fyi/history/moldova-drug-law-2026/)
- `mk`: [`western-balkans-45-tonne-seizure-2026`](https://cannabisfreedom.fyi/history/western-balkans-45-tonne-seizure-2026/)
- `ml`: [`mali-controlled-drug-prescriptions-1997`](https://cannabisfreedom.fyi/history/mali-controlled-drug-prescriptions-1997/), [`mali-drug-office-powers-2013`](https://cannabisfreedom.fyi/history/mali-drug-office-powers-2013/), [`mali-hemp-authorisation-withdrawn-2020`](https://cannabisfreedom.fyi/history/mali-hemp-authorisation-withdrawn-2020/), [`mali-single-convention-1964`](https://cannabisfreedom.fyi/history/mali-single-convention-1964/), [`mali-special-procedure-order-1972`](https://cannabisfreedom.fyi/history/mali-special-procedure-order-1972/)
- `mp`: [`cnmi-anti-drug-abuse-act-1991`](https://cannabisfreedom.fyi/history/cnmi-anti-drug-abuse-act-1991/), [`cnmi-cannabis-drug-testing-2024`](https://cannabisfreedom.fyi/history/cnmi-cannabis-drug-testing-2024/), [`cnmi-first-cannabis-lounge-2021`](https://cannabisfreedom.fyi/history/cnmi-first-cannabis-lounge-2021/)
- `mt`: [`malta-dangerous-drugs-1939`](https://cannabisfreedom.fyi/history/malta-dangerous-drugs-1939/), [`malta-depenalisation-2015`](https://cannabisfreedom.fyi/history/malta-depenalisation-2015/)
- `mu`: [`mauritius-drug-bail-khoyratty-ruling-2006`](https://cannabisfreedom.fyi/history/mauritius-drug-bail-khoyratty-ruling-2006/), [`mauritius-medical-and-diversion-2022`](https://cannabisfreedom.fyi/history/mauritius-medical-and-diversion-2022/)
- `mv`: [`maldives-law-on-drugs-1977`](https://cannabisfreedom.fyi/history/maldives-law-on-drugs-1977/)
- `mw`: [`malawi-dangerous-drugs-act-1956`](https://cannabisfreedom.fyi/history/malawi-dangerous-drugs-act-1956/), [`malawi-local-chamba-2024`](https://cannabisfreedom.fyi/history/malawi-local-chamba-2024/), [`nyasaland-dangerous-drugs-1932`](https://cannabisfreedom.fyi/history/nyasaland-dangerous-drugs-1932/), [`nyasaland-noxious-weeds-1936`](https://cannabisfreedom.fyi/history/nyasaland-noxious-weeds-1936/)
- `mx`: [`mexico-operation-intercept-1969`](https://cannabisfreedom.fyi/history/mexico-operation-intercept-1969/), [`mexico-small-amounts-2009`](https://cannabisfreedom.fyi/history/mexico-small-amounts-2009/), [`mexico-supreme-court-2021`](https://cannabisfreedom.fyi/history/mexico-supreme-court-2021/)
- `my`: [`malaya-dangerous-drugs-1952`](https://cannabisfreedom.fyi/history/malaya-dangerous-drugs-1952/)
- `mz`: [`mozambique-delagoa-bay-bang-1798`](https://cannabisfreedom.fyi/history/mozambique-delagoa-bay-bang-1798/), [`mozambique-nyusi-legalisation-studies-2024`](https://cannabisfreedom.fyi/history/mozambique-nyusi-legalisation-studies-2024/)
- `na`: [`namibia-dealing-presumption-upheld-2026`](https://cannabisfreedom.fyi/history/namibia-dealing-presumption-upheld-2026/), [`namibia-south-african-act-1971`](https://cannabisfreedom.fyi/history/namibia-south-african-act-1971/)
- `ng`: [`nigeria-decree-20-1984`](https://cannabisfreedom.fyi/history/nigeria-decree-20-1984/)
- `nl`: [`netherlands-five-grams-1996`](https://cannabisfreedom.fyi/history/netherlands-five-grams-1996/), [`netherlands-hashish-court-1972`](https://cannabisfreedom.fyi/history/netherlands-hashish-court-1972/)
- `no`: [`norway-drug-reform-passed-2025`](https://cannabisfreedom.fyi/history/norway-drug-reform-passed-2025/)
- `np`: [`nepal-italy-hemp-solidarity-project-2011`](https://cannabisfreedom.fyi/history/nepal-italy-hemp-solidarity-project-2011/)
- `nr`: [`nauru-cannabis-test-certificates-2021`](https://cannabisfreedom.fyi/history/nauru-cannabis-test-certificates-2021/), [`nauru-drug-bail-ban-2022`](https://cannabisfreedom.fyi/history/nauru-drug-bail-ban-2022/), [`nauru-medicinal-import-licences-2008`](https://cannabisfreedom.fyi/history/nauru-medicinal-import-licences-2008/)
- `nz`: [`new-zealand-brewing-cannabis-restrictions-1869`](https://cannabisfreedom.fyi/history/new-zealand-brewing-cannabis-restrictions-1869/)
- `pl`: [`poland-hemp-act-2022`](https://cannabisfreedom.fyi/history/poland-hemp-act-2022/)
- `pr`: [`puerto-rico-first-medical-dispensaries-2016`](https://cannabisfreedom.fyi/history/puerto-rico-first-medical-dispensaries-2016/), [`puerto-rico-medical-executive-order-2015`](https://cannabisfreedom.fyi/history/puerto-rico-medical-executive-order-2015/)
- `ps`: [`palestine-dangerous-drugs-1936`](https://cannabisfreedom.fyi/history/palestine-dangerous-drugs-1936/), [`palestine-mandate-ordinance-1925`](https://cannabisfreedom.fyi/history/palestine-mandate-ordinance-1925/)
- `pt`: [`portugal-cannabis-pharmacopoeia-approved-1876`](https://cannabisfreedom.fyi/history/portugal-cannabis-pharmacopoeia-approved-1876/)
- `pw`: [`palau-compassionate-cannabis-bill-2021`](https://cannabisfreedom.fyi/history/palau-compassionate-cannabis-bill-2021/), [`palau-drug-law-2026`](https://cannabisfreedom.fyi/history/palau-drug-law-2026/), [`palau-drug-penalties-1997`](https://cannabisfreedom.fyi/history/palau-drug-penalties-1997/), [`palau-substance-strategy-2007`](https://cannabisfreedom.fyi/history/palau-substance-strategy-2007/), [`palau-thc-gummies-2026`](https://cannabisfreedom.fyi/history/palau-thc-gummies-2026/)
- `re`: [`reunion-drug-trend-2025-2026`](https://cannabisfreedom.fyi/history/reunion-drug-trend-2025-2026/), [`reunion-malay-amale-crime-1830`](https://cannabisfreedom.fyi/history/reunion-malay-amale-crime-1830/), [`reunion-ofdt-trend-2021-2022`](https://cannabisfreedom.fyi/history/reunion-ofdt-trend-2021-2022/), [`reunion-youth-zamal-groups-1971`](https://cannabisfreedom.fyi/history/reunion-youth-zamal-groups-1971/), [`reunion-zamal-malagasy-roots-1729`](https://cannabisfreedom.fyi/history/reunion-zamal-malagasy-roots-1729/)
- `ro`: [`romania-three-gram-proposal-2023`](https://cannabisfreedom.fyi/history/romania-three-gram-proposal-2023/)
- `rs`: [`serbia-new-criminal-code-2006`](https://cannabisfreedom.fyi/history/serbia-new-criminal-code-2006/), [`serbia-yugoslav-code-1930`](https://cannabisfreedom.fyi/history/serbia-yugoslav-code-1930/)
- `ru`: [`russia-cannabis-cigarettes-import-ban-reported-1878`](https://cannabisfreedom.fyi/history/russia-cannabis-cigarettes-import-ban-reported-1878/)
- `rw`: [`rwanda-medical-cannabis-site-2025`](https://cannabisfreedom.fyi/history/rwanda-medical-cannabis-site-2025/), [`rwanda-possession-clause-2019`](https://cannabisfreedom.fyi/history/rwanda-possession-clause-2019/), [`rwanda-sentencing-discretion-2023`](https://cannabisfreedom.fyi/history/rwanda-sentencing-discretion-2023/)
- `sa`: [`saudi-arabia-first-anti-drug-law-1934`](https://cannabisfreedom.fyi/history/saudi-arabia-first-anti-drug-law-1934/)
- `sb`: [`solomon-islands-dangerous-drugs-act-1941`](https://cannabisfreedom.fyi/history/solomon-islands-dangerous-drugs-act-1941/), [`solomon-islands-dangerous-drugs-bill-2026`](https://cannabisfreedom.fyi/history/solomon-islands-dangerous-drugs-bill-2026/)
- `sc`: [`seychelles-cannabis-extract-preparations-1949`](https://cannabisfreedom.fyi/history/seychelles-cannabis-extract-preparations-1949/), [`seychelles-drug-sentence-review-2016`](https://cannabisfreedom.fyi/history/seychelles-drug-sentence-review-2016/), [`seychelles-geers-medical-rules-appeal-2019`](https://cannabisfreedom.fyi/history/seychelles-geers-medical-rules-appeal-2019/), [`seychelles-kanabis-association-sentencing-2023`](https://cannabisfreedom.fyi/history/seychelles-kanabis-association-sentencing-2023/), [`seychelles-misuse-of-drugs-act-1990`](https://cannabisfreedom.fyi/history/seychelles-misuse-of-drugs-act-1990/), [`seychelles-misuse-of-drugs-commencement-1995`](https://cannabisfreedom.fyi/history/seychelles-misuse-of-drugs-commencement-1995/)
- `sd`: [`sudan-narcotics-act-1994`](https://cannabisfreedom.fyi/history/sudan-narcotics-act-1994/)
- `se`: [`sweden-aggravated-drug-offences-prison-1933`](https://cannabisfreedom.fyi/history/sweden-aggravated-drug-offences-prison-1933/), [`sweden-indian-hemp-sales-control-1876`](https://cannabisfreedom.fyi/history/sweden-indian-hemp-sales-control-1876/), [`sweden-medieval-hemp-textiles-study-2013`](https://cannabisfreedom.fyi/history/sweden-medieval-hemp-textiles-study-2013/), [`sweden-sativex-2011`](https://cannabisfreedom.fyi/history/sweden-sativex-2011/)
- `si`: [`slovenia-referendum-2024`](https://cannabisfreedom.fyi/history/slovenia-referendum-2024/)
- `sk`: [`slovakia-criminal-code-dose-categories-2006`](https://cannabisfreedom.fyi/history/slovakia-criminal-code-dose-categories-2006/)
- `sl`: [`sierra-leone-drugs-commencement-amendment-2008`](https://cannabisfreedom.fyi/history/sierra-leone-drugs-commencement-amendment-2008/), [`sierra-leone-seamen-regional-trafficking-1938`](https://cannabisfreedom.fyi/history/sierra-leone-seamen-regional-trafficking-1938/)
- `sm`: [`san-marino-narcotics-additions-1988`](https://cannabisfreedom.fyi/history/san-marino-narcotics-additions-1988/)
- `sn`: [`senegal-code-des-drogues-1997`](https://cannabisfreedom.fyi/history/senegal-code-des-drogues-1997/), [`senegal-single-convention-1964`](https://cannabisfreedom.fyi/history/senegal-single-convention-1964/), [`senegal-single-convention-protocol-1974`](https://cannabisfreedom.fyi/history/senegal-single-convention-protocol-1974/), [`senegal-trafficking-amendment-adopted-1987`](https://cannabisfreedom.fyi/history/senegal-trafficking-amendment-adopted-1987/), [`senegal-trafficking-law-2007`](https://cannabisfreedom.fyi/history/senegal-trafficking-law-2007/), [`senegal-yamba-clinical-study-1962`](https://cannabisfreedom.fyi/history/senegal-yamba-clinical-study-1962/)
- `so`: [`somalia-drug-offences-decree-1984`](https://cannabisfreedom.fyi/history/somalia-drug-offences-decree-1984/), [`somalia-narcotics-law-1970`](https://cannabisfreedom.fyi/history/somalia-narcotics-law-1970/)
- `sr`: [`suriname-ganja-import-ban-1918`](https://cannabisfreedom.fyi/history/suriname-ganja-import-ban-1918/), [`suriname-narcotics-act-1998`](https://cannabisfreedom.fyi/history/suriname-narcotics-act-1998/), [`suriname-opium-ganja-convictions-1922`](https://cannabisfreedom.fyi/history/suriname-opium-ganja-convictions-1922/)
- `ss`: [`south-sudan-juba-raids-2026`](https://cannabisfreedom.fyi/history/south-sudan-juba-raids-2026/), [`south-sudan-penal-code-2008`](https://cannabisfreedom.fyi/history/south-sudan-penal-code-2008/)
- `st`: [`sao-tome-overlapping-drug-laws-2012`](https://cannabisfreedom.fyi/history/sao-tome-overlapping-drug-laws-2012/)
- `sv`: [`el-salvador-drug-law-1991`](https://cannabisfreedom.fyi/history/el-salvador-drug-law-1991/), [`el-salvador-drug-law-2003`](https://cannabisfreedom.fyi/history/el-salvador-drug-law-2003/)
- `sx`: [`sint-maarten-cannabis-framework-hearing-2026`](https://cannabisfreedom.fyi/history/sint-maarten-cannabis-framework-hearing-2026/), [`sint-maarten-health-review-cannabis-2026`](https://cannabisfreedom.fyi/history/sint-maarten-health-review-cannabis-2026/), [`sint-maarten-pm-cannabis-caution-2026`](https://cannabisfreedom.fyi/history/sint-maarten-pm-cannabis-caution-2026/)
- `sz`: [`swaziland-magagula-sentencing-1989`](https://cannabisfreedom.fyi/history/swaziland-magagula-sentencing-1989/), [`swaziland-penalty-increase-1976`](https://cannabisfreedom.fyi/history/swaziland-penalty-increase-1976/), [`swaziland-phiri-sentencing-1986`](https://cannabisfreedom.fyi/history/swaziland-phiri-sentencing-1986/)
- `td`: [`chad-convicted-drug-users-confinement-2017`](https://cannabisfreedom.fyi/history/chad-convicted-drug-users-confinement-2017/), [`chad-french-equatorial-africa-1926`](https://cannabisfreedom.fyi/history/chad-french-equatorial-africa-1926/)
- `tg`: [`togo-1988-convention-1990`](https://cannabisfreedom.fyi/history/togo-1988-convention-1990/), [`togo-single-convention-1963`](https://cannabisfreedom.fyi/history/togo-single-convention-1963/), [`togo-single-convention-protocol-1976`](https://cannabisfreedom.fyi/history/togo-single-convention-protocol-1976/)
- `th`: [`thailand-cannabis-act-1935`](https://cannabisfreedom.fyi/history/thailand-cannabis-act-1935/)
- `tn`: [`tunisia-hemp-decree-1884`](https://cannabisfreedom.fyi/history/tunisia-hemp-decree-1884/), [`tunisia-kef-sentences-reduced-2021`](https://cannabisfreedom.fyi/history/tunisia-kef-sentences-reduced-2021/)
- `to`: [`tonga-cannabis-reclassified-class-b-2012`](https://cannabisfreedom.fyi/history/tonga-cannabis-reclassified-class-b-2012/), [`tonga-death-penalty-debate-2024`](https://cannabisfreedom.fyi/history/tonga-death-penalty-debate-2024/), [`tonga-drugs-poisons-act-1930`](https://cannabisfreedom.fyi/history/tonga-drugs-poisons-act-1930/), [`tonga-illicit-drugs-control-act-2003`](https://cannabisfreedom.fyi/history/tonga-illicit-drugs-control-act-2003/), [`tonga-national-illicit-drugs-policy-2019`](https://cannabisfreedom.fyi/history/tonga-national-illicit-drugs-policy-2019/), [`tonga-prison-drug-convictions-2026`](https://cannabisfreedom.fyi/history/tonga-prison-drug-convictions-2026/)
- `tt`: [`trinidad-cannabis-control-act-2022`](https://cannabisfreedom.fyi/history/trinidad-cannabis-control-act-2022/)
- `tv`: [`tuvalu-drug-fine-increase-2010`](https://cannabisfreedom.fyi/history/tuvalu-drug-fine-increase-2010/), [`tuvalu-youth-cannabis-report-2012`](https://cannabisfreedom.fyi/history/tuvalu-youth-cannabis-report-2012/)
- `tw`: [`taiwan-narcotics-revision-1992`](https://cannabisfreedom.fyi/history/taiwan-narcotics-revision-1992/)
- `tz`: [`tanganyika-dangerous-drugs-ordinance-1935`](https://cannabisfreedom.fyi/history/tanganyika-dangerous-drugs-ordinance-1935/), [`tanganyika-noxious-plants-ban-1926`](https://cannabisfreedom.fyi/history/tanganyika-noxious-plants-ban-1926/), [`tanzania-nyamwezi-evening-smoking-1859`](https://cannabisfreedom.fyi/history/tanzania-nyamwezi-evening-smoking-1859/), [`tanzania-seed-possession-law-2026`](https://cannabisfreedom.fyi/history/tanzania-seed-possession-law-2026/)
- `ug`: [`uganda-court-nullifies-act-2023`](https://cannabisfreedom.fyi/history/uganda-court-nullifies-act-2023/)
- `us`: [`us-california-research-panel-1989`](https://cannabisfreedom.fyi/history/us-california-research-panel-1989/), [`us-chicago-marijuana-raids-1929`](https://cannabisfreedom.fyi/history/us-chicago-marijuana-raids-1929/), [`us-hemp-paper-bulletin-1916`](https://cannabisfreedom.fyi/history/us-hemp-paper-bulletin-1916/), [`us-kurth-ranch-1994`](https://cannabisfreedom.fyi/history/us-kurth-ranch-1994/), [`us-narcotic-control-act-1956`](https://cannabisfreedom.fyi/history/us-narcotic-control-act-1956/), [`us-nebraska-medical-supply-chain-delay-2026`](https://cannabisfreedom.fyi/history/us-nebraska-medical-supply-chain-delay-2026/), [`us-pure-food-and-drug-act-1906`](https://cannabisfreedom.fyi/history/us-pure-food-and-drug-act-1906/), [`us-schlichten-fibre-patent-1919`](https://cannabisfreedom.fyi/history/us-schlichten-fibre-patent-1919/), [`us-siler-report-1933`](https://cannabisfreedom.fyi/history/us-siler-report-1933/), [`us-vermont-civil-possession-2013`](https://cannabisfreedom.fyi/history/us-vermont-civil-possession-2013/), [`us-water-pipe-patent-1980`](https://cannabisfreedom.fyi/history/us-water-pipe-patent-1980/)
- `vc`: [`saint-vincent-dangerous-drugs-1937`](https://cannabisfreedom.fyi/history/saint-vincent-dangerous-drugs-1937/), [`saint-vincent-first-pharmacy-2020`](https://cannabisfreedom.fyi/history/saint-vincent-first-pharmacy-2020/), [`saint-vincent-religious-bill-dropped-2018`](https://cannabisfreedom.fyi/history/saint-vincent-religious-bill-dropped-2018/), [`saint-vincent-vincy-pac-2009`](https://cannabisfreedom.fyi/history/saint-vincent-vincy-pac-2009/)
- `vg`: [`bvi-cannabis-bills-held-2020`](https://cannabisfreedom.fyi/history/bvi-cannabis-bills-held-2020/), [`bvi-medical-cannabis-way-forward-2023`](https://cannabisfreedom.fyi/history/bvi-medical-cannabis-way-forward-2023/), [`bvi-trafficking-vehicle-forfeiture-1996`](https://cannabisfreedom.fyi/history/bvi-trafficking-vehicle-forfeiture-1996/)
- `vi`: [`us-virgin-islands-marihuana-tax-act-1937`](https://cannabisfreedom.fyi/history/us-virgin-islands-marihuana-tax-act-1937/)
- `vu`: [`new-hebrides-dangerous-drugs-1939`](https://cannabisfreedom.fyi/history/new-hebrides-dangerous-drugs-1939/), [`vanuatu-cannabis-banking-vote-2025`](https://cannabisfreedom.fyi/history/vanuatu-cannabis-banking-vote-2025/), [`vanuatu-marijuana-remains-illegal-2026`](https://cannabisfreedom.fyi/history/vanuatu-marijuana-remains-illegal-2026/), [`vanuatu-medical-industry-2018`](https://cannabisfreedom.fyi/history/vanuatu-medical-industry-2018/), [`vanuatu-travellers-medicine-exemption-2005`](https://cannabisfreedom.fyi/history/vanuatu-travellers-medicine-exemption-2005/)
- `ws`: [`samoa-narcotics-act-1967`](https://cannabisfreedom.fyi/history/samoa-narcotics-act-1967/)
- `xk`: [`kosovo-cannabis-reform-opinion-2019`](https://cannabisfreedom.fyi/history/kosovo-cannabis-reform-opinion-2019/)
- `xn`: [`northern-cyprus-drug-treatment-option-2016`](https://cannabisfreedom.fyi/history/northern-cyprus-drug-treatment-option-2016/)
- `ye`: [`yemen-aden-cannabis-trade-ban-1942`](https://cannabisfreedom.fyi/history/yemen-aden-cannabis-trade-ban-1942/)
- `zm`: [`zambia-cannabis-act-2021`](https://cannabisfreedom.fyi/history/zambia-cannabis-act-2021/), [`zambia-penalty-increase-1985`](https://cannabisfreedom.fyi/history/zambia-penalty-increase-1985/)
- `zw`: [`zimbabwe-permits-unused-2022`](https://cannabisfreedom.fyi/history/zimbabwe-permits-unused-2022/), [`zimbabwe-pipe-bowls-1200`](https://cannabisfreedom.fyi/history/zimbabwe-pipe-bowls-1200/)

## Appendix B. TinyFish deep-research candidates — verified against the database

Run `01a2a4e6-140c-7d08-8fb2-b9fe093cf126` (mode `deep`, started 2026-12-23T21:54Z)
COMPLETED 2026-12-23T22:04:12Z. Its evidence (55 items — the 15 external URLs below, plus 40
fetches of cannabisfreedom.fyi pages used only as presence checks, not external sources) and
its final report were compared against `changes.yaml` (country + year + id) on 2026-12-23.
Rows marked ★ were added from the final report; all other rows were distilled from the
evidence and confirmed unchanged by the final report. Verdicts: **NEW** = absent, promote via §5;
**PRESENT** = already entered (do not duplicate); **LEAD** = unverified, find primary first.
“Source” is the link to open first. Quality: primary = official/UN/gov text; secondary =
reputable reporting or scholarship; low = commercial blog (replace with primary before promoting).

| Candidate (date · cc · event) | Verdict | Source to open | Confidence |
|---|---|---|---|
| 1918-07-01 · `do` · Executive Order 161 (US military government) regulates drug manufacture/import/distribution; Gaceta Oficial No. 2909 | **NEW** — supersedes the 1925 estimate in §3B; propose `dominican-republic-executive-order-161-1918` | [DNCD institutional history (primary)](https://dncd.gob.do/index.php/sobre-nosotros/historia) | High |
| 1937 · `jo` · Transjordan Dangerous Drugs Law No. 4 (amended by Law No. 28 of 1947) | **PRESENT** — [`transjordan-dangerous-drugs-law-1937`](https://cannabisfreedom.fyi/history/transjordan-dangerous-drugs-law-1937/) (+ [`jordan-dangerous-drugs-amendment-1947`](https://cannabisfreedom.fyi/history/jordan-dangerous-drugs-amendment-1947/)); retire the `jo` estimate | [UN E/NL-1948/5 (primary PDF)](https://digitallibrary.un.org/record/3845250/files/E_NL-1948_5-EN.pdf) | High (present) |
| 1957-06-15 · `mo` · Legislative Order No. 1384 schedule including Cannabis (Indian Hemp), as replaced by Order No. 1488 (1961) | **NEW (earlier)** — DB starts Macao at [`macau-colonial-drug-controls-1962`](https://cannabisfreedom.fyi/history/macau-colonial-drug-controls-1962/); verify cannabis appears in the 1957 schedule itself | [UN E/NL-1962/59-61 (primary PDF)](https://digitallibrary.un.org/record/1297121/files/e-nl-1962-59-61-e.pdf) | Medium |
| 1965-06-08 · `mo` · Decree No. 46,371 strengthens narcotics control; cannabis scheduled | **PRESENT** — [`macau-drug-code-1965`](https://cannabisfreedom.fyi/history/macau-drug-code-1965/) | [UN E/NL-1967/13 (primary PDF)](https://digitallibrary.un.org/record/1297400/files/e-nl-1967-13-e.pdf) | High (present) |
| 1970-07-01 · `mc` · Loi 890 sur les stupéfiants | **PRESENT** — [`monaco-narcotics-law-1970`](https://cannabisfreedom.fyi/history/monaco-narcotics-law-1970/) (plus [`monaco-poisonous-substances-law-1918`](https://cannabisfreedom.fyi/history/monaco-poisonous-substances-law-1918/)); retire the `mc` estimate | [Loi 890 du 1er juillet 1970 (legimonaco.mc, primary)](https://legimonaco.mc/tnc/loi/1970/07-01-890) | High (present) |
| 1969-10-14 regulation + 1974 Act No. 65/1974 · `is` · Iceland ban and addictive-drugs act | **PRESENT** — [`iceland-ban-1969`](https://cannabisfreedom.fyi/history/iceland-ban-1969/), [`iceland-narcotics-act-1974`](https://cannabisfreedom.fyi/history/iceland-narcotics-act-1974/) | [Newsweed: Cannabis in Iceland (low)](https://newsweed.fr/en/categ/cannabis-news/europe/iceland) — swap for Althingi primary text at next touch | Present; weak source |
| 2023-04-20 · `fi` · Citizens’ initiative passes 50,000 signatures (launched 20 Oct 2022); later rejected by Eduskunta | **NEW as dated steps** — no 2023 `fi` entry; DB holds 2026 initiative entries, so count the 2022 launch / 2023 threshold / rejection once, without duplicating 2026 items | [YLE: initiative passes threshold (secondary)](https://yle.fi/a/74-20028062) · [YLE: Eduskunta rejects initiative (secondary)](https://yle.fi/a/74-20210814) | Medium |
| Oct 2026 laws, in force 2027-01-01 · `fo` · Faroe Islands take over drug regulation from Denmark | **PRESENT?** — [`faroes-controlled-drug-regulations-2026`](https://cannabisfreedom.fyi/history/faroes-controlled-drug-regulations-2026/) likely covers the same laws; confirm instruments match before adding anything | [Nordic Alcohol Policy Network (secondary)](https://nordicalcohol.org/post/faroe-islands-to-take-over-drug-regulation-from-denmark-in-january) | Medium |
| 2013-01-01 (adopted 2012-12-14) · `hr` · Small-amount possession decriminalised (misdemeanour) | **PRESENT** — [`croatia-misdemeanour-2013`](https://cannabisfreedom.fyi/history/croatia-misdemeanour-2013/) | [Newsweed: Cannabis in Croatia (low)](https://newsweed.fr/en/categ/cannabis-news/europe/cannabis-in-croatia) | Present; weak source |
| 2023-07-21 · `al` · Law 61/2023 (cultivation/processing for medical & industrial purposes, export only) ★★ | **PRESENT** — adoption in DB as [`albania-medical-2023`](https://cannabisfreedom.fyi/history/albania-medical-2023/); “Law 56/2024” UNVERIFIABLE in run-2 final report (no primary text/gazette reference found; 2024 numbering may confuse promulgation with the 2023 adoption) — query parlament.al/Fletorja Zyrtare before adding any 2024 entry — [Law 61/2023 PDF (parlament.al, primary)](https://web-api.parlament.al/Files/202308302033371406ligj%20nr.%2061,%20dt.%2020.7.2023.pdf) · [NACC licensing (official agency)](https://www.nacc.gov.al/en/licensing/) | Present / 56/2024 rejected pending primary |
| 2024-08-06 · `sk` · ≤2 g cannabis counts as insignificant amount (penalty reform) | **PRESENT** — [`slovakia-penal-reform-2024`](https://cannabisfreedom.fyi/history/slovakia-penal-reform-2024/) | [QVapedia: Slovakia (low)](https://qvape.se/qvapedia/en/lander/europa/slovakien) | Present |
| 1970– · `ec` · Three regulatory phases (moralistic/health/consent) over nine Official-Registry instruments | **LEAD** — DB already has [`ecuador-drug-law-1970`](https://cannabisfreedom.fyi/history/ecuador-drug-law-1970/); use only to target an Official Registry search | [Preprints.org manuscript (secondary)](https://preprints.org/manuscript/202309.1958) | Low |
| `se` · “NJA 1966” Supreme Court classification ruling (run subquestion sq7) | **NOT FOUND** in the 55 evidence items — consistent with the §3E rejection; do not chase without a primary citation | — none — | Rejected |
| `bt` corroboration: pre-1970s cannabis not treated as a drug; first arrest 1989 | **PRESENT** — supports §3E ([`bhutan-first-arrest-1989`](https://cannabisfreedom.fyi/history/bhutan-first-arrest-1989/)) | [Sensi Seeds: Cannabis in Bhutan (low)](https://sensiseeds.com/en/blog/countries/cannabis-in-bhutan-laws-use-history) | Corroboration only |

| 1961-03-18 · `mo` · Legislative Order No. 1488 replaces Schedule C (Order 1384, 1957) with updated narcotic schedule expressly including Cannabis (Indian Hemp) ★ | **NEW** — no 1961 `mo` entry (DB starts at [`macau-colonial-drug-controls-1962`](https://cannabisfreedom.fyi/history/macau-colonial-drug-controls-1962/)) — [UN E/NL-1962/59-61 (primary PDF)](https://digitallibrary.un.org/record/1297121/files/e-nl-1962-59-61-e.pdf) | Medium |
| 2017-01-27 (publ. 2016-12-28) · `mo` · Law 10/2016 tightens penalties; personal use 3 months–1 year ★ | **PRESENT** — [`macau-personal-use-penalties-2016`](https://cannabisfreedom.fyi/history/macau-personal-use-penalties-2016/) (in-force dating; verified in current tree, second pass) — corroboration: [AsianNabis Macao analysis](https://asiannabis.com/t/cannabis-law-in-macau-2026-table-i-c-narcotic-personal-use-penalties-and-the-2026-amendment/2026) | Present Primary: [Boletim Oficial — Lei n.º 10/2016](https://bo.dsaj.gov.mo/bo/i/2016/52/lei10.asp) · [Lei n.º 17/2009](https://bo.dsaj.gov.mo/bo/i/2009/32/lei17.asp). |
| 1903 · `rw` · Ordinance on smoking hemp (Belgian Congo/Ruanda-Urundi), repealed by Decree-Law 21/1977 ★ | **LEAD** — existence proved only by the 1977 repeal clause in [`rwanda-penal-code-1977`](https://cannabisfreedom.fyi/history/rwanda-penal-code-1977/); original in Belgian colonial archives (Archives africaines), exact date unknown | Low |
| 2018 · UN/WHO · ECDD 41st session formal cannabis review (CBD: no abuse potential); basis for 2020 CND vote ★ | **NEW** — no 2016–19 WHO/ECDD entry in DB; propose `who-ecdd-cannabis-review-2018` (verify session dates in WHO TRS report) — [WHO news release, 4 Dec 2020 (primary)](https://www.who.int/news/item/04-12-2020-un-commission-on-narcotic-drugs-reclassifies-cannabis-to-recognize-its-therapeutic-uses) | Medium |
| 2000 · `ad` · “Llei 1/2000” drug law (asserted in TinyFish gaps section without citation) ★ | **NOT FOUND (second pass)** — BOPA/MCA portal search surfaced no such law; operative instrument is the 2005 Criminal Code (in DB). Remove unless the BOPA catalogue proves otherwise — [BOPA/MCA portal (Law 12/2021 art. 82 example)](https://bopa.mca.ad/en/llei/12-2021/art-82) | Rejected pending catalogue proof |
| 1980 · `mh` · TTPI code lists cannabis Schedule I (≤1 oz $50 fine) ★ | **PRESENT** — [`marshall-islands-territorial-code-record-1980`](https://cannabisfreedom.fyi/history/marshall-islands-territorial-code-record-1980/) (TTPI disaggregation for `fm`/`pw`/`mp` is already covered by their 1974 acts in DB) | Present |
| 2015-09-07 · `es` · STS 484/2015: organised open-membership clubs exceed personal-use exception ★ | **PRESENT** — [`spain-supreme-court-clubs-2015`](https://cannabisfreedom.fyi/history/spain-supreme-court-clubs-2015/) (verify against CENDOJ primary at next touch) | Present |

Net effect on §3: firmly NEW dated candidates — Dominican Republic 1918 (primary DNCD source), Macao 1961
(★), WHO ECDD review 2018 (★) — plus LEADs (Macao 1957 schedule text, Law 10/2016 ★, Rwanda 1903 ★, Andorra 2000 ★,
Albania 56/2024, Ecuador phases). Estimates to retire because the dated entry already exists: Jordan 1937, Monaco
1918/1970. Everything else in the final report’s summary tables was confirmed PRESENT in the database (Bahrain
1955/1959/1973/2007/1984, Kuwait 1960, Nicaragua 1964, Haiti 2001, Somalia 1970, Jordan 1947/1955, Macao
1962/1965/1991/1999/2009, Croatia 2013/2015, North Macedonia 2016, Slovakia 1994/2021/2024, Iceland 1969/1974,
Faroe 2026, Comoros 1975/1978, Ethiopia 1942, Djibouti 1932, Liberia 1976, Cuba 1919/1979, Spain STS 484/2015 ★) —
the report’s “likely absent” framing overstates novelty wherever its only source is a cannabisfreedom.fyi page.

## Appendix C. Suggested predecessor/successor links for the 374 link-less articles

Generated 2026-12-23 (sixth pass) from the working tree. For each article in Appendix A,
the nearest same-country entries by date (predecessor ←, successor →) to link from it.
`—` = no same-country neighbour on that side. Regenerate with the method in §10.

- `ag`:
  - [`antigua-pardons-plan-2025`](https://cannabisfreedom.fyi/history/antigua-pardons-plan-2025/) ← antigua-public-smoking-fine-2024 · → antigua-public-smoking-enforcement-2026
  - [`antigua-rastafari-sacramental-authorizations-2023`](https://cannabisfreedom.fyi/history/antigua-rastafari-sacramental-authorizations-2023/) ← antigua-cannabis-act-2018 · → antigua-public-smoking-fine-2024
  - [`leeward-islands-dangerous-drugs-act-1937-antigua`](https://cannabisfreedom.fyi/history/leeward-islands-dangerous-drugs-act-1937-antigua/) ← — · → antigua-and-barbuda-single-convention-1993
- `al`:
  - [`albania-lazarat-operation-2014`](https://cannabisfreedom.fyi/history/albania-lazarat-operation-2014/) ← albania-record-seizures-2012 · → albania-medical-plan-2022
  - [`albania-no-licences-issued-2026`](https://cannabisfreedom.fyi/history/albania-no-licences-issued-2026/) ← albania-drug-aggravations-2026 · → albania-cannabis-register-2026
  - [`albania-penal-code-1928`](https://cannabisfreedom.fyi/history/albania-penal-code-1928/) ← — · → albania-drug-code-1952
- `ao`:
  - [`angola-liamba-debate-2018`](https://cannabisfreedom.fyi/history/angola-liamba-debate-2018/) ← angola-cannabis-widespread-2010 · → angola-cannabis-sentence-pardon-2023
  - [`angola-livingstone-observation-1857`](https://cannabisfreedom.fyi/history/angola-livingstone-observation-1857/) ← angola-bengo-hemp-plantation-1803 · → angola-portuguese-ban-1913
- `at`:
  - [`austria-grimault-cigarettes-import-ban-1882`](https://cannabisfreedom.fyi/history/austria-grimault-cigarettes-import-ban-1882/) ← — · → austria-hemp-cigarette-monopoly-clarification-1905
  - [`austria-hemp-cigarette-monopoly-clarification-1905`](https://cannabisfreedom.fyi/history/austria-hemp-cigarette-monopoly-clarification-1905/) ← austria-grimault-cigarettes-import-ban-1882 · → austria-trnkoczy-hemp-cigarettes-pharmacy-approval-1907
  - [`austria-narcotics-act-1998`](https://cannabisfreedom.fyi/history/austria-narcotics-act-1998/) ← austria-1988-convention-1997 · → austria-drug-cultivation-offence-2008
  - [`austria-therapy-2016`](https://cannabisfreedom.fyi/history/austria-therapy-2016/) ← austria-sativex-2012 · → austria-german-legalisation-debate-2022
  - [`austria-trnkoczy-hemp-cigarettes-pharmacy-approval-1907`](https://cannabisfreedom.fyi/history/austria-trnkoczy-hemp-cigarettes-pharmacy-approval-1907/) ← austria-hemp-cigarette-monopoly-clarification-1905 · → austria-geneva-convention-1928
- `au`:
  - [`australia-western-australia-cannabis-poison-schedule-1899`](https://cannabisfreedom.fyi/history/australia-western-australia-cannabis-poison-schedule-1899/) ← — · → australia-ban-1926
- `aw`:
  - [`aruba-cbd-supplement-exemption-withdrawn-2020`](https://cannabisfreedom.fyi/history/aruba-cbd-supplement-exemption-withdrawn-2020/) ← aruba-cbd-medicine-2019 · → aruba-medicinal-cannabis-bureau-2020
- `az`:
  - [`azerbaijan-small-cultivation-administrative-2001`](https://cannabisfreedom.fyi/history/azerbaijan-small-cultivation-administrative-2001/) ← azerbaijan-single-convention-1999 · → azerbaijan-drug-law-2005
- `bb`:
  - [`barbados-dangerous-drugs-act-1936`](https://cannabisfreedom.fyi/history/barbados-dangerous-drugs-act-1936/) ← — · → barbados-narcotic-drugs-act-1973
  - [`barbados-first-dispensary-2025`](https://cannabisfreedom.fyi/history/barbados-first-dispensary-2025/) ← barbados-fines-2021 · → barbados-ccj-small-dealing-sentence-2026
  - [`barbados-narcotic-drugs-act-1973`](https://cannabisfreedom.fyi/history/barbados-narcotic-drugs-act-1973/) ← barbados-dangerous-drugs-act-1936 · → barbados-single-convention-1976
- `be`:
  - [`belgium-law-2003`](https://cannabisfreedom.fyi/history/belgium-law-2003/) ← belgium-lowest-priority-1998 · → belgium-cannabis-registration-annulment-2004
- `bf`:
  - [`burkina-faso-health-code-drug-penalties-1994`](https://cannabisfreedom.fyi/history/burkina-faso-health-code-drug-penalties-1994/) ← burkina-faso-1988-convention-1992 · → burkina-faso-personal-drug-penalties-1996
  - [`burkina-faso-mainline-sheet-2025`](https://cannabisfreedom.fyi/history/burkina-faso-mainline-sheet-2025/) ← burkina-faso-drug-penalties-replaced-2018 · → burkina-faso-penal-code-2026
- `bg`:
  - [`bulgaria-personal-dose-abolished-2004`](https://cannabisfreedom.fyi/history/bulgaria-personal-dose-abolished-2004/) ← bulgaria-first-march-2003 · → bulgaria-penal-code-2006
  - [`bulgaria-resin-cultivation-ban-1925`](https://cannabisfreedom.fyi/history/bulgaria-resin-cultivation-ban-1925/) ← — · → bulgaria-single-convention-1968
- `bh`:
  - [`bahrain-decree-law-4-1973`](https://cannabisfreedom.fyi/history/bahrain-decree-law-4-1973/) ← bahrain-independence-1971 · → bahrain-drug-prison-minimum-1983
- `bj`:
  - [`benin-drug-law-1997`](https://cannabisfreedom.fyi/history/benin-drug-law-1997/) ← benin-1988-convention-1997 · → benin-penal-code-drug-offences-2018
- `bm`:
  - [`bermuda-adult-use-licensing-plan-2020`](https://cannabisfreedom.fyi/history/bermuda-adult-use-licensing-plan-2020/) ← bermuda-medical-consultation-2019 · → bermuda-cannabis-expungement-2021
  - [`bermuda-medical-consultation-2019`](https://cannabisfreedom.fyi/history/bermuda-medical-consultation-2019/) ← bermuda-hemp-exemption-2019 · → bermuda-adult-use-licensing-plan-2020
  - [`bermuda-medical-hemp-reform-timetable-2026`](https://cannabisfreedom.fyi/history/bermuda-medical-hemp-reform-timetable-2026/) ← bermuda-missing-weight-expungement-2023 · → bermuda-medical-cannabis-draft-2026
  - [`bermuda-warrantless-drug-search-powers-1966`](https://cannabisfreedom.fyi/history/bermuda-warrantless-drug-search-powers-1966/) ← bermuda-narcotics-squad-1961 · → bermuda-wooding-search-criticism-1969
- `bn`:
  - [`brunei-misuse-of-drugs-1978`](https://cannabisfreedom.fyi/history/brunei-misuse-of-drugs-1978/) ← — · → brunei-death-penalty-heroin-1982
- `br`:
  - [`brazil-pharmacy-products-2019`](https://cannabisfreedom.fyi/history/brazil-pharmacy-products-2019/) ← brazil-fact-federation-2019 · → brazil-apepi-authorised-2020
  - [`brazil-quebrando-o-tabu-2011`](https://cannabisfreedom.fyi/history/brazil-quebrando-o-tabu-2011/) ← brazil-conad-ayahuasca-2010 · → brazil-stf-marijuana-march-2011
  - [`brazil-supreme-court-2024`](https://cannabisfreedom.fyi/history/brazil-supreme-court-2024/) ← brazil-anvisa-research-cultivation-2022 · → brazil-stj-cultivation-compliance-2026
- `bs`:
  - [`bahamas-cannabis-act-2024`](https://cannabisfreedom.fyi/history/bahamas-cannabis-act-2024/) ← bahamas-1988-convention-1989 · → bahamas-cannabis-authority-commencement-2024
  - [`bahamas-indian-hemp-definition-1962`](https://cannabisfreedom.fyi/history/bahamas-indian-hemp-definition-1962/) ← bahamas-dangerous-drugs-1929 · → bahamas-single-convention-1975
- `bw`:
  - [`botswana-drug-driving-ban-planned-2026`](https://cannabisfreedom.fyi/history/botswana-drug-driving-ban-planned-2026/) ← botswana-industrial-cannabis-regulations-2026 · → botswana-commercial-hemp-rollout-2026
  - [`botswana-industrial-cannabis-regulations-2026`](https://cannabisfreedom.fyi/history/botswana-industrial-cannabis-regulations-2026/) ← botswana-low-level-possession-amendment-2025 · → botswana-drug-driving-ban-planned-2026
- `bz`:
  - [`belize-caye-caulker-referendum-2025`](https://cannabisfreedom.fyi/history/belize-caye-caulker-referendum-2025/) ← belize-legalisation-bill-shelved-2022 · → —
  - [`belize-decriminalisation-considered-2012`](https://cannabisfreedom.fyi/history/belize-decriminalisation-considered-2012/) ← belize-single-convention-2001 · → belize-eradication-2014
  - [`belize-eradication-1985`](https://cannabisfreedom.fyi/history/belize-eradication-1985/) ← belize-ganja-convictions-rise-1954 · → belize-1988-convention-1996
  - [`belize-legalisation-bill-shelved-2022`](https://cannabisfreedom.fyi/history/belize-legalisation-bill-shelved-2022/) ← belize-industrial-hemp-regulations-2019 · → belize-caye-caulker-referendum-2025
  - [`british-honduras-dangerous-drugs-1928`](https://cannabisfreedom.fyi/history/british-honduras-dangerous-drugs-1928/) ← — · → belize-ganja-convictions-rise-1954
- `ca`:
  - [`canada-industrial-hemp-regulations-1998`](https://cannabisfreedom.fyi/history/canada-industrial-hemp-regulations-1998/) ← canada-rebagliati-medal-1998 · → canada-wakeford-exemption-1999
- `cd`:
  - [`dr-congo-medical-2021`](https://cannabisfreedom.fyi/history/dr-congo-medical-2021/) ← dr-congo-public-health-medical-exception-2018 · → dr-congo-cannabis-licensing-order-2022
  - [`dr-congo-public-health-medical-exception-2018`](https://cannabisfreedom.fyi/history/dr-congo-public-health-medical-exception-2018/) ← dr-congo-1988-convention-2005 · → dr-congo-medical-2021
- `cg`:
  - [`congo-french-equatorial-africa-1926`](https://cannabisfreedom.fyi/history/congo-french-equatorial-africa-1926/) ← — · → congo-cannabis-cultivation-noted-1959
  - [`congo-senate-drug-law-debate-2025`](https://cannabisfreedom.fyi/history/congo-senate-drug-law-debate-2025/) ← congo-child-drug-protection-2010 · → congo-drug-law-2025
  - [`congo-three-city-drug-survey-2004`](https://cannabisfreedom.fyi/history/congo-three-city-drug-survey-2004/) ← congo-interministerial-drug-committee-1994 · → congo-single-convention-2004
- `ch`:
  - [`switzerland-medical-2022`](https://cannabisfreedom.fyi/history/switzerland-medical-2022/) ← switzerland-pilot-law-2021 · → switzerland-pilot-sales-2023
  - [`switzerland-pilot-sales-2023`](https://cannabisfreedom.fyi/history/switzerland-pilot-sales-2023/) ← switzerland-medical-2022 · → switzerland-possession-legal-2023
- `ci`:
  - [`cote-d-ivoire-1988-convention-1991`](https://cannabisfreedom.fyi/history/cote-d-ivoire-1988-convention-1991/) ← ivory-coast-drug-law-1988 · → ivory-coast-drug-law-2022
  - [`cote-d-ivoire-single-convention-1962`](https://cannabisfreedom.fyi/history/cote-d-ivoire-single-convention-1962/) ← french-west-africa-poisonous-substances-1926-ci · → cote-d-ivoire-single-convention-protocol-1973
  - [`cote-d-ivoire-single-convention-protocol-1973`](https://cannabisfreedom.fyi/history/cote-d-ivoire-single-convention-protocol-1973/) ← cote-d-ivoire-single-convention-1962 · → ivory-coast-drug-law-1988
  - [`ivory-coast-drug-law-1988`](https://cannabisfreedom.fyi/history/ivory-coast-drug-law-1988/) ← cote-d-ivoire-single-convention-protocol-1973 · → cote-d-ivoire-1988-convention-1991
- `cl`:
  - [`chile-narcotics-regulation-1936`](https://cannabisfreedom.fyi/history/chile-narcotics-regulation-1936/) ← chile-pharmacy-regulation-1905 · → chile-opium-convention-protocol-1946
- `cn`:
  - [`china-jirzankal-study-2019`](https://cannabisfreedom.fyi/history/china-jirzankal-study-2019/) ← china-heilongjiang-hemp-2017 · → china-cosmetics-hemp-ban-2021
- `co`:
  - [`colombia-twenty-plants-2015`](https://cannabisfreedom.fyi/history/colombia-twenty-plants-2015/) ← colombia-medical-bill-2014 · → colombia-medical-2016
- `cr`:
  - [`costa-rica-hemp-permits-2024`](https://cannabisfreedom.fyi/history/costa-rica-hemp-permits-2024/) ← costa-rica-medical-2022 · → costa-rica-recreational-bill-unconstitutional-2024
  - [`costa-rica-home-growing-ruling-2016`](https://cannabisfreedom.fyi/history/costa-rica-home-growing-ruling-2016/) ← costa-rica-law-9161-2013 · → costa-rica-medical-pilot-proposed-2019
  - [`costa-rica-law-9161-2013`](https://cannabisfreedom.fyi/history/costa-rica-law-9161-2013/) ← costa-rica-prosecutors-circular-2010 · → costa-rica-home-growing-ruling-2016
  - [`costa-rica-prosecutors-circular-2010`](https://cannabisfreedom.fyi/history/costa-rica-prosecutors-circular-2010/) ← costa-rica-law-8204-2001 · → costa-rica-law-9161-2013
  - [`costa-rica-recreational-bill-unconstitutional-2024`](https://cannabisfreedom.fyi/history/costa-rica-recreational-bill-unconstitutional-2024/) ← costa-rica-hemp-permits-2024 · → costa-rica-cannabis-applications-online-2026
- `cu`:
  - [`cuba-drug-penalties-code-1979`](https://cannabisfreedom.fyi/history/cuba-drug-penalties-code-1979/) ← cuba-single-convention-1962 · → cuba-possession-sentence-cut-1988
  - [`cuba-marijuana-survey-1949`](https://cannabisfreedom.fyi/history/cuba-marijuana-survey-1949/) ← cuba-gil-carballo-book-1937 · → cuba-rebel-territory-cannabis-ban-1958
  - [`cuba-rebel-territory-cannabis-ban-1958`](https://cannabisfreedom.fyi/history/cuba-rebel-territory-cannabis-ban-1958/) ← cuba-marijuana-survey-1949 · → cuba-single-convention-1962
- `cv`:
  - [`cabo-verde-cbd-cosmetics-circular-2024`](https://cannabisfreedom.fyi/history/cabo-verde-cbd-cosmetics-circular-2024/) ← cape-verde-constitutional-court-18-2023 · → —
  - [`cabo-verde-drug-law-1993`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-1993/) ← cabo-verde-licit-drug-market-1992 · → cabo-verde-drug-law-correction-1993
  - [`cabo-verde-drug-law-correction-1993`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-correction-1993/) ← cabo-verde-drug-law-1993 · → cabo-verde-1988-convention-1995
  - [`cabo-verde-drug-law-reform-vetoed-2020`](https://cannabisfreedom.fyi/history/cabo-verde-drug-law-reform-vetoed-2020/) ← cabo-verde-1988-convention-1995 · → cape-verde-constitutional-court-18-2023
  - [`cabo-verde-licit-drug-market-1992`](https://cannabisfreedom.fyi/history/cabo-verde-licit-drug-market-1992/) ← cabo-verde-single-convention-1990 · → cabo-verde-drug-law-1993
  - [`cape-verde-coconut-water-pipe-1672`](https://cannabisfreedom.fyi/history/cape-verde-coconut-water-pipe-1672/) ← — · → cv-first-restriction-estimate
  - [`cape-verde-constitutional-court-18-2023`](https://cannabisfreedom.fyi/history/cape-verde-constitutional-court-18-2023/) ← cabo-verde-drug-law-reform-vetoed-2020 · → cabo-verde-cbd-cosmetics-circular-2024
- `cw`:
  - [`curacao-first-drug-ordinance-1929`](https://cannabisfreedom.fyi/history/curacao-first-drug-ordinance-1929/) ← — · → curacao-replacement-opium-law-1964
  - [`curacao-medical-cannabis-bill-2019`](https://cannabisfreedom.fyi/history/curacao-medical-cannabis-bill-2019/) ← curacao-medical-cannabis-advice-2019 · → curacao-medical-cannabis-opposition-2023
  - [`curacao-medical-cannabis-opposition-2023`](https://cannabisfreedom.fyi/history/curacao-medical-cannabis-opposition-2023/) ← curacao-medical-cannabis-bill-2019 · → curacao-opium-exemptions-advice-2024
  - [`curacao-opium-exemptions-advice-2024`](https://cannabisfreedom.fyi/history/curacao-opium-exemptions-advice-2024/) ← curacao-medical-cannabis-opposition-2023 · → curacao-opium-ordinance-2024
- `cy`:
  - [`cyprus-dangerous-drugs-law-1925`](https://cannabisfreedom.fyi/history/cyprus-dangerous-drugs-law-1925/) ← — · → cyprus-dangerous-drugs-law-1956
  - [`cyprus-volt-regulation-proposal-2025`](https://cannabisfreedom.fyi/history/cyprus-volt-regulation-proposal-2025/) ← cyprus-hemp-definition-2024 · → —
- `de`:
  - [`germany-bromidia-prescription-advertising-rules-1907`](https://cannabisfreedom.fyi/history/germany-bromidia-prescription-advertising-rules-1907/) ← germany-hesse-cannabis-prescription-rules-1896 · → germany-opium-law-1920
  - [`germany-constitutional-court-1994`](https://cannabisfreedom.fyi/history/germany-constitutional-court-1994/) ← germany-1988-convention-1993 · → germany-schleswig-holstein-plan-1996
  - [`germany-darmstadt-cannabis-cigarette-warning-1886`](https://cannabisfreedom.fyi/history/germany-darmstadt-cannabis-cigarette-warning-1886/) ← germany-pharmacy-only-1872 · → germany-medicines-ordinance-1890
  - [`germany-hesse-cannabis-prescription-rules-1896`](https://cannabisfreedom.fyi/history/germany-hesse-cannabis-prescription-rules-1896/) ← germany-medicines-ordinance-1890 · → germany-bromidia-prescription-advertising-rules-1907
  - [`germany-medical-2017`](https://cannabisfreedom.fyi/history/germany-medical-2017/) ← germany-medical-cannabis-permit-ruling-2005 · → germany-two-pillar-plan-2023
  - [`germany-medicines-ordinance-1890`](https://cannabisfreedom.fyi/history/germany-medicines-ordinance-1890/) ← germany-darmstadt-cannabis-cigarette-warning-1886 · → germany-hesse-cannabis-prescription-rules-1896
- `dj`:
  - [`djibouti-cannabis-sentence-1971`](https://cannabisfreedom.fyi/history/djibouti-cannabis-sentence-1971/) ← djibouti-french-drug-law-1971 · → djibouti-drug-offenders-excluded-pardon-1984
  - [`djibouti-drug-offenders-excluded-pardon-1984`](https://cannabisfreedom.fyi/history/djibouti-drug-offenders-excluded-pardon-1984/) ← djibouti-cannabis-sentence-1971 · → djibouti-drug-treaty-approval-1992
  - [`djibouti-free-zone-drug-exclusion-2003`](https://cannabisfreedom.fyi/history/djibouti-free-zone-drug-exclusion-2003/) ← djibouti-single-convention-2001 · → —
  - [`djibouti-national-drug-committee-2000`](https://cannabisfreedom.fyi/history/djibouti-national-drug-committee-2000/) ← djibouti-penal-code-1995 · → djibouti-single-convention-2001
- `dm`:
  - [`dominica-1988-convention-1993`](https://cannabisfreedom.fyi/history/dominica-1988-convention-1993/) ← dominica-drugs-prevention-act-1988 · → dominica-single-convention-1993
  - [`dominica-cultivation-estimate-2011`](https://cannabisfreedom.fyi/history/dominica-cultivation-estimate-2011/) ← dominica-transit-route-seizures-1994 · → dominica-decriminalisation-2020
  - [`dominica-drugs-prevention-act-1988`](https://cannabisfreedom.fyi/history/dominica-drugs-prevention-act-1988/) ← leeward-islands-dangerous-drugs-act-1937-dominica · → dominica-1988-convention-1993
  - [`dominica-single-convention-1993`](https://cannabisfreedom.fyi/history/dominica-single-convention-1993/) ← dominica-1988-convention-1993 · → dominica-transit-route-seizures-1994
  - [`dominica-transit-route-seizures-1994`](https://cannabisfreedom.fyi/history/dominica-transit-route-seizures-1994/) ← dominica-single-convention-1993 · → dominica-cultivation-estimate-2011
  - [`leeward-islands-dangerous-drugs-act-1937-dominica`](https://cannabisfreedom.fyi/history/leeward-islands-dangerous-drugs-act-1937-dominica/) ← — · → dominica-drugs-prevention-act-1988
- `do`:
  - [`dominican-republic-1988-convention-1993`](https://cannabisfreedom.fyi/history/dominican-republic-1988-convention-1993/) ← dominican-republic-law-35-90-1990 · → dominican-republic-senate-users-bill-2026
  - [`dominican-republic-law-168-1975`](https://cannabisfreedom.fyi/history/dominican-republic-law-168-1975/) ← dominican-republic-single-convention-1972 · → dominican-republic-law-50-88-1988
  - [`dominican-republic-law-50-88-1988`](https://cannabisfreedom.fyi/history/dominican-republic-law-50-88-1988/) ← dominican-republic-law-168-1975 · → dominican-republic-law-35-90-1990
  - [`dominican-republic-opium-convention-protocol-1946`](https://cannabisfreedom.fyi/history/dominican-republic-opium-convention-protocol-1946/) ← do-first-restriction-estimate · → dominican-republic-single-convention-1972
  - [`dominican-republic-senate-users-bill-2026`](https://cannabisfreedom.fyi/history/dominican-republic-senate-users-bill-2026/) ← dominican-republic-1988-convention-1993 · → —
  - [`dominican-republic-single-convention-1972`](https://cannabisfreedom.fyi/history/dominican-republic-single-convention-1972/) ← dominican-republic-opium-convention-protocol-1946 · → dominican-republic-law-168-1975
- `dz`:
  - [`algeria-road-code-drug-driving-2026`](https://cannabisfreedom.fyi/history/algeria-road-code-drug-driving-2026/) ← algeria-law-25-03-2025 · → algeria-2025-cannabis-seizures
- `ec`:
  - [`ecuador-cannabis-initiative-2026`](https://cannabisfreedom.fyi/history/ecuador-cannabis-initiative-2026/) ← ecuador-solidarity-law-2025 · → —
- `ee`:
  - [`estonia-thirty-dose-proposal-2026`](https://cannabisfreedom.fyi/history/estonia-thirty-dose-proposal-2026/) ← estonia-eight-euro-fine-unit-2025 · → —
- `eg`:
  - [`egypt-caillard-regulation-proposal-1892`](https://cannabisfreedom.fyi/history/egypt-caillard-regulation-proposal-1892/) ← egypt-us-customs-hashish-agreement-1885 · → egypt-warnock-asylum-statistics-1895
  - [`egypt-cultivation-ban-1884`](https://cannabisfreedom.fyi/history/egypt-cultivation-ban-1884/) ← egypt-import-ban-1879 · → egypt-seized-hashish-export-sales-1884
  - [`egypt-destruction-order-1877`](https://cannabisfreedom.fyi/history/egypt-destruction-order-1877/) ← egypt-import-tax-1874 · → egypt-import-ban-1879
  - [`egypt-drug-law-1925`](https://cannabisfreedom.fyi/history/egypt-drug-law-1925/) ← egypt-hashish-traffic-report-1924 · → egypt-russell-hashish-report-1930
  - [`egypt-law-122-1989`](https://cannabisfreedom.fyi/history/egypt-law-122-1989/) ← egypt-single-convention-protocol-1974 · → egypt-1988-convention-1991
  - [`egypt-sinai-eradication-1994`](https://cannabisfreedom.fyi/history/egypt-sinai-eradication-1994/) ← egypt-1988-convention-1991 · → egypt-sohag-hashish-death-sentences-2026
- `er`:
  - [`eritrea-new-code-awaits-enforcement-2024`](https://cannabisfreedom.fyi/history/eritrea-new-code-awaits-enforcement-2024/) ← eritrea-penal-code-2015 · → —
  - [`eritrea-single-convention-2002`](https://cannabisfreedom.fyi/history/eritrea-single-convention-2002/) ← eritrea-psychotropics-convention-2002 · → eritrea-penal-code-2015
- `es`:
  - [`spain-hashish-controlled-1860`](https://cannabisfreedom.fyi/history/spain-hashish-controlled-1860/) ← — · → spain-first-restrictions-1929
  - [`spain-social-clubs-2001`](https://cannabisfreedom.fyi/history/spain-social-clubs-2001/) ← spain-catalonia-medical-motion-2001 · → spain-catalonia-sativex-2005
- `et`:
  - [`ethiopia-cannabis-investment-refused-2019`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-investment-refused-2019/) ← ethiopia-controlled-drug-prescriptions-2019 · → —
  - [`ethiopia-cannabis-pipes-1320`](https://cannabisfreedom.fyi/history/ethiopia-cannabis-pipes-1320/) ← — · → et-first-restriction-estimate
  - [`ethiopia-drug-permits-health-law-2010`](https://cannabisfreedom.fyi/history/ethiopia-drug-permits-health-law-2010/) ← ethiopia-criminal-code-2005 · → ethiopia-controlled-drug-prescriptions-2019
- `fi`:
  - [`finland-summary-fines-2001`](https://cannabisfreedom.fyi/history/finland-summary-fines-2001/) ← finland-drug-use-search-powers-2001 · → finland-medical-cannabis-permits-2006
- `fm`:
  - [`micronesia-cannabis-reaches-chuuk-1969`](https://cannabisfreedom.fyi/history/micronesia-cannabis-reaches-chuuk-1969/) ← micronesia-mandate-drug-rules-1930 · → micronesia-controlled-substances-act-1974
  - [`micronesia-chuuk-police-cannabis-1978`](https://cannabisfreedom.fyi/history/micronesia-chuuk-police-cannabis-1978/) ← micronesia-controlled-substances-act-1974 · → micronesia-criminal-code-1980
  - [`micronesia-drug-code-modernization-2024`](https://cannabisfreedom.fyi/history/micronesia-drug-code-modernization-2024/) ← micronesia-ehsa-cannabis-jurisdiction-2023 · → micronesia-trafficking-fine-bill-2026
  - [`micronesia-ehsa-cannabis-jurisdiction-2023`](https://cannabisfreedom.fyi/history/micronesia-ehsa-cannabis-jurisdiction-2023/) ← micronesia-trafficking-code-correction-2019 · → micronesia-drug-code-modernization-2024
  - [`micronesia-kosrae-paulino-1987`](https://cannabisfreedom.fyi/history/micronesia-kosrae-paulino-1987/) ← micronesia-chuuk-study-1985 · → micronesia-single-convention-1991
  - [`micronesia-mandate-drug-rules-1930`](https://cannabisfreedom.fyi/history/micronesia-mandate-drug-rules-1930/) ← fm-first-restriction-estimate · → micronesia-cannabis-reaches-chuuk-1969
  - [`micronesia-trafficking-code-correction-2019`](https://cannabisfreedom.fyi/history/micronesia-trafficking-code-correction-2019/) ← micronesia-1988-convention-2004 · → micronesia-ehsa-cannabis-jurisdiction-2023
  - [`micronesia-trafficking-fine-bill-2026`](https://cannabisfreedom.fyi/history/micronesia-trafficking-fine-bill-2026/) ← micronesia-drug-code-modernization-2024 · → —
- `fo`:
  - [`faroes-cannabis-flower-order-2019`](https://cannabisfreedom.fyi/history/faroes-cannabis-flower-order-2019/) ← faroes-medical-cannabis-bill-2019 · → faroes-drug-record-certificates-2021
  - [`faroes-drug-record-certificates-2021`](https://cannabisfreedom.fyi/history/faroes-drug-record-certificates-2021/) ← faroes-cannabis-flower-order-2019 · → faroes-police-cannabis-statistics-2025
  - [`faroes-euphoriant-substances-order-1956`](https://cannabisfreedom.fyi/history/faroes-euphoriant-substances-order-1956/) ← fo-first-restriction-estimate · → faroes-drug-sentencing-amendment-2014
  - [`faroes-medical-cannabis-bill-2019`](https://cannabisfreedom.fyi/history/faroes-medical-cannabis-bill-2019/) ← faroes-medical-cannabis-trial-2019 · → faroes-cannabis-flower-order-2019
  - [`faroes-police-cannabis-statistics-2025`](https://cannabisfreedom.fyi/history/faroes-police-cannabis-statistics-2025/) ← faroes-drug-record-certificates-2021 · → faroes-controlled-drug-regulations-2026
- `fr`:
  - [`france-cbd-flower-2022`](https://cannabisfreedom.fyi/history/france-cbd-flower-2022/) ← france-medical-experiment-2021 · → overseas-france-teen-cannabis-survey-2023
  - [`france-first-drug-law-1916`](https://cannabisfreedom.fyi/history/france-first-drug-law-1916/) ← france-paradis-artificiels-1860 · → france-poison-law-strengthened-1922
  - [`france-medical-ban-1953`](https://cannabisfreedom.fyi/history/france-medical-ban-1953/) ← france-paris-hashish-plots-1950 · → france-single-convention-1969
  - [`france-medicines-decree-2013`](https://cannabisfreedom.fyi/history/france-medicines-decree-2013/) ← france-loi-dati-2007 · → france-transaction-penale-2014
  - [`france-paradis-artificiels-1860`](https://cannabisfreedom.fyi/history/france-paradis-artificiels-1860/) ← france-hashish-cholera-treatment-1848 · → france-first-drug-law-1916
  - [`france-rabelais-pantagruelion-1546`](https://cannabisfreedom.fyi/history/france-rabelais-pantagruelion-1546/) ← — · → france-sacy-assassins-lecture-1809
  - [`france-use-criminalised-1970`](https://cannabisfreedom.fyi/history/france-use-criminalised-1970/) ← france-single-convention-1969 · → france-single-convention-protocol-1975
- `ga`:
  - [`gabon-drug-penalties-retained-2020`](https://cannabisfreedom.fyi/history/gabon-drug-penalties-retained-2020/) ← gabon-drug-penalties-rewritten-2019 · → gabon-police-cannabis-seizures-2025
  - [`gabon-police-cannabis-seizures-2025`](https://cannabisfreedom.fyi/history/gabon-police-cannabis-seizures-2025/) ← gabon-drug-penalties-retained-2020 · → —
- `gb`:
  - [`england-culpeper-hemp-herbal-1652`](https://cannabisfreedom.fyi/history/england-culpeper-hemp-herbal-1652/) ← england-hemp-mandate-1563 · → uk-burns-halloween-1786
  - [`uk-cams-trial-results-2003`](https://cannabisfreedom.fyi/history/uk-cams-trial-results-2003/) ← uk-lambeth-cannabis-warning-pilot-2001 · → uk-class-c-2004
  - [`uk-cultivation-offence-1964`](https://cannabisfreedom.fyi/history/uk-cultivation-offence-1964/) ← uk-marihuana-convictions-1956 · → uk-soma-times-advertisement-1967
  - [`uk-doctors-take-up-indian-hemp-1843`](https://cannabisfreedom.fyi/history/uk-doctors-take-up-indian-hemp-1843/) ← uk-burns-halloween-1786 · → uk-royal-physician-indian-hemp-1890
  - [`uk-london-drugs-commission-2025`](https://cannabisfreedom.fyi/history/uk-london-drugs-commission-2025/) ← uk-nice-cannabis-guidelines-2019 · → uk-commission-recommendations-rejected-2026
  - [`uk-medical-cannabis-2018`](https://cannabisfreedom.fyi/history/uk-medical-cannabis-2018/) ← uk-ms-society-herbal-cannabis-2017 · → uk-nice-cannabis-guidelines-2019
- `gd`:
  - [`grenada-bill-2021`](https://cannabisfreedom.fyi/history/grenada-bill-2021/) ← grenada-minister-rules-out-reform-2014 · → grenada-decriminalisation-2026
  - [`grenada-indian-ganja-introduction-1857`](https://cannabisfreedom.fyi/history/grenada-indian-ganja-introduction-1857/) ← — · → gd-first-restriction-estimate
- `gh`:
  - [`ghana-cannabis-licensing-launch-2026`](https://cannabisfreedom.fyi/history/ghana-cannabis-licensing-launch-2026/) ← ghana-licence-fee-lawsuit-2026 · → ghana-first-cultivation-licences-2026
- `gl`:
  - [`greenland-drug-law-competence-1992`](https://cannabisfreedom.fyi/history/greenland-drug-law-competence-1992/) ← gl-first-restriction-estimate · → greenland-hash-action-plan-proposal-2016
  - [`greenland-hash-action-plan-proposal-2016`](https://cannabisfreedom.fyi/history/greenland-hash-action-plan-proposal-2016/) ← greenland-drug-law-competence-1992 · → greenland-low-thc-parliament-2019
  - [`greenland-hash-prevention-response-2026`](https://cannabisfreedom.fyi/history/greenland-hash-prevention-response-2026/) ← greenland-legalisation-report-2024 · → —
  - [`greenland-legalisation-report-2024`](https://cannabisfreedom.fyi/history/greenland-legalisation-report-2024/) ← greenland-low-thc-distribution-2024 · → greenland-hash-prevention-response-2026
  - [`greenland-low-thc-parliament-2019`](https://cannabisfreedom.fyi/history/greenland-low-thc-parliament-2019/) ← greenland-hash-action-plan-proposal-2016 · → greenland-local-drug-law-2023
- `global`:
  - [`cross-cultural-cannabis-conference-1973`](https://cannabisfreedom.fyi/history/cross-cultural-cannabis-conference-1973/) ← un-single-convention-protocol-1972 · → cannabinoid-receptors-discovered-1988
- `gm`:
  - [`gambia-autonomous-drug-agency-2005`](https://cannabisfreedom.fyi/history/gambia-autonomous-drug-agency-2005/) ← gambia-drug-control-act-2003 · → gambia-death-penalty-abolished-2011
  - [`gambia-drug-strategy-rehabilitation-2019`](https://cannabisfreedom.fyi/history/gambia-drug-strategy-rehabilitation-2019/) ← gambia-first-offenders-2014 · → —
- `gn`:
  - [`guinea-drug-penalties-1998`](https://cannabisfreedom.fyi/history/guinea-drug-penalties-1998/) ← guinea-1988-convention-1990 · → guinea-penal-code-2016
  - [`guinea-mandingo-dictionary-diamba-1891`](https://cannabisfreedom.fyi/history/guinea-mandingo-dictionary-diamba-1891/) ← — · → french-west-africa-poisonous-substances-act-1916-gn
- `gq`:
  - [`equatorial-guinea-drug-decree-1993`](https://cannabisfreedom.fyi/history/equatorial-guinea-drug-decree-1993/) ← equatorial-guinea-getafe-arrests-1981 · → equatorial-guinea-open-use-2000
- `gr`:
  - [`greece-cultivation-ban-1920`](https://cannabisfreedom.fyi/history/greece-cultivation-ban-1920/) ← greece-athens-piraeus-hashish-order-renewal-1897 · → greece-asia-minor-refugees-1922
- `gw`:
  - [`guinea-bissau-drug-law-1993`](https://cannabisfreedom.fyi/history/guinea-bissau-drug-law-1993/) ← guinea-bissau-narcotics-law-1976 · → guinea-bissau-psychotropics-convention-1995
  - [`guinea-bissau-narcotics-law-1976`](https://cannabisfreedom.fyi/history/guinea-bissau-narcotics-law-1976/) ← gw-first-restriction-estimate · → guinea-bissau-drug-law-1993
- `gy`:
  - [`guyana-licensing-1861`](https://cannabisfreedom.fyi/history/guyana-licensing-1861/) ← — · → guyana-indian-hemp-ordinance-1913
  - [`guyana-no-jail-2022`](https://cannabisfreedom.fyi/history/guyana-no-jail-2022/) ← guyana-industrial-hemp-2022 · → —
- `hn`:
  - [`honduras-cultivation-proposal-2022`](https://cannabisfreedom.fyi/history/honduras-cultivation-proposal-2022/) ← honduras-penal-code-2020 · → —
  - [`honduras-draft-drug-law-2012`](https://cannabisfreedom.fyi/history/honduras-draft-drug-law-2012/) ← honduras-1988-convention-1991 · → honduras-penal-code-2020
  - [`honduras-penal-code-2020`](https://cannabisfreedom.fyi/history/honduras-penal-code-2020/) ← honduras-draft-drug-law-2012 · → honduras-cultivation-proposal-2022
- `hr`:
  - [`croatia-misdemeanour-2013`](https://cannabisfreedom.fyi/history/croatia-misdemeanour-2013/) ← croatia-code-guidelines-2009 · → croatia-hemp-stalk-2014
- `ht`:
  - [`haiti-narcotics-decree-1975`](https://cannabisfreedom.fyi/history/haiti-narcotics-decree-1975/) ← haiti-single-convention-protocol-1973 · → haiti-1988-convention-1995
  - [`haiti-prevalence-2011`](https://cannabisfreedom.fyi/history/haiti-prevalence-2011/) ← haiti-drug-law-2001 · → haiti-penal-code-drug-terms-2020
- `hu`:
  - [`hungary-criminal-code-2013`](https://cannabisfreedom.fyi/history/hungary-criminal-code-2013/) ← hungary-diversion-constitutional-ruling-2004 · → hungary-constitutional-amendment-2025
- `id`:
  - [`indonesia-fidelis-case-2017`](https://cannabisfreedom.fyi/history/indonesia-fidelis-case-2017/) ← indonesia-last-executions-2016 · → indonesia-medical-cannabis-ruling-2022
  - [`indonesia-rumphius-ambon-1741`](https://cannabisfreedom.fyi/history/indonesia-rumphius-ambon-1741/) ← — · → indonesia-boorsma-study-1918
- `in`:
  - [`india-baroda-hemp-monopoly-1892`](https://cannabisfreedom.fyi/history/india-baroda-hemp-monopoly-1892/) ← india-commons-ganja-question-1891 · → india-hemp-drugs-commission-appointed-1893
  - [`india-bhang-tax-1798`](https://cannabisfreedom.fyi/history/india-bhang-tax-1798/) ← india-bengal-ganja-licences-1793 · → india-oshaughnessy-cannabis-tincture-1839
  - [`india-jahangir-bang-sales-ban-1609`](https://cannabisfreedom.fyi/history/india-jahangir-bang-sales-ban-1609/) ← — · → india-bengal-ganja-licences-1793
  - [`india-oshaughnessy-cannabis-tincture-1839`](https://cannabisfreedom.fyi/history/india-oshaughnessy-cannabis-tincture-1839/) ← india-bhang-tax-1798 · → india-bengal-ganja-mahal-1854
- `ir`:
  - [`iran-cannabis-ban-1959`](https://cannabisfreedom.fyi/history/iran-cannabis-ban-1959/) ← iran-bang-public-use-penalty-1949 · → iran-single-convention-signed-1961
  - [`iran-death-penalty-1989`](https://cannabisfreedom.fyi/history/iran-death-penalty-1989/) ← iran-single-convention-ratified-1972 · → iran-1988-convention-1992
  - [`iran-tahmasp-bang-prohibition-1534`](https://cannabisfreedom.fyi/history/iran-tahmasp-bang-prohibition-1534/) ← — · → iran-penal-law-1926
- `it`:
  - [`italy-medical-2013`](https://cannabisfreedom.fyi/history/italy-medical-2013/) ← italy-racale-patient-club-2013 · → italy-sativex-authorisation-2013
- `jm`:
  - [`jamaica-first-herb-house-2018`](https://cannabisfreedom.fyi/history/jamaica-first-herb-house-2018/) ← jamaica-ganja-reform-2015 · → jamaica-ganja-shortage-2021
  - [`jamaica-ganja-vision-study-1975`](https://cannabisfreedom.fyi/history/jamaica-ganja-vision-study-1975/) ← jamaica-trafficking-bill-1974 · → jamaica-legalize-it-1976
  - [`jamaica-mandatory-prison-1941`](https://cannabisfreedom.fyi/history/jamaica-mandatory-prison-1941/) ← jamaica-pinnacle-founded-1940 · → jamaica-pinnacle-raid-1941
- `jp`:
  - [`japan-hemp-farms-1950`](https://cannabisfreedom.fyi/history/japan-hemp-farms-1950/) ← japan-cannabis-control-act-1948 · → japan-opium-convention-protocol-1952
  - [`japan-use-criminalised-2024`](https://cannabisfreedom.fyi/history/japan-use-criminalised-2024/) ← japan-epidiolex-trial-2024 · → japan-cbd-thc-residue-limits-2024
- `ke`:
  - [`kenya-hobley-bhang-customs-1902`](https://cannabisfreedom.fyi/history/kenya-hobley-bhang-customs-1902/) ← — · → kenya-commissioner-asks-for-ban-1908
- `km`:
  - [`comoros-drug-seizures-reported-2025`](https://cannabisfreedom.fyi/history/comoros-drug-seizures-reported-2025/) ← comoros-penal-code-2021 · → —
  - [`comoros-moheli-bubble-pipe-1626`](https://cannabisfreedom.fyi/history/comoros-moheli-bubble-pipe-1626/) ← — · → km-first-restriction-estimate
  - [`comoros-penal-code-1995`](https://cannabisfreedom.fyi/history/comoros-penal-code-1995/) ← comoros-ban-restored-1978 · → comoros-single-convention-2000
  - [`comoros-penal-code-2021`](https://cannabisfreedom.fyi/history/comoros-penal-code-2021/) ← comoros-single-convention-2000 · → comoros-drug-seizures-reported-2025
  - [`comoros-single-convention-2000`](https://cannabisfreedom.fyi/history/comoros-single-convention-2000/) ← comoros-penal-code-1995 · → comoros-penal-code-2021
- `kn`:
  - [`saint-kitts-56-grams-2020`](https://cannabisfreedom.fyi/history/saint-kitts-56-grams-2020/) ← saint-kitts-decriminalisation-2019 · → saint-kitts-cannabis-bill-2020
  - [`saint-kitts-cannabis-bill-2020`](https://cannabisfreedom.fyi/history/saint-kitts-cannabis-bill-2020/) ← saint-kitts-56-grams-2020 · → saint-kitts-medical-act-activated-2023
  - [`saint-kitts-freedom-of-conscience-2023`](https://cannabisfreedom.fyi/history/saint-kitts-freedom-of-conscience-2023/) ← saint-kitts-medical-act-activated-2023 · → saint-kitts-first-medicinal-licences-2026
  - [`st-kitts-dangerous-drugs-1937`](https://cannabisfreedom.fyi/history/st-kitts-dangerous-drugs-1937/) ← — · → saint-kitts-and-nevis-single-convention-1994
- `ky`:
  - [`cayman-cannabis-reform-consultation-2026`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-consultation-2026/) ← cayman-cannabis-reform-referral-2025 · → cayman-cannabis-reform-timetable-2026
  - [`cayman-cannabis-reform-referral-2025`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-referral-2025/) ← cayman-decriminalisation-referendum-2025 · → cayman-cannabis-reform-consultation-2026
  - [`cayman-cannabis-reform-timetable-2026`](https://cannabisfreedom.fyi/history/cayman-cannabis-reform-timetable-2026/) ← cayman-cannabis-reform-consultation-2026 · → —
  - [`cayman-decriminalisation-referendum-2025`](https://cannabisfreedom.fyi/history/cayman-decriminalisation-referendum-2025/) ← cayman-cronos-medical-oil-shipment-2017 · → cayman-cannabis-reform-referral-2025
  - [`cayman-drug-vehicle-forfeiture-1978`](https://cannabisfreedom.fyi/history/cayman-drug-vehicle-forfeiture-1978/) ← cayman-cannabis-penalties-1977 · → cayman-medical-extracts-2016
  - [`cayman-modern-drug-law-1973`](https://cannabisfreedom.fyi/history/cayman-modern-drug-law-1973/) ← ky-first-restriction-estimate · → cayman-cannabis-penalties-1977
- `lb`:
  - [`lebanon-narcotics-decree-1934`](https://cannabisfreedom.fyi/history/lebanon-narcotics-decree-1934/) ← lebanon-landowners-resist-destruction-1929 · → lebanon-cultivation-law-1946
- `lc`:
  - [`saint-lucia-cannabis-bill-consultation-2025`](https://cannabisfreedom.fyi/history/saint-lucia-cannabis-bill-consultation-2025/) ← saint-lucia-regulated-substances-authority-2023 · → saint-lucia-cannabis-bills-passed-2026
  - [`saint-lucia-dangerous-drugs-1926`](https://cannabisfreedom.fyi/history/saint-lucia-dangerous-drugs-1926/) ← — · → saint-lucia-dangerous-drugs-1938
  - [`saint-lucia-dangerous-drugs-1938`](https://cannabisfreedom.fyi/history/saint-lucia-dangerous-drugs-1938/) ← saint-lucia-dangerous-drugs-1926 · → saint-lucia-single-convention-1991
  - [`saint-lucia-home-growing-regulations-2021`](https://cannabisfreedom.fyi/history/saint-lucia-home-growing-regulations-2021/) ← saint-lucia-decriminalisation-2021 · → saint-lucia-regulated-substances-authority-2023
  - [`saint-lucia-local-supply-2011`](https://cannabisfreedom.fyi/history/saint-lucia-local-supply-2011/) ← saint-lucia-1988-convention-1995 · → saint-lucia-decriminalisation-2021
  - [`saint-lucia-regulated-substances-authority-2023`](https://cannabisfreedom.fyi/history/saint-lucia-regulated-substances-authority-2023/) ← saint-lucia-home-growing-regulations-2021 · → saint-lucia-cannabis-bill-consultation-2025
- `li`:
  - [`liechtenstein-narcotics-law-1983`](https://cannabisfreedom.fyi/history/liechtenstein-narcotics-law-1983/) ← liechtenstein-single-convention-1979 · → liechtenstein-treatment-deferral-1989
- `lr`:
  - [`liberia-congo-recaptive-diamba-smoking-1890`](https://cannabisfreedom.fyi/history/liberia-congo-recaptive-diamba-smoking-1890/) ← — · → lr-first-restriction-estimate
  - [`liberia-drug-law-bail-debate-2022`](https://cannabisfreedom.fyi/history/liberia-drug-law-bail-debate-2022/) ← liberia-controlled-drugs-act-2014 · → liberia-non-bailable-2023
- `ls`:
  - [`basutoland-penalties-1951`](https://cannabisfreedom.fyi/history/basutoland-penalties-1951/) ← basutoland-chiefs-ordered-to-destroy-cannabis-1945 · → basutoland-un-survey-1955
- `lt`:
  - [`lithuania-criminalisation-2017`](https://cannabisfreedom.fyi/history/lithuania-criminalisation-2017/) ← lithuania-legalisation-protests-2017 · → lithuania-decriminalisation-rejected-2018
- `lu`:
  - [`luxembourg-indian-hemp-controlled-1953`](https://cannabisfreedom.fyi/history/luxembourg-indian-hemp-controlled-1953/) ← luxembourg-opium-convention-protocol-1949 · → luxembourg-single-convention-1972
- `lv`:
  - [`latvia-hemp-revival-2009`](https://cannabisfreedom.fyi/history/latvia-hemp-revival-2009/) ← latvia-hemp-amendment-2007 · → latvia-decriminalisation-petition-2012
- `ma`:
  - [`morocco-hassan-regulations-1890`](https://cannabisfreedom.fyi/history/morocco-hassan-regulations-1890/) ← morocco-hassan-kif-ban-1888 · → morocco-monopolies-restored-1896
  - [`morocco-law-13-21-2021`](https://cannabisfreedom.fyi/history/morocco-law-13-21-2021/) ← morocco-who-cannabis-scheduling-2020 · → morocco-regulator-established-2022
- `md`:
  - [`moldova-drug-law-2026`](https://cannabisfreedom.fyi/history/moldova-drug-law-2026/) ← moldova-controlled-tables-warning-system-2026 · → moldova-drug-penalties-2026
- `mk`:
  - [`western-balkans-45-tonne-seizure-2026`](https://cannabisfreedom.fyi/history/western-balkans-45-tonne-seizure-2026/) ← north-macedonia-possession-exemption-upheld-2025 · → —
- `ml`:
  - [`mali-controlled-drug-prescriptions-1997`](https://cannabisfreedom.fyi/history/mali-controlled-drug-prescriptions-1997/) ← mali-1988-convention-1995 · → mali-drug-law-2001
  - [`mali-drug-office-powers-2013`](https://cannabisfreedom.fyi/history/mali-drug-office-powers-2013/) ← mali-drug-law-2001 · → mali-hemp-authorisation-2017
  - [`mali-hemp-authorisation-withdrawn-2020`](https://cannabisfreedom.fyi/history/mali-hemp-authorisation-withdrawn-2020/) ← mali-hemp-authorisation-2017 · → —
  - [`mali-single-convention-1964`](https://cannabisfreedom.fyi/history/mali-single-convention-1964/) ← french-west-africa-poisonous-substances-1926-ml · → mali-special-procedure-order-1972
  - [`mali-special-procedure-order-1972`](https://cannabisfreedom.fyi/history/mali-special-procedure-order-1972/) ← mali-single-convention-1964 · → mali-law-83-14-1983
- `mp`:
  - [`cnmi-anti-drug-abuse-act-1991`](https://cannabisfreedom.fyi/history/cnmi-anti-drug-abuse-act-1991/) ← cnmi-atalig-quarantine-search-1987 · → cnmi-forfeiture-fund-1997
  - [`cnmi-cannabis-drug-testing-2024`](https://cannabisfreedom.fyi/history/cnmi-cannabis-drug-testing-2024/) ← cnmi-producer-moratorium-2024 · → cnmi-cannabis-abtc-transition-2026
  - [`cnmi-first-cannabis-lounge-2021`](https://cannabisfreedom.fyi/history/cnmi-first-cannabis-lounge-2021/) ← cnmi-first-dispensary-2021 · → cnmi-producer-moratorium-2024
- `mt`:
  - [`malta-dangerous-drugs-1939`](https://cannabisfreedom.fyi/history/malta-dangerous-drugs-1939/) ← malta-hashish-to-tunisia-1895 · → malta-single-convention-1990
  - [`malta-depenalisation-2015`](https://cannabisfreedom.fyi/history/malta-depenalisation-2015/) ← malta-roundabout-plants-2014 · → malta-releaf-manifesto-2017
- `mu`:
  - [`mauritius-drug-bail-khoyratty-ruling-2006`](https://cannabisfreedom.fyi/history/mauritius-drug-bail-khoyratty-ruling-2006/) ← mauritius-dangerous-drugs-act-2000 · → mauritius-medical-and-diversion-2022
  - [`mauritius-medical-and-diversion-2022`](https://cannabisfreedom.fyi/history/mauritius-medical-and-diversion-2022/) ← mauritius-drug-bail-khoyratty-ruling-2006 · → mauritius-cannabis-reform-consultation-2026
- `mv`:
  - [`maldives-law-on-drugs-1977`](https://cannabisfreedom.fyi/history/maldives-law-on-drugs-1977/) ← maldives-independence-1965 · → maldives-life-imprisonment-1995
- `mw`:
  - [`malawi-dangerous-drugs-act-1956`](https://cannabisfreedom.fyi/history/malawi-dangerous-drugs-act-1956/) ← nyasaland-noxious-weeds-1936 · → malawi-single-convention-1965
  - [`malawi-local-chamba-2024`](https://cannabisfreedom.fyi/history/malawi-local-chamba-2024/) ← malawi-first-licences-2021 · → —
  - [`nyasaland-dangerous-drugs-1932`](https://cannabisfreedom.fyi/history/nyasaland-dangerous-drugs-1932/) ← — · → nyasaland-noxious-weeds-1936
  - [`nyasaland-noxious-weeds-1936`](https://cannabisfreedom.fyi/history/nyasaland-noxious-weeds-1936/) ← nyasaland-dangerous-drugs-1932 · → malawi-dangerous-drugs-act-1956
- `mx`:
  - [`mexico-operation-intercept-1969`](https://cannabisfreedom.fyi/history/mexico-operation-intercept-1969/) ← mexico-single-convention-1967 · → mexico-single-convention-protocol-1977
  - [`mexico-small-amounts-2009`](https://cannabisfreedom.fyi/history/mexico-small-amounts-2009/) ← mexico-organised-crime-law-1996 · → mexico-border-catapult-2011
  - [`mexico-supreme-court-2021`](https://cannabisfreedom.fyi/history/mexico-supreme-court-2021/) ← mexico-deputies-vote-2021 · → mexico-hemp-ruling-2021
- `my`:
  - [`malaya-dangerous-drugs-1952`](https://cannabisfreedom.fyi/history/malaya-dangerous-drugs-1952/) ← malaya-opium-chandu-proclamation-1946 · → malaysia-opium-convention-1958
- `mz`:
  - [`mozambique-delagoa-bay-bang-1798`](https://cannabisfreedom.fyi/history/mozambique-delagoa-bay-bang-1798/) ← mozambique-dos-santos-bangue-porridge-1609 · → mozambique-portaria-2054-1914
  - [`mozambique-nyusi-legalisation-studies-2024`](https://cannabisfreedom.fyi/history/mozambique-nyusi-legalisation-studies-2024/) ← mozambique-single-convention-1998 · → mozambique-maputo-declaration-cannabis-2026
- `na`:
  - [`namibia-dealing-presumption-upheld-2026`](https://cannabisfreedom.fyi/history/namibia-dealing-presumption-upheld-2026/) ← namibia-medical-growing-refused-2024 · → namibia-high-court-dismisses-challenge-2026
  - [`namibia-south-african-act-1971`](https://cannabisfreedom.fyi/history/namibia-south-african-act-1971/) ← na-first-restriction-estimate · → namibia-single-convention-1998
- `ng`:
  - [`nigeria-decree-20-1984`](https://cannabisfreedom.fyi/history/nigeria-decree-20-1984/) ← nigeria-indian-hemp-prison-amendment-1984 · → nigeria-ndlea-decree-1989
- `nl`:
  - [`netherlands-five-grams-1996`](https://cannabisfreedom.fyi/history/netherlands-five-grams-1996/) ← netherlands-1988-convention-1993 · → netherlands-medical-2003
  - [`netherlands-hashish-court-1972`](https://cannabisfreedom.fyi/history/netherlands-hashish-court-1972/) ← netherlands-baan-commission-1972 · → netherlands-ruigoord-saved-1973
- `no`:
  - [`norway-drug-reform-passed-2025`](https://cannabisfreedom.fyi/history/norway-drug-reform-passed-2025/) ← norway-reform-proposal-2025 · → —
- `np`:
  - [`nepal-italy-hemp-solidarity-project-2011`](https://cannabisfreedom.fyi/history/nepal-italy-hemp-solidarity-project-2011/) ← nepal-pashupati-distribution-ended-1995 · → nepal-medical-marijuana-society-2011
- `nr`:
  - [`nauru-cannabis-test-certificates-2021`](https://cannabisfreedom.fyi/history/nauru-cannabis-test-certificates-2021/) ← nauru-1988-convention-2012 · → nauru-drug-bail-ban-2022
  - [`nauru-drug-bail-ban-2022`](https://cannabisfreedom.fyi/history/nauru-drug-bail-ban-2022/) ← nauru-cannabis-test-certificates-2021 · → nauru-drug-penalties-raised-2024
  - [`nauru-medicinal-import-licences-2008`](https://cannabisfreedom.fyi/history/nauru-medicinal-import-licences-2008/) ← nauru-illicit-drugs-act-2004 · → nauru-1988-convention-2012
- `nz`:
  - [`new-zealand-brewing-cannabis-restrictions-1869`](https://cannabisfreedom.fyi/history/new-zealand-brewing-cannabis-restrictions-1869/) ← — · → new-zealand-dangerous-drugs-1927
- `pl`:
  - [`poland-hemp-act-2022`](https://cannabisfreedom.fyi/history/poland-hemp-act-2022/) ← poland-first-pharmacy-cannabis-2018 · → poland-telemedicine-restricted-2024
- `pr`:
  - [`puerto-rico-first-medical-dispensaries-2016`](https://cannabisfreedom.fyi/history/puerto-rico-first-medical-dispensaries-2016/) ← puerto-rico-medical-executive-order-2015 · → puerto-rico-medical-cannabis-law-2017
  - [`puerto-rico-medical-executive-order-2015`](https://cannabisfreedom.fyi/history/puerto-rico-medical-executive-order-2015/) ← puerto-rico-medical-bill-2013 · → puerto-rico-first-medical-dispensaries-2016
- `ps`:
  - [`palestine-dangerous-drugs-1936`](https://cannabisfreedom.fyi/history/palestine-dangerous-drugs-1936/) ← palestine-mandate-ordinance-1925 · → palestine-mandate-end-1948
  - [`palestine-mandate-ordinance-1925`](https://cannabisfreedom.fyi/history/palestine-mandate-ordinance-1925/) ← palestine-military-hashish-ban-1919 · → palestine-dangerous-drugs-1936
- `pt`:
  - [`portugal-cannabis-pharmacopoeia-approved-1876`](https://cannabisfreedom.fyi/history/portugal-cannabis-pharmacopoeia-approved-1876/) ← — · → portugal-first-drug-law-1926
- `pw`:
  - [`palau-compassionate-cannabis-bill-2021`](https://cannabisfreedom.fyi/history/palau-compassionate-cannabis-bill-2021/) ← palau-1988-convention-2019 · → palau-drug-law-2026
  - [`palau-drug-law-2026`](https://cannabisfreedom.fyi/history/palau-drug-law-2026/) ← palau-compassionate-cannabis-bill-2021 · → palau-thc-gummies-2026
  - [`palau-drug-penalties-1997`](https://cannabisfreedom.fyi/history/palau-drug-penalties-1997/) ← palau-cannabis-export-hearing-1988 · → palau-single-convention-1998
  - [`palau-substance-strategy-2007`](https://cannabisfreedom.fyi/history/palau-substance-strategy-2007/) ← palau-single-convention-1998 · → palau-1988-convention-2019
  - [`palau-thc-gummies-2026`](https://cannabisfreedom.fyi/history/palau-thc-gummies-2026/) ← palau-drug-law-2026 · → —
- `re`:
  - [`reunion-drug-trend-2025-2026`](https://cannabisfreedom.fyi/history/reunion-drug-trend-2025-2026/) ← reunion-ofdt-trend-2021-2022 · → —
  - [`reunion-malay-amale-crime-1830`](https://cannabisfreedom.fyi/history/reunion-malay-amale-crime-1830/) ← reunion-zamal-malagasy-roots-1729 · → reunion-youth-zamal-groups-1971
  - [`reunion-ofdt-trend-2021-2022`](https://cannabisfreedom.fyi/history/reunion-ofdt-trend-2021-2022/) ← reunion-youth-zamal-groups-1971 · → reunion-drug-trend-2025-2026
  - [`reunion-youth-zamal-groups-1971`](https://cannabisfreedom.fyi/history/reunion-youth-zamal-groups-1971/) ← reunion-malay-amale-crime-1830 · → reunion-ofdt-trend-2021-2022
  - [`reunion-zamal-malagasy-roots-1729`](https://cannabisfreedom.fyi/history/reunion-zamal-malagasy-roots-1729/) ← — · → reunion-malay-amale-crime-1830
- `ro`:
  - [`romania-three-gram-proposal-2023`](https://cannabisfreedom.fyi/history/romania-three-gram-proposal-2023/) ← romania-trafficking-sentences-raised-2023 · → romania-3-grams-rejected-2023
- `rs`:
  - [`serbia-new-criminal-code-2006`](https://cannabisfreedom.fyi/history/serbia-new-criminal-code-2006/) ← serbia-first-ganja-march-2005 · → serbia-personal-possession-offence-2009
  - [`serbia-yugoslav-code-1930`](https://cannabisfreedom.fyi/history/serbia-yugoslav-code-1930/) ← — · → yugoslavia-resin-cultivation-ban-1932-rs
- `ru`:
  - [`russia-cannabis-cigarettes-import-ban-reported-1878`](https://cannabisfreedom.fyi/history/russia-cannabis-cigarettes-import-ban-reported-1878/) ← — · → russia-soviet-narcomania-rules-1926
- `rw`:
  - [`rwanda-medical-cannabis-site-2025`](https://cannabisfreedom.fyi/history/rwanda-medical-cannabis-site-2025/) ← rwanda-sentencing-discretion-2023 · → —
  - [`rwanda-possession-clause-2019`](https://cannabisfreedom.fyi/history/rwanda-possession-clause-2019/) ← rwanda-cannabis-category-2019 · → rwanda-medical-2021
  - [`rwanda-sentencing-discretion-2023`](https://cannabisfreedom.fyi/history/rwanda-sentencing-discretion-2023/) ← rwanda-medical-2021 · → rwanda-medical-cannabis-site-2025
- `sa`:
  - [`saudi-arabia-first-anti-drug-law-1934`](https://cannabisfreedom.fyi/history/saudi-arabia-first-anti-drug-law-1934/) ← — · → saudi-arabia-1946-narcotics-protocol
- `sb`:
  - [`solomon-islands-dangerous-drugs-act-1941`](https://cannabisfreedom.fyi/history/solomon-islands-dangerous-drugs-act-1941/) ← — · → solomon-islands-dangerous-drugs-amendment-1949
  - [`solomon-islands-dangerous-drugs-bill-2026`](https://cannabisfreedom.fyi/history/solomon-islands-dangerous-drugs-bill-2026/) ← solomon-islands-methylamphetamine-rules-2025 · → —
- `sc`:
  - [`seychelles-cannabis-extract-preparations-1949`](https://cannabisfreedom.fyi/history/seychelles-cannabis-extract-preparations-1949/) ← seychelles-dangerous-drugs-ordinance-1935 · → seychelles-cannabis-search-powers-1982
  - [`seychelles-drug-sentence-review-2016`](https://cannabisfreedom.fyi/history/seychelles-drug-sentence-review-2016/) ← seychelles-misuse-of-drugs-2016 · → seychelles-ah-kong-suspended-sentence-2016
  - [`seychelles-geers-medical-rules-appeal-2019`](https://cannabisfreedom.fyi/history/seychelles-geers-medical-rules-appeal-2019/) ← seychelles-volcere-medical-rules-2019 · → seychelles-medical-2020
  - [`seychelles-kanabis-association-sentencing-2023`](https://cannabisfreedom.fyi/history/seychelles-kanabis-association-sentencing-2023/) ← seychelles-medical-2020 · → seychelles-drug-enforcement-agency-2026
  - [`seychelles-misuse-of-drugs-act-1990`](https://cannabisfreedom.fyi/history/seychelles-misuse-of-drugs-act-1990/) ← seychelles-cannabis-search-powers-1982 · → seychelles-single-convention-1992
  - [`seychelles-misuse-of-drugs-commencement-1995`](https://cannabisfreedom.fyi/history/seychelles-misuse-of-drugs-commencement-1995/) ← seychelles-single-convention-1992 · → seychelles-misuse-of-drugs-2016
- `sd`:
  - [`sudan-narcotics-act-1994`](https://cannabisfreedom.fyi/history/sudan-narcotics-act-1994/) ← sudan-single-convention-protocol-1994 · → sudan-radom-rice-appeal-2016
- `se`:
  - [`sweden-aggravated-drug-offences-prison-1933`](https://cannabisfreedom.fyi/history/sweden-aggravated-drug-offences-prison-1933/) ← sweden-narcotics-decree-1930 · → sweden-opium-convention-protocol-1947
  - [`sweden-indian-hemp-sales-control-1876`](https://cannabisfreedom.fyi/history/sweden-indian-hemp-sales-control-1876/) ← — · → sweden-narcotics-decree-1930
  - [`sweden-medieval-hemp-textiles-study-2013`](https://cannabisfreedom.fyi/history/sweden-medieval-hemp-textiles-study-2013/) ← sweden-sativex-2011 · → sweden-thorn-judgment-2018
  - [`sweden-sativex-2011`](https://cannabisfreedom.fyi/history/sweden-sativex-2011/) ← sweden-ms-patient-jailed-2008 · → sweden-medieval-hemp-textiles-study-2013
- `si`:
  - [`slovenia-referendum-2024`](https://cannabisfreedom.fyi/history/slovenia-referendum-2024/) ← slovenia-forensic-self-medication-products-2016 · → slovenia-cannabinoid-prescribing-report-2025
- `sk`:
  - [`slovakia-criminal-code-dose-categories-2006`](https://cannabisfreedom.fyi/history/slovakia-criminal-code-dose-categories-2006/) ← slovakia-possession-crime-1994 · → slovakia-fico-proposal-2012
- `sl`:
  - [`sierra-leone-drugs-commencement-amendment-2008`](https://cannabisfreedom.fyi/history/sierra-leone-drugs-commencement-amendment-2008/) ← sierra-leone-drugs-control-act-2008 · → sierra-leone-cannabis-kush-remand-2023
  - [`sierra-leone-seamen-regional-trafficking-1938`](https://cannabisfreedom.fyi/history/sierra-leone-seamen-regional-trafficking-1938/) ← sierra-leone-diamba-official-report-1933 · → sierra-leone-single-convention-1994
- `sm`:
  - [`san-marino-narcotics-additions-1988`](https://cannabisfreedom.fyi/history/san-marino-narcotics-additions-1988/) ← san-marino-drug-schedule-1981 · → san-marino-narcotics-law-1988
- `sn`:
  - [`senegal-code-des-drogues-1997`](https://cannabisfreedom.fyi/history/senegal-code-des-drogues-1997/) ← senegal-1988-convention-1989 · → senegal-incb-mission-cultivation-2000
  - [`senegal-single-convention-1964`](https://cannabisfreedom.fyi/history/senegal-single-convention-1964/) ← senegal-yamba-clinical-study-1962 · → senegal-single-convention-protocol-1974
  - [`senegal-single-convention-protocol-1974`](https://cannabisfreedom.fyi/history/senegal-single-convention-protocol-1974/) ← senegal-single-convention-1964 · → senegal-trafficking-amendment-adopted-1987
  - [`senegal-trafficking-amendment-adopted-1987`](https://cannabisfreedom.fyi/history/senegal-trafficking-amendment-adopted-1987/) ← senegal-single-convention-protocol-1974 · → senegal-1988-convention-1989
  - [`senegal-trafficking-law-2007`](https://cannabisfreedom.fyi/history/senegal-trafficking-law-2007/) ← senegal-incb-mission-cultivation-2000 · → senegal-cannabis-seizures-2025
  - [`senegal-yamba-clinical-study-1962`](https://cannabisfreedom.fyi/history/senegal-yamba-clinical-study-1962/) ← french-west-africa-poisonous-substances-1926-sn · → senegal-single-convention-1964
- `so`:
  - [`somalia-drug-offences-decree-1984`](https://cannabisfreedom.fyi/history/somalia-drug-offences-decree-1984/) ← somalia-cannabis-schedule-1970 · → somalia-drug-offences-conversion-1984
  - [`somalia-narcotics-law-1970`](https://cannabisfreedom.fyi/history/somalia-narcotics-law-1970/) ← somalia-penal-code-drug-offences-1964 · → somalia-cannabis-schedule-1970
- `sr`:
  - [`suriname-ganja-import-ban-1918`](https://cannabisfreedom.fyi/history/suriname-ganja-import-ban-1918/) ← suriname-opium-law-1908 · → suriname-ganja-petition-1921
  - [`suriname-narcotics-act-1998`](https://cannabisfreedom.fyi/history/suriname-narcotics-act-1998/) ← suriname-transshipment-1996 · → suriname-cultivation-1998
  - [`suriname-opium-ganja-convictions-1922`](https://cannabisfreedom.fyi/history/suriname-opium-ganja-convictions-1922/) ← suriname-ganja-petition-1921 · → suriname-opium-order-1955
- `ss`:
  - [`south-sudan-juba-raids-2026`](https://cannabisfreedom.fyi/history/south-sudan-juba-raids-2026/) ← south-sudan-1988-convention-2023 · → —
  - [`south-sudan-penal-code-2008`](https://cannabisfreedom.fyi/history/south-sudan-penal-code-2008/) ← south-sudan-ban-1924 · → south-sudan-1988-convention-2023
- `st`:
  - [`sao-tome-overlapping-drug-laws-2012`](https://cannabisfreedom.fyi/history/sao-tome-overlapping-drug-laws-2012/) ← sao-tome-and-principe-single-convention-1996 · → sao-tome-penal-code-2012
- `sv`:
  - [`el-salvador-drug-law-1991`](https://cannabisfreedom.fyi/history/el-salvador-drug-law-1991/) ← sv-first-restriction-estimate · → el-salvador-1988-convention-1993
  - [`el-salvador-drug-law-2003`](https://cannabisfreedom.fyi/history/el-salvador-drug-law-2003/) ← el-salvador-single-convention-1998 · → el-salvador-personal-use-possession-2012
- `sx`:
  - [`sint-maarten-cannabis-framework-hearing-2026`](https://cannabisfreedom.fyi/history/sint-maarten-cannabis-framework-hearing-2026/) ← sint-maarten-cannabis-committee-2024 · → sint-maarten-pm-cannabis-caution-2026
  - [`sint-maarten-health-review-cannabis-2026`](https://cannabisfreedom.fyi/history/sint-maarten-health-review-cannabis-2026/) ← sint-maarten-pm-cannabis-caution-2026 · → —
  - [`sint-maarten-pm-cannabis-caution-2026`](https://cannabisfreedom.fyi/history/sint-maarten-pm-cannabis-caution-2026/) ← sint-maarten-cannabis-framework-hearing-2026 · → sint-maarten-health-review-cannabis-2026
- `sz`:
  - [`swaziland-magagula-sentencing-1989`](https://cannabisfreedom.fyi/history/swaziland-magagula-sentencing-1989/) ← swaziland-phiri-sentencing-1986 · → eswatini-1988-convention-1995
  - [`swaziland-penalty-increase-1976`](https://cannabisfreedom.fyi/history/swaziland-penalty-increase-1976/) ← swaziland-independence-drug-law-1968 · → swaziland-phiri-sentencing-1986
  - [`swaziland-phiri-sentencing-1986`](https://cannabisfreedom.fyi/history/swaziland-phiri-sentencing-1986/) ← swaziland-penalty-increase-1976 · → swaziland-magagula-sentencing-1989
- `td`:
  - [`chad-convicted-drug-users-confinement-2017`](https://cannabisfreedom.fyi/history/chad-convicted-drug-users-confinement-2017/) ← chad-pharmacy-drug-penalties-2000 · → chad-drug-law-2017
  - [`chad-french-equatorial-africa-1926`](https://cannabisfreedom.fyi/history/chad-french-equatorial-africa-1926/) ← — · → chad-single-convention-1963
- `tg`:
  - [`togo-1988-convention-1990`](https://cannabisfreedom.fyi/history/togo-1988-convention-1990/) ← togo-single-convention-protocol-1976 · → togo-drug-law-1998
  - [`togo-single-convention-1963`](https://cannabisfreedom.fyi/history/togo-single-convention-1963/) ← tg-first-restriction-estimate · → togo-psychotropics-convention-1976
  - [`togo-single-convention-protocol-1976`](https://cannabisfreedom.fyi/history/togo-single-convention-protocol-1976/) ← togo-psychotropics-convention-1976 · → togo-1988-convention-1990
- `th`:
  - [`thailand-cannabis-act-1935`](https://cannabisfreedom.fyi/history/thailand-cannabis-act-1935/) ← — · → thailand-opium-convention-protocol-1947
- `tn`:
  - [`tunisia-hemp-decree-1884`](https://cannabisfreedom.fyi/history/tunisia-hemp-decree-1884/) ← tunisia-cultivation-ban-1875 · → tunisia-takrouri-monopoly-1890
  - [`tunisia-kef-sentences-reduced-2021`](https://cannabisfreedom.fyi/history/tunisia-kef-sentences-reduced-2021/) ← tunisia-kef-30-year-sentences-2021 · → tunisia-law-52-rewrite-committee-2025
- `to`:
  - [`tonga-cannabis-reclassified-class-b-2012`](https://cannabisfreedom.fyi/history/tonga-cannabis-reclassified-class-b-2012/) ← tonga-illicit-drugs-control-act-2003 · → tonga-national-illicit-drugs-policy-2019
  - [`tonga-death-penalty-debate-2024`](https://cannabisfreedom.fyi/history/tonga-death-penalty-debate-2024/) ← tonga-illicit-drugs-amendment-2020 · → tonga-prison-drug-convictions-2026
  - [`tonga-drugs-poisons-act-1930`](https://cannabisfreedom.fyi/history/tonga-drugs-poisons-act-1930/) ← — · → tonga-single-convention-1973
  - [`tonga-illicit-drugs-control-act-2003`](https://cannabisfreedom.fyi/history/tonga-illicit-drugs-control-act-2003/) ← tonga-1988-convention-1996 · → tonga-cannabis-reclassified-class-b-2012
  - [`tonga-national-illicit-drugs-policy-2019`](https://cannabisfreedom.fyi/history/tonga-national-illicit-drugs-policy-2019/) ← tonga-cannabis-reclassified-class-b-2012 · → tonga-illicit-drugs-amendment-2020
  - [`tonga-prison-drug-convictions-2026`](https://cannabisfreedom.fyi/history/tonga-prison-drug-convictions-2026/) ← tonga-death-penalty-debate-2024 · → —
- `tt`:
  - [`trinidad-cannabis-control-act-2022`](https://cannabisfreedom.fyi/history/trinidad-cannabis-control-act-2022/) ← trinidad-decriminalisation-2019 · → trinidad-age-limit-bill-2026
- `tv`:
  - [`tuvalu-drug-fine-increase-2010`](https://cannabisfreedom.fyi/history/tuvalu-drug-fine-increase-2010/) ← ellice-islands-dangerous-drugs-1948 · → tuvalu-youth-cannabis-report-2012
  - [`tuvalu-youth-cannabis-report-2012`](https://cannabisfreedom.fyi/history/tuvalu-youth-cannabis-report-2012/) ← tuvalu-drug-fine-increase-2010 · → tuvalu-drug-amendment-2025
- `tw`:
  - [`taiwan-narcotics-revision-1992`](https://cannabisfreedom.fyi/history/taiwan-narcotics-revision-1992/) ← taiwan-voluntary-treatment-1973 · → taiwan-narcotics-act-rewritten-1998
- `tz`:
  - [`tanganyika-dangerous-drugs-ordinance-1935`](https://cannabisfreedom.fyi/history/tanganyika-dangerous-drugs-ordinance-1935/) ← tanganyika-noxious-plants-ban-1926 · → tanzania-weed-seeds-order-1976
  - [`tanganyika-noxious-plants-ban-1926`](https://cannabisfreedom.fyi/history/tanganyika-noxious-plants-ban-1926/) ← tanganyika-cannabis-import-ban-1924 · → tanganyika-dangerous-drugs-ordinance-1935
  - [`tanzania-nyamwezi-evening-smoking-1859`](https://cannabisfreedom.fyi/history/tanzania-nyamwezi-evening-smoking-1859/) ← zanzibar-bhang-mention-1722 · → tanganyika-cannabis-import-ban-1924
  - [`tanzania-seed-possession-law-2026`](https://cannabisfreedom.fyi/history/tanzania-seed-possession-law-2026/) ← tanzania-trafficking-tiers-2026 · → —
- `ug`:
  - [`uganda-court-nullifies-act-2023`](https://cannabisfreedom.fyi/history/uganda-court-nullifies-act-2023/) ← uganda-export-approved-2020 · → uganda-narcotics-act-2024
- `us`:
  - [`us-california-research-panel-1989`](https://cannabisfreedom.fyi/history/us-california-research-panel-1989/) ← us-anti-drug-abuse-act-1988 · → us-riley-helicopter-cannabis-surveillance-1989
  - [`us-chicago-marijuana-raids-1929`](https://cannabisfreedom.fyi/history/us-chicago-marijuana-raids-1929/) ← us-narcotic-farms-act-1929 · → us-sheppard-bill-1929
  - [`us-hemp-paper-bulletin-1916`](https://cannabisfreedom.fyi/history/us-hemp-paper-bulletin-1916/) ← us-locoed-weed-headline-1915 · → us-colorado-ban-1917
  - [`us-kurth-ranch-1994`](https://cannabisfreedom.fyi/history/us-kurth-ranch-1994/) ← us-willie-nelson-norml-cochair-1994 · → us-vernonia-drug-testing-1995
  - [`us-narcotic-control-act-1956`](https://cannabisfreedom.fyi/history/us-narcotic-control-act-1956/) ← us-daniel-subcommittee-1955 · → us-ginsberg-cannabis-demonstration-1965
  - [`us-nebraska-medical-supply-chain-delay-2026`](https://cannabisfreedom.fyi/history/us-nebraska-medical-supply-chain-delay-2026/) ← us-kentucky-medical-all-regions-2026 · → missouri-low-thc-genetics-variance-2026
  - [`us-pure-food-and-drug-act-1906`](https://cannabisfreedom.fyi/history/us-pure-food-and-drug-act-1906/) ← us-bromidia-trademark-injunction-1891 · → us-wright-cannabis-bill-1910
  - [`us-schlichten-fibre-patent-1919`](https://cannabisfreedom.fyi/history/us-schlichten-fibre-patent-1919/) ← us-texas-narcotics-law-1919 · → us-louisiana-dowling-warning-1920
  - [`us-siler-report-1933`](https://cannabisfreedom.fyi/history/us-siler-report-1933/) ← us-uniform-state-narcotic-act-1932 · → us-licata-murders-1933
  - [`us-vermont-civil-possession-2013`](https://cannabisfreedom.fyi/history/us-vermont-civil-possession-2013/) ← us-pew-legalisation-majority-2013 · → us-weed-documentary-2013
  - [`us-water-pipe-patent-1980`](https://cannabisfreedom.fyi/history/us-water-pipe-patent-1980/) ← us-up-in-smoke-1978 · → us-alliance-cannabis-therapeutics-1980
- `vc`:
  - [`saint-vincent-dangerous-drugs-1937`](https://cannabisfreedom.fyi/history/saint-vincent-dangerous-drugs-1937/) ← — · → saint-vincent-commercial-cultivation-1970s
  - [`saint-vincent-first-pharmacy-2020`](https://cannabisfreedom.fyi/history/saint-vincent-first-pharmacy-2020/) ← saint-vincent-decriminalisation-2018 · → saint-vincent-first-export-2022
  - [`saint-vincent-religious-bill-dropped-2018`](https://cannabisfreedom.fyi/history/saint-vincent-religious-bill-dropped-2018/) ← saint-vincent-market-split-2010 · → saint-vincent-medical-2018
  - [`saint-vincent-vincy-pac-2009`](https://cannabisfreedom.fyi/history/saint-vincent-vincy-pac-2009/) ← saint-vincent-penalties-raised-2008 · → saint-vincent-market-split-2010
- `vg`:
  - [`bvi-cannabis-bills-held-2020`](https://cannabisfreedom.fyi/history/bvi-cannabis-bills-held-2020/) ← bvi-cannabis-expungement-bill-2020 · → bvi-medical-cannabis-way-forward-2023
  - [`bvi-medical-cannabis-way-forward-2023`](https://cannabisfreedom.fyi/history/bvi-medical-cannabis-way-forward-2023/) ← bvi-cannabis-bills-held-2020 · → —
  - [`bvi-trafficking-vehicle-forfeiture-1996`](https://cannabisfreedom.fyi/history/bvi-trafficking-vehicle-forfeiture-1996/) ← bvi-possession-rewrite-1995 · → bvi-cannabis-possession-fine-2015
- `vi`:
  - [`us-virgin-islands-marihuana-tax-act-1937`](https://cannabisfreedom.fyi/history/us-virgin-islands-marihuana-tax-act-1937/) ← — · → usvi-tax-administration-delegation-1951
- `vu`:
  - [`new-hebrides-dangerous-drugs-1939`](https://cannabisfreedom.fyi/history/new-hebrides-dangerous-drugs-1939/) ← — · → vanuatu-drug-penalty-ceiling-1989
  - [`vanuatu-cannabis-banking-vote-2025`](https://cannabisfreedom.fyi/history/vanuatu-cannabis-banking-vote-2025/) ← vanuatu-export-cannabis-rules-signed-2023 · → vanuatu-marijuana-remains-illegal-2026
  - [`vanuatu-marijuana-remains-illegal-2026`](https://cannabisfreedom.fyi/history/vanuatu-marijuana-remains-illegal-2026/) ← vanuatu-cannabis-banking-vote-2025 · → vanuatu-cannabis-coordinator-2026
  - [`vanuatu-medical-industry-2018`](https://cannabisfreedom.fyi/history/vanuatu-medical-industry-2018/) ← vanuatu-cannabis-sentencing-guidelines-2013 · → vanuatu-hemp-cannabis-act-2021
  - [`vanuatu-travellers-medicine-exemption-2005`](https://cannabisfreedom.fyi/history/vanuatu-travellers-medicine-exemption-2005/) ← vanuatu-drug-penalty-ceiling-1989 · → vanuatu-1988-convention-2006
- `ws`:
  - [`samoa-narcotics-act-1967`](https://cannabisfreedom.fyi/history/samoa-narcotics-act-1967/) ← — · → samoa-stehlin-1993
- `xk`:
  - [`kosovo-cannabis-reform-opinion-2019`](https://cannabisfreedom.fyi/history/kosovo-cannabis-reform-opinion-2019/) ← kosovo-criminal-code-2019 · → kosovo-drug-strategy-2024
- `xn`:
  - [`northern-cyprus-drug-treatment-option-2016`](https://cannabisfreedom.fyi/history/northern-cyprus-drug-treatment-option-2016/) ← northern-cyprus-drug-sentencing-appeal-2015 · → northern-cyprus-treatment-obstacles-2017
- `ye`:
  - [`yemen-aden-cannabis-trade-ban-1942`](https://cannabisfreedom.fyi/history/yemen-aden-cannabis-trade-ban-1942/) ← ye-first-restriction-estimate · → yemen-aden-hemp-preparations-1947
- `zm`:
  - [`zambia-cannabis-act-2021`](https://cannabisfreedom.fyi/history/zambia-cannabis-act-2021/) ← zambia-medical-export-2019 · → zambia-industrial-hemp-commencement-2025
  - [`zambia-penalty-increase-1985`](https://cannabisfreedom.fyi/history/zambia-penalty-increase-1985/) ← zambia-dangerous-drugs-regulations-1971 · → zambia-1988-convention-1993
- `zw`:
  - [`zimbabwe-permits-unused-2022`](https://cannabisfreedom.fyi/history/zimbabwe-permits-unused-2022/) ← zimbabwe-cbd-medicine-applications-2022 · → zimbabwe-hemp-one-percent-2023
  - [`zimbabwe-pipe-bowls-1200`](https://cannabisfreedom.fyi/history/zimbabwe-pipe-bowls-1200/) ← — · → zw-first-restriction-estimate
