# Roadmap: Symbolic Method and Combinatorial Classes

**Summary.** A combinatorial class is a set of objects with a size function and finitely many
objects of each size; its counting sequence is encoded by an ordinary generating function, and a
labelled class, whose objects of size `n` live on the label set `{0, …, n − 1}`, by an
exponential one. The symbolic method translates constructions on classes into operations on
these series. This roadmap defines unlabelled and labelled classes and the admissible
constructions on them, and proves:
- for unlabelled classes: sum and product rules and the unordered pairs
  `MSET₂(A) = (A² + A(x²))/2`; for classes with no object of size `0`: `SEQ(A) = 1/(1 − A)`,
  `MSET(A) = ∏ (1 − xⁿ)^{−Aₙ} = exp (∑ A(xᵏ)/k)`, `PSET(A) = ∏ (1 + xⁿ)^{Aₙ}` and the cycle
  construction `CYC(A) = ∑ (φ(k)/k) log (1/(1 − A(xᵏ)))`; and the necklace count by Burnside's
  lemma;
- for labelled classes: sum and labelled product rules and `SET(A)` counted by block products;
  for classes with no object on the empty label set: `SEQ(A) = 1/(1 − A)`, `SET(A) = exp A` and
  `CYC(A) = log (1/(1 − A))`;
- Pólya's equation `T(x) = x exp (∑ T(xᵏ)/k)` for unlabelled rooted trees, the dissymmetry
  theorem relating rooted, free, edge-rooted and arc-rooted trees, and Otter's formula
  `t(x) = T(x) − (T(x)² − T(x²))/2` for free trees;
- subset, binomial and poset Möbius inversion (the latter whenever every principal order ideal
  is finite, without assuming a bottom element), and the Möbius function `μ(m, n) = μ(n/m)` of the
  positive integers ordered by divisibility;
- over every nontrivial commutative ring, `Q · ∑ f(n)xⁿ` is a polynomial of degree below
  `deg Q` if and only if `f` satisfies the linear recurrence read off from `Q`, for `Q(0) = 1`;
  and the polynomial case: over a field of characteristic `0`, `f` is a polynomial of degree at
  most `d` if and only if `(1 − x)^{d+1} ∑ f(n)xⁿ` is a polynomial `P` of degree at most `d`,
  with `P(1) = d! · lead f` when `f` has degree exactly `d`;
- Catalan counts for triangulations of a convex polygon, `231`-avoiding permutations and standard
  Young tableaux of shape `(n, n)`, and the refinement of the Catalan number by the Narayana
  numbers, which count Dyck paths by peaks, with their generating function.

The roadmap builds on Mathlib's formal power series, substitution, exponential and logarithm,
incidence algebras and Dyck words, and on Tau Ceti's power-series logarithm, linear-recurrence
closed forms, hook-length formula and type of positive integers ordered by divisibility. It
consumes the exponential formula of
[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)
for the labelled set construction,
[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) for the linear
recurrence of a polynomial, and relates its rooted trees to the Butcher trees of
[RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md).

## How to read the build

Layer 1 collects the inversion formulas: subset and binomial inversion, the product of exponential
generating functions, derangements, Möbius inversion with finite principal ideals and the
divisor poset. Layer 2 is rational generating functions and the polynomial case. Layer 3 defines
unlabelled classes and their constructions with the transfer to ordinary generating functions;
Layer 4 does the same for labelled classes and exponential generating functions. Layer 5 applies
Layer 3 to unlabelled trees, and Layer 6 treats the Catalan families and the Narayana numbers.
Layers 1, 2 and 6 use no other layer; Layer 4 uses 1.2.

## Conventions

- **Series.** Formal power series are Mathlib's `PowerSeries`. The exponential of a series `C`
  with constant coefficient `0` is the substitution `(PowerSeries.exp R).subst C`; the logarithm
  of a series with constant coefficient `1` is Mathlib's `PowerSeries.logOf`. Statements with
  `exp` or `log` are over a commutative `ℚ`-algebra `R`. Infinite products of series are taken in
  Mathlib's coefficientwise topology `PowerSeries.WithPiTopology`.
- **Exponential generating functions.** `egf a = ∑ aₙ xⁿ / n!`, a verbatim copy of the
  definition of
  [ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)
  1.1, with the block-product sum `blockProductSum c n = ∑_π ∏_{B ∈ π} c(#B)` over the set
  partitions `π` of `Fin n`, copied likewise.
- **Counts.** A count is `Nat.card` of a type, which is `0` for an infinite type. Every theorem
  about counts assumes `FiniteSizes` of the classes it starts from and concludes it for the
  classes it builds.
- **Dilations.** `PowerSeries.dilationSum w f` is the series `∑_{k ≥ 1} w(k) f(xᵏ)`, written
  by coefficients: its `n`-th coefficient is `∑_{k ∣ n} w(k) [x^{n/k}] f` for `n ≥ 1`, and its
  constant coefficient is `0` whatever `f(0)`. Pólya's exponents are its cases `w(k) = 1/k`
  (`PowerSeries.polyaExponent`) and `w(k) = (−1)^{k−1}/k` (`PowerSeries.signedPolyaExponent`).
  Over a commutative ring, `f(xᵏ)` for `k ≥ 1` is Mathlib's `PowerSeries.expand k`, which is the
  substitution of `xᵏ` (`PowerSeries.subst`) by `PowerSeries.expand_apply` and has coefficient
  `[x^{n/k}] f` at `n` when `k ∣ n` and `0` otherwise (`PowerSeries.coeff_expand`); the
  substitutions of `x²` in 3.4 and 5.4 and the coefficient forms of `dilationSum` and of the
  factors in 3.3 agree with it.
- **Labels.** The objects of a labelled class of size `n` are indexed by `Fin n`; a subset `S`
  of the labels is relabelled by the increasing bijection with `Fin #S`, so constructions only
  need the sizes of label sets.
- **Trees.** A tree on `Fin n` is Mathlib's `SimpleGraph.IsTree`; unlabelled trees are
  isomorphism classes under `SimpleGraph.Iso` (preserving the root, the distinguished edge or the
  distinguished oriented edge), sized by the number of vertices. There is no tree of size `0`.
- **Permutations.** `σ : Equiv.Perm (Fin n)` is read in one-line notation `σ(0) σ(1) ⋯`; the
  pattern `231` is `finRotate 3`, which maps `0 ↦ 1 ↦ 2 ↦ 0`.
- **Narayana numbers.** `narayana n k = C(n, k) C(n, k − 1)/n` for `n, k ≥ 1`,
  `narayana 0 k = 0` for `k ≥ 1`, `narayana 0 0 = 1` and `narayana n 0 = 0` for `n ≥ 1`.

## Layer 1: Inversion formulas

### 1.1 Subset inversion

*Needs:* Mathlib `Finset.sum_powerset_neg_one_pow_card`.

- **Subset inversion** (`Finset.sum_subset_eq_iff`, `Finset.sum_superset_eq_iff`). For functions
  `f, g` from the finite subsets of a type to an additive commutative group,
  `g(T) = ∑_{U ⊆ T} f(U)` for all `T` if and only if `f(T) = ∑_{U ⊆ T} (−1)^{|T \ U|} g(U)` for
  all `T`; on a finite type, likewise with supersets and sign `(−1)^{|U \ T|}` (Stanley EC1,
  Theorem 2.1.1, p. 195, and (2.8), p. 197; Aigner, Theorem 5.3, p. 185, and Theorem 5.1,
  p. 184).

Route: substitute one side into the other and exchange the sums; the inner sum over
`T ⊆ V ⊆ U` is `∑ (−1)^{|V \ T|} = [T = U]` by `Finset.sum_powerset_neg_one_pow_card` applied to
`U \ T`.

**Checks.**
- On subsets of a three-element set, with `f(U) = (|U| + 1)² + 7·[0 ∈ U]`, both forms recover
  `f` from `g`.
- `g ≡ 1` gives `f(T) = [T = ∅]`.
- Negative control: the sign `(−1)^{|U|}` in place of `(−1)^{|T \ U|}` gives `−23` instead of
  `f({0, 1, 2}) = 23` in the first Check.

### 1.2 Binomial inversion and products of exponential generating functions

*Needs:* Mathlib `PowerSeries.coeff_mul`, `Nat.add_choose_mul_factorial_mul_factorial`,
`fwdDiff_iter_eq_sum_shift`, `shift_eq_sum_fwdDiff_iter`.

- **Binomial inversion** (`sum_choose_eq_iff`). For sequences `a, b` in an additive
  commutative group, `b(n) = ∑_k C(n, k) a(k)` for all `n` if and only if
  `a(n) = ∑_k (−1)^{n−k} C(n, k) b(k)` for all `n` (Stanley EC1, (2.9)–(2.10), p. 198; Aigner,
  (12), p. 64).
- **Products of exponential generating functions** (`egf_mul_egf`). Over a commutative
  `ℚ`-algebra, `egf a · egf b = egf c` with `c(n) = ∑_k C(n, k) a(k) b(n − k)`
  (Graham–Knuth–Patashnik, (7.75), p. 366; Stanley EC2, Proposition 5.1.1, pp. 1–2).
- **Exponential form.** Hence `b(n) = ∑_k C(n, k) a(k)` for all `n` if and only if
  `egf b = eˣ · egf a` (Aigner, p. 64): `egf_mul_egf` with the constant sequence `1`, whose `egf`
  is `PowerSeries.exp`, and comparison of coefficients. A prose corollary.

Route for binomial inversion: apply 1.1 to `f(U) = a(|U|)` on `Fin n`, or substitute directly and
use `∑_{j} (−1)^{j} C(m, j) = [m = 0]`. For (⇐), Mathlib's `fwdDiff_iter_eq_sum_shift` reads the
hypothesis as `a(k) = Δ^k b(0)`, and the Gregory–Newton formula `shift_eq_sum_fwdDiff_iter` gives
`b(n) = ∑_k C(n, k) Δ^k b(0)`.

**Checks.**
- `a ≡ 1` gives `b(n) = 2ⁿ`: `1, 2, 4, 8, 16, 32, 64, 128` for `n = 0, …, 7`, and the inverse
  formula returns `a ≡ 1`.
- Negative control: the inverse without the sign `(−1)^{n−k}` returns `3ⁿ` instead of `1`.
- `egf 1 · egf 1 = egf (2ⁿ)`; negative control: the ordinary convolution of `1` with `1` is
  `n + 1`, which differs from `2ⁿ` at `n = 2`.

### 1.3 Derangements

*Needs:* [PoissonApproximation](../PoissonApproximation/README.md) 4.2; Mathlib
`numDerangements`.

- **Classification by fixed points.** `n! = ∑_k C(n, k) D_k`, with `D_k` Mathlib's
  `numDerangements k` (Aigner, p. 64; Stanley EC1, Example 2.2.1, p. 198, as (2.9) for `D`).
  Prose corollary: sum over `j` the count `C(n, j) D(n − j)` of permutations of `Fin n` with
  exactly `j` fixed points ([PoissonApproximation](../PoissonApproximation/README.md) 4.2).

**Checks.**
- `D_0, …, D_9 = 1, 0, 1, 2, 9, 44, 265, 1854, 14833, 133496`.
- `∑_k C(4, k) D_k = 1 + 0 + 6 + 8 + 9 = 24 = 4!`.
- `(1 − x) · egf D = e^{−x}` (Stanley EC1, Example 2.2.1, p. 199; Aigner, pp. 64–65):
  `n! [xⁿ] e^{−x}/(1 − x)` is `D_n` for `n = 0, …, 9`. This series is the derangement case of
  the series of permutations with restricted cycle lengths of
  ExponentialFormulaAndLabelledStructures 2.3, which owns it; it is not a target here.
- Negative control: `n! [xⁿ] eˣ/(1 − x)` is `1, 2, 5, 16, 65`, not the derangement numbers.

### 1.4 Möbius inversion with finite principal ideals

*Needs:* Tau Ceti `IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul`; Mathlib `IncidenceAlgebra.mu`,
`IncidenceAlgebra.sum_Icc_mu_left`.

- **Möbius inversion** (`IncidenceAlgebra.sum_Iic_eq_iff`). Let `α` be a partial order in which
  every interval and every principal order ideal `Iic x` is finite (`LocallyFiniteOrder`,
  `LocallyFiniteOrderBot`), with no bottom element assumed, and `𝕜` a ring. Then
  `g(x) = ∑_{y ≤ x} f(y)` for all `x` if and only if `f(x) = ∑_{y ≤ x} μ(y, x) g(y)` for all `x`
  (Stanley EC1, Proposition 3.7.1, p. 264).
- **Dual form.** With every principal filter `Ici x` finite,
  `g(x) = ∑_{y ≥ x} f(y)` for all `x` if and only if `f(x) = ∑_{y ≥ x} μ(x, y) g(y)` for all `x`
  (Stanley EC1, Proposition 3.7.2, p. 265): `IncidenceAlgebra.sum_Iic_eq_iff` on the order
  dual, with `IncidenceAlgebra.mu_toDual`. A prose corollary.

Route: Tau Ceti's `IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul` is the converse. For the forward
direction, expand `∑_{y ≤ x} μ(y, x) ∑_{z ≤ y} f(z)` and exchange the sums over the finite set
`Iic x`; the inner sum `∑_{z ≤ y ≤ x} μ(y, x)` is `[z = x]` by Mathlib's
`IncidenceAlgebra.sum_Icc_mu_left`. Mathlib's `IncidenceAlgebra.moebius_inversion_bot` is the
forward implication in the case with a bottom element.

**Checks.**
- Negative control: on `ℤ`, ordered as usual, every `Iic x` is infinite and the hypothesis fails.
- On `ℕ`, ordered as usual, `μ(y, x) = 1, −1, 0` for `x − y = 0, 1, ≥ 2`.
- On `ℕ`, ordered as usual, the formula reads `f(x) = g(x) − g(x − 1)` for `x ≥ 1` and
  `f(0) = g(0)`.
- On the divisor poset of 1.5 there is a bottom element `1`; on the positive integers `≥ 2`
  ordered by divisibility there is none, and every `Iic x` is finite.

### 1.5 The divisor poset

*Needs:* Tau Ceti `TauCeti.RamificationIndex`, `TauCeti.RamificationIndex.le_iff_dvd`; Mathlib
`ArithmeticFunction.moebius`, `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq`,
`ArithmeticFunction.coe_moebius_mul_coe_zeta`, `IncidenceAlgebra.mu`; 1.4.

The divisor poset, the positive integers ordered by divisibility, is Tau Ceti's
`TauCeti.RamificationIndex`: a structure wrapping `ℕ+`, with `PartialOrder` (`m ≤ n` means
`m ∣ n`, `TauCeti.RamificationIndex.le_iff_dvd`) and `OrderBot` (the bottom element is `1`)
instances. No second type is introduced; the targets below are stated on it.

- **Decidability and intervals** (`TauCeti.RamificationIndex.divisors`,
  `TauCeti.RamificationIndex.mem_divisors`). `DecidableEq`, `DecidableLE` and `LocallyFiniteOrder`
  instances on `TauCeti.RamificationIndex`: the interval `[m, n]` is the set of multiples of `m`
  dividing `n`, cut out of the finite set `divisors n` of the divisors of `n`, whose members are
  the elements below `n` (`mem_divisors`, proved in `Suggested.lean`).
- **Its Möbius function** (`TauCeti.RamificationIndex.mu_apply`). `μ(m, n) = μ(n/m)` if `m ∣ n`,
  the number-theoretic Möbius function of the quotient, and `0` otherwise, over every ring
  (Stanley EC1, Example 3.8.4, pp. 267–268).
- **Arithmetic Möbius inversion** as Möbius inversion on the divisor poset: for `f, g` on the
  positive integers, `g(n) = ∑_{d ∣ n} f(d)` for all `n` if and only if
  `f(n) = ∑_{d ∣ n} μ(n/d) g(d)` for all `n`, by `IncidenceAlgebra.sum_Iic_eq_iff` of 1.4 with
  `mu_apply` and `mem_divisors` (the principal ideal `Iic n` is the set of divisors of `n`). A
  prose corollary; Mathlib's `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` is the same
  statement on `ℕ`, which serves as a Check.

Route for `mu_apply`: the function `(m, n) ↦ [m ∣ n] μ(n/m)` satisfies the defining recurrence of
`μ`, since `∑_{m ∣ d ∣ n} μ(d/m) = ∑_{e ∣ n/m} μ(e) = [n = m]` (Mathlib's
`ArithmeticFunction.coe_moebius_mul_coe_zeta`); conclude by uniqueness of the inverse of `ζ`.

**Checks.**
- `[2, 12] = {2, 4, 6, 12}`.
- `divisors 12` and `Iic 12` are the `6` elements `1, 2, 3, 4, 6, 12`.
- Negative control: `2 ≤ 3` holds in `ℕ+` but not in `TauCeti.RamificationIndex`.
- `μ(2, 12) = μ(6) = 1`, `μ(1, 12) = μ(12) = 0`, `μ(5, 30) = 1`, `μ(1, 30) = −1`, `μ(3, 5) = 0`;
  the poset recursion and the formula agree for all `m, n ≤ 60`.
- Negative control: `μ(2, 12) = 1` while `μ(12) = 0`, so `μ(m, n)` is not `μ(n)`.
- Recovery of `φ` from `∑_{d ∣ n} φ(d) = n`: `∑_{d ∣ n} μ(n/d) d = 1, 1, 2, 2, 4, 2, 6, 4` for
  `n = 1, …, 8`.

### Dependencies

Layer 1 needs Mathlib, Tau Ceti's converse Möbius inversion and `TauCeti.RamificationIndex` (1.5)
and, for the prose corollary 1.3, PoissonApproximation 4.2.

## Layer 2: Rational generating functions

### 2.1 Rational series and linear recurrences

*Needs:* [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.27
(`LinearRecurrence.ofMonic`); Mathlib
`Polynomial.reverse`, `LinearRecurrence.IsSolution`, `PowerSeries.coeff_mul`.

- **Rational series** (`PowerSeries.exists_mul_mk_eq_iff`). Let `R` be a nontrivial commutative
  ring and `Q ∈ R[x]` with `Q(0) = 1`. For `f : ℕ → R`, there is a polynomial `P` with
  `deg P < deg Q` and `Q · ∑ f(n)xⁿ = P` if and only if `f` solves the recurrence
  `LinearRecurrence.ofMonic Q.reverse`, that is
  `f(n + d) + α₁ f(n + d − 1) + ⋯ + α_d f(n) = 0` for all `n`, where
  `Q = 1 + α₁x + ⋯ + α_d x^d` (Stanley EC1, Theorem 4.1.1 (i) ⇔ (ii), pp. 464–465, there over
  `ℂ` with `α_d ≠ 0`). The degree `d` is `natDegree Q`, so `α_d ≠ 0` is automatic.
- **Quotient form.** Over a field, the condition reads `∑ f(n)xⁿ = P · Q⁻¹` with
  `deg P < deg Q` (Kauers–Paule, Theorem 4.3, p. 74): multiply by the inverse of `Q`, which
  exists since `Q(0) = 1`. A prose corollary.
- **Arbitrary `Q`** (`PowerSeries.coeff_mul_mk_eq_zero_iff`). Over every commutative ring, for
  every `Q = Q₀ + Q₁x + ⋯ + Q_d x^d` with `d = natDegree Q` and every `f : ℕ → R`, the
  coefficients of `xᵐ`, `m ≥ d`, of `Q · ∑ f(n)xⁿ` all vanish if and only if
  `Q₀ f(n + d) + Q₁ f(n + d − 1) + ⋯ + Q_d f(n) = 0` for all `n` (Stanley EC1, recurrence (4.2)),
  with no condition on `Q(0)` and no nontriviality hypothesis. The item above is the case
  `Q(0) = 1`, where the recurrence is `LinearRecurrence.ofMonic Q.reverse`.

Route: the coefficient of `x^{n+d}` in `Q · ∑ f(n)xⁿ` is the left side of the recurrence; the
coefficients of `xᵐ` for `m < d` form `P`. `Q.reverse` has degree `d` and leading coefficient
`Q(0) = 1`, and the coefficients of `LinearRecurrence.ofMonic` are `−Q.reverse.coeff i = −α_{d−i}`.

**Checks.**
- `Q = 1 − x − x²`, `f` the Fibonacci numbers `0, 1, 1, 2, 3, 5, …`: `Q · ∑ f(n)xⁿ = x`, and
  `Q.reverse = x² − x − 1`.
- `(1 + x)/(1 − 2x − x²) = 1 + 3x + 7x² + 17x³ + 41x⁴ + ⋯`, which solves
  `f(n + 2) = 2f(n + 1) + f(n)` from `n = 0` (Stanley EC1, Example 4.1.3, pp. 466–467); and
  `1/(1 − 2x)` gives `f(n) = 2ⁿ`.
- Negative control: `(1 + x)/(1 − 2x) = 1 + 3x + 6x² + 12x³ + ⋯` has `deg P = deg Q = 1`, and
  `f(1) − 2f(0) = 1 ≠ 0`: the recurrence holds only from `n = 1` on.
- Negative control for `Q(0) = 1`: over `ℚ`, `Q = 2 − x` has `Q.reverse = 2x − 1`, whose
  `LinearRecurrence.ofMonic` is `u(n + 1) = u(n)`, solved by `f ≡ 1`; but `(2 − x) ∑ xⁿ` has
  coefficients `2, 1, 1, 1, …` and is not a polynomial.
- Negative control: `(1 + x²)/(1 − x − x²)` has coefficients `1, 1, 3, 4, 7, …`, and
  `f(2) − f(1) − f(0) = 1 ≠ 0`, so the bound `deg P < deg Q` is needed.
- Negative control: over the zero ring every `f` solves every recurrence while no `P` has
  `deg P < deg Q = ⊥`; hence `Nontrivial R`.
- `Q = 1`: `d = 0`, the only solution is `f = 0`, and `P = 0`.

### 2.2 The closed form over a field of characteristic zero

*Needs:* Tau Ceti `LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`; 2.1;
ClassicalArithmeticCompletion 2.27.

- **Exponential polynomials.** Over a field `K` of characteristic `0`, if
  `Q = ∏ᵢ (1 − γᵢx)^{dᵢ}` with distinct nonzero `γᵢ` and `Q(0) = 1`, the conditions of 2.1 are
  equivalent to `f(n) = ∑ᵢ Pᵢ(n) γᵢⁿ` with `deg Pᵢ < dᵢ` (Stanley EC1, Theorem 4.1.1 (iii),
  p. 465). Prose corollary: `exists_mul_mk_eq_iff`, then Tau Ceti's closed form for the
  recurrence `ofMonic Q.reverse`, whose characteristic polynomial `Q.reverse` splits with roots
  `γᵢ` of multiplicity `dᵢ` and has nonzero constant term (ClassicalArithmeticCompletion 2.27).
  The case `K = ℂ` is ClassicalArithmeticCompletion 2.59.

**Checks.**
- `Q = (1 − x)²`: `f(n) = (a + bn) · 1ⁿ`; `n + 1` has `∑ (n + 1)xⁿ = 1/(1 − x)²`.

### 2.3 The polynomial case

*Needs:* Mathlib `fwdDiff_iter_eq_sum_shift`, `shift_eq_sum_fwdDiff_iter`,
`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`, `Polynomial.fwdDiff_iter_degree_eq_factorial`,
`PowerSeries.coeff_mul`.

- **Polynomial sequences** (`PowerSeries.exists_eq_eval_iff`). Over a field `K` of
  characteristic `0`, for `f : ℕ → K` and `d ≥ 0` the following are equivalent: `f(n) = p(n)`
  for a polynomial `p` of degree at most `d`; `(1 − x)^{d+1} ∑ f(n)xⁿ = P(x)` for a polynomial
  `P` of degree at most `d`; and `Δ^{d+1} f = 0` (Stanley EC1, Corollary 4.3.1, p. 472).
- **The numerator at 1** (`PowerSeries.eval_one_eq_factorial_mul_leadingCoeff`). If `p` has
  degree exactly `d` and `(1 − x)^{d+1} ∑ p(n)xⁿ = P`, then `P(1) = d! · lead p` (Stanley EC1,
  the remark after Corollary 4.3.1, p. 472).
- **Exact degree.** Hence, for `f` a polynomial of degree at most `d` and `P` its numerator of
  degree at most `d`, `f` has degree exactly `d` if and only if `P(1) ≠ 0` (Stanley EC1,
  Corollary 4.3.1, p. 472): if `deg f = e < d`, then `P = (1 − x)^{d−e} P_e` vanishes at `1`. A
  prose corollary.

Route: the second and third conditions agree over every commutative ring, since the coefficient
of `x^{n+d+1}` in `(1 − x)^{d+1} ∑ f(n)xⁿ` is `Δ^{d+1} f(n)`
(`fwdDiff_iter_eq_sum_shift`). The first implies the third since `Δ` lowers degree
(`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`); conversely `Δ^{d+1} f = 0` makes `f` its Newton
series `∑_{j ≤ d} C(n, j) Δ^j f(0)` (`shift_eq_sum_fwdDiff_iter`), a polynomial of degree at most
`d` in characteristic `0`. For `P(1)`: `P` has degree at most `d` by the above, so `P(1)` is the
sum of the coefficients of `P` up to `x^d`, which is the coefficient of `x^d` in
`(1 − x)^d ∑ p(n)xⁿ`, that is `Δ^d p(0)` (`fwdDiff_iter_eq_sum_shift`), and
`Polynomial.fwdDiff_iter_degree_eq_factorial` gives `Δ^d p = d! · lead p`.

**Checks.**
- `p = nʳ`: `P = 1, x, x + x², x + 4x² + x³, x + 11x² + 11x³ + x⁴` for `r = 0, …, 4` (Eulerian
  polynomials), with `P(1) = r!`.
- `p = 3n² − n + 5`: `P = 5 − 8x + 9x²`, `P(1) = 6 = 2! · 3`; `Δ²p = 6`, `Δ³p = 0`.
- `p = n(n − 1)/2`: `P = x²`, `P(1) = 1 = 2! · 1/2`.
- Negative control: `f(n) = 2ⁿ` gives `(1 − x)³ ∑ 2ⁿxⁿ` with coefficients
  `1, −1, 1, 1, 2, 4, 8, …`, not a polynomial.

### Dependencies

Layer 2 needs Mathlib, Tau Ceti's closed form for linear recurrences (2.2 only) and
ClassicalArithmeticCompletion 2.27.

## Layer 3: Unlabelled classes

### 3.1 Classes, sums and products

*Needs:* Mathlib `PowerSeries.mk`, `PowerSeries.coeff_mul`, `Nat.card`.

- **Definitions** (`CombinatorialClass`, `CombinatorialClass.count`,
  `CombinatorialClass.FiniteSizes`, `CombinatorialClass.ogf`, `CombinatorialClass.atom`,
  `CombinatorialClass.sum`, `CombinatorialClass.prod`). A class is a type `Carrier` with
  `size : Carrier → ℕ`; `count n` is the number of objects of size `n`; `FiniteSizes` says each
  size class is finite; `ogf R = ∑ count(n) xⁿ` over a semiring `R`; `atom` has one object, of
  size `1`; `sum` is the disjoint union and `prod` the Cartesian product with sizes added.
- **Sum and product rules** (`CombinatorialClass.ogf_sum_and_ogf_prod`). If `A` and `B` have
  finite sizes, so do `A + B` and `A × B`, and `(A + B)(x) = A(x) + B(x)`,
  `(A × B)(x) = A(x) B(x)` (Flajolet–Sedgewick, Theorem I.1, p. 27).

**Checks.**
- `atom.count = 0, 1, 0, 0, …`.
- `atom.ogf = x`.
- Negative control: `atom.count 0 = 0`, so `atom` is not the neutral class of one object of size
  `0`, whose series is `1`.
- `sum atom (two atoms)` has `3` objects of size `1`.
- `sum atom atom` has counts `0, 2, 0, 0, …`: the union is disjoint.
- Negative control: `sum atom atom` has no object of size `2`, while `prod atom atom` has one.
- `prod atom atom` has one object, of size `2`.
- `prod (two atoms) (one object of each size ≥ 1)` has counts `0, 0, 2, 2, 2, …`, the
  coefficients of `2x · x/(1 − x)`.
- Negative control: the product of `atom` with the empty class is empty, while their sum is
  `atom`.
- Negative control: with infinitely many objects of size `0`, `count 0 = 0` (`Nat.card` of an
  infinite type), so `count` alone does not detect infinite size classes; `FiniteSizes` does.

### 3.2 Sequences

*Needs:* 3.1.

- **Definition** (`CombinatorialClass.seq`). `SEQ(A)` is the class of finite lists of objects of
  `A`, the size of a list being the sum of the sizes of its entries.
- **The sequence construction** (`CombinatorialClass.ogf_seq`). If `A` has finite sizes and no
  object of size `0`, then `SEQ(A)` has finite sizes and `(1 − A(x)) · SEQ(A)(x) = 1`
  (Flajolet–Sedgewick, Theorem I.1, p. 27).
- **Sequences of fixed length.** The lists of length `k` form a class with series `A(x)^k`
  (Flajolet–Sedgewick, Theorem I.3, p. 84): the product rule iterated. A prose corollary.

**Checks.**
- `SEQ(atom)` has one object of each size; `SEQ(two atoms)` has `2ⁿ` (`1, 2, 4, 8, 16`).
- `SEQ(one object of each size ≥ 1)` counts compositions: `1, 1, 2, 4, 8, 16`, the coefficients
  of `1/(1 − x/(1 − x))`.
- Negative control: with one object of size `0`, `SEQ` has infinitely many objects of size `0`;
  the hypothesis `count 0 = 0` is needed.

### 3.3 Multisets and powersets

*Needs:* Mathlib `Nat.Partition.hasProd_genFun`, `Nat.multichoose`, `PowerSeries.exp`,
`PowerSeries.subst`, `PowerSeries.HasSubst.X_pow`, `PowerSeries.expand`; Tau Ceti
`PowerSeries.logOf_mul`, `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_one_sub_C_mul_X`,
`PowerSeries.hasProd_expand`, `PowerSeries.coeff_tprod_expand`; 3.1.

- **Definitions** (`CombinatorialClass.mset`, `CombinatorialClass.pset`,
  `PowerSeries.dilationSum`, `PowerSeries.polyaExponent`, `PowerSeries.signedPolyaExponent`).
  `MSET(A)` is the class of finite multisets and `PSET(A)` that of finite sets of objects, sized
  by the sum of sizes; the dilation sums are as in the Conventions.
- **Multisets, product form** (`CombinatorialClass.hasProd_ogf_mset`). Over a commutative
  semiring with a Hausdorff topology, if `A` has finite sizes and no object of size `0`, then
  `MSET(A)` has finite sizes and `MSET(A)(x) = ∏_{n ≥ 1} (1 − xⁿ)^{−Aₙ}`, the product converging
  coefficientwise, with the factor `(1 − xⁿ)^{−c}` written as `∑_j multichoose(c, j) x^{nj}`
  (Flajolet–Sedgewick, Theorem I.1, p. 27).
- **Multisets, exponential form** (`CombinatorialClass.ogf_mset`). Over a commutative
  `ℚ`-algebra, under the same hypotheses, `MSET(A)(x) = exp (∑_{k ≥ 1} A(xᵏ)/k)`
  (Flajolet–Sedgewick, Theorem I.1, p. 27).
- **Powersets, product form** (`CombinatorialClass.hasProd_ogf_pset`). Over a commutative
  semiring with a Hausdorff topology, under the same hypotheses, `PSET(A)` has finite sizes and
  `PSET(A)(x) = ∏_{n ≥ 1} (1 + xⁿ)^{Aₙ}` (Flajolet–Sedgewick, Theorem I.1, p. 27).
- **Powersets, exponential form** (`CombinatorialClass.ogf_pset`). Over a commutative
  `ℚ`-algebra, under the same hypotheses, `PSET(A)(x) = exp (∑_{k ≥ 1} (−1)^{k−1} A(xᵏ)/k)`
  (Flajolet–Sedgewick, Theorem I.1, p. 27).

Route: a multiset of objects of `A` is a choice, for each size `n` and each of the `Aₙ` objects
of that size, of a multiplicity; this is Mathlib's `Nat.Partition.hasProd_genFun` with
`f(i, c)` the number `Nat.multichoose` of multisets of `c` objects from `Aᵢ`, and similarly for
sets with binomial coefficients. The exponential forms follow from the finite products by
`PowerSeries.logOf_mul`, by induction on the number of factors (every factor has constant
coefficient `1`), and `PowerSeries.subst_exp_logOf`: `log (1/(1 − x)) = ∑ xᵏ/k` and
`log (1 + x) = ∑ (−1)^{k−1} xᵏ/k` by `PowerSeries.logOf_one_sub_C_mul_X` (with `c = 1` and
`c = −1`), then substitution of `xⁿ` (`PowerSeries.HasSubst.X_pow`); the truncations of order `N`
involve only sizes `≤ N`. Tau Ceti's `PowerSeries.hasProd_expand` and
`PowerSeries.coeff_tprod_expand` (over a commutative ring, the convergence and the coefficients
of an infinite product of factors `f_c(x^{m_c})` with constant coefficient `1`) can serve for
the convergence of the product forms, with the factors written as `PowerSeries.expand`.

**Checks.**
- `dilationSum 1 x = x/(1 − x)`; `dilationSum (1/k) x` has coefficients `1/n` for `n ≥ 1`;
  `dilationSum 1 x²` has coefficients `1` at even `n ≥ 2` and `0` elsewhere.
- Negative control: `dilationSum 1 1 = 0`: the constant coefficient of `f` is ignored, not
  summed as `∑ w(k)`.
- `exp (polyaExponent x) = 1/(1 − x)` and `exp (polyaExponent 2x) = ∑ (n + 1)xⁿ`, the multisets
  of one and of two atoms; negative control: `exp(2x)` has coefficient `2` at `x²`, not `3`.
- `exp (signedPolyaExponent x) = 1 + x` and `exp (signedPolyaExponent 2x) = (1 + x)²`; negative
  control: the unsigned exponent gives `1/(1 − x)`, which has coefficient `1` at `x²`.
- `MSET(one object of each size ≥ 1)` counts partitions: `1, 1, 2, 3, 5, 7, 11, 15, 22`, both by
  enumeration and from both forms.
- `PSET` of the same class counts partitions into distinct parts: `1, 1, 1, 2, 2, 3, 4, 5, 6`;
  negative control: at size `4` there are `5` multisets but `2` sets.
- The factor `∑_j multichoose(c, j) x^{nj}` at `n = 1` is `1, c, c(c + 1)/2, …`, the
  coefficients of `(1 − x)^{−c}`, for `c = 0, …, 3`; for the class with counts `0, 1, 2, 1`, the
  product of the factors and the exponential form agree through size `8`.

### 3.4 Unordered pairs

*Needs:* Mathlib `Sym2`, `PowerSeries.HasSubst.X_pow`; 3.1.

- **Definition** (`CombinatorialClass.sym2`). `MSET₂(A)` is the class of unordered pairs
  `Sym2 A.Carrier`, repetition allowed, sized by the sum of sizes.
- **Unordered pairs** (`CombinatorialClass.two_mul_ogf_sym2`). If `A` has finite sizes, so does
  `MSET₂(A)`, and `2 · MSET₂(A)(x) = A(x)² + A(x²)` over every commutative ring
  (Flajolet–Sedgewick, the display for `MSET₂` on p. 83, before Theorem I.3, and Note I.44, (76),
  p. 72).

Route: ordered pairs `(a, b)` map two-to-one onto unordered pairs with `a ≠ b` and one-to-one
onto the diagonal, which has series `A(x²)`.

**Checks.**
- `MSET₂(atom)` has one object, of size `2`.
- `MSET₂(two atoms)` has `3` objects of size `2`; negative control: ordered pairs give `4` and
  pairs of distinct objects `1`.
- `MSET₂(one object of each size ≥ 1)` has counts `0, 0, 1, 1, 2, 2, 3, 3, 4`, equal to
  `(A² + A(x²))/2` coefficientwise.

### 3.5 Cycles and necklaces

*Needs:* Mathlib `Cycle`, `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`,
`Nat.sum_totient`, `PowerSeries.logOf`; 3.1–3.3.

- **Definition** (`CombinatorialClass.cyc`). `CYC(A)` is the class of nonempty cycles
  `Cycle A.Carrier` (lists up to rotation), sized by the sum of sizes.
- **Necklaces** (`card_cycle_length_mul`). For every `k` and `n`, `n` times the number of
  cycles of length `n` over `Fin k` is `∑_{d ∣ n} φ(d) k^{n/d}` (Flajolet–Sedgewick, (64)–(65),
  p. 64, stated for `k = 2`, with `2` replaced by `m` for an `m`-ary alphabet on the same page).
- **The cycle construction** (`CombinatorialClass.ogf_cyc`). Over a commutative `ℚ`-algebra, if
  `A` has finite sizes and no object of size `0`, then `CYC(A)` has finite sizes and
  `CYC(A)(x) = ∑_{k ≥ 1} (φ(k)/k) log (1/(1 − A(xᵏ)))`, written as
  `dilationSum (φ(k)/k) (−logOf (1 − A(x)))` (Flajolet–Sedgewick, Theorem I.1, p. 27).

Route: the rotation group `ZMod n` acts on lists of length `n`; Burnside's lemma
(`MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`) counts the orbits, and the rotation
by `j` fixes exactly the lists of period `gcd(j, n)`, of which there are `k^{gcd(j, n)}`; group
the `j` by `n/gcd(j, n) = d`, of which there are `φ(d)`. For a weighted alphabet, the same count
with the weight of a list of period `n/d` being the `d`-th power of the weight of its period
gives the cycle construction coefficientwise.

**Checks.**
- `CYC(atom)` has one object of each size `n ≥ 1`.
- Binary necklaces: `CYC(two atoms)` has counts `2, 3, 4, 6, 8, 14, 20, 36` for `n = 1, …, 8`,
  by enumeration and by the formula.
- Ternary necklaces: `3, 6, 11, 24, 51, 130, 315` for `n = 1, …, 7`.
- `CYC(one object of each size ≥ 1)` has counts `1, 2, 3, 5, 7, 13, 19, 35` for `n = 1, …, 8`.
- Negative control: the weights `1/k` in place of `φ(k)/k` give `10/3` at `n = 3` for two atoms.
- Negative control: the exponent `d` in place of `n/d` gives `18` instead of `12` at `n = 3`,
  `k = 2`.
- `k = 0`: no cycles of length `n ≥ 1`, and the right side vanishes; `n = 0`: both sides are `0`.

### Dependencies

Layer 3 needs Mathlib and Tau Ceti's power-series logarithm; Tau Ceti's infinite products of
expanded series are possible route tools in 3.3.

## Layer 4: Labelled classes

### 4.1 Labelled classes, sums and products

*Needs:*
[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)
1.1 (the exponential generating function); 1.2.

- **Definitions** (`LabelledClass`, `LabelledClass.count`, `LabelledClass.FiniteSizes`,
  `LabelledClass.egf`, `LabelledClass.sum`, `LabelledClass.prod`). A labelled class is a family
  `obj : ℕ → Type` of objects on the label sets `Fin n`; `count n = Nat.card (obj n)`;
  `egf R = egf count`. The labelled product on `Fin n` chooses a subset `S` of the labels, an
  object of `A` on `#S` labels and one of `B` on the `n − #S` others.
- **Sum and labelled product rules** (`LabelledClass.egf_sum_and_egf_prod`). If `A` and `B` have
  finite sizes, so do `A + B` and `A ⋆ B`, and `(A + B)(x) = A(x) + B(x)` and
  `(A ⋆ B)(x) = A(x) B(x)` for exponential generating functions (Flajolet–Sedgewick, Theorem II.1,
  pp. 103–104; Stanley EC2, Proposition 5.1.1, pp. 1–2).

Route: `(A ⋆ B).count n = ∑_k C(n, k) A_k B_{n−k}`, then `egf_mul_egf`.

**Checks.**
- With `Z` the class of one object on one label, `Z.count = 0, 1, 0, 0, …`.
- `Z.egf = x`.
- With `U` the class of one object on every nonempty label set, `U.egf = eˣ − 1`.
- Negative control: a class with infinitely many objects on `Fin 1` has `count 1 = 0` and is not
  `FiniteSizes`.
- `(Z ⋆ Z).count 2 = 2`.
- Negative control: the unlabelled product `Z × Z` has `1` object of size `2`.
- `(U ⋆ U).count` is
  `0, 0, 2, 6, 14, 30, 62`, the coefficients of `(eˣ − 1)²`.
- `(Z + U).count = 0, 2, 1, 1, …`.
- `(Z + Z).count = 0, 2, 0, 0, …`.
- Negative control: `(Z + Z).count 2 = 0`, while `(Z ⋆ Z).count 2 = 2`.

### 4.2 Labelled sequences

*Needs:* 4.1.

- **Definition** (`LabelledClass.seq`). An object of `SEQ(A)` on `Fin n` is a surjection
  `Fin n → Fin k` for some `k` (an ordered partition into `k` nonempty blocks) with an object of
  `A` on each block.
- **The labelled sequence construction** (`LabelledClass.egf_seq`). If `A` has finite sizes and
  no object on the empty label set, then `SEQ(A)` has finite sizes and
  `(1 − A(x)) · SEQ(A)(x) = 1` (Flajolet–Sedgewick, Theorem II.1, pp. 103–104).

**Checks.**
- `SEQ(Z).count n = n!`.
- `SEQ(U)` counts ordered set partitions: `1, 1, 3, 13, 75, 541, 4683`,
  the coefficients of `1/(2 − eˣ)`.
- Negative control: for `A = 1 + Z` (one object on `0` labels, one on `1`), the blocks are
  nonempty, so `SEQ(A).count n = n!`, while `1 − A(x) = −x` has no inverse; the hypothesis on
  `A₀` is needed.

### 4.3 Labelled sets

*Needs:* ExponentialFormulaAndLabelledStructures 1.1 (the block-product sum and the exponential
formula); 4.1.

- **Definition** (`LabelledClass.set`). An object of `SET(A)` on `Fin n` is a set partition of
  `Fin n` with an object of `A` on each block.
- **Counted by block products** (`LabelledClass.count_set`). If `A` has finite sizes, so does
  `SET(A)`, and `SET(A).count n = blockProductSum A.count n` (Flajolet–Sedgewick, Theorem II.1,
  pp. 103–104).
- **The labelled set construction** (`LabelledClass.egf_set`). If `A` has finite sizes and no
  object on the empty label set, then `SET(A)` has finite sizes and `SET(A)(x) = exp A(x)`
  (Flajolet–Sedgewick, Theorem II.1, pp. 103–104).
- **Sets of `k` components.** Under the same hypotheses, the objects whose partition has `k`
  blocks have series `A(x)^k/k!` (the construction SETₖ): the `k`-block form of the exponential
  formula of ExponentialFormulaAndLabelledStructures 1.1 with `c = A.count`. A prose corollary.

Route for `egf_set`: `count_set`, then the exponential formula of
ExponentialFormulaAndLabelledStructures 1.1 with `c = A.count`, whose hypothesis `c(0) = 0` is
the hypothesis on `A₀`.

**Checks.**
- `SET(U)` counts set partitions: Bell numbers `1, 1, 2, 5, 15, 52, 203`, the coefficients of
  `exp (eˣ − 1)`.
- `SET(Z).count n = 1` for every `n`, `n = 0` included.
- Negative control: with sets of blocks replaced by sequences of blocks, `Z` gives `n!` instead
  of `1`.
- For the class with counts `0, 1, 2, 1, 3, 0, 5, 2`, `SET` has counts
  `1, 1, 3, 8, 32, 126, 621, 3125` for `n = 0, …, 7`, by enumeration and from `exp A(x)`.
- Negative control: `A = 1 + Z` has `SET(A).count n = 1` for every `n`, as for `Z`, since blocks
  are nonempty, while `exp (1 + x)` has constant coefficient `e`; the hypothesis on `A₀` is
  needed.

### 4.4 Labelled cycles

*Needs:* ExponentialFormulaAndLabelledStructures 1.1 (the `k`-block form); Mathlib
`PowerSeries.logOf_eq`, `PowerSeries.coeff_log`, `PowerSeries.coeff_subst'`,
`Equiv.Perm.card_of_cycleType_singleton`, `Equiv.Perm.isCycle_iff_exists_isCycleOn`,
`Equiv.Perm.IsCycle.cycleType`, `Equiv.Perm.card_cycleType_eq_one`,
`Equiv.Perm.sum_cycleType`; 4.3.

- **Definition** (`LabelledClass.cyc`). An object of `CYC(A)` on `Fin n` is a set partition of
  `Fin n` into at least one block, a cyclic order of its blocks (a permutation of the blocks that
  is one cycle), and an object of `A` on each block.
- **The labelled cycle construction** (`LabelledClass.egf_cyc`). If `A` has finite sizes and no
  object on the empty label set, then `CYC(A)` has finite sizes and
  `CYC(A)(x) = log (1/(1 − A(x)))`, that is `−logOf (1 − A(x))` (Flajolet–Sedgewick,
  Theorem II.1, pp. 103–104).
- **Cycles of `k` components** have series `A(x)^k/k` (the construction CYCₖ): a partition
  into `k` blocks carries `(k − 1)!` cyclic orders, and the partitions with `k` blocks have
  series `A(x)^k/k!` by the `k`-block form of the exponential formula of
  ExponentialFormulaAndLabelledStructures 1.1, as in 4.3. A prose corollary.

Route for `egf_cyc`: sum the series of cycles of `k` components over `k ≥ 1`; finiteness in each
size holds since only `k ≤ n` contributes in size `n`. By Mathlib's `PowerSeries.logOf_eq`,
`−logOf (1 − A) = −(log).subst (−A)`, and `PowerSeries.coeff_log` with
`PowerSeries.coeff_subst'` expands it as `∑_{k ≥ 1} A(x)^k/k`, a finite sum in each coefficient
since `A` has constant coefficient `0`.

Route for the `(k − 1)!` cyclic orders on the `k` blocks of a partition: for `k = 1` the
identity is the only permutation and it is a cycle on `Set.univ`, so there is `1 = 0!` cyclic
order. For `k ≥ 2` a permutation `σ` of the `k` blocks is a cycle on `Set.univ` if and only if
its cycle type is `{k}`: (⇒) `σ` is a cycle by `Equiv.Perm.isCycle_iff_exists_isCycleOn`, it
moves every block, and `Equiv.Perm.IsCycle.cycleType` gives the cycle type `{k}`; (⇐) the cycle
type has one element, so `σ` is a cycle (`Equiv.Perm.card_cycleType_eq_one`), and its support has
`k` elements (`Equiv.Perm.sum_cycleType`), so it is all of the blocks. Mathlib's
`Equiv.Perm.card_of_cycleType_singleton` with `n = k` counts these permutations as
`(k − 1)! · C(k, k) = (k − 1)!`.

**Checks.**
- `CYC(Z).count n = (n − 1)!` for `n ≥ 1` (cyclic permutations) and `0` for `n = 0`.
- `CYC(U)` has counts `0, 1, 2, 6, 26, 150, 1082`, the coefficients of `log (1/(2 − eˣ))`.
- Negative control: counting sequences of blocks instead of cycles gives `n!` for `Z`.

### 4.5 The compositional formula

*Needs:* ExponentialFormulaAndLabelledStructures 1.1.

- **Composition.** For `f, g` with `g(0) = 0`, the sequence
  `h(n) = ∑_π f(#π) ∏_{B ∈ π} g(#B)` has `egf h = (egf f).subst (egf g)` (Stanley EC2,
  Theorem 5.1.4, p. 3, there with the roles of `f` and `g` exchanged and normalised by
  `h(0) = 1` and the value `1` of the outer function at `0`; the form here allows any value
  `f(0) = h(0)`). Prose corollary: the `k`-block form of the exponential formula of
  ExponentialFormulaAndLabelledStructures 1.1 gives `n! [xⁿ] f(k) G(x)^k/k!` for the partitions
  with `k` blocks; sum over `k`.

**Checks.**
- `f ≡ 1`, `g ≡ 1` on positive sizes: Bell numbers, `exp (eˣ − 1)`.
- `f(k) = (k − 1)!` for `k ≥ 1`, `f(0) = 0`, `g ≡ 1` on positive sizes: `0, 1, 2, 6, 26, 150, 1082`,
  the counts of `CYC(U)` of 4.4.

### Dependencies

Layer 4 needs ExponentialFormulaAndLabelledStructures 1.1, Mathlib's power-series logarithm
(4.4) and Layer 1 (1.2).

## Layer 5: Unlabelled trees

### 5.1 Tree classes

*Needs:* Mathlib `SimpleGraph.IsTree`, `SimpleGraph.Iso`, `Sym2.map`; 3.1.

- **Definitions** (`RootedTreeRel`, `FreeTreeRel`, `EdgeRootedTreeRel`, `ArcRootedTreeRel`,
  `rootedTrees`, `freeTrees`, `edgeRootedTrees`, `arcRootedTrees`). The four classes have, in
  size `n`, the trees on `Fin n` with a root, with nothing, with a distinguished edge and with a
  distinguished oriented edge, up to isomorphism of trees preserving the distinguished element.

**Checks.**
The counts below for `n = 1, …, 7` come from an enumeration of all labelled trees by Prüfer
codes, classified by canonical forms.
- Rooted trees (`RootedTreeRel`): `1, 1, 2, 4, 9, 20, 48`.
- Free trees (`FreeTreeRel`): `1, 1, 1, 2, 3, 6, 11`.
- Edge-rooted trees (`EdgeRootedTreeRel`): `0, 1, 1, 3, 6, 16, 37`.
- Arc-rooted trees (`ArcRootedTreeRel`): `0, 1, 2, 5, 12, 30, 74`.
- There is no tree of size `0` in any class.
- Negative control: without the quotient, labelled rooted trees number `n^{n−1}`: `1, 2, 9, 64`
  for `n = 1, …, 4`.
- Negative control: without the quotient, labelled free trees number `n^{n−2}`: `1, 1, 3, 16`
  for `n = 1, …, 4`.
- Negative control: counting the edges of each free tree without identifying edges related by an
  automorphism gives `(n − 1) · freeTrees.count n = 0, 1, 2, 6, 12` for `n = 1, …, 5`, against
  `0, 1, 1, 3, 6` edge-rooted trees.
- Negative control: on the one-edge tree the two orientations are identified, so
  `arcRootedTrees.count 2 = 1`, not `2`.

### 5.2 Pólya's equation

*Needs:* 3.1, 3.3 (`ogf_mset`); RungeKuttaOrderTheoryAndBSeries 2.3 (Checks and the prose
corollary).

- **Pólya's equation** (`ogf_rootedTrees`). The rooted trees have finite sizes, and over every
  commutative `ℚ`-algebra `T(x) = x exp (∑_{k ≥ 1} T(xᵏ)/k)` (Flajolet–Sedgewick, (73), p. 71;
  Bergeron–Labelle–Leroux, §4.1, (3b), p. 278).
- **Product form and Butcher trees.** `T(x) = x ∏_{n ≥ 1} (1 − xⁿ)^{−Tₙ}` (`hasProd_ogf_mset`),
  and `rootedTrees.count n` is the number `θ_n` of Butcher trees of order `n` of
  [RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md) 2.3: both
  sequences satisfy the product form, which determines the coefficient of `x^{n+1}` from those
  of lower order. A prose corollary.

Route: removing the root of a rooted tree on `Fin (n + 1)` leaves a forest of rooted trees,
rooted at the neighbours of the root; up to isomorphism this is a bijection between
`rootedTrees` of size `n + 1` and `MSET(rootedTrees)` of size `n`, so the class is isomorphic to
`atom × MSET(rootedTrees)` (Flajolet–Sedgewick, (73), p. 71), and 3.1 and 3.3 apply.

**Checks.**
- The equation gives `1, 1, 2, 4, 9, 20, 48, 115, 286, 719, 1842, 4766, 12486, 32973` for
  `n = 1, …, 14` (Bergeron–Labelle–Leroux, §4.1, p. 279), equal to `θ_1, …, θ_10` of
  RungeKuttaOrderTheoryAndBSeries 2.3.
- Negative control: the labelled equation `T = x exp T` gives `n! [xⁿ] T = n^{n−1}`, that is
  `1, 2, 9, 64, 625` for `n = 1, …, 5`.

### 5.3 The dissymmetry theorem

*Needs:* 5.1.

- **Dissymmetry** (`count_rootedTrees_add_count_edgeRootedTrees`). For every `n`, the rooted and
  edge-rooted trees of size `n` together are as many as the free and arc-rooted trees of size
  `n` (Bergeron–Labelle–Leroux, §4.1, Theorem 1, (7), p. 280; Flajolet–Sedgewick, Note VII.26,
  (59), pp. 481–482).

Route: point every tree canonically at its centre, a vertex or an edge (Bergeron–Labelle–Leroux,
p. 280). A tree pointed at a vertex or an edge other than the centre corresponds to a tree with
an oriented edge: for a vertex `s`, the edge from `s` to its neighbour towards the centre
(oriented towards the centre; when the centre is an edge and `s` is one of its endpoints, this
is the central edge oriented from `s` to the other endpoint, so both orientations of the central
edge arise here, Bergeron–Labelle–Leroux, p. 280, first case); for an edge, the edge oriented
away from the centre, from its endpoint nearer the centre (Bergeron–Labelle–Leroux, p. 280,
second case). Every oriented edge other than the two orientations of a central edge points
either towards or away from the centre, so the two maps together are a bijection; both are
compatible with isomorphisms, since the centre is.

**Checks.**
- Both sides are `1, 2, 3, 7, 15, 36, 85` for `n = 1, …, 7`.
- Negative control: at `n = 2` the four classes have one object each; omitting the edge-rooted
  trees gives `1` against `2`, and omitting the arc-rooted trees gives `2` against `1`.

### 5.4 Otter's formula

*Needs:* 3.1, 3.4, 5.1, 5.3.

- **Otter's formula** (`two_mul_ogf_freeTrees`). The free trees have finite sizes and, over
  every commutative ring, `2 t(x) = 2 T(x) − T(x)² + T(x²)` (Flajolet–Sedgewick, (57), p. 481;
  Bergeron–Labelle–Leroux, §4.1, (5), p. 279).

Route: cutting the distinguished edge identifies `arcRootedTrees` with `rootedTrees × rootedTrees`
and `edgeRootedTrees` with `MSET₂(rootedTrees)`, both as classes; so their series are `T²` and
`(T² + T(x²))/2` by 3.1 and 3.4, and 5.3 gives `t = T + (T² + T(x²))/2 − T²`.

**Checks.**
- `t = 1, 1, 1, 2, 3, 6, 11, 23, 47, 106, 235, 551, 1301, 3159` for `n = 1, …, 14`
  (Bergeron–Labelle–Leroux, §4.1, p. 279), the first seven by enumeration.
- `arcRootedTrees` has series `T²` and `2 · edgeRootedTrees` has series `T² + T(x²)` through
  `n = 7`.
- Negative control: dropping `T(x²)` gives `1/2` at `n = 2`.

### Dependencies

Layer 5 needs Layer 3 and Mathlib's trees; the prose corollary of 5.2 uses
RungeKuttaOrderTheoryAndBSeries 2.3.

## Layer 6: Catalan families and Narayana numbers

### 6.1 Triangulations

*Needs:* Mathlib `catalan`, `catalan_succ`.

- **Definitions** (`Polygon.IsDiagonal`, `Polygon.Crosses`, `Polygon.IsTriangulation`). The
  vertices of the convex `N`-gon are `0, …, N − 1` in cyclic order; a diagonal is a pair `i < j`
  with `j ≥ i + 2` and `(i, j) ≠ (0, N − 1)`; two diagonals cross when their endpoints
  interleave; a triangulation is a maximal set of pairwise noncrossing diagonals.
- **Triangulations** (`card_triangulations`). The convex `(n + 2)`-gon has `C_n` triangulations
  (Stanley, Catalan Numbers, Theorem 1.5.1, p. 8, and item 1, p. 15).

Route: the side `(0, N − 1)` lies in exactly one triangle, with third vertex `k`; the diagonals
on either side form triangulations of a `(k + 1)`-gon and an `(N − k)`-gon, which gives the
recurrence `catalan_succ`.

**Checks.**
- `N = 2, …, 10`: `1, 1, 2, 5, 14, 42, 132, 429, 1430` triangulations, each with `N − 3`
  diagonals for `N ≥ 3`.
- `Polygon.IsDiagonal`: the `N`-gon has `N(N − 3)/2` diagonals for `N ≥ 3`; those of the
  pentagon are `(0, 2), (0, 3), (1, 3), (1, 4), (2, 4)`.
- `Polygon.IsDiagonal`: the side `(0, 1)` is not a diagonal.
- Negative control: admitting the side `(0, N − 1)` gives `6` diagonals at `N = 5` instead of
  `5`.
- `Polygon.Crosses`: in the pentagon, `(0, 2)` and `(1, 3)` cross.
- `Polygon.Crosses`: `(0, 2)` and `(0, 3)` share an endpoint and do not cross.
- Negative control: in the hexagon, the nested diagonals `(0, 4)` and `(1, 3)` do not cross,
  although their intervals `[0, 4]` and `[1, 3]` overlap.
- Negative control: without maximality, the noncrossing sets of diagonals number
  `1, 1, 3, 11, 45, 197` for `N = 2, …, 7`.

### 6.2 Pattern avoidance

*Needs:* Mathlib `catalan_succ`.

- **Definition** (`Equiv.Perm.ContainsPattern`). `σ ∈ S_n` contains `π ∈ S_k` if some
  increasing `f : Fin k ↪o Fin n` has `σ(f i) < σ(f j) ↔ π(i) < π(j)` for all `i, j`.
- **231-avoiding permutations** (`card_avoids_231`). The permutations of `Fin n` avoiding `231`
  number `C_n` (Stanley, Catalan Numbers, item 116, p. 37, which counts the `312`-avoiders,
  with the bijection to the `231`-avoiders in the solution on p. 79).
- **The other patterns of length 3.** Avoiding `132`, `213` or `312` is also counted by `C_n`
  (for `312`, Stanley, Catalan Numbers, item 116, p. 37): reversal, complement and inversion act on
  patterns and permutations compatibly with containment, and carry `231` to these. A prose
  corollary.

Route: write a `231`-avoider of `Fin (n + 1)` as `α n β` with the maximum at position `k`; every
entry of `α` is smaller than every entry of `β`, and `α`, `β` avoid `231`, which gives
`catalan_succ`.

**Checks.**
- `1, 1, 2, 5, 14, 42, 132, 429` avoiders of `231` for `n = 0, …, 7`, and the same for `132`,
  `213`, `312`, `123` and `321`.
- `finRotate 3` contains itself, the identity of `Fin 3` avoids it, and `2 4 1 3` contains it.
- Negative control: avoiding `231` only as a consecutive pattern gives `16` at `n = 4`.
- For `n < k` every permutation avoids every pattern of length `k`.
- Negative control: the length-4 pattern `1342` is avoided by `23` permutations of `Fin 4`.

### 6.3 Standard Young tableaux of shape (n, n)

*Needs:* Tau Ceti `TauCeti.standardCount`, `TauCeti.standardCount_mul_prod_hookLength`,
`YoungDiagram.hookLength`; Mathlib `YoungDiagram`.

- **Definition** (`YoungDiagram.rect`). The rectangular Young diagram `YoungDiagram.rect d m` with
  `d` rows of length `m`, whose cells are the pairs `(i, j)` with `i < d` and `j < m` (row index
  first, as in Mathlib's `YoungDiagram`). It is Mathlib's `YoungDiagram.ofRowLens` of the list of
  `d` copies of `m`; the separate definition avoids the sortedness proof that `ofRowLens` takes.
- **Tableaux of shape `(n, n)`** (`standardCount_rect_two`). The standard Young tableaux of the
  two-row rectangle `YoungDiagram.rect 2 n` number `C_n` (Stanley, Catalan Numbers, item 168,
  p. 44).

Route: the hook lengths of `(n, n)` are `n + 1, …, 2` in the first row and `n, …, 1` in the
second, so the hook-length formula gives `(2n)!/((n + 1)! n!) = C_n`.

**Checks.**
- `YoungDiagram.rect d m` has `d · m` cells, and its row lengths are `m` for the rows `i < d`
  and `0` below.
- `YoungDiagram.rect 0 m` and `YoungDiagram.rect d 0` are the empty diagram.
- `YoungDiagram.rect d m` equals `YoungDiagram.ofRowLens` of the list of `d` copies of `m`,
  which is sorted in decreasing order.
- `YoungDiagram.rect 2 3` has row lengths `3, 3` and `YoungDiagram.rect 3 2` has row lengths
  `2, 2, 2`.
- Negative control: cells `(i, j)` with `i ≤ d` and `j ≤ m` would give `(d + 1)(m + 1)` cells,
  `12` instead of `6` for `YoungDiagram.rect 2 3`.
- `1, 1, 2, 5, 14, 42, 132, 429, 1430` for `n = 0, …, 8`, by the hook-length formula and,
  through `n = 6`, by enumeration.
- Negative control: the square `rect n n` gives `42` at `n = 3`.
- The shape `(n, n − 1)` gives `C_n` as well (`1, 2, 5, 14` for `n = 1, …, 4`): removing the
  cell containing `2n` is a bijection.

### 6.4 Narayana numbers and peaks

*Needs:* Mathlib `DyckWord`, `DyckWord.card_dyckWord_semilength_eq_catalan`; Tau Ceti
`TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq` (Checks).

- **Definitions** (`narayana`, `DyckWord.numPeaks`). `narayana` as in the Conventions; the peaks
  of a Dyck word (`DyckWord.numPeaks`) are its factors `U D`.
- **Narayana numbers count peaks** (`card_dyckWord_numPeaks`). For all `n, k`, the Dyck words of
  semilength `n` with `k` peaks number `narayana n k`, and `n · narayana n k = C(n, k) C(n, k − 1)`
  for `k ≥ 1` (Stanley, Catalan Numbers, A46(a), pp. 124–125).
- **Generating function** (`narayana_genFun`). With `G(x, t) = ∑_{n, k} narayana n k · xⁿ tᵏ`
  in `ℤ[t][[x]]` and `F = G − 1`, `x F² + (x t + x − 1) F + x t = 0` (Stanley, Catalan Numbers,
  A46(b), (4.16), p. 125).
- **Sum and symmetry.** `∑_k narayana n k = C_n` (by `card_dyckWord_numPeaks` and Mathlib's
  count of Dyck words) and `narayana n k = narayana n (n + 1 − k)` for `1 ≤ k ≤ n` (from the
  closed form). Prose corollaries.

Route: a nonempty Dyck word is `U w₁ D w₂` (first return); its peaks are those of `w₁` and `w₂`,
plus one if `w₁` is empty. This gives the quadratic for `F`, whose coefficients are determined
recursively; the closed form follows by Lagrange inversion or by checking that
`C(n, k) C(n, k − 1)/n` satisfies the same recurrence.

**Checks.**
- Rows `n = 1, …, 5` for `k = 1, …, n`: `1`; `1, 1`; `1, 3, 1`; `1, 6, 6, 1`;
  `1, 10, 20, 10, 1`, by enumeration of Dyck words through `n = 7` and from the closed form.
- `narayana 0 0 = 1` (the empty word has no peak) and `narayana n 0 = 0` for `n ≥ 1`.
- Negative control: the formula `C(n, k) C(n, k − 1)/n` with truncated subtraction gives `1` at
  `(n, k) = (1, 0)` instead of `0`.
- `DyckWord.numPeaks`: `U D` has `1` peak.
- `DyckWord.numPeaks`: `U U D D` has `1` peak.
- `DyckWord.numPeaks`: `U D U D` has `2` peaks.
- Negative control: `U D U D` has `1` valley `D U`, so counting the factors `D U` instead of
  `U D` gives `1`, not `2`.
- Negative control: valleys have distribution `1, 6, 6, 1` at `n = 4` for `k = 0, …, 3`, shifted
  by one from the peaks.
- The quadratic vanishes through `x⁹`; negative control: the constant term `x` instead of `x t`
  leaves `1 − t` at `x¹`.
- `n · #{noncrossing partitions of Fin n with j + 1 blocks} = C(n, j + 1) C(n, j)`
  (`TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq`) equals `n · narayana n (j + 1)`:
  `4, 24, 24, 4` at `n = 4`.

### Dependencies

Layer 6 needs Mathlib's Catalan numbers and Dyck words and Tau Ceti's hook-length formula.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every target above. `Suggested.lean` states the
headlines that carry a Lean name, each with every conclusion the README attaches to it; it is not
an exhaustive acceptance test, and the other headlines are targets of the same standing, stated
in prose: the exponential form of binomial inversion (1.2), the classification of permutations
by fixed points (1.3), the dual form of Möbius inversion (1.4), arithmetic Möbius inversion on
the divisor poset (1.5), the quotient form over a field (2.1), the closed form over a field of
characteristic `0` (2.2), the exact-degree criterion `P(1) ≠ 0` (2.3), sequences of fixed length
(3.2), the constructions SETₖ and CYCₖ (4.3, 4.4), the compositional formula (4.5), the product
form and the agreement with Butcher trees (5.2), the other patterns of length `3` (6.2), and the
sum and symmetry of the Narayana numbers (6.4).

Owned here:
- subset and binomial inversion, the product of exponential generating functions, Möbius inversion
  with finite principal ideals without assuming a bottom element, and the decidability, the
  intervals and the Möbius function of the divisor poset, on Tau Ceti's type;
- rational generating functions over a commutative ring and the polynomial case with the value
  `P(1)`;
- unlabelled classes with `SEQ`, `MSET`, `PSET`, `MSET₂` and `CYC`, the dilation sums, and the
  necklace count;
- labelled classes with the labelled product, `SEQ`, `SET` (as block products and in exponential
  form) and `CYC`;
- the four classes of unlabelled trees, Pólya's equation in exponential form, the dissymmetry
  theorem and Otter's formula;
- triangulations, pattern containment and `231`-avoidance, the rectangular Young diagram and the
  tableaux of shape `(n, n)`, and the Narayana numbers with peaks and their generating function.

Consumed, not restated:
- Tau Ceti's `TauCeti.RamificationIndex`, the positive integers ordered by divisibility with
  their partial order and bottom element, which
  [FormalLaurentPuiseux](../FormalLaurentPuiseux/README.md) (Conventions, item 9) uses as its
  ramification indices. Section 1.5 states its targets on that type and defines no other.
- [ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)
  1.1 (the exponential formula, `c(0) = 0`, in full and in the `k`-block form) for 4.3, 4.4 and
  4.5. It owns set partitions, Stirling and Bell numbers,
  labelled graph classes and permutations with restricted cycle lengths (2.3); the derangement
  case of 2.3, the series `(1 − x) · egf D = e^{−x}`, is only a Check of 1.3 here.
- [PoissonApproximation](../PoissonApproximation/README.md) 4.2 (permutations with `j` fixed
  points) for 1.3.
- [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.27 (the
  recurrence of a polynomial) and 2.59 (Stanley's Theorem 4.1.1 over `ℂ`, conditions (i)–(iii)).
  Section 2.1 here is (i) ⇔ (ii) over every nontrivial commutative ring and contains the
  equivalence (i) ⇔ (ii) of 2.59 as its case `R = ℂ`; ClassicalArithmeticCompletion owns that
  case together with (iii) over `ℂ`, and 2.1 adds only the generality of the ring (with `d = 0`
  allowed). Section 2.2 is (iii) over every field of characteristic `0`, a prose corollary.
  ClassicalArithmeticCompletion 2.26 owns the rationality predicate over a field (`f · Q = P`
  with `Q(0) ≠ 0`, no degree bound); the quotient form of 2.1 is that predicate with `Q(0) = 1`
  and the bound `deg P < deg Q`, and its route does not use 2.26.
- [RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md) 2.3 (Butcher
  trees, `θ_n` and their product form); the trees here are isomorphism classes of graphs on
  `Fin n`, and their agreement with `θ_n` is a prose corollary.

Nearby owners, not used by any route:
- BellPolynomialsAndRiordanArrays 5.1 owns the Faà di Bruno formula
  `n! [tⁿ] f(g) = ∑_k k! [tᵏ] f · B_{n,k}(g)` over every commutative ring, for `g(0) = 0`, with the
  partial Bell polynomial `B_{n,k}` of its 4.1, the sum over the partitions of `Fin n` into `k`
  blocks of the product of the variables indexed by the block sizes. Over a commutative
  `ℚ`-algebra, with the sequences `k! [tᵏ] f` and `m! [tᵐ] g` in the roles of `f` and `g` of 4.5,
  its sum over `k` is the sum over all set partitions of 4.5, so the compositional formula of 4.5
  is the set-partition form of that statement. The form with Bell polynomials over every
  commutative ring is owned there; the set-partition form with exponential generating functions
  is owned here, as a prose corollary of the exponential formula.
- MobiusFunctionsOfLattices owns the Möbius functions of finite products (1.2), of the boolean
  algebra (an Example of 1.2), of subspace lattices (3.1) and of the partition lattice (4.1); the
  divisor poset is not treated there.
- TransferMatrixMethod owns the series `B*(x)(1 − B(x)) = 1` of a uniquely decodable set of words
  (4.1), a statement about words, not about the class `SEQ(A)` of 3.2, and the counts of
  conjugates and cyclic shifts of a very pure submonoid with their exponential form (4.3–4.4),
  statements about submonoids of a free monoid, not about the class `CYC(A)` of 3.5.
- RiffleShufflesAndFiniteFieldPolynomials 3.1 owns the Gessel–Reutenauer bijection between
  words and multisets of Lyndon words.
- [SymmetricFunctions](../SymmetricFunctions/README.md) 4.7 owns the cycle index of a
  permutation group and Pólya's enumeration theorem; the necklace count of 3.5 is proved directly
  by Burnside's lemma for the rotation group, with its closed form, and does not use the cycle
  index.
- [CombinatoricsOfWords](../CombinatoricsOfWords/README.md) 4.1 owns
  `∑_{d ∣ n} d · L_d(k) = kⁿ` for Lyndon words and leaves the count of all necklaces to others;
  [ArithmeticDynamics](../ArithmeticDynamics/README.md) 3.15 owns primitive binary necklaces up
  to complement. The necklace count of 3.5 counts all cycles over `Fin k`.
- [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.39 owns the
  Eulerian numbers and Worpitzky's identity, the numerators of 2.3 for `f(n) = nʳ`;
  TransferMatrixMethod owns the rationality of transfer-matrix generating functions.
- [AlgebraicTopologyPartII](../AlgebraicTopologyPartII/README.md) 3.1–3.3 owns the signed
  Witt–Euler exponents and Euler products over `ℤ`, a factorization of the product form of 3.3
  for given exponents, not a statement about classes;
  [AssociationSchemes](../AssociationSchemes/README.md) uses binomial inversion on subsets
  inside a route, and
  [MarkovRandomFieldsAndAutoModels](../MarkovRandomFieldsAndAutoModels/README.md) 2.1 uses
  subset inversion on the subsets of the sites in the route of its canonical potential.
- AnalyticCombinatoricsSingularityAnalysis owns singularity analysis and the square-root
  singularity of tree functions `y = z φ(y)`, with the Catalan numbers among its examples; the
  counts here are exact, and the unlabelled tree equations of Layer 5, which involve `T(xᵏ)`, are
  not of that form.
- [BienaymeGaltonWatsonTrees](../BienaymeGaltonWatsonTrees/README.md) 2.6 owns plane trees with
  `C_{n−1}` trees on `n` vertices and the counts of plane forests;
  [RandomWalkFluctuationTheory](../RandomWalkFluctuationTheory/README.md) 1.3 owns the ballot
  theorem. Mathlib owns Dyck words and their Catalan count; Tau Ceti owns the Narayana count of
  noncrossing partitions.

## Exact supplier contracts

### From Mathlib

- Power series: `PowerSeries.exp`, `PowerSeries.logOf`, `Polynomial.reverse`, `Nat.multichoose`,
  `PowerSeries.expand` with `PowerSeries.expand_apply` and `PowerSeries.coeff_expand` (the
  dilation `f(x) ↦ f(xᵏ)`, see the Conventions);
  infinite products `Nat.Partition.hasProd_genFun` (over a commutative semiring with a Hausdorff
  topology, in `PowerSeries.WithPiTopology`); used in 2.1, 3.3, 3.5, 4.4.
- Logarithm by substitution: `PowerSeries.logOf_eq` (`logOf f = (log).subst (f − 1)`),
  `PowerSeries.coeff_log`, `PowerSeries.coeff_subst'` (the coefficients of a substitution as a
  finite sum); used in 4.4.
- Young diagrams: `YoungDiagram.ofRowLens`; used in the Checks of 6.3.
- Inversion: `IncidenceAlgebra.moebius_inversion_bot` (the forward implication with a bottom
  element; a remark in 1.4),
  `IncidenceAlgebra.sum_Icc_mu_left`, `IncidenceAlgebra.mu_toDual`,
  `ArithmeticFunction.coe_moebius_mul_coe_zeta`, `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq`,
  `Finset.sum_powerset_neg_one_pow_card`; used in 1.1, 1.4, 1.5.
- Differences: `fwdDiff_iter_eq_sum_shift`, the Gregory–Newton formula
  `shift_eq_sum_fwdDiff_iter`, `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt` (`Δ^n p = 0` when
  `deg p < n`), `Polynomial.fwdDiff_iter_degree_eq_factorial` (`Δ^{deg p} p = lead p · (deg p)!`);
  used in 1.2 and 2.3.
- Permutations: `Equiv.Perm.card_of_cycleType_singleton` (the number of permutations of a finite
  type of cardinality at least `n ≥ 2` with cycle type `{n}`),
  `Equiv.Perm.isCycle_iff_exists_isCycleOn`, `Equiv.Perm.IsCycle.cycleType`,
  `Equiv.Perm.card_cycleType_eq_one`, `Equiv.Perm.sum_cycleType`; used in 4.4.
- Counting: `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group` (Burnside's lemma for a
  finite group), `Nat.sum_totient`, `numDerangements`,
  `DyckWord.card_dyckWord_semilength_eq_catalan`, `catalan_succ`; used in 1.3, 3.5, 6.1, 6.2,
  6.4.

### From Tau Ceti

- `TauCeti.RamificationIndex` (`TauCeti/RingTheory/LaurentSeries/RamificationIndex.lean`): the
  structure with the one field `toPNat : ℕ+`, with `PartialOrder` and `OrderBot` instances,
  `n ≤ m ↔ n.toPNat ∣ m.toPNat` (`TauCeti.RamificationIndex.le_iff_dvd`) and `⊥ = ⟨1⟩`; the
  carrier of 1.5.
- `IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul`: for `𝕜` a non-associative ring and `α` a locally finite
  partial order with finite principal ideals, `∑_{y ≤ x} ∑_{z ≤ y} μ(z, y) g(z) = g(x)`; used
  in 1.4.
- `LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`: over a field of characteristic
  `0`, for a recurrence whose characteristic polynomial splits and has nonzero constant term, the
  solutions are the exponential polynomials; used in 2.2.
- `PowerSeries.logOf_mul`, `PowerSeries.subst_exp_logOf`: the logarithm of a product of two
  series and `exp ∘ log = id` for series with constant coefficient `1`, over a
  commutative `ℚ`-algebra, and `PowerSeries.logOf_one_sub_C_mul_X`
  (`log (1 − c x) = −∑ cᵏxᵏ/k`); used in 3.3.
- `PowerSeries.hasProd_expand`, `PowerSeries.coeff_tprod_expand`: over a commutative ring with a
  topology (Hausdorff for the second), if `{c | m_c ≤ n}` is finite for every `n` and every `f_c`
  has constant coefficient `1`, the product of the factors `f_c(x^{m_c})` converges in
  `PowerSeries.WithPiTopology`, with `n`-th coefficient that of the finite product over
  `{c | m_c ≤ n}`; a possible route tool in 3.3.
- `TauCeti.standardCount_mul_prod_hookLength` with `TauCeti.standardCount` (the number of
  standard Young tableaux of a shape) and `YoungDiagram.hookLength`: the hook-length formula
  `f^μ ∏ h(c) = |μ|!` for every Young diagram `μ`; used in 6.3.
- `TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq`: the Narayana count of noncrossing
  partitions by blocks; used in the Checks of 6.4.

### From ExponentialFormulaAndLabelledStructures

[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md):
the definitions `egf` and `blockProductSum`, copied verbatim, and 1.1, the exponential formula:
for `c` with `c(0) = 0` in a commutative `ℚ`-algebra, the partitions with `k` blocks contribute
`n! [xⁿ] C^k/k!` and `egf (blockProductSum c) = exp (egf c)`. Used in 4.1, 4.3, 4.4, 4.5.

### From PoissonApproximation

[PoissonApproximation](../PoissonApproximation/README.md) 4.2: the permutations of `Fin n` with
exactly `j` fixed points number `C(n, j) · D(n − j)`, with `D` Mathlib's `numDerangements`, and
`0` for `j > n`. Used in the prose corollary of 1.3.

### From ClassicalArithmeticCompletion

[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.27: the recurrence
`LinearRecurrence.ofMonic p` of order `natDegree p` with coefficients `−p.coeff i`, over a
commutative ring, copied from the definition stated there; for monic `p` its characteristic
polynomial is `p`. Used in 2.1, 2.2.

### From RungeKuttaOrderTheoryAndBSeries

[RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md) 2.3: the number
`θ_n` of Butcher trees of order `n`, with the values `θ_1, …, θ_10` and
`∑ θ_n x^{n−1} = ∏ (1 − xⁿ)^{−θ_n}` modulo every `x^N` over `ℚ`. Used in the prose corollary and
Checks of 5.2.

## Beyond this roadmap

- **Species.** The theory of species with their cycle index series (Bergeron–Labelle–Leroux,
  Chapters 1–4), of which `MSET`, `PSET`, `CYC` and the dissymmetry theorem are cases.
- **Multivariate and marked constructions.** Bivariate generating functions marking parameters
  (Flajolet–Sedgewick, Chapter III), beyond the number of components in SETₖ and CYCₖ and
  the peaks of 6.4.
- **Restricted cycles and multisets.** The unlabelled constructions MSETₖ, PSETₖ and
  CYCₖ for `k ≥ 3` (Flajolet–Sedgewick, Theorem I.3, p. 84), beyond `MSET₂`.
- **Asymptotics.** The growth `Tₙ ~ C ρ^{−n} n^{−3/2}` of rooted and free trees and the
  asymptotics of the classes above, by singularity analysis, whose general theory and tree
  functions `y = z φ(y)` AnalyticCombinatoricsSingularityAnalysis treats.
- **Further Catalan families and patterns.** The other families of Stanley's *Catalan Numbers*
  and the Stanley–Wilf theory of longer patterns.

## Prior formalization

[lean-COMB](https://github.com/bjbraams/lean-COMB) (Apache-2.0), by the author of this roadmap,
at commit 8341dcc, proves without `sorry` most of the headlines above, in a form written to its
own gap list rather than to this roadmap; it is a source, not the specification:
- COMB/GeneratingFunctions/Inversion.lean: COMB.Finset.sum_subset_eq_iff and
  COMB.Finset.sum_superset_eq_iff (1.1), COMB.sum_choose_eq_iff (1.2),
  COMB.PowerSeries.sum_choose_eq_iff_egf_eq, COMB.factorial_eq_sum_choose_mul_numDerangements and
  COMB.PowerSeries.one_sub_X_mul_egf_numDerangements (1.3).
- COMB/GeneratingFunctions/Mobius.lean: COMB.IncidenceAlgebra.sum_Iic_eq_iff (1.4); the structure
  COMB.PNatDvd with COMB.PNatDvd.mu_apply (1.5), a separate wrapper of `ℕ+` where 1.5 uses
  `TauCeti.RamificationIndex`; and the
  boolean and partition-lattice values COMB.IncidenceAlgebra.mu_finset and
  COMB.Finpartition.mu_bot_top, which belong to MobiusFunctionsOfLattices.
- COMB/GeneratingFunctions/Rational.lean: COMB.PowerSeries.exists_mul_mk_eq_iff (2.1, with the
  recurrence written as a coefficient sum and no hypothesis on `Q(0)`), the field form
  COMB.PowerSeries.exists_mk_eq_mul_inv_iff, the recurrence COMB.LinearRecurrence.ofDenominator in
  place of `LinearRecurrence.ofMonic` of the reversal, the closed form
  COMB.PowerSeries.exists_mk_eq_mul_inv_iff_exists_eq_sum_eval_mul_pow (2.2), and for 2.3 the
  difference lemma COMB.PowerSeries.coeff_add_one_sub_X_pow_mul_mk and
  COMB.PowerSeries.exists_mk_eval_eq_mul_inv_one_sub_X_pow, one direction of the equivalence, with
  `P(1) ≠ 0` in place of the value `P(1) = d! · lead p`.
- COMB/GeneratingFunctions/ExponentialFormula.lean: COMB.PowerSeries.egf_setPartitionSum, the
  compositional formula of 4.5, without the hypothesis `g(0) = 0` (it subtracts `g(0)`).
- COMB/GeneratingFunctions/Unlabelled.lean: COMB.CombinatorialClass with its generating function
  over `ℚ` only, and COMB.CombinatorialClass.ogf_seq, hasProd_ogf_mset, ogf_mset_eq_exp,
  hasProd_ogf_pset, ogf_pset_eq_exp and ogf_cyc, with the exponents written as infinite sums of
  substitutions rather than dilation sums; MSET₂ is not treated.
- COMB/GeneratingFunctions/Labelled.lean: COMB.LabelledClass with COMB.LabelledClass.egf_sum,
  egf_prod, egf_seq, egf_set (the exponential form directly) and egf_cyc, over `ℚ`, with finiteness
  as instances.
- COMB/GeneratingFunctions/Necklace.lean: COMB.Necklace.card_necklaces_mul_eq_sum_totient, a
  weighted count of words up to rotation by the integers modulo the length, not through `Cycle`.
- COMB/Catalan/Families.lean: COMB.Polygon.IsTriangulation with COMB.Polygon.card_triangulations
  (stated for a finset of triangulations), COMB.Equiv.Perm.Avoids231 with
  COMB.Equiv.Perm.card_avoids231 (the pattern spelled out, no general containment), and
  COMB.standardCount_rect_two.
- COMB/Catalan/Ballot.lean: COMB.narayana (the bare quotient, which is `0` at `(0, 0)`),
  COMB.mul_narayana, COMB.DyckWord.numPeaks and COMB.card_filter_numPeaks_eq_narayana (for `1 ≤ n`
  and `1 ≤ k ≤ n`), and COMB.sum_narayana_eq_catalan (for `1 ≤ n`); the generating function of 6.4
  is not treated.
- COMB/Catalan/UnlabelledTree.lean: rooted and free trees as quotients by the setoids
  COMB.rootedTreeSetoid and COMB.freeTreeSetoid, with COMB.rootedTreeSeries_eq (Pólya's equation
  over `ℚ`) and COMB.freeTreeSeries_eq (Otter's formula), proved through the centroid (with
  COMB/Catalan/Graft.lean and COMB/Catalan/UnlabelledFreeTree.lean) instead of the dissymmetry
  theorem; edge-rooted and arc-rooted trees are not defined.

## References

- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007. Used:
  (12), pp. 64–65; Theorem 5.1, p. 184; Theorem 5.3, p. 185.
- F. Bergeron, G. Labelle and P. Leroux, *Combinatorial Species and Tree-like Structures*,
  Encyclopedia of Mathematics and its Applications 67, Cambridge University Press, 1998. Used:
  §4.1, (3), p. 278; (5) and the series of rooted and free trees, p. 279; Theorem 1, (7), p. 280.
- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009. Used:
  Theorem I.1, p. 27; (64)–(65), p. 64; (73), p. 71; Note I.44, (76), p. 72; the display for
  `MSET₂`, p. 83; Theorem I.3, p. 84;
  Theorem II.1, pp. 103–104; (57), p. 481; Note VII.26, (59), pp. 481–482.
- R. L. Graham, D. E. Knuth and O. Patashnik, *Concrete Mathematics*, 2nd ed., Addison-Wesley,
  1994. Used: (7.75), p. 366.
- M. Kauers and P. Paule, *The Concrete Tetrahedron*, Texts and Monographs in Symbolic
  Computation, Springer, 2011. Used: Theorem 4.3, p. 74.
- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge Studies in Advanced
  Mathematics 49, Cambridge University Press, 2012. Used: Theorem 2.1.1, p. 195; (2.8), p. 197;
  (2.9)–(2.10) and Example 2.2.1, pp. 198–199; Proposition 3.7.1, p. 264; Proposition 3.7.2, p. 265;
  Example 3.8.4, pp. 267–268; Theorem 4.1.1, pp. 464–465; Example 4.1.3, pp. 466–467; Corollary
  4.3.1 and the remark after it, p. 472.
- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, 2nd ed., Cambridge Studies in Advanced
  Mathematics 208, Cambridge University Press, 2024. Used: Proposition 5.1.1, pp. 1–2;
  Theorem 5.1.4, p. 3.
- R. P. Stanley, *Catalan Numbers*, Cambridge University Press, 2015. Used: Theorem 1.5.1, p. 8;
  item 1, p. 15; item 116, p. 37, solution p. 79; item 168, p. 44; A46(a), pp. 124–125;
  A46(b), (4.16), p. 125.
