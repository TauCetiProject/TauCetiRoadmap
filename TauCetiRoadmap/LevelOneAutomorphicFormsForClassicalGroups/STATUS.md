<!--tauceti-status:v1 {"roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Π_alg (§1.1), integral models (§1.3), weights and dim multiplicativity on K∞ (§1.4), K∞ vs W_ℝ, reconstruction (§1.6), counts, root numbers, highest weights","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"68fcaad5d4534f179c7a621c320b46e79598e3317b2412f5168f3b9e4e2dc5f7","roadmap":"LevelOneAutomorphicFormsForClassicalGroups","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: LevelOneAutomorphicFormsForClassicalGroups

This file documents the status of the LevelOneAutomorphicFormsForClassicalGroups roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. It has the real Weil representation ring `K∞` with its multiplication rules, effective cone and weight filtration (§1.2), most of the archimedean dimension, determinant, Γ- and ε-factors (§1.4), and the symmetric weight vectors with their regularity condition (§1.6). The level-one algebraic cuspidal spectrum has not begun, and nothing has landed in Layers 2 through 8.

### Named results

- **The multiplication rule for induced parameters**: [`ind_mul_ind`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.ind_mul_ind) proves `I_a I_b = I_{a+b} + I_{a−b}` in `K∞`, with `I₀ = 1 + e`. Layer 2 computes its Rankin–Selberg parameters with this rule.
- **The effective-cone criterion**: by [`mem_effectiveCone_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.mem_effectiveCone_iff), an element of `K∞` is the class of a genuine representation exactly when all its coefficients on `1, e, I_w` are nonnegative.
- **Additivity of the archimedean Γ-factor**: by [`gammaFactor_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.gammaFactor_add), `Γ(s, U + V) = Γ(s, U) Γ(s, V)` away from the poles `s ∈ −½ℕ`. By [`gammaFactor_add_of_mem_effectiveCone`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.gammaFactor_add_of_mem_effectiveCone), this holds for every `s` on genuine representations.
- **The ε-factor detects the determinant**: by [`epsilonFactor_sq_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/LocalFactors.html#TauCeti.ClassFieldTheory.RealWeilRepRing.epsilonFactor_sq_eq_one_iff), `ε(U)` is `±1` exactly when `det U = 1`, and `±i` otherwise. This is the sign phenomenon behind the root numbers of §1.8.
- **Repeated coordinates of regular weight vectors**: by [`isRegular_iff_no_repeated_coordinates_except_central_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero), the only repeated coordinates are the central pair of zeros when the dimension is divisible by four. This matches the roadmap's ordered definition of regularity.

### Notable definitions and infrastructure

- **The real Weil representation ring**: [`RealWeilRepRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing) realizes `K∞` through characters, as a subring of `ℤ[T;T⁻¹] × ℤ` with basis `1, e, I_w`. A parameter is [determined by its character](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.character_injective). Every archimedean parameter in the roadmap is an element of this ring.
- **The weight filtration**: [`filtration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/RepresentationRing.html#TauCeti.ClassFieldTheory.RealWeilRepRing.filtration) is `K∞^{≤w}`. It has an exact membership criterion and nests in `K∞^{≤w+2}`, and it is not a subring. It will hold the parameters of motivic weight at most `w`.
- **Classical weight vectors**: [`ClassicalWeightVector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.html#TauCeti.ModularForm.ClassicalWeightVector) is `W_m`, stored by doubled integer coordinates, with a regularity predicate. It indexes the counts `N(w)` and `N⊥(w)` of §1.7 and is the target of the highest-weight dictionary of §1.9.

### Roadmap coverage

Layer 1 is partial:

- **§1.2:** proved, except the identification of `K∞` with the Grothendieck ring of `W_ℝ`-representations.
- **§1.4:** dimension, determinant, Γ (with additivity) and ε are defined and computed on the basis. Three things are missing: the additive weights, the multiplicativity of `dim`, and the comparison with the archimedean factors of AutomorphicLFunctionsAndLocalFactors.
- **§1.6:** the weight vectors and regularity are proved, but the reconstruction of a regular parameter is not.
- **§§1.1, 1.3, 1.5, 1.7, 1.8 and 1.9:** not begun.

Layers 2 through 8 are untouched. Some imported inputs exist elsewhere in Tau Ceti, such as the Odlyzko kernel that §2.2 takes from another roadmap, but none of these layers' own milestones has landed.

## The frontier

- **Weights and the rest of §1.4**: define the additive weights on `K∞` (`0` for `1` and `e`, `±w/2` for `I_w`), and prove `dim(UV) = dim U · dim V`. Then compare `Γ` and `ε` with AutomorphicLFunctionsAndLocalFactors §AL.1.4 under `recGL`, including the factor `2` in `Γ_ℂ`.
- **Reconstruction from regular weights (rest of §1.6)**: show that an effective parameter of dimension `m`, determinant one and scalar action of `−1` is determined by its regular weight vector. Dimension and determinant are now available, so this waits only on the weights.
- **Identifying `K∞` with representations of `W_ℝ` (last item of §1.2)**: connect the character model to the Grothendieck ring of semisimple `W_ℝ`-representations trivial on `ℝ_{>0}` from AutomorphicFormsOnReductiveGroups §2.5.
- **The level-one algebraic cuspidal spectrum (§1.1)**: define the predicate `Π_alg` on the cuspidal spectrum of AutomorphicFormsOnReductiveGroups. Every later count, root-number formula (§1.8) and classification is stated in terms of it.
- **Highest weights and dual infinitesimal weights (§1.9)**: build the map `λ ↦ w(λ)` for `Sp_{2n}`, `SO_{2n+1}` and `SO_{2n}`, prove its regularity, and give its inverses on the three images. It also needs the integral models of §1.3.
