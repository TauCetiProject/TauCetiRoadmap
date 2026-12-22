<!--tauceti-status:v1 {"roadmap":"TracesOnCStarAlgebras","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Tr1","remaining":"Combes's theorem, the lower semicontinuous regularization, the reduction to the closed domain, Pedersen-ideal finiteness and the gauge forms","state":"partial"},{"id":"Layer Tr2","remaining":"closedness of Λ_τ, nondegeneracy, the Hilbert algebra and M_τ (Tr2.1); the normal extension (Tr2.2); normal representations (Tr2.3)","state":"partial"},{"id":"Layer Tr3","state":"untouched"},{"id":"Layer Tr4","state":"untouched"}],"readme_sha":"7993f3e2ab87aa800fe00b28be213a85c9135e177e95bb8d512eeb898287c563","roadmap":"TracesOnCStarAlgebras","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: TracesOnCStarAlgebras

This file documents the status of the TracesOnCStarAlgebras roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer Tr1, the C⋆-algebraic theory of `[0,∞]`-valued traces, is built. Its open items are Combes's theorem, the lower semicontinuous regularization and the reduction to the closed domain. Tr2 has started: the GNS space of a trace exists, with its left and right representations and its conjugation. The Hilbert algebra, the normal extension, the trace ideals (Tr3) and K-theory (Tr4) have not begun.

### Named results

- **Dixmier's linear extension of a trace**: a trace extends uniquely to a complex-linear functional on its domain ideal `𝔪_τ`, and the extension satisfies `τ(xz) = τ(zx)` for `x ∈ 𝔪_τ` and any `z ∈ B` ([`TauCeti.IsTrace.existsUnique_linearMap`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.IsTrace.existsUnique_linearMap)).
- **Density gives semifiniteness (Dixmier, Remarque 3)**: a densely defined lower semicontinuous trace is semifinite ([`TauCeti.IsTrace.isSemifinite_of_isDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Density.html#TauCeti.IsTrace.isSemifinite_of_isDenselyDefined)). The proof uses the equivalence of density of `𝔪_τ⁺`, `𝔪_τ` and `𝔫_τ`.
- **Adjoint invariance of traces**: `τ(f(x⋆x)) = τ(f(xx⋆))`, so in particular `τ(|x|^p) = τ(|x⋆|^p)` ([`TauCeti.IsTrace.map_cfcₙ_star_mul_self`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Invariance.html#TauCeti.IsTrace.map_cfcₙ_star_mul_self)).
- **Projections have finite trace (Thomsen, Lemma 4.11)**: for a densely defined trace, every projection of `M_n(B)` has finite amplified trace ([`TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Projection.html#TauCeti.IsTrace.matrixTrace_lt_top_of_isStarProjection)). This is the starting point for `τ_*` on `K₀`.
- **The conjugation exchanges the GNS representations**: `J_τπ_τ(a)J_τ = π_τᵒᵖ((a⋆)ᵒᵖ)` on the GNS space of any trace ([`TauCeti.IsTrace.gnsConj_gnsNonUnitalStarAlgHom_gnsConj`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/GNS/Basic.html#TauCeti.IsTrace.gnsConj_gnsNonUnitalStarAlgHom_gnsConj)). The two representations also commute.

### Notable definitions and infrastructure

- **Traces and their domains.** Everything is stated for the predicate [`TauCeti.IsTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Basic.html#TauCeti.IsTrace), the square-integrable ideal `𝔫_τ` and the domain [`TauCeti.domain`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Domain.html#TauCeti.domain), together with the regularity notions [`TauCeti.IsDenselyDefined`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsDenselyDefined) and [`TauCeti.IsSemifinite`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/LowerSemicontinuous.html#TauCeti.IsSemifinite).
- **The GNS space of a trace.** [`TauCeti.IsTrace.GNS`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/GNS/Basic.html#TauCeti.IsTrace.GNS) is the completion of `𝔫_τ` for `⟪x, y⟫ = τ(x⋆y)`, with a dense class map `Λ_τ`. It carries the left representation [`TauCeti.IsTrace.gnsNonUnitalStarAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/GNS/Basic.html#TauCeti.IsTrace.gnsNonUnitalStarAlgHom), the right representation and the conjugation `J_τ`. This is the carrier on which the Hilbert algebra of Tr2.1 and the normal extension of Tr2.2 are to be built.
- **The amplified trace** [`TauCeti.matrixTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Trace/Matrix/Basic.html#TauCeti.matrixTrace) inherits faithfulness, lower semicontinuity and density from `τ`. Its domain is `M_n(𝔪_τ)`, where it is the sum of the diagonal traces.

### Roadmap coverage

Tr1 is partial. Tr1.1 and Tr1.3 are done, except for the gauge form `traceGauge_star` of adjoint invariance, which needs a trace gauge, and the index has none. In Tr1.2 the following are proved: continuity along increasing nets, lower semicontinuity of `x ↦ τ(x⋆x)`, the density equivalences, and density implies semifiniteness. A search of the index finds none of the following: Combes's theorem, the lower semicontinuous regularization, the reduction to the closure `I_τ` of `𝔪_τ`, finiteness on the Pedersen ideal, and lower semicontinuity of `x ↦ τ(|x|^p)`. Tr2 is partial. The GNS data `(H_τ, Λ_τ, π_τ, π_τᵒᵖ, J_τ)` of Tr2.1 are built. The lower-semicontinuous part of Tr2.1 is missing, and so are Tr2.2 and Tr2.3. Tr3 and Tr4 are untouched.

## The frontier

- **The Hilbert algebra of a lower semicontinuous trace (Tr2.1)**: prove that `Λ_τ` is closed, that `π_τ` and `π_τᵒᵖ` are nondegenerate, and that `Λ_τ(𝔫_τ)` is a Hilbert algebra whose closed involution is `J_τ`. This now sits directly on the GNS construction. Identifying `π_τ(B)''` with its left von Neumann algebra needs VonNeumannAlgebras V11.
- **Combes's theorem for traces**: a trace is lower semicontinuous exactly when it is the supremum on `B₊` of the positive functionals below it. The roadmap's route separates points with `geometric_hahn_banach_point_closed`.
- **The lower semicontinuous regularization**: give a densely defined trace its largest lower semicontinuous minorant (Thomsen, Proposition 4.12). Tr4.2's comparison (b) needs it.
- **The trace homomorphism `τ_*` (Tr4.2)**: this needs only Tr1, and the finiteness of projections and the matrix-domain identities it starts from are proved. What remains is Thomsen's Theorem 4.2 machinery on `M_n(𝔪_τ^†)`, together with OperatorKTheory's `K₀`.
- **The trace gauge**: define `‖b‖_{τ,p} = τ(|b|^p)^{1/p}`. That would let Tr1.1's `traceGauge_star` and the lower semicontinuity of `x ↦ τ(|x|^p)` be stated before Tr3.1, which needs the normal extension.
