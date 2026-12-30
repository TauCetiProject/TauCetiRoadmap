<!--tauceti-status:v1 {"roadmap":"FieldOfNorms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"field-level transitivity of ψ_{L/K}, change of finite base (0.3), strictly APF with i(L/K) and c(L/K), the elementary tower, abelian extensions, the cyclotomic tower","state":"partial"},{"id":"Layer 1","remaining":"non-Galois case of the norm estimates, valuation and residue field, A_K(L), the field structure, change of base","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.1–5.4: the embedding into the tilt, the completed perfection, perfectoidness, agreement with Fontaine–Wintenberger","state":"partial"}],"readme_sha":"89f499e8a8720e341fbd325b6fea89e960dc4433cd49283257fd3b70b407f7c3","roadmap":"FieldOfNorms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: FieldOfNorms

This file documents the status of the FieldOfNorms roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has its foundations. The fixing-subgroup model (0.0) and the definition of APF extensions (0.1) are done, and so are Herbrand functions for closed subgroups and two of the three APF stability statements. Layer 1 has the multiplicative field of norms (1.1) and the Galois case of the norm estimates, and Layer 5 has the sequence description of the tilt (5.0). The strictly APF theory, the elementary tower, the field structure and Layers 2–4 have not begun.

### Named results

- **Wintenberger's additivity estimate** — in a finite Galois extension of nonarchimedean local fields whose upper ramification group `G^u` is the whole group, `N(α + β) − N(α) − N(β)` has valuation at least `(p − 1)u/p` for integral `α` and `β`. This is 1.3(i) in the Galois case. ([`norm_add_sub_norm_sub_norm_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Herbrand.html#TauCeti.norm_add_sub_norm_sub_norm_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top))
- **Every integer is a norm, to high order** — under the same hypothesis, every integer of `K` is congruent to a norm from `L` modulo `𝔪_K^⌈u⌉`. This contains 1.3(ii) in the Galois case. ([`exists_norm_sub_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Approximation.html#TauCeti.exists_norm_sub_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top))
- **APF extensions through their finite levels, and stability at the top** — a separable `L/K` is arithmetically profinite exactly when each subfield `L^u` fixed by `G_K^u` is finite over `K`. From this, for `K ⊆ M ⊆ N` with `N/M` finite, `N/K` is APF exactly when `M/K` is (Wintenberger's Prop. 1.2.3). ([`isArithmeticallyProfinite_iff_forall_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FieldOfNorms/ArithmeticallyProfinite.html#IntermediateField.isArithmeticallyProfinite_iff_forall_finiteDimensional), [`isArithmeticallyProfinite_iff_of_finite_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FieldOfNorms/ArithmeticallyProfinite.html#IntermediateField.isArithmeticallyProfinite_iff_of_finite_top))
- **Finite subextensions and open subgroups** — taking fixing subgroups is an inclusion-reversing bijection from the finite subextensions of `L/K` onto the open subgroups containing `G_L`. With the topological isomorphism `G_L ≅ L.fixingSubgroup`, this completes 0.0. ([`finiteSubextensionEquivOpenSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finiteSubextensionEquivOpenSubgroup), [`absoluteGaloisGroupEquivFixingSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.html#IntermediateField.absoluteGaloisGroupEquivFixingSubgroup))
- **The tilt as compatible sequences** — for a complete ultrametric field, the tilt built from sequences `(x_n)` with `x_{n+1}^p = x_n` is isomorphic to Mathlib's tilt, and the `n`-th term of `x` is `(x^{1/p^n})^♯`. This is target 5.0. ([`tiltField.equivMathlibTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/FractionField.html#TauCeti.Perfectoid.tiltField.equivMathlibTilt))

### Notable definitions and infrastructure

- **The field of norms, multiplicatively** — the norm-compatible families over the finite subextensions form a commutative group with zero. Its units are `lim E^×`, and any cofinal system computes it. ([`fieldOfNorms`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/FieldOfNorms/Basic.html#TauCeti.fieldOfNorms))
- **Herbrand functions of closed subgroups** — `ψ_H` is an order automorphism of `ℝ` whenever every `G(t)·H` has finite index, and on `(−∞, u]` it agrees with a finite level. The group-level tower law `ψ_{H'} = ψ^H_{H'} ∘ ψ_H` holds in the same generality, with `ψ^H_{H'}` taken for the restricted filtration on `H`. ([`herbrandPsiOrderIso`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Herbrand.html#TauCeti.GroupFiltration.herbrandPsiOrderIso), [`herbrandPsi_restrict_herbrandPsi`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Filtration/Tower.html#TauCeti.GroupFiltration.herbrandPsi_restrict_herbrandPsi))

### Roadmap coverage

**Layer 0 is partial.**
- 0.0 and 0.1 are done, except the remark that an APF extension has finite residue extension: no declaration states it.
- 0.2 has the Herbrand function, its bijectivity, its agreement with finite levels and the group-level tower law. Transitivity in the field form `ψ_{L/K} = ψ_{L/E} ∘ ψ_{E/K}` is still missing. It needs the restriction of `F_K` to `G_E` identified with `F_E`, which the tree does not state here.
- 0.3 has "subextensions of APF are APF" and stability under finite extensions at the top. Change of finite base and all the strictly APF statements are missing.
- 0.4–0.7 are untouched: strictly APF, `i(L/K)`, `c(L/K)`, the elementary tower, abelian extensions and the cyclotomic tower.

**Layer 1 is partial.** 1.1 is done, and 1.3 holds in the Galois case, both (i) and (ii). The non-Galois case of 1.3 is missing, and so are 1.2 and 1.4–1.6.

**Layers 2–4 are untouched.**

**Layer 5 is partial.** 5.0 is done; 5.1–5.4 are untouched.

## The frontier

- **Field-level transitivity and change of base (0.2–0.3)** — identify the restriction of `F_K` to `G_E` with `F_E`, read the existing tower law as `ψ_{L/K} = ψ_{L/E} ∘ ψ_{E/K}`, and prove that for `M/K` finite, `N/K` is APF exactly when `N/M` is.
- **Strictly APF and the elementary tower (0.4–0.5)** — define `i(L/K)`, `c(L/K)`, elementary extensions and the tower `K_n`. Layer 1's ring `A_K(L)` needs them, since `r(E)` is defined through `i(L/E)`.
- **Norm estimates beyond the Galois case (1.3)** — read `i(E'/E)` through `ψ_{E'/E}` for non-Galois `E'/E`. Then prove the estimate `v_{E'}(α − β) ≥ t ⇒ v_E(Nα − Nβ) ≥ φ_{E'/E}(t)` that 1.5 rests on.
- **Valuation, `A_K(L)` and the field structure (1.2, 1.4–1.5)** — define the valuation on the existing carrier, then the ring `A_K(L)` and the addition as a limit of norms. This waits on 0.4–0.5.
- **Abelian extensions are strictly APF (0.6)** — [Hasse–Arf](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/Abelian.html#TauCeti.LocalFieldsRamification.hasseArf) and the graded embedding into the residue field are both in the tree. The argument is missing and needs 0.4.
