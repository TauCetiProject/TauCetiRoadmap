<!--tauceti-status:v1 {"roadmap":"MotivicEtaleKTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face maps on cubical cycles, the normalized cycle complex, sign transport J, refined retraction, flat pullback; sections 1.2-1.4","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"logarithmic forms (3.1), Burgos filtered comparison (3.2), compactification independence (3.4)","state":"partial"},{"id":"Layer 4","remaining":"associativity homotopy (4.2) and applying the product to logarithmic forms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2ad292f04df89ca8acdd047a3bcf563b335eeb96109b69a8feb721716f856226","roadmap":"MotivicEtaleKTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MotivicEtaleKTheory

This file documents the status of the MotivicEtaleKTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and neither main theorem is close. On the real Deligne side, the algebra for abstract real Dolbeault complexes is essentially done: the small Deligne model, its comparison with the cone, exactness, filtered quasi-isomorphism invariance and Burgos's product. All of the geometry is still missing, starting with logarithmic forms. On the cycle side there are abstract cubical normalization and raw cubical cycles with open restriction and pushforward. The cycles have no face maps yet. Layers 2, 5, 6 and 7 have not begun.

### Named results

- **The Deligne model is homotopy equivalent to the Deligne cone.** For a real Dolbeault complex A and weight p, D(A,p) includes into fib(A_ℝ(p)⊕FᵖA→A). Projection after inclusion is the identity, and the other composite is homotopic to the identity by an explicit contraction, as in Burgos–Kramer–Kühn Proposition 5.12 ([`deligneHomotopyEquivCone`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Cone.html#TauCeti.Hodge.DolbeaultComplex.deligneHomotopyEquivCone)).
- **Exactness of the Deligne functor.** A short exact sequence of real Dolbeault complexes gives, in every weight p, a short exact sequence of Deligne complexes ([`shortExact_deligneMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Exact.html#TauCeti.Hodge.DolbeaultComplex.shortExact_deligneMap)).
- **Invariance under real filtered quasi-isomorphisms.** A morphism that is a quasi-isomorphism on the real twists A_ℝ(p) and on the Hodge filtration steps FᵖA induces a quasi-isomorphism D(A,p)→D(B,p) ([`quasiIso_deligneMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/QuasiIso.html#TauCeti.Hodge.DolbeaultComplex.quasiIso_deligneMap)).
- **Burgos's product on Deligne complexes.** On a real Dolbeault algebra, the product Dⁿ(A,p)×Dᵐ(A,q)→Dⁿ⁺ᵐ(A,p+q) satisfies the graded Leibniz rule and graded commutativity. It has a unit and is natural, and in the critical degrees it is given by the four-term formula −∂x·y+∂̄x·y+x·∂y−x·∂̄y ([`deligneMul`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Product.html#TauCeti.Hodge.DolbeaultAlgebra.deligneMul)).
- **Normalized cubical complex versus degeneracy quotient.** For any cubical module, the cubes with all ∞-faces zero form a complex. It is naturally isomorphic to the quotient by degenerate cubes ([`normalizedComplexIsoDegeneracyQuotient`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CubicalModule/Normalized.html#TauCeti.CubicalModule.normalizedComplexIsoDegeneracyQuotient)).

### Notable definitions and infrastructure

- **Real Dolbeault complexes and algebras** ([`DolbeaultComplex`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Basic.html#TauCeti.Hodge.DolbeaultComplex), [`DolbeaultAlgebra`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Algebra.html#TauCeti.Hodge.DolbeaultAlgebra)): a bigraded complex vector space with conjugation, ∂ and ∂̄, optionally with a type-respecting graded-commutative product. Layers 3 and 4 are stated at this level, ready for the logarithmic forms of §3.1.
- **The Deligne complex D(A,p)** ([`deligneComplex`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Basic.html#TauCeti.Hodge.DolbeaultComplex.deligneComplex)): the functorial small model, whose differential is −2∂∂̄ in the critical degree 2p−1. It is identified with Mathlib's mapping cocone ([`deligneConeIsoMappingCocone`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/MappingCocone.html#TauCeti.Hodge.DolbeaultComplex.deligneConeIsoMappingCocone)) and takes finite direct sums to biproducts.
- **Raw cubical cycles** ([`cubicalCycles`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical/Basic.html#TauCeti.AlgebraicGeometry.Chow.cubicalCycles)): face-admissible, dimension-graded subgroups of the native integral algebraic cycles on the cube. They restrict functorially to opens and push forward functorially along universally closed maps of bases ([`cubicalCyclesMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical/Pushforward.html#TauCeti.AlgebraicGeometry.Chow.cubicalCyclesMap)).

### Roadmap coverage

- **Layer 1 is partial and confined to §1.1.** It has:
  - abstract cubical normalization;
  - the raw cycle groups, with open restriction and pushforward;
  - the cube's faces as scheme maps.

  Still missing from §1.1 are the face maps on cycles, and with them the normalized cycle complex. So are the sign transport J, the refined subcomplex and its retraction, flat pullback on cycles, and compatibility of pushforward with faces. §§1.2–1.4 are untouched.
- **Layer 3 is partial.** §3.3 is done for abstract Dolbeault complexes: the cone, the small model, their homotopy equivalence, naturality, exactness, quasi-isomorphism invariance and finite direct sums. No separate statement about shifts turned up. §§3.1, 3.2 and 3.4 are untouched; these are logarithmic forms, the Burgos filtered comparison and compactification independence.
- **Layer 4 is partial.** §4.1's product, Leibniz rule, commutativity, unit, naturality and degree formulas are done abstractly. It has not been applied to D_log, and §4.2's associativity homotopy is missing.
- **Layers 2, 5, 6 and 7 are untouched.**

## The frontier

- **Face maps on cubical cycles.** Raw cubical cycles need intersection with the cube faces, with generic lengths, to become a cubical module. The normalization result would then give the normalized cubical cycle complex of §1.1. The README routes this through SchemeAndStackFoundations §§5.1–5.2.
- **The associativity homotopy (§4.2).** This is a natural degree −1 trilinear homotopy between the two bracketings of the Deligne product, built from the explicit contraction. It needs only the abstract algebra already in place.
- **The logarithmic Dolbeault algebra (§3.1).** This is the first geometric input on the Deligne side, and the product of §4.1 and the comparisons of §3.2 and §3.4 wait on it. It depends on ComplexComparisonPartII, DifferentialGeometry Layers 0–1 and ComplexKahlerGeometry K1–K2.
- **Finishing the operations of §1.1.** This means flat pullback of cubical cycles, the sign transport Jₙ=(−1)ⁿ, and the refined subcomplex with its integral retraction via the extra cubical maps x+y−xy.
- **The mixed cubical–simplicial complex (§1.2).** Once the cubical cycle complex has its boundary, its total complex and axis inclusions can be built. This is the route to the integral comparison of §1.3.
