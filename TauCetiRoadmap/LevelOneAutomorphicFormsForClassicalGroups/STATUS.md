<!--tauceti-status:v1 {"roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Π_alg (§1.1), integral models (§1.3), additive weights and dim multiplicativity (§1.4), K∞ vs W_ℝ, purity (§1.5), reconstruction (§1.6), counts, root numbers","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Leech degree 12 and lower bounds via Mathieu forms (§§8.4–8.5), orbit-sum basis (§8.3), theta coefficients (§8.6), §§8.1–8.2 and 8.7–8.11","state":"partial"}],"readme_sha":"147faaae655e0ad68e284cfcc23e2df6c112a022efee1360d7a5dc48e540390c","roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: LevelOneAutomorphicFormsForClassicalGroups

This file documents the status of the LevelOneAutomorphicFormsForClassicalGroups roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Its archimedean bookkeeping is mostly in place: the ring `K∞` (§1.2), most of the local invariants (§1.4), regular weight vectors (§1.6) and the highest-weight dictionary (§1.9). The cuspidal spectrum `Π_alg` has not begun. Layer 8 has now started with the invariant alternating forms of Niemeier lattices (§8.5), and that work is done for rooted lattices and partial for Leech. Layers 2 through 7 are untouched.

### Named results

- **The highest-weight dictionary**: for `Sp_{2n}`, `SO_{2n+1}` and `SO_{2n}`, the map `λ ↦ w(λ)` lands in regular weight vectors and has explicit inverses onto the right images. For example, [`symplecticEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.symplecticEquiv) maps onto the regular vectors of odd length. In type `D`, [two weights share an image exactly when they agree up to sign](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.ofEvenOrthogonal_eq_ofEvenOrthogonal_iff).
- **Root lattices have no invariant alternating forms** (Chenevier–Taïbi, Proposition 4.1): if the roots of an integral lattice span, it has [no nonzero invariant alternating form of positive degree](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/InvariantAlternatingForms.html#TauCeti.IntegralLattice.invariantAlternatingForms_eq_bot_of_roots_span). This covers [all 23 rootful Niemeier lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/InvariantAlternatingForms.html#TauCeti.RootfulNiemeierType.invariantAlternatingForms_lattice_eq_bot).
- **The Leech lattice's invariant forms live in codeword degrees**: they [vanish unless `g ∈ {0, 8, 12, 16, 24}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/InvariantAlternatingForms.html#TauCeti.Sporadic.Co0.invariantAlternatingForms_leechLattice_eq_bot). Because [every Leech isometry has determinant one](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/NormalClosure.html#TauCeti.Sporadic.Co0.det_eq_one), degree 24 is exactly a line.
- **The multiplication rule for induced parameters**: [`ind_mul_ind`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.ind_mul_ind) proves `I_a I_b = I_{a+b} + I_{a−b}` in `K∞`, with `I₀ = 1 + e`. This is the rule Layer 2 will use for its Rankin–Selberg parameters.
- **The ε-factor detects the determinant**: by [`epsilonFactor_sq_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.epsilonFactor_sq_eq_one_iff), `ε(U)` is `±1` exactly when `det U = 1`, and `±i` otherwise. This is the sign behind the root numbers of §1.8.

### Notable definitions and infrastructure

- **The real Weil representation ring**: [`RealWeilRepRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing) realizes `K∞` through characters, with basis `1, e, I_w`, an effective cone and a weight filtration. Every archimedean parameter in the roadmap is meant to live here.
- **Classical weight vectors**: [`ClassicalWeightVector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector) is `W_m`, stored by doubled coordinates, with predicates for regularity and integrality. It indexes the counts of §1.7.
- **Invariant alternating forms of a lattice**: [`invariantAlternatingForms`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/InvariantAlternatingForms.html#TauCeti.IntegralLattice.invariantAlternatingForms) gives the harmonic sources of the weight-13 theta map. It comes with [transport along isometries](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/InvariantAlternatingForms.html#TauCeti.IntegralLattice.Isometry.invariantAlternatingFormsEquiv) and a top-degree criterion in terms of determinants.

### Roadmap coverage

**Layer 1 is partial:**

- **§1.2** is proved, except that `K∞` is not yet identified with the Grothendieck ring of `W_ℝ`-representations.
- **§1.4** has dimension, determinant, `Γ` and `ε`, but not the additive weights. Only a motivic weight on irreducibles exists. Also missing are `dim(UV) = dim U · dim V` and the comparison with AutomorphicLFunctionsAndLocalFactors.
- **§1.6** has regularity but not the reconstruction of a regular parameter.
- **§1.9** is combinatorial only.
- **§§1.1, 1.3, 1.5, 1.7 and 1.8** have not begun.

**Layer 8 is partial.** §8.5 is done for lattices spanned by roots. For Leech, the vanishing outside codeword degrees and the degree-24 line are done, and degrees 8 and 16 are bounded above by one. The rest of Layer 8 has not begun: §§8.1–8.2, the orbit-sum basis and Mathieu forms of §§8.3–8.4, the theta coefficients of §8.6, and §§8.7–8.11.

**Layers 2 through 7 are untouched.** An Odlyzko kernel exists elsewhere in Tau Ceti, but none of these layers' own milestones is in the index.

## The frontier

- **Leech forms in degrees 8, 12 and 16 (§§8.4–8.5)**: three things remain. Bound degree 12 by one. Construct the Mathieu forms `ω_g` and prove they are nonzero and `O(Leech)`-invariant, which gives the lower bounds. Then transport the result to every rootless rank-24 lattice through the uniqueness of the rootless class.
- **Weights and the rest of §1.4**: define the additive weights `0` and `±w/2` on `K∞`, prove that `dim` is multiplicative, and compare `Γ` and `ε` with AutomorphicLFunctionsAndLocalFactors §AL.1.4 under `recGL`.
- **Reconstruction from regular weights (§1.6)**: show that an effective parameter of dimension `m` and determinant one, on which `−1` acts by a scalar, is determined by its regular weight vector. This waits only on the weights.
- **Integral classical groups (§1.3)**: build the `SO_{2n+1}` and `SO_{2n}` models, then anchor the §1.9 dictionary in actual groups.
- **The level-one algebraic cuspidal spectrum (§1.1)**: define `Π_alg` on the cuspidal spectrum of AutomorphicFormsOnReductiveGroups. Every later count, root-number formula and classification is stated in its terms.
