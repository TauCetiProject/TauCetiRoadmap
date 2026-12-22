<!--tauceti-status:v1 {"roadmap":"PolynomialsOverFiniteFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the characterization of primitive polynomials by the constant term (Lidl–Niederreiter Theorem 3.18, with Lemma 3.17)","state":"partial"},{"id":"Layer 3","remaining":"the additive-character criterion (3.2) and the special classes of 3.3: monomials, the X^s and binomial families, Dickson polynomials","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"cd89339c21d046c4f6f5d1fc7ad707cad72e0a0e5ea67f1219f34a414287ac1d","roadmap":"PolynomialsOverFiniteFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PolynomialsOverFiniteFields

This file documents the status of the PolynomialsOverFiniteFields roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (counting irreducible polynomials) and Layer 6 (Galois groups over finite fields) are done. Layer 2 lacks only the constant-term characterization of primitive polynomials. Layer 3 has its definitions and Hermite's criteria but not the character criterion or the special classes. Layers 4 and 5 (linearized polynomials and Warning's second theorem) have not been started.

### Named results

- **The order of the Galois group over a finite field** — for every polynomial over `𝔽_q`, separable or not, both the Galois group and the degree of the splitting field have order equal to the least common multiple of the degrees of the distinct monic irreducible factors ([`Polynomial.natCard_gal_eq_lcm`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Galois/Group.html#Polynomial.natCard_gal_eq_lcm)).
- **Hermite's criterion** — `f` permutes `𝔽_q` exactly when it has exactly one root and, for `1 ≤ t ≤ q − 2` with `p ∤ t`, the remainder of `f^t` modulo `X^q − X` has degree at most `q − 2` (Lidl–Niederreiter, Theorem 7.4) ([`Polynomial.isPermutationPolynomial_iff_hermite`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PermutationPolynomial.html#Polynomial.isPermutationPolynomial_iff_hermite)).
- **The uniform asymptotics of `N_q(n)`** — `n N_q(n) / qⁿ → 1` along any filter on which `qⁿ → ∞`, covering both `q → ∞` and `n → ∞` ([`Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Asymptotics.html#Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div)).
- **The number of irreducibles of given order** — `m` times the number of monic irreducibles of degree `m ≥ 1` and order `e` is `φ(e)` when `m` is the order of `q` modulo `e`, and `0` otherwise (Lidl–Niederreiter, Theorem 3.5) ([`Polynomial.mul_ncard_monicIrreduciblesOfDegree_order_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Order.html#Polynomial.mul_ncard_monicIrreduciblesOfDegree_order_eq)).
- **Primitive polynomials by their order** — a polynomial is primitive exactly when it is monic, has nonzero constant term and has order `q^(deg f) − 1`. Irreducibility follows and is not assumed (Lidl–Niederreiter, Theorem 3.16) ([`Polynomial.isPrimitivePolynomial_iff_order_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PrimitivePolynomial/Order.html#Polynomial.isPrimitivePolynomial_iff_order_eq)).

### Notable definitions and infrastructure

- **The order of a polynomial** ([`Polynomial.order`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Order.html#Polynomial.order)) — the least `e ≥ 1` with `f ∣ X^e − 1`, identified with the multiplicative order of `X` in `K[X]/(f)`. All of Layer 2 is stated through it.
- **Permutation polynomials** ([`Polynomial.IsPermutationPolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PermutationPolynomial.html#Polynomial.IsPermutationPolynomial)) — defined over every commutative ring. Over `𝔽_q`, the [reduction modulo `X^q − X`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PermutationPolynomial.html#Polynomial.isPermutationPolynomial_modByMonic_iff) lets every criterion be read off a polynomial of degree `< q`.
- **The power-sum criterion** ([`TauCeti.FiniteField.injective_iff_sum_pow`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PowerSums.html#TauCeti.FiniteField.injective_iff_sum_pow)) — a self-map of `𝔽_q` is injective exactly when its power sums vanish below `q − 1` and do not vanish at `q − 1`. Both forms of Hermite's criterion are built on it.

### Roadmap coverage

**Layers 1 and 6 are done.** Layer 1 has both the density bound and the uniform asymptotics. Layer 6 has the order of the Galois group, together with the degree of the splitting field and the [splitting criterion](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Galois/Group.html#Polynomial.splits_map_iff_lcm_natDegree_dvd_finrank) over finite extensions.

**Layer 2 is partial.** Sections 2.1–2.3 are complete. The one difference from the README is that the [order of a power](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Order/Pow.html#Polynomial.order_pow) is stated for radical nonunit polynomials. In 2.4, the minimal-polynomial and order characterizations are proved; the constant-term characterization is not.

**Layer 3 is partial.** Section 3.1 is complete. In 3.2, the power-sum criterion, both forms of Hermite's criterion and Corollary 7.5 are proved; the additive-character criterion is not. Section 3.3 has not been started.

**Layers 4 and 5 are untouched.** Neither `q`-polynomials, Warning's second theorem nor the norm form has been defined or proved.

## The frontier

- **The additive-character criterion** (3.2, Lidl–Niederreiter Theorem 7.7) — `f` permutes `𝔽_q` exactly when `∑_c ψ(f(c)) = 0` for every nontrivial additive character `ψ`. This is the last result of 3.2.
- **Special classes of permutation polynomials** (3.3) — monomials (`X^k` exactly when `gcd(k, q − 1) = 1`), the family through `X^s`, the binomial family `X^((q+1)/2) + aX`, and Dickson polynomials. Two ingredients are already in the tree: [`TauCeti.pow_left_bijective_of_coprime`](https://taucetiproject.org/docs/TauCeti/Algebra/GroupWithZero/Units/Finite.html#TauCeti.pow_left_bijective_of_coprime) for monomials and the Dickson evaluation identity [`Polynomial.dickson_one_eval_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Dickson.html#Polynomial.dickson_one_eval_add).
- **Primitivity by the constant term** (Lidl–Niederreiter, Theorem 3.18) — this is the last result of Layer 2. It needs Lemma 3.17 (`order f = h r`) first, and then the norm identity `N(α) = α^R` for the forward direction.
- **Warning's second theorem** (5.1) and **the norm form** (5.2) — 5.1 is the bound of at least `q^(n−d)` common zeros, via the parallel-subspaces lemma. 5.2 is the sharpness example at `d = n`. The Chevalley corollary is already available as "finite fields are `C₁`" ([`TauCeti.isCi_one_of_finite`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsCi/Finite.html#TauCeti.isCi_one_of_finite)).
- **Roots of linearized polynomials** (Layer 4) — nothing is defined yet. The targets: the roots of a `q`-polynomial form an `𝔽_q`-subspace, every root has multiplicity the trailing degree, and a `q`-polynomial permutes a field exactly when its only root there is `0`.
