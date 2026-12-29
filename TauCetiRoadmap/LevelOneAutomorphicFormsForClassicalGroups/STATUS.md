<!--tauceti-status:v1 {"roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Π_alg (§1.1), integral models (§1.3), weights and dim multiplicativity (§1.4), K∞ vs W_ℝ, purity (§1.5), reconstruction (§1.6), counts (§1.7), root numbers (§1.8)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"75adc6f6977efad2aacfafb35b2da83d1fac72d121fa5aaa150a10fe06143e5b","roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LevelOneAutomorphicFormsForClassicalGroups

This file documents the status of the LevelOneAutomorphicFormsForClassicalGroups roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Several of its parts are in place: the real Weil representation ring `K∞` with its multiplication rules, effective cone and weight filtration (§1.2), and most of the archimedean dimension, determinant, Γ- and ε-factors (§1.4). So are the symmetric weight vectors with their regularity condition (§1.6) and, combinatorially, the highest-weight dictionary for `Sp_{2n}`, `SO_{2n+1}` and `SO_{2n}` (§1.9). The level-one algebraic cuspidal spectrum `Π_alg` has not begun, and nothing has landed in Layers 2 through 8.

### Named results

- **The highest-weight dictionary**: `w(λ)` is regular for each of the three types. The roadmap's three inverses are explicit bijections. [`symplecticEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.symplecticEquiv) maps onto the regular vectors of odd length, and [`oddOrthogonalEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.oddOrthogonalEquiv) onto the regular non-integral vectors of even length. [`evenOrthogonalEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.evenOrthogonalEquiv) maps onto the regular integral vectors of length divisible by four. In type `D`, [two weights share an image exactly when they agree up to sign](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/HighestWeight.html#TauCeti.ModularForm.ClassicalWeightVector.ofEvenOrthogonal_eq_ofEvenOrthogonal_iff).
- **The multiplication rule for induced parameters**: [`ind_mul_ind`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.ind_mul_ind) proves `I_a I_b = I_{a+b} + I_{a−b}` in `K∞`, with `I₀ = 1 + e`. Layer 2 computes its Rankin–Selberg parameters with this rule.
- **The effective-cone criterion**: by [`mem_effectiveCone_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.mem_effectiveCone_iff), an element of `K∞` is the class of a genuine representation exactly when all its coefficients on `1, e, I_w` are nonnegative.
- **Additivity of the archimedean Γ-factor**: by [`gammaFactor_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.gammaFactor_add), `Γ(s, U + V) = Γ(s, U) Γ(s, V)` away from the poles `s ∈ −½ℕ`. On genuine representations it [holds for every `s`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.gammaFactor_add_of_mem_effectiveCone).
- **The ε-factor detects the determinant**: by [`epsilonFactor_sq_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.epsilonFactor_sq_eq_one_iff), `ε(U)` is `±1` exactly when `det U = 1`, and `±i` otherwise. This is the sign phenomenon behind the root numbers of §1.8.

### Notable definitions and infrastructure

- **The real Weil representation ring**: [`RealWeilRepRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing) realizes `K∞` through characters, as a subring of `ℤ[T;T⁻¹] × ℤ` with basis `1, e, I_w`. Every archimedean parameter in the roadmap is an element of this ring.
- **The weight filtration**: [`filtration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.filtration) is `K∞^{≤w}`. It has an exact membership criterion, nests in `K∞^{≤w+2}`, and is not a subring. It will hold the parameters of motivic weight at most `w`.
- **Classical weight vectors**: [`ClassicalWeightVector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector) is `W_m`, stored by doubled integer coordinates, with regularity and [integrality](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.IsIntegral) predicates. It indexes the counts `N(w)` and `N⊥(w)` of §1.7, and the highest-weight dictionary takes its values here.

### Roadmap coverage

Layer 1 is partial:

- **§1.2:** proved, except the identification of `K∞` with the Grothendieck ring of `W_ℝ`-representations.
- **§1.4:** dimension, determinant, Γ (with additivity) and ε are defined and computed on the basis, including the check `ε(I₀) = i`. Three things are missing: the additive weights, the multiplicativity of `dim`, and the comparison with AutomorphicLFunctionsAndLocalFactors.
- **§1.6:** the weight vectors and regularity are proved, but the reconstruction of a regular parameter is not.
- **§1.9:** the map, its regularity and the three explicit inverses are proved, on dominant weights given as integer sequences. Two things are not in the index: a connection to the integral models of §1.3 or to LieHighestWeight, and the `(d_G, m_G)` table.
- **§§1.1, 1.3, 1.5, 1.7 and 1.8:** not begun.

Layers 2 through 8 are untouched. Some imported inputs exist elsewhere in Tau Ceti, such as an Odlyzko kernel and the Siegel modular group, but none of these layers' own milestones has landed.

## The frontier

- **Weights and the rest of §1.4**: define the additive weights on `K∞` (`0` for `1` and `e`, `±w/2` for `I_w`), and prove `dim(UV) = dim U · dim V`. Then compare `Γ` and `ε` with AutomorphicLFunctionsAndLocalFactors §AL.1.4 under `recGL`, including the factor `2` in `Γ_ℂ`.
- **Reconstruction from regular weights (rest of §1.6)**: show that an effective parameter of dimension `m`, determinant one and scalar action of `−1` is determined by its regular weight vector. Dimension and determinant are available, so this waits only on the weights.
- **Integral classical groups (§1.3)**: build the `SO_{2n+1}` and `SO_{2n}` models from the split forms and the list of permitted groups. The symplectic group scheme already exists. This would also anchor the §1.9 dictionary in actual groups.
- **The level-one algebraic cuspidal spectrum (§1.1)**: define the predicate `Π_alg` on the cuspidal spectrum of AutomorphicFormsOnReductiveGroups. Every later count, root-number formula (§1.8) and classification is stated in terms of it.
- **Identifying `K∞` with representations of `W_ℝ` (last item of §1.2)**: connect the character model to the Grothendieck ring of semisimple `W_ℝ`-representations trivial on `ℝ_{>0}` from AutomorphicFormsOnReductiveGroups §2.5.
