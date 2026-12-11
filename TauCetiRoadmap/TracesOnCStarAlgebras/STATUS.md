<!--tauceti-status:v1 {"roadmap":"TracesOnCStarAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Tr1","remaining":"Combes's theorem, the density equivalences, density implies semifinite, the regularization, and the domain identity for matrix amplification","state":"partial"},{"id":"Layer Tr2","state":"untouched"},{"id":"Layer Tr3","state":"untouched"},{"id":"Layer Tr4","state":"untouched"}],"readme_sha":"0e71e86e06e34572a54026fee74a0a6b4d9e91777d070e1a9bb9109e5bf55321","roadmap":"TracesOnCStarAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: TracesOnCStarAlgebras

This file documents the status of the TracesOnCStarAlgebras roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Tr1, the C⋆-algebraic theory of traces with values in `[0,∞]`, is mostly built. Traces, their domain ideals, the linear extension, invariance, bounded traces and most of the matrix amplification are proved. Combes's theorem, the density equivalences and the lower semicontinuous regularization are still open. The GNS Hilbert algebra (Tr2), the trace ideals (Tr3) and K-theory (Tr4) have not started.

### Named results

- **Dixmier's linear extension of a trace** — a trace extends uniquely to a complex-linear functional on its domain ideal `𝔪_τ = span 𝔪_τ⁺`, with `𝔪_τ ∩ B₊ = 𝔪_τ⁺` ([`TauCeti.IsTrace.existsUnique_linearMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.existsUnique_linearMap)). The extension is tracial, `τ(xz) = τ(zx)` for `x ∈ 𝔪_τ` and any `z ∈ B` ([`TauCeti.IsTrace.linearMap_mul_comm`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.linearMap_mul_comm)).
- **Bounded traces are positive tracial functionals** — a trace is finite on `B₊` exactly when it is the restriction of a positive tracial functional, and that functional is unique ([`TauCeti.IsTrace.forall_lt_top_iff_exists_positiveFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Bounded.html#TauCeti.IsTrace.forall_lt_top_iff_exists_positiveFunctional)).
- **Adjoint invariance of traces** — `τ(f(x⋆x)) = τ(f(xx⋆))` for real functions `f` that are nonnegative on the quasispectrum, so in particular `τ(|x|^p) = τ(|x⋆|^p)` ([`TauCeti.IsTrace.map_cfcₙ_star_mul_self`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Invariance.html#TauCeti.IsTrace.map_cfcₙ_star_mul_self)). Unitary invariance under the unitization holds as well ([`TauCeti.IsTrace.map_conjStar_of_mem_unitary`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Invariance.html#TauCeti.IsTrace.map_conjStar_of_mem_unitary)).
- **The matrix amplification is a trace** — `τ_n(x) = Σ τ(x_ii)` is a trace on `M_n(B)` ([`TauCeti.IsTrace.isTrace_matrixTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.IsTrace.isTrace_matrixTrace)). Its square-integrable ideal is `M_n(𝔫_τ)` ([`TauCeti.IsTrace.mem_sqIntegrable_matrixTrace_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.IsTrace.mem_sqIntegrable_matrixTrace_iff)), and it is additive on block-diagonal matrices.
- **Projections have finite trace (Thomsen, Lemma 4.11)** — for a densely defined trace, every projection of `M_n(B)` has finite amplified trace, and its entries lie in `𝔪_τ` ([`TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Projection.html#TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection)).

### Notable definitions and infrastructure

- **Traces and their domains.** The predicate [`TauCeti.IsTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Basic.html#TauCeti.IsTrace) comes with the finite part `𝔪_τ⁺`, the square-integrable ideal `𝔫_τ` and the domain [`TauCeti.domain`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.domain). Traces are closed under pullback, sums, multiples and directed suprema. Every later layer is stated in these terms.
- **Regularity notions.** [`TauCeti.IsDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsDenselyDefined) and [`TauCeti.IsSemifinite`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsSemifinite) are defined, along with continuity of a lower semicontinuous trace along increasing nets. A point-mass example on `C(X, ℂ)` shows that lower semicontinuity does not give semifiniteness.
- **The amplified trace** [`TauCeti.matrixTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.matrixTrace) inherits faithfulness, lower semicontinuity and density. It is what `τ_*` on `K₀` will be evaluated with.

### Roadmap coverage

Tr1 is partial. Tr1.1 is essentially done: traces, faithfulness, the ideals `𝔫_τ` and `𝔪_τ`, the linear extension with its trace property, unitary and adjoint invariance, bounded traces and the standard constructions. Its gauge-form statement `traceGauge_star` waits on Tr3's gauge. In Tr1.2, only the definitions, continuity along increasing nets, lower semicontinuity of `x ↦ τ(x⋆x)` and one direction of the density equivalence (a densely defined trace has dense `𝔪_τ` and `𝔫_τ`) have landed. Tr1.3 is done except for `𝔪_{τ_n} = M_n(𝔪_τ)`, the formula for `τ_n` on that domain and invariance under scalar unitaries. Tr2, Tr3 and Tr4 are untouched.

## The frontier

- **Finishing Tr1.3** — prove `𝔪_{τ_n} = M_n(𝔪_τ)`, the formula `τ_n(x) = Σ τ(x_ii)` for the linear extension, and `τ_n(uxu⋆) = τ_n(x)` for unitary scalar matrices. The entrywise results for `𝔫` and for projections are already in place.
- **The density equivalences of Tr1.2** — prove that density of `𝔪_τ⁺`, `𝔪_τ` and `𝔫_τ` are equivalent, and that a densely defined lower semicontinuous trace is semifinite. The README's route uses CStarAlgebras C1.5's right approximate identities inside left ideals.
- **Combes's theorem for traces** — a trace is lower semicontinuous exactly when it is the supremum of the positive functionals below it on `B₊`. The README's route goes through `geometric_hahn_banach_point_closed`.
- **The lower semicontinuous regularization** — give a densely defined trace its largest lower semicontinuous minorant (Thomsen, Proposition 4.12). Tr4.2's comparison (b) needs it.
- **The trace homomorphism `τ_*` (Tr4.2)** — this uses only Tr1, and the finiteness of projections it starts from is proved. What remains is Thomsen's Theorem 4.2 machinery on `M_n(𝔪_τ^†)` and OperatorKTheory's `K₀` with its K1.5 pairing.
