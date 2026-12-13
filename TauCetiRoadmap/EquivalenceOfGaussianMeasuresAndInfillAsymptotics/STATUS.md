<!--tauceti-status:v1 {"roadmap":"EquivalenceOfGaussianMeasuresAndInfillAsymptotics","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cleveland's bound (1.1) and ordered misspecification (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"Gaussian field laws, Hellinger affinity, path-space Feldman–Hájek, Hilbert–Schmidt criterion, admissible mean shifts","state":"untouched"},{"id":"Layer 3","remaining":"quadratic variation mean, rates and Lévy–Baxter convergence (3.2); orthogonality from different slopes (3.3)","state":"partial"},{"id":"Layer 4","remaining":"equivalence from spectral densities (4.1) and exponential covariances on an interval (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"Stein's theorem, universal kriging, merging of conditional laws","state":"untouched"},{"id":"Layer 6","remaining":"best predictor from a lattice and Stein's lattice theorem","state":"untouched"},{"id":"Layer 7","remaining":"Zhang's theorem, non-consistency, merging of predictions, consistency of the microergodic parameter","state":"untouched"}],"readme_sha":"a9ea195d55ffd4873ee06878d21e0de184738801a9ac0b07ede21548bcbb3c4e","roadmap":"EquivalenceOfGaussianMeasuresAndInfillAsymptotics","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: EquivalenceOfGaussianMeasuresAndInfillAsymptotics

This file documents the status of the EquivalenceOfGaussianMeasuresAndInfillAsymptotics roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one piece of the roadmap has landed: the abstract part of Layer 3, microergodicity and why absolute continuity rules out consistent estimation (3.1). Nothing about Gaussian measures exists yet. The quadratic variation, the Feldman–Hájek layer, the spectral criteria, Stein's optimality theorems, the lattice theory and Zhang's Matérn theorem have all not begun.

### Named results

- **No consistency under absolute continuity** — if the law at one parameter is nonzero and absolutely continuous with respect to the law at another, and a function of the parameter differs between them, then no estimator converges in measure to that function under both laws. It holds along any countably generated filter ([`not_consistent_of_absolutelyContinuous`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/Microergodic.html#TauCeti.not_consistent_of_absolutelyContinuous)).
- **Consistency implies microergodicity** — if one family of estimators converges in measure to `h θ` under every law `P θ`, then `h` is microergodic. This is the converse use of the same idea, and the roadmap did not ask for it ([`isMicroergodic_of_tendstoInMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/Microergodic.html#TauCeti.isMicroergodic_of_tendstoInMeasure)).
- **Separation by convergence in measure** — a family converging in measure to `g` under `μ` and to `h` under `ν`, where `g` and `h` differ `μ`-almost everywhere, forces `μ ⟂ₘ ν`. This is the general lemma behind both results above, and it is the step Layer 3.3 will use to separate covariance slopes ([`TendstoInMeasure.mutuallySingular`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure.html#MeasureTheory.TendstoInMeasure.mutuallySingular)).

### Notable definitions and infrastructure

- **Microergodic functions of a parameter** — `h` is microergodic for a family `P θ` when different values of `h` give mutually singular laws ([`IsMicroergodic`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/Microergodic.html#TauCeti.IsMicroergodic)). Layer 7 will state through it that `σ²/θ^{2ν}` is microergodic for the Matérn family and that neither `σ²` nor `θ` is.

### Roadmap coverage

Layer 3 is partial. Subsection 3.1 is done, in a form slightly more general than the README's: it works along filters and for nonzero rather than probability laws. Still missing in Layer 3 are the quadratic variation with its mean, rates and Lévy–Baxter convergence (3.2), and orthogonality from different slopes (3.3). Layers 1, 2, 4, 5, 6 and 7 are untouched. Nothing from Cleveland's bound, Gaussian field laws, the path-space Feldman–Hájek dichotomy, the spectral criteria, Stein's theorems or Zhang's theorem has landed. This is the roadmap's first report, so these verdicts rest on this window and on the absence of any other module in the suggested home `TauCeti/Statistics/Spatial/Infill/` or under `TauCeti/Probability/Gaussian/Equivalence/`.

## The frontier

- **Quadratic variation (3.2)** — define `halfQuadraticVariation`, compute its mean for a stationary process, and prove the `O(1/n)` and `2D²/n + O(1/n²)` rates and the `L²` convergence to `D`. It needs stationarity from SecondOrderRandomFields and Tau Ceti's fourth moments of Gaussian vectors.
- **Slopes separate (3.3)** — Gaussian laws on `[0, 1]` with different `D` are orthogonal. Once 3.2 and the Gaussian field laws of 2.1 exist, this should follow from the landed separation lemma via an almost surely convergent subsequence.
- **Gaussian field laws (2.1)** — `IsGaussianFieldLaw` and `gaussianFieldLaw` on `D → ℝ`, with their Dirac-mass default. Every later Gaussian statement depends on this, including 3.3.
- **Cleveland's bound and ordered misspecification (Layer 1)** — this is finite-dimensional linear algebra that depends on no other layer. It needs best affine prediction from SpatialLinearPredictionAndLikelihood and the Kantorovich inequality.
- **The Feldman–Hájek dichotomy on path space (2.4–2.6)** — the central measure-theoretic layer, which Layers 4, 5 and 7 consume. It depends on the Hilbert-space dichotomy owned by BayesianInverseProblemsAndGaussianPriors.
