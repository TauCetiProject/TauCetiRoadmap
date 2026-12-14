<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rademacher p-bounds and full Clément–Prüss; p=1 measure-algebra isometry; Haar shifts on UMD targets and the 2β⁻β⁺ Hilbert bound","state":"partial"},{"id":"Layer 2","remaining":"transference, periodic Hilbert transform and partial sums, the UMD equivalence, Banach-valued Riesz transforms (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"everything beyond the reciprocal Haar cutoff bound: sharp and smooth Littlewood–Paley, Mihlin, periodic multipliers","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The deterministic part of Layer 1 is largely done: the calculus of operator-valued Fourier multipliers on Bochner `Lᵖ`, plus the Petermichl kernel, its truncation errors and random dyadic grids. Layer 2 has begun with the Banach-valued principal-value Hilbert transform and the interval projections. Nothing that uses the UMD property has landed, so the summit equivalence, Littlewood–Paley, Mihlin and Layer 4 are still ahead.

### Named results

- **The principal value is the multiplier `−i sgn ξ`** — for any Banach target, the truncated integrals `π⁻¹∫_{ε<|t|<R} f(x−t) dt/t` of an inverse transform of integrable data converge, with independent cutoffs, to the Fourier multiplier with the Hilbert symbol ([`tendstoUniformly_integral_hilbertKernel_fourierInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/PrincipalValue.html#TauCeti.tendstoUniformly_integral_hilbertKernel_fourierInv)).
- **Interval projections and the Hilbert norm** — all nondegenerate interval projections on the line have the same multiplier norm ([`fourierMultiplierNorm_intervalProjectionSymbol_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Interval.html#TauCeti.fourierMultiplierNorm_intervalProjectionSymbol_eq)), and it lies between half the Hilbert norm ([`half_fourierMultiplierNorm_hilbert_le_intervalProjectionSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Interval.html#TauCeti.half_fourierMultiplierNorm_hilbert_le_intervalProjectionSymbol)) and the Hilbert norm itself.
- **Unique extension of multipliers** — a bound on inverse transforms of integrable data extends uniquely to Bochner `Lᵖ`, `1 ≤ p < ∞`, without growing ([`exists_fourierMultiplier_extension`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Extension.html#TauCeti.exists_fourierMultiplier_extension)).
- **The adjoint multiplier identity** — a symbol and its reflected Banach adjoint have exactly the same multiplier norm at conjugate finite exponents, including when either is infinite ([`fourierMultiplierNorm_precomp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Bidual.html#TauCeti.fourierMultiplierNorm_precomp)).
- **Petermichl truncation convergence** — for every Banach target, convolution with the difference between the continuous Petermichl scale average and `−1/8` times the truncated Hilbert kernel tends to zero in `Lᵖ` as the cutoffs move independently ([`tendsto_eLpNorm_convolution_integral_dilate_petermichlCorrelation_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Truncation.html#TauCeti.tendsto_eLpNorm_convolution_integral_dilate_petermichlCorrelation_add)). It also tends to zero almost everywhere.

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound, allowed to be `∞`. It is [complete](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Complete.html#TauCeti.exists_fourierMultiplierNorm_tendsto_of_cauchy) and [lower semicontinuous](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/LowerSemicontinuity.html#TauCeti.fourierMultiplierNorm_le_liminf) under symbol limits, and [invariant under affine changes of frequency](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/AffineChangeOfVariables.html#TauCeti.fourierMultiplierNorm_comp_affine). These are the tools the Riesz and Mihlin limits of §2.3 and §3.3 rely on.
- **Random dyadic grids** [`randomDyadicOffset`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/RandomGrid.html#TauCeti.randomDyadicOffset) parameterize translated grids by independent fair binary digits, and each generation's offset is uniform on one cell. Haar shifts will be averaged over this probability space.
- **Real restriction by Gaussian complexification** ([`exists_extension_and_real_restriction`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Complexification.html#TauCeti.FourierMultiplierBound.exists_extension_and_real_restriction)): a conjugate-symmetric scalar symbol has bounded complex and real realizations with identical norms. This is what will make the real-scalar statements of §2.3 and §3.3 available.

### Roadmap coverage

**Layer 1 is partial.** Most of the §1.1 calculus is proved: extension, the sum and composition rules, affine invariance, lower semicontinuity, completeness, the adjoint and scalar-dual identities, real symbols, and the measure-convolution bound. Searches of the tree found no Rademacher `p`-bounds, no Clément–Prüss family estimate beyond the singleton Lebesgue-point case, no `p = 1` measure-algebra isometry and no identification with the Schatten §9.2 level-one norm. In §1.2 the Petermichl normalization, its target-free truncation estimates and the random grids are in place. The UMD-dependent half is not: Haar shifts, the grid-averaging identity and the bound `2βₓ⁻βₓ⁺`.

**Layer 2 is partial.** It has only the line pieces of §2.2: the principal value, `H² = −I` ([`comp_self_eq_neg_id_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Lp.html#ContinuousLinearMap.comp_self_eq_neg_id_of_hilbert)) and the interval projections. Transference, the periodic Hilbert transform and Fourier partial sums, the UMD equivalence and the Banach-valued Riesz transforms of §2.3 were searched for and not found.

**Layer 3 has barely begun.** Of §3.1, just the reciprocal Haar cutoff bound below nine has landed ([`sSup_norm_inv_fourier_shiftCorrelation_haarStep_add_sSup_norm_deriv_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Reciprocal.html#TauCeti.sSup_norm_inv_fourier_shiftCorrelation_haarStep_add_sSup_norm_deriv_lt)).

**Layer 4 is untouched.**

## The frontier

- **Haar shifts and the UMD bound (§1.2)** — the grid law, the kernel normalization and the truncation errors are ready. What remains is to average Haar shifts over the random grid, prove that each generation gives convolution with a dilate of the correlation, and get the bound `2βₓ⁻βₓ⁺` for the principal value on UMD targets. This needs UMDSpaces §§1.1–1.2.
- **Rademacher `p`-bounds and Clément–Prüss (§1.1)** — define the bound with its singleton, sum, product and convex-hull rules, then upgrade the Lebesgue-point symbol bound to the family estimate. This needs BanachValuedMartingales §7.2.
- **Transference and the periodic Hilbert transform (§2.1–2.2)** — restrict Euclidean multipliers to the torus and prove the reverse liminf bound. Then define the periodic transform, prove `H² = −I + P₀`, and relate it to symmetric Fourier partial sums. The periodic Bochner multiplier norm has not been set up.
- **The UMD characterization (§2.2)** — show that the line, periodic and mean-zero Hilbert norms agree and that boundedness is equivalent to UMD. This is the first summit, and it needs the three items above.
- **Remaining §1.1 identities** — the `p = 1` isometry with the measure algebra and the identification with the Schatten level-one norm.
