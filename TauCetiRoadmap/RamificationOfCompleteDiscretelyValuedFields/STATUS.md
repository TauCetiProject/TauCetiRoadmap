<!--tauceti-status:v1 {"roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3a","remaining":"Hasse-Arf without residue finiteness, with residue enlargement, proalgebraic unit groups and graded norm-kernel components","state":"partial"},{"id":"Layer 4a","remaining":"pro-p wild inertia and local-field agreement in 4a.1; the open-subgroup identity of 4a.2; all of 4a.3","state":"partial"}],"readme_sha":"a180570da56501e62099b5feef9c3e2d5fba0cc12f8c1d731b20da3564b64dcb","roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: RamificationOfCompleteDiscretelyValuedFields

This file documents the status of the RamificationOfCompleteDiscretelyValuedFields roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite theory of §§3a.1–3a.2 is in place for discrete valuation rings without residue finiteness: Hilbert's different formula, Herbrand's theorem, tower transitivity and the correspondence of jumps. The absolute upper filtration of §4a.1 now has its finite projections and its identification of `G_K^(0+)` with wild inertia. Still missing are the general Hasse–Arf theorem with its proalgebraic prerequisites, the open-subgroup identity of §4a.2, and all of §4a.3.

### Named results

- **Hilbert's different formula**: for a faithful finite group action on discrete valuation rings with a separable residue extension, the different is `𝔪_B` raised to `Σ (#G_i − 1)` ([`differentIdeal_eq_pow_maximalIdeal_of_separable_residue`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Different.html#TauCeti.differentIdeal_eq_pow_maximalIdeal_of_separable_residue)).
- **Herbrand's theorem**: the image of the upper group `G^v` in `G/H` is the upper group `(G/H)^v` of the quotient acting on the fixed ring `B^H` ([`map_mk'_upperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/Basic.html#TauCeti.IsLocalRing.map_mk'_upperRamificationGroup)).
- **Transitivity of the Herbrand function**: `φ_(M/K) = φ_(L/K) ∘ φ_(M/L)` for `L = M^H`, with the inverse law `ψ_(M/K) = ψ_(M/L) ∘ ψ_(L/K)` alongside ([`herbrandFun_tower`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/Basic.html#TauCeti.IsLocalRing.herbrandFun_tower)).
- **Finite projections of the absolute upper filtration**: over a henselian (for instance complete) discretely valued base with perfect residue field, restriction maps `G_K^u` onto `Gal(M/K)^u` at every finite Galois level ([`map_restrictNormalHom_absoluteUpperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.map_restrictNormalHom_absoluteUpperRamificationGroup)).
- **`G_K^(0+)` is wild inertia**: in the same setting, the closure of `⋃_(u>0) G_K^u` is exactly the inverse limit of the finite `G_1` ([`topologicalClosure_iSup_absoluteUpperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.topologicalClosure_iSup_absoluteUpperRamificationGroup)).

### Notable definitions and infrastructure

- The [Herbrand function](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.herbrandFun) and the [upper ramification groups](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.upperRamificationGroup) live on any finite group acting on a local ring. The local-field functions of the completed roadmap are [an instance](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/Basic.html#TauCeti.LocalFieldsRamification.coe_herbrand_eq_herbrandFun) of them, so every general theorem specializes to the local-field case.
- The [absolute upper ramification group](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.absoluteUpperRamificationGroup) `G_K^u` is defined relative to a valuation subring of the algebraic closure, through decomposition groups at finite levels. It is closed, decreasing and normal when `O` is invariant, and [at `0` it is Mathlib's inertia](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.absoluteUpperRamificationGroup_zero) for every field.
- The transition function `φ_H ∘ ψ_G`, the finite-level form of `ψ_(L/K)` for non-Galois `L/K`, is known to be [independent of the Galois level](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/TransitionFunction.html#TauCeti.IsLocalRing.herbrandFun_inverseHerbrandFun_integralClosure_tower). It satisfies [Serre's integral formula](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/TransitionFunction.html#TauCeti.IsLocalRing.herbrandFun_inverseHerbrandFun_eq_integral_div_finrank), and it underlies the [finite-level subgroup identity](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.subgroupOf_upperRamificationGroup) `H ∩ G^v = H^(φ_H(ψ_G(v)))`.

### Roadmap coverage

**Layer 3a** is partial.
- §3a.1 is done. It includes the graded embeddings, the [tame quotient being cyclic](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.isCyclic_ramificationGroupGraded_zero), [`G_1` as the Sylow `p`-subgroup of `G_0`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupOneSylow), and Hilbert's formula.
- §3a.2 is done. It covers the analytic package, the [correspondence of jumps](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Jump.html#TauCeti.IsLocalRing.upperJump_herbrandFun_iff), Herbrand's theorem with its [field form](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/IntegralClosure.html#TauCeti.IsLocalRing.map_normalAutEquivQuotient_map_mk'_upperRamificationGroup_integralClosure), tower transitivity and the [tower intersection formula](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/IntegralClosure.html#TauCeti.IsLocalRing.comap_restrictScalarsHom_upperRamificationGroup_integralClosure).
- §3a.3 is untouched. The index has Hasse–Arf only in the completed roadmap's local-field form, and none of residue enlargement, proalgebraic unit groups or graded norm kernels.

**Layer 4a** is partial.
- §4a.1 has everything except three items: the pro-`p` statement (and triviality in residue characteristic zero) for the general wild inertia, triviality of the intersection of all `G_K^u`, and agreement with the local-field absolute filtration. The local-field filtration has its own versions of these.
- §4a.2 has the finite-level identity, the independence of `ψ_(L/K)` from `M`, and the finite-level integral formula. It lacks the open-subgroup identity and the absolute integral formula.
- §4a.3 is untouched.

## The frontier

- **The open-subgroup identity** (`comap_mapOfAlgebra_absoluteUpperRamificationGroup`): `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))`. The finite projections over `K` and `L`, Herbrand's theorem between levels and the level-independent `ψ_(L/K)` are all available, so what remains is matching the two conditions at the levels `M′ ⊇ L` through `mapOfAlgebra`.
- **Wild inertia is pro-`p`**: `TauCeti.IsProP p P_K` for the general `G_K^(0+)`, and `P_K = 1` in residue characteristic zero. Each finite `G_1` is already known to be a `p`-group; what remains is the passage to the limit.
- **Agreement with the local-field filtration**: on a nonarchimedean local field, `G_K^u` should coincide with the completed roadmap's absolute upper groups, inertia and wild inertia.
- **Hasse–Arf without residue finiteness** (`hasseArf_dvd_sum_card_ramificationGroup`): this needs residue enlargement, the proalgebraic unit groups with their component groups, and graded norm kernels. These depend on ReductiveGroups, SchemeAndStackFoundations and AdicSpacesPartII.
- **Completed maximal unramified base change (§4a.3)**: this needs a maximal unramified extension over a general complete discretely valued field, which the README says the pinned libraries provide only for local fields.
