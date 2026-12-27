<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reassociation of products and repeated extensions, not found stated in Tau Ceti (possibly supplied by Mathlib)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Jacobi Gram-ratio law, Mehta-Selberg normalisation beyond beta = 2, tridiagonal and bidiagonal beta models, HCIZ","state":"partial"},{"id":"Layer 6","remaining":"asymptotic freeness of Wigner matrices jointly with deterministic matrices","state":"partial"},{"id":"Layer 7","remaining":"almost-sure deformed Wigner limit, almost-sure population-covariance law, several spikes, nonlinear shrinkage","state":"partial"},{"id":"Layer 8","remaining":"GOE Pfaffians, F1 and the Painleve II relation (section 8.5)","state":"partial"},{"id":"Layer 9","remaining":"empirical-measure principle under the README's weaker growth condition on V","state":"partial"},{"id":"Layer 10","state":"done"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline laws are proved: Wigner's semicircle law, the Marchenko–Pastur law, the [circular law](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/IID.html#ProbabilityTheory.iIndepFun.circular_law_ae) and now the GUE Tracy–Widom limit. Layers 1–4 and 10 are done, and Layer 8 is done except for the GOE Pfaffian theory. Layers 5, 6 and 7 are partial, each with a few named targets left. Layers 0 and 9 are each partial over one point.

### Named results

- **The Tracy–Widom limit for the GUE**: `N^(2/3)(λ_max − 2)` converges in distribution to the probability law with distribution function `F₂ = det(I − K_Ai)`, and the joint count laws at the soft edge converge to those of the Airy kernel ([`tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalue/TracyWidom.html#TauCeti.Probability.tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure)).
- **The CLT for linear statistics of the GOE and GUE**: for a real polynomial `f`, `tr f(Hₙ) − E tr f(Hₙ)` is asymptotically centred Gaussian with variance `(2β)⁻¹ ∑ k aₖ²` in the Chebyshev coefficients of `f`, jointly for finitely many polynomials ([`gaussianEnsemble_linear_statistic_clt`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LinearStatistic/CentralLimit.html#TauCeti.Probability.gaussianEnsemble_linear_statistic_clt)).
- **Weyl's integration formula on `U(n)`**: Haar integrals of class functions reduce to eigenangle integrals against `((2π)ⁿ n!)⁻¹ ∏|e^{iθⱼ} − e^{iθᵢ}|²`, so the CUE eigenangles form a determinantal point process ([`integral_haarProb_unitaryGroup_of_conjInvariant`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/CircularUnitary/Weyl.html#TauCeti.integral_haarProb_unitaryGroup_of_conjInvariant)).
- **The complex Ginibre eigenvalue density**: if the eigenvalues are listed in uniformly random order, they have density `(πⁿ ∏ k!)⁻¹ e^{−∑|zᵢ|²} ∏|zᵢ − zⱼ|²`. Kostlan's spectral-radius law and the mean circular law follow ([`ginibreComplex_eigenvalue_density`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/Ginibre/Eigenvalues.html#TauCeti.Probability.ginibreComplex_eigenvalue_density)).
- **Asymptotic freeness of Haar conjugates**: almost surely, a deterministic matrix and a Haar-conjugated one, or several independent Haar conjugates, become free. Free additive and multiplicative convolution then appear as spectral limits ([`ae_tendstoInMoments_haar_conj`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/HaarConjugation/AsymptoticFreeness.html#TauCeti.ae_tendstoInMoments_haar_conj)).

### Notable definitions and infrastructure

- **Joint count laws** ([`IsJointCountLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/JointCountLaw.html#TauCeti.IsJointCountLaw)) are Soshnikov's laws on `ℕᵐ`, determined by Fredholm determinants. They carry every local limit: sine kernel in the bulk, Airy kernel at the edge.
- **The eigenvalue point measure** ([`eigenvaluePointMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/PointMeasure.html#Matrix.eigenvaluePointMeasure)) of a general complex matrix counts characteristic roots with multiplicity and depends measurably on the matrix. It turns the Ginibre and CUE eigenvalue laws into point-process statements.
- **Schur integration** ([`exists_lintegral_eq_mul_setLIntegral_schurMatrixEquiv`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Matrix/Schur/Integration.html#TauCeti.exists_lintegral_eq_mul_setLIntegral_schurMatrixEquiv)) writes unitarily invariant integrals over complex matrices in triangular coordinates with the weight `∏|aᵢᵢ − aⱼⱼ|²`. It underlies the Ginibre density.

### Roadmap coverage

Layers 1, 2, 3, 4 and 10 are done. The rest stand as follows:

- **Layer 0** has the product extensions and the §0.1 checks. No Tau Ceti statement of reassociation or of repeated extension was found; these may come from Mathlib.
- **Layer 5** now has Weyl integration, the CUE law and the Ginibre density via Schur, in addition to the spectral change of variables, the Laguerre ensemble and the Gaussian Gram law. Still missing: the Jacobi law as a Gram-ratio pushforward (only the Jacobi unitary kernel ensemble exists), the Mehta–Selberg normalisation beyond `β = 2`, the tridiagonal and bidiagonal beta models, and HCIZ.
- **Layer 6** is done except for asymptotic freeness of Wigner matrices jointly with deterministic matrices. The Wigner theorem is stated without them.
- **Layer 7** has the oracle identity, the Pastur and Silverstein equations, the GOE/GUE spike theorem and now the single-spike Wishart theorem. Still missing: the almost-sure deformed Wigner limit, the almost-sure population-covariance law, several spikes, and the nonlinear-shrinkage limit.
- **Layer 8** is done for §§8.1–8.4 and §8.6. §8.5 (GOE Pfaffians, `F₁`, Painlevé II) is untouched.
- **Layer 9** is done except that §§9.1–9.4 assume a confinement condition stronger than the README's growth condition.

## The frontier

- **Deformed Wigner matrices (§7.1).** Pastur's equation now [characterises `ν ⊞ SC_t`](https://taucetiproject.org/docs/TauCeti/Probability/FreeProbability/Law/Pastur.html#TauCeti.Probability.eq_freeConv_semicircleReal_of_isPasturSolution). What remains is the almost-sure limit `L_{Dₙ+√t Hₙ} → ν ⊞ SC_t`. The README routes it through Wigner freeness with deterministic matrices (§6.5). For GUE, unitary invariance combined with the Haar-conjugate [free convolution limit](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/HaarConjugation/FreeConvolution.html#TauCeti.ae_tendsto_spectralMeasure_add_haar_conj) may be a shorter path.
- **Population covariance and shrinkage (§§7.2, 7.4).** `MP_y ⊠ ν` solves Silverstein's equation and free multiplicative convolution is a Haar spectral limit. What remains is the almost-sure limit of `T^(1/2)XX*T^(1/2)/n` for i.i.d. `X`, then the Ledoit–Péché weighted distribution function.
- **Several spikes (§7.3).** The Wishart upper-spike theorem holds for one spike. Finitely many distinct supercritical spikes through spectral projectors remain.
- **GOE Pfaffians and Painlevé II (§8.5).** No Pfaffian point-process theory, `F₁` or Hastings–McLeod relation was found among the random-matrix modules.
- **Exact integration (§§5.3–5.4).** HCIZ, the Dumitriu–Edelman tridiagonal models, the Jacobi Gram-ratio law and the general-`β` Mehta–Selberg constant remain.
