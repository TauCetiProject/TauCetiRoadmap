<!--tauceti-status:v1 {"roadmap":"KPZUniversalityClassDictionary","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the −(4π(t−s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s","state":"partial"},{"id":"Layer 2","remaining":"the avoiding law for weakly ordered data","state":"partial"},{"id":"Layer 3","remaining":"the space E with uniform convergence on bounded subsets of ℝ⁴↑","state":"partial"},{"id":"Layer 4","remaining":"restriction and concatenation of geodesics, C¹ path length, the network graph G(p; q), ℒ lies in E","state":"partial"},{"id":"Layer 5","remaining":"Walsh series form; Skorokhod measure and function forms, agreement with the divergence and with the Walsh integral","state":"partial"},{"id":"Layer 6","remaining":"the small-time bound on ∫₀ᵀ∫ p_r² and uniform convergence of the Robin heat flow to H¹ data as r → 0","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Hopf–Cole solutions (8.1) and the KPZ one-point laws (8.2)","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"30c6d5c4c92405475616c9b5b751be08f5c7e58aea2033db1acd92b687d43624","roadmap":"KPZUniversalityClassDictionary","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: KPZUniversalityClassDictionary

This file documents the status of the KPZUniversalityClassDictionary roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 6 and 8 are each partial, mostly with one or two named items left: the Airy one-point law, the one-point laws of the Airy sheet and the directed landscape, the Brownian Gibbs property, the Robin heat kernel theorem and the Walsh integral are all proved. Mild solutions (Layer 7) and the polymer (Layer 9) have not begun.

### Named results

- **The Airy one-point law** — the top curve of a stationary Airy line ensemble has the GUE Tracy–Widom law at every time, P(A₁(t) ≤ s) = F₂(s), with matching laws for the parabolic and rate-one normalisations ([`IsStationaryAiryLineEnsemble.measure_le`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble.measure_le)).
- **The one-point laws of the Airy sheet and the directed landscape** — S(x, y) + (y − x)² has law F₂ ([`IsAirySheetLaw.measure_le`](https://taucetiproject.org/docs/TauCeti/Probability/DirectedLandscape/AirySheet.html#TauCeti.IsAirySheetLaw.measure_le)), and ℒ(x, s; y, t) has the law of (t − s)^(1/3)T − (y − x)²/(t − s) ([`IsDirectedLandscape.hasLaw`](https://taucetiproject.org/docs/TauCeti/Probability/DirectedLandscape/Basic.html#TauCeti.IsDirectedLandscape.hasLaw)). The landscape is almost surely a [directed metric of negative sign](https://taucetiproject.org/docs/TauCeti/Probability/DirectedLandscape/Basic.html#TauCeti.IsDirectedLandscape.ae_isNegativeDirectedMetric), and the 1:2:3 rescalings preserve it.
- **Existence and isometry of the Walsh integral** — a field has a Walsh integral against space-time white noise exactly when it is predictable and has almost surely finite energy ([`exists_isWalshIntegral_iff`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Existence.html#TauCeti.exists_isWalshIntegral_iff)). The integral is [unique](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Basic.html#TauCeti.IsWalshIntegral.ae_eq), and its second moment is the mean energy ([`IsWalshIntegral.lintegral_enorm_sq`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Existence.html#TauCeti.IsWalshIntegral.lintegral_enorm_sq)).
- **The Robin heat kernel theorem** — for L > 0 and real μ, ν, the eigenfunction series converges uniformly for t ≥ t₁ > 0 to a continuous kernel. That kernel is independent of the basis, satisfies Chapman–Kolmogorov, and multiplies e^(cx) by e^(c²t/2) when μ = ν = c ([`IsRobinEigenbasis.robinHeatKernel_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Robin/HeatKernel.html#TauCeti.IsRobinEigenbasis.robinHeatKernel_eq)).
- **Brownian motion has the Brownian Gibbs property** — the first example, alongside [affine invariance](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/BrownianGibbs/Affine.html#TauCeti.isBrownianGibbs_map_affineTransformLines_iff) under L ↦ cL + α + γt with the rate scaled by c² ([`isBrownianGibbs_map_wienerMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/BrownianGibbs/BrownianMotion.html#TauCeti.isBrownianGibbs_map_wienerMeasure)).

### Notable definitions and infrastructure

- **Space-time white noise** ([`IsSpaceTimeWhiteNoise`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/SpaceTime.html#TauCeti.IsSpaceTimeWhiteNoise)) — an isonormal process on L²(dt ⊗ ν) whose future is independent of a filtration. It carries Walsh's martingale measure and the cylindrical Wiener process, and Layers 7 to 9 will be stated against it.
- **The Brownian Gibbs property** ([`IsBrownianGibbs`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/BrownianGibbs/Basic.html#TauCeti.IsBrownianGibbs)) — a predicate on the law of a line ensemble, built from a [resampled law](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/BrownianGibbs/Basic.html#TauCeti.resampledMeasure) that depends measurably on the curves outside a block.
- **The L¹ Skorokhod integral** ([`IsSkorokhodIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Skorokhod.html#TauCeti.IsSkorokhodIntegral)) — defined by duality, unique, and obeying the rule for a past functional times a future vector. That rule is stated for integrable rather than bounded functionals.

### Roadmap coverage

- **Layer 1** is done apart from the −(4π(t − s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s.
- **Layer 2** has positivity of acceptance, measurability in the data and all of 2.2. It lacks only the weakly ordered avoiding law.
- **Layer 3** has last passage values and, from 3.1, both signs with their closure properties. It lacks the space E of continuous metrics with uniform convergence on bounded sets.
- **Layer 4** has the Airy sheet, the directed landscape, path length, the Dirichlet geodesics and the geodesic network Γ(p; q). It lacks restriction and concatenation of geodesics, the formula −∫π′² for C¹ paths, the network graph G(p; q), and membership of ℒ in E.
- **Layer 5** has 5.1 and 5.2 except the series form of the Walsh integral. In 5.3 it lacks the measure and function forms and agreement with the divergence and with the Walsh integral.
- **Layer 6** lacks only small-time bounds.
- **Layer 8** has 8.3, the Hariya–Yor law, but not 8.1 or 8.2.
- **Layers 7 and 9** are untouched.

## The frontier

- **Itô–Walsh mild solutions (7.1).** White noise, the Walsh integral and the Robin kernel are now in place. The interval case also needs the small-time bound on ∫₀ᵀ∫ p_r² from 6.1.
- **The Skorokhod integral against the Walsh integral and the divergence (5.3).** For space-time white noise, F·W(h) still has to be shown to be the Walsh integral of F·h. The other open part is agreement with the Malliavin divergence when the noise generates the σ-algebra. The Walsh half is now unblocked.
- **The series form of the Walsh integral (5.2)** over an orthonormal basis of L²(D).
- **The space E and the geodesic calculus (3.1, 4.3).** This covers the topology of uniform convergence on bounded sets, membership of ℒ in E, and restriction and concatenation of geodesics.
- **Weakly ordered avoiding laws (2.1)** and **the equal-time blow-up of the extended Airy kernel (1.2)**, the last items of Layers 2 and 1.
