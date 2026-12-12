<!--tauceti-status:v1 {"roadmap":"QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 done; Fourier normalization and exponential density, Sobolev scales, Ψ^m, S^m_δ and the operator algebra (§§0.1–0.4, 0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the §5.2 stability theorem (needs Hilbert–Mumford), orthogonal Lemmas 14.4/14.8, and §§5.1, 5.3–5.10","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"101d9e8febdc946e4899c7ef1e4b34be15144f4a6d30a4b7ffc0d018b6cd2285","roadmap":"QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups

This file documents the status of the QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The quantization map of Layer 0 (§0.5) is in place, with its cutoffs, its elementary bound, its adjoint and its covariance. A few matrix-level ingredients of the Layer 5 stability criterion exist in the unitary case. The rest of Layer 0 (Fourier normalization, Sobolev scales, operator and symbol classes) has not started. Neither have the uniform calculus of Layer 1, the reductive-group layers 2–4, or the automorphic layers 6–9.

### Named results

- **The L¹ bound for quantization** — on a unitary representation, ‖Op(b, χ) v‖ is at most the L¹ norm of χ times the Fourier transform of b, times ‖v‖ (NV Lemma 8.8): [`ContRepresentation.norm_quantize_le`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Basic.html#ContRepresentation.norm_quantize_le).
- **The adjoint formula** — for an even continuous compactly supported cutoff, the adjoint of the quantization of b is the quantization of its complex conjugate (NV §2.3): [`ContRepresentation.inner_quantize_left`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Basic.html#ContRepresentation.inner_quantize_left).
- **Covariance of the quantization** — conjugating Op(b, χ) by π(g) gives the quantization of the symbol moved by the coadjoint action, against the cutoff moved by the adjoint action (NV §2.4): [`ContRepresentation.map_quantize_map_inv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Covariance.html#ContRepresentation.map_quantize_map_inv). The [rescaled version](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Covariance.html#ContRepresentation.map_quantize_comp_smul_map_inv) holds for Op_h.
- **The cyclicity criterion for disjoint spectra, unitary case** — the characteristic polynomials of a bordered matrix and its leading block are coprime exactly when the bordered system is observable and controllable (NV Lemma 14.8): [`Matrix.isCoprime_charpoly_toBlocks₁₁_iff_isObservable_and_isControllable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Bordered.html#Matrix.isCoprime_charpoly_toBlocks₁₁_iff_isObservable_and_isControllable). Its companion [common-eigenvalue lemma](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Bordered.html#Matrix.isRoot_charpoly_and_isRoot_charpoly_toBlocks₁₁_iff) is NV Lemma 14.4.
- **The Hautus test** — over an algebraically closed field, a pair is controllable exactly when no left eigenvector of A annihilates the columns of B: [`Matrix.isControllable_iff_forall_vecMul_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isControllable_iff_forall_vecMul_eq_smul). The dual statement is [the test for observability](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isObservable_iff_forall_mulVec_eq_smul).

### Notable definitions and infrastructure

- **The quantization map** [`ContRepresentation.quantize`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Basic.html#ContRepresentation.quantize) integrates (χ · 𝓕 b)(x) π(exp x) over the Lie algebra, in the η-coordinate fixed by the roadmap's conventions. It is linear in the symbol for integrable symbols and vanishes on non-integrable ones. This is the object every later layer estimates.
- **Quantization cutoffs** [`TauCeti.IsQuantizationCutoff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Cutoff.html#TauCeti.IsQuantizationCutoff) have the closure properties that cutoff-independence arguments need. Cutoffs [exist in every neighbourhood of 0](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Cutoff.html#TauCeti.exists_isQuantizationCutoff), and they are stable under products, convex combinations and transport by linear automorphisms.

### Roadmap coverage

Layer 0 is partial. §0.5 is essentially complete: all five listed properties of `quantize` are proved, together with the cutoff API. §0.1 (the imaginary dual, the Schwartz-space transforms and the exponential density j), §0.2 (Sobolev scales), §0.3 (Ψ^m), §0.4 (S^m_δ) and §0.6 (the operator algebra) have not started. Layer 5 is partial only in a thin sense. The unitary standard-model forms of Lemmas 14.4 and 14.8 are proved at the level of matrices, but the §5.2 stability theorem itself is not, and neither is anything from §5.1 or §§5.3–5.10. Layers 1–4 and 6–9 are untouched.

## The frontier

- **The rest of Layer 0's analytic scaffolding (§§0.1, 0.4)**: the Fourier normalization on Schwartz spaces, the exponential density j with its evenness for unimodular groups, and the symbol classes S^m_δ. These need only Mathlib and LieGroups inputs, so they are the nearest targets.
- **Representation Sobolev scales and commutator classes (§§0.2–0.3)**: these need the Nelson operator from NoncompactQuantumSymmetry M0 and the powers of Δ from UnboundedOperators UO-A01.
- **The star-product composition law (§1.1)**: Op(a)Op(b) = Op(a ⋆ b) for Schwartz symbols. `quantize` is ready for it, but it still needs the local BCH logarithm from LieGroups Layer 3.
- **The disjoint-spectrum stability theorem (§5.2)**: the equivalence between H-stability (closed orbit, finite stabilizer) and coprime spectral polynomials. It needs the orthogonal analogues of Lemmas 14.4 and 14.8, and it is blocked on the linear Hilbert–Mumford criterion (gap:hilbert-mumford-linear in AlgebraicModuliForArithmeticGeometry).
- **The uniform order-zero bound (§1.9)**: the first main theorem, which depends on all of §§0.2–0.4 and §§1.1–1.6.
