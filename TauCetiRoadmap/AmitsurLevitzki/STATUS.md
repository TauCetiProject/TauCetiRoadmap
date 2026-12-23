<!--tauceti-status:v1 {"roadmap":"AmitsurLevitzki","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"totalDegree of a noncommutative polynomial (1.1)","state":"partial"},{"id":"Layer 2","remaining":"the trace criterion (2.1) and Rosset's theorem (2.3): centrality of G², nilpotence, extraction of S_{2n}","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ac9898fb62dd9f571fff7df62f131532148a208c426237bd64659b9dcb5e55b0","roadmap":"AmitsurLevitzki","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: AmitsurLevitzki

This file documents the status of the AmitsurLevitzki roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the total degree of a noncommutative polynomial. Layer 2 is partial: the Grassmann matrix and its power formula are proved, but the trace criterion and Rosset's theorem are not. The Amitsur–Levitzki theorem itself, minimality and the Azumaya layer have not begun.

### Named results

- **Tracelessness of even standard polynomials** — for every commutative ring and every `k ≥ 1`, the trace of `S_{2k}` evaluated on square matrices is zero, in every characteristic rather than merely up to a factor of `2` ([`TauCeti.trace_lift_standardPolynomial_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.trace_lift_standardPolynomial_eq_zero)).
- **The Grassmann power formula** — the `k`-th power of `G = ∑ᵢ xᵢ εᵢ` is `∑_s S_k(x|_s) ε_s` over the `k`-element subsets `s`, so `G` vanishes beyond the `m`-th power and `G^m` is `S_m(x)` times the top generator ([`TauCeti.grassmannMatrix_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix_pow), [`TauCeti.grassmannMatrix_pow_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix_pow_self)).
- **Even powers of the Grassmann matrix are traceless** — combining the two results above, the trace of `G^{2k}` vanishes for `k ≥ 1` in every characteristic ([`TauCeti.trace_grassmannMatrix_pow_two_mul_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.trace_grassmannMatrix_pow_two_mul_eq_zero)). This is step 2 of Rosset's argument.
- **The spanning bound** — an algebra spanned by fewer than `k` elements satisfies `S_k`, with no characteristic hypothesis, so `n × n` matrices satisfy `S_k` for `k > n²` ([`TauCeti.isPolynomialIdentity_standardPolynomial_of_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_span)). This is the naive bound that Amitsur–Levitzki improves to `2n`.
- **Upward closure of the standard identities** — if `S_k` is an identity of an algebra, so is `S_m` for every `m ≥ k` ([`FreeAlgebra.IsPolynomialIdentity.standardPolynomial_of_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#FreeAlgebra.IsPolynomialIdentity.standardPolynomial_of_le)).

### Notable definitions and infrastructure

- **Polynomial identities with coefficients in the base ring** — [`FreeAlgebra.IsPolynomialIdentity`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Basic.html#FreeAlgebra.IsPolynomialIdentity). It is closed under substitution, and evaluating [`TauCeti.standardPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.standardPolynomial) does not depend on the coefficient ring. Layer 3 will need both facts for its passage through the integers.
- **Multilinear polynomials** — [`TauCeti.multilinearPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/MultilinearPolynomial.html#TauCeti.multilinearPolynomial) determines its coefficient family, and `S_k` is [the one with sign coefficients](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.standardPolynomial_eq_multilinearPolynomial). The staircase lemma, multilinearization and minimality in Layer 4 are all stated in these terms.
- **The Grassmann matrix** — [`TauCeti.grassmannMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix) turns a family of matrices into one matrix over an exterior algebra, so that the standard polynomials appear as coefficients of its powers. Rosset's theorem is built on it.

### Roadmap coverage

Layer 1 is partial, but only one item is left. Upward closure (1.2), the spanning bound (1.3) and tracelessness (1.4) are done. All of 1.1 is done except `totalDegree`: the multilinear polynomials and the identification of `S_k` with sign coefficients have landed, while the index has no total degree for the free algebra. Layer 2 is partial. The Grassmann matrix and its power formula (2.2) are done, as is the tracelessness of its even powers, which is step 2 of 2.3. The trace criterion (2.1) and Rosset's theorem (2.3) are missing. Layers 3 (generic matrices and the Amitsur–Levitzki theorem), 4 (the staircase lemma, multilinearization and minimality) and 5 (Azumaya algebras) are untouched. The index contains Tau Ceti's exterior-algebra commutation rule, which Rosset's argument needs. It contains no matrix Newton recurrence `matrixTraceNewton`, no `genericMatrices` and no étale matrix splitting of Azumaya algebras in the form 5.1 uses.

## The frontier

- **The staircase lemma (4.1)** — a multilinear identity of `M_n(R)` of degree below `2n` has all coefficients zero. It needs only the multilinear polynomials of 1.1, which have now landed, so it can start now.
- **The trace criterion (2.1)** — if `n!` is a unit and the first `n` powers of a matrix are traceless, then its characteristic polynomial is `Xⁿ` and the matrix is nilpotent. It rests on the integral matrix Newton recurrence of RepresentationTheory/SchurWeyl §7.8, which the index does not contain.
- **Rosset's theorem (2.3)** — `S_{2n}` is an identity of `n × n` matrices whenever `n!` is a unit. The power formula and the traceless even powers are in place. Three steps remain: showing that `G²` has central entries, applying 2.1 to get `G^{2n} = 0`, and reading off `S_{2n}(x) = 0` from the coefficient of the top basis vector.
- **Total degree and multilinearization (1.1, 4.2)** — define the total degree of a noncommutative polynomial, then show that a nonzero identity yields a nonzero multilinear identity of the same degree. Together with 4.1, these give minimality (4.3).
- **The Amitsur–Levitzki theorem (3.1–3.2)** — `S_{2n}` holds on `n × n` matrices over every commutative ring, proved by applying Rosset's theorem over `ℚ` to generic matrices. It waits on 2.3 and on copying in the `genericMatrices` definition of IntegralHeckeAndGaloisDeterminants.
