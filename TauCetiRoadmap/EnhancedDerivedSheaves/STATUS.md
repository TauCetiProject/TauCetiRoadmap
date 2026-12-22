<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"dg-nerve cone squares as pushouts and the shift–cone comparison, fibre/cofibre functors and exactness, final composition and converse, coherent nerve, presentability","state":"partial"},{"id":"Layer 0","remaining":"etale derived tensor and invertible-object checks, enhanced module-sheaf category, coherent tensor-Hom, derived limits of sheaves, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived tower limits, stable pro-isomorphisms and the Amitsur check, the multiplicative lim1 and filtration targets","state":"partial"},{"id":"Layer E5","remaining":"modules LMod_A(M), extension of scalars, envelope, cuts, monoidal localization, stable monoidal structures, monadicity, bar resolutions","state":"partial"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"26b0022dcc824ed23432e443634d6d5daa828319a1c2582052f807cb6fd5d7a1","roadmap":"EnhancedDerivedSheaves","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. E0 is the most developed. It has the dg nerve with its mapping spaces, colimits built from pushouts and coproducts, invariance of colimits along final maps, and the fibre–cofibre calculus of stable quasicategories on homotopy categories. E5:abstract now has algebras over arbitrary ∞-operads and left-tensored quasicategories, but no modules. Layer 0 and E1 have the injective model structure, a K-injective model of the derived category, Kunz's theorem and invertible objects. The dg nerve has not been proved stable, the enhanced derived category has not been packaged, and E3 has not begun.

### Named results

- **Kunz's theorem**: a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)).
- **K-injective complexes model the derived category**: the homotopy category of the dg nerve of K-injective complexes is the derived category ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)), and the higher homotopy groups of its mapping spaces are derived maps into negative shifts.
- **Colimits from pushouts and coproducts** (HTT 4.4.2.6): a quasicategory with pushouts and `w`-small coproducts has all colimits of size `w` ([`hasColimitsOfSize_of_pushouts_and_coproducts`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/SkeletalColimits.html#SSet.hasColimitsOfSize_of_pushouts_and_coproducts)). It combines [gluing across a pushout of shapes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff) (HTT 4.4.2.2) with colimits along exhaustive filtrations.
- **Colimits are invariant along final maps** (HTT 4.1.1.8): a cocone is a colimit exactly when its restriction along a final map is ([`isColimit_map_iff_of_isFinal`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Final/Colimit.html#SSet.coslice.isColimit_map_iff_of_isFinal)).
- **The suspension equivalence**: in a stable quasicategory, suspension and loop are inverse equivalences of the homotopy category ([`HomotopyCategory.suspensionEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable/Suspension.html#SSet.HomotopyCategory.suspensionEquivalence)), which then carries an integer shift.

### Notable definitions and infrastructure

- [**Stable quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable) have fibre and cofibre squares that exist, are unique up to homotopy, and coincide. A [recognition criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable.of_exists_isLimit_of_exists_isColimit) asks only for pullbacks, pushouts and their agreement; the dg nerve is meant to qualify through it.
- [**Algebras over an ∞-operad**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/RelativeAlgebras.html#SSet.InfinityOperad.algebras) are the sections of an O-monoidal quasicategory that preserve inert edges. Commutative and [associative](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/Algebras.html#SSet.InfinityOperad.assocAlgebras) algebras are special cases, each with a forgetful functor.
- [**Left-tensored quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/LeftTensored.html#SSet.LeftTensoredQuasicategory) over LM, together with the quasicategory of [linear functors](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/LinearFunctors.html#SSet.linearFunctors), are the setting in which modules over an algebra and extension of scalars are to be built.

### Roadmap coverage

- **E0 is partial.** It has:
  - the dg nerve with its mapping spaces and enrichment;
  - final maps with colimit invariance;
  - colimits over pushout, finite and filtered shapes, and colimits from pushouts and coproducts;
  - conservativity;
  - stable quasicategories with fibres, cofibres and the suspension equivalence on homotopy categories.

  In the K-injective dg nerve, zero vertices are the acyclic complexes, and the cone square is a cofibre square exactly when it is a pushout, which is unproved.

  Missing:
  - general composition of final maps and the converse colimit test;
  - fibre and cofibre functors and exactness;
  - coherent representables;
  - the coherent-nerve and shift–cone comparisons;
  - presentability.
- **E5:abstract is partial.** Done:
  - O-monoidal quasicategories with lax and strong functors;
  - commutative, associative and general operadic algebras;
  - left-tensored quasicategories with linear functors.

  Missing:
  - modules `LMod_A(M)` and extension of scalars;
  - the envelope and the cuts construction;
  - monoidal localization and stable monoidal structures;
  - monadicity and bar resolutions.
- **Layer 0, E1, E2:towers and E4 are unchanged.** Layer 0 has the replacements, a derived tensor–Hom adjunction and invertible objects, but not the étale checks. E1 has E1.7, most of E1.6 and the K-injective model, but no packaged enhancement, operations, Dqc or perfect pushforward. E2:towers has pro-zero and stably pro-zero diagrams. E4 has only point-site derived completion.
- **E3 is untouched.** Neither relative left Kan extension nor finality of a terminal fibre is in the tree.

## The frontier

- **Stability of the dg nerve** (`dgNerve_shift_cone_comparison`). The stability criterion, pointedness and the reduction from cofibre squares to pushouts are in place. What remains is to prove that the K-injective cone squares are pushouts, identify Σ with `[1]`, and match signs with Mathlib's triangles.
- **Modules and extension of scalars** (*leftModuleObjects*, *extensionScalars*). Left-tensored quasicategories and linear functors are ready. `LMod_A(M)`, the bar-construction formula for extension of scalars and `Mod_A(C)` are not yet in the tree, and neither is *assCuts*.
- **The triangulated homotopy category** (HA 1.1.2.14). The shift and the zero object exist. Distinguished triangles, the quasicategory-level fibre and cofibre functors and `stable_exact_iff` do not.
- **Stable pro-isomorphisms** (*IsStableProZero*, second half). Fibres now exist, so the definition through the fibre tower is unblocked. The A-linear Amitsur version and the `ℚ[t]` non-example also remain.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). General composition and the converse colimit characterisation are open.
