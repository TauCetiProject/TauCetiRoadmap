<!--tauceti-status:v1 {"roadmap":"RamseyNumbers","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"03ca5e38288d4cb594c047457ded454d03417cef72c2b79ebfb106bff71d63d2","roadmap":"RamseyNumbers","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: RamseyNumbers

This file documents the status of the RamseyNumbers roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. The finite Ramsey theorem for graphs and hypergraphs, the Greenwood–Gleason upper bounds, all four exact values the roadmap names (including `R(4, 4) = 18` and `R(3, 3, 3) = 17`), Erdős's lower bound and Schur's theorem are in the library. What is left goes beyond the stated targets, most visibly a sharp three-colour form of Schur's theorem.

### Named results

- **The finite Ramsey theorem** — for finitely many colours, every colouring of the edges of the complete graph on `n` vertices has a monochromatic set of the demanded size in some colour exactly when `n` is at least the Ramsey number ([`ramseyProp_iff_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyProp_iff_ramseyNumber_le)). The hypergraph version holds at every uniformity ([`hypergraphRamseyProp_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#TauCeti.hypergraphRamseyProp_iff)).
- **R(4, 4) = 18 and R(3, 3, 3) = 17** — the two harder Greenwood–Gleason values, proved by pairing the recurrence's upper bound with an explicit colouring ([`ramseyNumber_four_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_four_four), [`ramseyNumber_three_three_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_three_three_three)). `R(3, 3) = 6`, `R(3, 4) = 9` and `R(3, 5) = 14` are proved alongside them.
- **Erdős's lower bound** — `R(k, k) > 2^(k/2)` for every `k ≥ 3`, proved by counting colourings ([`two_pow_lt_ramseyNumber_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/LowerBound.html#TauCeti.two_pow_lt_ramseyNumber_sq)).
- **Schur's theorem with its Ramsey bound** — if `N + 1` is at least the Ramsey number of triangles in `r` colours, every `r`-colouring of the positive integers has a one-coloured `x`, `y`, `x + y` with `x + y ≤ N` ([`exists_add_eq_of_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Schur.html#TauCeti.exists_add_eq_of_ramseyNumber_le)).
- **Schur's theorem in two colours, sharp** — a one-coloured solution with `x + y ≤ N` is forced exactly when `N ≥ 5` ([`forall_exists_add_eq_iff_of_card_eq_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Schur.html#TauCeti.forall_exists_add_eq_iff_of_card_eq_two)). In three colours the library has the bound `N ≥ 16` and a colouring of `1, …, 13` that has no solution.

### Notable definitions and infrastructure

- **The Ramsey number** ([`ramseyNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyNumber)) is defined for every type of colours and every demand. As a result, the degenerate values, the symmetry `R(s, t) = R(t, s)` and the collapse to `0` with infinitely many colours ([`ramseyNumber_eq_zero_of_infinite`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Uniformity/Two.html#TauCeti.ramseyNumber_eq_zero_of_infinite)) are all theorems.
- **The multicolour recurrence** ([`ramseyNumber_add_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/UpperBound.html#TauCeti.ramseyNumber_add_card_le)), `R(f) + r ≤ 2 + Σₖ R(f − eₖ)`, supplies every upper bound here, including the upper halves of the exact values.
- **The comparison at uniformity two** ([`hypergraphRamseyProp_two_uniformity_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Uniformity/Two.html#TauCeti.hypergraphRamseyProp_two_uniformity_iff)) identifies the hypergraph and graph Ramsey properties for any colour type and any demand. Results can therefore move freely between Layers 1 and 2.

### Roadmap coverage

All six layers are done. Layers 1, 3, 5 and 6 were already complete. Layer 2 is now complete too: its uniformity-two comparison is in the library, along with the uniformity-zero and uniformity-one computations from its Checks, the latter as the pigeonhole principle. Layer 4 is also complete, with `R(4, 4) = 18` and `R(3, 3, 3) = 17` joining `R(3, 4) = 9` and `R(3, 5) = 14`. The previous snapshot listed these three results as open, but the library now holds them.

## The frontier

- **Sharp Schur in three colours** — the library has the Ramsey bound `N ≥ 16` and a solution-free colouring of `1, …, 13`. Proving that every three-colouring of `1, …, 14` has a monochromatic solution would pin the Schur number at `13`. The README records this as a computed fact, not a target, and the Ramsey route cannot reach it.
- **The Examples sections** — the README asks for worked examples in each layer, and several examples modules were extended recently. This snapshot has not checked whether every listed example (for instance the circulant colourings of `ℤ/8` and `ℤ/13`, or the ranges of the counting criterion for `k ≤ 6`) is present.
