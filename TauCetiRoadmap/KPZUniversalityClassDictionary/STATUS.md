<!--tauceti-status:v1 {"roadmap":"KPZUniversalityClassDictionary","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the −(4π(t−s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s","state":"partial"},{"id":"Layer 2","remaining":"the avoiding law for weakly ordered data","state":"partial"},{"id":"Layer 3","remaining":"the space E with uniform convergence on bounded subsets of ℝ⁴↑","state":"partial"},{"id":"Layer 4","remaining":"concatenation of geodesics, −∫π′² for general C¹ paths, the network graph G(p; q), ℒ lies in E","state":"partial"},{"id":"Layer 5","remaining":"Walsh series form; Skorokhod measure and function forms; agreement with the Malliavin divergence","state":"partial"},{"id":"Layer 6","remaining":"uniform convergence of the Robin heat flow to H¹ data as r → 0","state":"partial"},{"id":"Layer 7","remaining":"second-moment classes, the four-parameter field, Robin-kernel checks, Wick-ordered solutions (7.2)","state":"partial"},{"id":"Layer 8","remaining":"Hopf–Cole solutions (8.1) and the KPZ one-point laws (8.2)","state":"partial"},{"id":"Layer 9","remaining":"the polymer predicate, point-to-point consistency, uniqueness and the β = 0 checks","state":"partial"}],"readme_sha":"30c6d5c4c92405475616c9b5b751be08f5c7e58aea2033db1acd92b687d43624","roadmap":"KPZUniversalityClassDictionary","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: KPZUniversalityClassDictionary

This file documents the status of the KPZUniversalityClassDictionary roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has now begun, and none is complete. Layers 1 to 6 each lack one to four named items. The one-point laws of the Airy ensemble, sheet and landscape, the Walsh integral, its agreement with the Skorokhod integral and the Robin heat kernel theorem are proved. Mild solutions (Layer 7) are defined with their basic calculus. The KPZ equation (Layer 8) has only the Hariya–Yor law, and the polymer (Layer 9) only a density normalisation.

### Named results

- **The Airy one-point law**: the top curve of a stationary Airy line ensemble has the GUE Tracy–Widom law at every time, P(A₁(t) ≤ s) = F₂(s), with matching laws for the parabolic and rate-one normalisations ([`IsStationaryAiryLineEnsemble.measure_le`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble.measure_le)).
- **The one-point laws of the Airy sheet and the directed landscape**: S(x, y) + (y − x)² has law F₂, and ℒ(x, s; y, t) has the law of (t − s)^(1/3)T − (y − x)²/(t − s) ([`IsDirectedLandscape.hasLaw`](https://taucetiproject.org/docs/TauCeti/Probability/DirectedLandscape/Basic.html#TauCeti.IsDirectedLandscape.hasLaw)). The landscape is almost surely a directed metric of negative sign.
- **Existence and isometry of the Walsh integral**: a field has a Walsh integral against space-time white noise exactly when it is predictable with almost surely finite energy, and its second moment is the mean energy ([`exists_isWalshIntegral_iff`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Existence.html#TauCeti.exists_isWalshIntegral_iff)).
- **The Skorokhod integral extends the Walsh integral**: for a predictable field of finite mean energy, when the filtration knows no more than the noise, the Walsh integral is also its L¹ Skorokhod integral ([`IsWalshIntegral.isSkorokhodIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Skorokhod.html#TauCeti.IsWalshIntegral.isSkorokhodIntegral)). The time order really is needed: [without it there is no Walsh integral](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Skorokhod.html#TauCeti.IsSpaceTimeWhiteNoise.not_isWalshIntegral_of_ae_eq_mul).
- **The Robin heat kernel theorem**: for L > 0 and real μ, ν, the eigenfunction series converges uniformly for t ≥ t₁ > 0 to a continuous kernel. That kernel does not depend on the basis, satisfies Chapman–Kolmogorov and has the exponential eigenfunction ([`IsRobinEigenbasis.robinHeatKernel_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Robin/HeatKernel.html#TauCeti.IsRobinEigenbasis.robinHeatKernel_eq)).

### Notable definitions and infrastructure

- **Space-time white noise** ([`IsSpaceTimeWhiteNoise`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/SpaceTime.html#TauCeti.IsSpaceTimeWhiteNoise)): an isonormal process on L²(dt ⊗ ν) whose future is independent of a filtration. It carries the martingale measure, the cylindrical Wiener process and both stochastic integrals.
- **Mild solutions of the stochastic heat equation** ([`IsWalshMildSolution`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/MildSolution/Basic.html#TauCeti.IsWalshMildSolution), with a [line version](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/MildSolution/Line.html#TauCeti.IsLineWalshMildSolution)): stated for a general kernel. Hopf–Cole solutions and the polymer will be stated against them.
- **The Brownian Gibbs property** ([`IsBrownianGibbs`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/BrownianGibbs/Basic.html#TauCeti.IsBrownianGibbs)): a predicate on the law of a line ensemble, with affine invariance and Brownian motion as an example.

### Roadmap coverage

- **Layer 1** is done apart from the −(4π(t − s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s.
- **Layer 2** lacks only the weakly ordered avoiding law.
- **Layer 3** lacks only the space E of continuous metrics with uniform convergence on bounded sets.
- **Layer 4** now has restriction and splitting of geodesics and the parabola's length −∫π′². It still lacks concatenation, the length formula for general C¹ paths, the network graph G(p; q) and membership of ℒ in E.
- **Layer 5** lacks the series form of the Walsh integral, the measure and function forms of the Skorokhod integral, and agreement with the Malliavin divergence.
- **Layer 6** lacks only uniform convergence of the Robin heat flow to H¹ data as r → 0.
- **Layer 7** has the 7.1 definition, linearity, time shift, the mean and the zero-coupling heat flow on the line. It lacks the second-moment classes, the four-parameter field, the Robin-kernel checks and all of 7.2.
- **Layer 8** has 8.3, the Hariya–Yor law, but not 8.1 or 8.2.
- **Layer 9** has only the normalisation of the one-time point-to-line density. The polymer itself is not defined.

## The frontier

- **The second-moment classes and the four-parameter field (7.1).** Define the weighted class for δ data on the line, prove the β = 0 checks from δ and on [0, L] with the Robin kernel, and define the four-parameter field.
- **Hopf–Cole solutions (8.1).** These can now be stated, since mild solutions exist as a predicate.
- **The continuum directed random polymer (9.1).** Define the polymer predicate and prove the point-to-point consistency. The point-to-line normalisation is already there, and the four-parameter field of 7.1 is a prerequisite.
- **Agreement with the divergence and the Walsh series form (5.2, 5.3).** The Walsh–Skorokhod comparison is done. What remains is the divergence under the generation hypothesis, the measure and function forms, and the series over an orthonormal basis.
- **Concatenation of geodesics and the space E (3.1, 4.3).** E also gates membership of ℒ in E.
