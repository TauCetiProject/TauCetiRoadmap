<!--tauceti-status:v1 {"roadmap":"OperatorsOnBochnerSpaces","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison in §1.2 with the signed scalar extension of StochasticCalculus","state":"partial"},{"id":"Layer 2","remaining":"stable embeddings of L^q and ℓ^q into Lᵖ for p \u003c q \u003c 2 (§2.4) and the full L∞ adjoint extension (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"Banach-valued Riesz–Thorin, complex interpolation of Bochner spaces, second mean versus K-method and its Bochner isometry","state":"partial"},{"id":"Layer 4","remaining":"the t^(−1/p) weak-not-strong example; the inf_α form of the finite-exponent constant is not established here","state":"partial"},{"id":"Layer 5","remaining":"the regularizing sequence of §5.2, joint density in §5.3, graph-norm approximation in §5.4","state":"partial"},{"id":"Layer 6","remaining":"global W^{k,p}(D; X) and the K-method identification of W^{s,p}","state":"partial"},{"id":"Layer 7","remaining":"dimension comparison, torus/lattice identities and transference bounds, the sinc half-period minimum, interpolation of Fourier type","state":"partial"}],"readme_sha":"691eec4f304836dc50ba1ee6d88e36c49da913c4b6207b1144fd603d668b448e","roadmap":"OperatorsOnBochnerSpaces","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: OperatorsOnBochnerSpaces

This file documents the status of the OperatorsOnBochnerSpaces roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is formally finished. Layers 1 and 4 are done apart from side results, Layer 2 lacks only the stable embeddings and the full `L∞` adjoint theorem, and the difference-quotient section of Layer 6 is essentially complete. Layers 5–7 lack their main identifications, and interpolation of Bochner spaces (Layer 3) has none of its theorems yet.

### Named results

- **The Marcinkiewicz–Zygmund extension theorem**: for `1 ≤ p, q < ∞`, every bounded `T : Lᵖ → L^q` extends to Hilbert-valued functions with norm at most `max(1, cₚ/c_q)‖T‖`, and exactly `‖T‖` when `p ≤ q`. This holds over [ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_real) and over [ℂ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_complex).
- **The positive-majorant criterion**: an operator with a positive majorant [extends to every Banach fibre](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Basic.html#ContinuousLinearMap.hasTensorExtension_of_ae_norm_le), dominated pointwise. Conversely, for `1 ≤ p, q < ∞`, an `ℓ¹`-valued extension [produces a majorant](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Majorant.html#ContinuousLinearMap.HasTensorExtension.exists_positive_majorant) of no larger norm.
- **Existence of relative conditional expectations**: if the trimmed measure is σ-finite, every relatively σ-integrable Banach-valued function has a conditional expectation ([`SigmaIntegrable.exists_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Relative.html#TauCeti.SigmaIntegrable.exists_isRelativeCondExp)). It satisfies the limit theorems, Jensen, and the pull-out and tower rules.
- **The weighted maximal theorem**: for the uncentred maximal function and `1 < p < ∞`, `‖Mf‖_{Lᵖ(w)} ≤ 3^{n/p} p′ ‖f‖_{Lᵖ(Mw)}` ([`eLpNorm_uncenteredMaximalFunction_withDensity_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/WeightedUncentered.html#TauCeti.eLpNorm_uncenteredMaximalFunction_withDensity_le)).
- **The Radon–Nikodým property through curves**: a real Banach space has the RNP exactly when its [locally Lipschitz curves](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/LipschitzCurve.html#TauCeti.hasRNP_iff_forall_locallyLipschitz_ae_differentiableAt) are differentiable almost everywhere. Equivalently, its [absolutely continuous curves](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/LipschitzCurve.html#TauCeti.hasRNP_iff_forall_absolutelyContinuousOnInterval_ae_differentiableAt) are, or these curves lie in the matching local Sobolev spaces.

### Notable definitions and infrastructure

- **Lions–Peetre second mean** ([`secondMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.html#TauCeti.CompatibleCouple.secondMean)): the real interpolation norm built from representations `x = ∫ u(t) dt/t`. Its product form feeds §3.3 and §7.3.
- **Fourier bounds** ([`FourierBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Basic.html#TauCeti.FourierBound)): Fourier type as a bounded extension of the Fourier integral from `L¹ ∩ Lᵖ`. They force `p ≤ 2`, pass to subspaces, and are [the same for a space and its dual](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Duality.html#TauCeti.fourierBound_strongDual_iff).
- **Increment operators of Lipschitz curves** ([`incrementCLM`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L1Space/LipschitzCurve.html#LipschitzOnWith.incrementCLM)): these identify Lipschitz curves on `[a, b]` with bounded operators on `L¹(a, b)`, and the operator norm is the least Lipschitz constant.

### Roadmap coverage

All seven layers are partial.

- **Layer 1:** done except the comparison in §1.2 with the signed scalar extension.
- **Layer 2:** §§2.1–2.3 and 2.5 are done, including both directions of the majorant criterion. §2.4 has the extension through subspaces of quotients of `Lʳ`, plus the isometric embeddings at `p = q` (disjoint indicators) and at `q = 2` (separable Hilbert spaces into every finite `Lᵖ`), but not the stable case `p < q < 2`. §2.6 has only its countable-partition step.
- **Layer 3:** has only preliminaries: local convergence in measure (§3.1), part of the Clarkson table (§3.2) and the second mean's product formula (§3.3).
- **Layer 4:** the quantitative Marcinkiewicz bounds and §4.2 are done. The `t^(−1/p)` example is not visible, and the `inf_α` form of the constant is not established here.
- **Layer 5:** §5.1 is done. §5.2 has only the smoothness of `g ∗ u`. §5.3 has inversion at every Lebesgue value, injectivity on `L¹` and the convolution formula, but not joint density. §5.4 is absent.
- **Layer 6:** §6.2 now has everything earlier reports listed as missing, including the operator correspondence and the variation-clock reparametrisation. This report cannot confirm the fixed-dimension difference-quotient characterisation. §6.1 lacks the global space, and §6.3 lacks the K-method identification.
- **Layer 7:** has Fourier bounds with duality, two-norm smooth approximation (§7.1), scalar Hausdorff–Young on the torus, the sinc constant bounds and the lattice-cube estimates. Still missing: the dimension comparison, the Banach-valued torus and lattice identities, the half-period sinc minimum and all of §7.3.

## The frontier

- **Fourier type on the torus and lattice**: prove `F_(ℤᵈ)(X) = F_(𝕋ᵈ)(X*)` and the transference bounds `F_d(X) ≤ F_(𝕋ᵈ)(X) ≤ C_(p′)^(−d/p′) F_d(X)`. Self-duality and the cube estimates are in place. The dimension comparison of `F_d` with `F₁` also remains.
- **Global `W^{k,p}(D; X)`**: iterated weak derivatives exist. What remains is to assemble the graph space, prove the norm equivalence and match `TauCeti.Wkp` for scalars.
- **Interpolation of Bochner spaces**: Riesz–Thorin and complex interpolation (§§3.1–3.2), and the comparison of the second mean with the K-method together with its Bochner isometry (§3.3). These block §7.3 and the K-method identification of `W^{s,p}` in §6.3.
- **Smooth approximation**: the single regularising sequence of §5.2, joint density in `Lᵖ ∩ 𝓕⁻¹(L¹)`, and graph-norm approximation in §5.4.
- **Closing Layer 2**: the stable-increment embeddings of `L^q` and `ℓ^q` into `Lᵖ` for `p < q < 2`, and the full `L∞` adjoint extension of §2.6.
