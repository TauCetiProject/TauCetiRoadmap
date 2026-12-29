<!--tauceti-status:v1 {"roadmap":"RamseyNumbers","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"03ca5e38288d4cb594c047457ded454d03417cef72c2b79ebfb106bff71d63d2","roadmap":"RamseyNumbers","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: RamseyNumbers

This file documents the status of the RamseyNumbers roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. The library holds the finite Ramsey theorem for graphs and hypergraphs, the Greenwood–Gleason upper bounds, all four exact values the roadmap names, Erdős's lower bound and Schur's theorem with its Ramsey bound. What remains lies beyond the stated targets: a sharp three-colour Schur statement, and a confirmation that the worked examples are complete.

### Named results

- **The finite Ramsey theorem** — for finitely many colours, a colouring of the edges of the complete graph on `n` vertices is forced to have a monochromatic set of the demanded size in some colour exactly when `n` is at least the Ramsey number ([`ramseyProp_iff_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyProp_iff_ramseyNumber_le)). The hypergraph version holds at every uniformity ([`hypergraphRamseyProp_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#TauCeti.hypergraphRamseyProp_iff)).
- **R(4, 4) = 18 and R(3, 3, 3) = 17** — the two harder values of Greenwood and Gleason. Each pairs the recurrence's upper bound with an explicit colouring of a finite group ([`ramseyNumber_four_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_four_four), [`ramseyNumber_three_three_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_three_three_three)). `R(3, 3) = 6`, `R(3, 4) = 9` and `R(3, 5) = 14` are proved alongside them.
- **Erdős's lower bound** — `R(k, k) > 2^(k/2)` for every `k ≥ 3`, proved by counting colourings ([`two_pow_lt_ramseyNumber_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/LowerBound.html#TauCeti.two_pow_lt_ramseyNumber_sq)).
- **Schur's theorem with its Ramsey bound** — if `N + 1` is at least the Ramsey number of triangles in `r` colours, then every `r`-colouring of the positive integers has a one-coloured `x`, `y`, `x + y` with `x + y ≤ N` ([`exists_add_eq_of_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Schur.html#TauCeti.exists_add_eq_of_ramseyNumber_le)).
- **Schur's theorem in two colours, sharp** — a one-coloured solution with `x + y ≤ N` is forced exactly when `N ≥ 5` ([`forall_exists_add_eq_iff_of_card_eq_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Schur.html#TauCeti.forall_exists_add_eq_iff_of_card_eq_two)). In three colours the library has the bound `N ≥ 16` and a colouring of `1, …, 13` with no solution.

### Notable definitions and infrastructure

- **The Ramsey number** ([`ramseyNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyNumber)) is defined for every type of colours and every demand. The degenerate values are therefore theorems: for finitely many colours, `R = 0` exactly when some demand is `0`, and `R = 1` exactly when every demand is positive and some demand is `1`. So are the symmetry `R(s, t) = R(t, s)` and the collapse to `0` with infinitely many colours.
- **The multicolour recurrence** ([`ramseyNumber_add_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/UpperBound.html#TauCeti.ramseyNumber_add_card_le)), `R(f) + r ≤ 2 + Σₖ R(f − eₖ)`, supplies every upper bound here, including the upper halves of the exact values.
- **Clique-freeness by translation** ([`cliqueFree_succ_of_adj_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Clique/Translation.html#TauCeti.cliqueFree_succ_of_adj_iff)) reduces the absence of a clique, in a graph on an additive group whose adjacency depends only on differences, to a condition on sets of differences. The lower bounds for the exact values are checked through this reduction.

### Roadmap coverage

All six layers are done. Layer 1 has the definition, the finite Ramsey theorem, the relabelling of colours and the degenerate values of its Checks. Layer 2 has the hypergraph theorem together with its uniformity-zero and uniformity-one computations (the latter is the pigeonhole principle), and its comparison with graphs at uniformity two ([`hypergraphRamseyProp_two_uniformity_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Uniformity/Two.html#TauCeti.hypergraphRamseyProp_two_uniformity_iff)). Layer 3 has the recurrence, the binomial bound and the parity refinement. Layer 4 has all four named values. Layer 5 has the counting criterion and the exponential bound. Layer 6 has Schur's theorem with its one-, two- and three-colour consequences.

## The frontier

- **Sharp Schur in three colours** — proving that every three-colouring of `1, …, 14` has a monochromatic solution would pin the three-colour Schur number at `13`, matching the colouring already in the library. The README records this value as a computed fact, not as a target, and the Ramsey bound cannot reach it.
- **The Examples sections** — the README asks for worked examples in each layer, such as the circulant colourings of `ℤ/8` and `ℤ/13` and the ranges of the counting criterion for `k ≤ 6`. The examples modules do not appear in the documentation index, so this snapshot cannot confirm that every listed example is present.
