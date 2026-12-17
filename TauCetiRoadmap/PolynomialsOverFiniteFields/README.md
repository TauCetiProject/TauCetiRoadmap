# Roadmap: polynomials over finite fields

**Summary.** This roadmap builds the classical theory of polynomials over a finite field `𝔽_q`
beyond what Mathlib and Tau Ceti provide. The number `N_q(n)` of monic irreducible polynomials of
degree `n` satisfies `qⁿ ≤ 2n N_q(n)` for `n ≥ 1`, so that at least one monic polynomial of degree
`n` in `2n` is irreducible, and `n N_q(n) / qⁿ → 1` uniformly as `qⁿ → ∞`.

The order of a polynomial `f` (the least `e ≥ 1` with `f ∣ X^e − 1`) is built with its API: `f`
divides `X^c − 1` exactly when the order divides `c`, the order of an irreducible polynomial is the
multiplicative order of its roots, the order of a power `g^b` of an irreducible polynomial is
`ord(g) p^t` with `p^t` the least power of the characteristic that is at least `b`, and `m` times
the number of monic irreducible polynomials of degree `m` and order `e` is `φ(e)` or `0`. Primitive
polynomials (monic irreducible polynomials of degree `m` whose roots have order `q^m − 1`) are
characterized as the minimal polynomials of the generators of `𝔽_{q^m}^×`, by their order with no
irreducibility hypothesis, and by their constant term.

Permutation polynomials of `𝔽_q` are characterized by Hermite's criterion in its two forms, by
power sums of the values and by additive characters; there are none of degree `d > 1` dividing
`q − 1`. The monomial `X^k` (`k ≥ 1`) permutes `𝔽_q` exactly when `gcd(k, q − 1) = 1`, the Dickson
polynomial `D_k(X, a)` with `a ≠ 0` exactly when `gcd(k, q² − 1) = 1`, and two further families of
Lidl and Niederreiter are treated. The roots of a nonzero `q`-polynomial `L = ∑ aᵢ X^(qⁱ)` in every
extension field form an `𝔽_q`-subspace, and each root has multiplicity the trailing degree of `L`;
a `q`-polynomial permutes `𝔽_{q^m}` exactly when `0` is its only root there. Warning's second
theorem gives at least `q^(n − d)` common zeros of polynomials with a common zero and total degree
`d`, and the norm forms show that Warning's theorems fail at `d = n`. Finally, the Galois group of
every polynomial over `𝔽_q` has order the least common multiple of the degrees of its distinct
irreducible factors.

The roadmap rests on Mathlib's finite fields (the divisibility criterion
`f ∣ X^(qⁿ) − X ⟺ deg f ∣ n`, power sums over `𝔽_q`, the norm of an extension of finite fields,
Warning's first theorem, cyclotomic polynomials over finite fields, Dickson polynomials), on Tau
Ceti's monic irreducible polynomials of a given degree, power sums and the evaluation identity
`D_k(x + y, xy) = x^k + y^k` of Dickson polynomials, on the classical bounds
`qⁿ − 2 q^(n/2) ≤ n N_q(n)` of [FiniteReductiveGroups] 5.1 and `n N_q(n) ≤ qⁿ` of
[SieveMethodsAndPrimePatterns] 0.10, and on the additivity, the `𝔽_q`-linearity and the closure
under composition of `q`-polynomials, with the subspace polynomials `∏_{β ∈ U} (X − β)`, of
AdditivePolynomialsAndWoundUnipotentGroups 1.2 and 2.3.

Layer 1 proves the density bound and the uniform asymptotics for `N_q(n)`. Layer 2 builds the
order of a polynomial and characterizes primitive polynomials. Layer 3 builds permutation
polynomials. Layer 4 treats the roots of linearized polynomials and their permutation criterion.
Layer 5 proves Warning's second theorem and the sharpness example. Layer 6 computes the order of
Galois groups over finite fields.

## Conventions

- **Finite fields.** `K` is a field with `[Finite K]`, `q = Nat.card K` and `p = ringChar K`.
  Statements use `Nat.card`; three statements assume `[Fintype K]` instead: the two with a sum
  over `K` (the power-sum and the character criterion of 3.2) and the binomial family of 3.3,
  whose statement uses Mathlib's `quadraticChar`. An extension of degree `k` is a finite field `L`
  with `[Algebra K L]` and `Module.finrank K L = k`; no particular model of `𝔽_{q^k}` is fixed.
- **Counting irreducibles.** `N_q(n)` is the `ncard` of Tau Ceti's
  `Polynomial.monicIrreduciblesOfDegree K n`. It is `0` for `n = 0`, so counts are stated for
  every `n`, and identities that would divide by `n` or `m` are stated multiplied out.
- **Natural subtraction.** `q − 1`, `q − 2`, `q^m − 1` and `n − d` are subtractions in `ℕ`. For
  `q = 2` the range `1 ≤ t ≤ q − 2` of Hermite's criterion is empty; in Warning's second theorem
  `n − d = 0` when `d ≥ n`, and the bound is `1`.
- **The order of a polynomial.** `order f` is `sInf {e | 0 < e ∧ f ∣ X^e − 1}`, so it is `0` when
  there is no such `e`: for `f = 0` and, over a finite field, exactly when `f(0) = 0`. Lidl and
  Niederreiter instead set `ord(f) = ord(g)` for `f = X^h g` with `g(0) ≠ 0`; the two conventions
  agree when `f(0) ≠ 0`, the only case in which the theorems are stated.
- **Primitive polynomials.** `IsPrimitivePolynomial p` means: `p` is monic and irreducible, and
  the class of `X` in `K[X]/(p)` has multiplicative order `q^(deg p) − 1`. It is the definition
  that the statements of 2.4 use, and it is meant for finite `K`: for an infinite field
  `Nat.card K = 0`, and the condition says that the class of `X` has infinite order. Lidl and
  Niederreiter's definition through minimal polynomials of primitive elements is a theorem (2.4).
- **Permutation polynomials.** `IsPermutationPolynomial f` (over every commutative ring) means
  that `c ↦ f(c)` is a bijection of the ring; the degree of `f` is unrestricted.
- **Linearized polynomials.** `IsLinearized q L` means that every exponent in the support of `L`
  is a power of `q`; the zero polynomial is a `q`-polynomial. It is the one-variable form, on
  Mathlib's `Polynomial`, of the `p`-polynomials of AdditivePolynomialsAndWoundUnipotentGroups
  (Conventions and 1.1), with `q` in place of `p`. The theorems take `q = Nat.card K` for a finite
  field `K` below the coefficient field.
- **Several variables.** Polynomials in several variables are `MvPolynomial σ K` with `σ` finite,
  their degree is Mathlib's total degree (which is `0` for the zero polynomial), and the common
  zeros of a family indexed by a finite set are counted with `Nat.card`.
- **Proved API.** Eight statements of `Suggested.lean` are proved there and are not targets.
  They are sanity checks of the definitions and test nothing else: the three unfolding lemmas of
  `Polynomial.order`, `Polynomial.IsPermutationPolynomial` and `Polynomial.IsLinearized`, which
  hold by definition and repeat the wording of the definitions above, and the two closure lemmas
  of 3.1 and the three of 4.1, each two or three lines from the definition.

## Layer 1: the number of irreducible polynomials

### 1.1 Density

*Needs:* [FiniteReductiveGroups] 5.1; Tau Ceti `Polynomial.ncard_monicIrreduciblesOfDegree_one`.

- **Density** (`Polynomial.pow_le_two_mul_mul_ncard_monicIrreduciblesOfDegree`): for `n ≥ 1`,
  `qⁿ ≤ 2n N_q(n)`: at least one monic polynomial of degree `n` in `2n` is irreducible (von zur
  Gathen–Gerhard, Lemma 14.38, p. 409, for `qⁿ ≥ 16`).

*Route.* For `n = 1`, `N_q(1) = q` (Tau Ceti). For `n ≥ 2` the polynomial `X` has degree `1 ≠ n`,
so `N_q(n)` is the count `N*_q(n)` of [FiniteReductiveGroups] 5.1 (monic irreducible polynomials
with nonzero constant term), which gives `n N_q(n) = ∑_{d ∣ n} μ(n/d) (q^d − 1)` and
`qⁿ − 2 q^(n/2) ≤ n N_q(n)`. If `qⁿ ≥ 16` then `2 q^(n/2) ≤ qⁿ/2`, so `qⁿ ≤ 2n N_q(n)`. The
remaining cases with `n ≥ 2` are `(q, n) = (2, 2), (3, 2), (2, 3)`, where the formula gives
`n N_q(n) = 2, 6, 6` and `qⁿ = 4, 9, 8`.

**Checks.**
- `N_2(n) = 2, 1, 2, 3, 6, 9, 18, 30` for `n = 1, …, 8`; `N_3(n) = 3, 3, 8, 18, 48`;
  `N_4(n) = 4, 6, 20, 60`; `N_9(1), N_9(2) = 9, 36`.
- The density bound is an equality at `q = 2`, `n = 2`: `4 = 2 · 2 · 1`, so the constant `2`
  cannot be lowered. Among the prime powers `q ≤ 128` and `1 ≤ n ≤ 40` this is the only case of
  equality.
- Negative control: the density bound fails at `n = 0`, where `N_q(0) = 0` and `1 ≤ 0` is false;
  this is why it assumes `n ≥ 1`.

### 1.2 Uniform asymptotics

*Needs:* [FiniteReductiveGroups] 5.1; [SieveMethodsAndPrimePatterns] 0.10; Tau Ceti
`Polynomial.ncard_monicIrreduciblesOfDegree_one`.

- **Uniform asymptotics** (`Polynomial.tendsto_mul_ncard_monicIrreduciblesOfDegree_div`): along
  every sequence of finite fields `Fᵢ` and degrees `nᵢ` with `qᵢ^(nᵢ) → ∞`,
  `nᵢ N_{qᵢ}(nᵢ) / qᵢ^(nᵢ) → 1`. Both `q → ∞` with `n` fixed and `n → ∞` with `q` fixed are
  covered.
- For a fixed field, `n N_q(n) / qⁿ → 1` as `n → ∞`: the constant sequence, a prose corollary.

*Route.* For `n ≥ 1`, [SieveMethodsAndPrimePatterns] 0.10 gives `n N_q(n) ≤ qⁿ`, and for `n ≥ 2`,
[FiniteReductiveGroups] 5.1 gives `qⁿ − 2 q^(n/2) ≤ n N_q(n)` (as in 1.1, `N_q(n) = N*_q(n)`). So
`|n N_q(n)/qⁿ − 1| ≤ 2 (qⁿ)^(−1/2)` for `n ≥ 2`. This bound also holds for `n = 1`, where the
ratio is `1` (Tau Ceti), and for `n = 0`, where the ratio is `0` and `qⁿ = 1`. It is a function of
`qⁿ` alone that tends to `0`.

**Checks.**
- Over the 44 prime powers `q ≤ 128` and `1 ≤ n ≤ 40`, the largest error `|n N_q(n)/qⁿ − 1|` with
  `qⁿ ≥ M` is `1/4`, `1/11`, `1/101` and `1/10201` for `M = 10, 10², 10⁴, 10⁸`, attained at
  `(q, n) = (4, 2), (11, 2), (101, 2), (101, 4)`, below the bound `2/√M`.
- `n = 1`: `N_q(1)/q = 1` exactly, so a sequence with `nᵢ = 1` and `qᵢ → ∞` converges trivially.
- Negative control: with `qᵢ^(nᵢ)` bounded (say `q = 2`, `n = 2` constantly) the ratio is the
  constant `1/2`, so the hypothesis `qⁿ → ∞` cannot be dropped.

### Dependencies

[FiniteReductiveGroups] 5.1; [SieveMethodsAndPrimePatterns] 0.10; Tau Ceti
`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`.

## Layer 2: the order of a polynomial and primitive polynomials

### 2.1 The order of a polynomial

*Needs:* Mathlib `orderOf`, `AdjoinRoot.root`, `orderOf_dvd_iff_pow_eq_one`.

- **The definition** (`Polynomial.order`), as in *Conventions* (Lidl–Niederreiter, Definition 3.2,
  p. 84).
- **Divisibility** (`Polynomial.dvd_X_pow_sub_one_iff_order_dvd`): over every field and for every
  `f` and every `c`, `f ∣ X^c − 1 ⟺ order f ∣ c` (Lidl–Niederreiter, Lemma 3.6, p. 85).
- **The order as an order in the quotient** (`Polynomial.order_eq_orderOf_root`): `order f` is the
  multiplicative order of the class of `X` in `K[X]/(f)`, for every `f` over every field.
- **Least common multiples** (`Polynomial.order_lcm`): `order (lcm f g) = lcm(order f, order g)`
  (Lidl–Niederreiter, the remark after Theorem 3.9, p. 86; Theorem 3.9 is the case of pairwise
  coprime factors).
- **Reciprocal polynomials** (`Polynomial.order_reverse`): for `f(0) ≠ 0`,
  `order f.reverse = order f` (Lidl–Niederreiter, Theorem 3.13, p. 88).
- **Finiteness** (`Polynomial.order_eq_zero_iff`): over a finite field, `order f = 0` exactly when
  `f(0) = 0`.
- **The bound** (`Polynomial.order_le_card_pow_sub_one`): for `deg f = m ≥ 1` and `f(0) ≠ 0`,
  `order f ≤ q^m − 1` (Lidl–Niederreiter, Lemma 3.1, p. 84).
- For `f = ∏ gᵢ^(bᵢ)` with distinct irreducible `gᵢ`, `gᵢ(0) ≠ 0`, the order is
  `lcm(order gᵢ) · p^t` with `p^t` the least power of `p` that is at least `max bᵢ`: `order_lcm`
  with `Polynomial.order_pow` of 2.2 (Lidl–Niederreiter, Theorem 3.11, p. 87). A prose corollary.

*Route.* In `K[X]/(f)`, `f ∣ X^c − 1` says that the class of `X` satisfies `x^c = 1`, so the
divisibility statement and `order_eq_orderOf_root` are `orderOf_dvd_iff_pow_eq_one` and the
definition of `orderOf` as the least positive period (both `0` when there is none). Over a finite
field with `f(0) ≠ 0`, the class of `X` is a unit of the finite ring `K[X]/(f)`, which has `q^m`
elements of which `0` is not a unit, giving finiteness and the bound; if `f(0) = 0` then `X ∣ f`
and `X ∤ X^e − 1`. For least common multiples, `lcm f g ∣ X^c − 1` exactly when both divide it.
For the reciprocal, `X^e − 1` and `f` reverse together when `f(0) ≠ 0`.

**Checks.**
- `order (X + 1) = 2` over `𝔽₃`, `order (X² + X + 1) = 3` over `𝔽₂`, and `order 1 = 1`.
- `order X = 0` and `order 0 = 0`; over `ℚ`, `order (X − 2) = 0` although `2 ≠ 0`, so finiteness
  needs a finite field.
- `order ((X + 1)²) = 2` over `𝔽₂` (as `(X + 1)² = X² + 1`), not `1`: the order of a power is not
  the order of the base.
- All `2^7 − 1` nonzero polynomials of degree `≤ 6` over `𝔽₂` (and those of degree `≤ 4` over `𝔽₃`,
  `≤ 3` over `𝔽₄`, `𝔽₅`) satisfy finiteness, the bound and divisibility for `c ≤ 40`; `order_lcm`
  holds on all pairs of degree `≤ 2`, including `0` and `f(0) = 0`.
- Negative control: the bound fails for `m = 0` (`order 1 = 1 > q⁰ − 1 = 0`), which is why it
  assumes `m ≥ 1`.

### 2.2 Irreducible polynomials

*Needs:* 2.1; Mathlib `Nat.clog`, `Polynomial.X_pow_sub_one_separable_iff`.

- **Order of an irreducible polynomial** (`Polynomial.order_eq_orderOf_of_aeval_eq_zero`): for `f`
  irreducible over any field `K` and any root `α` of `f` in a nontrivial commutative `K`-algebra,
  `order f = orderOf α` (Lidl–Niederreiter, Theorem 3.3, p. 84, for roots in `𝔽_{q^m}`).
- **Divisibility** (`Polynomial.order_dvd_card_pow_sub_one`): for `f` irreducible of degree `m` over
  `𝔽_q` with `f(0) ≠ 0`, `order f ∣ q^m − 1` (Lidl–Niederreiter, Corollary 3.4, p. 84).
- **The degree from the order** (`Polynomial.natDegree_eq_orderOf_card`): for `f` irreducible with
  `f(0) ≠ 0`, `deg f` is the multiplicative order of `q` modulo `order f`, computed in
  `ZMod (order f)` (Lidl–Niederreiter, the last sentence of Theorem 3.5, p. 85).
- **Order of a power** (`Polynomial.order_pow`): for `g` irreducible with `g(0) ≠ 0` and `b ≥ 1`,
  `order (g^b) = order g · p^t` with `t = Nat.clog p b`, the least `t` with `b ≤ p^t`
  (Lidl–Niederreiter, Theorem 3.8, p. 86).

*Route.* `K[X]/(f)` is a field, so the `K`-algebra map from it that sends the class of `X` to `α`
is injective and preserves multiplicative orders; 2.1 then gives the order of `α`. Over `𝔽_q`
with `f(0) ≠ 0`, the class of `X` is a nonzero element of the field `K[X]/(f)` with `q^m` elements,
so its order `e` divides `q^m − 1`; and it lies in the subfield with `q^d` elements exactly when
`e ∣ q^d − 1`, while it generates `K[X]/(f)`, so `m` is the least such `d`, the order of `q`
modulo `e`. For powers, `X^(e p^t) − 1 = (X^e − 1)^(p^t)` and `X^e − 1` is separable for
`p ∤ e` (`Polynomial.X_pow_sub_one_separable_iff`), so `g^b ∣ X^c − 1` exactly when `e ∣ c` and
the `p`-part of `c / e` is at least `b`.

**Checks.**
- Over `𝔽₂`, `X³ + X + 1` has order `7` and `ord₇(2) = 3` is its degree; `X⁴ + X³ + X² + X + 1`
  has order `5` and `ord₅(2) = 4`.
- `X − 1` has order `1`, and `ZMod 1` is trivial, so `orderOf` there is `1`, its degree.
- `order_pow` for `b = 1, …, 5` on all irreducible `g` of degree `≤ 2` over `𝔽₂, 𝔽₃, 𝔽₄, 𝔽₅`.
- Over `𝔽₂`, `(X² + X + 1)³` has order `3 · 2² = 12` (Lidl–Niederreiter, Example 3.10, p. 87).
- Negative control: `b = 0` gives `order 1 = 1`, not `order g`, so `order_pow` assumes `b ≥ 1`.

### 2.3 Irreducible polynomials of given order

*Needs:* 2.2; Mathlib's cyclotomic polynomials `cyclotomic e K`,
`Polynomial.natDegree_of_dvd_cyclotomic_of_irreducible`,
`Polynomial.normalizedFactors_cyclotomic_card`; Tau Ceti `Polynomial.monicIrreduciblesOfDegree`.

- **Order and cyclotomic polynomials** (`Polynomial.order_eq_iff_dvd_cyclotomic`): for `f`
  irreducible and `e` coprime to `q`, `order f = e ⟺ f ∣ Φ_e`.
- **The count** (`Polynomial.natDegree_mul_ncard_order_eq`): for `m ≥ 1` and every `e`, `m` times
  the number of monic irreducible `f` of degree `m` with `f(0) ≠ 0` and order `e` is `φ(e)` if `m`
  is the multiplicative order of `q` in `ZMod e`, and `0` otherwise (Lidl–Niederreiter,
  Theorem 3.5, p. 85).

*Route.* For `p ∤ e`, the roots of `Φ_e` in an extension are the elements of order exactly `e`,
so with 2.2 an irreducible `f` has order `e` exactly when it divides `Φ_e`. Mathlib's factor count
and degree of `Φ_e` over `𝔽_q` then give `φ(e)/ord_e(q)` factors of degree `ord_e(q)`. If `p ∣ e`
there is no element of order `e` and `q` is not a unit in `ZMod e`, so its multiplicative order is
`0 ≠ m`; for `e = 0` both sides are `0` likewise.

**Checks.**
- `q = 2`, `e = 7`: two cubics of order `7` and `ord₇(2) = 3`, `3 · 2 = φ(7)`.
- `e = 1`, `m = 1`: only `X − 1`, and `1 · 1 = φ(1)`; Lidl–Niederreiter count `2` here because
  they include `X`, which the hypothesis `f(0) ≠ 0` excludes.
- The count holds for `m ≤ 6, 4, 3, 3` over `𝔽₂, 𝔽₃, 𝔽₄, 𝔽₅` and every `e < 70`, including `e`
  not coprime to `q`.
- Negative control: without `m ≥ 1`, `m = 0` and `e = p` give `0` on the left and `φ(p) ≠ 0` on the
  right, since `q` is `0` in `ZMod p` and has multiplicative order `0` there.
- Without coprimality the cyclotomic criterion fails: over `𝔽₂`, `X² + X + 1` divides `Φ₂₄` but
  has order `3`.

### 2.4 Primitive polynomials

*Needs:* 2.1, 2.2; Mathlib `minpoly`, `FiniteField.finrank_extension`,
`FiniteField.algebraMap_norm_eq_pow`.

- **The definition of Lidl and Niederreiter**
  (`Polynomial.isPrimitivePolynomial_iff_exists_minpoly_eq`): for a finite field `L` of degree
  `deg f` over `K`, `f` is primitive exactly when it is the minimal polynomial of an element of
  order `|L| − 1` (Lidl–Niederreiter, Definition 3.15, p. 89).
- **Characterization by the order** (`Polynomial.isPrimitivePolynomial_iff_order_eq`): `f` is
  primitive exactly when it is monic, `f(0) ≠ 0` and `order f = q^(deg f) − 1`; irreducibility
  follows (Lidl–Niederreiter, Theorem 3.16, p. 89). With the convention for `order` of this
  roadmap the condition `f(0) ≠ 0` follows from the other two (`order f = 0` when `f(0) = 0`,
  while `q^m − 1 ≥ 1` for `m ≥ 1` and `order 1 = 1` for `m = 0`); it is kept for agreement with
  the source, whose convention needs it.
- **Characterization by the constant term**
  (`Polynomial.isPrimitivePolynomial_iff_orderOf_coeff_zero`): a monic `f` of degree `m ≥ 1` is
  primitive exactly when `(−1)^m f(0)` has order `q − 1` in `K` and the least `r ≥ 1` such that
  `X^r` is congruent to a constant modulo `f` is `(q^m − 1)/(q − 1)`; and then
  `X^r ≡ (−1)^m f(0)` modulo `f` (Lidl–Niederreiter, Theorem 3.18, p. 90).
- There is a primitive polynomial of every degree `m ≥ 1`: the minimal polynomial of a generator
  of the cyclic group `L^×`, for an extension `L` of degree `m`. A prose corollary of the first
  bullet.

*Route.* The minimal polynomial of `α ∈ L` of order `|L| − 1` generates `L`, so it is irreducible
of degree `deg f`, and by 2.2 its root in `K[X]/(f)` has the order of `α`; conversely `K[X]/(f)`
embeds in `L`, both having `q^(deg f)` elements, and the image of the class of `X` is such an `α`.
For the order form, by 2.1 the class of `X` is a unit of order `q^m − 1` in `K[X]/(f)`, a ring with
`q^m` elements; so every nonzero element is a unit, `K[X]/(f)` is a field and `f` is irreducible.
For the constant term, the route is that of Lidl–Niederreiter (pp. 90–91). A first step, their
Lemma 3.17 (p. 89): if `f` has degree `≥ 1` and `f(0) ≠ 0`, `r ≥ 1` is least with `X^r ≡ a` modulo
`f` for a constant `a`, and `h` is the order of `a` in `K^×`, then `order f = h r`. Indeed, write
`order f = s r + t` with `0 ≤ t < r`; then `X^t ≡ a^(−s)`, so `t = 0` by the choice of `r`, and
`a^s = 1`, so `h ∣ s`; and `X^(h r) ≡ a^h = 1`. Write `R = (q^m − 1)/(q − 1)`. If `f` is
primitive, the class `α` of `X` in the field `K[X]/(f)` has norm `(−1)^m f(0)`, and this norm is
`α^R` (`FiniteField.algebraMap_norm_eq_pow`); so `X^R ≡ (−1)^m f(0)` modulo `f`, the element
`(−1)^m f(0)` has order `q − 1` as `α` has order `q^m − 1`, and `r ≤ R`; with Lemma 3.17,
`q^m − 1 = h r ≤ (q − 1) r`, so `r = R`. Conversely, let `(−1)^m f(0)` have order `q − 1` and
`r = R`. Then `f(0) ≠ 0`, and by Lemma 3.17 `order f = h R` with `h ∣ q − 1`, a divisor of
`q^m − 1`, so it is prime to `p`. Then `f` divides a separable `X^e − 1` and is a product
`f₁ ⋯ f_k` of distinct monic irreducible polynomials, of degrees `mᵢ`. With
`d = ∏ (q^(mᵢ) − 1) / (q − 1)^(k−1)`, each `q^(mᵢ) − 1` divides `d`, so by 2.2 each `fᵢ`, and
hence `f`, divides `X^d − 1`. If `k ≥ 2` then `1 ≤ d < R`, against the choice of `r`. So `f` is
irreducible; the norm identity gives `X^R ≡ (−1)^m f(0)`, of order `q − 1`, and Lemma 3.17 gives
`order f = (q − 1) R = q^m − 1`, so `f` is primitive by the order form.
For the existence, Mathlib's extension of degree `m`
(`FiniteField.finrank_extension`) has a cyclic group of units.

**Checks.**
- The primitive polynomials over `𝔽₂` in degrees `1, …, 6` number `1, 1, 2, 2, 6, 6`; over `𝔽₄` in
  degrees `1, 2, 3` they number `2, 4, 12`.
- `X² + X + 1` over `𝔽₂` is primitive; `X⁴ + X³ + X² + X + 1` is irreducible of order `5`, not
  `15`, so it is not primitive.
- `m = 0`: `1` is not primitive (it is not irreducible), and it fails the order form too, since
  `order 1 = 1 ≠ q⁰ − 1 = 0`.
- `X` over `𝔽₂` is not primitive, and `order X = 0 ≠ 2¹ − 1`; with Lidl–Niederreiter's order
  convention `ord X = 1 = 2¹ − 1`, which is why their Theorem 3.16 assumes `f(0) ≠ 0`.
- Negative control: the order form needs `f` monic. Over `𝔽₃`, `X² + X + 2` is primitive, of order
  `8`; `2X² + 2X + 1` is twice it, so it has order `8 = 3² − 1` and a nonzero constant term, but
  it is not monic and not primitive.
- Negative control: Theorem 3.18 needs both conditions. Over `𝔽₃`, `X² + 2 = (X + 1)(X + 2)` has
  `(−1)² f(0) = 2`, of order `2 = q − 1`, but `r = 2 ≠ 4`; and `X³ + X² + 2` has
  `r = 13 = (3³ − 1)/2`, but `(−1)³ f(0) = 1`, of order `1`, and its order is `13`, not `26`.
  Neither is primitive.
- Theorem 3.18 holds on every monic polynomial of degree `≤ 6, 4, 3, 3` over `𝔽₂, 𝔽₃, 𝔽₄, 𝔽₅`,
  and the order form on the same range, without assuming irreducibility.

### Dependencies

Mathlib `orderOf`, the quotients `K[X]/(f)`, minimal polynomials, cyclotomic polynomials over
finite fields, extensions of finite fields; Tau Ceti
`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean` (2.3).

## Layer 3: permutation polynomials

### 3.1 Definition and basic properties

*Needs:* Mathlib `Function.Bijective`, `FiniteField.roots_X_pow_card_sub_X`.

- **The definition** (`Polynomial.IsPermutationPolynomial`), as in *Conventions*.
- **Composition** (`Polynomial.IsPermutationPolynomial.comp`, proved): `f ∘ g` is a permutation
  polynomial when `f` and `g` are.
- **The identity** (`Polynomial.isPermutationPolynomial_X`, proved).
- **Degree at most one** (`Polynomial.isPermutationPolynomial_of_natDegree_le_one`): over every
  commutative ring, `aX + b` with `a` a unit is a permutation polynomial (Lidl–Niederreiter,
  Theorem 7.8(i), p. 351).
- **Reduction** (`Polynomial.isPermutationPolynomial_modByMonic_iff`): `f` permutes `𝔽_q` exactly
  when its remainder modulo `X^q − X` does (Lidl–Niederreiter, Lemma 7.2, p. 348).
- A remark: over a finite field, injectivity, surjectivity and bijectivity of `c ↦ f(c)` coincide
  (Lidl–Niederreiter, Lemma 7.1, p. 348). This is Mathlib's equivalence of injectivity,
  surjectivity and bijectivity for self-maps of a finite type.

*Route.* Composition is `Function.Bijective.comp`. For degree at most one, `c ↦ a c + b` has the
inverse `c ↦ a⁻¹ (c − b)`. For the reduction, `X^q − X` vanishes on `𝔽_q`
(`FiniteField.roots_X_pow_card_sub_X`), so `f` and its remainder define the same function.

**Checks.**
- `X^3` permutes `𝔽₅` and `X²` does not permute `𝔽₃`.
- `X^q` permutes `𝔽_q` (it is the identity as a function) although its degree is `q`, and its
  remainder is `X`.
- Negative control: over `ℤ`, `2X` has a non-unit coefficient and `c ↦ 2c` is not onto, so the
  unit hypothesis of the degree-one statement cannot be dropped.
- `2, 6, 24, 120` of the `4, 27, 256, 3125` polynomials of degree `< q` permute `𝔽_q` for
  `q = 2, 3, 4, 5`: the number is `q!`, one reduced representative per permutation.

### 3.2 Criteria

*Needs:* 3.1; Mathlib `FiniteField.sum_pow_lt_card_sub_one`, `AddChar`; Tau Ceti
`TauCeti.FiniteField.sum_pow_of_lt`.

- **Power sums** (`Polynomial.injective_iff_sum_pow`): a map `a : 𝔽_q → 𝔽_q` is injective exactly
  when `∑_c a(c)^t = 0` for `0 ≤ t ≤ q − 2` and `∑_c a(c)^(q−1) ≠ 0` (Lidl–Niederreiter, Lemma 7.3,
  p. 349, where the last sum is required to be `−1`; the condition here is weaker).
- **Hermite's criterion** (`Polynomial.isPermutationPolynomial_iff_hermite`): `f` permutes `𝔽_q`
  exactly when `f` has exactly one root in `𝔽_q` and, for every `t` with `1 ≤ t ≤ q − 2` and
  `p ∤ t`, the remainder of `f^t` modulo `X^q − X` has degree at most `q − 2` (Lidl–Niederreiter,
  Theorem 7.4, p. 349).
- **Hermite's criterion, second form**
  (`Polynomial.isPermutationPolynomial_iff_natDegree_pow_modByMonic`): `f` permutes `𝔽_q` exactly
  when the remainder of `f^(q−1)` modulo `X^q − X` has degree `q − 1` and the same degree condition
  holds for `1 ≤ t ≤ q − 2`, `p ∤ t` (Lidl–Niederreiter, Theorem 7.6, p. 350).
- **No small degrees dividing `q − 1`**
  (`Polynomial.not_isPermutationPolynomial_of_natDegree_dvd_card_sub_one`): if `deg f > 1` divides
  `q − 1`, `f` is not a permutation polynomial (Lidl–Niederreiter, Corollary 7.5, p. 349).
- **Additive characters** (`Polynomial.isPermutationPolynomial_iff_sum_addChar`): `f` permutes
  `𝔽_q` exactly when `∑_c ψ(f(c)) = 0` for every nontrivial additive character `ψ : 𝔽_q → ℂ`
  (Lidl–Niederreiter, Theorem 7.7, p. 350).
- The condition on `t` with `p ∣ t` is implied by the condition at `t / p`, so Hermite's
  criterion over all `1 ≤ t ≤ q − 2` is an equivalent prose form.

*Route.* `∑_c c^t` is `0` for `0 ≤ t < q − 1` (Mathlib) and `−1` for `t = q − 1`, where `q − 1` of
the terms are `1`; Tau Ceti's `TauCeti.FiniteField.sum_pow_of_lt` states both cases. Write
`S_t = ∑_c a(c)^t` and let `n(b)` be the number of `c` with `a(c) = b`. By
`1 − (x − b)^(q−1) = [x = b]`, the residue of `n(b)` modulo `p` is `∑_c (1 − (a(c) − b)^(q−1))`, a
combination of `S_0, …, S_{q−1}` in which `S_{q−1}` has the coefficient `−1`. If `S_t = 0` for
`t ≤ q − 2`, every `n(b)` is congruent to the same residue `−S_{q−1}`, which is nonzero; so every
`n(b) ≥ 1`, and since the `n(b)` sum to `q` each is `1`. Conversely an injective `a` is a bijection,
and `S_t = ∑_c c^t`. For Hermite's criterion, write the remainder of `f^t` as `∑_{i<q} b_i X^i`;
then `∑_c f(c)^t = −b_{q−1}`, so the degree conditions are the power-sum conditions, and `p`-th
powers are handled by `(∑ x)^p = ∑ x^p`. The second form adds the case `t = q − 1`, which counts
the roots. Corollary 7.5 is `t = (q − 1)/d`: then `deg f^t = q − 1`. For characters, the multiset
of values of `f` is uniform exactly when its Fourier transform vanishes off the trivial character.

**Checks.**
- For `q = 2, 3, 4, 5`, on each of the `q^q` polynomials of degree `< q` the four criteria (power
  sums of the values, the two forms of Hermite's criterion, additive characters) agree with
  bijectivity, and no permutation polynomial among them has a degree `d > 1` dividing `q − 1`.
- `q = 2`: the range of `t` is empty and Hermite's criterion reduces to "exactly one root", which
  is correct on `𝔽₂`.
- A polynomial of degree `≥ q`: `X⁴` over `𝔽₃` has the single root `0`, and at `t = 1` its
  remainder modulo `X³ − X` is `X²`, of degree `2 > q − 2`; it takes the values `0, 1, 1`.
- Negative control: `X²` over `𝔽₃` has the single root `0` but `t = 1` fails (`deg X² = 2 > 1`),
  and `X²` does not permute `𝔽₃`; one root alone is not enough.

### 3.3 Special classes

*Needs:* 3.1; Mathlib `quadraticChar`, the Dickson polynomials `dickson 1 a k`,
`Polynomial.map_dickson` and `FiniteField.finrank_extension` (the field `𝔽_{q²}` of the route of
the Dickson criterion); Tau Ceti `Polynomial.dickson_one_eval_add`.

- **Monomials** (`Polynomial.isPermutationPolynomial_X_pow_iff`): for `k ≥ 1`, `X^k` permutes `𝔽_q`
  exactly when `gcd(k, q − 1) = 1` (Lidl–Niederreiter, Theorem 7.8(ii), p. 351).
- **A family through `X^s`** (`Polynomial.isPermutationPolynomial_X_pow_mul_comp_pow`): if `r ≥ 1`
  is coprime to `q − 1`, `s ∣ q − 1`, and `g(X^s)` has no nonzero root in `𝔽_q`, then
  `X^r g(X^s)^((q−1)/s)` permutes `𝔽_q` (Lidl–Niederreiter, Theorem 7.10, p. 351).
- **A binomial family** (`Polynomial.isPermutationPolynomial_X_pow_add_C_mul_X_iff`): for odd `q`,
  `X^((q+1)/2) + aX` permutes `𝔽_q` exactly when `a² − 1` is a nonzero square, that is,
  `quadraticChar K (a² − 1) = 1` (Lidl–Niederreiter, Theorem 7.11, p. 352).
- **Dickson polynomials** (`Polynomial.isPermutationPolynomial_dickson_iff`): for `a ≠ 0` and
  every `k`, the Dickson polynomial `D_k(X, a)` (Mathlib's `dickson 1 a k`) permutes `𝔽_q` exactly
  when `gcd(k, q² − 1) = 1` (Lidl–Niederreiter, Theorem 7.16, p. 356).

*Route.* Monomials: `𝔽_q^×` is cyclic of order `q − 1`. Theorem 7.10, by a direct route
(Lidl–Niederreiter verify Hermite's criterion): for `x ≠ 0` the factor
`u(x) = g(x^s)^((q−1)/s)` is an `s`-th root of unity that depends only on `x^s`, and
`f(x)^s = (x^s)^r`; as `y ↦ y^r` is injective on `𝔽_q^×`, `f(x) = f(x′)` gives `x^s = x′^s`, then
`u(x) = u(x′)`, then `x^r = x′^r` and `x = x′`; and `f(0) = 0 ≠ f(x)`. Theorem 7.11: compare
`x^((q−1)/2) = ±1` on squares and non-squares. Dickson polynomials: by Tau Ceti's evaluation
identity, `D_k(y + a/y, a) = y^k + (a/y)^k` for `y ≠ 0` in `𝔽_{q²}`; every `x ∈ 𝔽_q` is `y + a/y`
for some `y` in `𝔽_q^×` or among the elements of `𝔽_{q²}^×` with `y^(q+1) = a`, and both sets lie
in the cyclic group `𝔽_{q²}^×` of order `q² − 1`; a counting argument on the two sets gives both
directions.

**Checks.**
- `X³` permutes `𝔽₅` (`gcd(3, 4) = 1`) and `𝔽₂`, `𝔽₈`; `X³` does not permute `𝔽₇`.
- `D_k(X, a)` for every `a ≠ 0` and `k < 40` over `𝔽_q`, `q ∈ {2, 3, 4, 5, 7, 8, 9}`, agrees with
  the criterion; for `k = 0`, `D₀ = 2` is never a permutation polynomial and
  `gcd(0, q² − 1) = q² − 1 ≠ 1`.
- Theorem 7.11 for every `a` over `𝔽₃, 𝔽₅, 𝔽₇, 𝔽₉`.
- Negative control: `a = 0` in the Dickson criterion fails: `D_k(X, 0) = X^k`, and `X³` permutes
  `𝔽₂` while `gcd(3, 2² − 1) = 3`.
- Negative control: `k = 0` in the monomial criterion fails for `q = 2` (`gcd(0, 1) = 1` but
  `X⁰ = 1` is constant), and `r = 0` in Theorem 7.10 fails for `q = 2`, `s = 1`, `g = 1`.

### Dependencies

Mathlib power sums over finite fields, additive characters, quadratic characters, Dickson
polynomials; Tau Ceti `TauCeti/FieldTheory/Finite/PowerSums.lean` (3.2) and
`TauCeti/RingTheory/Polynomial/Dickson.lean` (3.3).

## Layer 4: linearized polynomials

### 4.1 `q`-polynomials

*Needs:* AdditivePolynomialsAndWoundUnipotentGroups 1.2.

- **The definition** (`Polynomial.IsLinearized`), as in *Conventions* (Lidl–Niederreiter,
  Definition 3.49, p. 108).
- **Closure** (`Polynomial.IsLinearized.add`, `Polynomial.IsLinearized.C_mul` and
  `Polynomial.isLinearized_monomial`, proved): sums, scalar multiples and the monomials
  `a X^(qⁱ)`. So the `q`-polynomials are the polynomials `∑ aᵢ X^(qⁱ)`.
- **Additivity and linearity**, consumed: for `q` a power of the prime `p` and `L` a
  `q`-polynomial over a commutative algebra `F` over a field with `q` elements,
  `L(X + Y) = L(X) + L(Y)` and `L(cX) = c L(X)` for `c ∈ 𝔽_q`, as identities of polynomials
  (Lidl–Niederreiter, (3.11) and (3.12), p. 108). This is
  AdditivePolynomialsAndWoundUnipotentGroups 1.2, where the polynomials `∑ aᵢ X^(qⁱ)` over an
  `𝔽_q`-algebra are identified with the additive polynomials that commute with the scalars of
  `𝔽_q`. Evaluating the identities gives `L(β + γ) = L(β) + L(γ)` and `L(cβ) = c L(β)` for
  `β, γ` in every commutative `F`-algebra, in particular in every extension field of a field `F`.
- **Composition**, consumed: `L(M(X))` is a `q`-polynomial when `L` and `M` are, under the same
  hypotheses. This is part of AdditivePolynomialsAndWoundUnipotentGroups 1.2, where composition of
  the polynomials `∑ aᵢ X^(qⁱ)` is the product of a twisted polynomial ring.

The consumed statements are not targets of this roadmap and have no Lean name here; 4.2 and 4.3
use them.

**Checks.**
- `X^q − X` and `X^(q²) + a X` are `q`-polynomials; `0` is one.
- Negative control: over `𝔽₁₆ ⊇ 𝔽₄`, `X²` is a `2`-polynomial but not a `4`-polynomial, and it is
  additive but not `𝔽₄`-linear: `(ω · 1)² = ω² ≠ ω · 1²` for `ω ∈ 𝔽₄ ∖ 𝔽₂`. Additivity alone is
  weaker than linearity.
- Every polynomial `a X^(q²) + b X^q + c X` over `F` is additive and `𝔽_q`-linear on `F`, for
  `(q, F) = (2, 𝔽₄), (2, 𝔽₈), (2, 𝔽₁₆), (4, 𝔽₁₆), (3, 𝔽₉)`: `64, 512, 4096, 4096, 729`
  polynomials.
- Composition: for `q = 2`, over `𝔽₄`, `(X² + X) ∘ (X² + X) = X⁴ + X`.

### 4.2 Roots

*Needs:* 4.1; AdditivePolynomialsAndWoundUnipotentGroups 1.2.

- **The roots form a subspace** (`Polynomial.IsLinearized.exists_submodule_eq_rootSet`): the roots
  in any extension field `E` of a nonzero `q`-polynomial are the elements of an `𝔽_q`-subspace of
  `E` (Lidl–Niederreiter, Theorem 3.50, p. 108). The polynomial need not be separable and `E` is
  arbitrary; for a separable `q`-polynomial and a separable closure, the subspace of roots and
  its dimension are part of AdditivePolynomialsAndWoundUnipotentGroups 2.3.
- **Equal multiplicities**
  (`Polynomial.IsLinearized.rootMultiplicity_eq_natTrailingDegree`): every root `β ∈ E` of a
  nonzero `q`-polynomial `L` has multiplicity `natTrailingDegree L` (Lidl–Niederreiter,
  Theorem 3.50, p. 108). No splitting hypothesis on `E` is needed.
- The trailing degree of a nonzero `q`-polynomial is in its support, so it is a power of `q`, and
  it is `1` exactly when the coefficient of `X` is nonzero; in a splitting field `L` has
  `deg L / natTrailingDegree L` distinct roots, a power of `q`. Prose corollaries.

*Route.* The root set is closed under addition and `𝔽_q`-scaling by the additivity and linearity of
4.1, and contains `0`. For a root `β`, substituting `Y = β` in the identity
`L(X + Y) = L(X) + L(Y)` of 4.1 gives `L(X + β) = L(X) + L(β) = L(X)` over `E`, so the
multiplicity at `β` is the multiplicity at `0`, the trailing degree.

**Checks.**
- `X^q − X` has the roots `𝔽_q`, each simple.
- `X^(q²)` has the single root `0` of multiplicity `q²`; `X^(q²) − X^q = (X^q − X)^q` has the
  roots `𝔽_q`, each of multiplicity `q`.
- For `q = 2`, over `𝔽₄`, `X⁴ + X² = (X² + X)²` has the roots `0, 1`, each of multiplicity `2`,
  its trailing degree.
- For the five pairs `(q, F)` of 4.1, the roots in `F` of each of the `63, 511, 4095, 4095, 728`
  nonzero polynomials `a X^(q²) + b X^q + c X` form an `𝔽_q`-subspace, and each root has
  multiplicity the trailing degree.
- Negative control: `X² + X + 1` over `𝔽₂` is not a `2`-polynomial and its roots in `𝔽₄` do not
  contain `0`.

### 4.3 Subspace polynomials and permutations

*Needs:* 4.1, 3.1; AdditivePolynomialsAndWoundUnipotentGroups 1.2 and 2.3.

- **Permutation criterion** (`Polynomial.IsLinearized.isPermutationPolynomial_iff`): a
  `q`-polynomial over a finite field `F ⊇ 𝔽_q` permutes `F` exactly when `0` is its only root in
  `F` (Lidl–Niederreiter, Theorem 7.9, p. 351, for `p`-polynomials over `𝔽_q`, the case where the
  field with `q` elements is the prime field).
- **Subspace polynomials**, consumed: for a finite `𝔽_q`-subspace `U` of a field `F ⊇ 𝔽_q`, the
  polynomial `∏_{β ∈ U} (X − β)` is a `q`-polynomial (Lidl–Niederreiter, Theorem 3.52, p. 110,
  at `k = 0`). This is in AdditivePolynomialsAndWoundUnipotentGroups 2.3 with 1.2: the polynomial
  of a finite-dimensional `𝔽_q`-subspace of a separable closure of `F` that is stable under the
  Galois group, as `U ⊆ F` is, has coefficients in `F`, is additive and commutes with the scalars
  of `𝔽_q`. It is not a target of this roadmap.
- For every `k`, `(∏_{β ∈ U} (X − β))^(q^k)` is a `q`-polynomial (Lidl–Niederreiter,
  Theorem 3.52, p. 110): it is the composition of the `q`-polynomial `X^(q^k)` with the subspace
  polynomial, and compositions are `q`-polynomials by 4.1. A prose corollary.

*Route.* By the additivity of 4.1 the map `β ↦ L(β)` is an additive endomorphism of the finite
group `F`, so it is bijective exactly when its kernel is `0`.

**Checks.**
- `U = 𝔽_q ⊆ 𝔽_{q^m}` gives `X^q − X`; `U = 0` gives `X`; `U` the whole of `𝔽_{q^m}` gives
  `X^(q^m) − X`.
- For the five pairs `(q, F)` of 4.1 there are `5, 16, 67, 7, 6` subspaces `U` of `F` over `𝔽_q`;
  for each, `∏_{β ∈ U} (X − β)` and its `q`-th power are `q`-polynomials.
- For the same pairs, `24, 168, 1320, 2880, 432` of the nonzero polynomials
  `a X^(q²) + b X^q + c X` permute `F`: exactly those whose only root in `F` is `0`.
- Over `𝔽₄ ⊇ 𝔽₂`, `X² + X` has the roots `0, 1` and does not permute `𝔽₄`; `X²` has only the root
  `0` and permutes `𝔽₄`.
- Negative control: `X³` over `𝔽₄` has only the root `0` but does not permute `𝔽₄`
  (`gcd(3, 3) ≠ 1`); the criterion needs a `q`-polynomial.

### Dependencies

Layer 3 (the definition of 3.1); AdditivePolynomialsAndWoundUnipotentGroups 1.2 and 2.3.

## Layer 5: Warning's theorems

### 5.1 Warning's second theorem

*Needs:* Mathlib `char_dvd_card_solutions_of_sum_lt`, `MvPolynomial.sum_eval_eq_zero`, parallel
affine subspaces.

- **Parallel affine subspaces** (`MvPolynomial.card_inter_modEq_of_parallel`): if `W₁ ∥ W₂` are
  affine subspaces of `𝔽_qⁿ` of dimension `d = ∑ deg fᵢ`, then `|W₁ ∩ S| ≡ |W₂ ∩ S|` modulo `p`,
  where `S` is the common zero set of the `fᵢ` (Lidl–Niederreiter, Lemma 6.10, p. 273, for
  `d < n`; here `d = n` is allowed, and then `W₁ = W₂` is the whole space).
- **Warning's second theorem** (`MvPolynomial.card_pow_le_card_solutions`): if `f₁, …, f_r` in `n`
  variables over `𝔽_q` have a common zero, they have at least `q^(n − d)` common zeros,
  `d = ∑ deg fᵢ` (Lidl–Niederreiter, Theorem 6.11, p. 274). No `fᵢ` need be nonzero, and for
  `d ≥ n` the statement is `1 ≤ N`.
- **Chevalley's theorem**: if `d < n` and all `fᵢ` vanish at `0`, there is a common zero other than
  `0`. From Mathlib's Warning theorem `p ∣ N` (Lidl–Niederreiter, Theorem 6.8 and Corollary 6.9,
  p. 273). A prose corollary of Mathlib's theorem; for one form of degree `1 ≤ d < n` it is the
  target "finite fields are `C₁`" of [QuadraticFormInvariantsPartII] 5.3.

*Route.* For `d ≥ n` the bound is `1 ≤ N`. Lemma 6.10 (for `W₁ ≠ W₂`, after a linear change of
coordinates `W₁ = {x_{d+1} = ⋯ = xₙ = 0}` and `W₂` a translate): the polynomial
`G = ∏_{j>d} (1 − (xⱼ − aⱼ)^(q−1)) − ∏_{j>d} (1 − xⱼ^(q−1))` is `1` on `W₂`, `−1` on `W₁` and `0`
elsewhere, so with `H = G ∏ᵢ (1 − fᵢ^(q−1))` the difference of the two counts is `∑_x H(x)`,
and `deg H < n (q − 1)`, so the sum is `0` (`MvPolynomial.sum_eval_eq_zero`). Theorem: if some
`d`-dimensional `W₁` meets the zero set `S` in a number prime to `p`, all `q^(n−d)` translates of
`W₁` meet `S` by the lemma, so `N ≥ q^(n−d)`. Otherwise every affine subspace of dimension `d`
meets `S` in a multiple of `p`. Let `k` be least such that every affine subspace of dimension `k`
meets `S` in a multiple of `p`: then `k ≤ d`, and `k ≥ 1` because a point of `S` is an affine
subspace of dimension `0` that meets `S` in one point. By the choice of `k` some affine `U` of
dimension `k − 1` has `|U ∩ S| ≢ 0`. Every affine `V ⊇ U` of dimension `k` then has
`|(V ∖ U) ∩ S| = |V ∩ S| − |U ∩ S| ≢ 0`, so it meets `S` outside `U`. There are
`(q^(n−k+1) − 1)/(q − 1)` such `V`, and the sets `V ∖ U` are disjoint, so
`N ≥ (q^(n−k+1) − 1)/(q − 1) ≥ q^(n−k) ≥ q^(n−d)` (Lidl–Niederreiter, the proof of Theorem 6.11,
p. 274).

**Checks.**
- `f = x₁ x₂` over `𝔽₂` in `n = 3` variables: `d = 2`, `N = 6 ≥ 2`.
- The empty family: `d = 0`, `N = qⁿ = q^(n − 0)`, equality.
- The zero polynomial is allowed: `f = 0` has `qⁿ` zeros and degree `0`.
- `d ≥ n`: `x₁ x₂ ⋯ xₙ − 1` over `𝔽₂` has the single zero `(1, …, 1)` and the bound `1`.
- Every polynomial with exponents `≤ 1` and total degree `≤ 2` in three variables over `𝔽₂`:
  `128` polynomials, `127` with a zero, all satisfying the theorem, `43` with `N = q^(n − d)` and
  `d < n`.
- Every polynomial of total degree `≤ 2` in two variables over `𝔽₃`: `729` polynomials, `703`
  with a zero, all satisfying the theorem, `25` with `N = q^(n − d)` and `d < n`.
- Every pair of polynomials of degree `≤ 1` in three variables over `𝔽₂`: `256` pairs, `211`
  with a common zero, all satisfying the theorem, `197` with `N = q^(n − d)` and `d < n`.
- Lemma 6.10 holds for each of these `128 + 729 + 256` systems with `d ≤ n` on all pairs of
  parallel affine subspaces of dimension `d`.
- Negative control: Lemma 6.10 fails for dimension `d − 1`: for `f = x₁x₂` over `𝔽₂`, the parallel
  lines `{(t, 0, 0)}` and `{(t, 1, 1)}` meet `S` in `2` and `1` points.

### 5.2 The norm form and the sharpness of `d < n`

*Needs:* Mathlib `Algebra.leftMulMatrix`, `Algebra.norm`, `Algebra.norm_eq_zero_iff`,
`FiniteField.finrank_extension`.

- **The norm form** (`MvPolynomial.normForm`): for a basis `b` of `L/K` indexed by `Fin n`, the
  determinant of the matrix of multiplication by `∑ Xᵢ bᵢ`, a polynomial in `n` variables over `K`.
- **Evaluation** (`MvPolynomial.eval_normForm`): its value at `x` is the norm of `∑ xᵢ bᵢ`.
- **Homogeneity** (`MvPolynomial.isHomogeneous_normForm`): it is homogeneous of degree `n`.
- **Sharpness** (`MvPolynomial.exists_isHomogeneous_eval_eq_zero_iff`): for every `n` there is a
  form of degree `n` in `n` variables over `𝔽_q` whose only zero is `0` (Lidl–Niederreiter,
  Example 6.7, pp. 272–273, for `n ≥ 1`).
- So for `n ≥ 1` there are `N = 1` zeros, not divisible by `p`, at `d = n`: Warning's first theorem
  fails for `d = n`, and the second gives only `N ≥ 1`. A prose corollary.

*Route.* The matrix entries are linear forms, so the determinant is homogeneous of degree `n`;
evaluation commutes with the determinant and gives the determinant of the multiplication matrix of
`∑ xᵢ bᵢ`, Mathlib's `Algebra.norm`. The norm of a nonzero element of a field is nonzero
(`Algebra.norm_eq_zero_iff`). For `𝔽_q` and `n ≥ 1`, take a basis of Mathlib's extension of degree
`n` (`FiniteField.finrank_extension`); for `n = 0` take the zero polynomial.

**Checks.**
- `𝔽₄/𝔽₂` with basis `1, ω`: the norm form is `x² + xy + y²`, with only the zero `(0, 0)`.
- `𝔽₉/𝔽₃` with basis `1, i`: `x² + y²`, with only the zero `(0, 0)`.
- `n = 1`: the norm form is `x₁` times the norm of `b₀`, with the single zero `0`.
- `n = 0`: the zero polynomial in no variables is homogeneous of degree `0`, and the only point
  of `Fin 0 → K` is `0`.
- For `(q, n) = (2, 1), (2, 2), (2, 3), (3, 2), (3, 3), (4, 2), (5, 2)` and a basis
  `1, g, …, g^(n−1)` of `𝔽_{q^n}/𝔽_q`, the determinant equals `y^((qⁿ − 1)/(q − 1))` at every
  `y = ∑ xᵢ bᵢ` and vanishes only at `x = 0`.
- Negative control: `x² + y²` over `𝔽₅` vanishes at `(1, 2)`; `𝔽₅[i]` is not a field
  (`−1 = 2²`), so it is not a norm form.

### Dependencies

Mathlib Chevalley–Warning, determinants and norms, extensions of finite fields.

## Layer 6: Galois groups over finite fields

### 6.1 The order of the Galois group

*Needs:* Mathlib `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`,
`IsGalois.card_aut_eq_finrank`.

- **Order of the Galois group** (`Polynomial.natCard_gal_eq_lcm`): for every `f` over `𝔽_q`, with
  distinct monic irreducible factors of degrees `d₁, …, d_r`, the splitting field has degree
  `lcm(d₁, …, d_r)` over `𝔽_q` and `Gal(f/𝔽_q)` has that order (Lang, Chapter V, Theorem 5.5,
  p. 247, for the cyclic Galois group; Prasolov, Theorem 5.4.5, p. 217; Pohst–Zassenhaus,
  (9.40), p. 128). No separability hypothesis: the splitting field depends only on the distinct
  irreducible factors.
- A remark: `Gal(f/𝔽_q)` is cyclic, generated by the Frobenius `y ↦ y^q`, which permutes the roots
  of a squarefree `f` with cycle type `(d₁, …, d_r)`. These are Mathlib's Frobenius generator of
  the Galois group of a finite extension of a finite field and the cycle type theorem of
  `TauCeti/FieldTheory/GaloisGroups/FrobeniusOrbits.lean`.

*Route.* The splitting field of `f` is that of the product `g` of its distinct irreducible factors,
a squarefree polynomial. A finite extension of `𝔽_q` of degree `n` contains a root of an irreducible
polynomial of degree `d` exactly when `d ∣ n` (Mathlib's divisibility criterion), and then that
polynomial splits there; so `g` splits in an extension of degree `n` exactly when `lcm dᵢ ∣ n`,
and its splitting field has degree `lcm dᵢ`. The Galois group of a finite Galois extension of
degree `n` has `n` elements.

**Checks.**
- `f = X³ + X + 1` over `𝔽₂`: degree `3`, group `ℤ/3`.
- `f = (X² + X + 1)(X³ + X + 1)` over `𝔽₂`: `lcm(2, 3) = 6`.
- `f = (X² + X + 1)²`: not separable, `lcm(2) = 2`, the group of `X² + X + 1`.
- `f = 0` and constants: the empty multiset, `lcm = 1`, and the splitting field is `𝔽_q`.
- Every monic `f` of degree `≤ 7, 5, 4, 3` over `𝔽₂, 𝔽₃, 𝔽₄, 𝔽₅` (squarefree or not): the
  least `n` with `X^(qⁿ) ≡ X` modulo the radical of `f` is the least common multiple.

### Dependencies

Mathlib Galois theory of finite fields.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved (eight are proved there as sanity checks of the definitions, see
*Conventions*).

Owned here: the density bound and the uniform asymptotics for `N_q(n)` (Layer 1);
`Polynomial.order` with its API, the order of irreducible polynomials and of their powers, the
count by order, and the three characterizations of primitive polynomials (Layer 2);
`Polynomial.IsPermutationPolynomial` with Hermite's criterion, the power-sum and character
criteria and the special classes including Dickson polynomials (Layer 3); for `q`-polynomials,
the subspace of roots in every extension field, the common multiplicity of the roots and the
permutation criterion (Layer 4); Warning's second theorem with Lemma 6.10 and
`MvPolynomial.normForm` (Layer 5); the order of the Galois group over a finite field (Layer 6).

**Not owned here.**
- The factorization of an irreducible polynomial of degree `m` over an extension of finite fields
  of degree `k` into `gcd(k, m)` distinct irreducible factors of degree `m / gcd(k, m)`
  (Lidl–Niederreiter, Theorem 3.46, p. 106) is not a target of this roadmap, and no route uses
  it. For the places of a function field over a finite field, the corresponding splitting law in
  a constant field extension is used in [FunctionFieldArithmetic] 5.5.
- Additive polynomials over rings, the identification of the polynomials `∑ aᵢ X^(qⁱ)` over an
  `𝔽_q`-algebra with the `𝔽_q`-linear polynomials and with a twisted polynomial ring under
  composition, and the correspondence between twisted polynomials with constant term `1` and
  Galois-stable finite-dimensional `𝔽_q`-subspaces of a separable closure belong to
  AdditivePolynomialsAndWoundUnipotentGroups (1.1, 1.2 and 2.3). Layer 4 consumes from it the
  additivity, the `𝔽_q`-linearity and the closure under composition of `q`-polynomials and the
  subspace polynomials (4.1, 4.3). `Polynomial.IsLinearized` is the one-variable form of its
  `p`-polynomials. Owned here are the statements it does not make: the subspace of roots of a
  `q`-polynomial that need not be separable, in an arbitrary extension field, the common
  multiplicity of the roots, and the permutation criterion.
- The product formula `X^(qⁿ) − X = ∏_{d ∣ n} ∏_g g` for `n ≥ 1`, over the monic irreducible `g`
  of degree `d` (Lidl–Niederreiter, Theorem 3.20, p. 91; von zur Gathen–Gerhard, Theorem 14.2,
  p. 380), is not a target of this roadmap and no route uses it. It is one step from Mathlib:
  `X^(qⁿ) − X` is monic and separable, so it is the product of its distinct monic irreducible
  factors, and these are the monic irreducible polynomials of degree dividing `n` by the
  divisibility criterion. It is a route step of [CharacterSumsOverFiniteFields] 3.2.
- Gauss's identity `∑_{d ∣ n} d N_q(d) = qⁿ` (Lidl–Niederreiter, Corollary 3.21, p. 91) is a Check
  of [CharacterSumsOverFiniteFields] 3.1; RiffleShufflesAndFiniteFieldPolynomials 2.1 proves that
  `N_q(n)` is the number of Lyndon words of length `n` on `q` letters, with the identity on its
  route. Gauss's formula for `N_q(n)` is then the Möbius form of [CombinatoricsOfWords] 4.1. Neither
  is a target here.
- The bounds `n N_q(n) ≤ qⁿ` and `qⁿ − 2 q^(n/2) ≤ n N_q(n)` (von zur Gathen–Gerhard, Lemma 14.38,
  p. 409) are stated in [FiniteReductiveGroups] 5.1, with the Möbius formula, for `n ≥ 2` and for
  the count `N*_q(n)` of monic irreducible polynomials with nonzero constant term, which is
  `N_q(n)` for `n ≥ 2` and `q − 1` for `n = 1`. The upper bound `n N_q(n) ≤ qⁿ` is also stated,
  for `N_q(n)` itself and every `n ≥ 1`, in [SieveMethodsAndPrimePatterns] 0.10 (finite-field
  irreducible counts for the vector sieve). They are not targets of this roadmap: Layer 1
  consumes them. The strict integer form `qⁿ < n N_q(n) + 2 q^⌊n/2⌋` of the lower bound (the
  strict inequality in the proof of Lemma 14.38) is not a target either, and no route uses it.
  1.1 owns the density bound.
- The number of primitive polynomials of degree `m`, `φ(q^m − 1)/m` (Lidl–Niederreiter,
  Exercise 3.20, p. 141), is not a target of this roadmap; it is the case `e = q^m − 1` of the
  count of 2.3 read with the order form of 2.4. The inequality
  `φ(q^r − 1) ≤ r · #{primitive polynomials of degree r}` is stated in
  [RemainingAndMainTermsOfSecondMoments] 8.2, which defines a primitive polynomial as an
  irreducible one with a root of order `q^r − 1`.
- Warning's first theorem and Chevalley's theorem are Mathlib (`char_dvd_card_solutions_of_sum_lt`),
  used by [PolynomialMethodInCombinatorics]; the Ax–Katz divisibility of the number of zeros by
  powers of `q` is [CrystallineCohomologyPartII] 6.6. That a form of degree `1 ≤ d < n` in `n`
  variables over a finite field has a nonzero zero ("finite fields are `C₁`") is a target of
  [QuadraticFormInvariantsPartII] 5.3, from Mathlib's theorem; its 5.4 uses norm forms of finite
  extensions as normic forms on its route, next to `MvPolynomial.normForm` of 5.2.
- Rabin's irreducibility criterion is [ComputationalNumberTheory] 0.15. Factorization algorithms
  over finite fields belong to FactorizationOfPolynomials: distinct-degree factorization is its
  1.2, Berlekamp's algorithm its Layer 2 and equal-degree splitting its Layer 3. It names the
  density bound of 1.1 and the order of a polynomial of 2.1 as borders and uses neither.
- Dickson polynomials as a family with their recursion are Mathlib's. The evaluation identity
  `D_k(x + y, xy) = x^k + y^k` over a commutative ring is in Tau Ceti; it is a target of
  [CurvesOverFiniteFields] 1.4, which uses it for Weil polynomials, and of [ArithmeticDynamics]
  6.25, which also owns the composition identity. The role of Dickson polynomials in the
  decomposition of polynomials belongs to PolynomialDecompositionAndRittTheory (its Layer 4, and
  the Dickson shapes of its Layers 5 to 7), which names the criterion of 3.3 as a border. Owned
  here is the permutation criterion of 3.3.
- The polynomial `∏_{c ∈ V} (X − c)` of a finite additive subgroup `V` of a commutative ring and its
  additivity are in Tau Ceti (`TauCeti/Algebra/Polynomial/AdditivePolynomial.lean`). That for an
  `𝔽_q`-subspace of a field it is a `q`-polynomial is consumed in 4.3 (the second bullet above).
- Dedekind's reduction theorem (the Galois group over `ℚ` contains the cycle type of a reduction
  modulo `p`) is [NumberFieldArithmetic] 3.10. That the degrees of the irreducible factors of a
  squarefree polynomial over a finite field are the orbit sizes of the Frobenius on its roots is
  Layer 5 of [Galois groups of polynomials], and is in Tau Ceti. The density of factorization
  patterns modulo primes of a polynomial over `ℤ` is 7.2 of SolvingPolynomialEquationsByRadicals.
  6.1 is the finite-field statement next to them.

## Exact supplier contracts

### From Mathlib

- `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`: an irreducible `f` divides
  `X^(qⁿ) − X` exactly when `deg f ∣ n` (6.1).
- `orderOf_dvd_iff_pow_eq_one`: `orderOf x ∣ c` exactly when `x^c = 1` (2.1).
- `Polynomial.X_pow_sub_one_separable_iff`: over a field, `X^n − 1` is separable exactly when
  `n ≠ 0` in the field (2.2).
- `Polynomial.natDegree_of_dvd_cyclotomic_of_irreducible`,
  `Polynomial.normalizedFactors_cyclotomic_card`: over a field with `q` elements and for `n`
  coprime to `q`, every irreducible factor of `Φ_n` has degree the order of `q` modulo `n`, and
  there are `φ(n)` divided by that order of them (2.3).
- `FiniteField.finrank_extension`: Mathlib's extension of degree `n` of a finite field (2.4, 3.3,
  5.2).
- `FiniteField.algebraMap_norm_eq_pow`: for an extension `K'/K` of finite fields, the norm of `x`
  is `x^((|K'| − 1)/(|K| − 1))` (2.4).
- `FiniteField.roots_X_pow_card_sub_X`: the roots of `X^q − X` are the elements of `𝔽_q`, each
  once (3.1).
- `FiniteField.sum_pow_lt_card_sub_one`: `∑_c c^t = 0` for `t < q − 1` (3.2).
- `char_dvd_card_solutions_of_sum_lt`, `MvPolynomial.sum_eval_eq_zero`: Warning's first theorem
  and the vanishing of `∑_x f(x)` for `deg f < (q − 1) n` (5.1).
- `Algebra.norm_eq_zero_iff`: the norm of a nonzero element of a domain is nonzero (5.2).
- `IsGalois.card_aut_eq_finrank`: the order of the Galois group of a finite Galois extension
  (6.1).

### From Tau Ceti

- `Polynomial.monicIrreduciblesOfDegree`, `Polynomial.finite_monicIrreduciblesOfDegree`,
  `Polynomial.ncard_monicIrreduciblesOfDegree_one`
  (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`): the set of monic irreducible polynomials
  of degree `d`, finite over a finite ring, with as many elements as the ring for `d = 1` over a
  domain (Conventions, Layer 1, 2.3).
- `TauCeti.FiniteField.sum_pow_of_lt` (`TauCeti/FieldTheory/Finite/PowerSums.lean`): over a finite
  field with `q` elements and for `m < 2 (q − 1)`, `∑_x x^m` is `−1` if `m = q − 1` and `0`
  otherwise (3.2).
- `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`): in a
  commutative ring, if `x y = a` then the Dickson polynomial `D_n(X, a)` evaluated at `x + y` is
  `xⁿ + yⁿ` (3.3; over an extension it is used after Mathlib's `Polynomial.map_dickson`).

### From [FiniteReductiveGroups]

- 5.1: the number `N*_q(n)` of monic irreducible polynomials of degree `n` over `𝔽_q` with nonzero
  constant term satisfies `n N*_q(n) = ∑_{d ∣ n} μ(n/d) (q^d − 1)`, and for `n ≥ 2` also
  `qⁿ − 2 q^(n/2) ≤ n N*_q(n) ≤ qⁿ` (1.1, 1.2).

### From [SieveMethodsAndPrimePatterns]

- 0.10 (finite-field irreducible counts for the vector sieve): for a finite field with `q`
  elements and `j ≥ 1`, the number of monic irreducible polynomials of degree `j` is at most
  `q^j / j` (1.2).

### From AdditivePolynomialsAndWoundUnipotentGroups

- 1.2: for a prime `p`, `q = pʳ` and a commutative ring `R` that is an `𝔽_q`-algebra, the
  polynomials `f ∈ R[X]` that are additive (`f(X + Y) = f(X) + f(Y)`) and satisfy
  `f(cX) = c f(X)` for every `c ∈ 𝔽_q` are exactly the `∑ aᵢ X^(qⁱ)`, and these are closed under
  composition, which corresponds to the product of the twisted polynomial ring (4.1, 4.2, 4.3).
- 2.3: for a field `L ⊇ 𝔽_q` with separable closure `L_s` and a finite-dimensional `𝔽_q`-subspace
  `V` of `L_s` that is stable under the Galois group of `L_s/L`, the polynomial
  `∏_{v ∈ V} (X − v)` has coefficients in `L` and is a constant multiple of a polynomial
  `∑ aᵢ X^(qⁱ)` with `a₀ = 1` (4.3).

## Beyond this roadmap

- **The orders of reducible polynomials in general** beyond the formula of 2.1, the recurrence
  sequences and shift registers they govern (Lidl–Niederreiter, Chapter 8), and the
  Moore determinant of Lemma 3.51.
- **The classification of permutation polynomials of small degree** (Lidl–Niederreiter,
  Table 7.1, p. 352), exceptional polynomials and Carlitz's conjecture.
- **Irreducible polynomials with prescribed coefficients**, the primitive normal basis theorem and
  self-reciprocal irreducible polynomials.
- **The Ax–Katz theorem** in its elementary form.

## Prior formalization

[lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this roadmap,
at commit `ee86ee8`, proves without `sorry` a large part of this roadmap in other forms. It is
cited as a source, not as the specification:
- POLY/FiniteField/Irreducible.lean: the limit `n N_q(n)/qⁿ → 1` for a fixed field, with the
  product formula, Gauss's identity and formula and the bound `qⁿ ≤ n N_q(n) + 2 q^⌊n/2⌋` on the
  way; the density bound `qⁿ ≤ 2n N_q(n)` and the
  uniform asymptotics of 1.2 are not there.
- POLY/FiniteField/Order.lean: the order of a polynomial with the convention of this roadmap, its
  divisibility property, the order of an irreducible polynomial as the order of a root in a field,
  the count by order, and the minimal-polynomial and order forms of primitivity; least common
  multiples, the reciprocal, the order of powers, the cyclotomic criterion and Theorem 3.18 are not
  there.
- POLY/FiniteField/PermutationPolynomial.lean: the predicate, compositions, degree one, monomials,
  Hermite's criterion and the Dickson criterion; Lemma 7.3 as a statement, Theorem 7.6, the
  character criterion and Theorems 7.10 and 7.11 are not there.
- POLY/FiniteField/Linearized.lean: `q`-polynomials, additivity and linearity, the subspace of
  roots, equal multiplicities in a splitting field, subspace polynomials (for `k = 0` and a finite
  field `F`) and the permutation criterion.
- POLY/FiniteField/ChevalleyWarning.lean: Warning's second theorem for `d < n`, and the norm form
  example for `n ≥ 1`; Lemma 6.10 is not stated there.
- POLY/Galois/Reduction.lean: the order of the Galois group of a separable polynomial over a finite
  field as the least common multiple of the degrees of its factors.

## References

Page numbers are those of the printed editions named here.

- S. Lang, *Algebra*, revised 3rd ed., Graduate Texts in Mathematics 211, Springer, 2002. Used:
  Chapter V, Theorem 5.5, p. 247.
- R. Lidl and H. Niederreiter, *Finite Fields*, 2nd ed., Encyclopedia of Mathematics and its
  Applications 20, Cambridge University Press, 1997. Used: Lemma 3.1, Definition 3.2, Theorem 3.3
  and Corollary 3.4, p. 84; Theorem 3.5 and Lemma 3.6, p. 85; Theorems 3.8 and 3.9 with the remark
  after it, p. 86; Example 3.10 and Theorem 3.11, p. 87; Theorem 3.13, p. 88; Definition 3.15,
  Theorem 3.16 and Lemma 3.17, p. 89; Theorem 3.18 with its proof, pp. 90–91; Theorem 3.20 and
  Corollary 3.21, p. 91; Theorem 3.46, p. 106; Definition 3.49 with (3.11)–(3.12) and
  Theorem 3.50, p. 108; Lemma 3.51, p. 109; Theorem 3.52, p. 110; Exercise 3.20, p. 141;
  Example 6.7, pp. 272–273; Theorem 6.8, Corollary 6.9 and Lemma 6.10, p. 273; Theorem 6.11,
  p. 274; Lemmas 7.1 and 7.2, p. 348; Lemma 7.3, Theorem 7.4 and Corollary 7.5, p. 349;
  Theorems 7.6 and 7.7, p. 350; Theorems 7.8, 7.9 and 7.10, p. 351; Theorem 7.11 and Table 7.1,
  p. 352; Theorem 7.16, p. 356.
- M. Pohst and H. Zassenhaus, *Algorithmic Algebraic Number Theory*, Cambridge University Press,
  1989. Used: (9.40), p. 128.
- V. V. Prasolov, *Polynomials*, Algorithms and Computation in Mathematics 11, Springer, 2004.
  Used: Theorem 5.4.5, p. 217.
- J. von zur Gathen and J. Gerhard, *Modern Computer Algebra*, 3rd ed., Cambridge University
  Press, 2013. Used: Theorem 14.2, p. 380; Lemma 14.38 with its proof, p. 409.

[CharacterSumsOverFiniteFields]: ../CharacterSumsOverFiniteFields/README.md
[CombinatoricsOfWords]: ../CombinatoricsOfWords/README.md
[PolynomialMethodInCombinatorics]: ../PolynomialMethodInCombinatorics/README.md
[CrystallineCohomologyPartII]: ../CrystallineCohomologyPartII/README.md
[ComputationalNumberTheory]: ../ComputationalNumberTheory/README.md
[CurvesOverFiniteFields]: ../CurvesOverFiniteFields/README.md
[ArithmeticDynamics]: ../ArithmeticDynamics/README.md
[FiniteReductiveGroups]: ../RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md
[SieveMethodsAndPrimePatterns]: ../SieveMethodsAndPrimePatterns/README.md
[QuadraticFormInvariantsPartII]: ../QuadraticFormInvariantsPartII/README.md
[RemainingAndMainTermsOfSecondMoments]: ../ShortGRH/RemainingAndMainTermsOfSecondMoments/README.md
[FunctionFieldArithmetic]: ../FunctionFieldArithmetic/README.md
[NumberFieldArithmetic]: ../../Completed/NumberFieldArithmetic/README.md
[Galois groups of polynomials]: ../../Completed/PolynomialGaloisGroups/README.md
