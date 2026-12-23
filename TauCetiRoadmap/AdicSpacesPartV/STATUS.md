<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartV","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rigid-space Zariski closed subsets, local dimension, the §0.3 dimension criteria, proper images and affinoid-localization-regular","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"finite-extension points and point classes (3.1-3.2) and Gauss closure for polydisc neighbourhoods in a rigid space","state":"partial"},{"id":"Layer 4","remaining":"general Shilov finiteness and supremum (4.3), the four characterizations (4.2), weakly Shilov points, Abhyankar's bound and avoidance (4.4-4.7)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"polydisc charts, rational-point manifolds, algebraic-point atlases, submersions (6.2-6.5) and the group form of 6.6","state":"partial"}],"readme_sha":"124e56bb2b7e5aa1198d50ace40c9a97d1b0106775a7b03a8524f3207886ae4f","roadmap":"AdicSpacesPartV","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: AdicSpacesPartV

This file documents the status of the AdicSpacesPartV roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three headlines stated in the roadmap's Lean sketch are proved: Gauss-point closure on the polydisc, the analytic constant rank theorem, and the identity theorem across a subfield in coordinates. Layers 0, 3, 4 and 6 are partial. Layer 4 now has the specialization map and the Shilov points of the polydisc. Nothing has begun on normalization and components, singular loci or rigid resolution (Layers 1, 2 and 5).

### Named results

- **Gauss-point closure** — over a complete nonarchimedean field with infinite residue field, the unit Gauss point of the closed polydisc lies in the closure of the rational points ([`gaussPoint_mem_closure_rationalPoints`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/GaussPoint/Closure.html#TauCeti.ValuationSpectrum.gaussPoint_mem_closure_rationalPoints)). In positive dimension this holds exactly when the residue field is infinite ([`unitGaussPoint_mem_closure_rationalPoints_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/GaussPoint/Closure.html#TauCeti.ValuationSpectrum.unitGaussPoint_mem_closure_rationalPoints_iff)).
- **The analytic constant rank theorem** — over a complete field of characteristic zero such as ℚ_p, take an analytic map of manifolds whose tangent rank near a point never exceeds its rank there. In suitable analytic charts the map is its own derivative ([`exists_openPartialHomeomorph_comp_eq_mfderiv_comp_of_omega`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ConstantRank/Basic.html#ContMDiffOn.exists_openPartialHomeomorph_comp_eq_mfderiv_comp_of_omega)).
- **The identity theorem across a subfield** — let C be a normed algebra over E. A C-analytic function of finitely many variables that vanishes at the E-points near an E-point vanishes near it ([`eventually_eq_zero_of_eventually_algebraMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/Subfield.html#AnalyticAt.eventually_eq_zero_of_eventually_algebraMap)).
- **Surjectivity of the specialization map** — every prime of the canonical reduction A°/A°° of a Tate ring is the specialization of a point of Spa(A, A°) ([`canonicalSpecialization_surjective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Specialization.html#TauCeti.ValuationSpectrum.canonicalSpecialization_surjective)). On an affinoid K-algebra, classical points specialize to closed points ([`isMaximal_canonicalSpecialization_maximalSpectrumToSpa`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/MaximalIdealPoint/Specialization.html#TauCeti.ValuationSpectrum.isMaximal_canonicalSpecialization_maximalSpectrumToSpa)).
- **The Shilov points of the polydisc** — a point of the closed unit polydisc is Shilov exactly when it is the unit Gauss point ([`isShilovPoint_iff_eq_unitGaussPoint`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/ShilovPoint.html#TauCeti.ValuationSpectrum.isShilovPoint_iff_eq_unitGaussPoint)).

### Notable definitions and infrastructure

- **The specialization map** — sp : Spa(A, A°) → Spec(A°/A°°) sends x to the classes of the power-bounded a with |a(x)| < 1 ([`canonicalSpecialization`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Specialization.html#TauCeti.ValuationSpectrum.canonicalSpecialization)). It is continuous, spectral and closed, and natural for continuous ring maps.
- **Shilov points** — a point is Shilov when it has rank at most one and its specialization is a minimal prime of the canonical reduction ([`IsShilovPoint`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/ShilovPoint.html#TauCeti.ValuationSpectrum.IsShilovPoint)). When the reduction is a domain, this means specializing to the zero ideal.
- **The Zariski topology on an adic spectrum** — zero loci of ideals in Spa(A, A⁺) form a topology coarser than the adic one ([`spaZariskiTopology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Zariski/Basic.html#TauCeti.ValuationSpectrum.spaZariskiTopology)). A zero locus is nowhere dense exactly when its ideal lies in no minimal prime ([`isNowhereDense_spaZeroLocus_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Zariski/NowhereDense.html#TauCeti.ValuationSpectrum.isNowhereDense_spaZeroLocus_iff)).

### Roadmap coverage

**Layer 0 is partial.** It holds §0.1 on affinoid spectra and criterion (c) of §0.3. Of the §0.5 lemmas, faithful flat descent and locality at maximal ideals are proved, and so is ascent of regularity with a regular closed fibre. The index states that ascent for local maps with going down, which includes flat ones ([`of_hasGoingDown_of_quotient_map_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Flat.html#TauCeti.IsRegularLocalRing.of_hasGoingDown_of_quotient_map_maximalIdeal)). Still missing from Layer 0 are Zariski closed subsets of general rigid spaces, local dimension (§0.2), the dimension criteria of §0.3, proper images (§0.4) and *affinoid-localization-regular*.

**Layer 3 is partial.** §§3.3–3.4 are done on the polydisc. Finite-extension points (§§3.1–3.2) and Gauss closure in a rigid space are missing.

**Layer 4 is partial.** §4.1 is done. In §4.3, the definition and the polydisc and Spa(K, K°) cases are proved. §4.2 and §§4.4–4.7 have not begun.

**Layer 6 is partial.** §6.1 and the coordinate form of §6.6 are done. §§6.2–6.5 and the group form are not.

**Layers 1, 2 and 5 are untouched.**

## The frontier

- **Shilov points of a general affinoid (§4.3)** — unproved: the Shilov set is finite and matches the minimal primes of Ã, it carries the spectral supremum, and finite injective maps to domains preserve it. The specialization map is in place.
- **The four characterizations of Shilov points (§4.2)** — needs the rank-one comparison to the Banach spectrum and the Shilov boundary from AdicSpacesPartIII R3.9. The proof also uses the admissible blow-up description of AdicSpacesPartIII R2.4–R2.5.
- **Affinoid localizations are regular (§0.5)** — the closed-fibre ascent lemma is now available. What remains is the regularity statement itself, which also needs affinoid excellence and the completion comparison at classical points from RigidAnalyticGeometry.
- **Zariski closed subsets and local dimension on rigid spaces (§§0.1–0.3)** — the affinoid theory has to be glued along coherent ideals, and local dimension defined. Abhyankar's bound and avoidance (§§4.5–4.7) both wait on local dimension.
- **Rational-point manifolds and the group identity theorem (§§6.2–6.6)** — polydisc charts at rational points and the algebraic-point atlases of §6.4 are missing. The group form of the subfield theorem depends on them.
