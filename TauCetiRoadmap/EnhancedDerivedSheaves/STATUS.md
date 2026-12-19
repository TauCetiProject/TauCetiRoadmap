<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"general final composition and converse colimit test, fibre/cofibre functors and exactness, coherent representables, coherent-nerve and shift–cone comparisons, presentability","state":"partial"},{"id":"Layer 0","remaining":"etale derived tensor and invertible-object checks, enhanced module-sheaf category, coherent tensor-Hom, derived limits of sheaves, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived tower limits, stable pro-isomorphisms and the Amitsur check, the multiplicative lim1 and filtration targets","state":"partial"},{"id":"Layer E5","remaining":"associative and general operadic algebras, modules, envelope, monoidal localization, stable monoidal structures, monadicity, bar resolutions","state":"partial"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"26b0022dcc824ed23432e443634d6d5daa828319a1c2582052f807cb6fd5d7a1","roadmap":"EnhancedDerivedSheaves","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. E0 is the most developed. It has the dg nerve with its mapping spaces, colimits over finite and pushout shapes, final maps with their colimit invariance, and the fibre–cofibre calculus of stable quasicategories on homotopy categories. Layer 0 and E1 have the injective model structure, a K-injective model of the derived category, Kunz's theorem and invertible objects. E5:abstract now has O-monoidal quasicategories and commutative algebras. The enhanced derived category has not been packaged with stability or presentability, and E3 has not begun.

### Named results

- **Kunz's theorem**: a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)).
- **K-injective complexes model the derived category**: the homotopy category of the dg nerve of K-injective complexes is the derived category, and the higher homotopy groups of its mapping spaces are derived maps into negative shifts ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)).
- **Colimits across a pushout of shapes** (HTT 4.4.2.2): colimits over `B ⨿_A D` are glued from colimits over the pieces ([`ComparisonSpan.exists_isColimit_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff)). As a consequence, a quasicategory with an initial vertex and pushouts [has all finite colimits](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/Finite.html#SSet.coslice.exists_isColimit_of_finite).
- **Colimits are invariant along final maps** (HTT 4.1.1.8): a cocone is a colimit exactly when its restriction along a final map is ([`isColimit_map_iff_of_isFinal`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Final/Colimit.html#SSet.coslice.isColimit_map_iff_of_isFinal)).
- **The suspension equivalence**: in a stable quasicategory, suspension and loop are inverse equivalences of the homotopy category ([`HomotopyCategory.suspensionEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable/Suspension.html#SSet.HomotopyCategory.suspensionEquivalence)), which then carries [an integer shift](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable/HomotopyCategory.html#SSet.HomotopyCategory.hasShift) with shift by one the suspension.

### Notable definitions and infrastructure

- [**Stable quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable) have fibre and cofibre squares that exist, are unique up to homotopy, and [coincide](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable/Fiber.html#SSet.isFiberSquare_iff_isCofiberSquare). Stable pro-isomorphisms were waiting for these fibres.
- [**O-monoidal quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/CoCartesianFibration.html#SSet.OperadicCoCartesianFibration), as coCartesian fibrations of ∞-operads, with lax and strong monoidal functors and [commutative algebra objects](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/Algebras.html#SSet.InfinityOperad.commAlgebras). They give E5:abstract its base language.
- [**Invertible objects**](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/InvertibleObject.html#CategoryTheory.MonoidalCategory.IsInvertible) of a monoidal category are the units of the skeleton monoid. They are dualizable and, in the symmetric case, carry a self-braiding sign.

### Roadmap coverage

- **E0 is partial.** It has:
  - the dg nerve with its mapping spaces and enrichment;
  - final maps, with the nerve comparison, the right-anodyne characterization of final monomorphisms and invariance of colimits;
  - colimits over pushout and finite shapes;
  - conservativity;
  - stable quasicategories with fibres, cofibres and the suspension equivalence on homotopy categories.

  Missing:
  - general composition of final maps and the converse colimit test;
  - fibre and cofibre functors on the quasicategory, and the exactness comparison;
  - coherent representables;
  - the coherent-nerve and shift–cone comparisons;
  - the limit comparison for coCartesian sections;
  - presentability.
- **E5:abstract is partial.** O-monoidal quasicategories, lax and strong functors, and the check that the commutative case is symmetric monoidal are done, as are commutative algebras with their forgetful functor and evaluation at a colour. Associative and general operadic algebras, modules, the envelope, monoidal localization, stable monoidal structures, monadicity and bar resolutions are missing.
- **Layer 0, E1, E2:towers and E4 are as before.** Layer 0 has the replacements, a derived tensor–Hom adjunction and invertible objects without the étale checks. E1 has E1.7, most of E1.6 and the K-injective model, but no packaged enhancement, operations, Dqc or perfect pushforward. E2:towers has pro-zero theory and stably pro-zero diagrams. E4 has only point-site derived completion.
- **E3 is untouched.** Neither relative Kan extension nor terminal-fibre finality has landed.

## The frontier

- **Stability of the dg nerve** (`dgNerve_shift_cone_comparison`). Zero vertices, the candidate [cone squares](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/ConeSquare/KInjective.html#TauCeti.KInjectiveDGCategory.mappingConeSquare) and two checks are in place: the cone of an identity is zero, and the cone of `0 → K` is K. What remains is to prove that cone squares are pushouts, identify Σ with `[1]`, and match signs with Mathlib's triangles.
- **The triangulated homotopy category** (HA 1.1.2.14). The shift and the zero object exist. Distinguished triangles, their axioms, the quasicategory-level fibre and cofibre functors and `stable_exact_iff` do not.
- **Stable pro-isomorphisms** (*IsStableProZero*, second half). Fibres in stable quasicategories now exist, so the blocker is gone. Three things remain: the morphism version through the fibre tower, A-linear null-homotopies for Amitsur towers, and the `ℚ[t]` non-example.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). Colimit invariance and right cancellation along right anodyne maps are done. General composition and the converse are open.
- **Operadic algebras beyond Comm** (*operadicAlgebras*, *assCuts*). Associative algebras, the cuts construction, modules and extension of scalars are next for E5:abstract.
