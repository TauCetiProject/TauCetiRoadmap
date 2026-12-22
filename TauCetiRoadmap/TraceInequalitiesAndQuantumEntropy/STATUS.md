<!--tauceti-status:v1 {"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness half of the Gibbs variational principle: equality only at the Gibbs state","state":"partial"},{"id":"Layer 2","remaining":"general commuting perspective, maximal f-divergence monotonicity, Ando tensor form, Lieb/Ando trace forms, Hasegawa, skew information, PSD joint convexity of D","state":"partial"},{"id":"Layer 3","remaining":"data processing under Kraus channels, Petz–Rényi, trace-norm contraction, quantum Pinsker, mutual information, Holevo's bound","state":"partial"},{"id":"Layer 4","remaining":"purifications, the two halves of a pure state, Araki–Lieb, Fannes–Audenaert","state":"partial"},{"id":"Layer 5","remaining":"complex compound calculus (PSD, eigenvalues, powers), Araki log-majorization, Araki–Lieb–Thirring, Lieb–Thirring","state":"partial"}],"readme_sha":"65b88e47c28e3e6196e224109e3acfef8b762f9ba08c4c7abb9e7a90d5bf1394","roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TraceInequalitiesAndQuantumEntropy

This file documents the status of the TraceInequalitiesAndQuantumEntropy roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (trace functions) is done except for the uniqueness half of the Gibbs equality case. Layer 2 has the perspective theorem and Lieb's concavity in tensor form, but not Ando, the trace forms or anything built on them. Layer 3 has its first section, Layer 4 only the classical Audenaert bound, and Layer 5 has the Cordes inequality but not the Araki–Lieb–Thirring family.

### Named results

- **Lieb's concavity theorem, tensor form**: for `p, q ≥ 0` with `p + q ≤ 1`, `(A, B) ↦ A^p ⊗ B^q` is jointly concave on positive semidefinite matrices. ([`kronecker_rpow_jointly_concave`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TraceInequalities/Lieb.html#TauCeti.kronecker_rpow_jointly_concave))
- **The Effros–Ebadian–Nikoufar–Gharakhanlu theorem**: a function is operator convex on `(0, ∞)` exactly when its operator perspective is jointly convex on positive definite pairs of every size. ([`isOperatorConvexOn_Ioi_iff_opMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.isOperatorConvexOn_Ioi_iff_opMean))
- **The Gibbs variational principle**: for Hermitian `H` and a density matrix `ρ`, `Tr (ρ H) + S(ρ) ≤ log Tr e^H`, with equality at the Gibbs state. ([`re_trace_mul_add_vonNeumannEntropy_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Gibbs.html#Matrix.PosSemidef.re_trace_mul_add_vonNeumannEntropy_le))
- **The Cordes inequality**: `‖a^s b^s‖ ≤ ‖a b‖^s` for `s ∈ [0, 1]`. It is proved in any unital C⋆-algebra, together with its reverse for `s ≥ 1` and both spectral-radius forms. ([`CFC.norm_rpow_mul_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Cordes.html#CFC.norm_rpow_mul_rpow_le))
- **Audenaert's continuity bound for the Shannon entropy**: `|H(p) - H(q)| ≤ λ log(n - 1) + h(λ)` for probability vectors on `n` points at half-`ℓ¹` distance `λ`. ([`abs_sub_shannon_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/ShannonEntropyContinuity.html#TauCeti.abs_sub_shannon_le))

### Notable definitions and infrastructure

- **Isometric invariance of the relative entropy**: `D(VρVᴴ ‖ VσVᴴ) = D(ρ ‖ σ)` and `S(VρVᴴ) = S(ρ)` for `Vᴴ V = 1`. It reduces a Stinespring channel to a partial trace. ([`relativeEntropy_conj_isometry`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Isometry.html#Matrix.relativeEntropy_conj_isometry))
- **Kronecker additivity of the relative entropy**: `D(ρ₁ ⊗ ρ₂ ‖ σ₁ ⊗ σ₂) = Tr ρ₂ · D(ρ₁ ‖ σ₁) + Tr ρ₁ · D(ρ₂ ‖ σ₂)` in `EReal`, including `⊤` and with no nonvanishing hypothesis. ([`relativeEntropy_kronecker`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Isometry.html#Matrix.relativeEntropy_kronecker))
- **The perspective under positive maps**: `opMean f (Φ A) (Φ B) ≤ Φ (opMean f A B)` for operator convex `f`. ([`opMean_map_le_map_opMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.opMean_map_le_map_opMean))

### Roadmap coverage

**Layer 1** is done except the uniqueness of the Gibbs maximiser. **Layer 2** is partial:
- Proved: the EENG theorem, the positive-map inequality, Lieb's tensor form, the commuting perspective for the weighted geometric mean, and joint convexity and subadditivity of `D` on positive definite pairs.
- Not found in the tree: the general commuting perspective `D f(C D⁻¹)`, maximal `f`-divergence monotonicity, Ando's tensor form, the Lieb and Ando trace forms, Hasegawa's divergences, the skew information, `tendsto_relativeEntropy`, and the positive semidefinite `EReal` joint convexity.

**Layer 3** is partial. Section 3.1 is done. Data processing under Kraus channels, Petz–Rényi monotonicity, trace-norm contraction, quantum Pinsker, the mutual-information identity and Holevo's bound were not found. **Layer 4** is partial: Audenaert's Shannon bound is proved, but purifications, Araki–Lieb and Fannes–Audenaert were not found. **Layer 5** is partial. Section 5.2 is done in C⋆-algebra generality. Compounds have [Cauchy–Binet](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Compound.html#Matrix.compound_mul), the adjoint rule, unitarity and an operator-norm formula. Preservation of Hermitian and positive semidefinite matrices, the eigenvalue-product rule and real powers of compounds were not found, and neither were Araki's log-majorization, Araki–Lieb–Thirring and Lieb–Thirring.

## The frontier

- **Data processing for channels** (3.2): what remains is to write a Kraus channel as a partial trace after an isometry and apply [partial-trace monotonicity](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StrongSubadditivity.html#Matrix.PosDef.relativeEntropy_partialTraceRight_le). That monotonicity covers only positive definite pairs, so the semidefinite support cases still need an argument. Quantum Pinsker and Holevo come after this.
- **Ando's tensor form and the trace forms** (2.2): Ando needs operator convexity of `t^α` for `α ∈ [-1, 0] ∪ [1, 2]`, which was not found as a statement. For `α ∈ [1, 2]` the Bendat–Sherman criterion in the tree together with the new operator monotonicity of `t^(α-1)` looks like a short route. The trace forms need the identity `Tr (Kᴴ X K Y) = ⟨vec K, (X ⊗ Yᵀ) vec K⟩`. Skew information, Hasegawa and semidefinite joint convexity of `D` wait on Lieb's trace form.
- **Uniqueness in the Gibbs variational principle** (1.3): show that equality forces `ρ = e^H / Tr e^H`. It should follow from [the vanishing case of relative entropy](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.PosSemidef.relativeEntropy_eq_zero_iff), and it would close Layer 1.
- **Araki–Lieb–Thirring** (5.1, 5.3): with Cordes in hand, what is missing is the complex compound calculus (positivity, eigenvalues and powers of `∧ᵏA`). After that come Araki's log-majorization and its transfer to traces through EigenvalueAndSingularValueInequalities, Section 1.1.
- **Fannes–Audenaert and purifications** (4.1, 4.2): the quantum bound needs the two-sided trace-norm eigenvalue bound of EigenvalueAndSingularValueInequalities, Section 3.3, whose status is not established here. Araki–Lieb needs purifications.
