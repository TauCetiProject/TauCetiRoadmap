<!--tauceti-status:v1 {"roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"1a2d8418571b54826d740ac2471ee277b1bd3f69ea7d1893959d71f941114df2","roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: NonnegativePolynomialsAndSumsOfSquares

This file documents the status of the NonnegativePolynomialsAndSumsOfSquares roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. That covers the Gram matrix and Newton polytope theory, Hilbert's positive and negative cases with the classical counterexamples, and Pólya's theorem with its sum-of-squares certificate for even positive definite forms. The development goes past the roadmap to Hilbert's full classification of nonnegative forms. Only ternary quartics are excluded, and the README places them out of scope.

### Named results

- **Hilbert's classification of nonnegative forms** — for `(n, d) ≠ (3, 2)`, every nonnegative real form of degree `2d` in `n` variables is a sum of squares exactly when `n ≤ 2` or `d ≤ 1` ([`TauCeti.forall_nonneg_isHomogeneous_isSumSq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Homogeneous/SumsOfSquares.html#TauCeti.forall_nonneg_isHomogeneous_isSumSq_iff)). The negative half, the roadmap's own target, is [`TauCeti.exists_nonneg_isHomogeneous_not_isSumSq`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NonnegNotSumSq/Hilbert.html#TauCeti.exists_nonneg_isHomogeneous_not_isSumSq).
- **The classical nonnegative polynomials that are not sums of squares** — the Motzkin polynomial ([`TauCeti.not_isSumSq_motzkin`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Motzkin.html#TauCeti.not_isSumSq_motzkin)), the Choi–Lam form `S` ([`TauCeti.not_isSumSq_choiLamS`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/ChoiLam.html#TauCeti.not_isSumSq_choiLamS)) and Robinson's form ([`TauCeti.not_isSumSq_robinson`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Robinson.html#TauCeti.not_isSumSq_robinson)) are not sums of squares over any nontrivial formally real coefficient ring.
- **Pólya's theorem with the Powers–Reznick bound** — suppose a form is at least `λ > 0` on the standard simplex and its scaled coefficients are bounded. Then multiplying it by `(x₁ + ⋯ + xₙ)^N` makes every coefficient positive once `N` passes an explicit bound. This is proved over any linearly ordered field ([`MvPolynomial.IsHomogeneous.coeff_sum_X_pow_mul_pos`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Polya.html#MvPolynomial.IsHomogeneous.coeff_sum_X_pow_mul_pos)). For the binary quadratics `x² − c x y + y²` an examples module shows the bound is sharp: [a coefficient vanishes at the threshold](https://taucetiproject.org/docs/TauCeti/Examples/Algebra/MvPolynomial/Polya.html#TauCeti.PolyaChecks.coeff_sum_X_pow_mul_quadratic_eq_zero).
- **Pólya's certificate for even positive definite forms** — for a positive even exponent `p`, `(x₁ᵖ + ⋯ + xₙᵖ)^N f(x₁ᵖ, …, xₙᵖ)` is a sum of squares for all large `N`. The roadmap asks only for the case `p = 2` ([`MvPolynomial.IsHomogeneous.eventually_isSumSq_sum_X_pow_pow_mul_expand`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Polya.html#MvPolynomial.IsHomogeneous.eventually_isSumSq_sum_X_pow_pow_mul_expand)).
- **Hilbert's positive cases** — a polynomial in one variable that is nonnegative is a sum of two squares. This now holds over any ordered real closed field, not only `ℝ` ([`Polynomial.exists_eq_sq_add_sq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/SumTwoSquares.html#Polynomial.exists_eq_sq_add_sq_of_nonneg)). The same holds for nonnegative binary forms. A nonnegative real polynomial of degree at most two is a sum of squares ([`MvPolynomial.isSumSq_of_totalDegree_le_two`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/SumsOfSquares.html#MvPolynomial.isSumSq_of_totalDegree_le_two)).

### Notable definitions and infrastructure

- **The Gram matrix criterion** — a real polynomial is a sum of squares supported on a finite exponent set `M` exactly when it is `∑ Q_{αβ} x^{α+β}` for a positive semidefinite `Q` indexed by `M` ([`MvPolynomial.exists_sum_sq_iff_exists_posSemidef`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Basic.html#MvPolynomial.exists_sum_sq_iff_exists_posSemidef)). A sharper form gives exactly `|M|` squares, and from it comes the [`C(n + d, d)` bound on the number of squares](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares/Number.html#IsSumSq.exists_eq_sum_sq_choose). The degree-two case also goes through this criterion.
- **The Newton polytope and Reznick's half-polytope theorem** — if `f = ∑ qₖ²`, twice every exponent of every `qₖ` lies in the Newton polytope of `f` ([`MvPolynomial.two_smul_exponentVector_mem_newtonPolytope`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.two_smul_exponentVector_mem_newtonPolytope)). Every term-inspection argument behind the counterexamples rests on it.
- **Vandermonde's identity for falling factorials** — this is the multinomial count in Pólya's theorem that compares `x^α` with its falling-factorial approximation ([`Finset.sum_piAntidiag_multinomial_mul_prod_descFactorial`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/Vandermonde.html#Finset.sum_piAntidiag_multinomial_mul_prod_descFactorial)).

### Roadmap coverage

Every layer is done. Layer 1 has the Gram matrix criterion, Newton polytopes and the number of squares (1.1–1.3). Layer 2 has the one-variable case and the degree-two case (2.1–2.2), together with the binary-form remark. Layer 3 has the Motzkin, Choi–Lam and Robinson counterexamples and the negative half of Hilbert's theorem (3.1–3.4). Layer 4 has Pólya's theorem with the Powers–Reznick bound and the even positive definite case (4.1–4.2). The checks listed under 4.1 are now formalized as well: the bound is attained, and a form with a zero on the simplex admits no `N`.

## The frontier

- **Nothing owned by the roadmap remains.** Every target named under "Scope and ownership" in the README has a proof in the tree.
- **Ternary quartics** — this is the one case missing from Hilbert's classification: nonnegative ternary quartics are sums of three squares of quadratic forms. The README places it out of scope, and a search of the tree finds no proof.
- **Beyond the roadmap** — the README names Artin's solution of Hilbert's 17th problem and the Positivstellensätze as later work for which this roadmap is a foundation. A search of the tree finds nothing for them.
