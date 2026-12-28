<!--tauceti-status:v1 {"roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3a","remaining":"Hasse–Arf without residue finiteness, with residue enlargement, proalgebraic unit groups and graded norm-kernel components","state":"partial"},{"id":"Layer 4a","remaining":"G_K^0 = I_K over a general base in 4a.1; the open-subgroup identity and absolute integral formula of 4a.2; all of 4a.3","state":"partial"}],"readme_sha":"a180570da56501e62099b5feef9c3e2d5fba0cc12f8c1d731b20da3564b64dcb","roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: RamificationOfCompleteDiscretelyValuedFields

This file documents the status of the RamificationOfCompleteDiscretelyValuedFields roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite theory of §§3a.1–3a.2 is done without residue finiteness. The absolute upper filtration of §4a.1 is done except for one point: over a general base, its term at `0` has not been identified with the subgroup fixing `K^ur`. Still missing are the general Hasse–Arf theorem with its proalgebraic prerequisites, the open-subgroup identity of §4a.2 and all of §4a.3.

### Named results

- **Hilbert's different formula**: for a faithful finite group action on discrete valuation rings with separable residue extension, the different is `𝔪_B` raised to `Σ (#G_i − 1)` ([`differentIdeal_eq_pow_maximalIdeal_of_separable_residue`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Different.html#TauCeti.differentIdeal_eq_pow_maximalIdeal_of_separable_residue)).
- **Herbrand's theorem**: the image of `G^v` in `G/H` is the upper group `(G/H)^v` of the quotient acting on `B^H` ([`map_mk'_upperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/Basic.html#TauCeti.IsLocalRing.map_mk'_upperRamificationGroup)). Its companion, [tower transitivity](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/Basic.html#TauCeti.IsLocalRing.herbrandFun_tower) `φ_(M/K) = φ_(L/K) ∘ φ_(M/L)`, is also proved.
- **Finite projections of the absolute upper filtration**: over a henselian (for instance complete) discretely valued base with perfect residue field, restriction maps `G_K^u` onto `Gal(M/K)^u` at every finite Galois level ([`map_restrictNormalHom_absoluteUpperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.map_restrictNormalHom_absoluteUpperRamificationGroup)).
- **Wild inertia is pro-`p`**: in residue characteristic `p`, the inverse limit `P_K` of the finite `G_1` is pro-`p` ([`isProP_absoluteFirstRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.isProP_absoluteFirstRamificationGroup)). It is trivial in characteristic zero. With perfect residue field it is the closure of `⋃_(u>0) G_K^u` ([`topologicalClosure_iSup_absoluteUpperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.topologicalClosure_iSup_absoluteUpperRamificationGroup)).
- **Agreement with local fields**: on a nonarchimedean local field the general `G_K^u` is the completed roadmap's absolute upper filtration ([`absoluteUpperRamificationGroup_eq_localAbsoluteUpperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/ValuationSubring.html#ValuationSubring.absoluteUpperRamificationGroup_eq_localAbsoluteUpperRamificationGroup)). Its terms at `0` and `0+` are Tau Ceti's inertia and wild inertia.

### Notable definitions and infrastructure

- The [Herbrand function](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.herbrandFun) and the [upper ramification groups](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.upperRamificationGroup) are defined for any finite group acting on a local ring, so every general theorem specializes to the local-field case.
- The [absolute upper ramification group](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.absoluteUpperRamificationGroup) `G_K^u` is defined relative to a valuation subring `O` of the algebraic closure, through decomposition groups at the finite levels. The [absolute first ramification group](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.absoluteFirstRamificationGroup) is defined the same way and gives `P_K` without passing through closures. For every field, the [term at `0` is Mathlib's inertia](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#ValuationSubring.absoluteUpperRamificationGroup_zero).
- The transition function `φ_H ∘ ψ_G` is the finite-level form of `ψ_(L/K)` for non-Galois `L/K`. It is [independent of the Galois level](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/Herbrand/TransitionFunction.html#TauCeti.IsLocalRing.herbrandFun_inverseHerbrandFun_integralClosure_tower) and satisfies [Serre's integral formula](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/TransitionFunction.html#TauCeti.IsLocalRing.herbrandFun_inverseHerbrandFun_eq_integral_div_finrank). It also underlies the [finite-level subgroup identity](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.subgroupOf_upperRamificationGroup) `H ∩ G^v = H^(φ_H(ψ_G(v)))`.

### Roadmap coverage

**Layer 3a** is partial.
- §3a.1 and §3a.2 are done. They include the cyclic tame quotient, [`G_1` as the Sylow `p`-subgroup of `G_0`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupOneSylow), Hilbert's formula, the analytic package, Herbrand's theorem, transitivity and the correspondence of jumps.
- §3a.3 is essentially untouched. The index has Hasse–Arf only in the completed roadmap's local-field form. It also has a general invariance of the [lower groups](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/BaseChange.html#TauCeti.IsLocalRing.ramificationGroup_tensorProduct) and the Herbrand functions under flat base change that preserves the maximal ideal. That could serve the preservation half of residue enlargement, but neither the enlarged ring `R′` nor the proalgebraic unit groups or the graded norm kernels have been built.

**Layer 4a** is partial.
- §4a.1 is done except for one bullet item: in the general setting, `G_K^0` has not been identified with `I_K`, the fixing subgroup of `K^ur`. On local fields it is Tau Ceti's inertia group.
- §4a.2 has the finite-level identity, the level-independence of `ψ_(L/K)` and the finite-level integral formula. It lacks the open-subgroup identity and the absolute integral formula.
- §4a.3 is untouched.

## The frontier

- **The open-subgroup identity** (`comap_mapOfAlgebra_absoluteUpperRamificationGroup`): `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))`. The finite projections over `K` and `L`, Herbrand's theorem between levels and the level-independent `ψ_(L/K)` are all in place. What remains is matching the two membership conditions at the levels `M′ ⊇ L` through `mapOfAlgebra`.
- **The absolute integral formula** `ψ_(L/K)(u) = (1/f) ∫_0^u [G_K : G_K^t G_L] dt`: this should follow from the finite-level formula and the finite projections, by comparing the two indices.
- **`G_K^0 = I_K` over a general base**: this needs a maximal unramified extension `K^ur` of a general complete discretely valued field, which is the same object §4a.3 lacks.
- **Hasse–Arf without residue finiteness** (`hasseArf_dvd_sum_card_ramificationGroup`): this needs residue enlargement, the proalgebraic unit groups with their component groups, and the graded norm kernels. These depend on ReductiveGroups, SchemeAndStackFoundations and AdicSpacesPartII.
- **Completed maximal unramified base change (§4a.3)**: this needs `K^ur` and its completion over a general base. The README says the pinned libraries provide these only for local fields.
