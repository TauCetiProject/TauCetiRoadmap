<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288","ts":"2026-12-12T15:57:41Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3 and 4 of finiteness_tfae, the direction 5 ⇒ 1, and the combined five-way equivalence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"058b5f121699458da15dd5afe7b2d518384d6b05bb8651246cae5cb33f34ca5c","roadmap":"ZeroDimensionalIdeals","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `1bfa714` (2026-12-12T15:57:41Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are finished: Stickelberger's theorem, the real trace forms, the radical criterion and the shape lemma. Layer 1 is partial. Its point count is proved, but the five-way finiteness theorem is not: only some of its implications are in place.

### Named results

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)). A field is algebraically closed exactly when the formula holds over it ([`isAlgClosed_iff_forall_charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.isAlgClosed_iff_forall_charpoly_lmul_eq_finprod)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)). Perfectness is necessary, already in one variable ([`perfectField_iff_forall_card_zeroLocus_eq_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Imperfect.html#TauCeti.perfectField_iff_forall_card_zeroLocus_eq_finrank)).

**The type of the real trace form** — the trace form of a finite-dimensional commutative ℝ-algebra has `r₁ + r₂` positive and `r₂` negative squares, where `r₁` and `r₂` count the maximal ideals with residue field ℝ and ℂ ([`sigPos_sigNeg_traceForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Signature.html#TauCeti.sigPos_sigNeg_traceForm)).

**Counting real solutions** — when `ℝ[x]/I` is finite-dimensional, the signature of the trace form of `h` is the number of real solutions where `h > 0` minus the number where `h < 0`, each counted once ([`signature_traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.signature_traceFormOf)). In one variable this is Sylvester's theorem: the trace form of `ℝ[X]/(p)` has signature the number of distinct real roots of `p` ([`sigPos_sub_sigNeg_traceForm_adjoinRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/Signature.html#Polynomial.sigPos_sub_sigNeg_traceForm_adjoinRoot)).

**The shape lemma** — a proper zero-dimensional ideal of `k[X_0, …, X_n]` with `dim A` points over some extension has the reduced lexicographic Gröbner basis `x_i − q_i(x_n)`, `r(x_n)` exactly when those points have distinct last coordinates ([`exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Shape.html#Ideal.exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus)). For radical ideals the count of points can be replaced by perfectness of `k`, and with two or more variables a field is perfect exactly when this radical version holds ([`perfectField_iff_forall_exists_isReducedGroebnerBasis_lex_shape`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Imperfect.html#TauCeti.perfectField_iff_forall_exists_isReducedGroebnerBasis_lex_shape)).

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It carries Stickelberger's formula and the criterion for a shape lemma. Over an algebraically closed field, an ideal is radical exactly when every multiplicity is one.

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`, turning point counts into counts of embeddings.

**Quotients by pure powers** — the pure powers `X_i^(n_i)` form the reduced Gröbner basis of the ideal they generate, and the quotient is free of rank `∏ n_i` on the monomials in the box `c_i < n_i` ([`finrank_quotient_span_range_X_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/PurePower.html#TauCeti.finrank_quotient_span_range_X_pow)). This is the box argument that the direction 3 ⇒ 2 of the finiteness theorem needs.

### Roadmap coverage

- **Done:** Layers 2, 3, 4 and 5: the multiplicity, the eigenvalue theorem, Stickelberger's formula and joint eigenvectors; both trace-form theorems; the radical criterion [`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly) and the radical formula; the criterion [`exists_shape_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Monogenic.html#Ideal.exists_shape_iff), the shape lemma and the linear change of coordinates. Most of the README's worked checks are now theorems as well.
- **Partial:** Layer 1. The point count 1.2 is done. In `finiteness_tfae` only 1 ⇔ 2 ([`finite_quotient_iff_finite_standardMonomials`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.finite_quotient_iff_finite_standardMonomials)) and 1 ⇒ 5 ([`finite_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.finite_zeroLocus)) are proved, together with a weak Nullstellensatz and a proof that finitely many variables are needed. A search of the tree finds no general statement for conditions 3 or 4, for 5 ⇒ 1, or for the assembled equivalence.

## The frontier

- **Pure powers as leading monomials (2 ⇔ 3).** For 2 ⇒ 3, note that the pure powers of a variable cannot all be standard. For 3 ⇒ 2, standard exponents lie in a finite box. The pure-power box computation now exists, but no general statement for an arbitrary ideal has landed.
- **Univariate members of the ideal (1 ⇔ 4).** The forward direction uses the minimal polynomial of each `x_i`. The reverse direction says that finitely many integral generators give a finite algebra. Both rest on Mathlib facts the README names.
- **Finitely many solutions force finite dimension (5 ⇒ 1).** The README's route uses the Nullstellensatz over `K` and descends along `K ⊗ A`. It uses 4 ⇒ 1 over `K`, so it waits on the previous item.
- **The assembled five-way `finiteness_tfae`.** This is bookkeeping once the three items above are in place. It is the last named target of the roadmap.
