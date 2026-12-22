<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3 and 4 of finiteness_tfae in general, the direction 5 ⇒ 1, and the assembled five-way equivalence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"d51db26ee1926f3b169bd023ce5b6a5fd4910c9766b26fd8fdc8445e7109c5f1","roadmap":"ZeroDimensionalIdeals","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are finished: Stickelberger's theorem, the trace forms (including the new real-closed-field section of the README), the radical criterion and the shape lemma. Layer 1 is partial. Its point count is proved, but only some implications of the five-way finiteness theorem are.

### Named results

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)). A field is algebraically closed exactly when the formula holds over it ([`isAlgClosed_iff_forall_charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.isAlgClosed_iff_forall_charpoly_lmul_eq_finprod)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)). Perfectness is necessary, already in one variable.

**Weighted trace signatures** — for a finite-dimensional commutative algebra over a real closed field, the trace form twisted by `h` has signature equal to the number of algebra maps to the base field where `h` is positive minus the number where it is negative ([`sigPos_sub_sigNeg_traceForm_compl₂_lmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/RealAlgebra.html#TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul)). Over ℝ, the untwisted form has `r₁ + r₂` positive and `r₂` negative squares ([`sigPos_sigNeg_traceForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Signature.html#TauCeti.sigPos_sigNeg_traceForm)).

**Counting real solutions** — when `ℝ[x]/I` is finite-dimensional, the signature of the trace form of `h` is the number of real solutions where `h > 0` minus the number where `h < 0`, each counted once ([`signature_traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.signature_traceFormOf)). In one variable this is Sylvester's theorem ([`sigPos_sub_sigNeg_traceForm_adjoinRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/Signature.html#Polynomial.sigPos_sub_sigNeg_traceForm_adjoinRoot)).

**The shape lemma** — a proper zero-dimensional ideal of `k[X_0, …, X_n]` with `dim A` points over some extension has the reduced lexicographic Gröbner basis `x_i − q_i(x_n)`, `r(x_n)` exactly when those points have distinct last coordinates ([`exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Shape.html#Ideal.exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus)). For radical ideals, perfectness of `k` can replace the count of points. With two or more variables, a field is perfect exactly when this radical version holds.

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It carries Stickelberger's formula and the shape criterion, and in one variable it is the [root multiplicity](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/OneVariable.html#MvPolynomial.pointMultiplicity_span_singleton).

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`. This turns point counts into counts of embeddings and specializes the real-closed-field signature theorem to polynomial quotients.

**Quotients by pure powers** — the quotient by the pure powers `X_i^(n_i)` is free of rank `∏ n_i` on the monomials in the box `c_i < n_i` ([`finrank_quotient_span_range_X_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/PurePower.html#TauCeti.finrank_quotient_span_range_X_pow)). This is the box argument that the direction 3 ⇒ 2 of the finiteness theorem needs.

### Roadmap coverage

- **Done:** Layers 2 to 5. Layer 2 has the multiplicity, the eigenvalue theorem, Stickelberger's formula and the joint eigenvectors. Layer 3 has all three trace-form theorems, §3.3 over real closed fields included. Layer 4 has the radical criterion [`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly) and the radical formula. Layer 5 has the shape criterion, the shape lemma and the linear change of coordinates. Most of the README's checks are now theorems, the one-variable cubic `x²(x − 1)` among them.
- **Partial:** Layer 1. The point count 1.2 is done. Of `finiteness_tfae`, only 1 ⇔ 2 ([`finite_quotient_iff_finite_standardMonomials`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.finite_quotient_iff_finite_standardMonomials)) and 1 ⇒ 5 ([`finite_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.finite_zeroLocus)) are proved. Alongside them are a weak Nullstellensatz, a proof that the theorem needs finitely many variables, and the one-variable principal case of 1 ⇔ 4 ([`moduleFinite_quotient_span_singleton_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/OneVariable.html#MvPolynomial.moduleFinite_quotient_span_singleton_iff)). A search of the tree finds no general statement for conditions 3 or 4, for 5 ⇒ 1, or for the assembled equivalence.

## The frontier

- **Univariate members of the ideal (1 ⇔ 4).** The forward direction takes the minimal polynomial of each `x_i`. The reverse direction says that finitely many integral generators give a finite algebra. Only the principal one-variable case exists. Both directions rest on Mathlib facts the README names.
- **Pure powers as leading monomials (2 ⇔ 3).** For 2 ⇒ 3, the pure powers of a variable cannot all be standard. For 3 ⇒ 2, standard exponents lie in a finite box. The pure-power box computation exists, but no statement for an arbitrary ideal does.
- **Finitely many solutions force finite dimension (5 ⇒ 1).** The README's route uses the Nullstellensatz over `K` and descends along `K ⊗ A`. It needs 4 ⇒ 1 over `K`, so it waits on the first item.
- **The assembled five-way `finiteness_tfae`.** Once the three items above are in place, this is bookkeeping. It is the last named target of the roadmap.
