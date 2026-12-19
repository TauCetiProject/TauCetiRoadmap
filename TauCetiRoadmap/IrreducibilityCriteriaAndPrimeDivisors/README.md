# Roadmap: irreducibility criteria and prime divisors of polynomial values

**Summary.** This roadmap proves the classical sufficient conditions for the irreducibility of a
polynomial and the classical theorems on the primes that divide the values of a polynomial at
integers. The principal theorems, with their hypotheses, are these.

- *Ostrowski's theorem*: over a commutative semiring without zero divisors, the Newton polytope of
  a product of polynomials in several variables, or of Laurent polynomials, is the Minkowski sum
  of the Newton polytopes. At an extreme point of the sum the coefficient of the product is the
  product of two coefficients, and the direction space of the polytope of a product is the sum of
  the direction spaces of the polytopes of the factors. A polynomial over a field whose Newton
  polytope is a lattice segment with no lattice points other than its endpoints, and which no
  variable divides, is irreducible.
- *Osada's criterion*: a monic `f ∈ ℤ[x]` with `|f(0)| = p` prime and
  `p > 1 + |a₁| + ⋯ + |a_{n-1}|` is irreducible; the weak inequality suffices when no root is a
  root of unity. *Brauer's criterion*: `xⁿ − c₁xⁿ⁻¹ − ⋯ − cₙ` with integers
  `c₁ ≥ ⋯ ≥ cₙ ≥ 1` is irreducible, having exactly one root in `|z| ≥ 1`.
- *Small values*: Pólya's theorem (a polynomial of degree `n` with `n` small nonzero values at
  integers is irreducible over `ℚ`); Schur's theorems on `(x − a₁)⋯(x − aₙ) ± 1` and
  `(x − a₁)²⋯(x − aₙ)² + 1` for distinct integers `aᵢ`, with the exact exceptional sets; and the
  irreducibility of the truncated exponential `1 + x + ⋯ + xⁿ/n!`, by its `p`-adic Newton
  polygons.
- *Ljunggren's theorem*: for `0 < m < n` and signs `ε, ε'`, the trinomial `xⁿ + εxᵐ + ε'` is
  irreducible outside three explicit families; a trinomial of these families with `n > 2m` is a
  cyclotomic quadratic factor in `x^gcd(n,m)` times an irreducible polynomial.
- *Integer-valued polynomials and rational functions*: the fixed divisor of a primitive
  `f ∈ ℤ[x]`, the greatest common divisor of its values at the integers, divides `(deg f)!`; a
  rational function over `ℚ` with integer values at infinitely many integers is a polynomial.
- *Prime divisors*: finitely many nonconstant integer-valued polynomials have infinitely many
  common prime divisors (the case of one polynomial is Schur's theorem), a rational root makes
  almost all primes prime divisors, and a monic polynomial with coefficients in the ring of
  integers of a number field, irreducible over the field and of degree at least two, has no root
  modulo infinitely many primes (Jordan's lemma and Chebotarev).
- *Hilbert's irreducibility theorem on an arithmetic progression* (Schinzel's Theorem 46): over a
  number field, finitely many irreducible polynomials in parameters `t ∈ ℤ^r` and variables `x`,
  each involving some variable `x`, stay irreducible, and a nonzero `F₀(t)` stays nonzero, on a
  whole residue class `t ≡ b (mod a)`.

The roadmap consumes Perron's criterion and the binomial basis of the integer-valued polynomials
from [ClassicalArithmeticCompletion]; thin sets and their integral count from
[InverseGaloisAndArithmeticFundamentalGroups] IG.2.5, from which it derives irreducible
specializations at integer points over `ℚ` and, by its own descent, over number fields; Schur's
theorem for one integer polynomial from [ArithmeticDynamics] 6.17; and the Newton polygon of a
polynomial over a valued ring, with its slopes, from Tau Ceti, for the truncated exponential. Its
Newton polytope is that of [NonnegativePolynomialsAndSumsOfSquares] 1.2 with a commutative
semiring of coefficients in place of `ℝ`, and its prime divisors of general polynomial values sit
beside the prime divisors of cyclotomic values in [PrimitivePrimeDivisors].

Layer 1 treats Newton polytopes and Ostrowski's theorem; Layer 2 criteria with a dominant
coefficient; Layer 3 small values and the truncated exponential; Layer 4 trinomials; Layer 5
integer-valued polynomials and rational functions; Layer 6 prime divisors; and Layer 7 Hilbert's
irreducibility theorem on a progression. Layers 1–5 are independent of each other; Layer 6 uses
Layer 5, and Layer 7 uses Layer 6.

## Conventions

- **Polynomials.** `ℤ[X]`, `ℚ[X]` and `K[X]` are Mathlib's `Polynomial`; polynomials in several
  variables are `MvPolynomial σ R`, and Laurent polynomials in several variables are
  `AddMonoidAlgebra R (σ →₀ ℤ)`. Exponent vectors are read in `σ → ℝ`.
- **Newton polytopes.** `C(f)` denotes the Newton polytope of `f`. The origin is not among
  the generating points unless it is an exponent, for polynomials and for Laurent polynomials.
- **Irreducibility.** A monic integer polynomial is stated irreducible in `ℤ[X]`; by Gauss's lemma
  (`Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast`) this is irreducibility over
  `ℚ`. A non-monic statement says over which ring it holds.
- **Integer-valued.** `f ∈ ℚ[X]` is integer-valued when `∀ n : ℤ, ∃ m : ℤ, f.eval (n : ℚ) = m`.
  This explicit hypothesis replaces a named ring `Int(ℤ)`, which
  [ClassicalArithmeticCompletion] 3.6 describes in prose.
- **Junk values.** `RatFunc.eval` is `0` at a pole; `natDegree 0 = 0`; a polynomial of
  `natDegree 0` with a prime constant is irreducible in `ℤ[X]` and a unit in `ℚ[X]`.
- **Sources.** Pólya–Szegő problems are those of Part VIII, Chapter 2; Prasolov, Schinzel,
  Mignotte–Ştefănescu and Lang are cited by number and printed page of the editions listed in
  *References*.
- **The truncated exponential.** The polynomial `1 + x + ⋯ + xⁿ/n!` of `ℚ[X]` is Mathlib's
  `PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)`, written `eₙ` in the prose of 3.3.
  `PowerSeries.trunc m` keeps the degrees below `m`, so that the order `n` has the index `n + 1`:
  the indices `1`, `2`, `3` give `1`, `1 + x`, `1 + x + x²/2`, and the index `0` gives `0`.
- **Proved and derived statements.** A statement marked *proved* is API of a definition or a
  composition of pinned lemmas. It is proved in `Suggested.lean` without use of a target, it is
  not a target, and it serves as a check of the definition it accompanies. A statement marked
  *derived* (`irreducible_of_osada`, `irreducible_of_brauer`, `infinite_primeDivisors`) has in
  `Suggested.lean` a complete proof from the targets named with it, and it holds when those
  targets do.
- **Prose corollaries.** A statement one step from a Lean-named statement or from a supplier is
  stated in prose, with that step, and carries no Lean name.
- **Namespace.** Declarations live in `TauCetiRoadmap.IrreducibilityCriteriaAndPrimeDivisors`;
  in Tau Ceti they belong to `TauCeti`. Names below are given relative to that namespace.

## Layer 1: Newton polytopes

### 1.1 The Newton polytope

*Needs:* Mathlib `convexHull`.

The statements of this layer use two definitions of [NonnegativePolynomialsAndSumsOfSquares] 1.2,
which `Suggested.lean` restates with a commutative semiring of coefficients:

- `exponentVector`, the additive map `(σ →₀ ℕ) → (σ → ℝ)` sending an exponent to its point;
- `MvPolynomial.newtonPolytope`: for `f ∈ R[x_σ]`, the convex hull in `σ → ℝ` of the exponent
  vectors of the terms of `f`.

This section has no target. One lemma on sums accompanies the definition.

- **Sums** (`MvPolynomial.newtonPolytope_add_subset`): `C(f + g)` lies in the convex hull of
  `C(f) ∪ C(g)`. Proved; not a target.

**Checks.**
- `f = 1 + x + y`: `C(f)` is the triangle with vertices `(0, 0)`, `(1, 0)`, `(0, 1)`.
- One variable: `C(f)` is the interval from the trailing degree to the degree; for
  `x²(3 + x − x⁴)` it is `[2, 6]`.
- `f = 0`: the support is empty and `C(0) = ∅`, over every `R`.
- Negative control: `f = x + 1`, `g = −x + y` give `C(f + g)` the segment from `(0, 0)` to
  `(0, 1)`, strictly smaller than the convex hull of `C(f) ∪ C(g)`.

### 1.2 Ostrowski's theorem

*Needs:* 1.1; Mathlib `convexHull_add`, `extremePoints_convexHull_subset`, `vectorSpan`.

- **Inclusion** (`MvPolynomial.newtonPolytope_mul_subset`): over every commutative semiring,
  `C(fg) ⊆ C(f) + C(g)`.
- **Extreme points of a Minkowski sum** (`existsUnique_add_of_mem_extremePoints`): in a real vector
  space, an extreme point of `conv A + conv B` is `a + b` for exactly one pair `a ∈ A`, `b ∈ B`.
- **Coefficients at extreme points** (`MvPolynomial.coeff_mul_of_mem_extremePoints`): if the
  exponent vector of `a + b`, with `a ∈ supp f` and `b ∈ supp g`, is an extreme point of
  `C(f) + C(g)`, then the coefficient of `x^(a+b)` in `fg` is `f_a g_b` (Schinzel, §1.10,
  Corollary 3, p. 89).
- **Ostrowski's theorem** (`MvPolynomial.newtonPolytope_mul`): over a commutative semiring without
  zero divisors, `C(fg) = C(f) + C(g)` (Schinzel, §1.10, Theorem 18, p. 89, for Laurent
  polynomials over a field).
- **Powers** (`MvPolynomial.newtonPolytope_pow`): for `f ≠ 0`, `C(fⁿ) = n · C(f)`.
- **Direction space** (`MvPolynomial.vectorSpan_newtonPolytope_mul`): for `f, g ≠ 0` the direction
  space of `C(fg)`, the span of the differences of its points, is the sum of the direction spaces
  of `C(f)` and `C(g)` (Schinzel, §1.10, Corollary 5, p. 90). The dimension of `C(fg)` is
  therefore at most `dim C(f) + dim C(g)`; it is not additive.

*Proof route.* Follows Schinzel. The inclusion holds because every exponent of `fg` is a sum of
exponents of `f` and `g`, and `convexHull_add`. At an extreme point `v` of `C(f) + C(g)` the
decomposition `v = a + b` is unique: if also `v = a′ + b′`, then `v` is the midpoint of
`a + b′` and `a′ + b`, and `a, b` are extreme in `conv A`, `conv B`, hence in `A`, `B`
(`extremePoints_convexHull_subset`). So the coefficient of `fg` at `v` is the single product
`f_a g_b`, nonzero without zero divisors. Every extreme point of `C(f) + C(g)` is therefore an
exponent of `fg`, and the convex hull of a finite set is the hull of its extreme points
(Krein–Milman for a compact convex set), which gives the reverse inclusion; the convexity and
the compactness of a Newton polytope are those of the convex hull of a finite set. Powers follow
by induction and convexity (`C + C = 2C` for convex `C`). The direction space of a Minkowski sum
of nonempty sets is the sum of the direction spaces.

**Checks.**
- `(x + y)(x − y) = x² − y²`: `C` is the segment from `(2, 0)` to `(0, 2)`, equal to
  `C(x + y) + C(x − y)`, although the interior exponent `(1, 1)` cancels.
- `f = 1 + x + y`: `C(f³)` has vertices `(0, 0)`, `(3, 0)`, `(0, 3)`.
- `f = g = 1 + x`: `C(f)`, `C(g)` and `C(fg) = [0, 2]` all have dimension `1` and the same
  direction space; the dimensions do not add.
- All `6400` ordered pairs of the `80` nonzero `f, g ∈ ℤ[x, y]` with terms among `1, x, y, xy`
  and coefficients in `{−1, 0, 1}`: the vertices of `C(fg)` are those of `C(f) + C(g)`, the vertex
  coefficients multiply, and the direction space of `C(fg)` is the sum.
- Among these pairs, `2816` products lose an exponent by cancellation.
- Among these pairs, `4768` have `dim C(fg) ≠ dim C(f) + dim C(g)`.
- Negative control: over `ℤ/4ℤ`, `(2x + 1)² = 1`, so `C(f²) = {0}` while `C(f) + C(f) = [0, 2]`;
  the inclusion still holds.

### 1.3 The segment criterion

*Needs:* 1.2; Mathlib `segment`.

- **Segment criterion** (`MvPolynomial.irreducible_of_newtonPolytope_eq_segment`): over a field,
  if `C(f)` is the segment between the distinct exponent vectors of `a` and `b`, the only lattice
  points on it are its endpoints, and no variable `xᵢ` divides `f`, then `f` is irreducible
  (a corollary of Ostrowski's theorem: Schinzel, §1.10, Theorem 18, p. 89).

*Proof route.* By Ostrowski's theorem, `f = gh` makes `C(g) + C(h)` this segment, so `C(g)` and
`C(h)` are parallel lattice segments or points whose endpoints add up to `a` and `b`. If both had
positive length, `a_g + b_h` would be a third lattice point on the segment. So one factor has a
single exponent: it is a monomial, a constant because no variable divides `f`.

**Checks.**
- `x² + y³` is irreducible: the segment from `(2, 0)` to `(0, 3)` has no interior lattice point.
- `x⁴y² + z³` is irreducible: the direction `(−4, −2, 3)` is primitive.
- Negative control: `x² − y² = (x − y)(x + y)`, and `(1, 1)` lies on its segment.
- Negative control: `xy + x = x(y + 1)` has a primitive segment, but `x` divides it.
- `x² + y²` is irreducible over `ℚ` although `(1, 1)` lies on its segment: the criterion is
  sufficient, not necessary.

### 1.4 Laurent polynomials

*Needs:* 1.2; Mathlib `AddMonoidAlgebra`.

**Definition** (`AddMonoidAlgebra.newtonPolytope`): for `F ∈ R[σ →₀ ℤ]`, the convex hull of the
exponent vectors in `σ → ℝ` of its terms. The origin is not adjoined.

- **Inclusion** (`AddMonoidAlgebra.newtonPolytope_mul_subset`): over every commutative semiring.
- **Ostrowski's theorem for Laurent polynomials** (`AddMonoidAlgebra.newtonPolytope_mul`): without
  zero divisors, `C(FG) = C(F) + C(G)` (Schinzel, §1.10, Definition 9, p. 88, and Theorem 18,
  p. 89).

*Proof route.* As in 1.2, with exponents in `σ →₀ ℤ`; or multiply by a monomial to clear negative
exponents and apply 1.2, translations commuting with Minkowski sums.

**Checks.**
- The Laurent monomial `x⁻²y` has polytope the point `(−2, 1)`.
- `(x⁻¹ + y)(x − y⁻¹) = xy − x⁻¹y⁻¹`: the constant terms cancel, and the polytope is the segment
  from `(−1, −1)` to `(1, 1)`, the sum of two parallel segments.
- On polynomials (exponents in `ℕ`) the definition agrees with that of 1.1.
- `x · x⁻¹ = 1`: `C(x) + C(x⁻¹) = {1} + {−1} = {0} = C(1)`. With the origin adjoined the sum
  would be `[0, 1] + [−1, 0] = [−1, 1]`, not `{0}`.
- Negative control: over `ℤ/4ℤ`, `(2x⁻¹ + 1)² = 1`, so equality fails with zero divisors.

### Dependencies

Mathlib convexity (`convexHull_add`, extreme points, hulls of finite sets).

## Layer 2: a dominant coefficient

### 2.1 Osada's criterion

*Needs:* Mathlib `Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`,
`NumberField.Embeddings.pow_eq_one_of_norm_le_one`.

- **Root location** (`one_lt_norm_of_osada`): for a monic `f ∈ ℤ[X]` with `f(0) = ±p` and
  `1 + |a₁| + ⋯ + |a_{n-1}| < p`, every complex root has `|z| > 1` (proof of Prasolov's
  Theorem 2.2.7, p. 58).
- **The equality case** (`irreducible_of_osada_of_le`): for a monic `f ∈ ℤ[X]` with `f(0) = ±p`,
  `p` prime and `1 + |a₁| + ⋯ + |a_{n-1}| ≤ p`, `f` is irreducible if no complex root is a root of
  unity (Prasolov, Theorem 2.2.7(b), p. 58; route differs).
- **Osada's criterion** (`irreducible_of_osada`): with the strict inequality and `p` prime, `f` is
  irreducible (Prasolov, Theorem 2.2.7(a), p. 58). Derived from the two statements above: a root
  of modulus greater than `1` is not a root of unity.

*Proof route.* A root with `|z| ≤ 1` would give `p = |zⁿ + ⋯ + a₁z| ≤ 1 + ∑|aᵢ|`. In the
equality case a root with `|z| < 1` would give `p ≤ |z|(1 + ∑|aᵢ|) < p`, so every root has
`|z| ≥ 1`. If `f = gh` with `g, h` monic of positive degree, `|g(0)h(0)| = p`, so one of them,
say `g`, has `|g(0)| = 1`, the product of the moduli of its roots
(`Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`); all roots of `g` then lie on the unit
circle. They are algebraic integers all of whose conjugates have modulus `1`, hence roots of
unity by Kronecker's theorem (`NumberField.Embeddings.pow_eq_one_of_norm_le_one`), against the
hypothesis. Prasolov's argument for (b) is replaced by this one; for (a) he concludes from
`|g(0)| = 1` and the root location.

**Checks.**
- `x³ + x + 3` is irreducible: `p = 3 > 1 + 1`.
- All `1128` monic `f` of degree at most `4` with `a₁, …, a_{n-1} ∈ {−2, …, 2}`, `f(0) = ±p`,
  `p ≤ 13` prime and `p > 1 + ∑|aᵢ|`: every root has modulus greater than `1` (the smallest is
  `1.0629`), and every `f` is irreducible.
- `x² + x + 2`: equality `2 = 1 + 1`, roots of modulus `√2`, irreducible.
- All `128` polynomials of the same family with `p = 1 + ∑|aᵢ|` and no root that is a root of
  unity are irreducible.
- Negative control: `x² + 3x + 2 = (x + 1)(x + 2)`, where `p = 2` is prime but `1 + 3 > 2`.
- Negative control: `x² + 2x − 8 = (x − 2)(x + 4)`, where `8 > 1 + 2` but `8` is not prime.
- Negative control: `x² + x − 2 = (x − 1)(x + 2)` has equality and the root `1`.

### 2.2 Brauer's criterion

*Needs:* Tau Ceti `TauCeti.rouche_add`, `Polynomial.analyticOrderAt_eval`,
`Polynomial.Monic.irreducible_of_card_outer_roots_eq_one`.

- **Root location** (`card_outer_roots_brauer`): for `n ≥ 1` and integers `c₁ ≥ ⋯ ≥ cₙ ≥ 1`, the
  polynomial `xⁿ − c₁xⁿ⁻¹ − ⋯ − cₙ` has exactly one complex root, with multiplicity, in `|z| ≥ 1`
  (proof of Prasolov's Theorem 2.2.6, p. 57, completed on the unit circle as below).
- **Brauer's criterion** (`irreducible_of_brauer`): under the same hypotheses the polynomial is
  irreducible (Prasolov, Theorem 2.2.6, p. 57, there for `n ≥ 2`). Derived from the root location
  by `Polynomial.Monic.irreducible_of_card_outer_roots_eq_one`, since `f(0) = −cₙ ≠ 0`.

*Proof route.* For `n = 1` the polynomial is `x − c₁` with the root `c₁ ≥ 1`. Let `n ≥ 2` and
write `(z − 1)f = zⁿ⁺¹ − b₁zⁿ + b₂zⁿ⁻¹ + ⋯ + bₙz + bₙ₊₁` with `b₁ = 1 + c₁`,
`bᵢ = cᵢ₋₁ − cᵢ ≥ 0` for `2 ≤ i ≤ n` and `bₙ₊₁ = cₙ`, so that `b₁ = 1 + b₂ + ⋯ + bₙ₊₁`.
*Counting.* On a circle `|z| = R` with `1 < R ≤ 3/2`,
`|zⁿ⁺¹ + b₂zⁿ⁻¹ + ⋯ + bₙ₊₁| ≤ Rⁿ⁺¹ + (c₁ − cₙ)Rⁿ⁻¹ + cₙ < b₁Rⁿ`, the last inequality being
`Rⁿ⁻²(R − 1)(c₁R + cₙ − R²) + cₙ(Rⁿ⁻² − 1) > 0`. By Rouché's theorem (`TauCeti.rouche_add`, with
`Polynomial.analyticOrderAt_eval` converting analytic orders to root multiplicities) `(z − 1)f`
has as many roots in `|z| < R` as `b₁zⁿ`, namely `n`. This holds for every such `R`, so
`(z − 1)f` has `n` roots in `|z| ≤ 1` and `f` has `n − 1` of them, because `f(1) ≠ 0`; the
remaining root of `f` has `|z| > 1`. Prasolov obtains the same count from an expansion in
`R − 1`. *The unit circle.* Prasolov's proof stops at this count. A root `w` of `f` with
`|w| = 1` satisfies `b₁wⁿ = wⁿ⁺¹ + b₂wⁿ⁻¹ + ⋯ + bₙ₊₁`, where the right side has modulus at most
`1 + b₂ + ⋯ + bₙ₊₁ = b₁`. Equality in the triangle inequality makes all nonzero terms positive
multiples of one unit vector, which is `1` because `bₙ₊₁ > 0`; so `wⁿ⁺¹ = 1` and `wⁿ = 1`, hence
`w = 1`, while `f(1) = 1 − c₁ − ⋯ − cₙ < 0`. So `f` has no root on the unit circle, and exactly
one root in `|z| ≥ 1`.

**Checks.**
- `c = (1, 1, 1, 1)`: `x⁴ − x³ − x² − x − 1` has one root `≈ 1.9276` and three of moduli
  `0.7748`, `0.8183`, `0.8183`.
- All `209` antitone `c` with `n ≤ 6` and `1 ≤ cᵢ ≤ 4`: exactly one root in `|z| ≥ 1`; for
  `n ≥ 2` no root modulus is closer to `1` than `0.0237`.
- `n = 1`, `c₁ = 1`: `x − 1`, whose root lies on the unit circle and is counted.
- Negative control: `c = (1, 2)` is not antitone, and `x² − x − 2 = (x − 2)(x + 1)`.
- Negative control: `c = (1, 0)` violates `cₙ ≥ 1`, and `x² − x = x(x − 1)`.

### 2.3 Perron's criterion

Perron's criterion is consumed, not restated: a monic `f ∈ ℤ[X]` of degree `n ≥ 2` with
`f(0) ≠ 0` and `|aₙ₋₁| > 1 + |aₙ₋₂| + ⋯ + |a₀|` is irreducible, and so is `f` with equality when
`f(±1) ≠ 0` ([ClassicalArithmeticCompletion] 3.1, 3.2, 3.21, 3.30, 3.39 and 3.45, with the root
location over `ℝ` and `ℂ`). Its corollary for trinomials `xⁿ ± axⁿ⁻¹ ± 1`, `a ≥ 3`, is the remark
after Prasolov's Theorem 2.3.5, p. 64.

### Dependencies

Tau Ceti Rouché and outer-root criterion; Mathlib Kronecker theorem;
[ClassicalArithmeticCompletion] for Perron.

## Layer 3: small values

### 3.1 Pólya's theorem

*Needs:* Mathlib `Lagrange.leadingCoeff_eq_sum`,
`Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast`.

- **Pólya's lemma** (`exists_factorial_div_two_pow_le_abs_eval`): a nonzero `g ∈ ℤ[X]` of degree
  `k` satisfies `|g(d)| ≥ k!/2ᵏ` at some point `d` of any set of `k + 1` integers (Prasolov,
  Lemma in the proof of Theorem 2.2.8, p. 58).
- **Pólya's theorem** (`irreducible_of_abs_eval_lt`): if `f ∈ ℤ[X]` of degree `n ≥ 1` takes at `n`
  distinct integers nonzero values with `|f(aᵢ)| < m!/2ᵐ`, `m = ⌈n/2⌉`, then `f` is irreducible
  over `ℚ` (Prasolov, Theorem 2.2.8, p. 58; Pólya–Szegő, Problem 118, p. 132).

*Proof route.* Follows Prasolov. The leading coefficient of `g` is
`∑ g(dᵢ)/∏_{j≠i}(dᵢ − dⱼ)` (`Lagrange.leadingCoeff_eq_sum`), an integer of absolute value at least
`1`; for sorted integers `∏_{j≠i} |dᵢ − dⱼ| ≥ i!(k − i)!`, and `∑ 1/(i!(k − i)!) = 2ᵏ/k!`. For
Pólya's theorem, a factorization over `ℚ` gives one over `ℤ` (Gauss), with a factor `g` of degree
`k ≥ m`; `g(aᵢ)` divides `f(aᵢ)`, so `|g(aᵢ)| < m!/2ᵐ ≤ k!/2ᵏ` at `n ≥ k + 1` points,
contradicting the lemma.

**Checks.**
- `k = 0`: a nonzero constant `c` satisfies `|c| ≥ 1`.
- `f = 2((x − 1)⋯(x − 10) + 1)`: degree `10`, value `2` at `1, …, 10`, bound `5!/2⁵ = 3.75`, so
  `f` is irreducible over `ℚ`.
- The same `f` is reducible in `ℤ[X]`, its content being `2`: the conclusion is over `ℚ`.
- For `n ≤ 6` the bound `m!/2ᵐ` is `1/2` or `3/4`, below `1`, and the theorem is vacuous.
- Negative control: `(x² − 5x + 5)⁴` of degree `8` (bound `3/2`) takes the value `1` only at
  `1, 2, 3, 4`, fewer than `8` points.

### 3.2 Schur's products

*Needs:* Mathlib `Polynomial` only.

- **Minus one** (`irreducible_prod_X_sub_C_sub_one`): for a nonempty finite set of distinct
  integers, `(x − a₁)⋯(x − aₙ) − 1` is irreducible (Pólya–Szegő, Problem 121, p. 133; Prasolov,
  Problem 2.6(a), p. 74; Mignotte–Ştefănescu, Proposition 1.8.6, p. 62, for `n ≥ 2`).
- **Plus one, exceptional sets** (`IsSchurExceptional.exists_prod_X_sub_C_add_one_eq_sq`): for
  `{c, c + 2}` and `{c, …, c + 3}`, `(x − a₁)⋯(x − aₙ) + 1` is a square. Proved, with the
  squares `(x − c − 1)²` and `((x − c)² − 3(x − c) + 1)²`; not a target.
- **Plus one** (`irreducible_prod_X_sub_C_add_one_iff`): `(x − a₁)⋯(x − aₙ) + 1` is irreducible
  in `ℤ[X]` exactly when the set is not exceptional (Pólya–Szegő, Problem 122, p. 133;
  Prasolov, Problem 2.6(b), p. 74; Mignotte–Ştefănescu, Proposition 1.8.7, p. 63, for `n ≥ 6`).
- **Squares plus one** (`irreducible_prod_X_sub_C_sq_add_one`): `(x − a₁)²⋯(x − aₙ)² + 1` is
  irreducible (Pólya–Szegő, Problem 123, p. 133; Prasolov, Problem 2.6(c), p. 74).

**Definition** (`IsSchurExceptional`): a finite set of integers of the form `{c, c + 2}` or
`{c, c + 1, c + 2, c + 3}`.

*Proof route.* The polynomials are monic, so a factorization has monic integer factors `g, h`,
and `g(aᵢ)h(aᵢ) = ∓1`. For the minus sign `g(aᵢ) = −h(aᵢ)` at `n` points forces `g = −h`,
impossible for monic factors. For the plus sign `g(aᵢ) = h(aᵢ)` gives `g = h` and `f = g²`, so
`∏(x − aᵢ) = (g − 1)(g + 1)`: the `aᵢ` split into the roots of `g − 1` and those of `g + 1`, two
monic polynomials of the same degree that differ by `2`, and comparing them pins down the
exceptional sets. Pólya–Szegő (solution 122, p. 326) instead evaluate `f` at a half-integer,
where it is negative for `n ≥ 6`. For squares, `f > 0` on `ℝ`, so both factors are positive on
`ℝ` and `g(aᵢ) = h(aᵢ) = 1`; if the degrees differ the smaller factor is `1`, and otherwise
`g = h` and `1 = (g − P)(g + P)` with `P = ∏(x − aᵢ)`, which is impossible (Pólya–Szegő,
solution 123, pp. 326–327).

**Checks.**
- `{0, 2}`: `x(x − 2) + 1 = (x − 1)²`.
- `{0, 1, 2, 3}`: `x(x − 1)(x − 2)(x − 3) + 1 = (x² − 3x + 1)²`.
- Negative control: `{0, 1, 2, 4}` is not exceptional, and
  `x(x − 1)(x − 2)(x − 4) + 1 = x⁴ − 7x³ + 14x² − 8x + 1` is irreducible.
- All `512` subsets of `{−4, …, 4}`, the empty set included: the plus-sign product is reducible
  exactly for the `13` exceptional sets, each time a square.
- All `127` nonempty subsets of `{−3, …, 3}`: the minus-sign product is irreducible.
- All `128` subsets of `{−3, …, 3}`: the product of squares plus one is irreducible.
- The empty set: `1 + 1 = 2` is irreducible in `ℤ[X]` and the empty set is not exceptional,
  while `1 − 1 = 0` is not irreducible, whence the nonemptiness hypothesis.
- Negative control: `(x − 1)²(x − 2)² − 1 = (x² − 3x + 1)(x² − 3x + 3)`.

### 3.3 The truncated exponential

*Needs:* Mathlib `PowerSeries.trunc`, `PowerSeries.exp`, `PowerSeries.coeff_trunc`,
`PowerSeries.coeff_exp`, `padicValRat`, `Nat.Prime.sub_one_mul_multiplicity_factorial`,
`Padic.valuation_ratCast`; Tau Ceti `Polynomial.newtonSlopes`,
`Polynomial.newtonSlopes_le_of_dvd`, `Polynomial.card_newtonSlopes`,
`Polynomial.count_newtonSlopes_of_isFiniteFace`,
`TauCeti.IsLowerConvexEnvelope.exists_rat_eq_and_den_dvd_of_isFiniteFace`,
`TauCeti.NormedRing.PseudoUniformizer.addValuation`,
`TauCeti.NormedRing.PseudoUniformizer.addValuation_eq_map_padicAddValuation`.

The truncated exponential `eₙ = 1 + x + x²/2! + ⋯ + xⁿ/n!` in `ℚ[X]` is the truncation below
degree `n + 1` of Mathlib's exponential power series over `ℚ`,
`PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)`, and the statements of this section are stated
for that expression. Its coefficient of `xʲ` is `1/j!` for `j ≤ n` and `0` for `j > n`
(`PowerSeries.coeff_trunc`, `PowerSeries.coeff_exp`).

- **Multiplicities of slopes** (`Polynomial.den_dvd_count_newtonSlopes`): for an additive
  valuation with integer values on the nonzero elements of a ring, and a nonzero polynomial, the
  multiplicity of a rational number `q` among the Newton slopes is a multiple of the denominator
  of `q`. Proved, from the two face lemmas named above; not a target. Tau Ceti has the case in
  which every slope of the polynomial is `q` (`Polynomial.den_dvd_card_newtonSlopes`, in
  `TauCeti/NumberTheory/NewtonPolygon/Slopes.lean`) and, from it, the divisibility of the degree
  of a factor in that case (`Polynomial.den_dvd_natDegree_of_dvd`, in
  `TauCeti/NumberTheory/NewtonPolygon/Irreducible.lean`).
  The polygon of `eₙ` has several slopes (`n = 12`, `p = 2`: `−7/8` and `−3/4`), whence the form
  with multiplicities.
- **The slopes** (`PowerSeries.exists_eq_of_mem_newtonSlopes_trunc_exp`): for the `p`-adic
  valuation on `ℚ`, if `pᵏ` divides `n`, every Newton slope of `eₙ` is
  `−(pᵗ − 1)/((p − 1)pᵗ)` for some `t ≥ k`.
- **Degrees of factors** (`PowerSeries.pow_dvd_natDegree_of_dvd_trunc_exp`): if `pᵏ` divides
  `n`, then `pᵏ` divides the degree of every factor of `eₙ` in `ℚ[X]`.
- **Schur's theorem** (`PowerSeries.irreducible_trunc_exp`): `eₙ` is irreducible over `ℚ` for
  `n ≥ 1` (statement: Prasolov, Example 2.1.6, p. 51).

The statement on the slopes and the statement on the degrees of factors are this roadmap's own:
neither is quoted from a source, and the route below is complete. Only the irreducibility of
`eₙ` carries a locator.

*Proof route.* By the `p`-adic Newton polygons of `eₙ`, one prime at a time. *The valuation.* The
`p`-adic valuation on `ℚ` with values in `ℝ ∪ {∞}` is the restriction to `ℚ` of
`TauCeti.NormedRing.PseudoUniformizer.addValuation` at the uniformizer `p` of `ℚ_p`, which is the
`p`-adic valuation by
`TauCeti.NormedRing.PseudoUniformizer.addValuation_eq_map_padicAddValuation` and
`Padic.valuation_ratCast`; its values on nonzero rationals are the integers `padicValRat`.
*The polygon.* The coefficient `1/j!` of `xʲ`, `j ≤ n`, has valuation `−v(j!)`, and Legendre's
formula
(`Nat.Prime.sub_one_mul_multiplicity_factorial`) gives `(p − 1)v(j!) = j − s_p(j)` with `s_p` the
sum of the digits in base `p`. Put `N_t = pᵗ⌊n/pᵗ⌋`. The points `(N_t, −v(N_t!))` lie on the
Newton polygon and every other point `(j, −v(j!))`, `j ≤ n`, lies on or above the chords between
consecutive distinct ones, because `s_p(j) ≥ s_p(N_{t+1}) + (j − N_{t+1})/pᵗ` for
`N_{t+1} ≤ j ≤ N_t`. The slope on `[N_{t+1}, N_t]`, when `N_{t+1} < N_t`, is
`−(pᵗ − 1)/((p − 1)pᵗ)`, and these slopes increase with `j`, so the chords form the polygon.
If `pᵏ ∣ n` then `N_t = n` for `t ≤ k`, so only `t ≥ k` occur.
*Divisibility.* The rational `(pᵗ − 1)/((p − 1)pᵗ)` has denominator `pᵗ`, since
`(pᵗ − 1)/(p − 1) = 1 + p + ⋯ + pᵗ⁻¹` is prime to `p`. The slopes of a factor `g`, with
multiplicity, are among those of `eₙ` (`Polynomial.newtonSlopes_le_of_dvd`), so each is
of this form with `t ≥ k`, and by `Polynomial.den_dvd_count_newtonSlopes` its multiplicity is a
multiple of `pᵗ`, hence of `pᵏ`. The number of slopes of `g` is `deg g`
(`Polynomial.card_newtonSlopes`; `g(0) ≠ 0` because `eₙ` has constant term `1`).
*Irreducibility.* Every prime power dividing `n` divides `deg g`, so `n ∣ deg g` and
`deg g ∈ {0, n}`. Prasolov's Eisenstein argument for `n! eₙ` needs a prime `p ∣ n` with
`p² ∤ n!`, that is `n = p`, and does not cover composite `n`.

**Checks.**
- Negative control for `n ≥ 1`: `e₀ = 1`, the truncation of index `1`, is a unit, not
  irreducible.
- Negative control for the index in Schur's theorem: with the truncation of index `n` in place
  of `n + 1`, the case `n = 1` is the unit `1`.
- Negative control for the index in the degrees of factors: with the truncation of index `n`,
  the case `n = 2`, `p = 2`, `k = 1` is `1 + x`, a factor of itself of degree `1`.
- `e₁ = 1 + x`, the truncation of index `2`, is irreducible.
- `e₂ = 1 + x + x²/2`, the truncation of index `3`, has discriminant `−1` and is irreducible.
- `4! e₄ = x⁴ + 4x³ + 12x² + 24x + 24` is Eisenstein at no prime (`3 ∤ 4`, `4 ∣ 24`),
  but the statement on degrees at `p = 2`, `k = 2` gives `4 ∣ deg g` for every factor.
- `n = 12`, `p = 2`: the polygon has vertices `(0, 0)`, `(8, −7)`, `(12, −10)` and slopes `−7/8`
  on a face of width `8` and `−3/4` on a face of width `4`; both widths are multiples of `4`.
- `eₙ` is irreducible for every `n` from `1` to `20`.
- For `p ∈ {2, 3, 5, 7}` and every `1 ≤ n < 60` (`236` cases) the vertices are at `j = N_t` and the
  slopes are `−(pᵗ − 1)/((p − 1)pᵗ)`.
- `Polynomial.den_dvd_count_newtonSlopes` with `f = x² − p`, slope `−1/2` of multiplicity `2`.
- Negative control for the integrality hypothesis: with the valuation `v/2`, `x − p` has the
  slope `−1/2` with multiplicity `1`.

### Dependencies

Mathlib Lagrange interpolation and Legendre's formula; Tau Ceti Newton polygons. Neighbouring
small-value criteria are [ClassicalArithmeticCompletion] 3.9 (a prime value far from the roots)
and 3.35 (the size of an irreducible factor at an integer).

## Layer 4: trinomials

### 4.1 Ljunggren's exceptional trinomials

*Needs:* Mathlib `mirror` of a polynomial.

**Definition** (`IsLjunggrenExceptional`): for `d = gcd(n, m)`, `n₁ = n/d`, `m₁ = m/d`: `3`
divides `n₁ + m₁`, and either `n₁, m₁` are odd and `ε = 1`, or `n₁` is even and `ε' = 1`, or `m₁`
is even and `ε = ε'`.

- **Common roots with the mirror**
  (`pow_eq_one_of_aeval_eq_zero_of_aeval_mirror_eq_zero`): for `0 < m < n`, a common complex root
  of `xⁿ + εxᵐ + ε'` and of its mirror `ε'xⁿ + εxⁿ⁻ᵐ + 1` satisfies `z^(6d) = 1` (Prasolov,
  Lemma 2.3.2, p. 62, and the proof of Theorem 2.3.5, p. 64).

*Proof route.* Follows Prasolov: apply Lemma 2.3.2 to the four-term product
`(xⁿ + εxᵐ + ε')(xⁿ − ε') = x²ⁿ + εxⁿ⁺ᵐ − εε'xᵐ − 1`; the cases `λⁿ = ±1` contradict the
equation, and the remaining case gives `λ³ⁿ = ε'` and `λ³ᵐ = εε'`, hence `λ^(3d) = ±1` by Bézout.

**Checks.**
- `(5, 1, 1, 1)` is exceptional, and `x⁵ + x + 1 = (x² + x + 1)(x³ − x² + 1)`.
- Negative control: `(4, 1, 1, 1)` is not exceptional (`4 + 1 = 5`), and `x⁴ + x + 1` is
  irreducible.
- `n = 2m` falls outside the exceptional factorization of 4.2: `(36, 18, −1, 1)` satisfies the
  pattern, yet `x³⁶ − x¹⁸ + 1` is the cyclotomic polynomial `Φ₁₀₈`, irreducible.
- For `n = 2m` the pattern holds exactly when `ε' = 1`: `(2, 1, 1, −1)` is not exceptional, and
  `x² + x − 1` is irreducible.
- The common-root bound `z^(6d) = 1` holds in all `1104` cases `0 < m < n ≤ 24` with the four
  choices of signs.

### 4.2 Ljunggren's theorem

*Needs:* 4.1; Mathlib `Polynomial.IsUnitTrinomial.irreducible_of_coprime'`.

- **Irreducibility** (`irreducible_X_pow_add_C_mul_X_pow_add_C`): for `0 < m < n`, a
  non-exceptional `xⁿ + εxᵐ + ε'` is irreducible (Prasolov, Theorem 2.3.5, p. 63, for `n ≥ 2m`).
- **Exceptional factorization** (`IsLjunggrenExceptional.exists_eq_mul`): for `n > 2m ≥ 2`, an
  exceptional trinomial is `x^(2d) + ε^(m₁)ε'^(n₁)x^d + 1` times an irreducible polynomial
  (Prasolov, Theorem 2.3.5, p. 63).
- **The trinomial `xⁿ + x + 1`** (`irreducible_X_pow_add_X_add_one_iff`): irreducible in `ℤ[X]`
  exactly when `n = 2` or `n ≢ 2 (mod 3)` (Prasolov, Theorem 2.3.5, p. 63, with `m = 1`).

The statements deviate from Prasolov's print in two respects. He assumes `n ≥ 2m`. The
irreducibility statement has no condition on `n` and `2m`, because the route below uses none.
The exceptional factorization is stated for `n > 2m`: for `n = 2m` an exceptional trinomial is
the quadratic factor itself (third Check of 4.1). He prints the quadratic factor with the
exponents `m`, `n`; the correct exponents are `m₁`, `n₁`, as the second Check below shows. As a
corollary, for `n > 2m ≥ 2` the trinomial is irreducible exactly when it is not exceptional: the
quadratic factor has degree `2d < n`, so an exceptional trinomial is reducible. The mirror of the
trinomial is `ε'(xⁿ + εε'xⁿ⁻ᵐ + ε')`; it has `n − m` in place of `m` and is exceptional exactly
when the trinomial is, so the corollary holds for `m < n < 2m` as well. For `n = 2m` it fails
(sixth Check below).

*Proof route.* Mathlib's `Polynomial.IsUnitTrinomial.irreducible_of_coprime'` gives
irreducibility of a unit trinomial without common roots with its mirror, with no condition on
the exponents, and that is the non-exceptional case for every `0 < m < n`: by 4.1 a common root
`z` has `z^(6d) = 1`, so `zⁿ`, `εzᵐ` and `ε'` are three numbers of modulus `1` with sum `0`,
whence `zⁿ = ε'ω` and `zᵐ = εε'ω⁻¹` for a primitive cube root of unity `ω`; with `w = z^d` these
read `w^(n₁) = ε'ω`, `w^(m₁) = εε'ω⁻¹`, and since `n₁`, `m₁` are coprime they have a solution `w`
exactly when `3 ∣ n₁ + m₁` and `ε^(n₁)ε'^(n₁+m₁) = 1`, which is the exceptional pattern. In the
exceptional case, with `n > 2m`, the common roots are the roots of the quadratic factor in
`x^d`; they are simple roots of the trinomial (Prasolov, Theorem 2.3.4, p. 63: the roots of
unity among the roots of a trinomial are simple), so the cofactor `g` has no root in common
with its mirror `g*`. The cofactor is not a unit trinomial,
and the Mathlib criterion does not apply to it. Ljunggren's argument is applied to the trinomial
`f` itself: if `g = ab`, put `k = q·a·b*` with `q` the quadratic factor, which is its own mirror
up to sign; then `k·k* = ±f·f*`, and comparing the sums of squares of the coefficients and the
extreme coefficients shows that `k` is `±f` or `±f*` (the mirror-product step for trinomials, on
which Mathlib's proof of the criterion rests). So `a·b*` is `±g` or `±g*`, that is `b* = ±b` or
`a* = ±a`; a nonconstant such factor would give `g` and `g*` a common root, so `a` or `b` is a
unit. The case `xⁿ + x + 1` is `m = 1`,
`ε = ε' = 1` for `n ≥ 3`, with `n ≤ 2` by hand.

**Checks.**
- All `840` trinomials with `2m < n ≤ 30` and the four choices of signs: the `98` exceptional
  ones are the reducible ones, and each factors as stated with an irreducible cofactor.
- `x¹⁰ + x² − 1 = (x⁴ − x² + 1)(x⁶ + x⁴ − 1)`: here `d = 2`, `m₁ = 1`, `n₁ = 5`, and the factor
  has middle sign `ε^(m₁)ε'^(n₁) = −1`; the printed `ε^m ε'^n = +1` gives `x⁴ + x² + 1`, which
  does not divide. The printed factor fails in `11` of the `98` exceptional cases.
- Negative control: in none of the `98` cases does the quadratic with the opposite middle sign
  divide.
- All `1740` trinomials with `0 < m < n ≤ 30` and the four choices of signs: `226` are
  exceptional, and each of the `1514` others is irreducible; a common root with the mirror
  exists exactly in the `226` exceptional cases.
- `x⁵ − x⁴ + 1`, with `n < 2m`, is not exceptional and is irreducible; its mirror is
  `x⁵ − x + 1`.
- Negative control for `n = 2m`: of the `30` exceptional trinomials with `n = 2m ≤ 30`, `11` are
  irreducible, among them `x² + x + 1`, and `19` are reducible, among them
  `x⁴ + x² + 1 = (x² + x + 1)(x² − x + 1)`.
- `x⁵ + x + 1` is reducible; `x² + x + 1` is irreducible although `2 ≡ 2 (mod 3)`.
- `xⁿ + x + 1` is irreducible in `ℤ[X]` exactly when `n = 2` or `n ≢ 2 (mod 3)`, for every `n`
  from `0` to `39`; at `n = 0` and `n = 1` the polynomials are `x + 2` and `2x + 1`.
- Selmer's `xⁿ − x − 1`, irreducible for `n ≠ 1`, is Mathlib's
  `Polynomial.X_pow_sub_X_sub_one_irreducible_rat`.

### Dependencies

Mathlib unit trinomials and Selmer's theorem.

## Layer 5: integer-valued polynomials and rational functions

### 5.1 The fixed divisor

*Needs:* Mathlib `fwdDiff_iter_eq_sum_shift`; Tau Ceti
`TauCeti.factorial_smul_ringChoose_X_eq_descPochhammer`; [ClassicalArithmeticCompletion] 3.38,
3.43.

[ClassicalArithmeticCompletion] 3.43 states that the binomial polynomials `C(X, k)` are a
`ℤ`-basis of the integer-valued polynomials, the coordinates of `f` being the differences
`cₖ = Δᵏf(0)`; its 3.38 is the Gregory–Newton expansion. Two corollaries, each one step from
3.43, are used below and are stated in prose.

- *Denominators.* An integer-valued `f ∈ ℚ[X]` has `(deg f)! f ∈ ℤ[X]` (Pólya–Szegő,
  Problem 86, p. 129): `k! C(X, k) = X(X − 1)⋯(X − k + 1)` has integer coefficients
  (`TauCeti.factorial_smul_ringChoose_X_eq_descPochhammer`).
- *The fixed divisor in binomial coordinates.* For `f = ∑ cₖ C(X, k)` with integers `cₖ`, an
  integer `d` divides all values `f(n)`, `n ∈ ℤ`, exactly when it divides every `cₖ` (from
  Pólya–Szegő, Problem 85, p. 129): the `cₖ` are integer combinations of values
  (`fwdDiff_iter_eq_sum_shift`), and the values are integer combinations of the `cₖ`.

The target is the following.

- **Primitive polynomials** (`Polynomial.IsPrimitive.dvd_factorial_of_forall_dvd_eval`): if an
  integer `d` divides all values `f(n)`, `n ∈ ℤ`, of a primitive `f ∈ ℤ[X]`, then `d` divides
  `(deg f)!` (from Pólya–Szegő, Problem 86, p. 129).

*Proof route.* A primitive `f` is nonzero and has a nonzero value, so `d ≠ 0`. Then `f/d` is
integer-valued, `(deg f)! f/d ∈ ℤ[X]` by the first corollary, and `d` divides the content
`(deg f)!` of `(deg f)! f`.

**Checks.**
- `C(X, 2) = x(x − 1)/2` is integer-valued and `2! C(X, 2) = x² − x`.
- All `2400` nonzero `c ∈ {−3, …, 3}⁴`: the greatest common divisor of the values of
  `∑ cₖ C(X, k)` at the integers from `−20` to `20` is `gcd(c₀, …, c₃)`.
- `x³ − x` has coordinates `(0, 0, 6, 6)` and fixed divisor `6 = 3!`.
- `x(x − 1)⋯(x − m + 1)` has fixed divisor `m!` for every `m` from `1` to `7`: the bound is
  attained.
- All `2240` primitive `f` of degree at most `3` with coefficients in `{−3, …, 3}`: the greatest
  common divisor of the values at the integers from `−20` to `20` divides `(deg f)!`.
- `d = 0`: all values vanish exactly when all `cₖ` vanish.
- Negative control: `6x` is not primitive, and its fixed divisor `6` does not divide `1!`.

### 5.2 Rational functions

*Needs:* Mathlib `RatFunc.eval`.

- **Rational functions with integer values** (`exists_eq_algebraMap_of_infinite`): a rational
  function over `ℚ` with integer values at infinitely many integers is a polynomial (Pólya–Szegő,
  Problem 93, p. 130).

A rational function integer-valued at all integers is therefore an integer-valued polynomial
(Prasolov, Theorem 3.2.2, p. 86).

*Proof route.* Write `φ = q + r/s` with `q ∈ ℚ[X]` and `deg r < deg s`. With `D` a common
denominator of the coefficients of `q`, the integers `D φ(n) − D q(n) = D r(n)/s(n)` tend to `0`,
so vanish for large `|n|` in the infinite set; then `r` has infinitely many zeros and `r = 0`.
The finitely many poles, where `RatFunc.eval` is `0`, do not affect an infinite set.

**Checks.**
- `(x² + 1)/(x + 1)` at the integers `n ≠ −1` with `|n| ≤ 1000` is an integer only at
  `−3, −2, 0, 1`: not a polynomial, consistent.
- At the pole `−1` of the same function `RatFunc.eval` returns `0`, an integer; the hypothesis
  then holds at five integers, still finitely many.
- Negative control: `x/2` is integer at all even integers and is a polynomial, but not
  integer-valued: the conclusion is a polynomial, not an integer-valued one.

### Dependencies

Mathlib forward differences; Tau Ceti binomial basis; [ClassicalArithmeticCompletion] 3.6, 3.28,
3.38, 3.43, 3.57 for the theory of integer-valued polynomials.

## Layer 6: prime divisors

### 6.1 Prime divisors

*Needs:* Mathlib `ZMod`.

**Definition** (`primeDivisors`): the primes `p` dividing some nonzero integer value `f(n)`,
`n ∈ ℤ`, of `f ∈ ℚ[X]` (Pólya–Szegő, introduction to Problem 98, p. 130, where `n` runs over the
nonnegative integers; here `n` runs over `ℤ`, which gives the same primes for a nonzero integer
polynomial by the next statement).

- **Roots modulo `p`** (`mem_primeDivisors_map_iff`): for `0 ≠ f ∈ ℤ[X]`, `p` is a prime divisor
  exactly when `f` has a root modulo `p` (used without statement in Pólya–Szegő, solutions 98
  and 99, p. 322, and solution 100, p. 323).

*Proof route.* A root `a` modulo `p` gives values `f(a + kp)` divisible by `p`, nonzero for some
`k ≥ 0` because `f ≠ 0` has finitely many roots.

**Checks.**
- `x² + 1`: the prime divisors are `2` and the primes `p ≡ 1 (mod 4)` (Pólya–Szegő, Problem 98,
  p. 130).
- The constant `6` has prime divisors `{2, 3}`; the constants `0` and `1` have none.
- `x/2` has every prime as a prime divisor (`f(2p) = p`).
- Negative control: `(x² + 1)/3` never takes integer values, and has no prime divisor.

### 6.2 Common prime divisors and Schur's theorem

*Needs:* 5.1, 6.1; Mathlib `Field.exists_primitive_element`; [ArithmeticDynamics] 6.17.

- **Common prime divisors** (`infinite_setOf_forall_mem_primeDivisors`): finitely many nonconstant
  integer-valued polynomials have infinitely many common prime divisors (Prasolov, Theorem 5.1.6,
  p. 190, in the form his proof gives).
- **Schur's theorem** (`infinite_primeDivisors`): a nonconstant integer-valued polynomial has
  infinitely many prime divisors (Pólya–Szegő, Problem 108, p. 131; Prasolov, Theorem 5.1.6,
  p. 190). Derived, as the case of one polynomial of the statement above.

*Proof route.* For a nonconstant `g ∈ ℤ[X]`, [ArithmeticDynamics] 6.17 gives arbitrarily large
primes `p` with a root of `g` modulo `p`; these are prime divisors by 6.1. For the family, the
first corollary of 5.1 gives `(deg fᵢ)! fᵢ ∈ ℤ[X]`, which changes prime divisors only at the
primes dividing `(deg fᵢ)!`. Take a root `αᵢ` of each, a primitive element `α` of
`ℚ(α₁, …, α_n)` (`Field.exists_primitive_element`) with `αᵢ = φᵢ(α)`, `φᵢ ∈ ℚ[X]`, and an
integer multiple `g` of the minimal polynomial of `α`: `g` divides `(deg fᵢ)! fᵢ(φᵢ(x))` in
`ℚ[X]`. At the infinitely many primes `p`
outside the denominators that occur and with a root `β` of `g` modulo `p`, `φᵢ(β)` is a root of
`fᵢ` modulo `p` for every `i`. The English edition of Prasolov prints the union `M₁ ∪ ⋯ ∪ M_n`
of the sets of prime divisors (p. 190); the proof gives the intersection, stated here.

**Checks.**
- `x² + 1` and `x² − 2` have below `200` the common prime divisors
  `2, 17, 41, 73, 89, 97, 113, 137, 193`: the prime `2` and the primes `p ≡ 1 (mod 8)`.
- The elementary step for `x² + 1`, `f(1) = 2`, known primes `{2, 5}`: `f(1 + 20k)/2` for
  `k = 1, …, 4` is `221, 841, 1861, 3281`, each `≡ 1 (mod 10)`, so none has `2` or `5` as a factor.
- The empty family: every prime is a common prime divisor, and the primes are infinitely many.
- Negative control: the constant `6` has only two prime divisors.

### 6.3 Rational roots and Schur's example

*Needs:* 5.1, 6.1.

- **A rational root** (`finite_setOf_not_mem_primeDivisors`): a nonzero integer-valued polynomial
  with a rational root has all but finitely many primes as prime divisors (Pólya–Szegő,
  Problem 101, p. 131).
- **Schur's example** (`mem_primeDivisors_X_sq_sub_two_mul`): every prime is a prime divisor of
  `(x² − 2)(x² − 3)(x² − 6) = x⁶ − 11x⁴ + 36x² − 36` (Pólya–Szegő, Problem 102, p. 131).

*Proof route.* With `N = (deg f)!`, `N f ∈ ℤ[X]` (first corollary of 5.1), and for `r = u/v` in
lowest terms Gauss's lemma gives `N f = (vx − u) g` with `g ∈ ℤ[X]`. For a prime `p ∤ vN`, the
integers `n ≡ u v⁻¹` modulo `p` make `p` divide `N f(n)`, hence `f(n)`, and `f(n) ≠ 0` for all but
finitely many of them. For Schur's example, one of `2, 3, 6` is a square modulo every odd prime by
multiplicativity of the Legendre symbol, and `p = 2` divides `f(0) = −36`.

**Checks.**
- `(2x − 1)(x² + 1)`: every prime below `60` is a prime divisor.
- Schur's example has a root modulo every prime below `2000`; it has no rational root, so the
  rational-root statement has no converse.
- Negative control: `x² + 1` has no rational root and misses the primes `p ≡ 3 (mod 4)`.

### 6.4 Primes without roots

*Needs:* 6.1; Mathlib `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`,
`IsDedekindDomain.HeightOneSpectrum`; Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

- **Jordan's lemma** (`exists_forall_smul_ne`): a group acting transitively on a finite set with
  more than one element has an element without fixed points (Lang, Chapter I, Exercise 15,
  p. 76, for a finite group).
- **Primes without roots over a number field** (`infinite_setOf_forall_eval_notMem`): a monic
  `f ∈ 𝓞_K[X]` of degree at least `2`, irreducible over `K`, has no root modulo infinitely many
  primes `𝔭` of `𝓞_K` (Pólya–Szegő, Problem 100, p. 131, for degree `2` over `ℚ`).
- **Primes that are not prime divisors** (`infinite_setOf_not_mem_primeDivisors`): `f ∈ ℤ[X]` of
  degree at least `2`, irreducible over `ℚ`, has infinitely many primes that are not prime
  divisors (Pólya–Szegő, Problem 100, p. 131, for degree `2`, and the remark in its solution,
  p. 323, for every degree).

*Proof route.* Jordan: Burnside's lemma
(`MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`) for the finite image of the group in
the permutations, with one orbit and the identity fixing more than one point. Over `K`, the Galois
group of the splitting field `L` acts transitively on the roots; an element without fixed points
is, by Chebotarev (`NumberField.Chebotarev.infinite_frobeniusPrimeSet`), a Frobenius element at
infinitely many primes, and outside the primes dividing the discriminant a root modulo `𝔭` would
be fixed by the Frobenius. The integer statement is the case `K = ℚ`, with the leading coefficient
removed by scaling the roots and finitely many primes excluded, and 6.1.

**Checks.**
- `x² + 1` misses `3, 7, 11, 19, 23, 31, 43, 47, 59` below `60`.
- `x³ − 2` has no root modulo `7, 13, 19, 37` below `60`.
- The symmetric group on three points contains the fixed-point-free `3`-cycle.
- Negative control: Schur's example of 6.3, reducible, has a root modulo every prime.
- Negative control: a linear polynomial has a root modulo almost every prime.
- Negative control for Jordan's lemma: on a set with one element every group element fixes the
  point.

### Dependencies

Layer 5 for 6.2 and 6.3; [ArithmeticDynamics] 6.17 for 6.2; Tau Ceti Chebotarev;
[PrimitivePrimeDivisors] for prime divisors of cyclotomic values.

## Layer 7: Hilbert's irreducibility theorem on an arithmetic progression

### 7.1 Specialization

*Needs:* Mathlib `aeval` and `rename` of `MvPolynomial`.

**Definition** (`MvPolynomial.specialize`): for `t : ι → R`, the `R`-algebra map
`R[x_{ι ⊕ κ}] → R[x_κ]` sending the parameter `x_{inl i}` to `t i` and keeping `x_{inr k}`.

- **Basic API** (`MvPolynomial.specialize_X_inl`, `MvPolynomial.specialize_X_inr`): the values
  on the two kinds of variables. Proved; not targets.

**Checks.**
- `F = x² − t` with `t = 2`: the specialization `x² − 2` is irreducible over `ℚ`.
- A polynomial in the parameters alone specializes to the constant of its value.
- Negative control: `F = t` is irreducible but specializes to a constant, a unit; Theorem 46 below
  requires every `Fⱼ` to involve a variable `x`.

### 7.2 Integral specializations and Schinzel's Lemma 2

*Needs:* 6.4; Mathlib `MvPolynomial.schwartz_zippel_totalDegree`,
`Field.exists_primitive_element`, `Field.finite_intermediateField_of_exists_primitive_element`;
[InverseGaloisAndArithmeticFundamentalGroups] IG.2.5.

- **Integral irreducible specialization** (`Polynomial.exists_irreducible_map_eval`): over a
  number field `K`, an irreducible `H ∈ K[t₁, …, t_r][y]`, monic in `y`, has an irreducible
  specialization `H(t₀, y) ∈ K[y]` at some `t₀ ∈ ℤ^r` (the case `h = 1`, `s = 1`, `F₀ = 1` of
  Schinzel, §4.4, Theorem 46, p. 298, for monic `H`; here it is a step towards that theorem,
  with the route below).
- **Schinzel's Lemma 2** (`Polynomial.exists_prime_forall_not_isRoot_map_eval`): over a number
  field `K`, an irreducible `H ∈ K[t₁, …, t_r][y]`, monic of degree greater than `1` in `y`, has for
  every `N ≠ 0` a prime `p ∤ N` and `b ∈ ℤ^r` such that `H(t*, y)` has no root in `K` whenever
  `t* ∈ ℤ^r` and `t* ≡ b (mod p)` (Schinzel, §4.4, Lemma 2, p. 299; route differs).

*Proof route.* Schinzel counts points modulo primes of degree one. Here the route has four steps;
for `r = 0` the first two are empty.

*(1) Over `ℚ`.* Let `G ∈ ℚ[t][y]` be monic and irreducible, `r ≥ 1`, let `L` be its splitting
field over `ℚ(t)` and `Γ` the Galois group of `L` over `ℚ(t)`; `Γ` permutes the roots of `G`
transitively. Two steps connect `G` with IG.2.5, which speaks of a Galois cover and not of a
polynomial; both are steps of this route. *(i) The cover.* Let `D ∈ ℚ[t]` be a nonzero multiple
of the discriminant of `G` in `y` and of the guards of IG.2.5, and let `B` be the integral closure
of `ℚ[t][1/D]` in `L`. The roots of `G` lie in `B` and generate it, and `B` is finite étale over
`ℚ[t][1/D]` because the discriminant is a unit there; so `Spec B` is a Galois cover of the open
set `D ≠ 0` of affine space with group `Γ`. By IG.2.5 (the full-group statement of *Thin sets for
specialization*) there is a thin set `E ⊂ ℚ^r` such that for `t₀ ∈ ℚ^r` outside `E` with
`D(t₀) ≠ 0` the specialization has the full group `Γ`: the fibre of `B` at `t₀` is a field,
and `Γ` is its Galois group over `ℚ`. *(ii) The roots.* Since the discriminant of `G` does not
vanish at `t₀`, the roots of `G` in `B` map injectively, and compatibly with `Γ`, onto the roots
of `G(t₀, y)` in the fibre. So the Galois group of the fibre is transitive on the roots of
`G(t₀, y)`, which are distinct, and `G(t₀, y)` is irreducible. *The count.* By IG.2.5 (*The
integral thin-set count*), `E` has at most `C_E N^(r−1/2) log N` points `a ∈ ℤ^r` with `|aᵢ| ≤ N`,
for `N ≥ 2`; the zeros of `D` among these points are at most `deg D · (2N + 1)^(r−1)`, with
`deg D` the total degree (the Schwartz–Zippel lemma `MvPolynomial.schwartz_zippel_totalDegree`
for the set of the `2N + 1` integers `|a| ≤ N`; Schinzel, §4.4, Lemma 1, p. 298); and the box has
`(2N + 1)^r` points. For large `N` some integer point is
outside both sets.

*(2) Descent to `K`.* Let `K = ℚ(θ)` of degree `n` and `H` as in the statement; `H` is irreducible
over `K(t)` by Gauss's lemma. For an integer `c` put `G(t, y) = ∏_σ H^σ(t, y − cσ(θ))`, the
product over the `n` embeddings `σ` of `K` in `ℂ`, a monic polynomial of degree `n · deg H` in
`ℚ[t][y]`. If `β` is a root of `H` over `K(t)`, then `β + cθ` is a root of `G`, the field
`K(t)(β) = ℚ(t)(θ, β)` has degree `n · deg H` over `ℚ(t)`, and for all but finitely many `c` the
element `β + cθ` generates it: the extension has a primitive element
(`Field.exists_primitive_element`), hence finitely many intermediate fields
(`Field.finite_intermediateField_of_exists_primitive_element`), and an intermediate field that
contains `β + cθ` for two integers `c` contains `θ` and `β`. For such `c`, `G` is the minimal
polynomial of `β + cθ` and is irreducible.
Take `t₀ ∈ ℤ^r` from (1) with `G(t₀, y)` irreducible over `ℚ`, and let `γ` be a root of
`H(t₀, y)`. Then `γ + cθ` is a root of `G(t₀, y)`, of degree `n · deg H` over `ℚ`, and it lies in
`K(γ)`, of degree `n · [K(γ) : K] ≤ n · deg H`. So `[K(γ) : K] = deg H`, and `H(t₀, y)` is
irreducible over `K`. The parameter `t₀` stays integral.

*(3) A prime.* `H(t₀, y)` is monic and irreducible of degree greater than `1`; after scaling the
roots by a nonzero integer `m` it has coefficients in `𝓞_K`, and by 6.4 it has no root modulo
infinitely many primes `𝔭` of `𝓞_K`. Choose `𝔭` above a prime `p` that divides neither `N`, nor
`m`, nor a denominator of a coefficient of `H`.

*(4) The class.* For `t* ≡ t₀ (mod p)` the coefficients of `H(t*, y)` and `H(t₀, y)` are
`𝔭`-integral and congruent modulo `𝔭`. A root of `H(t*, y)` in `K` is `𝔭`-integral, because
`H(t*, y)` is monic, and its residue would be a root of `H(t₀, y)` modulo `𝔭`.

**Checks.**
- `x² − t`, `p = 3`, `b = 2`: the squares modulo `3` are `0, 1`, so `x² − t*` has no rational
  root for `t* ≡ 2 (mod 3)`.
- `x³ − t`, `p = 7`, `b = 3`: the cubes modulo `7` are `0, 1, 6`.
- Step (2) for `H = y² − t` over `ℚ(√2)` with `c = 1`:
  `G = y⁴ − (2t + 4)y² + (t − 2)²`, irreducible over `ℚ(t)`, of degree `2 · 2`.
- `r = 0`: the specialization is `H` itself.
- Negative control: the class `t ≡ 1 (mod 3)` contains the squares `1, 4, 16, 25, 49`.
- Negative control for the count in (1): the squares are a thin subset of `ℚ`, and `y² − t` is
  reducible at each of the `⌊√N⌋ + 1` squares of the box, a number below `2N + 1`.

### 7.3 The resolvent reduction

*Needs:* Mathlib `FractionRing`, `MvPolynomial.esymmAlgEquiv`.

- **Resolvent** (`Polynomial.exists_monic_resolvent`): for a domain `A` of characteristic zero
  and a monic `F ∈ A[x]` irreducible over the fraction field, there is a monic `R ∈ A[y]` without
  a root in the fraction field such that, for every ring homomorphism `φ` from `A` to a field
  `L`, `F^φ` is irreducible whenever `R^φ` has no root in `L` (Schinzel, §1.8, Theorem 15, p. 71,
  with its parameter `u` specialized, as used in §1.9, Lemma 2, p. 77).

*Proof route.* Follows Schinzel's Theorem 15. Let `n = deg F` and let `c` be an integer. `R` is
the product over `0 < d < n` and over the `d`-element sub-multisets `S` of the roots of `F` of
the factors `y − ∏_{a∈S}(c − a)`. Its coefficients are symmetric in the roots, hence integer
polynomials in the coefficients of the monic `F` by the fundamental theorem of symmetric
polynomials (`MvPolynomial.esymmAlgEquiv`, over `ℤ`); so `R ∈ A[y]`, `R` is monic, and `R^φ` is
the same construction for `F^φ`. A monic
factor of `F^φ` of degree `d` is `∏_{a∈S}(x − a)` for such an `S`, and its value at `φ(c)` is a
root of `R^φ`; a reducible monic `F^φ` has such a factor. For the fraction field `k` of `A`: `F`
is irreducible, so for each `S` the polynomial `∏_{a∈S}(u − a)`, a proper monic divisor of `F`,
is not in `k[u]`, and it takes a value in `k` at no more than `d` integers `u`, by
interpolation; an integer `c` outside these finitely many values gives `R` without a root in
`k`. Characteristic zero provides infinitely many integers. No integral closure of `A` is used.

**Checks.**
- `F = x² − t` over `A = ℚ[t]`: the route gives `R = (y − c)² − t`, without a root in `ℚ(t)`, and
  `R^φ` has a root exactly when `φ(t)` is a square, exactly when `F^φ` is reducible.
- Degree one: `F = x − t` needs no condition, and `R = 1` serves.
- Negative control: `F = x⁴ − 2(t + 2)x² + (t − 2)²`, with roots `±√t ± √2`, is irreducible at
  each of the `100` integers `t ≡ 3 (mod 8)` with `|t| ≤ 400`, yet `F(3, x) = x⁴ − 10x² + 1` is
  reducible modulo every prime below `200`: no single prime certifies irreducibility.

### 7.4 Theorem 46

*Needs:* 7.1–7.3; Mathlib `MvPolynomial.schwartz_zippel_totalDegree`; Tau Ceti
`Finsupp.exists_injOn_weight`, `MvPolynomial.coeff_aeval_X_pow_weight`.

- **Hilbert's irreducibility theorem on a progression**
  (`MvPolynomial.exists_forall_irreducible_specialize`): over a number field `K`, let
  `F₁, …, F_h ∈ K[t₁, …, t_r, x₁, …, x_s]` be irreducible, each involving some `xₖ`, and
  `0 ≠ F₀ ∈ K[t₁, …, t_r]`. There are `a ≥ 1` and `b ∈ ℤ^r` such that for every `t ∈ ℤ^r` with
  `t ≡ b (mod a)`, `F₀(t) ≠ 0` and every `Fⱼ(t, x)` is irreducible in `K[x₁, …, x_s]` (Schinzel,
  §4.4, Theorem 46, p. 298; the print omits the condition that `Fⱼ` involves some `xₖ`, which
  his Definition 21 on the same page has).
- **One parameter** (`infinite_setOf_irreducible_map_eval`): an irreducible `F ∈ K[t][x]` of
  positive degree in `x` has irreducible specializations `F(t₀, x)` at infinitely many integers
  `t₀` (Prasolov, Theorem 2.4.1, p. 65, there over `ℚ` with rational `t₀`).

The route uses two steps that are stated here with their inputs and carry no Lean name.

- *Nonvanishing on a class.* For `0 ≠ P ∈ K[t₁, …, t_r]` and `N ≠ 0` there are a prime `p ∤ N`
  and `b ∈ ℤ^r` with `P(t) ≠ 0` for all `t ∈ ℤ^r`, `t ≡ b (mod p)`. Take `𝔭` of `𝓞_K` above a
  prime `p ∤ N`, `p > deg P`, at which the coefficients of `P` are integral and not all zero
  modulo `𝔭`. By the Schwartz–Zippel lemma (`MvPolynomial.schwartz_zippel_totalDegree`;
  Schinzel, §4.4, Lemma 1, p. 298) over the residue field, with `U` the image of `ℤ`, of `p`
  elements, the reduction of `P` has at most `deg P · p^(r−1) < p^r` zeros in `U^r`;
  a point `b` that is not a zero serves.
- *Several variables to one.* For an irreducible `F ∈ K[t][x₁, …, x_s]` involving some `xₖ` and
  `d` greater than its degree in each `xₖ`, let `S_d F ∈ K[t][x]` be its image under
  `xᵢ ↦ x^(d^(i−1))`, and `S_d F = ∏ G_ν` with `G_ν` irreducible in `K[t][x]`. There is
  `0 ≠ G₀ ∈ K[t]` such that `F(t*, x)` is irreducible whenever `G₀(t*) ≠ 0` and every
  `G_ν(t*, x)` is irreducible (Schinzel, §1.9, Lemma 1, p. 75, with proof on pp. 76–77). The
  substitution is injective on polynomials of degree less than `d` in each variable
  (`Finsupp.exists_injOn_weight`, `MvPolynomial.coeff_aeval_X_pow_weight`), so each product of a
  subset of the `G_ν` is the image of at most one such polynomial; `G₀` collects the coefficients
  that certify, for each proper subset, that the two candidates do not multiply to `F`. The
  substitution alone does not preserve irreducibility: `x₂ − x₁²` goes to `x^d − x²`.

*Proof route.* Follows Schinzel, pp. 300–301. The second step replaces each `Fⱼ` by finitely many
irreducible `G ∈ K[t][x]` of positive degree in `x` and a nonzero `G₀`. For each `G` with leading
coefficient `g₀ ∈ K[t]` and degree `e`, the polynomial `g₀^(e−1) G(t, x/g₀)` is monic and
irreducible over `K(t)`; the resolvent (7.3) with `A = K[t]` gives a monic `R ∈ K[t][y]` without
a root in `K(t)`, whose irreducible monic factors `H⁽ᵛ⁾` therefore have degree greater than `1`.
The first step, applied to the product of `F₀`, the `G₀` and the `g₀`, gives a class modulo a
prime `p₀`; each `H⁽ᵛ⁾` in turn gets by 7.2 a prime not dividing the product of the earlier
ones and a class; the Chinese remainder theorem combines the classes. On the combined class no
`H⁽ᵛ⁾(t, y)` has a root in `K`, so no `R(t, y)` has one, every `G(t, x)` is irreducible, and so
is every `Fⱼ(t, x)`. The one-parameter statement takes `r = s = 1`; a progression is infinite.

**Checks.**
- `x² − t`, `x³ − t` and `F₀ = t − 1` on `t ≡ 2 (mod 3)`, `t ≡ 3 (mod 7)`: at each of the `48`
  such `t` with `|t| ≤ 500` both specializations are irreducible and `F₀(t) ≠ 0`.
- `r = 0`: `ℤ⁰` is a point, and the statement is the irreducibility of the `Fⱼ`.
- `h = 0`: the statement is the first step, nonvanishing of `F₀` on a class.
- Negative control: `x² − t²` is reducible over `ℚ(t)`, and every specialization is reducible.

### Dependencies

Layer 6; [InverseGaloisAndArithmeticFundamentalGroups] IG.2.5; the Tau Ceti Kronecker
substitution.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every owned definition has the API its Checks name. The statements
marked *proved* are not targets: they are proved in `Suggested.lean` and check the definitions
of 1.1, 3.2 and 7.1 and the supplier lemmas of 3.3.

Owned here: Ostrowski's theorem with its corollaries on a Newton polytope over a commutative
semiring, the segment criterion, and the Newton polytope of a Laurent polynomial in
`AddMonoidAlgebra` form with its Ostrowski theorem (Layer 1); Osada's and Brauer's criteria
(Layer 2); Pólya's theorem, Schur's products, `IsSchurExceptional`, the Newton slopes and the
irreducibility of the truncated exponential (Layer 3); `IsLjunggrenExceptional` and
Ljunggren's theorem (Layer 4); the fixed divisor of a primitive polynomial and the rational
functions with infinitely many integer values (Layer 5); `primeDivisors`, common prime divisors,
rational roots, Jordan's lemma and primes without roots (Layer 6); `MvPolynomial.specialize`,
irreducible specializations at integer points over a number field, Schinzel's Lemma 2 by the
route above, the resolvent reduction and Theorem 46 (Layer 7).

**Not owned here.**
- The truncated exponential polynomial is Mathlib's truncation of its exponential power series
  over `ℚ`; 3.3 defines no polynomial of its own and states its theorems for that expression.
- The Newton polytope of a polynomial and its exponent vectors are
  [NonnegativePolynomialsAndSumsOfSquares] 1.2, with the sums-of-squares half-polytope theorem.
  Its emptiness for `0`, its value on a monomial, its convexity and its compactness are not
  targets here; the routes of Layer 1 use them as properties of the convex hull of a finite set.
- The Newton polytope of a Laurent polynomial in [MixedHodgeModulesAndIrregularHodgeTheory] 10.4
  is the convex hull of the origin and the exponents, on that roadmap's ring of Laurent
  polynomials. The polytope of 1.4 does not adjoin the origin, which Ostrowski's theorem
  requires (fourth Check of 1.4); the two differ and neither replaces the other.
- Perron's criterion and its root location are [ClassicalArithmeticCompletion] 3.1, 3.2, 3.21,
  3.30, 3.39 and 3.45; Cohn's criterion and the roots of digit polynomials are its 3.31 and 3.10.
  Its 3.9 (a prime value far from the roots) and 3.35 (the size of an irreducible factor at an
  integer point) neighbour Layer 3.
- The ring of integer-valued polynomials, its binomial basis, the Gregory–Newton expansion,
  detection on `n + 1` consecutive integers and the leading-coefficient ideals are
  [ClassicalArithmeticCompletion] 3.6, 3.43, 3.38, 3.57 and 3.28; the denominators and the fixed
  divisor in binomial coordinates are corollaries of 3.43 (5.1). Prasolov's Theorem 3.2.1, p. 85,
  is 3.57 there.
- Schur's theorem for one integer polynomial, with prescribed primes avoided, is
  [ArithmeticDynamics] 6.17; 6.2 consumes it.
- Hilbertian fields, Hilbert irreducibility over number fields with Zariski-dense rational
  parameters and its permanence under finite extensions are
  [InverseGaloisAndArithmeticFundamentalGroups] IG.2.4; thin sets and their integral count are
  IG.2.5. Layer 7 consumes IG.2.5 and owns the specializations at integer points and on
  progressions; it owns no form of Hilbert's theorem with arbitrary rational parameters.
- Hilbert specialization with local conditions, IG.2.7 of the same roadmap, is the nearest
  statement to Theorem 46: a residue class modulo `a` is an open condition at the primes dividing
  `a`. IG.2.7 gives, in every such open set, some `K`-rational point of the Hilbert set;
  Theorem 46 gives one class all of whose integer points lie in it. Neither implies the other,
  and Layer 7 does not use IG.2.7.
- Newton polygons in one variable, Dumas's theorem and the slope factorization over a complete
  field are [NewtonPolygons]; 3.3 uses the Newton slopes of a polynomial over `ℚ` from Tau Ceti
  and none of that roadmap's targets.
- Primitive prime divisors of `aⁿ − bⁿ` and the prime divisors of cyclotomic values are
  [PrimitivePrimeDivisors]; Layer 6 treats arbitrary polynomials.

## Exact supplier contracts

### From Mathlib

- `convexHull`, `convexHull_add`, `extremePoints_convexHull_subset`, `segment`, `vectorSpan`:
  convex geometry (Layer 1).
- `MvPolynomial`, `AddMonoidAlgebra`: polynomials and Laurent polynomials in several variables
  (Layers 1, 7).
- `Polynomial.Splits.coeff_zero_eq_prod_roots_of_monic`: the constant term of a monic split
  polynomial is, up to sign, the product of its roots (2.1).
- `NumberField.Embeddings.pow_eq_one_of_norm_le_one`: Kronecker's theorem (2.1).
- `Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast`: Gauss's lemma (Layers 2–4).
- `Lagrange.leadingCoeff_eq_sum`: the leading coefficient by interpolation (3.1).
- `PowerSeries.trunc`, `PowerSeries.exp`, `PowerSeries.coeff_trunc`, `PowerSeries.coeff_exp`:
  the truncation below a degree of a power series, the exponential series over a `ℚ`-algebra,
  and their coefficients; `PowerSeries.trunc (n + 1) (PowerSeries.exp ℚ)` is the truncated
  exponential of 3.3.
- `padicValRat`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `Padic.valuation_ratCast`:
  `p`-adic valuations and Legendre's formula (3.3).
- `Polynomial.IsUnitTrinomial.irreducible_of_coprime'`,
  `Polynomial.X_pow_sub_X_sub_one_irreducible_rat`: unit trinomials (Layer 4).
- `fwdDiff_iter_eq_sum_shift`, `RatFunc.eval`: differences and rational functions (Layer 5).
- `ZMod`, `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`,
  `IsDedekindDomain.HeightOneSpectrum`: residues, Burnside's lemma and primes of `𝓞_K` (Layer 6).
- `Field.exists_primitive_element`, `Field.finite_intermediateField_of_exists_primitive_element`:
  a finite separable extension of fields is generated by one element, and an algebraic extension
  generated by one element has finitely many intermediate fields (6.2, 7.2).
- `MvPolynomial.schwartz_zippel_totalDegree`: the Schwartz–Zippel lemma, a nonzero polynomial `P`
  in `n` variables over a domain has at most `deg P · |S|^(n−1)` zeros in `Sⁿ` for a finite set
  `S`, with `deg P` the total degree; there as the inequality between the number of zeros divided
  by `|S|ⁿ` and `deg P / |S|` (7.2, 7.4).
- `MvPolynomial.esymmAlgEquiv`: the fundamental theorem of symmetric polynomials, the algebra of
  symmetric polynomials in `n` variables is the polynomial algebra on the elementary symmetric
  polynomials `e₁, …, eₙ` (7.3).
- `FractionRing`: Layer 7.

### From Tau Ceti

- `Polynomial.Monic.irreducible_of_card_outer_roots_eq_one`
  (`TauCeti/Analysis/Polynomial/Irreducible.lean`): a monic integer polynomial with nonzero
  constant term and exactly one root in `|z| ≥ 1` is irreducible (2.2).
- `TauCeti.rouche_add` (`TauCeti/Analysis/Complex/Conformal/Rouche.lean`): Rouché's theorem with
  analytic orders on a disc (2.2).
- `Polynomial.analyticOrderAt_eval` (`TauCeti/Analysis/Polynomial/Order.lean`): the analytic order
  of a nonzero polynomial at a point is the root multiplicity (2.2).
- `Polynomial.newtonSlopes`, `Polynomial.card_newtonSlopes`,
  `Polynomial.count_newtonSlopes_of_isFiniteFace`, `Polynomial.den_dvd_card_newtonSlopes`
  (`TauCeti/NumberTheory/NewtonPolygon/Slopes.lean`) and `Polynomial.newtonSlopes_le_of_dvd`
  (`TauCeti/NumberTheory/NewtonPolygon/Mul.lean`): the multiset of Newton slopes of a polynomial
  for an additive valuation with real values; their number is the degree minus the order at
  zero; the multiplicity of a slope is the width of its face; the slopes of a divisor of a
  nonzero polynomial are among its slopes (3.3). The fourth is the case of one slope of
  `Polynomial.den_dvd_count_newtonSlopes`: when every slope is `q`, the denominator of `q`
  divides their number; it is named in 3.3 and not used by a route.
- `TauCeti.IsLowerConvexEnvelope.exists_rat_eq_and_den_dvd_of_isFiniteFace`
  (`TauCeti/Analysis/Convex/Sequence/Rationality.lean`): a face of positive width of the lower
  convex envelope of a sequence with integer finite values has a rational slope whose
  denominator divides the width (3.3).
- `TauCeti.NormedRing.PseudoUniformizer.addValuation`
  (`TauCeti/Analysis/Normed/Ring/LogGauge.lean`) and
  `TauCeti.NormedRing.PseudoUniformizer.addValuation_eq_map_padicAddValuation`
  (`TauCeti/NumberTheory/Padics/LogGauge.lean`): the additive valuation with real values of a
  uniformizer of a normed ring, and its identification on `ℚ_p`, for a uniformizer of norm
  `p⁻¹`, with the `p`-adic valuation (3.3).
- `TauCeti.factorial_smul_ringChoose_X_eq_descPochhammer`
  (`TauCeti/RingTheory/Polynomial/BinomialBasis.lean`): `k! C(X, k) = X(X − 1)⋯(X − k + 1)` (5.1).
- `NumberField.Chebotarev.infinite_frobeniusPrimeSet`
  (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`): every conjugacy class of a Galois
  group of number fields is a Frobenius class at infinitely many primes (6.4).
- `Finsupp.exists_injOn_weight`, `MvPolynomial.coeff_aeval_X_pow_weight`
  (`TauCeti/RingTheory/MvPolynomial/Kronecker.lean`): a weight that is injective on a finite set
  of exponents, and the coefficients of the image of a polynomial under the substitution
  `xᵢ ↦ x^(wᵢ)` (7.4).

### From [ClassicalArithmeticCompletion]

- 3.1, 3.2, 3.21, 3.30, 3.39, 3.45: Perron's criterion with its root location (2.3, not
  restated).
- 3.43: the binomial polynomials are a `ℤ`-basis of the integer-valued polynomials, with
  coordinates `Δᵏf(0)`; 3.38: the Gregory–Newton expansion (5.1).
- 3.6, 3.28, 3.57: the ring of integer-valued polynomials, named in *Scope and ownership*; not
  used by a route.
- 3.10, 3.31: Cohn's criterion, named in *Beyond this roadmap*; not used by a route.
- 3.9, 3.35: small-value criteria, named in Layer 3; not used by a route.

### From [ArithmeticDynamics]

- 6.17: for a nonconstant `f ∈ ℤ[X]`, a nonzero integer `m` and a bound `N` there are a prime
  `p > N` with `p ∤ m` and an integer `a` with `p ∣ f(a)` (6.2).

### From [InverseGaloisAndArithmeticFundamentalGroups]

- IG.2.5, *Thin sets for specialization*: over a field of characteristic zero, for a Galois cover
  of an open subset of affine space with group `G`, the parameters at which the specialization
  does not have the full group `G` lie in the union of a thin set and the zero locus of the
  branch and coefficient guards (7.2).
- IG.2.5, *The integral thin-set count*: for `r ≥ 1`, a thin `E ⊂ ℚ^r` and `N ≥ 2`, at most
  `C_E N^(r−1/2) log N` points `a ∈ E ∩ ℤ^r` have `|aᵢ| ≤ N` (7.2).
- IG.2.4: Hilbert irreducibility over number fields with rational parameters, named in *Scope
  and ownership*; not used by a route.
- IG.2.7, *Hilbert specialization with local conditions*: the `K`-rational points of a Hilbert
  subset of affine space are dense in the product of the completions at finitely many places;
  named in *Scope and ownership*; not used by a route.

### From [NonnegativePolynomialsAndSumsOfSquares]

- 1.2: the exponent vector of a monomial and the Newton polytope of a polynomial, the definitions
  that the statements of Layer 1 use.

### From [MixedHodgeModulesAndIrregularHodgeTheory], [NewtonPolygons], [PrimitivePrimeDivisors]

- Named in *Scope and ownership*; not used by a route.

## Beyond this roadmap

- **Cohn's criterion** for prime digit expansions in every base, owned by
  [ClassicalArithmeticCompletion] 3.31.
- **Four-term polynomials** `xⁿ + ε₁xᵐ + ε₂xᵖ + ε₃` (Prasolov, Theorems 2.3.3–2.3.4, pp. 62–63)
  and the trinomials `xⁿ ± 2xᵐ ± 1`.
- **Higher powers in Schur's products**, `(x − a₁)⁴⋯(x − aₙ)⁴ + 1` and the positive definite
  quartics of Pólya–Szegő, Problems 124–126, p. 133.
- **Hilbertian fields beyond number fields**, rational function fields and Schinzel's Theorem 47,
  and the effective forms of Hilbert's theorem.
- **Galois groups of the truncated exponential** (Schur: the full symmetric or alternating group),
  of which 3.3 has only the irreducibility.

## Prior formalization

- [lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this roadmap,
  at commit `ee86ee8`, proves without `sorry` most of this roadmap in other forms, written to its
  own statements and cited here as a source, not as the specification:
  - POLY/Irreducibility/NewtonPolytope.lean: the Newton polytope, the inclusion for products,
    Ostrowski's theorem without zero divisors and its Laurent form (Layer 1, without the segment
    criterion).
  - POLY/Irreducibility/DominantCoefficient.lean: Osada's criterion (2.1, without the equality
    case) and Brauer's criterion (2.2).
  - POLY/Irreducibility/SmallValues.lean and POLY/Irreducibility/Coleman.lean: Pólya's theorem,
    Schur's products and the truncated exponential (Layer 3), the latter with a `p`-adic
    valuation on `ℚ` defined there.
  - POLY/Irreducibility/Trinomial.lean: Ljunggren's classification and `xⁿ + x + 1` (Layer 4).
  - POLY/IntegerPolynomial/IntegerValued.lean and POLY/IntegerPolynomial/PrimeDivisors.lean:
    Layers 5 and 6 over `ℤ`, without the number-field form of 6.4.
  - POLY/Irreducibility/Hilbert.lean with HilbertFrobenius, HilbertHensel, HilbertIntegral,
    HilbertKronecker, HilbertProgression and HilbertResolvent: Layer 7, with a `𝔭`-adic proof of
    the irreducible specialization at an integer point in place of the route of 7.2.

## References

- S. Lang, *Algebra*, revised third edition, Graduate Texts in Mathematics 211, Springer, 2002.
  Used: Chapter I, Exercise 15, p. 76.
- M. Mignotte and D. Ştefănescu, *Polynomials: An Algorithmic Approach*, Springer, 1999. Used:
  Proposition 1.8.6, p. 62; Proposition 1.8.7, p. 63.
- G. Pólya and G. Szegő, *Problems and Theorems in Analysis II*, Grundlehren 216, Springer, 1976
  (English edition), Part VIII, Chapter 2. Used: Problems 85, 86, p. 129; 93, 98, p. 130;
  100–102, 108, p. 131; 118, p. 132; 121–126, p. 133; solutions: 98, 99, p. 322; 100, p. 323;
  121–123, pp. 326–327.
- V. V. Prasolov, *Polynomials*, Algorithms and Computation in Mathematics 11, Springer, 2004
  (English edition, whose numbering and pages are used). Used: Example 2.1.6, p. 51;
  Theorem 2.2.6, p. 57; Theorem 2.2.7 and Theorem 2.2.8 with its Lemma, p. 58; Lemma 2.3.2,
  p. 62; Theorems 2.3.3–2.3.5, pp. 62–64; Theorem 2.4.1, p. 65; Problem 2.6, p. 74;
  Theorems 3.2.1, p. 85, and 3.2.2, p. 86; Theorem 5.1.6, pp. 190–191.
- A. Schinzel, *Polynomials with Special Regard to Reducibility*, Encyclopedia of Mathematics
  and its Applications 77, Cambridge University Press, 2000. Used: §1.8, Theorem 15, p. 71;
  §1.9, Lemma 1, p. 75, and Lemma 2, p. 77; §1.10, Definition 9, p. 88, Theorem 18 and
  Corollary 3, p. 89, Corollary 5, p. 90; §4.4, Definition 21, Theorem 46 and Lemma 1, p. 298,
  Lemma 2, p. 299, proof of Theorem 46, pp. 300–301.

[ArithmeticDynamics]: ../ArithmeticDynamics/README.md
[ClassicalArithmeticCompletion]: ../ClassicalArithmeticCompletion/README.md
[InverseGaloisAndArithmeticFundamentalGroups]:
  ../InverseGaloisAndArithmeticFundamentalGroups/README.md
[MixedHodgeModulesAndIrregularHodgeTheory]:
  ../MixedHodgeModulesAndIrregularHodgeTheory/README.md
[NewtonPolygons]: ../NewtonPolygons/README.md
[NonnegativePolynomialsAndSumsOfSquares]: ../NonnegativePolynomialsAndSumsOfSquares/README.md
[PrimitivePrimeDivisors]: ../PrimitivePrimeDivisors/README.md
