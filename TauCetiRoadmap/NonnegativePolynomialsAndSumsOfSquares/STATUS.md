<!--tauceti-status:v1 {"roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"1a2d8418571b54826d740ac2471ee277b1bd3f69ea7d1893959d71f941114df2","roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: NonnegativePolynomialsAndSumsOfSquares

This file documents the status of the NonnegativePolynomialsAndSumsOfSquares roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. That covers the Gram matrix and Newton polytope theory, Hilbert's positive and negative cases, the classical counterexamples, and Pólya's theorem with its sum-of-squares certificate for even positive definite forms. The development also goes past the roadmap to Hilbert's full classification of nonnegative forms, with only the ternary quartics excluded, which the roadmap places out of scope.

### Named results

- **Hilbert's classification of nonnegative forms** — for `(n, d) ≠ (3, 2)`, every nonnegative real form of degree `2d` in `n` variables is a sum of squares exactly when `n ≤ 2` or `d ≤ 1` ([`TauCeti.forall_nonneg_isHomogeneous_isSumSq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Homogeneous/SumsOfSquares.html#TauCeti.forall_nonneg_isHomogeneous_isSumSq_iff)). The negative direction is [`TauCeti.exists_nonneg_isHomogeneous_not_isSumSq`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NonnegNotSumSq/Hilbert.html#TauCeti.exists_nonneg_isHomogeneous_not_isSumSq), which starts from the Motzkin form and the Choi–Lam quartic.
- **The classical nonnegative polynomials that are not sums of squares** — the Motzkin polynomial ([`TauCeti.not_isSumSq_motzkin`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Motzkin.html#TauCeti.not_isSumSq_motzkin)), the Choi–Lam form `S` ([`TauCeti.not_isSumSq_choiLamS`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/ChoiLam.html#TauCeti.not_isSumSq_choiLamS)) and Robinson's form ([`TauCeti.not_isSumSq_robinson`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Robinson.html#TauCeti.not_isSumSq_robinson)) are not sums of squares over any nontrivial formally real coefficient ring.
- **Pólya's theorem with the Powers–Reznick bound** — a form at least `λ > 0` on the standard simplex, with bounded scaled coefficients, has all coefficients positive after multiplication by `(x₁ + ⋯ + xₙ)^N` once `N` passes an explicit bound. It is proved over any linearly ordered field ([`MvPolynomial.IsHomogeneous.coeff_sum_X_pow_mul_pos`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Polya.html#MvPolynomial.IsHomogeneous.coeff_sum_X_pow_mul_pos)). A qualitative form for real forms positive on the simplex [also exists](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Polya.html#MvPolynomial.IsHomogeneous.eventually_coeff_sum_X_pow_mul_pos).
- **Pólya's certificate for even positive definite forms** — for a positive even exponent `p`, `(x₁ᵖ + ⋯ + xₙᵖ)^N f(x₁ᵖ, …, xₙᵖ)` is a sum of squares for all large `N`. The roadmap's target is the case `p = 2` ([`MvPolynomial.IsHomogeneous.eventually_isSumSq_sum_X_pow_pow_mul_expand`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Polya.html#MvPolynomial.IsHomogeneous.eventually_isSumSq_sum_X_pow_pow_mul_expand)).
- **Hilbert's positive cases** — a nonnegative real polynomial in one variable is a sum of two squares ([`Polynomial.exists_eq_sq_add_sq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/SumTwoSquares.html#Polynomial.exists_eq_sq_add_sq_of_nonneg)), as is a nonnegative binary form. A nonnegative polynomial of degree at most two is a sum of squares ([`MvPolynomial.isSumSq_of_totalDegree_le_two`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/SumsOfSquares.html#MvPolynomial.isSumSq_of_totalDegree_le_two)).

### Notable definitions and infrastructure

- **The Gram matrix criterion** — a real polynomial is a sum of squares supported on a finite exponent set `M` exactly when it is `∑ Q_{αβ} x^{α+β}` for a positive semidefinite `Q` indexed by `M` ([`MvPolynomial.exists_sum_sq_iff_exists_posSemidef`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Basic.html#MvPolynomial.exists_sum_sq_iff_exists_posSemidef)). A sharper form gives exactly `|M|` squares, which yields the [`C(n + d, d)` bound on the number of squares](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Number.html#IsSumSq.exists_eq_sum_sq_choose). The same criterion drives the degree-two case.
- **The Newton polytope and Reznick's half-polytope theorem** — if `f = ∑ qₖ²`, twice every exponent of every `qₖ` lies in the [Newton polytope](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.newtonPolytope) of `f` ([`MvPolynomial.two_smul_exponentVector_mem_newtonPolytope`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.two_smul_exponentVector_mem_newtonPolytope)). Every term-inspection argument behind the counterexamples rests on this.
- **Vandermonde's identity for falling factorials** — the multinomial count that compares `x^α` with its falling-factorial approximation in Pólya's theorem ([`Finset.sum_piAntidiag_multinomial_mul_prod_descFactorial`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/Vandermonde.html#Finset.sum_piAntidiag_multinomial_mul_prod_descFactorial)).

### Roadmap coverage

Every layer is done:

- **Layer 1**: 1.1 (the Gram matrix criterion), 1.2 (Newton polytopes) and 1.3 (the number of squares).
- **Layer 2**: 2.1 (one variable) and 2.2 (degree at most two). The binary-form remark is also proved.
- **Layer 3**: the Motzkin, Choi–Lam and Robinson counterexamples (3.1–3.3) and the negative half of Hilbert's theorem (3.4).
- **Layer 4**: Pólya's theorem with the Powers–Reznick bound (4.1) and the even positive definite case (4.2).

## The frontier

- **Nothing owned by the roadmap remains.** Every target named under "Scope and ownership" in the README has a proof in the tree.
- **Ternary quartics** — the one case missing from Hilbert's classification, that nonnegative ternary quartics are sums of three squares of quadratic forms. The README places it out of scope, and nothing in the tree proves it.
- **Beyond the roadmap** — the README names Artin's solution of Hilbert's 17th problem and the Positivstellensätze as later work for which this roadmap is a foundation. Nothing for them appears under this roadmap's modules.
