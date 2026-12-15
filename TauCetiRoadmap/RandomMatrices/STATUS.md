<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the full product-extension package of 0.1: countable families of new coordinates, reordering, reassociation","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"tensorization of the log-Sobolev inequality (the Gaussian inequality on R^n) and rectangular matrix Bernstein","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Laguerre/Jacobi as Gram-matrix laws, tridiagonal beta models, Weyl integration on U(n), the Ginibre eigenvalue law via Schur, HCIZ","state":"partial"},{"id":"Layer 6","remaining":"R- and S-transforms of measures, asymptotic freeness of Wigner and Haar-conjugated families","state":"partial"},{"id":"Layer 7","remaining":"deformed Wigner limits, the population-covariance limiting law, random spike limits, the nonlinear-shrinkage limit","state":"partial"},{"id":"Layer 8","remaining":"Fredholm theory for continuous kernels, sine and Airy limits, Tracy-Widom, GOE Pfaffians, the linear-statistics CLT","state":"partial"},{"id":"Layer 9","remaining":"the empirical-measure principle for GOE/GUE spectral measures, general-V free energy, the largest-eigenvalue LDP","state":"partial"},{"id":"Layer 10","remaining":"uniform integrability of log for Xn/sqrt(n) - zI and the i.i.d. circular law","state":"partial"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headlines are proved: the semicircle and Marchenko–Pastur laws, with their edge limits. Layers 1, 3 and 4 are done. The circular law is proved only for complex Ginibre matrices. The Tracy–Widom and sine-kernel limits have not begun, but every finite determinantal ensemble the roadmap asks for is now in place, the complex Ginibre kernel included.

### Named results

- **Wigner's semicircle law**: for i.i.d. complex upper entries of finite second moment, the spectral measures converge almost surely to the semicircle law ([`wigner_semicircle_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/SemicircleLaw.html#TauCeti.Probability.wigner_semicircle_ae)).
- **The Marchenko–Pastur law**: for `p(n)/n → y > 0`, the spectral measures of `XₙXₙ*/n` converge almost surely to `MP_y` ([`marchenkoPastur_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/MarchenkoPastur.html#TauCeti.Probability.marchenkoPastur_ae)).
- **The GUE eigenvalue density**: the ordered eigenvalues have AGZ's density with the explicit Gaussian Selberg constant ([`map_orderedEigenvalues_gueMeasure_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Eigenvalues.html#TauCeti.Probability.map_orderedEigenvalues_gueMeasure_eq_withDensity)).
- **Kostlan's theorem for centred discs**: in the complex Ginibre determinantal ensemble, the number of points in a centred disc of radius `r` is a sum of independent Bernoulli variables with probabilities `P(Γ_{k+1} ≤ r²)`. This gives the hole probability in closed form ([`integral_pow_particleCount_closedBall_determinantalEnsemble_ginibreFunction`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/Ginibre/Kernel.html#TauCeti.Probability.integral_pow_particleCount_closedBall_determinantalEnsemble_ginibreFunction)).
- **Tao–Vu's least-singular-value bound**: for a non-degenerate entry law of finite second moment, the least singular value of `Xₙ/√n` plus a deterministic shift is polynomially small only with polynomially small probability ([`exists_forall_measure_minimalStretch_toEuclideanLin_add_inv_sqrt_smul_lt_le_of_memLp`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/LeastSingularValue/FiniteSecondMoment.html#TauCeti.Probability.exists_forall_measure_minimalStretch_toEuclideanLin_add_inv_sqrt_smul_lt_le_of_memLp)).

### Notable definitions and infrastructure

- **Determinantal point processes** ([`IsDeterminantal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal)) are characterised by their factorial count moments. The finite ensembles of orthonormal functions (GUE, Laguerre, Jacobi, CUE and now complex Ginibre) are instances, with the means and variances of linear statistics in kernel form. This is the finite-`n` input for every scaling limit and for the linear-statistics CLT.
- **The weighted logarithmic energy** ([`logarithmicEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaGas/LogarithmicEnergy.html#TauCeti.Probability.logarithmicEnergy)) is a good rate function. For a continuous potential growing faster than `2 log|x|` it has [exactly one minimiser](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaGas/EquilibriumUniqueness.html#TauCeti.Probability.existsUnique_isMinOn_logarithmicEnergy), the semicircle law for `x²/2`.
- **Girko's hermitization** ([`logarithmicPotential_eigenvalueMeasure_eq_integral_log_singularValueMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Hermitization.html#Matrix.logarithmicPotential_eigenvalueMeasure_eq_integral_log_singularValueMeasure)), together with the replacement principle, reduces the circular law to singular values.

### Roadmap coverage

Layers 1, 3 and 4 are done. Every other layer is partial:

- **Layer 0** lacks the full product-extension package of §0.1.
- **Layer 2** now has the Gaussian log-Sobolev inequality on `ℝ` with its sharp constant `1`, alongside Herbst's argument, Talagrand's inequality and Hermitian matrix Bernstein and Chernoff. It lacks tensorization of the log-Sobolev inequality, and with it the Gaussian inequality on `ℝⁿ`, and rectangular Bernstein.
- **Layer 5** has §§5.1–5.2, and has the Laguerre, Jacobi, CUE and Ginibre densities only as determinantal ensembles. It lacks the Gram-matrix constructions, the tridiagonal beta models, Weyl integration on `U(n)`, the Ginibre eigenvalue law and HCIZ.
- **Layer 6** has [free additive convolution](https://taucetiproject.org/docs/TauCeti/Probability/FreeProbability/Law/AdditiveConvolution.html#MeasureTheory.Measure.freeConv) of compactly supported laws. It lacks R- and S-transforms of measures and the asymptotic freeness of random matrix families.
- **Layer 7** lacks the deformed and spiked limits.
- **Layer 8** has §8.1 and all of §8.2. It lacks continuous-kernel Fredholm theory, every point-process scaling limit, GOE Pfaffians and the linear-statistics CLT.
- **Layer 9** has §§9.1, 9.2 and 9.4. §9.3 has both bounds but no principle, and §9.5 has only its rate.
- **Layer 10** has §§10.1–10.2 and the singular-value limits of §10.3, but not the i.i.d. circular law.

## The frontier

- **The circular law for i.i.d. entries (§10.3).** The least-singular-value bound, the singular-value limits for general entries and the [Ginibre case](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/Ginibre.html#TauCeti.Probability.ae_tendsto_eigenvalueMeasure_ginibreComplex) are in. What remains is uniform integrability of `log` at zero and infinity, which needs intermediate-singular-value estimates, and the assembly into the theorem.
- **The Ginibre eigenvalue density (§5.4).** The Schur parametrisation has its [Jacobian](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Jacobian.html#Matrix.UnitaryGroup.det_fderiv_schurCoordinates), and the target density and its normalisation are proved. What remains is to push the Ginibre law through Schur coordinates and identify the result with this ensemble.
- **The Gaussian log-Sobolev inequality on `ℝⁿ` (§2.2).** The one-dimensional inequality is proved. Tensorization would discharge the log-Sobolev hypothesis of the existing Wigner spectral concentration when the entries are Gaussian.
- **The empirical-measure LDP (§9.3).** The upper and lower bounds for the unnormalised gas are proved, and the free energy is known for `x²/2`. They remain to be stated as a principle for GOE and GUE spectral measures. For general `V` the free energy is still a hypothesis.
- **Bulk and edge limits and the linear-statistics CLT (§§8.3–8.6).** The sine kernel, the Hermite kernel and the pointwise infinite-Ginibre kernel limit exist. No search turned up Mercer's theorem or Fredholm determinants of continuous kernels, and both, with Hermite asymptotics, are prerequisites for the gap laws and Tracy–Widom.
