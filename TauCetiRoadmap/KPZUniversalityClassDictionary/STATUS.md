<!--tauceti-status:v1 {"roadmap":"KPZUniversalityClassDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the −(4π(t−s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s","state":"partial"},{"id":"Layer 2","remaining":"the avoiding law for weakly ordered data","state":"partial"},{"id":"Layer 3","remaining":"the space E with uniform convergence on bounded subsets of ℝ⁴↑","state":"partial"},{"id":"Layer 4","remaining":"the network graph G(p; q) and membership of ℒ in E","state":"partial"},{"id":"Layer 5","remaining":"the Walsh series form and the measure form of the Skorokhod integral","state":"partial"},{"id":"Layer 6","remaining":"uniform convergence of the Robin heat flow to H¹ data as r → 0","state":"partial"},{"id":"Layer 7","remaining":"the Robin-kernel β = 0 checks on [0, L] and the first-order-in-β check of 7.2","state":"partial"},{"id":"Layer 8","remaining":"the open KPZ equation and its stationarity notion (8.1) and the KPZ one-point laws (8.2)","state":"partial"},{"id":"Layer 9","remaining":"the polymer predicate, its uniqueness and the β = 0 Brownian bridge checks","state":"partial"}],"readme_sha":"30c6d5c4c92405475616c9b5b751be08f5c7e58aea2033db1acd92b687d43624","roadmap":"KPZUniversalityClassDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: KPZUniversalityClassDictionary

This file documents the status of the KPZUniversalityClassDictionary roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun and none is complete. Layers 1 to 6 each lack one or two named items. On the line, mild solutions with their four-parameter field and Hopf–Cole solutions of the KPZ equation are in place, as are Wick-ordered solutions. The KPZ one-point laws, the open KPZ equation's stationarity notion and the polymer predicate have not begun.

### Named results

- **The Airy one-point law**: the top curve of a stationary Airy line ensemble has the GUE Tracy–Widom law at every time, P(A₁(t) ≤ s) = F₂(s), ([`IsStationaryAiryLineEnsemble.measure_le`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble.measure_le)).
- **The one-point law of the directed landscape**: ℒ(x, s; y, t) has the law of (t − s)^(1/3)T − (y − x)²/(t − s) with T of law F₂ ([`IsDirectedLandscape.hasLaw`](https://taucetiproject.org/docs/TauCeti/Probability/DirectedLandscape/Basic.html#TauCeti.IsDirectedLandscape.hasLaw)).
- **Existence and isometry of the Walsh integral**: a field has a Walsh integral against space-time white noise exactly when it is predictable with almost surely finite energy, and its second moment is the mean energy ([`exists_isWalshIntegral_iff`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/Walsh/Existence.html#TauCeti.exists_isWalshIntegral_iff)).
- **The Robin heat kernel theorem**: for L > 0 and real μ, ν, the eigenfunction series converges uniformly for t ≥ t₁ > 0 to a continuous kernel independent of the basis ([`IsRobinEigenbasis.robinHeatKernel_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Robin/HeatKernel.html#TauCeti.IsRobinEigenbasis.robinHeatKernel_eq)).
- **The Hopf–Cole transform**: for κ, λ ≠ 0, h ↦ exp(λh/κ) is a bijection from Hopf–Cole solutions of the KPZ equation on the line to positive mild solutions of the stochastic heat equation with coupling λσ/κ ([`bijOn_exp_isLineHopfColeSolution`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/HopfCole/Line.html#TauCeti.bijOn_exp_isLineHopfColeSolution)).

### Notable definitions and infrastructure

- **Space-time white noise** ([`IsSpaceTimeWhiteNoise`](https://taucetiproject.org/docs/TauCeti/Probability/WhiteNoise/SpaceTime.html#TauCeti.IsSpaceTimeWhiteNoise)): an isonormal process on L²(dt ⊗ ν) whose future is independent of a filtration. The L¹ Skorokhod integral built on it extends the Walsh integral and [agrees with the Malliavin divergence](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Skorokhod/Divergence.html#TauCeti.IsIsonormal.isSkorokhodIntegral_iff_isDivergence).
- **The four-parameter field** ([`IsFourParameterField`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/FourParameterField/Basic.html#TauCeti.IsFourParameterField)): a jointly measurable field whose sections are mild solutions from point masses. Its values are independent over disjoint time intervals, and its means satisfy Chapman–Kolmogorov in the [weighted second-moment class](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/MildSolution/SecondMoment.html#TauCeti.HasHeatKernelSecondMoment).
- **Wick-ordered mild solutions** ([`IsWickMildSolution`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/WickOrdered/Basic.html#TauCeti.IsWickMildSolution)): a general form, specialised to the [planar equation](https://taucetiproject.org/docs/TauCeti/Probability/StochasticHeatEquation/WickOrdered/HeatEquation.html#TauCeti.IsPlanarWickMildSolution) and the one-dimensional space-time equation.

### Roadmap coverage

- **Layers 1, 2, 3 and 6** each lack one item. Layer 1 lacks the −(4π(t − s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s, and Layer 2 the weakly ordered avoiding law. Layer 3 lacks the space E of continuous metrics with uniform convergence on bounded sets, and Layer 6 uniform convergence of the Robin heat flow to H¹ data as r → 0.
- **Layer 4** now has concatenation of geodesics and the length −∫π′² of every C¹ Dirichlet path. It lacks the network graph G(p; q) and membership of ℒ in E.
- **Layer 5** lacks the series form of the Walsh integral and the measure form of the Skorokhod integral. The function form and agreement with the divergence are done.
- **Layer 7** has 7.1 on the line, including the weighted class and the four-parameter field, and has 7.2's definitions, linearity, mean and β = 0 Checks. It lacks the Robin-kernel Checks on [0, L], and no first-order-in-β Check for 7.2 was found.
- **Layer 8** has 8.3 and, on the line, most of 8.1: the transform, its symmetries, random datum factors and the zero-noise Checks. It lacks the open KPZ equation with its stationarity notion and the Checks that depend on them, and all of 8.2.
- **Layer 9** has the point-to-line normalisation and the consistency step for the densities. The polymer predicate, uniqueness and the β = 0 Brownian bridge Checks are missing.

## The frontier

- **The KPZ one-point laws (8.2).** Define F_KPZ(t, ·) and the crossover law F_T from a narrow-wedge solution and relate them. Hopf–Cole solutions and the mean of a solution from δ are available.
- **The polymer predicate (9.1).** Define the point-to-point polymer against the four-parameter field and prove uniqueness and the β = 0 Checks; density consistency is in place.
- **The open KPZ equation and stationarity (8.1).** State the open equation with BCY's Robin data and the stationarity notion, then prove the recentring bullet and its Checks. These need the Robin-kernel Checks of 7.1.
- **The Walsh series form and the Skorokhod measure form (5.2, 5.3).** Still needed: the series of Itô integrals over a basis of L²(D), and random signed measures read through their coordinates.
- **The space E (3.1).** It would also settle membership of ℒ in E in 4.2. The geodesic network graph G(p; q) is the other open item in Layer 4.
