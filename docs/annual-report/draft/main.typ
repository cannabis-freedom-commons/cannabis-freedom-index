// typst compile --root . --font-path fonts --ignore-system-fonts main.typ state-of-cannabis-freedom-2027.pdf
#import "theme.typ": *
#let version = json("version.json").version
#show: report.with(title: "The State of Cannabis Freedom", edition: "2027", status: "Version " + version + " (draft), data of 25 December 2026")
#include "chapters/cover.typ"
#include "chapters/contents.typ"
#include "chapters/1-world.typ"
#include "chapters/2-year.typ"
#include "chapters/3-legal.typ"
#include "chapters/4-prohibition.typ"
#include "chapters/5-comparisons.typ"
#include "chapters/6-watch.typ"
#include "chapters/countries.typ"
#include "chapters/executions.typ"
#include "chapters/trust.typ"
#include "chapters/sources.typ"
