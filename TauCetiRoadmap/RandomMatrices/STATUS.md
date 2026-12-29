<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reassociation of products and repeated extensions, not found stated in Tau Ceti","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Jacobi Gram-ratio law, Dumitriu-Edelman tridiagonal and bidiagonal beta models, HCIZ rank-one formula","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"finitely many distinct supercritical spikes through spectral projectors","state":"partial"},{"id":"Layer 8","remaining":"GOE bulk and soft-edge limits, F1 and its Painleve II relation; finite-size GOE Pfaffians exist for even sizes","state":"partial"},{"id":"Layer 9","remaining":"empirical-measure principle under the README's weaker growth condition on V","state":"partial"},{"id":"Layer 10","state":"done"}],"readme_sha":"df29b9ea1f54212fda7d1aa818a16d6ec889af43d590c4bf74f175d1596d3f59","roadmap":"RandomMatrices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline laws are proved: Wigner's semicircle law, the Marchenko–Pastur law, the [circular law](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/IID.html#ProbabilityTheory.iIndepFun.circular_law_ae) and the GUE Tracy–Widom limit with its Painlevé II formula. Layers 1–4, 6 and 10 are done, and Layer 7 lacks only several spikes. Layers 5 and 8 each have a short named list left, and Layers 0 and 9 each lack a single point.

### Named results

- **The Tracy–Widom limit for the GUE**: `N^(2/3)(λ_max − 2)` converges in distribution to the law with distribution function `F₂ = det(I − K_Ai)` ([`tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalue/TracyWidom.html#TauCeti.Probability.tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure)). Also, `F₂(s) = exp(−∫ₛ^∞ (x − s) q(x)² dx)` for the Hastings–McLeod solution `q` ([`tracyWidomTwo_eq_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/TracyWidom.html#TauCeti.tracyWidomTwo_eq_exp)).
- **The Ledoit–Péché theorem**: for `T^{1/2}XX*T^{1/2}/n` with i.i.d. entries of finite variance and deterministic bounded `T`, the eigenvector-weighted distribution function `p⁻¹ ∑_{λᵢ ≤ x} uᵢ*Tuᵢ` converges almost surely at every `x ≠ 0` to the integral of `x/|1 − y − yx m(x + i0)|²` ([`ae_tendsto_inv_mul_sum_eigenvectorBasis_sqrt_mul_sampleCovariance_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/PopulationCovariance/Shrinkage.html#TauCeti.Probability.ae_tendsto_inv_mul_sum_eigenvectorBasis_sqrt_mul_sampleCovariance_mul_sqrt)).
- **Asymptotic freeness of Wigner and deterministic matrices**: independent Wigner matrices are almost surely asymptotically free from a family of deterministic matrices, with spectral limits for self-adjoint polynomials in both (AGZ Theorem 5.4.5; [`ae_tendstoInMoments_sumElim_wignerMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/JointFreeness/AsymptoticFreeness.html#TauCeti.ae_tendstoInMoments_sumElim_wignerMatrix)).
- **The Harish-Chandra–Itzykson–Zuber formula**: for Hermitian `A`, `B` with simple spectra and `t ≠ 0`, `∫ exp(t tr(AUBU*)) dU = (∏_{k<n} k!) det[exp(t aᵢbⱼ)] / (t^{n(n−1)/2} Δ(a)Δ(b))`, extended continuously to repeated eigenvalues and `t = 0` ([`IsHermitian.integral_exp_mul_trace_eq_div`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/CircularUnitary/OrbitalIntegral/HarishChandraItzyksonZuber.html#Matrix.IsHermitian.integral_exp_mul_trace_eq_div)).
- **The Mehta–Selberg integral**: for every `β ≥ 0` the partition function of the Hermite beta ensemble is the explicit Gamma-product constant, which fixes the GOE and GUE eigenvalue densities ([`hermiteBetaPartition_eq_hermiteBetaSelbergConst`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/BetaEnsemble/Hermite/Normalization.html#TauCeti.Probability.hermiteBetaPartition_eq_hermiteBetaSelbergConst)).

### Notable definitions and infrastructure

- **The GOE kernel** ([`goeKernel`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/BetaEnsemble/Hermite/Pfaffian.html#TauCeti.Probability.goeKernel)) is a `2 × 2` matrix kernel built from skew-orthogonal Hermite functions. Its Pfaffians are the GOE correlation functions, and its [Fredholm Pfaffians](https://taucetiproject.org/docs/TauCeti/Probability/Pfaffian/Ensemble.html#TauCeti.fredholmPfaffian) give the GOE gap probabilities at even size. This is the finite-`n` input the GOE scaling limits need.
- **The Hastings–McLeod function** ([`hastingsMcLeod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/HastingsMcLeod/Basic.html#TauCeti.hastingsMcLeod)) is defined operator-theoretically and shown to be the unique Painlevé II solution asymptotic to `Ai`. It is ready to serve in the relation for `F₁`.
- **The Weingarten function** ([`weingarten`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/CircularUnitary/Weingarten/Basic.html#TauCeti.weingarten)) is the inverse of the cycle-count element in the symmetric group algebra. It gives exact Haar-unitary entry moments with large-`n` decay bounds.

### Roadmap coverage

Layers 1, 2, 3, 4, 6 and 10 are done. The rest stand as follows:

- **Layer 0** has the product extensions and the §0.1 checks. No Tau Ceti statement of reassociation or of repeated extension was found.
- **Layer 5** has Weyl integration, the CUE law, the complex Ginibre density, the GOE/GUE densities with the general-`β` Mehta–Selberg constant, the normalized Hermite and Laguerre beta ensembles for all `β > 0`, the Wishart densities and HCIZ. Still missing are the Jacobi law as a Gram-ratio pushforward (only the Jacobi unitary kernel ensemble exists), the tridiagonal and bidiagonal beta models, and HCIZ's separate rank-one formula.
- **Layer 7** is done except for finitely many spikes: the spike theorems hold for one spike only.
- **Layer 8** is done for §§8.1–8.4 and §8.6. In §8.5 the Hastings–McLeod solution, the `F₂` formula and the finite-size GOE Pfaffian structure (even sizes) are proved. The GOE bulk and edge limits, `F₁` and its Painlevé relation are not.
- **Layer 9** is done except that §§9.1–9.4 assume a confinement condition stronger than the README's growth condition.

## The frontier

- **GOE limits and `F₁` (§8.5).** The GOE kernel and its Fredholm Pfaffians exist at size `2m`. What remains is to send the GOE kernel to its bulk and soft-edge limits, define `F₁` and prove `F₁² = F₂ exp(−∫ₛ^∞ q)`. Odd sizes are not covered either.
- **Several spikes (§7.3).** The GOE/GUE and Wishart spike theorems handle one spike. Finitely many distinct supercritical spikes through spectral projectors remain.
- **Beta matrix models (§5.3).** With the Hermite and Laguerre beta densities normalized for every `β`, the Dumitriu–Edelman tridiagonal and bidiagonal models and their Dirichlet spectral weights are the next step. The Jacobi Gram-ratio law is also open.
- **HCIZ rank-one formula (§5.4).** The general formula and its continuous extension are proved, but the separate nonsingular rank-one formula is not.
- **Confinement in Layer 9 and reassociation in Layer 0.** The first needs the empirical-measure principle under the README's weaker growth condition on `V`. The second needs reassociation and repeated extension of product extensions.
