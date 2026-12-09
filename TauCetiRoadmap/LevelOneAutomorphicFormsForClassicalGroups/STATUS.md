<!--tauceti-status:v1 {"roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Π_alg (§1.1), the ring K∞ and its invariants (§§1.2, 1.4), regular-parameter reconstruction (§1.6), counts, root numbers and the highest-weight dictionary","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e146fbbc4eac5ea03278a93db25a6225d0893177c5838cdc88012401831d824b","roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: LevelOneAutomorphicFormsForClassicalGroups

This file documents the status of the LevelOneAutomorphicFormsForClassicalGroups roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun: one piece of Layer 1, the space of symmetric weight vectors and its regularity condition (§1.6), is in place. The level-one cuspidal spectrum, the real Weil representation ring, the explicit-formula exclusions, Arthur parameters, masses, the classifications and everything on the Siegel side are untouched.

### Notable definitions and infrastructure

- **Classical weight vectors** — [`ClassicalWeightVector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector) is the set `W_m` of weakly decreasing, symmetric half-integer weight vectors with integral differences, stored by doubled integer coordinates. The constructor [`ofDoubledCoords`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.ofDoubledCoords) and [`doubledCoords`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.doubledCoords) are mutually inverse, so `W_m` is identified with weakly decreasing integral vectors negated by reversal whose coordinates share one parity. This is the indexing set for the counts `N(w)` and `N⊥(w)` of §1.7 and the target of the highest-weight dictionary of §1.9.
- **Regularity** — [`IsRegular`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.IsRegular) requires a strict drop between adjacent coordinates, waived across the midpoint in dimension divisible by four. [The repeated-coordinate characterization](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero) shows this agrees with the roadmap's ordered definition: in a regular vector the only equal coordinates are the central pair of zeros in that case. Regularity is the hypothesis behind the self-dual type statement of §1.8 and the weight-24 classification of Layer 5.

### Roadmap coverage

Layer 1 is partial: of §1.6, the definition of `W_m`, its doubled-coordinate bijection and the description of repeated coordinates are proved, while the reconstruction of a regular determinant-one parameter from its weights is not; §§1.1–1.5 and 1.7–1.9 have not begun. Layers 2 through 8 are untouched.

## The frontier

- **The real Weil representation ring (§1.2)** — define `K∞` with basis `1, e, I_w`, prove the multiplication rules `I_a I_b = I_{a+b} + I_{|a−b|}` with `I₀ = 1 + e`, and the filtration `K∞^{≤w}`. It depends only on Weil-group representations from AutomorphicFormsOnReductiveGroups and unlocks most of Layer 1.
- **Dimension, determinant, gamma and epsilon on `K∞` (§1.4)** — the additive and multiplicative invariants and their weights, needed before weight vectors can be attached to parameters.
- **Reconstruction from regular weights (rest of §1.6)** — show an effective `U ∈ K∞` of dimension `m`, determinant one and scalar action of `−1` is determined by its weight vector when that vector is regular; this waits on §§1.2 and 1.4.
- **Highest weights and dual infinitesimal weights (§1.9)** — the map `λ ↦ w(λ)` from dominant weights of `Sp_{2n}`, `SO_{2n+1}`, `SO_{2n}` into `W_m`, its regularity, and inverses on the three images; it builds directly on the weight vectors now available, together with the integral models of §1.3.
- **The level-one algebraic cuspidal spectrum (§1.1)** — the predicate `Π_alg` on the cuspidal spectrum, which depends on the supplier AutomorphicFormsOnReductiveGroups; every count and classification later in the roadmap is stated in terms of it.
