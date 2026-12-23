<!--tauceti-status:v1 {"roadmap":"GroebnerEliminationAndBezout","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"t-representations (1.1), Buchberger's criterion with representations below the lcm (1.2), and the second criterion (1.4)","state":"partial"},{"id":"Layer 2","remaining":"the extension theorem exists_extension for an ideal given by any generating set","state":"untouched"},{"id":"Layer 3","remaining":"radical membership mem_radical_iff_map_rename_some_sup_span_eq_top as a library theorem (3.1)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"7356164bac7e089208e30601e80de56494597bd504eb3a72e128e96659b2165d","roadmap":"GroebnerEliminationAndBezout","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: GroebnerEliminationAndBezout

This file documents the status of the GroebnerEliminationAndBezout roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Buchberger's first criterion is proved, together with its corollaries. Its proof is the only part of Layer 1 that has landed. Layer 3 has its Gröbner-basis decision for the unit ideal but not radical membership itself. Nothing from Layers 2, 4, 5 or 6 appears in the library: not the extension theorem, the Hilbert-polynomial dimension theorems, the degree bounds, or either form of Bézout's theorem.

### Named results

- **Buchberger's first criterion (the product criterion)**: over a ring without zero divisors, if two polynomials have coprime leading monomials, zero is a remainder of their S-polynomial on division by any set containing both ([`isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ProductCriterion.html#MonomialOrder.isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero)). A variant only needs the two leading coefficients to be non-zero-divisors ([`…_of_mem_nonZeroDivisors`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ProductCriterion.html#MonomialOrder.isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero_of_mem_nonZeroDivisors)).
- **Buchberger's test without coprime pairs**: if the nonzero generators have unit leading coefficients, a set is a Gröbner basis of its span exactly when the S-polynomials of the pairs with non-coprime leading monomials have remainder zero ([`isGroebnerBasis_span_iff_pairwise_degree_inf_degree_ne_zero_imp_isRemainder_sPolynomial_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ProductCriterion.html#MonomialOrder.isGroebnerBasis_span_iff_pairwise_degree_inf_degree_ne_zero_imp_isRemainder_sPolynomial_zero)). In particular, pairwise coprime leading monomials give a Gröbner basis ([`isGroebnerBasis_span_of_pairwise_degree_inf_degree_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ProductCriterion.html#MonomialOrder.isGroebnerBasis_span_of_pairwise_degree_inf_degree_eq_zero)).
- **The unit-ideal test for reduced bases**: over a nontrivial ring, a reduced monic Gröbner basis is `{1}` exactly when its ideal is the unit ideal ([`IsReducedGroebnerBasis.eq_singleton_one_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Reduced.html#MonomialOrder.IsReducedGroebnerBasis.eq_singleton_one_iff)). This is the content of 3.2.

### Notable definitions and infrastructure

- **Saturation by an added variable**: the contraction of `I + (f y − 1)` consists of the polynomials that some power of `f` multiplies into `I` ([`Ideal.mem_comap_rename_some_map_rename_some_sup_span_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal.html#Ideal.mem_comap_rename_some_map_rename_some_sup_span_iff)). Applied at `g = 1`, this lemma gives radical membership (3.1).
- **The elimination theorem** ([`IsGroebnerBasis.comap_rename`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Elimination.html#MonomialOrder.IsGroebnerBasis.comap_rename)) is supplied by the upstream Gröbner roadmap. Layer 2's extension theorem is the next step after it.

### Roadmap coverage

Layer 1 is partial. The first criterion (1.3) is done with both of its corollaries. The definitions `HasTRepresentation` and `HasRepresentationBelowLcm` are absent, so 1.1, 1.2 and 1.4 are open: the remainder-zero characterisation, the criterion with representations below the lcm, and the second criterion. Layer 3 is partial: the unit-ideal test of 3.2 exists, but radical membership (3.1) does not exist as a library theorem; it is proved only in `Suggested.lean`. Layers 2, 4, 5 and 6 are untouched. Searches found no extension theorem for elimination ideals, `projectiveZeroLocus`, Hilbert-polynomial dimension theorems, Hermann or Dubé bounds, `projectivePointMultiplicity`, or Bézout statements.

## The frontier

- **Radical membership (3.1)**: move Rabinowitsch's trick into the library. The saturation lemma above already does the work, and the README's `Suggested.lean` proof is short.
- **`t`-representations (1.1)**: define `HasTRepresentation` and `HasRepresentationBelowLcm`, and relate remainder zero to a `deg f`-representation. This unblocks 1.2 and 1.4.
- **Criterion with representations below the lcm (1.2) and the second criterion (1.4)**: these adapt the existing proof of Buchberger's criterion. They need 1.1.
- **The extension theorem (2.2)**: this depends on the specialization of resultants from [PolynomialRemainderSequencesAndResultants] 7.1. Whether that has landed was not established here.
- **Bézout for `n` equations (6.3)**: this needs the Hilbert function modulo a regular form (6.1) and the regularity of forms with a finite quotient (6.2). Neither appears in the library yet.
