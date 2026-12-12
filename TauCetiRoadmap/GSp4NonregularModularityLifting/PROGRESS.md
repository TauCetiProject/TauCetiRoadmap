# Progress log: GSp4NonregularModularityLifting

An append-only record of what landed on the GSp4NonregularModularityLifting roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"899b9911fe34310eef6124a9082f9f5ab35abdd6","prs":[52513],"roadmap":"GSp4NonregularModularityLifting","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## GSp4NonregularModularityLifting: 2026-12-03 to 2026-12-05 (`899b991` to `2b41f50`)

The first piece of this roadmap is in place: the Calegari–Geraghty condition on the ordinary roots α, β at p, that (α²−1)(β²−1)(α−β)(α²β²−1) is nonzero, now exists as the predicate [`IsNondegenerateOrdinaryRoots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.IsNondegenerateOrdinaryRoots) (TauCeti#52513). It comes with the three interfaces the roadmap asks for in §0.1, stated over rings rather than only fields: in a ring without zero divisors it [unpacks into the four exclusions](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.isNondegenerateOrdinaryRoots_iff) α² ≠ 1, β² ≠ 1, α ≠ β and α²β² ≠ 1; it is [symmetric in the two roots](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.IsNondegenerateOrdinaryRoots.symm); and an [injective ring map preserves and reflects it](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#RingHom.isNondegenerateOrdinaryRoots_map_iff_of_injective). The roadmap's worked checks over 𝔽₁₁ do not appear among the new declarations. Everything else in Layer 0, the weight and Frobenius dictionary, the lifting data, the tame levels and the Klingen Taylor–Wiles refinements, is still to come.
