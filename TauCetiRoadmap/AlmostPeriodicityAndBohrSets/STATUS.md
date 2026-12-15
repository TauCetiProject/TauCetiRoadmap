<!--tauceti-status:v1 {"roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"mconvolution, Young's inequalities, energy of measures and the finite-set transfer","state":"untouched"},{"id":"Layer 1","remaining":"the sampling estimate 1.2, which needs Layer 0's convolution","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"75103b87b73a3646f9f5e69b2a9a0fa5987d0f6dfe73f6fd6de25d19f7778281","roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: AlmostPeriodicityAndBohrSets

This file documents the status of the AlmostPeriodicityAndBohrSets roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's moment inequalities are in: Khintchine and Marcinkiewicz–Zygmund for even moments, with the roadmap's constants. Only the sampling estimate of 1.2 is missing from that layer, and it waits on Layer 0's convolution. Nothing has begun in Layer 0, in the Croot–Sisask lemma and the rest of the quantitative side, or in the almost periodic theory of Layers 8–11.

### Named results

- **Khintchine's inequality for even moments**: for independent random signs εᵢ and vectors zᵢ in a real inner product space, 𝔼‖Σ εᵢzᵢ‖^{2m} ≤ mᵐ(Σ ‖zᵢ‖²)ᵐ. Complex scalars are a special case. ([`integral_norm_sum_smul_pow_le_pow_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_pow_mul))
- **Khintchine with the Gaussian constant**: the same bound with mᵐ replaced by the Gaussian moment (2m − 1)‼. ([`integral_norm_sum_smul_pow_le_doubleFactorial_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_doubleFactorial_mul))
- **The Marcinkiewicz–Zygmund inequality**: for independent mean-zero random vectors with finite 2m-th moments, 𝔼‖Σ Xᵢ‖^{2m} ≤ (4m)ᵐ 𝔼(Σ ‖Xᵢ‖²)ᵐ, obtained from Khintchine by symmetrisation. A version for the coordinates of a product measure is the form that sampling will use. ([`integral_norm_sum_pow_le_pow_mul_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/MarcinkiewiczZygmund.html#TauCeti.Probability.integral_norm_sum_pow_le_pow_mul_integral), [`integral_norm_sum_pow_le_pow_mul_integral_pi`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/MarcinkiewiczZygmund.html#TauCeti.Probability.integral_norm_sum_pow_le_pow_mul_integral_pi))
- **The second-moment identity for Rademacher sums**: 𝔼‖Σ εᵢvᵢ‖² = Σ ‖vᵢ‖², needing only pairwise independent signs. This is the equality case m = 1. ([`integral_norm_sum_smul_sq_eq_sum_norm_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/SecondMoment.html#TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq))

### Notable definitions and infrastructure

- **Coordinate swaps between independent samples.** Exchanging any chosen set of coordinates between two independent draws from a product measure preserves their joint law ([`measurePreserving_swapCoordsEquiv`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi/SwapCoords.html#TauCeti.measurePreserving_swapCoordsEquiv)). This is the step that inserts random signs into a sum of differences, and it applies directly to the product-of-copies sampling of 1.2.
- **Desymmetrisation for laws.** For convex Φ, 𝔼Φ(Σ xᵢ) ≤ 𝔼Φ(Σ (xᵢ − yᵢ)) when y is an independent centred copy ([`integral_comp_sum_le_integral_comp_sum_sub_prod`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Symmetrization.html#ConvexOn.integral_comp_sum_le_integral_comp_sum_sub_prod)).

### Roadmap coverage

Layer 1 is partial. Its section 1.1 (Khintchine and Marcinkiewicz–Zygmund) is done, and only the sampling estimate 1.2 remains. Layer 0 is untouched. The tree has no function convolution `mconvolution` for a bi-invariant measure, no `mulEnergy` and no finite-set transfer, although Young's inequality for additive convolutions ([`eLpNorm_convolution_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convolution/Young.html#MeasureTheory.eLpNorm_convolution_le)) exists for the commutative case. Layers 2–7 are untouched: Croot–Sisask, Ruzsa calculus and Balog–Szemerédi–Gowers for measures, unitary Bohr sets and non-abelian Bogolyubov, Chang's lemma and quasi-polynomial Bogolyubov–Ruzsa, regular Bohr sets, coset progressions and Freiman–Ruzsa. The classical Bogolyubov lemma in finite abelian groups is in the tree ([`exists_bohr_subset_add_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Bogolyubov.html#Finset.exists_bohr_subset_add_sub)), but it comes from a supplier roadmap and is not this roadmap's target. Layers 8–11 are untouched: almost periodic and weakly almost periodic functions, the compactifications, the invariant mean and qualitative Bogolyubov.

## The frontier

- **Convolution on a bi-invariant measured group (Layer 0).** Everything here remains: the definition `mconvolution`, the translation and transfer identities, Young's inequality in both forms, energy, and agreement with Mathlib's convolutions. This is now the main blocker, because both 1.2 and Layer 2 need it.
- **The sampling estimate (1.2).** The bound 𝔼‖(1/k) Σ L_{aᵢ} f − μ_A ⋆ f‖_{2m}^{2m} ≤ (16m/k)ᵐ ‖f‖_{2m}^{2m} remains. The product-measure form of Marcinkiewicz–Zygmund is ready for it. It is blocked only on Layer 0.
- **The Croot–Sisask lemma (Layer 2).** This is the roadmap's first headline. It needs 1.2 and Layer 0.
- **Ruzsa calculus and Balog–Szemerédi–Gowers for measures (Layer 3).** This needs only Layer 0's convolution and energy, so it can proceed alongside Layer 2.
- **Almost periodic functions and the Bohr compactification (Layer 8).** This is independent of Layers 0–3 but uses Layer 4's unitary Bohr sets. Neither has started.
