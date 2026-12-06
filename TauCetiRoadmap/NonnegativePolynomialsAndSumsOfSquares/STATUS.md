<!--tauceti-status:v1 {"roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: every sum of squares of degree ≤ 2d is a sum of C(n + d, d) squares of degree ≤ d","state":"partial"},{"id":"Layer 2","remaining":"2.2: nonnegative polynomials of total degree at most two are sums of squares","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"1a2d8418571b54826d740ac2471ee277b1bd3f69ea7d1893959d71f941114df2","roadmap":"NonnegativePolynomialsAndSumsOfSquares","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: NonnegativePolynomialsAndSumsOfSquares

This file documents the status of the NonnegativePolynomialsAndSumsOfSquares roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first two parts of Layer 1 are proved: the Gram matrix criterion and Reznick's Newton polytope theorem. The one-variable half of Layer 2 is also proved. The bound on the number of squares, the degree-two case, the counterexamples of Layer 3 and Pólya's theorem have not begun.

### Named results

- **The Gram matrix criterion** — a real polynomial is a sum of squares of polynomials supported on a finite exponent set `M` exactly when it is `∑_{α, β ∈ M} Q_{αβ} x^{α+β}` for a positive semidefinite matrix `Q` indexed by `M` ([`MvPolynomial.exists_sum_sq_iff_exists_posSemidef`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares.html#MvPolynomial.exists_sum_sq_iff_exists_posSemidef)).
- **Reznick's theorem on Newton polytopes** — if `f = ∑ qₖ²`, twice every exponent of every `qₖ` lies in the Newton polytope of `f`. It is proved over any formally real coefficient semiring, which is more general than the roadmap asks ([`MvPolynomial.two_smul_exponentVector_mem_newtonPolytope`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.two_smul_exponentVector_mem_newtonPolytope); as an inclusion of polytopes, [`MvPolynomial.two_smul_newtonPolytope_subset`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.two_smul_newtonPolytope_subset)).
- **Nonnegative polynomials in one variable are sums of two squares** — a real polynomial nonnegative on `ℝ` is `a² + b²` with `a`, `b` of at most half its degree ([`Polynomial.exists_eq_sq_add_sq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/SumTwoSquares.html#Polynomial.exists_eq_sq_add_sq_of_nonneg)).

### Notable definitions and infrastructure

- **The Newton polytope** — the convex hull of the exponent vectors of a polynomial's monomials, shown to be convex and compact ([`MvPolynomial.newtonPolytope`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.newtonPolytope)). Layer 3's term-inspection arguments all go through it.
- **The Gram expansion of a sum of squares** — the identity that writes `∑ᵢ (∑_α cᵢ_α x^α)²` as a double sum over pairs of exponents ([`MvPolynomial.sum_sq_sum_monomial`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SumsOfSquares.html#MvPolynomial.sum_sq_sum_monomial)). This is the coefficient bookkeeping that the Gram matrix criterion uses, and the number-of-squares bound will use it too.
- **Even root multiplicities of nonnegative polynomials** — over an ordered field, every root of an everywhere-nonnegative polynomial has even multiplicity ([`Polynomial.even_rootMultiplicity_of_forall_eval_nonneg`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Eval/OneSided.html#Polynomial.even_rootMultiplicity_of_forall_eval_nonneg)). Together with the [quadratic factor of a root-free real polynomial](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RealRoots/Quadratic.html#Polynomial.exists_sq_add_C_sq_dvd_of_forall_not_isRoot), this drives the one-variable induction.

### Roadmap coverage

Layers 1 and 2 are partial. In Layer 1, 1.1 (Gram matrices) and 1.2 (Newton polytopes) are done, but 1.3, the bound of `C(n + d, d)` squares, is not. In Layer 2, 2.1 (one variable) is done and 2.2 (degree at most two) is not. Layers 3 and 4 are untouched: nothing has landed on the Motzkin, Choi–Lam or Robinson forms, on the negative half of Hilbert's theorem, or on Pólya's theorem.

## The frontier

- **Nonnegative polynomials of degree at most two (2.2)** — remains entirely. The route builds an explicit Gram matrix on `{1, x₁, …, xₙ}`, shows it is positive semidefinite, and then applies the criterion, which is already in place.
- **The Motzkin polynomial is not a sum of squares (3.1)** — needs only 1.2, which has landed: restrict the summands' exponents to a small triangle and compare the `x²y²` coefficient. The Choi–Lam (3.2) and Robinson (3.3) forms follow the same pattern; Robinson's form also needs a nonsingular `10 × 10` evaluation matrix.
- **The number of squares (1.3)** — combine 1.1 and 1.2 with the spectral theorem to get `C(n + d, d)` squares of degree at most `d`. Both of the roadmap's own prerequisites are now available.
- **Hilbert's theorem, the negative half (3.4)** — waits on 3.1. It also needs the Choi–Lam quartic argument and the two reductions, multiplying by `x₀²` and renaming variables.
- **Pólya's theorem with the Powers–Reznick bound (4.1, 4.2)** — independent of everything above and not started. The core is the multinomial Vandermonde count and the lower bound on `∏ (1 − j t)`.
