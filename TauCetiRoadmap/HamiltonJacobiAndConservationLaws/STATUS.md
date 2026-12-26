<!--tauceti-status:v1 {"roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"semiconcave-and-semiconvex implies Lipschitz gradient (§1.3); Checks for ½⟪Ap,p⟫, ‖p‖, x sin(1/x) and √|x|","state":"partial"},{"id":"Layer 2","remaining":"the characteristic system, noncharacteristic local existence, variable-velocity and inhomogeneous transport, breaking time","state":"partial"},{"id":"Layer 3","remaining":"variational formula, translation invariance, domain of dependence, minimizers, classical agreement; semiconcave weak solutions and Theorems 7–8","state":"partial"},{"id":"Layer 4","remaining":"change of unknown, sup/half-relaxed limits, vanishing viscosity, x-dependent comparison; Perron, Cauchy problem, optimal control, eikonal","state":"partial"},{"id":"Layer 5","remaining":"integral solutions with datum, curved-shock Rankine–Hugoniot, Lax–Oleinik, Oleinik uniqueness, Riemann problem, decay","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e817a4418016027846642a575bae9548f3524b3e34fe29e2a91245b605c6d14f","roadmap":"HamiltonJacobiAndConservationLaws","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HamiltonJacobiAndConservationLaws

This file documents the status of the HamiltonJacobiAndConservationLaws roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete. Layer 3 has the Hopf–Lax equation almost everywhere and both semiconcavity lemmas, but not uniqueness of semiconcave weak solutions. Layer 4 has its foundations and a first comparison principle, for `∂ₜu + H(∇u) = 0`. Layers 2 and 5 hold only special cases, and Kružkov's theory (Layer 6) has not begun.

### Named results

- **Comparison and uniqueness for `∂ₜu + H(∇u) = 0`** — for a continuous Hamiltonian of the gradient alone, a bounded uniformly continuous viscosity subsolution below a supersolution at time `0` stays below it, so such solutions of the Cauchy problem are unique (Evans §10.2, Theorem 1) ([`le_of_isViscositySupersolution_evolutionEquation_of_uniformContinuousOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Comparison/Autonomous.html#TauCeti.IsViscositySubsolution.le_of_isViscositySupersolution_evolutionEquation_of_uniformContinuousOn), [`eqOn_of_isViscositySolution_evolutionEquation_of_uniformContinuousOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Comparison/Autonomous.html#TauCeti.IsViscositySolution.eqOn_of_isViscositySolution_evolutionEquation_of_uniformContinuousOn)).
- **The Hopf–Lax formula solves the Hamilton–Jacobi equation almost everywhere** — for convex superlinear `H`, `L = H*` and Lipschitz `g` (Evans §3.3.2, Theorems 5–6) ([`ae_deriv_hopfLax_legendreTransformToReal_add_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HopfLax/Equation.html#LipschitzWith.ae_deriv_hopfLax_legendreTransformToReal_add_eq_zero)).
- **Semiconcavity of the Hopf–Lax function** — a uniformly convex Hamiltonian makes `u(t, ·)` semiconcave for every Lipschitz datum (Evans §3.3.3, Lemma 4) ([`strongConcaveOn_hopfLax_legendreTransformToReal`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HopfLax/Semiconcave.html#StrongConvexOn.strongConcaveOn_hopfLax_legendreTransformToReal)). A semiconcave datum also stays semiconcave (Lemma 3).
- **The differential form of viscosity solutions** — `u` is a subsolution exactly when `F(x, u(x), p) ≤ 0` for every Fréchet supergradient `p` (Crandall–Evans–Lions, Theorem 1.1) ([`isViscositySubsolution_iff_forall_mem_frechetSuperdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Viscosity/Basic.html#TauCeti.isViscositySubsolution_iff_forall_mem_frechetSuperdifferential)).
- **Alexandrov's theorem for semiconcave functions** — a semiconcave function is twice differentiable almost everywhere ([`ae_existsUnique_isPositive_isLittleO`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Semiconcave/Superdifferential.html#StrongConcaveOn.ae_existsUnique_isPositive_isLittleO)).

### Notable definitions and infrastructure

- **Viscosity sub- and supersolutions** ([`IsViscositySubsolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Viscosity/Basic.html#TauCeti.IsViscositySubsolution)) use `C¹` test functions touching at the point. They are shown equivalent to the strict-contact, pointwise-differentiable and (for semicontinuous `u`) `C^∞` test classes, so later proofs can test with whichever class is convenient.
- **Fréchet super- and subdifferentials** ([`frechetSuperdifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential.html#TauCeti.frechetSuperdifferential)) now have the roadmap's sharp test-function characterization, by a `C¹` function touching strictly ([`mem_frechetSuperdifferential_iff_exists_contDiff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FrechetSubdifferential/ContDiff.html#TauCeti.mem_frechetSuperdifferential_iff_exists_contDiff)). They carry both the viscosity theory and semiconcavity.
- **Semicontinuous envelopes** ([`Set.upperEnvelope`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/Envelope.html#Set.upperEnvelope)) come with their extremality properties. These are the objects Perron's method and half-relaxed limits are stated in.

### Roadmap coverage

**Layer 1 is partial, lacking only one lemma and a few Checks.** §1.1 is done apart from the Checks for `½⟪Ap, p⟫` and for `‖p‖`. Its gains include `C²` regularity with [inverse Hessians](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Legendre/Regularity.html#StrongConvexOn.hessianOperator_legendreTransformToReal), strict convexity of `L` and the gradient homeomorphism. §1.2 is done, though no declarations were found for the one-dimensional Checks with `x sin(1/x)` and `√|x|`. §1.3 is done except that a function both semiconcave and semiconvex has a Lipschitz gradient.

**Layer 2 is partial**: only constant-velocity transport has landed.

**Layer 3 is partial.** §3.1–§3.2 still lack the variational formula, translation invariance, the domain of dependence, the minimizer formula, agreement with §2.4 and the explicit Checks. §3.3 has Lemmas 3 and 4 and the mollification estimates of Evans's proof ([bound (43)](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Mollification.html#ContDiffBump.fderiv_fderiv_curry_normed_convolution_le_of_mul_one_add_inv)). It does not have semiconcave weak solutions or Theorems 7–8.

**Layer 4 is partial.** §4.1 is done except for the change of unknown and the final-time lemma for evolution equations. §4.2 has the envelopes, max/min and [stability](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Viscosity/Stability.html#IsOpen.isViscositySolution_of_tendstoLocallyUniformlyOn), but not suprema of families, half-relaxed limits or vanishing viscosity. §4.3 has only the gradient-alone case. §4.4–§4.7 have not begun, apart from a one-way bridge to the optimal-control predicates of §4.6.

**Layer 5 is partial in a narrow sense.** It has the Rankine–Hugoniot condition for a straight jump ([`isWeakConservationLaw_singleJump_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.isWeakConservationLaw_singleJump_iff)) and the [Lax condition for a strictly convex flux](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/ConvexShock.html#StrictConvexOn.lax_iff_of_sub_eq_mul_sub). Curved shocks, Lax–Oleinik, Oleinik uniqueness, the Riemann problem and decay are missing.

**Layer 6 is untouched.**

## The frontier

- **Uniqueness of semiconcave weak solutions (§3.3, Theorems 7–8).** Both semiconcavity lemmas and the mollified Hessian bounds are in place. What remains is the definition and the uniqueness argument itself.
- **The Hopf–Lax function as the viscosity solution (§4.5).** The gradient-alone comparison principle already gives uniqueness among bounded uniformly continuous solutions. What remains is to show the Hopf–Lax function is a viscosity solution.
- **Comparison with `x`-dependent Hamiltonians (§4.3).** The doubling-the-variables lemma and the quadratic penalty are available. The bounded-domain, whole-space and `(S1)` Cauchy forms remain, as does finite propagation speed.
- **The rest of §4.1–§4.2, then Perron (§4.4).** This means the change of unknown, the final-time lemma, the envelope of a supremum of subsolutions, half-relaxed limits and vanishing viscosity.
- **Integral solutions in one dimension (§5.1–§5.2).** What remains is the integral identity with initial datum, the curved-shock Rankine–Hugoniot theorem and the Lax–Oleinik formula.
