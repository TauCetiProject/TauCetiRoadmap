<!--tauceti-status:v1 {"roadmap":"RamseyNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: hypergraphRamseyProp_two_iff, the agreement of the hypergraph and graph Ramsey properties at uniformity two","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2 R(4, 4) = 18 via the Paley colouring on ZMod 17, and 4.3 R(3, 3, 3) = 17 via cube cosets in the field with 16 elements","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"03ca5e38288d4cb594c047457ded454d03417cef72c2b79ebfb106bff71d63d2","roadmap":"RamseyNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RamseyNumbers

This file documents the status of the RamseyNumbers roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: the finite Ramsey theorem for complete graphs, the upper bounds, Erdős's lower bound and Schur's theorem. The hypergraph layer lacks only its comparison with graphs at uniformity two, and the exact-values layer has `R(3, 4)` and `R(3, 5)` but not `R(4, 4)` or `R(3, 3, 3)`.

### Named results

- **The finite Ramsey theorem** — for finitely many colours and any demand, every colouring of the edges of the complete graph on `n` vertices has a monochromatic set of the demanded size in some colour exactly when `n` is at least the Ramsey number ([`ramseyProp_iff_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyProp_iff_ramseyNumber_le)).
- **Ramsey's theorem for hypergraphs** — the same statement for colourings of the `m`-element subsets, at every uniformity, proved by Szekeres's recursion in the uniformity ([`hypergraphRamseyProp_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#TauCeti.hypergraphRamseyProp_iff)).
- **The small values R(3, 4) = 9 and R(3, 5) = 14** — the Greenwood–Gleason values, obtained from the upper bounds together with explicit colourings ([`ramseyNumber_three_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_three_four), [`ramseyNumber_three_five`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/SmallValues.html#TauCeti.ramseyNumber_three_five)); `R(3, 3) = 6` is proved alongside them.
- **Erdős's lower bound** — `R(k, k) > 2^(k/2)` for every `k ≥ 3`, stated as `2 ^ k < R(k, k) ^ 2`, by counting the colourings that contain a monochromatic `k`-set ([`two_pow_lt_ramseyNumber_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/LowerBound.html#TauCeti.two_pow_lt_ramseyNumber_sq)).
- **Schur's theorem with its Ramsey bound** — if `N + 1` is at least the Ramsey number of triangles in `r` colours, every `r`-colouring of the positive integers has `x`, `y` with `x + y ≤ N` and `x`, `y`, `x + y` of one colour ([`exists_add_eq_of_ramseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Schur.html#TauCeti.exists_add_eq_of_ramseyNumber_le)).

### Notable definitions and infrastructure

- **The Ramsey number** ([`ramseyNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.ramseyNumber)) is defined for any type of colours and any demand, including entries `0` and `1`, so the degenerate values and the symmetry `R(s, t) = R(t, s)` are theorems rather than conventions.
- **The multicolour recurrence** ([`ramseyNumber_add_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/UpperBound.html#TauCeti.ramseyNumber_add_card_le)), `R(f) + r ≤ 2 + Σₖ R(f − eₖ)`, is the source of every upper bound here and of the upper halves of the remaining exact values.
- **Lower bounds from witnesses** ([`lt_ramseyNumber_of_indepSetFree_of_cliqueFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.lt_ramseyNumber_of_indepSetFree_of_cliqueFree), with a multicolour form [`lt_ramseyNumber_of_forall_cliqueFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Basic.html#TauCeti.lt_ramseyNumber_of_forall_cliqueFree)) turn a graph with no large clique or independent set, or a colouring with no monochromatic set, into a strict lower bound; this is the interface the Paley and finite-field colourings of Layer 4 will plug into.

### Roadmap coverage

Layer 1 (definition, existence, relabelling of colours) is done. Layer 3 is done: the recurrence, the binomial bound `R(s + 1, t + 1) ≤ binom(s + t, s)` and the parity refinement are all proved. Layer 5 is done, both the counting criterion (also in a multicolour form) and the exponential bound. Layer 6 is done. Layer 2 is partial: the hypergraph Ramsey property, its number and the hypergraph Ramsey theorem are proved, but the comparison with Layer 1 at uniformity two (2.3) is not. Layer 4 is partial: 4.1 (`R(3, 4) = 9`, `R(3, 5) = 14`) is done, and 4.2 (`R(4, 4) = 18`) and 4.3 (`R(3, 3, 3) = 17`) are not.

## The frontier

- **`R(4, 4) = 18`** — the upper bound is one application of the recurrence with `R(3, 4) = 9` and symmetry; what remains is the lower bound, the Paley colouring of the complete graph on `ℤ/17` by squares and non-squares, and the proof that it has no monochromatic four-set.
- **`R(3, 3, 3) = 17`** — needs the value `R(2, 3, 3) = 6` for the recurrence's upper bound and the colouring of the field with 16 elements by cosets of the cubes for the lower bound. Once it lands, Schur's theorem specialises to `N = 16` for three colours.
- **Hypergraph and graph Ramsey numbers at uniformity two** — `hypergraphRamseyProp_two_iff`, identifying colourings of two-element subsets with edge colourings of the complete graph, is the only missing piece of Layer 2.
