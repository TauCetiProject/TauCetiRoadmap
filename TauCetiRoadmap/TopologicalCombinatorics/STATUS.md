<!--tauceti-status:v1 {"roadmap":"TopologicalCombinatorics","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Kuhn cells, Sperner labellings, closeness, triangulation and face counts of 1.1; Sperner's lemma (1.2) and its form with owners (1.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Borsuk–Ulam theorem from the lattice Tucker lemma by compactness","state":"untouched"},{"id":"Layer 5","remaining":"the ham sandwich theorem from Borsuk–Ulam","state":"untouched"}],"readme_sha":"4ce7e721c7e9decd27d06f9cce929ff8509f480699826eaaa58d8b06f945a379","roadmap":"TopologicalCombinatorics","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: TopologicalCombinatorics

This file documents the status of the TopologicalCombinatorics roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kneser's conjecture is proved. The Tucker layer and the Kneser-graph layer are complete: all three forms of Tucker's lemma, Dol'nikov's theorem and the chromatic number of Kneser graphs. The Sperner layer is partial, with the grid, the staircase vertices and their owners in place but no cells, labellings or Sperner's lemma. The Borsuk–Ulam and ham sandwich layers have not begun.

### Named results

- **Kneser's conjecture (Lovász's theorem)**: for `k ≥ 1` and `2k ≤ n + 1`, the Kneser graph on the `k`-subsets of an `n`-set has chromatic number `n + 2 − 2k`. The upper bound is an explicit colouring by least element; the lower bound comes from Dol'nikov's theorem. [`chromaticNumber_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ChromaticNumber.html#TauCeti.chromaticNumber_kneserGraph)
- **Dol'nikov's theorem**: if the Kneser graph of a family of nonempty subsets of a finite set is `r`-colourable, then one can remove at most `r` points and 2-colour the rest so that no member avoiding the removed points is monochromatic. It is proved by a labelling argument from the octahedral Tucker lemma. [`dolnikov`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/Dolnikov.html#TauCeti.dolnikov)
- **The octahedral Tucker lemma**: an antipodal labelling of the nonzero sign vectors of length `n ≥ 1` by nonzero integers of absolute value below `n` puts opposite labels on two comparable sign vectors. [`octahedral_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Octahedral.html#TauCeti.octahedral_tucker)
- **Tucker's lemma on the lattice cross-polytope**: if the integer points of the `ℓ¹`-ball of radius `m` in `ℤⁿ` are labelled by `±1, …, ±n`, antipodally on the boundary sphere, then two close points carry opposite labels. This is the discrete input for Borsuk–Ulam. [`lattice_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Lattice.html#TauCeti.lattice_tucker)
- **Tucker's lemma for a flag of hemispheres**: a parity count on an abstract complex with an involution, built hemisphere by hemisphere. With no topology involved, both forms above are derived from it. [`flag_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Flag.html#TauCeti.flag_tucker)

### Notable definitions and infrastructure

- **Kneser graphs of set families**: the graph on an arbitrary family of finite sets, with two members adjacent when distinct and disjoint. The classical graph on `k`-subsets is a special case, and the general form is what Dol'nikov's theorem needs. Regularity, edgelessness and the complete graph for `k = 1` are proved. [`kneserGraphOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraphOf), [`kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraph)
- **The staircase subdivision with owners**: the integer grid of the subdivided simplex, the vertices of its Kuhn staircases, and the owner of a grid point, which advances by one at each step, so every owner occurs exactly once in a staircase. This reduces Sperner's lemma with owners to Sperner's lemma itself. [`simplexGrid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Basic.html#TauCeti.TopologicalCombinatorics.simplexGrid), [`kuhnOwner_kuhnVertex_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Owners.html#TauCeti.TopologicalCombinatorics.kuhnOwner_kuhnVertex_bijective)
- **Supports of sign vectors**: the coordinates where a sign vector is nonzero, with the facts that the supports of a chain form a chain of finite sets and determine its members. These are the counting facts the octahedral flag needed. [`signSupport`](https://taucetiproject.org/docs/TauCeti/Data/SignType/Specializes.html#TauCeti.signSupport)

### Roadmap coverage

Layers 2 (Tucker's lemma) and 3 (Kneser graphs) are done: 2.1–2.3 and 3.1–3.3 are all proved. Layer 1 (Sperner's lemma) is partial. Of 1.1, the grid, the staircase vertices with sum preservation and distinctness, and the owners are in. Still missing are the set of cells `kuhnCells`, Sperner labellings and fully labelled cells, the closeness of a cell's vertices, the triangulation, and the face-incidence counts. Sperner's lemma (1.2) and its form with owners (1.3) also remain. Layers 4 (Borsuk–Ulam) and 5 (ham sandwich) are untouched. A search of the tree index finds no `borsuk_ulam` or `ham_sandwich`.

## The frontier

- **Sperner's lemma**: define the Kuhn cells, Sperner labellings and fully labelled cells, and prove the face counts of 1.1: each face lies in two cells, or in one on the boundary, and the boundary faces are the cells of one dimension lower. Then count doors by induction on dimension.
- **Sperner's lemma with owners**: once 1.2 is in, the owner lemmas already give the bijection of labels. The only other missing ingredient is that two vertices of a cell differ by at most one in each coordinate.
- **The Borsuk–Ulam theorem**: its prerequisite, the lattice Tucker lemma, is now proved. What remains is the ball form by compactness and uniform continuity, and its transfer to spheres of arbitrary norms and targets of smaller dimension.
- **The ham sandwich theorem**: this waits on Borsuk–Ulam. The remaining work is the continuity of half-space measures in the normal vector and offset, and the bisection argument of 5.1.
