// The same calculation runs at build time and in the standalone audit.
export function compare(csv) {
  // Fields are controlled labels and codes, without commas or quotes.
  const [header, ...lines] = csv.trim().split(/\r?\n/);
  if (header !== "panel,place,question,key,reference,reader1,reader2,direct1,direct2,short1,short2") throw Error("Unexpected audit header");
  const records = lines.map(line => {
    const [panel, place, question, key, name, a, b, c, d, e, f] = line.split(",");
    const valid = panel === "A" ? /^(?:\d+|\?|-)$/ : /^[YN?-]$/;
    const codes = question === "P" ? [a,b,c,d] : [a,b];
    codes.push(e, f);
    if (!codes.every(code => valid.test(code)) || !valid.test(key) ||
        codes.some(v => v === "-") !== codes.every(v => v === "-")) throw Error("Invalid audit row " + line);
    return {panel, place, question, key, name, a, b, c, d, e, f};
  });
  const panels = [
    ["National laws", "W", "GP", 28, 9],
    ["National laws · direct answers", "W", "GP", 28, 9, "direct"],
    ["National laws · first 50 words", "W", "GP", 28, 9, "short"],
    ["National possession", "W", "P", 15, 9],
    ["National possession · direct answers", "W", "P", 15, 9, "direct"],
    ["Home growing", "W", "G", 13, 9],
    ["US state possession", "S", "P", 12, 6],
    ["US state possession · direct answers", "S", "P", 12, 6, "direct"],
    ["US state possession · first 50 words", "S", "P", 12, 6, "short"],
    ["Canadian purchase age · first 50 words", "A", "A", 13, 3, "short"],
    ["Canadian purchase age", "A", "A", 13, 3],
  ];
  return panels.map(([title, panel, topics, total, size, rule = "initial"]) => {
    const sample = records.filter(r => r.panel === panel && topics.includes(r.question) && r.key !== "?");
    const names = [...new Set(sample.map(r => r.name))];
    if (names.length !== size) throw Error("Missing reference in " + title);
    const cases = new Map();
    const rows = names.map(name => {
      const row = {name, answered: 0, matched: 0, missing: 0, split: 0, misses: []};
      for (const r of sample.filter(r => r.name === name)) {
        const label = {G:"growing", P:"possession", A:"age"}[r.question];
        const id = r.place + " · " + label;
        if (!cases.has(id)) cases.set(id, {id, key:r.key, answers:{}});
        const item = cases.get(id);
        if (item.key !== r.key || name in item.answers) throw Error("Inconsistent case " + id);
        const [x,y] = rule === "short" ? [r.e,r.f] : rule === "direct" && r.question === "P" ? [r.c,r.d] : [r.a,r.b];
        const answer = x === y ? x : "?";
        item.answers[name] = answer;
        if (x !== y) row.split++;
        if (answer === "-") row.missing++;
        else if (answer !== "?") {
          row.answered++;
          if (answer === r.key) row.matched++;
          else row.misses.push(id);
        }
      }
      return row;
    });
    const questions = [...cases.values()].sort((a,b) => a.id.localeCompare(b.id));
    if (questions.length !== total || questions.some(q => Object.keys(q.answers).length !== size))
      throw Error("Incomplete comparison " + title);
    return {title, panel, rule, total, rows, questions};
  });
}
