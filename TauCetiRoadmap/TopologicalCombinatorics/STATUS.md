<!--tauceti-status:v1 {"roadmap":"TopologicalCombinatorics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Kuhn cells, Sperner labellings, the triangulation and face counts of 1.1, Sperner's lemma and its form with owners","state":"partial"},{"id":"Layer 2","remaining":"the octahedral Tucker lemma (2.2) and the lattice cross-polytope Tucker lemma (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Dol'nikov's theorem (3.2) and Kneser's conjecture on the chromatic number (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4ce7e721c7e9decd27d06f9cce929ff8509f480699826eaaa58d8b06f945a379","roadmap":"TopologicalCombinatorics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: TopologicalCombinatorics

This file documents the status of the TopologicalCombinatorics roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No headline theorem of the roadmap is proved yet, but its foundations are in place in three of its five layers: the abstract Tucker lemma for a flag of hemispheres, the definition and basic theory of Kneser graphs, and the start of the staircase subdivision of the simplex. The Borsuk–Ulam and ham sandwich layers have not begun.

### Named results

- **Tucker's lemma for a flag of hemispheres** — if a complex with an involution is built hemisphere by hemisphere, with the incidence counts a triangulated sphere would have, then any labelling by `±1, …, ±n` that is antipodal on the lower hemispheres puts opposite labels on two vertices of one top-level simplex; it is proved by a parity count with no topology, and is the source from which the roadmap derives every later form of Tucker's lemma. [`flag_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Flag.html#TauCeti.flag_tucker)
- **Regularity of Kneser graphs** — for `k ≥ 1` the Kneser graph on the `k`-subsets of a finite set `α` is regular of degree `binom(|α| − k, k)`, each vertex's neighbours being the `k`-subsets of its complement. [`isRegularOfDegree_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.isRegularOfDegree_kneserGraph)
- **Edgeless Kneser graphs** — the Kneser graph `KG(α, k)` has no edge exactly when `k = 0` or `|α| < 2k`, the degenerate cases at the edge of Kneser's conjecture. [`kneserGraph_eq_bot_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraph_eq_bot_iff)

### Notable definitions and infrastructure

- **Kneser graphs of set families** — the graph on an arbitrary family of finite sets, two members adjacent when distinct and disjoint, with the classical `KG(α, k)` as the case of all `k`-subsets; this general form is what Dol'nikov's theorem is stated for. [`kneserGraphOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraphOf), [`kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraph)
- **The staircase subdivision** — the integer grid of the `N`-th subdivision of the standard `n`-simplex and the vertices of its Kuhn cells, with sum preservation along steps, distinctness of a cell's vertices, and an index-weighted sum that recovers a vertex's position (the arithmetic behind the roadmap's "owners"). [`simplexGrid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Basic.html#TauCeti.TopologicalCombinatorics.simplexGrid), [`kuhnVertex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Basic.html#TauCeti.TopologicalCombinatorics.kuhnVertex)

### Roadmap coverage

Layer 1 (Sperner's lemma) is partial: of 1.1, the grid and the staircase vertices with their first properties are in, but the set of cells, Sperner labellings, the triangulation and face-counting facts, and both Sperner's lemma (1.2) and its form with owners (1.3) remain. Layer 2 (Tucker's lemma) is partial: 2.1 is proved, while the octahedral form (2.2) and the lattice cross-polytope form (2.3), which need the flag hypotheses verified for explicit complexes, remain. Layer 3 (Kneser graphs) is partial: all of 3.1 is in (the complete graph for `k = 1`, edgelessness, regularity, embeddings induced by injections), while Dol'nikov's theorem (3.2) and Kneser's conjecture (3.3) remain. Layers 4 (Borsuk–Ulam) and 5 (ham sandwich) are untouched.

## The frontier

- **The octahedral Tucker lemma** — verify the four flag hypotheses for the chains of sign vectors and apply the flag lemma; this is the only input Kneser's conjecture needs from Layer 2.
- **Dol'nikov's theorem and Kneser's conjecture** — the labelling argument from a colouring of `kneserGraphOf 𝓕`, then the chromatic number `n + 2 − 2k` of `KG(α, k)`; the upper-bound colouring needs only the Kneser-graph basics already in place, the lower bound is blocked on the octahedral lemma.
- **Sperner's lemma** — define the Kuhn cells and Sperner labellings, prove the face-incidence counts of 1.1, then the odd count of fully labelled cells by induction on dimension.
- **The lattice Tucker lemma** — build the triangulation of the `ℓ¹`-ball and its flag of hemispheres and check the incidence counts; it is the prerequisite for Borsuk–Ulam.
- **Borsuk–Ulam and ham sandwich** — not begun; the compactness argument of Layer 4 and the bisection argument of Layer 5 wait on the lattice Tucker lemma.
