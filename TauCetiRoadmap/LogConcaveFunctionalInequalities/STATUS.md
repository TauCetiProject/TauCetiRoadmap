<!--tauceti-status:v1 {"roadmap":"LogConcaveFunctionalInequalities","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"LogSobolevInequality.poincareInequality: the logarithmic Sobolev inequality implies the Poincaré inequality with the same constant","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"f2f8a9ebc858be9ba19bcaee8a880e3a8281b396a5c1a9da1c64a2b2a53d7e50","roadmap":"LogConcaveFunctionalInequalities","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: LogConcaveFunctionalInequalities

This file documents the status of the LogConcaveFunctionalInequalities roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The Gibbs law of a strongly convex potential is a probability measure with Gaussian tails, and the two inequalities and the relative Fisher information are defined in the tree. What remains in Layer 1 is the passage from the logarithmic Sobolev inequality to the Poincaré inequality. None of the roadmap's main theorems has been started: Talagrand's inequality, HWI, Bakry–Émery, Otto–Villani and the entropy decay along the Fokker–Planck equation.

### Named results

- **Integrability of strongly log-concave weights** — if V is m-strongly convex with m > 0, then exp(−V) is integrable against every additive Haar measure ([`StrongConvexOn.integrable_exp_neg`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Exp/StrongConvex.html#StrongConvexOn.integrable_exp_neg)), so the Gibbs law is a probability measure ([`StrongConvexOn.isProbabilityMeasure_gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Potential.html#StrongConvexOn.isProbabilityMeasure_gibbsMeasure)). This is milestone 1.1.
- **Gaussian tails of strongly log-concave laws** — the Gibbs law of an m-strongly convex potential integrates exp(c‖x‖²) for every c < m/2 ([`StrongConvexOn.integrable_exp_mul_sq_norm_gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Potential.html#StrongConvexOn.integrable_exp_mul_sq_norm_gibbsMeasure)). Hence it has moments of every order ([`StrongConvexOn.integrable_norm_pow_gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Potential.html#StrongConvexOn.integrable_norm_pow_gibbsMeasure)). The range of c is wider than the κ/4 the roadmap asked for.
- **Quadratic growth of strongly convex functions** — an m-strongly convex function on a finite-dimensional inner product space is bounded below by a + c‖x‖² for every c < m/2 ([`StrongConvexOn.exists_add_mul_sq_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Function/LowerBound.html#StrongConvexOn.exists_add_mul_sq_norm_le)). The tail bounds above rest on this lemma.
- **The logarithmic Sobolev inequality in divergence form** — a probability measure satisfying the logarithmic Sobolev inequality bounds the divergence of a density by its relative Fisher information ([`LogSobolevInequality.klDiv_withDensity_le_relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/RelativeEntropy.html#MeasureTheory.Measure.LogSobolevInequality.klDiv_withDensity_le_relativeFisherInformation)). This is the entropy form that the decay argument of 4.2 uses.

### Notable definitions and infrastructure

- **The Gibbs law** [`gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Potential.html#TauCeti.gibbsMeasure) is Mathlib's tilt of Lebesgue measure by −V, as the Conventions specify. Its density and integration formulas let every later layer move between π and Lebesgue measure.
- **The two inequalities**, [`LogSobolevInequality`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/LogSobolev.html#MeasureTheory.Measure.LogSobolevInequality) and [`PoincareInequality`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/LogSobolev.html#MeasureTheory.Measure.PoincareInequality), are in the tree in the roadmap's normalisation. They come with tensorization and the Gaussian cases. Their test functions are smooth functions with square-integrable gradients, not the README's bounded C¹ class.
- **The relative Fisher information** [`relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Relative.html#MeasureTheory.Measure.relativeFisherInformation) is defined in [0, ∞]. It comes with the identity I(f²μ ‖ μ) = 4∫‖∇f‖² dμ ([`relativeFisherInformation_sq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Relative.html#MeasureTheory.Measure.relativeFisherInformation_sq)), which turns the logarithmic Sobolev inequality into its entropy form.

### Roadmap coverage

Layer 1 is partial. Sections 1.1 and 1.3 are done, and so are the definitions of 1.2. The theorem `LogSobolevInequality.poincareInequality` is not in the tree, so the logarithmic Sobolev inequality does not yet imply the Poincaré inequality. Layers 2, 3 and 4 are untouched: the tree index has no transport–entropy inequality for Gibbs laws, no HWI or Bakry–Émery statement, no Otto–Villani theorem and no Fokker–Planck flow predicate. The prerequisites these layers cite from elsewhere in Tau Ceti are all present: Brenier maps, McCann's convexity, potential energy, the change of reference for the entropy, the Donsker–Varadhan formula, Hopf–Lax and the Wasserstein triangle inequality.

## The frontier

- **The logarithmic Sobolev inequality implies the Poincaré inequality (1.2)** — this needs the linearisation f = 1 + εg and an O(ε³) bound on the entropy. It is the last item in Layer 1, and both definitions are in place.
- **Talagrand's inequality for strongly log-concave laws (2.1)** — W₂(ν, π)² ≤ (2/κ) KL(ν ‖ π). Every tool the route names is now in the tree, including the moment bounds above. What remains is to assemble the κ-convexity of KL(· ‖ π) along displacement interpolation and take t → 0.
- **Entropy dissipation along the Fokker–Planck equation (4.1)** — this needs the flow predicate `IsClassicalFokkerPlanckFlow`, differentiation under the integral, and integration by parts with cut-offs. It does not depend on Layer 2.
- **The Otto–Villani theorem (3.1)** — this does not depend on Layer 2. It needs a Gaussian smoothing reduction, the extension of the logarithmic Sobolev inequality to bounded Lipschitz functions, and the Hopf–Lax argument giving the Bobkov–Götze dual form.
- **HWI and the Bakry–Émery inequality (2.2, 2.3)** — the main analytic work still to do: the case g = 1 of Cordero-Erausquin's inequality through the Monge–Ampère equation of a Brenier map, and then the approximation that extends it to all test functions and non-smooth potentials. The exponential decay of 4.2 waits on 2.3.
