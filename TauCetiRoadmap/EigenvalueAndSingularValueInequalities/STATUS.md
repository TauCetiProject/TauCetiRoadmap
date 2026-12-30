<!--tauceti-status:v1 {"roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"980ce426152a35d4ae1a77478cf2017116541eb0c7172783fa72790c27c11cce","roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: EigenvalueAndSingularValueInequalities

This file documents the status of the EigenvalueAndSingularValueInequalities roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All seven layers are done. The last open items were Horn's converse of Weyl's theorem and Mirsky's lemma (5.5), and both are now in the tree.

### Named results

- **Horn's converse of Weyl's theorem** — take decreasing nonnegative `σ` and complex `μ` with decreasing moduli, satisfying Weyl's product inequalities `∏_{i<k} ‖μᵢ‖ ≤ ∏_{i<k} σᵢ` with equality of the full products. Then some upper triangular matrix has diagonal `μ` and singular values `σ` ([`exists_isUpperTriangular_singularValues_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Triangular.html#Matrix.exists_isUpperTriangular_singularValues_eq)). Together with Weyl's direction it gives an exact characterization of the triangular diagonals in the unitary orbit `UAV` ([`exists_unitary_mul_mul_unitary_isUpperTriangular_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Triangular.html#Matrix.exists_unitary_mul_mul_unitary_isUpperTriangular_iff)).
- **The Grone–Johnson–Sá–Wolkowicz theorem** — on a finite index type, every partially positive definite matrix with pattern `G` has a positive definite completion exactly when `G` is chordal ([`isChordal_iff_forall_exists_posDef_completion`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Completion/Chordal.html#SimpleGraph.isChordal_iff_forall_exists_posDef_completion)).
- **Lidskii's theorem** — for symmetric `T`, `S`, the shift `λ↓(T + S) − λ↓(T)` lies in the convex hull of the permutations of `λ↓(S)` ([`eigenvalues_add_sub_mem_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/Lidskii/Basic.html#LinearMap.IsSymmetric.eigenvalues_add_sub_mem_convexHull)). The two-sided Lidskii–Mirsky bounds in every unitarily invariant seminorm follow from it.
- **Weyl's majorant theorem** — the product of the `k` largest eigenvalue moduli of an operator is at most the product of its `k` largest singular values, with equality at full dimension ([`prod_eigenvalueModuli_le_prod_singularValues`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/WeylMajorant.html#LinearMap.prod_eigenvalueModuli_le_prod_singularValues)). Yamamoto's theorem refines it: `sᵢ(Tᵐ)^(1/m) → |λ|ᵢ(T)` for every `i` ([`tendsto_singularValues_pow_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/Yamamoto.html#LinearMap.tendsto_singularValues_pow_rpow)).
- **The maximum-determinant completion** — a partial matrix with a positive definite completion has one of largest determinant, with no chordality assumed. It is the only positive definite completion whose inverse vanishes off the pattern ([`exists_posDef_completion_isGreatest_det`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Completion/MaxDet/Basic.html#SimpleGraph.exists_posDef_completion_isGreatest_det)).

### Notable definitions and infrastructure

- **Eigenvalue moduli** ([`eigenvalueModuli`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/EigenvalueModuli.html#LinearMap.eigenvalueModuli)): the decreasing, zero-padded moduli of the eigenvalues of an arbitrary operator. Weyl's theorem, Lidskii's theorem for positive products and Yamamoto's theorem are stated in these terms.
- **Mirsky's lemma and its converse** ([`prod_re_det_leadingBlock_succ_div_le_prod_eigenvalues₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/LeadingMinor.html#Matrix.PosDef.prod_re_det_leadingBlock_succ_div_le_prod_eigenvalues₀), [`exists_posDef_eigenvalues₀_eq_and_re_det_leadingBlock_succ_div_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/LeadingMinor.html#Matrix.exists_posDef_eigenvalues₀_eq_and_re_det_leadingBlock_succ_div_eq)): the ratios of consecutive leading principal minors of a positive definite matrix are log-majorized by its eigenvalues, and every such configuration occurs. The Cholesky factor of the realizing matrix is what produces Horn's triangular matrix.
- **Partial positive definiteness** ([`IsPartiallyPosDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Completion/Basic.html#SimpleGraph.IsPartiallyPosDef)): positive definiteness of the principal submatrices on cliques of the pattern. Because of it, no completion statement depends on the unspecified entries.

### Roadmap coverage

Every layer is done. Layers 1 and 2 cover weak log-majorization and the triangularization, compression and exterior-power toolkit. Layer 3 covers Wielandt's principle, Lidskii, Lidskii–Mirsky, converse interlacing and Hoffman–Wielandt for normal matrices. Layer 4 covers Rotfel'd, Thompson's triangle inequality and the real-part theory. Layer 5, the last to close, now has Horn's converse and Mirsky's lemma alongside Weyl, Horn's product inequality, Thompson's product majorization, Gelfand–Naimark, both bounds for positive products and Yamamoto. Weyl's power-sum inequality now also holds for any `k` characteristic roots ([`sum_norm_rpow_le_of_le_roots_charpoly`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/RootSums.html#LinearMap.sum_norm_rpow_le_of_le_roots_charpoly)). Layer 6 has Oppenheim's chain, Schur's lower eigenvalue bound and the Ky Fan sums of a Hadamard product. Layer 7 has the one-edge chordal extension, Grone–Johnson–Sá–Wolkowicz, banded completions and the maximum-determinant completion in its general and chordal forms.

## The frontier

- **No roadmap target remains open.** Every gap named in earlier reports is now closed in the tree. Further work would come from a revised README, or from the downstream roadmaps the README lists as consumers of these layers.
