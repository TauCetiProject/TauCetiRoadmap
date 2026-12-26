<!--tauceti-status:v1 {"roadmap":"CharacteristicClasses","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"C1","remaining":"H*(RP∞;Z), classification by B_join(G), CP∞≃K(Z,2) and C1.5a comparisons, C1.6 line classification on CW bases, paracompact Čech/singular comparison","state":"partial"},{"id":"C2","remaining":"integral Thom iso over general bases, primary obstruction, transverse zero loci in general rank, Gysin composition, C2.5-C2.6","state":"partial"},{"id":"C3","remaining":"c1 of projective relation = c1(det E) in rank\u003e1, c_r=e, w_n=e mod 2, w_2i=c_i mod 2, dual/tensor/uniqueness formulas; Pontryagin classes and C3.3-C3.6","state":"partial"},{"id":"C4","remaining":"product/Whitney rule for Chern-Weil forms, real/complex comparisons; C4.2 curvature/integral comparison and C4.3 universal Chern-Weil map","state":"partial"},{"id":"C5","state":"untouched"},{"id":"C5a","state":"untouched"},{"id":"C6","remaining":"attaching the multiplicative series and Chern character to bundles; suspension characters, Thom correction, Riemann-Roch","state":"partial"},{"id":"C7","remaining":"transport L3 and the pinned genus polynomials to bundle classes and pair with fundamental classes; C7.2-C7.6","state":"partial"}],"readme_sha":"c19f0cdf2661f68b1e1791c70c941d8cdff9e2285b3d5f8a7424fb86ee8a72c0","roadmap":"CharacteristicClasses","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: CharacteristicClasses

This file documents the status of the CharacteristicClasses roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over compact bases, Stiefel–Whitney and Chern classes now exist in every degree, with the Whitney sum formula and the splitting principle. The real Thom–Euler–Gysin layer is well along, and Chern–Weil forms with connection independence are in. Partial: the comparisons among c₁, the Euler class and the higher classes, and everything formal in C6–C7. Not begun: Pontryagin classes, the classification theorem, the curvature/integral comparison and the compact-Lie layers C5–C5a.

### Named results

- **The Euler characteristic theorem** — on a compact boundaryless oriented smooth manifold, the Euler class of the tangent bundle [evaluates on the fundamental class to χ(M)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/EulerClass.html#TauCeti.Manifold.Orientation.evalFundamentalClass_eulerClass_eq_eulerChar).
- **The Thom isomorphism** — a ↦ π\*a ⌣ u is bijective in all degrees [over a compact base](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Isomorphism.html#TauCeti.bijective_thomMap_of_compactSpace), and [over any base with field coefficients](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Thom/Homology.html#TauCeti.bijective_thomMap_of_field).
- **The Whitney sum formulas** — for bundles with fibre metrics over a compact base, [c(E₁ ⊕ E₂) = c(E₁)c(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/WhitneySum.html#TauCeti.totalChernClass_hermitianSum) for complex bundles and [w(E₁ ⊕ E₂) = w(E₁)w(E₂)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/WhitneySum.html#TauCeti.stiefelWhitneyClass_hermitianSum) for real ones.
- **The splitting principle** — every complex bundle over a compact base pulls back, along a map injective on integral cohomology, [to an orthogonal sum of lines](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Splitting/Chern.html#TauCeti.exists_isOrthogonalLineSplitting_complex), where c(E) = ∏(1 + c₁(Lᵢ)). The [mod 2 version](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Splitting/StiefelWhitney.html#TauCeti.exists_isOrthogonalLineSplitting_modTwo) does the same for real bundles.
- **Connection independence of Chern–Weil classes** (Dupont, Theorem 9.5) — the de Rham class of f(F_A) [does not depend on the connection A](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Transgression.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilClass_eq), by an explicit transgression form.

### Notable definitions and infrastructure

- The [Chern classes](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Projectivization/Chern/Basic.html#TauCeti.chernClass) cᵢ are the unique coefficients of the projective relation of the line class on P(E).
- The [Chern–Weil form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Basic.html#TauCeti.PrincipalBundle.IsConnectionForm.chernWeilForm) of an invariant polynomial and a connection is closed, gauge invariant and natural.
- [Milnor's classifying space](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.html#TauCeti.MilnorClassifyingSpace) B_join(G) carries a principal bundle with contractible total space.

### Roadmap coverage

**C1** is partial. It has the frame and metric material, the Milnor join, compact-support Bocksteins, the rings of CPⁿ, RPⁿ, CP∞ (ℤ[h]) and RP∞ (mod 2), the torus models, and w₁ for real lines. A separate model of [RP∞ is shown to be a K(ℤ/2, 1)](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/RealProjective/Infinite.html#TauCeti.InfiniteRealProjectiveSpace.isEilenbergMacLaneSpaceOne). Still missing:

- H\*(RP∞; ℤ);
- classification by B_join(G);
- CP∞ ≃ K(ℤ, 2) and the comparison maps of C1.5a;
- C1.6's line classification on CW bases (only smooth circle bundles over compact manifolds [are classified by c₁](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothGoodCover/CircleBundle/FirstChernClass.html#TauCeti.lineFirstChernClass_eq_iff_exists_equivariant));
- the sheaf-theoretic Čech/singular comparison on paracompact spaces.

**C2** is partial. It is missing the integral Thom isomorphism over general bases, the primary obstruction, transverse zero loci in general rank, the composition of Gysin maps, and C2.5–C2.6.

**C3** is partial:

- C3.0 has c₁ in every rank, with [tensor additivity for all complex lines](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Orientation/Complex/FirstChernClass/Additive.html#TauCeti.firstChernClass_tensorProduct_eq_add) and c₁(E ⊕ F) = c₁(E) + c₁(F).
- C3.1 is done.
- C3.2 has wᵢ and cᵢ in every degree over compact bases, with naturality, the Whitney laws and splitting. It lacks c₁ of the projective relation equal to c₁(det E) in rank > 1, c_r = e(E_ℝ), w_n = e mod 2, w₁ as the orientation-cover class, w₂ᵢ(E_ℝ) = cᵢ mod 2, and the dual, tensor and uniqueness formulas.
- C3.3–C3.6 are untouched.

**C4** is partial. C4.1 is done except the product/Whitney rule for Chern–Weil forms and the real/complex comparisons. C4.2 and C4.3 have not begun, apart from a [rank-one Chern–Weil identity on closed surfaces](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative/HermitianLine/FirstChernClass.html#TauCeti.AssociatedBundle.integralTopForm_mpullback_curvaturePairing_eq_characterFirstChernClass).

**C6** is formal only: its series are not yet attached to bundles. **C7** has only C7.1's L₃ identity. **C5** and **C5a** are untouched.

## The frontier

- **c₁ and the Euler class against the higher classes.** The splitting principle, the line case and the additivity c₁(E ⊕ F) = c₁(E) + c₁(F) should give c₁ of the projective relation = c₁(det E) in every rank. Then c_r = e(E_ℝ) and w_n = e mod 2.
- **Pontryagin classes (C3.3).** With cᵢ available, pᵢ = (−1)ⁱc₂ᵢ(E_ℂ) can be defined over compact bases, with its Whitney correction and p_r = e². This would attach C6's series and L₃ to bundles.
- **The curvature/integral comparison (C4.2).** Chern forms, the rank-one singular/de Rham comparison and split line connections would identify the Chern–Weil classes with the real images of the cᵢ. C4.1's product rule for Chern–Weil forms is a prerequisite.
- **CP∞ ≃ K(ℤ, 2) and line classification (C1.5a–C1.6).** H\*(CP∞; ℤ) = ℤ[h] is proved. The Eilenberg–MacLane identification and the classification of lines on CW bases remain.
- **Classification by B_join(G), and the Čech/singular comparison.** Numerable principal bundles should correspond to maps into B_join(G). The sheafified cochain complex still needs exactness in degree zero and acyclicity on paracompact spaces.
