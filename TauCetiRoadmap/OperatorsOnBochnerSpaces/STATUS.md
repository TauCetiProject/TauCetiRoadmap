<!--tauceti-status:v1 {"roadmap":"OperatorsOnBochnerSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the sample-mean identity of §1.4 and the comparison with the signed scalar extension in §1.2","state":"partial"},{"id":"Layer 2","remaining":"necessity of positive majorants (§2.2), L^q and ℓ^q embeddings into Lᵖ (§2.4), the full L∞ adjoint extension (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"Banach-valued Riesz–Thorin, complex interpolation of Bochner spaces, second mean versus K-method and its Bochner isometry","state":"partial"},{"id":"Layer 4","remaining":"the t^(−1/p) weak-not-strong example; the inf_α form of the finite-exponent constant is not established here","state":"partial"},{"id":"Layer 5","remaining":"the regularizing sequence of §5.2, joint density in §5.3, graph-norm approximation in §5.4","state":"partial"},{"id":"Layer 6","remaining":"global W^{k,p}(D; X), the Lipschitz-curve operator correspondence, the K-method identification of W^{s,p}","state":"partial"},{"id":"Layer 7","remaining":"dimension comparison, X/X* duality and torus/lattice identities, the sinc half-period minimum, interpolation of Fourier type","state":"partial"}],"readme_sha":"691eec4f304836dc50ba1ee6d88e36c49da913c4b6207b1144fd603d668b448e","roadmap":"OperatorsOnBochnerSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: OperatorsOnBochnerSpaces

This file documents the status of the OperatorsOnBochnerSpaces roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is formally finished. Relative conditional expectations (Layer 1), the main tensor-extension theorems (Layer 2) and the maximal estimates (Layer 4) are done apart from a few side results. Layers 5, 6 and 7 each have substantial pieces but not their main identifications. Interpolation of Bochner spaces (Layer 3) has definitions and supporting inequalities, but none of its theorems.

### Named results

- **The Marcinkiewicz–Zygmund extension theorem** — every bounded `T : Lᵖ → L^q`, `1 ≤ p, q < ∞`, extends to Hilbert-valued functions with norm at most `max(1, cₚ/c_q)‖T‖`, and with norm exactly `‖T‖` when `p ≤ q`, over [ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_real) or [ℂ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_complex).
- **Tensor extension of positive operators** — for `p < ∞`, a positive operator `Lᵖ(μ) → L^q(ν)` extends to every Banach fibre, dominated pointwise by `T` applied to the norm ([`IsPositiveOnLp.hasTensorExtension`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Basic.html#ContinuousLinearMap.IsPositiveOnLp.hasTensorExtension)). An operator with a positive majorant [extends the same way](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Basic.html#ContinuousLinearMap.hasTensorExtension_of_ae_norm_le).
- **Existence of relative conditional expectations** — on any measure whose trim is σ-finite, every relatively σ-integrable Banach-valued function has a conditional expectation ([`SigmaIntegrable.exists_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Relative.html#TauCeti.SigmaIntegrable.exists_isRelativeCondExp)). It satisfies the usual limit theorems, Jensen, pull-out, tower and independence rules.
- **The weighted maximal theorem** — `‖Mf‖_{Lᵖ(w)} ≤ 3^{n/p} p′ ‖f‖_{Lᵖ(Mw)}` for the uncentred maximal function, `1 < p < ∞` ([`eLpNorm_uncenteredMaximalFunction_withDensity_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/WeightedUncentered.html#TauCeti.eLpNorm_uncenteredMaximalFunction_withDensity_le)). It is obtained from [Marcinkiewicz interpolation with explicit constants](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Marcinkiewicz/Quantitative.html#TauCeti.lintegral_rpow_le_of_le_eLpNormEssSup_of_memLp).
- **The Radon–Nikodým property through Lipschitz curves** — a space has the RNP exactly when its Lipschitz curves are differentiable almost everywhere ([converse](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/LipschitzCurve.html#TauCeti.hasRNP_of_forall_lipschitzWith_ae_differentiableAt), [forward](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/AbsolutelyContinuousCurve.html#LocallyLipschitz.ae_differentiableAt_of_hasRNP)). In such spaces, [bounded difference quotients give weak derivatives](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/WeakDeriv/Translation/RadonNikodym.html#TauCeti.HasRNP.exists_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_smul_sub_le) for `1 < p ≤ ∞`.

### Notable definitions and infrastructure

- **Lions–Peetre second mean** ([`secondMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.html#TauCeti.CompatibleCouple.secondMean)) — the real interpolation norm built from integral representations `x = ∫ u(t) dt/t`. Its [product form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.html#TauCeti.CompatibleCouple.secondMean_eq_iInf_mul) is in place, the input for §3.3 and §7.3.
- **Fourier bounds** ([`FourierBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Basic.html#TauCeti.FourierBound)) — Fourier type as a bounded extension of the Fourier integral from `L¹ ∩ Lᵖ`. It is unique on that core, forces `p ≤ 2`, and holds with constant one for scalars by Hausdorff–Young.
- **Iterated weak derivatives** ([`HasWeakIteratedLineDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/WeakDeriv/Iterated.html#TauCeti.HasWeakIteratedLineDerivOn)) — Banach-valued weak derivatives of any order on open sets, unique almost everywhere and [detected by Schwartz tests](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/WeakDeriv/Iterated.html#TauCeti.hasWeakIteratedLineDerivOn_top_iff_schwartzMap) on the whole space.

### Roadmap coverage

All seven layers are partial.

- **Layer 1:** done except the sample-mean identity of §1.4 and the comparison with StochasticCalculus's signed scalar extension in §1.2.
- **Layer 2:** §§2.1, 2.3 and the first half of §2.4 are done, and so are the Gaussian norm and norm-preserving operator complexification of §2.5. Still missing: necessity of positive majorants (§2.2), the `L^q`/`ℓ^q` embeddings into `Lᵖ` (§2.4) and the full `L∞` adjoint theorem (§2.6), which has only its countable-partition step.
- **Layer 3:** local convergence in measure (§3.1), part of the Clarkson table (§3.2) and the second mean with its product formula (§3.3). There is no Riesz–Thorin theorem, interpolation isometry or K-method comparison.
- **Layer 4:** the quantitative Marcinkiewicz bounds and all of §4.2 are proved. The `t^(−1/p)` example is not visible, and whether the constant between two finite exponents is stated in its `inf_α` form is not established here.
- **Layer 5:** §5.1 is done. §5.2 has the smoothness of `g ∗ u` only. §5.3 has a.e. inversion, injectivity on `L¹` and the convolution formula, but not joint density. §5.4 is absent.
- **Layer 6:** §6.2 is largely done; the Lipschitz-curve–operator correspondence and the reparametrisation are missing. §6.1 has iterated weak derivatives but not the space. §6.3 has the fractional space without its K-method identification.
- **Layer 7:** Fourier bounds, the periodized sinc constant and the [lattice-cube transference estimates](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/LatticeCube.html#TauCeti.eLpNorm_fourier_sum_indicator_cube_le). The dimension comparison, duality, torus/lattice identities and §7.3 are missing.

## The frontier

- **Global `W^{k,p}(D; X)`** — iterated weak derivatives exist. What remains is to assemble the graph space, prove the norm equivalence and identify it with `TauCeti.Wkp` in the scalar case.
- **Second mean versus the K-method** — the C.3.14 comparison, completeness, density of the intersection and the Bochner isometry of §3.3. This unblocks the K-method identification of `W^{s,p}` in §6.3.
- **Fourier type across dimensions and duality** — the bounds `F_d` against `F₁`, equality for `X` and `X*`, and the torus/lattice identities, which the cube estimates now feed. The half-period minimum of the sinc sum is a separate theorem.
- **Riesz–Thorin and complex interpolation for Bochner spaces** — §§3.1–3.2 beyond their preliminaries. This blocks the interpolation of Fourier type in §7.3.
- **Smooth approximation** — the single regularizing sequence of §5.2, joint density in `Lᵖ ∩ 𝓕⁻¹(L¹)` and graph-norm approximation in §5.4.
