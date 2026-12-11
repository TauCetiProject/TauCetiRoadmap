<!--tauceti-status:v1 {"roadmap":"CurvesOverFiniteFields","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rest of §1.1 (root count, q = 1 Kronecker case, q from constant term), then §§1.2–1.11 from closure and finiteness to point counts","state":"partial"},{"id":"Layer 2","remaining":"define P_F as reverse L_F and prove symmetry, roots and point counts; needs FunctionFieldArithmetic §5.3 and §1.4","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"ff6a15b9185b13db9be8203bf8efb509ad5a47cd3c862b6d266f86013ec317a2","roadmap":"CurvesOverFiniteFields","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: CurvesOverFiniteFields

This file documents the status of the CurvesOverFiniteFields roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun: Layer 1, the combinatorics of Weil polynomials on `ℤ[T]`, has its defining predicate and part of the §1.1 API, and nothing else in Layer 1 is done. Layers 2–4 (the Weil polynomial of a function field, the Riemann hypothesis in Weil-polynomial form with the Serre and Ihara bounds, and the comparison contracts) have not started.

### Named results

**The Weil-number characterisation of Weil polynomials** — for `q > 1`, a monic integer polynomial is a Weil `q`-polynomial exactly when each of its complex roots is a Weil number of weight one, which ties this roadmap's predicate to the scalar purity notion of the Deligne-weights library ([`isWeilPolynomial_iff_isWeilNumber_of_one_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt)).

**Integrality of Weil roots** — every complex root of a Weil polynomial is an algebraic integer ([`IsWeilPolynomial.isIntegral_of_mem_aroots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial.isIntegral_of_mem_aroots)); its companion shows the roots are nonzero once `1 ≤ q` ([`IsWeilPolynomial.ne_zero_of_mem_aroots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial.ne_zero_of_mem_aroots)).

### Notable definitions and infrastructure

**Weil `q`-polynomials** — the predicate [`IsWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial): monic over `ℤ` with every complex root of modulus `√q`, allowing odd degree and real roots `±√q` and carrying no symmetry condition, as convention 7 of the roadmap prescribes. Every later layer is phrased in terms of it; [`isWeilPolynomial_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff) unpacks it to the two defining conditions (TauCeti#54159).

### Roadmap coverage

Layer 1 is partial. Within §1.1, the predicate, root integrality, nonvanishing of roots for `1 ≤ q`, and the comparison with Deligne's Weil numbers are done. Not yet proved: nonvanishing of `P`, the count of complex roots, the `q = 1` case (products of cyclotomic polynomials), and the recovery of `q` from the constant term. §§1.2–1.11 are untouched: closure properties, finiteness, symmetry and the real Weil polynomial, the `±√q` dictionary, Newton polygons and `p`-rank, Frobenius angles, the number field and Galois group, factorization, Weil powers, and point counts. Layers 2, 3 and 4 are untouched; no files exist yet under the suggested `FunctionField/Zeta/` home.

## The frontier

- **Finish §1.1** — prove that the root multiset over `ℂ` has `natDegree P` elements, the Kronecker description at `q = 1` (via Mathlib's `NumberField.Embeddings.pow_eq_one_of_norm_eq_one`), and `(P.coeff 0)² = q^{natDegree P}`.
- **Closure properties (§1.2)** — products, monic divisors in `ℤ[X]` via Gauss's lemma, and irreducible factors of Weil polynomials; this needs only §1.1.
- **Symmetric and real Weil polynomials (§1.4)** — define `IsWeilSymmetric` and the real Weil polynomial through Dickson polynomials, and prove the criterion that a symmetric `P` is Weil exactly when its real polynomial has all roots in `[−2√q, 2√q]`. This is what Layer 2's functional equation and §1.5 build on.
- **Finiteness in each degree (§1.3)** — the roadmap routes this through FaltingsFinitenessAndIsogenyTheorems R28.5.1 and Mathlib's Mahler-measure finiteness; that supplier is a prerequisite.
- **The Weil polynomial of a function field (Layer 2)** — reversing `L_F` into `P_F` requires FunctionFieldArithmetic §5.3's `L`-polynomial and functional equation, as well as §1.4 here. Layer 3's bounds then require the Riemann hypothesis from FunctionFieldArithmetic §5.4.
