<!--tauceti-status:v1 {"roadmap":"AmitsurLevitzki","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"multilinearPolynomial, totalDegree, and S_k as the multilinear polynomial with sign coefficients (1.1)","state":"partial"},{"id":"Layer 2","remaining":"trace criterion, Grassmann matrix power formula, Rosset's theorem","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ac9898fb62dd9f571fff7df62f131532148a208c426237bd64659b9dcb5e55b0","roadmap":"AmitsurLevitzki","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: AmitsurLevitzki

This file documents the status of the AmitsurLevitzki roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done: standard polynomials and polynomial identities are defined over every commutative ring, and its three theorems (upward closure, the spanning bound and tracelessness in even degree) are proved. Multilinear polynomials and total degree are still missing from it. Rosset's theorem, the Amitsur–Levitzki theorem, minimality and the Azumaya layer have not begun.

### Named results

- **Tracelessness of even standard polynomials** — for every commutative ring, every `n` and every `k ≥ 1`, the trace of `S_{2k}` evaluated on `n × n` matrices is zero, in every characteristic and not merely up to a factor of `2` ([`TauCeti.trace_lift_standardPolynomial_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.trace_lift_standardPolynomial_eq_zero)). It is derived from a general version for any additive map with `t(ab) = t(ba)` ([`TauCeti.map_lift_standardPolynomial_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.map_lift_standardPolynomial_eq_zero)). This is the input Rosset's argument needs in Layer 2.
- **The spanning bound** — an algebra spanned as a module by fewer than `k` elements satisfies `S_k`, with no characteristic hypothesis because the evaluation is alternating ([`TauCeti.isPolynomialIdentity_standardPolynomial_of_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_span)). In particular `n × n` matrices satisfy `S_k` for `k > n²` ([`TauCeti.isPolynomialIdentity_standardPolynomial_matrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.isPolynomialIdentity_standardPolynomial_matrix)). This is the naive bound that Amitsur–Levitzki improves to `2n`.
- **Upward closure of the standard identities** — if `S_k` is an identity of an algebra, so is every `S_m` with `m ≥ k` ([`FreeAlgebra.IsPolynomialIdentity.standardPolynomial_of_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#FreeAlgebra.IsPolynomialIdentity.standardPolynomial_of_le)).

### Notable definitions and infrastructure

- **Standard polynomials** — [`TauCeti.standardPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.standardPolynomial) is `S_k` in the free algebra on `k` letters. Its evaluation is identified with the alternatization of the `k`-fold product ([`TauCeti.lift_standardPolynomial_eq_alternatization`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.lift_standardPolynomial_eq_alternatization)), which yields vanishing on repeated arguments, and it expands along its first and last letters. The expansion and alternation are the tools the Grassmann-matrix power formula of Layer 2 is planned around.
- **Polynomial identities** — [`FreeAlgebra.IsPolynomialIdentity`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Basic.html#FreeAlgebra.IsPolynomialIdentity) takes coefficients in the algebra's own base ring, as the roadmap requires. It is closed under substitution ([`FreeAlgebra.IsPolynomialIdentity.map`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Basic.html#FreeAlgebra.IsPolynomialIdentity.map)), and evaluation of `S_k` [does not depend on the coefficient ring](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.lift_standardPolynomial_int), which the passage through the integers in Layer 3 will need.

### Roadmap coverage

Layer 1 is partial. Items 1.2 (upward closure), 1.3 (the spanning bound) and 1.4 (tracelessness) are done, and most of 1.1's API has landed. The definitions `multilinearPolynomial` and `totalDegree` from 1.1 have not, and neither has the identification of `S_k` as the multilinear polynomial with sign coefficients. Layers 2 (the trace criterion, the Grassmann matrix and Rosset's theorem), 3 (generic matrices and the Amitsur–Levitzki theorem), 4 (the staircase lemma, multilinearization and minimality) and 5 (Azumaya algebras) are untouched. Nothing in the supplied material shows whether the prerequisites from other roadmaps have landed: the integral Newton identities of RepresentationTheory/SchurWeyl, the generic matrices of IntegralHeckeAndGaloisDeterminants, and the étale splitting of Azumaya algebras.

## The frontier

- **Finish Layer 1.1** — define multilinear polynomials and the total degree of a noncommutative polynomial, and show `S_k` is the multilinear polynomial with coefficients `sign(σ)`. Layer 4 relies on all three.
- **The Grassmann matrix power formula (2.2)** — `Gᵏ = ∑_s S_k(x|_s) ε_s` over `k`-subsets. It needs only Layer 1 and Mathlib's exterior algebra, so it can start now.
- **The trace criterion (2.1)** — if `n!` is a unit and the first `n` powers of a matrix are traceless, its characteristic polynomial is `Xⁿ`. This rests on the integral matrix Newton recurrence of RepresentationTheory/SchurWeyl §7.8.
- **Rosset's theorem (2.3)** — `S_{2n}` is an identity of `n × n` matrices whenever `n!` is a unit. It combines tracelessness (done) with 2.1 and 2.2, and also uses Tau Ceti's graded commutation rule for exterior algebras.
- **The Amitsur–Levitzki theorem (3.2)** — the result over every commutative ring, reached by applying Rosset's theorem over `ℚ` to generic matrices. It waits on Layer 2 and on the generic matrices of IntegralHeckeAndGaloisDeterminants.
