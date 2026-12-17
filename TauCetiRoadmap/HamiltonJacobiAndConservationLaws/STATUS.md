<!--tauceti-status:v1 {"roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"semiconcave functions (§1.3); C² Hessian formula and strict convexity of L (§1.1); C¹/strict test-function form (§1.2); most Checks","state":"partial"},{"id":"Layer 2","remaining":"the characteristic system, noncharacteristic local existence, variable-velocity and inhomogeneous transport, breaking time","state":"partial"},{"id":"Layer 3","remaining":"variational formula, translation invariance, domain of dependence, minimizers, classical agreement (§3.1–§3.2); all of §3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"only a straight-shock Rankine–Hugoniot case exists; curved shocks, Lax–Oleinik, Oleinik uniqueness, Riemann problem, decay","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e817a4418016027846642a575bae9548f3524b3e34fe29e2a91245b605c6d14f","roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HamiltonJacobiAndConservationLaws

This file documents the status of the HamiltonJacobiAndConservationLaws roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 has its central result: for Lipschitz data the Hopf–Lax function is Lipschitz and solves the Hamilton–Jacobi equation almost everywhere. Semiconcavity and uniqueness (§3.3) have not begun, because semiconcave functions (§1.3) have not. Layer 1 is well advanced apart from that. Layer 2 has only constant-velocity transport. Layer 5 has only a special case of the Rankine–Hugoniot condition, from elsewhere in Tau Ceti. Viscosity solutions (Layer 4) and Kružkov's theory (Layer 6) are untouched.

### Named results

- **The Hopf–Lax formula solves the Hamilton–Jacobi equation almost everywhere** — for convex superlinear `H` on a finite-dimensional inner product space, `L = H*` and Lipschitz `g`, the Hopf–Lax value satisfies `∂ₜu + H(∇u) = 0` almost everywhere on `t > 0` (Evans §3.3.2, Theorems 5–6) ([`ae_deriv_hopfLax_legendreTransformToReal_add_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HopfLax/Equation.html#LipschitzWith.ae_deriv_hopfLax_legendreTransformToReal_add_eq_zero)).
- **The Hopf–Lax semigroup property** — for Lipschitz data and a convex Lagrangian with enough linear growth, solving to time `s` and then for a further time `t` is the same as solving to time `s + t` ([`hopfLax_hopfLax`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HopfLax/Lipschitz.html#LipschitzWith.hopfLax_hopfLax)).
- **Convex duality for the real Legendre transform** — on a complete real inner product space, applying the transform twice recovers a lower semicontinuous convex function with everywhere-finite conjugate, Evans's `L* = H` ([`legendreTransformToReal_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FenchelMoreau.html#ConvexOn.legendreTransformToReal_legendreTransformToReal)).
- **Lipschitz gradient of the conjugate of a uniformly convex Hamiltonian** — if `H` is uniformly convex with constant `θ > 0`, then `∇L` is `1/θ`-Lipschitz even when `H` is not differentiable, and the midpoint gap of `L` is at most `‖q₁ − q₂‖²/(8θ)` ([`lipschitzWith_gradient_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Strong.html#StrongConvexOn.lipschitzWith_gradient_legendreTransformToReal), [`add_div_two_legendreTransformToReal_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Strong.html#StrongConvexOn.add_div_two_legendreTransformToReal_le)).
- **The test-function characterization of the superdifferential** — `p ∈ D⁺u(x)` exactly when `u − φ` has a local maximum at `x` for some `φ` with derivative `p` there. This is the bridge from Fréchet differentials to viscosity solutions ([`mem_frechetSuperdifferential_iff_exists_isLocalMax`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.mem_frechetSuperdifferential_iff_exists_isLocalMax)).

### Notable definitions and infrastructure

- **Fréchet super- and subdifferentials** ([`frechetSuperdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.frechetSuperdifferential), [`frechetSubdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.frechetSubdifferential)) — pointwise sets of covectors, assuming nothing about `u`, in which §4.1 states viscosity solutions and §1.3 semiconcavity.
- **The real Legendre transform** ([`legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Conjugate.html#TauCeti.legendreTransformToReal)) — the `L = H*` of the Hopf–Lax equation. Uniformly convex functions are now known to be superlinear ([`tendsto_div_norm_cocompact_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Superlinear.html#StrongConvexOn.tendsto_div_norm_cocompact_atTop)), hence admissible Hamiltonians.
- **Hopf–Lax for data not bounded below** — the Hopf–Lax lemmas assume only that the penalized values are bounded below, and [`bddBelow_range_hopfLax_penalty`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HopfLax/Lipschitz.html#LipschitzWith.bddBelow_range_hopfLax_penalty) supplies this for Lipschitz data.

### Roadmap coverage

**Layer 1 is partial.** §1.1 has the following:
- Fenchel–Young with its equality case, and convex duality.
- Attainment, continuity and `C¹` regularity of `L` for strictly convex `H`, with `∇L` inverse to `∇H`.
- The uniformly convex estimates.
- The order, scaling and translation rules, and the Check `‖p‖²/2`.

§1.1 lacks the `C²` Hessian formula, strict convexity of `L` for differentiable `H`, and the remaining Checks. §1.2 is done except for the `C¹`, strict-maximum form of the test-function characterization. §1.3 is untouched.

**Layer 2 is partial**: only homogeneous constant-velocity transport has landed.

**Layer 3 is partial.** §3.1 has attainment, the bounds, the Lipschitz estimates, the semigroup property, monotonicity and contraction, but not the variational formula, translation invariance or the domain of dependence. §3.2 has the equation where `u` is differentiable and almost everywhere, but not the minimizer formula or agreement with §2.4. §3.3 is untouched.

**Layer 5 is partial only in a narrow sense.** Tau Ceti's numerical-analysis library has its own weak-solution predicate [`IsWeakConservationLaw`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.IsWeakConservationLaw). It also has the Rankine–Hugoniot condition for a single straight jump between constant states ([`isWeakConservationLaw_singleJump_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.isWeakConservationLaw_singleJump_iff)). The curved-shock form of §5.1 and everything from Lax–Oleinik onward are missing.

**Layers 4 and 6 are untouched.**

## The frontier

- **Semiconcave functions (§1.3).** Nothing has landed in the roadmap's Euclidean form; the superdifferential and the pinned Alexandrov theorem are available. This blocks §3.3 and the eikonal equation of §4.7.
- **Semiconcavity and uniqueness for Hopf–Lax (§3.3).** The `1/θ` estimates for uniformly convex `H` are now in place, so the only missing prerequisite is §1.3.
- **The rest of §3.1–§3.2.** What remains is the variational formula over curves, translation invariance, the domain-of-dependence radius, the minimizer `x − t∇H(∇ₓu)` for `C¹` `H`, and the explicit Checks for `g = ±‖x‖` and affine `g`.
- **Viscosity predicates (§4.1).** These can be defined now, and their differential form proved, against the Fréchet sets. The equivalence of test classes needs the `C¹` form of the test-function characterization.
- **Integral solutions in one dimension (§5.1–§5.2).** What remains is the roadmap's integral identity with initial datum, the curved-shock Rankine–Hugoniot theorem, and the Lax–Oleinik formula. Its prerequisites, §1.1 and §3.1–§3.2, are largely in place.
