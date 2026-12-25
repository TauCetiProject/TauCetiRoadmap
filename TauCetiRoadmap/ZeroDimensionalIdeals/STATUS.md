<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3 and 4 of finiteness_tfae in general, the direction 5 ⇒ 1, and the assembled five-way equivalence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"d51db26ee1926f3b169bd023ce5b6a5fd4910c9766b26fd8fdc8445e7109c5f1","roadmap":"ZeroDimensionalIdeals","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are finished: Stickelberger's theorem, the trace forms (over ℝ and over real closed fields), the radical criterion and the shape lemma. Layer 1 is partial. Its point count is proved, and so is the necessity of its hypotheses, but only some implications of the five-way finiteness theorem are.

### Named results

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)). A field is algebraically closed exactly when the formula holds over it ([`isAlgClosed_iff_forall_charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.isAlgClosed_iff_forall_charpoly_lmul_eq_finprod)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)). Perfectness is necessary, already in one variable.

**Counting real solutions** — when `ℝ[x]/I` is finite-dimensional, the signature of the trace form of `h` is the number of real solutions where `h > 0` minus the number where `h < 0` ([`signature_traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.signature_traceFormOf)). It rests on a signature theorem for finite-dimensional algebras over any real closed field ([`sigPos_sub_sigNeg_traceForm_compl₂_lmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/RealAlgebra.html#TauCeti.sigPos_sub_sigNeg_traceForm_compl₂_lmul)). In one variable it is Sylvester's theorem ([`sigPos_sub_sigNeg_traceForm_adjoinRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/Signature.html#Polynomial.sigPos_sub_sigNeg_traceForm_adjoinRoot)).

**The shape lemma** — a proper zero-dimensional ideal of `k[X_0, …, X_n]` with `dim A` points over some extension has the reduced lexicographic Gröbner basis `x_i − q_i(x_n)`, `r(x_n)` exactly when those points have distinct last coordinates ([`exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Shape.html#Ideal.exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus)). For radical ideals, perfectness of `k` can replace the count of points. With two or more variables, a field is perfect exactly when this radical version holds.

**Finitely many points do not force finite dimension** — over every field that is not algebraically closed, some ideal of `K[X₀, X₁]` has only the origin as a point but an infinite-dimensional quotient ([`exists_zeroLocus_eq_singleton_zero_and_not_moduleFinite`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.exists_zeroLocus_eq_singleton_zero_and_not_moduleFinite)). This is why condition 5 of the finiteness theorem needs points over an algebraically closed field.

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It carries Stickelberger's formula and the shape criterion, and in one variable it is the root multiplicity.

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`. This turns point counts into counts of embeddings.

**Quotients by pure powers** — the quotient by the pure powers `X_i^(n_i)` is free of rank `∏ n_i` on the monomials in the box `c_i < n_i` ([`finrank_quotient_span_range_X_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/PurePower.html#TauCeti.finrank_quotient_span_range_X_pow)). This is the box argument that the direction 3 ⇒ 2 of the finiteness theorem needs.

### Roadmap coverage

- **Done:** Layers 2 to 5. That covers the eigenvalue theorem, Stickelberger's formula and joint eigenvectors; all three trace-form theorems, including the real-closed section; the radical criterion [`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly) and the radical formula; and the shape criterion, the shape lemma and the linear change of coordinates. Most of the README's checks are theorems.
- **Partial:** Layer 1. The point count 1.2 is done. Of `finiteness_tfae`, only 1 ⇔ 2 ([`finite_quotient_iff_finite_standardMonomials`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.finite_quotient_iff_finite_standardMonomials)) and 1 ⇒ 5 ([`finite_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.finite_zeroLocus)) are proved. Both of the layer's hypothesis checks are now general theorems: algebraic closure is needed for 5, and finitely many variables are needed, via [ideals inside the square of the ideal of the variables](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Variables.html#MvPolynomial.finite_of_le_sq_idealOfVars). For 1 ⇔ 4, only the principal one-variable case exists. A search of the tree finds no general statement for conditions 3 or 4, for 5 ⇒ 1, or for the assembled equivalence.

## The frontier

- **Univariate members of the ideal (1 ⇔ 4).** The forward direction takes the minimal polynomial of each `x_i`. The reverse direction says that an algebra generated by finitely many integral elements is finite. Only the principal one-variable case ([`moduleFinite_quotient_span_singleton_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/OneVariable.html#MvPolynomial.moduleFinite_quotient_span_singleton_iff)) exists.
- **Pure powers as leading monomials (2 ⇔ 3).** For 2 ⇒ 3, the pure powers of a variable cannot all be standard. For 3 ⇒ 2, the standard exponents lie in a finite box. The computation for the pure-power box exists, but no statement for an arbitrary ideal does.
- **Finitely many solutions force finite dimension (5 ⇒ 1).** The README's route uses the Nullstellensatz over `K` and descends along `K ⊗ A`. It needs 4 ⇒ 1 over `K`, so it waits on the first item.
- **The assembled five-way `finiteness_tfae`.** Once the three items above are in place, this is bookkeeping, and it is the roadmap's last named target.
