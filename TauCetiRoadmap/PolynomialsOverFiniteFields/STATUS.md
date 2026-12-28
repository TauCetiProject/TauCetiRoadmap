<!--tauceti-status:v1 {"roadmap":"PolynomialsOverFiniteFields","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the special classes of 3.3: monomials, the X^s family, the binomial family X^((q+1)/2) + aX, and Dickson polynomials","state":"partial"},{"id":"Layer 4","remaining":"the q-polynomial definition, the subspace of roots, equal root multiplicities and the permutation criterion","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"cd89339c21d046c4f6f5d1fc7ad707cad72e0a0e5ea67f1219f34a414287ac1d","roadmap":"PolynomialsOverFiniteFields","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: PolynomialsOverFiniteFields

This file documents the status of the PolynomialsOverFiniteFields roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: counting irreducibles (Layer 1), the order of a polynomial and primitive polynomials (Layer 2), Warning's theorems (Layer 5) and Galois groups (Layer 6). Layer 3 has all its criteria for permutation polynomials but none of the special classes. Linearized polynomials (Layer 4) have not been started.

### Named results

- **Warning's second theorem** — if polynomials in `n` variables over `𝔽_q` with total degrees summing to `d` have a common zero, they have at least `q^(n − d)` common zeros (Lidl–Niederreiter, Theorem 6.11) ([`MvPolynomial.card_pow_le_card_solutions`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/ChevalleyWarning/Second.html#MvPolynomial.card_pow_le_card_solutions)).
- **The order of the Galois group over a finite field** — for every polynomial over `𝔽_q`, separable or not, the Galois group has order equal to the least common multiple of the degrees of the distinct monic irreducible factors ([`Polynomial.natCard_gal_eq_lcm`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Galois/Group.html#Polynomial.natCard_gal_eq_lcm)).
- **Hermite's criterion** — `f` permutes `𝔽_q` exactly when it has one root and, for `1 ≤ t ≤ q − 2` with `p ∤ t`, the remainder of `f^t` modulo `X^q − X` has degree at most `q − 2` (Theorem 7.4) ([`Polynomial.isPermutationPolynomial_iff_hermite`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PermutationPolynomial.html#Polynomial.isPermutationPolynomial_iff_hermite)).
- **Primitive polynomials by their constant term** — a monic `f` of degree `m ≥ 1` is primitive exactly when `(−1)^m f(0)` has order `q − 1` and the least `r` with `X^r` congruent to a constant modulo `f` is `(q^m − 1)/(q − 1)` (Theorem 3.18) ([`Polynomial.isPrimitivePolynomial_iff_orderOf_coeff_zero`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PrimitivePolynomial/ConstantTerm.html#Polynomial.isPrimitivePolynomial_iff_orderOf_coeff_zero)).
- **The uniform asymptotics of `N_q(n)`** — `n N_q(n) / qⁿ → 1` along any filter on which `qⁿ → ∞`, covering both `q → ∞` and `n → ∞` ([`Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Asymptotics.html#Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div)).

### Notable definitions and infrastructure

- **The order of a polynomial** ([`Polynomial.order`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Order.html#Polynomial.order)) — the least `e ≥ 1` with `f ∣ X^e − 1`, identified with the multiplicative order of `X` in `K[X]/(f)`. All of Layer 2 is stated through it, including all three characterizations of primitive polynomials.
- **Permutation polynomials** ([`Polynomial.IsPermutationPolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/PermutationPolynomial.html#Polynomial.IsPermutationPolynomial)) — defined over every commutative ring. Over `𝔽_q` they are characterized by power sums, by both forms of Hermite's criterion and by [additive characters](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/PermutationPolynomial.html#Polynomial.isPermutationPolynomial_iff_sum_addChar); the character criterion holds over any finite ring.
- **The norm form** ([`Module.Basis.normForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Norm/Generic.html#Module.Basis.normForm)) — the determinant of multiplication by the universal element `∑ Xᵢ bᵢ`, a homogeneous form of degree `n` that takes the value of the norm. It gives [the sharpness of `d < n`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/ChevalleyWarning/NormForm.html#MvPolynomial.exists_isHomogeneous_eval_eq_zero_iff) in Warning's theorems, a form of degree `n` in `n` variables with only the trivial zero.

### Roadmap coverage

**Layers 1, 2, 5 and 6 are done.** Layer 1 has the density bound and the uniform asymptotics. Layer 2 has the order API, the count of irreducibles of given order, and the three characterizations of primitive polynomials. The order of a power is stated for radical nonunit bases. Layer 5 has Lemma 6.10 on parallel affine subspaces, Warning's second theorem and the norm-form sharpness example. The norm-form lemmas sit in the `Module.Basis` namespace, not under the README's `MvPolynomial` names. Layer 6 has the order of the Galois group and the degree of the splitting field. **Layer 3 is partial.** Sections 3.1 and 3.2 are complete. A search of the tree finds none of 3.3: the monomial criterion, the two Lidl–Niederreiter families and the Dickson criterion. **Layer 4 is untouched.** There is no `Polynomial.IsLinearized` and none of its three theorems.

## The frontier

- **Monomial permutation polynomials** (3.3, Theorem 7.8(ii)) — `X^k` permutes `𝔽_q` exactly when `gcd(k, q − 1) = 1`. One direction is essentially [`TauCeti.pow_left_bijective_of_coprime`](https://taucetiproject.org/docs/TauCeti/Algebra/GroupWithZero/Units/Finite.html#TauCeti.pow_left_bijective_of_coprime). The converse and the statement as a permutation polynomial remain.
- **Dickson polynomials** (3.3, Theorem 7.16) — `D_k(X, a)` with `a ≠ 0` permutes `𝔽_q` exactly when `gcd(k, q² − 1) = 1`. The evaluation identity [`Polynomial.dickson_one_eval_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Dickson.html#Polynomial.dickson_one_eval_add) is in place. The counting argument over `𝔽_{q²}` is not.
- **The two Lidl–Niederreiter families** (3.3, Theorems 7.10 and 7.11) — `X^r g(X^s)^((q−1)/s)` under the coprimality and no-root conditions, and the binomial `X^((q+1)/2) + aX` for odd `q`, which permutes exactly when `a² − 1` is a nonzero square.
- **Linearized polynomials** (Layer 4) — define `q`-polynomials, then prove three things: their roots in every extension form an `𝔽_q`-subspace, every root has multiplicity the trailing degree, and a `q`-polynomial permutes `𝔽_{q^m}` exactly when `0` is its only root there. The tree has additive-polynomial infrastructure of the kind the README draws on, such as the [subspace polynomial](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/AdditivePolynomial.html#AddSubgroup.additivePolynomial) `∏_{c ∈ V} (X − c)`.
