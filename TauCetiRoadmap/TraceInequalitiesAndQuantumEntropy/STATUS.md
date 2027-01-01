<!--tauceti-status:v1 {"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"general commuting perspective, maximal f-divergences, derivative formula for D, joint convexity and subadditivity of D on semidefinite pairs","state":"partial"},{"id":"Layer 3","remaining":"Petz–Rényi monotonicity, mutual-information identity and monotonicity, Holevo's bound","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"65b88e47c28e3e6196e224109e3acfef8b762f9ba08c4c7abb9e7a90d5bf1394","roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: TraceInequalitiesAndQuantumEntropy

This file documents the status of the TraceInequalitiesAndQuantumEntropy roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 4 and 5 are done: trace functions, purification and continuity, and the products of positive matrices through Araki–Lieb–Thirring. Layers 2 and 3 are partial. Their central theorems are all proved: Lieb's and Ando's theorems, data processing, Pinsker, and trace-norm contraction. Still missing are the semidefinite joint convexity of the relative entropy, the commuting-perspective and maximal `f`-divergence statements, Petz–Rényi monotonicity, mutual information and Holevo's bound.

### Named results

- **Lieb's concavity theorem, trace form**: for `p, q ≥ 0` with `p + q ≤ 1` and a rectangular `K`, `(A, B) ↦ Tr (Kᴴ A^p K B^q)` is jointly concave on positive semidefinite matrices. Its convex counterpart, [Ando's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TraceInequalities/Lieb.html#TauCeti.re_trace_ando_jointly_convex), is proved for `α ∈ [-1, 0] ∪ [1, 2]`. ([`re_trace_lieb_jointly_concave`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TraceInequalities/Lieb.html#TauCeti.re_trace_lieb_jointly_concave))
- **The data processing inequality**: a channel `X ↦ ∑ⱼ Kⱼ X Kⱼᴴ` with `∑ⱼ Kⱼᴴ Kⱼ = 1` does not increase the relative entropy of positive semidefinite matrices, in `EReal` and including `⊤`. ([`relativeEntropy_sum_mul_mul_conjTranspose_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/DataProcessing.html#Matrix.PosSemidef.relativeEntropy_sum_mul_mul_conjTranspose_le))
- **The quantum Pinsker inequality**: `‖ρ - σ‖₁² / 2 ≤ D(ρ ‖ σ)` for density matrices, in nats. ([`sq_traceNorm_le_two_mul_relativeEntropy`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Pinsker.html#Matrix.PosSemidef.sq_traceNorm_le_two_mul_relativeEntropy))
- **The Araki–Lieb inequality**: `|S(ρ_A) - S(ρ_B)| ≤ S(ρ)` for a bipartite density matrix, proved by purification. ([`abs_sub_vonNeumannEntropy_partialTrace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Purification.html#Matrix.PosSemidef.abs_sub_vonNeumannEntropy_partialTrace_le))
- **The Araki–Lieb–Thirring inequality**: `Tr (B^(1/2) A B^(1/2))^(st) ≤ Tr (B^(t/2) A^t B^(t/2))^s` for positive semidefinite `A`, `B`, `s ≥ 0` and `t ≥ 1`. It is reversed for `t ∈ [0, 1]`, and Lieb–Thirring follows from it. ([`le_re_trace_rpow_mul_rpow_mul_rpow_rpow_of_one_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TraceInequalities/ArakiLiebThirring.html#Matrix.PosSemidef.le_re_trace_rpow_mul_rpow_mul_rpow_rpow_of_one_le))

### Notable definitions and infrastructure

- **The Stinespring form of a Kraus channel**: a channel is a partial trace after an isometry. This reduces every channel statement to isometric invariance plus partial-trace monotonicity. ([`partialTraceRight_rowStack_mul_mul_conjTranspose`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Trace/Stinespring.html#Matrix.partialTraceRight_rowStack_mul_mul_conjTranspose))
- **Regularization of the reference**: `D(ρ ‖ σ + t • 1) → D(ρ ‖ σ)` as `t → 0⁺`, including the value `⊤`. It carries positive definite statements over to semidefinite ones. ([`tendsto_relativeEntropy_add_smul_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Regularization.html#Matrix.PosSemidef.tendsto_relativeEntropy_add_smul_one))
- **Trace functions under weak log-majorization**: `Tr φ(A) ≤ Tr φ(B)` when `φ` is monotone with `φ ∘ exp` convex. Combined with compounds and Cordes, this turns eigenvalue log-majorizations into trace inequalities. ([`re_trace_cfc_le_of_isWeaklyLogMajorizedBy`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#Matrix.IsHermitian.re_trace_cfc_le_of_isWeaklyLogMajorizedBy))

### Roadmap coverage

- **Layers 1, 4 and 5 are done.**
  - Layer 4 has purifications, their unitary equivalence, the two halves of a pure state, Araki–Lieb, and both continuity bounds, including [Fannes–Audenaert](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/FannesAudenaert.html#Matrix.PosSemidef.abs_sub_vonNeumannEntropy_le).
  - Layer 5 has the complex compound calculus, Cordes, Araki's log-majorization in both ranges, Araki–Lieb–Thirring, Lieb–Thirring and the power family.
- **Layer 2 is partial.**
  - Proved: [the EENG theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.isOperatorConvexOn_Ioi_iff_opMean), the positive-map inequality, Lieb and Ando in tensor and trace form, Hasegawa's divergences, the skew information, and joint convexity and subadditivity of `D` on positive definite pairs.
  - Not found: the general commuting perspective `opMean f D C = D f(C D⁻¹)` (only the weighted-geometric-mean case exists), monotonicity and joint convexity of maximal `f`-divergences, the derivative formula for `D`, and joint convexity and subadditivity of `D` on semidefinite pairs.
- **Layer 3 is partial.**
  - Proved: Section 3.1, data processing for `D`, trace-norm contraction, and quantum Pinsker.
  - Not found: Petz–Rényi monotonicity in either range, the mutual-information identity and its monotonicity, and Holevo's bound.

## The frontier

- **Semidefinite joint convexity of `D`** (2.4): joint convexity and subadditivity are proved only for positive definite pairs. The derivative formula `D(ρ ‖ σ) = lim (Tr ρ - Tr ρ^(1-ε) σ^ε)/ε` is absent. With Lieb's trace form in hand, it is the one missing step of Watrous's route.
- **Petz–Rényi monotonicity** (3.2): Lieb's and Ando's trace forms and the Stinespring reduction are all in the tree. What remains is monotonicity of `Tr ρ^α σ^(1-α)` under the partial trace. The roadmap's route averages over discrete Weyl operators, for which nothing was found. For `α > 1` it also needs a regularization of the singular reference.
- **Mutual information and Holevo's bound** (3.4): the tree has `D(ρ ‖ 1 ⊗ ρ_B)` only for [positive definite `ρ_B`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.IsHermitian.relativeEntropy_one_kronecker_partialTraceLeft). The identity `D(ρ ‖ ρ_A ⊗ ρ_B) = S(ρ_A) + S(ρ_B) - S(ρ)` is missing, and both monotonicity and Holevo wait on it.
- **Maximal `f`-divergences** (2.1, 2.4): the trace form of [the perspective inequality for positive maps](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.opMean_map_le_map_opMean) is one step away for trace-preserving `Φ`. Joint convexity is the EENG theorem after taking traces.
- **Commuting perspectives** (2.1): the general identity `opMean f D C = D f(C D⁻¹)` for commuting positive definite `C`, `D`. The tree has it only for [the weighted geometric mean at a tensor pair](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/WeightedGeometricMean.html#Matrix.PosDef.wgm_one_kronecker_kronecker_one).
