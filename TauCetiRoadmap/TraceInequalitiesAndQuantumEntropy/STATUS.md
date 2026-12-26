<!--tauceti-status:v1 {"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"general commuting perspective, maximal f-divergences, Ando tensor/trace forms, Hasegawa, derivative formula for D, semidefinite joint convexity of D","state":"partial"},{"id":"Layer 3","remaining":"Petz–Rényi monotonicity, trace-norm contraction, quantum Pinsker, mutual-information identity and monotonicity, Holevo's bound","state":"partial"},{"id":"Layer 4","remaining":"purifications and their unitary equivalence, equal entropies of the halves of a pure state, Araki–Lieb","state":"partial"},{"id":"Layer 5","remaining":"positivity and real powers of complex compounds, Araki's log-majorization, Araki–Lieb–Thirring, Lieb–Thirring","state":"partial"}],"readme_sha":"65b88e47c28e3e6196e224109e3acfef8b762f9ba08c4c7abb9e7a90d5bf1394","roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: TraceInequalitiesAndQuantumEntropy

This file documents the status of the TraceInequalitiesAndQuantumEntropy roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (trace functions) is done. Layers 2–5 each have their central theorem: Lieb's concavity in tensor and trace form, data processing for Kraus channels, the Fannes–Audenaert bound, and the Cordes inequality. What is still missing is Ando's convexity, the semidefinite joint convexity of the relative entropy, Pinsker, Holevo, purifications and the Araki–Lieb–Thirring family.

### Named results

- **Lieb's concavity theorem, trace form**: for `p, q ≥ 0` with `p + q ≤ 1` and a rectangular `K`, `(A, B) ↦ Tr (Kᴴ A^p K B^q)` is jointly concave on positive semidefinite matrices. The tensor form is proved too. ([`re_trace_lieb_jointly_concave`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TraceInequalities/Lieb.html#TauCeti.re_trace_lieb_jointly_concave))
- **The data processing inequality**: a channel `X ↦ ∑ⱼ Kⱼ X Kⱼᴴ` with `∑ⱼ Kⱼᴴ Kⱼ = 1` does not increase the relative entropy of positive semidefinite matrices, in `EReal` and including `⊤`. ([`relativeEntropy_sum_mul_mul_conjTranspose_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/DataProcessing.html#Matrix.PosSemidef.relativeEntropy_sum_mul_mul_conjTranspose_le))
- **The Fannes–Audenaert inequality**: `|S(ρ) - S(σ)| ≤ δ log(d - 1) + h(δ)` for density matrices on `d` levels at trace distance `δ`. It rests on Lidskii's theorem. ([`abs_sub_vonNeumannEntropy_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/FannesAudenaert.html#Matrix.PosSemidef.abs_sub_vonNeumannEntropy_le))
- **The Effros–Ebadian–Nikoufar–Gharakhanlu theorem**: a function is operator convex on `(0, ∞)` exactly when its operator perspective is jointly convex on positive definite pairs of every size. ([`isOperatorConvexOn_Ioi_iff_opMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.isOperatorConvexOn_Ioi_iff_opMean))
- **The Cordes inequality**: `‖a^s b^s‖ ≤ ‖a b‖^s` for `s ∈ [0, 1]`, in any unital C⋆-algebra, with its reverse and spectral-radius forms. ([`CFC.norm_rpow_mul_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Cordes.html#CFC.norm_rpow_mul_rpow_le))

### Notable definitions and infrastructure

- **The Stinespring form of a Kraus channel**: conjugating by the stacked Kraus operators and then tracing out the extra index gives `X ↦ ∑ⱼ Kⱼ X Kⱼᴴ`. With isometric invariance it reduces channels to partial traces. ([`partialTraceRight_rowStack_mul_mul_conjTranspose`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Trace/Stinespring.html#Matrix.partialTraceRight_rowStack_mul_mul_conjTranspose))
- **Regularization of the reference**: `D(ρ ‖ σ + t • 1) → D(ρ ‖ σ)` as `t → 0⁺`, including the value `⊤`. It carries positive definite statements to semidefinite ones. ([`tendsto_relativeEntropy_add_smul_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Regularization.html#Matrix.PosSemidef.tendsto_relativeEntropy_add_smul_one))
- **Diagonal relative entropy as a Kullback–Leibler divergence**: the bridge to classical divergences that the Pinsker route needs. ([`relativeEntropy_diagonal_measureReal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Diagonal.html#MeasureTheory.Measure.relativeEntropy_diagonal_measureReal))

### Roadmap coverage

- **Layer 1 is done.** This includes [the uniqueness of the Gibbs maximiser](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Gibbs.html#Matrix.PosSemidef.re_trace_mul_add_vonNeumannEntropy_eq_iff).
- **Layer 2 is partial.**
  - Proved: the EENG theorem, the positive-map inequality, Lieb's tensor and trace forms, the Wigner–Yanase–Dyson skew information (convexity and nonnegativity, as two theorems), and [joint convexity](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StrongSubadditivity.html#Matrix.PosDef.relativeEntropy_smul_add_smul_le) and subadditivity of `D` on positive definite pairs.
  - Not found: the general commuting perspective, monotonicity and joint convexity of maximal `f`-divergences, Ando's tensor and trace forms, Hasegawa's divergences, the derivative formula for `D`, and its semidefinite joint convexity.
- **Layer 3 is partial.**
  - Proved: Section 3.1, and data processing for the relative entropy under Kraus channels.
  - Not found: Petz–Rényi monotonicity, trace-norm contraction, quantum Pinsker, the mutual-information identity and its monotonicity, and Holevo's bound.
- **Layer 4 is partial.** Both continuity bounds are proved. Purifications, the equal entropies of the two halves of a pure state, and Araki–Lieb were not found.
- **Layer 5 is partial.**
  - Proved: Cordes, and for compounds [Cauchy–Binet](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Compound.html#Matrix.compound_mul), the adjoint rule, unitarity, and a characteristic-polynomial form of the eigenvalue-product rule.
  - Not found: positivity of compounds, real powers of compounds, Araki's log-majorization, Araki–Lieb–Thirring and Lieb–Thirring.

## The frontier

- **Quantum Pinsker** (3.3): data processing, the diagonal Kullback–Leibler bridge and [classical Pinsker](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Pinsker.html#TauCeti.etvDist_sq_le_two_mul_klDiv) are all in the tree. Two pieces remain: the two-outcome measurement channel built from the spectral projection of `ρ - σ`, and the identity `2|p - q| = ‖ρ - σ‖₁`.
- **Ando's convexity and Hasegawa** (2.2): [operator convexity of `t^α` for `α ∈ [-1, 0] ∪ [1, 2]`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorMonotone/Rpow/Range.html#TauCeti.isOperatorConvexOn_rpow_iff) is now in the tree. Two pieces remain. The perspective of `t^α` at the commuting pair `A ⊗ 1`, `1 ⊗ B` is only done for the weighted geometric mean. The passage to the trace form can reuse the vec identity used for Lieb's.
- **Semidefinite joint convexity of `D`** (2.4): joint convexity is proved only for positive definite pairs, and the derivative formula `tendsto_relativeEntropy` is absent. With Lieb's trace form in hand, Watrous's route through `(Tr ρ - Tr ρ^(1-ε) σ^ε)/ε` is now open.
- **Mutual information and Holevo's bound** (3.4): data processing is now available for local channels. The tree has `D(ρ ‖ 1 ⊗ ρ_B)` only for [positive definite `ρ_B`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.IsHermitian.relativeEntropy_one_kronecker_partialTraceLeft), not the identity `D(ρ ‖ ρ_A ⊗ ρ_B) = S(ρ_A) + S(ρ_B) - S(ρ)`. Monotonicity and Holevo wait on it.
- **Purifications and Araki–Lieb** (4.1): these would close Layer 4. The route needs the polar decomposition for unitary equivalence, and `charpoly_mul_comm'` for the equal entropies of the two halves.
