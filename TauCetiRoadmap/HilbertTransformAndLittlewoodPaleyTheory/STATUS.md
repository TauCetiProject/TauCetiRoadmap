<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"p=1 measure-algebra identification; Schatten level-one identification; the Hilbert bound 2βₓ⁻βₓ⁺ via random grids","state":"partial"},{"id":"Layer 2","remaining":"density and β ≤ h², UMD equivalence; operator-valued restriction and liminf transference; real-target Riesz norm and weak second derivatives","state":"partial"},{"id":"Layer 3","remaining":"all estimates: sharp and smooth Littlewood–Paley, Mihlin, periodic multipliers (only cutoffs, Whitney geometry and projection bounds landed)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The parts of Layers 1 and 2 that hold for every Banach target are largely in place. This includes the operator-valued multiplier calculus with Rademacher bounds, the line and periodic Hilbert transforms, and now the equality of Riesz and Hilbert norms. The randomized Haar-shift estimates are proved; the UMD bound for the Hilbert transform and the UMD characterization are not. Layer 3 has only preliminaries, and Layer 4 has not begun.

### Named results

- **Riesz transforms have the Hilbert norm**: on any complex Banach fibre, every unit-direction Riesz multiplier has exactly the line Hilbert multiplier norm, with or without a nonnegative regularization, by the method of rotations ([`fourierMultiplierNorm_regularizedRiesz_eq_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Lp.html#TauCeti.fourierMultiplierNorm_regularizedRiesz_eq_hilbert)).
- **The periodic Hilbert transform and Fourier partial sums**: for any Banach target and finite exponent, a bounded periodic Hilbert transform exists exactly when the symmetric partial sums are uniformly bounded, and exactly when they converge in norm, with explicit constants ([`exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Extension.html#TauCeti.exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM)).
- **The principal value is the multiplier `−i sgn ξ`**: for any Banach target, the truncations `π⁻¹∫_{ε<|t|<R} f(x−t) dt/t` converge to the Hilbert multiplier, with the two cutoffs independent ([`tendstoUniformly_integral_hilbertKernel_fourierInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/PrincipalValue.html#TauCeti.tendstoUniformly_integral_hilbertKernel_fourierInv)).
- **The Haar block-shift bound**: on Bochner `Lᵖ` of the unit interval, a Haar shift with bounded generators at any fixed descendant depth converges unconditionally on mean-zero inputs. Its norm is at most `βₓ⁻βₓ⁺`, independently of the depth ([`norm_tsum_haarBlockShiftTermLp_haarCoeff_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Convergence.html#TauCeti.unitInterval.norm_tsum_haarBlockShiftTermLp_haarCoeff_le)).
- **Rectangular projections**: every rectangular frequency projection in `ℝᵈ` has multiplier norm at most `hₓᵈ`, since it is an alternating sum of translated tensor Hilbert symbols ([`fourierMultiplierNorm_rectangleProjectionSymbol_le_hilbert_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Rectangle.html#TauCeti.fourierMultiplierNorm_rectangleProjectionSymbol_le_hilbert_pow)).

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound, allowing `∞`. It is complete, lower semicontinuous and invariant under modulation and affine changes of frequency, which the transfer arguments use.
- **Rademacher `p`-bounds** [`RadBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/SteinhausSum/Basic.html#TauCeti.RadBound) are tested with Steinhaus phases. They obey the singleton, sum and product rules and pass to [closed absolutely convex hulls](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/SteinhausSum/Basic.html#TauCeti.radBound_of_closedAbsConvexHull_image), the form Mihlin's theorem needs.
- **Random grids and Haar-shift averaging**: [`randomDyadicOffset`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/RandomGrid.html#TauCeti.randomDyadicOffset) parameterizes translated grids, and averaging one shift generation over them [is convolution with its correlation kernel](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/GenerationAverage.html#TauCeti.integral_haarShiftGeneration).

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done apart from its `p = 1` and Schatten clauses. It has the multiplier calculus, the measure-convolution bound, Steinhaus-form Clément–Prüss necessity and the Rademacher-bound calculus. At `p = 1` the scalar multiplier norm is [independent of the Banach fibre](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/ScalarL1.html#TauCeti.fourierMultiplierNorm_one_scalar). Searches found neither its identification with the measure algebra nor the Schatten level-one identification. In §1.2, the Haar block shifts, a.e. convergence of the Petermichl shift, random grids, generation and `log 2` scale averaging and the truncation limits are all proved. A Hilbert bound follows from a [dyadic Petermichl convolution criterion](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/HilbertBound.html#TauCeti.fourierMultiplierBound_hilbert_of_petermichl_dyadic_sum_le), but the bound `2βₓ⁻βₓ⁺` itself was not found.

**Layer 2 is partial.** The line and periodic parts of §2.2 are done. Frequency separation bounds signed coordinate Hilbert sums on adapted mean-zero polynomials. Density to `Lᵖ`, `β ≤ h²`, the equality of the three Hilbert norms and the UMD equivalence were not found. §2.1 has periodic averaging for continuous inputs and Schwartz-symbol transference, but not the operator-valued restriction bound or the reverse liminf bound. In §2.3 the norm equality is proved over complex fibres. Searches found no real-target version and no weak second-derivative estimate.

**Layer 3 is partial only in its preliminaries.** These are the reciprocal Haar cutoff below nine, the Whitney geometry, the rectangular projection bound and randomized interval projections. No Littlewood–Paley, Mihlin or periodic multiplier estimate has landed. **Layer 4 is untouched.**

## The frontier

- **The UMD bound for the Hilbert transform (§1.2)**: derive the dyadic Petermichl convolution criterion from the Haar shift bound by averaging over random grids. This gives `hₓ ≤ 2βₓ⁻βₓ⁺` and the randomized estimate for the even kernel that §3.1 needs.
- **The UMD characterization (§2.2)**: extend the signed coordinate Hilbert inequality from polynomials to adapted mean-zero `Lᵖ` by density, then conclude `β ≤ h²`. Identifying the three Hilbert norms also needs §2.1.
- **Second derivatives and real targets (§2.3)**: now that `‖R_v‖ = hₓ`, prove `‖D_w D_v f‖ₚ ≤ hₓ²‖v‖‖w‖‖Δf‖ₚ` for weak derivatives, and transfer the norm equality to real Banach targets by Gaussian complexification.
- **Sharp Littlewood–Paley on the line (§3.1)**: combine the randomized interval projections with the even Haar convolution to get the two-sided estimate with `C = 40hₓβₓ`, then use the rectangular projections on Whitney cubes in `ℝᵈ`. This waits on the even-kernel estimate above.
- **Transference (§2.1)**: restrict operator-valued Euclidean multipliers to `ℤᵈ` at Lebesgue points, and prove the reverse liminf bound along shrinking meshes.
