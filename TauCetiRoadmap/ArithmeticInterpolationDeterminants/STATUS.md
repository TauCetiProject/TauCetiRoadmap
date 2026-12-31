<!--tauceti-status:v1 {"roadmap":"ArithmeticInterpolationDeterminants","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"701c21a2bfa0199a527e9e327d4498895d02e6d9fa9c8af1712a2aeb5c19e8e9","roadmap":"ArithmeticInterpolationDeterminants","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ArithmeticInterpolationDeterminants

This file documents the status of the ArithmeticInterpolationDeterminants roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone the README sets is proved. The interpolation half is done and now goes past the README's field setting into commutative rings and domains. That half covers the Frobenius substitution and its nonvanishing test, Hermite interpolation and the confluent Vandermonde determinant. The determinant toolkit is done too: minors under ring maps, ideal divisibility, size bounds and integral-norm lower bounds. The size bounds now apply directly to minors of the roadmap's own jet matrices.

### Named results

- **Hermite interpolation** — for distinct nodes over a field and any multiplicities `m i`, a polynomial of degree below `∑ m i` is determined by its Hasse jets of order `k < m i` at the nodes, and every jet datum is attained ([`Polynomial.hermiteJet_bijective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/HermiteInterpolation.html#Polynomial.hermiteJet_bijective)). Over a commutative ring, the jet map is bijective exactly when the confluent Vandermonde determinant is a unit ([`Polynomial.hermiteJet_bijective_iff_isUnit_det`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/HermiteInterpolation.html#Polynomial.hermiteJet_bijective_iff_isUnit_det)).
- **The confluent Vandermonde determinant** — over every commutative ring, the Hasse jet matrix of the monomials has determinant `∏_{i<j} (a j − a i)^(m i · m j)` ([`Matrix.det_confluentVandermonde`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ConfluentVandermonde.html#Matrix.det_confluentVandermonde)).
- **The Frobenius-graph nonvanishing test** — suppose `F` is nonzero of `Z`-degree below `q = p^e` and `F(X, X^q)` has degree below `#S · (m + 1)`. Then some Hasse `Z`-jet of `F` of order at most `m` is nonzero at a point `(a, a^q)` with `a ∈ S`. This is Iwaniec–Kowalski, Lemmas 11.16–11.17, proved over an integral domain ([`MvPolynomial.exists_nonzero_hasse_jet_on_frobenius_graph`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PowerSubstitution.html#MvPolynomial.exists_nonzero_hasse_jet_on_frobenius_graph)).
- **The Gram change-of-family identity** — if `w i = ∑ j, U i j • v j` in a real inner product space, then `det (gram w) = (det U)^2 det (gram v)`. Neither independence nor a dimension bound is assumed ([`Matrix.det_gram_matrix_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/ChangeOfFamily.html#Matrix.det_gram_matrix_smul)).
- **The factorial determinant bound** — for any absolute value, if row `i` has entries bounded by `b i`, then `abv (det A) ≤ n! ∏ b i` ([`Matrix.abv_det_le_factorial_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/AbsoluteValue.html#Matrix.abv_det_le_factorial_prod)). This is the upper half of the two-sided estimate. The [prime-sum lower bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.html#NumberField.RingOfIntegers.sum_mul_log_le_finrank_mul_log) `∑ e_p log p ≤ n log C` for a nonzero algebraic integer is the lower half.

### Notable definitions and infrastructure

- [`MvPolynomial.jetEval`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/HasseDeriv/JetEvaluation.html#MvPolynomial.jetEval): the multivariate jet evaluation map on polynomials with prescribed support. Its monomial matrix is natural under ring maps, so an interpolation matrix can be moved between a number field, its ring of integers and a residue field.
- [`MvPolynomial.powerSubstitutionEquivDegreeLT`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PowerSubstitution.html#MvPolynomial.powerSubstitutionEquivDegreeLT): the substitution `F ↦ F(X, X^B)`, made into a linear equivalence from polynomials on a weighted strip onto polynomials of degree below `N`. Degree conditions can be traded across it, and the nonvanishing test is built on it.
- **Jet minor size bounds**: Hadamard's inequality for [any square selection of a confluent Vandermonde matrix](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ConfluentVandermonde/Hadamard.html#Matrix.norm_det_submatrix_confluentVandermonde_le), with a radius per node and coinciding nodes allowed, and the factorial and [Hadamard bounds for full-row minors of multivariate jet matrices](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/JetMatrix.html#MvPolynomial.norm_det_jetMatrix_submatrix_le_prod_sqrt_sum). With these, a consumer can bound an interpolation determinant without repackaging row bounds by hand.

### Roadmap coverage

All six layers are done. Layers 0 and 1 hold the interpolation theory. Both have every README milestone, and Layer 1 goes past the README: interpolation over rings whose node differences are units, injectivity and the kernel ideal over a domain, and an ordinary-derivative jet map. Layers 2 and 3 (minors under ring maps, ideal divisibility and row changes) and Layer 5 (integral norms) are unchanged. Layer 4 was already complete, and its row packaging is now carried through to determinant bounds on jet minors. The README's worked examples are checked in Lean. One milestone has a different name from the README's: the sharp bound on evaluated Hasse derivatives is [`Polynomial.norm_eval_hasseDeriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/HasseDerivBound.html#Polynomial.norm_eval_hasseDeriv_le) rather than `norm_hasseDeriv_eval_le`.

## The frontier

- **Consumers elsewhere** — no milestone remains here. By design, the roadmap leaves each particular interpolation matrix, and the proof that its determinant is nonzero, to the roadmap that builds it. The README notes that no roadmap cites this one yet, so the toolkit's first real test will come from outside.
