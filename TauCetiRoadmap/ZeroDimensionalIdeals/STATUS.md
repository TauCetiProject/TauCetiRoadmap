<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3-5 of finiteness_tfae and the radical point count card_zeroLocus_eq_finrank_iff_isRadical","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"19a271c3ce17ad65740c8ad60f0471cba20f3afa586df3b48302c7d0806eb411","roadmap":"ZeroDimensionalIdeals","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. Of the five-way finiteness theorem in Layer 1, the equivalence between finite dimension and finitely many standard monomials is proved. Nothing has landed yet for the point count, multiplication maps and Stickelberger's theorem, trace forms, the radical criterion or the shape lemma.

### Named results

**Finite dimension via standard monomials** — over a field, `k[x]/I` is finite-dimensional exactly when `I` has finitely many standard monomials for a monomial order `m` ([`MonomialOrder.finite_quotient_iff_finite_standardMonomials`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.finite_quotient_iff_finite_standardMonomials)). This is conditions 1 ⇔ 2 of the roadmap's `finiteness_tfae`, and it is what connects the Gröbner-basis layer of GroebnerGeometry to finite dimension.

### Notable definitions and infrastructure

**The Gröbner-basis form of the finiteness criterion** — [`MonomialOrder.IsGroebnerBasis.finite_quotient_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.IsGroebnerBasis.finite_quotient_iff) shows that for a Gröbner basis whose nonzero members have unit leading coefficients, the quotient is module-finite exactly when there are finitely many standard monomials. The field statement is its special case. The more general form lets later layers work from a concrete Gröbner basis without first passing to the whole ideal.

### Roadmap coverage

Layer 1 is partial. In 1.1, only 1 ⇔ 2 of `finiteness_tfae` is proved. The pure-power, univariate-eliminant and finite-point conditions, and the combined statement, are still open. Target 1.2, the point count `card_zeroLocus_eq_finrank_iff_isRadical`, is untouched. Layers 2 to 5 are untouched: no multiplicity of a point, eigenvalue theorem or Stickelberger formula; no trace-form signature; no radical criterion; and no shape lemma or linear change of coordinates.

## The frontier

- **The rest of `finiteness_tfae`** — this needs 2 ⇔ 3 (a combinatorial box argument using finitely many variables), 1 ⇔ 4 (minimal polynomials of the variables, plus finite generation by integral elements), and 1 ⇔ 5 (Dedekind independence in one direction; the Nullstellensatz and base change to `K` in the other). After that, the five conditions can be put together into one equivalence.
- **Counting points with the radical** — `card_zeroLocus_eq_finrank_iff_isRadical` over a perfect field. The README's route goes through the Artinian decomposition of a reduced `A` into separable field extensions and uses only Mathlib, so it does not wait on the rest of 1.1.
- **Multiplicity and the eigenvalue theorem** — defining `pointMultiplicity` and proving that the eigenvalues of multiplication by `f` are the values of `f` at the points, as the first step towards Stickelberger's formula in Layer 2.
- **The type of the real trace form** — `sigPos_sigNeg_traceForm` (Layer 3.1) is a statement about finite-dimensional commutative `ℝ`-algebras and does not depend on the polynomial setting, so it can be started independently.
- **The radical criterion** — `isRadical_iff_squarefree_minpoly` (Layer 4.1), which starts the path to the shape lemma in Layer 5.
