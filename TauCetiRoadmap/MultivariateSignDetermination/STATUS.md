<!--tauceti-status:v1 {"roadmap":"MultivariateSignDetermination","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: pure-power exponent-box criterion for standard monomials, lex-reindexed basis, and the table read off from normal forms","state":"partial"},{"id":"Layer 2","remaining":"base change of the weighted Hermite matrix; §2.2 Tarski query over a finite algebra as a signature, with its invariances","state":"partial"},{"id":"Layer 3","remaining":"moment identity over a finite sample of monoid homomorphisms, adapted-row step and the 1 + 2sr query bound","state":"untouched"},{"id":"Layer 4","remaining":"count formula on finite polynomial quotients and agreement with univariate Hermite/Sturm–Tarski","state":"untouched"}],"readme_sha":"4b7612115f7798df8a240c112f1ccfc929264dc1a91cd250ac618ff3e9245af5","roadmap":"MultivariateSignDetermination","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: MultivariateSignDetermination

This file documents the status of the MultivariateSignDetermination roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The coordinate arithmetic of a finite algebra (§1.1) and the weighted Hermite matrix with its table formula (most of §2.1) are in place. The standard-monomial table (§1.2), the Tarski query as a signature (§2.2), the abstract sparse reconstruction (Layer 3) and the multivariate count theorem (Layer 4) have not begun.

### Named results

- **The table formula for Hermite matrices**: when a multiplication table represents a basis, its contraction of the structure constants is the matrix of the weighted trace pairing in that basis. So the Hermite matrix can be computed from structure constants alone ([`MultiplicationTable.hermiteMatrix_eq_weightedHermiteMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.hermiteMatrix_eq_weightedHermiteMatrix)).
- **The change-of-basis law for weighted Hermite matrices**: if `P` expresses a new basis in old coordinates, the weighted Hermite matrix transforms as `Pᵀ H P` ([`weightedHermiteMatrix_mul_basis_toMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.weightedHermiteMatrix_mul_basis_toMatrix)).
- **Coordinate multiplication is algebra multiplication**: on a represented table, the bilinear product of coordinate vectors is the coordinate vector of the product ([`MultiplicationTable.mulCoords_eq_repr_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.mulCoords_eq_repr_mul)). Iterating it gives the powers, and the table's multiplication matrix [has the algebra trace as its trace](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.trace_leftMulMatrix).

### Notable definitions and infrastructure

- **The weighted Hermite matrix** [`weightedHermiteMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.weightedHermiteMatrix): the matrix of the trace form twisted by a weight `h`, with entries `Tr(h b_i b_j)`. It is symmetric, linear in `h` and equal to the trace matrix at `h = 1`. Its signature is what the Tarski query of §2.2 will be expressed through.
- **Multiplication tables** [`MultiplicationTable`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable) with the predicate [`Represents`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.Represents): finite data, a unit vector and structure constants, that carry all of the quotient arithmetic once a Gröbner basis supplies them.

### Roadmap coverage

Layer 1 is partial. §1.1 is done: tables, coordinate products, powers, multiplication matrices and their traces. §1.2 is not begun. The Gröbner suppliers it needs exist, among them the standard-monomial [`basisQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.html#MonomialOrder.IsGroebnerBasis.basisQuotient) and [`finite_quotient_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.IsGroebnerBasis.finite_quotient_iff). What is missing is the pure-power exponent-box criterion, the lexicographically reindexed basis, and the table read off from normal forms. Layer 2 is partial. §2.1 is done except for the entrywise base-change statement under extension of scalars. §2.2, the Tarski query over a finite algebra and its signature formula, has nothing in the tree. Layers 3 and 4 are untouched. The univariate sign-determination machinery they are meant to generalise exists: [`exists_isUnit_fullMatrix_submatrix`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/SignDetermination/Adapted.html#TauCeti.SignDetermination.exists_isUnit_fullMatrix_submatrix) and [`determineSigns_eq_signCount`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/SignDetermination/Recursive.html#TauCeti.SignDetermination.determineSigns_eq_signCount). However, there is no sample-over-a-monoid moment identity, no `exists_adapted_rows_succ`, no `1 + 2sr` bound, and no multivariate count formula.

## The frontier

- **Base change of the weighted Hermite matrix (§2.1)**: show that the matrix maps entrywise in the extended basis, using the trace identity on `1 ⊗ (h b_i b_j)`. This closes §2.1 and is needed for §2.2.
- **The Tarski query as a signature (§2.2)**: define the sum of signs of `h` over `K`-algebra maps `A → R`, and prove that it equals `Var(p(X)) − Var(p(−X))` for the characteristic polynomial `p` of the weighted Hermite matrix. This depends on the weighted trace-signature theorem from ZeroDimensionalIdeals §3.3 and the Descartes inertia identity from RealRootCountingAndIsolation §2.4.
- **Standard-monomial tables (§1.2)**: prove the exponent-box characterization of the standard monomials of a finite quotient and build the table from normal forms. These build directly on the existing Gröbner basis results.
- **Sparse reconstruction (§§3.1–3.2)**: state the moment identity for a finite sample of monoid homomorphisms, prove the adapted-row step, and prove the `1 + 2sr` query bound. The polynomial-specific versions exist already and can serve as a model. This layer is independent of Layers 1–2.
- **Multivariate sign determination (Layer 4)**: this waits on §2.2 and §3.2.
