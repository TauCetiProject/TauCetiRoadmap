<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reassociation of products and repeated extensions, not found stated in Tau Ceti (possibly supplied by Mathlib)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Laguerre/Jacobi as Gram-matrix laws, tridiagonal beta models, Weyl integration on U(n), the Ginibre eigenvalue law via Schur, HCIZ","state":"partial"},{"id":"Layer 6","remaining":"analytic R- and S-transforms, weak continuity of free convolutions, almost-sure Wigner freeness, Haar-conjugated freeness with Weingarten","state":"partial"},{"id":"Layer 7","remaining":"the deformed Wigner limit, the population-covariance law, spike limits, the nonlinear-shrinkage limit","state":"partial"},{"id":"Layer 8","remaining":"sine and Airy scaling limits, Tracy-Widom F2 and F1, GOE Pfaffian limits and Painleve II, the linear-statistics CLT","state":"partial"},{"id":"Layer 9","remaining":"the largest-eigenvalue LDP: right-tail upper bound and assembly; general V under the README's weaker growth condition","state":"partial"},{"id":"Layer 10","state":"done"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headlines are proved: the semicircle law, the Marchenko–Pastur law, and the circular law for i.i.d. entries. Layers 1–4 and 10 are done. Layer 9 lacks only the largest-eigenvalue principle. Free probability, the deformed and spiked models, and local statistics are partial, and the Tracy–Widom and sine-kernel limits have not begun.

### Named results

- **The circular law**: for the corners of an infinite array of i.i.d. complex entries with mean zero and `E|ξ|² = 1`, the eigenvalue measures of `Xₙ/√n` converge almost surely to the uniform law on the unit disc. This is Tao–Vu–Krishnapur's theorem in the roadmap's form ([`circular_law_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/IID.html#ProbabilityTheory.iIndepFun.circular_law_ae)).
- **Wigner's semicircle law**: for i.i.d. complex upper entries of finite second moment, the spectral measures converge almost surely to the semicircle law ([`wigner_semicircle_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/SemicircleLaw.html#TauCeti.Probability.wigner_semicircle_ae)).
- **The Marchenko–Pastur law**: for `p(n)/n → y > 0`, the spectral measures of `XₙXₙ*/n` converge almost surely to `MP_y` ([`marchenkoPastur_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/MarchenkoPastur.html#TauCeti.Probability.marchenkoPastur_ae)).
- **Large deviations of the GOE and GUE spectral measures**: a principle at speed `N²` with rate `(β/2)(E_V(μ) - 3/4)`, which is Anderson–Guionnet–Zeitouni Theorem 2.6.1. It is the Gaussian case of a principle for beta gases ([`hasLDP_map_spectralMeasure_gaussianEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargeDeviation.html#TauCeti.Probability.hasLDP_map_spectralMeasure_gaussianEnsemble)).
- **Asymptotic freeness of independent Wigner matrices in expectation**: expected normalized traces of words converge to those of a free semicircular system. The entries need not be identically distributed ([`tendsto_inv_mul_integral_trace_list_ofFn_wignerMatrix_of_isSemicircularSystem`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/AsymptoticFreeness.html#TauCeti.tendsto_inv_mul_integral_trace_list_ofFn_wignerMatrix_of_isSemicircularSystem)).

### Notable definitions and infrastructure

- **Determinantal point processes** ([`IsDeterminantal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal)) are characterised by their factorial count moments. The [GUE eigenvalues](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LocalScaling.html#TauCeti.Probability.isDeterminantal_ofTuple_orderedEigenvalues_gueMeasure) are one, and so are the Laguerre, Jacobi, CUE and complex Ginibre ensembles, all stable under affine rescaling.
- **The Fredholm determinant** ([`fredholmDet`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Kernel/Fredholm.html#TauCeti.fredholmDet)) is Fredholm's series, with Hadamard bounds and continuity in the kernel. It gives the void probabilities and count generating functions of determinantal processes. Together with [Mercer's theorem](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Mercer.html#Matrix.PosSemidef.mercer_expansion), it is the language in which Tracy–Widom and the sine-kernel gap laws are to be stated.
- **Free multiplicative convolution** ([`freeMulConv`](https://taucetiproject.org/docs/TauCeti/Probability/FreeProbability/Law/MultiplicativeConvolution.html#MeasureTheory.Measure.freeMulConv)) is the law of `a^(1/2) b a^(1/2)`, and its S-series are multiplicative. The population-covariance law `ν ⊠ MP_y` of Layer 7 needs it.

### Roadmap coverage

Layers 1, 2, 3, 4 and 10 are done. The rest are partial:

- **Layer 0** has extension by arbitrary families of new coordinates, reordering of a triple product and the §0.1 checks. No Tau Ceti statement of reassociation or of repeated extension was found; these may come from Mathlib.
- **Layer 5** lacks the Gram-matrix Laguerre and Jacobi laws, the tridiagonal beta models, Weyl integration on `U(n)`, the Ginibre eigenvalue law via Schur, and HCIZ.
- **Layer 6** has both free convolutions, formal R- and S-series of measures with the Marchenko–Pastur values, the free Poisson limit and Wigner freeness in expectation. It lacks analytic transforms, weak continuity, almost-sure freeness and Haar conjugation.
- **Layer 7** has the oracle, existence and uniqueness for the Pastur equation, and an isotropic semicircle law for GOE/GUE. It lacks every deformed, covariance and spiked limit.
- **Layer 8** has §§8.1–8.2, Fredholm series, Mercer's theorem, count laws and the count CLT for finite ensembles, and de Bruijn's formula. It has no scaling limit and no Tracy–Widom result, and it lacks the linear-statistics CLT.
- **Layer 9** has §§9.1–9.4, with confinement stronger than the README's growth condition. §9.5 has its rate and the GUE lower bound.

## The frontier

- **The largest-eigenvalue principle (§9.5).** The rate [`J_β`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalueRate.html#TauCeti.Probability.gaussianLargestEigenvalueRate), exponential tightness, the left tails and a [local lower bound for the GUE](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/RightTailLowerBound.html#TauCeti.Probability.le_liminf_log_map_iSup_eigenvalues_gaussianEnsemble_two_of_mem_nhds) are proved. What remains is the matching right-tail upper bound and the assembly. For GOE, the lower bound needs the partition-function ratio at `β = 1`.
- **Bulk and edge limits (§§8.3–8.4).** The Fredholm series, the GUE determinantal structure and the [Airy kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Kernel.html#TauCeti.airyKernel) exist. What remains is Hermite bulk and turning-point asymptotics, the kernel-convergence criterion, and then `F₂` and the sine-kernel gap laws. GOE `F₁` and Painlevé II follow these.
- **Asymptotic freeness beyond expectation (§6.5).** What remains is the almost-sure Wigner statement and Haar conjugation, which needs Weingarten calculus. Analytic R- and S-transforms are also missing.
- **Deformed and spiked models (Layer 7).** With the Pastur equation solved, the next target is `L_{Dₙ+√t Hₙ} → ν ⊞ SC_t`. It depends on §6.5.
- **The Ginibre eigenvalue density (§5.4).** The Schur Jacobian and the target density are proved. What remains is to push the Ginibre law through Schur coordinates.
