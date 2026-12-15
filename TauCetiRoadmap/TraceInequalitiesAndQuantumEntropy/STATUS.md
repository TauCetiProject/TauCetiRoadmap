<!--tauceti-status:v1 {"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness half of the Gibbs variational principle: equality only at the Gibbs state","state":"partial"},{"id":"Layer 2","remaining":"commuting perspective, maximal f-divergence monotonicity, Lieb/Ando tensor and trace forms, Hasegawa, skew information, PSD joint convexity of D","state":"partial"},{"id":"Layer 3","remaining":"isometric invariance, Kronecker additivity, data processing for channels, Petz–Rényi, trace-norm contraction, Pinsker, Holevo","state":"untouched"},{"id":"Layer 4","remaining":"purifications, Araki–Lieb, Audenaert and Fannes–Audenaert continuity bounds","state":"untouched"},{"id":"Layer 5","remaining":"Hermitian/PSD and spectral rules and real powers for compounds; Cordes; Araki–Lieb–Thirring; Lieb–Thirring","state":"partial"}],"readme_sha":"65b88e47c28e3e6196e224109e3acfef8b762f9ba08c4c7abb9e7a90d5bf1394","roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: TraceInequalitiesAndQuantumEntropy

This file documents the status of the TraceInequalitiesAndQuantumEntropy roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (trace functions) is done except one direction of an equality case: Peierls, the Klein family, Gibbs and Peierls–Bogoliubov are all proved. In Layer 2 the operator perspective theorem has landed, but none of the Lieb, Ando or skew-information statements has. Layers 3 and 4 have not begun, and Layer 5 has only part of its compound-matrix groundwork.

### Named results

- **The Effros–Ebadian–Nikoufar–Gharakhanlu theorem**: a function is operator convex on `(0, ∞)` exactly when its operator perspective `(C, D) ↦ D^(1/2) f(D^(-1/2) C D^(-1/2)) D^(1/2)` is jointly convex on positive definite pairs of every size. ([`isOperatorConvexOn_Ioi_iff_opMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.isOperatorConvexOn_Ioi_iff_opMean))
- **The equality case of Klein's inequality**: for positive semidefinite `ρ`, `σ`, `D(ρ ‖ σ) = Tr ρ - Tr σ` only when `ρ = σ`. ([`relativeEntropy_eq_re_trace_sub_trace_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.PosSemidef.relativeEntropy_eq_re_trace_sub_trace_iff))
- **The Gibbs variational principle**: for Hermitian `H` and a density matrix `ρ`, `Tr (ρ H) + S(ρ) ≤ log Tr e^H`, with equality at the Gibbs state `e^H / Tr e^H`. ([`re_trace_mul_add_vonNeumannEntropy_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Gibbs.html#Matrix.PosSemidef.re_trace_mul_add_vonNeumannEntropy_le))
- **The Peierls–Bogoliubov inequality**: `Tr (e^H P) / Tr e^H ≤ log Tr e^(H + P) - log Tr e^H` for Hermitian `H`, `P`. ([`peierls_bogoliubov`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy/Gibbs.html#Matrix.IsHermitian.peierls_bogoliubov))
- **Peierls's inequality**: for `f` convex and any orthonormal basis `(uᵢ)`, `∑ᵢ f(⟨uᵢ, A uᵢ⟩) ≤ Tr f(A)`. ([`sum_le_re_trace_cfc`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.sum_le_re_trace_cfc))

### Notable definitions and infrastructure

- **The generalized Klein inequality**: if `∑ᵢ fᵢ(a) gᵢ(h) ≥ 0` on the spectra of `A` and `B`, then `Tr ∑ᵢ fᵢ(A) gᵢ(B) ≥ 0`. The derivative form of Klein's inequality follows from it. ([`re_trace_sum_cfc_mul_cfc_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/FunctionalCalculus.html#TauCeti.re_trace_sum_cfc_mul_cfc_nonneg))
- **The logarithmic double sum**: `Tr ρ (log ρ - log σ) - Tr ρ + Tr σ` is written as a sum over pairs of eigenvectors, weighted by their squared overlaps. The equality cases come from this sum. ([`re_trace_mul_cfc_log_sub_sub_re_trace_sub_eq_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.IsHermitian.re_trace_mul_cfc_log_sub_sub_re_trace_sub_eq_sum))
- **The perspective under positive maps**: `opMean f (Φ A) (Φ B) ≤ Φ (opMean f A B)` for operator convex `f` and a positive linear map `Φ`. ([`opMean_map_le_map_opMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OperatorPerspective.html#TauCeti.opMean_map_le_map_opMean))

### Roadmap coverage

**Layer 1** is partial only by a hair: everything is proved except the uniqueness half of the Gibbs equality case, that the Gibbs state is the only maximiser.

**Layer 2** is partial:
- In Section 2.1, the EENG theorem and the positive-map inequality are proved. The commuting perspective `D f(C D⁻¹)` and the trace-form monotonicity of maximal `f`-divergences were not found in the tree.
- Sections 2.2 and 2.3 are not established. The tensor and trace forms of Lieb and Ando, Hasegawa's divergences and the Wigner–Yanase–Dyson skew information were not found.
- In Section 2.4, the tree has joint convexity ([`relativeEntropy_smul_add_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StrongSubadditivity.html#Matrix.PosDef.relativeEntropy_smul_add_smul_le)) and joint subadditivity of `D`, but only for positive definite matrices. It does not have the positive semidefinite, `EReal`-valued version or the derivative formula `tendsto_relativeEntropy`.

**Layers 3 and 4** are untouched. The searches found none of the following: isometric invariance, Kronecker additivity, data processing under channels, Petz–Rényi monotonicity, trace-norm contraction, quantum Pinsker, the mutual-information identity, Holevo's bound, purifications, Araki–Lieb, or the bounds of Audenaert and Fannes–Audenaert. The tree does have monotonicity of `D` under the partial trace for positive definite pairs, which is Layer 3's main input.

**Layer 5** is partial. Compound matrices exist with [Cauchy–Binet](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Compound.html#Matrix.compound_mul), the adjoint rule and preservation of unitarity. Not found: preservation of Hermitian and positive semidefinite matrices, the eigenvalue-product rule, real powers of compounds, Cordes, Araki–Lieb–Thirring and Lieb–Thirring.

## The frontier

- **Uniqueness in the Gibbs variational principle** (1.3): show that equality forces `ρ = e^H / Tr e^H`. It should follow from [the vanishing case of relative entropy](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Entropy.html#Matrix.PosSemidef.relativeEntropy_eq_zero_iff), since the gap is `D(ρ ‖ σ)` at the Gibbs state, and it closes Layer 1.
- **The rest of Section 2.1**: the commuting perspective `opMean f D C = D f(C D⁻¹)`, and the monotonicity of maximal `f`-divergences under trace-preserving positive maps, which is the positive-map inequality after taking traces.
- **Lieb and Ando in tensor and trace form** (2.2): these apply the EENG theorem to the commuting pair `A ⊗ 1`, `1 ⊗ B`. They need the operator convexity or concavity of `t^α` from OperatorMonotoneFunctionsAndMatrixMeans, Section 2.6, whose status is not established here. Hasegawa and the skew information wait on these.
- **Joint convexity of `D` on positive semidefinite pairs** (2.4): the positive definite case exists. What remains is the `EReal` statement with the kernel condition, either through the derivative formula or by approximation.
- **Isometric invariance and Kronecker additivity** (3.1): these need only Layer 1. With the existing partial-trace monotonicity of `D`, they give data processing for Kraus channels, though that monotonicity covers positive definite pairs only.
