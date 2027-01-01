<!--tauceti-status:v1 {"roadmap":"AmitsurLevitzki","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"ac9898fb62dd9f571fff7df62f131532148a208c426237bd64659b9dcb5e55b0","roadmap":"AmitsurLevitzki","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: AmitsurLevitzki

This file documents the status of the AmitsurLevitzki roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. The Amitsur–Levitzki theorem holds over every commutative ring, the degree `2n` is shown to be minimal, and both forms for Azumaya algebras are proved. All five layers are done.

### Named results

- **The Amitsur–Levitzki theorem** — for every commutative ring `R` and every commutative `R`-algebra `C`, the standard polynomial `S_{2n}` is a polynomial identity of the `n × n` matrices over `C`, and so is every `S_m` with `m ≥ 2n` ([`TauCeti.isPolynomialIdentity_standardPolynomial_two_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_two_mul)).
- **Rosset's theorem** — `S_{2n}` is an identity of `n × n` matrices over any commutative ring in which `n!` is a non-zero-divisor, which is weaker than the unit hypothesis the roadmap asked for. It is the step from which the general theorem is reached through generic integer matrices ([`TauCeti.isPolynomialIdentity_standardPolynomial_of_isRegular_factorial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_isRegular_factorial)).
- **Minimality of the degree `2n`** — no nonzero noncommutative polynomial of total degree below `2n` is an identity of the `n × n` matrices over a faithful `R`-algebra, commutative or not. There is no hypothesis on `R`, so finite fields are included ([`TauCeti.not_isPolynomialIdentity_of_totalDegree_lt`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Minimality.html#TauCeti.not_isPolynomialIdentity_of_totalDegree_lt)).
- **Which standard polynomials are identities** — over a nontrivial commutative algebra, `S_m` is an identity of the `n × n` matrices exactly when `m ≥ 2n` ([`TauCeti.isPolynomialIdentity_standardPolynomial_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Minimality.html#TauCeti.isPolynomialIdentity_standardPolynomial_iff)).
- **Polynomial identities of Azumaya algebras** — an Azumaya algebra of rank at most `d²` at every prime satisfies `S_{2d}`, and one of rank at least `d²` satisfies no nonzero identity of degree below `2d`. So one of constant rank `d²` behaves exactly like `d × d` matrices ([`TauCeti.isPolynomialIdentity_standardPolynomial_of_isAzumaya`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Azumaya.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_isAzumaya), [`TauCeti.not_isPolynomialIdentity_of_isAzumaya_of_totalDegree_lt`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Azumaya.html#TauCeti.not_isPolynomialIdentity_of_isAzumaya_of_totalDegree_lt)).

### Notable definitions and infrastructure

- **Generic matrices** — [`TauCeti.genericMatrices`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GenericMatrices.html#TauCeti.genericMatrices). An integer polynomial that vanishes on them is [an identity of matrices over every commutative ring](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GenericMatrices.html#TauCeti.isPolynomialIdentity_of_genericMatrices_eq_zero). This is what carries Rosset's theorem from `ℚ` to characteristic `p`.
- **The Grassmann matrix** — [`TauCeti.grassmannMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix) packs `m` matrices into one matrix over an exterior algebra, and the values of `S_k` are the coefficients of its `k`-th power. Its even powers have central entries, which lets the trace criterion apply to them.
- **Multilinearization** — [`TauCeti.exists_multilinearPolynomial_of_isPolynomialIdentity`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Multilinearization.html#TauCeti.exists_multilinearPolynomial_of_isPolynomialIdentity) replaces any nonzero identity by a nonzero [multilinear polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/MultilinearPolynomial.html#TauCeti.multilinearPolynomial) identity of the same total degree, over every commutative ring. This reduces minimality to the staircase lemma, and the Azumaya forms to a statement that is stable under [extension of scalars](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/BaseChange.html#FreeAlgebra.IsPolynomialIdentity.multilinearPolynomial_tensorProduct).

### Roadmap coverage

All five layers are done:

- **Layer 1:** the objects (1.1), upward closure (1.2), the spanning bound (1.3) and tracelessness (1.4).
- **Layer 2:** the trace criterion (2.1), the Grassmann power formula (2.2) and Rosset's theorem (2.3), with the criterion and the theorem holding for a non-zero-divisor `n!`.
- **Layer 3:** the generic theorem (3.1) and the theorem over every commutative ring (3.2).
- **Layer 4:** the [staircase lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/Minimality.html#TauCeti.eq_zero_of_isPolynomialIdentity_multilinearPolynomial) (4.1), multilinearization (4.2), minimality (4.3) and the characterization of the standard identities (4.4).
- **Layer 5:** 5.1 and 5.2, under rank bounds slightly weaker than constant rank `d²`. There are corollaries for central simple algebras over a field.

## The frontier

Nothing the roadmap asks for remains open. The bullets below are the next questions the README names and deliberately leaves out of scope.

- **Uniqueness of `S_{2n}` in degree `2n`** — the README excludes this except as a Check for `n = 2`. That case is now proved over every commutative ring: [the multilinear identities of degree four of `2 × 2` matrices](https://taucetiproject.org/docs/TauCeti/Examples/RingTheory/PolynomialIdentity/DegreeFour.html#TauCeti.isPolynomialIdentity_multilinearPolynomial_fin_four_iff) are the scalar multiples of `S_4`. The general `n` is not in the index.
- **Trace identities and the Procesi–Razmyslov theorem** — outside this roadmap's scope, and a search of the index found nothing for them.
- **Kaplansky's theorem on primitive PI algebras, Posner's theorem and central polynomials** — also out of scope. The index holds none of them: its "Kaplansky" results are unrelated theorems about projective modules and C*-algebras.
