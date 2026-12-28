<!--tauceti-status:v1 {"roadmap":"AmitsurLevitzki","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the staircase lemma (4.1), multilinearization (4.2), minimality (4.3) and the characterization of which S_m are identities (4.4)","state":"untouched"},{"id":"Layer 5","remaining":"5.1 (S_{2d} for Azumaya algebras, its étale splitting supplier is now present) and 5.2 (no lower-degree identities, waits on 4.1–4.2)","state":"untouched"}],"readme_sha":"ac9898fb62dd9f571fff7df62f131532148a208c426237bd64659b9dcb5e55b0","roadmap":"AmitsurLevitzki","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: AmitsurLevitzki

This file documents the status of the AmitsurLevitzki roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached. The Amitsur–Levitzki theorem holds over every commutative ring, and Layers 1–3 are done, including Rosset's theorem and the generic form. Minimality of the degree `2n` (Layer 4) and the Azumaya forms (Layer 5) have not begun.

### Named results

- **The Amitsur–Levitzki theorem** — for every commutative ring `R` and every commutative `R`-algebra `C`, the standard polynomial `S_{2n}` with coefficients in `R` is a polynomial identity of the `n × n` matrices over `C`, and with upward closure so is every `S_m` with `m ≥ 2n` ([`TauCeti.isPolynomialIdentity_standardPolynomial_two_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_two_mul), [`TauCeti.isPolynomialIdentity_standardPolynomial_of_two_mul_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_two_mul_le)).
- **Rosset's theorem** — `S_{2n}` is an identity of `n × n` matrices over any commutative ring in which `n!` is a non-zero-divisor. This is more general than the roadmap's unit hypothesis, which is kept as [a corollary](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_isUnit_factorial) ([`TauCeti.isPolynomialIdentity_standardPolynomial_of_isRegular_factorial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.isPolynomialIdentity_standardPolynomial_of_isRegular_factorial)).
- **The generic Amitsur–Levitzki theorem** — `S_{2n}` vanishes on the `2n` generic `n × n` matrices over the integers. This is the form from which the general theorem is specialized ([`TauCeti.genericMatrices_standardPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/AmitsurLevitzki.html#TauCeti.genericMatrices_standardPolynomial)).
- **The trace criterion** — if `d!` is a non-zero-divisor and the first `d` powers of a `d × d` matrix are traceless, then its characteristic polynomial is `X^d`, so the matrix is nilpotent ([`Matrix.charpoly_eq_X_pow_of_trace_pow_eq_zero_of_isRegular`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.html#Matrix.charpoly_eq_X_pow_of_trace_pow_eq_zero_of_isRegular), [`Matrix.pow_card_eq_zero_of_trace_pow_eq_zero_of_isRegular`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.html#Matrix.pow_card_eq_zero_of_trace_pow_eq_zero_of_isRegular)).
- **Tracelessness of even standard polynomials** — for `k ≥ 1`, the trace of `S_{2k}` evaluated on square matrices vanishes in every characteristic, not merely up to a factor of `2` ([`TauCeti.trace_lift_standardPolynomial_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/StandardPolynomial.html#TauCeti.trace_lift_standardPolynomial_eq_zero)).

### Notable definitions and infrastructure

- **Generic matrices** — [`TauCeti.genericMatrices`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GenericMatrices.html#TauCeti.genericMatrices). An integer polynomial that vanishes on them is [an identity of matrices over every commutative ring](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GenericMatrices.html#TauCeti.isPolynomialIdentity_of_genericMatrices_eq_zero). This reduction to the integers is what carries Rosset's theorem from `ℚ` to characteristic `p`.
- **The Grassmann matrix** — [`TauCeti.grassmannMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix) packs `m` matrices into one matrix over an exterior algebra, and its `k`-th power has the values of `S_k` as coefficients. Its even powers have [central entries](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/GrassmannMatrix.html#TauCeti.grassmannMatrix_pow_apply_mem_center), which is why the trace criterion applies to them.
- **Total degree and multilinear polynomials** — [`FreeAlgebra.totalDegree`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FreeAlgebra/TotalDegree.html#FreeAlgebra.totalDegree) and [`TauCeti.multilinearPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialIdentity/MultilinearPolynomial.html#TauCeti.multilinearPolynomial) supply the terms in which the staircase lemma, multilinearization and minimality are stated. The total degree comes with a word of maximal length and with bounds for sums, products and powers, which is what the polarization of 4.2 needs.

### Roadmap coverage

Layers 1, 2 and 3 are done:

- **Layer 1:** standard polynomials, identities, multilinear polynomials and total degree (1.1), upward closure (1.2), the spanning bound (1.3) and tracelessness (1.4).
- **Layer 2:** the trace criterion (2.1), the Grassmann power formula (2.2) and Rosset's theorem (2.3). The criterion and Rosset's theorem hold for a non-zero-divisor `n!`.
- **Layer 3:** the generic matrices and the generic theorem (3.1), and the theorem over every commutative ring (3.2).

Layer 4 is untouched. A search of the index found no staircase lemma, no multilinearization of identities, no minimality theorem and no characterization of which `S_m` are identities.

Layer 5 is untouched: no polynomial-identity result about Azumaya algebras is present. Its supplier is in place, though. The index now contains [`IsAzumaya.exists_etale_matrix_splitting`](https://taucetiproject.org/docs/TauCeti/Algebra/Azumaya/LocalSplitting.html#IsAzumaya.exists_etale_matrix_splitting), the splitting of an Azumaya algebra of constant rank `d²` over an étale, faithfully flat algebra.

## The frontier

- **The staircase lemma (4.1)** — a multilinear identity of `M_n(R)` of degree below `2n` has all coefficients zero, proved by substituting the staircase of matrix units `e₁₁, e₁₂, e₂₂, …`. Everything it needs is in place, and it gives at once that `S_{2n−1}` is not an identity.
- **Azumaya algebras satisfy `S_{2d}` (5.1)** — base-change along the étale splitting and apply the Amitsur–Levitzki theorem over the splitting algebra. The splitting and the theorem have both landed, so this can start now.
- **Multilinearization (4.2)** — a nonzero identity yields a nonzero multilinear identity of the same total degree, by the one-step polarization the README describes. Its prerequisites, the total degree with a maximal word and the multilinear polynomials, have landed.
- **Minimality and the characterization of the standard identities (4.3, 4.4)** — no nonzero identity of degree below `2n`, and, over a nontrivial ring, `S_m` is an identity exactly when `m ≥ 2n`. These are short once 4.1 and 4.2 exist; 4.4 needs only 4.1.
- **No low-degree identities for Azumaya algebras (5.2)** — waits on 4.1 and 4.2. The splitting it also uses is available.
