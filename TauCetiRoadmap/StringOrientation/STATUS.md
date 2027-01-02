<!--tauceti-status:v1 {"roadmap":"StringOrientation","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the class λ on BSpin, BString and String(n), the existence and H³-torsor theorem, and OP² as F₄/Spin(9) with its cohomology and Pontryagin classes","state":"partial"},{"id":"Layer 2","remaining":"the MString comparison, geometric String bordism and the third stable stem","state":"untouched"},{"id":"Layer 3","remaining":"S3.1 products, Cech-Deligne comparison and λ-hat; gerbes and 2-gerbes; string connections; fibre integration and Stokes; transgression","state":"partial"},{"id":"Layer 4","remaining":"a Chern character out of K⁰, and the Witten genus on Spin bordism with index interpretation and integral q-expansion","state":"partial"},{"id":"Layer 5","remaining":"Cayley-plane bundles, family vanishing and McTague's kernel theorem away from 6","state":"untouched"},{"id":"Layer 6","remaining":"the statement of Stolz's conjecture, Â = 0 from Lichnerowicz for the S6.2 vanishing, and the tmf orders for SU(3) and S³","state":"partial"}],"readme_sha":"f01b3eb9046f332aea48d42f84f608ec4cfeb97f94afa58a137335b2c4b7dcbb","roadmap":"StringOrientation","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: StringOrientation

This file documents the status of the StringOrientation roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 3 has gone furthest: S3.0 is essentially in place, and S3.1 has differential characters with both exact sequences. Layer 4 has Θ_q in topological K-theory and a modular Witten genus as a rational characteristic number, but not yet a genus of Spin manifolds. Layers 1 and 6 have their first concrete inputs: the Cayley plane, and positive Ricci curvature. Layers 2 and 5 have not begun.

### Named results

**Modularity of the Witten genus** — if p₁ vanishes, the Witten genus in degree 4k, is the q-expansion of a level-one modular form of weight 2k ([`exists_qExpansion_eq_wittenGenus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/WittenGenus.html#LinearMap.exists_qExpansion_eq_wittenGenus)).

**Low-dimensional vanishing** — with p₁ = 0, in dimensions up to 20 and in dimension 28 the genus is Â·E₂ₖ, so it vanishes when Â does. This is the modular-form half of S6.2 ([`wittenGenus_eq_zero_of_constantCoeff_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/WittenGenus.html#LinearMap.wittenGenus_eq_zero_of_constantCoeff_eq_zero)).

**The Cheeger–Simons exact sequences** — H^k(M;ℝ/ℤ) embeds as the flat characters, the curvatures are exactly the forms with integral periods, and every integral class is a characteristic class ([`exact_ofSingularCohomology_curvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/ExactSequence.html#TauCeti.differentialCharacters.exact_ofSingularCohomology_curvature), [`exact_ofForm_characteristicClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.exact_ofForm_characteristicClass)).

**The homotopy formula for differential characters** — for a smooth homotopy F from f to g, g\*h − f\*h is the character obtained by integrating K F\*curv(h) ([`pullback_sub_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Homotopy.html#TauCeti.differentialCharacters.pullback_sub_pullback)).

**Θ_q of a complex line bundle** — in K⁰(X), any ring map sending L to eˣ and its conjugate to e⁻ˣ carries Θ_q of the underlying real plane bundle to the q-product part of Q ([`map_wittenTheta_complexify_realify_eq_map_wittenQProduct`](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/WittenTheta.html#TauCeti.TopologicalKZero.map_wittenTheta_complexify_realify_eq_map_wittenQProduct)).

### Notable definitions and infrastructure

- [Differential characters](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Basic.html#TauCeti.differentialCharacters) come with curvature, characteristic class and pullback. Indexed by cycle degree, degree k is the roadmap's Ĥ^(k+1); they are the target for λ̂ and gerbe classification.
- The [Witten genus as a characteristic number](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Witten/Genus.html#LinearMap.wittenGenus) is defined for any linear functional on an algebra of Pontryagin classes, and Θ_q is [defined on K⁰(X)](https://taucetiproject.org/docs/TauCeti/Topology/KTheory/WittenTheta.html#TauCeti.TopologicalKZero.wittenTheta). With a fundamental class and the index theorem, these give S4.2.
- The [Cayley plane](https://taucetiproject.org/docs/TauCeti/Algebra/AlbertAlgebra/Compact/CayleyPlane.html#TauCeti.CompactAlbertAlgebra.cayleyPlane) is defined as the trace-one idempotents of the compact Albert algebra, and it is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/AlbertAlgebra/CayleyPlane.html#TauCeti.CompactAlbertAlgebra.isCompact_cayleyPlane). Its automorphism group F₄ is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/AlbertAlgebra/AutomorphismGroup.html#TauCeti.CompactAlbertAlgebra.isCompact_range_automorphismGroupToContinuousLinearMap) and acts on it by isometries.

### Roadmap coverage

**Layer 3 is partial.** S3.0 is essentially done. S3.1 lacks only the product, the Čech–Deligne comparison and λ̂. S3.2 has only its exact form complex. S3.5 has the [manifold–diffeology bridge for forms](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm/Manifold.html#TauCeti.Diffeology.DifferentialForm.smoothFormEquiv) but no fibre integration or Stokes on mapping spaces. S3.3, S3.4 and S3.6 are untouched.

**Layers 1, 4 and 6 are partial.** In Layer 1, only S1.5 has begun: the Cayley plane and compact F₄ exist, but transitivity, the Spin(9) isotropy, the manifold structure, cohomology and p(OP²) do not. λ, BString and the torsor theorem are absent. S4.1 is done up to the Chern character, which is still a hypothesised ring map out of K⁰. S4.2 has rational modularity, the Â constant term and a [Cayley-plane vanishing](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/WittenGenus.html#LinearMap.wittenGenus_cayleyPlane_eq_zero) that takes the Pontryagin classes as input. It lacks the ring map from Spin bordism, the index interpretation and integrality. Layer 6 has [Ric > 0](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/PositiveRicciCurvature/Basic.html#Bundle.ContMDiffRiemannianMetric.HasPositiveRicciCurvature) with S6.1's sphere checks, the modular-form half of S6.2, and S6.3's [Ric = ¼g for bi-invariant metrics](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.html#CovariantDerivative.IsLeviCivitaConnection.ricciTensor_eq_of_inner_eq_neg_killingForm). It lacks Stolz's conjecture as a statement, Â = 0 from Lichnerowicz, and the tmf orders.

**Layers 2 and 5 are untouched.** No π₃ˢ ≅ ℤ/24, MString, tmf or Cayley-plane bundles were found.

## The frontier

- **S4.2 the genus of a Spin manifold.** What remains is to evaluate it on the Pontryagin numbers of closed Spin manifolds, build the ring map from Spin bordism, and identify the coefficients as twisted Dirac indices to get integrality. This needs IndexTheory I7 and a Chern character out of K⁰.
- **S6.1–S6.2 Stolz's conjecture in low dimensions.** Ric > 0 and the vanishing criterion are in place. The conjecture still needs to be stated, and Â = 0 for Ric > 0 needs SpinGeometry G6's Lichnerowicz theorem.
- **S1.5 the Cayley plane as F₄/Spin(9).** Next come transitivity of F₄, the Spin(9) stabiliser, the smooth 16-manifold structure, H\*(OP²) = ℤ[u]/(u³) and p(OP²) = 1 + 6u + 39u². These make the conditional Cayley-plane vanishing a theorem about OP².
- **S3.1 products and S3.2 bundle gerbes.** The graded product of characters and the Čech–Deligne comparison remain, the latter also needing SmoothBundlesConnections B6.1. Gerbes over a surjective submersion and their classification by Ĥ³ follow.
- **S1.1 the class λ.** The tree has [a K(A, n+2) for every abelian group A](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EilenbergMacLane/Existence.html#TauCeti.exists_isEilenbergMacLaneSpace). No stable Spin classifier BSpin or stable p₁ was found, and these remain the blocker for all of Layers 1 and 2.
