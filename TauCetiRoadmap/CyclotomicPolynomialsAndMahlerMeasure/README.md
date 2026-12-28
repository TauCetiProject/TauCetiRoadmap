# Roadmap: cyclotomic polynomials and the Mahler measure

**Summary.** This roadmap proves the classical arithmetic of the cyclotomic polynomials `Φₙ`
over `ℤ` and of the Mahler measure in one and several variables. For odd `n > 1`,
`Φ₂ₙ(x) = Φₙ(−x)`. The discriminant of `Φₙ` is the discriminant of the `n`-th cyclotomic field,
`(−1)^{φ(n)/2} n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p−1)}` for every `n`, and the resultant of `Φₙ` with
any integer polynomial is nonnegative for `n ≥ 3`. The coefficients of `Φₙ` lie in `{−1, 0, 1}`
when `n` has at most two odd prime factors (Migotti for `n = pq`), hence when `n < 105`, while
`Φ₁₀₅` has the coefficient `−2` at `x⁷` and `x⁴¹`. Schur's theorem makes the coefficients
unbounded: for an odd number `t` of primes in which any two sum to more than the largest, `M`,
the coefficient of `x^M` in `Φ_{p₁⋯p_t}` is `1 − t`; with the coefficient `2 − t` of `x^{M−2}`,
Suzuki's theorem follows: every integer is a coefficient of some `Φₙ`.

Kronecker's theorem for polynomials, that a monic integer polynomial with all its roots on the
unit circle is a product of cyclotomic polynomials, is taken from [CurvesOverFiniteFields] 1.1.
From it the roadmap derives that an integer polynomial has Mahler measure `1` exactly when it is
`± xᵏ ∏ Φₙ`, and that an algebraic integer all of whose conjugates are real and lie in `[−2, 2]`
is `2 cos(rπ)` with `r` rational, and conversely. Finally the Mahler measure of a polynomial in
finitely many variables is defined as the exponential of the integral of `log |P|` over the unit
torus, with convergence of the integral, the iterated one-variable (Jensen) formula, the
leading-coefficient bound, multiplicativity, agreement with Mathlib in one variable, invariance
under injective renaming and under `xᵢ ↦ xᵢ^{aᵢ}`, the bound `M(P) ≥ 1` for integer `P ≠ 0`,
the coefficient bound `|a_ν| ≤ ∏ (dᵢ choose νᵢ) M(P)`, Mahler's comparison
`M(P) ≤ L(P) ≤ 2^{d₁+⋯+d_k} M(P)` with the length and Landau's inequality `M(P) ≤ ‖P‖₂`.

The roadmap rests on Mathlib's cyclotomic polynomials, cyclotomic fields with their absolute
discriminant, resultants and discriminants of polynomials, Chebyshev's lower bound for the
prime-counting function, and the one-variable Mahler measure with Kronecker's theorem for its
roots. From Tau Ceti it takes the discriminant of a power basis as a polynomial discriminant, the
kernel-checked coefficient lists of `Φₙ`, and the null set of the zeros of a polynomial for a
product of measures without atoms. The absolute value of the resultant of two cyclotomic
polynomials is owned by [HabiroCyclotomicCompletions]; Kronecker's theorem for polynomials by
[CurvesOverFiniteFields]; Lehmer's number and the lower bounds for the Mahler measure and for the
house by [ClassicalArithmeticCompletion]; the Mahler measure of an algebraic number by
[DiophantineApproximationAndTranscendence].

Layer 1 proves the rule that doubles an odd index. Layer 2 computes the discriminant of `Φₙ` and
the sign of its resultants. Layer 3 proves Migotti's theorem and its extension to two odd prime
factors and settles `n ≤ 105`. Layer 4 proves the theorems of Schur and Suzuki. Layer 5
characterizes the integer polynomials of Mahler measure one and the numbers `2 cos(rπ)`. Layer 6
builds the Mahler measure in several variables.

## Conventions

- **Cyclotomic polynomials.** `Φₙ` is Mathlib's `Polynomial.cyclotomic n R`, with `Φ₀ = 1`;
  over `ℤ` its coefficients are computed by Tau Ceti's `TauCeti.cyclotomicCoeffs`. The radical
  of `n` is `∏ p ∈ n.primeFactors, p`, which is `1` for `n = 0`.
- **Discriminants and resultants.** The discriminant is Mathlib's `Polynomial.discr`, with the
  value `1` on constants and on polynomials of degree `1`; the resultant is Mathlib's
  `Polynomial.resultant` with the default degrees, so that `Res(f, g) = ∏ g(α)` over the roots
  `α` of a monic `f`. In 2.1 the natural-number quotients `φ(n)/(p−1)`, for a prime `p ∣ n`, and
  `n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p−1)}` are exact; `φ(n)/2` is exact for `n = 0` and `n ≥ 3` and
  is the truncated value `0` for `n = 1, 2`, where `φ(n) = 1`. The cleared form of 2.1 states the
  identity without the outer division.
- **Mahler measure in one variable.** The Mahler measure of `f ∈ ℤ[X]` is Mathlib's
  `Polynomial.mahlerMeasure` of `f.map (Int.castRingHom ℂ)`:
  `|a_d| ∏ max(1, |αᵢ|)`, with `M(0) = 0`. Its logarithm is `Polynomial.logMahlerMeasure`, the
  circle average `Real.circleAverage` of `log |f|`.
- **Mahler measure in several variables.** For a finite type `σ` the torus point of
  `t : σ → ℝ` is `torusPoint t = (e^{2πi tᵢ})ᵢ`; for `σ = Fin n` it is Mathlib's `torusMap` with
  centre `0` and radii `1` at the angles `2π tᵢ`. The logarithmic Mahler measure
  `logMahlerMeasure P` of `P ∈ ℂ[xᵢ : i ∈ σ]` is the integral of `log |P(torusPoint t)|` over
  `[0, 1]^σ`, with Mathlib's junk value `log 0 = 0`, and `mahlerMeasure P` is its exponential for
  `P ≠ 0` and `0` for `P = 0`. With no variables the cube is a point and `m(c) = log |c|`. The
  degree of `P` in `xᵢ` is `MvPolynomial.degreeOf i P`; the length `L(P)` is the sum of the
  absolute values of the coefficients.
- **Conjugates.** The conjugates of an algebraic integer `β ∈ ℂ` are the complex roots of
  `minpoly ℤ β`, read as `(minpoly ℤ β).aroots ℂ`.
- **Names.** The Lean names of this roadmap are written with the prefixes `Polynomial.` and
  `MvPolynomial.` of the objects they are about. Seven of them differ from pinned names only in the
  prefix. One is about integer polynomials where Tau Ceti's name is about algebraic numbers:
  `Polynomial.mahlerMeasure_eq_one_iff` (5.2) beside `TauCeti.mahlerMeasure_eq_one_iff`. Six are
  about several variables where Mathlib's name is about one variable:
  `MvPolynomial.logMahlerMeasure`, `MvPolynomial.mahlerMeasure` and
  `MvPolynomial.mahlerMeasure_zero` (6.1), `MvPolynomial.mahlerMeasure_mul` and
  `MvPolynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure` (6.3) and
  `MvPolynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff` (6.5), beside
  `Polynomial.logMahlerMeasure`, `Polynomial.mahlerMeasure`, `Polynomial.mahlerMeasure_zero`,
  `Polynomial.mahlerMeasure_mul`, `Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure` and
  `Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`. Two of the six also stand beside Tau
  Ceti's `TauCeti.mahlerMeasure` and `TauCeti.mahlerMeasure_zero`, which are about an algebraic
  number: `TauCeti.mahlerMeasure_zero` gives the value `1` at the algebraic number `0`, while
  `MvPolynomial.mahlerMeasure_zero` gives the value `0` at the zero polynomial.
- **Proved and derived statements.** A statement marked "proved in `Suggested.lean`" carries its
  proof there, without `sorry`. A statement marked "derived in `Suggested.lean`" carries a proof
  there that rests on the admitted target or the derived statement named with it. Both kinds are
  API or corollaries, not targets.

## Layer 1: change of index

### 1.1 The rule `Φ₂ₙ(x) = Φₙ(−x)`

*Needs:* Mathlib `Polynomial.cyclotomic.roots_eq_primitiveRoots_val`,
`Polynomial.natDegree_cyclotomic`, `Polynomial.comp_neg_X_comp_neg_X`.

- **The rule `Φ₂ₙ(x) = Φₙ(−x)`** (`Polynomial.cyclotomic_two_mul_of_odd`): for odd `n > 1`,
  `Φ₂ₙ = Φₙ ∘ (−X)` over every commutative ring (Prasolov, Theorem 3.3.1, p. 90; Stewart,
  Exercise 21.9, p. 264).

*Proof route.* Over `ℂ`, `ζ ↦ −ζ` maps the primitive `n`-th roots of unity bijectively onto the
primitive `2n`-th roots, since `n` is odd. Both sides are monic of degree `φ(n) = φ(2n)`, which
is even for `n > 2`, so `Φₙ(−x)` is monic with the roots of `Φ₂ₙ`. Equality over `ℂ` descends to
`ℤ` by injectivity of `ℤ[X] → ℂ[X]` and then maps to every commutative ring.

**Checks.**
- `n = 3`: `Φ₆ = x² − x + 1 = Φ₃(−x)`.
- The identity holds coefficientwise for all odd `n` from `3` to `399`.
- Negative control: `n = 1` fails, `Φ₂ = x + 1` but `Φ₁(−x) = −x − 1`; the hypothesis `1 < n`
  carries the sign `(−1)^{φ(n)}`.
- Negative control: even `n = 2` fails, `Φ₄ = x² + 1` but `Φ₂(−x) = 1 − x`.

### Dependencies

1.1 needs only Mathlib. It is used by 3.2 and 4.4.

## Layer 2: discriminants and resultants

### 2.1 The discriminant of `Φₙ`

*Needs:* Mathlib `Polynomial.discr`, `IsCyclotomicExtension.Rat.discr`,
`IsCyclotomicExtension.Rat.isIntegralClosure_adjoin_singleton`,
`IsPrimitiveRoot.integralPowerBasis`, `IsPrimitiveRoot.minpoly_eq_cyclotomic_of_irreducible`,
`Polynomial.cyclotomic.irreducible_rat`, `NumberField.RingOfIntegers.rank`; Tau Ceti
`Algebra.discr_powerBasis_eq_minpoly_discr`.

- **Polynomial and field discriminant** (`Polynomial.discr_cyclotomic_eq_numberField_discr`): for
  `n ≥ 1` and the `n`-th cyclotomic field `K`, `Disc(Φₙ) = d_K`.
- **Discriminant of `Φₙ`** (`Polynomial.discr_cyclotomic`, derived in `Suggested.lean` from the
  field form): for every `n`,
  `Disc(Φₙ) = (−1)^{φ(n)/2} (n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p−1)})`, the quotient exact in `ℕ`
  (Prasolov, §3.3.5, p. 94).
- **Discriminant of `Φₙ`, cleared form** (`Polynomial.discr_cyclotomic_mul_prod_primeFactors`,
  derived in `Suggested.lean` from the explicit form): for every `n`,
  `Disc(Φₙ) · ∏_{p ∣ n} p^{φ(n)/(p−1)} = (−1)^{φ(n)/2} n^{φ(n)}` (Prasolov, §3.3.5, p. 94).

*Proof route.* For `n ≥ 1`, `ℤ[ζₙ]` is the ring of integers of `K`, so the integral power basis of
`ζₙ` computes `d_K`; Tau Ceti's `Algebra.discr_powerBasis_eq_minpoly_discr` turns the discriminant
of the power basis of `K` over `ℚ` into the discriminant of the minimal polynomial `Φₙ`, and the
two power bases have the same length by `NumberField.RingOfIntegers.rank`. The explicit form is
the field form with Mathlib's `IsCyclotomicExtension.Rat.discr`, which evaluates `d_K`; the
cleared form follows because the product divides `n^{φ(n)}`; `n = 0` is the constant `Φ₀ = 1`,
where both sides are `1`. Prasolov's direct route computes `∏ Φₙ'(ζ)` from
`xⁿ − 1 = Φₙ(x) g(x)` and fixes the sign by counting the nonreal roots.

**Checks.**
- `n = 3`: `−3`.
- `n = 4`: `−4`.
- `n = 5`: `125`.
- `n = 6`: `−3`.
- `n = 8`: `256`.
- `n = 12`: `144`.
- `n = 1`: degree `1`, discriminant `1`, and the formula gives `1`.
- `n = 2`: degree `1`, discriminant `1`, and the formula gives `1`.
- `n = 0`: `Φ₀ = 1`, `discr 1 = 1`, and the formula gives `(−1)⁰ · 0⁰ / 1 = 1`.
- Both forms hold for `n` from `1` to `60`.
- Negative control: without the sign, `n = 3` would give `3`.
- Negative control: without the prime product, `n = 4` would give `16` in absolute value
  instead of `4`.

### 2.2 The sign of resultants

*Needs:* Mathlib `Polynomial.resultant`, `Polynomial.resultant_eq_prod_eval`,
`Polynomial.cyclotomic.roots_eq_primitiveRoots_val`; [HabiroCyclotomicCompletions] 4.1 for the
corollary.

- **Sign of resultants with `Φₙ`** (`Polynomial.resultant_cyclotomic_nonneg`): for `n ≥ 3` and
  every `g ∈ ℤ[X]`, `Res(Φₙ, g) ≥ 0` (Prasolov, §3.3.6, p. 95, for `g = Φₘ`).

*Proof route.* Over `ℂ`, `Res(Φₙ, g) = ∏_ζ g(ζ)` over the primitive `n`-th roots, since `Φₙ` is
monic. For `n ≥ 3` none of them is real and they pair as `ζ, ζ̄` with `g(ζ̄) = conj g(ζ)`, so the
product is a product of `|g(ζ)|² ≥ 0`.

[HabiroCyclotomicCompletions] 4.1 gives, for `m > n ≥ 1`, `|Res(Φₘ, Φₙ)|` as `p^{φ(n)}` when
`m/n` is a power `pᵃ`, `a ≥ 1`, of a prime and as `1` otherwise. With 2.2 applied to `Φₘ` this
gives the signed value: for `m > n ≥ 1` with `m ≥ 3`, `Res(Φₘ, Φₙ) = |Res(Φₘ, Φₙ)|`, and
`Res(Φₙ, Φₘ) = (−1)^{φ(m)φ(n)} Res(Φₘ, Φₙ)` is the same number, since `φ(m)` is even. The one
remaining pair is `m = 2`, `n = 1`, where `Res(Φ₂, Φ₁) = Φ₁(−1) = −2` and
`Res(Φ₁, Φ₂) = Φ₂(1) = 2`. This prose corollary is the signed form of the resultant of two
cyclotomic polynomials.

**Checks.**
- `n = 3`, `g = x`: `Res = ζ ζ̄ = 1`.
- For `3 ≤ n < 40` and the `32` polynomials `g = x − a`, `|a| ≤ 3`, and `g = x² + ax + b`,
  `|a|, |b| ≤ 2`, none of the `1184` resultants is negative.
- The corollary: `Res(Φ₁₂, Φ₃) = Res(Φ₃, Φ₁₂) = 4 = 2^{φ(3)}`.
- The corollary: for `1 ≤ n < m < 80` other than `(m, n) = (2, 1)`, `Res(Φₘ, Φₙ)` and
  `Res(Φₙ, Φₘ)` are both `p^{φ(n)}` or `1`, as stated.
- Negative control for the corollary: `Res(Φ₂, Φ₁) = −2`, while `Res(Φ₁, Φ₂) = 2`.
- Negative control: `n = 2`, `g = x − 2`: `Res = g(−1) = −3`; the real root `−1` is why
  `n ≥ 3` is needed.
- Negative control: `n = 1`, `g = x − 2`: `Res = g(1) = −1`.

### Dependencies

2.1 and 2.2 are independent of each other and of the other layers. The corollary of 2.2 uses
[HabiroCyclotomicCompletions] 4.1.

## Layer 3: Migotti's theorem and the small cyclotomic polynomials

### 3.1 Migotti's theorem

*Needs:* Mathlib `Polynomial.cyclotomic_expand_eq_cyclotomic_mul`,
`Polynomial.cyclotomic_prime_mul_X_sub_one`.

- **The product formula for `Φ_{pq}`** (`Polynomial.cyclotomic_mul_mul_X_pow_sub_one`, proved in
  `Suggested.lean`): for distinct primes `p, q`,
  `Φ_{pq} (x^p − 1)(x^q − 1) = (x^{pq} − 1)(x − 1)` over every commutative ring (Stewart,
  Exercise 21.10, p. 264).
- **Migotti's theorem** (`Polynomial.coeff_cyclotomic_mul_mem`): for distinct primes `p, q`, every
  coefficient of `Φ_{pq}` lies in `{−1, 0, 1}` (Stewart, Exercise 21.10, p. 264).

*Proof route.* The product formula is `Φ_p(x^q) = Φ_{pq}(x) Φ_p(x)`, which is
`Polynomial.cyclotomic_expand_eq_cyclotomic_mul`, with `Φ_p(x)(x − 1) = x^p − 1`, which is
`Polynomial.cyclotomic_prime_mul_X_sub_one`. For the coefficients, write
`(p − 1)(q − 1) = rp + sq` with `r, s ≥ 0`; then `Φ_{pq}` is the difference `A − x^{−pq} B` of
`A = (∑_{i ≤ r} x^{ip})(∑_{j ≤ s} x^{jq})` and
`B = (∑_{r < i < q} x^{ip})(∑_{s < j < p} x^{jq})`: multiplied by `(x^p − 1)(x^q − 1)`, the
difference is `(x^{pq} − 1)(x − 1)`, because `rp + sq + p + q = pq + 1`, and the product formula
applies. Each exponent `ip + jq` with `i < q`, `j < p` arises once, so `A` and `B` have
coefficients in `{0, 1}`, and the supports of `A` and `x^{−pq} B` are disjoint.

**Checks.**
- `Φ₁₅ = x⁸ − x⁷ + x⁵ − x⁴ + x³ − x + 1`.
- `p = 3`, `q = 5`: `r = s = 1`, `A = 1 + x³ + x⁵ + x⁸` and `x^{−15} B = x + x⁴ + x⁷`.
- The product formula holds for distinct primes below `40`.
- The decomposition `Φ_{pq} = A − x^{−pq} B` holds for all primes `p < q < 30`.
- Migotti's theorem holds for all primes `p < q < 200`.
- Negative control: `p = q = 3`: the formula fails, `Φ₉ (x³ − 1)² ≠ (x⁹ − 1)(x − 1)`.

### 3.2 At most two odd prime factors

*Needs:* 1.1, 3.1; Mathlib `Polynomial.cyclotomic_expand_eq_cyclotomic`.

- **At most two odd prime factors**
  (`Polynomial.coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two`): if `n` has at most two odd
  prime factors, every coefficient of `Φₙ` lies in `{−1, 0, 1}` (Stewart, Exercises 21.9–21.11,
  p. 264).

*Proof route.* The first step is the radical rule: for `n ≥ 1` with radical `r`,
`Φₙ(x) = Φ_r(x^{n/r})` over every commutative ring (Prasolov, p. 93, from Theorem 3.3.5). It is
proved by induction on `n/r`: when `p` is a prime and `p ∣ m`,
`Polynomial.cyclotomic_expand_eq_cyclotomic` gives `Φ_{mp}(x) = Φ_m(x^p)`, and `mp` has the
radical of `m`; peel off one prime of `n/r` at a time. So the coefficients of `Φₙ` are those of
`Φ_r`, spread out. By 1.1 the factor `2` of `r` changes only signs. What remains is
`Φ₁ = x − 1`, `Φ_p = 1 + ⋯ + x^{p−1}` and `Φ_{pq}` (3.1); `n = 0` is `Φ₀ = 1`.

**Checks.**
- `n = 2·3·5 = 30`: `Φ₃₀ = Φ₁₅(−x)`.
- `n = 0`: no prime factors, `Φ₀ = 1`.
- All `2586` integers `1 ≤ n < 3000` with at most two odd prime factors pass.
- The radical rule: `n = 12`, `r = 6`: `Φ₁₂ = x⁴ − x² + 1 = Φ₆(x²)`.
- The radical rule holds for all `n` from `1` to `399`.
- Negative control for the radical rule: `n = 0` fails, `r = 1`, `n/r = 0`, and `Φ₁(x⁰)` is the
  constant `Φ₁(1) = 0`, not `Φ₀ = 1`.
- Negative control: `n = 105 = 3·5·7` has the coefficient `−2`.
- Negative control: `n = 385 = 5·7·11` has coefficients `−3` and `2`.

### 3.3 The cyclotomic polynomials below `105`

*Needs:* 3.2.

- **The cyclotomic polynomials below `105`** (`Polynomial.coeff_cyclotomic_mem_of_lt_105`, derived
  in `Suggested.lean` from 3.2): for `n < 105` every coefficient of `Φₙ` lies in `{−1, 0, 1}`
  (Stewart, Exercise 21.12, p. 264).

*Proof route.* Every `n < 105` has at most two odd prime factors, since `3·5·7 = 105`; apply 3.2.

**Checks.**
- `n = 0`: `Φ₀ = 1`.
- `n = 1`: `Φ₁ = x − 1`.
- `n = 104 = 8·13`: one odd prime factor.
- The bound holds for all `n < 105`.

### 3.4 The coefficients of `Φ₁₀₅`

*Needs:* Mathlib `Polynomial.coeff_ofCoeffList`; Tau Ceti `TauCeti.cyclotomicCoeffs`,
`TauCeti.ofCoeffList_reverse_cyclotomicCoeffs`; 3.3 for the closing remark.

- **The coefficients of `Φ₁₀₅`** (`Polynomial.coeff_cyclotomic_105`, proved in `Suggested.lean`):
  the coefficients of `x⁷` and `x⁴¹` are `−2`, and every other coefficient lies in `{−1, 0, 1}`
  (Lang, p. 281).

*Proof route.* A kernel computation of the Tau Ceti coefficient list of `Φ₁₀₅`, transported by
`TauCeti.ofCoeffList_reverse_cyclotomicCoeffs` and `Polynomial.coeff_ofCoeffList`; indices above
the degree `48` give `0`.

With 3.3, `105` is the least `n` with a coefficient of `Φₙ` outside `{−1, 0, 1}`.

**Checks.**
- `deg Φ₁₀₅ = 48`.
- The coefficients at `7` and `41` are the only ones outside `{−1, 0, 1}`.
- Palindromy: `7 + 41 = 48`.
- The index `i = 49` is beyond the degree and gives `0`, which the third conjunct covers.

### Dependencies

3.2 needs 1.1 and 3.1; 3.3 needs 3.2; 3.4 needs only the suppliers, and its closing remark 3.3.

## Layer 4: the theorems of Schur and Suzuki

### 4.1 Primes for Schur's theorem

*Needs:* Mathlib `Chebyshev.pi_ge`.

- **Primes for Schur's theorem** (`Polynomial.exists_primes_schur`): for every `t` there is a set
  of `t` primes in which the sum of any two distinct elements exceeds every element (Prasolov,
  §3.3.7, Lemma, p. 96).

*Proof route.* Any `t` primes in one interval `(2ᵏ, 2^{k+1}]` will do, since two of them sum to
more than `2^{k+1}`. If every such interval had fewer than `t` primes, then `π(2ᵏ) < kt + 1`,
contradicting Chebyshev's lower bound `π(n) ≥ (n log 2 − log(n + 1))/log n`. The cases `t ≤ 2`
are vacuous or immediate.

**Checks.**
- `t = 3`: `{17, 19, 23}` in `(16, 32]`.
- `t = 3`: `{3, 5, 7}` also works.
- `t = 13`: the interval `(64, 128]` holds the `13` primes
  `67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127`.
- `t = 0`: the empty set.
- `t = 1`: `{2}`.
- Negative control: `{3, 5, 11}` fails, `3 + 5 < 11`.

### 4.2 Truncation of `Φ_{p₁⋯p_t}`

*Needs:* Mathlib `Polynomial.cyclotomic_eq_prod_X_pow_sub_one_pow_moebius`.

- **Truncation** (`Polynomial.coeff_cyclotomic_prod_mul_one_sub_X`): if `s` is a set of an odd
  number of primes and the sum of any two distinct elements exceeds `M`, then
  `Φ_{∏ s} · (1 − x) ≡ 1 − ∑_{p ∈ s} x^p` modulo `x^{M+1}` (Bourbaki, Chapter V, §11,
  Exercise 19(b), p. A.V.165; Prasolov, §3.3.7, p. 97).

*Proof route.* For `n = ∏ s > 1` Möbius inversion writes `Φₙ = ∏_{d ∣ n} (1 − x^d)^{μ(n/d)}`
as power series, the exponents summing to `0`. Mathlib's
`Polynomial.cyclotomic_eq_prod_X_pow_sub_one_pow_moebius` states the product in the field of
rational functions over a domain, with the factors `x^d − 1`; the owned step changes the sign of
every factor, which is legitimate because the exponents sum to `0`, and passes to power series,
where each `1 − x^d` is a unit. Modulo `x^{M+1}` every `1 − x^d` with `d` a product
of at least two primes of `s` is `1`, and for odd `t` the remaining exponents are `μ(n) = −1` and
`μ(n/p) = +1`, so `Φₙ ≡ (1 − x)^{−1} ∏_{p ∈ s} (1 − x^p)`. The product is `1 − ∑ x^p` modulo
`x^{M+1}` because each cross term has degree at least `p + q > M`.

**Checks.**
- `s = {3, 5, 7}`, `M = 7`: the identity holds through `x⁷`, with `Φ₁₀₅` computed exactly.
- `s = {11, 13, 17, 19, 23}`, `M = 23`: the identity holds through `x²³`, with `Φ_{1062347}`, of
  degree `760320`, computed exactly.
- `s = {67, 71, 73, 79, 83, 89, 97}`, `M = 97`: the identity holds through `x⁹⁷`, with `Φ`
  computed modulo `x⁹⁸` from the Möbius product.
- `s = {67, 71, 73, 79, 83, 89, 97, 101, 103}`, `M = 103`: the identity holds through `x¹⁰³`,
  computed in the same way.
- `t = 1`, `s = {p}`: `Φ_p (1 − x) = 1 − x^p` exactly.
- Negative control: even `t = 4`, `s = {7, 11, 13, 17}`, `M = 17`: the coefficient of `x¹⁷` in
  `Φ_{17017} · (1 − x)` is `1`, not `−1`.

### 4.3 Schur's theorem

*Needs:* 4.2.

- **Schur's theorem** (`Polynomial.coeff_cyclotomic_prod_of_isGreatest`): if `s` is a set of `t`
  primes, `t` odd, with largest element `M` and the sum of any two distinct elements exceeding
  `M`, then the coefficients of `x^M` and `x^{M−2}` in `Φ_{∏ s}` are `1 − t` and `2 − t`
  (Bourbaki, Chapter V, §11, Exercise 19(b), p. A.V.165, for `x^M`; Prasolov, §3.3.7,
  pp. 96–97).

*Proof route.* Multiply 4.2 by `(1 − x)^{−1} = 1 + x + x² + ⋯`: the coefficient of `xᵏ` in
`Φ_{∏ s}` for `k ≤ M` is `1 − #{p ∈ s : p ≤ k}`. All `t` primes are `≤ M`, and all but the
largest, `M`, are `≤ M − 2` because odd primes differ by at least `2`. The prime `2` lies in `s`
only for `s = {2}`: for odd primes `p < q` in `s`, `2 + p ≤ q`.

**Checks.**
- `s = {3, 5, 7}`: `Φ₁₀₅` has `−2` at `x⁷` and `−1` at `x⁵`.
- `s = {11, 13, 17, 19, 23}`: `−4` at `x²³` and `−3` at `x²¹`.
- `s = {67, 71, 73, 79, 83, 89, 97}`: `−6` at `x⁹⁷` and `−5` at `x⁹⁵`.
- `s = {67, 71, 73, 79, 83, 89, 97, 101, 103}`: `−8` at `x¹⁰³` and `−7` at `x¹⁰¹`.
- `t = 1`, `s = {p}`, `p` odd: the coefficients `0` and `1` of `Φ_p` at `x^p` and `x^{p−2}`.
- `t = 1`, `s = {2}`: `M = 2`, and `Φ₂ = x + 1` has `0` at `x²` and `1` at `x⁰`.
- Negative control: `{3, 5, 11}` violates the sum hypothesis and `Φ₁₆₅` has `−1` at `x¹¹`,
  not `−2`.

### 4.4 Suzuki's theorem

*Needs:* 1.1, 4.1, 4.3.

- **Suzuki's theorem** (`Polynomial.exists_coeff_cyclotomic_eq`): every integer is a coefficient of
  some `Φₙ`, `n ≥ 1`, at an index not exceeding its degree (Prasolov, §3.3.7, pp. 96–97).
- **Unbounded coefficients** (`Polynomial.exists_lt_abs_coeff_cyclotomic`, derived in
  `Suggested.lean` from Suzuki's theorem): for every integer `B` some `Φₙ`, `n ≥ 1`, has a
  coefficient of absolute value greater than `B`.

*Proof route.* For odd `t ≥ 3`, 4.3 gives `1 − t` and `2 − t`, which cover every integer `≤ −1`.
Apply 1.1 to `n = ∏ s` odd: `Φ₂ₙ` has the coefficients `t − 1` and `t − 2` at the same indices,
which are odd, covering every integer `≥ 1`. The values `0`, `1` and `−1` occur in `Φ₄`, `Φ₁`.
For the unbounded coefficients, take `z = |B| + 1`.

**Checks.**
- `z = −2`: `Φ₁₀₅` at `x⁷`.
- `z = 2`: `Φ₂₁₀` at `x⁷`, as in the route.
- `z = 2`: also `Φ₁₆₅` at `x¹⁶`.
- `z = 0`: `Φ₄ = x² + 1` at `x¹`.
- The coefficients of all `Φₙ`, `n < 2000`, range over `−4, …, 5`.
- Unbounded coefficients, `B = 1`: `Φ₁₀₅` has the coefficient `−2`, of absolute value `2`.
- Negative control: dropping `i ≤ natDegree` makes `z = 0` trivial at every index beyond the
  degree; the bound keeps the statement about actual coefficients.

### Dependencies

4.3 needs 4.2; 4.4 needs 1.1, 4.1 and 4.3.

## Layer 5: consequences of Kronecker's theorem

### 5.1 Products of cyclotomic polynomials

*Needs:* [CurvesOverFiniteFields] 1.1; Mathlib `Polynomial.cyclotomic_mahlerMeasure_eq_one`,
`Polynomial.prod_mahlerMeasure_eq_mahlerMeasure_prod`,
`Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`.

Kronecker's theorem for polynomials is [CurvesOverFiniteFields] 1.1: a monic `f ∈ ℤ[X]` all of
whose complex roots have absolute value `1` is a product of cyclotomic polynomials, and
conversely. It is consumed here, with these hypotheses, and is not a target of this roadmap.

- **Products of cyclotomic polynomials** (`Polynomial.mahlerMeasure_map_prod_cyclotomic`, proved
  in `Suggested.lean`): the Mahler measure of a product of cyclotomic polynomials is `1`.
- **From the disc to the circle** (`Polynomial.norm_eq_one_of_mem_aroots_of_norm_le_one`, proved
  in `Suggested.lean`): if `f ∈ ℤ[X]` is monic with `f(0) ≠ 0` and all its complex roots lie in
  the closed unit disc, then all its complex roots have absolute value `1`.

*Proof route.* For the first, `M` is multiplicative
(`Polynomial.prod_mahlerMeasure_eq_mahlerMeasure_prod`) and `M(Φₙ) = 1`
(`Polynomial.cyclotomic_mahlerMeasure_eq_one`). For the second, the product of the complex roots
of the monic `f` is `± f(0)` (`Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`), a nonzero
integer, so of absolute value `≥ 1`; a root of absolute value `< 1` among roots of absolute value
`≤ 1` would make the product smaller than `1`.

With [CurvesOverFiniteFields] 1.1 the second statement gives Kronecker's theorem for the closed
disc: a monic `f ∈ ℤ[X]` with `f(0) ≠ 0` all of whose complex roots lie in the closed unit disc
is a product of cyclotomic polynomials `Φₙ`, `n ≥ 1` (Prasolov, Theorem 4.5.4(a), p. 175, for an
algebraic integer; Borwein, p. 15 and p. 43). A factor `Φ₀ = 1` is dropped from the product.

**Checks.**
- `f = Φ₁Φ₂Φ₃`: `M = 1`.
- `f = (x − 1)²`: both roots are `1`, and `f = Φ₁Φ₁`.
- `f = 1`: no roots, the empty product.
- Negative control: `x³ − x − 1` has a root `1.3247…` outside the disc and `M = 1.3247…`.
- Negative control: `f = 2x − 1`, not monic, has its root `1/2` in the disc and not on the circle.
- Negative control: `f = x(x − 1)` has `f(0) = 0` and the root `0` in the disc, not on the circle.

### 5.2 Integer polynomials of Mahler measure one

*Needs:* 5.1; Mathlib `Polynomial.leadingCoeff_le_mahlerMeasure`,
`Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots`, `Polynomial.mahlerMeasure_mul`.

- **Integer polynomials of Mahler measure one** (`Polynomial.mahlerMeasure_eq_one_iff`): a
  polynomial `f ∈ ℤ[X]` has `M(f) = 1` if and only if `f = ε xᵏ ∏ Φₙ` with `ε = ±1` and every
  `n ≥ 1` (Brunault–Zudilin, p. 8; Borwein, p. 43).

*Proof route.* By `Polynomial.leadingCoeff_le_mahlerMeasure`, `M(f) ≥ |a_d| ≥ 1`, with equality
only if `f` is `±` monic; remove the power of `x`, which has measure `1` by
`Polynomial.mahlerMeasure_mul`. The cofactor is monic with nonzero constant term, and each of its
roots has absolute value `≤ M(f) = 1` by `Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots`;
apply Kronecker's theorem for the closed disc (5.1). The converse is the multiplicativity of `M`
with the first statement of 5.1.

Remark. Kronecker's theorem for an algebraic integer of `ℂ`, that it is `0` or a root of unity
when all its conjugates lie in the closed unit disc, is Mathlib's
`Polynomial.pow_eq_one_of_mahlerMeasure_eq_one` applied to the minimal polynomial, and Tau Ceti's
`TauCeti.mahlerMeasure_eq_one_iff` is the statement for the Mahler measure of an algebraic number.
Neither is a target here.

**Checks.**
- `f = −Φ₃`: `M = 1`.
- `f = x²Φ₆`: `M = 1`.
- `f = 0`: `M = 0 ≠ 1`, and `0` is not of the form, since `ε ≠ 0`.
- `f = x(x − 1) = x¹Φ₁`: `M = 1`, the case `k = 1`.
- Negative control: `2x − 1` has `M = 2`.
- Negative control: `x³ − x − 1` has `M = 1.3247…`.

### 5.3 Kronecker's theorem for `2 cos(rπ)`

*Needs:* [CurvesOverFiniteFields] 1.1.

- **Kronecker's theorem for `2 cos(rπ)`** (`Polynomial.exists_eq_two_mul_cos_of_forall_aroots`): an
  algebraic integer `β ∈ ℂ` whose conjugates are all real and lie in `[−2, 2]` is `2 cos(rπ)` for
  some `r ∈ ℚ` (Prasolov, Theorem 4.5.4(b), p. 175).

*Proof route.* Let `d` be the degree of `β` and `g(x) = x^d f(x + 1/x)` with `f = minpoly ℤ β`.
Then `g` is monic with `g(0) = 1`, and each root `x` satisfies `x + 1/x = βᵢ ∈ [−2, 2]`, so
`|x| = 1`. By [CurvesOverFiniteFields] 1.1, `g` is a product of cyclotomic polynomials, so a root
`x` with `x + 1/x = β` is a root of unity `e^{iπr}`, and `β = 2 cos(rπ)`.

**Checks.**
- `2 cos(2π/7)`: minimal polynomial `x³ + x² − 2x − 1`, three real roots in `[−2, 2]`.
- The golden ratio `(1 + √5)/2 = 2 cos(π/5)`, with conjugate `−0.618…`.
- `β = 2`: `r = 0`.
- `β = 0`: `r = 1/2`.
- Negative control: `1 + √2 = 2.414…` lies outside `[−2, 2]`, though its other conjugate
  `−0.414…` lies inside.
- Negative control: `√5 = 2.236…` has both conjugates outside `[−2, 2]`.
- Negative control: `β = 1/2` is real and in `[−2, 2]` but not integral; `2 cos(rπ) = 1/2` is
  excluded by Niven's theorem.

### 5.4 The conjugates of `2 cos(rπ)`

*Needs:* Mathlib `Real.isIntegral_two_mul_cos_rat_mul_pi`,
`minpoly.isIntegrallyClosed_eq_field_fractions'`,
`NumberField.Embeddings.range_eval_eq_rootSet_minpoly`; 5.3 for the closing remark.

- **The conjugates of `2 cos(rπ)`** (`Polynomial.forall_aroots_minpoly_two_mul_cos`): for `r ∈ ℚ`,
  every complex conjugate of `2 cos(rπ)` is real and lies in `[−2, 2]` (Prasolov, Example,
  p. 174).

*Proof route.* With `r = a/n` and `ζ = e^{iπ/n}`, `β = 2 cos(rπ) = ζᵃ + ζ^{−a}` lies in the number
field `ℚ(ζ)` and is integral by `Real.isIntegral_two_mul_cos_rat_mul_pi`, so its minimal
polynomial over `ℤ` maps to the one over `ℚ`
(`minpoly.isIntegrallyClosed_eq_field_fractions'`). The complex roots of that polynomial are the
images of `β` under the embeddings of `ℚ(ζ)` into `ℂ`
(`NumberField.Embeddings.range_eval_eq_rootSet_minpoly`). An embedding sends `ζᵃ` to a root of
unity `ω` and `ζ^{−a}` to `ω̄`; so the conjugate is `ω + ω̄ = 2 Re ω`.

With 5.3 this characterizes the numbers `2 cos(rπ)`, `r ∈ ℚ`, as the algebraic integers all of
whose conjugates are real and lie in `[−2, 2]`.

**Checks.**
- `r = 2/9`: `x³ − 3x + 1`, roots `−1.879…, 0.347…, 1.532…`.
- `r = 3/10`: `x⁴ − 5x² + 5`, roots `±1.175…, ±1.902…`.
- `r = 1/6`: `x² − 3`.
- Negative control: `r = 1` gives `2 cos(π) = −2`, with minimal polynomial `x + 2`; the bound is
  attained, and with `|z| < 2` in place of `|z| ≤ 2` the statement would be false.

### Dependencies

5.1 and 5.3 use [CurvesOverFiniteFields] 1.1; 5.2 needs 5.1; 5.4 needs only Mathlib, and its
closing remark 5.3.

## Layer 6: the Mahler measure in several variables

### 6.1 Definition and convergence

*Needs:* Mathlib `MvPolynomial.continuous_eval`, `MeasureTheory.measurePreserving_piFinSuccAbove`,
`Polynomial.intervalIntegrable_mahlerMeasure`,
`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`,
`MeasureTheory.integrable_prod_iff`, `torusMap`; Tau Ceti
`MvPolynomial.measure_pi_setOfPred_eval_eq_zero`.

Owned definitions: `MvPolynomial.torusPoint`, `MvPolynomial.logMahlerMeasure`,
`MvPolynomial.mahlerMeasure` (Brunault–Zudilin, (3.1), p. 30). With them `Suggested.lean` proves
the comparison `MvPolynomial.torusPoint_eq_torusMap` with Mathlib's `torusMap` and three unfolding
lemmas, `MvPolynomial.torusPoint_apply`, `MvPolynomial.mahlerMeasure_of_ne_zero` and
`MvPolynomial.mahlerMeasure_zero`. The three restate the definitions and are closed by `rfl` or
one `simp`; they are kept as sanity checks of the definitions and as rewriting API, and ask
nothing of an implementer.

- **Zeros on the torus** (`MvPolynomial.volume_setOf_eval_torusPoint_eq_zero`): for `P ≠ 0` the
  set of `t : σ → ℝ` with `P(torusPoint t) = 0` is a Lebesgue null set.
- **Convergence of the Mahler integral** (`MvPolynomial.integrableOn_log_norm_eval_torusPoint`): for
  every `P`, `t ↦ log |P(torusPoint t)|` is integrable on `[0, 1]^σ` (Brunault–Zudilin,
  Proposition 3.1, p. 31).

*Proof route.* For the null set, the image of Lebesgue measure on `[0, 1)` under
`t ↦ e^{2πi t}` is a finite measure on `ℂ` without atoms, and the image of Lebesgue measure on
`[0, 1)^σ` under `torusPoint` is its product; Tau Ceti's
`MvPolynomial.measure_pi_setOfPred_eval_eq_zero` makes the zero set of `P` null for that product.
The set of all `t ∈ ℝ^σ` is the countable union of the translates of `[0, 1)^σ` by `ℤ^σ`, and
`torusPoint` is periodic. For integrability, induct on the number of variables, splitting off one
coordinate with `MeasureTheory.measurePreserving_piFinSuccAbove`. For a nonzero leading
coefficient `c` in the split variable, the slice at a torus point where `c ≠ 0` is a nonzero
one-variable polynomial, whose `log |·|` is integrable on the circle
(`Polynomial.intervalIntegrable_mahlerMeasure`) with integral `m(slice) ≥ log |c(t)|` by Jensen's
formula (`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`). With the bound
`log |P| ≤ log L(P)` from above, the induction hypothesis for `c` from below and the null set of
`c`, the criterion `MeasureTheory.integrable_prod_iff` gives integrability. The route differs from
that of Brunault–Zudilin, who treat the quasi-monic case on p. 31 and the general case with the
Newton polytope.

**Checks.**
- `torusPoint`: `t = 0` gives the point `(1, …, 1)`.
- `torusPoint`: `tᵢ = 1/2` gives the coordinate `−1`.
- `torusPoint`: `tᵢ = 1/4` gives the coordinate `i`.
- Negative control for `torusPoint`: with `e^{i t}` in place of `e^{2πi t}` the cube covers an arc
  of length `1`, and `x − 1` would get `−1.01395…` instead of `m(x − 1) = 0`.
- `logMahlerMeasure`: the constant `2` has `m(2) = log 2` in any number of variables.
- `logMahlerMeasure`: `m(x) = 0`.
- `logMahlerMeasure`: `m(0) = 0`, by the junk value `log 0 = 0`.
- Negative control for `logMahlerMeasure`: integrating over `[0, 2π]²` in the angles without
  the factor `(2π)^{−2}` would give the constant `2` the value `4π² log 2 = 27.36…`.
- `mahlerMeasure`: `M(1) = 1`.
- `mahlerMeasure`: `M(2) = 2`.
- Negative control for `mahlerMeasure`: `M(0) = 0`, although `exp m(0) = 1`; the formula
  `M(P) = exp m(P)` holds only for `P ≠ 0`.
- `P = 1 + x + y`: the integral converges and equals Smyth's value
  `m = (3√3/4π) L(χ₋₃, 2) = 0.3230659…`.
- `P = x − y`: the zero set on the torus is the diagonal, a null set, and `m = 0`.
- `P = 0`: the integrand is `log 0 = 0` and integrable.
- Negative control: the null-set statement needs `P ≠ 0`; for `P = 0` the zero set is the whole
  space.
- `σ` empty: `[0, 1]^∅` is a point of measure `1`, and `m(c) = log |c|`.

### 6.2 Jensen's formula in one variable, integrated

*Needs:* 6.1; Mathlib `MvPolynomial.optionEquivLeft`, `MeasureTheory.integral_prod`,
`MeasureTheory.Measure.pi_map_piOptionEquivProd`,
`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`.

- **The iterated formula** (`MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure`): viewing
  `P ∈ ℂ[x_none, xᵢ : i ∈ τ]` as a polynomial in `x_none`, `m(P)` is the integral over `[0, 1]^τ`
  of the one-variable logarithmic Mahler measure of the specialization at `torusPoint t`
  (Brunault–Zudilin, p. 31, in the quasi-monic case).
- **The leading coefficient bound** (`MvPolynomial.logMahlerMeasure_leadingCoeff_le`): the
  logarithmic Mahler measure of the leading coefficient of `P` in `x_none` is at most `m(P)`
  (compare Brunault–Zudilin, (8.5), p. 101, for irreducible `P`).

*Proof route.* Fubini (`MeasureTheory.integral_prod`) on
`[0, 1]^{Option τ} ≃ [0, 1] × [0, 1]^τ`, the splitting of the product measure being
`MeasureTheory.Measure.pi_map_piOptionEquivProd`, legitimate by 6.1; the inner integral is the
circle average of Mathlib's one-variable measure. Jensen's formula gives
`m(slice) = log |c(t)| + ∑ log⁺ |αⱼ(t)| ≥ log |c(t)|` wherever the leading coefficient `c` has
`c(t) ≠ 0`, which is almost everywhere by 6.1; integrating gives the bound. For `P = 0` both
sides are `0`.

**Checks.**
- `P = y + (2 + y)x`: `m(P) = log 2 = m(2 + y)`, equality in the bound.
- `P = 1 + x + y`: leading coefficient `1`, `0 ≤ 0.3230…`.
- `P = xy − 3`: leading coefficient `y`, `m(y) = 0 ≤ log 3 = m(P)`.
- Negative control: the bound fails for a coefficient other than the leading one: `1 + 3x + x²`
  has the middle coefficient `3` and `m = log 2.618… < log 3`.

### 6.3 Multiplicativity and one variable

*Needs:* 6.1; Mathlib `MvPolynomial.uniqueAlgEquiv`, `Polynomial.logMahlerMeasure`,
`Polynomial.mahlerMeasure`, `Real.circleAverage`.

- **Additivity of `m`** (`MvPolynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`):
  `m(PQ) = m(P) + m(Q)` for `PQ ≠ 0`, that is for `P, Q ≠ 0` (Brunault–Zudilin, p. 30). The name
  and the hypothesis are those of Mathlib's one-variable
  `Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`.
- **Multiplicativity of `M`** (`MvPolynomial.mahlerMeasure_mul`, derived in `Suggested.lean` from
  the additivity of `m`): `M(PQ) = M(P) M(Q)` for all `P, Q` (Brunault–Zudilin, p. 30).
- **One variable** (`MvPolynomial.logMahlerMeasure_eq_polynomial`): in one variable `m` and `M`
  are Mathlib's `Polynomial.logMahlerMeasure` and `Polynomial.mahlerMeasure` (Brunault–Zudilin,
  p. 30).

*Proof route.* `log |PQ| = log |P| + log |Q|` off the null set of 6.1, and integrate both
integrable functions. `M(PQ) = M(P) M(Q)` is this for `P, Q ≠ 0` and `0 = 0` otherwise. In one
variable `[0, 1]^σ` is `[0, 1]` and the integral is the circle average after the substitution
`θ = 2πt`.

**Checks.**
- `m((1 + x + y)(2 + x)) = m(1 + x + y) + log 2 = 1.01621…`.
- `m(2 + xy) = log 2`.
- In one variable, `m(x − 2) = log 2`.
- Negative control: `P = 0`, `Q = 2`: `m(0 · 2) = m(0) = 0` but `m(0) + m(2) = log 2`; additivity
  needs `PQ ≠ 0`, multiplicativity of `M` does not.

### 6.4 Changes of variables

*Needs:* 6.1; Mathlib `MvPolynomial.rename`, `MvPolynomial.bind₁`,
`MeasureTheory.volume_measurePreserving_piCongrLeft`, `intervalIntegral.integral_comp_mul_left`,
`Function.Periodic.intervalIntegral_add_eq`.

- **Renaming variables** (`MvPolynomial.logMahlerMeasure_rename`): an injective renaming of the
  variables does not change `m`.
- **Powers of the variables** (`MvPolynomial.logMahlerMeasure_bind₁_X_pow`): the substitution
  `xᵢ ↦ xᵢ^{aᵢ}` with every `aᵢ ≥ 1` does not change `m` (Brunault–Zudilin, p. 35).

*Proof route.* An injective renaming is a reindexing of the coordinates, which preserves the
product measure (`MeasureTheory.volume_measurePreserving_piCongrLeft`), followed by the adjunction
of variables on which the integrand does not depend; the extra coordinates integrate to `1`. For
powers, the owned step is that `∫₀¹ h(a t) dt = ∫₀¹ h(t) dt` for `h` of period `1`, integrable on
`[0, 1]`, and an integer `a ≥ 1`: substitute `u = a t`
(`intervalIntegral.integral_comp_mul_left`) and split `[0, a]` into `a` periods
(`Function.Periodic.intervalIntegral_add_eq`). Apply it coordinate by coordinate, by 6.1 and
Fubini.

**Checks.**
- `m(1 + x² + y³) = m(1 + x + y) = 0.3230…`.
- `1 + x + y` with a dummy variable `z` adjoined: the same value.
- Negative control: the non-injective renaming `x, y ↦ x` gives `1 + 2x`, with `m = log 2`, not
  `0.3230…`.
- Negative control: `aᵢ = 0` turns `1 + x + y` into `2 + y`, with `m = log 2`.

### 6.5 Coefficient bounds

*Needs:* 6.1, 6.2, 6.3, 6.4; Mathlib `MvPolynomial.degreeOf`,
`Polynomial.norm_coeff_le_choose_mul_mahlerMeasure`, `Polynomial.mahlerMeasure_le_sum_norm_coeff`,
`Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`, `ConcaveOn.le_map_integral`.

- **Coefficient bound** (`MvPolynomial.norm_coeff_le_prod_choose_mul_mahlerMeasure`): the
  coefficient of `x^ν` is at most `∏ᵢ (dᵢ choose νᵢ) · M(P)` in absolute value, `dᵢ` the degree in
  `xᵢ` (Brunault–Zudilin, proof of Proposition 3.2, p. 32).
- **Mahler's comparison with the length** (`MvPolynomial.mahlerMeasure_le_sum_norm_coeff_le`):
  `M(P) ≤ L(P) ≤ 2^{d₁ + ⋯ + d_k} M(P)` (Brunault–Zudilin, Proposition 3.2, p. 32).
- **Landau's inequality in several variables**
  (`MvPolynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`): `M(P) ≤ (∑_ν |a_ν|²)^{1/2}`
  (Brunault–Zudilin, Exercise 3.2(c) and its hint, pp. 32–33).

*Proof route.* For the coefficient bound, induct on the number of variables; a bijective renaming
brings a nonempty finite type of variables to the form `Option τ` without changing `m` (6.4) or
the two sides of the bound. Write `P = ∑ⱼ Pⱼ x_none^j`
with `d` the degree in `x_none`. At each `t`, the one-variable bound
`Polynomial.norm_coeff_le_choose_mul_mahlerMeasure` for the slice gives
`|Pⱼ(t)| ≤ (d choose j) M(slice at t)`; taking logarithms and integrating with 6.2 gives
`m(Pⱼ) ≤ log (d choose j) + m(P)` for `Pⱼ ≠ 0`. Apply the induction hypothesis to `Pⱼ`, whose
degrees are at most those of `P`, with `(d′ choose ν) ≤ (d choose ν)` for `d′ ≤ d`. Summing over
`ν` gives `L ≤ 2^{∑dᵢ} M`, and `M ≤ L` follows from `|P| ≤ L` on the torus. For Landau's
inequality, Jensen's inequality for the concave logarithm (`ConcaveOn.le_map_integral`) gives
`exp ∫ log |P|² ≤ ∫ |P|²` over the cube, off the null set of 6.1, and the owned step is
Parseval's identity on the torus, `∫ |P(torusPoint t)|² dt = ∑_ν |a_ν|²`: expand `|P|²` and
integrate each product `x^ν x̄^μ`, which gives `1` for `ν = μ` and `0` otherwise, since
`∫₀¹ e^{2πi k t} dt = 0` for an integer `k ≠ 0`. In one variable both inequalities are Mathlib's
`Polynomial.mahlerMeasure_le_sum_norm_coeff` and
`Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`, by 6.3.

With the number of monomials, `M(P) ≤ L(P) ≤ (∏ (dᵢ + 1)) H(P)` bounds the Mahler measure by the
height `H(P)`, the largest absolute value of a coefficient.

**Checks.**
- `(1 + x)²(1 + y)`: `M = 1`, and the coefficient `2` of `x` is `(2 choose 1)(1 choose 0) M = 2`,
  sharp.
- `(1 + x)²(1 + y)`: `L = 8 = 2³ M`, sharp.
- `1 + x + y`: `M = 1.3813…`, `‖P‖₂ = √3 = 1.732…`, `L = 3`, `2² M = 5.525…`.
- `1 + x + y − xy`: `m = (2/π) G = 0.5831…` with Catalan's `G`; `M = 1.7916… ≤ ‖P‖₂ = 2 ≤ L = 4`.
- Negative control: without the binomial factors, `|a_ν| ≤ M(P)` fails for `(1 + x)²`, `2 > 1`.

### 6.6 Integer polynomials

*Needs:* 6.1, 6.2, 6.4.

- **Integer polynomials** (`MvPolynomial.one_le_mahlerMeasure_map_int`): a nonzero polynomial with
  integer coefficients has `M(P) ≥ 1` (Brunault–Zudilin, Exercise 3.3, p. 35).

*Proof route.* Induct on the number of variables, bringing a nonempty finite type of variables to
the form `Option τ` by a bijective renaming (6.4), with the leading coefficient bound of 6.2:
`m(P) ≥ m(c)` with `c` the leading coefficient in one variable, a nonzero integer polynomial in
fewer variables; with no variables `c` is a nonzero integer and `m(c) = log |c| ≥ 0` (6.1).

**Checks.**
- `1 + x + y`: `m = 0.3230… ≥ 0`.
- `x − y`: `m = 0`, equality.
- `1 + x + y − xy`: `m = 0.5831…`.
- `3 + x + y + 2xy`: `m = log 3`.
- `P = 1`: `M = 1`, equality.
- Negative control: `1/2 + x/4` is not integral and has `m = log(1/2) < 0`.

### Dependencies

6.2 and 6.3 need 6.1; 6.4 needs 6.1; 6.5 needs 6.1, 6.2, 6.3 and 6.4; 6.6 needs 6.1, 6.2 and 6.4.
Layer 6 uses no other layer.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here: the rule `Φ₂ₙ(x) = Φₙ(−x)` (Layer 1); the discriminant of `Φₙ` for every `n` and the
sign of resultants with `Φₙ` (Layer 2); Migotti's theorem, the case of two odd prime factors,
`n < 105` and the coefficients of `Φ₁₀₅` (Layer 3); the primes of Schur's lemma, the truncation,
Schur's and Suzuki's theorems and the unboundedness of the coefficients (Layer 4); the Mahler
measure of a product of cyclotomic polynomials, the passage from the closed disc to the unit
circle, the integer polynomials of Mahler measure one and the characterization of `2 cos(rπ)`
(Layer 5); `torusPoint`, `logMahlerMeasure` and `mahlerMeasure` in
several variables with the theorems of Layer 6.

**Not owned here.**
- The absolute value of the resultant of two cyclotomic polynomials is
  [HabiroCyclotomicCompletions] 4.1; this roadmap adds only the sign (2.2).
- The radical rule `Φₙ(x) = Φ_r(x^{n/r})` is a step of the route of 3.2 and not a target.
- Kronecker's theorem for polynomials, that a monic integer polynomial has all its complex roots
  on the unit circle exactly when it is a product of cyclotomic polynomials, is
  [CurvesOverFiniteFields] 1.1, where it is API of the predicate for Weil polynomials at `q = 1`.
  It is consumed in 5.1 and 5.3 and, through 5.1, in 5.2. This roadmap adds the Mahler measure of
  such a product, the passage from roots in the closed disc with `f(0) ≠ 0` to roots on the
  circle, and with it the form of the theorem for the closed disc, a prose corollary in 5.1.
- Lehmer's number, Salem numbers, the smallest Pisot number `θ₀`, Dobrowolski's lower bound, the
  integrality of the Mahler measure of a monic integer polynomial, Smyth's theorem and Siegel's
  theorem are [ClassicalArithmeticCompletion] 6.5 and 6.59, 6.2, 6.48, 6.60, 6.63, 6.70 and 6.73;
  Kronecker's theorem for the Weil height is its 6.16.
- The lower bounds for the house of an algebraic integer that is not a root of unity,
  Dobrowolski's bound and the Schinzel–Zassenhaus conjecture (Dimitrov's theorem), are
  [ClassicalArithmeticCompletion] 6.49 and 6.75.
- The Mahler measure of an algebraic number, with Kronecker's and Northcott's theorems in that
  form, is [DiophantineApproximationAndTranscendence] §0.2, built on Tau Ceti's
  `TauCeti.mahlerMeasure`; Kronecker's theorem for the absolute height and in projective form is
  [HeightsAndUnits] 1.3.
- The irreducibility of `Φₙ` over `ℚ` and its Mahler measure `1` are Mathlib's.

## Exact supplier contracts

### From Mathlib

- `Polynomial.cyclotomic_expand_eq_cyclotomic`, `Polynomial.cyclotomic_expand_eq_cyclotomic_mul`,
  `Polynomial.cyclotomic_prime_mul_X_sub_one`,
  `Polynomial.cyclotomic_eq_prod_X_pow_sub_one_pow_moebius`, `Polynomial.natDegree_cyclotomic`,
  `Polynomial.cyclotomic.roots_eq_primitiveRoots_val`, `Polynomial.cyclotomic.irreducible_rat`,
  `IsPrimitiveRoot.minpoly_eq_cyclotomic_of_irreducible`, `Polynomial.comp_neg_X_comp_neg_X`,
  `Polynomial.coeff_ofCoeffList`: cyclotomic polynomials and coefficient lists (Layers 1–4).
- `Polynomial.discr`, `Polynomial.resultant`, `Polynomial.resultant_eq_prod_eval`,
  `IsCyclotomicExtension.Rat.discr`,
  `IsCyclotomicExtension.Rat.isIntegralClosure_adjoin_singleton`,
  `IsPrimitiveRoot.integralPowerBasis`, `NumberField.RingOfIntegers.rank`: discriminants and
  resultants (Layer 2).
- `Chebyshev.pi_ge`: Chebyshev's lower bound for `π(n)` (4.1).
- `Polynomial.logMahlerMeasure`, `Polynomial.mahlerMeasure`, `Real.circleAverage`,
  `Polynomial.mahlerMeasure_mul`, `Polynomial.prod_mahlerMeasure_eq_mahlerMeasure_prod`,
  `Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`,
  `Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots`,
  `Polynomial.intervalIntegrable_mahlerMeasure`, `Polynomial.leadingCoeff_le_mahlerMeasure`,
  `Polynomial.norm_coeff_le_choose_mul_mahlerMeasure`, `Polynomial.mahlerMeasure_le_sum_norm_coeff`,
  `Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`: the one-variable Mahler measure (Layers 5
  and 6).
- `Polynomial.cyclotomic_mahlerMeasure_eq_one`, `Polynomial.pow_eq_one_of_mahlerMeasure_eq_one`,
  `Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`: the Mahler measure of `Φₙ`, Kronecker's
  theorem for the roots of a polynomial of Mahler measure `1`, and the constant term of a monic
  split polynomial as the signed product of its roots (5.1, 5.2).
- `Real.isIntegral_two_mul_cos_rat_mul_pi`, `minpoly.isIntegrallyClosed_eq_field_fractions'`,
  `NumberField.Embeddings.range_eval_eq_rootSet_minpoly`: integrality of `2 cos(rπ)`, the minimal
  polynomial of an integral element over `ℤ` and `ℚ`, and its complex roots as the images under
  the embeddings of a number field (5.4).
- `MvPolynomial.optionEquivLeft`, `MvPolynomial.uniqueAlgEquiv`, `MvPolynomial.degreeOf`,
  `MvPolynomial.rename`, `MvPolynomial.bind₁`, `MvPolynomial.continuous_eval`, `torusMap`:
  polynomials in several variables and the torus (Layer 6).
- `MeasureTheory.integral_prod`, `MeasureTheory.integrable_prod_iff`,
  `MeasureTheory.measurePreserving_piFinSuccAbove`,
  `MeasureTheory.Measure.pi_map_piOptionEquivProd`,
  `MeasureTheory.volume_measurePreserving_piCongrLeft`, `intervalIntegral.integral_comp_mul_left`,
  `Function.Periodic.intervalIntegral_add_eq`, `ConcaveOn.le_map_integral`: product measures,
  Fubini and Tonelli, substitution, periodic integrands and Jensen's inequality (Layer 6).

### From Tau Ceti

- `Algebra.discr_powerBasis_eq_minpoly_discr`
  (`TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`): for a power basis of a field
  extension, the discriminant of the basis is the discriminant of the minimal polynomial of its
  generator (2.1).
- `TauCeti.cyclotomicCoeffs`, `TauCeti.ofCoeffList_reverse_cyclotomicCoeffs`
  (`TauCeti/RingTheory/Polynomial/Cyclotomic/Computable.lean`): the coefficient list of `Φₙ` over
  `ℤ`, highest degree first, computable in the kernel (3.4).
- `MvPolynomial.measure_pi_setOfPred_eval_eq_zero`
  (`TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.lean`): over a measurable integral domain,
  the zero set of a nonzero polynomial in finitely many variables is null for a product of
  `σ`-finite measures without atoms (6.1).
- `TauCeti.mahlerMeasure`, `TauCeti.mahlerMeasure_eq_one_iff`
  (`TauCeti/NumberTheory/Height/MahlerMeasure.lean`): the Mahler measure of an algebraic number
  and Kronecker's theorem for it, named in the remark of 5.2 and in *Scope*; not used by a route.

### From [HabiroCyclotomicCompletions]

- 4.1: `|Res(Φₘ, Φₙ)|` for `m > n ≥ 1`, combined with 2.2 into the signed resultant for `m ≥ 3`;
  the pair `(2, 1)` is computed directly.

### From [CurvesOverFiniteFields]

- 1.1: a monic polynomial in `ℤ[X]` has all its complex roots of absolute value `1` if and only
  if it is a product of cyclotomic polynomials. Consumed in 5.1, for the form with roots in the
  closed disc that 5.2 uses, and in 5.3.

### From [ClassicalArithmeticCompletion]

- 6.2, 6.5, 6.16, 6.48, 6.49, 6.59, 6.60, 6.63, 6.70, 6.73, 6.75: named in *Scope*, not used by
  a route.

### From [DiophantineApproximationAndTranscendence] and [HeightsAndUnits]

- §0.2 and 1.3: the Mahler measure and Kronecker's theorem for algebraic numbers and heights,
  named in *Scope*, not used by a route.

## Beyond this roadmap

- **Special values of Mahler measures**: Smyth's `m(1 + x + y) = (3√3/4π) L(χ₋₃, 2)`
  (Brunault–Zudilin, Proposition 3.4, p. 36) and the Catalan value for `1 + x + y − xy`, used here
  only as Checks, and Deninger's and Boyd's conjectures relating Mahler measures to `L`-values.
- **The Boyd–Lawton theorem**: `m(P(x, xⁿ)) → m(P(x, y))` as `n → ∞` (Brunault–Zudilin,
  Theorem 3.5, pp. 37–38).
- **Bounds for coefficients of cyclotomic polynomials**: Bateman's growth of the largest
  coefficient, flat cyclotomic polynomials and ternary cyclotomic polynomials.
- **The quantitative form of 5.3**: a totally real algebraic integer of degree `n` that is not
  `2 cos(rπ)`, `r ∈ ℚ`, has a conjugate of absolute value greater than `2 + 4^{−2n−3}` (Prasolov,
  Theorem 4.5.6(b), p. 176).

## Prior formalization

[lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this roadmap,
at commit `ee86ee8`, proves without `sorry` many targets of this roadmap in other forms, against
its own pins. It is cited as a source, not as the specification:
- POLY/Cyclotomic/Discriminant.lean: discr_cyclotomic_eq_numberField_discr, discr_cyclotomic,
  discr_cyclotomic_mul_prod_primeFactors and resultant_cyclotomic_nonneg, with signed resultants
  of two cyclotomic polynomials (resultant_cyclotomic_mul_prime_pow, resultant_cyclotomic_eq_one).
- POLY/Cyclotomic/Coefficients.lean: cyclotomic_mul_mul_X_pow_sub_one, coeff_cyclotomic_mul_mem,
  cyclotomic_two_mul_of_odd, coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two,
  coeff_cyclotomic_mem_of_lt_105, the three coefficient facts of `Φ₁₀₅`, coeff_cyclotomic_prod_eq,
  coeff_cyclotomic_prod_max'_eq, exists_primes_schur (by a different route),
  exists_coeff_cyclotomic_eq and exists_lt_abs_coeff_cyclotomic.
- POLY/Cyclotomic/CoefficientTable.lean: the coefficient table of `Φ₁₀₅` and the kernel check
  for `n < 105`.
- POLY/IntegerPolynomial/Kronecker.lean: mahlerMeasure_map_prod_cyclotomic,
  exists_eq_prod_cyclotomic_of_norm_le_one (Kronecker's theorem for the closed disc, the
  corollary of 5.1), mahlerMeasure_eq_one_iff and exists_eq_two_mul_cos_of_minpoly; the converse
  5.4 is not there.
- POLY/IntegerPolynomial/SeveralVariables.lean: torusPoint, logMahlerMeasure, mahlerMeasure, the
  null set and integrability (volume_setOf_eval_eq_zero_and_integrableOn), logMahlerMeasure_mul,
  mahlerMeasure_mul and the comparison with one variable; 6.2, 6.4, 6.5 and 6.6 are not there.

## References

Page numbers are those of the printed editions named here.

- F. Brunault and W. Zudilin, *Many Variations of Mahler Measures: A Lasting Symphony*,
  Australian Mathematical Society Lecture Series 28, Cambridge University Press, 2020. Used: p. 8;
  (3.1), p. 30; Proposition 3.1, p. 31; Proposition 3.2 and Exercise 3.2, pp. 32–33;
  Exercise 3.3, p. 35; Proposition 3.4, p. 36; Theorem 3.5, pp. 37–38; (8.5), p. 101.
- P. Borwein, *Computational Excursions in Analysis and Number Theory*, CMS Books in Mathematics,
  Springer, 2002. Used: p. 15; p. 43.
- N. Bourbaki, *Algebra II, Chapters 4–7*, Springer, 2003 (softcover printing of the 1990
  edition). Used: Chapter V, §11, Exercise 19(b), p. A.V.165.
- S. Lang, *Algebra*, revised 3rd ed., Graduate Texts in Mathematics 211, Springer, 2002. Used:
  p. 281.
- V. V. Prasolov, *Polynomials*, Algorithms and Computation in Mathematics 11, Springer, 2004.
  Used: Theorem 3.3.1, p. 90; Theorem 3.3.5, p. 93; §3.3.5, p. 94; §3.3.6, p. 95; §3.3.7,
  pp. 96–97; Example, p. 174; Theorem 4.5.4, p. 175; Theorem 4.5.6(b), p. 176.
- I. Stewart, *Galois Theory*, 4th ed., CRC Press, 2015. Used: Exercises 21.9–21.12, p. 264.

[HabiroCyclotomicCompletions]: ../HabiroCyclotomicCompletions/README.md
[ClassicalArithmeticCompletion]: ../ClassicalArithmeticCompletion/README.md
[CurvesOverFiniteFields]: ../CurvesOverFiniteFields/README.md
[DiophantineApproximationAndTranscendence]: ../DiophantineApproximationAndTranscendence/README.md
[HeightsAndUnits]: ../../Completed/HeightsAndUnits/README.md
