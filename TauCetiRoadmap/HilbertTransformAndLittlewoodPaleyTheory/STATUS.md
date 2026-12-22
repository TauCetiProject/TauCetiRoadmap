<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"a.e. convergence of UMD principal-value truncations; line randomized even-kernel dyadic bound by βₓ⁺ needed in §3.1","state":"partial"},{"id":"Layer 2","remaining":"density of the signed coordinate Hilbert inequality to Lᵖ, β ≤ h², and the UMD equivalence","state":"partial"},{"id":"Layer 3","remaining":"all main estimates: sharp, smooth and periodic Littlewood–Paley; isotropic and periodic Mihlin theorems","state":"partial"},{"id":"Layer 4","remaining":"UMD-target imaginary powers and Seeley interpolation; Schatten Hilbert estimate, Mihlin and divided-difference Schur bounds, operator-Lipschitz","state":"partial"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's summit, the bound `hₓ ≤ 2βₓ⁻βₓ⁺`, is proved. Layer 2 is done apart from the converse `β ≤ h²` and the UMD characterization. Layer 3 has the Mihlin class, its calculus and many ingredients, but no Littlewood–Paley or Mihlin estimate. Layer 4 has the Sobolev identification `W^{k,p} = H^{k,p}` and the first Schatten transference steps, but no interpolation or operator-Lipschitz result.

### Named results

- **The UMD bound for the Hilbert transform** — on Bochner `Lᵖ(ℝ; X)`, for every complex Banach space and finite `p ≥ 1`, the Hilbert multiplier is bounded by twice the product of the lower and upper real-sign randomized martingale constants ([`fourierMultiplierBound_hilbert_two_mul_of_randomBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/UMDBound.html#TauCeti.fourierMultiplierBound_hilbert_two_mul_of_randomBound)). The truncations converge to it in norm, and the bound also holds on real spaces.
- **Riesz transforms have the Hilbert norm** — every unit-direction Riesz multiplier, regularized or not, has exactly the norm of the line Hilbert multiplier ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)).
- **Periodic and line Hilbert norms agree** — every periodic Hilbert realization has operator norm equal to the line Hilbert multiplier norm ([`enorm_eq_fourierMultiplierNorm_of_periodicHilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Transference.html#ContinuousLinearMap.enorm_eq_fourierMultiplierNorm_of_periodicHilbert)).
- **Transference for homogeneous symbols** — for `1 < p < ∞`, a degree-zero homogeneous symbol has the same admissible bounds on `ℝᵈ` and on the torus ([`fourierMultiplierBound_iff_forall_eLpNorm_sum_mFourier_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Homogeneous.html#TauCeti.fourierMultiplierBound_iff_forall_eLpNorm_sum_mFourier_smul_le)).
- **`W^{k,p} = H^{k,p}` for Banach targets** — if the line Hilbert transform is bounded on `Lᵖ(ℝ; X)`, the weak Sobolev space and the Bessel-potential space of every integer order have the same members ([`memWkp_iff_memSobolev_of_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/NormEquivalence/Banach.html#TauCeti.memWkp_iff_memSobolev_of_hilbert)).

### Notable definitions and infrastructure

- **The isotropic Mihlin bound** [`MihlinBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Mihlin.html#TauCeti.MihlinBound) measures operator-valued symbols on Whitney cubes by Rademacher bounds of their weighted mixed derivatives, with jumps allowed across cube faces. It is stable under sums, composition, dilation and reflection, and it is ready to serve as the hypothesis of the Mihlin theorem.
- **Rademacher `p`-bounds** [`RadBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/SteinhausSum/Basic.html#TauCeti.RadBound) are tested with Steinhaus phases. Rademacher-bounded coefficients can now follow interval and rectangular projections.
- **Spectral Schur transference**: a Fourier multiplier bound on `L^q(V; S_p(K, H))` [bounds the off-diagonal spectral Schur multiplier](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Schatten/SpectralSchur.html#TauCeti.FourierMultiplierBound.exists_schattenGauge_le_and_tendsto_schattenGauge_sum_sum_ite_ne_smul_comp_comp_sub) of two countable resolutions with factor two.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done, including the `p = 1` measure algebra and the Schatten level-one identification. In §1.2, `hₓ ≤ 2βₓ⁻βₓ⁺` and norm convergence of the truncations are proved. Searches found no almost-everywhere convergence of the truncations on UMD targets and no randomized line bound by `βₓ⁺` for the even kernel.

**Layer 2 is partial.** §2.1 is done, including the restriction to `ℤᵈ`, the homogeneous norm equality and general lattices. §2.3 is done. In §2.2, the line and periodic theory and the equality of the Hilbert norms are proved. Searches found no density step, no `β ≤ h²` and no UMD equivalence.

**Layer 3 is partial, in ingredients only.** It has sharp dyadic reconstruction, the converse from an upper Littlewood–Paley bound to UMD, the Mihlin class and face expansion, the hat-extension bound `M ≤ 2ᵈD` and the reciprocal cutoff bounds. None of the sharp, smooth or periodic Littlewood–Paley estimates or the isotropic or periodic Mihlin theorems was found.

**Layer 4 is partial.** In §4.1, `W^{k,p} = H^{k,p}`, its converse to Hilbert and Riesz bounds, Bessel-potential duality and the line equivalence are proved. UMD-target imaginary powers and Seeley interpolation were not found. In §4.2, spectral Schur transference, weighted pinching, the polynomial quasicommutator limit and Bernstein approximation are in place. The Schatten Hilbert estimate, the Mihlin and divided-difference Schur bounds and the operator-Lipschitz theorem were not found.

## The frontier

- **The UMD characterization (§2.2)**: extend the signed coordinate Hilbert inequality from adapted mean-zero polynomials to adapted `Lᵖ` by density, then deduce `β ≤ h²`. With `hₓ ≤ 2βₓ⁻βₓ⁺`, this gives the equivalence.
- **Sharp Littlewood–Paley (§3.1)**: reconstruction, randomized projection bounds and the reciprocal cutoff at `9C` are in place. What remains is the randomized line bound for the even Haar kernel and the two-sided estimate with `C = 40hₓβₓ`.
- **The isotropic Mihlin theorem (§3.3)**: the class, face expansion and per-shape profile bound are proved, but the multiplier-norm bound `100·8ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ M` is not stated. The periodic theorems of §3.4 then follow from the hat-extension bound and restriction.
- **Seeley interpolation (§4.1)**: Mihlin bounds for the bracket powers are proved. Their boundedness on UMD targets waits on §3.3.
- **Operator-Lipschitz estimates (§4.2)**: Cotlar's dyadic bound holds for Hilbert-space values, but the Schatten Hilbert estimate is still needed. So are the Mihlin Schur bound, which waits on §3.3, and the divided-difference Schur bound.
