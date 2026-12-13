<!--tauceti-status:v1 {"roadmap":"PeriodicAveragingForODEs","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"PA1.2 periodicity, bounds, solvability, uniqueness and centered primitive; PA1.3 antiperiodicity; confirming the PA1.1 mean API","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"37cc77ddf6de42dd187bc4e9eca84464f92e9f483021913eaabb8eaf50af9235","roadmap":"PeriodicAveragingForODEs","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: PeriodicAveragingForODEs

This file documents the status of the PeriodicAveragingForODEs roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only in Layer 1, means and periodic primitives. A periodic-mean module and the mean-subtracted primitive with its derivative exist. The parameter integrals, the corrector, the averaging estimate, the perturbation results and the worked examples have not begun.

### Notable definitions and infrastructure

- **The mean-subtracted primitive**, [`primitive`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.primitive): the oriented integral from 0 to t of `f s - mean P f`, which vanishes at zero. This is the roadmap's zero-at-origin primitive Q. The [derivative theorem](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/PeriodicAveraging/Primitive.html#TauCeti.PeriodicAveraging.hasDerivAt_primitive) shows that its derivative is `f t - mean P f` for continuous f in any complete real normed space. This is the scalar prototype of the state-dependent corrector U in PA3.1 (TauCeti#52927).

### Roadmap coverage

Layer 1 is partial. A periodic-mean module exists, but which PA1.1 lemmas it contains (the bridge to `P⁻¹ • ∫₀ᴾ`, shift and rescaling invariance, the norm bound, continuity and Lipschitz dependence on a parameter) is not established here. For PA1.2, only the definition of the primitive, its value at zero and its derivative are in place. PA1.3 (half-period antiperiodicity) has not been started. Layers 2, 3, 4 and 5 are untouched: there is no averaged field, no bounded-corrector comparison, no averaging bound, no fast-forcing substitution, and none of the worked examples.

## The frontier

- **Finishing the primitive (PA1.2).** The remaining pieces are P-periodicity of the primitive, the `2PM` bound and the sharper `PM` bound for mean-zero h, the solvability criterion (a periodic primitive exists if and only if the mean is zero), uniqueness up to a constant, and the centered primitive with `hasDerivAt_centeredPrimitive`.
- **Confirming the mean API (PA1.1).** The existing mean module needs to be checked against the roadmap's list: the interval-integral bridge, shift and rescaling invariance, the bound `‖mean P h‖ ≤ P⁻¹ ∫₀ᴾ ‖h‖`, and continuity and Lipschitz dependence on a parameter.
- **The bounded-corrector comparison (PA3.0).** This step needs no periodicity, so it could start in parallel with Layer 1. Given a corrector U with bounds K and J, it shows `‖xε(t) − z(t)‖ ≤ ε(K + (LK + JM)H e^{LH})` through the corrected trajectory, using Mathlib's approximate-trajectory Grönwall comparison and `hasStrictFDerivAt_uncurry_coprod`.
- **The averaged field (PA2.1).** The field `f̄(x) = mean P (f · x)` needs its derivative formula, the bound M and global L-Lipschitz continuity, before the existing `TauCeti.flowOfLipschitz` can supply the averaged trajectory.
- **Time-dependent solutions (PA2.2).** This step specialises the nonlinear Carathéodory theorem of DiracScatteringAndNonlinearFourierTransform §1.7 to bounded, continuous, uniformly Lipschitz fields. Whether that supplier is ready is not established by the material here.
