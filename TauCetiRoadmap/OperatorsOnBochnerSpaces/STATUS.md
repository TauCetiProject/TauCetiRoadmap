<!--tauceti-status:v1 {"roadmap":"OperatorsOnBochnerSpaces","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8","ts":"2026-12-10T06:51:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"identification with the signed scalar extension of StochasticCalculus via the indicator identities (§1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"reverse inclusion of the complex Bochner isometry and the Clarkson table (§3.2); unequal-exponent comparison and the real Bochner isometry (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the t^(−1/p) weak-not-strong example (§4.1)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"local class W^{k,p}_loc beyond planar domains and the complex-scalar match with Wkp (§6.1)","state":"partial"},{"id":"Layer 7","remaining":"Fourier type of the complex interpolation space, which waits on the reverse Bochner inclusion of §3.2 (§7.3)","state":"partial"}],"readme_sha":"691eec4f304836dc50ba1ee6d88e36c49da913c4b6207b1144fd603d668b448e","roadmap":"OperatorsOnBochnerSpaces","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8"}-->
# Status: OperatorsOnBochnerSpaces

This file documents the status of the OperatorsOnBochnerSpaces roadmap up until `6aee8e6` (2026-12-10T06:51:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Tensor extensions (Layer 2) and smooth approximation (Layer 5) are done. Layers 1, 4 and 6 each lack only side results. The substantive open work is the two Bochner isometries of §§3.2–3.3 and the complex-method case of Fourier-type interpolation in §7.3, which depends on §3.2.

### Named results

- **The Riesz–Thorin theorem for Bochner spaces** — two compatible operators `L^(pⱼ)(μ; X) → L^(qⱼ)(ν; Y)` with complex fibres interpolate to an operator [of norm at most `‖T₀‖^(1−θ) ‖T₁‖^θ`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszThorin/Bochner.html#ContinuousLinearMap.opNorm_rieszThorin_le).
- **The Marcinkiewicz–Zygmund extension theorem** — for `1 ≤ p, q < ∞`, every bounded `T : Lᵖ → L^q` extends to Hilbert-valued functions with norm at most `max(1, cₚ/c_q)‖T‖`, over [ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_real) and [ℂ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_complex).
- **Calderón's complex interpolation of Lebesgue spaces** — on a σ-finite measure space, [`[L^(p₀), L^(p₁)]_θ` is isometric to `Lᵖ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/ToLp.html#TauCeti.CompatibleCouple.lebesgueComplexMethodEquiv) for a fixed complex Banach fibre.
- **Fractional Sobolev spaces as real interpolation spaces** — for `1 ≤ p < ∞` and `0 < s < 1`, [`(Lᵖ, W^(1,p))_(s,p)` is `W^(s,p)`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/RealInterpolation.html#TauCeti.FractionalSobolev.kMethodEquiv) with equivalent norms.
- **The Fourier type of Lebesgue spaces** — an infinite-dimensional `Lʳ` with `r < ∞` has a Fourier bound at `(p, p′)` [exactly when `p ≤ r ≤ p′`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Lebesgue.html#TauCeti.exists_fourierBound_Lp_iff), and an infinite-dimensional `L∞` [only at `p = 1`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Lebesgue.html#TauCeti.exists_fourierBound_Lp_top_iff).

### Notable definitions and infrastructure

- **The Lions–Peetre second mean space** ([`MeanSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/Basic.html#TauCeti.CompatibleCouple.MeanSpace)) — for equal exponents it is [the K-method space with equivalent norms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/KMethod.html#TauCeti.CompatibleCouple.MeanSpace.equivKMethodSpace). It [inherits Fourier bounds](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/SecondMean.html#TauCeti.CompatibleCouple.fourierBound_meanSpace) with constant `A₀^(1−θ) A₁^θ`. It is the carrier for the real Bochner isometry.
- **The Bochner couple** ([`bochnerCouple`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/Bochner.html#TauCeti.CompatibleCouple.bochnerCouple)) — `(L^(p₀)(μ; X₀), L^(p₁)(μ; X₁))` placed inside `L¹ + L∞` of the fibre sum. This is the common setting for §§3.2, 3.3 and 7.3.
- **Coordinates on `W^(k,p)(Ω; X)`** ([`SobolevCoordinateSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/CoordinateNorm.html#TauCeti.SobolevCoordinateSpace)) — this norms the Sobolev space by its weak partial derivatives. At `p = 2` it identifies `W^(k,2)` with [a closed subspace of an `ℓ²` product of `L²` spaces](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/Hilbert.html#TauCeti.sobolevGraphL2CoordinatesEquiv).

### Roadmap coverage

- **Done: Layers 2 and 5.** This includes every isometric `L^q`-into-`Lᵖ` embedding, Gaussian complexification and the `L∞` adjoint counterexample.
- **Partial, side results missing: Layers 1, 4 and 6.** Layer 1 lacks the identification with StochasticCalculus's signed scalar extension (§1.2). Layer 4 lacks the `t^(−1/p)` weak-not-strong example (§4.1). Layer 6 has §§6.2–6.3. In §6.1, the local class `W^(k,p)_loc` is now characterised at every order, but only on planar domains. The complex-scalar match with `Wkp` is not established here.
- **Partial, substantive gaps: Layers 3 and 7.** §3.1 is done. §3.2 has the fixed-fibre Lebesgue case, one inclusion of the Bochner isometry, and dense intersection-valued simple functions. §3.3 has the equal-exponent comparison. For unequal exponents it has only the bound of the second mean by the K-method norm when `p₁ = ∞`. §§7.1–7.2 are done. In §7.3 the Lebesgue-space limits and the second-mean case are proved, and the complex-method case remains.

## The frontier

- **The reverse Bochner inclusion (§3.2)** — prove `[L^(p₀)(X₀), L^(p₁)(X₁)]_θ ⊆ L^(p_θ)([X₀, X₁]_θ)` with norm at most one. [Density of intersection-valued simple functions](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/SimpleCore.html#TauCeti.CompatibleCouple.ComplexMethodSpace.dense_simpleFunc_inter) and the [contractive cell-averaging projection](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/CellAverage.html#TauCeti.cellAverageLp) are in place. What remains is the weighted finite-sequence step and the norm identity on simple functions. The Clarkson table is also incomplete.
- **Fourier type of the complex interpolation space (§7.3)** — this needs the `A₀^(1−θ) A₁^θ` bound for `[X₀, X₁]_θ`, and it is blocked on the item above.
- **Unequal exponents and the real Bochner isometry (§3.3)** — prove the reverse comparison and general `p₁` beyond the [`p₁ = ∞` bound](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/ExponentialPartition.html#TauCeti.CompatibleCouple.secondMean_top_le_four_mul_exp_one_mul_kMethodENorm). Then prove `(L^(p₀)(X₀), L^(p₁)(X₁))_(θ,p₀,p₁) ≃ L^(p_θ)((X₀, X₁)_(θ,p₀,p₁))`.
- **Remaining Sobolev identifications (§6.1)** — characterise the local class through relatively compact subdomains beyond planar domains, and match complex-valued functions with `Wkp` through their real and imaginary parts.
- **Small closers** — the `t^(−1/p)` example (§4.1) and the StochasticCalculus identification (§1.2).
