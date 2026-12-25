<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"a.e. convergence of UMD Hilbert truncations; randomized βₓ⁺ line bound for the even-kernel dyadic convolutions needed in §3.1","state":"partial"},{"id":"Layer 2","remaining":"density of the adapted-polynomial martingale-transform bound to Lᵖ, hence β ≤ h², and the UMD equivalence","state":"partial"},{"id":"Layer 3","remaining":"all main estimates: sharp, smooth and periodic Littlewood–Paley; the isotropic and periodic Mihlin theorems","state":"partial"},{"id":"Layer 4","remaining":"UMD-target imaginary powers and Seeley interpolation; Schatten Hilbert estimate, Mihlin and divided-difference Schur bounds, operator-Lipschitz","state":"partial"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's summit, the bound `hₓ ≤ 2βₓ⁻βₓ⁺`, is proved. Layer 2 is done except for the step from adapted polynomials to `β ≤ h²` and the UMD characterization. Layer 3 has the Mihlin class and its per-shape localization, but no Littlewood–Paley or Mihlin estimate. Layer 4 has `W^{k,p} = H^{k,p}` and the outer steps of the Schatten argument, but no UMD-target interpolation or operator-Lipschitz bound.

### Named results

- **The UMD bound for the Hilbert transform**: on Bochner `Lᵖ(ℝ; X)`, the Hilbert multiplier is bounded by twice the product of the lower and upper real-sign randomized martingale constants ([`fourierMultiplierBound_hilbert_two_mul_of_randomBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/UMDBound.html#TauCeti.fourierMultiplierBound_hilbert_two_mul_of_randomBound)).
- **Martingale transforms from the Hilbert transform**: a bound `C` for the line Hilbert multiplier bounds sign changes of the stages of adapted trigonometric polynomials on `𝕋ᵈ` by `C²`. ([`FourierMultiplierBound.eLpNorm_sum_mFourier_smul_units_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Adapted.html#TauCeti.FourierMultiplierBound.eLpNorm_sum_mFourier_smul_units_smul_le)).
- **Riesz transforms have the Hilbert norm**: every unit-direction Riesz multiplier, regularized or not, has the line Hilbert norm ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)).
- **Weak second derivatives from the Laplacian**: on real targets, a Hilbert transform with a realization on the Gaussian complexification bounds `D_w D_v f` by `‖H‖²‖v‖‖w‖‖Δf‖ₚ` ([`exists_hasWeakIteratedLineDerivOn_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/WeakDerivatives.html#ContinuousLinearMap.exists_hasWeakIteratedLineDerivOn_of_hilbert)).
- **`W^{k,p} = H^{k,p}` for Banach targets**: if the line Hilbert transform is bounded on `Lᵖ(ℝ; X)`, the weak Sobolev and Bessel-potential spaces of every integer order have the same members ([`memWkp_iff_memSobolev_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/Banach.html#TauCeti.memWkp_iff_memSobolev_of_hilbert)).

### Notable definitions and infrastructure

- **The isotropic Mihlin bound** [`MihlinBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin.html#TauCeti.MihlinBound) measures operator-valued symbols on Whitney cubes by Rademacher bounds of their weighted mixed derivatives, and it allows jumps across faces. On the dilates of each Whitney shape it now absorbs [inverse Haar cutoff powers at cost `9^(a+1)`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/WhitneyCutoff.html#TauCeti.MihlinBound.randomized_whitney_cutoff_inv_fourier_shiftCorrelation_haarStep_pow_le).
- **Maximal Haar shifts on random grids**: a [two-cutoff maximal inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Grid/Maximal.html#TauCeti.eLpNorm_iSup_eNorm_sum_randomHaarShiftGeneration_le) gives convergence in `Lᵖ` and almost everywhere. This holds for single grids and [under any probability on dilation–grid pairs](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Grid/Convergence.html#TauCeti.exists_tendsto_eLpNorm_ae_tendsto_sum_randomHaarShiftGeneration_dilation).
- **Spectral Schur transference**: a Fourier multiplier bound on `L^q(V; S_p(K, H))` [bounds the off-diagonal spectral Schur multiplier](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/SpectralSchur.html#TauCeti.FourierMultiplierBound.exists_schattenGauge_le_and_tendsto_schattenGauge_sum_sum_ite_ne_smul_comp_comp_sub) of two countable resolutions, with factor two.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done. §1.2 has `hₓ ≤ 2βₓ⁻βₓ⁺`, norm convergence of the truncations, convergence of Haar shifts and dyadic convolution sums, and uniform almost-everywhere vanishing of small-scale averages for kernels of integral zero. Not found: almost-everywhere convergence of the Hilbert truncations on UMD targets, and the randomized `βₓ⁺` bound for the even kernel.

**Layer 2 is partial.** §2.1 is done, including [transference along any full-rank lattice](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Lattice.html#Module.Basis.fourierMultiplierBound_iff_forall_eLpNorm_sum_latticeFourier_smul_le_of_sphereAverage). §2.3 is done, on real targets as well as complex ones. Most of §2.2 is proved: the line and periodic theory, the equality of the Hilbert norms and the adapted-polynomial bound. Not found: the density step, `β ≤ h²` and the UMD equivalence.

**Layer 3 is partial, in ingredients only.** It has sharp dyadic reconstruction, the converse from an upper Littlewood–Paley bound to UMD, the reciprocal Haar cutoff, the Mihlin class with gluing and per-shape cutoff powers, the hat-extension bound `M ≤ 2ᵈD` and the lattice-dilation lemmas for dyadic shells. No sharp, smooth or periodic Littlewood–Paley estimate was found, and neither was the isotropic or the periodic Mihlin theorem.

**Layer 4 is partial.** §4.1 has `W^{k,p} = H^{k,p}` with its isomorphism, the converse to Hilbert and Riesz bounds, Bessel-potential duality and the line equivalence. UMD-target imaginary powers and Seeley interpolation were not found. §4.2 has spectral Schur transference, pinching, the quasicommutator limit, and the [passage from polynomials to Lipschitz functions](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/FunctionalCalculus.html#TauCeti.schattenGauge_cfc_comp_sub_comp_cfc_le_of_polynomial). Not found: the Schatten Hilbert estimate, the Mihlin and divided-difference Schur bounds, and the operator-Lipschitz theorem.

## The frontier

- **The UMD characterization (§2.2)**: extend the adapted-polynomial martingale-transform bound to adapted `Lᵖ` inputs by density, then read off `β ≤ h²`. With `hₓ ≤ 2βₓ⁻βₓ⁺`, this gives the equivalence.
- **The isotropic Mihlin theorem (§3.3)**: localization and the cutoff powers at `9^(a+1)` hold on every Whitney shape. What remains is to sum over the `2ᵈ(2ᵈ−1)` shapes with duality and state the bound `100·8ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ M`. §3.4 then follows by hat extension and restriction.
- **Sharp Littlewood–Paley (§3.1)**: reconstruction, randomized projection bounds and the reciprocal cutoff at `9C` are in place. Still missing are the randomized line bound for the even Haar kernel and the two-sided estimate with `C = 40hₓβₓ`.
- **Almost-everywhere Hilbert truncations (§1.2)**: the truncation errors vanish almost everywhere and the truncations converge in norm, but almost-everywhere convergence on UMD targets is not yet stated.
- **Operator-Lipschitz estimates (§4.2)**: the reduction to polynomials is done. Still needed are the Schatten Hilbert estimate, the divided-difference Schur bound and the Mihlin Schur bound. The last of these waits on §3.3.
