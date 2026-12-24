"""Reproduce the second round of 2027 questions. Output JSON with cases and input hashes.

Run from the root using python3 -B docs/annual-report/check_joins.py dist/data I4 L5
The first argument defaults to .cache/page-review/data, as in check_leads.py.
Omit question IDs for the full results, or select sha256 for the input manifest.
"""
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import combinations
import json
from statistics import mean, median
import subprocess
import sys
import unicodedata

from check_leads import DATA, EXPORT, ROOT, SEGMENTS, YEAR, index, rows


hashes = {}


def read(name, folder=DATA):
    path = folder / (name + ".csv")
    hashes[path.name] = sha256(path.read_bytes()).hexdigest()
    return rows(path)


def series(name):
    return index(read(name), lambda r: (r["country"], int(r["year"])))


def neighbours(seq):
    return zip(seq, seq[1:])


def delta(b, a):
    return round(b - a, 6)


def change(b, a):
    return round((b / a - 1) * 100, 2)


def recorded(k, y):
    return panel.get((k, y), {}).get("basis") == "recorded"


def value(k, y, field="score"):
    if not recorded(k, y):
        raise ValueError(f"Unrecorded {k} {y}")
    return float(panel[k, y][field])


def vector(k, y):
    return [value(k, y, f) for f in SEGMENTS]


def reforms():
    # One signal per country-year, even where several laws changed. Keep candidate dates.
    changes = {}
    for k in ranked:
        for y in range(1995, YEAR + 1):
            if (recorded(k, y - 1) and recorded(k, y)
                    and value(k, y, "possession") > value(k, y - 1, "possession")):
                dates = [(e["date"], e["id"]) for e in events[k, y] if e["score_before"]]
                if not dates:
                    raise ValueError(f"Review undated change {k} {y}")
                changes[k, y] = dates
    return changes


def scores(out):
    def weighted(keys, y):
        return sum(pop[k] * value(k, y) for k in keys) / sum(pop[k] for k in keys)

    out["A3"] = {}
    for y in (2016, YEAR):
        vals = [value(k, y) for k in ranked]
        base = weighted(ranked, y)
        effect = {k: delta(weighted(set(ranked) - {k}, y), base) for k in ranked}
        out["A3"][y] = dict(n=len(vals), mean=mean(vals), median=median(vals),
                            weighted=base, omitted_change=effect)
    out["A4"] = {k: [int(ages[k, 2025]["population"]), vector(k, YEAR - 1), vector(k, YEAR)]
                 for k in ranked if vector(k, YEAR - 1) != vector(k, YEAR)}
    ties = []
    for a, b in combinations(ranked, 2):
        if float(ranked[a]["score_exact"]) == float(ranked[b]["score_exact"]):
            x, y = vector(a, YEAR), vector(b, YEAR)
            ties.append([sum(abs(i - j) for i, j in zip(x, y)), a, b, x, y, value(a, YEAR)])
    out["B6"] = dict(pairs=len(ties), largest=sorted(ties, reverse=True)[:10])

    years = (1978, 1998, 2018, YEAR)
    common = [k for k in ranked if all(recorded(k, y) for y in years)]
    out["J1"] = dict(excluded=sorted(set(ranked) - set(common)), n=len(common),
                     years={y: dict(total=mean(value(k, y) for k in common),
                                    components=[mean(value(k, y, f) for k in common) for f in SEGMENTS],
                                    higher=sum(value(k, y) < value(k, YEAR) for k in common),
                                    lower=sum(value(k, y) > value(k, YEAR) for k in common)) for y in years},
                     reversals=[k for k in common if min(value(k, y) for y in years[1:-1])
                                < min(value(k, y) for y in (years[0], YEAR))])
    returns = []
    for k in ranked:
        last = {}
        for y in range(1900, YEAR + 1):
            if not recorded(k, y):
                last.clear()
                continue
            v = value(k, y)
            start = last.get(v, y)
            if start < y - 1:
                swing = max(abs(value(k, t) - v) for t in range(start + 1, y))
                returns.append([y - start, swing, k, start, y, v, vector(k, start), vector(k, y)])
            last[v] = y
    out["J5"] = sorted(returns, reverse=True)


def household(r):
    return r["method"] == "HHS" and not r["adjustments"]


def surveys(out):
    latest = {}
    single = defaultdict(dict)
    use = index(read("unodc-cannabis-use"), lambda r: (r["country"], r["year"]))
    for r in sorted(use.values(), key=lambda r: int(r["year"] or 0)):
        k = r["country"]
        if k not in ranked:
            continue
        latest[k] = r
        if r["source"] == "wdr2026" and r["ages"] and r["period"] == r["year"]:
            y = int(r["year"])
            single[k][y] = r

    def coverage(group):
        return dict(n=len(group), users=sum(int(latest[k]["users"] or 0) for k in group),
                    residents=sum(pop[k] for k in group), approximate=sum(
                        latest[k]["users_approximate"] == "true" for k in group),
                    no_count=[k for k in group if not latest[k]["users"]])

    buckets = defaultdict(list)
    for k, r in latest.items():
        if r["users"] != ranked[k]["users"] or r["source"] != ranked[k]["users_source"]:
            raise ValueError(f"Check count for {k}")
        label = ("substitute" if r["source"] == "estimate" else "before_2010" if int(r["year"]) < 2010
                 else "2010_14" if int(r["year"]) < 2015 else "2015_19" if int(r["year"]) < 2020 else "2020_plus")
        buckets[label].append(k)
    recent = [k for k in buckets["2020_plus"] if latest[k]["source"] == "wdr2026" and latest[k]["users"]]
    strict = [k for k in recent if household(latest[k]) and not latest[k]["users_approximate"]]
    out["C2"] = {label: coverage(group) for label, group in
                 dict(buckets, all=ranked, recent_wdr=recent, recent_household_exact=strict).items()}
    out["C2"]["countries"] = buckets
    out["C2"]["recent_methods"] = Counter(latest[k]["method"] or "unspecified" for k in recent)
    out["C2"]["recent_excluded"] = {
        k: [latest[k][f] for f in ("users", "method", "adjustments", "users_approximate")]
        for k in recent if k not in strict}

    pairs = []
    for k, data in single.items():
        dates = sorted(t for t, r in data.items() if r["ages"] == "15-64" and (k, t) in ages)
        for t, u in neighbours(dates):
            x, y = data[t], data[u]
            p, q = float(x["prevalence"]), float(y["prevalence"])
            a, b = [int(ages[k, z]["age_15_64"]) for z in (t, u)]
            pairs.append(dict(place=k, years=[t, u], rate=[p, q], residents=[a, b],
                              implied=[round(p * a / 100), round(q * b / 100)],
                              fall=p > q, reverse=(p - q) * (p * a - q * b) < 0,
                              strict=household(x) and household(y),
                              methods=[x["method"], y["method"]], notes=[x["survey_notes"], y["survey_notes"]]))
    out["C5"] = pairs
    coverage_rows = series("cannabis-survey-coverage")
    out["C6"] = {}
    for (k, y), r in sorted(coverage_rows.items()):
        survey = single[k][y]
        if r["sample_drawn"] and round(100 * int(r["participants"]) / int(r["sample_drawn"])) != int(r["participation_pct"]):
            raise ValueError(f"Check participation in {k} {y}")
        if r["follow_up"] and int(r["follow_up"]) > int(r["participants"]):
            raise ValueError(f"Follow-up exceeds initial sample for {k} {y}")
        out["C6"][f"{k}-{y}"] = dict(frame=r, wdr_ages=survey["ages"], method=survey["method"],
                                     prevalence=survey["prevalence"])
    out["C3"] = {}
    for width in (3, 5):
        results = {}
        for k, y in gains:
            if k in ("us", "gb"):
                continue  # subnational changes or survey scope
            obs = single[k]
            choices = [(b - a, -a, b) for a in obs for b in obs
                       if y - width <= a < y and y + 2 <= b <= y + width
                       and obs[a]["ages"] == obs[b]["ages"]]
            if choices:
                _, neg, b = min(choices)
                a = -neg
                results[f"{k}-{y}"] = dict(years=[a, b], ages=obs[a]["ages"],
                                           strict=household(obs[a]) and household(obs[b]),
                                           rates=[float(obs[t]["prevalence"]) for t in (a, b)],
                                           notes=[obs[a]["survey_notes"], obs[b]["survey_notes"]],
                                           other_gains=[z for z in range(a, b + 1) if z != y and (k, z) in gains])
        full = [f"{k}-{y}" for k, y in gains if k not in ("us", "gb") and 2000 + width <= y <= 2024 - width]
        out["C3"][width] = dict(pairs=results, full_window=full,
                                matched_full=sorted(set(full) & results.keys()))
    return single


def enforcement(out):
    cases = series("euda-cannabis-use-offences")
    out["D3"] = {}
    for k, y in gains:
        if not any(place == k for place, _ in cases) or not 2007 <= y <= 2024:
            continue
        record = {}
        for width in (2, 3):
            times = [t for t in range(y - width, y + width + 1) if t != y]
            if not all(cases.get((k, t), {}).get("offences") for t in times):
                continue
            if ((k == "pt" and set(times).intersection(range(2017, 2022)))
                    or (k == "si" and 2023 in times) or (k == "gr" and min(times) < 2018 <= max(times))):
                continue
            vals = [int(cases[k, t]["offences"]) for t in times]
            rates = [n / int(ages[k, t]["population"]) * 100000 for n, t in zip(vals, times)]
            record[width] = dict(counts=vals, percent=change(mean(vals[width:]), mean(vals[:width])),
                                 rate_change=change(mean(rates[width:]), mean(rates[:width])))
        out["D3"][f"{k}-{y}"] = record


def number(data, key, field):
    val = data.get(key, {}).get(field)
    return float(val) if val else None


def switches(data):
    """Sign of the difference has to persist for two consecutive years on each side."""
    for k, y in sorted(data):
        keys = [(k, t) for t in range(y - 2, y + 2)]
        if all(key in data for key in keys):
            a, b, c, d = (data[key] for key in keys)
            if a * b > 0 and b * c < 0 and c * d > 0:
                yield keys


def markets(out):
    price = series("euda-cannabis-prices")
    strength = series("euda-cannabis-potency")
    seizures = series("unodc-cannabis-seizures")
    wages = series("eurostat-minimum-wages")
    cpi = series("wb-consumer-prices")
    # ECB euro adoption dates. Restrict the inflation comparison to continuous members.
    euro = set("at be cy de ee es fi fr gr ie it lu lv mt nl pt si sk".split())
    out["E1"] = {}
    for k in sorted(euro):
        keys = [(k, 2014), (k, 2024)]
        p, w, c = [[number(data, key, f) for key in keys] for data, f in
                   [(price, "herb_eur"), (wages, "monthly_eur"), (cpi, "cpi")]]
        if all(v and v > 0 for v in p + w + c):
            out["E1"][k] = dict(price=p, wages=w, cpi=c, nominal=change(p[1], p[0]),
                                real=change(p[1] / c[1], p[0] / c[0]),
                                wage_share=change(p[1] / w[1], p[0] / w[0]))

    gap, weight = {}, {}
    for key in sorted(price):
        h, r = [number(price, key, f + "_eur") for f in ("herb", "resin")]
        if not h or not r:
            continue
        gap[key] = delta(h, r)
        a, b = [number(seizures, key, f + "_kg") for f in ("herb", "resin")]
        if a is not None and b is not None and a + b > 0:
            weight[key] = a / (a + b)

    out["E2"] = dict(matched=len(gap), countries=len({k for k, _ in gap}), switches=[])
    for keys in switches(gap):
        out["E2"]["switches"].append(dict(place=keys[2][0], year=keys[2][1],
            gap=[gap[key] for key in keys], thc=[[number(strength, key, f + "_thc")
                                                 for f in ("herb", "resin")] for key in keys]))
    # A heavier herb haul combined with cheaper herb, or the reverse. Keep ties separate.
    aligned = {(k, y): (weight[k, y] - .5) * gap[k, y] < 0 for k, y in weight
               if gap[k, y] and weight[k, y] != .5}
    out["E4"] = dict(matched=len(weight), countries=len({k for k, _ in weight}),
                     herb_share_and_price_gap={f"{k}-{y}": [share, gap[k, y]] for (k, y), share in weight.items()},
                     compared=len(aligned), aligned=sum(aligned.values()),
                     both_positive=sum(0 < weight[key] < 1 for key in aligned),
                     aligned_positive=sum(v and 0 < weight[key] < 1 for key, v in aligned.items()),
                     switches=[(keys[2], [gap[key] for key in keys], [weight[key] for key in keys])
                               for keys in switches({key: gap[key] for key in weight})])

    out["E3"] = {}
    for product in ("herb", "resin"):
        pf, tf = product + "_eur", product + "_thc"
        data = {key: (number(price, key, pf), number(strength, key, tf)) for key in price
                if number(price, key, pf) and number(strength, key, tf)}
        windows = []
        for k, y in sorted(data):
            if (k, y + 5) not in data:
                continue
            endpoints = [(k, y), (k, y + 5)]
            p, q = data[endpoints[0]]
            r, s = data[endpoints[1]]
            window = dict(place=k, years=[y, y + 5], eur=[p, r], thc=[q, s],
                          studies=[[price[key][pf + "_studies"], strength[key][tf + "_studies"]]
                                   for key in endpoints], hit=abs(r / p - 1) <= .05000001 and abs(s - q) >= 2.999999)
            bands = [[(k, t - 1), (k, t), (k, t + 1)] for _, t in endpoints]
            if all(key in data for band in bands for key in band):
                (a, b), (c, d) = [[mean(data[key][i] for key in band) for i in (0, 1)] for band in bands]
                window.update(smoothed=[change(c, a), delta(d, b)],
                              survives=window["hit"] and abs(c / a - 1) <= .05000001
                              and abs(d - b) >= 2.999999 and (d - b) * (s - q) > 0)
            windows.append(window)
        out["E3"][product] = windows

    sources = series("health-canada-cannabis-sourcing")
    out["E6"] = {}
    for key, row in series("statcan-cannabis-revenue").items():
        tax, net, revenue = [int(row[f]) for f in ("taxes", "net_income", "revenue")]
        if tax + net != revenue:
            raise ValueError(f"Check Canadian tax components for {key}")
        out["E6"][row["fiscal_year"]] = dict(legal=int(sources[key]["legal"]), tax=tax,
            net=net, revenue=revenue, tax_share=round(tax / revenue * 100, 2),
            excise=int(row["federal_excise"]) + int(row["provincial_excise"]))


def schools(out):
    students = index(read("espad-2024-cannabis-availability"), lambda r: r["country"])
    availability = {k: [float(r["easy"]), delta(float(r["easy_boys"]), float(r["easy_girls"]))]
                    for k, r in students.items() if r["easy_boys"] and r["easy_girls"]}
    opposite = []
    for a, b in combinations(sorted(availability), 2):
        x, y = availability[a], availability[b]
        if abs(x[0] - y[0]) <= 2 and x[1] * y[1] < 0:
            opposite.append([abs(delta(x[1], y[1])), a, b])
    out["F2"] = dict(samples=availability, opposite=sorted(opposite, reverse=True))
    data = series("espad-cannabis-lifetime-trend")
    out["F3"] = {}
    for k, y in gains:
        if k == "de" or not 1995 <= y <= 2024 or not any(c == k for c, t in data):
            continue
        before = sorted(t for c, t in data if c == k and t < y)
        after = sorted(t for c, t in data if c == k and t > y)
        series3 = before[-2:] + after[:1] if len(before) >= 2 and after else []
        out["F3"][f"{k}-{y}"] = [(t, float(data[k, t]["lifetime"])) for t in series3]
    waves = defaultdict(dict)
    for (k, t), r in data.items():
        wave = 2007 if t == 2008 else t
        if k in waves[wave]:
            raise ValueError("Check ESPAD timing")
        waves[wave][k] = float(r["lifetime"])
    out["F5"] = {}
    for start in (1995, 2003, 2011, 2019):
        years = sorted(y for y in waves if y >= start)
        common = sorted(set.intersection(*(set(waves[y]) for y in years)))
        out["F5"][start] = dict(common=common,
            waves={y: [len(waves[y]), round(mean(waves[y].values()), 3),
                       round(mean(waves[y][k] for k in common), 3)] for y in years})


def wastewater(out, single):
    plants = defaultdict(dict)
    for r in read("euda-wastewater-cannabis-cities"):
        k, t, site = r["country"], int(r["year"]), r["site"]
        if site in plants[k, t]:
            raise ValueError(f"Duplicate site {site} {t}")
        plants[k, t][site] = (float(r["thc_cooh"]), int(r["population"]), r["city"])
    published = series("euda-wastewater-cannabis")
    repeats, influence = [], []

    def weighted(obs, sites, base):
        return sum(obs[s][0] * base[s][1] for s in sites) / sum(base[s][1] for s in sites)

    for (k, t), obs in sorted(plants.items()):
        following = plants.get((k, t + 1), {})
        for a, b in combinations(sorted(obs.keys() & following.keys()), 2):
            if obs[a][2] == obs[b][2]:
                continue
            if min(data[s][0] for data in (obs, following) for s in (a, b)) <= 0:
                continue
            ratios = [data[a][0] / data[b][0] for data in (obs, following)]
            repeats.append(dict(place=k, year=t, names=[obs[a][2], obs[b][2]], ids=[a, b],
                                ratios=ratios, sustained=max(min(ratios), 1 / max(ratios))))
        avg = weighted(obs, obs, obs)
        if abs(avg - float(published[k, t]["thc_cooh"])) > .051:
            raise ValueError(f"Check wastewater aggregate {k} {t}")
        if len(obs) < 2:
            continue
        served = sum(r[1] for r in obs.values())
        resident = number(ages, (k, t), "population")
        plain = mean(r[0] for r in obs.values())
        for s in obs:
            reduced = weighted(obs, obs.keys() - {s}, obs)
            influence.append(dict(place=k, year=t, sites=len(obs), omitted=obs[s][2],
                                  weighted=avg, unweighted=plain, reduced=reduced,
                                  percent=change(reduced, avg) if avg else None,
                                  served_pct=100 * served / resident if resident else None,
                                  positive=all(r[0] > 0 for r in obs.values())))
    out["G2"] = sorted(repeats, key=lambda r: -r["sustained"])
    out["G3"] = dict(groups=Counter(len(v) for v in plants.values()), omissions=influence)
    matched = []
    for k, surveys_by_year in sorted(single.items()):
        if k == "gb":
            continue
        dates = sorted(y for y in surveys_by_year if (k, y) in plants)
        for t, u in neighbours(dates):
            x, y = surveys_by_year[t], surveys_by_year[u]
            if x["ages"] != y["ages"]:
                continue
            a, b = plants[k, t], plants[k, u]
            sites = sorted(s for s in a.keys() & b.keys() if a[s][0] > 0 and b[s][0] > 0)
            if sites:
                matched.append(dict(place=k, years=[t, u], sites=sites, ages=x["ages"],
                                    pp=delta(float(y["prevalence"]), float(x["prevalence"])),
                                    load_change=change(weighted(b, sites, a), weighted(a, sites, a)),
                                    strict=household(x) and household(y),
                                    notes=[x["survey_notes"], y["survey_notes"]]))
    out["G4"] = matched
    # Look for series where the same sites and survey ages persist for seven recent years.
    years = list(range(2018, 2025))
    out["G4_fixed"] = {}
    for k, obs in sorted(single.items()):
        if (k == "gb" or not all(y in obs and household(obs[y]) for y in years)
                or len({obs[y]["ages"] for y in years}) != 1):
            continue
        common = set.intersection(*({s for s, r in plants.get((k, y), {}).items() if r[0] > 0}
                                    for y in years))
        if len(common) < 2:
            continue
        base = plants[k, years[0]]
        rates = [float(obs[y]["prevalence"]) for y in years]
        totals = {}
        for omit in ["none", *sorted(common)]:
            sites = sorted(common - {omit})
            loads = [weighted(plants[k, y], sites, base) for y in years]
            totals[omit] = dict(loads=loads, opposite=sum(
                (b - a) * (d - c) < 0 for (a, b), (c, d) in zip(neighbours(rates), neighbours(loads))))
        out["G4_fixed"][k] = dict(rates=rates, sites={s: base[s][2] for s in sorted(common)}, omit=totals)


def research(out):
    papers = series("openalex-cannabis-papers")
    trials = series("clinicaltrials-cannabis")
    news = series("gdelt-cannabis-news")
    out["H4"] = {}
    years = range(2021, 2026)
    for k in ranked:
        works = [int(papers[k, t]["papers"]) for t in years if (k, t) in papers]
        starts = [int(trials[k, t]["trials"]) for t in years if (k, t) in trials]
        out["H4"][k] = dict(paper_years=len(works), trial_rows=len(starts), papers=sum(works),
                            starts=sum(starts) if starts else None, papers_per_million=sum(works) * 1e6 / pop[k])
    out["K4"] = {}
    for minimum in (0, 365):
        peaks = {}
        window = [t for t in range(2017, 2026)
                  if min(int(r["days"]) for (_, y), r in news.items() if y == t) >= minimum]
        for k in ranked:
            if not all((k, y) in news and (k, y) in papers for y in window):
                continue
            n = {y: float(news[k, y]["share"]) for y in window}
            p = {y: int(papers[k, y]["papers"]) for y in window}
            if list(n.values()).count(max(n.values())) != 1 or list(p.values()).count(max(p.values())) != 1:
                continue
            peaks[k] = dict(news=max(n, key=n.get), papers=max(p, key=p.get),
                            changes=[y for y in window if any(e["score_before"] and
                                e["score_before"] != e["score_after"] for e in events[k, y])])
        out["K4"][minimum] = dict(window=window, peaks=peaks)


def institutions(out):
    pew = index(read("pew-marijuana-morality-2026"), lambda r: r["country"])
    pairs = []
    for a, b in combinations(sorted(pew), 2):
        def answers(k):
            return [int(pew[k][f]) for f in ("unacceptable", "acceptable", "not_moral", "n")]
        x, y = answers(a), answers(b)
        if abs(x[0] - y[0]) <= 2:
            pairs.append([abs(x[2] - y[2]), a, b, x, y, [value(k, 2025) for k in (a, b)],
                          [e["id"] for k in (a, b) for e in events[k, 2025] if e["score_before"]]])
    out["I1"] = sorted(pairs, reverse=True)

    civil = series("vdem-civil-liberties")
    changes = {}
    years = range(2015, 2026)
    for k in ranked:
        if all(recorded(k, t) and (k, t) in civil for t in years):
            path = [(value(k, t), float(civil[k, t]["civil_liberties"])) for t in years]
            d, v = (delta(path[-1][i], path[0][i]) for i in (0, 1))
            changes[k] = dict(cfi=d, vdem=v, path=path,
                              opposite=d * v < 0 and abs(d) >= 5 and abs(v) >= .05)
    out["I3"] = changes
    gdp = series("wb-gdp-per-person")
    codes = index((r for (k, t), r in ages.items() if t == 2023), lambda r: r["iso3"])
    hfi = {codes[r["iso"]]["country"]: r for r in read("hfi-2025")
           if r["year"] == "2023" and r["iso"] in codes}
    keys = sorted(k for k in hfi if k in ranked and recorded(k, 2023) and (k, 2023) in gdp)
    out["I4"] = dict(eligible=keys, exact=[])
    for metric in ("hf_score", "pf_score", "ef_score"):
        matches = []
        for a, b in combinations(keys, 2):
            incomes = [float(gdp[k, 2023]["gdp_ppp"]) for k in (a, b)]
            if max(incomes) > min(incomes) * 1.2 or not (hfi[a][metric] and hfi[b][metric]):
                continue
            if abs(delta(float(hfi[a][metric]), float(hfi[b][metric]))) <= .2:
                matches.append((a, b, [abs(value(a, 2023, f) - value(b, 2023, f)) for f in SEGMENTS]))
                if metric == "hf_score" and float(hfi[a][metric]) == float(hfi[b][metric]):
                    out["I4"]["exact"].append(dict(places=[a, b], hfi=float(hfi[a][metric]),
                                                   gdp=incomes, scores=[value(k, 2023) for k in (a, b)]))
        out["I4"][metric] = dict(pairs=matches, mean=[round(mean(v), 3) for v in zip(*(m[2] for m in matches))],
                                 medians=[median(v) for v in zip(*(m[2] for m in matches))])


def language(out):
    # Read only explicit atlas links with citations. Keep the same filters for all six corpora.
    js = """
        const fs = require('node:fs'), yaml = require('js-yaml');
        const entries = [];
        for (const id of JSON.parse(fs.readFileSync(0, 'utf8'))) {
            const base = 'countries/' + id;
            const data = yaml.load(fs.readFileSync(fs.existsSync(base + '.yaml')
                ? base + '.yaml' : base + '/index.yaml', 'utf8'));
            for (const w of data.words || []) {
                if (w.atlas && w.sources?.length) entries.push([id, w.atlas, w.lang, w.word]);
            }
        }
        process.stdout.write(JSON.stringify(entries));
    """
    raw = subprocess.check_output(["node", "-e", js], input=json.dumps(sorted(ranked)).encode(), cwd=ROOT)
    hashes["cited_atlas_links"] = sha256(raw).hexdigest()
    languages = dict(English="en", German="de", French="fr", Spanish="es", Italian="it", Russian="ru")

    def norm(word):
        return unicodedata.normalize("NFC", word).casefold()

    corpora = defaultdict(dict)
    for r in read("ngram-cannabis-words"):
        key = (r["corpus"], norm(r["word"]))
        y = int(r["year"])
        if y in corpora[key]:
            raise ValueError(f"Duplicate corpus entry for {key} {y}")
        corpora[key][y] = float(r["per_billion"])
    groups = defaultdict(list)
    for k, atlas, lang, word in json.loads(raw):
        values = corpora.get((languages.get(lang), norm(word)), {})
        groups[atlas].append([k, lang, word, values.get(2022)])
    out["K2"] = dict(groups=groups, corpus_terms=len(corpora))


def crops(out):
    records = [r for r in read("faostat-hemp") if r["country"]]
    data = index(records, lambda r: (r["country"], int(r["year"])))
    out["L2"] = {}
    for unit in ("ha", "t"):
        f, s = "fibre_" + unit, "seed_" + unit
        diffs = {key: float(r[s]) - float(r[f]) for key, r in data.items() if r[f] and r[s]}
        results = []
        for keys in switches(diffs):
            k, t = keys[2]
            results.append(dict(place=k, year=t,
                records=[[data[key][field] for field in (f, s, f + "_flag", s + "_flag")] for key in keys],
                history=[e["id"] for y in range(t - 2, t + 2) for e in events[k, y] if e["category"] == "hemp"]))
        out["L2"][unit] = dict(rows=len(diffs), countries=len({k for k, _ in diffs}), switches=results)

    local = series("malta-cannabis-seizures")
    global_data = series("unodc-cannabis-seizures")
    for key, row in local.items():
        for product in ("herb", "resin"):
            if row[product + "_g"] and round(float(row[product + "_g"]) / 1000) != int(global_data[key][product + "_kg"]):
                raise ValueError(f"Check national total for {product} {key}")
            if key[1] == 2024:
                for unit in ("g", "count"):
                    parts = [row[f"{product}_{route}_{unit}"] for route in ("air", "land", "mail", "freeport", "catamaran")]
                    if round(sum(float(v) for v in parts if v), 2) != float(row[product + "_" + unit]):
                        raise ValueError(f"Check routes for {product} {unit}")
    r = local["mt", 2024]
    grams, port, herb = (float(r[f]) for f in ("resin_g", "resin_freeport_g", "herb_g"))
    potency = series("euda-cannabis-potency")
    out["L5"] = dict(port_share=port / grams, rest_g=round(grams - port, 2),
                     resin_thc=[potency["mt", t]["resin_thc"] for t in (2023, 2024)],
                     resin_share=grams / (grams + herb), without_port=(grams - port) / (grams + herb - port))


def run():
    global ranked, panel, ages, pop, events, gains
    ranked = dict(sorted(index((r for r in read("scores", EXPORT) if r["rank"]),
                               lambda r: r["id"].lower()).items()))
    panel = index(read("panel", EXPORT), lambda r: (r["id"].lower(), int(r["year"])))
    if max(y for _, y in panel) != YEAR or any(
            vector(k, YEAR) != [float(r[f]) for f in SEGMENTS] for k, r in ranked.items()):
        raise ValueError("Check the edition and agreement between panel and current scores")
    events = defaultdict(list)
    for e in read("history", EXPORT):
        if not e["subunit"] and e["date_estimated"] == "false":
            events[e["country"].lower(), int(e["date"][:4])].append(e)
    ages = series("wb-population-by-age")
    totals = series("population")
    pop = {k: int(totals[k, 2020]["population"]) for k in ranked}
    gains = reforms()
    out = {"sha256": hashes, "possession_gains": {f"{k}-{y}": dates for (k, y), dates in gains.items()}}
    scores(out)
    single = surveys(out)
    enforcement(out)
    markets(out)
    schools(out)
    out["C3_D3_F3"] = {key: dict(survey=r, offences=out["D3"][key][3], school=out["F3"][key])
                       for key, r in out["C3"][3]["pairs"].items()
                       if 3 in out["D3"].get(key, {}) and out["F3"].get(key)}
    wastewater(out, single)
    research(out)
    institutions(out)
    language(out)
    crops(out)
    return out


if __name__ == "__main__":
    results = run()
    wanted = sys.argv[2:]
    if set(wanted) - results.keys():
        sys.exit("Available sections: " + ", ".join(results))
    selected = {k: results[k] for k in wanted} if wanted else results
    print(json.dumps(selected, ensure_ascii=False, indent=2, allow_nan=False))
