<!--tauceti-status:v1 {"roadmap":"Varifolds","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison with GeometricCurrents G6's Grassmann bundle (1.2)","state":"partial"},{"id":"Layer 2","remaining":"the rectifiability criterion and its converse (2.1), the varifold of a C¹ submanifold (2.3), and 2.2 on a manifold","state":"partial"},{"id":"Layer 3","remaining":"the rectifiable push-forward formula, normal-coordinate blow-ups on M, the immersion varifold V_f, and tangent spaces with multiplicity (3.3)","state":"partial"},{"id":"Layer 4","remaining":"derivative of mass along flows, the Radon measure ‖δV‖ and Riesz decomposition on M, isometry and dilation laws, and 4.5","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Riemannian monotonicity (6.2), Gaussian area (6.3b), and densities and constancy on a manifold","state":"partial"},{"id":"Layer 7","remaining":"7.1 and 7.2 on M, Allard's rectifiability theorem, compactness, the multiplicity lemma and integral compactness","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"push-forward invariance and constant multiplicity for reg^r V, 9.1a, 9.1b, the rest of 9.2–9.3, and the acceptance statements","state":"partial"}],"readme_sha":"32eb616a9571e094c23a5d8ddd1cb780c50ca57d097883758ac637005f48764b","roadmap":"Varifolds","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: Varifolds

This file documents the status of the Varifolds roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In Euclidean space the theory now runs from varifolds through the Riesz decomposition, monotonicity, the full density theory, constancy and the convex hull property to varifold tangents and the semicontinuity of lower density bounds. On a Riemannian manifold there are push-forward, the first variation, its total variation and a Riesz theorem for sections, but no Radon measure ‖δV‖, no monotonicity and no densities. Tangent spaces with multiplicity, Allard's theorems, compactness, tangent cones and the submanifold layer have not begun.

### Named results

- **The constancy theorem** — a stationary k-varifold whose weight is carried by a connected C² embedded k-submanifold S is zero or v(S, c) for a constant c (Simon §41; [`Euclidean.IsStationary.eq_zero_or_eq_rectifiableVarifold`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Constancy.html#Euclidean.IsStationary.eq_zero_or_eq_rectifiableVarifold)).
- **The convex hull property** — a compactly supported varifold of dimension at least one that is stationary off a compact K lies in the convex hull of K (Simon §19; [`Euclidean.support_weight_subset_convexHull`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/ConvexHull.html#Euclidean.support_weight_subset_convexHull)).
- **The Euclidean monotonicity identity** — ρ^{−k}‖V‖(B_ρ(x)) − σ^{−k}‖V‖(B_σ(x)) is the annulus integral of r^{−k−2}|P^⊥(y − x)|², minus a first-variation term. (Simon 17.2–17.5, 40.1–40.3; [`Euclidean.monotonicity_identity`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Monotonicity/Identity.html#Euclidean.monotonicity_identity)).
- **Semicontinuity of lower density bounds** — if V_j → V with locally bounded total first variation and Θ ≥ 1 almost everywhere for each V_j, then Θ ≥ 1 almost everywhere for V (Simon 40.6; [`Euclidean.ae_one_le_lowerDensity_of_varifoldTendsto`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/LowerDensityBound.html#Euclidean.ae_one_le_lowerDensity_of_varifoldTendsto)).
- **Existence and stationarity of varifold tangents** — at a point of finite upper density, dilations subconverge to varifold tangents. Where ρ^{1−k}‖δV‖(B_ρ(x)) → 0, these tangents are stationary cones (Simon 42.1–42.3; [`Euclidean.IsVarifoldTangent.isStationary`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Tangent/Basic.html#Euclidean.IsVarifoldTangent.isStationary)).

### Notable definitions and infrastructure

- **Upper semicontinuity of the density and the lower bound on the support.** Under ‖δV‖ ≤ Λ‖V‖, Θ is upper semicontinuous, also along convergent sequences, and it is at least 1 on spt‖V‖ when it is at least 1 almost everywhere. ([`Euclidean.limsup_upperDensity_le`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Density.html#Euclidean.limsup_upperDensity_le)).
- **The Riesz representation theorem for Cⁿ sections** of a bundle with continuous fibre metrics. It extends such functionals to continuous sections and represents them by a measure and a unit section, as ‖δV‖ on M needs ([`TauCeti.exists_apply_eq_integral_inner_contMDiffSection`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/ContMDiffSection.html#TauCeti.exists_apply_eq_integral_inner_contMDiffSection)).
- **Rectifiable varifolds and push-forward.** v(S, θ) is in place in E, with characterisations by immersed pieces. Push-forward with the Jacobian works both in E and on the Grassmann bundle of a Riemannian manifold ([`Euclidean.rectifiableVarifold`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Rectifiable/Varifold.html#Euclidean.rectifiableVarifold)).

### Roadmap coverage

- **Layer 1** is done except the comparison with GeometricCurrents G6's Grassmann bundle (1.2).
- **Layer 2** is partial. 2.2 is done in E. 2.1 has approximate tangent spaces with uniqueness, but neither the rectifiability criterion nor its converse. 2.3's [Σ] and everything on M are missing.
- **Layer 3** is partial. 3.1 is done except the rectifiable formula. 3.2 has only Euclidean dilations, 3.2a has only an immersed-sheet measure, and 3.3 is untouched.
- **Layer 4** is done in E, except that the derivative of mass is proved only along affine displacements, not along flows. On M it has δV, stationarity, ‖δV‖ with lower semicontinuity and now the Riesz theorem for sections. The Radon measure ‖δV‖, 4.4, the isometry and dilation laws, and 4.5 are not there.
- **Layer 6** is partial and Euclidean. 6.1, 6.3, 6.3a (for measures and varifolds), 6.4 and 6.5 are done in E. 6.2, 6.3b, and the manifold versions of 6.3 and 6.4, are untouched.
- **Layer 7** is partial. 7.1 and 7.2 are done in E. 7.3–7.6 and the versions on M are untouched.
- **Layer 9** is partial. 9.1 has the definitions and locality, but neither invariance nor constant multiplicity on reg² V. 9.2 has some locality and isometry laws, and 9.3 has the varifold of an integer-rectifiable current. 9.1a, 9.1b and 9.4 are missing.
- **Layers 5 and 8** are untouched.

## The frontier

- **Constant multiplicity on reg² V (9.1)** — Euclidean constancy is now in place, so this step looks close in E.
- **The Radon measure ‖δV‖ on M (4.3–4.4)** — the Riesz theorem for sections is ready. Still to do: apply it to δV, then build H_V and σ_V. Riemannian monotonicity (6.2) and everything after it on M wait on this.
- **Tangent spaces with multiplicity and fibre measures (3.3)** — tangent spaces as limits θ v(T, 1), together with the first rectifiability theorem. Allard's rectifiability theorem (7.3) needs them, alongside 7.1, which is now done in E.
- **The rectifiability criterion, 2.3 and the rectifiable push-forward (2.1, 3.1)** — μ = θHᵏ⌞Γ from approximate tangent spaces almost everywhere, its converse, [Σ] for a C¹ submanifold, and f_#v(Γ, θ).
- **Gaussian area (6.3b)** — not begun. Its prerequisite 6.3a is now done.
