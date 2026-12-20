# Roadmap: Hadamard products, diagonals and D-finite series

**Summary.** Three classes of formal power series in one variable over a field `K` are nested:
rational series `P/Q`, algebraic series `f` with `P(x, f) = 0` for a nonzero polynomial `P`, and
D-finite series, which satisfy a linear differential equation `∑ pᵢ(x) f⁽ⁱ⁾ = 0` with polynomial
coefficients `pᵢ`, the last one nonzero. This roadmap builds the two coefficientwise operations
that move between the classes, the Hadamard product `∑ aₙ bₙ xⁿ` of `∑ aₙ xⁿ` and `∑ bₙ xⁿ` and
the diagonal `∑ a(n, n) xⁿ` of a series in two variables, and proves the classical closure
theorems:
- the Hadamard product of two rational series is rational, over every field;
- over a field of characteristic `0`, the Hadamard product of a rational and an algebraic series
  is algebraic;
- over every field, the diagonal of a rational series in two variables is algebraic;
- P-recursive sequences, those satisfying `∑ qⱼ(n) a(n + j) = 0` for all `n ≥ 0` with
  polynomial `qⱼ`, the last one nonzero, are closed under termwise products; a series is D-finite
  exactly when its coefficient sequence is P-recursive, so D-finite series are closed under
  Hadamard products;
- every algebraic series is D-finite; in characteristic `0` a series annihilated by a nonzero
  polynomial of degree `d` in `y` satisfies a differential equation of order at most `d`;
- if `f` is D-finite and `g` is algebraic with `g(0) = 0`, then `f(g)` is D-finite.

The D-finite statements hold over every field because in characteristic `p > 0` the `p`-th
derivative of every series vanishes, so that every series is D-finite there; the substance is in
characteristic `0`. The roadmap also gives each object its basic API: the Hadamard product as a
bilinear map with its identity `1/(1 − x)`, its action of rescaling and of the Euler operator
`x d/dx`; the diagonal in any finite number of variables; rational series in several variables;
the closure of algebraic series under rescaling, inversion, substitution and, in characteristic
`0`, differentiation; P-recursive sequences with shifts, tails and partial sums; and D-finite
series under integration, as a subalgebra, with the orders `r + s` and `r s` of equations for sums
and products of series satisfying equations of orders `r` and `s`.

The roadmap rests on Tau Ceti's D-finite series (`PowerSeries.IsDFinite`), with its closure under
sums and products and its characterization by finitely generated modules of derivatives, and on
[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) §2.26, whose rationality
predicate and characterization by linearly generated coefficient sequences it uses for one-variable
rational series. Mathlib supplies algebraic elements over a domain, which give the subring of
algebraic series, and the Weierstrass preparation and division theorems over a complete local ring,
which drive the diagonal theorem in every characteristic.
[DiophantineApproximationAndTranscendence](../DiophantineApproximationAndTranscendence/README.md)
§5.1 uses the same D-finite series for Siegel's E- and G-functions and owns the minimal order,
minimal equations and singular points.

Layer 1 defines the Hadamard product and the diagonal. Layer 2 treats rational series: arbitrary
denominators, the shift characterization, Hadamard products, and rational series in several
variables. Layer 3 proves the closure properties of algebraic series. Layer 4 proves the two
algebraicity theorems: rational ⊙ algebraic, and diagonals of bivariate rational series. Layer 5
defines P-recursive sequences, proves that D-finiteness is P-recursiveness of the coefficients, and
adds to the D-finite API: characteristic `p`, integration, the subalgebra and the orders of
equations for sums and products. Layer 6 proves the closure of D-finite series under Hadamard
products and algebraic substitution and that algebraic series are D-finite.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti, the statements
below that carry a Lean name, each with every conclusion this README attaches to it, together
with the definitions they need. The headline theorems are the shift characterization of rational
series (2.1), Hadamard products of rational series (2.2), the closure of algebraic series under
rescaling, inversion, substitution, differentiation and algebraic extension of the coefficient
field (3.1), rational ⊙ algebraic (4.1), the diagonal theorem (4.2), D-finite iff P-recursive and
termwise products (5.1), the orders of equations for sums and products (5.2), and the closure
theorems 6.1–6.3. They are stated there with `sorry`, and so are the supporting targets that
their routes use: the diagonals of `f(x) g(y)` and of `f(x y)` (1.2), arbitrary denominators and
rescaling (2.1), the inverse, the one-variable item and the normal form of 2.3, the binomial
identity (4.1), and shifts, tails and partial sums (5.1). Further targets, also with `sorry`, are
the degree and derivative items of 3.2, the two characterizations of 5.3, and the inhomogeneous
order bound of 6.2. The other statements with
a Lean name are API of the
definitions and are proved there: every item of 1.1; the coefficient lemma, linearity, unit and
one-variable items of 1.2; coefficient fields in 2.1; polynomials and ring operations in 2.3; the
rational item of 3.1; positive characteristic in 5.1 and 5.2; and integration and membership in
the subalgebra in 5.2. `Suggested.lean` is not an exhaustive acceptance test: the consequences
that this README states in prose, with their routes, are to be proved as well.

Suggested home: `TauCeti/RingTheory/PowerSeries/Hadamard.lean` (Layer 1),
`TauCeti/RingTheory/PowerSeries/Rational.lean` (Layer 2),
`TauCeti/RingTheory/PowerSeries/Algebraic.lean` (Layers 3–4), and files beside
`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean` for Layers 5–6.

## Conventions

- **Series.** Mathlib's `PowerSeries R` (`R⟦X⟧`) and `MvPowerSeries σ R`, with
  `PowerSeries.rescale`, `PowerSeries.subst`, `PowerSeries.map` and the derivative `d⁄dX`. A
  series in two variables is a `MvPowerSeries (Fin 2) K` in `x = X 0` and `y = X 1`; the series
  `f(x)` and `g(y)` are `f.toMvPowerSeries 0` and `g.toMvPowerSeries 1`
  (`PowerSeries.toMvPowerSeries`).
- **Polynomial coefficients.** A polynomial `p ∈ k[X]` acts on `K⟦X⟧` through Mathlib's algebra
  instance `PowerSeries.algebraPolynomial`, so `p • f` is the product of `f` with the image of
  `p`. This is the action in Tau Ceti's `PowerSeries.IsDFinite` and in Mathlib's `IsAlgebraic`.
- **Rational series.** In one variable, `Sequences.IsRational f` is the predicate of
  [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) §2.26:
  `f * Q = P` for polynomials with `Q.coeff 0 ≠ 0`. `Suggested.lean` carries a verbatim copy.
  In several variables, `MvPowerSeries.IsRational F` asks for `Q * F = P` with polynomials
  `P, Q` and `Q ≠ 0` (2.3), which in one variable is equivalent to the predicate of §2.26 (2.1).
- **Algebraic series** are the `f : K⟦X⟧` with `IsAlgebraic K[X] f`; they form Mathlib's
  subalgebra `Subalgebra.algebraicClosure K[X] K⟦X⟧`.
- **D-finite series** are Tau Ceti's `PowerSeries.IsDFinite k f`
  (`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`) for a field `k` and a commutative `k`-algebra
  `K`: `∑ i ≤ n, pᵢ • f⁽ⁱ⁾ = 0` with `pᵢ ∈ k[X]` and `pₙ ≠ 0`. Such a family
  `p : Fin (n + 1) → k[X]` is an *equation of order `n`* for `f`; the order statements of 5.2 and
  6.2 assert the existence of an equation of order at most a bound, and no minimal order is
  defined here. P-recursive sequences evaluate the polynomial coefficients at `(n : k)`.
- **Characteristic.** Every statement holds over every field unless `[CharZero K]` is written.
  Over a field of characteristic `p > 0` every series is D-finite and every sequence is
  P-recursive (5.1, 5.2); the D-finite theorems of Layer 6 are therefore stated without a
  characteristic hypothesis and are proved by cases on the characteristic.
- **Junk values.** Mathlib's `PowerSeries.inv` and `MvPowerSeries.inv` are `0` on series with
  zero constant coefficient (`PowerSeries.inv_eq_zero`, `MvPowerSeries.inv_eq_zero`); the
  inversion statements hold with this value. `PowerSeries.subst g f` is a junk value unless
  `PowerSeries.HasSubst g`; every substitution statement carries `constantCoeff g = 0`.
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in the namespace `TauCetiRoadmap.HadamardProductsAndDFiniteSeries`, with
  Mathlib-style namespaces inside it.

## Layer 1: Hadamard products and diagonals

### 1.1 The Hadamard product

For a commutative semiring `R`, the Hadamard product of `f = ∑ aₙ Xⁿ` and `g = ∑ bₙ Xⁿ` is
`hadamard f g = ∑ aₙ bₙ Xⁿ` [EC1, §4.2, p. 471; EC2, §6.1, p. 182; FS, Appendix B.4, p. 748].

- **Definition** (`PowerSeries.hadamard`, `PowerSeries.coeff_hadamard`): `mk fun n ↦ aₙ * bₙ`.
- **Bilinearity** (`PowerSeries.hadamardBilin`, `PowerSeries.hadamardBilin_apply`): the
  Hadamard product as an `R`-bilinear map `R⟦X⟧ →ₗ[R] R⟦X⟧ →ₗ[R] R⟦X⟧`.
- **Commutative monoid** (`PowerSeries.hadamard_comm`, `PowerSeries.hadamard_assoc`,
  `PowerSeries.mk_one_hadamard`): commutative and associative, with identity the geometric
  series `mk 1 = ∑ Xⁿ`.
- **The constant one** (`PowerSeries.one_hadamard`): `hadamard 1 f = C (constantCoeff f)`.
- **Monomials** (`PowerSeries.monomial_hadamard`):
  `hadamard (monomial n a) f = monomial n (a * coeff n f)`.
- **Rescaling** (`PowerSeries.mk_pow_hadamard`): `hadamard (mk (c ^ ·)) f = rescale c f`.
- **Euler operator** (`PowerSeries.mk_natCast_hadamard`):
  `hadamard (mk fun n ↦ (n : R)) f = X * d⁄dX f`.
- **Coefficient maps** (`PowerSeries.map_hadamard`): for a ring homomorphism `φ : R →+* S`,
  `map φ (hadamard f g) = hadamard (map φ f) (map φ g)`.

*Proof route.* Every item is a comparison of coefficients through `PowerSeries.coeff_mk`,
`PowerSeries.coeff_rescale`, `PowerSeries.coeff_monomial`, `PowerSeries.coeff_derivative` and
`PowerSeries.coeff_map`.

**Checks.**
- `hadamard (1 + X) (1 + X) = 1 + X`, while `(1 + X) * (1 + X) = 1 + 2X + X²`: the Hadamard
  product is not the Cauchy product.
- Negative control for the identity: `hadamard 1 (exp ℚ) = 1`, not `exp ℚ`; the identity is
  `mk 1 = (1 − X)⁻¹`, and `hadamard (mk 1) (exp ℚ) = exp ℚ`.
- `hadamard (1 − 2X)⁻¹ (1 − 3X)⁻¹ = (1 − 6X)⁻¹` over `ℚ`.
- `hadamard (1 − X)⁻² (1 − X)⁻² = (1 + X)/(1 − X)³`: the coefficients are `(n + 1)²`.
- `hadamard (mk fun n ↦ (n : ℚ)) f = X f′` for `f = eˣ/(1 − X)`, checked through `X¹³`.
- `hadamard (7 X³) (exp ℚ) = (7/6) X³`.
- Bilinearity of `hadamardBilin`: `hadamardBilin ((1 − 2X)⁻¹ + 5 (1 − 3X)⁻¹) (exp ℚ)` equals
  `exp(2X) + 5 exp(3X)`, checked through `X¹³`.
- `hadamardBilin X (1 + 2X + 3X²) = 2X`: only the coefficient of `X` survives.
- Scalars in the first argument: `hadamardBilin (3 • (1 − 2X)⁻¹) (1 − 3X)⁻¹ = 3 • (1 − 6X)⁻¹`.
- Negative control: `hadamardBilin 1` is not the identity map, since `hadamardBilin 1 X = 0`.

*Needs:* Mathlib `PowerSeries.mk`, `PowerSeries.rescale`, `PowerSeries.map`,
`PowerSeries.coeff_derivative`.

### 1.2 Diagonals

For a finite type `σ` of variables, the diagonal of `F = ∑ a(ν) X^ν` is the one-variable series
`∑ₙ a(n, …, n) Xⁿ` [EC2, Definition 6.3.1, p. 194].

- **Definition** (`MvPowerSeries.diagonal`, `MvPowerSeries.coeff_diagonal`): the coefficient of
  `Xⁿ` is the coefficient of `∑ i, Finsupp.single i n`.
- **Linearity** (`MvPowerSeries.diagonalLinearMap`, `MvPowerSeries.diagonalLinearMap_apply`):
  the diagonal as an `R`-linear map.
- **Unit** (`MvPowerSeries.diagonal_one`): for nonempty `σ`, `diagonal 1 = 1`.
- **One variable** (`MvPowerSeries.diagonal_powerSeries`): for `σ = Unit`, the diagonal of
  `f : R⟦X⟧` is `f`.
- **Separated variables** (`MvPowerSeries.diagonal_toMvPowerSeries_mul`): in two variables, the
  diagonal of `f(x) g(y)` is `hadamard f g`.
- **Product variable** (`MvPowerSeries.diagonal_subst_X_mul_X`): over a commutative ring, the
  diagonal of `f(x y)` is `f`.

*Proof route.* Coefficient comparisons: `MvPowerSeries.coeff_one`, the coefficients of
`PowerSeries.toMvPowerSeries` (a `MvPowerSeries.rename`), `MvPowerSeries.coeff_mul` restricted to
the antidiagonal of `single 0 n + single 1 n`, and for `f(x y)` the coefficient formula of
`PowerSeries.subst`, where `(x y)ᵐ` contributes only to the monomial `single 0 m + single 1 m`.

**Checks.**
- The diagonal of `(1 − x − y)⁻¹ = ∑ C(i + j, i) xⁱ yʲ` is `∑ C(2n, n) xⁿ`
  [EC2, Example 6.3.2, pp. 194–195].
- The diagonal of `e^y/(1 − 2x)` is `hadamard (1 − 2X)⁻¹ (exp ℚ) = exp(2X)`.
- The diagonal of `(1 − 3xy)⁻¹` is `(1 − 3X)⁻¹`.
- Linearity of `diagonalLinearMap`: the diagonal of `2 (1 − x − y)⁻¹ + 3 (1 − x y)⁻¹` is
  `2 ∑ C(2n, n) Xⁿ + 3 (1 − X)⁻¹`, checked through `X¹³`.
- Negative control for `diagonalLinearMap` (total degree in place of equal exponents):
  `diagonalLinearMap x = 0`, whereas the coefficients of total degree `n` would give `X`.
- `diagonalLinearMap (x y) = X`, so `diagonalLinearMap` is not the zero map.
- Negative control: the diagonal is not multiplicative, since by the two Checks above
  `diagonal (x y) = X` while `diagonal x · diagonal y = 0`.
- For `σ` empty, the diagonal of the constant `c` is `c · mk 1 = c (1 − X)⁻¹`, since the empty
  tuple is "diagonal" at every `n`; this is why `diagonal_one` assumes `Nonempty σ`.

*Needs:* 1.1; Mathlib `PowerSeries.toMvPowerSeries`, `PowerSeries.subst`,
`MvPowerSeries.coeff_mul`.

### Dependencies

Mathlib only.

## Layer 2: rational series

### 2.1 Rational series and their shifts

`K` is a field and `Sequences.IsRational` is the predicate of ClassicalArithmeticCompletion
§2.26, which also proves that rational series form a subring of `K⟦X⟧` closed under Mathlib's
inverse, that they are the expansions of rational functions, and that `∑ aₙ Xⁿ` is rational
exactly when `(aₙ)` is linearly generated.

- **Arbitrary denominators** (`Sequences.isRational_iff_exists_ne_zero`): `f` is rational iff
  `f * Q = P` for polynomials with `Q ≠ 0` [EC2, p. 176].
- **Shifts** (`Sequences.isRational_iff_finiteDimensional_shifts`): `f` is rational iff the
  shifted series `∑ₙ aₙ₊ₘ Xⁿ`, `m ≥ 0`, span a finite-dimensional `K`-subspace of `K⟦X⟧`.
- **Coefficient fields** (`Sequences.IsRational.map`): for a field homomorphism `φ : K →+* L`,
  `map φ f` is rational when `f` is.
- **Rescaling** (`Sequences.IsRational.rescale`): `rescale a f` is rational for every `a : K`,
  including `a = 0`.

*Proof route.* Arbitrary denominators: write `Q = Xᵐ Q₀` with `Q₀.coeff 0 ≠ 0`; comparing the
coefficients below `Xᵐ` in `f * Xᵐ Q₀ = P` shows `Xᵐ ∣ P`, and cancelling `Xᵐ` (a non-zero-divisor)
gives `f * Q₀ = P / Xᵐ`. Shifts: by ClassicalArithmeticCompletion §2.26 rationality is linear
generation of `(aₙ)`; a recurrence `a(n + k) = ∑_{j<k} cⱼ a(n + j)` puts every shift in the span
of the first `k`, and conversely `k + 1` shifts in a space of dimension `k` are linearly dependent
(Mathlib `linearIndependent_le_span'`), which, after dividing by the last (highest-index) nonzero
coefficient of the dependence, is a recurrence. Coefficient fields: map `P` and `Q` (Mathlib
`Polynomial.coeff_map`). Rescaling: `f(aX) Q(aX) = P(aX)`, and `Q(aX)` keeps the constant
coefficient of `Q`.

**Checks.**
- `f = (1 − X)⁻¹` has the pair `Q = X − X²`, `P = X` with `Q.coeff 0 = 0`; the reduced pair is
  `Q₀ = 1 − X`, `P = 1`.
- Negative control: dropping `Q ≠ 0` would make every series rational, with `P = Q = 0`.
- The shifts of `(1 − 2X)⁻¹` are all multiples of it (a one-dimensional span).
- The shifts of `exp ℚ` are `∑ Xⁿ/(n + m)!`, `m ≥ 0`, and are linearly independent, as
  ClassicalArithmeticCompletion §2.26 shows that `exp ℚ` is not rational.

*Needs:* ClassicalArithmeticCompletion §2.26; Mathlib `linearIndependent_le_span'`,
`PowerSeries.rescale`.

### 2.2 Hadamard products of rational series

- **Closure** (`Sequences.IsRational.hadamard`): over every field, the Hadamard product of two
  rational series is rational [EC1, Proposition 4.2.5, p. 471, over `ℂ`; La, Theorem 2.4,
  p. 24].

*Proof route.* Stanley's proof writes the coefficients as quasi-polynomials over `ℂ`; over a
general field use 2.1 instead. The `m`-th shift of `hadamard f g` is the Hadamard product of the
`m`-th shifts of `f` and `g`, so the shifts of `hadamard f g` lie in the image of the product of
the two finite-dimensional shift spans under `PowerSeries.hadamardBilin` (Mathlib
`Submodule.map₂`), which is finite-dimensional.

**Checks.**
- With the Fibonacci numbers `Fₙ`, `∑ Fₙ² Xⁿ = X(1 − X)/((1 + X)(1 − 3X + X²))`, checked
  through `X¹³`; the denominator has degree `3 ≤ 2 · 2`.
- `hadamard (1 − 2X)⁻¹ (1 − 3X)⁻¹ = (1 − 6X)⁻¹` (1.1).

*Needs:* 1.1, 2.1; Mathlib `Submodule.map₂`.

### 2.3 Rational series in several variables

`K` is a field and `σ` any type of variables.

- **Definition** (`MvPowerSeries.IsRational`): `F` is rational if `Q * F = P` for polynomials
  `P, Q : MvPolynomial σ K` with `Q ≠ 0` [EC2, Theorem 6.3.3, p. 195: `F ∈ K[[s, t]] ∩ K(s, t)`].
- **Polynomials** (`MvPowerSeries.isRational_coe`).
- **Ring operations** (`MvPowerSeries.IsRational.add`, `MvPowerSeries.IsRational.neg`,
  `MvPowerSeries.IsRational.mul`).
- **Inverse** (`MvPowerSeries.IsRational.inv`): Mathlib's inverse of a rational series is
  rational, with the junk value `0` when the constant coefficient vanishes.
- **One variable** (`MvPowerSeries.isRational_toMvPowerSeries_iff`): `f.toMvPowerSeries i` is
  rational iff `Sequences.IsRational f`.
- **Denominators with nonzero constant term**
  (`MvPowerSeries.IsRational.exists_constantCoeff_ne_zero`): for finite `σ`, a rational `F` has
  `Q * F = P` with polynomials `P, Q` and `constantCoeff Q ≠ 0` [EC1, Chapter 4, Exercise 2(b), over
  `ℂ`; EC2, proof of Theorem 6.3.3, uses it].

Hence the rational series form a subring of `MvPowerSeries σ K` containing the polynomials; this
is stated in prose.

*Proof route.* Sums and products: common denominator `Q₁ * Q₂`, nonzero since `MvPolynomial σ K` is
a domain. Inverse: if `Q F = P` and `F` is a unit, then `P F⁻¹ = Q` and `P ≠ 0`, since `P = 0`
would force `Q = 0`. One variable: polynomials in `X` map to polynomials in `X i`
(`MvPolynomial.rename`); conversely, if `Q f(X i) = P`, take a monomial `μ` in the variables other
than `i` at which `Q` has a nonzero part `Q_μ ∈ K[X i]`; comparing the parts at `μ` gives
`Q_μ f = P_μ`, and 2.1 applies. Denominators with nonzero constant term: let `𝔪` be the ideal of
the variables and `A` the localization of `MvPolynomial σ K` at `𝔪`, a noetherian local ring. If
`F_n` is the truncation of `F` below total degree `n`, then `P − Q F_n` is a polynomial whose
monomials have total degree at least `n`, so `P ∈ Q A + 𝔪ⁿ A` for every `n`; Krull's intersection
theorem in `A/QA` (Mathlib `Ideal.iInf_pow_eq_bot_of_isLocalRing`) gives `P = Q P′/Q′` with
`Q′ ∉ 𝔪`, and then `Q′ F = P′`, since `Q ≠ 0` is a non-zero-divisor of `MvPowerSeries σ K`.

**Checks.**
- `(1 − x − y)⁻¹` is rational, with `Q = 1 − x − y` and `P = 1`.
- `(1 − x − y − x y)⁻¹` is rational, with `Q = 1 − x − y − x y` and `P = 1`.
- `(1 − x y)⁻¹` is rational, with `Q = 1 − x y` and `P = 1`.
- `exp(x)` is not rational in two variables, by the one-variable item and
  ClassicalArithmeticCompletion §2.26.
- Negative control: without `Q ≠ 0` every series is rational.
- `F = 1` has the pair `Q = x y`, `P = x y` with `constantCoeff Q = 0`; the normal form is
  `Q = P = 1`.

*Needs:* 2.1; Mathlib `MvPolynomial`, `MvPowerSeries.inv_eq_zero`,
`Ideal.iInf_pow_eq_bot_of_isLocalRing`, `Localization.AtPrime`.

### Dependencies

Layer 1; ClassicalArithmeticCompletion §2.26.

## Layer 3: algebraic series

### 3.1 Closure properties of algebraic series

`K` is a field. That the algebraic series form a subring of `K⟦X⟧` containing the rational series
[EC2, Definition 6.1.1, p. 174, and p. 176] is Mathlib's `Subalgebra.algebraicClosure K[X] K⟦X⟧`
together with the first item below.

- **Rational series** (`Sequences.IsRational.isAlgebraic`): a rational series is algebraic
  [EC2, p. 174].
- **Rescaling** (`PowerSeries.isAlgebraic_rescale`): `rescale a g` is algebraic for every `a`.
- **Inverse** (`PowerSeries.isAlgebraic_inv`): `g⁻¹` is algebraic, with Mathlib's junk value `0`
  when `constantCoeff g = 0` [KP, Theorem 6.3(2), p. 124, in characteristic `0`].
- **Substitution** (`PowerSeries.isAlgebraic_subst`): if `g` and `h` are algebraic and
  `constantCoeff h = 0`, then `g.subst h` is algebraic [KP, Theorem 6.3(5), p. 124, in
  characteristic `0`].
- **Derivative** (`PowerSeries.isAlgebraic_derivative`): in characteristic `0`, `d⁄dX g` is
  algebraic [EC2, (6.12), p. 183; KP, Theorem 6.3(1), p. 124].
- **Coefficient fields** (`PowerSeries.isAlgebraic_map_algebraMap_iff`): for an algebraic field
  extension `L/K`, `map (algebraMap K L) g` is algebraic over `L[X]` iff `g` is algebraic over
  `K[X]` [EC2, proof of Theorem 6.3.3, p. 195].

*Proof route.* Rational: `f * Q = P` gives the polynomial `Q • Y − P` in `K[X][Y]`, nonzero as
`Q ≠ 0`. Rescaling: for `a ≠ 0`, transport `P(X, g) = 0` along `rescale a` and
`Polynomial.compRingHom (C a * X)` (Mathlib `IsAlgebraic.ringHom_of_comp_eq`); for `a = 0`,
`rescale 0 g` is a constant. Inverse: if `constantCoeff g = 0` the inverse is `0`; otherwise
`P(X, g) = 0` with `P` of degree `d` gives `Pʳᵉᵛ(X, g⁻¹) = 0` for the reverse `Polynomial.reverse`,
nonzero since the leading coefficient of `P` is its constant coefficient. Substitution:
`PowerSeries.subst h` is a `K`-algebra homomorphism (Mathlib `PowerSeries.substAlgHom`), so
`∑ pᵢ(h) Yⁱ` vanishes at `g.subst h`; its coefficients `pᵢ(h)` are algebraic (Mathlib
`Subalgebra.algebraicClosure`), and it is nonzero because a nonzero `h` with zero constant term is
transcendental over `K`: it is not a unit, while an element algebraic over the field `K` is integral
(Mathlib `IsAlgebraic.isIntegral`) and a nonzero integral element of the domain `K⟦X⟧` is a unit
(Mathlib `IsIntegral.isUnit`); `h = 0` gives a constant; so `g.subst h` is algebraic over the
algebraic series and hence over `K[X]` (Mathlib `IsAlgebraic.restrictScalars`). Derivative: take `P`
of least degree in `Y`; in characteristic `0` `P_Y(X, g) ≠ 0`, and differentiating `P(X, g) = 0`
(Mathlib `PowerSeries.derivative_subst` for polynomials, `Polynomial.derivative`) gives
`P_Y(X, g) · g′ = −P_X(X, g)`. Here `P_Y(X, g)` need not be a unit of `K⟦X⟧`, so the inverse item
does not apply; instead `g′` is a root of the nonzero linear polynomial `P_Y(X, g) · Y + P_X(X, g)`,
whose coefficients are algebraic, so `g′` is algebraic over the algebraic series and hence over
`K[X]` (Mathlib `IsAlgebraic.restrictScalars`, as in the substitution item). Coefficient fields:
forward by mapping the polynomial; backward since `L[X]` is integral over `K[X]` (Mathlib
`Algebra.IsIntegral`, `IsAlgebraic.restrictScalars_of_isIntegral`) and
`PowerSeries.map (algebraMap K L)` is an injective `K[X]`-algebra homomorphism (Mathlib
`isAlgebraic_algHom_iff`).

**Checks.**
- The Catalan series `C = ∑ Cₙ Xⁿ` satisfies `X C² − C + 1 = 0`, checked through `X¹³`.
- `B = ∑ C(2n, n) Xⁿ` satisfies `(1 − 4X) B² = 1`, checked through `X¹³`.
- Inverse: `1/C = 1 − X C`, checked through `X¹³`.
- Derivative: `B′ = 2B/(1 − 4X)`, checked through `X¹³`.
- The Motzkin series `M = ∑ Mₙ Xⁿ = (1, 1, 2, 4, 9, 21, 51, …)` equals `C(X²/(1 − X)²)/(1 − X)`,
  a substitution of `h = X²/(1 − X)²` with `h(0) = 0`, and satisfies `X² M² + (X − 1) M + 1 = 0`.
- `rescale 0 B = 1` is algebraic, so the rescaling item needs no `a ≠ 0`.

*Needs:* 2.1; Mathlib `Subalgebra.algebraicClosure`, `IsAlgebraic.ringHom_of_comp_eq`,
`Polynomial.compRingHom`, `Polynomial.derivative`,
`Polynomial.reverse`, `PowerSeries.substAlgHom`, `IsAlgebraic.isIntegral`, `IsIntegral.isUnit`,
`IsAlgebraic.restrictScalars`, `IsAlgebraic.restrictScalars_of_isIntegral`,
`isAlgebraic_algHom_iff`, `PowerSeries.derivative_subst`; ClassicalArithmeticCompletion §2.26.

### 3.2 The degree of an algebraic series and derivatives in `K(x, f)`

`K` is a field. A series `f : K⟦X⟧` is read in `K⸨X⸩` (Mathlib's `Algebra K⟦X⟧ K⸨X⸩`), an
extension of the field `RatFunc K` through Mathlib's scoped instance `RatFunc.liftAlgebra`.

- **Degree** (`PowerSeries.algDegree`): `(minpoly (RatFunc K) (f : K⸨X⸩)).natDegree`, the degree
  of the minimal polynomial of `f` over `K(X)`; it is `0` when `f` is transcendental, `minpoly`
  being `0` then [EC2, Definition 6.1.1].
- **Positivity** (`PowerSeries.algDegree_pos_iff`): `0 < algDegree f` iff `IsAlgebraic K[X] f`.
- **Field degree** (`PowerSeries.algDegree_eq_finrank`): for algebraic `f`, `algDegree f` is the
  degree of `K(X)(f)` over `K(X)` [EC2, §6.1].
- **Annihilators** (`PowerSeries.algDegree_le_natDegree`, `PowerSeries.exists_natDegree_eq_algDegree`):
  every nonzero `P ∈ K[X][Y]` with `aeval f P = 0` has `algDegree f ≤ P.natDegree`, and some
  nonzero annihilator has degree exactly `algDegree f`; so the degree is the least `d` in
  Stanley's (6.2).
- **Degree one** (`PowerSeries.algDegree_eq_one_iff`): `algDegree f = 1` iff
  `Sequences.IsRational f`.
- **Derivatives** (`PowerSeries.iterate_derivative_mem_adjoin`): in characteristic `0`, for
  algebraic `f`, every iterated derivative `(d⁄dX)^[i] f`, read in `K⸨X⸩`, lies in `K(X)(f)` [EC2,
  (6.12), p. 183].

*Proof route.* Algebraicity over `K[X]` and over `RatFunc K` agree (Mathlib
`IsFractionRing.isAlgebraic_iff`, with `isAlgebraic_algHom_iff` for the injective map
`K⟦X⟧ → K⸨X⸩`). Field degree: Mathlib `IntermediateField.adjoin.finrank`. Annihilators: clearing
the denominators of `minpoly` gives an annihilator in `K[X][Y]` of the same degree, and every
annihilator, mapped to `RatFunc K`, is a multiple of `minpoly` (Mathlib `minpoly.dvd`). Degree
one: a linear annihilator `Q Y − P` gives `f Q = P` with `Q ≠ 0`, and 2.1 (arbitrary
denominators) applies; conversely 3.1 (rational series). Derivatives: as in the derivative item
of 3.1, `P_Y(X, f) f′ = −P_X(X, f)` with `P_Y(X, f) ≠ 0`, so
`f′ = −P_X(X, f)/P_Y(X, f) ∈ K(X)(f)`; the derivation of `K⸨X⸩` maps `K(X)` to itself and `f` into
`K(X)(f)`, so it maps `K(X)(f)` to itself, and the iterates follow by induction.

*Needs:* 2.1, 3.1; Mathlib `minpoly`, `minpoly.dvd`, `IntermediateField.adjoin`,
`IntermediateField.adjoin.finrank`, `IsFractionRing.isAlgebraic_iff`, `isAlgebraic_algHom_iff`,
`RatFunc.liftAlgebra`.

**Checks.**
- The Catalan series has degree `2`: it is a root of `X Y² − Y + 1` and is not rational.
- `(1 − X)⁻¹` has degree `1`, although its annihilator `(1 − X) Y − 1` has total degree `2`: the
  degree counts `Y` only.
- `algDegree (exp ℚ) = 0`, the value for a transcendental series.
- `B = (1 − 4X)^{−1/2}`: `B′ = 2B/(1 − 4X) ∈ ℚ(X)(B)`; for the Catalan series,
  `C′ = (1 − (1 − 2X) C)/(X (1 − 4X)) ∈ ℚ(X)(C)`.

### Dependencies

Layer 2; ClassicalArithmeticCompletion §2.26.

## Layer 4: algebraic Hadamard products and diagonals

### 4.1 Rational times algebraic

- **Binomial identity** (`PowerSeries.factorial_smul_hadamard_mk_choose`): over every
  commutative ring, `m! · hadamard (∑ₙ C(m + n, m) aⁿ Xⁿ) g = (d⁄dX)ᵐ (Xᵐ · g(aX))`.
- **Rational ⊙ algebraic** (`Sequences.IsRational.isAlgebraic_hadamard`): over a field of
  characteristic `0`, the Hadamard product of a rational series and an algebraic series is
  algebraic [EC2, Proposition 6.1.11, p. 182; La, Theorem 4.15, p. 57].

*Proof route.* The binomial identity compares the coefficient of `Xⁿ`: `Xᵐ g(aX)` has
`aⁿ bₙ` at `Xⁿ⁺ᵐ`, and `(d⁄dX)ᵐ` multiplies it by `(n + 1) ⋯ (n + m) = m! C(m + n, m)`
(Mathlib `PowerSeries.coeff_iterate_derivative`). For the theorem, pass to an algebraic closure
`L` of `K` (Mathlib `AlgebraicClosure`); rationality maps to `L` (2.1) and the Hadamard product
commutes with the map (1.1), so by 3.1 (coefficient fields) it suffices to work over `L`. Induct
on the degree of a denominator `Q ≠ 0` (2.1). If `Q` has no root other than `0`, `Q = c Xᵏ` and
`f` is a polynomial, and `hadamard f g` is a polynomial. Otherwise split off the full power
`(X − β)ᵐ` at a root `β ≠ 0` (Mathlib `Polynomial.pow_mul_divByMonic_rootMultiplicity_eq`); by
Bézout for the coprime factors, `f` is a sum of a series with denominator of smaller degree and an
`L`-combination of the series `(1 − β⁻¹X)^{−j−1} = ∑ C(j + n, j) β⁻ⁿ Xⁿ`, `j < m`, plus a
polynomial. The binomial identity, divided by `j!` (characteristic `0`), writes the Hadamard
product of the latter with `g` through rescaling, multiplication by `Xʲ` and differentiation,
which preserve algebraicity (3.1).

**Checks.**
- `hadamard (1 − 2X)⁻¹ C = C(2X)`, which satisfies `2X y² − y + 1 = 0`.
- `hadamard (1 − X)⁻² C = (X C)′`, the series `∑ (n + 1) Cₙ Xⁿ`.
- Binomial identity at `m = 2`, `a = 3`, `g = C`: `2 · ∑ C(n + 2, 2) 3ⁿ Cₙ Xⁿ = (X² C(3X))″`,
  checked through `X¹³`; at `m = 0` it is `hadamard (mk (3 ^ ·)) g = rescale 3 g` (1.1).

*Needs:* 1.1, 2.1, 3.1; Mathlib `AlgebraicClosure`, `IsAlgClosed`,
`Polynomial.pow_mul_divByMonic_rootMultiplicity_eq`, `PowerSeries.coeff_iterate_derivative`.

### 4.2 Diagonals of bivariate rational series

- **Diagonal theorem** (`MvPowerSeries.IsRational.isAlgebraic_diagonal`): over every field `K`,
  the diagonal of a rational series in two variables is algebraic [EC2, Theorem 6.3.3, p. 195;
  Me, Proposition 3.7, p. 103].

*Proof route.* Stanley proves the theorem in characteristic `0` with Puiseux series and remarks, in
the first paragraph of the proof [EC2, p. 195], that it holds over every field; the route here
replaces Puiseux's theorem by Weierstrass preparation over the complete local ring `A = K⟦t⟧`,
which holds in every characteristic. Let `Q F = P` with `Q ≠ 0`.
If `y ∣ Q`, write `Q = y Q′`; then `y` divides `P = y (Q′ F)` in `K⟦x, y⟧`, hence in
`MvPolynomial (Fin 2) K` by comparing coefficients, and cancelling the non-zero-divisor `y` gives
`Q′ F = P / y`; repeating, one may assume `y ∤ Q`. Let `φ : A⟦s⟧ → K⟦x, y⟧` be the injective ring
homomorphism `∑ₘ cₘ(t) sᵐ ↦ ∑ₘ cₘ(x y) xᵐ`, that is `s ↦ x`, `t ↦ x y`, defined coefficientwise: the
monomial `tʲ sᵐ` goes to `xᵐ⁺ʲ yʲ`, so `xⁱ yʲ` comes from `tʲ sⁱ⁻ʲ` when `i ≥ j` and from nothing
otherwise. For `D` at least the degrees of `P` and `Q` in `y`, the polynomials
`R(s, t) = sᴰ Q(s, t/s)` and `N(s, t) = sᴰ P(s, t/s)` lie in `K[t][s] ⊂ A⟦s⟧`, with `φ(R) = xᴰ Q`
and `φ(N) = xᴰ P`, so `F · φ(R) = φ(N)` in `K⟦x, y⟧`, and `R(s, 0) = sᴰ Q(s, 0) ≠ 0` since `y ∤ Q`.
Weierstrass preparation (Mathlib `PowerSeries.exists_isWeierstrassFactorization`, for `A` with
Mathlib's `IsAdicComplete` instance at the ideal generated by `X` and
`PowerSeries.maximalIdeal_eq_span_X`) writes `R = g h` with `g ∈ A[s]` distinguished of degree `k`,
that is monic with its lower coefficients in `t A`, and `h` a unit of `A⟦s⟧`; Weierstrass division
(`PowerSeries.IsWeierstrassDivisorAt.isWeierstrassDivisionAt_div_mod`) writes `N h⁻¹ = g q + r` with
`q ∈ A⟦s⟧` and `r ∈ A[s]` of degree `< k`. Applying `φ`, the series `E = F − φ(q)` satisfies
`E · φ(g) = φ(r)` in `K⟦x, y⟧`. Write the coefficient of `xⁱ yʲ` as that of `s^(i − j) tʲ`. For
`d ≥ 0`, the coefficient of `s^(d + k) tʲ` in `φ(r)` is `0`, while in `E · φ(g)` it is the
coefficient of `s^d tʲ` in `E` plus terms of `E` at `s^(d + k − m) t^(j′)` with `m < k` and
`j′ < j`, because the lower coefficients of `g` lie in `t A`. Induction on `j` shows that `E` has no
monomial `xⁱ yʲ` with `i ≥ j`; in particular `diagonal E = 0`, and
`diagonal F = diagonal φ(q) = q(0, t)`, the coefficient of `s⁰` in `q`. Three facts follow from
the uniqueness of Weierstrass division
(`PowerSeries.IsWeierstrassDivisorAt.eq_of_mul_add_eq_mul_add`), each by comparing a division
of a polynomial by the monic `g` in `A[s]` with a second one. First, `g ∣ R` in `A[s]`: dividing
`R` by `g` in `A[s]` and comparing with `R = g h + 0` gives remainder `0`, so `h = R/g ∈ A[s]`.
Second, `g` and `h` are coprime in `A[s]`: dividing `h⁻¹` by `g` gives `h⁻¹ = g q′ + r′`, so the
polynomial `h r′ − 1` equals `−g (h q′)`, and dividing it by `g` in `A[s]` shows `g ∣ h r′ − 1`
there, a Bézout identity `h r′ + g v = 1` with `v ∈ A[s]`. Third, the coefficients are algebraic.
`R` is not monic in `s` (its leading coefficient lies in `K[t]`), but every root of `g` is a root
of `R ∈ K[t][s]`, so the coefficients of `g`, which lie in `A = K⟦t⟧`, are algebraic over
`K(t)`, that is algebraic series; then so are those of `h = R/g`, of `r′` (the inverse of `h`
modulo `g` over the fraction field of the algebraic series, unique in degree `< k`) and of `r`,
the remainder of `N r′` modulo `g`, since `r h ≡ N` modulo `g`. Hence `α = (N − r h)/g = q h`
is a polynomial in `s` with algebraic coefficients, and `q(0, t) h(0, t) = α(0, t)` with
`h(0, t)` a unit of `A`, so `q(0, t)` is algebraic (3.1, inverse).

**Checks.**
- `diagonal (1 − x − y)⁻¹ = ∑ C(2n, n) Xⁿ = (1 − 4X)^{−1/2}`, which satisfies
  `(1 − 4X) y² = 1` [EC2, Example 6.3.2, pp. 194–195].
- `diagonal (1 − x − y − x y)⁻¹` is the central Delannoy series `1, 3, 13, 63, 321, …`, equal to
  `(1 − 6X + X²)^{−1/2}`, which satisfies `(1 − 6X + X²) y² = 1`; checked through `X¹³`.
- `diagonal (1 − x y)⁻¹ = (1 − X)⁻¹`, a rational diagonal.
- Characteristic `2`: over `ZMod 2`, `C(2n, n)` is even for `n ≥ 1`, so
  `diagonal (1 − x − y)⁻¹ = 1`.
- Characteristic `3`: over `ZMod 3` the same diagonal `y` satisfies `(1 − X) y² = 1`; checked
  through `X¹³`.

*Needs:* 1.2, 2.3, 3.1; Mathlib `PowerSeries.exists_isWeierstrassFactorization`,
`PowerSeries.IsWeierstrassDivisorAt.isWeierstrassDivisionAt_div_mod`,
`PowerSeries.IsWeierstrassDivisorAt.eq_of_mul_add_eq_mul_add`,
`PowerSeries.maximalIdeal_eq_span_X`, `IsAdicComplete`, `Polynomial.Monic`,
`Subalgebra.algebraicClosure`.

### Dependencies

Layers 1–3.

## Layer 5: P-recursive sequences and D-finite series

### 5.1 P-recursive sequences

`k` is a field and `K` a commutative `k`-algebra. A sequence `a : ℕ → K` is P-recursive over `k`
if `∑ i ≤ r, qᵢ(n) a(n + i) = 0` for every `n`, with `qᵢ ∈ k[X]` and `q_r ≠ 0`, the polynomials
evaluated at `(n : k)` [EC2, p. 204, (6.34)].

- **Definition** (`IsPRecursive`).
- **D-finite iff P-recursive** (`PowerSeries.isDFinite_iff_isPRecursive`): `f : K⟦X⟧` is D-finite
  over `k` iff `IsPRecursive k (coeff · f)`, over every field `k` and every commutative
  `k`-algebra `K` [EC2, Proposition 6.4.3, p. 204, for coefficients in `k`]. The case
  of a subfield `k ⊂ ℂ` and coefficients in `k` is an API item of
  DiophantineApproximationAndTranscendence §5.1.
- **Termwise products** (`IsPRecursive.mul`): `a * b` is P-recursive when `a` and `b` are
  [EC2, Theorem 6.4.12, p. 210].
- **Shifts** (`isPRecursive_shift_iff`): `n ↦ a(n + 1)` is P-recursive iff `a` is.
- **Tails** (`IsPRecursive.congr_eventuallyEq`): a sequence that agrees with a P-recursive
  sequence for large `n` is P-recursive [EC2, Proposition 6.4.5, p. 205].
- **Partial sums** (`IsPRecursive.sum_range`): `n ↦ ∑ j ≤ n, a j` is P-recursive.
- **Positive characteristic** (`isPRecursive_of_charP`): if `k` has characteristic `p`, every
  sequence is P-recursive.

Sums, negation and multiplication by `c : K` are corollaries of the equivalence with Tau Ceti's
`PowerSeries.IsDFinite.add`, `PowerSeries.IsDFinite.neg`, `PowerSeries.IsDFinite.mul` and
`PowerSeries.isDFinite_polynomial`; they are stated in prose.

*Proof route.* D-finite iff P-recursive: Stanley's proof works over every field and every
`k`-algebra `K`. If `∑ pᵢ • f⁽ⁱ⁾ = 0` with `pᵢ = ∑ⱼ cᵢⱼ Xʲ ∈ k[X]` and `pₙ ≠ 0`, the coefficient of
`X^(m + N)` in `Xʲ f⁽ⁱ⁾` is `(m + N − j + 1) ⋯ (m + N − j + i)` times `a(m + N − j + i)` (Mathlib
`PowerSeries.coeff_iterate_derivative`). For `N` at least the largest degree of the `pᵢ` no negative
index occurs, and equating the coefficients of `X^(m + N)` for every `m ≥ 0` gives a recurrence with
coefficients in `k[X]`. Its coefficient at the highest index `N + i − j` that occurs with `cᵢⱼ ≠ 0`
is nonzero: it is a sum of terms `cᵢⱼ` times a monic polynomial of degree `i` in `m`, over pairs
with the same `i − j`, and the term with the largest `i` is not cancelled. Conversely, for a
recurrence of order `r`, expand each `qᵢ` in the falling factorials
`(X + i)(X + i − 1) ⋯ (X + i − j + 1)`, `j ≥ 0`, a basis of `k[X]`; since
`X^(j − i) f⁽ʲ⁾ = ∑ (n + i)(n + i − 1) ⋯ (n + i − j + 1) a(n + i) Xⁿ`, the sum over `n ≥ −i`,
multiplying the recurrence by `Xⁿ` and summing over `n ≥ 0` gives `∑ cᵢⱼ X^(j − i) f⁽ʲ⁾ = R` with
`cᵢⱼ ∈ k`, not all zero since `q_r ≠ 0`, and `R` a polynomial in `X⁻¹` with coefficients in `K`.
Multiplying by a large power of `X` gives `∑ⱼ cⱼ • f⁽ʲ⁾ = h` with `cⱼ ∈ k[X]`, not all zero, and
`h ∈ K[X]`; differentiating `deg h + 1` times removes `h` and keeps the last nonzero `cⱼ` as the
leading coefficient [EC2, proof of Proposition 6.4.3, pp. 204–205, and of Proposition 6.4.1, (iii) ⇒
(i), p. 203]. Termwise products: in characteristic `p` by the last item; in characteristic `0`, by
the module form of Stanley's germ argument. Let `k[X]` act on `ℕ → K` by `(p • u)(n) = p(n) u(n)`.
If `a` is P-recursive with leading coefficient `q_r`, then by induction on `m` there is a nonzero
`ρ` with `ρ • a(· + m)` in the `k[X]`-span of `a, a(· + 1), …, a(· + r − 1)`, a shift turning `p`
into `p(X + 1)` (Mathlib `Polynomial.taylor`). Then `ρ • (a b)(· + m)` lies in the span of the `r s`
products `a(· + i) b(· + j)`, `i < r`, `j < s`; so `rs + 1` of the shifts of `a b` are linearly
dependent over `k[X]` (Mathlib `linearIndependent_le_span'`, Tau Ceti
`Submodule.exists_smul_mem_of_forall_exists_smul_mem`), and dropping vanishing leading terms gives a
recurrence with nonzero leading coefficient. Shifts: forward, replace `qᵢ` by `qᵢ(X + 1)`; backward,
from a recurrence `∑ qᵢ(n) a(n + 1 + i) = 0` for all `n` form `∑ᵢ m qᵢ(m − 1) a(m + i) = 0`, which
holds at `m ≥ 1` by substituting `n = m − 1` and at `m = 0` because of the factor `m`. Tails:
if `a = b` from `N` on, multiply the recurrence by `∏_{j<N} (X − j)`, which vanishes at every
`n < N` [EC2, proof of Proposition 6.4.5, p. 205]. Partial sums: with `s(n) = ∑ j ≤ n, a j`, a
recurrence `∑ qᵢ(n) a(n + 1 + i) = 0` for the shift of `a` (the shift item) gives
`∑ qᵢ(n) (s(n + i + 1) − s(n + i)) = 0` for every `n`, a recurrence for `s` of order `r + 1` with
leading coefficient `q_r`. Positive characteristic: take `r = 0` and `q₀ = Xᵖ − X`, which vanishes
at every `(n : k)` by Fermat's little theorem in the prime field (Mathlib `ZMod.pow_card`).

**Checks.**
- `exp ℚ` satisfies `y′ − y = 0`, and its coefficients `1/n!` satisfy
  `(n + 1) a(n + 1) − a(n) = 0`.
- `n!` is P-recursive: `a(n + 1) − (n + 1) a(n) = 0` [EC2, Example 6.4.4(a), p. 205]; its series
  `∑ n! Xⁿ` satisfies `X² y′ + (X − 1) y = −1` [EC2, Example 6.4.2(b), p. 204] and, after one
  differentiation, `X² y″ + (3X − 1) y′ + y = 0`, checked through `X¹⁸`.
- A coefficient algebra larger than `k`: for `k = ℚ` and `K = ℝ`, the coefficients `√2ⁿ` of
  `y = (1 − √2 X)⁻¹` satisfy `a(n + 2) − 2 a(n) = 0`, and `y` satisfies
  `(2X² − 1) y″ + 8X y′ + 4y = 0` with coefficients in `ℚ[X]`.
- Catalan numbers: `(n + 2) Cₙ₊₁ − (4n + 2) Cₙ = 0`, checked for `n < 13`.
- Termwise product: the squares `a(n) = Cₙ²` satisfy `(n + 2)² a(n + 1) − (4n + 2)² a(n) = 0`,
  checked for `n < 13`.
- Shift: `b(n) = Cₙ₊₁` satisfies `(n + 3) b(n + 1) − (4n + 6) b(n) = 0`, checked for `n < 13`.
- Harmonic numbers with `H₀ = 0`: `(n + 2) Hₙ₊₂ − (2n + 3) Hₙ₊₁ + (n + 1) Hₙ = 0`, checked
  exactly for `n < 14`.
- Negative control (the leading coefficient): without `q_r ≠ 0` the family `q = 0` would make
  every sequence P-recursive.
- Negative control (the characteristic): the indicator `a` of the powers of `2` is not
  P-recursive over `ℚ`. Beyond the finitely many roots of `q_r` in `ℕ`, `r` consecutive zeros of
  `a` force all later terms to vanish, and `a` has arbitrarily long runs of zeros followed by a
  `1` (e.g. `a(n) = 0` for `513 ≤ n ≤ 1023` and `a(1024) = 1`). Over `ZMod 2` the same sequence
  is P-recursive with `q₀ = X² − X`.

*Needs:* Tau Ceti `PowerSeries.IsDFinite`, `PowerSeries.IsDFinite.add`,
`PowerSeries.IsDFinite.neg`, `PowerSeries.IsDFinite.mul`, `PowerSeries.isDFinite_polynomial`,
`Submodule.exists_smul_mem_of_forall_exists_smul_mem`; Mathlib
`PowerSeries.coeff_iterate_derivative`, `Polynomial.taylor`, `linearIndependent_le_span'`,
`ZMod.pow_card`.

### 5.2 D-finite series: characteristic p, integration, the subalgebra and orders

`k` is a field and `K` a commutative `k`-algebra.

- **Positive characteristic** (`PowerSeries.isDFinite_of_charP`): if `k` has characteristic `p`,
  every `f : K⟦X⟧` is D-finite over `k`, since `(d⁄dX)^[p] f = 0` [EC2, Note after Theorem 6.4.6,
  p. 206].
- **Integration** (`PowerSeries.IsDFinite.of_derivative`): if `d⁄dX f` is D-finite, so is `f`
  [FS, Theorem B.2, p. 749; Me, Proposition 2.15(3), p. 61].
- **Subalgebra** (`PowerSeries.dfiniteSubalgebra`, `PowerSeries.mem_dfiniteSubalgebra`): the
  D-finite series form a `k`-subalgebra of `K⟦X⟧` [EC2, Theorem 6.4.9, p. 207].
- **Order of a sum** (`PowerSeries.exists_equation_add_le`): if `f` and `g` satisfy equations of
  orders `r` and `s`, then `f + g` satisfies an equation of order at most `r + s`
  [Me, Proposition 2.15(2), p. 61].
- **Order of a product** (`PowerSeries.exists_equation_mul_le`): if `f` and `g` satisfy equations
  of orders `r` and `s`, then `f * g` satisfies an equation of order at most `r s`
  [Me, Proposition 2.15(1), p. 61].

The multiples `C c * f`, `c : K`, of a D-finite series are D-finite by Tau Ceti's
`PowerSeries.isDFinite_polynomial` and `PowerSeries.IsDFinite.mul`; sums and negation are Tau
Ceti's `PowerSeries.IsDFinite.add` and `PowerSeries.IsDFinite.neg`. These are consumed, not
targets.

*Proof route.* Positive characteristic: by Mathlib `PowerSeries.coeff_iterate_derivative` the
`n`-th coefficient of `(d⁄dX)^[p] f` is `(n + 1).ascFactorial p` times `aₙ₊ₚ`, and `p! ∣` that
ascending factorial (Mathlib `Nat.factorial_dvd_ascFactorial`), while `(p : K) = 0`; the equation
of order `p` with coefficients `0, …, 0, 1` witnesses D-finiteness. Integration: shift an
equation for `f′` by one order, putting `0` in front. Subalgebra: Tau Ceti's
`PowerSeries.IsDFinite.add`, `PowerSeries.IsDFinite.mul` and `PowerSeries.isDFinite_algebraMap`.
Orders: if `r = 0`, then `p₀ • f = 0` forces `f = 0`, since the image of a nonzero `p₀ ∈ k[X]` in
`K⟦X⟧` is `Xᵐ` times a unit; so let `r, s ≥ 1`. Every derivative of `f` has a nonzero
`k[X]`-multiple in the span of `f, …, f⁽ʳ⁻¹⁾` (induction with Tau Ceti
`PowerSeries.smul_derivative_mem`, from `p_r • f⁽ʳ⁾` in that span), and likewise for `g`; so the
first `r + s + 1` derivatives of `f + g`, after a common nonzero multiplier (Tau Ceti
`Submodule.exists_smul_mem_of_forall_exists_smul_mem`), lie in a module generated by `r + s`
elements, and the first `rs + 1` derivatives of `f g` (Leibniz rule) in one generated by the
`r s` products `f⁽ⁱ⁾ g⁽ʲ⁾`. Such families are linearly dependent (Mathlib
`linearIndependent_le_span'`); the last nonzero coefficient of the dependence gives an equation
of order at most `r + s`, respectively `r s`.

**Checks.**
- Over `ZMod 2`, `∑ X^(2ⁿ)` is D-finite (`(d⁄dX)^[2]` kills every series), so it belongs to
  `dfiniteSubalgebra (ZMod 2) (ZMod 2)`.
- `p ∣ (n + 1)(n + 2) ⋯ (n + p)`: at `n = 4`, `p = 3`, `5 · 6 · 7 = 210 = 3 · 70`; the same holds
  for every `p ∈ {2, 3, 5, 7}` and `n < 200`.
- `exp ℚ` belongs to `dfiniteSubalgebra ℚ ℚ`.
- Negative control (the base field): `∑ X^(2ⁿ)` does not belong to `dfiniteSubalgebra ℚ ℚ`, by
  the negative control of 5.1 and the equivalence of 5.1.
- `(1 − X)⁻¹ * exp ℚ` belongs to `dfiniteSubalgebra ℚ ℚ`, being a product of members; it
  satisfies `(1 − X) y′ − (2 − X) y = 0`.
- The sum bound is attained: `eˣ` and `e²ˣ` satisfy equations of order `1`, and `y = eˣ + e²ˣ`
  satisfies `y″ − 3y′ + 2y = 0` but no equation of order `1`, since
  `y′/y = (1 + 2eˣ)/(1 + eˣ)` is not rational.
- The product bound at order one: `y = eˣ/(1 − X)` satisfies `(1 − X) y′ − (2 − X) y = 0`.

*Needs:* Tau Ceti `PowerSeries.IsDFinite`, `PowerSeries.IsDFinite.add`,
`PowerSeries.IsDFinite.mul`, `PowerSeries.isDFinite_algebraMap`,
`PowerSeries.smul_derivative_mem`, `Submodule.exists_smul_mem_of_forall_exists_smul_mem`; Mathlib
`PowerSeries.coeff_iterate_derivative`, `Nat.factorial_dvd_ascFactorial`,
`linearIndependent_le_span'`.

### 5.3 Spans of derivatives and inhomogeneous equations

`K` is a field, and `f : K⟦X⟧` is read in `K⸨X⸩` over `RatFunc K` as in 3.2.

- **Span of the derivatives** (`PowerSeries.isDFinite_iff_finiteDimensional_span`): `f` is
  D-finite over `K` iff the `RatFunc K`-span of the derivatives `(d⁄dX)^[i] f`, `i ≥ 0`, read in
  `K⸨X⸩`, is finite-dimensional [EC2, Proposition 6.4.1, p. 203].
- **Inhomogeneous equations** (`PowerSeries.isDFinite_iff_exists_inhomogeneous`): `f` is D-finite
  over `K` iff `∑ i ≤ n, qᵢ • (d⁄dX)^[i] f = p` for some polynomials `qᵢ, p ∈ K[X]` with
  `qₙ ≠ 0` [EC2, Proposition 6.4.1, p. 203].

*Proof route.* Span: by Tau Ceti's `PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`,
nonzero polynomial multiples of all derivatives lie in the `K[X]`-span of a finite set, whose
`RatFunc K`-span is finite-dimensional; conversely, if the span has dimension `d`, then
`f, …, f⁽ᵈ⁾` are linearly dependent over `RatFunc K`, clearing denominators gives a dependence
over `K[X]`, and Tau Ceti's `PowerSeries.isDFinite_iff_not_linearIndependent` applies.
Inhomogeneous: `p = 0` gives one direction; conversely, differentiating `deg p + 1` times gives,
by the Leibniz rule, a homogeneous equation of order `n + deg p + 1` with leading coefficient `qₙ`.

*Needs:* Tau Ceti `PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`,
`PowerSeries.isDFinite_iff_not_linearIndependent`; Mathlib `Submodule.span`, `FiniteDimensional`,
`RatFunc.liftAlgebra`, `PowerSeries.derivative`.

**Checks.**
- `exp ℚ`: every derivative is the series itself, a one-dimensional span.
- `(1 − X)⁻¹`: the derivatives `k! (1 − X)^{−k−1}` all lie in its `ℚ(X)`-span.
- The Catalan series satisfies the inhomogeneous equation `X (1 − 4X) C′ + (1 − 2X) C = 1` of
  order `1`, so all its derivatives lie in the `ℚ(X)`-span of `1` and `C`.
- Over `ZMod 2`, `f = ∑ X^(2ⁿ)` has `f′ = 1` and `f″ = 0`, so its derivatives span a space of
  dimension `2`, consistent with 5.2.

### Dependencies

Tau Ceti D-finite series at the pin; Mathlib. Layer 5 does not use Layers 1–4.

## Layer 6: closure theorems for D-finite series

### 6.1 Hadamard products

- **Hadamard closure** (`PowerSeries.IsDFinite.hadamard`): for a field `k` and a commutative
  `k`-algebra `K`, the Hadamard product of two series D-finite over `k` is D-finite over `k`
  [EC2, Theorem 6.4.12, p. 210; FS, Theorem B.2, p. 749; La, Theorem 4.17, p. 57].

Consequently `dfiniteSubalgebra k K` is closed under Hadamard products, and `rescale a f`, for
`a` in the image of `k`, is D-finite when `f` is, as the Hadamard product with `∑ aⁿ Xⁿ` (1.1),
whose coefficients satisfy `u(n + 1) − a u(n) = 0` and which is therefore D-finite (5.1); both
are stated in prose.

*Proof route.* `PowerSeries.coeff_hadamard` (1.1), `PowerSeries.isDFinite_iff_isPRecursive` and
`IsPRecursive.mul` (5.1).

**Checks.**
- `hadamard (exp ℚ) (exp ℚ) = ∑ Xⁿ/(n!)²` satisfies `X y″ + y′ − y = 0`: its coefficients obey
  `(n + 1)² a(n + 1) − a(n) = 0`, checked exactly for `n < 14`.
- `hadamard C C = ∑ Cₙ² Xⁿ` is D-finite, with the recurrence of the Checks of 5.1.

*Needs:* 1.1, 5.1.

### 6.2 Algebraic series are D-finite

`K` is a field.

- **Algebraic implies D-finite** (`PowerSeries.isDFinite_of_isAlgebraic`): every algebraic
  series over `K` is D-finite over `K` [EC2, Theorem 6.4.6, p. 205, characteristic `0`, and the
  Note on p. 206 for characteristic `p`; FS, Note B.12, p. 749].
- **Order bound** (`PowerSeries.exists_equation_le_natDegree`): in characteristic `0`, if
  `aeval f P = 0` for a nonzero `P ∈ K[X][Y]`, then `f` satisfies an equation of order at most
  `P.natDegree` [EC2, Theorem 6.4.6, p. 205; Me, Proposition 2.14, p. 60].
- **Inhomogeneous order bound** (`PowerSeries.exists_inhomogeneous_equation_lt_natDegree`): in
  characteristic `0`, under the same hypotheses, `∑ i ≤ n, cᵢ • (d⁄dX)^[i] f = p` for some
  `n < P.natDegree` and polynomials `cᵢ, p ∈ K[X]` with `cₙ ≠ 0` [EC2, Theorem 6.4.6, p. 205].

Hence rational series are D-finite (3.1); this is stated in prose.

*Proof route.* In characteristic `p` by 5.2. In characteristic `0`, take `P` of least degree
`d ≤ P.natDegree` in `Y`; as in the derivative item of 3.1, `P_Y(X, f) ≠ 0` and
`P_Y(X, f) f′ ∈ K[X][f]`, so `f′` has a nonzero `K[X]`-multiple in `K[X][f]`. Using
`P(X, f) = 0`, every element of `K[X][f]` has a nonzero multiple in the `K[X]`-span of
`1, f, …, f^(d−1)`, and the series with a nonzero multiple in that span form a `K[X]`-submodule
stable under differentiation (Tau Ceti `PowerSeries.smul_derivative_mem`). So every derivative of
`f` has a nonzero multiple in a module generated by `d` elements; Tau Ceti's criterion
`PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span` gives D-finiteness, and the linear
dependence of `f, f′, …, f⁽ᵈ⁾` (Mathlib `linearIndependent_le_span'`), with its last nonzero
coefficient as leading coefficient, gives an equation of order at most `d ≤ P.natDegree`.
Inhomogeneous: by 3.2 the series `1, f, f′, …, f⁽ᵈ⁻¹⁾`, read in `K⸨X⸩`, lie in `K(X)(f)`, of
dimension `d` over `K(X)`, so they are linearly dependent; the coefficients of the derivatives are
not all `0`, since `1 ≠ 0`; clearing denominators and taking the last nonzero coefficient of a
derivative gives an inhomogeneous equation of order at most `d − 1 < P.natDegree`.

**Checks.**
- The Catalan series has degree `2` and satisfies `X(1 − 4X) C″ + (2 − 10X) C′ − 2C = 0`, and no
  equation of order `1`: `C′/C = a + b √(1 − 4X)` with `a, b ∈ ℚ(X)` and
  `b = −1/(2X(4X − 1)) ≠ 0`, so `C′/C` is not rational. The bound is attained.
- `B = (1 − 4X)^{−1/2}` has degree `2` and satisfies an equation of order `1`:
  `(1 − 4X) B′ − 2B = 0`.
- The inhomogeneous equation `X(1 − 4X) C′ + (1 − 2X) C = 1` has order `1 = d − 1`
  [EC2, Theorem 6.4.6, p. 205]; differentiating once gives the homogeneous equation above.

*Needs:* 3.1, 3.2, 5.2; Tau Ceti `PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`,
`PowerSeries.smul_derivative_mem`; Mathlib `linearIndependent_le_span'`.

### 6.3 Algebraic substitution

- **Substitution** (`PowerSeries.IsDFinite.subst`): over every field `K`, if `f` is D-finite and
  `g` is algebraic with `constantCoeff g = 0`, then `f.subst g` is D-finite
  [EC2, Theorem 6.4.10, p. 208; FS, Theorem B.2, p. 749; Me, Proposition 2.15(4), p. 61].

*Proof route.* In characteristic `p` by 5.2. In characteristic `0`, if `g = 0` the result is a
constant. Otherwise, by the chain rule (Mathlib `PowerSeries.derivative_subst`) and induction,
`(f.subst g)⁽ʲ⁾` is a combination of `f⁽ⁱ⁾.subst g`, `i ≤ j`, with coefficients in the ring
`K[X][g, g′, g″, …]`, and by 3.1 (derivative) and 6.2 these coefficients have nonzero
`K[X]`-multiples in `K[X][g]`. An equation `∑ pᵢ f⁽ⁱ⁾ = 0` for `f` becomes
`∑ pᵢ(g) f⁽ⁱ⁾.subst g = 0` after substitution, with `pₙ(g) ≠ 0` algebraic, since a nonzero `g` with
zero constant term is transcendental over `K` (as in the substitution item of 3.1). Hence every
`f⁽ⁱ⁾.subst g` has a nonzero `K[X]`-multiple in the `K[X][g]`-span of
`f.subst g, …, f⁽ⁿ⁻¹⁾.subst g`, a `K[X]`-module generated by `d n` elements for `d` the degree of
`g`; so do all derivatives of `f.subst g`, and Tau Ceti's
`PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span` concludes.

**Checks.**
- `exp(X/(1 − X))`, the substitution of the rational `X/(1 − X)` into `exp ℚ`, satisfies
  `(1 − X)² y′ − y = 0`.
- `C(X²/(1 − X)²)/(1 − X)`, the Motzkin series of 3.1, is D-finite.
- Negative control (algebraic inner series), over `K = ℂ`: `(1 − X)⁻¹` is D-finite and
  `1 − cos(X)` is D-finite (`y‴ + y′ = 0`) with zero constant term but not algebraic, and the
  substitution is sec, which is not D-finite since it has infinitely many singularities
  [FS, Appendix B.4, p. 748].

*Needs:* 3.1, 5.2, 6.2; Tau Ceti `PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`;
Mathlib `PowerSeries.derivative_subst`, `IsAlgebraic.isIntegral`, `IsIntegral.isUnit`.

### Dependencies

Layers 1, 3 and 5. Layer 6 uses 3.1 and 6.2 but not the algebraicity theorems of Layer 4.

## Downstream consumers

NoncommutativeRationalAndAlgebraicSeries uses the diagonal (1.2) and rational series in several
variables with their normal form (2.3). Other natural consumers are the enumeration of lattice paths
and walks with algebraic or D-finite generating functions, holonomic summation and creative
telescoping (which need closure of P-recursive sequences under products and sums), and the
asymptotics of coefficients of D-finite series at regular singular points.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here:
- the Hadamard product `hadamard` and its API, and the diagonal `MvPowerSeries.diagonal` in any
  finite number of variables with its API (Layer 1);
- rationality with arbitrary denominators and the shift characterization in one variable, the
  closure of rational series under rescaling, coefficient maps and Hadamard products, and rational
  series in several variables, `MvPowerSeries.IsRational`, with their subring, inverses and
  denominators with nonzero constant term (Layer 2);
- the closure of algebraic series under rescaling, inversion, substitution and differentiation,
  their invariance under algebraic extension of the coefficient field, the degree of an algebraic
  series and the membership of its derivatives in `K(x, f)` (Layer 3);
- the algebraicity of rational ⊙ algebraic in characteristic `0`, and of diagonals of bivariate
  rational series over every field (Layer 4);
- P-recursive sequences `IsPRecursive` with their closure properties, the equivalence of
  D-finiteness with P-recursiveness of the coefficients over every field `k` and every
  commutative `k`-algebra `K`, D-finiteness in positive characteristic, closure under
  integration, the subalgebra `dfiniteSubalgebra`, the orders of equations for sums and
  products, and the characterizations of D-finiteness by the span of the derivatives over `K(x)`
  and by inhomogeneous equations (Layer 5);
- closure of D-finite series under Hadamard products and algebraic substitution, D-finiteness of
  algebraic series and the homogeneous and inhomogeneous order bounds by the degree (Layer 6).

Prose targets, each a one-line consequence of named targets or of Tau Ceti: sums, negation and
scalar multiples of P-recursive sequences (5.1); the subring of rational
series in several variables (2.3); the closure of `dfiniteSubalgebra` under Hadamard products and
the rescaling of D-finite series (6.1); and the D-finiteness of rational series (6.2).

Consumed, not restated:
- [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) §2.26: the
  predicate `Sequences.IsRational`, the subring of rational series, inversion, the rational-function
  characterization, and rationality as linear generation of the coefficients.
- Tau Ceti: `PowerSeries.IsDFinite` with its closure under sums, negation and products,
  polynomials, the exponential series and the finite-rank criterion.
- Mathlib: algebraic elements over a domain (`Subalgebra.algebraicClosure`) and the Weierstrass
  preparation and division theorems.

Boundaries with neighbouring roadmaps:
- [DiophantineApproximationAndTranscendence](../DiophantineApproximationAndTranscendence/README.md)
  §5.1 owns the minimal order of a D-finite series, minimal equations, singular and apparent
  singular points and the analytic solution theory of linear systems, and §§5.2–5.3 E- and
  G-functions; this roadmap states no analytic property of D-finite series and defines no minimal
  order, and its order statements (5.2, 6.2) bound the order of some equation. §5.1 also lists
  as an API target, for a subfield `k` of `ℂ` and coefficients in `k`, the equivalence of
  D-finiteness with a polynomial recurrence; 5.1 here proves it for every field `k` and every
  commutative `k`-algebra `K`, which contains that case. §5.1 there also states, for a subfield `k`
  of `ℂ` and `f ∈ ℂ⟦z⟧`, that D-finiteness over `k` is the finite-dimensionality of the `k(z)`-span
  of the derivatives; 5.3 here proves that equivalence for coefficient field and base field equal.
- [DiophantineApproximationAndTranscendencePartII][dat2]
  §0.4 owns Eisenstein's theorem on the denominators of algebraic series over `ℚ̄`, and §4.1 the
  descent of annihilating operators from `ℚ̄` to `ℚ`; the coefficient-field statement of 3.1
  concerns algebraicity only.
- [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) §§2.34, 2.67–2.68
  own Ore relations and Christol's theorem for algebraic series over finite fields, and §2.59
  closed forms of rational generating functions over `ℂ`; the route of 4.1 does not use closed
  forms.
- The roadmap AnalyticCombinatoricsSingularityAnalysis treats singularity analysis
  and lists the analytic closure of singular expansions under Hadamard products outside its
  scope; this roadmap's Hadamard products are formal.
- The roadmap TransferMatrixMethod owns the rational generating functions of transfer
  matrices; 2.2 is a closure theorem for rational series and does not use them.
- PlaneTreesAndDissections owns plane `S`-trees and their encodings; walks with a set of steps are
  a subject of TransferMatrixMethod.
- NoncommutativeRationalAndAlgebraicSeries owns series in noncommuting variables and the
  specialization of multivariate algebraic series at `1` (EC2 Proposition 6.1.12); it reproves the
  diagonal theorem of 4.2 through noncommutative diagonals and states it nowhere as a target.
- The roadmap HypergeometricTermsAndCreativeTelescoping owns hypergeometric terms (its Layer 1),
  Gosper's algorithm (Layer 3), Sister Celine's and Zeilberger's theorems (5.1, 5.3), the
  recurrences they give for definite sums (5.5) and Wilf–Zeilberger pairs (Layer 6). Those sums
  are P-recursive sequences; P-recursive sequences in general, their closure properties and their
  equivalence with D-finite series are 5.1 here. Neither roadmap uses the other.

Boundary in one sentence: a closure, algebraicity or D-finiteness statement about formal power
series under Hadamard products, diagonals, substitution or the passage between the rational,
algebraic and D-finite classes is here, unless it is analytic or specific to finite coefficient
fields.

## Exact supplier contracts

### From [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md)

- §2.26, for a field `K`: the predicate `Sequences.IsRational f`, `f * Q = P` with
  `Q.coeff 0 ≠ 0` (copied verbatim in `Suggested.lean`); rational series form a subring of
  `K⟦X⟧` closed under Mathlib's inverse; `∑ aₙ Xⁿ` is rational iff `(aₙ)` is linearly generated,
  with the Check that `exp ℚ` is not rational. Used in 2.1, 2.3, 3.1, 4.1.

### From Tau Ceti

At the pin, all in `TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`, for a field `k` and a
commutative `k`-algebra `K`, unless another file is named:
- `PowerSeries.IsDFinite`: `∑ i ≤ n, pᵢ • (d⁄dX)^[i] f = 0` with `pᵢ ∈ k[X]`, `pₙ ≠ 0`. Used
  throughout Layers 5–6.
- `PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`: D-finite iff nonzero `k[X]`-multiples
  of all derivatives lie in the `k[X]`-span of a finite set. Used in 5.3, 6.2, 6.3.
- `PowerSeries.isDFinite_iff_not_linearIndependent`: D-finite iff the derivatives are linearly
  dependent over `k[X]`. Used in 5.3.
- `PowerSeries.IsDFinite.add`, `PowerSeries.IsDFinite.neg`, `PowerSeries.IsDFinite.mul`: closure
  under sums, negation and products. Used in 5.1, 5.2.
- `PowerSeries.isDFinite_polynomial`, `PowerSeries.isDFinite_algebraMap`,
  `PowerSeries.isDFinite_exp`: polynomials over `K` and over `k`, and `exp K` for a `ℚ`-algebra
  `K`. Used in 5.1, 5.2 and their Checks.
- `PowerSeries.smul_derivative_mem` (`TauCeti/RingTheory/PowerSeries/Derivative.lean`): a
  `k[X]`-submodule stable under `p • d⁄dX` that contains `r • x` contains `(p r²) • x′`. Used in
  5.2, 6.2.
- `Submodule.exists_smul_mem_of_forall_exists_smul_mem`
  (`TauCeti/Algebra/Module/Torsion/Basic.lean`): a common nonzero multiplier for finitely many
  elements with nonzero multiples in a submodule. Used in 5.1, 5.2.

### From Mathlib

- Series: `PowerSeries.mk`, `PowerSeries.rescale`, `PowerSeries.map`,
  `PowerSeries.coeff_derivative`, `PowerSeries.coeff_iterate_derivative`,
  `PowerSeries.derivative_subst` (the chain rule for `PowerSeries.subst` under
  `PowerSeries.HasSubst`), `PowerSeries.substAlgHom`, `PowerSeries.toMvPowerSeries`,
  `PowerSeries.algebraPolynomial`, `PowerSeries.inv`, `MvPowerSeries.inv`,
  `PowerSeries.inv_eq_zero`, `MvPowerSeries.inv_eq_zero`, `PowerSeries.coeff_mk`,
  `PowerSeries.coeff_rescale`, `PowerSeries.coeff_monomial`, `PowerSeries.coeff_map`,
  `MvPowerSeries.coeff_mul`, `MvPowerSeries.coeff_one`, `MvPowerSeries.rename`. Used in Layers 1–3
  and 5–6.
- Algebraic elements: `IsAlgebraic`, `Subalgebra.algebraicClosure` (for a domain `R`, the
  elements of an `R`-algebra algebraic over `R`), `IsAlgebraic.ringHom_of_comp_eq`,
  `IsAlgebraic.restrictScalars`, `IsAlgebraic.restrictScalars_of_isIntegral`,
  `isAlgebraic_algHom_iff`, `IsAlgebraic.isIntegral` and `IsIntegral.isUnit` (an element of a
  domain algebraic over a field is integral, and a nonzero one is a unit), `Algebra.IsIntegral`,
  `AlgebraicClosure`, `IsAlgClosed`. Used in Layers 3–4 and 6.
- Degrees over `K(X)`: `minpoly`, `minpoly.dvd`, `IntermediateField.adjoin`,
  `IntermediateField.adjoin.finrank`, `IsFractionRing.isAlgebraic_iff`, and the scoped instance
  `RatFunc.liftAlgebra`. Used in 3.2, 5.3, 6.2.
- Localization: `Localization.AtPrime`, `Ideal.iInf_pow_eq_bot_of_isLocalRing` (Krull's intersection
  theorem). Used in 2.3.
- Polynomials: `Polynomial.Monic`, `Polynomial.coeff_map`, `Polynomial.reverse`,
  `Polynomial.taylor`, `Polynomial.compRingHom`, `Polynomial.derivative`,
  `Polynomial.pow_mul_divByMonic_rootMultiplicity_eq`, `MvPolynomial.rename`. Used in 2.1, 2.3,
  3.1, 4.1, 4.2, 5.1.
- Weierstrass theory over a complete local ring:
  `PowerSeries.exists_isWeierstrassFactorization`,
  `PowerSeries.IsWeierstrassDivisorAt.isWeierstrassDivisionAt_div_mod`,
  `PowerSeries.IsWeierstrassDivisorAt.eq_of_mul_add_eq_mul_add` (uniqueness), with
  `PowerSeries.maximalIdeal_eq_span_X` and the `IsAdicComplete` instance of `R⟦X⟧` at the ideal
  generated by `X`. Used in 4.2.
- Linear algebra and arithmetic: `linearIndependent_le_span'` (an independent family in the span
  of a finite set has at most its cardinality), `Submodule.map₂` (the image of two submodules
  under a bilinear map), `Nat.factorial_dvd_ascFactorial`, `ZMod.pow_card`. Used in 2.1, 2.2, 5.1,
  5.2, 6.2.

## Beyond this roadmap

- **Positive characteristic.** Over a field of characteristic `p > 0` the Hadamard product of two
  algebraic series, in any number of variables, is algebraic, and so is the diagonal of an
  algebraic series [EC2, Exercise 6.11, p. 234]; 4.1 is stated in characteristic `0`.
- **Non-algebraic Hadamard products.** `∑ C(2n, n)² Xⁿ`, the Hadamard square of
  `(1 − 4X)^{−1/2}`, is not algebraic [EC2, p. 182; La, p. 57]; its proof needs the asymptotics of
  coefficients of algebraic series.
- **Diagonals in more variables.** Over a field of characteristic `0`, the diagonal of a rational
  series in three or more variables is D-finite [EC2, Exercise 6.61(a), p. 267] but need not be
  algebraic: the diagonal of `(1 − x − y − z)⁻¹` is `∑ (3n)!/(n!)³ Xⁿ`, the multinomial
  coefficient of `xⁿ yⁿ zⁿ`, which is not algebraic [EC2, Exercise 6.3, p. 233; Me, Example 3.6,
  p. 105, and Problem 3.7, p. 137].
- **Algebraic series as diagonals.** A partial converse of 4.2: if `P(X, f) = 0` with
  `f(0) = 0` and `P_Y(0, 0) ≠ 0`, then `f` is the diagonal of the bivariate rational series
  `y² P_Y(x y, y)/P(x y, y)` [Me, Proposition 3.8, p. 108, stated over `ℚ`; the proof, after
  Furstenberg, works over every field, p. 109].
- **Multivariate D-finiteness** over a field of characteristic `0` [Me, Definition 3.13,
  pp. 105–106] and the closure of D-finite series under
  inverses `1/H` when `H′/H` is algebraic [Me, Proposition 2.15(6), p. 61].

## Prior formalization

- [lean-COMB][lean-comb] (Apache-2.0), by the author of this roadmap, at commit 8341dcc, proves
  without `sorry` the principal theorems of Layers 1, 2, 4 and 6 in a form written to the
  statements of its own gap list, not to this roadmap; it is a source, not the specification.
  - COMB/DFinite/Hadamard.lean: COMB.PowerSeries.hadamard, COMB.PowerSeries.hadamardBilin, the
    backward shift COMB.PowerSeries.divX, COMB.PowerSeries.hadamard_mk_pow, and
    COMB.MvPowerSeries.diagonal for two variables only.
  - COMB/DFinite/Rational.lean: COMB.PowerSeries.IsRational with an arbitrary nonzero
    denominator, where this roadmap consumes the predicate of ClassicalArithmeticCompletion
    §2.26 with `Q(0) ≠ 0` and proves the equivalence (2.1);
    COMB.PowerSeries.isRational_iff_finiteDimensional through iterated backward shifts;
    COMB.PowerSeries.IsRational.hadamard; COMB.PowerSeries.IsRational.isAlgebraic;
    COMB.MvPowerSeries.IsRational, the definition of 2.3 without its API; and
    COMB.MvPowerSeries.IsRational.isAlgebraic_diagonal over every field.
  - COMB/DFinite/RationalHadamard.lean: COMB.PowerSeries.IsRational.isAlgebraic_hadamard in
    characteristic `0`, with COMB.PowerSeries.hadamard_mk_choose_eq (the binomial identity of
    4.1 divided by `m!`, in characteristic `0`), COMB.PowerSeries.isAlgebraic_rescale (for
    `a ≠ 0`), COMB.PowerSeries.isAlgebraic_derivative and
    COMB.PowerSeries.isAlgebraic_of_isAlgebraic_map.
  - COMB/DFinite/Diagonal.lean and COMB/DFinite/IteratedPowerSeries.lean: the Weierstrass route
    of 4.2, with COMB.PowerSeries.isAlgebraic_diag_of_mul_rescaleInner_eq,
    COMB.MvPowerSeries.isAlgebraic_diagonal_of_mul_eq, COMB.PowerSeries.rescaleInner and
    COMB.MvPowerSeries.toIterated.
  - COMB/DFinite/Algebraic.lean: COMB.PowerSeries.isDFinite_of_isAlgebraic in characteristic
    `0`, where 6.2 holds over every field, with the saturation COMB.Submodule.saturation.
  - COMB/DFinite/Closure.lean: COMB.PowerSeries.IsDFinite.hadamard for series over a field `K`
    D-finite over `K`, where 6.1 allows a `k`-algebra `K`, and COMB.PowerSeries.IsDFinite.subst
    in characteristic `0`, where 6.3 holds over every field.

  The library has no P-recursive predicate, no statement for positive characteristic, no
  integration, subalgebra or order bounds (5.2, 6.2), no diagonal in more than two variables, and
  no closure of algebraic series under inversion or substitution.

[dat2]: ../DiophantineApproximationAndTranscendencePartII/README.md
[lean-comb]: https://github.com/bjbraams/lean-COMB

## References

Page numbers are the printed pages of the editions listed. For [EC1] and [EC2] they are those of
the Cambridge University Press books (Cambridge Studies in Advanced Mathematics 49 and 208), not
of any other version of the text, except where an entry says otherwise.

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge University
  Press, 2012; Chapter 4 begins on p. 464. Used: §4.2, Proposition 4.2.5, p. 471;
  Chapter 4, Exercise 2(b), p. 605 in the author's version of 15 July 2011
  (https://math.mit.edu/~rstan/ec/ec1.pdf).
- [EC2] R. P. Stanley, *Enumerative Combinatorics, Volume 2*, 2nd ed., Cambridge University
  Press, 2023. Used: Definition 6.1.1, p. 174; pp. 175–176; Proposition 6.1.11, p. 182, and
  (6.12), p. 183; Definition 6.3.1, p. 194; Example 6.3.2, pp. 194–195; Theorem 6.3.3, p. 195,
  proof pp. 195–196; Proposition 6.4.1, p. 203; Example 6.4.2, the definition (6.34) and
  Proposition 6.4.3, p. 204, proof pp. 204–205; Example 6.4.4,
  Proposition 6.4.5 and Theorem 6.4.6, p. 205; the Note on p. 206; Theorem 6.4.9, p. 207;
  Theorem 6.4.10, p. 208; Theorem 6.4.12, p. 210; Exercise 6.3, p. 233;
  Exercise 6.11, p. 234; Exercise 6.61(a), p. 267.
- [FS] P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009.
  Used: Appendix B.4, Definition B.1, p. 748; Theorem B.2 and Note B.12, p. 749.
- [KP] M. Kauers and P. Paule, *The Concrete Tetrahedron*, Springer, 2011. Used: Theorem 6.3,
  p. 124.
- [La] S. K. Lando, *Lectures on Generating Functions*, American Mathematical Society, 2003.
  Used: Theorem 2.4, p. 24; Theorems 4.15 and 4.17, p. 57.
- [Me] S. Melczer, *An Invitation to Analytic Combinatorics*, Springer, 2021. Used: Propositions
  2.14, p. 60, and 2.15, p. 61; Proposition 3.7, p. 103; Example 3.6, p. 105; Definition 3.13,
  pp. 105–106; Proposition 3.8, p. 108, and its proof, p. 109; Problem 3.7, p. 137.
