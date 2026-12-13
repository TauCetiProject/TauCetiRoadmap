# Roadmap: balls into bins and two choices

**Summary.** Balls are thrown one after another into `n` bins. In the classical model each ball
chooses its bin uniformly at random, independently of the others; in the `d`-choice model each ball
is offered `d` bins, drawn independently and uniformly with replacement, and an online rule places
it into one of them. This roadmap studies the largest load of both models and the number of balls
needed to fill every bin. Probabilities are those of the uniform law on the finite set of
outcomes; bounds are inequalities for each `n` or limits as `n → ∞`.

- *One choice.* For `n` balls in `n` bins and every `ε > 0`, the probability that the largest
  load lies strictly between `(1 − ε) log n / log log n` and `(1 + ε) log n / log log n` tends to
  `1`.
- *Covering every bin.* Let `r ≥ 1`, `x` real, and let the number of balls `N(n)` differ from
  `n log n + (r − 1) n log log n + x n` by `o(n)`. The probability that each of `n` bins receives
  at least `r` of `N(n)` balls tends to `exp(−e^(−x)/(r − 1)!)` (Erdős and Rényi). For `r = 1`
  this is the limit law of the coupon collector's time.
- *Two choices.* For `d ≥ 2` there is a constant `C` such that, for all large `n` and every rule
  placing each ball into a least loaded offered bin, `n` balls in `n` bins leave a largest load of
  at least `log log n / log d + C` with probability at most `C (log n)^d / n`, and a largest load
  below `log log n / log d − C` with probability at most `1/n` (Azar, Broder, Karlin and Upfal).
- *Greedy is optimal.* For any numbers of balls, bins and choices, every `k`, every greedy rule
  and every online rule, the probability that the largest load exceeds `k` is no larger under the
  greedy rule.

The tools are proved here: Chernoff bounds for the binomial law, the domination of adapted
indicators by a binomial law, and a Poissonization inequality comparing the loads with
independent Poisson loads. The roadmap builds on Mathlib's binomial and Poisson laws, its uniform
law on finite sets, its exponential Chernoff bound and its Stirling sequence, and on Tau Ceti's
binomial and multinomial laws. Load vectors are
compared by weak majorization, in the form used by MeansMajorizationAndDiscreteInequalities.
PoissonApproximation, which approximates the number of empty boxes by a Poisson law, is the
neighbouring roadmap on occupancy.

Layer 1 proves the two probabilistic tools. Layer 2 treats one choice: Poissonization, finite tail
bounds for the largest load and the `log n / log log n` law. Layer 3 proves the Erdős–Rényi limit.
Layer 4 treats `d` choices: majorization, the optimality of greedy rules and the two bounds of
Azar, Broder, Karlin and Upfal. Layers 2 and 3 do not use Layer 1; the two bounds of Layer 4 use
Layer 1 and no other layer.

## Conventions

- **One choice.** An outcome of `m` balls in `n` bins is `ω : Fin m → Fin n`, the bin of each
  ball. `load ω j` is the number of balls in bin `j`, and `maxLoad L` is the largest entry of a
  load vector `L : Fin n → ℕ`, with value `0` when `n = 0`.
- **Uniform law.** Probabilities are `(uniformOn Set.univ).real` of events, where `uniformOn` is
  Mathlib's uniform law on a finite type; on an empty type it is the zero measure, so every
  probability on `Fin m → Fin 0` with `m ≥ 1` is `0`. The measurable structure on `Fin n` is
  discrete.
- **`d` choices.** An outcome of `m` balls is `c : Fin m → Fin d → Fin n`, the `d` bins offered to
  each ball; the same bin may be offered twice. An `AllocationRule n d` receives the time `t`, the
  offers to the first `t` balls, the current load vector and the offer to ball `t + 1`, and returns
  the index of the offered bin that takes the ball. It may use the whole history, so it describes
  every deterministic online placement. `allocLoads A t c` is the load vector after the first `t`
  balls. A rule is greedy (`IsGreedy`) if it always chooses an offered bin of least current load;
  ties may be broken in any way, and the statements hold for every greedy rule. For `d = 0` there
  is no rule, and the statements about rules are empty.
- **Heights and counts.** In routes, the height of a ball is the load of its bin just after it is
  placed; the largest load is the largest height. For a time `t` (the number of balls placed),
  `ν_i(t)` is the number of bins with load at least `i` and `μ_i(t)` the number of balls of height
  at least `i`; for `i ≥ 1`, `ν_i(t) ≤ μ_i(t)` (a bin of load at least `i` holds a ball of height
  `i`), and both are nondecreasing in `t`.
- **Logarithms** are natural. Statements about large `n` contain `log log n`, which Lean evaluates
  for every `n` (with `log 0 = 0`); only its values for large `n` matter. In 4.4, for `d = 1` the
  quotient by `log 1 = 0` is `0` in Lean and the statement holds with any `C ≥ 0`; it has content
  for `d ≥ 2`.
- **Binomial and Poisson laws.** `Bin(N, p)` is Mathlib's `ProbabilityTheory.binomial N p` on `ℕ`
  with `p : unitInterval`; `Po(λ)` is Mathlib's `ProbabilityTheory.poissonMeasure λ` with
  `λ : ℝ≥0`. In 1.1, `(N p / t)^t` is the real power, with `x / 0 = 0` and `0^0 = 1`.

## Layer 1: binomial tails and adapted indicators

### 1.1 Chernoff bounds for the binomial law

Prove `binomial_chernoff`: let `B ~ Bin(N, p)` and `μ = N p`. For real `t ≥ μ`,
`P(B ≥ t) ≤ (μ/t)^t e^(t − μ)`; for `0 ≤ t ≤ μ`, `P(B ≤ t) ≤ (μ/t)^t e^(t − μ)`. (The two bounds
are stated in Mitzenmacher–Richa–Sitaraman, Lemma 3, (1) and (2), with a reference for the
proof. Proved here.)

Route. By Tau Ceti's `TauCeti.Probability.mgf_id_map_cast_binomial` (or directly from
`binomial_eq_sum_dirac` and `add_pow`), the moment generating function is
`E e^(sB) = (1 − p + p e^s)^N`, which is at most `exp(μ (e^s − 1))` by
`Real.add_one_le_exp`. Upper tail: if `μ = 0` then `B = 0` almost surely, so `P(B ≥ t)` is `0` for
`t > 0`, and for `t = 0` the bound is `1`. If `t ≥ μ > 0`, apply `measure_ge_le_exp_mul_mgf` with
`s = log(t/μ) ≥ 0`: the bound is `e^(−st) exp(μ(t/μ − 1)) = (μ/t)^t e^(t − μ)`. Lower tail: for
`t = 0`, `P(B ≤ 0) = (1 − p)^N ≤ e^(−μ)`, which is the bound. For `0 < t ≤ μ`, apply
`measure_le_le_exp_mul_mgf` with `s = log(t/μ) ≤ 0`; the same computation gives the bound.

Consequences used in Layer 4: `P(B ≥ e μ) ≤ e^(−μ)` (take `t = e μ`), and
`P(B ≤ μ/2) ≤ e^(−μ(1 − log 2)/2) ≤ e^(−μ/8)` (take `t = μ/2`; `(1 − log 2)/2 > 0.15`). For fixed
`t > 0`, the bound `μ^t e^(−μ) t^(−t) e^t` is nondecreasing in `μ` on `[0, t]`.

**Checks.**

- The hypothesis `0 ≤ t` of the lower tail is needed: for `N = 1`, `p = 1/2`, `t = −1`, the left
  side is `P(B ≤ −1) = 0`, while the real power of the negative base `μ/t = −1/2` with exponent
  `−1` is `−2`, so the right side is `−2 e^(−3/2) < 0`.
- At `N = 4`, `p = 1/2`, `t = 4`: `P(B ≥ 4) = 1/16` and the bound is `(1/2)^4 e^2 = e²/16`.

*Needs:* Tau Ceti `TauCeti.Probability.mgf_id_map_cast_binomial`; Mathlib `binomial_eq_sum_dirac`,
`add_pow`, `Real.add_one_le_exp`,
`measure_ge_le_exp_mul_mgf`, `measure_le_le_exp_mul_mgf`.

### 1.2 Adapted indicators are dominated by a binomial law

Prove `card_adapted_le_binomial`: let `α` be a finite type, consider the uniform law on
`Fin N → α`, let `S` be a set of times and let `Y t` (for `t : Fin N`) be indicators such that
`Y t ω` depends only on the coordinates `ω s` with `s ≤ t`. Write `C = #{t ∈ S | Y t ω}`.

- If for every `t ∈ S` and every `ω` at most a proportion `p` of the values `a ∈ α` give
  `Y t (ω with coordinate t replaced by a) = true`, then `P(C ≥ k) ≤ P(B ≥ k)` for every `k`, with
  `B ~ Bin(#S, p)`.
- If that proportion is always at least `p`, then `P(C ≤ k) ≤ P(B ≤ k)` for every `k`.

The statement compares counts of outcomes, so it holds for empty `α`. (Azar–Broder–Karlin–Upfal,
Lemma 3.1, and Mitzenmacher–Richa–Sitaraman, Lemma 2, state it without proof. Proved here.)

Route. List `S` as `t₁ < ⋯ < t_M` and let `C_j` count the `true` values among the first `j` of
them; `C_j` depends only on the coordinates up to `t_j`. For `j ≤ M` let
`g_j(c) = P(c + B_{M−j} ≥ k)` with `B_r ~ Bin(r, p)`; `g_j` is nondecreasing in `c`, and Pascal's
rule (`Nat.choose_succ_succ` with `binomial_real_singleton`) gives
`g_{j−1}(c) = p g_j(c + 1) + (1 − p) g_j(c)`. Fix all coordinates except `t_j` and average over
the coordinate `t_j`: `C_{j−1}` is fixed, and `Y t_j` is `true` for a proportion `q ≤ p` of the
values, so the average of `g_j(C_j)` is `q g_j(C_{j−1} + 1) + (1 − q) g_j(C_{j−1})`, which is at
most `g_{j−1}(C_{j−1})` because `g_j(c + 1) ≥ g_j(c)`. The uniform law on `Fin N → α` is the
product of uniform laws on the coordinates, so averaging over all outcomes gives
`E g_j(C_j) ≤ E g_{j−1}(C_{j−1})`. Chaining, `P(C_M ≥ k) = E g_M(C_M) ≤ g_0(0) = P(B_M ≥ k)`. The
lower tail is the same argument with `g_j(c) = P(c + B_{M−j} ≤ k)`, which is nonincreasing in `c`.
When `α` is empty, both sides are `0` for `N ≥ 1`, and for `N = 0` both sides are the indicator of
`k = 0` (upper tail) or `1` (lower tail).

**Checks.**

- The adaptedness hypothesis is needed: with `N = 2`, `α = Bool`, `S = {0, 1}`, `p = 1/2` and
  `Y 0 ω = Y 1 ω = (ω 0 = ω 1)`, each proportion is exactly `1/2`, but `Y 0` looks at the later
  coordinate. Then `P(C ≥ 2) = 1/2`, while `P(B ≥ 2) = 1/4` for `B ~ Bin(2, 1/2)`.

*Needs:* Mathlib `binomial_real_singleton`, `Nat.choose_succ_succ`, `uniformOn_univ`.

### Examples

For `N = 3`, `p = 1/3` and `Y t` the indicator that coordinate `t` of `ω : Fin 3 → Fin 3` is `0`,
the count `C` has exactly the law `Bin(3, 1/3)`, and both parts of 1.2 hold with equality.

### Dependencies

Mathlib and one Tau Ceti declaration (see the *Needs:* lines); no other layer.

## Layer 2: one choice

### 2.1 Poissonization

Define `load ω j`, the number of balls in bin `j`, and `maxLoad L`, the largest entry of `L`.
Prove `lintegral_load_le_poisson`: for `m ≥ 1` balls, `n` bins and every function
`f : (Fin n → ℕ) → [0, ∞]` of the load vector,

    E f(load) ≤ e √m · E f(Y)

where the right expectation is over `n` independent `Po(m/n)` loads `Y`. (Mitzenmacher's thesis,
Theorem 2.11, p. 28, proves the same inequality with the factor `√(2π e m)`, adapting an argument of
Gonnet; the factor `e √m` comes from the Stirling bound below. Proved here.)

Route. If `n = 0`, the sample space `Fin m → Fin 0` is empty and the left side is `0`. Let
`n ≥ 1` and `x : Fin n → ℕ` with `Σ x_j = m`. The outcomes with load vector `x` are obtained by
choosing which `x_0` balls go to the first bin and distributing the others, so by induction on
`n` their number is `m! / ∏ x_j!` (`Nat.multinomial_spec`); the exact probability of `x` is
`m! / (∏ x_j! n^m)`. By `Measure.pi_pi` and `poissonMeasure_real_singleton`, the Poisson
probability of `x` is `∏ e^(−m/n) (m/n)^(x_j)/x_j! = e^(−m) m^m / (n^m ∏ x_j!)`. The ratio is
`m! e^m / m^m`. Since `stirlingSeq k = k! / (√(2k) (k/e)^k)` is nonincreasing for `k ≥ 1`
(`Stirling.stirlingSeq'_antitone`) with `stirlingSeq 1 = e/√2` (`Stirling.stirlingSeq_one`), we
get `m! ≤ e √m (m/e)^m`, so the ratio is at most `e √m`. Both expectations are sums over the
countable discrete space `Fin n → ℕ` (`lintegral_countable'`); the exact law is carried by the
vectors of sum `m`, and comparing term by term gives the inequality. Equivalently, in Tau Ceti's
terms, the exact law of the load vector is the multinomial law of `m` trials with equal weights
(`TauCeti.Probability.multinomialMeasure_singleton` and the count above), and the product of the
Poisson laws restricted to the vectors of sum `m` is `Po(m){m}` times that multinomial law
(`TauCeti.Probability.restrict_pi_poissonMeasure_mul_weights` with `r = m`), so the ratio is
`1/Po(m){m} = m! e^m / m^m`.

**Checks.**

- `m ≥ 1` is needed: for `m = 0`, `n = 1` and `f = 1`, the left side is `1` and the right side is
  `e · 0 · 1 = 0`.
- The factor is attained at `m = 1`: for one ball and `f` the indicator of the vector `e_j`, the
  exact probability is `1/n` and the Poisson probability is `e^(−1)/n`.

*Needs:* Mathlib `Nat.multinomial_spec`, `Measure.pi_pi`, `poissonMeasure_real_singleton`,
`Stirling.stirlingSeq'_antitone`, `Stirling.stirlingSeq_one`, `lintegral_countable'`; optionally
Tau Ceti `TauCeti.Probability.multinomialMeasure_singleton`,
`TauCeti.Probability.restrict_pi_poissonMeasure_mul_weights`.

### 2.2 Finite tail bounds for the largest load

Prove `maxLoad_tails`: for `m` balls in `n` bins and every `k`,

- if `n ≥ 1`, `P(maxLoad ≥ k) ≤ n (m/n)^k / k!`;
- if `m ≥ 1`, `P(maxLoad < k) ≤ e √m · exp(−n (m/n)^k e^(−m/n) / k!)`.

(Mitzenmacher's thesis, Lemmas 2.13 and 2.14, pp. 30–31, proves order-of-magnitude bounds for
the largest load through Poissonization; the second bound here is that argument with explicit
constants, and the first is a union bound. Proved here with the constants above.)

Route. First bound: a bin holds at least `k` balls only if some `k` balls all land in it, so its
probability is at most `C(m, k) n^(−k) ≤ m^k / (k! n^k)`; sum over the `n` bins. Second bound:
apply 2.1 to the indicator of `{x | x_j < k for all j}`. Under independent `Po(m/n)` loads this
event has probability `P(Po(m/n) < k)^n` (`Measure.pi_pi`), and
`P(Po(m/n) < k) ≤ 1 − e^(−m/n) (m/n)^k / k!` (drop all masses at `j ≥ k` but the one at `k`). Then
`(1 − a)^n ≤ e^(−n a)` for `0 ≤ a ≤ 1` (`Real.add_one_le_exp`).

**Checks.**

- For `m = n = 4`: `P(maxLoad ≥ 3) = 13/64` (`48` outcomes with a bin of load `3`, `4` with a bin
  of load `4`), and the first bound gives `4/6`.
- The hypothesis `n ≥ 1` of the first bound is needed: for `m = n = k = 0` there is one outcome,
  with largest load `0`, so the left side is `1` and the right side is `0`.
- The hypothesis `m ≥ 1` of the second bound is needed: for `m = 0`, `n = 1`, `k = 1` the left
  side is `1` and the right side is `0`.

*Needs:* 2.1; Mathlib `Measure.pi_pi`, `poissonMeasure_real_singleton`, `Real.add_one_le_exp`.

### 2.3 The largest load is `log n / log log n`

Prove `tendsto_maxLoad_log_div_log_log`: for every `ε > 0`, with `L(n) = log n / log log n`, the
probability that `n` balls in `n` bins have largest load strictly between `(1 − ε) L(n)` and
`(1 + ε) L(n)` tends to `1`. (Raab–Steger, Section 4, equation (6), by the second moment method;
Azar–Broder–Karlin–Upfal, Section 1, recall it as a classical result and credit Gonnet with a
sharper asymptotic. Proved here, from 2.2.)

Route. Take `n ≥ 16`, so that `log log n ≥ 1` and `1 ≤ L(n) ≤ log n`; `L(n) → ∞`.

- Upper. Let `k = ⌈(1 + ε) L⌉`. For an integer load, `maxLoad ≥ (1 + ε) L` means
  `maxLoad ≥ k`, of probability at most `n / k!` by 2.2 with `m = n`. From
  `k^k / k! ≤ e^k` (`Real.pow_div_factorial_le_exp`), `log k! ≥ k(log k − 1)`, which is
  nondecreasing in `k ≥ 1`, so `log k! ≥ (1 + ε) L (log L − 1) = (1 + ε)(1 − δ_n) log n` with
  `δ_n = (log log log n + 1)/log log n → 0`. Hence `log(n/k!) ≤ log n (1 − (1 + ε)(1 − δ_n))`,
  which tends to `−∞`.
- Lower. If `ε ≥ 1`, then `(1 − ε) L ≤ 0 < 1 ≤ maxLoad` for every outcome. If `ε < 1`, let
  `k = ⌊(1 − ε) L⌋ + 1`, so `maxLoad ≤ (1 − ε) L` means `maxLoad < k`, of probability at most
  `e √n exp(−n/(e k!))` by 2.2 with `m = n`. For large `n`, `k ≤ (1 − ε) L + 1 ≤ (1 − ε/2) L`, and
  `log k ≤ log L ≤ log log n`, so `k! ≤ k^k ≤ n^(1 − ε/2)`; the bound is at most
  `e √n exp(−n^(ε/2)/e) → 0`.

The probability of the intersection is at least one minus the two failure probabilities.

*Needs:* 2.2; Mathlib `Real.pow_div_factorial_le_exp`.

### Examples

Two balls in two bins: the largest load is `2` with probability `1/2`, and the first bound of 2.2
at `k = 2` gives `1`. Three balls in three bins: the largest load is `1, 2, 3` with probabilities
`2/9, 2/3, 1/9`. One ball: the exact law of the load vector and the Poisson law differ by the
factor `e` on each vector `e_j`, as in the second Check of 2.1.

### Dependencies

2.2 uses 2.1; 2.3 uses 2.2. No other layer.

## Layer 3: covering every bin `r` times

### 3.1 The Erdős–Rényi limit

Prove `tendsto_forall_le_load`: let `r ≥ 1`, `x` real, and `N : ℕ → ℕ` with
`(N(n) − n log n − (r − 1) n log log n − x n)/n → 0`. Then the probability that each of the `n`
bins receives at least `r` of `N(n)` balls tends to `exp(−e^(−x)/(r − 1)!)`. With `r = 1`, the
event is that the coupon collector's time `T_n` is at most `N(n)`, and the limit
`P(T_n ≤ n log n + x n + o(n)) → exp(−e^(−x))` follows. (Erdős–Rényi 1961, formula (2), with the
proof on pp. 216–217, formulas (8) to (14).)

Route, after Erdős and Rényi. Write `N = N(n)`, `λ = e^(−x)/(r − 1)!`, and let `A_j` be the event
that bin `j` holds exactly `r − 1` balls.

- No bin has at most `r − 2` balls, with probability tending to `1` (empty for `r = 1`): the
  expected number of such bins is `n Σ_{i ≤ r−2} C(N, i) n^(−i) (1 − 1/n)^(N−i)`, and each term is
  at most `n (N/n)^i e^(−(N−i)/n)/i!`, which is of order `(log n)^(i − r + 1) → 0`.
- For fixed `k`, `S_k = C(n, k) P(A_1 ∩ ⋯ ∩ A_k)` tends to `λ^k / k!`. Indeed
  `P(A_1 ∩ ⋯ ∩ A_k) = N! / ((r − 1)!^k (N − (r − 1)k)!) · n^(−(r−1)k) (1 − k/n)^(N − (r−1)k)`;
  as `n → ∞`, `C(n, k) ~ n^k/k!`, `N!/(N − (r − 1)k)! ~ N^((r−1)k)` and
  `(1 − k/n)^(N − (r−1)k) ~ e^(−kN/n)`, while `N/n = log n + (r − 1) log log n + x + o(1)`.
- Bonferroni: with `R` the number of events `A_j` that occur, `Σ_{k=0}^{K} (−1)^k C(R, k)` equals
  `1` if `R = 0` and `(−1)^K C(R − 1, K)` if `R ≥ 1` (induction on `K` with Pascal's rule), and the
  expectation of `C(R, k)`, the number of `k`-sets of bins all of whose events occur, is `S_k` by
  symmetry of the bins. So the partial sums `Σ_{k ≤ K} (−1)^k S_k` are upper bounds of
  `P(R = 0)` for even `K` and lower bounds for odd `K`. Letting `n → ∞` and then `K → ∞` gives
  `P(R = 0) → e^(−λ)`.
- Every bin has at least `r` balls exactly when `R = 0` and no bin has at most `r − 2` balls, so
  its probability differs from `P(R = 0)` by at most the probability of the first item.

**Checks.**

- For `r = 1` the probability is `Σ_{k=0}^{n} (−1)^k C(n, k) (1 − k/n)^N`: for `n = 2`, `N = 3`
  it is `3/4`, and for `n = 3`, `N = 5` it is `50/81`, as enumeration of the outcomes confirms.
- The hypothesis `r ≥ 1` is needed: for `r = 0` the event always holds, so the limit is `1`, while
  the formula gives `exp(−e^(−x))` because `0 − 1 = 0` in `ℕ` and `0! = 1`; the hypothesis on
  `N` with `r = 0` holds for `N(n) = ⌊n log n − n log log n + x n⌋₊`.

*Needs:* Mathlib `Nat.choose_succ_succ`.

### Examples

For `n = 3` bins and `N = 4` balls, every bin is hit with probability `36/81 = 4/9`.

### Dependencies

Mathlib only. The case `r = 1` uses no other layer either.

## Layer 4: `d` choices

### 4.1 Majorization

Load vectors are compared by weak majorization. `maxSubsetSum` and `WeaklyMajorizes` are copied
verbatim from MeansMajorizationAndDiscreteInequalities, Layer 4.1, which states them for an
additive commutative monoid with a linear order; here they are used on `ℕ`-valued vectors indexed
by `Fin n`. For `j < n`, `maxSubsetSum j u` is the largest sum of `j` entries of `u`, and
`WeaklyMajorizes u v` (`u ≺_w v`) says that `∑ u ≤ ∑ v` and `maxSubsetSum j u ≤ maxSubsetSum j v`
for every `j < n`; in the source's words, `v` majorizes `u`. Write `S_j(u)` for the largest sum of
`j` entries for every `0 ≤ j ≤ n` (so `S_n(u) = ∑ u`). Prove `weaklyMajorizes_add_single`: if `u`
and `v` are nonincreasing and `u ≺_w v`, then for every index `i`, `u + e_i ≺_w v + e_i`.
(Azar–Broder–Karlin–Upfal, Lemma 3.4, p. 187.)

Route, as in the source. For a nonincreasing vector, `S_j(u)` is the sum of the first `j` entries
`u_0, …, u_(j−1)` (exchange an entry outside the first `j` for a missing one inside without
decreasing the sum). For every `j`, `S_j(u) ≤ S_j(u + e_i) ≤ S_j(u) + 1`. Fix `1 ≤ j ≤ n`. If
`S_j(v) > S_j(u)`, the claim at `j` follows. Let `S_j(v) = S_j(u)`.

- If `i < j`, both sides increase by `1`.
- If `i ≥ j` and `u_(j−1) > u_i`, then `S_j(u + e_i) = S_j(u) ≤ S_j(v + e_i)`.
- If `i ≥ j` and `u_(j−1) = u_j = ⋯ = u_i`: from `S_(j−1)(v) ≥ S_(j−1)(u)` and
  `S_j(v) = S_j(u)`, `v_(j−1) ≤ u_(j−1)`; from `S_(i+1)(v) ≥ S_(i+1)(u)`,
  `v_j + ⋯ + v_i ≥ (i − j + 1) u_i`, while each of these entries is at most
  `v_(j−1) ≤ u_(j−1) = u_i`. Hence `v_(j−1) = v_j = ⋯ = v_i`, and both sides increase by `1`.

Majorization in these terms only depends on the multiset of entries and is transitive (both by
unfolding the definitions).

**Checks.**

- Indices start at `0`. Sortedness is needed: `(0, 1)` and `(1, 0)` weakly majorize each other,
  but `(1, 0) + e_0 = (2, 0)` is not weakly majorized by `(0, 1) + e_0 = (1, 1)`, since the
  largest entries are `2 > 1`.
- `(2, 1, 1) ≺_w (3, 1, 0)`, and adding `e_2` gives `(2, 1, 2)` and `(3, 1, 1)`, whose largest
  sums of `1, 2, 3` entries are `2, 4, 5` and `3, 4, 5`.

*Needs:* nothing beyond the definitions.

### 4.2 Greedy rules are optimal

Define `AllocationRule n d`, `allocLoads` and `IsGreedy` as in the Conventions. Prove
`greedy_maxLoad_tail_le`: for every greedy rule `G`, every rule `A`, every `m` and every `k`,
`P(maxLoad (allocLoads G m c) > k) ≤ P(maxLoad (allocLoads A m c) > k)` under the uniform law on
offers `c`. (Azar–Broder–Karlin–Upfal, Theorem 3.5, p. 188, for `d = 2`, with the remark that larger
`d` is analogous, and Corollary 3.6, p. 189.)

Route. Write `x ≼ y` for `WeaklyMajorizes x y`; it only depends on the multisets of entries and is
transitive (4.1). Two facts: (i) 4.1; (ii) if `u_a ≥ u_b` then `u + e_b ≼ u + e_a` (a `j`-set
containing `b` but not `a` gains by exchanging `b` for `a`). Construct by induction on `t`
bijections `f_t` of the offers to `t` balls such that `allocLoads G t c ≼ allocLoads A t (f_t c)`.
Given `c`, let `σ` and `π` be permutations of the bins listing the loads of `G` on `c` and of `A` on
`f_t c` in nonincreasing order, and send an offer `ch` to ball `t + 1` to `π ∘ σ⁻¹ ∘ ch`; for fixed
`c` this is a bijection of offers, so `f_{t+1}` is a bijection. In rank coordinates let `g` and `a`
be the two sorted load vectors and `ρ` the largest rank among the offered bins. The greedy rule
places the ball into an offered bin of least load, whose load equals `g_ρ`, so the new `G` loads are
a rearrangement of `g + e_ρ`. The rule `A` places it at some offered rank `ρ' ≤ ρ`, so `a_ρ' ≥ a_ρ`.
Then `g + e_ρ ≼ a + e_ρ` (4.1) and `a + e_ρ ≼ a + e_ρ'` (fact (ii)). Finally, for `n ≥ 1`,
`maxLoad L = maxSubsetSum 1 L`, so majorization gives `maxLoad (G on c) ≤ maxLoad (A on f_m c)`, and
the bijection `f_m` preserves the uniform law (`uniformOn_univ`). For `n = 0` and `m ≥ 1` both sides
are `0`.

**Checks.**

- The greedy hypothesis is needed: with `n = d = m = 2`, the greedy rule gives a largest load `2`
  with probability `1/4` (the second ball must be offered the first ball's bin twice), while the
  rule choosing an offered bin of largest load gives it with probability `3/4`; exchanging the
  roles violates the inequality at `k = 1`.
- For `d = 1` every rule is greedy, and both sides are the one-choice probability.

*Needs:* 4.1; Mathlib `uniformOn_univ`.

### 4.3 The upper bound of Azar, Broder, Karlin and Upfal

Prove `greedy_maxLoad_upper`: for `d ≥ 2` there is a constant `C` such that for all large `n` and
every greedy rule, `n` balls in `n` bins leave a largest load of at least
`log log n / log d + C` with probability at most `C (log n)^d / n`. (Azar–Broder–Karlin–Upfal,
Theorem 3.2, pp. 184–186, which gives the failure probability
`(6 log n)^d / n^(d−1) + (i* + 1)/n²`; Mitzenmacher–Richa–Sitaraman, Theorem 1.)

Route, after the source, with 1.1 and 1.2. Let `β_6 = n/(2e)` and `β_{i+1} = e β_i^d / n^(d−1)`,
`p_i = (β_i/n)^d`, and let `E_i` be the event `ν_i(n) ≤ β_i`. `E_6` always holds, since
`ν_6(n) ≤ n/6`. The `β_i` decrease from `i = 6` on, and `β_{i+6} ≤ n 2^(−d^i)`.

- For `i ≥ 6`, let `Y_t` be the indicator that ball `t` has height at least `i + 1` and
  `ν_i(t − 1) ≤ β_i`. A greedy ball reaches height `i + 1` only if all its `d` offered bins have
  load at least `i`, so given the earlier offers the proportion of offers with `Y_t = 1` is at most
  `p_i`. On `E_i`, `ν_{i+1}(n) ≤ μ_{i+1}(n) = Σ Y_t`. By 1.2 and 1.1,
  `P(E_i, not E_{i+1}) ≤ P(Bin(n, p_i) ≥ e n p_i) ≤ e^(−n p_i) ≤ n^(−2)` whenever
  `n p_i ≥ 2 log n`.
- Let `i*` be the least `i ≥ 6` with `n p_i < 2 log n`; then `P(not E_{i*}) ≤ (i* − 6)/n²`, and
  `i* ≤ log log n / log d + 8` from `β_{i+6} ≤ n 2^(−d^i)`.
- On `E_{i*}`, by 1.2 and 1.1 with `t = 6 log n`, `P(E_{i*}, ν_{i*+1}(n) ≥ 6 log n)` is at most
  `(2/6)^(6 log n) e^(4 log n) = n^(4 − 6 log 3) ≤ n^(−2)`.
- With `Y_t` the indicator that ball `t` has height at least `i* + 2` and
  `ν_{i*+1}(t − 1) < 6 log n`, the proportion is at most `q = (6 log n / n)^d`, so by 1.2
  `P(ν_{i*+1}(n) < 6 log n, some ball of height ≥ i* + 2) ≤ P(Bin(n, q) ≥ 1) ≤ n q`, the last
  step by `1 − (1 − q)^n ≤ n q` (`one_add_mul_le_pow`).

Summing, the largest load is at least `i* + 2` with probability at most
`(i* − 5)/n² + (6 log n)^d / n^(d−1)`, which is at most `C (log n)^d / n` for `C = 6^d + 10`
and `n ≥ 3`; and `i* + 2 ≤ log log n / log d + 10`.

**Checks.**

- The hypothesis `d ≥ 2` is needed: for `d = 1` every rule is greedy and the model is the
  one-choice model, the threshold is `C`, and by 2.3 the probability that the largest load is at
  least `C` tends to `1`, while `C log n / n → 0`.
- For `n = 3` bins, `d = 2` and three balls under the greedy rule that breaks ties towards the
  smaller bin, the largest load is `1, 2, 3` with probabilities `40/81, 40/81, 1/81`, against
  `2/9, 2/3, 1/9` with one choice.

*Needs:* 1.1, 1.2; Mathlib `one_add_mul_le_pow`.

### 4.4 The lower bound of Azar, Broder, Karlin and Upfal

Prove `greedy_maxLoad_lower`: there is a constant `C` such that for all large `n` and every
greedy rule, `n` balls in `n` bins leave a largest load below `log log n / log d − C` with
probability at most `1/n`. (Azar–Broder–Karlin–Upfal, Theorem 3.3, pp. 186–187;
Mitzenmacher–Richa–Sitaraman, Theorem 6.)

Route, after the source, with 1.1 and 1.2. For `d ≤ 1` take `C = 0` (Conventions). Let `d ≥ 2`,
`s_i = ⌊n(1 − 2^(−i))⌋`, `N_i = s_{i+1} − s_i` (the balls placed in the window `R_i` of times
`s_i < t ≤ s_{i+1}`), `γ_0 = n`, `p_i = (γ_i/n)^d / 2`, `γ_{i+1} = N_i p_i / 2`, and let `F_i` be
the event `ν_i(s_i) ≥ γ_i`. `F_0` always holds, and `γ_{i+1} ≤ γ_i/2`.

- For `t ∈ R_i` let `Z_t` be `1` if `F_i` fails, and otherwise `1` exactly when ball `t` has
  height `i + 1` or `ν_{i+1}(t − 1) ≥ γ_{i+1}`. `F_i` depends only on the offers before the
  window. Given the earlier offers with `F_i` and `ν_{i+1}(t − 1) < γ_{i+1}`, a greedy ball has
  height `i + 1` whenever all offered bins have load at least `i` and one has load exactly `i`,
  which has probability at least `(γ_i/n)^d − (γ_{i+1}/n)^d ≥ p_i`.
- If `F_i` holds and `Σ_{t ∈ R_i} Z_t ≥ γ_{i+1}`, then `F_{i+1}` holds: either `ν_{i+1}` reached
  `γ_{i+1}` within the window, or at least `γ_{i+1}` balls of height `i + 1` raised distinct bins
  from load `i` to `i + 1`. By 1.2 and 1.1, `P(F_i, not F_{i+1}) ≤ P(Bin(N_i, p_i) ≤ γ_{i+1})`,
  which is at most `e^(−N_i p_i / 8) ≤ n^(−17/8)` whenever `N_i p_i ≥ 17 log n`.
- Let `i*` be the least `i` with `N_i p_i < 17 log n`. Then `P(not F_{i*}) ≤ i* n^(−17/8)`, and on
  `F_{i*}` some bin has load at least `i*` at time `n` (for `i* ≥ 1`, `γ_{i*} ≥ 8.5 log n ≥ 1`).
  Since `N_i ≥ n 2^(−i−1) − 1 ≥ n 2^(−i−2)` while `n 2^(−i−1) ≥ 2`,
  `log₂(n/γ_{i+1}) ≤ d log₂(n/γ_i) + i + 4`. Unrolling from `γ_0 = n`,
  `log₂(n/γ_i) ≤ Σ_{j<i} d^(i−1−j) (j + 4) ≤ d^i Σ_{j≥0} (j + 4) 2^(−j−1) = 5 d^i`, so
  `γ_i ≥ n 2^(−5 d^i)` and `N_i p_i ≥ n 2^(−i−3−5 d^(i+1))`. Let `C' = 1 + log 7 / log d`. For
  `i ≤ log log n / log d − C'`, `d^(i+1) ≤ (log n)/7`, so `2^(−5 d^(i+1)) ≥ n^(−(5/7) log 2)` with
  `(5/7) log 2 < 1/2`, and `2^(−i) ≥ 1/log n`; hence `N_i p_i ≥ n^(1/2)/(8 log n) ≥ 17 log n`
  for large `n`. So `i* > log log n / log d − C'`. Also `N_i p_i ≤ 1/2` once `2^(i+1) > n`, so
  `i* ≤ log₂ n + 1`, and `i* n^(−17/8) ≤ 1/n` for large `n`. The statement holds with `C = C'`.

**Checks.**

- For `d = 1` the threshold is `−C` (`log 1 = 0`), and with `C ≥ 0` the event is empty.
- Windows can be empty: for `n = 3`, `s_2 = ⌊9/4⌋ = 2 = ⌊21/8⌋ = s_3`, so `N_2 = 0 < 3 · 2^(−4)`;
  this is why the route assumes `n 2^(−i−1) ≥ 2`, which holds for every `i ≤ log log n` once `n`
  is large.

*Needs:* 1.1, 1.2.

### Examples

- By 4.2, the bound of 4.4 holds for every online rule `A`, not only greedy ones: for every `k`,
  `P(maxLoad ≤ k)` under `A` is at most `P(maxLoad ≤ k)` under a greedy rule.
- Three bins, two choices, three balls: the greedy largest load is `1, 2, 3` with probabilities
  `40/81, 40/81, 1/81`, whatever the tie-breaking, against `2/9, 2/3, 1/9` with one choice.

### Dependencies

4.2 uses 4.1; 4.3 and 4.4 use 1.1 and 1.2. 4.1 and 4.2 use the definitions `maxSubsetSum` and
`WeaklyMajorizes` of MeansMajorizationAndDiscreteInequalities, copied verbatim. No route of this
layer uses Layers 2 or 3; the first Check of 4.3 cites 2.3.

## Scope and ownership

This roadmap owns: the Chernoff bounds for Mathlib's binomial law and the domination lemma for
adapted indicators (Layer 1); Poissonization of the one-choice loads, the finite tail bounds of
the largest load and its `log n / log log n` law (Layer 2); the Erdős–Rényi limit for covering
every bin `r` times, which contains the coupon collector's limit law (Layer 3); the step lemma
for weak majorization of sorted load vectors, the optimality of greedy rules and the two bounds
of Azar, Broder, Karlin and Upfal (Layer 4).

Already in the libraries or on main, and therefore not targets:

- The birthday problem: Mathlib's `Archive/Wiedijk100Theorems/BirthdayProblem.lean` proves that
  23 people have distinct birthdays with probability less than `1/2` (it is in the Archive, not
  importable).
- MeansMajorizationAndDiscreteInequalities, Layer 4.1: largest subset sums and weak majorization,
  copied here verbatim; its sorted form and order properties are general facts about majorization,
  while 4.1 here is the step lemma for adding one ball.
- EntropyMethodAndProductConcentration 1.2 (Bennett's inequality) contains the upper tail of 1.1
  for a sum of `N` independent indicators of mean `p` (take `b = 1` and `v = N p`). 1.1 is kept
  because it is stated on Mathlib's binomial law and for both tails; the lower tail is not a case
  of Bennett's inequality.
- PoissonApproximation, Layer 4: the number of pairs sharing a birthday and the number of empty
  boxes are close to Poisson laws in total variation. 3.1 for `r = 1` concerns the event that no
  box is empty; this roadmap does not use those bounds.
- MarkovChainMixing bounds the tail of the coupon collector's time by a union bound in the routes
  for the hypercube walk and the top-to-random shuffle, and RandomWalksOnFiniteGroups uses the
  mean and variance of the number of coupon types missed by `2t` draws for the random
  transposition walk; neither states the limit law of 3.1.

Not treated: the always-go-left rule of Vöcking and asymmetric allocation; cuckoo hashing; the
case of `m ≥ n` balls (Azar–Broder–Karlin–Upfal, Theorem 3.7) and the heavily loaded case
`m ≫ n` of later work; the infinite
process with deletions (Azar–Broder–Karlin–Upfal, Theorem 1.2); parallel allocation; Gonnet's
expansion of the expected largest load.

**Prior formalization.** Five public Lean developments prove neighbouring results in other
settings. Two of them prove Chernoff bounds of the shape of 1.1: cslib-frontier for sums of
independent `[0, 1]`-valued variables in its own encoding, and qatlib for the upper tail of
Mathlib's binomial law in relative-entropy form, from which the upper half of 1.1 follows for
`0 < N p < t < N` by `log(1 + x) ≤ x`. None of them states the lower tail of 1.1 for Mathlib's
binomial law, the domination lemma 1.2, Poissonization, the bounds of 2.2, the laws of 2.3, 4.3 or
4.4, the Erdős–Rényi limit or the optimality of greedy rules. An implementer may reuse or adapt
the first two items.

- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at
  commit 2fa0fb67), by Samuel Schlesinger. `CslibFrontier/Probability/Chernoff.lean`: for a sum of
  independent scores in `[0, 1]` under the repository's product of probability mass functions,
  the upper tail at `(1 + δ) μ` is at most `exp(μ(δ − (1 + δ) log(1 + δ)))` when the mean is at
  most `μ` (`Cslib.Probability.PMF.pi_sum_ge_one_add_mul_le_exp_log`), which for `0/1` scores is
  the upper half of 1.1 with `t = (1 + δ) μ`, and the lower tail is at most
  `exp(−s ε + mean · (e^s − 1))` for every `s ≤ 0` (`Cslib.Probability.PMF.pi_sum_le_le_exp`),
  from which the lower half of 1.1 follows with `s = log(t/μ)`. In
  `CslibFrontier/GameTheory/LoadBalancing/MixedPoA.lean`, `prob_subset_load_ge_le_exp` applies the
  upper bound to the weighted load of one machine under a mixed strategy profile. In
  `GeneralBallsIntoBins.lean`, for `n ≥ 1` balls and `m ≥ 2` bins, the expected largest load lies
  between `1/47` and `12` times `log m / log(1 + (m/n) log m)` (`expectedMaxOccupancy_le`,
  `expectedMaxOccupancy_ge`); in `BallsIntoBins.lean`, the largest load of `m` balls in `m` bins is
  at least `k` with probability at least `1/2` when `k ≥ 2` and `3 · 2^k k! ≤ m`
  (`ballsIntoBins_tail_ge_half`). These are bounds up to constant factors, not the
  `(1 + o(1))` law of 2.3. The repository also proves the Pagh–Rodler analysis of cuckoo hashing
  (`CslibFrontier/DataStructure/Dictionary/CuckooHashing.lean`).
- [qatlib](https://github.com/quantum-atlas-ai/qatlib) (Apache-2.0; read at commit 1b1363f8).
  `Qatlib/Foundations/ProbabilityCore/SharpBinomial.lean` (`native_chernoff`): for
  `0 < p < Δ < 1`, Mathlib's `binomial N p` gives the event `B ≥ ⌈Δ N⌉` probability at most
  `exp(−N D(Δ‖p))`, with `D` the binary relative entropy, and `D(Δ‖p) > 0`.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit c948577d), the
  `ECRuntime` project of Jiri Kovar and Jakub Kudela (`LeanPool/ECRuntime.lean`): exact and
  asymptotic expected running times of randomized local search, including its coupon-collector
  form, and the union bound `P(T > t) ≤ k (1 − 1/n)^t` for a start with `k` zero bits
  (`proposed_rlsOneMax_finiteSurvival_couponBound`); not the limit law of 3.1.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) (read at commit a3d5c53):
  `CKMA/Analysis/Convex/Majorization.lean` defines majorization of real vectors
  (`CKMA.IsMajorizedBy`) and proves the Hardy–Littlewood–Pólya and Karamata theorems; it has no
  step lemma like 4.1.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc):
  `MathlibExt/Probability/HoeffdingBinomialLowerTail.lean` (`hoeffding_binomial_lower_tail`) states
  Hoeffding's additive lower tail of a binomial count, a different inequality from 1.1.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.binomial` (`Mathlib/Probability/Distributions/Binomial.lean`), with
  `binomial_eq_sum_dirac` and `binomial_real_singleton`: the binomial law on `ℕ` for
  `p : unitInterval` and its masses `C(n, k) p^k (1 − p)^(n−k)`.
- `ProbabilityTheory.poissonMeasure` and `poissonMeasure_real_singleton`
  (`Mathlib/Probability/Distributions/Poisson/Basic.lean`): masses `e^(−r) r^k / k!`.
- `ProbabilityTheory.uniformOn` and `uniformOn_univ` (`Mathlib/Probability/UniformOn.lean`): on a
  finite type, the measure of a set is its cardinality over the cardinality of the type.
- `ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `measure_le_le_exp_mul_mgf`
  (`Mathlib/Probability/Moments/Basic.lean`): for a finite measure, `t ≥ 0` (respectively
  `t ≤ 0`) and `e^(tX)` integrable, `μ{X ≥ ε} ≤ e^(−tε) mgf X μ t` (respectively `μ{X ≤ ε}`).
- `MeasureTheory.Measure.pi`, `Measure.pi_pi` (`Mathlib/MeasureTheory/Constructions/Pi.lean`):
  the product of σ-finite measures gives a box the product of the measures of its sides.
- `MeasureTheory.lintegral_countable'`: a lower integral on a countable space with measurable
  singletons is the sum of `f a · μ{a}`.
- `Stirling.stirlingSeq`, `Stirling.stirlingSeq'_antitone`, `Stirling.stirlingSeq_one`:
  `stirlingSeq n = n! / (√(2n) (n/e)^n)`, nonincreasing for `n ≥ 1`, equal to `e/√2` at `1`.
- `Nat.multinomial_spec` (`(∏ f_i!) · multinomial = (Σ f_i)!`), `Nat.choose_succ_succ`,
  `add_pow`, `Real.add_one_le_exp` (`x + 1 ≤ e^x`), `Real.pow_div_factorial_le_exp`
  (`x^n / n! ≤ e^x` for `x ≥ 0`), `one_add_mul_le_pow` (`1 + n a ≤ (1 + a)^n` for `a ≥ −2`).

### From roadmaps on main

- MeansMajorizationAndDiscreteInequalities: the definitions `maxSubsetSum` and `WeaklyMajorizes`
  (Layer 4.1 there), copied verbatim into `Suggested.lean`; none of its theorems is used.

### From Tau Ceti

- `TauCeti.Probability.mgf_id_map_cast_binomial`
  (`TauCeti/Probability/Distributions/Binomial/Basic.lean`): the moment generating function of the
  real-valued binomial law is `(1 − p + p e^t)^n` (used in 1.1).
- `TauCeti.Probability.multinomialMeasure`, `multinomialMeasure_singleton` and
  `restrict_pi_poissonMeasure_mul_weights` (`TauCeti/Probability/Distributions/Multinomial/`): the
  multinomial law, its masses, and the identity that independent Poisson laws of rates `r p_i`,
  restricted to the vectors of sum `n`, give `Po(r){n}` times the multinomial law of `n` trials
  with weights `p` (an alternative step in 2.1).

The pinned Tau Ceti library has no statement about largest loads, allocation rules or covering
every bin, and no tail bound of the form of 1.1 for the binomial law: its binomial tails are
closed forms through the regularized incomplete beta function, and its Bernstein inequality is for
general bounded sums. Its weak majorization `TauCeti.IsWeaklyMajorizedBy` requires both tuples to
be nonincreasing, so it does not apply to the unsorted vectors `u + e_i` of 4.1.

## References

- Y. Azar, A. Z. Broder, A. R. Karlin, E. Upfal, *Balanced allocations*, SIAM J. Comput. 29 (1999),
  180–200; open copy on A. Karlin's page,
  https://homes.cs.washington.edu/~karlin/papers/AzarBKU99.pdf.
- P. Erdős, A. Rényi, *On a classical problem of probability theory*, Magyar Tud. Akad. Mat.
  Kutató Int. Közl. 6 (1961), 215–220; https://users.renyi.hu/~p_erdos/1961-09.pdf.
- M. Mitzenmacher, *The power of two choices in randomized load balancing*, PhD thesis, University
  of California, Berkeley, 1996; https://www.eecs.harvard.edu/~michaelm/postscripts/mythesis.pdf.
- M. Mitzenmacher, A. W. Richa, R. Sitaraman, *The power of two random choices: a survey of
  techniques and results*, in Handbook of Randomized Computing, Kluwer, 2001, 255–312;
  https://people.cs.umass.edu/~ramesh/Site/PUBLICATIONS_files/MRS01.pdf.
- M. Raab, A. Steger, *"Balls into bins": a simple and tight analysis*, in Randomization and
  Approximation Techniques in Computer Science (RANDOM 1998), Lecture Notes in Comput. Sci. 1518,
  Springer, 1998, 159–170;
  https://lxmayr1.in.tum.de/personen/raab/publ/balls.pdf.
