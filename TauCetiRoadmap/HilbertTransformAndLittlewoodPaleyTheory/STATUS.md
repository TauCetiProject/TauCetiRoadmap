<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rademacher-bound calculus; p=1 measure-algebra isometry; Schatten level-one identification; Haar shifts on UMD targets and the 2β⁻β⁺ Hilbert bound","state":"partial"},{"id":"Layer 2","remaining":"multiplier restriction and liminf transference; β ≤ h² and the UMD equivalence; Riesz upper bound hₓ and second-derivative estimate","state":"partial"},{"id":"Layer 3","remaining":"everything beyond the reciprocal Haar cutoff bound: sharp and smooth Littlewood–Paley, Mihlin, periodic multipliers","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The parts of Layers 1 and 2 that do not depend on the target space are now largely in place: the operator-valued multiplier calculus, the line and periodic Hilbert transforms, and their link to Fourier partial sums. Nothing that uses the UMD property has landed, so the UMD characterization, Littlewood–Paley, Mihlin and Layer 4 are still ahead.

### Named results

- **The periodic Hilbert transform and Fourier partial sums** — for any Banach target and finite exponent, a bounded periodic Hilbert transform exists exactly when the symmetric partial sums are uniformly bounded, and exactly when they converge in norm for every input. A partial-sum bound `C` gives norm at most `2(C+1)`, and norm `h` gives partial sums at most `h+1` ([`exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Extension.html#TauCeti.exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM)).
- **The principal value is the multiplier `−i sgn ξ`** — for any Banach target, the truncations `π⁻¹∫_{ε<|t|<R} f(x−t) dt/t` of inverse transforms of integrable data converge, with independent cutoffs, to the Hilbert multiplier ([`tendstoUniformly_integral_hilbertKernel_fourierInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/PrincipalValue.html#TauCeti.tendstoUniformly_integral_hilbertKernel_fourierInv)).
- **Interval projections and the Hilbert norm** — all nondegenerate interval projections on the line [have the same norm](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Interval.html#TauCeti.fourierMultiplierNorm_intervalProjectionSymbol_eq), between half the Hilbert norm and the Hilbert norm.
- **The harmonic conjugate** — on real scalar `Lᵖ` of the circle, the mean-zero conjugate `g` of `f` is characterized by being real, having mean zero, and `f + ig` having no negative frequencies ([`eq_iff_of_fourierCoeff_periodicHilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/HarmonicConjugate.html#MeasureTheory.Lp.eq_iff_of_fourierCoeff_periodicHilbert)).
- **Petermichl truncation convergence** — for every Banach target, convolution with the difference between the continuous Petermichl scale average and `−1/8` times the truncated Hilbert kernel tends to zero in `Lᵖ` and almost everywhere ([`tendsto_eLpNorm_convolution_integral_dilate_petermichlCorrelation_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Truncation.html#TauCeti.tendsto_eLpNorm_convolution_integral_dilate_petermichlCorrelation_add)).

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound and may be `∞`. Unique extension, completeness and lower semicontinuity make it ready for the limits of §2.3 and §3.3.
- **Periodic Bochner multipliers** — symmetric partial sums ([`fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/PartialSum.html#TauCeti.fourierPartialSumCLM)) and the [extension theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Periodic.html#TauCeti.exists_periodicMultiplier_extension) take a bound on vector-valued trigonometric polynomials to a unique operator on all of `Lᵖ` with the same constant.
- **Random grids and Haar-shift averaging** — [`randomDyadicOffset`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/RandomGrid.html#TauCeti.randomDyadicOffset) parameterizes translated grids, and averaging a Haar-shift generation over translations [is convolution with its correlation kernel](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/GenerationAverage.html#TauCeti.integral_haarShiftGeneration).

### Roadmap coverage

**Layer 1 is partial.** The §1.1 calculus is proved, including the measure-convolution bound. So is the Clément–Prüss necessity in its Steinhaus form: symbol values at Lebesgue points [obey the randomized bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Randomized.html#TauCeti.FourierMultiplierBound.eLpNorm_sum_symbol_le) with the multiplier constant. Searches found no Rademacher-bound calculus, no `p = 1` measure-algebra isometry and no Schatten level-one identification. In §1.2 the Petermichl normalization, the truncation errors, random grids, generation averaging and the `log 2` scale averaging are in place. Haar shifts on UMD targets and the bound `2βₓ⁻βₓ⁺` are not.

**Layer 2 is partial.** The line and periodic pieces of §2.2 are done: the principal value, `H² = −I`, the interval projections, the periodic transform with [`H² = −I + P₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Algebra.html#LinearMap.apply_apply_eq_const_integral_sub_of_periodicHilbert), the partial-sum equivalence and the harmonic conjugate. What remains is `β ≤ h²`, the equality of the three Hilbert norms and the UMD equivalence. Of §2.1, there is periodic averaging for continuous inputs and the transference identity for Schwartz symbols. Neither the restriction bound nor the reverse liminf bound for operator-valued multipliers was found. In §2.3 the lower bound [directional Hilbert ≤ Riesz](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/NormLowerBound.html#TauCeti.fourierMultiplierNorm_directionalHilbert_le_riesz) ≤ regularized Riesz is in place, and so is the dimension-raising step. The upper bound `hₓ` and the weak second-derivative estimate are missing.

**Layer 3 has barely begun.** Only the reciprocal Haar cutoff bound below nine has landed. **Layer 4 is untouched.**

## The frontier

- **Haar shifts and the UMD bound (§1.2)** — generation averaging and scale averaging are ready. What remains is unconditional convergence and the `βₓ⁺` randomized bound for Haar shifts on UMD targets, and then the bound `2βₓ⁻βₓ⁺` for the principal value. This needs UMDSpaces §§1.1–1.2.
- **Transference (§2.1)** — restrict operator-valued Euclidean multipliers to `ℤᵈ` at Lebesgue points, and prove the reverse liminf bound along shrinking meshes. Periodic averaging still has to be extended from continuous inputs to `Lᵖ`.
- **The UMD characterization (§2.2)** — the periodic side is now ready. What remains is the product-of-circles argument for `β ≤ h²` and the identification of the line, periodic and mean-zero norms. This needs the two items above.
- **Riesz upper bound (§2.3)** — the spherical-average upper bound at `λ = 0`, the `ε`-limit for `λ > 0`, and the estimate `‖D_w D_v f‖ₚ ≤ hₓ²‖v‖‖w‖‖Δf‖ₚ`.
- **Rademacher-bound calculus (§1.1)** — the named bound with its singleton, sum, product and convex-hull rules, which Layer 3 needs.
