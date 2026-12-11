<!--tauceti-status:v1 {"roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Π_alg (§1.1), invariants on K∞ (§1.4), K∞ vs W_ℝ-representations, regular-parameter reconstruction (§1.6), counts, root numbers, highest weights","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ead84c8bffc62beefd1bb22b57bc6436b8fa1b4dd4a13608799b234aa6ed53ec","roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: LevelOneAutomorphicFormsForClassicalGroups

This file documents the status of the LevelOneAutomorphicFormsForClassicalGroups roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundational pieces of Layer 1 are in place: the real Weil representation ring `K∞` with its multiplication rules, effective cone and weight filtration (§1.2), and the symmetric weight vectors with their regularity condition (§1.6). The level-one cuspidal spectrum, the invariants on `K∞`, and everything from the explicit-formula exclusions through to the Siegel side have not begun.

### Named results

- **The multiplication rule for induced parameters** — [`ind_mul_ind`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.ind_mul_ind): `I_a I_b = I_{a+b} + I_{a−b}` in `K∞`, with `I₀ = 1 + e`, the rule that the Rankin–Selberg parameters of Layer 2 are computed with.
- **The effective-cone criterion** — [`mem_effectiveCone_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.mem_effectiveCone_iff): an element of `K∞` is the class of a genuine representation exactly when all its coefficients on `1, e, I_w` are nonnegative.
- **Characters determine parameters** — [`range_character`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.range_character) and [`character_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.character_injective): a virtual parameter is determined by its restriction to the unit circle together with its trace at `j`, and the possible characters are exactly the pairs `(f, c)` with `f` symmetric and `c ≡ f(1) mod 2`.
- **Repeated coordinates of regular weight vectors** — [`isRegular_iff_no_repeated_coordinates_except_central_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero): the only repeated coordinates of a regular weight vector are the central pair of zeros when the dimension is divisible by four, which matches the roadmap's ordered definition.

### Notable definitions and infrastructure

- **The real Weil representation ring** — [`RealWeilRepRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing) realizes `K∞` through characters, as a subring of `ℤ[T;T⁻¹] × ℤ`, with the [basis](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.basis) `1, e, I_w` and a [motivic weight](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.Irr.motivicWeight) on basis labels. Every archimedean parameter in the roadmap will be an element of this ring.
- **The weight filtration** — [`filtration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.filtration) is `K∞^{≤w}`. It has an exact membership criterion and nests as `K∞^{≤w} ⊆ K∞^{≤w+2}`, and [`I_w²` escapes it](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.ind_mul_self_notMem_filtration), so it is not a subring. It is where the parameters of motivic weight at most `w` will live.
- **Classical weight vectors** — [`ClassicalWeightVector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector) is `W_m`, stored by doubled integer coordinates, with [regularity](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.IsRegular). It indexes the counts `N(w)` and `N⊥(w)` of §1.7 and is the target of the highest-weight dictionary of §1.9.

### Roadmap coverage

Layer 1 is partial. In §1.2 the ring, its basis, the multiplication rules, the effective cone and the filtration are proved. The identification of this character model with the Grothendieck ring of `W_ℝ`-representations from AutomorphicFormsOnReductiveGroups is not established. In §1.6 the weight vectors, the doubled-coordinate bijection and regularity are proved, but the reconstruction of a regular parameter from its weights is not. §§1.1, 1.3, 1.4, 1.5, 1.7, 1.8 and 1.9 have not begun. Layers 2 through 8 are untouched.

## The frontier

- **Dimension, determinant, gamma and epsilon on `K∞` (§1.4)** — define the additive dimension, the multiplicative determinant `det I_w = e^{w+1}`, the weights, and the multiplicative `Γ(s, −)` and `ε(−)`. With the ring now available this is unblocked, except for the comparison with the archimedean factors of AutomorphicLFunctionsAndLocalFactors.
- **Reconstruction from regular weights (rest of §1.6)** — show that an effective parameter of dimension `m`, determinant one and scalar action of `−1` is determined by its regular weight vector. This waits on the dimension, determinant and weights of §1.4.
- **Identifying `K∞` with representations of `W_ℝ` (last item of §1.2)** — connect the character model to the Grothendieck ring of semisimple `W_ℝ`-representations trivial on `ℝ_{>0}` from AutomorphicFormsOnReductiveGroups §2.5.
- **Highest weights and dual infinitesimal weights (§1.9)** — the map `λ ↦ w(λ)` for `Sp_{2n}`, `SO_{2n+1}` and `SO_{2n}`, its regularity, and its inverses on the three images. It builds on the weight vectors together with the integral models of §1.3.
- **The level-one algebraic cuspidal spectrum (§1.1)** — the predicate `Π_alg` on the cuspidal spectrum of AutomorphicFormsOnReductiveGroups, in terms of which every later count and classification is stated.
