<!--tauceti-status:v1 {"roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b","ts":"2026-12-08T20:24:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Wielandt's principle for compressions, Lidskii's majorization, the Lidskii–Mirsky bounds, converse Cauchy interlacing","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Gelfand–Naimark, Lidskii for positive products, Yamamoto's theorem, Horn's converse and Mirsky's lemma","state":"partial"},{"id":"Layer 6","remaining":"Schur's lower eigenvalue bound and the Ky Fan sums for singular values of Hadamard products","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3fcf6797ded9f992abdb1dc47194eb0e8870ba2e06eecded0041c2635f2cc33e","roadmap":"EigenvalueAndSingularValueInequalities","to_sha":"70d971189362b2c60fdf625255b49f6629e59e4b"}-->
# Status: EigenvalueAndSingularValueInequalities

This file documents the status of the EigenvalueAndSingularValueInequalities roadmap up until `70d9711` (2026-12-08T20:24:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 are done: weak log-majorization, the triangularization and compression toolkit, and the singular values of sums and real parts. Layers 3, 5 and 6 each have their first headlines, among them Wielandt's minimax principle, Weyl's majorant theorem and Oppenheim's inequality. The positive definite completions of Layer 7 have not begun.

### Named results

- **Weyl's majorant theorem** — the product of the `k` largest eigenvalue moduli of an operator is at most the product of its `k` largest singular values, with equality at full dimension ([`prod_eigenvalueModuli_le_prod_singularValues`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/WeylMajorant.html#LinearMap.prod_eigenvalueModuli_le_prod_singularValues)). Its `φ`-sum form is also in ([`sum_comp_eigenvalueModuli_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/WeylMajorant.html#LinearMap.sum_comp_eigenvalueModuli_le)).
- **Wielandt's minimax principle** — for indices `i₀ < ⋯ < i_{k-1}`, the sum `∑ⱼ λ_{iⱼ}(T)` is the maximum over flags with `dim Mⱼ = iⱼ + 1` of the minimum of `∑ⱼ re⟪T xⱼ, xⱼ⟫` over orthonormal `xⱼ ∈ Mⱼ` ([`wielandt_minimax`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/Wielandt.html#LinearMap.IsSymmetric.wielandt_minimax)).
- **Thompson's matrix triangle inequality** — for any `A`, `B` there are unitaries `U`, `V` with `|A + B| ≤ U|A|U⁻¹ + V|B|V⁻¹` in the Loewner order ([`exists_unitary_operatorAbs_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/RealPart.html#LinearMap.exists_unitary_operatorAbs_add_le)).
- **Rotfel'd's inequality** — for `f` nonnegative and concave on `[0, ∞)`, `∑ f(sⱼ(A + B)) ≤ ∑ f(sⱼ(A)) + ∑ f(sⱼ(B))` ([`sum_comp_singularValues_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/EigenvalueInequalities/SingularValuesAdd.html#LinearMap.sum_comp_singularValues_add_le)).
- **Oppenheim's inequality** — for positive semidefinite `A`, `B`, `det A det B ≤ det A ∏ bᵢᵢ ≤ det(A ∘ B) ≤ ∏ aᵢᵢ bᵢᵢ`, with Schur's and Hadamard's bounds on either side ([`det_mul_prod_diag_le_det_hadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/Oppenheim.html#TauCeti.det_mul_prod_diag_le_det_hadamard)).

### Notable definitions and infrastructure

- **Weak log-majorization** ([`IsWeaklyLogMajorizedBy`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LogMajorization.html#TauCeti.IsWeaklyLogMajorizedBy)) — prefix products of antitone nonnegative tuples, with zeros allowed. Its transfer to `φ`-sums is what turns Weyl's and Horn's product inequalities into sum inequalities.
- **Eigenvalue moduli** ([`eigenvalueModuli`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/EigenvalueModuli.html#LinearMap.eigenvalueModuli)) — the decreasing, zero-padded moduli of the eigenvalues of an arbitrary operator. The product of the top `k` is the norm of the determinant on some `k`-dimensional invariant subspace ([`exists_prod_eigenvalueModuli_eq_norm_det_restrict`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/EigenvalueModuli.html#LinearMap.exists_prod_eigenvalueModuli_eq_norm_det_restrict)), which is how Weyl's theorem was proved and how Yamamoto's theorem is planned.
- **Schur triangularization** — every submultiset of the eigenvalues is carried by an invariant subspace ([`exists_invariant_finrank_eq_roots_charpoly_restrict`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Triangularization.html#LinearMap.exists_invariant_finrank_eq_roots_charpoly_restrict)).

### Roadmap coverage

Layers 1, 2 and 4 are done. Layer 4 now has Thompson's triangle inequality and Rotfel'd's inequality, alongside Fan–Hoffman, Ky Fan's real-part majorization, the unitary comparison, Ostrowski–Taussky and the Rotfel'd–Thompson majorization. Layer 3 is partial. Wielandt's minimax principle with its complementary-flags lemma (3.1) and the normal Hoffman–Wielandt inequality (3.5) are in. Wielandt's principle for compressions, Lidskii's majorization, the Lidskii–Mirsky bounds and converse interlacing are not. Layer 5 is partial. Weyl's majorant theorem and Weyl's inequalities (5.1) are in, as are Horn's product inequality with its weak log-majorization and sum forms and Thompson's product majorization. Gelfand–Naimark, Lidskii for positive products, Yamamoto's theorem, Horn's converse and Mirsky's lemma are not. Layer 6 is partial: Oppenheim's chain is in, but Schur's lower eigenvalue bound and the Ky Fan sums for Hadamard products are not. Layer 7 is untouched, and it needs chordal graphs from PerfectAndChordalGraphs.

## The frontier

- **Wielandt's principle for compressions, then Gelfand–Naimark** — the minimax principle for sums is in. The compression form, for any monotone symmetric `Φ` of the compression eigenvalues, is what Gelfand–Naimark uses with `Φ` the product. Lidskii for positive products follows from Gelfand–Naimark.
- **Lidskii's majorization and the Lidskii–Mirsky bounds** — `λ↓(T + S) − λ↓(T)` in the permutation hull of `λ↓(S)`. The README's route takes Lidskii's inequality from SpectralSteepestDescent, but notes that Wielandt's principle, now in, also gives it. The two-sided gauge bounds then follow through Tau Ceti's Fan dominance.
- **Yamamoto's theorem** — `sᵢ(Tᵐ)^(1/m) → |λ|ᵢ(T)`. It needs only the invariant-subspace triangularization, Courant–Fischer and Gelfand's spectral radius formula, all of which the roadmap lists as available, and it is independent of the other open items.
- **The rest of Layer 6** — Schur's lower eigenvalue bound for `A ∘ B` is a short consequence of the Schur product theorem. The Ky Fan sums `∑_{i<k} sᵢ(A ∘ B) ≤ ∑_{i<k} sᵢ(A) sᵢ(B)` need the weighted bound of Horn–Johnson Thm 5.5.19 and the forward Schur–Horn theorem.
- **Converse interlacing, then Horn's converse of Weyl's theorem** — converse interlacing (3.4) is a characteristic-polynomial computation. It feeds the converse direction of Mirsky's lemma, which with Cholesky factorization gives Horn's converse (5.5).
