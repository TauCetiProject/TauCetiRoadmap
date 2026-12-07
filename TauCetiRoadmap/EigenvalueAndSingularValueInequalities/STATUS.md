<!--tauceti-status:v1 {"roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Wielandt's minimax principle and its compression form, Lidskii's majorization, the Lidskii–Mirsky bounds, converse Cauchy interlacing","state":"partial"},{"id":"Layer 4","remaining":"Thompson's matrix triangle inequality and Rotfel'd's inequality","state":"partial"},{"id":"Layer 5","remaining":"Weyl's majorant theorem, Thompson's product majorization, Gelfand–Naimark, Lidskii for positive products, Yamamoto, Mirsky's lemma, Horn's converse","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3fcf6797ded9f992abdb1dc47194eb0e8870ba2e06eecded0041c2635f2cc33e","roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EigenvalueAndSingularValueInequalities

This file documents the status of the EigenvalueAndSingularValueInequalities roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two foundational layers, weak log-majorization and the triangularization, compression and exterior-power toolkit, are done. Each of the next three layers has one or more of its headlines: Horn's product inequality, the normal Hoffman–Wielandt inequality and most of the real-part theory. The Hadamard-product and positive-definite-completion layers have not begun.

### Named results

- **Horn's product inequality** — for rectangular maps over `ℝ` or `ℂ`, the product of the `k` largest singular values of `AB` is at most `∏_{i<k} σᵢ(A) σᵢ(B)`, for every `k` ([`prod_singularValues_comp_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularValues/Compression.html#LinearMap.prod_singularValues_comp_le)).
- **The Hoffman–Wielandt inequality for normal operators** — for normal `T`, `S`, one matching of their eigenvalues has squared distance at most `‖T − S‖²_F` and another has squared distance at least `‖T − S‖²_F` ([`exists_perm_sum_sq_le_and_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HoffmanWielandt/Normal.html#TauCeti.exists_perm_sum_sq_le_and_le)).
- **The Fan–Hoffman inequality** — the `j`-th eigenvalue of the Hermitian part of `T` is at most the `j`-th singular value of `T` ([`eigenvalues_le_singularValues_of_two_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/RealPart.html#LinearMap.IsSymmetric.eigenvalues_le_singularValues_of_two_smul_eq)).
- **Ky Fan's real-part majorization** — the real parts of the eigenvalues of `T` lie in the permutation hull of the eigenvalues of its Hermitian part ([`re_eigenvalues_mem_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/HermitianPart.html#LinearMap.IsSymmetric.re_eigenvalues_mem_convexHull)).
- **The Ostrowski–Taussky inequality** — if the Hermitian part `H` of a complex square matrix `A` is positive semidefinite, then `|det H| ≤ |det A|` ([`norm_det_le_norm_det_of_two_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/OstrowskiTaussky.html#Matrix.PosSemidef.norm_det_le_norm_det_of_two_smul_eq)).

### Notable definitions and infrastructure

- **Weak log-majorization** ([`IsWeaklyLogMajorizedBy`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LogMajorization.html#TauCeti.IsWeaklyLogMajorizedBy)) — prefix products of antitone nonnegative tuples, with zeros allowed. Its transfer to `φ`-sums is what will turn the product inequalities of Layer 5 into sum inequalities.
- **Eigenvalue moduli** ([`eigenvalueModuli`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/EigenvalueModuli.html#LinearMap.eigenvalueModuli)) — the decreasing, zero-padded moduli of the eigenvalues of an arbitrary operator. These are the left-hand side of Weyl's majorant theorem and Yamamoto's theorem.
- **Schur triangularization** — every submultiset of the eigenvalues is carried by an invariant subspace ([`exists_invariant_finrank_eq_roots_charpoly_restrict`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Triangularization.html#LinearMap.exists_invariant_finrank_eq_roots_charpoly_restrict)). The operator is also upper triangular in some orthonormal basis, with any prescribed listing of the eigenvalues on the diagonal ([`exists_orthonormalBasis_isUpperTriangular_diag`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Basic.html#LinearMap.exists_orthonormalBasis_isUpperTriangular_diag)).

### Roadmap coverage

Layers 1 and 2 are done. In Layer 2 this includes the compression determinant bound and the norm of a real exterior power as the product of the top singular values, with its submultiplicativity. Layer 3 is partial: only the normal Hoffman–Wielandt inequality (3.5) is in. Wielandt's minimax principle, Lidskii's majorization, the Lidskii–Mirsky bounds and the converse of Cauchy interlacing have not landed. Layer 4 is partial. Fan–Hoffman, Ky Fan's real-part majorization, the unitary comparison (with `H ≤ U|T|U⁻¹`), Ostrowski–Taussky and the Rotfel'd–Thompson majorization are in. Thompson's matrix triangle inequality and Rotfel'd's inequality are not. Layer 5 is partial: Horn's product inequality is its only headline so far. Layers 6 and 7 are untouched.

## The frontier

- **Weyl's majorant theorem** — `∏_{i<k} |λ|ᵢ(T) ≤ ∏_{i<k} σᵢ(T)`, together with its `φ`-sum forms. Its ingredients have all landed: eigenvalue moduli, the invariant-subspace triangularization, the compression bound and the Layer 1 transfer.
- **Thompson's matrix triangle inequality, then Rotfel'd's inequality** — Fan–Hoffman and the unitary comparison are in, and Thompson's inequality also needs Tau Ceti's polar decomposition. Rotfel'd's inequality then follows from Thompson's inequality and the Rotfel'd–Thompson majorization that has already landed.
- **Thompson's product majorization** — this needs Horn's product inequality, Ky Fan sums and Layer 1, which are all available.
- **Wielandt's minimax principle and Lidskii's majorization** — none of 3.1–3.4 has started. Lidskii's majorization uses the Lidskii inequality from SpectralSteepestDescent, and Gelfand–Naimark (5.2) waits on Wielandt's principle for compressions.
- **Hadamard products and positive definite completions** — Layers 6 and 7 are independent of the rest and untouched. Layer 7 also needs chordal graphs from PerfectAndChordalGraphs.
