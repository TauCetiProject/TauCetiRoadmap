<!--tauceti-status:v1 {"roadmap":"ZeroDimensionalIdeals","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"conditions 3 and 4 of finiteness_tfae, the direction 5 ⇒ 1, and the combined five-way equivalence","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"19a271c3ce17ad65740c8ad60f0471cba20f3afa586df3b48302c7d0806eb411","roadmap":"ZeroDimensionalIdeals","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: ZeroDimensionalIdeals

This file documents the status of the ZeroDimensionalIdeals roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are finished: Stickelberger's theorem, the real trace forms, the radical criterion and the shape lemma. What remains is the five-way finiteness theorem of Layer 1, of which only part is proved. The point count of Layer 1 is done.

### Named results

**Stickelberger's theorem** — over an algebraically closed field, when `k[x]/I` is finite-dimensional, the characteristic polynomial of multiplication by `f` is the product of `(X − f(a))^μ(a)` over the solutions `a` ([`charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Stickelberger.html#MvPolynomial.charpoly_lmul_eq_finprod)). Algebraic closure cannot be dropped: a field is algebraically closed exactly when the formula holds over it ([`isAlgClosed_iff_forall_charpoly_lmul_eq_finprod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/AlgClosed.html#TauCeti.isAlgClosed_iff_forall_charpoly_lmul_eq_finprod)).

**Counting points with the radical** — over a perfect field, a zero-dimensional ideal has exactly `dim k[x]/I` solutions over a separably closed extension if and only if it is radical ([`card_zeroLocus_eq_finrank_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/PointCount.html#TauCeti.card_zeroLocus_eq_finrank_iff_isRadical)). Perfectness is necessary. In one variable, a field is perfect exactly when this count holds ([`perfectField_iff_forall_card_zeroLocus_eq_finrank`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Imperfect.html#TauCeti.perfectField_iff_forall_card_zeroLocus_eq_finrank)).

**The type of the real trace form** — the trace form of a finite-dimensional commutative ℝ-algebra has `r₁ + r₂` positive and `r₂` negative squares, where `r₁` and `r₂` count the maximal ideals with residue field ℝ and ℂ ([`sigPos_sigNeg_traceForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Signature.html#TauCeti.sigPos_sigNeg_traceForm)).

**Counting real solutions** — when `ℝ[x]/I` is finite-dimensional, the signature of the trace form of `h` is the number of real solutions where `h > 0` minus the number where `h < 0`, each counted once ([`signature_traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.signature_traceFormOf)).

**The shape lemma** — take a proper ideal of `k[X_0, …, X_n]` with `dim A` points over some extension. Its reduced lexicographic Gröbner basis is `x_i − q_i(x_n)`, `r(x_n)` exactly when those points have distinct last coordinates ([`exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Shape.html#Ideal.exists_isReducedGroebnerBasis_lex_shape_iff_injOn_zeroLocus)). This equivalence is stronger than the README's one-directional `isReducedGroebnerBasis_lex_shape`, and it has a different name.

### Notable definitions and infrastructure

**The multiplicity of a point** — [`pointMultiplicity`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.html#MvPolynomial.pointMultiplicity) is the dimension of the local ring at a point. It carries Stickelberger's formula and the criterion for when an ideal has a shape lemma.

**Solutions as algebra maps** — [`zeroLocusEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.zeroLocusEquivAlgHom) identifies the solutions over `K` with the `k`-algebra maps from the quotient to `K`. This turns point counts into counts of embeddings.

**The trace form of `h`** — [`traceFormOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/TraceForm.html#Ideal.traceFormOf) is the bilinear form `(α, β) ↦ Tr(α h β)` on the quotient. Real solutions are counted through its signature.

### Roadmap coverage

- **Done:** Layer 2 (multiplicity, the eigenvalue theorem, Stickelberger's formula, joint eigenvectors).
- **Done:** Layer 3 (3.1 and 3.2).
- **Done:** Layer 4 (the radical criterion [`isRadical_iff_squarefree_minpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Radical.html#Ideal.isRadical_iff_squarefree_minpoly) and the radical formula).
- **Done:** Layer 5. The shape lemma has its criterion [`exists_shape_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Monogenic.html#Ideal.exists_shape_iff), and the linear change of coordinates is realised as an invertible substitution.
- **Partial:** Layer 1. The point count 1.2 is proved. In `finiteness_tfae` only 1 ⇔ 2 and 1 ⇒ 5 are proved ([`finite_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#Ideal.finite_zeroLocus)). A weak Nullstellensatz for zero-dimensional ideals has landed, but conditions 3 and 4, the direction 5 ⇒ 1 and the combined statement are missing.

## The frontier

- **Pure powers as leading monomials (2 ⇔ 3 of `finiteness_tfae`).** One direction notes that the pure powers of a variable cannot all be standard. The other bounds standard exponents in a finite box, which needs finitely many variables.
- **Univariate members of the ideal (1 ⇔ 4).** The forward direction uses the minimal polynomial of each `x_i`. The reverse direction says that finitely many integral generators give a finite algebra. Both rest on Mathlib facts the README names.
- **Finitely many solutions force finite dimension (5 ⇒ 1).** The README's route applies the Nullstellensatz over `K` and then descends along the base change `K ⊗ A`. It also uses 4 ⇒ 1 over `K`, so it waits on the previous item.
- **The assembled five-way `finiteness_tfae`.** This is bookkeeping once the three items above are in place. It is the last named target of the roadmap.
