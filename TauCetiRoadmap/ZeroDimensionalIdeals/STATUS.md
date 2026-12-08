<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3 and 4 of finiteness_tfae, the direction 5 ⇒ 1, and the combined five-way equivalence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"sigPos_sigNeg_traceForm (3.1) and signature_traceFormOf (3.2)","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"exists_shape_iff (5.1) and the lexicographic Gröbner-basis shape lemma isReducedGroebnerBasis_lex_shape (5.2)","state":"partial"}],"readme_sha":"19a271c3ce17ad65740c8ad60f0471cba20f3afa586df3b48302c7d0806eb411","roadmap":"ZeroDimensionalIdeals","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are finished: multiplication maps with Stickelberger's theorem (Layer 2), and the radical criterion with the formula for the radical (Layer 4). The point count of Layer 1 is proved, but the five-way finiteness theorem is only partly assembled. Layer 5 has its linear change of coordinates but not the shape lemma itself, and the trace forms of Layer 3 have not been started.

### Named results

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a`, with `μ(a)` the multiplicity of `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)). The trace formula `trace(f) = ∑ μ(a) f(a)` comes with it ([`trace_mk_eq_finsum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.trace_mk_eq_finsum)).

**The eigenvalue theorem** — the eigenvalues of multiplication by `f` on a finite-dimensional quotient are exactly the values of `f` at the solutions over an algebraically closed extension ([`hasEigenvalue_lmul_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Basic.html#MvPolynomial.hasEigenvalue_lmul_iff)). Its joint form says that the solutions are the joint eigenvalues of the multiplications by the variables. It holds over any field and needs no radical hypothesis ([`zeroLocus_eq_setOf_exists_eigenvector`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Basic.html#MvPolynomial.zeroLocus_eq_setOf_exists_eigenvector)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)). The roadmap only asks for an algebraically closed extension, so this is slightly more general.

**The radical criterion** — over a perfect field, a zero-dimensional ideal is radical exactly when the minimal polynomial of every variable in the quotient is squarefree ([`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly)). The radical itself is obtained by adjoining the radicals of those minimal polynomials, evaluated at the variables ([`radical_eq_sup_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.radical_eq_sup_span)).

**A generating linear form** — over an infinite field, if an ideal has as many solutions as the dimension of its quotient, then some linear combination of the variables generates the quotient as an algebra ([`exists_surjective_aeval_linearForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PrimitiveElement.html#Ideal.exists_surjective_aeval_linearForm)). This is the change of coordinates that puts an ideal in position for the shape lemma.

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It is positive exactly at the solutions, and the multiplicities sum to the dimension of the quotient ([`finsum_mem_pointMultiplicity_eq_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank)). The characterisation of shape lemmas in 5.1 is stated in terms of it.

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`. Point counts then become counts of embeddings, which is how the point count and the finiteness of the solution set are proved.

**Finite dimension via standard monomials** — [`IsGroebnerBasis.finite_quotient_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.IsGroebnerBasis.finite_quotient_iff) and its field case [`finite_quotient_iff_finite_standardMonomials`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ZeroDimensional.html#MonomialOrder.finite_quotient_iff_finite_standardMonomials) connect the Gröbner-basis layer to finite dimension.

### Roadmap coverage

- **Done:** Layer 2 (multiplicity, the eigenvalue theorem, Stickelberger's formula and joint eigenvectors) and Layer 4 (the radical criterion and the radical formula).
- **Partial:** Layer 1. The point count 1.2 is proved. In `finiteness_tfae` only 1 ⇔ 2 and 1 ⇒ 5 are proved ([`finite_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.finite_zeroLocus)). Conditions 3 and 4, the direction 5 ⇒ 1 and the combined statement are missing.
- **Partial:** Layer 5. The linear change of coordinates 5.3 is proved, and so is the fact that an element separating `dim A` solutions generates `A`. The characterisation 5.1 and the Gröbner-basis shape lemma 5.2 are missing.
- **Untouched:** Layer 3. Neither the type of the real trace form nor the signature count of real solutions has been started.

## The frontier

- **The shape lemma** (`isReducedGroebnerBasis_lex_shape`). A last variable that takes distinct values at `dim A` solutions already generates `A` ([`aeval_mk_surjective_of_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PrimitiveElement.html#Ideal.aeval_mk_surjective_of_injOn_zeroLocus)). What remains is the Gröbner-basis bookkeeping: counting standard monomials and proving that the basis is reduced and unique.
- **When an ideal has a shape lemma** (`exists_shape_iff`). The ideal has a shape lemma exactly when every multiplicity equals the root multiplicity in the minimal polynomial of the chosen variable. Its prerequisites, `pointMultiplicity` and the fact that multiplicities sum to the dimension, are now in place.
- **The rest of `finiteness_tfae`**. Still needed are the box argument for pure powers (2 ⇔ 3), the minimal polynomials of the variables (1 ⇔ 4), and the Nullstellensatz with base change for 5 ⇒ 1. After those, the five conditions can be assembled into one statement.
- **The type of the real trace form** (`sigPos_sigNeg_traceForm`). It needs the README's filtration argument on the local factors and its comparison of signatures. Nothing for it has landed.
- **Counting real solutions** (`signature_traceFormOf`). It follows the route of 3.1 and waits on it.
