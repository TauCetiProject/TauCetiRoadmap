<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"a.e. convergence of UMD principal-value truncations; randomized line bound by βₓ⁺ for the even-kernel dyadic convolutions needed in §3.1","state":"partial"},{"id":"Layer 2","remaining":"density of the adapted-polynomial martingale-transform bound to Lᵖ, hence β ≤ h², and the UMD equivalence","state":"partial"},{"id":"Layer 3","remaining":"all main estimates: sharp, smooth and periodic Littlewood–Paley; isotropic and periodic Mihlin theorems","state":"partial"},{"id":"Layer 4","remaining":"UMD-target imaginary powers and Seeley interpolation; Schatten Hilbert estimate, Mihlin and divided-difference Schur bounds, operator-Lipschitz","state":"partial"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's summit, the bound `hₓ ≤ 2βₓ⁻βₓ⁺`, is proved, and Layer 2 is done except for the step from adapted polynomials to `β ≤ h²` and the UMD characterization. Layer 3 has the Mihlin class, gluing and per-shape localization, but no Littlewood–Paley or Mihlin estimate. Layer 4 has `W^{k,p} = H^{k,p}` and the first Schatten transference steps, but no UMD-target interpolation or operator-Lipschitz result.

### Named results

- **The UMD bound for the Hilbert transform**: on Bochner `Lᵖ(ℝ; X)`, for every complex Banach space and finite `p ≥ 1`, the Hilbert multiplier is bounded by twice the product of the lower and upper real-sign randomized martingale constants ([`fourierMultiplierBound_hilbert_two_mul_of_randomBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/UMDBound.html#TauCeti.fourierMultiplierBound_hilbert_two_mul_of_randomBound)). It also holds on real spaces.
- **Martingale transforms from the Hilbert transform**: a bound `C` for the line Hilbert multiplier bounds sign changes of the stages of adapted trigonometric polynomials on `𝕋ᵈ` by `C²`. This is the polynomial form of `β ≤ h²` ([`FourierMultiplierBound.eLpNorm_sum_mFourier_smul_units_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Adapted.html#TauCeti.FourierMultiplierBound.eLpNorm_sum_mFourier_smul_units_smul_le)).
- **Periodic and line Hilbert norms agree**: every periodic Hilbert realization has operator norm equal to the line Hilbert multiplier norm ([`enorm_eq_fourierMultiplierNorm_of_periodicHilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Transference.html#ContinuousLinearMap.enorm_eq_fourierMultiplierNorm_of_periodicHilbert)).
- **Riesz transforms have the Hilbert norm**: every unit-direction Riesz multiplier, regularized or not, has the line Hilbert norm ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)).
- **`W^{k,p} = H^{k,p}` for Banach targets**: if the line Hilbert transform is bounded on `Lᵖ(ℝ; X)`, the weak Sobolev space and the Bessel-potential space of every integer order have the same members ([`memWkp_iff_memSobolev_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/Banach.html#TauCeti.memWkp_iff_memSobolev_of_hilbert)). Given that identification, the two spaces are [canonically isomorphic](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/Isomorphism.html#TauCeti.sobolevGraphBesselEquiv).

### Notable definitions and infrastructure

- **The isotropic Mihlin bound** [`MihlinBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin.html#TauCeti.MihlinBound) measures operator-valued symbols on Whitney cubes by Rademacher bounds of their weighted mixed derivatives, and it allows jumps across cube faces. It is stable under the usual operations, follows from a [Mihlin family](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin.html#TauCeti.MihlinBound.of_isMihlinFamily), glues across cubes, and gives [randomized bounds on each Whitney shape](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin/Localized.html#TauCeti.MihlinBound.randomized_whitney_cutoff_le).
- **Maximal Haar shifts on random grids**: a [two-cutoff maximal inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Grid/Maximal.html#TauCeti.eLpNorm_iSup_eNorm_sum_randomHaarShiftGeneration_le) gives convergence in `Lᵖ` and almost everywhere, with independent cutoffs, for Haar shifts and for dyadic correlation convolutions.
- **Spectral Schur transference**: a Fourier multiplier bound on `L^q(V; S_p(K, H))` [bounds the off-diagonal spectral Schur multiplier](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/SpectralSchur.html#TauCeti.FourierMultiplierBound.exists_schattenGauge_le_and_tendsto_schattenGauge_sum_sum_ite_ne_smul_comp_comp_sub) of two countable resolutions with factor two.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done. In §1.2, `hₓ ≤ 2βₓ⁻βₓ⁺`, norm convergence of the truncations, and `Lᵖ` and almost-everywhere convergence of Haar shifts and dyadic convolution sums are proved. Not found: almost-everywhere convergence of the Hilbert truncations on UMD targets, and the randomized line bound by `βₓ⁺` for the even kernel.

**Layer 2 is partial.** §2.1 and §2.3 are done. In §2.2, the line and periodic theory, the equality of the Hilbert norms and the adapted-polynomial bound by `h²` are proved. Not found: the density step, `β ≤ h²` and the UMD equivalence.

**Layer 3 is partial, in ingredients only.** It has sharp dyadic reconstruction, the converse from an upper Littlewood–Paley bound to UMD, the Mihlin class with gluing and per-shape localization, and the hat-extension bound `M ≤ 2ᵈD`. None of the sharp, smooth or periodic Littlewood–Paley estimates was found, and neither was the isotropic or periodic Mihlin theorem.

**Layer 4 is partial.** In §4.1, `W^{k,p} = H^{k,p}` with its isomorphism, the converse to Hilbert and Riesz bounds, Bessel-potential duality and the line equivalence are proved. UMD-target imaginary powers and Seeley interpolation were not found. In §4.2, spectral Schur transference, pinching and the polynomial approximation steps are in place. The Schatten Hilbert estimate, the Mihlin and divided-difference Schur bounds and the operator-Lipschitz theorem were not found.

## The frontier

- **The UMD characterization (§2.2)**: pass the adapted-polynomial martingale-transform bound to adapted `Lᵖ` inputs by density, then read off `β ≤ h²`. Together with `hₓ ≤ 2βₓ⁻βₓ⁺`, this gives the equivalence.
- **Sharp Littlewood–Paley (§3.1)**: reconstruction, randomized projection bounds and the reciprocal cutoff at `9C` are in place. What remains is the randomized line bound for the even Haar kernel and the two-sided estimate with `C = 40hₓβₓ`.
- **The isotropic Mihlin theorem (§3.3)**: gluing, per-shape localization at `Cᵈ B` and the line cutoff powers at `9^(a+1)` are proved. What remains is to sum over the `2ᵈ(2ᵈ−1)` shapes with duality and state the multiplier-norm bound `100·8ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ M`. §3.4 then follows by hat extension and restriction.
- **Seeley interpolation (§4.1)**: Mihlin bounds for the bracket powers are proved; boundedness on UMD targets waits on §3.3.
- **Operator-Lipschitz estimates (§4.2)**: Cotlar's dyadic bound holds for Hilbert-space values. Still needed are the Schatten Hilbert estimate, the divided-difference Schur bound, and the Mihlin Schur bound, which waits on §3.3.
