# Roadmap: Euler and Nörlund polynomials

**Summary.** The Euler polynomials are defined by `2e^{xt}/(eᵗ + 1) = ∑ Eₙ(x) tⁿ/n!`. They
form the Appell sequence that is to the operator `(E + 1)/2` (with `E` the shift `x ↦ x + 1`)
what the Bernoulli polynomials are to the difference quotient `(E − 1)/D`. This roadmap
gives them a complete basic API over `ℚ` and over every commutative `ℚ`-algebra:
- the generating function, the derivative, translation, the difference equation
  `Eₙ(x + 1) + Eₙ(x) = 2xⁿ` and the uniqueness it implies;
- the reflection `Eₙ(1 − x) = (−1)ⁿ Eₙ(x)`, alternating power sums, the multiplication theorems
  for odd and even factors, and the product formula;
- the Sheffer property and the failure of orthogonality.

It ties the Euler polynomials to the signed Euler numbers `Eₙ`, which satisfy `∑ Eₙ tⁿ/n! = sech t`
and `Eₙ = 2ⁿ Eₙ(1/2)`, and to the Bernoulli polynomials through
`Eₙ(x) = 2^{n+1}/(n+1) (B_{n+1}((x+1)/2) − B_{n+1}(x/2))`. From these it derives:
- the values `Eₙ(0) = −2(2^{n+1} − 1) B_{n+1}/(n+1)` and `Bₙ(1/4)`;
- for `n ≥ 1` and `0 ≤ x ≤ 1`, the Fourier series of `E_{2n}(x)` and `E_{2n−1}(x)`;
- for `n ≥ 1`, the Dirichlet beta values
  `∑_{k≥0} (−1)^k/(2k+1)^{2n+1} = (−1)ⁿ E_{2n} π^{2n+1}/(4^{n+1} (2n)!)`, absolutely convergent;
  for every `n ≥ 0` the partial sums converge to this value, at `n = 0` only conditionally, to
  `π/4`;
- the growth `(−1)ⁿ E_{2n} ∼ 2^{2n+2} (2n)!/π^{2n+1}`.

Prose corollaries of the value `Eₙ(0)` give the Genocchi and tangent numbers (3.2).

The second half of the roadmap generalizes both families to an arbitrary order `a` in a
commutative `ℚ`-algebra:
- the Bernoulli polynomials of order `a`, by `(t/(eᵗ − 1))^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!`;
- the Euler polynomials of order `a`, by `(2/(eᵗ + 1))^a e^{xt} = ∑ E_n^{(a)}(x) tⁿ/n!`.

For these it proves the addition formula, the derivative and difference equations, the
complementary argument theorem, the recurrence in the order, and the closed form
`B_n^{(n+1)}(x) = (x − 1)(x − 2) ⋯ (x − n)`. The Nörlund polynomial `B_n^{(x)}` is the value at
`0` as a polynomial in the order. Its values at negative integers, at `n` and at `n + 1` are
Stirling numbers of the second kind, Stirling numbers of the first kind and harmonic numbers.
The last layer expresses the Bernoulli numbers through Stirling numbers of both kinds.

The roadmap consumes the zigzag and signed Euler numbers and the formal `sec + tan` identity of
[ClassicalArithmeticCompletion][CAC], the Sheffer and orthogonality vocabulary of
[SpecialFunctionsOrthogonalPolynomialsGeneral][SOPG], the coefficients of factorial powers in
Stirling numbers of [StirlingLahAndBellNumbers][SLB], and the exponential generating function of
the Stirling numbers of the second kind of [ExponentialFormulaAndLabelledStructures][EFLS]. From
Tau Ceti it takes the formal powers of series with constant coefficient `1` with their exponent
laws, the midpoint value of the Bernoulli polynomials and the expansion of powers in falling
factorials. The sections and declarations are named in the layers and in the supplier
contracts. Locators cite Dilcher's chapter 24 of the NIST Handbook of
Mathematical Functions as DLMF, Roman's *The Umbral Calculus* and Comtet's *Advanced
Combinatorics*; see [References](#references).

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti, the statements
below that carry a Lean name, each with every conclusion this README attaches to it, together
with the definitions their statements need. Every result of this Summary is among them, except
the Genocchi and tangent numbers. The targets are stated with `sorry`. Seven statements, those of
5.2 and 6.2 that unfold the definitions of the polynomials of order `a`, are targets whose proofs
are given there, to be moved as they stand. An eighth, the convergence of the partial sums of the
Dirichlet beta series for every `n ≥ 0` (4.2), is derived there in one step from the target for
`n ≥ 1` and Leibniz's series, and is not a target. The file is not an exhaustive acceptance
test: the targets without a Lean name are of the same standing and are stated in prose with their
locators or proof routes.

Suggested home: `TauCeti/NumberTheory/EulerPolynomials/` for Layers 1–4, with
`TauCeti/NumberTheory/EulerPolynomials/HigherOrder.lean` for Layers 5–6 and
`TauCeti/NumberTheory/EulerPolynomials/Stirling.lean` for Layer 7.

## How to read the build

Layer 1 defines the Euler polynomials over `ℚ` and proves their basic API. Layer 2 relates them to
the signed Euler numbers and the series `sech`. Layer 3 relates them to the Bernoulli polynomials
and numbers. Layer 4 is analytic: Fourier series, Dirichlet beta values and the growth of the Euler
numbers. Layer 5 builds the Bernoulli polynomials of order `a` and the Nörlund polynomials. Layer 6
builds the Euler polynomials of order `a`. Layer 7 proves the Stirling expressions for the Bernoulli
numbers, partly through Layer 5. Each subsection has statements with bold titles, most with a
Lean name, a locator with its printed page or a proof route, and a *Needs:* line. Each layer ends
with *Dependencies*, and Checks are given per subsection.

## Conventions

- **Bernoulli numbers.** `bernoulli n` is Mathlib's, with `B₁ = −1/2`, and
  `Polynomial.bernoulli n` is Mathlib's `Bₙ(x)` over `ℚ`, with `Bₙ(0) = Bₙ`. Statements with the
  other convention `B₁ = +1/2` are false where `B₁` enters; the Checks of 3.2 and 7.1 record
  this.
- **Euler polynomials.** `Polynomial.euler n : ℚ[X]` is defined here (1.1). Values in a
  commutative `ℚ`-algebra `A` are `aeval x (euler n)`; values in `ℚ` are `(euler n).eval x`.
- **Euler numbers.** `eulerNumber n : ℤ` is the signed Euler number of DLMF §24.2(ii), as
  defined in ClassicalArithmeticCompletion §2.4: `(−1)^{n/2}` times the zigzag number
  `zigzag n` for even `n`, and `0` for odd `n`. So `E₀, E₂, E₄, E₆ = 1, −1, 5, −61`, while the
  zigzag numbers `1, 1, 1, 2, 5, 16, 61, …` are unsigned and count alternating permutations.
  The Euler number is not `Eₙ(0)`: `E₂(0) = 0` while `E₂ = −1`.
- **Truncated subtraction.** `n − 1` at `n = 0` is `0`. In `derivative_euler`, the derivative
  formulas of Layers 5–6 and the difference formula of 5.2 the factor `n` makes the case
  `n = 0` read `0 = 0`. In `bernoulli_eval_inv_four` the term `n E_{n−1}` vanishes at `n = 0`.
- **Powers of series.** For `F` with constant coefficient `1` and `a` in a commutative
  `ℚ`-algebra `K`, `F^a` is Tau Ceti's formal binomial power `PowerSeries.binomialPow F a`
  (`TauCeti/RingTheory/PowerSeries/Binomial.lean`), Mathlib's binomial series of exponent `a`
  substituted at `F − 1`. Its exponent ring must be a `BinomialRing`, so the statements of Layers
  5–6 that use a formal power carry `[BinomialRing K]`; every commutative `ℚ`-algebra has such a
  structure (Mathlib's instance for a `ℚ≥0`-module, through Tau Ceti's `TauCeti.moduleNNRat`), and
  `ℚ`, `ℚ[X]`, `ℝ` and `ℂ` have it as an instance. Over a `ℚ`-algebra, `F^a = exp(a log F)`
  (`PowerSeries.subst_exp_smul_logOf`), which is the formal power of
  [FormalLagrangeInversion][FLI] §1.1. Tau Ceti proves the exponent laws (`F^{a+b} = F^a F^b`,
  `F^m` the monoid power for natural `m`, `F^{−a} F^a = 1`, `(FG)^a = F^a G^a`, the chain rule,
  substitution, rescaling and coefficient maps), each for `F(0) = 1`. This roadmap uses those laws
  for the two series `t/(eᵗ − 1)` and `2/(eᵗ + 1)`, both with constant coefficient `1`, and does
  not restate them.
- **Orders.** The order `a` is an element of `K`, not of `ℕ`, so negative and non-integral orders
  are covered. The Nörlund polynomial `B_n^{(x)}` is a polynomial over `ℚ` in the order. The
  higher-order numbers `B_n^{(a)}` and `E_n^{(a)}` of DLMF 24.16.3 are the values at `0`.
- **Stirling numbers.** `Nat.stirlingSecond n k` is the number of partitions of an `n`-set into
  `k` blocks. `Nat.stirlingFirst n k` is the unsigned number of permutations with `k` cycles,
  written `[n, k]`; DLMF's signed `s(n, k)` is `(−1)^{n−k} [n, k]`.
- **Generating functions.** Formal identities are stated in product form, without division, in
  the form of Mathlib's `bernoulliPowerSeries_mul_exp_sub_one` and
  `Polynomial.bernoulli_generating_function`. Exponential generating series take one of three
  forms: for a rational sequence `c`, `PowerSeries.mk fun n => algebraMap ℚ A (c n / n!)`
  (`eulerPowerSeries`, `eulerZeroPowerSeries`); for polynomials over `ℚ` evaluated at `t ∈ A`,
  `PowerSeries.mk fun n => aeval t ((1 / n! : ℚ) • p n)` (`euler_generating_function`, as
  Mathlib's `Polynomial.bernoulli_generating_function`); for polynomials over `K` evaluated at
  `x ∈ K`,
  `PowerSeries.mk fun n => algebraMap ℚ K (1 / n!) * (p n).eval x` (Layers 5–6).

## Layer 1: the Euler polynomials

The definition is `Polynomial.euler`. Everything in this layer is over `ℚ`, except the
generating function, translation and product formula, which are stated over every commutative
`ℚ`-algebra.

### 1.1 Definition and generating function

**Definition** (`Polynomial.euler`): `Eₙ = Xⁿ − ½ ∑_{k<n} (n choose k) E_k`, by strong
recursion. This is the recurrence `∑_{k≤n} (n choose k) E_k(x) + Eₙ(x) = 2xⁿ` of DLMF 24.5.2,
p. 591, solved for `Eₙ`. The recurrence is printed for `n ≥ 1` and holds at `n = 0` as `2 = 2`.

- **Monic of degree `n`** (`Polynomial.euler_monic`).
- **Generating function** (`Polynomial.euler_generating_function`). For every commutative
  `ℚ`-algebra `A` and `t ∈ A`,
  `(∑ Eₙ(t) Xⁿ/n!)(e^X + 1) = 2 e^{tX}` in `A⟦X⟧` (DLMF 24.2.8, p. 588; Comtet, §1.14,
  [14b]–[14d], p. 48; Roman, §4.2.3, p. 102, at order `1`).

*Proof route.* Monicity by strong induction. For the generating function, the coefficient of
`Xⁿ/n!` in `(∑ E_k(t) X^k/k!) e^X` is `∑_k (n choose k) E_k(t)`. So the product identity is the
recurrence evaluated at `t`, for every `n`.

**Checks.**
- `E₀ = 1`, `E₁ = x − 1/2`, `E₂ = x² − x`, `E₃ = x³ − (3/2)x² + 1/4`, `E₄ = x⁴ − 2x³ + x`,
  `E₅ = x⁵ − (5/2)x⁴ + (5/2)x² − 1/2` (DLMF Table 24.2.2, p. 589).
- The generating function holds through `t⁸` with symbolic `x`.
- Negative control: the Euler numbers are not the values at `0`. `E₂(0) = 0`, while the
  coefficient of `t²/2!` in `sech t` is `E₂ = −1`.
- Negative control: the recursion with `+½` in place of `−½` gives `E₁ = x + 1/2`, which fails
  `E₁(x + 1) + E₁(x) = 2x`.

*Needs:* Mathlib `PowerSeries.exp`, `PowerSeries.rescale`, `Nat.choose`.

### 1.2 The Appell property

- **Derivative** (`Polynomial.derivative_euler`). `Eₙ′ = n E_{n−1}` (DLMF 24.4.35, p. 590;
  Roman, §4.2.3, p. 103).
- **Translation** (`Polynomial.aeval_add_euler`).
  `Eₙ(x + h) = ∑_k (n choose k) E_k(x) h^{n−k}` in every commutative `ℚ`-algebra (DLMF
  24.4.13, p. 590; Roman, §4.2.3, p. 102).
- **Expansion at `0`.** `Eₙ(x) = ∑_k (n choose k) E_k(0) x^{n−k}`, the case `x = 0` of the
  translation formula. This is a prose corollary.

*Proof route.* Multiply the generating function by `e^{hX}` and use
`PowerSeries.exp_mul_exp_eq_exp_add` for the translation. The derivative follows by
differentiating the recurrence of 1.1 and using induction, or by comparing the coefficients of
`h` in the translation formula.

**Checks.**
- The derivative formula holds for `n ≤ 7` with symbolic `x`.
- The translation formula holds for `n ≤ 7` with symbolic `x` and `h`.
- The expansion at `0` holds for `n ≤ 7` with symbolic `x`.
- At `n = 0` the derivative formula reads `0 = 0`.

*Needs:* 1.1; Mathlib `PowerSeries.exp_mul_exp_eq_exp_add`.

### 1.3 The difference equation and symmetry

- **Difference equation** (`Polynomial.euler_comp_X_add_one_add`).
  `Eₙ(x + 1) + Eₙ(x) = 2xⁿ` (DLMF 24.4.2, p. 589; Roman, §4.2.3, (4.2.11), p. 103, at order `1`).
- **Uniqueness** (`Polynomial.eq_euler_of_comp_X_add_one_add`). A rational polynomial `p` with
  `p(x + 1) + p(x) = 2xⁿ` is `Eₙ`.
- **Reflection** (`Polynomial.euler_comp_one_sub_X`). `Eₙ(1 − x) = (−1)ⁿ Eₙ(x)` (DLMF 24.4.4,
  p. 589).
- **Negative argument.** `(−1)^{n+1} Eₙ(−x) = Eₙ(x) − 2xⁿ` (DLMF 24.4.6, p. 589). This is a
  prose corollary: the difference equation at `−x` combined with the reflection.
- **Value at `1`.** `Eₙ(1) = −Eₙ(0)` for `n ≥ 1` (DLMF 24.4.26, first equality, p. 590). This
  is a prose corollary: the difference equation at `x = 0`, where `0ⁿ = 0` for `n ≥ 1`.

*Proof route.* The difference equation is the translation formula at `h = 1` combined with the
recurrence of 1.1. Uniqueness: the map `p ↦ p(x + 1) + p(x)` preserves degree and multiplies the
leading coefficient by `2`, so it is injective on `ℚ[X]`. Reflection follows from uniqueness,
because both sides satisfy the same difference equation.

**Checks.**
- The five identities hold for `n ≤ 9`.
- Negative control for the hypothesis `n ≥ 1`: `E₀(0) = 1` and `−E₀(1) = −1`.
- Negative control for uniqueness: over the two-element field, `p ↦ p(x + 1) + p(x)` sends the
  constant `1` to `0`, so uniqueness needs characteristic `0`, which `ℚ[X]` provides.

*Needs:* 1.2.

### 1.4 Alternating power sums, multiplication and products

- **Alternating power sums** (`Polynomial.two_mul_sum_range_neg_one_pow_mul_pow_eq_euler`). For all
  `n, m ≥ 0`, `2 ∑_{k=0}^{m} (−1)^{m−k} kⁿ = Eₙ(m + 1) + (−1)^m Eₙ(0)` with `0⁰ = 1`. For `n ≥ 1`
  the term `k = 0` vanishes and this is DLMF 24.4.8, p. 589.
- **Multiplication for odd `m`** (`Polynomial.euler_comp_mul_of_odd`).
  `Eₙ(mx) = mⁿ ∑_{k<m} (−1)^k Eₙ(x + k/m)` (DLMF 24.4.20, p. 590; Roman, §4.2.3, p. 105).
- **Product formula** (`Polynomial.sum_choose_mul_euler_mul_euler`).
  `∑_k (n choose k) E_k(h) E_{n−k}(x) = 2 (E_{n+1}(x + h) − (x + h − 1) Eₙ(x + h))` in every
  commutative `ℚ`-algebra (DLMF 24.14.3, p. 595).

*Proof route.* Alternating power sums telescope the difference equation of 1.3. For odd `m` the
sum `∑_{k<m} (−1)^k e^{kt/m}` is `(e^t + 1)/(e^{t/m} + 1)`. Substituting this into the generating
function at `t/m` gives `m`-fold multiplication. Equivalently, the right side satisfies the
difference equation of `Eₙ(mx)`, rescaled, and uniqueness applies. For the product formula, put
`G = 2/(eᵗ + 1)` and `y = x + h`. Differentiating `(eᵗ + 1) G = 2` gives `G² = 2G + 2G′`, so
`G² e^{yt} = 2(1 − y) G e^{yt} + 2 (d/dt)(G e^{yt})`. The coefficient of `tⁿ/n!` on the left is
the sum of products, and on the right it is `2(1 − y) Eₙ(y) + 2E_{n+1}(y)`. The derivative in `t`
is `PowerSeries.derivative`.

**Checks.**
- Alternating sums for `n, m ≤ 7`. At `n = 3, m = 2` the left side is `2(0 − 1 + 8) = 14` and
  `E₃(3) + E₃(0) = 55/4 + 1/4 = 14`.
- Negative control: at `n = 0, m = 1` the form of DLMF 24.4.8 (the sum from `k = 1`) gives `1`
  on the left and `0` on the right. This is why the target sums from `k = 0`.
- Odd multiplication for `m = 1, 3, 5` and `n ≤ 6`.
- Negative control: the odd formula at `m = 2`, `n = 0` gives `1 = 1 − 1 = 0`, which is false.
  The even case is 3.1.
- Product formula for `n ≤ 6` with symbolic `x` and `h`.

*Needs:* 1.3; Mathlib `PowerSeries.derivative`.

### 1.5 A Sheffer system that is not orthogonal

- **Sheffer** (`Polynomial.isSheffer_euler`). `(Eₙ)` is Sheffer, in the sense of
  SpecialFunctionsOrthogonalPolynomialsGeneral §10.3, for `u(t) = t` and
  `f(t) = ∑ Eₙ(0) tⁿ/n! = 2/(eᵗ + 1)`.
- **Not orthogonal** (`Polynomial.not_isOrthogonal_euler`). No orthogonality measure on `ℝ`, in
  the sense of SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1 and 2.3, makes the Euler
  polynomials orthogonal.
- **A factorization.** `E₅(x) = (x − 1/2)(x² − x − 1)²` (DLMF §24.12(iv), p. 594). So `E₅` has
  double real zeros, which no orthogonal polynomial can have. This is a prose corollary and a
  Check.

*Proof route.* For the Sheffer property, `IsSheffer` with `u = X` reduces, after `PowerSeries.subst`
of `X` into `exp`, to the generating function of 1.1 at `t = X` in `ℚ[X]⟦X⟧`. For the
non-orthogonality, an orthogonality measure would make the monic family `(Eₙ)` the monic orthogonal
family, by the characterization of orthogonal systems in
SpecialFunctionsOrthogonalPolynomialsGeneral §2.3. Then its §3.3 gives a three-term recurrence
`x Eₙ = E_{n+1} + αₙ Eₙ + βₙ E_{n−1}` with `βₙ > 0`. The relations for `n ≤ 2` force
`α₀ = α₁ = α₂ = 1/2`, `β₁ = 1/4` and `β₂ = 1/2`, and the two top coefficients of the relation for
`n = 3` force `α₃ = 1/2` and `β₃ = 3/4`. Then `(x − 1/2) E₃ − (3/4) E₂ − E₄ = −1/8 ≠ 0`. This is the
argument of SpecialFunctionsOrthogonalPolynomialsGeneral §10.3 for the Bernoulli polynomials, where
the corresponding residual `(x − 1/2) B₃ − (1/4) B₂ − B₄` is `−1/120`.

**Checks.**
- `f(t) = 1 − t/2 + t³/24 − t⁵/240 + ⋯` from `E₀(0), …, E₅(0) = 1, −1/2, 0, 1/4, 0, −1/2`.
- The residual `−1/8` of the three-term attempt is recomputed exactly.
- `E₅` expands to `x⁵ − (5/2)x⁴ + (5/2)x² − 1/2` both ways.

*Needs:* 1.1, 1.3; SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1, 2.3, 3.3, 10.3;
Mathlib `PowerSeries.subst`.

### Dependencies

Mathlib only, except for 1.5, which uses SpecialFunctionsOrthogonalPolynomialsGeneral.

## Layer 2: the Euler numbers

The definition is `eulerPowerSeries`. The numbers `eulerNumber n` are those of
ClassicalArithmeticCompletion §2.4.

### 2.1 The generating function `sech`

**Definition** (`eulerPowerSeries`): `eulerPowerSeries A = ∑ algebraMap ℚ A (Eₙ/n!) Xⁿ`, the
exponential generating series of the signed Euler numbers in `A⟦X⟧`.

- **`sech`** (`eulerPowerSeries_mul_exp_add_exp_neg`).
  `(∑ Eₙ Xⁿ/n!)(e^X + e^{−X}) = 2` over every commutative `ℚ`-algebra. This is DLMF 24.2.6,
  p. 588, `2eᵗ/(e^{2t} + 1) = ∑ Eₙ tⁿ/n!`, multiplied by `(e^{2t} + 1)/eᵗ`, and Comtet, §1.14,
  [14b]–[14d], p. 48.
- **Sign** (`neg_one_pow_mul_eulerNumber_two_mul_pos`). `(−1)ⁿ E_{2n} > 0` (DLMF 24.2.7,
  p. 588).
- **Recurrences.** `∑_{k=0}^{n} (2n choose 2k) E_{2k} = 0` for `n ≥ 1` (DLMF 24.5.4, p. 591),
  and `∑_{k=0}^{n} (n choose k) 2^k E_{n−k} + Eₙ = 2` for all `n ≥ 0` (DLMF 24.5.5, p. 591).
  These are prose corollaries: the first is the coefficient of `X^{2n}/(2n)!` in the `sech`
  identity, and the second is the `sech` identity multiplied by `e^X`, since
  `(e^{2X} + 1) sech X = 2e^X`.

*Proof route.* ClassicalArithmeticCompletion §2.30 gives `(∑ zigzag(n) Xⁿ/n!) cos X = 1 + sin X`,
whose even part is `(∑ zigzag(2n) X^{2n}/(2n)!) cos X = 1`. Multiplying the coefficient of `X^{2n}`
by `(−1)ⁿ` turns `cos X` into `(e^X + e^{−X})/2` and `zigzag(2n)` into `E_{2n}`. The odd
coefficients of both sides vanish. So the identity follows coefficientwise, without complex numbers.
The sign is the definition of `eulerNumber` once `zigzag(m) ≥ 1` for all `m`. That follows by strong
induction, since for `m ≥ 1` the recursion for `zigzag(m + 1)` is a sum of nonnegative terms that
contains `m · zigzag(1) · zigzag(m − 1)`.

**Checks.**
- Coefficients of `sech t`: `1, 0, −1/2, 0, 5/24, 0, −61/720`, that is
  `E₀, E₂, E₄, E₆ = 1, −1, 5, −61`.
- The signed Euler numbers `E₀, …, E₁₀` are `1, 0, −1, 0, 5, 0, −61, 0, 1385, 0, −50521`.
- Negative control: the zigzag numbers are not the signed Euler numbers. `zigzag 2 = 1`, while
  `E₂ = −1`.
- The product `(∑ Eₙ tⁿ/n!)(eᵗ + e^{−t})` is `2` through `t¹¹`.
- Negative control for the hypothesis `n ≥ 1` in DLMF 24.5.4: at `n = 0` the sum is `E₀ = 1`.

*Needs:* ClassicalArithmeticCompletion §§2.4, 2.30; Mathlib `PowerSeries.cos`,
`PowerSeries.rescale`.

### 2.2 Euler numbers and Euler polynomials

- **Midpoint** (`eulerNumber_eq_two_pow_mul_euler_eval`). `Eₙ = 2ⁿ Eₙ(1/2)` (DLMF 24.2.9,
  p. 588; 24.4.28, p. 590).
- **Expansion at `1/2`** (`euler_eq_sum_eulerNumber`).
  `Eₙ(x) = ∑_k (n choose k) (E_k/2^k) (x − 1/2)^{n−k}` (DLMF 24.2.10, p. 588; Roman, §4.2.3,
  p. 102).
- **Sums of products** (`sum_choose_mul_eulerNumber_mul_eulerNumber`).
  `∑_k (n choose k) E_k E_{n−k} = −2^{n+1} E_{n+1}(0)` (DLMF 24.14.4, first equality, p. 595).

*Proof route.* Put `S = ∑ 2ⁿ Eₙ(1/2) Xⁿ/n!`. The generating function of 1.1 at `t = 1/2`,
with `X` replaced by `2X`, is `S (e^{2X} + 1) = 2e^X`. Multiplying by `e^{−X}` gives
`S (e^X + e^{−X}) = 2`. Since `e^X + e^{−X}` has constant coefficient `2`, it is a unit, and
`S = eulerPowerSeries` by 2.1. The expansion is the
translation formula of 1.2 at `x = 1/2`. The sum of products is 1.4 at `x = h = 1/2`, which gives
`2^{−n} ∑_k (n choose k) E_k E_{n−k} = 2E_{n+1}(1)`, together with the value at `1` of 1.3.

**Checks.**
- `E₄ = 2⁴ E₄(1/2) = 16 · 5/16 = 5`.
- `Eₙ = 2ⁿ Eₙ(1/2)` holds for `n ≤ 12`.
- DLMF 24.14.4 for `n ≤ 10`. At `n = 2`: `E₀E₂ + 2E₁² + E₂E₀ = −2` and `−2³ E₃(0) = −8 · 1/4 = −2`.
- Its second form, `−2^{n+2}(1 − 2^{n+2}) B_{n+2}/(n+2)`, agrees through 3.2.

*Needs:* 1.2, 1.3, 1.4, 2.1; ClassicalArithmeticCompletion §2.4 (`eulerNumber`).

### Dependencies

Layer 1; ClassicalArithmeticCompletion §§2.4 and 2.30.

## Layer 3: Euler and Bernoulli polynomials

Two Tau Ceti lemmas are used throughout this layer and are not restated:
`TauCeti.bernoulliFun_ratCast` (`TauCeti/NumberTheory/ZetaValues.lean`), Mathlib's real
`bernoulliFun k` at a rational point `x` is the rational value `Bₖ(x)`; and
`TauCeti.bernoulli_eval_inv_two` (`TauCeti/NumberTheory/Bernoulli/Polynomials.lean`), the midpoint
value `Bₙ(1/2) = (2/2ⁿ − 1) Bₙ` over `ℚ`.

### 3.1 Euler polynomials through Bernoulli polynomials

- **Difference of Bernoulli polynomials** (`euler_eq_bernoulli`).
  `Eₙ(x) = 2^{n+1}/(n+1) (B_{n+1}((x+1)/2) − B_{n+1}(x/2))` for all `n ≥ 0` (DLMF 24.4.23, p. 590,
  with `n + 1` in place of `n`; Roman, §4.2.3, p. 105, at `2x`).
- **Second form.** `Eₙ(x) = 2/(n+1) (B_{n+1}(x) − 2^{n+1} B_{n+1}(x/2))` (DLMF 24.4.22, p. 590;
  Roman, §4.2.3, p. 106, at `2x`), and the expansion
  `Eₙ(x) = 2/(n+1) ∑_k (n+1 choose k)(1 − 2^k) B_k x^{n+1−k}` (DLMF 24.4.14, p. 590), both with
  `n + 1` in place of `n`. These are prose corollaries of `euler_eq_bernoulli` and Raabe's formula
  at `m = 2`, `B_{n+1}(x) = 2ⁿ (B_{n+1}(x/2) + B_{n+1}((x+1)/2))` (DLMF 24.4.21, p. 590).
  Raabe's formula is Mathlib's `bernoulliFun_mul`, transferred to `ℚ[X]` by
  `TauCeti.bernoulliFun_ratCast` at every rational point and Mathlib's
  `Polynomial.eq_of_infinite_eval_eq`, since `ℚ` is infinite. The expansion then follows from
  Mathlib's sum form `Polynomial.bernoulli_def` applied to `B_{n+1}(x)` and `B_{n+1}(x/2)`.
- **Multiplication for even `m`** (`euler_comp_mul_of_even`). For even `m ≥ 2`,
  `Eₙ(mx) = −2mⁿ/(n+1) ∑_{k<m} (−1)^k B_{n+1}(x + k/m)` (DLMF 24.4.19, p. 590; Roman, §4.2.3,
  p. 105).

*Proof route.* `2/(eᵗ + 1) = 2/(eᵗ − 1) − 4/(e^{2t} − 1)`. In product form, multiply the
generating function of 1.1 by `t(e^{2t} − 1)` and compare with Mathlib's
`Polynomial.bernoulli_generating_function` at `2t` and the points `x/2` and `(x+1)/2`. The
uniqueness theorem of 1.3 gives a shorter route: by Mathlib's
`Polynomial.bernoulli_comp_one_add_X`, the right side satisfies the difference equation. For even
`m`, `∑_{k<m} (−1)^k e^{kt/m} = (1 − eᵗ)/(1 + e^{t/m})`, which turns the Euler generating function
at `mx` into Bernoulli generating functions at `t/m`.

**Checks.**
- `euler_eq_bernoulli` for `n ≤ 9` with symbolic `x`; at `n = 0`, `2(B₁((x+1)/2) − B₁(x/2)) = 1`.
- DLMF 24.4.22 for `n ≤ 9`.
- DLMF 24.4.14 for `n ≤ 9`.
- Even multiplication for `m = 2, 4, 6` and `n ≤ 6`.
- Negative control: at `m = 2`, `n = 0` the odd formula of 1.4 fails, and the even formula holds.

*Needs:* 1.3; Mathlib `Polynomial.bernoulli_generating_function`,
`Polynomial.bernoulli_comp_one_add_X`; for the second forms `bernoulliFun_mul`,
`Polynomial.eq_of_infinite_eval_eq`, `Polynomial.bernoulli_def` and Tau Ceti's
`TauCeti.bernoulliFun_ratCast`.

### 3.2 Values at `0` and at `1/4`

- **Value at `0`** (`euler_eval_zero`). `Eₙ(0) = −2(2^{n+1} − 1) B_{n+1}/(n+1)` for all
  `n ≥ 0` (DLMF 24.4.26, second equality, p. 590). The online DLMF prints the equation for
  `n > 0`, which its first equality `Eₙ(0) = −Eₙ(1)` needs (1.3); the printed Handbook gives no
  range. At `n = 0` the value holds as `1 = 1`, with `B₁ = −1/2`.
- **Vanishing.** `E_{2n}(0) = 0` for `n ≥ 1`, from Mathlib's `bernoulli_eq_zero_of_odd`. This is a
  prose corollary.
- **Genocchi numbers.** `Gₙ = 2(1 − 2ⁿ) Bₙ = n E_{n−1}(0)` for `n ≥ 1` (DLMF 24.15.2, p. 595).
  This is a prose corollary.
- **Tangent numbers.** `2^{2k+1} E_{2k+1}(0) = (−1)^{k+1} zigzag(2k+1)`. This is a prose
  corollary of `euler_eval_zero` and the tangent–Bernoulli formula of
  ClassicalArithmeticCompletion §2.4.
- **Value at `1/4`** (`bernoulli_eval_inv_four`).
  `Bₙ(1/4) = −((2ⁿ − 2) Bₙ + n E_{n−1})/4ⁿ` (DLMF 24.4.31, p. 590, for `n ≥ 1`). At `n = 0`
  both sides are `1`.
- **Odd index at `1/4`.** `B_{2n+1}(1/4) = −(2n+1) E_{2n}/2^{4n+2}` for all `n ≥ 0`, the case of
  odd index of `bernoulli_eval_inv_four`, where `B_{2n+1} = 0` for `n ≥ 1`. This is a prose
  corollary.

*Proof route.* For the value at `0`, put `x = 0` in `euler_eq_bernoulli` and use
`TauCeti.bernoulli_eval_inv_two` at `n + 1` and Mathlib's `Polynomial.bernoulli_eval_zero`. For
`1/4`, Raabe's theorem with `m = 2` (Mathlib's `bernoulliFun_mul`, transferred to `ℚ` by
`TauCeti.bernoulliFun_ratCast`; DLMF 24.4.21, p. 590) gives
`Bₙ(1/2) = 2^{n−1}(Bₙ(1/4) + Bₙ(3/4))`.
`euler_eq_bernoulli` at `x = 1/2`, with `n − 1` in place of `n`, gives
`Bₙ(3/4) − Bₙ(1/4) = n E_{n−1}(1/2)/2ⁿ`.
Solve the two equations and apply 2.2.

**Checks.**
- `E₀(0), …, E₉(0) = 1, −1/2, 0, 1/4, 0, −1/2, 0, 17/8, 0, −31/2`.
- The formula for `Eₙ(0)` holds for `n ≤ 12`.
- Negative control: with `B₁ = +1/2` the value at `0` would give `E₀(0) = −1`.
- Genocchi numbers `G₁, …, G₈ = 1, −1, 0, 1, 0, −3, 0, 17` (DLMF Table 24.15.1, p. 596).
- Tangent numbers: `2³ E₃(0) = 2 = zigzag 3` and `2⁵ E₅(0) = −16 = −zigzag 5`.
- `B₁(1/4) = −1/4`.
- `B₃(1/4) = 3/64 = −3 E₂/2⁶`, which is Mathlib's `Polynomial.bernoulli_three_eval_one_quarter`,
  the case `n = 3` of `bernoulli_eval_inv_four`.
- The formula holds for `1 ≤ n ≤ 12`.

*Needs:* 2.2, 3.1; ClassicalArithmeticCompletion §2.4 (`eulerNumber` and the tangent–Bernoulli
formula); Tau Ceti `TauCeti.bernoulli_eval_inv_two`, `TauCeti.bernoulliFun_ratCast`; Mathlib
`bernoulliFun`, `bernoulliFun_mul`, `bernoulli_eq_zero_of_odd`, `Polynomial.bernoulli_eval_zero`.

### 3.3 Euler numbers through Bernoulli numbers

- **`E_{2n}` through `B_{2k}`** (`eulerNumber_two_mul_eq_sum_bernoulli`).
  `E_{2n} = 1 − ∑_{k=1}^{n} (2n choose 2k−1) 2^{2k}(2^{2k} − 1) B_{2k}/(2k)` (DLMF 24.4.17,
  p. 590).
- **`B_{2n}` through `E_{2k}`.** For `n ≥ 1`,
  `B_{2n} = 2n/(2^{2n}(2^{2n} − 1)) ∑_{k=0}^{n−1} (2n−1 choose 2k) E_{2k}` (DLMF 24.4.15,
  p. 590). This is a prose corollary of 2.2 at `x = 0` and `euler_eval_zero`.

*Proof route.* By 2.2 and the expansion at `0` of 1.2,
`E_{2n} = 2^{2n} E_{2n}(1/2) = ∑_k (2n choose k) E_k(0) 2^k`. Among the values `E_k(0)`, only
`E₀(0) = 1` and the odd-index values `E_{2j−1}(0)` are nonzero (3.2). Substitute
`euler_eval_zero` for the latter. For 24.4.15, evaluate the expansion of 2.2 at `x = 0`:
`E_{2n−1}(0) = −2^{1−2n} ∑_k (2n−1 choose 2k) E_{2k}`, and compare with `euler_eval_zero`.

**Checks.**
- Both formulas hold for `n ≤ 8`.
- At `n = 1`, `1 − 2 · 4 · 3 · (1/6)/2 = −1 = E₂`.
- At `n = 1`, `B₂ = 2/(4 · 3) · 1 = 1/6`.

*Needs:* 1.2, 2.2, 3.2; ClassicalArithmeticCompletion §2.4 (`eulerNumber`).

### Dependencies

Layers 1–2; Mathlib's Bernoulli polynomials and Raabe's theorem; Tau Ceti's midpoint value of
the Bernoulli polynomials and its transfer from `bernoulliFun` to `ℚ`;
ClassicalArithmeticCompletion §2.4 for the tangent numbers.

## Layer 4: Fourier series and Dirichlet beta values

### 4.1 Fourier series of the Euler polynomials

- **Even index** (`hasSum_sin_div_odd_pow_eq_euler`). For `n ≥ 1` and `0 ≤ x ≤ 1`,
  `∑_{k≥0} sin((2k+1)πx)/(2k+1)^{2n+1} = (−1)ⁿ π^{2n+1}/(4 (2n)!) E_{2n}(x)` (DLMF 24.8.4,
  p. 592).
- **Odd index** (`hasSum_cos_div_odd_pow_eq_euler`). For `n ≥ 1` and `0 ≤ x ≤ 1`,
  `∑_{k≥0} cos((2k+1)πx)/(2k+1)^{2n} = (−1)ⁿ π^{2n}/(4 (2n−1)!) E_{2n−1}(x)` (DLMF 24.8.5,
  p. 592).

*Proof route.* Write `E_{2n}` by `euler_eq_bernoulli` as a difference of `B_{2n+1}` at
`(x+1)/2 ∈ [1/2, 1]` and `x/2 ∈ [0, 1/2]`. Apply Mathlib's `hasSum_one_div_nat_pow_mul_sin` with
`k = n ≠ 0` at both points. `sin(πm(x+1)) − sin(πmx) = ((−1)^m − 1) sin(πmx)` kills the even
`m` and doubles the odd ones; reindex `m = 2k + 1` by `HasSum` along an injection whose range
contains the support. The odd index uses `hasSum_one_div_nat_pow_mul_cos` with `B_{2n}` in the
same way.

**Checks.**
- At `n = 1, 2, 3` and `x ∈ {0, 1/7, 1/4, 1/2, 5/6, 1}`, the two series agree with the formulas to
  `10⁻⁶⁰` (polylogarithm evaluation at 60 digits).
- Negative control for `0 ≤ x ≤ 1`: at `x = 3/2`, `n = 1` the series is `−0.968946…`, while
  `−π³/8 · E₂(3/2) = −2.906838…`. The series is antiperiodic, and the polynomial is not.

*Needs:* 3.1; Mathlib `hasSum_one_div_nat_pow_mul_sin`, `hasSum_one_div_nat_pow_mul_cos`.

### 4.2 Dirichlet beta values

- **Absolutely convergent case** (`hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber`). For `n ≥ 1`,
  `∑_{k≥0} (−1)^k/(2k+1)^{2n+1}` converges, as a `HasSum`, to
  `(−1)ⁿ E_{2n} π^{2n+1}/(4^{n+1} (2n)!)` (Comtet, Chapter 1, Exercise 37, p. 89; DLMF 24.8.4 at
  `x = 1/2`, p. 592, with 24.4.28, p. 590).
- **All `n`** (`tendsto_sum_neg_one_pow_div_odd_pow_eq_eulerNumber`). For every `n ≥ 0` the
  partial sums over `k < N` converge to the same value as `N → ∞`. At `n = 0` this is Leibniz's
  series `π/4`, and the series is only conditionally convergent. `Suggested.lean` derives this
  statement from the absolutely convergent case, which is the target.
- **Odd reciprocal powers.** `∑_{k≥0} 1/(2k+1)^{2n} = (−1)ⁿ π^{2n} E_{2n−1}(0)/(4 (2n−1)!)` for
  `n ≥ 1`. This is a prose corollary: `hasSum_cos_div_odd_pow_eq_euler` at `x = 0`. It agrees with
  Mathlib's `hasSum_zeta_nat` through `(1 − 2^{−2n}) ζ(2n)` and 3.2.

*Proof route.* The absolutely convergent case is `hasSum_sin_div_odd_pow_eq_euler` at `x = 1/2`,
rewritten by `sin((2k+1)π/2) = (−1)^k` and by `E_{2n}(1/2) = 2^{−2n} E_{2n}` (2.2). The case of
all `n` is `HasSum.tendsto_sum_nat` of the absolutely convergent case for `n ≥ 1`, and Mathlib's
`Real.tendsto_sum_pi_div_four` with `E₀ = 1` for `n = 0`. The content of 4.2 is the Euler-number
form; Tau Ceti has the same sums over `ℤ` in the form of the generalized Bernoulli number of the
primitive character `χ₄` modulo `4` (Scope).

**Checks.**
- `β(1), β(3), β(5), β(7), β(9)` agree with the formula to 50 digits:
  `0.785398…, 0.968946…, 0.996157…, 0.999554…, 0.999949…`.
- `β(3) = π³/32` is Mathlib's `hasSum_L_function_mod_four_eval_three`, and the formula at
  `n = 1` gives `(−1)(−1)π³/(16 · 2) = π³/32`.
- `∑ 1/(2k+1)² = π²/8 = 1.2337005…`, from `E₁(0) = −1/2`: `−π² (−1/2)/4 = π²/8`.
- Conditional convergence at `n = 0`: the partial sum at `N = 10⁴` is `0.7853731…`, which differs
  from `π/4` by about `2.5 × 10⁻⁵`.
- Negative control for `n ≥ 1` in the `HasSum` form: at `n = 0` the absolute values `1/(2k+1)`
  are not summable, and a real series that is not absolutely summable has no `HasSum`.

*Needs:* 2.2, 4.1; ClassicalArithmeticCompletion §2.4 (`eulerNumber`); Mathlib
`HasSum.tendsto_sum_nat`, `Real.tendsto_sum_pi_div_four`; for the comparison of the odd reciprocal
powers `hasSum_zeta_nat`.

### 4.3 Growth of the Euler numbers

- **Asymptotics** (`isEquivalent_eulerNumber_two_mul`). `(−1)ⁿ E_{2n} ∼ 2^{2n+2} (2n)!/π^{2n+1}`
  (DLMF 24.11.3, p. 593).

*Proof route.* By the absolutely convergent case of 4.2, the ratio of the two sides is `β(2n+1)`.
For `n ≥ 1`, `1 − 3^{−(2n+1)} ≤ β(2n+1) ≤ 1` by the alternating-series bounds (Mathlib
`Antitone.alternating_series_le_tendsto` and `Antitone.tendsto_le_alternating_series`). So the ratio
tends to `1`, and `Asymptotics.isEquivalent_of_tendsto_one` concludes.

**Checks.**
- The ratio is `0.968946…` at `n = 1`, `0.996157…` at `n = 2` and `0.9999943…` at `n = 5`.
- At `n = 1, 2, 5` the ratio lies between `1 − 3^{−(2n+1)}` and `1`.

*Needs:* 4.2; ClassicalArithmeticCompletion §2.4 (`eulerNumber`); Mathlib
`Antitone.alternating_series_le_tendsto`, `Antitone.tendsto_le_alternating_series`,
`Asymptotics.isEquivalent_of_tendsto_one`.

### Dependencies

Layers 2–3; Mathlib's Fourier series of the Bernoulli polynomials and Leibniz's series.

## Layer 5: Bernoulli polynomials of order `a` and Nörlund polynomials

Throughout, `K` is a commutative `ℚ`-algebra with a `BinomialRing` structure (Conventions),
`a, b, x, y ∈ K`, and `F = t/(eᵗ − 1)` is Mathlib's `bernoulliPowerSeries K`.

### 5.1 Powers of `t/(eᵗ − 1)`

`F^a` is `PowerSeries.binomialPow F a` (Conventions); its exponent laws are Tau Ceti's. This
subsection proves the two facts specific to `F`.

- **Order `−1`** (`X_mul_binomialPow_bernoulliPowerSeries_neg_one`). `t F^{−1} = eᵗ − 1`, so
  `F^{−1} = (eᵗ − 1)/t` and, by the exponent laws, `F^{−k} = ((eᵗ − 1)/t)^k`.
- **Reflection** (`rescale_neg_one_binomialPow_bernoulliPowerSeries`). `F(−t)^a = e^{at} F(t)^a`.

*Proof route.* Order `−1`: multiply `F^{−1} F = 1` (Tau Ceti's `PowerSeries.binomialPow_neg_mul`
at exponent `1`, with `PowerSeries.binomialPow_one`) by `eᵗ − 1` and use Mathlib's
`bernoulliPowerSeries_mul_exp_sub_one`; the powers `F^{−k}` are then
`PowerSeries.binomialPow_neg_natCast`. Reflection: `F(−t) = eᵗ F(t)`, from
`bernoulliPowerSeries_mul_exp_sub_one` rescaled by `−1`. Rescaling commutes with the power (Tau
Ceti's `PowerSeries.rescale_binomialPow`), and `(eᵗ F)^a = (eᵗ)^a F^a` by
`PowerSeries.binomialPow_mul`. Finally `(eᵗ)^a = exp(a log eᵗ) = exp(at)` by
`PowerSeries.subst_exp_smul_logOf` and `log eᵗ = t` (Mathlib's `PowerSeries.logOf_exp`), and
`exp(at)` is the rescaling of `eᵗ` by `a` (Mathlib's `PowerSeries.rescale_eq_subst`).

**Checks.**
- `F^{−1}` has coefficients `1, 1/2, 1/6, 1/24`, those of `(eᵗ − 1)/t`; `t F^{−1} = eᵗ − 1`
  through `t⁷`.
- `F²` has coefficients `1, −1, 5/12, −1/12`, equal to the ordinary square.
- `F(−t)^a = e^{at} F(t)^a` through `t⁷` with symbolic `a`.
- Negative control: `F^{−1}` is not `F(−t) = t/(1 − e^{−t}) = 1 + t/2 + t²/12 + ⋯`, the series
  with `B₁ = +1/2`. Both have linear coefficient `+1/2`, but the quadratic coefficients are
  `1/6` and `1/12`.

*Needs:* Tau Ceti `PowerSeries.binomialPow` with `PowerSeries.binomialPow_one`,
`PowerSeries.binomialPow_neg_mul`, `PowerSeries.binomialPow_neg_natCast`,
`PowerSeries.binomialPow_mul`, `PowerSeries.rescale_binomialPow` and
`PowerSeries.subst_exp_smul_logOf`; Mathlib `bernoulliPowerSeries_mul_exp_sub_one`,
`PowerSeries.rescale`, `PowerSeries.rescale_eq_subst`, `PowerSeries.logOf_exp`.

### 5.2 The Bernoulli polynomials of order `a`

**Definition** (`higherOrderBernoulli`): `B_n^{(a)}(x) = ∑_k (n choose k) B_k^{(a)} x^{n−k}` with
`B_k^{(a)} = k! [t^k] F^a`.

- **Generating function** (`higherOrderBernoulli_generating_function`).
  `F^a e^{xt} = ∑ B_n^{(a)}(x) tⁿ/n!` (Roman, §4.2.2, p. 94; DLMF 24.16.1, p. 596, integer
  order; Comtet, Chapter 5, Exercise 18, pp. 227–228, the numbers at `x = 0`).
- **Orders `1` and `0`** (`higherOrderBernoulli_one`, `higherOrderBernoulli_zero`).
  `B_n^{(1)} = Bₙ`, mapped to `K`, and `B_n^{(0)} = xⁿ`.
- **Derivative** (`derivative_higherOrderBernoulli`). `(B_n^{(a)})′ = n B_{n−1}^{(a)}` (Roman,
  §4.2.2, (4.2.4), p. 94).
- **Addition formula** (`eval_add_higherOrderBernoulli_add`).
  `B_n^{(a+b)}(x + y) = ∑_k (n choose k) B_k^{(a)}(x) B_{n−k}^{(b)}(y)` (Roman, §4.2.2, p. 94).
- **Difference** (`higherOrderBernoulli_comp_X_add_one_sub`).
  `B_n^{(a)}(x + 1) − B_n^{(a)}(x) = n B_{n−1}^{(a−1)}(x)` (Roman, §4.2.2, (4.2.6), p. 95).
- **Complementary argument** (`higherOrderBernoulli_comp_neg_X`).
  `B_n^{(a)}(−x) = (−1)ⁿ B_n^{(a)}(x + a)` (Roman, §4.2.2, p. 98).
- **Recurrence in the order** (`mul_higherOrderBernoulli_add_one`).
  `a B_n^{(a+1)}(x) = (a − n) B_n^{(a)}(x) + n(x − a) B_{n−1}^{(a)}(x)` (Roman, §4.2.2, (4.2.7),
  p. 96, multiplied by `a`, so that it holds without `a ≠ 0` and without division in `K`).
- **Closed form** (`higherOrderBernoulli_natCast_succ_self`).
  `B_n^{(n+1)}(x) = (x − 1)(x − 2) ⋯ (x − n)`, the descending Pochhammer polynomial at `x − 1`
  (Roman, §4.2.2, p. 96, `B_{n−1}^{(n)}(x) = (x − 1)_{n−1}` with `n + 1` in place of `n`).
- **Appell expansion.** `B_n^{(a)}(x) = ∑_k (n choose k) B_{n−k}^{(a)}(0) x^k`, the definition
  read at `x = 0`. This is a prose corollary.

The generating function, the orders `1` and `0` and the derivative unfold the definition. They
are API of `higherOrderBernoulli` and sanity checks of it; `Suggested.lean` gives their proofs (no
`sorry`), to be moved as they stand.

*Proof route.* The generating function is the definition multiplied out against
`PowerSeries.rescale x (exp K)`, and the derivative is taken term by term, with
`(n − k)(n choose k) = n (n − 1 choose k)`. Order `1` uses `F¹ = F`, which is Tau Ceti's
`PowerSeries.binomialPow_one`, and Mathlib's definition of `Polynomial.bernoulli n` as the sum
`∑_k (n choose k) B_k X^{n−k}`. Order `0` uses `F⁰ = 1`, which is Tau Ceti's
`PowerSeries.binomialPow_zero` and holds for every series. The addition formula combines the
exponent law `F^{a+b} = F^a F^b` (Tau Ceti's `PowerSeries.binomialPow_add`) with
`PowerSeries.exp_mul_exp_eq_exp_add`. The difference comes from `F^a(eᵗ − 1) = t F^{a−1}` (the
exponent law and `bernoulliPowerSeries_mul_exp_sub_one`). The complementary argument is the
reflection of 5.1. The recurrence in the order differentiates `F^a` by Tau Ceti's
`PowerSeries.mul_derivative_binomialPow`, `F (F^a)′ = a F^a F′`: with `t F′ = F − F² eᵗ` this gives
`t (F^a)′ = a F^a − a F^{a+1} eᵗ`, and comparing coefficients gives the recurrence. The closed form
is by induction on `n`. The base case is `B_0^{(1)} = 1`. For `n ≥ 1` the recurrence at `a = n`,
where the coefficient `a − n` vanishes, reads `n B_n^{(n+1)}(x) = n (x − n) B_{n−1}^{(n)}(x)`; `n`
is invertible in `K`, the induction hypothesis gives `B_{n−1}^{(n)}(x) = (x − 1) ⋯ (x − n + 1)`, and
Mathlib's `descPochhammer_succ_right` adds the factor `x − n`. The difference equation and the
complementary argument do not replace the recurrence here: for even `n` they determine `B_n^{(n+1)}`
only up to an additive constant.

**Checks.**
- `B_1^{(a)}(x) = x − a/2`.
- `B_2^{(a)}(x) = x² − ax + a²/4 − a/12`.
- The generating function holds for `n ≤ 5` with symbolic `a` and `x`.
- Order `1` holds for `n ≤ 5` with symbolic `x`.
- Order `0` holds for `n ≤ 5` with symbolic `x`.
- The derivative holds for `n ≤ 5` with symbolic `a` and `x`.
- The difference holds for `n ≤ 5` with symbolic `a` and `x`.
- The complementary argument holds for `n ≤ 5` with symbolic `a` and `x`.
- The recurrence in the order holds for `n ≤ 5` with symbolic `a` and `x`.
- The closed form holds for `n ≤ 8` with symbolic `x`.
- The recurrence at `a = n` for `n = 2`: `2 B_2^{(3)}(x) = 2(x − 2) B_1^{(2)}(x) = 2(x − 2)(x − 1)`.
- Negative control for the route: `q(x) = (x − 1)(x − 2) + 1` satisfies the difference equation
  `q(x + 1) − q(x) = 2 B_1^{(2)}(x)` and the complementary argument `q(−x) = q(x + 3)` of
  `B_2^{(3)}`, and `q ≠ B_2^{(3)}`.
- The Appell expansion holds for `n ≤ 5` with symbolic `a` and `x`.
- The addition formula holds for `n ≤ 3` with symbolic `a`, `b`, `x` and `y`.
- `B_2^{(3)}(x) = (x − 1)(x − 2)` and `B_3^{(4)}(x) = (x − 1)(x − 2)(x − 3)`.
- Negative control: `B_1^{(1)}(x) = x − 1/2 ≠ x − 1`, so the closed form needs order `n + 1`,
  not `n`.
- Negative control for the sign of the order: `B_1^{(−1)}(0) = +1/2`, while `B_1^{(1)}(0) = −1/2`.
- Negative control: the order is not a scalar factor. `B_2^{(2)}(0) = 5/6`, while `2 B₂ = 1/3`.

*Needs:* 5.1; Tau Ceti `PowerSeries.binomialPow_one`, `PowerSeries.binomialPow_zero`,
`PowerSeries.binomialPow_add`, `PowerSeries.mul_derivative_binomialPow`; Mathlib
`bernoulliPowerSeries_mul_exp_sub_one`, `PowerSeries.exp_mul_exp_eq_exp_add`,
`PowerSeries.derivative`, `descPochhammer`, `descPochhammer_succ_right`.

### 5.3 Nörlund polynomials and special orders

**Definition** (`norlundPolynomial`): `B_n^{(x)} = n! [tⁿ] F^X`, the power of 5.1 over `ℚ[X]` at
the order `X`.

- **Specialization** (`aeval_norlundPolynomial`). `B_n^{(x)}` at `x = a` is `B_n^{(a)}(0)` for
  every `a` in every commutative `ℚ`-algebra.
- **Degree and leading coefficient** (`natDegree_norlundPolynomial`). `B_n^{(x)}` has degree
  `n` (DLMF 24.16.9, p. 596) and leading coefficient `(−1/2)ⁿ`.
- **Negative integer order** (`choose_mul_higherOrderBernoulli_neg_natCast`). Over `ℚ`,
  `(n + k choose k) B_n^{(−k)}(0) = S(n + k, k)` (Roman, §4.2.2, p. 99, with `n + k` in place of
  `n`).
- **Order `n`** (`neg_one_pow_mul_stirlingFirst_eq_higherOrderBernoulli`). Over `ℚ`,
  `(−1)^{n−m} [n, m] = (n − 1 choose m − 1) B_{n−m}^{(n)}(0)` for `1 ≤ m ≤ n` (Roman, §4.2.2,
  p. 99).
- **Harmonic numbers** (`harmonic_eq_higherOrderBernoulli`). Over `ℚ`,
  `Hₙ = (−1)^{n−1}/(n−1)! · B_{n−1}^{(n+1)}(0)` for `n ≥ 1` (Roman, §4.2.2, pp. 99–100).

*Proof route.* The specialization is the naturality of the power under the coefficient map
`aeval a : ℚ[X] → K`, which maps both the series and the exponent (Tau Ceti's
`PowerSeries.map_binomialPow`), together with the coefficientwise identity
`map (aeval a) (bernoulliPowerSeries ℚ[X]) = bernoulliPowerSeries K`. Degree and leading
coefficient: with `L = log F = −t/2 + ⋯`, `[tⁿ] F^X = [tⁿ] exp(X L) = ∑_j (Xʲ/j!) [tⁿ] Lʲ`
(`PowerSeries.subst_exp_smul_logOf`), where `Lʲ` starts at `tʲ`,
so only `j ≤ n` contributes, and the top term `j = n` has leading coefficient `(1/n!)(−1/2)ⁿ`.
Negative integer order: by 5.1, `F^{−k} = ((eᵗ − 1)/t)^k`. The Stirling generating function
`k! ∑_n S(n, k) tⁿ/n! = (eᵗ − 1)^k`, as stated over `ℚ` in ExponentialFormulaAndLabelledStructures
§2.2, gives the claim after a shift by `t^k`: the coefficient of `t^{n+k}` in `(eᵗ − 1)^k` is
`k! S(n + k, k)/(n + k)!` and that of `tⁿ` in `F^{−k}` is `B_n^{(−k)}(0)/n!`. Order `n`: the closed
form of 5.2 at order `n` gives `B_{n−1}^{(n)}(x) = (x − 1)(x − 2) ⋯ (x − n + 1)`, so
`x B_{n−1}^{(n)}(x)` is the falling factorial `x(x − 1) ⋯ (x − n + 1)` (Mathlib's
`descPochhammer_succ_left`). Its coefficient of `x^m` is `s(n, m) = (−1)^{n−m} [n, m]` by
StirlingLahAndBellNumbers §1.2 (coefficients of the falling factorial) and the definition of `s` in
its §1.1, and by the Appell expansion of 5.2 at `x = 0` it is
`(n − 1 choose m − 1) B_{n−m}^{(n)}(0)`. Harmonic numbers: the order-`n` formula at `(n + 1, 2)`
reads `(−1)^{n−1} [n + 1, 2] = n B_{n−1}^{(n+1)}(0)`, and StirlingLahAndBellNumbers §2.2 gives
`[n + 1, 2] = n! Hₙ` over `ℚ`.

**Checks.**
- `B_0^{(x)} = 1`, `B_1^{(x)} = −x/2`, `B_2^{(x)} = x²/4 − x/12`, `B_3^{(x)} = −x³/8 + x²/8`.
- Negative control: the Nörlund polynomial is not `Bₙ(x)`. `B_1^{(x)} = −x/2`, while
  `B₁(x) = x − 1/2`.
- Degree `n` and leading coefficient `(−1/2)ⁿ` for `n ≤ 7`.
- Negative orders for `n ≤ 7`, `k ≤ 5`. At `n = 1, k = 2`: `3 B_1^{(−2)}(0) = 3 · 1 = 3 = S(3, 2)`.
- Order `n` for `n ≤ 7`. At `n = 3, m = 1`: `[3, 1] = 2 = (2 choose 0)·B_2^{(3)}(0) = 2`.
- Harmonic numbers for `n ≤ 8`. At `n = 2`: `H₂ = 3/2 = −B_1^{(3)}(0) = 3/2`.
- Negative control for `n ≥ 1` in the harmonic numbers: at `n = 0`, with `n − 1` read as `0`, the
  right side is `B_0^{(1)}(0) = 1`, while `H₀ = 0`.

*Needs:* 5.1, 5.2; ExponentialFormulaAndLabelledStructures §2.2; StirlingLahAndBellNumbers
§§1.1, 1.2 and, for the harmonic numbers, §2.2; Mathlib `Nat.stirlingSecond`,
`Nat.stirlingFirst`, `descPochhammer_succ_left`, `harmonic`; Tau Ceti
`PowerSeries.map_binomialPow`, `PowerSeries.subst_exp_smul_logOf`.

### Dependencies

Tau Ceti's formal binomial powers and their exponent laws; ExponentialFormulaAndLabelledStructures
§2.2 and StirlingLahAndBellNumbers §§1.1, 1.2 and 2.2 for 5.3; Mathlib's Bernoulli generating
function.

## Layer 6: Euler polynomials of order `a`

Throughout, `K` is a commutative `ℚ`-algebra, with a `BinomialRing` structure (Conventions) in the
statements that use a formal power, and `G = 2/(eᵗ + 1)`.

### 6.1 Powers of `2/(eᵗ + 1)`

**Definition** (`eulerZeroPowerSeries`): `G = ∑ algebraMap ℚ K (Eₙ(0)/n!) tⁿ`. Powers `G^a` are
`PowerSeries.binomialPow G a` (Conventions).

- **`G` inverts `(eᵗ + 1)/2`** (`eulerZeroPowerSeries_mul_exp_add_one`). `G (eᵗ + 1) = 2`. This
  is the defining property of the owned series `G`, and carries a name as its basic API.
- **Order `−1`** (`two_mul_binomialPow_eulerZeroPowerSeries_neg_one`). `2 G^{−1} = eᵗ + 1`.
- **Reflection** (`rescale_neg_one_binomialPow_eulerZeroPowerSeries`). `G(−t)^a = e^{at} G(t)^a`.

*Proof route.* `G (eᵗ + 1) = 2` is the generating function of 1.1 at `t = 0`. The order `−1`
multiplies `G^{−1} G = 1` (Tau Ceti's `PowerSeries.binomialPow_neg_mul`) by `eᵗ + 1`. For the
reflection,
`G(−t) = eᵗ G(t)`, and the proof of 5.1 applies.

**Checks.**
- `G = 1 − t/2 + t³/24 + ⋯` (coefficients `1, −1/2, 0, 1/24, 0`), and `G(eᵗ + 1) = 2` through
  `t⁷`.
- Negative control for the sign of `t`: `2/(e^{−t} + 1)` has linear coefficient `+1/2`.
- `G^{−1}` has coefficients `1, 1/2, 1/4, 1/12`, those of `(eᵗ + 1)/2`.
- `G²` has coefficients `1, −1, 1/4, 1/12`, equal to the ordinary square.
- `G(−t)^a = e^{at} G(t)^a` through `t⁷` with symbolic `a`.
- Negative control: `G^{−1}` is not `G(−t)`. Both have linear coefficient `+1/2`, but the
  quadratic coefficients are `1/4` and `0`.

*Needs:* 1.1, 5.1; Tau Ceti `PowerSeries.binomialPow_neg_mul`, `PowerSeries.binomialPow_mul`,
`PowerSeries.rescale_binomialPow`, `PowerSeries.subst_exp_smul_logOf`.

### 6.2 The Euler polynomials of order `a`

**Definition** (`higherOrderEuler`): `E_n^{(a)}(x) = ∑_k (n choose k) E_k^{(a)}(0) x^{n−k}` with
`E_k^{(a)}(0) = k! [t^k] G^a`.

- **Generating function** (`higherOrderEuler_generating_function`).
  `G^a e^{xt} = ∑ E_n^{(a)}(x) tⁿ/n!` (Roman, §4.2.3, p. 102; DLMF 24.16.2, p. 596, integer order).
- **Orders `1`, `0` and `−1`** (`higherOrderEuler_one`, `higherOrderEuler_zero`,
  `two_mul_higherOrderEuler_neg_one`). `E_n^{(1)} = Eₙ`, mapped to `K` (Roman, §4.2.3, p. 101),
  `E_n^{(0)} = xⁿ`, and `2 E_n^{(−1)}(x) = xⁿ + (x + 1)ⁿ`.
- **Derivative** (`derivative_higherOrderEuler`). `(E_n^{(a)})′ = n E_{n−1}^{(a)}` (Roman,
  §4.2.3, p. 103).
- **Addition formula** (`eval_add_higherOrderEuler_add`).
  `E_n^{(a+b)}(x + y) = ∑_k (n choose k) E_k^{(a)}(x) E_{n−k}^{(b)}(y)` (Roman, §4.2.3, p. 102).
- **Difference** (`higherOrderEuler_comp_X_add_one_add`).
  `E_n^{(a)}(x + 1) + E_n^{(a)}(x) = 2 E_n^{(a−1)}(x)` (Roman, §4.2.3, (4.2.11), p. 103).
- **Complementary argument** (`higherOrderEuler_comp_neg_X`).
  `E_n^{(a)}(−x) = (−1)ⁿ E_n^{(a)}(x + a)` (Roman, §4.2.3, p. 106).
- **Euler numbers of order `2`.** `2ⁿ E_n^{(2)}(1) = n! [tⁿ] sech² t`. This is a prose
  corollary of the generating function at `x = 1` and `t ↦ 2t`.

The generating function, the order `0` and the derivative unfold the definition. They are API of
`higherOrderEuler` and sanity checks of it; `Suggested.lean` gives their proofs (no `sorry`), to be
moved as they stand.

*Proof route.* As in 5.2, with `G(eᵗ + 1) = 2` in place of `F(eᵗ − 1) = t` for the
difference, and the reflection of 6.1 for the complementary argument. Order `1` is the expansion
at `0` of 1.2 with `G¹ = G` (Tau Ceti's `PowerSeries.binomialPow_one`), and order `−1` is 6.1.

**Checks.**
- `E_1^{(a)}(0) = −a/2`.
- `E_2^{(a)}(0) = a²/4 − a/4`.
- `E_3^{(a)}(0) = −a³/8 + 3a²/8`.
- The leading coefficient of `E_n^{(a)}(0)` in `a` is `(−1/2)ⁿ`.
- All identities for `n ≤ 7` with symbolic `a`, `b`, `x` and `y` (the addition formula for
  `n ≤ 5`).
- `E^{(2)}_n(0)` for `n = 0, …, 4` is `1, −1, 1/2, 1/2, −1`.
- Negative control: the order is not a scalar factor, since `E_2^{(2)}(0) = 1/2` while
  `2 E₂(0) = 0`.
- `2ⁿ E_n^{(2)}(1)` is `n!` times the coefficient of `tⁿ` in `sech² t` for `n ≤ 7`.

*Needs:* 1.2, 6.1, 5.2 (for the shape of the proofs); Tau Ceti `PowerSeries.binomialPow_one`,
`PowerSeries.binomialPow_zero`, `PowerSeries.binomialPow_add`.

### Dependencies

Layers 1 and 5.

## Layer 7: Bernoulli numbers and Stirling numbers

Subsections 7.1 and 7.3 use the umbral functional `L(xⁿ) = Bₙ` on `ℚ[X]`. Mathlib's
`sum_bernoulli` says `L(p(x + 1)) = L(p) + p′(0)`. This device is internal to the proofs and is
not a target.

### 7.1 Stirling numbers of the second kind

- **Second kind** (`bernoulli_eq_sum_stirlingSecond`). `Bₙ = ∑_k (−1)^k k!/(k+1) S(n, k)`
  (DLMF 24.15.6, p. 596; Comtet, Chapter 5, Exercise 4, p. 220).

*Proof route.* Apply `L` to Newton's expansion `xⁿ = ∑_k S(n, k) (x)_k` in `ℚ[X]`, which is Tau
Ceti's `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`
(`TauCeti/RingTheory/Polynomial/Pochhammer.lean`, stated in every ring) in the ring `ℚ[X]` at
`x = X`. The falling factorials satisfy `(x + 1)_{k+1} − (x)_{k+1} = (k + 1)(x)_k` (Tau Ceti's
`TauCeti.fwdDiff_descPochhammer_succ_eval`, in the same ring at the same point), so
`L((x)_k) = ((x)_{k+1})′(0)/(k + 1) = (−1)^k k!/(k + 1)`, and the claim follows.

**Checks.**
- The identity holds for `n ≤ 12`.
- At `n = 2`: `S(2, 1) · (−1/2) + S(2, 2) · (2/3) = 1/6`.
- Negative control: with `B₁ = +1/2` the identity fails at `n = 1`, whose right side is `−1/2`.

*Needs:* Tau Ceti `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`,
`TauCeti.fwdDiff_descPochhammer_succ_eval`; Mathlib `sum_bernoulli`.

### 7.2 Stirling numbers of the second kind through Nörlund polynomials

- **Second kind, shifted** (`bernoulli_eq_sum_stirlingSecond_div_choose`).
  `Bₙ = ∑_k (−1)^k (n + 1 choose k + 1) S(n + k, k)/(n + k choose k)` (DLMF 24.15.7, p. 596).

*Proof route.* The Nörlund polynomial `B_n^{(x)}` has degree `n` (5.3), so its `(n + 1)`-st
forward difference vanishes (`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`). By
`fwdDiff_iter_eq_sum_shift`, `B_n^{(1)} = ∑_k (−1)^k (n + 1 choose k + 1) B_n^{(−k)}`, and 5.3
evaluates the right side.

**Checks.**
- The identity holds for `n ≤ 10`.
- At `n = 1`: `2 · S(1, 0) − 1 · S(2, 1)/2 = −1/2`.
- The interpolation step holds for the Nörlund polynomials with `n ≤ 7`.

*Needs:* 5.3; Mathlib `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`,
`fwdDiff_iter_eq_sum_shift`.

### 7.3 Stirling numbers of the first kind

- **First kind** (`sum_stirlingFirst_mul_bernoulli`). `∑_k [n + 1, k + 1] B_k = n!/(n + 1)`
  (DLMF 24.15.8, p. 596, in unsigned form).

*Proof route.* The rising factorial `x(x + 1) ⋯ (x + n) = ∑_k [n + 1, k] x^k`
(StirlingLahAndBellNumbers §1.2, coefficients of the rising factorial) and
`ascPochhammer_succ_left` give
`∑_k [n + 1, k + 1] x^k = q(x) = (x + 1) ⋯ (x + n)`. Since `q = r(x + 1) − r(x)` with
`r = x(x + 1) ⋯ (x + n)/(n + 1)`, the sum is `L(q) = r′(0) = n!/(n + 1)`.

**Checks.**
- The identity holds for `n ≤ 10`, in unsigned form.
- DLMF's signed form holds for `n ≤ 10`.
- At `n = 1`: `[2, 1] B₀ + [2, 2] B₁ = 1 − 1/2 = 1/2 = 1!/2`.
- Negative control: with DLMF's signed `s` and no sign factor, `n = 1` gives
  `s(2, 1) B₀ + s(2, 2) B₁ = −1 − 1/2 = −3/2`, which is not `1/2`.

*Needs:* StirlingLahAndBellNumbers §1.2; Mathlib `sum_bernoulli`, `ascPochhammer_succ_left`.

### Dependencies

Layer 5 for 7.2; Tau Ceti's expansion of powers in falling factorials for 7.1;
StirlingLahAndBellNumbers §1.2 for 7.3.

## Downstream consumers

No roadmap on main consumes this one. ClassicalArithmeticCompletion §2.4 and its tangent numbers,
and SpecialFunctionsOrthogonalPolynomialsGeneral §10.3, are suppliers.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every target above, every owned definition has the
API its Checks name, and every statement in `Suggested.lean` is proved (seven have their proofs
there and an eighth is derived there from a target, see the Summary).

Owned here:
- the Euler polynomials `Polynomial.euler` with their basic API (Layer 1): the generating
  function, derivative, translation, difference equation and uniqueness, reflection, the
  negative argument, alternating power sums, odd multiplication, the product formula, the
  Sheffer property and non-orthogonality;
- the exponential generating series `eulerPowerSeries` of the signed Euler numbers, the `sech`
  identity, the sign of `E_{2n}`, the midpoint value, the expansion at `1/2` and the sums of
  products (Layer 2);
- the relations with Bernoulli polynomials and numbers, `Eₙ(0)`, `Bₙ(1/4)`, even multiplication
  and `E_{2n}` through Bernoulli numbers (Layer 3);
- the Fourier series of the Euler polynomials, the Euler-number form of the Dirichlet beta values
  and the growth of the Euler numbers (Layer 4);
- the facts specific to the powers of `t/(eᵗ − 1)` and `2/(eᵗ + 1)` (5.1, 6.1), and
  `higherOrderBernoulli`, `norlundPolynomial`, `eulerZeroPowerSeries` and `higherOrderEuler` with
  their API (Layers 5–6);
- the three expressions of the Bernoulli numbers through Stirling numbers (Layer 7).

Consumed, not restated (see the supplier contracts for the hypotheses):
- ClassicalArithmeticCompletion §2.4: the zigzag numbers `zigzag`, the signed `eulerNumber` and
  the tangent–Bernoulli formula. §2.30: `(∑ zigzag(n) Xⁿ/n!) cos X = 1 + sin X`.
  `Suggested.lean` carries local copies of the two definitions, written from the prose
  definition of §2.4.
- SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1, 2.3, 3.3, 10.3: `IsOrthogonalityMeasure`,
  `pairing`, `IsOrthogonal`, the three-term recurrence of monic orthogonal polynomials and
  `IsSheffer`, copied verbatim in `Suggested.lean`. Its "Beyond" list names the Euler polynomials
  as a Sheffer system that is not orthogonal; 1.5 is that item.
- [ExponentialFormulaAndLabelledStructures][EFLS] §2.2: the exponential generating function of
  the Stirling numbers of the second kind, used in 5.3.
- [StirlingLahAndBellNumbers][SLB] §1.2: the coefficients of the rising and falling factorials
  are the Stirling numbers of the first kind, unsigned and signed (the signed ones defined in
  §1.1), used in 5.3 and 7.3; §2.2: `[n + 1, 2] = n! Hₙ`, used in 5.3.
- Tau Ceti: the formal binomial power `PowerSeries.binomialPow` of a series with constant
  coefficient `1`, its exponent, product, derivative, rescaling and coefficient-map laws, and its
  agreement with `exp(a log f)` over a `ℚ`-algebra (Layers 5–6); the transfer
  `TauCeti.bernoulliFun_ratCast` from Mathlib's `bernoulliFun` to `ℚ` and the midpoint value
  `TauCeti.bernoulli_eval_inv_two` (Layer 3); the expansion of powers in falling factorials in
  every ring, `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`, and the difference of
  falling factorials, `TauCeti.fwdDiff_descPochhammer_succ_eval` (7.1).

Not owned here:
- Alternating permutations, André's theorem, `sec + tan` as a formal and as an analytic
  series, its radius of convergence and divergence on the boundary are ClassicalArithmeticCompletion
  §§2.29, 2.30, 2.44 and 2.49; the Bernoulli generating function on its disc of convergence and
  its divergence on and beyond `|z| = 2π` are its §§2.48 and 2.25. Layers 2–4 do not restate
  them.
- The Sheffer and Appell theory in general, and the non-orthogonality of the Bernoulli
  polynomials, are SpecialFunctionsOrthogonalPolynomialsGeneral §10.3.
- The coefficients of `Γ(n + α)/Γ(n + 1)` in the roadmap
  [AnalyticCombinatoricsSingularityAnalysis][ACSA] §2.1 are polynomials in `α` related to Nörlund
  polynomials. This roadmap does not use them, and they do not use it.
- General powers of power series with constant coefficient `1` and their exponent laws are
  Tau Ceti's `PowerSeries.binomialPow` (`TauCeti/RingTheory/PowerSeries/Binomial.lean`); over a
  `ℚ`-algebra they are the formal powers `exp(a log f)` of [FormalLagrangeInversion][FLI] §1.1.
  5.1 and 6.1 state only the facts specific to `t/(eᵗ − 1)` and `2/(eᵗ + 1)`.
  [AsymptoticExpansions][AE] §1.4 owns complex powers of series with constant term `1` in its
  asymptotic-series setting, with their exponent law; Layers 5–6 do not use them.
- The `sech` identity of 2.1 is the even part of ClassicalArithmeticCompletion §2.30 (the
  series `sec X`) transported by the sign twist `X^{2n} ↦ (−1)ⁿ X^{2n}`. It is stated here
  because `eulerPowerSeries` is defined here and no supplier states it in the hyperbolic form.
- Tau Ceti (`TauCeti/NumberTheory/DirichletCharacter/LValues.lean`) evaluates
  `∑_{n ∈ ℤ} χ⁻¹(n) n^{−k}` for a primitive character `χ` modulo `N` and `k ≥ 2` through the
  generalized Bernoulli number of `χ` (defined in
  `TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`):
  `τ(χ) ∑ χ⁻¹(n) n^{−k} = −(2πi)ᵏ B_{k,χ}/(k! N^{k−1})`. At
  the character `χ₄` modulo `4` and odd `k` the sum is `2β(k)`. 4.2 owns only the Euler-number
  form and does not use it.
- Tau Ceti (`TauCeti/RingTheory/PowerSeries/CharacteristicSeries.lean`) has the series
  `t/(1 − e^{−t})`, `(t/2)/sinh(t/2)` and `t/tanh t` with their coefficients in Bernoulli
  numbers and their first terms. They are not powers of `t/(eᵗ − 1)` of general order, and
  Layers 5–6 do not use them.
- The Bernoulli numbers, Bernoulli polynomials and their Fourier series are Mathlib's. Further
  identities of the Bernoulli polynomials are Tau Ceti's
  (`TauCeti/NumberTheory/Bernoulli/Polynomials.lean`: the factorization
  `∑ Bₙ(t) Xⁿ/n! = (∑ Bₙ Xⁿ/n!) e^{tX}`, the midpoint value over `ℚ`, the translation formula
  and the homogenized values; `TauCeti/NumberTheory/ZetaValues.lean`: the transfer from
  `bernoulliFun` to `ℚ`, signs and uniform bounds on `[0, 1]`). No statement of this roadmap is
  about Bernoulli polynomials alone; Layers 3 and 5 use those of them that their routes name. The
  periodic Bernoulli functions and the Euler–Maclaurin formula are used by AsymptoticExpansions;
  this roadmap uses neither.
- Stirling numbers, factorial powers and their connection constants are
  [StirlingLahAndBellNumbers][SLB], and Tau Ceti has the expansion of powers in falling factorials
  in every ring (`TauCeti/RingTheory/Polynomial/Pochhammer.lean`); the Pochhammer symbols of
  complex arguments and the Lah numbers are [SpecialFunctionsGamma][SFG] §4.3. Layers 5 and 7
  use Stirling numbers only through the supplier contracts below.

Boundary in one sentence: a statement about Euler polynomials or numbers, or about Bernoulli or
Euler polynomials of general order, is here, unless it is about alternating permutations or
the `sec + tan` series (ClassicalArithmeticCompletion), or about Sheffer sequences in general
(SpecialFunctionsOrthogonalPolynomialsGeneral).

## Exact supplier contracts

### From [ClassicalArithmeticCompletion][CAC]

- §2.4: `zigzag : ℕ → ℕ` by `zigzag 0 = zigzag 1 = 1` and the odd-index recursion
  `zigzag (m + 1) = ∑_{1 ≤ j ≤ m, j odd} (m choose j) zigzag j · zigzag (m − j)` for `m ≥ 1`.
  `eulerNumber n : ℤ` is `(−1)^{n/2} zigzag n` for even `n` and `0` for odd `n`. The odd-index
  formula is `zigzag (2n+1) = (−1)ⁿ 2^{2n+2}(2^{2n+2} − 1) B_{2n+2}/(2n+2)`. Used in Layers
  2–4, and in 3.2 for the tangent numbers.
- §2.30: over every commutative `ℚ`-algebra `A`,
  `(∑ zigzag(n) Xⁿ/n!) · PowerSeries.cos A = 1 + PowerSeries.sin A`. Used in 2.1.

### From [SpecialFunctionsOrthogonalPolynomialsGeneral][SOPG]

- §2.1: `IsOrthogonalityMeasure μ`, every moment finite and the support infinite, and
  `pairing μ p q = ∫ p q dμ`. §2.3: `IsOrthogonal μ p`, with `natDegree (p n) = n`,
  `p n ≠ 0` and `pairing μ (p m) (p n) = 0` for `m ≠ n`; and its characterization of an
  orthogonal system as nonzero scalar multiples of the monic orthogonal polynomials of `μ`.
  Used in 1.5.
- §3.3: for an orthogonality measure the monic orthogonal polynomials satisfy
  `p_{n+1} = (x − αₙ) pₙ − βₙ p_{n−1}` with `βₙ > 0` for `n ≥ 1`. Used in 1.5.
- §10.3: `IsSheffer p f u` over a `ℚ`-algebra, with `f(0) = 1`, `u(0) = 0`, `u′(0) = 1`,
  `deg pₙ = n` and `∑ pₙ tⁿ/n! = f(t) exp(x u(t))`. Used in 1.5. Its Sheffer and
  non-orthogonality theorems for the Bernoulli polynomials are the models for 1.5.

### From [ExponentialFormulaAndLabelledStructures][EFLS]

- §2.2: over `ℚ`, `k!` times the exponential generating series of `n ↦ S(n, k)` is
  `(exp − 1)^k`, for every `k`. Used in 5.3 (negative orders).

### From [StirlingLahAndBellNumbers][SLB]

- §1.2: over every semiring the coefficient of `Xᵏ` in the rising factorial
  `X(X + 1) ⋯ (X + n − 1)` is `[n, k]`, and over every ring the coefficient of `Xᵏ` in the
  falling factorial `X(X − 1) ⋯ (X − n + 1)` is the signed number `s(n, k)`, which by the
  definition of §1.1 is `(−1)^{n−k} [n, k]`. Used in 5.3 and 7.3.
- §2.2: over `ℚ`, `[n + 1, 2] = n! Hₙ` for every `n`. Used in 5.3 (harmonic numbers).

### From Mathlib

- Bernoulli numbers and polynomials: `bernoulli`, `bernoulliPowerSeries`,
  `bernoulliPowerSeries_mul_exp_sub_one`, `sum_bernoulli`, `bernoulli_eq_zero_of_odd`,
  `Polynomial.bernoulli`, `Polynomial.bernoulli_def`, `Polynomial.bernoulli_generating_function`,
  `Polynomial.bernoulli_comp_one_add_X`, `Polynomial.bernoulli_eval_zero`. Used in Layers 3, 5
  and 7.
- Polynomials: `Polynomial.eq_of_infinite_eval_eq` (two polynomials over an integral domain that
  agree on an infinite set are equal). Used in 3.1.
- Fourier series and zeta values: `bernoulliFun`, `bernoulliFun_mul` (Raabe, `m ≠ 0`),
  `hasSum_one_div_nat_pow_mul_sin` and `hasSum_one_div_nat_pow_mul_cos` (hypotheses `k ≠ 0`
  and `x ∈ [0, 1]`), `hasSum_zeta_nat`, `hasSum_L_function_mod_four_eval_three`,
  `Real.tendsto_sum_pi_div_four`, `HasSum.tendsto_sum_nat`. Used in 3.1, 3.2 and Layer 4.
- Alternating series and asymptotics: `Antitone.alternating_series_le_tendsto`,
  `Antitone.tendsto_le_alternating_series`, `Asymptotics.isEquivalent_of_tendsto_one`. Used in
  4.3.
- Combinatorics: `Nat.stirlingSecond`, `Nat.stirlingFirst`, `descPochhammer`,
  `descPochhammer_succ_left`,
  `descPochhammer_succ_right`, `ascPochhammer_succ_left`, `harmonic`,
  `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`,
  `fwdDiff_iter_eq_sum_shift`. Used in 5.2, 5.3 and Layer 7.
- Formal power series: `PowerSeries.exp`, `PowerSeries.exp_mul_exp_eq_exp_add`,
  `PowerSeries.rescale`, `PowerSeries.cos`, `PowerSeries.sin`, `PowerSeries.derivative`,
  `PowerSeries.subst`, `PowerSeries.rescale_eq_subst`, `PowerSeries.logOf_exp` (5.1). Used
  throughout.

### From Tau Ceti

- Formal binomial powers (`TauCeti/RingTheory/PowerSeries/Binomial.lean`). For a commutative ring
  `R` with a `BinomialRing` structure, an `R`-algebra `A`, `f : A⟦X⟧` and `r : R`,
  `PowerSeries.binomialPow f r` is Mathlib's binomial series of exponent `r` substituted at
  `f − 1`. For `f(0) = 1`: `PowerSeries.binomialPow_zero` (`f⁰ = 1`, for every `f`),
  `PowerSeries.binomialPow_one` (`f¹ = f`), `PowerSeries.binomialPow_add`
  (`f^{r+s} = f^r f^s`), `PowerSeries.binomialPow_neg_mul` (`f^{−r} f^r = 1`),
  `PowerSeries.binomialPow_neg_natCast` (`f^{−n}` is the `n`-th power of the inverse of `f`),
  `PowerSeries.binomialPow_mul` (`(fg)^r = f^r g^r`), `PowerSeries.mul_derivative_binomialPow`
  (`f D(f^r) = r f^r Df`), `PowerSeries.rescale_binomialPow` (rescaling commutes with the power),
  `PowerSeries.map_binomialPow` (a ring map `φ : R → S` of binomial rings sends `f^r` over `R` to
  `(φ f)^{φ r}`), and, over a `ℚ`-algebra `A`, `PowerSeries.subst_exp_smul_logOf`
  (`exp(r log f) = f^r`). Used in 5.1–5.3 and 6.1–6.2, with `R = A = K`, and with `R = A = ℚ[X]`
  for the Nörlund polynomials.
- Bernoulli polynomials. `TauCeti.bernoulliFun_ratCast` (`TauCeti/NumberTheory/ZetaValues.lean`):
  `bernoulliFun k x = Bₖ(x)` for rational `x`. `TauCeti.bernoulli_eval_inv_two`
  (`TauCeti/NumberTheory/Bernoulli/Polynomials.lean`): `Bₙ(1/2) = (2/2ⁿ − 1) Bₙ` in `ℚ`, for
  every `n`. Used in 3.1 and 3.2.
- Factorial powers (`TauCeti/RingTheory/Polynomial/Pochhammer.lean`).
  `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`: in every ring,
  `xᵐ = ∑_{j ≤ m} S(m, j) x(x − 1) ⋯ (x − j + 1)`. `TauCeti.fwdDiff_descPochhammer_succ_eval`: in
  every ring, the forward difference of the falling factorial of degree `n + 1` is `n + 1` times
  the one of degree `n`. Used in 7.1.

## Beyond this roadmap

- **Euler–Boole summation.** The Euler analogue of the Euler–Maclaurin formula, with the
  periodic Euler functions `Ẽₙ` (DLMF §24.17(i), p. 597).
- **Inequalities and zeros.** Bounds on `|E_{2n}|` and on `Eₙ(x)` on `[0, 1]` (DLMF §24.9,
  p. 593), and the real and multiple zeros of `Eₙ` (DLMF §24.12(ii) and (iv), p. 594), of which
  1.5 uses the factorization of (iv).
- **Congruences.** Kummer-type congruences for Euler numbers (DLMF §24.10, p. 593).
- **Bernoulli numbers of the second kind and degenerate Bernoulli numbers.**
  `n! bₙ = −B_n^{(n−1)}/(n − 1)` (DLMF 24.16.6, p. 596) and DLMF 24.16.7–24.16.8,
  which build on Layer 5.
- **The logarithmic generating function** `(ln(1 + t)/t)^ℓ = ℓ ∑ B_n^{(ℓ+n)} tⁿ/((ℓ + n) n!)`
  (DLMF 24.16.4, p. 596), for which formal logarithms and powers of `ln(1 + t)/t` are needed.
- **Hankel determinants** of Euler numbers and polynomials, and continued fractions for their
  generating functions.
- **The case `n = 0` of the Fourier series** (`E₀(x) = 1`, a conditionally convergent square
  wave), which needs Fourier analysis beyond Mathlib's absolutely convergent series.

## Prior formalization

- [lean-COMB][lean-COMB] (Apache-2.0), by the author of this roadmap, at commit 8341dcc (module
  paths below), proves without `sorry` a first version of much of Layers 1–3, 4.2, 5.1–5.2 and 7.1.
  It was written to the GAPS statements of that project, not to this roadmap, and is a source,
  not the specification:
  - COMB/Euler/Basic.lean: COMB.Polynomial.euler, defined by the expansion about `1/2` (2.2
    here) rather than by the recurrence; COMB.eulerNumber, an integer defined by the `cosh`
    recurrence rather than through the zigzag numbers; eulerNumberPowerSeries with
    eulerNumberPowerSeries_mul_exp_add_exp_neg (2.1); euler_generating_function (1.1, the same
    product form); eulerNumber_eq_two_pow_mul_eval (2.2); derivative_euler,
    euler_comp_one_sub_X and euler_comp_X_add_one_add (1.2–1.3).
  - COMB/Euler/Bernoulli.lean: eq_euler_of_comp_X_add_one_add (1.3), euler_eq_bernoulli (3.1)
    and euler_eval_zero (3.2), in the forms used here.
  - COMB/Euler/DirichletBeta.lean: bernoulli_two_mul_add_one_eval_inv_four (the odd case of
    3.2), hasSum_dirichletBeta_two_mul_add_one and
    tendsto_sum_range_dirichletBeta_two_mul_add_one (4.2). It has no Fourier series of the Euler
    polynomials.
  - COMB/Euler/Alternating.lean: alternating permutations and zigzagNumber, which belong to
    ClassicalArithmeticCompletion.
  - COMB/Bernoulli/Stirling.lean: bernoulli_eq_sum_stirlingSecond (7.1), through a private
    umbral functional, the route of 7.1.
  - COMB/Bernoulli/HigherOrder.lean: bernoulliPowerSeriesPow with bernoulliPowerSeriesPow_add
    and bernoulliPowerSeriesPow_natCast (5.1, with the power defined as Mathlib's binomial
    series substituted into `F − 1`, as Tau Ceti's `PowerSeries.binomialPow` is);
    Polynomial.higherOrderBernoulli with
    its generating
    function, order `1`, the addition formula eval_add_higherOrderBernoulli_add and the closed
    form higherOrderBernoulli_natCast_succ_self (5.2, the closed form written as a product over
    range n instead of a Pochhammer polynomial). It has no Nörlund polynomial, complementary
    argument or recurrence in the order, and no Euler polynomials of higher order.
- [lean-DLMF][lean-DLMF] (Apache-2.0), by the author of this roadmap, at commit 0d91fdb,
  formalizes much of DLMF chapter 24 with its own names. Its files on the zeros of the Euler
  polynomials contain `sorry`.
  - DLMFMathlib/NumberTheory/EulerPolynomials.lean: Polynomial.euler by the recursion of 1.1,
    and eulerNumber as the rational number `2ⁿ Eₙ(1/2)`.
  - DLMF/BernoulliEuler/Series.lean: the Fourier series 24.8.4–24.8.5
    (hasSum_sin_odd_eulerFun, hasSum_cos_odd_eulerFun).
  - DLMF/BernoulliEuler/RelatedNumbers.lean: 24.15.6–24.15.8 (bernoulli_eq_sum_stirlingSecond,
    bernoulli_eq_sum_stirlingSecond_choose, sum_stirlingFirst_mul_bernoulli).
  - DLMF/BernoulliEuler/PolynomialIntegrals.lean: 24.14.3–24.14.4.
  - DLMF/BernoulliEuler/Asymptotics.lean: 24.11.3 (eulerNumber_two_mul_isEquivalent).
  - DLMF/BernoulliEuler/Basic/HigherOrder.lean and Basic/ComplexOrder.lean: Nörlund
    polynomials and Bernoulli and Euler polynomials of integer and of complex order
    (norlundPolynomial, bernoulliOrder, eulerOrder, bernoulliPolynomial, eulerPolynomial).
  - DLMF/BernoulliEuler/Properties/: the multiplication formulas and the values at `1/4`.

[CAC]: ../ClassicalArithmeticCompletion/README.md
[SOPG]: ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[SFG]: ../SpecialFunctionsGamma/README.md
[EFLS]: ../ExponentialFormulaAndLabelledStructures/README.md
[FLI]: ../FormalLagrangeInversion/README.md
[SLB]: ../StirlingLahAndBellNumbers/README.md
[ACSA]: ../AnalyticCombinatoricsSingularityAnalysis/README.md
[AE]: ../AsymptoticExpansions/README.md
[lean-COMB]: https://github.com/bjbraams/lean-COMB
[lean-DLMF]: https://github.com/bjbraams/lean-DLMF

## References

- [Comtet] L. Comtet, *Advanced Combinatorics: The Art of Finite and Infinite Expansions*,
  revised and enlarged edition, D. Reidel, 1974; page numbers are those of this edition. Used:
  §1.14, [14b]–[14d], p. 48; Chapter 1, Exercise 37, p. 89; Chapter 5, Exercise 4, p. 220;
  Chapter 5, Exercise 18, pp. 227–228.
- [DLMF] K. Dilcher, Bernoulli and Euler Polynomials, Chapter 24 of F. W. J. Olver,
  D. W. Lozier, R. F. Boisvert and C. W. Clark (eds.), *NIST Handbook of Mathematical
  Functions*, Cambridge University Press, 2010; page numbers are those of the printed Handbook
  (the online DLMF has the same equation numbers and no pages). Used: 24.2.6–24.2.10, p. 588;
  Table 24.2.2, p. 589; 24.4.2, 24.4.4, 24.4.6, 24.4.8, p. 589; 24.4.13, 24.4.14, 24.4.15,
  24.4.17, 24.4.19, 24.4.20, 24.4.21, 24.4.22, 24.4.23, 24.4.26, 24.4.28, 24.4.31, 24.4.35,
  p. 590; 24.5.2, 24.5.4, 24.5.5, p. 591; 24.8.4–24.8.5, p. 592; §24.9 and §24.10, p. 593;
  24.11.3, p. 593; §24.12, p. 594; 24.14.3–24.14.4, p. 595; 24.15.2, p. 595; Table 24.15.1,
  24.15.6–24.15.8, 24.16.1–24.16.9, p. 596; §24.17(i), p. 597.
- [Roman] S. Roman, *The Umbral Calculus*, Pure and Applied Mathematics 111, Academic Press,
  1984; page numbers are those of the Academic Press edition. Chapter 4, §2 "Appell Sequences",
  has subsections 2.2 and 2.3, cited as §4.2.2 and §4.2.3. Used: §4.2.2, "The Bernoulli
  polynomials", pp. 93–100, with (4.2.4), p. 94, (4.2.6), p. 95, and (4.2.7), p. 96; §4.2.3, "The
  Euler polynomials", pp. 100–106, with (4.2.11), p. 103.
