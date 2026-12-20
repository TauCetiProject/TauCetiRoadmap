<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Schatten level-one identification; line random-grid shift bound by βₓ⁻βₓ⁺, giving hₓ ≤ 2βₓ⁻βₓ⁺","state":"partial"},{"id":"Layer 2","remaining":"density, β ≤ h² and UMD equivalence; operator-valued restriction to ℤᵈ and homogeneous norm equality; real-target Riesz norm; weak second derivatives","state":"partial"},{"id":"Layer 3","remaining":"all main estimates: sharp and smooth Littlewood–Paley, isotropic and periodic Mihlin; d-dimensional hat-extension bound M ≤ 2ᵈD","state":"partial"},{"id":"Layer 4","remaining":"UMD-target imaginary powers and Seeley interpolation; Banach-target W^{k,p} = H^{k,p}; all of §4.2 (Schatten Hilbert estimate, Schur multipliers, operator-Lipschitz)","state":"partial"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The parts of Layers 1 and 2 that hold for every Banach target are largely in place. They include the `p = 1` measure algebra, the line and periodic Hilbert transforms, the equality of Riesz and Hilbert norms, and the torus-to-line transference bound. Neither `hₓ ≤ 2βₓ⁻βₓ⁺` nor the UMD characterization is proved. Layer 3 has only ingredients. Layer 4 has begun, with the even-order Sobolev inclusion and its Hilbert-transform converse.

### Named results

- **Riesz transforms have the Hilbert norm**: on any complex Banach fibre, every unit-direction Riesz multiplier has exactly the norm of the line Hilbert multiplier, with or without regularization ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)).
- **The periodic Hilbert transform and Fourier partial sums**: for any Banach target, a bounded periodic Hilbert transform exists exactly when the symmetric partial sums are uniformly bounded, and exactly when they converge in norm ([`exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Extension.html#TauCeti.exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM)).
- **`L¹` multipliers are measures**: on a nonzero complex Banach fibre, a scalar `L¹` multiplier is the Fourier–Stieltjes transform of a unique finite complex measure ([`existsUnique_complexMeasure_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Representation.html#TauCeti.FourierMultiplierBound.existsUnique_complexMeasure_one)), and [its norm is the total variation](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Measure.html#MeasureTheory.ComplexMeasure.fourierMultiplierNorm_fourier_one).
- **Transference from the torus to the line**: for `1 < p < ∞` and symbols strongly continuous off the origin, the Euclidean multiplier norm is at most the liminf of the torus norms at shrinking mesh ([`fourierMultiplierNorm_le_liminf_of_eLpNorm_sum_mFourier_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/DeLeeuw.html#TauCeti.fourierMultiplierNorm_le_liminf_of_eLpNorm_sum_mFourier_smul_le)).
- **`W^{2ℓ,p} ⊆ H^{2ℓ,p}` for Banach targets**: for every complex Banach space and every exponent, a function whose iterated weak derivatives up to order `2ℓ` lie in `Lᵖ` belongs to the Bessel-potential space ([`MemWkp.memSobolev_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/EvenOrder.html#TauCeti.MemWkp.memSobolev_two_mul)).

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound, allowing `∞`. It is complete, lower semicontinuous and invariant under modulation and affine changes of frequency.
- **Rademacher `p`-bounds** [`RadBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/SteinhausSum/Basic.html#TauCeti.RadBound) are tested with Steinhaus phases. They obey the sum, product and convex-hull rules.
- **Random-grid Haar shifts** [`randomHaarShiftGeneration`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/GridAverage.html#TauCeti.randomHaarShiftGeneration) place each generation on a dyadic grid translated by independent binary digits. Averaging over the grid turns bounds on finite shift sums into bounds on dyadic convolutions.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done except for the Schatten level-one identification, which searches did not find. In §1.2, the unit-interval shift bounds, grid and scale averaging, the truncation limits and the [Petermichl criterion for a Hilbert bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/HilbertBound.html#TauCeti.fourierMultiplierBound_hilbert_of_petermichl_dyadic_sum_le) are proved. Searches found no bound by `βₓ⁻βₓ⁺` for random-grid shifts on the line, and so no `hₓ ≤ 2βₓ⁻βₓ⁺`.

**Layer 2 is partial.** The line and periodic parts of §2.2 are done, as is the harmonic-conjugate characterization. Frequency separation handles adapted mean-zero polynomials, but searches found no density to `Lᵖ`, no `β ≤ h²` and no UMD equivalence. §2.1 has the reverse liminf bound and periodic averaging for decaying windows. It lacks the operator-valued restriction to `ℤᵈ`, the norm equality for homogeneous symbols and general lattices. §2.3 has the norm equality over complex fibres, but no real-target version and no weak second-derivative estimate.

**Layer 3 is partial in ingredients only.** It has projection bounds, randomized rectangle projections bounded by `hₓᵈ`, scalar and operator-valued interval localization, the reciprocal Haar cutoff at `9C`, the imaginary-power symbol bounds and the circle hat extension. No Littlewood–Paley, Mihlin or periodic multiplier estimate has landed.

**Layer 4 is partial.** In §4.1, the inclusion `W^{2ℓ,p} ⊆ H^{2ℓ,p}` holds for Banach targets. A Sobolev estimate of order `k` bounds the `k`-th power of a Riesz transform, and for odd `k` [the Hilbert transform](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/HilbertLowerBound.html#TauCeti.fourierMultiplierNorm_hilbert_le_of_eLpNorm_iteratedLineDerivOp_le). Searches found no UMD-target imaginary powers, Seeley interpolation or Banach-target `W^{k,p} = H^{k,p}`. Nothing from §4.2 was found.

## The frontier

- **The UMD bound for the Hilbert transform (§1.2)**: bound the random-grid Haar shifts on the line by `βₓ⁻βₓ⁺`, using the unit-interval block-shift bound on each grid. Grid averaging and the Petermichl criterion then give `hₓ ≤ 2βₓ⁻βₓ⁺`.
- **Sharp Littlewood–Paley on the line (§3.1)**: the randomized reciprocal-cutoff and band-projection bounds are in place. Combining them with the even-kernel estimate from the previous item should give the two-sided bound with `C = 40hₓβₓ`.
- **The UMD characterization (§2.2)**: extend the signed coordinate Hilbert inequality from adapted polynomials to adapted mean-zero `Lᵖ` by density, then conclude `β ≤ h²`.
- **Restriction to the lattice (§2.1)**: bound torus multiplier norms by Euclidean ones at Lebesgue points. With the liminf bound, this gives the norm equality for homogeneous symbols.
- **Bessel potentials on UMD targets (§4.1)**: imaginary powers, Seeley's interpolation and `W^{k,p} = H^{k,p}` for Banach targets wait on the Mihlin theorem of §3.3 and the weak second-derivative estimate of §2.3.
