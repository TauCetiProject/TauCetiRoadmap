<!--tauceti-status:v1 {"roadmap":"CharacteristicClasses","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"C1","remaining":"H*(RP∞;Z), classification by B_join(G), CP∞≃K(Z,2) and C1.5a, C1.6 line classification on CW bases, paracompact Čech/singular comparison","state":"partial"},{"id":"C2","remaining":"integral Thom iso over general bases, primary obstruction, transverse zero loci in general rank, Gysin composition, C2.5-C2.6","state":"partial"},{"id":"C3","remaining":"w_n=e mod 2, w1 as orientation-cover class, dual/conjugate/tensor/uniqueness formulas; Pontryagin classes and C3.3-C3.6","state":"partial"},{"id":"C4","remaining":"C4.2 Chern/Pontryagin forms and the curvature/integral comparison; C4.3 universal Chern-Weil map","state":"partial"},{"id":"C5","state":"untouched"},{"id":"C5a","state":"untouched"},{"id":"C6","remaining":"attaching the multiplicative series and Chern character to bundles; suspension characters, Thom correction, Riemann-Roch","state":"partial"},{"id":"C7","remaining":"transport L3 and the pinned genus polynomials to bundle classes and pair with fundamental classes; C7.2-C7.6","state":"partial"}],"readme_sha":"c19f0cdf2661f68b1e1791c70c941d8cdff9e2285b3d5f8a7424fb86ee8a72c0","roadmap":"CharacteristicClasses","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: CharacteristicClasses

This file documents the status of the CharacteristicClasses roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over compact bases, Stiefel–Whitney and Chern classes exist in every degree. They have the Whitney sum formula and the splitting principle, and they agree with the Euler class, with c₁(det E) and, mod 2, with each other. The real Thom–Euler–Gysin layer is well along. Chern–Weil forms now have connection independence and product rules. Partial: the rest of C3.2, the classification theorem and the Eilenberg–MacLane comparisons in C1, and everything formal in C6–C7. Not begun: Pontryagin classes, the curvature/integral comparison, and the compact-Lie layers C5–C5a.

### Named results

- **The Euler characteristic theorem** — on a compact boundaryless oriented smooth manifold, the Euler class of the tangent bundle [evaluates on the fundamental class to χ(M)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/EulerClass.html#TauCeti.Manifold.Orientation.evalFundamentalClass_eulerClass_eq_eulerChar).
- **The Thom isomorphism** — a ↦ π\*a ⌣ u is bijective in all degrees [over a compact base](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Isomorphism.html#TauCeti.bijective_thomMap_of_compactSpace), and [over any base with field coefficients](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Homology.html#TauCeti.bijective_thomMap_of_field).
- **The Whitney sum formulas and the splitting principle** — for bundles with fibre metrics over a compact base, [c(E₁ ⊕ E₂) = c(E₁)c(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/WhitneySum.html#TauCeti.totalChernClass_hermitianSum) and [w(E₁ ⊕ E₂) = w(E₁)w(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/WhitneySum.html#TauCeti.stiefelWhitneyClass_hermitianSum). Every complex bundle [pulls back injectively to a sum of lines](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Splitting/Chern.html#TauCeti.exists_isOrthogonalLineSplitting_complex).
- **The top Chern class is the Euler class** — for a complex bundle of rank r over a compact base, [c_r(E) = e(E_ℝ)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/EulerClass.html#TauCeti.chernClass_eq_uliftIntegralCohomologyEquiv_complexEulerClass). In the other direction, [c₁ of the projective relation is c₁(det E)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/FirstChernClass.html#TauCeti.chernClass_one_eq_uliftIntegralCohomologyEquiv_firstChernClass) in every rank.
- **Stiefel–Whitney classes of a complex bundle** — [w(E_ℝ) is c(E) reduced mod 2](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Realification/StiefelWhitney.html#TauCeti.totalStiefelWhitneyClass_eq_singularCohomologyRingCoefficientHom_totalChernClass), so the odd classes vanish and w₂ᵢ(E_ℝ) = cᵢ(E) mod 2.

### Notable definitions and infrastructure

- The [Chern classes](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/Basic.html#TauCeti.chernClass) cᵢ are the unique coefficients of the projective relation of the line class on P(E). They are now identified with every earlier definition of c₁ and the Euler class.
- The [Chern–Weil form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Basic.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilForm) of an invariant polynomial and a connection is closed, gauge invariant and natural. Its class is [independent of the connection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Transgression.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilClass_eq), [multiplicative](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Product.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilClass_invariantPolynomialMul), and [compatible with complexification](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Complex.html#TauCeti.PrincipalBundle.IsConnectionForm.complexChernWeilClass_ofReal).
- [Milnor's classifying space](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.html#TauCeti.MilnorClassifyingSpace) B_join(G) carries a principal bundle with contractible total space.

### Roadmap coverage

- **C1 is partial.** It has the frame and metric material, the Milnor join, compact-support Bocksteins, the rings of CPⁿ, RPⁿ, CP∞ (ℤ[h]) and RP∞ mod 2, w₁ for real lines, and RP∞ as a K(ℤ/2, 1). The index still has no H\*(RP∞; ℤ), classification by B_join(G), CP∞ ≃ K(ℤ, 2), C1.6's classification of lines on CW bases, or paracompact Čech/singular comparison.
- **C2 is partial.** It lacks the integral Thom isomorphism over general bases, the primary obstruction, transverse zero loci in general rank, composition of Gysin maps, and C2.5–C2.6.
- **C3 is partial.**
  - C3.0 and C3.1 are done.
  - C3.2 now has c₁ = c₁(det E), c_r = e(E_ℝ), and w₂ᵢ(E_ℝ) = cᵢ mod 2 with the odd classes zero. It still lacks w_n = e mod 2, w₁ as the orientation-cover class, the dual, conjugate and tensor formulas, and the axiomatic uniqueness.
  - C3.3–C3.6 are untouched. No Pontryagin classes of bundles appear in the index.
- **C4 is partial.** C4.1 is done. Its Whitney rule is [stated for block-diagonal connections](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Whitney.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilClass_eq_sum_wedge). C4.2 and C4.3 have not begun, apart from a rank-one identity on closed surfaces.
- **C6 and C7 are partial.** C6 is formal only: its series are not yet attached to bundles. C7 has only C7.1's L₃ identity.
- **C5 and C5a are untouched.**

## The frontier

- **Pontryagin classes (C3.3).** cᵢ exists for all i, so pᵢ = (−1)ⁱc₂ᵢ(E_ℂ) can now be defined over compact bases. With its Whitney correction and p_r = e², this would let C6's series and L₃ reach bundles.
- **The rest of C3.2.** This covers w_n = e mod 2, which needs the mod 2 Euler class of the real projective relation, and w₁ as the orientation-cover class. It also covers the dual, conjugate and tensor formulas through split roots.
- **The curvature/integral comparison (C4.2).** The C4.1 product and Whitney rules, once applied to split line connections, are the prerequisite. Chern forms and the rank-one singular/de Rham comparison would then identify the Chern–Weil classes with the real images of the cᵢ.
- **CP∞ ≃ K(ℤ, 2) and the classification of lines (C1.5a–C1.6).** H\*(CP∞; ℤ) = ℤ[h] is proved. The Eilenberg–MacLane identification and the classification of lines on CW bases remain.
- **Classification by B_join(G), and the Čech/singular comparison.** Numerable principal bundles should correspond to maps into B_join(G). The sheafified cochain complex still needs exactness in degree zero and acyclicity on paracompact spaces.
