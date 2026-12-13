# Progress log: SatisfiabilityComplexity

An append-only record of what landed on the SatisfiabilityComplexity roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"80ac9e2a895c30a5d28f71c9253ea58dc5a83eab","prs":[52534],"roadmap":"SatisfiabilityComplexity","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## SatisfiabilityComplexity: 2026-12-03 to 2026-12-05 (`80ac9e2` to `2b41f50`)

The first work on this roadmap is a single supporting lemma for the resolution calculus: [every variable of a clause derivable from a formula already occurs in that formula](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable.vars_subset) (TauCeti#52534). This is one ingredient of target 1.1, the bound of `2 n² + n + 1` on the resolution closure of a formula whose clauses have at most two literals. The other ingredient, that resolution preserves width at most two, and the count itself have not landed yet. Nothing has landed for Horn renamings, resolution width and size, or the complexity half of the roadmap.
