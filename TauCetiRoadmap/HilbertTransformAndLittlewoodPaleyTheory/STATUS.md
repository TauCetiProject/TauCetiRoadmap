<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"density of the adapted-polynomial martingale-transform bound to Lᵖ, hence β ≤ h², and the UMD equivalence","state":"partial"},{"id":"Layer 3","remaining":"Whitney-cube, smooth and periodic Littlewood–Paley estimates; the inhomogeneous line system; the isotropic and periodic Mihlin theorems","state":"partial"},{"id":"Layer 4","remaining":"UMD-target imaginary powers and Seeley interpolation; Schatten Hilbert estimate, Mihlin and divided-difference Schur bounds, operator-Lipschitz","state":"partial"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the UMD bound for the Hilbert transform and almost-everywhere convergence of its truncations. Layer 2 is done except for `β ≤ h²` and the UMD characterization. Layer 3 has the sharp Littlewood–Paley inequality on the line but no higher-dimensional, smooth or periodic version, and no Mihlin theorem. Layer 4 has `W^{k,p} = H^{k,p}` and the outer steps of the operator-Lipschitz argument, but not its core estimate.

### Named results

- **The UMD bound for the Hilbert transform** — on Bochner `Lᵖ(ℝ; X)` the Hilbert multiplier is bounded by twice the product of the lower and upper randomized martingale constants ([`fourierMultiplierBound_hilbert_two_mul_of_randomBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/UMDBound.html#TauCeti.fourierMultiplierBound_hilbert_two_mul_of_randomBound)).
- **Hilbert principal values on UMD spaces** — for every `Lᵖ` input the strict annular Hilbert integrals converge in norm and almost everywhere as both cutoffs vary independently ([`exists_memLp_tendsto_eLpNorm_ae_tendsto_integral_hilbertKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Annular/AlmostEverywhere.html#TauCeti.exists_memLp_tendsto_eLpNorm_ae_tendsto_integral_hilbertKernel)).
- **The sharp Littlewood–Paley inequality on the line** — on a UMD space, sums of functions with spectra in distinct signed dyadic bands and their Steinhaus randomizations control each other with constant `18 h β` ([`eLpNorm_sum_fourierInv_le_and_eLpNorm_steinhausMoment_le_of_dyadicLineBand`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LittlewoodPaley/Line.html#TauCeti.eLpNorm_sum_fourierInv_le_and_eLpNorm_steinhausMoment_le_of_dyadicLineBand)).
- **Riesz transforms have the Hilbert norm** — every unit-direction Riesz multiplier, regularized or not, has the line Hilbert norm ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)). On real targets it is enough to [identify the two transforms on Schwartz tensors](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Real/Tensor.html#ContinuousLinearMap.norm_eq_hilbert_of_real_regularizedRiesz).
- **`W^{k,p} = H^{k,p}` for Banach targets** — if the line Hilbert transform is bounded on `Lᵖ(ℝ; X)`, the weak Sobolev and Bessel-potential spaces of every integer order have the same members ([`memWkp_iff_memSobolev_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/Banach.html#TauCeti.memWkp_iff_memSobolev_of_hilbert)).

### Notable definitions and infrastructure

- **The isotropic Mihlin bound** [`MihlinBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin.html#TauCeti.MihlinBound) measures operator-valued symbols on Whitney cubes by the Rademacher bounds of their weighted mixed derivatives. It allows jumps across faces, and its calculus, gluing and per-shape localization are in place.
- **Whitney summation** turns a common bound for finite sums on each Whitney shape into a [full multiplier bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Whitney.html#TauCeti.IsFourierSymbol.fourierMultiplierBound_of_dyadicWhitney_sums), with a factor equal to the number of shapes. This is the assembly step for the Mihlin theorem.
- **Spectral Schur transference and the finite-spectrum reduction** — a Fourier multiplier bound on `L^q(V; S_p(K, H))` [bounds the off-diagonal spectral Schur multiplier](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/SpectralSchur.html#TauCeti.FourierMultiplierBound.exists_schattenGauge_le_and_tendsto_schattenGauge_sum_sum_ite_ne_smul_comp_comp_sub), and the Lipschitz quasicommutator estimate [reduces to finite spectra](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/FunctionalCalculus.html#TauCeti.schattenGauge_cfc_comp_sub_comp_cfc_le_of_schur).

### Roadmap coverage

**Layer 1 is done.** §1.1 has the multiplier calculus and the Clément–Prüss condition. §1.2 now has almost-everywhere convergence of the truncations and the UMD bound for the even Haar convolutions. **Layer 2 is partial.** §2.1 and §2.3 are done, and §2.2 has the real periodic Hilbert transform with the line norm. The density step from adapted polynomials to `Lᵖ`, and with it `β ≤ h²` and the UMD equivalence, were not found. **Layer 3 is partial.** §3.1 is done on the line for the homogeneous signed bands. The inhomogeneous line system, the Whitney-cube estimates in `ℝᵈ`, smooth and periodic Littlewood–Paley (§3.2), and both Mihlin theorems (§§3.3–3.4) were not found, though their ingredients largely exist. **Layer 4 is partial.** §4.1 lacks UMD-target imaginary powers and Seeley interpolation. §4.2 lacks the Schatten Hilbert estimate, the Mihlin and divided-difference Schur bounds and the operator-Lipschitz theorem.

## The frontier

- **The isotropic Mihlin theorem (§3.3)**: per-shape localization, the reciprocal Haar cutoff powers and the Whitney summation all hold. What remains is the duality step on each shape and the final bound `100·8ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ M`.
- **The UMD characterization (§2.2)**: extend the adapted-polynomial martingale-transform bound to adapted `Lᵖ` inputs by density, then read off `β ≤ h²`. With the Layer 1 bound this gives the equivalence.
- **Littlewood–Paley beyond the homogeneous line case (§§3.1–3.2)**: the version with a single low interval, the two-sided Whitney-cube estimates with bound `10·8ᵈ hₓᵈ βₓ`, smooth cutoffs, and the periodic versions. The sharp shell projections and their reconstruction are already available.
- **Operator-Lipschitz estimates (§4.2)**: the problem now reduces to finite spectra. What remains is the divided-difference Schur bound there, together with the Schatten Hilbert estimate. The Mihlin Schur bound waits on §3.3.
- **UMD-target Bessel potentials (§4.1)**: imaginary powers on the closed half-plane and Seeley's interpolation formula. These also wait on §3.3.
