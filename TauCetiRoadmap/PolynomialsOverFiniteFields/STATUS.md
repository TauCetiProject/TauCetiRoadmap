<!--tauceti-status:v1 {"roadmap":"PolynomialsOverFiniteFields","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the characterization of primitive polynomials by the constant term (Lidl–Niederreiter Theorem 3.18, with Lemma 3.17)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"43e79e5f0a2e11626b5cc3c1da6823ffcf1e0462b79024c6d33e9196427c7e48","roadmap":"PolynomialsOverFiniteFields","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: PolynomialsOverFiniteFields

This file documents the status of the PolynomialsOverFiniteFields roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on counting irreducible polynomials, is done. Layer 2, on the order of a polynomial and primitive polynomials, is done except for the characterization by the constant term. Layers 3–6 (permutation polynomials, linearized polynomials, Warning's second theorem and Galois groups) have not been started.

### Named results

- **The density of irreducibles** — for `n ≥ 1`, `qⁿ ≤ 2n N_q(n)`, so at least one monic polynomial of degree `n` over `𝔽_q` in every `2n` is irreducible ([`Polynomial.pow_le_two_mul_mul_ncard_monicIrreduciblesOfDegree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Asymptotics.html#Polynomial.pow_le_two_mul_mul_ncard_monicIrreduciblesOfDegree)).
- **The uniform asymptotics of `N_q(n)`** — `n N_q(n) / qⁿ → 1` along any filter on which `qⁿ → ∞`, covering both `q → ∞` and `n → ∞`. The proof goes through a relative-error bound of `2/√(qⁿ)` ([`Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Asymptotics.html#Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div)).
- **The number of irreducibles of given order** — `m` times the number of monic irreducibles of degree `m ≥ 1` and order `e` with nonzero constant term is `φ(e)` when `m` is the order of `q` modulo `e`, and `0` otherwise (Lidl–Niederreiter, Theorem 3.5) ([`Polynomial.mul_ncard_monicIrreduciblesOfDegree_order_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Order.html#Polynomial.mul_ncard_monicIrreduciblesOfDegree_order_eq)).
- **Primitive polynomials by their order** — a polynomial is primitive exactly when it is monic, has nonzero constant term and has order `q^(deg f) − 1`; irreducibility follows rather than being assumed (Lidl–Niederreiter, Theorem 3.16) ([`Polynomial.isPrimitivePolynomial_iff_order_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PrimitivePolynomial/Order.html#Polynomial.isPrimitivePolynomial_iff_order_eq)).
- **The degree from the order** — an irreducible polynomial with nonzero constant term has degree equal to the multiplicative order of `q` modulo its order ([`Irreducible.natDegree_eq_orderOf_card`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Order.html#Irreducible.natDegree_eq_orderOf_card)).

### Notable definitions and infrastructure

- **The order of a polynomial** — the least `e ≥ 1` with `f ∣ X^e − 1`, or `0` if there is none ([`Polynomial.order`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Order.html#Polynomial.order)). It is identified with the multiplicative order of `X` in `K[X]/(f)` ([`Polynomial.order_eq_orderOf_root`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Order.html#Polynomial.order_eq_orderOf_root)).
- **Primitive polynomials** ([`Polynomial.IsPrimitivePolynomial`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PrimitivePolynomial/Basic.html#Polynomial.IsPrimitivePolynomial)) — defined through the order of the root in `AdjoinRoot`. Lidl–Niederreiter's definition, as minimal polynomials of generators of `L^×`, is now a theorem ([`Polynomial.isPrimitivePolynomial_iff_exists_minpoly_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PrimitivePolynomial/Basic.html#Polynomial.isPrimitivePolynomial_iff_exists_minpoly_eq)).
- **The size of `K[X]/(f)`** — for monic `f`, the quotient has `|K|^(deg f)` elements ([`AdjoinRoot.natCard_eq_pow_natDegree_of_monic`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/Card.html#AdjoinRoot.natCard_eq_pow_natDegree_of_monic)). This is the count behind the bound `order f ≤ q^m − 1`.

### Roadmap coverage

**Layer 1 is done:** both the density bound (1.1) and the uniform asymptotics (1.2) are proved. **Layer 2 is partial.** The order API of 2.1 is complete, and so are the results on irreducible polynomials (2.2) and on irreducibles of given order (2.3). One difference from the README: the order of a power ([`Polynomial.order_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Order/Pow.html#Polynomial.order_pow)) is stated for radical nonunit polynomials rather than for powers of a single irreducible. In 2.4, two of the three characterizations of primitive polynomials are proved: the one through minimal polynomials and the one by order. The constant-term criterion is not. **Layers 3, 4, 5 and 6 are untouched.**

## The frontier

- **Primitivity by the constant term** (Lidl–Niederreiter, Theorem 3.18) — this is the last result of Layer 2. A monic `f` of degree `m ≥ 1` is primitive exactly when `(−1)^m f(0)` has order `q − 1` and the least `r` with `X^r` congruent to a constant modulo `f` is `(q^m − 1)/(q − 1)`. The README's route first needs Lemma 3.17 (`order f = h r`), and then uses the norm identity `N(α) = α^R` for the forward direction.
- **Permutation polynomials, basics and criteria** (3.1–3.2) — the definition, the reduction modulo `X^q − X`, the power-sum lemma, both forms of Hermite's criterion and the additive-character criterion. 4.3 also needs the definition from 3.1.
- **The order of Galois groups over `𝔽_q`** (Layer 6) — the Galois group of every polynomial has order the least common multiple of the degrees of its distinct irreducible factors. Nothing in this roadmap depends on it.
- **Warning's second theorem** (5.1) and **the norm form** (5.2) — the first is the bound of at least `q^(n−d)` common zeros, via the parallel-subspaces lemma; the second is the sharpness example at `d = n`. The Chevalley corollary is already available in Tau Ceti as "finite fields are `C₁`" ([`TauCeti.isCi_one_of_finite`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsCi/Finite.html#TauCeti.isCi_one_of_finite)).
- **Roots of linearized polynomials** (Layer 4) — the roots of a `q`-polynomial form an `𝔽_q`-subspace, every root has multiplicity the trailing degree, and a `q`-polynomial permutes a field exactly when its only root there is `0`. These rest on the additivity and `𝔽_q`-linearity supplied by AdditivePolynomialsAndWoundUnipotentGroups 1.2.
