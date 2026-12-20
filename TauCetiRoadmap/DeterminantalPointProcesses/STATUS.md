<!--tauceti-status:v1 {"roadmap":"DeterminantalPointProcesses","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"agreement with product densities (2.1), restriction and thinning (2.3), the Poisson process as determinantal and uniqueness of the law (2.4)","state":"partial"},{"id":"Layer 3","remaining":"canonical version of a trace-class kernel and operator statements of 3.2; continuous kernels via Mercer (3.3)","state":"partial"},{"id":"Layer 4","remaining":"4.1 in projectionKernel form with N(S) = n; Bernoulli mixtures, count laws and CLT (4.2); Janossy densities (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"799a6716b4565eec4ef6818119902fa363f78a358b2ebe46639ab53874c51c8d","roadmap":"DeterminantalPointProcesses","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DeterminantalPointProcesses

This file documents the status of the DeterminantalPointProcesses roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the linear algebra of kernel matrices, is done. Layer 2 is mostly done: the determinantal process is defined, and simplicity, intensity, changes of kernel, Poisson domination, exponential tails and the void probability series are proved. Product densities, restriction, thinning, the Poisson case and uniqueness of the law are still open. Layer 3 has spectral forms but not their operator side. Layer 4 has only finite determinantal ensembles, and Layers 5–7 have not begun.

### Named results

- **Simplicity of determinantal processes** — for an a.e. positive-semidefinite kernel with locally integrable diagonal, almost surely every point has mass at most one (BBK Lemma 5.1.4; [`IsDeterminantal.ae_isSimple`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Simplicity.html#TauCeti.IsDeterminantal.ae_isSimple)).
- **Exponential moments and tails of counts** — on a bounded window, E(1 + s)^N(W) ≤ exp(s ∫_W K(x, x) dμ), and hence P(N(W) > k) ≤ C e^(−ck) ([`IsDeterminantal.lintegral_one_add_pow_count_le`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/ExponentialMoment.html#TauCeti.IsDeterminantal.lintegral_one_add_pow_count_le), [`IsDeterminantal.exists_measure_lt_count_le_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/ExponentialMoment.html#TauCeti.IsDeterminantal.exists_measure_lt_count_le_exp)). The bound comes from domination by Poisson moments.
- **The void probability series** — the probability that a bounded window is empty is ∑ₙ (−1)ⁿ/n! ∫_{Wⁿ} det[K(xᵢ, xⱼ)] dμⁿ (BBK Corollary 5.1.19(iii); [`IsDeterminantal.measureReal_count_eq_zero_eq_tsum`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/ExponentialMoment.html#TauCeti.IsDeterminantal.measureReal_count_eq_zero_eq_tsum)).
- **Hadamard's inequality** — the determinant of a positive-semidefinite matrix is at most the product of its diagonal entries ([`Matrix.PosSemidef.det_le_prod_diag`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.html#Matrix.PosSemidef.det_le_prod_diag)). Under the integral it gives [domination by Poisson moments](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal.lintegral_factorialCountMoment_le_prod).
- **Finite determinantal ensembles are determinantal processes** — for orthonormal square-integrable φ₁, …, φₙ, the point measure of the labelled ensemble is a determinantal point process ([`isDeterminantal_determinantalEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Correlation.html#TauCeti.isDeterminantal_determinantalEnsemble)). This is the existence half of 4.1 in substance, though it is not stated in the README's form.

### Notable definitions and infrastructure

- **Determinantal point processes** ([`IsDeterminantal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal)) — the count form of the definition, through [factorial count moments](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/PointMeasure/Basic.html#TauCeti.PointMeasure.factorialCountMoment) on disjoint bounded windows. Every later layer is stated through it.
- **Spectral forms** ([`SpectralForm`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SpectralForm.html#TauCeti.SpectralForm)) — eigen-expansions of a kernel on a bounded window, with summable eigenvalues and a trace identity. They are where the count laws of Layer 4 and existence in Layer 5 will turn.
- **The reduced kernel** ([`reducedKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Kernel/Matrix.html#TauCeti.reducedKernel)) — the Schur complement at a point, which is again positive semidefinite. It is the kernel of the reduced Palm distributions of Layer 6.

### Roadmap coverage

**Layer 1** is done: Hadamard's inequality, gauge and weights, the pair correlation, the Schur complement and Cauchy–Binet.

**Layer 2** is partial.
- 2.2 is done. Beyond what the README asks, the tree also shows that [counts of disjoint windows are negatively correlated](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SecondMoment.html#TauCeti.IsDeterminantal.covariance_count_nonpos) and that [count variances are at most their means](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SecondMoment.html#TauCeti.IsDeterminantal.variance_count_le_integral_count).
- 2.1 has the definition but not the agreement with product densities.
- 2.3 has change of measure, gauge invariance and indistinguishable kernels, but not restriction or thinning.
- 2.4 has domination, exponential tails and the void series, but not the Poisson process or uniqueness.

**Layer 3** is partial. Square-integrable kernels have unique integral operators in the tree's general operator library ([`IsKernelOperatorL2`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Kernel/Basic.html#TauCeti.IsKernelOperatorL2)), which covers 3.1 under other names. Spectral forms and their trace identity are done. Still missing are the canonical version of a trace-class kernel, the operator statements of 3.2, and continuous kernels via Mercer (3.3).

**Layer 4** is partial, through the finite ensembles above. The rank-n count, the Bernoulli mixture, count laws, the central limit theorem and Janossy densities are absent.

**Layers 5–7** are untouched.

## The frontier

- **Uniqueness of the law and the Poisson case (2.4)** — the exponential moments that moment determinacy needs are proved. Both statements still wait on factorial moment measures and moment determinacy from SpatialPointProcessFoundations §4.2, which the tree does not yet hold.
- **Agreement with product densities (2.1)** — this is blocked on the same `IsProductDensity` and factorial moment measures.
- **Restriction and thinning (2.3)** — `PointMeasure.restrict` exists, so restriction looks within reach. Thinning needs markings from SpatialPointProcessFoundations §6.2.
- **Projection processes in the README's form (4.1)** — existence holds via [`determinantalEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Ensemble.html#TauCeti.determinantalEnsemble). Still needed are the statement with `projectionKernel` and the count N(S) = n, which needs uniqueness.
- **The operator side of spectral forms (3.2)** — the canonical version of a trace-class kernel, positivity, the nuclear gauge ∑ λₖ and the spectral criterion λₖ ≤ 1. These can now be built on `integralOperatorL2`.
