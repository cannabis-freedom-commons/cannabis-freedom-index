# History remaining gaps — seventh-pass retrievals and archive actions

**Date:** 2026-12-23 · **Status:** research only, nothing promoted to production data and
nothing committed. Companion to [history-missing-items-and-links-2026-12-23.md](./history-missing-items-and-links-2026-12-23.md)
(passes 1–6: audit, landmarks, estimates, late starts, link backlog). This file continues the
research: seventh-pass web retrievals on the residue, the exact archive actions that remain,
and a verified promotion-ready register (§3).

**Link convention.** Entry ids link to live pages (`https://cannabisfreedom.fyi/history/<id>/`);
proposed ids have no live link by design. Every candidate carries at least one source URL to
open first. All 39 register slots in §3 were DB-probed 2026-12-23 and **re-probed after the
`552fd3c5` history commit the same day — still absent** (§4). Snapshot drift since the
companion file: 4,215 → 4,214 entries; everything else identical.

## 1. Seventh-pass retrievals (what the web gave up this time)

- **El Salvador (`sv`) Feb 1939 — still not retrieved, route narrowed.** The *Diario Oficial*
  digital archive (1847–2002, Imprenta Nacional) is the search target; HathiTrust holds only
  v. 75 (Jul–Sep 1939) ([HathiTrust record](https://catalog.hathitrust.org/Record/100571798)),
  EntreArchivos indexes the Imprenta archive ([index](https://entrearchivos.com/latam/en/record-types/prensa/)),
  and the Asamblea Legislativa decree register is API-searchable via third-party docs
  ([Croma Asamblea guide](https://docs.usecroma.com/guides/el-salvador/asamblea)). Search
  February 1939 for “marihuana” in the Diario Oficial pages; US Bulletin deposit corroboration
  already in companion file §3B `sv`.
- **Guernsey (`gg`) 1921 lead — petition reference only.** The 1924 law’s petition identifies an
  earlier **27 August 1921** ordinance and 1914 pharmacy/poisons rules (project changelog
  primary read, [changelog 7042768](https://cannabisfreedom.fyi/changelog/7042768/)); no text
  located this pass. Useful catalogue hit: TNA **C4759676** “CHANNEL ISLANDS: Jersey: legislation
  on control of dangerous drugs, 1921–1934” (Home Office Registered Papers) — check for GG
  counterparts in HO 45/HO 144 on request.
- **Isle of Man (`im`) 1923 originals — corpus is script-only.** `corpus.gaelg.im/docs/Acts-1923`
  returns a JS app shell (no fetchable text); Tynwald GC folders GC1001–1029 (1923) and
  GC1030–1119 (1924) were already probed negative by the islands subagent. Archive action:
  Tynwald Library GC index / Statute Book physical search (§2).
- **Gibraltar (`gi`) LN report located.** *Annual reports by governments for 1935: Gibraltar*,
  `C-30-M-22-1937-XI` / `O.C./A.R.1935/58`, item dated 1937-01-14, is listed in the UN Geneva
  Archives AtoM collection 46357 ([AtoM browse listing](https://archives.ungeneva.org/informationobject/browse?sort=alphabetic&page=865&sf_culture=en&collection=46357&topLod=0&sortDir=desc));
  OpenLibrary copy is unavailable ([OpenLibrary OL59806946M](https://openlibrary.org/books/OL59806946M/Traffic_in_opium_and_other_dangerous_drugs)).
  Next: open the AtoM item record for its digital-object link.
- **Venezuela (`ve`) 1934 text — not online.** Searches surface only the 1984 LOSPY texts
  ([Refworld PDF](https://www.refworld.org/sites/default/files/attachments/54857f594.pdf) ·
  [SHERLOC LOSPY](https://sherloc.unodc.org/cld/uploads/res/document/ven/ley_organica_sobre_sustancias_estupefacientes_y_psicotropica_english_html/ORGANIC_LAW_ON_NARCOTIC_AND_PSYCHOTROPIC_SUBSTANCES.pdf)).
  *Gaceta Oficial* Nº 18.413 (9 Aug 1934) remains a Hemeroteca Nacional / Biblioteca Nacional
  page search.
- **Brunei (`bn`) 1936 — s. 52 text confirmed; commencement route found.** The 1956 Enactment
  snippet confirms repeal of “the Opium and Chandu Enactment, 1932, and the Deleterious Drugs
  Enactment, 1936” ([UN E/NL.1957/132](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf)).
  TNA Discovery has a free catalogue API ([Discovery API docs via oanor](https://www.oanor.com/docs/uk-archives-api)) —
  query it for “Deleterious Drugs Enactment” / Brunei 1936 to get exact CO piece references
  instead of guessing series contents.
- **New Caledonia (`nc`) CSP side — date still open.** Art. L3842-1 (Title II Book IV incl.
  L3421-1 applies in NC/PF) is confirmed with amendments by Loi 2019-222 and Loi 2025-532
  ([L3842-1 text](https://french-business-law.com/rench-legislation-art/article-l3842-1-of-the-french-public-health-code)),
  but the article’s original insertion date did not surface; Légifrance version history
  (JS-rendered) is the remaining route. The 1996 Penal Code extension (companion §3A `nc`)
  remains the dated NC candidate.
- **Zimbabwe (`zw`) 1923 Gazette text — microform route.** Southern Rhodesia Gazette 1913–1914
  exists in the Britishnuma/BOA microform collection ([BOA Zimbabwe 1894–1919](https://microform.digital/boa/collections/77/volumes/541/zimbabwe-southern-rhodesia-1894-1919));
  the Sep 1923 Gazette (Proclamation No. 42) needs the post-1919 BOA/NLW holdings or NAZ set.

## 2. Archive actions (exact references, in priority order)

1. **Gibraltar original ordinance:** open the AtoM item `C-30-M-22-1937-XI_EN` (collection 46357)
   for its digital copy ([listing](https://archives.ungeneva.org/informationobject/browse?sort=alphabetic&page=865&sf_culture=en&collection=46357&topLod=0&sortDir=desc));
   failing that, TNA **CO 93** (Gibraltar Acts 1832–1965) via **CO 434** ([TNA CO 434 catalogue](https://beta.nationalarchives.gov.uk/catalogue/id/C434/)).
2. **Brunei 1936 commencement + scope:** query the TNA Discovery API for “Deleterious Drugs
   Enactment” Brunei ([API docs](https://www.oanor.com/docs/uk-archives-api)); CO 531 is British
   North Borneo correspondence (1907–1951) per the NUS Malaya index — verify Brunei pieces exist
   there before ordering ([NUS index](https://digitalgems.nus.edu.sg/browse/collection/50603?limit=10&sort=title)).
3. **El Salvador Feb 1939:** search Imprenta Nacional *Diario Oficial* Feb 1939 pages for
   “marihuana” ([archive index](https://entrearchivos.com/latam/en/record-types/prensa/);
   HathiTrust v. 75 is Jul–Sep only ([record](https://catalog.hathitrust.org/Record/100571798))).
4. **Channel Islands HO papers:** TNA **C4759676** (Jersey dangerous-drugs legislation 1921–1934,
   Home Office Registered Papers) as the template for locating GG 1921/1914 counterparts.
5. **Isle of Man 1923 originals:** Tynwald Library GC index / Statute Book (GC1001–1029 probed
   negative online; GC1000 is laudanum-related only).
6. **Venezuela 1934 text:** *Gaceta Oficial* Nº 18.413 (9 Aug 1934) via Hemeroteca Nacional /
   Biblioteca Nacional digital collections; only the 1984 LOSPY is online (see §1).
7. **Burundi/Rwanda transposition:** *Bulletin Officiel du Ruanda-Urundi* from 1924 at the
   AfricaMuseum library ([MARC record 355450](https://library.africamuseum.be/cgi-bin/koha/opac-MARCdetail.pl?biblionumber=355450));
   HathiTrust has *Bulletin officiel* full-view 1919/1925 ([record](https://catalog.hathitrust.org/Record/000529415)).
8. **Eritrea Italian layer:** ASMAE *Archivio Eritrea 1880–1945* — officially “temporarily
   unavailable for consultation to allow for digitisation” ([Esteri fonds](https://www.esteri.it/en/temi/uap/archivio-storico-e-biblioteca/archivio-storico-diplomatico/storia-e-fondi));
   re-check after digitisation; ACS Ministero delle Colonie as fallback.
9. **Timor-Leste Portuguese layer:** *Boletim Oficial de Timor* (1883–1975) via Tribunais.tl
   ([node/34](https://www.tribunais.tl/?q=node/34)); pre-1914 index only ([UPenn record](https://onlinebooks.library.upenn.edu/webbin/book/lookupid?key=ha100176235)).
10. **Gambia 1935 text:** TNA CO 87 pieces (catalogue-negative so far); UNODC documentUid=1010
    now redirects to SHERLOC offline index ([SHERLOC offline](https://sherloc.unodc.org/cld/en/enl-offline/index.html?tab=text&country=GAM&documentUid=1010)).
11. **Cambodia pré-1955:** ANOM (Aix) GGI série H (opium) for French protectorate arrêtés —
    catalogue-first, no online text expected.
12. **Zimbabwe 1923 whole-plant text:** SR Gazette Sep 1923 via BOA post-1919 holdings / NAZ
    ([BOA 1894–1919](https://microform.digital/boa/collections/77/volumes/541/zimbabwe-southern-rhodesia-1894-1919)
    shows the series exists; 1923 volume is the follow-up).

## 3. Promotion-ready register (all DB-probed absent 2026-12-23)

| Date | cc | Candidate — first source to open |
|---|---|---|
| 1918-07-01 | do | Executive Order 161 — [DNCD history (primary)](https://dncd.gob.do/index.php/sobre-nosotros/historia) |
| 1923-07-16 | ht | Loi sur les toxiques (chanvre indien art. 3) — [HaitiDocs Bulletin 1923 PDF (primary)](https://docs.haitidocs.org/hti-bulletin-lois-actes-1923.pdf) |
| 1923-09-21 | zw | Proclamation No. 42 (extracts proved) — [LN O.C.291 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297014/files/unodc0019e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1) |
| 1928-09-25 | im | Coca Leaves and Indian Hemp Regulations (GC1215) — [Tynwald PDF (primary)](https://tynwald.org.im/index.php/spfile?file=%2Flinks%2Ftls%2FGC%2F19201929%2F1928-GC-1215.PDF) |
| 1928-05-04 | tg | Poisonous-substances decree (TG promulgation 13 Nov 1928) — [UN E/NL.1951/36 (primary PDF)](https://digitallibrary.un.org/record/1296713/files/e-nl-1951-36-f.pdf) |
| 1929-01-04 | na | Proclamation No. 3/1929 extending MDPA 1928 — [OG 301 (primary PDF)](http://www.lac.org.na/laws/1929/og301.pdf) |
| 1930-07-03 | ws | Samoa Dangerous Drugs Order — [UN E/NL.1948/19 (primary PDF)](https://digitallibrary.un.org/record/1297545/files/e-nl-1948-19-e.pdf) |
| 1934-08-06 | ve | Ley de Estupefactivos (Gaceta 18.413) — [UN E/NL.1985/93 LOSPY art. 197 (primary PDF)](https://digitallibrary.un.org/record/55480/files/e-nl-1985-93-s.pdf) |
| 1936 | bm | Dangerous Drugs Act 1936 — [UN E/NL.1967/08-09 (primary PDF)](https://digitallibrary.un.org/record/1296275/files/e-nl-1967-08-09-e.pdf) |
| 1936 | bn | Deleterious Drugs Enactment No. 6/1936 (via 1956 s. 52) — [UN E/NL.1957/132 (primary PDF)](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf) |
| 1936 | gd | Dangerous Drugs Ordinance No. 30 (Ch. 87) — [UN E/NL.1956/95-96 (primary PDF)](https://digitallibrary.un.org/record/1296759/files/e-nl-1956-95-96-e.pdf) |
| 1948-07-07 | gw | Order No. 1:422 Ch. V art. 49 — [UN E/NL.1958/31 (primary PDF)](https://digitallibrary.un.org/nanna/record/1297404/files/e-nl-1958-31-e.pdf?withWatermark=0&withMetadata=0&registerDownload=1&version=1) |
| 1948-04-15 | ky | Jamaica Dangerous Drugs Law 45/1948 applied (s. 27) — [UN E/NL.1973/56 (primary PDF)](https://digitallibrary.un.org/record/1297019/files/e-nl-1973-56-e.pdf) |
| 1949-07-01 | vn | Indochina Ordinances 1+2 / Decree 49-1011 — [UN E/NL.1950/111-114 (primary PDF)](https://digitallibrary.un.org/record/1629404/files/E_NL-1950_111-114-EN.pdf) |
| 1949-07-01 | kh | Same Indochina instrument (cc-split) — [UN E/NL.1950/111-114 (primary PDF)](https://digitallibrary.un.org/record/1629404/files/E_NL-1950_111-114-EN.pdf) |
| 1949-10-31 | tg | Arrêté 882-49-APA (opioids; cannabis via 1928) — [UN E/NL.1951/36 (primary PDF)](https://digitallibrary.un.org/record/1296713/files/e-nl-1951-36-f.pdf) |
| 1955-08-04 | ht | Narcotics Act (Le Moniteur 15 Sep 1955) — [UNODC SHERLOC (primary PDF)](https://sherloc.unodc.org/cld/uploads/res/document/act-of-4-august-1955_html/ACT-drugs-haiti.pdf) |
| 1955-05-24 | gl | Lov 169/1955 applied to Greenland — [Retsinformation LBK 1334 (primary)](https://retsinformation.dk/eli/lta/2019/1334) |
| 1957-06-15 | mo | Legislative Order 1384 schedule incl. Indian hemp (provisional — verify schedule text) — [UN E/NL.1962/59-61 (primary PDF)](https://digitallibrary.un.org/record/1297121/files/e-nl-1962-59-61-e.pdf) |
| 1961-03-18 | mo | Legislative Order 1488 (explicit cannabis schedule) — [UN E/NL.1962/59-61 (primary PDF)](https://digitallibrary.un.org/record/1297121/files/e-nl-1962-59-61-e.pdf) |
| 1956 | bn | Dangerous Drugs Enactment No. 14/1956 — [UN E/NL.1957/132 (primary PDF)](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf) |
| 1957-10-24 | ec | Legislative Decree (OR 417) — [UN E/NL.1965/04-06 (primary PDF)](https://digitallibrary.un.org/record/1296517/files/e-nl-1965-04-06-e.pdf) |
| 1958-04-19 | cv | Legislative Order No. 1376 — [UN E/NL.1959/79 (primary PDF)](https://digitallibrary.un.org/record/1296351/files/e-nl-1959-79-e.pdf) |
| 1959-10-12 | er | Penal Code (Extension) Act 1959 — [Journal of Ethiopian Law (secondary)](http://ejol.aau.edu.et/index.php/JEL/article/download/7560/6076/12829) |
| 1960-05-05 | ec | Narcotics codification (OR Suppl. 1202) — [UN E/NL.1965/04-06 (primary PDF)](https://digitallibrary.un.org/record/1296517/files/e-nl-1965-04-06-e.pdf) |
| 1960-12-22 | ye | Aden Ordinance No. 13/1960 — [UNODC SHERLOC (primary PDF)](https://unodc.org/cld/uploads/res/document/yem/dangerous-drugs-ordinance-1960_html/Dangerous_Drugs_Ordinance_13-60.pdf) |
| 1970-12-31 | gf | Loi 70-1320 applied (overseas dept.) — [Légifrance JORFTEXT (primary)](https://www.legifrance.gouv.fr/loda/id/JORFTEXT000000693106) |
| 1970-12-31 | mq | Loi 70-1320 applied (overseas dept.) — [Légifrance JORFTEXT (primary)](https://www.legifrance.gouv.fr/loda/id/JORFTEXT000000693106) |
| 1970-08-21 | hn | Reglamento control drogas (Gaceta 20.156) — [UN E/NL.1971/23 (primary PDF)](https://digitallibrary.un.org/record/1296771/files/e-nl-1971-23-s.pdf) |
| 1972-08-12 | vn | Décret-loi 008-TT/SLU — [SHERLOC EN (primary)](https://sherloc.unodc.org/cld/en/legislation/vnm/decret_no._008-ttslu/chapitre_i/articles_3-6_9/dec_008.html) |
| 1972 | py | Ley 357/72 — [Ley 1340/88 DINAVISA (official PDF)](https://dinavisa.gov.py/wp-content/uploads/2024/12/LEY-N%C2%B0-1340-1988.pdf) |
| 1973-12-20 | bo | DL 11.245 Ley Nacional de Control de Sustancias Peligrosas — [UN E/NL.1975/10-11 (primary PDF)](https://digitallibrary.un.org/record/1296282/files/e-nl-1975-10-11-s.pdf) |
| 1974-05-21 | eh | Dahir 1-73-282 applied in Western Sahara — [UNODC SHERLOC (primary)](https://sherloc.unodc.org/cld/fr/legislation/mar/dahir_portant_loi_no._73-282_relatif_a_la_repression_de_la_toxicomanie/articles_1-8/dahir_73282.html) |
| 1976-07-26 | tl | Indonesia Law No. 9/1976 applied — [UN E/NL.1980/31 (primary PDF)](https://digitallibrary.un.org/nanna/record/86325/files/e-nl-1980-31-e.pdf) |
| 1990-07-11 | ad | Criminal Code art. 297 — [BOPA (official)](https://bopa.mca.ad/en/decret/1990-07-11/es-publica-codi-penal/art-297?data=2003-01-08) |
| 1996-03-28 | nc | Ordonnance 96-267 (Penal Code in territories) — [LexVira summary (secondary)](https://www.lexvira.com/en/pulse/france-penal-ratification-for-overseas-and-mayotte) |
| 2004 | ck | Narcotics and Misuse of Drugs Act — [PacLII CKHC 2013/51 (primary court text)](https://rms.paclii.org/ck/cases/CKHC/2013/51.html) |
| 2018 | (global) | WHO ECDD 41st-session cannabis review — [WHO news 4 Dec 2020 (primary)](https://www.who.int/news/item/04-12-2020-un-commission-on-narcotic-drugs-reclassifies-cannabis-to-recognize-its-therapeutic-uses) |
| 2023-04-20 | fi | Citizens’ initiative 50,000 threshold — [YLE (secondary)](https://yle.fi/a/74-20028062) |

Provisional (medium confidence, verify before promoting): `bi`/`rw` parallel 1903-01-22 entries
(mechanism T/L.735; transposing text open — §2 item 7) · `sv` Feb 1939 ban (secondary event,
*Diario Oficial* text open — §2 item 3) · `mo` 1957-06-15 Order 1384 schedule (verify hemp in
schedule text; 1961 order is the documented explicit listing) · `gu` 1970-10-27 federal CSA
automatic applicability (editorial pattern call, companion §3C `gu`).

## 4. Eighth-pass reconciliation (2026-12-23, after commit `552fd3c5`)

Re-probe of §3 against the then-current tree (4,214 entries): **all 39 register slots and all
4 provisionals remain absent.** Apparent hits are known non-matches: `py` 1972 =
`paraguay-single-convention-1972` (convention entry only, Ley 357/72 still absent) · global
2018 = `caricom-commission-report-2018` (not the WHO ECDD review) · `gl` 1955 = the estimate
entry itself.

Snapshot vs companion-file §1 (pass 1): entries 4,215 → **4,214** · unchecked **46** (same) ·
estimate entries **52** (same) · zero-entry profiles **eh/gf/mq** (same) · thin ≤2
**ck/nc/tc/gp** (same) · articles **1,403** (same) · zero-outbound articles **374** (same
count; regenerate Appendix C of the companion file before link-fix work, as the set may have
shifted even though the count has not).

Conclusion: the `552fd3c5` promotions (supply penalties, Bolivian links, article adds) touched
none of the register candidates. §3 stands as the promotion queue; re-probe again if further
history commits land before promotion work starts.

## 5. Ninth-pass retrievals (2026-12-23, continuation 6)

- **Gibraltar (`gi`):** UN Geneva AtoM is Cloudflare-gated to fetchers (challenge page);
  the item listing in §1 remains the route — open `C-30-M-22-1937-XI_EN` in a browser for its
  digital-object link, else CO 93 via CO 434.
- **Brunei (`bn`):** s. 52 repeal text re-confirmed ([UN E/NL.1957/132](https://digitallibrary.un.org/record/1297805/files/e-nl-1957-132-e.pdf));
  “Deleterious Drugs Enactment” is also the generic Malayan name (FMS 1925 etc. in colonial
  indexes) — Brunei No. 6/1936 identification rests on the s. 52 repeal alone until a Brunei
  Gazette/CO piece is in hand; TNA Discovery API query remains the route (§2 item 2).
- **El Salvador (`sv`):** Imprenta Nacional site reachable ([imprentanacional.gob.sv](https://imprentanacional.gob.sv/))
  but no 1847–2002 archive interface surfaced from its homepage; `diariooficial.gob.sv` did not
  resolve from this network. Historians report hemeroteca access concerns since the National
  Library opening ([El Salvador Now, Aug 2024](https://www.elsalvadornow.org/2024/08/08/historians-voice-concerns-over-archives-and-libraries-in-el-salvador-nicaragua-y-honduras-historiadores-expresan-preocupacion-sobre-archivos-y-bibliotecas-en-el-salvador-nicaragua-y-honduras/)) —
  the Feb 1939 search may need in-person/API access beyond the public site.
- **Link backlog regenerated:** Appendix A below supersedes companion Appendix C.
  Delta vs companion Appendix C: added 0, removed 0. Regenerate again before any link-fix work if more history commits land.


## 6. Tenth-pass retrievals (2026-12-23, continuation 7)

New routes tried this pass; outcomes recorded so they are not retried blindly.

- **Gibraltar (`gi`) AtoM via real browser:** the Cloudflare challenge passes with the
  “Verify and proceed” click in a headed browser session, but AtoM keyword searches
  (`Gibraltar`, `Gibraltar opium`, `sq0` form) all return “No results found” — the item is
  reachable only by hierarchy browse (collection 46357, alphabetic-descending listing in §1),
  not keyword search. CO 93 via CO 434 remains the parallel route.
- **Brunei (`bn`) Discovery API:** the oanor mirror documents
  `GET https://api.oanor.com/uk-archives-api/v1/records/search?q=…` (30 endpoints, free key
  required) — unauthenticated probe returned HTTP 401. Exact query for a keyed agent:
  `…/v1/records/search?q=Brunei+deleterious+drugs&limit=5`. TNA’s own Discovery HTML search
  is the no-key alternative, not yet exhausted.
- **El Salvador (`sv`):** Imprenta Nacional homepage reachable
  ([imprentanacional.gob.sv](https://imprentanacional.gob.sv/)) but its WordPress REST search
  returns HTTP 401 and no 1847–2002 archive interface surfaced; `diariooficial.gob.sv` did not
  resolve from this network. Feb 1939 search still needs the hemeroteca/API route (§2 item 3).
- **Guernsey PDFs (`gg`):** direct fetch of neighbouring Legal Resources PDFs returns HTTP 403
  (browser session needed; the 1924/1927 primaries were already read via search cache in pass 5).
- **Venezuela (`ve`) URBE collection checked:** [virtual.urbe.edu/gacetas](https://virtual.urbe.edu/gacetas/)
  index lists 3,507 gazette PDFs by number, but `18413.pdf` returns HTTP 404 — the 1934 issue
  is absent from URBE holdings. *Gaceta Oficial* Nº 18.413 remains a Hemeroteca page search.
- **Timor-Leste (`tl`):** *Boletim Oficial do Governo da Colônia de Timor* holdings from 1916
  are reported at the National Library of Australia (secondary thesis) — add NLA catalogue to
  the §2 item 9 action.
- **Cambodia (`kh`):** ANOM piece **INDO/GGI/43079** identified as the opium-enquiry file
  (Chauvin interview, Dec 1929) via secondary scholarship — catalogue-first request ref for the
  §2 item 11 action ([Broad Street blog citing ANOM](https://www.broadstreet.blog/p/opium-empire-and-the-symbolic-capacity-of-bureaucratic-states)).

## Appendix A. Regenerated link suggestions for link-less articles (ninth pass)

Supersedes Appendix C of the companion file. Regenerated 2026-12-23 from the current tree
(374 articles with zero outbound internal `/history/` links, strict test regex).
For each article: nearest same-country predecessor (←) and successor (→) entries by date.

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
  - [`brazil-supreme-court-2024`](https://cannabisfreedom.fyi/history/brazil-supreme-court-2024/) ← brazil-anvisa-research-cultivation-2022 · → brazil-embrapa-cannabis-research-2025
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

## 7. Passes 11–15: saved-source verification (2026-12-23, continuations 8–12)

Evidence rules applied to every candidate: the source file (PDF or page text) is saved in
`docs/research/sources/<entry-id>/` with `notes.md` giving the URL, page/article number and
the exact original-language quote naming cannabis/Indian hemp. Candidates whose document
does not name cannabis are **NOT PROVEN** and must not be promoted as ready. Candidates
behind blocks are **not read** and must not be cited from search summaries. Every candidate
was probed against `changes.yaml` by country and nearby years (±3), recorded in its
`notes.md`. **No estimate retirement is recommended anywhere in passes 11–15**: no saved
quote proves a first restriction, so all `*-first-restriction-estimate` entries stay until
a quote proves firstness.

| Candidate | Verdict |
|---|---|
| `ad-criminal-code-1990` | PROVEN-candidate |
| `bi-rw-1903-cable` | PROVEN (Rwanda only) |
| `bm-dangerous-drugs-act-1936` | NOT PROVEN |
| `bn-deleterious-enactment-1936` | PROVEN 1956 only; 1936 NOT PROVEN |
| `bn-misuse-enactment-1956` | PROVEN-candidate |
| `bo-dangerous-substances-law-1973` | PROVEN-candidate |
| `ck-misuse-of-drugs-act-2004` | PROVEN-candidate (pass 16, PM Office) |
| `cv-order-1376-1958` | PROVEN-candidate |
| `do-executive-order-161-1918` | NOT PROVEN (pass 16, DNCD via Wayback) |
| `ec-ley-antidrogas-1960` | already in DB (ec 1960); source not read |
| `ec-ley-estupefacientes-1957` | PROVEN-candidate* (pass 16, UN E/NL.1958/53-54) |
| `eh-dahir-1974-applied` | NOT PROVEN |
| `er-penal-code-extension-1959` | NOT PROVEN |
| `fi-act-406-2023` | not read; identity unverified (pass 16) |
| `gd-dangerous-drugs-ordinance-1936` | NOT PROVEN |
| `gf-french-drug-law-1970` | NOT PROVEN (pass 16, CRL p.1 only) |
| `gi-raw-opium-rules-1951` | PROVEN-candidate |
| `gl-euphoriants-act-1955` | not read |
| `gw-order-1422-1948` | PROVEN-candidate |
| `hn-drug-control-regulation-1970` | PROVEN-candidate |
| `ht-narcotics-act-1955` | NOT PROVEN |
| `ht-toxics-law-1923` | PROVEN-candidate |
| `im-hemp-regulations-1928` | PROVEN-candidate |
| `kh-ordinances-1949` | PROVEN-candidate |
| `ky-dangerous-drugs-law-1948` | source not read; already in DB (ky 1948) |
| `mo-order-1384-1957` | NOT PROVEN |
| `mo-order-1488-1961` | PROVEN-candidate |
| `mq-french-drug-law-1970` | NOT PROVEN (pass 16, CRL p.1 only) |
| `na-proclamation-3-1929` | PROVEN-candidate |
| `nc-ordonnance-96-267` | NOT PROVEN |
| `py-trafficking-law-357-1972` | Existence proven; scope NOT PROVEN |
| `tg-arrete-882-1949` | NOT PROVEN |
| `tg-poisonous-substances-decree-1928` | NOT PROVEN |
| `tl-law-9-1976` | PROVEN-candidate |
| `ve-estupefactivos-law-1934` | NOT PROVEN |
| `vn-decret-loi-008-1972` | PROVEN-candidate |
| `vn-ordinances-1949` | PROVEN-candidate |
| `who-ecdd-review-2018` | PROVEN-candidate |
| `ws-dangerous-drugs-order-1930` | PROVEN (NZ only); WS NOT PROVEN |
| `ye-aden-dangerous-drugs-ordinance-1960` | PROVEN-candidate |
| `zw-proclamation-42-1923` | PROVEN-candidate* (see notes) |

PROVEN-candidate: 19 · partial/scope-limited: 5 · NOT PROVEN: 13 · not read: 4 (41 total; EC1960 and KY1948 sources unread but DB entries now exist — see pass-16 note below).
`*` zw-proclamation-42-1923: the saved League of Nations document classes Indian hemp as a
dangerous drug in Southern Rhodesia; the Proclamation No. 42/1923 identification rests on
the Gazette chain in the notes, not on the saved document.

Pass-11/12 highlights (quotes in each `notes.md`): HT1923 p.236 “chanvre indien (cannabis
indica ou sativa)” · HN1970 art. prohibiting “Cannabis y su resina” · BO1973 art. 18B
“marihuana” · YE1960 s.6 Indian hemp · IM1928 GC1215 · GI1951 r.2 Indian hemp · AD1990
art. 297 “de cannabis” · MO1961 Order 1488 schedule · WHO2018 ECDD formal review.
Pass-14 highlights: VN1949/KH1949 shared UN document p.9 “Indian hemp (tincture and
extract)” · VN1972 “le cannabis ou chanvre indien” · BN1956 Part II “INDIAN HEMP
(CANNABIS)” · WS1930 NZ amendment deleting the Indian-hemp plaster exemption.
Not read (do not cite): GL1955 (Retsinformation JS shell; Lovtidende 1955 not on archive.org), FI2023 (Finlex SPA; “406/2023” identity unverified — no Finlex hit; re-identify before use).

Pass 16 (retries, 2026-12-23): DO1918 read via Wayback DNCD history → NOT PROVEN (EO 161 list is generic “opio, morfina, cocaína y otras drogas narcóticas”; cohoba paragraph is not cannabis). GF/MQ1970: CRL English translation saved but only p.1 of JO pp.74–76, generic → NOT PROVEN (full JO text and overseas-application clause still needed). CK2004: Cook Islands PM Office (21 Jun 2022) states cannabis is a controlled drug under ss.6–7 of the Narcotics and Misuse of Drugs Act 2004 → PROVEN-candidate (secondary; act text still blocked on PacLII). EC1957: UN E/NL.1958/53-54 (Ecuador act, transmitted 27 Nov 1958) — preamble and Art. 6 name Indian hemp [Cannabis]/marihuana and forbid cultivation → PROVEN-candidate, but DB now has `ecuador-cannabis-growing-ban-1960` within ±3 years: reconcile lineage before promotion. KY1948: UN record still serves viewer only, but DB now has `cayman-jamaican-ganja-law-1948`. EC1960: DB entry now exists; wordpress PDF dead with no Wayback snapshot.
