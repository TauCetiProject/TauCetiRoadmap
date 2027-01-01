<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"d51db26ee1926f3b169bd023ce5b6a5fd4910c9766b26fd8fdc8445e7109c5f1","roadmap":"ZeroDimensionalIdeals","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. They cover the finiteness theorem and the count of points, Stickelberger's theorem, the trace forms over ℝ and over real closed fields, the radical criterion and the shape lemma. Every named target of the README is now proved, and where the README asks that a hypothesis be shown necessary, it mostly has been.

### Named results

**The finiteness theorem** — for an ideal in finitely many variables over a field, five conditions are equivalent: finite dimension of the quotient, finitely many standard monomials, a pure power of each variable as a leading monomial, a univariate relation in each variable, and finitely many points over an algebraically closed extension ([`finiteness_tfae`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Finiteness.html#MonomialOrder.finiteness_tfae)). Both hypotheses are needed: finitely many points over a field that is not algebraically closed [do not force finite dimension](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.exists_zeroLocus_eq_singleton_zero_and_not_moduleFinite), and the [implication from univariate relations to finite dimension](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/InfinitelyManyVariables.html#TauCeti.finite_iff_forall_moduleFinite_quotient_of_isIntegral) holds only for finitely many variables.

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)).

**Counting real solutions** — when `ℝ[x]/I` is finite-dimensional, the signature of the trace form of `h` is the number of real solutions where `h > 0` minus the number where `h < 0` ([`signature_traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.signature_traceFormOf)). It rests on a signature theorem for finite-dimensional algebras over any real closed field.

**The shape lemma** — a proper zero-dimensional ideal with `dim A` points over some extension has the reduced lexicographic Gröbner basis `x_i − q_i(x_n)`, `r(x_n)` exactly when those points have distinct last coordinates ([`exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Shape.html#Ideal.exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus)).

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It carries Stickelberger's formula and the shape criterion, and in one variable it is the root multiplicity.

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`, so that point counts become counts of embeddings.

**Finite dimension through points** — an algebra of finite type over a field is finite-dimensional exactly when it has finitely many algebra maps into an algebraically closed extension ([`moduleFinite_iff_finite_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Jacobson/FiniteType.html#TauCeti.moduleFinite_iff_finite_algHom)). This gives the direction from points to dimension in the finiteness theorem without reference to any presentation.

### Roadmap coverage

All five layers are **done**. Layer 1 has the finiteness theorem and the point count 1.2. Layer 2 has the eigenvalue theorem, Stickelberger's formula and the joint eigenvectors. Layer 3 has all three trace-form theorems, including the real-closed section. Layer 4 has the radical criterion [`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly) and the formula for the radical. For both, perfectness is shown to be exactly the right hypothesis once there are two or more variables ([`perfectField_iff_forall_isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Imperfect.html#TauCeti.perfectField_iff_forall_isRadical_iff_squarefree_minpoly)). Layer 5 has the shape criterion, the shape lemma and the linear change of coordinates. Most of the README's checks are theorems too, among them the fourth-roots-of-unity ideal `(x² − y, y² − 1)`, fat points, and the failure of the point count and of the radical criterion over imperfect fields.

## The frontier

- **No named target remains.** The supplied material names no further goal for this roadmap. A search of the tree finds theorems for the README's checks in every layer. This report has not confirmed each check one by one.
