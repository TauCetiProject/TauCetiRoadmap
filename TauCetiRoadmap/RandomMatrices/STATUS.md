<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the full product-extension package of 0.1: countable families of new coordinates, reordering, reassociation","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Laguerre/Jacobi as Gram-matrix laws, tridiagonal beta models, Weyl integration on U(n), the Ginibre eigenvalue law via Schur, HCIZ","state":"partial"},{"id":"Layer 6","remaining":"R- and S-transforms of measures, asymptotic freeness of Wigner and Haar-conjugated families","state":"partial"},{"id":"Layer 7","remaining":"deformed Wigner limits, the population-covariance limiting law, random spike limits, the nonlinear-shrinkage limit","state":"partial"},{"id":"Layer 8","remaining":"Fredholm theory for continuous kernels, sine and Airy limits, Tracy-Widom, GOE Pfaffians, the linear-statistics CLT","state":"partial"},{"id":"Layer 9","remaining":"the largest-eigenvalue LDP: right-tail asymptotics at speed N and assembly; general V under the README's weaker growth condition","state":"partial"},{"id":"Layer 10","remaining":"uniform integrability of log for Xn/sqrt(n) - zI and the i.i.d. circular law","state":"partial"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headlines are proved: the semicircle and Marchenko–Pastur laws, with their edge limits. Layers 1 to 4 are done. The large deviation layer has its empirical-measure principle and lacks only the largest-eigenvalue principle. The circular law is proved only for complex Ginibre matrices. The Tracy–Widom and sine-kernel limits have not begun.

### Named results

- **Wigner's semicircle law**: for i.i.d. complex upper entries of finite second moment, the spectral measures converge almost surely to the semicircle law ([`wigner_semicircle_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/SemicircleLaw.html#TauCeti.Probability.wigner_semicircle_ae)).
- **The Marchenko–Pastur law**: for `p(n)/n → y > 0`, the spectral measures of `XₙXₙ*/n` converge almost surely to `MP_y` ([`marchenkoPastur_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/MarchenkoPastur.html#TauCeti.Probability.marchenkoPastur_ae)).
- **Large deviations of the GOE and GUE spectral measures**: at speed `N²`, the rate is `(β/2)(E_V(μ) - 3/4)`, which is Anderson–Guionnet–Zeitouni Theorem 2.6.1. It is the Gaussian case of a principle for beta gases with any continuous, sufficiently confining potential ([`hasLDP_map_spectralMeasure_gaussianEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargeDeviation.html#TauCeti.Probability.hasLDP_map_spectralMeasure_gaussianEnsemble)).
- **The Gaussian logarithmic Sobolev inequality in every finite dimension**: the standard Gaussian has constant `1`, obtained by tensorizing Gross's one-dimensional inequality. This gives dimension-free Gaussian concentration of Lipschitz functions ([`logSobolevInequality_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolev/Multivariate.html#TauCeti.Probability.logSobolevInequality_stdGaussian)).
- **Tao–Vu's least-singular-value bound**: take a non-degenerate entry law of finite second moment. The least singular value of `Xₙ/√n` plus a deterministic shift is polynomially small only with polynomially small probability ([`exists_forall_measure_minimalStretch_toEuclideanLin_add_inv_sqrt_smul_lt_le_of_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/LeastSingularValue/FiniteSecondMoment.html#TauCeti.Probability.exists_forall_measure_minimalStretch_toEuclideanLin_add_inv_sqrt_smul_lt_le_of_memLp)).

### Notable definitions and infrastructure

- **Determinantal point processes** ([`IsDeterminantal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal)) are characterised by their factorial count moments. The GUE, Laguerre, Jacobi, CUE and complex Ginibre ensembles are instances. They come with linear-statistic means and variances in kernel form, the [GUE eigenvalue density](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Eigenvalues.html#TauCeti.Probability.map_orderedEigenvalues_gueMeasure_eq_withDensity) and Kostlan's theorem for Ginibre discs. This is the finite-`n` input for every scaling limit.
- **The weighted logarithmic energy** ([`logarithmicEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaGas/LogarithmicEnergy.html#TauCeti.Probability.logarithmicEnergy)) is a good rate function with a unique minimiser. It is now the rate of a proved principle. Almost-sure convergence of the gas to its equilibrium measure follows.
- **Girko's hermitization** ([`logarithmicPotential_eigenvalueMeasure_eq_integral_log_singularValueMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Hermitization.html#Matrix.logarithmicPotential_eigenvalueMeasure_eq_integral_log_singularValueMeasure)), together with the replacement principle, reduces the circular law to singular values.

### Roadmap coverage

Layers 1, 2, 3 and 4 are done. Layer 2 was completed by log-Sobolev tensorization and rectangular matrix Bernstein. Layer 4 now also has the GOE/GUE edge limits. Every other layer is partial:

- **Layer 0** lacks the full product-extension package of §0.1: countable families of new coordinates, reordering and reassociation.
- **Layer 5** has §§5.1–5.2, and has the Laguerre, Jacobi, CUE and Ginibre densities only as determinantal ensembles. It lacks the Gram-matrix constructions, the tridiagonal beta models, Weyl integration on `U(n)`, the Ginibre eigenvalue law and HCIZ.
- **Layer 6** has free additive convolution of compactly supported laws. It lacks R- and S-transforms of measures and asymptotic freeness of random matrix families.
- **Layer 7** lacks the deformed and spiked limits.
- **Layer 8** has §§8.1–8.2. It lacks continuous-kernel Fredholm theory, every point-process scaling limit, GOE Pfaffians and the linear-statistics CLT.
- **Layer 9** has §§9.1–9.4. For general `V`, the principle assumes `V(x)/2 - log(1+|x|) → ∞`, which is stronger than the README's growth condition. §9.5 has its rate and several ingredients, but not the principle.
- **Layer 10** has §§10.1–10.2 and the singular-value limits of §10.3, but not the i.i.d. circular law.

## The frontier

- **The largest-eigenvalue principle (§9.5).** The rate [`J_β`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalueRate.html#TauCeti.Probability.gaussianLargestEigenvalueRate) is defined, and its consequences are derived from an assumed principle. Exponential tightness at speed `N`, the left tails at speeds `N` and `N²`, and the one-particle right-tail bound are proved. What remains is the right-tail asymptotics at speed `N` and the assembly.
- **The circular law for i.i.d. entries (§10.3).** The least-singular-value bound, the singular-value limits and the [Ginibre case](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/Ginibre.html#TauCeti.Probability.ae_tendsto_eigenvalueMeasure_ginibreComplex) are in. What remains is uniform integrability of `log` for `Xₙ/√n - zI`, which needs intermediate-singular-value estimates, and the assembly.
- **The Ginibre eigenvalue density (§5.4).** The Schur [Jacobian](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Jacobian.html#Matrix.UnitaryGroup.det_fderiv_schurCoordinates) and the target density are proved. What remains is to push the Ginibre law through Schur coordinates.
- **Bulk and edge limits and the linear-statistics CLT (§§8.3–8.6).** The sine kernel and the pointwise infinite-Ginibre kernel limit exist. Searches found no Mercer theorem, no Fredholm determinants of continuous kernels and nothing on Tracy–Widom. These, together with Hermite asymptotics, are prerequisites for the gap laws.
- **Asymptotic freeness (Layer 6).** Searches found neither R- and S-transforms of measures nor asymptotic freeness of Wigner or Haar-conjugated families.
