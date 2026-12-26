# The State of Cannabis Freedom 2027

Working notes for the Cannabis Freedom Index's first annual publication. Proposed release in
January 2027, covering changes during 2026 and the position on **31 December 2026**.
The year is still open. These notes are for research and editorial decisions.

**What can we learn by putting all the countries together that we would miss by looking
them up one at a time?**

The idea is a visual almanac. Someone should be able to open it anywhere, learn something
worth telling a friend and find the evidence for it. A journalist should be able to cite
one comparison without having to reconstruct our method. A reader who returns next year
should be able to see what changed.

## Where to pick up the work

- [The report itself](2027/README.md): the working version, how to build it and how its versions are kept.
  [What changed and what is open before release](2027/VERSIONS.md).
- [What does a THC test prove?](driving-and-sentences.md) checks six driving rules.
  The second investigation separates possible death penalties from recorded outcomes.
- [What does a possession ticket cost in time?](penalties.md) compares three notices
  in hours of minimum pay. The second part asks how many people still need to apply
  to clear a Canadian record when some records are sealed automatically.
- [How the Index compares](competitor-audit.md) reviews 22 other resources and gives
  wording for the annual report. The [accuracy pilot](accuracy.md) checks three references
  in 14 places. Neither review establishes a world ranking.
- [Where does the first gram come from?](access.md) compares access for two neighbours,
  one with space to grow and one without. Uruguay's records show why sales grew
  faster than the number of people buying.
- [What a second measure changes](second-pass.md) covers 26 more questions. Start with
  the two kinds of tie, Malta's one seizure and the three Dutch sampling sites.
- [First investigations](2027.md) cover the opening 11 questions, including the
  possession and sharing comparison, with the checks that could change each result.
- [Question bank](questions.md) collects ideas by subject, with stable IDs for discussing
  them. Each gives a way to investigate the question and a reason to be cautious.
- [Data guide](data.md) explains how to join the existing sources, including where a
  tempting comparison breaks down.
- [Reproduce the first checks](2027.md#reproduce-the-checks) from the site's own exports
  and the CSVs already in this repository. [Reproduce the second round](second-pass.md#reproduction)
  for case tables by question ID and the input hashes.

## What belongs in the annual

**A reference that improves each year.** Keep a small set of recurring measures. Count
countries and people separately. Compare the six freedoms, the distribution of scores,
and which rules actually changed in the year. Include setbacks. Preserve the previous
edition so we can separate a change in law from a correction to our data.

**Original comparisons.** Spend most of the research time here. The site already has
[charts](../../src/pages/charts.astro) on borders, prices, punishment, history and public
opinion. Go a step further. If a gram costs more euros than ten years ago, did it also cost
more of a worker's time? If two countries both score 39, which ordinary acts divide them?
If a survey predates a reform, what can we actually say about life afterwards?

**Room for curiosity.** Bring the cultural atlas, language, science and history into the
same publication. A question about the changing name of the plant deserves space when we
can answer it well. It need not explain a country's score.

**One subject to investigate in depth each year.** The strongest candidate for 2027 is
*What does legal actually mean?* Follow a resident adult without a prescription through
obtaining cannabis, possessing it, growing at home, sharing and using it. Which options
remain for someone without a garden, club membership or money for a shop? Repeat the
comparison for a visitor. Give equal care to differences under prohibition, from what
police can do with a small amount to what happens to an old conviction after reform.
The question stays open until the underlying rules have been checked.

## Editorial choices still open

- A first estimate for the balance of the edition was 25% original comparative
  research, 20% global reference and rankings, 15% changes during 2026, 15% enforcement
  and consequences, 10% economics and access, 10% history and culture, and 5% on what
  to watch in 2027. Revisit this after the research. Give a dated commitment more
  weight than a prediction.
- How much space goes to **freedom** and how much to the broader **state of cannabis**?
  Start with personal freedom. Use prices, research, opinion, health, agriculture and
  culture where they reveal something we could not see in the law alone.
- Which comparisons deserve to recur? Favour measures that can be updated consistently.
  Keep an exceptional dataset from one year as a dated feature if it has no successor.
- What travels on its own? Each proposed infographic should answer one question, make its
  comparison clear and carry its unit, dates, denominator, source and key limitation.
  Retain the underlying table. There is no page target.
- The initial publication ideas were a browsable web edition, a citable PDF, a short
  press summary, reusable graphics and a versioned data release. Choose formats after
  the findings are strong enough. Check reuse terms for each outside source.
- The existing *State of Cannabis* community survey is a separate project. Future
  published aggregates could add a perspective on lived experience. Never use mock
  submissions, private answers or a volunteer sample as national prevalence data.

## How to take a question forward

1. Pick an ID in the [bank](questions.md). Add a dated note in [2027.md](2027.md)
   with the comparison, population, dates, exclusions and what would change your mind.
2. Count the overlap **before** drawing a conclusion. Keep the unmatched cases. Check
   the source notes for differences in wording, units, geography and collection methods.
3. Record the result, including a weak or null result, and the strongest alternative
   explanation. Distinguish a pattern in our files from a claim about the world.
4. Verify the cases behind any headline against the original sources. Save the input
   version, calculation and exclusions. Mark the question as selected, held or dropped
   with a reason. Keep the ID when the wording changes.
5. After year-end, pin the release revision, rerun selected comparisons and record
   source cutoffs. Keep effective dates separate from announcements and implementation.
   For a later edition, preserve both what we published and what revised history now says.

Use the project's [data rules](../DATA-MAINTENANCE.md) and [writing guide](../WRITING.md).
This directory is a planning space. Nothing here changes the public Index or its scores.
