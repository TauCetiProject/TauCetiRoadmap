<!--tauceti-status:v1 {"roadmap":"CertifiedFourierApproximation","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 shifted tail Cα M (r/ρ)^N/(1-r/ρ) on a strip, with a finite principal part subtracted","state":"partial"},{"id":"Layer 2","remaining":"§2.1 geometric alias bound for disc samples, §2.2 perturbed samples, §2.3 shifted sample transport","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 induced ∞-norm realification comparisons, §3.2 perturbation-to-enclosure adapter, §3.3 injectivity from a global contraction","state":"untouched"}],"readme_sha":"1b0659432f5112823b8254337c2b4e9984a5b1e4509825d8ea4475d7c705496d","roadmap":"CertifiedFourierApproximation","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CertifiedFourierApproximation

This file documents the status of the CertifiedFourierApproximation roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for §1.3. Both the normalized coefficient bounds (§1.1) and the uniform geometric Taylor tail with its differentiated version (§1.2) are proved, so one of the four headline targets in `Suggested.lean` is now realised. Layers 2 and 3 have not begun.

### Named results

- **The uniform geometric Taylor remainder** — if `f` is holomorphic on the disc of radius `ρ`, continuous on its closure and bounded by `M` on the boundary circle, then after `N` terms its Taylor remainder is at most `M (r/ρ)^N/(1-r/ρ)` on the closed disc of radius `r < ρ`, for every `N` and about any centre ([`DiffContOnCl.norm_sub_taylorSeries_partialSum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/GeometricRemainder.html#DiffContOnCl.norm_sub_taylorSeries_partialSum_le)).
- **The differentiated Taylor remainder** — after differentiating the first `N` terms, the error in `f′` is at most `(M/ρ)(N t^(N-1)/(1-t) + t^N/(1-t)^2)` with `t = r/ρ`. It is derived from the differentiated geometric majorant ([`DiffContOnCl.norm_deriv_sub_deriv_taylorSeries_partialSum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/GeometricRemainder.html#DiffContOnCl.norm_deriv_sub_deriv_taylorSeries_partialSum_le)).
- **Uniform and normal convergence of the Taylor series** — the partial sums converge to `f` uniformly on every smaller closed disc ([`DifferentiableOn.tendstoUniformlyOn_taylorSeries_partialSum`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/GeometricRemainder.html#DifferentiableOn.tendstoUniformlyOn_taylorSeries_partialSum)). Both the series and its termwise derivative converge normally on compact subsets of the open disc.
- **The L¹ bound for Fourier coefficients on an interval** — every coefficient of `g` on `[a, b]` is at most the mean `(b - a)⁻¹ ∫ ‖g‖` of its norm ([`TauCeti.norm_fourierCoeffOn_le_integral_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_integral_norm)). Its almost-everywhere corollary [bounds every coefficient by an a.e. bound `B`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_of_ae_le).

### Notable definitions and infrastructure

- **The explicit-exponential coefficient formula** — this rewrites `fourierCoeffOn` in the DLMF §1.8 normalization that the roadmap fixes as its convention ([`TauCeti.fourierCoeffOn_eq_integral_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.fourierCoeffOn_eq_integral_exp)).
- **The termwise derivative of a Taylor series** — on the open disc, the differentiated Taylor series sums to `f′` ([`Complex.hasSum_deriv_taylorSeries_on_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/Basic.html#Complex.hasSum_deriv_taylorSeries_on_ball)). This is what lets the differentiated remainder bound be stated as an error in `f′` itself.
- **The suppliers for Layers 2 and 3 are in place** — the [aliasing identity and alias-sum error](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le), the [boundary coefficients of a disc power series](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PowerSeries/FourierCoeff.html#DiffContOnCl.fourierCoeffOn_circleMap_eq_of_hasSum), [matrix realification](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Realify.html#Matrix.realify) and the ∞-norm [approximate-inverse residual bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le). None of them was built for this roadmap.

### Roadmap coverage

**Layer 1** is partial. §1.1 and §1.2 are complete. §1.3 is still open: the tree index has nothing for the tail of a shifted function `e(ατ/w) H(e(τ/w))` on a strip, or for subtracting a finite principal part. **Layer 2** is untouched: a search of the index finds no geometric alias bound for disc samples, no perturbed-sample estimate and no demodulated shifted-sample transport. **Layer 3** is untouched. Its only realification norm result is the ℓ² identity [`Matrix.l2_opNorm_realify`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Realify.html#Matrix.l2_opNorm_realify), not the induced ∞-norm comparisons. There is no perturbation-to-enclosure adapter and no proof that a global contraction gives injectivity.

## The frontier

- **Geometric alias-error bound (§2.1).** Prove `‖d_k - a_k r^k‖ ≤ M (r/ρ)^(k+N)/(1-(r/ρ)^N)` for the normalized DFT of disc samples. The roadmap's listed inputs are all in the tree: the aliasing theorem, the boundary-coefficient identities and now §1.2. What remains is the unit-disc rescaling, the AddCircle coefficient conversion and the geometric sum.
- **Shifted tail with a finite principal part (§1.3).** Multiply the §1.2 bound by the explicit factor `Cα` on the strip `y₀ ≤ Im τ ≤ y₁`, taking the factorization as a hypothesis.
- **Perturbed samples (§2.2) and shifted-sample transport (§2.3).** These follow §2.1 through finite norm-of-sum bounds and the modulus of the demodulating exponential.
- **Coefficient enclosure from an approximate system (§3.2).** Derive `η = η₀ + σa` and `δ = δ₀ + σ(β + a‖c̃‖)` by triangle and product bounds, then feed them to [`Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one). This does not depend on Layers 1–2.
- **Realification in the induced ∞-norm (§3.1) and contraction-implies-injectivity (§3.3).** §3.1 asks for `‖A‖∞ ≤ ‖Aᴿ‖∞ ≤ √2‖A‖∞` and the vector analogue. §3.3 is the kernel cancellation argument, followed by the dimension bound.
