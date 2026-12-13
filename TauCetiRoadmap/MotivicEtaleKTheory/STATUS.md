<!--tauceti-status:v1 {"roadmap":"MotivicEtaleKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face maps on cubical cycles, the normalized cycle complex, refined retraction, pushforward/pullback; sections 1.2-1.4","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"exactness and quasi-isomorphism invariance in 3.3; logarithmic forms (3.1), Burgos comparison (3.2), compactification independence (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2ad292f04df89ca8acdd047a3bcf563b335eeb96109b69a8feb721716f856226","roadmap":"MotivicEtaleKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MotivicEtaleKTheory

This file documents the status of the MotivicEtaleKTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 3 has its algebraic core: the small Deligne model of §3.3 and its homotopy comparison with the Deligne cone, for abstract real Dolbeault complexes. Layer 1 has its first ingredients: abstract cubical normalization and the raw cubical cycle groups. Neither main theorem is close. Nothing has landed for the rational higher Chern character (Layer 2), the Deligne product, semipurity, the regulator or the Beilinson comparison (Layers 4–7).

### Named results

- **The Deligne model is homotopy equivalent to the Deligne cone** ([`deligneHomotopyEquivCone`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Cone.html#TauCeti.Hodge.DolbeaultComplex.deligneHomotopyEquivCone)): for a real Dolbeault complex A and weight p, the small complex D(A,p) includes into fib(A_ℝ(p)⊕FᵖA→A), projection after inclusion is the identity, and inclusion after projection is homotopic to the identity by an explicit contraction, as in Burgos–Kramer–Kühn Proposition 5.12.
- **The Deligne cone is a mapping cocone** ([`deligneConeIsoMappingCocone`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/MappingCocone.html#TauCeti.Hodge.DolbeaultComplex.deligneConeIsoMappingCocone)): the hand-built cone is naturally isomorphic to Mathlib's mapping cone, shifted by −1, of the Deligne arrow (r,f)↦f−r. This ties the explicit model to Mathlib's triangulated machinery.
- **Normalized cubical complex versus degeneracy quotient** ([`normalizedComplexIsoDegeneracyQuotient`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CubicalModule/Normalized.html#TauCeti.CubicalModule.normalizedComplexIsoDegeneracyQuotient)): for any cubical module, the cubes with all ∞-faces zero form a complex isomorphic, naturally, to the quotient by degenerate cubes. This is the abstract form of the first comparison asked for in §1.1.

### Notable definitions and infrastructure

- **Real Dolbeault complexes and their Deligne complexes** ([`DolbeaultComplex`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Basic.html#TauCeti.Hodge.DolbeaultComplex), [`deligneComplex`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Basic.html#TauCeti.Hodge.DolbeaultComplex.deligneComplex)): a bigraded complex vector space with conjugation, ∂ and ∂̄, and the functorial complex D(A,p) whose differential is −2∂∂̄ in the critical degree 2p−1. This is the carrier that the logarithmic forms of §3.1 and the product of Layer 4 will plug into.
- **Real twists** ([`twist`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/Conjugation.html#TauCeti.Hodge.Conjugation.twist)): ℝ(p) is the subspace on which conjugation acts by (−1)ᵖ, with projections onto it. These supply the real parts in the Deligne cone and the twist bookkeeping the roadmap's sign conventions demand.
- **Raw cubical cycles** ([`cubicalCycles`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical.html#TauCeti.AlgebraicGeometry.Chow.cubicalCycles)): face-admissible, dimension-graded subgroups of the native integral algebraic cycles on the cube, as the README requires. Admissibility is tested recursively on every iterated face ([`IsAdmissibleCubeSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical.html#TauCeti.AlgebraicGeometry.Chow.IsAdmissibleCubeSupport)), and the groups restrict functorially to opens. The cube faces themselves exist as closed immersions of affine space ([`cubeFace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/Cubical.html#AlgebraicGeometry.AffineSpace.cubeFace)).

### Roadmap coverage

Layer 1 is partial and confined to §1.1. It has abstract cubical normalization, the raw cycle groups with open restriction, and the cube's faces and projections. Still missing from §1.1 are the face maps on cycles, and with them the normalized cycle complex. Also missing are the sign transport J, the refined subcomplex and its retraction, and proper pushforward and flat pullback. §§1.2–1.4 are untouched. Layer 3 is partial. In §3.3 the Deligne cone, the small model D(A,p), their homotopy equivalence and naturality in Dolbeault morphisms are done. §3.3 still lacks exactness on short exact sequences and the passage from filtered quasi-isomorphisms to Deligne quasi-isomorphisms. The geometric sections, the logarithmic Dolbeault algebra (§3.1), the Burgos filtered comparison (§3.2) and compactification independence (§3.4), are untouched. Layers 2, 4, 5, 6 and 7 are untouched.

## The frontier

- **Face maps on cubical cycles.** Raw cubical cycles need intersection with the cube faces, with generic lengths, to become a cubical module. The normalization result above would then yield the normalized cubical cycle complex of §1.1. The README routes cycle pullback through SchemeAndStackFoundations §§5.1–5.2.
- **Finishing §3.3.** Show the Deligne functor is exact on short exact sequences compatible with the real and type decompositions, and that a real F-filtered quasi-isomorphism induces a quasi-isomorphism of Deligne complexes. The comparison maps must also be stable under shifts and finite direct sums.
- **The Deligne product on abstract Dolbeault algebras (§4.1).** This needs a type-respecting graded-commutative product on a Dolbeault complex, then the Burgos–Kramer–Kühn product on ⊕ₚD(A,p) with its Leibniz rule and graded commutativity. Only applying it to logarithmic forms waits on §3.4.
- **The logarithmic Dolbeault algebra (§3.1).** These are the first geometric inputs to the Deligne side. They depend on ComplexComparisonPartII, DifferentialGeometry Layers 0–1 and ComplexKahlerGeometry K1–K2.
- **The mixed cubical–simplicial complex (§1.2).** Its total complex and axis inclusions can be built once the cubical cycle complex has its boundary. It is the route to the integral comparison of §1.3.
