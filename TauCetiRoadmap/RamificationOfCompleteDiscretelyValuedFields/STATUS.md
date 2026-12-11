<!--tauceti-status:v1 {"roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3a","remaining":"Hilbert's different formula; Herbrand's quotient theorem and tower transitivity; Hasse-Arf with its residue-enlargement and proalgebraic prerequisites","state":"partial"},{"id":"Layer 4a","remaining":"surjective finite projections and G_K^(0+) = P_K with pro-p; psi_(L/K) and the open-subgroup identity; the completed unramified base change of 4a.3","state":"partial"}],"readme_sha":"a180570da56501e62099b5feef9c3e2d5fba0cc12f8c1d731b20da3564b64dcb","roadmap":"RamificationOfCompleteDiscretelyValuedFields","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: RamificationOfCompleteDiscretelyValuedFields

This file documents the status of the RamificationOfCompleteDiscretelyValuedFields roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundations are now in place for any finite group acting on a local ring: the Herbrand function with its upper numbering, and the tame and wild structure of the lower filtration under a separable residue extension. Both layers are partial. Herbrand's quotient theorem, the tower law, Hilbert's different formula and Hasse–Arf are not established. The absolute filtration of Layer 4a is defined and its term at `0` identified, but its finite projections and wild-inertia equality are open, and §4a.3 has not begun.

### Named results

- **Upper numbering inverts the Herbrand function** — for a finite group acting on a local ring, the upper groups `G^v = G_ψ(v)` satisfy `G^φ(u) = G_u`, and the completed roadmap's local-field Herbrand function is [an instance](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Herbrand/Basic.html#TauCeti.LocalFieldsRamification.coe_herbrand_eq_herbrandFun) of this one ([`upperRamificationGroup_herbrandFun`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.upperRamificationGroup_herbrandFun)).
- **Wild inertia is the Sylow `p`-subgroup of inertia** — for a faithful action with finite `G_0` and a separable residue extension, `G_1` is a `p`-group whose index in `G_0` is prime to `p`, with no finiteness of the residue field needed ([`ramificationGroupOneSylow`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupOneSylow)).
- **The tame quotient is cyclic** — `G_0/G_1` embeds in the units of the residue field, so a finite tame quotient is cyclic ([`isCyclic_ramificationGroupGraded_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.isCyclic_ramificationGroupGraded_zero)).
- **The finite-level subgroup identity** — for every subgroup `H` of a finite group `G` acting on a local ring, normal or not, `H ∩ G^v = H^(φ_H(ψ_G(v)))`, which is §4a.2's identity at finite level ([`subgroupOf_upperRamificationGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.subgroupOf_upperRamificationGroup)).
- **Inertia is the absolute upper group at `0`** — for every field `K` and every valuation subring of its algebraic closure, with no hypothesis on the valuation, `G_K^0` is Mathlib's inertia group ([`absoluteUpperRamificationGroup_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.absoluteUpperRamificationGroup_zero)).

### Notable definitions and infrastructure

- The [Herbrand function](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.herbrandFun) and [upper ramification groups](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/Basic.html#TauCeti.IsLocalRing.upperRamificationGroup) are defined on the local-ring carrier. The Herbrand function comes with its analytic theory: it is continuous, strictly increasing and concave, it is an order automorphism of ℝ, and its inverse takes integers to integers.
- The [tame character](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.tameCharacter) and the [positive-depth residue maps](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.html#TauCeti.IsLocalRing.ramificationGroupGradedToResidueField) embed the graded pieces of the lower filtration into the multiplicative and additive groups of the residue field. They come with the uniformizer criterion for membership in `G_n`.
- The [absolute upper ramification group](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Herbrand/AbsoluteGaloisGroup.html#TauCeti.absoluteUpperRamificationGroup) `G_K^u` is defined through finite Galois levels, relative to a valuation subring `O`. It is closed and decreasing, it lies in the decomposition group of `O` and equals it at `u ≤ −1`, and for `u > 0` it lies in wild inertia.

### Roadmap coverage

**Layer 3a** is partial.
- §3a.1: the graded embeddings and their consequences for `G_0` and `G_1` are proved under a separable residue extension. Hilbert's different formula is not established by the material here.
- §3a.2: the analytic Herbrand package and its agreement with the local-field functions are done. The correspondence of jumps, Herbrand's quotient theorem, tower transitivity and the tower intersection formula are not.
- §3a.3: Hasse–Arf and its three prerequisites (residue enlargement, proalgebraic unit groups and graded norm kernels) are untouched.

**Layer 4a** is partial.
- §4a.1 has the definition, closedness, monotonicity, the term at `0`, and one inclusion `G_K^(0+) ⊆ P_K`. The following are open: surjectivity onto finite levels, equality with wild inertia, normality, the pro-`p` statement and the local-field agreement.
- §4a.2 has only the finite-level subgroup identity.
- §4a.3 is untouched. It needs a maximal unramified extension, which the pinned libraries provide only for local fields.

## The frontier

- **Herbrand's quotient theorem** (`upperRamificationGroup_quotient_eq_map`): `(G/H)^v = G^v H/H` under a separable residue extension. What remains is the class formula for the lower index in `G/H`, computed at monogenic generators, and Herbrand's lemma, which follows from it.
- **Tower transitivity** (`herbrandFun_tower`): `φ_(M/K) = φ_(L/K) ∘ φ_(M/L)`. It comes from comparing slopes in Herbrand's lemma, so it waits on the item above. Together with the subgroup identity it then gives §3a.2's intersection formula.
- **Finite projections and wild inertia in Layer 4a**: restriction should map `G_K^u` onto `Gal(M/K)^u`, and the reverse inclusion `P_K ⊆ G_K^(0+)` follows from that. Surjectivity needs Herbrand's theorem between finite levels. After these come the pro-`p` statement and the open-subgroup identity of §4a.2.
- **Hilbert's different formula** (`differentIdeal_eq_pow_maximalIdeal_of_separable_residue`): the different exponent is `Σ (#G_i − 1)`. The README says the monogenicity and counting identities it rests on already exist, but the formula itself is not shown here.
- **Hasse–Arf without residue finiteness** (`hasseArf_dvd_sum_card_ramificationGroup`): this is the farthest target. Serre's argument needs residue-field enlargement and the proalgebraic unit groups with their component groups, which depend on ReductiveGroups, SchemeAndStackFoundations and AdicSpacesPartII.
