# Roadmap: factorization statistics of random polynomials

**Summary.** This roadmap studies a uniformly random monic polynomial `f` of degree `n` over a
finite field with `q` elements, through its factorization into monic irreducible polynomials. It
asks for exact counts first and limit statements second; its bounds have explicit constants
that do not depend on `q`.

The headline theorems are these.

- *Factorization types.* The number of monic polynomials of degree `n` whose irreducible factors
  have the degrees `μ`, with multiplicity, is the product over `d` of the number of multisets of
  size `m_d(μ)` drawn from the `N_q(d)` monic irreducible polynomials of degree `d`.
- *Exact independence.* For distinct monic irreducible polynomials `P` of total degree at most
  `n`, the events `P ∣ f` are independent, of probabilities `q^(−deg P)`; when the total degree
  allows it, the multiplicities of the `P` in `f` are independent geometric variables. In
  particular, for `n ≥ q` the number of distinct roots of `f` in the field is binomial with
  parameters `q` and `1/q`.
- *The number of irreducible factors.* The mean `E ω` of the number of distinct irreducible
  factors satisfies `H_n − 1 ≤ E ω ≤ H_n`, with `H_n` the harmonic number, the mean of the number
  counted with multiplicity exceeds it by at most `2/(q − 1)`, and the variance of `ω` lies in
  `[H_n − 4, H_n]`, with exact formulas for all three.
- *The largest factor.* For `n ≥ 1` and `1 ≤ u ≤ 2`, the probability that every irreducible
  factor has degree at most `n/u` is within `10/n` of the Dickman function `ρ(u) = 1 − log u`.
- *Large fields.* For fixed `n`, as `q → ∞` the multiset of factor degrees converges in law, in
  total variation, to the cycle type of a uniform permutation of `n` points; the probability that
  every factor degree lies in a prescribed set converges to the corresponding coefficient of
  `exp (∑_{m ∈ A} xᵐ/m)`.

The roadmap builds on Tau Ceti's monic polynomials of a given degree, its counts of monic
irreducible polynomials (Gauss's formula and its two-sided bounds) and its Dickman function. It
takes the uniform asymptotics of the number of irreducible polynomials from
PolynomialsOverFiniteFields and the generating function of permutations with restricted cycle
lengths from ExponentialFormulaAndLabelledStructures. The law of the factorization type is the
one that RiffleShufflesAndFiniteFieldPolynomials identifies with the cycle type of a riffle
shuffle.

Layer 1 proves the exact counts: factorization types, divisibility by distinct irreducibles,
factorial moments, divisibility patterns with the sieve, and multiplicities. Layer 2 derives the
mean and variance of the number of factors and the law of the largest factor in the range
`n/2 ≤ n/u ≤ n`. Layer 3 lets `q` tend to infinity.

## Conventions

- **Fields and polynomials.** `F` is a finite field (`[Field F] [Finite F] [DecidableEq F]`)
  and `q = Nat.card F`, so `q ≥ 2`. The monic polynomials of degree `n` form Tau Ceti's finite
  set `TauCeti.Polynomial.monicsOfDegree F n`, which has `qⁿ` elements and is the image of the
  coefficient tuples `c : Fin n → F` under `TauCeti.Polynomial.monicOfCoeff`; for `n = 0` it is
  `{1}`. A random monic polynomial of degree `n` is a uniform element of this set: the
  probability of a property is the number of its elements with the property divided by `qⁿ`,
  and the mean of a real statistic is Mathlib's `Finset.expect` over the set.
- **Factors.** The monic irreducible factors of `f`, with multiplicity, are the multiset
  `normalizedFactors f`; the factorization type of `f` is the multiset of their degrees,
  `(normalizedFactors f).map natDegree`. `ω(f)` is the number of distinct monic irreducible
  factors (`numDistinctFactors`), `Ω(f)` the number counted with multiplicity (`numFactors`), and
  `ω_d(f)` the number of distinct ones of degree `d` (`numFactorsOfDegree d`). For `f = 1` all
  three are `0`.
- **Counts of irreducibles.** `N_q(d)` is the `ncard` of Tau Ceti's
  `Polynomial.monicIrreduciblesOfDegree F d`; `N_q(0) = 0`. The density `a_d = N_q(d)/q^d` is
  `irreducibleDensity F d`, with `a_0 = 0` and `a_1 = 1`.
- **Multisets of degrees.** For a multiset `μ` of natural numbers, `m_d(μ)` is the number of its
  elements equal to `d`, and `multichoose(N, m) = C(N + m − 1, m)` (Mathlib's `Nat.multichoose`)
  is the number of multisets of size `m` drawn from `N` objects; `(N)_k` is the falling factorial
  `N (N − 1) ⋯ (N − k + 1)` (Mathlib's `Nat.descFactorial`), `1` for `k = 0`.
- **Degrees of sets.** For a finite set `S` of monic polynomials, `deg S = ∑_{P ∈ S} deg P`. The
  subtractions `n − deg S`, `n − ∑ d k_d` and `q^(deg P) − 1` are in `ℕ`; every statement uses
  them only where the hypotheses or the surrounding condition make the subtrahend at most the
  minuend (`q^(deg P) ≥ 2` for irreducible `P`).
- **Harmonic numbers and the Dickman function.** `H_n = ∑_{d=1}^{n} 1/d` is Mathlib's
  `harmonic n` (in `ℚ`, cast to `ℝ`), with `H_0 = 0`; `ρ` is Tau Ceti's `TauCeti.dickman`, which
  is `1` on `[0, 1]` and satisfies `ρ(u) = 1 − ∫_1^u ρ(t − 1)/t dt` for `u ≥ 0`.
- **Permutations.** The cycle type of `σ : Equiv.Perm (Fin n)`, fixed points included, is
  `σ.partition.parts`; a uniform permutation gives it the law `#{σ | σ.partition.parts = μ}/n!`.
  Sequences of finite fields `Gᵢ` with `Nat.card (Gᵢ) → ∞` are indexed by `ℕ`, as in
  PolynomialsOverFiniteFields 1.2.

## Layer 1: exact counts

### 1.1 Factorization types

Prove `card_filter_map_natDegree_normalizedFactors_eq`: for every `n` and every multiset `μ` of
natural numbers with sum `n`, the number of monic polynomials `f` of degree `n` with
`(normalizedFactors f).map natDegree = μ` is `∏_{d ∈ μ} multichoose(N_q(d), m_d(μ))`, the product
taken over the distinct elements `d` of `μ`. (Flajolet–Sedgewick, Example I.20, pp. 90–91, for the
decomposition of the monic polynomials as multisets of irreducibles.)

*Needs:* Tau Ceti `TauCeti.Polynomial.monicsOfDegree`, `Polynomial.monicIrreduciblesOfDegree`,
`Polynomial.finite_monicIrreduciblesOfDegree`, `Polynomial.Monic.monic_of_mem_normalizedFactors`;
Mathlib `UniqueFactorizationMonoid.normalizedFactors_prod_eq`,
`UniqueFactorizationMonoid.prod_normalizedFactors`, `Sym.card_sym_eq_multichoose`.

Route. A monic polynomial `f ≠ 0` is the product of `normalizedFactors f` (Mathlib's
`prod_normalizedFactors` gives associated; both are monic, the product by Tau Ceti's
`Polynomial.Monic.monic_of_mem_normalizedFactors`, so equal), and for a multiset `s` of
monic irreducible polynomials `normalizedFactors s.prod = s` (`normalizedFactors_prod_eq`, monic
polynomials being normalized). So `f ↦ normalizedFactors f` is a bijection from the monic
polynomials of degree `n` onto the multisets of monic irreducible polynomials whose degrees add up
to `n`, and it carries the factorization type to the multiset of degrees. A multiset of monic
irreducibles with degree multiset `μ` is, for each `d`, a multiset of size `m_d(μ)` drawn from the
finite set of the `N_q(d)` monic irreducibles of degree `d`, and these choices are independent;
there are `multichoose(N_q(d), m_d(μ))` of them for each `d`. If `0 ∈ μ`, the factor at `d = 0` is
`multichoose(0, m_0) = 0`, matching the fact that no irreducible polynomial has degree `0`.
(Proved here.)

**Checks.**
- `F = 𝔽₂`, `n = 3` (`N_2(1), N_2(2), N_2(3) = 2, 1, 2`): types `{1, 1, 1}`, `{1, 2}`, `{3}`
  have `multichoose(2, 3) = 4`, `2 · 1 = 2` and `2` polynomials, eight in all.
- `F = 𝔽₃`, `n = 4` (`N_3(1), …, N_3(4) = 3, 3, 8, 18`): type `{2, 2}` has
  `multichoose(3, 2) = 6` polynomials and type `{4}` has `18`; together these are the `24` monic
  quartics without a root, as in 1.4.
- `n = 0`, `μ = 0`: the only monic polynomial is `1`, and the empty product is `1`.
- The hypothesis on the sum is needed: for `n = 3` and `μ = {1, 1}` no cubic has type `μ`, while
  the product is `multichoose(2, 2) = 3`.

### 1.2 Divisibility by distinct irreducibles

Prove `card_filter_forall_dvd`: for a finite set `T` of monic irreducible polynomials, the number
of monic polynomials of degree `n` divisible by every member of `T` is `q^(n − deg T)` if
`deg T ≤ n`, and `0` otherwise.

*Needs:* Tau Ceti `TauCeti.Polynomial.card_monicsOfDegree`; Mathlib
`Irreducible.coprime_iff_not_dvd`, `Finset.prod_dvd_of_coprime`, `Polynomial.modByMonic_add_div`,
`Polynomial.natDegree_divByMonic`.

Route. Two distinct monic irreducible polynomials are not associated, so they are coprime; hence
`f` is divisible by every member of `T` exactly when it is divisible by `g = ∏_{P ∈ T} P`
(`Finset.prod_dvd_of_coprime`), a monic polynomial of degree `deg T`. If `deg T > n`, no nonzero
polynomial of degree `n` is a multiple of `g`. If `deg T ≤ n`, `h ↦ g h` is a bijection from the
monic polynomials of degree `n − deg T` onto the monic multiples of `g` of degree `n`, with inverse
`f ↦ f /ₘ g`; there are `q^(n − deg T)` of them (Tau Ceti `card_monicsOfDegree`). (Proved here.)

**Checks.**
- `F = 𝔽₂`, `T = {X, X + 1}`, `n = 3`: the multiples are `X²(X + 1)` and `X(X + 1)²`, and
  `2^(3 − 2) = 2`.
- `T = ∅`: all `qⁿ` polynomials. A single `P` of degree `d ≤ n`: probability `q^(−d)`; for
  `P = X − a`, the probability `1/q` that `a` is a root.
- `n = 1`, `T = {X, X + 1}` over `𝔽₂`: `deg T = 2 > 1`, and no linear polynomial is divisible by
  both.

### 1.3 Factorial moments of the factor counts

Prove `sum_prod_descFactorial_numFactorsOfDegree`: for a finite set `D` of degrees and exponents
`k_d` with `∑_{d ∈ D} d k_d ≤ n`,

`∑_f ∏_{d ∈ D} (ω_d(f))_{k_d} = q^(n − ∑ d k_d) ∏_{d ∈ D} (N_q(d))_{k_d}`,

the sum over the monic polynomials of degree `n`, and `(∏_{d ∈ D} d^{k_d})` times this sum is at
most `qⁿ`. Divided by `qⁿ`: the joint factorial moments of the counts `ω_d` are
`∏_{d ∈ D} (N_q(d))_{k_d} q^(−d k_d)`, at most the value `∏_{d ∈ D} d^{−k_d}` that the cycle counts
of a uniform permutation of `n` points have in the same range.

*Needs:* §1.2; Tau Ceti `Polynomial.mul_ncard_monicIrreduciblesOfDegree_le`.

Route. `(ω_d(f))_{k}` is the number of injective sequences of length `k` of distinct monic
irreducible factors of degree `d` of `f`. So the product over `d ∈ D` counts the families
`(P_{d,j})_{d ∈ D, j < k_d}` of pairwise distinct monic irreducible polynomials, `P_{d,j}` of degree
`d`, all dividing `f` (polynomials of different degrees are automatically distinct). Exchanging the
sums, each family contributes the number of `f` divisible by all its members, which is
`q^(n − ∑ d k_d)` by 1.2 since the family has total degree `∑ d k_d ≤ n`; and there are
`∏_{d ∈ D} (N_q(d))_{k_d}` families. For the bound, `(N)_k ≤ N^k` and `d N_q(d) ≤ q^d` (Tau Ceti)
give `∏ d^{k_d} (N_q(d))_{k_d} ≤ q^(∑ d k_d)`. If `0 ∈ D` and `k_0 ≥ 1`, both sides of the
identity are `0`. (Proved here.)

**Checks.**
- `F = 𝔽₃`, `n = 2`, `D = {1}`, `k_1 = 2`: the three products `(X − a)(X − b)` with `a ≠ b`
  contribute `2` each, and `3^0 · (3)_2 = 6`.
- `D = {d}`, `k_d = 1`, `1 ≤ d ≤ n`: `E ω_d = N_q(d) q^(−d) ≤ 1/d`.
- The range hypothesis is needed: over `𝔽₂` with `n = 1`, `D = {1}`, `k_1 = 2`, every linear
  polynomial has one linear factor and the sum is `0`, while the right side, with `1 − 2 = 0` in
  `ℕ`, is `2^0 · (2)_2 = 2`.

### 1.4 Divisibility patterns and the sieve

Prove `card_filter_dvd_iff_mem`: let `S` be a finite set of monic irreducible polynomials.
- If `deg S ≤ n`, then for every `T ⊆ S` the number of monic polynomials of degree `n` divisible by
  the members of `T` and by no other member of `S` is `q^(n − deg S) ∏_{P ∈ S \ T} (q^(deg P) − 1)`.
  Equivalently, the events `P ∣ f`, `P ∈ S`, are independent with probabilities `q^(−deg P)`.
- For every `n`, the number divisible by no member of `S` is
  `∑_{T ⊆ S, deg T ≤ n} (−1)^{#T} q^(n − deg T)`.

(Flajolet, Gourdon and Panario, Theorem 5.1, p. 34, the case where `S` consists of all monic
irreducible polynomials of one degree `k`: the number of distinct irreducible factors of degree
`k` is binomial with parameters `N_q(k)` and `q^(−k)` as soon as `n ≥ k N_q(k)`.)

*Needs:* §1.2; Mathlib `Finset.inclusion_exclusion_card_inf_compl`.

Route. Fix `T ⊆ S`. By inclusion–exclusion over the members of `S \ T`, the number of `f`
divisible by all of `T` and by none of `S \ T` is `∑_{U ⊆ S \ T} (−1)^{#U} c(T ∪ U)`, where
`c(V)` is the number divisible by all of `V`. By 1.2, `c(V) = q^(n − deg V)` when `deg V ≤ n`
and `0` otherwise. For the second item take `T = ∅`. For the first, `deg (T ∪ U) ≤ deg S ≤ n`
for every `U`, so the sum is `q^(n − deg S) ∑_{U} (−1)^{#U} q^(deg S − deg T − deg U)`, which
factors as `q^(n − deg S) ∏_{P ∈ S \ T} (q^(deg P) − 1)`. (Proved here.)

**Checks.**
- Roots: `S` the `q` linear polynomials `X − a`, `deg S = q`. For `n ≥ q`, exactly
  `q^(n − q) (q − 1)^q` monic polynomials of degree `n` have no root, and the number of roots is
  binomial with parameters `q` and `1/q`. `𝔽₂`: `1` quadratic (`X² + X + 1`) and `2` cubics;
  `𝔽₃`, `n = 3`: `2³ = 8`, the irreducible cubics; `𝔽₃`, `n = 4`: `3 · 8 = 24`.
- Below the range: `𝔽₃`, `n = 2`, the sieve gives `9 − 3 · 3 + 3 · 1 = 3` quadratics without a
  root (the three irreducible ones), the set of all three linear polynomials having degree
  `3 > 2`. The product formula would give `3^(−1) · 2³`, not an integer: the hypothesis
  `deg S ≤ n` is needed for the first item.
- `S = ∅`: both items give `qⁿ`.

### 1.5 Multiplicities

Prove `card_filter_count_normalizedFactors_eq`: let `S` be a finite set of monic irreducible
polynomials and `k_P ≥ 0` for `P ∈ S`, with `∑_{P ∈ S} (k_P + 1) deg P ≤ n`. Then the number of
monic polynomials of degree `n` in which each `P ∈ S` occurs with multiplicity exactly `k_P` (as a
member of `normalizedFactors f`) is `q^(n − ∑ (k_P + 1) deg P) ∏_{P ∈ S} (q^(deg P) − 1)`. In this
range the multiplicities are independent, each geometric:
`P(v_P = k) = q^(−k deg P)(1 − q^(−deg P))`.
(Flajolet–Sedgewick, Proposition VII.1, pp. 451–452, gives the negative binomial limit law of the
number of factors of a given degree counted with multiplicity, as `n → ∞`.)

*Needs:* §1.4; Mathlib `UniqueFactorizationMonoid.count_normalizedFactors_eq`,
`UniqueFactorizationMonoid.normalizedFactors_prod_eq`.

Route. Put `K = ∑_{P ∈ S} k_P deg P` and `g = ∏_{P ∈ S} P^{k_P}`. A monic `f` of degree `n` has
each `P ∈ S` with multiplicity exactly `k_P` if and only if `f = g h` with `h` monic of degree
`n − K` and divisible by no member of `S`; `h ↦ g h` is a bijection between these sets (unique
factorization). Since `deg S ≤ n − K`, the first item of 1.4 at `T = ∅` and degree `n − K` gives
`q^(n − K − deg S) ∏_{P ∈ S} (q^(deg P) − 1)`, and `K + deg S = ∑ (k_P + 1) deg P`. (Proved here.)

**Checks.**
- `F = 𝔽₂`, `S = {X}`, `k_X = 1`, `n = 2`: only `X² + X` has `X` exactly once, and
  `2^0 · (2 − 1) = 1`. With `n = 3`: `X³ + X` and `X³ + X² + X`, and `2^1 · 1 = 2`
  (`X³ + X² = X²(X + 1)` contains `X` twice).
- `k = 0`: the first item of 1.4 at `T = ∅`.

### Examples

The type counts over `𝔽₂` and `𝔽₃`, the root counts, and the multiplicity of `X` over `𝔽₂` in the
Checks above.

### Dependencies

Layer 1 uses Tau Ceti's monic polynomials of a given degree and monic irreducible polynomials of a
given degree, and Mathlib's unique factorization, coprimality and inclusion–exclusion.

## Layer 2: the number of factors and the largest factor

### 2.1 Means

Prove `expect_numDistinctFactors`: for every `n`, over the monic polynomials of degree `n`,
- `E ω = ∑_{d=1}^{n} a_d` and `E Ω = ∑_{d=1}^{n} ∑_{j=1}^{⌊n/d⌋} N_q(d) q^(−jd)`;
- `H_n − 1 ≤ E ω ≤ H_n` and `E ω ≤ E Ω ≤ E ω + 2/(q − 1)`.

(Flajolet, Gourdon and Panario, Fact (13), p. 13, and Flajolet–Sedgewick, Example VII.4,
pp. 449–450, state `E Ω = log n + O(1)`.)

*Needs:* §1.2; Tau Ceti `Polynomial.ncard_monicIrreduciblesOfDegree_one`,
`Polynomial.ncard_monicIrreduciblesOfDegree_div_pow_le`,
`Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`; Mathlib
`Finset.expect_eq_sum_div_card`, `Real.hasSum_pow_div_log_of_abs_lt_one`,
`Real.log_le_sub_one_of_pos`.

Route.
- `ω(f)` is the number of monic irreducible `P` dividing `f`, and `Ω(f)` the number of pairs
  `(P, j)` with `j ≥ 1` and `P^j ∣ f`. A monic polynomial `g` of degree `m ≤ n` has exactly
  `q^(n − m)` monic multiples of degree `n` (the bijection `h ↦ g h` of the route of 1.2), and none
  if `m > n`. Exchanging sums and applying this to `g = P` and `g = P^j` gives the two formulas.
- Upper bound: `a_d ≤ 1/d` (Tau Ceti).
- Lower bound: `a_1 = 1` (Tau Ceti: `N_q(1) = q`), and for `d ≥ 2`, Tau Ceti's
  `q^d − 2 q^(⌊d/2⌋) ≤ d N_q(d)` gives `1/d − a_d ≤ 2 q^(⌊d/2⌋ − d)/d ≤ 2^(1 − ⌈d/2⌉)/d`. The sum
  of the right side over all `d ≥ 2` is at most `1/2 + 1/6 + 1/8 + 1/20 + (1/6) · (3/4) < 1`: the
  terms `d = 2, 3, 4, 5` are written out, and for `d ≥ 6` the factor `1/d ≤ 1/6` multiplies
  `∑_{d ≥ 6} 2^(1 − ⌈d/2⌉) = 3/4`. Hence `H_n − E ω < 1`.
- `E Ω − E ω = ∑_{d ≤ n} N_q(d) ∑_{2 ≤ j ≤ n/d} q^(−jd) ≤ ∑_{d ≥ 1} a_d/(q^d − 1)`, and
  `a_d ≤ 1/d`, `q^d − 1 ≥ (q − 1) q^(d − 1)` bound this by
  `(q/(q − 1)) ∑_{d ≥ 1} q^(−d)/d = (q/(q − 1)) log (q/(q − 1)) ≤ q/(q − 1)² ≤ 2/(q − 1)`, using
  `log (1/(1 − x)) ≤ x/(1 − x)` at `x = 1/q` (Mathlib's `log y ≤ y − 1` at `y = q/(q − 1)`) and
  `q ≥ 2`. (Proved here.)

**Checks.**
- `F = 𝔽₂`: `E ω = 0, 1, 5/4, 3/2, 27/16` and `E Ω = 0, 1, 7/4, 9/4, 21/8` for `n = 0, …, 4`;
  `F = 𝔽₃`: `E ω = 0, 1, 4/3, 44/27, 50/27`. At `n = 3` over `𝔽₂`,
  `H_3 − 1 = 5/6 ≤ 3/2 ≤ 11/6 = H_3`.
- `n = 0`: `E ω = E Ω = 0` and `H_0 = 0`.
- `n = 1`: every linear polynomial is irreducible, so `E ω = E Ω = 1 = H_1`; the upper bound is an
  equality.

### 2.2 Variance

Prove `variance_numDistinctFactors`: for every `n`, over the monic polynomials of degree `n`,
`Var ω = E ω² − (E ω)²` equals

`E ω − ∑_{1 ≤ d, e ≤ n, d + e > n} a_d a_e − ∑_{1 ≤ d ≤ n/2} N_q(d) q^(−2d)`,

and `H_n − 4 ≤ Var ω ≤ H_n`. (Flajolet, Gourdon and Panario, Fact (13), p. 13, and
Flajolet–Sedgewick, Example VII.4, p. 450, state `Var Ω = log n + O(1)`; the statement here is for
`ω`.)

*Needs:* §1.2, §1.3, §2.1; Tau Ceti `Polynomial.ncard_monicIrreduciblesOfDegree_div_pow_le`; Mathlib
`Real.hasSum_pow_div_log_of_abs_lt_one`, `Real.log_le_sub_one_of_pos`.

Route.
- `ω² = ω + ω(ω − 1)`, and `ω(f)(ω(f) − 1)` is the number of ordered pairs `(P, Q)` of distinct
  monic irreducible factors of `f`. By 1.2 a pair of degrees `(d, e)` with `d + e ≤ n` contributes
  probability `q^(−d − e)`, and there are `N_q(d) N_q(e)` ordered pairs of degrees `(d, e)` when
  `d ≠ e`, `N_q(d)(N_q(d) − 1)` when `d = e` (this is 1.3 with `D = {d, e}`, `k = (1, 1)`, or
  `D = {d}`, `k_d = 2`). So `E ω(ω − 1) = ∑_{d + e ≤ n} a_d a_e − ∑_{2d ≤ n} N_q(d) q^(−2d)`, while
  `(E ω)² = ∑_{d, e ≤ n} a_d a_e`; subtracting gives the identity.
- Upper bound: the subtracted sums are nonnegative, and `E ω ≤ H_n` (2.1).
- Lower bound: `E ω ≥ H_n − 1` (2.1). For `d + e ≥ n + 1`,
  `1/(de) = (1/(d + e))(1/d + 1/e) ≤ (1/(n + 1))(1/d + 1/e)`, and for each `d ≤ n` there are
  exactly `d` values `e ≤ n` with `d + e > n`; so the double sum is at most
  `(2/(n + 1)) ∑_{d=1}^{n} d · (1/d) = 2n/(n + 1) < 2`, using `a_d ≤ 1/d`. Finally
  `∑_{d ≤ n/2} N_q(d) q^(−2d) ≤ ∑_{d ≥ 1} q^(−d)/d = log (q/(q − 1)) ≤ 1/(q − 1) ≤ 1`.
  (Proved here.)

**Checks.**
- `F = 𝔽₂`, `n = 2`: the four quadratics have `ω = 1, 1, 2, 1` (`X²`, `(X + 1)²`, `X(X + 1)`,
  `X² + X + 1`), so `Var ω = 7/4 − 25/16 = 3/16`; the formula gives
  `5/4 − (1/4 + 1/4 + 1/16) − 1/2 = 3/16`.
- `Var ω = 0, 0, 3/16, 1/4, 87/256` over `𝔽₂` and `0, 0, 2/9, 224/729, 308/729` over `𝔽₃`, for
  `n = 0, …, 4`.
- `n = 1`: `ω = 1` for every linear polynomial and `Var ω = 0`; the formula gives
  `1 − a_1² − 0 = 0`.

### 2.3 The largest factor for `1 ≤ u ≤ 2`

Prove `card_filter_natDegree_le_div`: for `n ≥ 1` and real `u ∈ [1, 2]`, the probability that
every monic irreducible factor of a random monic polynomial of degree `n` has degree at most `n/u`
is exactly `1 − ∑_{d ≤ n, d > n/u} a_d`, and it differs from `ρ(u)` by at most `10/n`.
(Flajolet, Gourdon and Panario, Theorem 3.1, p. 19, give the law of the largest degree for all
`u` through the Dickman function.)

*Needs:* §1.2; Tau Ceti `TauCeti.dickman_eq_one_sub_integral`, `TauCeti.dickman_of_le_one`,
`Polynomial.ncard_monicIrreduciblesOfDegree_one`,
`Polynomial.ncard_monicIrreduciblesOfDegree_div_pow_le`,
`Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`; Mathlib
`integral_inv_of_pos`, `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`,
`Real.log_le_sub_one_of_pos`.

Route.
- Since `u ≤ 2`, every degree `d > n/u` satisfies `2d > n`, so `f` has at most one irreducible
  factor, counted with multiplicity, of degree greater than `n/u`. Hence the event "some factor
  has degree `> n/u`" is the disjoint union, over the monic irreducible `P` with
  `n/u < deg P ≤ n`, of the events `P ∣ f`, each of probability `q^(−deg P)` by 1.2. This gives
  the exact formula.
- `ρ(u) = 1 − log u` on `[1, 2]`: in `ρ(u) = 1 − ∫_1^u ρ(t − 1)/t dt` the integrand is `1/t`,
  since `t − 1 ∈ [0, 1]` (Tau Ceti), and `∫_1^u dt/t = log u` (Mathlib).
- Let `k = ⌊n/u⌋`, so the degrees in the sum are `k < d ≤ n`, and `k ≥ ⌊n/2⌋`. First,
  `∑_{k < d ≤ n} |a_d − 1/d| ≤ 6/n`: the term `d = 1` vanishes (`a_1 = 1`), and for `d ≥ 2`,
  `0 ≤ 1/d − a_d ≤ (1/d) 2^(1 − ⌈d/2⌉)` as in 2.1, with `1/d < 2/n` and
  `∑_{d ≥ 2} 2^(1 − ⌈d/2⌉) = 3`. Second, `|∑_{k < d ≤ n} 1/d − log u| ≤ 4/n`: if `k = 0` then
  `n = 1 < u`, the sum is `1` and `0 < log u ≤ log 2`; if `k ≥ 1`, comparison with `∫ dt/t` puts
  `∑_{k < d ≤ n} 1/d` in `[log ((n + 1)/(k + 1)), log (n/k)]` and `k ≤ n/u < k + 1` puts `log u` in
  `(log (n/(k + 1)), log (n/k)]`, so the difference is at most `log (1 + 1/k) ≤ 1/k`, and
  `k ≥ (n − 1)/2` gives `1/k ≤ 2/(n − 1) ≤ 4/n` for `n ≥ 2` (for `n = 1` and `k = 1` the sum is
  empty and `u = 1`). (Proved here.)

**Checks.**
- `u = 1`: the probability is `1 = ρ(1)`.
- `F = 𝔽₂`, `n = 4`, `u = 2`: `1 − (N_2(3)/8 + N_2(4)/16) = 1 − (2/8 + 3/16) = 9/16`, and
  `ρ(2) = 1 − log 2`, about `0.307`.
- `F = 𝔽₂`, `u = 2`: the probability is about `0.334` at `n = 20` and `0.312` at `n = 100`,
  within `0.03` and `0.005` of `1 − log 2`.
- The hypothesis `u ≤ 2` is used: over `𝔽₃` with `n = 4` and `u = 4`, the split quartics number
  `multichoose(3, 4) = 15`, a probability `15/81`, while `1 − (a_2 + a_3 + a_4) = 12/81`; the three
  products of two distinct irreducible quadratics are subtracted twice.

### Examples

The means and variances over `𝔽₂` and `𝔽₃` in the Checks of 2.1 and 2.2, and the values of the
largest-factor probability at `u = 2` in the Checks of 2.3.

### Dependencies

Layer 2 uses §§1.2–1.3, Tau Ceti's counts of monic irreducible polynomials and its Dickman
function, and Mathlib's harmonic numbers, logarithm series and integral comparison.

## Layer 3: large fields

### 3.1 Factorization types and cycle types

Prove `tendsto_card_filter_map_natDegree_normalizedFactors_eq`: let `Gᵢ` be finite fields with
`Nat.card (Gᵢ) → ∞` and fix `n`. For every multiset `μ`, the probability that a random monic
polynomial of degree `n` over `Gᵢ` has factorization type `μ` tends to the probability that a
uniform permutation of `Fin n` has cycle type `μ`, fixed points included; and the sum over the
partitions of `n` of the absolute differences of the two laws, twice their total variation
distance, tends to `0`. (Flajolet, Gourdon and Panario, §1.4, p. 13.)

*Needs:* §1.1; PolynomialsOverFiniteFields §1.2; Mathlib `Equiv.Perm.card_of_cycleType`,
`Equiv.Perm.parts_partition`.

Route.
- If `μ` is not a multiset of positive integers with sum `n`, both probabilities are `0`. Otherwise
  1.1 gives the probability `∏_d multichoose(N(d), m_d)/q^(d m_d)`, with `q = Nat.card (Gᵢ)`,
  `N(d) = N_q(d)` and `∑ d m_d = n`. For each fixed `d ≥ 1`, PolynomialsOverFiniteFields 1.2,
  applied to the constant degree sequence `d` (and `qᵢ^d → ∞`), gives `N(d)/q^d → 1/d`. Since
  `multichoose(N, m) = ∏_{i < m} (N + i)/m!`, each factor tends to `d^(−m_d)/m_d!`.
- A permutation with cycle type `μ` (fixed points included) has Mathlib cycle type `μ` with its
  ones removed (`parts_partition`), and `card_of_cycleType` gives
  `n!/∏_d (d^{m_d} m_d!)` such permutations. So the limits agree.
- The partitions of `n` are finitely many, so the sum of the differences tends to `0`.
  (Proved here.)

Remark. By RiffleShufflesAndFiniteFieldPolynomials 3.3 the same limit holds for the cycle type of a
`q`-shuffle of `n` cards along prime powers `q → ∞`.

**Checks.**
- `n = 2`: type `{1, 1}` has probability `multichoose(q, 2)/q² = (q + 1)/(2q) → 1/2`, type `{2}`
  has `(q² − q)/(2q²) → 1/2`, and the identity and the transposition of `Fin 2` each have
  probability `1/2`.
- `n = 3`, type `{3}`: `N_q(3)/q³ = (q³ − q)/(3q³) → 1/3`, the probability of a `3`-cycle;
  at `q = 1024` it is `(1 − 2^(−20))/3`.

### 3.2 Restricted factor degrees

Prove `tendsto_card_filter_forall_natDegree`: under the hypotheses of 3.1, for every decidable
predicate `p` on `ℕ`, the probability that every irreducible factor of a random monic polynomial
of degree `n` over `Gᵢ` has a degree satisfying `p` tends to the coefficient of `Xⁿ` in
`exp (∑_{m ≥ 1, p(m)} Xᵐ/m)` (over `ℚ`, cast to `ℝ`).

*Needs:* §3.1; ExponentialFormulaAndLabelledStructures §1.1, ExponentialFormulaAndLabelledStructures
§2.3.

Route. The event is the union of the type events of the multisets `μ` of positive integers with
sum `n` and all elements satisfying `p`, finitely many, so by 3.1 its probability tends to the
number of permutations of `Fin n` all of whose cycles, fixed points included, have a length
satisfying `p`, divided by `n!`. The cycle of `σ` through `i` has `Function.minimalPeriod σ i`
points, so this is the count of ExponentialFormulaAndLabelledStructures 2.3, whose exponential
generating function is the series above; by the definition `egf` of 1.1 there, the coefficient of
`Xⁿ` is that count divided by `n!`. (Proved here.)

**Checks.**
- No roots, `p(m) ⇔ m ≥ 2`: the limit is the probability `∑_{j ≤ n} (−1)^j/j!` of a derangement;
  for `n = 3` the polynomials without a root are the irreducible cubics,
  `(q³ − q)/(3q³) → 1/3 = 2/6`.
- `p` always true: the probability is `1` for every `q`, and the coefficient of `Xⁿ` in
  `exp (log (1/(1 − X)))` is `1`.

### Examples

The two-point and three-point comparisons in the Checks of 3.1 and 3.2.

### Dependencies

Layer 3 uses §1.1, PolynomialsOverFiniteFields §1.2, ExponentialFormulaAndLabelledStructures §§1.1
and 2.3, and Mathlib's count of permutations of a given cycle type.

## Scope and ownership

This roadmap owns the exact counts of Layer 1, the explicit bounds on the mean and variance of the
number of irreducible factors, the law of the largest factor in the range `1 ≤ u ≤ 2`, and the
large-field limits of Layer 3, with the four definitions `numFactorsOfDegree`,
`numDistinctFactors`, `numFactors` and `irreducibleDensity`.

- **Already in the library.** Pinned Tau Ceti has Gauss's formula and the bounds
  `q^n − 2q^(⌊n/2⌋) ≤ n N_q(n) ≤ q^n`, hence, for `n ≥ 1`, the probability `N_q(n)/qⁿ` that `f` is
  irreducible within `2 q^(⌊n/2⌋ − n)/n` of `1/n`
  (`TauCeti/FieldTheory/Finite/Irreducible/Count.lean`); the
  bound `∑_{j ≤ ℓ} a_j ≤ 1 + log ℓ` (`TauCeti/FieldTheory/Finite/Irreducible/Harmonic.lean`); the
  count `q^n − q^(n−1)` of squarefree monic polynomials for `n ≥ 2`
  (`Polynomial.ncard_monicSquarefreePolysOfDegree`), so a random monic polynomial of degree
  `n ≥ 2` is squarefree with probability `1 − 1/q`; the Euler product
  `∑_f λ(f) T^(deg f) = ∏_P (1 − λ(P) T^(deg P))⁻¹` for every function `λ` multiplicative on monic
  polynomials (`TauCeti/NumberTheory/LSeries/MonicPolynomial.lean`), whose case `λ(f) = u^{Ω(f)}`
  is the bivariate generating function of `Ω`, and the Euler products of
  `TauCeti/RingTheory/Polynomial/Monic/EulerProduct.lean`; the Dickman function; and, for a
  squarefree polynomial, the identification of its factorization type with the cycle type,
  fixed points included, of the Frobenius acting on its roots
  (`TauCeti.FiniteField.fullCycleType_eq_map_natDegree_normalizedFactors`; Tau Ceti's
  `Equiv.Perm.fullCycleType σ` is the multiset `σ.partition.parts` used here,
  `Equiv.Perm.fullCycleType_def`).
- **Taken from other roadmaps.** The uniform asymptotics of `N_q(n)` are
  PolynomialsOverFiniteFields 1.2; the generating function of permutations with restricted cycle
  lengths is ExponentialFormulaAndLabelledStructures 2.3. The squarefree count is also
  ArithmeticStatisticsPartI 0.9; the identification of the law of the factorization type with
  the cycle type of a riffle shuffle is RiffleShufflesAndFiniteFieldPolynomials 3.3; the
  integer analogue of 2.3, the smooth-number theorem with the Dickman function, is
  AnalyticNumberTheoryPartI 3.21 and 3.34. CharacterSumsOverFiniteFields 3.1 has the Euler
  product of an `L`-series over monic polynomials.
- **Not treated.** The Gaussian limit law of `ω` and `Ω` (Flajolet–Sedgewick, Proposition IX.15),
  which needs uniform singularity analysis; the law of the largest factor degree for `u > 2`, the
  Golomb–Dickman constant and the joint law of the largest degrees (Flajolet, Gourdon and Panario,
  Theorems 3.1 and 3.2); the analysis of factorization algorithms (Flajolet, Gourdon and Panario,
  §§2–5); the Mertens-type product
  `∏_{deg P ≤ m} (1 − q^(−deg P))`, which 1.4 identifies with the probability of having no
  irreducible factor of degree at most `m` once `n` is at least the degree of the product of
  those `P`. The algorithms themselves (distinct-degree factorization, Berlekamp, Hensel lifting)
  belong to FactorizationOfPolynomials.

Related formal work. In Lean, the shared library `PaperLib` of `google-deepmind/formal-papers`
(Apache-2.0, commit 91adefe64) proves, over a finite field, the prime-polynomial counts with an
explicit error and the squarefree count
(`PaperLib/NumberTheory/FunctionField/PolyPrimeSums.lean`), a Mertens estimate
`H_M ≤ −∑_{deg P ≤ M} log (1 − q^(−deg P)) ≤ H_M + 2^(−⌊M/2⌋)` for `M ≥ 1`
(`Polynomial.harmonic_le_neg_sum_log_monicIrred`,
`Polynomial.neg_sum_log_monicIrred_sub_harmonic_le` there), and the existence of a constant `C`
with `|∑_{deg P ≤ n} q^(−deg P) − log n| ≤ C` for all `n ≥ 1` and a fixed field
(`Polynomial.sum_monicIrreduciblesLeFinset_inv_polyNorm_sub_log_bound` in
`PaperLib/NumberTheory/FunctionField/PrimePolyAsymptotics.lean`); by 2.1 that sum is `E ω`, here
with explicit constants uniform in `q`. Its folder `Probability/Combinatorics/RandomPermutation`
treats cycle counts of random permutations. It has nothing on factorization types, factorial
moments, divisibility patterns, multiplicities, variances or the largest factor of random
polynomials.

## Exact supplier contracts

### From Mathlib

- `UniqueFactorizationMonoid.normalizedFactors`, `UniqueFactorizationMonoid.prod_normalizedFactors`
  (`a ≠ 0` gives `Associated (normalizedFactors a).prod a`),
  `UniqueFactorizationMonoid.normalizedFactors_prod_eq` (for a multiset `s` of irreducible elements,
  `normalizedFactors s.prod = s.map normalize`),
  `UniqueFactorizationMonoid.count_normalizedFactors_eq`.
- `Sym.card_sym_eq_multichoose`, `Nat.multichoose`, `Nat.descFactorial`, `harmonic`.
- `Irreducible.coprime_iff_not_dvd`, `Finset.prod_dvd_of_coprime`,
  `Finset.inclusion_exclusion_card_inf_compl`.
- `Polynomial.modByMonic_add_div`, `Polynomial.natDegree_divByMonic`.
- `Finset.expect`, `Finset.expect_eq_sum_div_card`.
- `Real.hasSum_pow_div_log_of_abs_lt_one`, `Real.log_le_sub_one_of_pos`, `integral_inv_of_pos`,
  `AntitoneOn.integral_le_sum`, `AntitoneOn.sum_le_integral`
  (`Mathlib/Analysis/SumIntegralComparisons.lean`).
- `Equiv.Perm.partition`, `Equiv.Perm.parts_partition`, `Equiv.Perm.card_of_cycleType`
  (`Mathlib/GroupTheory/Perm/Centralizer.lean`), `Function.minimalPeriod`.
- `PowerSeries.exp`, `PowerSeries.subst`, `PowerSeries.mk`, `PowerSeries.coeff`.

### From Tau Ceti

- `TauCeti.Polynomial.monicsOfDegree`, `TauCeti.Polynomial.mem_monicsOfDegree`,
  `TauCeti.Polynomial.card_monicsOfDegree` (`qᵈ` monic polynomials of degree `d`),
  `TauCeti.Polynomial.monicOfCoeff` (`TauCeti/RingTheory/Polynomial/Monic/OfCoeff/Basic.lean`).
- `Polynomial.monicIrreduciblesOfDegree`, `Polynomial.finite_monicIrreduciblesOfDegree`,
  `Polynomial.ncard_monicIrreduciblesOfDegree_one` (`N_q(1) = q`)
  (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`).
- `Polynomial.Monic.monic_of_mem_normalizedFactors` (a normalized factor of a monic polynomial is
  monic) (`TauCeti/RingTheory/Polynomial/Monic/Factorization.lean`).
- `Polynomial.mul_ncard_monicIrreduciblesOfDegree_le` (`n N_q(n) ≤ qⁿ`),
  `Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`
  (`qⁿ − 2 q^(n / 2) ≤ n N_q(n)` in `ℤ`, natural-number quotient)
  (`TauCeti/FieldTheory/Finite/Irreducible/Count.lean`).
- `Polynomial.ncard_monicIrreduciblesOfDegree_div_pow_le` (`N_q(j)/q^j ≤ 1/j`)
  (`TauCeti/FieldTheory/Finite/Irreducible/Harmonic.lean`).
- `TauCeti.dickman`, `TauCeti.dickman_of_le_one`, `TauCeti.dickman_eq_one_sub_integral`
  (for `u ≥ 0`) (`TauCeti/Analysis/SpecialFunctions/Dickman.lean`).

### From TauCetiRoadmap.PolynomialsOverFiniteFields

- 1.2 `tendsto_mul_ncard_monicIrreduciblesOfDegree_div`: along every sequence of finite fields
  `F i` and degrees `n i` with `Nat.card (F i) ^ n i → ∞`,
  `n i · N_{q_i}(n i)/q_i^(n i) → 1`.

### From TauCetiRoadmap.ExponentialFormulaAndLabelledStructures

- 1.1 `egf`: `egf a = ∑ aₙ Xⁿ/n!`.
- 2.3 `egf_card_perm_cycle_lengths`: for a decidable predicate `p`, the exponential generating
  function of the numbers of permutations of `Fin n` with `p (minimalPeriod σ i)` for every `i` is
  `exp (∑_{m ≥ 1, p m} Xᵐ/m)`, written `(exp ℚ).subst (mk fun m => if m ≠ 0 ∧ p m then 1/m else 0)`.

## References

- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009 (free
  PDF on the authors' page, https://algo.inria.fr/flajolet/Publications/book.pdf). Example I.20,
  pp. 90–91; Example VII.4, pp. 449–450; Proposition VII.1, pp. 451–452; Example IX.21 and
  Proposition IX.15, pp. 672–673.
- P. Flajolet, X. Gourdon and D. Panario, *The complete analysis of a polynomial factorization
  algorithm over finite fields*, Journal of Algorithms 40 (2001), 37–81; cited with the page
  numbers of the technical report ALCOM-FT TR-01-2 (2001). Fact (13) and §1.4, p. 13;
  Theorem 3.1, p. 19; Theorem 5.1, p. 34.
