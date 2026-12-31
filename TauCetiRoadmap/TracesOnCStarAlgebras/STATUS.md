<!--tauceti-status:v1 {"roadmap":"TracesOnCStarAlgebras","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Tr1","remaining":"the lower semicontinuous regularization, the reduction to the closed domain I_τ, and finiteness of densely defined traces on the Pedersen ideal","state":"partial"},{"id":"Layer Tr2","remaining":"closedness of Λ_τ, nondegeneracy, the Hilbert algebra and M_τ (Tr2.1); the normal extension (Tr2.2); normal representations (Tr2.3)","state":"partial"},{"id":"Layer Tr3","remaining":"gauge triangle inequality and ideal property of J_p, completeness, Hölder, J₁ = 𝔪_τ, cyclicity, the Lᵖ identification, Tr3.3 and Tr3.4","state":"partial"},{"id":"Layer Tr4","state":"untouched"}],"readme_sha":"7993f3e2ab87aa800fe00b28be213a85c9135e177e95bb8d512eeb898287c563","roadmap":"TracesOnCStarAlgebras","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: TracesOnCStarAlgebras

This file documents the status of the TracesOnCStarAlgebras roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Tr1, the C⋆-algebraic theory of `[0,∞]`-valued traces, is nearly complete now that Combes's theorem is proved. Three Tr1 items are still open: the lower semicontinuous regularization, the reduction to the closed domain, and finiteness on the Pedersen ideal. Tr2 has its GNS data but none of the parts that need lower semicontinuity. Tr3 has begun with the trace gauge and its monotonicity in `p`, but the trace ideals are not yet ideals. K-theory (Tr4) has not begun.

### Named results

- **Combes's theorem for traces**: a trace is lower semicontinuous on `B₊` exactly when it is the supremum of the positive functionals below it ([`TauCeti.IsTrace.lowerSemicontinuousOn_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Combes.html#TauCeti.IsTrace.lowerSemicontinuousOn_iff); Thomsen, Theorem 1.1.1).
- **Dixmier's linear extension of a trace**: a trace extends uniquely to a complex-linear functional on its domain ideal `𝔪_τ`, and the extension satisfies `τ(xz) = τ(zx)` for `x ∈ 𝔪_τ` and any `z ∈ B` ([`TauCeti.IsTrace.existsUnique_linearMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.existsUnique_linearMap)).
- **Density gives semifiniteness (Dixmier, Remarque 3)**: a densely defined lower semicontinuous trace is semifinite ([`TauCeti.IsTrace.isSemifinite_of_isDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Density.html#TauCeti.IsTrace.isSemifinite_of_isDenselyDefined)). The proof goes through the equivalence of density of `𝔪_τ⁺`, `𝔪_τ` and `𝔫_τ`.
- **Projections have finite trace (Thomsen, Lemma 4.11)**: for a densely defined trace, every projection of `M_n(B)` has finite amplified trace ([`TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Projection.html#TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection)). This is the starting point for `τ_*` on `K₀`.
- **Monotonicity of absolute moments**: `τ(|b|^q) ≤ ‖b‖^{q−p}τ(|b|^p)` for `p ≤ q` ([`TauCeti.map_abs_nnrpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Gauge.html#TauCeti.map_abs_nnrpow_le)). It gives `J_p ⊆ J_q` and the factor-two comparison of the norms `‖b‖ + ‖b‖_{τ,p}` across exponents ([`TauCeti.eNorm_add_traceGauge_le`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Gauge.html#TauCeti.eNorm_add_traceGauge_le)).

### Notable definitions and infrastructure

- **Traces and their domains.** Everything is stated for the predicate [`TauCeti.IsTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Basic.html#TauCeti.IsTrace), the square-integrable ideal `𝔫_τ` and the domain [`TauCeti.domain`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.domain). The amplification [`TauCeti.matrixTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.matrixTrace) inherits faithfulness, lower semicontinuity and density from `τ`.
- **The GNS space of a trace.** [`TauCeti.IsTrace.GNS`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/GNS/Basic.html#TauCeti.IsTrace.GNS) is the completion of `𝔫_τ` for `⟪x, y⟫ = τ(x⋆y)`. It carries commuting left and right representations and the conjugation `J_τ`, which exchanges the two representations. The Hilbert algebra and the normal extension are to be built on it.
- **The trace gauge.** [`TauCeti.traceGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Gauge.html#TauCeti.traceGauge) is `‖b‖_{τ,p} = τ(|b|^p)^{1/p}`, and [`TauCeti.powIntegrable`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Gauge.html#TauCeti.powIntegrable) is its finite locus `J_p`. The gauge is lower semicontinuous and invariant under adjoints. This is the object on which the Banach `*`-ideals of Tr3 are to be built.

### Roadmap coverage

- **Tr1 (partial).** Tr1.1 and Tr1.3 are done. That includes adjoint invariance ([`TauCeti.map_cfcₙ_star_mul_self_of_map_star_mul_self`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Invariance.html#TauCeti.map_cfcₙ_star_mul_self_of_map_star_mul_self)), together with its gauge form. In Tr1.2 the following are proved: continuity along increasing nets, lower semicontinuity of `x ↦ τ(x⋆x)` and `x ↦ τ(|x|^p)`, Combes's theorem, the density equivalences, and density implies semifiniteness. Searching the index finds three Tr1.2 items still open: the lower semicontinuous regularization, the reduction to the closure `I_τ` of `𝔪_τ`, and finiteness of a densely defined trace on the Pedersen ideal.
- **Tr2 (partial).** The unconditional GNS data `(H_τ, Λ_τ, π_τ, π_τᵒᵖ, J_τ)` of Tr2.1 are built. The lower-semicontinuous part of Tr2.1 is missing, and so are Tr2.2 and Tr2.3.
- **Tr3 (partial).** From Tr3.1–3.2: the gauge, `J_p`, its closure under scalars and adjoints, monotonicity with the interpolation bound, and the endpoint `J₂ = 𝔫_τ`. The index has none of the following: additivity or a triangle inequality for the gauge, the ideal property, completeness, Hölder's inequality, `J₁ = 𝔪_τ`, cyclicity, the `Lᵖ` identification, Tr3.3 and Tr3.4.
- **Tr4 (untouched).**

## The frontier

- **The trace ideals as Banach `*`-ideals (Tr3.1)**: prove the triangle inequality `traceGauge_add_le`, then the two-sided ideal property and the bimodule bounds. Completeness could then follow from the existing lower semicontinuity of the gauge. The roadmap's route identifies `J_p` with `B ∩ Lᵖ(M_τ, τ̄)`, so it waits on the normal extension of Tr2.2.
- **The Hilbert algebra of a lower semicontinuous trace (Tr2.1)**: prove that `Λ_τ` is closed, that `π_τ` and `π_τᵒᵖ` are nondegenerate, and that `Λ_τ(𝔫_τ)` is a Hilbert algebra with closed involution `J_τ`. Identifying `π_τ(B)''` with its left von Neumann algebra needs VonNeumannAlgebras V11.
- **The lower semicontinuous regularization (Tr1.2)**: give a densely defined trace its largest lower semicontinuous minorant (Thomsen, Proposition 4.12). Tr4.2's comparison (b) needs it.
- **Pedersen finiteness and the closed domain (Tr1.2)**: show that a densely defined trace is finite on the Pedersen ideal, and that a lower semicontinuous trace restricts to a densely defined one on `I_τ`. The Pedersen ideal and its minimality among dense ideals already exist ([`TauCeti.isLeast_pedersenIdeal`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/PedersenIdeal.html#TauCeti.isLeast_pedersenIdeal)).
- **The trace homomorphism `τ_*` (Tr4.2)**: this needs only Tr1, and its finiteness inputs are proved. What remains is Thomsen's Theorem 4.2 machinery on `M_n(𝔪_τ^†)`, together with OperatorKTheory's `K₀`.
