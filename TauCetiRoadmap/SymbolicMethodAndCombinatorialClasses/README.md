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
  with `P(1) = d! · lead f` when `f` has degree exactly `d`; on all of `ℤ`, `f` is such a polynomial if
  and only if its `(d + 1)`-st difference vanishes;
- for a rational series `F = P/Q` over a field in lowest terms, with `Q(0) = 1`: a finite
  exceptional prefix of coefficients separates `F` from a proper fraction, and the least
  recurrence that the coefficients satisfy from some index on is the one read off from `Q`;
- Popoviciu's reciprocity: if `f` satisfies on all of `ℤ` the recurrence read off from `Q`, with
  `Q(0) ≠ 0`, and `F = ∑_{n ≥ 0} f(n)xⁿ`, then `∑_{n ≥ 1} f(−n)xⁿ = −F(1/x)` as rational functions;
- over a field of characteristic `0`, the quasipolynomials of quasiperiod `N` and degree at most `d`
  are exactly the sequences whose series is a proper fraction with denominator `(1 − x^N)^{d+1}`,
  with equality at every `n ≥ 0`, and the least quasiperiod is read off from the poles that remain
  after cancellation;
- Catalan counts for triangulations of a convex polygon, `231`-avoiding permutations and standard
  Young tableaux of shape `(n, n)`, and the refinement of the Catalan number by the Narayana
  numbers, which count Dyck paths by peaks, with their generating function; and the bijection from
  standard tableaux of shape `(n, n)` to Dyck words, under which a change of row from top to bottom
  is a peak.

The roadmap builds on Mathlib's formal power series, substitution, exponential and logarithm,
incidence algebras and Dyck words, and on Tau Ceti's power-series logarithm, linear-recurrence
closed forms, hook-length formula and type of positive integers ordered by divisibility. It
consumes the exponential formula of
[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)
for the labelled set construction,
[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) for the linear
recurrence of a polynomial, and relates its rooted trees to the Butcher trees of
[RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md). Its quasipolynomials
and reciprocity feed
[LatticePointEnumeration](../LatticePointEnumeration/README.md), which counts integer points in
cones and polytopes, and
[LabelledPosetsAndRankSelection](../LabelledPosetsAndRankSelection/README.md), whose order
polynomials satisfy a reciprocity of the same form.

## How to read the build

Layer 0 characterizes the convergence of sums and products of power series. Layer 1 collects the
inversion formulas: subset and binomial inversion, the product of exponential
generating functions, derangements, Möbius inversion with finite principal ideals and the
divisor poset. Layer 2 is rational generating functions: recurrences and the polynomial case
(2.1–2.3), the substitution `x ↦ 1/x` (2.4), recurrences on `ℤ`, the exceptional prefix and
reciprocity (2.5–2.7), quasipolynomials (2.8–2.9) and finite differences on `ℤ` (2.10). Layer 3 defines
unlabelled classes and their constructions with the transfer to ordinary generating functions;
Layer 4 does the same for labelled classes and exponential generating functions. Layer 5 applies
Layer 3 to unlabelled trees, and Layer 6 treats the Catalan families, the Narayana numbers and the Dyck
words of two-row tableaux. Layers 0, 1, 2 and 6 use no other layer; Layer 4 uses 1.2.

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
- **Sequences on `ℕ` and `ℤ`.** The shift is `(S f)(n) = f(n + 1)`, as a linear map
  `LinearMap.funLeft R R (· + 1)` (`shiftInt` on `ℤ`), and a polynomial `p` annihilates `f` when
  `Polynomial.aeval S p f = 0`. For `d = natDegree Q` the recurrence `∑_i Q_i f(n + d − i) = 0` for
  all `n` is annihilation by `Polynomial.reflect d Q = Q.reverse`, of degree `d` if `Q(0) ≠ 0`. For
  `f : ℤ → R`, `negSeries f = ∑_{n ≥ 1} f(−n)xⁿ`, with constant coefficient `0`.
- **Rational functions.** `K(x)` is Mathlib's `RatFunc K`, and the rational functions in the
  variables `σ` are `FractionRing (MvPolynomial σ K)`. Rationality of a series is
  `Sequences.IsRational` of ClassicalArithmeticCompletion 2.26 in one variable and
  `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries 2.3 in several. Identities between
  generating functions are stated with denominators cleared over every commutative ring where they
  hold; `F(1/x)` is the image under the involution of 2.4 of the value of `F` in `K(x)`.
- **Quasipolynomials** are functions on `ℤ` with constituents indexed by `ZMod N`, `N ≥ 1`. A
  quasiperiod need not be least.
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

## Layer 0: Convergence of formal power series

### 0.1 Convergence of sums and products of power series

Let `R` be a ring with the discrete topology, and give `R⟦x⟧` the topology of the Conventions.

- **Sums** (`PowerSeries.summable_iff_tendsto_order`). A sequence `F : ℕ → R⟦x⟧` is summable if and
  only if the orders `(F j).order` tend to `⊤`.
- **Products** (`PowerSeries.multipliable_one_add_iff_tendsto_order`). Let `R` be commutative and
  let `G : ℕ → R⟦x⟧` have all constant coefficients `0`. Then `j ↦ 1 + G j` is multipliable if and
  only if the orders `(G j).order` tend to `⊤`.

The sufficiency halves are Mathlib's; the targets are the converses.

Route: a summable family tends to `0`, and in the discrete topology a coefficient that tends to `0`
is eventually `0`. For products, the limit `Π` has constant coefficient `1`, so it is a unit; modulo
`x^{n+1}` the finite products over all large enough finite sets `s` agree with `Π`, and comparing `s`
with `s ∪ {j}` gives `G j ≡ 0` modulo `x^{n+1}` for every `j` outside a finite set.

*Source:* Stanley EC1, Propositions 1.1.8 and 1.1.9, a.v. p. 15; Sambale, Lemma 2.10 and the paragraph
before it; AxiomMath `EnumerativeCombinatorics/PowerSeries/Basic.lean`.

*Needs:* Mathlib `PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top`,
`PowerSeries.WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top`,
`PowerSeries.WithPiTopology.tendsto_iff_coeff_tendsto`, `Summable.tendsto_atTop_zero`.

**Checks.**
- Over `ℤ`, `F j = xʲ` is summable and `F j = 1` is not.
- Negative control for discreteness: over `ℝ` with its usual topology, `F j = 2^{−j}` is summable
  although every order is `0`.
- Negative control for the constant coefficients: with `G 0 = −1` every finite product containing the
  factor `1 + G 0 = 0` vanishes, so the family is multipliable whatever the other `G j` are.

### Dependencies

Layer 0 needs only Mathlib.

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
  `Q₀ f(n + d) + Q₁ f(n + d − 1) + ⋯ + Q_d f(n) = 0` for all `n` (Stanley EC1, recurrence (4.2), is
  the case `Q₀ = 1` over `ℂ`), with no condition on `Q(0)` and no nontriviality hypothesis. The item
  above is the case `Q(0) = 1`, where the recurrence is `LinearRecurrence.ofMonic Q.reverse`.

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

### 2.4 The involution `x ↦ 1/x` and the values of rational series

**One variable.** The substitution `r ↦ r(1/x)` of `K(x)`, written `invX`, is Tau Ceti's automorphism
`TauCeti.RatFunc.branchPointAut K (Equiv.swap 0 2)`, which is its own inverse and sends `x` to
`x⁻¹`; no second automorphism is introduced. Prove:
- **On polynomials** (`invX_algebraMap_eq`): `P(1/x) = x^{−d} · reflect d P` for `P ∈ K[x]` with
  `natDegree P ≤ d`;
- **On degrees** (`intDegree_invX`): if `P(0) ≠ 0` and `Q(0) ≠ 0`, then `(xᵏ P/Q)(1/x)` has
  `intDegree` equal to `−k` for every `k ∈ ℤ`: the degree of `r(1/x)` is minus the order of `r`
  at `0`, not minus the degree of `r`.

**The value of a rational series** (`Sequences.IsRational.ratFunc`). For `f ∈ K⟦x⟧` with
`Sequences.IsRational f` there is exactly one `r ∈ K(x)` with the same image as `f` in
`LaurentSeries K` (`coe_ratFunc`); it is the value of `f`. Prove that it is `P/Q` whenever
`f · Q = P` with `Q ≠ 0` (`ratFunc_eq`); that it is additive, multiplicative and injective on rational
series; and that if `f` and `g` are rational, `g ≠ 0` and `f = g · h`, then `h` is rational
(`of_mul`) with value the quotient of the values. The value of `f` at `1/x` is `invX` of its value.

**Polynomial reciprocity** (`negSeries_eval_mul_one_sub_X_pow`). Over every commutative ring `R`, let
`f ∈ R[m]` with `natDegree f ≤ p`. Then `(1 − x)^{p+1} ∑_{m ≥ 0} f(m)xᵐ` is a polynomial `P` of degree
at most `p`, and `(1 − x)^{p+1} ∑_{m ≥ 1} f(−m)xᵐ = (−1)^p · x · reflect p P`. Over a field this
says `∑_{m ≥ 1} f(−m)xᵐ = −F(1/x)` as rational functions, with `F = ∑_{m ≥ 0} f(m)xᵐ`.

**Several variables** (`invVars`). For every type `σ` of variables the substitution `xᵢ ↦ xᵢ⁻¹` of
polynomials is injective (`injective_aeval_inv_X`) and extends to a `K`-algebra endomorphism
`invVars` of `FractionRing (MvPolynomial σ K)`. Prove:
- `invVars` is an involution (`invVars_invVars`), and `invVars (x^γ) = x^{−γ}` for the Laurent
  monomial `x^γ` (`laurentMonomial`), `γ : σ →₀ ℤ`;
- `invVars (1 − x^β) = −x^{−β}(1 − x^β)` for `β : σ →₀ ℕ` (`invVars_one_sub_monomial`), hence
  `invVars (∏_{k ∈ T} (1 − x^{β_k})) = (−1)^{#T} x^{−∑ β_k} ∏_{k ∈ T} (1 − x^{β_k})` for a finite
  family;
- for `σ = Unit` it corresponds to `invX` under the isomorphism of `FractionRing (MvPolynomial Unit K)`
  with `RatFunc K` induced by `MvPolynomial.uniqueAlgEquiv`.

**The value of a rational series in several variables** (`MvPowerSeries.IsRational.frac`). For
`F` with `MvPowerSeries.IsRational F`, the quotient `P/Q` is the same for every presentation
`Q · F = P` with `Q ≠ 0` (`frac_eq`), since `MvPolynomial σ K → MvPowerSeries σ K` is injective; it
is the value of `F`. Prove that the value is additive and multiplicative, and that the value of a
polynomial is that polynomial. The value of `F` at `1/x` is `invVars` of its value.

Route: for polynomial reciprocity, `Δ^{p+1} f(n) = 0` for every integer `n`. For `n ≥ 0` this is the
coefficient of `x^{n+p+1}` in `(1 − x)^{p+1} ∑_{m ≥ 0} f(m)xᵐ`, which gives `deg P ≤ p`; for `n = −m < 0`
it splits into a sum over nonnegative and a sum over negative arguments of `f`, the coefficients
of `x^{p+1−m}` in the first product and, up to the sign `(−1)^{p+1}`, of `xᵐ` in the second.
Injectivity in several variables: for `P ≠ 0` and `n` dominating the exponents of `P`, `xⁿ P(1/x)`
is a nonzero polynomial.

*Source:* Stanley EC1, §4.2, a.v. pp. 541–542 (the substitution, and the remark on exact quotients
before Proposition 4.2.5), and Lemma 3.15.11, a.v. p. 347; Beck–Sanyal, (4.1.12) and the computation after
it, p. 111; AxiomMath `RationalSeries/Reciprocity.lean`, `PPartition/Reciprocity.lean`.

*Needs:* ClassicalArithmeticCompletion §2.26; HadamardProductsAndDFiniteSeries §2.3; Tau Ceti
`TauCeti.RatFunc.branchPointAut`, `TauCeti.RatFunc.branchPointAut_swap_zero_two_X`,
`TauCeti.RatFunc.branchPointAut_swap_zero_two_symm`; Mathlib `RatFunc.intDegree`, `RatFunc.coe_coe`,
`LaurentSeries`, `Polynomial.reflect`, `IsFractionRing.liftAlgHom`, `MvPolynomial.uniqueAlgEquiv`,
`fwdDiff_iter_eq_sum_shift`, `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`.

**Checks.**
- `1/(1 − x)` at `1/x` is `−x/(1 − x)`: `intDegree` goes from `−1` to `0`, not to `1`.
- `f(m) = m`, `p = 1`: `P = x`, and `(1 − x)² ∑_{m ≥ 1} (−m)xᵐ = −x`. `f(m) = m²`, `p = 2`:
  `P = x + x²` and `x · reflect 2 P = x + x²`, as `(−m)² = m²`.
- `f = 1`, `p = 1`: `P = 1 − x`, and `−x · reflect 1 P = x − x² = (1 − x)² ∑_{m ≥ 1} xᵐ`: the identity
  holds also when `p` exceeds the degree.
- `invVars (1/(1 − x₁x₂)) = −x₁x₂/(1 − x₁x₂)`.
- Negative control: `x ↦ 1/x` does not act on `K⟦x⟧`. The rational function `1/(1 − x)` is `∑ xⁿ` in
  `K((x))` and `−∑_{n ≥ 1} x^{−n}` in `K((x⁻¹))`; the involution acts on `K(x)` and reaches series only
  through their values.

### 2.5 Shift-annihilated sequences on `ℕ` and `ℤ`

Over a commutative ring `R`, with the shift and annihilation of the Conventions, prove:
- for monic `p`, `p` annihilates `f : ℕ → R` if and only if `f` solves `LinearRecurrence.ofMonic p`;
- restriction from `ℤ` to `ℕ` sends sequences annihilated by `p` to sequences annihilated by `p`;
- **Unique extension** (`existsUnique_int_extension`): if `p(0)` is a unit, restriction is a
  bijection from the sequences on `ℤ` annihilated by `p` onto those on `ℕ`. For the recurrence of 2.1
  read off from `Q`, whose polynomial is `reflect d Q`, the hypothesis is that the leading
  coefficient of `Q` is a unit;
- **Exponential polynomials on `ℤ`** (`aeval_shiftInt_sum_eval_mul_zpow`): for a finite set `s` of
  units `θ` and polynomials `P_θ` with `deg P_θ` below the multiplicity of `θ` as a root of `p`, the
  function `n ↦ ∑_{θ ∈ s} P_θ(n) θⁿ` on `ℤ` is annihilated by `p`. Hence, over a field of
  characteristic `0`, the extension to `ℤ` of a solution on `ℕ` is given on all of `ℤ` by the closed
  form of 2.2.

Route: the values at `−1, −2, …` are determined one after another by solving the recurrence for its
lowest term, whose coefficient is `p(0)`.

*Source:* Stanley EC1, §4.2, a.v. p. 540; Beck–Sanyal, §4.1, pp. 110–111 (running the recurrence
backwards); AxiomMath `RationalSeries/RecurrenceIntExtension.lean`.

*Needs:* §§2.1–2.2; ClassicalArithmeticCompletion §2.27; Tau Ceti
`LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow`;
Mathlib `LinearMap.funLeft`, `Polynomial.aeval`, `Polynomial.reflect`, `Polynomial.rootMultiplicity`.

**Checks.**
- The Fibonacci numbers, annihilated by `X² − X − 1`, extend to `ℤ` with
  `F(−1), F(−2), … = 1, −1, 2, −3, 5, −8, 13`, that is `F(−n) = (−1)^{n+1} F(n)`.
- Negative control for the unit: `p = X` annihilates the sequence `1, 0, 0, …` on `ℕ`, but the only
  sequence on `ℤ` annihilated by `X` is `0`.

### 2.6 The exceptional prefix and minimal recurrences

Let `K` be a field, `f : ℕ → K`, and `(∑ f(n)xⁿ) · Q = P` with `Q(0) ≠ 0`, `d = natDegree Q`.

- **Coefficient recurrence.** For `Q = 1 + α₁x + ⋯ + α_d x^d` and `P = ∑ βₙxⁿ`,
  `f(n) = βₙ − ∑_{1 ≤ i ≤ min(n, d)} αᵢ f(n − i)` for every `n` (Stanley EC1, (4.8)).
- **The finite prefix** (`exceptionalCorrection`,
  `exists_degree_lt_iff_eq_exceptionalCorrection`). Let `L` be the quotient of `P` by `Q` in
  `K[x]`, so that `∑ f(n)xⁿ = L + P₀/Q` with `deg P₀ < deg Q`. For a polynomial `f₁`, the series
  `∑ f(n)xⁿ + f₁` is a proper fraction `R/Q`, `deg R < deg Q`, if and only if `f₁ = −L`. The support
  `E_f` of the coefficients of `L` is the exceptional set of `f`. It is nonempty if and only if
  `P ≠ 0` and `deg P ≥ deg Q`, and then `max E_f = deg P − deg Q`, and this is
  the largest `n` at which the recurrence `∑_i Q_i f(n + d − i) = 0` fails; if moreover `K` has
  characteristic `0` and `Q = ∏ (1 − γᵢx)^{dᵢ}` with distinct nonzero `γᵢ`, there are unique
  polynomials `Pᵢ` with `f(n) = ∑ Pᵢ(n)γᵢⁿ` for all large `n`, and `max E_f` is the largest `n` at
  which this fails.
- **Lowest terms** (`Sequences.IsRational.existsUnique_reduced`). Every rational series is `P/Q` for
  exactly one pair of coprime polynomials with `Q(0) = 1`; this `Q` is its reduced denominator,
  normalized at zero. For the zero series it is `1`.
- **Minimal recurrences** (`aeval_shift_tail_eq_zero_iff`). Let `P ≠ 0` and `Q` be coprime with
  `Q(0) = 1`, and `e = max(0, deg P − deg Q + 1)`. For every `k ≥ 0`, a polynomial annihilates the tail
  `n ↦ f(n + k)` if and only if it is a multiple of `X^{max(e − k, 0)} · Q.reverse`. Hence
  - *eventually:* a polynomial annihilates some tail of `f` if and only if `Q.reverse` divides it,
    the least order of an eventual recurrence is `deg Q`, and it holds from index `e` on and no
    earlier;
  - *from the start:* the minimal polynomial of `f` (ClassicalArithmeticCompletion §2.1) is
    `X^e · Q.reverse`, of degree `max(deg Q, deg P + 1)`.

  For `f = 0` every polynomial annihilates `f`, and the minimal polynomial is `1`.
- **Minimality criterion** (Stanley EC1, Corollary 4.2.1). Let `Q(0) = 1` and `deg P < deg Q`, with
  `P` and `Q` not assumed coprime. Then `P` and `Q` are coprime if and only if the minimal polynomial
  of `f` is `Q.reverse`, that is, `f` satisfies no recurrence of order below `deg Q`. If `K` has
  characteristic `0` and `Q = ∏ (1 − γᵢx)^{mᵢ}` with distinct nonzero `γᵢ`, these hold if and only if
  `deg Pᵢ = mᵢ − 1` for every `i` in the closed form `f(n) = ∑ Pᵢ(n)γᵢⁿ` of 2.2.

Route for minimal recurrences: write `g = X^a h` with `h(0) ≠ 0`. By 2.1 for arbitrary denominators,
`g` annihilates `f` if and only if `h.reverse · P/Q` is a polynomial of degree below `a + deg h`; since
`P` and `Q` are coprime this means `Q ∣ h.reverse` and `a > deg P − deg Q`. For the tail from `k`
on, replace `g` by `X^k g`.

*Source:* Stanley EC1, Corollary 4.2.1, Proposition 4.2.2 and (4.8), a.v. pp. 539–540; Kauers–Paule,
Theorem 4.3, p. 74; Beck–Sanyal, Proposition 4.1.5, p. 110; AxiomMath
`RationalSeries/ExceptionalSet.lean`, `RationalSeries/MinimalRecurrence.lean`.

*Needs:* §§2.1–2.2, 2.5; ClassicalArithmeticCompletion §§2.1, 2.26; Tau Ceti
`TauCeti.sum_eval_mul_pow_eq_iff`; Mathlib `PowerSeries.coeff_mul`, `EuclideanDomain.div_add_mod`,
`IsCoprime`, `Polynomial.reverse`.

**Checks.**
- `(1 + x²)/(1 − x − x²) = 1 + x + 3x² + 4x³ + 7x⁴ + ⋯`: `L = −1`, `E_f = {0}`; the recurrence fails
  exactly at `n = 0`, where `f(2) − f(1) − f(0) = 1`; the corrected sequence `2, 1, 3, 4, 7, …` is
  `(2 − x)/(1 − x − x²)`. Here `e = 1`: the minimal polynomial of `f` is `X(X² − X − 1)`, and that of
  its tail from `1` on is `X² − X − 1`.
- `1, 0, 0, …` has `P = Q = 1` and `e = 1`: its least eventual order is `0`, and its minimal polynomial
  is `X`.
- `x/(1 − x)²`, `f(n) = n`, is in lowest terms, with minimal polynomial `(X − 1)²` and
  `deg P₁ = 1 = m₁ − 1`. `(1 − x)/(1 − x)²` is not: `f ≡ 1` has minimal polynomial `X − 1`, and
  `deg P₁ = 0 < 1`.
- Negative control: without `P ≠ 0` and with `natDegree 0 = 0`, the formula would give the zero
  sequence (`Q = 1`) the minimal polynomial `X` instead of `1`.

### 2.7 Expansions at zero and at infinity: Popoviciu's reciprocity

Let `f : ℤ → R` satisfy the recurrence `∑_i Q_i f(n + d − i) = 0` for all `n ∈ ℤ`, `d = natDegree Q`,
let `F = ∑_{n ≥ 0} f(n)xⁿ` with `F · Q = P`, and let `F̄ = ∑_{n ≥ 1} f(−n)xⁿ` (`negSeries f`).

- **Cleared form** (`negSeries_mul_reflect`). Over every commutative ring,
  `F̄ · reflect d Q = −reflect d P`.
- **Reciprocity** (`ratFunc_negSeries`). Over a field with `Q(0) ≠ 0`, `F` and `F̄` are rational and
  `F̄ = −F(1/x)` as rational functions. Equivalently, the rational function `F` expands as
  `∑_{n ≥ 0} f(n)xⁿ` at zero and as `−∑_{n ≥ 1} f(−n)x^{−n}` at infinity.
- **Improper fractions.** Over a field, let `F = L + P₀/Q` be as in 2.6, and let `g` be the unique
  sequence on `ℤ` annihilated by `reflect d Q` with `∑_{n ≥ 0} g(n)xⁿ = P₀/Q` (2.5). Then
  `g(n) = f(n)` for every `n ≥ 0` outside the exceptional set, and
  `∑_{n ≥ 1} g(−n)xⁿ = L(1/x) − F(1/x)`.
- **First nonzero values** (`value_at_neg_sub_natDegree`). Over a field, let `Q(0) = 1`, `f ≠ 0` and
  `P = ∑ βⱼxʲ`, and let `α_d` be the leading coefficient of `Q`.
  (i) `r = natTrailingDegree P` is the least `n ≥ 0` with `f(n) ≠ 0`, and `f(r) = β_r`.
  (ii) `s = deg Q − deg P` is at least `1` and is the least `n ≥ 1` with `f(−n) ≠ 0`, and
  `f(−s) = −α_d⁻¹ β_{d−s}`. (Stanley EC1, Corollary 4.2.4 (ii), prints `β_s`; the coefficient is
  `β_{d−s}`, as the proof there computes.)
  (iii) For `ε = ±1`, `F = ε x^{r−s} F(1/x)` if and only if `f(n) = −ε f(−n + r − s)` for all
  `n ∈ ℤ`.

By 2.1 and 2.5 the hypothesis holds over a field for the unique extension to `ℤ` of the
coefficients of every fraction `P/Q` with `Q(0) = 1` and `deg P < deg Q`.

Route for the cleared form: for `1 ≤ m ≤ d` the coefficient of `xᵐ` on the left is
`∑_{i > d − m} Q_i f(d − m − i)`; by the recurrence at `n = −m` it is minus
`∑_{i ≤ d − m} Q_i f(d − m − i) = P_{d−m}`. For `m > d` it is the recurrence at `n = −m`.

*Source:* Stanley EC1, Proposition 4.2.3 and Corollary 4.2.4, a.v. pp. 541–542, with the attribution to
Popoviciu and Pólya on a.v. p. 597; Beck–Sanyal, Theorem 4.1.6, p. 111, and for improper fractions
Corollary 4.1.8, p. 112; AxiomMath `RationalSeries/Reciprocity.lean`,
`RationalSeries/RecurrenceSymmetry.lean`.

*Needs:* §§2.1, 2.4–2.6; ClassicalArithmeticCompletion §2.26; Mathlib `Polynomial.reflect`,
`Polynomial.natTrailingDegree`, `PowerSeries.coeff_mul`.

**Checks.**
- `f(n) = n`: `F = x/(1 − x)²`, and `F̄ = −x/(1 − x)² = −F(1/x)`.
- `f(n) = C(n + 2, 2)`, `Q = (1 − x)³`, `P = 1`: `r = 0`, `f(−1), …, f(−5) = 0, 0, 1, 3, 6`, so `s = 3`
  and `f(−3) = −(−1)⁻¹ · 1 = 1`; `F = −x^{−3} F(1/x)` and `f(n) = f(−n − 3)`. Negative control: the
  printed `β_s = β₃` is `0`.
- `Q = (1 − x)^{p+1}`: `reflect (p + 1) Q = (−1)^{p+1} Q` and `reflect (p + 1) P = x · reflect p P`
  for `deg P ≤ p`, which is the polynomial reciprocity of 2.4.
- Improper: `(1 + x²)/(1 − x − x²)` has `L = −1`, and `g` is the Lucas sequence `2, 1, 3, 4, 7, …`, with
  `g(−1) = −1`; the coefficient of `x` in `L(1/x) − F(1/x) = −1 − (x² + 1)/(x² − x − 1)
  = (x − 2x²)/(x² − x − 1)` is `−1`.

### 2.8 Quasipolynomials

For a commutative ring `R` and `N ≥ 1`, the functions `g : ℤ → R` for which there are constituents
`c : ZMod N → R[X]` with `g(n) = c(n mod N)(n)` for all `n ∈ ℤ` form a subalgebra
`quasipolynomials R N` of `ℤ → R`. A function is a quasipolynomial (`IsQuasipolynomial`) if it lies
in `quasipolynomials R N` for some `N ≥ 1`, and `N` is then a quasiperiod. A function on `ℕ` agrees with
a quasipolynomial `q` when `f(n) = q(n)` for every `n ≥ 0`, including `n = 0`. Prove:
- if `N ∣ M` then `quasipolynomials R N ≤ quasipolynomials R M` (`quasipolynomials_mono`), so the
  quasipolynomials of all quasiperiods form a subalgebra, sums and products having quasiperiod
  `lcm N M`; quasiperiod `1` means a polynomial function;
- `g ∈ quasipolynomials R N` if and only if `g(n) = ∑_{j ≤ e} aⱼ(n) nʲ` with each
  `aⱼ : ℤ → R` periodic of period `N`;
- if `g` has quasiperiod `N`, so do `n ↦ g(n + k)`, `n ↦ g(−n)` and `n ↦ g(kn)` for `k ∈ ℤ`, and its
  image under a ring homomorphism `R → S`;
- over a domain of characteristic `0`: the constituents are unique
  (`quasipolynomials.constituent_unique`), already when the values agree at all large `n`; so a
  quasipolynomial is determined by its restriction to `ℕ`. The degree, the supremum in `WithBot ℕ`
  of the degrees of the constituents, does not depend on the quasiperiod, is `⊥` exactly for `0`, and
  is the largest `j` with `aⱼ ≠ 0` in the form above;
- **Least quasiperiod** (`leastQuasiperiod`, `mem_quasipolynomials_iff_leastQuasiperiod_dvd`): over
  a domain of characteristic `0` the quasiperiods of a quasipolynomial are exactly the multiples of
  the least one. It is `1` for the zero function.

Route for uniqueness: two constituents at one residue class agree at infinitely many integers. For the
least quasiperiod, quasiperiods `N` and `M` make the constituents at level `lcm N M` invariant under
translation of the index by `N` and by `M`, hence by `gcd N M`.

*Source:* Stanley EC1, §4.4, a.v. p. 546; Beck–Sanyal, §§4.3 and 4.5, pp. 116 and 120; Beck–Robins, §3.8,
p. 80; AxiomMath `RationalSeries/Quasipolynomial.lean`.

*Needs:* Mathlib `ZMod`, `ZMod.castHom`, `Subalgebra`, `Polynomial.eq_of_infinite_eval_eq`.

**Checks.**
- `n ↦ n mod 2` with values in `ℚ` has constituents `0` and `1` and least quasiperiod `2`.
- `n ↦ ⌊n/2⌋ + 1` with values in `ℚ` has constituents `n/2 + 1` at `0` and `(n + 1)/2` at `1`, degree
  `1` and least quasiperiod `2`.
- Negative control: the indicator function of the squares is not a quasipolynomial over `ℚ`: it is
  bounded, so every constituent would be constant and the function periodic.
- Negative control for `N ≥ 1`: with constituents indexed by `ZMod 0 = ℤ` every function would
  qualify.
- Negative control for characteristic `0`: over `ZMod 2` the function `n ↦ n` has constituents `X, X`
  and also `0, 1` at level `2`.

### 2.9 Generating functions of quasipolynomials

Over a field `K` of characteristic `0`, for `f : ℕ → K` with `F = ∑ f(n)xⁿ`:

- **The denominator `(1 − x^N)^{d+1}`** (`exists_quasipolynomial_iff`). `f` agrees at every `n ≥ 0`
  with a quasipolynomial of quasiperiod `N` and degree at most `d` if and only if
  `F · (1 − x^N)^{d+1}` is a polynomial of degree below `N(d + 1)`.
- **Products, exact form** (`exists_quasipolynomial_of_mul_prod`). Let `J ≠ ∅` be finite,
  all `N_j ≥ 1`, and `F · ∏_{j ∈ J} (1 − x^{N_j}) = P` with `deg P < ∑ N_j`. Then `f` agrees at every
  `n ≥ 0`, the value at `0` included, with a quasipolynomial of quasiperiod `lcm_j N_j` and degree at
  most `#J − 1`.
- **Products, eventual form** (`exists_quasipolynomial_eventually_of_mul_prod`). Without a
  bound on `deg P`, there is exactly one quasipolynomial `q` that agrees with `f` at all large
  `n`. It has quasiperiod `lcm_j N_j` and degree at most `#J − 1`, `f(n) = q(n)` for every
  `n ≥ 0` with `n > deg P − ∑ N_j`, and if `deg P ≥ ∑ N_j` then `f(n) ≠ q(n)` at `n = deg P − ∑ N_j`.
- **Roots of unity as poles** (`exists_quasipolynomial_iff_dvd`). Let `F = P/Q` with `P`, `Q` coprime and
  `Q(0) ≠ 0`. Then `f` agrees at every `n ≥ 0` with a quasipolynomial of quasiperiod `N` and degree at
  most `d` if and only if `deg P < deg Q` and `Q ∣ (1 − x^N)^{d+1}`. In particular `f` has
  quasiperiod `N` if and only if `F = P/Q` for some `P`, `Q` with `deg P < deg Q` and
  `Q ∣ (1 − x^N)^m` for some `m`.
- **The closed form** (`rootMultiplicity_inv_eq`). If `X^N − 1` splits in `K`, these `f` are exactly
  the functions `f(n) = ∑_{γ^N = 1} p_γ(n) γⁿ` with `p_γ ∈ K[X]`; and for `F = P/Q` in lowest terms
  the multiplicity of `γ⁻¹` as a root of `Q` is `deg p_γ + 1` if `p_γ ≠ 0` and `0` if `p_γ = 0`. So
  the degree of `f ≠ 0` is one less than the largest multiplicity of a root of `Q`.
- **The least quasiperiod from the poles** (`leastQuasiperiod_dvd_iff`). For a quasipolynomial with
  `F = P/Q` in lowest terms, `N ≥ 1` is a quasiperiod if and only if `Q ∣ (1 − x^N)^{deg Q}`. Hence
  the least quasiperiod is the least common multiple of the orders of the roots of `Q`
  in an algebraic closure of `K`, and is `1` when there are none, as for `f = 0`, where `Q` is
  constant.
- **Reciprocity** (`negSeries_quasipolynomial`). Over every commutative ring, let `q` have
  constituents of degree at most `d` at level `N`. Then `q` is annihilated by `(X^N − 1)^{d+1}` on all
  of `ℤ`, `(1 − x^N)^{d+1} ∑_{n ≥ 0} q(n)xⁿ = P` with `deg P < N(d + 1)`, and
  `(1 − x^N)^{d+1} ∑_{n ≥ 1} q(−n)xⁿ = (−1)^d reflect (N(d + 1)) P`. Over a field,
  `∑_{n ≥ 1} q(−n)xⁿ = −F(1/x)` with `F = ∑_{n ≥ 0} q(n)xⁿ`.

The exact and the eventual form are separate conclusions: a consumer that needs the value at `n = 0`
checks `deg P < ∑ N_j` and uses the exact form.

Route: write `P = ∑_{r < N} x^r P_r(x^N)`; then `f(Nk + r)` is the coefficient of `y^k` in
`P_r(y)/(1 − y)^{d+1}`, and 2.3 applies to each residue class, with `N` invertible in `K`. For
products, `∏ (1 − x^{N_j})` divides `(1 − x^L)^{#J}`, `L = lcm_j N_j`, and the cofactor keeps the fraction
proper; the eventual form subtracts the polynomial part of 2.6. The divisibility criterion is
the first item in lowest terms. The closed form is 2.2, with uniqueness of the `p_γ` by
`TauCeti.sum_eval_mul_pow_eq_iff`. Reciprocity is 2.7 for `Q = (1 − x^N)^{d+1}`, since `S^N − 1` lowers
the degrees of the constituents.

*Source:* Stanley EC1, Proposition 4.4.1, a.v. p. 546, over `ℂ`; Beck–Sanyal, Proposition 4.5.1, p. 120,
and the remark on reduced fractions, p. 121; Beck–Robins, Lemma 3.24, p. 80; for reciprocity
Beck–Sanyal, Theorem 4.1.6, p. 111. The forms over a field in which `Q` need not split, and over a
commutative ring, are derived by the route above. AxiomMath
`RationalSeries/QuasipolynomialDenominator.lean`.

*Needs:* §§2.2–2.3, 2.6–2.8; Tau Ceti
`LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`, `TauCeti.sum_eval_mul_pow_eq_iff`;
Mathlib `Polynomial.nthRootsFinset`, `Polynomial.rootMultiplicity`, `IsCoprime`,
`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`.

**Checks.**
- `∑ (⌊n/2⌋ + 1)xⁿ = 1/((1 − x)(1 − x²))`, and `⌊n/2⌋ + 1 = n/2 + 3/4 + (−1)ⁿ/4`: the root `−1` is simple
  and `p_{−1} = 1/4` has degree `0`; the root `1` is double and `p_1` has degree `1`; the least
  quasiperiod is `lcm(1, 2) = 2`. With `N = 2`, `d = 1`: `P = 1 + x`, and the values at
  `−1, −2, …` are `0, 0, −1, −1, −2, −2, −3`.
- `1/((1 − x²)(1 − x³))`, with coefficients `1, 0, 1, 1, 1, 1, 2, 1, …`, has least quasiperiod `6`.
- Cancellation: `(1 + x)/(1 − x²) = 1/(1 − x)` has least quasiperiod `1`, not `2`.
- Negative control for `deg P < ∑ N_j`: `(1 + x²)/(1 − x²)` has coefficients `1, 0, 2, 0, 2, …`, which
  differ from `1 + (−1)ⁿ` at `n = 0 = deg P − 2` and nowhere else.
- Negative control: the condition “every root of `Q` in `K` is an `N`-th root of unity” does not
  suffice over a field where `Q` does not split. Over `ℚ`, `1/(1 + x²)` has no pole in `ℚ`, but its
  coefficients `1, 0, −1, 0, 1, …` do not have quasiperiod `2`: on the even `n` they alternate. Indeed
  `1 + x²` does not divide `(1 − x²)^m`; it divides `1 − x⁴`, and the least quasiperiod is `4`.

### 2.10 Finite differences on the integers

With `Δ_N` the forward difference `fwdDiff N` on functions on `ℤ`, and `Δ = Δ_1`:

- **Differences of binomials** (`fwdDiff_ringChoose`). `Δ` carries `n ↦ C(n, k + 1)` to `n ↦ C(n, k)` on
  all of `ℤ`, with `C(n, k)` Mathlib's `Ring.choose n k ∈ ℤ`. This is a step of the route below, one
  application of `Ring.choose_succ_succ`, proved in `Suggested.lean`.
- **Newton's expansion on `ℤ`** (`fwdDiff_iter_eq_zero_iff_newton`). For every abelian group `G`,
  `f : ℤ → G` and `d ≥ 0`, the following are equivalent: `Δ^{d+1} f = 0`; `Δ^d f` is constant; and
  `f(n) = ∑_{j ≤ d} C(n, j) · Δʲ f(0)` for all `n ∈ ℤ`.
- **Polynomials on `ℤ`** (`exists_polynomial_iff_fwdDiff_int`). Over a field of characteristic `0`,
  `f : ℤ → K` agrees on all of `ℤ` with a polynomial of degree at most `d` if and only if
  `Δ^{d+1} f = 0`. This is the two-sided form of the criterion of 2.3, and it allows evaluation at
  negative integers.
- **Quasipolynomials on `ℤ`** (`exists_quasipolynomial_iff_fwdDiff`). Over a field of characteristic
  `0`, `f : ℤ → K` is a quasipolynomial of quasiperiod `N` and degree at most `d` if and only if
  `Δ_N^{d+1} f = 0`.

Route: `Δ^{d+1}` is the polynomial `(X − 1)^{d+1}` in the shift, whose constant coefficient is a unit,
so a function that it annihilates is determined by its values at `0, …, d` (the argument of 2.5, for
values in an abelian group); both sides of Newton's expansion are annihilated and agree there by
Mathlib's Gregory–Newton formula. In characteristic `0` the expansion is a polynomial of degree at
most `d`. The last item is the case `N = 1` on each residue class modulo `N`.

*Source:* Stanley EC1, Proposition 1.9.2 (a)–(b), a.v. p. 87; Kauers–Paule, Theorem 3.1, p. 47, and
Beck–Sanyal, Proposition 4.1.3, p. 107, for sequences on `ℕ`; AxiomMath
`Counting/FiniteDifference.lean`.

*Needs:* §§2.3, 2.5, 2.8; Mathlib `fwdDiff`, `fwdDiff_iter_eq_sum_shift`,
`shift_eq_sum_fwdDiff_iter`, `Ring.choose`, `Ring.choose_succ_succ`,
`Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`.

**Checks.**
- `f(n) = n²` on `ℤ`: `Δf(n) = 2n + 1`, `Δ²f = 2`, `Δ³f = 0`.
- `f(n) = C(n, 2) = n(n − 1)/2` is integer-valued on `ℤ`, with `f(−1) = 1`.
- `f(n) = (n³ − n)/3`: `Δʲf(0) = 0, 0, 2, 2` for `j = 0, …, 3`, and `f(n) = 2C(n, 2) + 2C(n, 3)` for
  `−9 ≤ n < 9`.
- Negative control: `f(n) = n` for `n ≥ 0` and `f(n) = 0` for `n < 0` satisfies `Δ²f(n) = 0` for all
  `n ≥ 0`, but `Δ²f(−1) = 1`; it is a polynomial on `ℕ` and not on `ℤ`.
- Negative control: over `ℤ`, `C(n, 2)` has `Δ³f = 0` and is not the value of a polynomial with
  coefficients in `ℤ`, so Newton's expansion is the form valid over every ring.

### Dependencies

§§2.1–2.3 need Mathlib, Tau Ceti's closed form for linear recurrences (2.2 only) and
ClassicalArithmeticCompletion §2.27. §§2.4–2.10 also need ClassicalArithmeticCompletion §§2.1, 2.26,
HadamardProductsAndDFiniteSeries §2.3 (2.4 only), and Tau Ceti's automorphisms of `K(x)`, its
shift form of linear recurrences and its uniqueness of exponential polynomials.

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

### 6.5 Two-row tableaux and Dyck words

Let `T` be a standard Young tableau of shape `YoungDiagram.rect 2 n`, in Tau Ceti's form: a bijection
of the cells with `0, …, 2n − 1`, increasing along rows and down columns. Row `0` is the top row.

- **The word of rows** (`twoRowSteps`). For the entries `0, 1, …, 2n − 1` in order, record `U` when
  the entry is in the top row and `D` when it is in the bottom row.
- **The bijection** (`exists_equiv_twoRowSteps`). The word of rows of `T` is a Dyck word of
  semilength `n`, and `T ↦` its word is a bijection from the standard Young tableaux of shape
  `YoungDiagram.rect 2 n` onto the Dyck words of semilength `n`. In the inverse, the `j`-th `U`, for
  `j = 0, …, n − 1`, gives the entry of the cell `(0, j)` and the `j`-th `D` that of `(1, j)`.
- **Peaks are the changes of row from top to bottom** (`numPeaks_eq_card_top_to_bottom`). The steps
  at `j` and `j + 1` form a peak `U D` if and only if the entry `j` is in the top row and `j + 1` in the
  bottom row; so the number of peaks of the word is the number of such `j`.

Route: a filling of two rows that increases along the rows increases down the columns if and only if,
for every `j`, the `j`-th `U` comes before the `j`-th `D`, which says that every prefix of the word
has at least as many `U` as `D`.

*Source:* Stanley, Catalan Numbers, item 168, p. 44; Stanley EC2, Proposition 7.10.3 (c)–(d) (standard
tableaux of any shape as ballot sequences).

*Needs:* §§6.3–6.4; Tau Ceti `TauCeti.StandardYoungTableau`; Mathlib `DyckWord`,
`DyckWord.semilength`.

**Checks.**
- `n = 0`: the empty tableau gives the empty word.
- `n = 2`: the rows `0 1 / 2 3` give `U U D D`, with one peak, at `j = 1`; the rows `0 2 / 1 3` give
  `U D U D`, with two peaks, at `j = 0` and `j = 2`.
- The bijection gives a second proof of 6.3, with Mathlib's
  `DyckWord.card_dyckWord_semilength_eq_catalan`.
- By enumeration, the numbers of tableaux with `k = 1, …, n` changes from top to bottom are `1`;
  `1, 1`; `1, 3, 1`; `1, 6, 6, 1` for `n = 1, …, 4`.
- Negative control: counting every change of row gives `3` for `U D U D`, and counting the changes
  from bottom to top gives `1`.
- Negative control: the shape `(2, 1)` has a tableau with word `U D U`, which is not a Dyck word; the two
  rows must have equal length.

### 6.6 A triangle on every pair that crosses no member of a non-crossing set

*Needs:* §6.1.

- **Crossing pairs.** Pairs `(a, b)` and `(i, j)` of integers with `a < b` and `i < j` cross when
  `a < i < b < j` or `i < a < j < b`; for vertices of the convex `N`-gon this is `Polygon.Crosses`.
- **Splitting** (`exists_split_of_not_crosses`). Let `D` be a set of such pairs no two of which
  cross, and `a + 2 ≤ b` integers such that `(a, b)` crosses no member of `D`. Then some `m` with
  `a < m < b` has neither `(a, m)` nor `(m, b)` crossing a member of `D`.
- **Triangles of a triangulation.** In a triangulation of the convex `N`-gon, `N ≥ 3`, every
  diagonal `(a, b)` of the triangulation, and the side `(0, N − 1)`, is a side of a triangle with
  vertices `a < m < b` whose two other sides are sides of the polygon or diagonals of the
  triangulation. A prose corollary.

Route: let `m` be the largest integer with `a < m < b` such that `m = a + 1` or `(a, m) ∈ D`. Then
`(a, m)` crosses no member of `D`: for `m = a + 1` no integer lies strictly between `a` and `m`, and
otherwise `(a, m) ∈ D`. Let `(i, j) ∈ D` cross `(m, b)`. If `m < i < b < j`, then `(i, j)` crosses
`(a, b)`. If `i < m < j < b`, then `a < i` makes `(i, j)` cross `(a, m)`, `i < a` makes it cross
`(a, b)`, as `a < m < j < b`, and `i = a` gives `(a, j) ∈ D` with `m < j < b`, against the choice
of `m`. For a triangulation take for `D` its diagonals: `(a, b)` crosses none of them (for the side
`(0, N − 1)`, because no vertex lies outside `0, …, N − 1`), and each of `(a, m)` and `(m, b)` that
is not a side of the polygon is a diagonal, not being `(0, N − 1)` as `a < m < b`, that crosses no
diagonal of the triangulation, so it belongs to it by maximality.

**Checks.**
- For `D = {(0, 3)}` and `(a, b) = (0, 5)` the route takes `m = 3`, and `(0, 3)` and `(3, 5)` cross
  no member of `D`; `m = 1` would leave `(1, 5)`, which crosses `(0, 3)`.
- For every set `D` of pairwise non-crossing pairs `(i, j)` with `0 ≤ i < j ≤ 6` (25,216 sets) and
  every `(a, b)` with `0 ≤ a` and `a + 2 ≤ b ≤ 6` that crosses no member of `D` (164,992 cases), the
  route's `m` splits `(a, b)`.
- In the pentagon triangulated by `(0, 2)` and `(0, 3)`, the side `(0, 4)` lies in the triangle
  `0 < 3 < 4`.
- Negative control: `a + 2 ≤ b` is needed, as `(a, a + 1)` has no integer strictly inside.

### Dependencies

Layer 6 needs Mathlib's Catalan numbers and Dyck words and Tau Ceti's standard Young tableaux and
hook-length formula.

## Downstream consumers

- [LatticePointEnumeration](../LatticePointEnumeration/README.md): the involution and the values of
  rational series in several variables (2.4) for the reciprocity of cones; the polynomial case (2.3),
  quasipolynomials (2.8), and the exact form for products of denominators, the multiplicities and
  reciprocity (2.9) for Ehrhart quasipolynomials and magic squares.
- [LabelledPosetsAndRankSelection](../LabelledPosetsAndRankSelection/README.md): the involution in
  several variables and polynomial reciprocity (2.4) for the reciprocity of `(P, γ)`-partitions and
  order polynomials.
- [TableauEnumeration](../TableauEnumeration/README.md): the bijection of 6.5 and the Narayana count
  by peaks (6.4), from which it deduces the count of the tableaux of shape `(n, n)` by descents.
- [NoPatchRuleByDiagonalizationPartVI](../NoPatchRuleByDiagonalizationPartVI/README.md): the
  splitting of 6.6, for the compatible pairs of its non-crossing relations and their interval trees
  (3.2).

## Scope and ownership

The roadmap is complete when Tau Ceti proves every target above. `Suggested.lean` states the
headlines that carry a Lean name, each with every conclusion the README attaches to it; it is not
an exhaustive acceptance test, and the other headlines are targets of the same standing, stated
in prose: the exponential form of binomial inversion (1.2), the classification of permutations
by fixed points (1.3), the dual form of Möbius inversion (1.4), arithmetic Möbius inversion on
the divisor poset (1.5), the quotient form over a field (2.1), the closed form over a field of
characteristic `0` (2.2), the exact-degree criterion `P(1) ≠ 0` (2.3), the algebra of the values of
rational series and the comparison of the two involutions (2.4), the statements on the last
exceptional index and the criterion by degrees (2.6), the improper case, the first nonzero value and
the symmetry criterion (2.7), the closure properties, the periodic-coefficient form and the degree
of quasipolynomials (2.8), the closed form over the roots of unity (2.9), sequences of fixed length
(3.2), the constructions SETₖ and CYCₖ (4.3, 4.4), the compositional formula (4.5), the product
form and the agreement with Butcher trees (5.2), the other patterns of length `3` (6.2), and the
sum and symmetry of the Narayana numbers (6.4).

Owned here:
- the converse halves of the convergence criteria for sums and products of power series;
- subset and binomial inversion, the product of exponential generating functions, Möbius inversion
  with finite principal ideals without assuming a bottom element, and the decidability, the
  intervals and the Möbius function of the divisor poset, on Tau Ceti's type;
- rational generating functions over a commutative ring and the polynomial case with the value
  `P(1)`;
- the substitution `x ↦ 1/x` on rational functions in several variables, the value of a rational
  series as a rational function, and polynomial reciprocity;
- sequences on `ℤ` annihilated by a polynomial in the shift, the exceptional prefix, the minimal
  eventual recurrence of a rational series, and Popoviciu's reciprocity;
- quasipolynomials, their least quasiperiod and their generating functions, and the criteria for
  polynomials and quasipolynomials on `ℤ` by iterated differences;
- unlabelled classes with `SEQ`, `MSET`, `PSET`, `MSET₂` and `CYC`, the dilation sums, and the
  necklace count;
- labelled classes with the labelled product, `SEQ`, `SET` (as block products and in exponential
  form) and `CYC`;
- the four classes of unlabelled trees, Pólya's equation in exponential form, the dissymmetry
  theorem and Otter's formula;
- triangulations, pattern containment and `231`-avoidance, the rectangular Young diagram and the
  tableaux of shape `(n, n)` with their bijection to Dyck words, and the Narayana numbers with peaks
  and their generating function.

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
- [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.1 (the minimal
  polynomial of a sequence): Section 2.6 computes it for a rational series and defines no second one.
- [HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md) 2.3 (rational
  series in several variables) for 2.4. Its 2.1 owns the space spanned by the shifts of a rational
  series and its 2.2 the Hadamard product.
- Tau Ceti's automorphism of `K(x)` exchanging `0` and `∞`, for 2.4.
- [RungeKuttaOrderTheoryAndBSeries](../RungeKuttaOrderTheoryAndBSeries/README.md) 2.3 (Butcher
  trees, `θ_n` and their product form); the trees here are isomorphism classes of graphs on
  `Fin n`, and their agreement with `θ_n` is a prose corollary.

Nearby owners, not used by any route:
- [LatticePointEnumeration](../LatticePointEnumeration/README.md) owns the generating functions of
  integer points of cones and polytopes, Ehrhart's theorems and magic squares;
  [LabelledPosetsAndRankSelection](../LabelledPosetsAndRankSelection/README.md) owns
  order polynomials and rank selection, on the `(P, γ)`-partitions of SymmetricFunctions §5.2; and
  [TableauEnumeration](../TableauEnumeration/README.md) owns the enumeration of tableaux by
  descents, its case of shape `(n, n)` included.
- ClassicalArithmeticCompletion 3.38 owns the Gregory–Newton expansion of a polynomial in `K[X]`;
  2.10 is the form for functions on `ℤ` with values in an abelian group, with its converse.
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
  used in 1.2, 2.3, 2.4, 2.9 and 2.10; `Ring.choose` with `Ring.choose_succ_succ` (binomial
  coefficients of integers); used in 2.10.
- Convergence: `PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top` and
  `PowerSeries.WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top`, the sufficiency
  halves of 0.1.
- Rational functions: `RatFunc.intDegree`, `RatFunc.coe_coe`, `IsFractionRing.liftAlgHom`,
  `MvPolynomial.uniqueAlgEquiv`, `Polynomial.reflect`; used in 2.4–2.7.
- Quasipolynomials: `ZMod.castHom`, `Polynomial.eq_of_infinite_eval_eq`,
  `Polynomial.nthRootsFinset`, `Polynomial.rootMultiplicity`; used in 2.8–2.9.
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
  solutions are the exponential polynomials; used in 2.2 and 2.9.
- `LinearRecurrence.isSolution_iff_aeval_charPoly_apply` (solutions are the sequences on `ℕ`
  annihilated by the characteristic polynomial at the shift) and
  `LinearRecurrence.isSolution_eval_mul_pow` (`n ↦ p(n)θⁿ` is a solution when `deg p` is below the
  multiplicity of `θ`), over a commutative ring; used in 2.5.
- `TauCeti.sum_eval_mul_pow_eq_iff`: the polynomial coefficients of an exponential polynomial with
  distinct nonzero bases are unique; used in 2.6 and 2.9.
- `TauCeti.RatFunc.branchPointAut` with `branchPointAut_swap_zero_two_X` and
  `branchPointAut_swap_zero_two_symm`: the automorphism of `K(x)` over `K` that exchanges `0` and
  `∞`, `x ↦ x⁻¹`, its own inverse; used in 2.4.
- `TauCeti.StandardYoungTableau`: bijective labellings of the cells of a Young diagram by
  `Fin μ.card`, increasing along rows and columns; used in 6.5.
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
polynomial is `p`. Used in 2.1, 2.2, 2.5. Its 2.1 supplies the minimal polynomial of a sequence over a
field, with the criterion that a polynomial generates relations if and only if it is a multiple of
it; used in 2.6. Its 2.26 supplies `Sequences.IsRational`, its closure properties, and the
agreement with the image of `K(x)` in the Laurent series; used in 2.4, 2.6, 2.7.

### From HadamardProductsAndDFiniteSeries

[HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md) 2.3: the predicate
`MvPowerSeries.IsRational F`, that `Q · F = P` for polynomials with `Q ≠ 0`, copied verbatim, and its
closure under sums and products. Used in 2.4.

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

The sections 0.1, 2.4–2.10 have a second formalization, *Enumerative Combinatorics in Lean 4* by Axiom Math
(https://github.com/AxiomMath/EnumerativeCombinatorics, Apache-2.0, commit 21382f1), whose files the
*Source:* lines name relative to `EnumerativeCombinatorics/`. Its statements are over fields in
places where those above are over commutative rings, and its definitions are not prescriptive.

## References

- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007. Used:
  (12), pp. 64–65; Theorem 5.1, p. 184; Theorem 5.3, p. 185.
- M. Beck and S. Robins, *Computing the Continuous Discretely: Integer-Point Enumeration in
  Polyhedra*, 2nd ed., Undergraduate Texts in Mathematics, Springer, 2015. Used: §3.8 and Lemma 3.24,
  p. 80, in the authors' electronic version (https://matthbeck.github.io/ccd.html).
- M. Beck and R. Sanyal, *Combinatorial Reciprocity Theorems: An Invitation to Enumerative Geometric
  Combinatorics*, Graduate Studies in Mathematics 195, American Mathematical Society, 2018. Used:
  Proposition 4.1.3, p. 107; Propositions 4.1.4–4.1.5, pp. 109–110; (4.1.12) and Theorem 4.1.6, p. 111;
  Corollary 4.1.8, p. 112; §4.3, p. 116; Proposition 4.5.1, pp. 120–121.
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
  Computation, Springer, 2011. Used: Theorem 3.1, p. 47; Theorem 4.3, p. 74.
- B. Sambale, *An invitation to formal power series*, arXiv:2205.00879. Used: Lemma 2.10 and the
  paragraph before it.
- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge Studies in Advanced
  Mathematics 49, Cambridge University Press, 2012. Used: Theorem 2.1.1, p. 195; (2.8), p. 197;
  (2.9)–(2.10) and Example 2.2.1, pp. 198–199; Proposition 3.7.1, p. 264; Proposition 3.7.2, p. 265;
  Example 3.8.4, pp. 267–268; Theorem 4.1.1, pp. 464–465; Example 4.1.3, pp. 466–467; Corollary
  4.3.1 and the remark after it, p. 472. Pages marked “a.v.” are those of the author's version of
  15 July 2011 (https://math.mit.edu/~rstan/ec/), whose numbering of results agrees with the printed
  edition: Propositions 1.1.8–1.1.9, p. 15; Proposition 1.9.2, p. 87; Lemma 3.15.11, p. 347; Corollary
  4.2.1, Proposition 4.2.2 and (4.8), pp. 539–540; Proposition 4.2.3, Corollary 4.2.4 and the remark
  before Proposition 4.2.5, pp. 541–542; Proposition 4.4.1, p. 546; Notes, p. 597.
- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, 2nd ed., Cambridge Studies in Advanced
  Mathematics 208, Cambridge University Press, 2023. Used: Proposition 5.1.1, pp. 1–2;
  Theorem 5.1.4, p. 3; Proposition 7.10.3.
- R. P. Stanley, *Catalan Numbers*, Cambridge University Press, 2015. Used: Theorem 1.5.1, p. 8;
  item 1, p. 15; item 116, p. 37, solution p. 79; item 168, p. 44; A46(a), pp. 124–125;
  A46(b), (4.16), p. 125.
