<!--tauceti-status:v1 {"roadmap":"EquivalenceOfGaussianMeasuresAndInfillAsymptotics","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the matrix Kantorovich inequality of 1.1; all three named headlines are proved","state":"partial"},{"id":"Layer 2","remaining":"path-space Feldman–Hájek dichotomy and mean/covariance separation (2.4), Hilbert–Schmidt criterion (2.5)","state":"partial"},{"id":"Layer 3","remaining":"Lévy–Baxter L² convergence of the quadratic variation (3.2); orthogonality from different slopes (3.3)","state":"partial"},{"id":"Layer 4","remaining":"equivalence from spectral densities (4.1) and exponential covariances on an interval (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"Stein's asymptotic efficiency, universal kriging, merging of conditional laws","state":"untouched"},{"id":"Layer 6","remaining":"best predictor from a lattice and Stein's lattice theorem","state":"untouched"},{"id":"Layer 7","remaining":"Zhang's theorem, non-consistency, merging of predictions, consistency of the microergodic parameter","state":"untouched"}],"readme_sha":"a9ea195d55ffd4873ee06878d21e0de184738801a9ac0b07ede21548bcbb3c4e","roadmap":"EquivalenceOfGaussianMeasuresAndInfillAsymptotics","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: EquivalenceOfGaussianMeasuresAndInfillAsymptotics

This file documents the status of the EquivalenceOfGaussianMeasuresAndInfillAsymptotics roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has all three of its named theorems. Layer 2 has Gaussian field laws, the Hellinger affinity of normal laws and admissible mean shifts, but not the Feldman–Hájek dichotomy on path space or the Hilbert–Schmidt criterion. Layer 3 has microergodicity and the mean and rates of the quadratic variation, but not Lévy–Baxter convergence or orthogonality from different slopes. The spectral criteria, Stein's theorems, the lattice theory and Zhang's Matérn theorem have not begun.

### Named results

- **Cleveland's bound** — if the presumed second moments of centred, square-integrable observations are within factors `0 < a ≤ b` of the true ones, the misspecified predictor loses at most a factor `1 + (b − a)²/(4ab)` ([`misspecified_prediction_bounds`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Misspecified.html#TauCeti.misspecified_prediction_bounds)).
- **Admissible mean shifts** — for a reproducing kernel Hilbert space `H` with kernel `K`, `G_D(m, K)` and `G_D(0, K)` are equivalent exactly when `m ∈ H` ([`gaussianFieldLaw_equiv_zero_iff_exists_rkhs`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/MeanShift.html#TauCeti.gaussianFieldLaw_equiv_zero_iff_exists_rkhs)). It is proved through the Cameron–Martin formula, not through the Hilbert–Schmidt criterion that the README routes it through.
- **Rates of the quadratic variation** — for a stationary Gaussian process with `K(t) = C − D|t| + o(|t|)` and a bounded second derivative on `(0, 1]`, `E U_n = D + O(1/n)` and `Var U_n = 2D²/n + O(1/n²)` ([`halfQuadraticVariation_rates`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/QuadraticVariation.html#TauCeti.halfQuadraticVariation_rates)).
- **Hellinger affinity of normal laws** — the affinity of `N(a, v)` and `N(b, w)` is `√(2√(vw)/(v + w)) · exp(−(a − b)²/(4(v + w)))`. It is proved whenever the variances are not both zero, which is more general than the README asks ([`hellingerAffinity_gaussianReal_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Gaussian.html#TauCeti.hellingerAffinity_gaussianReal_gaussianReal)).
- **No consistency under absolute continuity** — if one law is nonzero and absolutely continuous with respect to another, no estimator converges in measure, along any countably generated filter, to a function of the parameter that differs between them ([`not_consistent_of_absolutelyContinuous`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/Microergodic.html#TauCeti.not_consistent_of_absolutelyContinuous)).

### Notable definitions and infrastructure

- **Gaussian field laws** — the chosen law [`gaussianFieldLaw`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Law.html#TauCeti.gaussianFieldLaw) on `D → ℝ` falls back to a Dirac mass, and by [existence and uniqueness](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Law.html#TauCeti.isGaussianFieldLaw_iff_eq_gaussianFieldLaw) it is the only field law with mean `m` and positive semidefinite covariance `K`. Every later statement in Layers 2–7 uses it.
- **The Cameron–Martin theorem for field laws** — a shift of the mean by `h ∈ H` gives the original law with an exponential density ([`exists_eq_withDensity_exp`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/MeanShift.html#TauCeti.IsGaussianFieldLaw.exists_eq_withDensity_exp)). It is built on exponential tilting and on the fact that the closed linear span of a Gaussian family is Gaussian, and it settles the equal-covariance case of path-space equivalence without the Hilbert-space Feldman–Hájek theorem.
- **Microergodic functions** — [`IsMicroergodic`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Infill/Microergodic.html#TauCeti.IsMicroergodic) is the notion through which Layer 7 will state that `σ²/θ^{2ν}` is microergodic for the Matérn family.

### Roadmap coverage

**Layer 1** is done apart from one target. The matrix Kantorovich inequality of 1.1 is not in the tree, only its scalar and finite weighted forms.

**Layer 2** is partial:

- Done: 2.1, the Hellinger headline of 2.3 and 2.6.
- Not targets: 2.2 and the Kakutani part of 2.3.
- Missing: the dichotomy and the mean/covariance separation of 2.4, and the Hilbert–Schmidt criterion of 2.5. The tree holds no Feldman–Hájek theorem.

**Layer 3** is partial:

- Done: 3.1, and the mean and rates of 3.2.
- Missing: Lévy–Baxter convergence in 3.2 and the whole of 3.3.

**Layers 4–7** are untouched. The tree holds none of their headline names. The Matérn correlation function exists elsewhere in Tau Ceti, but no Matérn law does.

## The frontier

- **Slopes separate (3.3)** — the rates already give `U_n → D` in `L²` when the second derivative is bounded, so Stein's original case of 3.3 needs only the subsequence argument behind 3.1. The general statement waits on Lévy–Baxter convergence.
- **Lévy–Baxter convergence (3.2)** — `U_n → D` in `L²` with no second-derivative condition. For `D > 0` this needs Stein's spectral argument or his time-domain exercise. `D = 0` is elementary from the variance formula already proved.
- **Stein's lattice theorem (Layer 6)** — the README makes this layer depend only on Cleveland's bound and spectral densities from SecondOrderRandomFields, so the best lattice predictor (6.1) and its misspecified asymptotics (6.2) are open to start.
- **The Feldman–Hájek dichotomy on path space (2.4–2.5)** — Layers 4, 5 and 7 depend on it. It consumes the Hilbert-space dichotomy owned by BayesianInverseProblemsAndGaussianPriors, and no Feldman–Hájek theorem appears in the tree yet, so that is the blocker.
- **The matrix Kantorovich inequality (1.1)** — proving it would close Layer 1. It follows from the finite weighted form already present and the spectral theorem.
