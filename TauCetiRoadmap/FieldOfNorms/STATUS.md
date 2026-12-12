<!--tauceti-status:v1 {"roadmap":"FieldOfNorms","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1–0.6: APF definition, Herbrand functions, stability, strictly APF with i(L/K) and c(L/K), the elementary tower, abelian extensions","state":"partial"},{"id":"Layer 1","remaining":"1.3 beyond the prime-degree Galois case of (i), then the carrier, valuation, A_K(L), field structure and change of base","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c6b141c8c41ee54831dee497ed07a2d0fef722110e5d70c1757be0fe65ebda28","roadmap":"FieldOfNorms","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: FieldOfNorms

This file documents the status of the FieldOfNorms roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Galois-theoretic groundwork of Layer 0 (target 0.0) is done, and the first special case of Layer 1's norm estimates is in place. Nothing about APF extensions themselves has started: no definition, Herbrand functions, stability or elementary tower. The field of norms, its Galois-group isomorphism, full faithfulness and the comparison with tilting (Layers 2–5) are untouched.

### Named results

- **The fixing-subgroup model of `G_L`**: for a separable intermediate field `M` of `AlgebraicClosure K`, the absolute Galois group of `M` is isomorphic as a topological group to `M.fixingSubgroup` in `G_K`. This is how every later layer reads `G_L` inside `G_K`. ([`IntermediateField.absoluteGaloisGroupEquivFixingSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.html#IntermediateField.absoluteGaloisGroupEquivFixingSubgroup))
- **Finite subextensions and open subgroups**: for `L/K` separable inside a normal `Ω/K`, taking fixing subgroups is an inclusion-reversing bijection from the finite subextensions of `L/K` onto the open subgroups of `Gal(Ω/K)` containing `L.fixingSubgroup`. It is how each open `G_K(u)·G_L` will become a finite subextension `E_u`. ([`IntermediateField.finiteSubextensionEquivOpenSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finiteSubextensionEquivOpenSubgroup))
- **Degree equals index**: the degree of a separable intermediate field of a normal extension equals the index of its fixing subgroup. ([`IntermediateField.finrank_eq_fixingSubgroup_index_of_le_separableClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finrank_eq_fixingSubgroup_index_of_le_separableClosure))
- **The norm estimate in prime degree**: in a Galois extension of prime degree `p` whose upper ramification group `G^u` is the whole group, `N(α + β) − N(α) − N(β)` has valuation at least `(p − 1)u/p` for integral `α` and `β`. This is the cyclic case of 1.3(i). ([`TauCeti.norm_add_sub_norm_sub_norm_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Herbrand.html#TauCeti.norm_add_sub_norm_sub_norm_mem_maximalIdeal_pow_of_upperRamificationGroup_eq_top))

### Notable definitions and infrastructure

- **Hilbert's lower bound for the different**: when the lower ramification group `G_t` is all of `Gal(L/K)`, the different exponent is at least `(t + 1)([L : K] − 1)`. The prime-degree norm estimate rests on this bound. ([`TauCeti.succ_mul_finrank_sub_one_le_differentExponent_of_lowerRamificationGroup_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Different/Hilbert.html#TauCeti.succ_mul_finrank_sub_one_le_differentExponent_of_lowerRamificationGroup_eq_top))
- **The inverse Herbrand function below the first jump**: when `G^u` is the whole Galois group, the inverse Herbrand function fixes `u`. This is the finite-level fact that turns upper-numbering hypotheses into lower-numbering ones. ([`TauCeti.LocalFieldsRamification.inverseHerbrand_eq_self_of_upperRamificationGroup_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/Basic.html#TauCeti.LocalFieldsRamification.inverseHerbrand_eq_self_of_upperRamificationGroup_eq_top))

### Roadmap coverage

Layer 0 is partial. Target 0.0 is done, both the open-subgroup description and the topological isomorphism. Targets 0.1–0.6 are untouched: the APF definition, the Herbrand functions `ψ_{L/K}` for closed subgroups, stability, strictly APF with `i(L/K)` and `c(L/K)`, the elementary tower, and abelian extensions. Layer 1 is partial only in the narrow sense that 1.3(i) holds in the Galois case of prime degree. Its other milestones are untouched: the carrier, the valuation and residue field, the ring `A_K(L)`, the field structure and change of base. Layers 2–5 are untouched.

## The frontier

- **APF extensions (0.1)**: define APF by openness of every `G_K(u)·G_L`. Attach the finite subextension `E_u` through the open-subgroup correspondence, and show that `u ↦ E_u` is monotone with union `L` and that finite separable extensions are APF. This needs the upper filtration `F_K` from FilteredLocalGaloisGroups Layer 2.
- **The rest of the norm estimates (1.3)**: extend (i) from prime degree to totally ramified `p`-power extensions through transitivity in towers (Lem. 2.2.2.1), and treat the non-Galois case through `ψ_{E'/E}`. Then prove the approximation statement (ii). Stating the bound in terms of `i(E'/E)` needs 0.4.
- **Herbrand functions and stability (0.2–0.3)**: extend `ψ_{L/K}` from open subgroups to closed ones with every `G_K(t)·G_L` open. Prove transitivity and the three stability statements, which come down to an index identity.
- **The elementary tower (0.4–0.5)**: the invariants `i(L/K)` and `c(L/K)`, elementary extensions and the tower `K_n`. Layer 1's ring `A_K(L)` depends on these, since `r(E)` is defined through `i(L/E)`.
- **Abelian extensions are strictly APF (0.6)**: this covers the cyclotomic tower and every `ℤ_p`-extension with finite residue extension. It needs Hasse–Arf and the graded embeddings into the residue field from the local-fields ramification roadmap, together with 0.4.
