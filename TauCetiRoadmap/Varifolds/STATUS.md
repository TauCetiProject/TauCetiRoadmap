<!--tauceti-status:v1 {"roadmap":"Varifolds","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison with GeometricCurrents G6's Grassmann bundle (1.2)","state":"partial"},{"id":"Layer 2","remaining":"the rectifiability criterion and its converse (2.1), the varifold of a C¹ submanifold (2.3), and 2.2 on a manifold","state":"partial"},{"id":"Layer 3","remaining":"the rectifiable push-forward formula, normal-coordinate blow-ups on M, the immersion varifold V_f, and tangent spaces with multiplicity (3.3)","state":"partial"},{"id":"Layer 4","remaining":"derivative of mass along flows, the Radon measure ‖δV‖ and Riesz decomposition on M, isometry and dilation laws with 4.4's checks, and 4.5","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Riemannian monotonicity, density semicontinuity and lower bound, volume growth, Gaussian area, constancy, convex hull","state":"partial"},{"id":"Layer 7","remaining":"7.1, varifold tangents on M, Allard's rectifiability theorem, compactness, the multiplicity lemma and integral compactness","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"push-forward invariance and constant multiplicity for reg^r V, 9.1a, 9.1b, the rest of 9.2–9.3, and the acceptance statements","state":"partial"}],"readme_sha":"32eb616a9571e094c23a5d8ddd1cb780c50ca57d097883758ac637005f48764b","roadmap":"Varifolds","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: Varifolds

This file documents the status of the Varifolds roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In Euclidean space the theory runs from varifolds through the Riesz decomposition and the full monotonicity formula to varifold tangents, with rectifiable varifolds, push-forward and regular sets alongside. On a Riemannian manifold there are push-forward, the first variation and its total variation, but no decomposition, monotonicity or densities. Tangent spaces with multiplicity, constancy, Allard's theorems, tangent cones and the submanifold layer have not begun.

### Named results

- **The Euclidean monotonicity identity** — ρ^{−k}‖V‖(B_ρ(x)) − σ^{−k}‖V‖(B_σ(x)) equals the annulus integral of r^{−k−2}|P^⊥(y − x)|², minus a first-variation term read through any representation by H and a boundary measure (Simon 17.2–17.5, 40.1–40.3; [`Euclidean.monotonicity_identity`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Monotonicity/Identity.html#Euclidean.monotonicity_identity)).
- **The density of a stationary varifold** — Θᵏ(‖V‖, x) exists, and ω_k Θᵏ = ρ^{−k}‖V‖(B_ρ(x)) − ∫_{r<ρ} r^{−k−2}|P^⊥(y − x)|² dV (Simon 40.3; [`Euclidean.IsStationary.hasDensity_weight`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Density.html#Euclidean.IsStationary.hasDensity_weight)).
- **Existence and stationarity of varifold tangents** — at a point of finite upper density, every sequence of dilations has a subsequence converging to a varifold tangent ([`Euclidean.exists_isVarifoldTangent`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Tangent/Basic.html#Euclidean.exists_isVarifoldTangent)). Where ρ^{1−k}‖δV‖(B_ρ(x)) → 0, each is a stationary cone with ball masses Θ ω_k ρᵏ (Simon 42.1–42.3; [`Euclidean.IsVarifoldTangent.isStationary`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Tangent/Basic.html#Euclidean.IsVarifoldTangent.isStationary)).
- **The Riesz decomposition of the first variation** — in E, δV(X) = −∫ ⟨H_V, X⟩ d‖V‖ + ∫ ⟨η, X⟩ dσ_V with unique parts, and V is stationary exactly when both vanish (Simon 39.4; [`Euclidean.firstVariation_eq_neg_integral_add_integral`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.html#Euclidean.firstVariation_eq_neg_integral_add_integral)).

### Notable definitions and infrastructure

- **Rectifiable and integral varifolds** v(S, θ), with weight θHᵏ⌞S, the sum and restriction laws and a characterisation by immersed pieces; they tell a line from its vertical lift, which has the same weight ([`Euclidean.rectifiableVarifold`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Rectifiable/Varifold.html#Euclidean.rectifiableVarifold)).
- **Push-forward with the Jacobian**, in E and on the Grassmann bundle of a Riemannian manifold. It is functorial, bounded in mass, continuous under convergence when f is proper on the supports, and a plain image for Riemannian isometries ([`TauCeti.grassmannBundle.mpushforward`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Bundle/Pushforward/Manifold.html#TauCeti.grassmannBundle.mpushforward)).
- **Regular and singular sets** reg^r V and sing^r V, built on C^r embedded submanifolds near a point: reg^r V is open in the support, and both sets are local and monotone in r ([`Euclidean.regularSet`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Regular.html#Euclidean.regularSet)).

### Roadmap coverage

- **Layer 1** is done except the comparison with GeometricCurrents G6's Grassmann bundle (1.2).
- **Layer 2** is partial. 2.2 is done in E, with its checks. 2.1 has approximate tangent spaces with uniqueness, but not the rectifiability criterion or its converse. 2.3 and everything on M are missing.
- **Layer 3** is partial. 3.1 is done in E and on M except the rectifiable formula. 3.2 has Euclidean dilations only, 3.2a only an immersed-sheet measure, not V_f with the induced volume, and 3.3 is untouched.
- **Layer 4** is partial. In E, 4.1–4.4 are done, except that the derivative of mass is proved along affine displacements, not flows. On M there are δV, stationarity, locally bounded first variation and ‖δV‖ with lower semicontinuity, but not the Radon measure ‖δV‖, 4.4, the isometry and dilation laws, or 4.5.
- **Layer 6** is partial and Euclidean. 6.1 is done. 6.3 has existence, finiteness and measurability of the density, and the stationary formula. 6.2, the semicontinuity and lower bound of 6.3, 6.3a, 6.3b, 6.4 and 6.5 are untouched.
- **Layer 7** is partial. 7.2 is done in E, with its checks. 7.1, 7.3–7.6 and 7.2 on M are untouched.
- **Layer 9** is partial. 9.1 has the definitions, topology, locality and checks, but not diffeomorphism invariance or constant multiplicity on reg² V. 9.2 has locality and some isometry and dilation laws, and 9.3 the varifold of an integer-rectifiable current. 9.1a, 9.1b and 9.4 are missing.
- **Layers 5 and 8** are untouched.

## The frontier

- **Upper semicontinuity and the lower density bound (6.3)** — Θ ≥ lim sup Θ(y) under ‖δV‖ ≤ Λ‖V‖, its version under convergence, and Θ ≥ 1 on the support. In E the monotonicity they rest on is in place; 7.1 waits on them.
- **The decomposition on M (4.3–4.4)** — what remains is the Radon measure ‖δV‖, through the [Riesz representation for sections](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Section.html#TauCeti.exists_apply_eq_integral_inner_section), and then H_V and σ_V. Riemannian monotonicity (6.2) waits on this.
- **Tangent spaces with multiplicity and fibre measures (3.3)** — tangent spaces as limits θ v(T, 1), the fibre measures and the first rectifiability theorem. Allard's rectifiability theorem (7.3) needs them.
- **The rectifiability criterion and the rectifiable push-forward (2.1, 3.1)** — μ = θHᵏ⌞Γ from a.e. approximate tangent spaces, its converse, and f_#v(Γ, θ) = v(f(Γ⁺), θ_f). They use GeometricMeasureTheory G2's area formula.
- **The constancy theorem (6.4)** — not begun; 9.1's constant multiplicity on reg² V needs it.
