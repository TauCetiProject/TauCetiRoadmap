<!--tauceti-status:v1 {"roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"semiconcave functions (§1.3); uniformly convex and C² Legendre theory; C¹/strict test-function form of §1.2","state":"partial"},{"id":"Layer 2","remaining":"the characteristic system, noncharacteristic local existence, variable-velocity and inhomogeneous transport, breaking time","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"54148b452aed3acdbc702d1bba90964259c8d9374056db4ebe70d62c6c10598c","roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: HamiltonJacobiAndConservationLaws

This file documents the status of the HamiltonJacobiAndConservationLaws roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, convex and nonsmooth analysis, is the only layer with substantial work. The Fréchet sub- and superdifferentials (§1.2) are essentially complete, and the Legendre transform (§1.1) has convex duality and its calculus rules but not the uniformly convex or `C²` theory. Semiconcavity (§1.3) has not begun. Layer 2 has only the constant-velocity transport equation without a source term. The Hopf–Lax theory, viscosity solutions and both conservation-law layers are untouched.

### Named results

- **Convex duality for the real Legendre transform**: on a complete real inner product space, transforming twice recovers a lower semicontinuous convex function whose conjugate is finite everywhere. This is Evans's `L* = H` in real-valued form ([`ConvexOn.legendreTransformToReal_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelMoreau.html#ConvexOn.legendreTransformToReal_legendreTransformToReal)).
- **The Fenchel–Young equality case**: under the same hypotheses, equality in Fenchel–Young holds exactly at the subgradients of the transform ([`ConvexOn.add_legendreTransformToReal_eq_inner_iff_mem_subdifferential_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelMoreau.html#ConvexOn.add_legendreTransformToReal_eq_inner_iff_mem_subdifferential_legendreTransformToReal)).
- **The test-function characterization of the superdifferential**: `p ∈ D⁺u(x)` exactly when `u − φ` has a local maximum at `x` for some `φ` with derivative `p` there. This is the bridge from Fréchet differentials to viscosity solutions ([`mem_frechetSuperdifferential_iff_exists_isLocalMax`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.mem_frechetSuperdifferential_iff_exists_isLocalMax)).
- **Density of superdifferentiability points**: for `u` continuous on an open subset of a finite-dimensional space, the points where `D⁺u` is nonempty are dense, and the same holds for `D⁻u` ([`ContinuousOn.subset_closure_setOf_nonempty_frechetSuperdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#ContinuousOn.subset_closure_setOf_nonempty_frechetSuperdifferential)).
- **Uniqueness for constant-velocity transport**: for `C¹` data `u₀`, the function `u₀(x − tb)` is the unique `C¹` solution of `∂ₜu + ⟪b, ∇u⟫ = 0` on `ℝ × E` ([`existsUnique_constantVelocityTransportSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Transport/ConstantVelocity.html#TauCeti.existsUnique_constantVelocityTransportSolution)).

### Notable definitions and infrastructure

- **Fréchet super- and subdifferentials** ([`frechetSuperdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.frechetSuperdifferential), [`frechetSubdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.frechetSubdifferential)): pointwise sets of covectors that make no assumption on `u`. They give the differential form of the viscosity predicates of §4.1, and the superdifferential is the object that semiconcavity in §1.3 is phrased in.
- **The real Legendre transform** ([`legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Conjugate.html#TauCeti.legendreTransformToReal)): the real representative of the extended-real Fenchel conjugate, which is the `L = H*` that the Hopf–Lax formula of Layer 3 is written with. The pinned superlinear-conjugate lemmas and the Gangbo–McCann theorem have been restated in terms of it.

### Roadmap coverage

**Layer 1 is partial.** §1.2 is done apart from two gaps. The test-function characterization uses test functions that are only differentiable at the point; the `C¹`, strict-maximum and smooth-off-the-point refinement is missing. The one-dimensional Checks `x sin(1/x)` and `√|x|` are also not established, though the norm Check is. §1.1 has the following:

- the Fenchel–Young inequality and its equality case for subgradients of `L`;
- convex duality;
- convexity, continuity, superlinearity and attainment;
- `C¹` regularity of `L` and mutually inverse gradients for strictly convex superlinear `H`;
- the order, scaling and translation rules;
- the half-squared-norm Check.

It lacks the uniformly convex estimates, the `C²` Hessian formula, strict convexity of `L` for differentiable `H`, and the remaining Checks. §1.3 is untouched. **Layer 2 is partial**: only the homogeneous constant-velocity case of §2.3 has landed, and §2.1, §2.2 and §2.4 are untouched. **Layers 3, 4, 5 and 6 are untouched.**

## The frontier

- **Semiconcave functions (§1.3).** Nothing has landed yet. Its prerequisites, the superdifferential and the pinned Alexandrov theorem, are now both available. It is needed for the uniqueness theory of §3.3 and the eikonal equation of §4.7.
- **The rest of the Legendre transform (§1.1).** What remains is the `1/θ`-Lipschitz gradient and the midpoint inequality for uniformly convex `H`, the identity `D²L = (D²H ∘ ∇L)⁻¹` for `C²` uniformly convex `H`, and the Checks `‖p‖^r/r`, `½⟪Ap, p⟫`, `‖p‖` and `p⁴/4`.
- **The Hopf–Lax semigroup for Lipschitz data (§3.1).** This now depends only on the real Legendre transform and the pinned `hopfLax` lemmas. The first step is removing the bounded-below hypothesis from those lemmas.
- **Viscosity predicates (§4.1).** These can now be defined, and their differential form proved, against the Fréchet sets. The equivalence of test classes needs the `C¹` form of the test-function characterization.
- **Characteristics and transport (§2.1, §2.3).** What remains is the characteristic system with its conservation of `F`, the source term in constant-velocity transport, and variable-velocity transport through the pinned `ODE.globalSolution`.
