<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rademacher-bound calculus; p=1 measure-algebra isometry; Schatten level-one identification; the 2β⁻β⁺ principal-value bound","state":"partial"},{"id":"Layer 2","remaining":"operator-valued restriction and liminf transference; β ≤ h² and the UMD equivalence; Riesz upper bound hₓ and second-derivative estimate","state":"partial"},{"id":"Layer 3","remaining":"all estimates: sharp and smooth Littlewood–Paley, Mihlin, periodic multipliers (only reciprocal cutoff and Whitney geometry landed)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are largely in place wherever the target space does not matter: the operator-valued multiplier calculus, the line and periodic Hilbert transforms, and the lower Riesz bound. The first estimate in terms of randomized martingale constants, for the Petermichl shift, has landed. The UMD bound for the Hilbert transform, the UMD characterization and the Littlewood–Paley and Mihlin theorems are still ahead, and Layer 4 has not begun.

### Named results

- **The periodic Hilbert transform and Fourier partial sums** — for any Banach target and finite exponent, a bounded periodic Hilbert transform exists exactly when the symmetric partial sums are uniformly bounded, and exactly when they converge in norm for every input, with explicit constants both ways ([`exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Extension.html#TauCeti.exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM)).
- **The principal value is the multiplier `−i sgn ξ`** — for any Banach target, the truncations `π⁻¹∫_{ε<|t|<R} f(x−t) dt/t` of inverse transforms of integrable data converge to the Hilbert multiplier, with the two cutoffs independent ([`tendstoUniformly_integral_hilbertKernel_fourierInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/PrincipalValue.html#TauCeti.tendstoUniformly_integral_hilbertKernel_fourierInv)).
- **The Petermichl shift bound** — on Bochner `Lᵖ` of the unit interval, `p ≥ 1` finite, the Petermichl shift of a mean-zero input converges unconditionally. Its norm is at most the product of the lower and upper real-sign randomized constants times the input norm ([`norm_tsum_petermichlTermLp_haarCoeff_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Convergence.html#TauCeti.unitInterval.norm_tsum_petermichlTermLp_haarCoeff_le)).
- **Riesz symbols as averaged Hilbert symbols** — the Riesz symbol in direction `v` is the spherical average of directional Hilbert symbols against a weight of total variation `‖v‖` ([`integral_inner_div_sphereAbsMean_smul_directionalHilbertSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Rotations.html#TauCeti.integral_inner_div_sphereAbsMean_smul_directionalHilbertSymbol)).
- **The lower Riesz bound** — for arbitrary complex Banach fibres, the line Hilbert norm is at most every unit-direction Riesz norm ([`fourierMultiplierNorm_hilbert_le_riesz`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/NormLowerBound.html#TauCeti.fourierMultiplierNorm_hilbert_le_riesz)), and that in turn is at most the regularized Riesz norm.

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound and may be `∞`. It is complete, lower semicontinuous, and invariant under modulation and linear isometries. [Integrated symbol families](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Integral.html#TauCeti.FourierMultiplierBound.integral) inherit averaged bounds.
- **Random grids and Haar-shift averaging** — [`randomDyadicOffset`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/RandomGrid.html#TauCeti.randomDyadicOffset) parameterizes translated grids. Averaging one Haar-shift generation over translations [is convolution with its correlation kernel](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/GenerationAverage.html#TauCeti.integral_haarShiftGeneration).
- **Dyadic Whitney cubes** — cubic frequency shells and their decomposition into [`2ᵈ(2ᵈ−1)` shapes](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Whitney.html#TauCeti.card_dyadicWhitneyShapes) up to dilation. Each shape has a coordinate separated from zero, as §3.1 and §3.3 require.

### Roadmap coverage

**Layer 1 is partial.** The §1.1 multiplier calculus is proved, including the measure-convolution bound and the Steinhaus form of Clément–Prüss necessity. Searches found no Rademacher-bound calculus, no `p = 1` measure-algebra isometry and no Schatten level-one identification. In §1.2 the Petermichl normalization, the truncation errors, random grids, generation averaging, `log 2` scale averaging and the Petermichl shift bound on `[0,1)` are in place. The bound `2βₓ⁻βₓ⁺` for the principal value was not found.

**Layer 2 is partial.** The line and periodic parts of §2.2 are done, and fast frequency separation on products of circles has landed for continuous inputs. Still missing: `β ≤ h²`, the equality of the three Hilbert norms, and the UMD equivalence. Of §2.1 there is periodic averaging for continuous inputs and Schwartz-symbol transference. The operator-valued restriction bound and the reverse liminf bound were not found. In §2.3 the lower bound, the dimension lift and the spherical-average representation are proved. The upper bound `hₓ` and the weak second-derivative estimate are not stated.

**Layer 3 is partial only in its preliminaries:** the reciprocal Haar cutoff bound below nine and the Whitney geometry. No Littlewood–Paley, Mihlin or periodic multiplier estimate has landed. **Layer 4 is untouched.**

## The frontier

- **Riesz upper bound (§2.3)** — the spherical average, integrated multiplier bounds and rotation invariance still have to be combined into `‖R_v‖ ≤ hₓ` at `λ = 0`. The dimension lift then gives `λ > 0`. After that comes `‖D_w D_v f‖ₚ ≤ hₓ²‖v‖‖w‖‖Δf‖ₚ`.
- **The UMD bound for the Hilbert transform (§1.2)** — carry the Petermichl shift bound from `[0,1)` to random grids on the line and combine it with scale averaging and the truncation limits to get `hₓ ≤ 2βₓ⁻βₓ⁺`.
- **The UMD characterization (§2.2)** — use frequency separation to transfer signed sums of coordinate Hilbert transforms to one periodic transform, extend by density to `Lᵖ`, and conclude `β ≤ h²`. Identifying the three norms also needs §2.1.
- **Transference (§2.1)** — restrict operator-valued Euclidean multipliers to `ℤᵈ` at Lebesgue points, and prove the reverse liminf bound along shrinking meshes.
- **Rademacher bounds and sharp Littlewood–Paley (§1.1, §3.1)** — the named Rademacher bound with its sum, product and convex-hull rules, then the rectangular projections on Whitney cubes.
