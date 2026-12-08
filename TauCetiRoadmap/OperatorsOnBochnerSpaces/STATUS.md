<!--tauceti-status:v1 {"roadmap":"OperatorsOnBochnerSpaces","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison in §1.2 with the signed scalar extension of StochasticCalculus","state":"partial"},{"id":"Layer 2","remaining":"the stable embedding of L^q(0,1) into Lᵖ for p \u003c q \u003c 2 (§2.4) and the full L∞ adjoint extension (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"Banach-valued Riesz–Thorin, complex interpolation of Bochner spaces, second mean versus K-method and its Bochner isometry","state":"partial"},{"id":"Layer 4","remaining":"the t^(−1/p) weak-not-strong example; the inf_α form of the finite-exponent constant is not established here","state":"partial"},{"id":"Layer 5","remaining":"joint density in Lᵖ ∩ 𝓕⁻¹(L¹) (§5.3) and graph-norm approximation (§5.4)","state":"partial"},{"id":"Layer 6","remaining":"coordinate maps, norm equivalence and scalar match for W^{k,p}(D; X); the reverse inclusion W^{s,p} ⊆ (Lᵖ, W^{1,p})_{s,p}","state":"partial"},{"id":"Layer 7","remaining":"dimension comparison, the lower torus bound, F_ℤ(X) = F_𝕋(X*), the half-period sinc minimum, interpolation of Fourier type","state":"partial"}],"readme_sha":"691eec4f304836dc50ba1ee6d88e36c49da913c4b6207b1144fd603d668b448e","roadmap":"OperatorsOnBochnerSpaces","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: OperatorsOnBochnerSpaces

This file documents the status of the OperatorsOnBochnerSpaces roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is formally finished. Layers 1 and 4 are done apart from side results. Layer 2 lacks only the embedding of `L^q(0,1)` for `p < q < 2` and the full `L∞` adjoint theorem. Layers 5–7 lack their main identifications. Interpolation of Bochner spaces (Layer 3) still has no main theorem.

### Named results

- **The Marcinkiewicz–Zygmund extension theorem**: for `1 ≤ p, q < ∞`, every bounded `T : Lᵖ → L^q` extends to Hilbert-valued functions with norm at most `max(1, cₚ/c_q)‖T‖`, and exactly `‖T‖` when `p ≤ q`. This holds over [ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_real) and over [ℂ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_complex).
- **The positive-majorant criterion**: an operator with a positive majorant [extends to every Banach fibre](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Basic.html#ContinuousLinearMap.hasTensorExtension_of_ae_norm_le), dominated pointwise. Conversely, an `ℓ¹`-valued extension [produces a majorant](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/TensorExtension/Majorant.html#ContinuousLinearMap.HasTensorExtension.exists_positive_majorant) of no larger norm.
- **Isometric copies of `ℓ^q` in `Lᵖ`**: for `1 ≤ p ≤ q ≤ 2`, and for `q = 2` with any finite `p`, the sequence space `ℓ^q` embeds isometrically into `Lᵖ` of an atomless standard probability space, over [ℝ](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/LpSpan.html#MeasureTheory.Measure.exists_linearIsometry_lp_Lp_real_of_nullSingleton) and [ℂ](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/LpSpan.html#MeasureTheory.Measure.exists_linearIsometry_lp_Lp_complex_of_nullSingleton). For `p < q` the copy is spanned by [independent symmetric stable variables](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/LpSpan.html#TauCeti.Probability.exists_linearIsometry_lp_stableMeasure).
- **Existence of relative conditional expectations**: if the trimmed measure is σ-finite, every relatively σ-integrable Banach-valued function has a conditional expectation ([`SigmaIntegrable.exists_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Relative.html#TauCeti.SigmaIntegrable.exists_isRelativeCondExp)).
- **The Radon–Nikodým property through curves**: a real Banach space has the RNP exactly when its [locally Lipschitz curves](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/LipschitzCurve.html#TauCeti.hasRNP_iff_forall_locallyLipschitz_ae_differentiableAt) are differentiable almost everywhere. Equivalently, its [absolutely continuous curves](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/LipschitzCurve.html#TauCeti.hasRNP_iff_forall_absolutelyContinuousOnInterval_ae_differentiableAt) are.

### Notable definitions and infrastructure

- **Lions–Peetre second mean** ([`secondMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.html#TauCeti.CompatibleCouple.secondMean)): the real interpolation norm built from representations `x = ∫ u(t) dt/t`. It has its product form and [density of the fibre intersection](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.html#TauCeti.CompatibleCouple.exists_secondMean_sub_fstToSum_interFst_lt), the inputs for §3.3 and §7.3.
- **Fourier, torus and lattice bounds** ([`FourierBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Basic.html#TauCeti.FourierBound), [`TorusBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Torus.html#TauCeti.TorusBound)): Fourier type is expressed as bounded extension of the transform on `ℝᵈ`, `𝕋ᵈ` and `ℤᵈ`. The bounds are self-dual on `ℝᵈ`, and torus bounds for `X` are [lattice bounds for `X*`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Torus.html#TauCeti.latticeBound_strongDual_iff_torusBound).
- **The Sobolev graph** ([`sobolevGraph`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/Iterated.html#TauCeti.sobolevGraph)): `W^{k,p}(Ω; X)` as an iterated weak-derivative graph over `Lᵖ`, in which every member has [a unique representative](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/Iterated.html#TauCeti.memWkp_iff_existsUnique_sobolevGraph_value_eq).

### Roadmap coverage

All seven layers are partial.

- **Layers 1 and 4** are done except for side results: the comparison in §1.2 with the signed scalar extension, and the `t^(−1/p)` example together with the `inf_α` form of the Marcinkiewicz constant.
- **Layer 2:** §§2.1–2.3 and 2.5 are done. §2.4 has the extension through subspaces of quotients of `Lʳ` and every `ℓ^q` embedding, but not the embedding of `L^q(0,1)` into `Lᵖ` for `p < q < 2`. §2.6 has only its countable-partition step.
- **Layer 3:** only the preliminaries are in place: local convergence in measure, part of the Clarkson table, and the second mean's product formula and density.
- **Layer 5:** §5.1 and §5.2 are done. §5.3 lacks joint density, and §5.4 is absent.
- **Layer 6:** §6.2 is essentially complete. §6.1 has the graph space and the membership equivalence for iterated directional derivatives, but not the coordinate derivative maps, the norm equivalence or the match with `TauCeti.Wkp`. §6.3 has the inclusion `(Lᵖ, W^{1,p})_{s,p} ⊆ W^{s,p}` but not its converse.
- **Layer 7:** §7.1 has Fourier bounds and two-norm approximation, but not the dimension comparison. §7.2 has self-duality, scalar Hausdorff–Young on the torus and lattice, one torus–lattice duality identity and the upper transference bound. The lower bound `F_d ≤ F_(𝕋ᵈ)`, the identity `F_(ℤᵈ)(X) = F_(𝕋ᵈ)(X*)` and the half-period sinc minimum are not visible. §7.3 has not begun.

## The frontier

- **Embedding `L^q(0,1)` into `Lᵖ` for `p < q < 2`**: with the stable-sum identities in place, build compatible stable increments on dyadic intervals, extend by density and realise the joint law on the unit interval.
- **The K-method description of `W^{s,p}`**: prove the reverse inclusion `W^{s,p} ⊆ (Lᵖ, W^{1,p})_{s,p}` by bounding `K(t, f)` through mollification at scale `t`.
- **Torus and lattice transference**: prove the lower bound `F_d(X) ≤ F_(𝕋ᵈ)(X)`, the companion identity `F_(ℤᵈ)(X) = F_(𝕋ᵈ)(X*)`, the dimension comparison of `F_d` with `F₁`, and the half-period sinc minimum.
- **Global `W^{k,p}(D; X)` and graph-norm approximation**: add the coordinate derivative maps, prove the norm equivalence and the match with `TauCeti.Wkp`, and characterise the local class. Graph-norm density (§5.4) and joint density (§5.3) also remain.
- **Interpolation of Bochner spaces**: Banach-valued Riesz–Thorin, complex interpolation of Bochner spaces, and the comparison of the second mean with the K-method, followed by its Bochner isometry. These block all of §7.3.
