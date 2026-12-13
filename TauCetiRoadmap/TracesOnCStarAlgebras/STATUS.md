<!--tauceti-status:v1 {"roadmap":"TracesOnCStarAlgebras","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Tr1","remaining":"Combes's theorem, the lower semicontinuous regularization, the reduction to the closed domain, and the gauge forms of Tr1.1–Tr1.2","state":"partial"},{"id":"Layer Tr2","state":"untouched"},{"id":"Layer Tr3","state":"untouched"},{"id":"Layer Tr4","state":"untouched"}],"readme_sha":"c6223358d03a95a5c78398b8526f9bf9a88b0f864f68bb2bce8c3ddd6a96d2f2","roadmap":"TracesOnCStarAlgebras","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: TracesOnCStarAlgebras

This file documents the status of the TracesOnCStarAlgebras roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer Tr1, the C⋆-algebraic theory of traces with values in `[0,∞]`, is built. Tr1.1 and Tr1.3 are done, and Tr1.2 now has the density equivalences and Dixmier's density-implies-semifinite theorem. Three parts of Tr1 remain: Combes's theorem, the lower semicontinuous regularization and the reduction to the closed domain. The GNS Hilbert algebra (Tr2), the trace ideals (Tr3) and K-theory (Tr4) have not started.

### Named results

- **Dixmier's linear extension of a trace**: a trace extends uniquely to a complex-linear functional on its domain ideal `𝔪_τ = span 𝔪_τ⁺`, with `𝔪_τ ∩ B₊ = 𝔪_τ⁺` ([`TauCeti.IsTrace.existsUnique_linearMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.existsUnique_linearMap)). The extension satisfies `τ(xz) = τ(zx)` for `x ∈ 𝔪_τ` and any `z ∈ B` ([`TauCeti.IsTrace.linearMap_mul_comm`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.linearMap_mul_comm)).
- **Density gives semifiniteness (Dixmier, Remarque 3)**: for a densely defined lower semicontinuous trace, `τ(x)` is the supremum of `τ(y)` over the positive `y ≤ x` with finite trace ([`TauCeti.IsTrace.isSemifinite_of_isDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Density.html#TauCeti.IsTrace.isSemifinite_of_isDenselyDefined)). It rests on the equivalence of density of `𝔪_τ⁺`, `𝔪_τ` and `𝔫_τ` ([`TauCeti.IsTrace.isDenselyDefined_iff_dense_sqIntegrable`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Density.html#TauCeti.IsTrace.isDenselyDefined_iff_dense_sqIntegrable)).
- **Bounded traces are positive tracial functionals**: a trace is finite on `B₊` exactly when it is the restriction of a positive tracial functional, which is then unique ([`TauCeti.IsTrace.forall_lt_top_iff_exists_positiveFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Bounded.html#TauCeti.IsTrace.forall_lt_top_iff_exists_positiveFunctional)).
- **Adjoint invariance of traces**: `τ(f(x⋆x)) = τ(f(xx⋆))` for functions `f` that are nonnegative on the quasispectrum. In particular `τ(|x|^p) = τ(|x⋆|^p)` ([`TauCeti.IsTrace.map_cfcₙ_star_mul_self`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Invariance.html#TauCeti.IsTrace.map_cfcₙ_star_mul_self)).
- **Projections have finite trace (Thomsen, Lemma 4.11)**: for a densely defined trace, every projection of `M_n(B)` has finite amplified trace ([`TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Projection.html#TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection)). This is the starting point for `τ_*` on `K₀`.

### Notable definitions and infrastructure

- **Traces and their domains.** Every later layer is stated in terms of the predicate [`TauCeti.IsTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Basic.html#TauCeti.IsTrace), the square-integrable ideal `𝔫_τ` and the domain [`TauCeti.domain`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.domain). Traces are closed under pullback, sums, multiples and directed suprema.
- **Regularity notions.** Tr2 and Tr3 assume [`TauCeti.IsDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsDenselyDefined) and [`TauCeti.IsSemifinite`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsSemifinite), together with continuity of a lower semicontinuous trace along increasing nets. A point-mass example shows that lower semicontinuity alone does not give semifiniteness.
- **The amplified trace** [`TauCeti.matrixTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.matrixTrace) inherits faithfulness, lower semicontinuity and density. Its domain is `M_n(𝔪_τ)` ([`TauCeti.IsTrace.mem_domain_matrixTrace_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Domain.html#TauCeti.IsTrace.mem_domain_matrixTrace_iff)), where its linear extension is the sum of the diagonal traces. These are the identities `τ_*` will be computed with.

### Roadmap coverage

Tr1 is partial. Tr1.1 is done, apart from the gauge form `traceGauge_star` of adjoint invariance, which waits on Tr3's gauge. Tr1.3 is done: the amplified trace with `𝔫_{τ_n} = M_n(𝔫_τ)` and `𝔪_{τ_n} = M_n(𝔪_τ)`, the diagonal formula on that domain, block additivity, invariance under scalar unitaries ([`TauCeti.IsTrace.matrixTrace_compress_self`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.IsTrace.matrixTrace_compress_self)) and finiteness on projections. In Tr1.2, the following are proved:

- continuity along increasing nets;
- lower semicontinuity of `x ↦ τ(x⋆x)`;
- the density equivalences;
- density implies semifiniteness.

Tr1.2 still lacks Combes's theorem, the regularization, the reduction to the closure `I_τ` of `𝔪_τ`, finiteness on the Pedersen ideal and lower semicontinuity of `x ↦ τ(|x|^p)`. Tr2, Tr3 and Tr4 are untouched; there is as yet no GNS construction for a trace, no trace gauge and no trace ideal.

## The frontier

- **Combes's theorem for traces**: a trace is lower semicontinuous exactly when it is the supremum on `B₊` of the positive functionals below it. The README's route separates points with `geometric_hahn_banach_point_closed`.
- **The lower semicontinuous regularization**: give a densely defined trace its largest lower semicontinuous minorant (Thomsen, Proposition 4.12). Tr4.2's comparison (b) needs it.
- **The GNS data of a trace (Tr2.1)**: build `H_τ`, `Λ_τ`, `π_τ`, `π_τᵒᵖ` and `J_τ` from `𝔫_τ`, prove that `Λ_τ` is closed for lower semicontinuous `τ`, and prove that `Λ_τ(𝔫_τ)` is a Hilbert algebra. This needs VonNeumannAlgebras V11's left Hilbert algebras to cross into Tr2.2.
- **The trace homomorphism `τ_*` (Tr4.2)**: this uses only Tr1, and the finiteness of projections and the matrix-domain identities it starts from are proved. What remains is Thomsen's Theorem 4.2 machinery on `M_n(𝔪_τ^†)` and OperatorKTheory's `K₀` with its K1.5 pairing.
- **The trace gauge**: define `‖b‖_{τ,p} = τ(|b|^p)^{1/p}`. This would let Tr1.1's `traceGauge_star` and Tr1.2's lower semicontinuity of `x ↦ τ(|x|^p)` be stated, ahead of the identification of `J_p` in Tr3.1, which needs Tr2.2.
