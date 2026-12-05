# Roadmap: the odds theorem and variants of the secretary problem

**Summary.** A gambler watches a finite sequence of observations and may stop once, irrevocably,
using only what has been seen. This roadmap solves three families of such problems exactly, with
optimality always taken over all stopping times of the information available, not only over
threshold rules.

- *Bruss's odds theorem.* Let `n ≥ 1` independent trials succeed with probabilities
  `p_0, …, p_{n−1}`, and let the goal be to stop on the last success. Let `s` be the largest index
  from which the odds `p_j/(1 − p_j)` of the remaining trials sum to at least `1` (an index with
  `p_j = 1` counts as infinite odds), and `s = 0` if there is none. Then stopping on the first
  success from trial `s` on is optimal, and the optimal probability is the probability of exactly
  one success among trials `s, …, n − 1`, which equals `(∏ q_j)(∑ p_j/q_j)` over `j ≥ s` with
  `q_j = 1 − p_j` when every `p_j < 1`. This stays true when the gambler sees more than the
  successes, as long as the later trials are independent of what has been seen.
- *Lower bounds.* If the odds of all `n` trials sum to at least `1`, the optimal probability is
  at least `(n/(n+1))^n` (Allaart and Islas), with equality when every `p_j = 1/(n+1)`; in
  particular it exceeds `1/e`, and `1/e` is the best bound uniform in `n` (Bruss).
- *Rank-based variants.* For `n ≥ 2` candidates with independent, identically distributed
  qualities whose law has no atoms, observed through their relative ranks, the largest probability
  of selecting the second best candidate is `⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))`, which tends to `1/4`
  (Vanderbei; Rose), and the largest probability of selecting the best or the worst is twice that
  (Bayón et al.). The relative ranks are independent and uniform, which feeds these qualities into
  the classical secretary problem of OptimalStopping.
- *Full information with different laws.* For `n + 1` independent real observations whose laws
  have no atoms, some stopping time selects the largest with probability at least `(n/(n+1))^n`,
  and for explicit laws no stopping time does better (Allaart and Islas).

The roadmap builds on Mathlib's filtrations, stopping and hitting times, conditional expectation
and independence, and on the finite-horizon Snell envelope of the roadmap OptimalStopping, whose
value theorem turns each optimality statement into a backward induction. Layer 1 is the odds
theorem and its bounds. Layer 2 treats relative ranks and the two variants. Layer 3 is the
full-information problem; its lower bound is proved by a single well-chosen level, and its
sharpness reduces to the odds theorem.

## Conventions

- **Probability space.** `Ω` carries a measurable space and a probability measure `μ`;
  `μ.real s` is the measure of `s` as a real number and `μ[f]` is the integral of `f`.
- **Trials.** Trials are indexed `0, …, n − 1`; the observation at trial `i` is a real random
  variable `I i`, and trial `i` is a success when `I i = 1`; `p i = μ.real {I i = 1}` for `i < n`.
  Values of `I i` other than `1`, and the variables `I i` for `i ≥ n`, play no role in the rewards.
  In 1.1 independence is Mathlib's `iIndepFun` over `Fin n`; in 1.2 the information is a filtration
  `𝓕` to which `I` is adapted and whose `i`-th σ-algebra is independent of `I (i + 1)` for
  `i + 1 < n` (`Indep` of `𝓕 i` and the σ-algebra `MeasurableSpace.comap (I (i + 1))`).
- **Stopping times.** A stopping time is `τ : Ω → WithTop ℕ` with `IsStoppingTime 𝓕 τ`; every
  stopping time below satisfies `τ < n` (or `τ ≤ n` for `n + 1` observations) at every point, so
  the gambler must stop by the last observation. The reward at `τ` is `stoppedValue Z τ`. In
  Layers 2 and 3 the filtration is Mathlib's natural filtration `Filtration.natural` of the
  relative ranks or of the observations.
- **Rules from a fixed index.** `hittingBtwn I {1} k (n − 1)` is the first `j ∈ [k, n − 1]` with
  `I j = 1`, and `n − 1` if there is none; for `k = 0` it is the first success.
- **The odds threshold.** For `a ≤ n`, `oneSuccessProb p a n` is the probability of exactly one
  success among independent trials `a, …, n − 1`, the sum over `k` of `p k` times the product of
  `1 − p j` over the other `j`. `oddsThreshold p n` is the largest `k < n` at which the product of
  `1 − p j` over `j ∈ [k, n)` (no success) is at most `oneSuccessProb p k n` (exactly one), and `0`
  if there is none. When every `p j < 1`, dividing by the product shows that the condition at `k`
  says that the odds `p j/(1 − p j)`, `k ≤ j < n`, sum to at least `1`, and then
  `oneSuccessProb p k n` is the product of the `1 − p j` times the sum of the odds. When some
  `p j = 1`, the product vanishes from `k = j` down, so the threshold is at least the last such `j`.
- **Ranks.** `countAbove X s i ω` is the number of `j ∈ s` with `X i ω < X j ω`. For
  `s = {0, …, i − 1}` it is the relative rank of candidate `i`, `0` meaning relatively best (for
  `i = 0` the set is empty and the rank is `0`); for `s = {0, …, n − 1}` it is the number of
  candidates better than `i`, so `1` means second best. Candidates are indexed `0, …, n − 1`;
  larger quality is better.

## Layer 1: the odds theorem

### 1.1 The rule from a fixed index

Prove `integral_lastSuccessReward_hittingBtwn`: if the `I i` are strongly measurable, the family
`I 0, …, I (n − 1)` is independent, `p i = μ.real {I i = 1}` for `i < n` and `k < n`, then stopping
at `hittingBtwn I {1} k (n − 1)` collects the reward `lastSuccessReward n I` (which is `1` at `i`
when `i < n`, trial `i` is a success and no later trial before `n` is) with expectation
`oneSuccessProb p k n` (Bruss's rule, as stated in Allaart and Islas, Theorem 2.1; proved here).

Route: the rule stops on the last success exactly when there is exactly one success among trials
`k, …, n − 1`: if the first success from `k` on is also the last, it is the only one; if there is
none, the rule stops at `n − 1`, which is not a success, and earns `0`. The event of exactly one
success is the disjoint union over `t ∈ [k, n)` of the events `{I t = 1} ∩ ⋂ {I j ≠ 1}` over the
other `j ∈ [k, n)`, each of measure `p t ∏ (1 − p j)` by independence (`iIndepFun.meas_iInter`).

**Checks.**
- `k < n` is needed: for `k = n = 3` and `p ≡ 1/2` the rule stops at trial `2` and wins with
  probability `1/2`, while `oneSuccessProb p 3 3 = 0`.
- For `n ≤ 6`, every `k < n` and every vector with entries in `{0, 1/4, 1/3, 1/2, 2/3, 1}`,
  enumeration of all `2^n` outcomes gives `oneSuccessProb p k n`.
- Measurability is not implied by independence: on `Ω = Bool` with the trivial σ-algebra and its
  only probability measure, take `n = 1` and `I 0` the indicator of `{true}`. A family of one
  function is independent, and `μ.real {I 0 = 1} = 1` (the measure of a non-measurable set is that
  of its measurable hull, here all of `Ω`). But `I 0` is not almost everywhere equal to a constant,
  so its integral is `0` by Lean's convention, while `oneSuccessProb p 0 1 = 1`.

*Needs:* Mathlib `hittingBtwn`, `hittingBtwn_le`, `stoppedValue`, `iIndepFun`,
`iIndepFun.meas_iInter`.

### 1.2 Optimality among all stopping times

Prove `odds_isGreatest`: let `𝓕` be a filtration to which `I` is adapted (`StronglyAdapted 𝓕 I`)
such that `𝓕 i` is independent of `I (i + 1)` whenever `i + 1 < n`, let `p i = μ.real {I i = 1}`
for `i < n`, and let `n ≥ 1`. Then `oneSuccessProb p (oddsThreshold p n) n` is the greatest
expected reward `μ[stoppedValue (lastSuccessReward n I) τ]` over stopping times `τ` of `𝓕` with
`τ < n` at every point, and the rule that stops on the first success from trial
`oddsThreshold p n` on attains it (Bruss's odds theorem, as stated in Allaart and Islas,
Theorem 2.1, for the natural filtration of independent indicators, and in Dendievel, Theorem 1,
which allows `p_i ∈ [0, 1]`). The filtration may carry more than the successes: the observations
themselves, extra independent randomness, or other variables observed alongside, as in 3.2. For
the natural filtration of a strongly measurable family `I` that is independent over all of `ℕ`,
the independence hypothesis is `iIndepFun.indep_comap_natural_of_lt`.

Route. Write `A m = ∏ (1 − p j)` and `B m = oneSuccessProb p m n` over `j ∈ [m, n)`, so `A n = 1`,
`B n = 0`, and for `m < n`, `A m = (1 − p m) A (m + 1)` and
`B m = (1 − p m) B (m + 1) + p m A (m + 1)`. Each `I i` is measurable, since `𝓕 i ≤ m0`
(`StronglyMeasurable.mono`).
(a) *Independence along the filtration.* If `E ∈ 𝓕 m` and `B_j` is a measurable event of `I j`
for each `j` with `m < j < n`, then `μ (E ∩ ⋂ B_j) = μ E · ∏ μ B_j`: peel off the largest `j`,
because `E` intersected with the remaining `B_j` lies in `𝓕 (j − 1)` (the filtration is monotone
and `I` is adapted), which is independent of `I j` by hypothesis. With `E` an event of `I 0` this
gives the independence of `I 0, …, I (n − 1)` (`iIndepFun_iff_measure_inter_preimage_eq_mul`).
(b) *Monotonicity.* If `A (m + 1) ≤ B (m + 1)` then `A m ≤ B m`, from the two recursions. So the
set of `k < n` with `A k ≤ B k` is an initial segment; `s = oddsThreshold p n` is its largest
element, or `0` when it is empty, and `A m > B m` for `s < m ≤ n`.
(c) *Attainment.* `hittingBtwn I {1} s (n − 1)` is a stopping time of `𝓕`
(`Adapted.isStoppingTime_hittingBtwn`, with `StronglyAdapted.adapted`), it is below `n`, and by
1.1, whose hypotheses hold by (a), its expected reward is `B s`.
(d) *Reduction to an adapted reward.* For a stopping time `τ < n`, the expected reward is the sum
over `i < n` of the measures of `{τ = i} ∩ {I i = 1} ∩ ⋂ {I j ≠ 1}` over `i < j < n`. The first two
events lie in `𝓕 i`, so by (a) each term is `μ ({τ = i} ∩ {I i = 1}) · A (i + 1)`. Hence the
expected reward at `τ` equals that of the adapted bounded reward `Z i = A (i + 1) · 1{I i = 1}`.
(e) *Envelope.* OptimalStopping 1.4 (`isGreatest_integral_stoppedValue`, horizon `n − 1`) says
that the largest expected reward of `Z` is the mean of its Snell envelope `U`. By backward
induction for `s ≤ i ≤ n − 1`, almost everywhere, `U i = A (i + 1)` on `{I i = 1}` and
`B (i + 1)` elsewhere. Indeed `U (i + 1)` is almost everywhere a function of `I (i + 1)`, which is
independent of `𝓕 i`, so its conditional expectation given `𝓕 i` is almost everywhere its mean
`p (i + 1) A (i + 2) + (1 − p (i + 1)) B (i + 2) = B (i + 1)` (`condExp_indep_eq`, after
`condExp_congr_ae`), and `A (i + 1) ≥ B (i + 1)` since `i + 1 > s`. The mean of `U i` is
`p i A (i + 1) + (1 − p i) B (i + 1) = B i`. If `s ≥ 1`, then `A s ≤ B s`, and for `i < s` the
envelope is the constant `B s`: the conditional expectation of `U (i + 1)` is `B s` and
`Z i ≤ A (i + 1) ≤ A s ≤ B s`, the middle step because the factors `1 − p j` lie in `[0, 1]`. In
both cases the mean of `U 0` is `B s`.

**Checks.**
- For `n ≤ 6` and all 55986 vectors with entries in `{0, 1/4, 1/3, 1/2, 2/3, 1}`, backward
  induction over all histories of successes and failures, which ranges over all stopping rules,
  gives exactly `oneSuccessProb p (oddsThreshold p n) n`, and the threshold is never before the
  last index with `p j = 1`.
- Extra information: for 400 random families with `n ≤ 5` in which each trial shows one of four
  labels (two for success, two for failure, with random weights), so that the gambler sees more
  than the successes, backward induction over all histories of labels gives the same value.
- A die thrown `10` times, winning by stopping on the last six: `p ≡ 1/6`, the odds are `1/5`, the
  threshold is trial `5` (the last five throws) and the value is `5 · (1/6)(5/6)^4 = 3125/7776`.
- `n = 1`: the threshold is `0` and the value is `p 0`, since stopping at the only trial is forced.
- `n ≥ 1` is needed: for `n = 0` no stopping time satisfies `τ < 0`, and the set has no element.

*Needs:* 1.1; OptimalStopping 1.4 (`isGreatest_integral_stoppedValue`); Mathlib `StronglyAdapted`,
`StronglyAdapted.adapted`, `StronglyMeasurable.mono`, `Indep`,
`iIndepFun_iff_measure_inter_preimage_eq_mul`, `Adapted.isStoppingTime_hittingBtwn`,
`condExp_indep_eq`, `condExp_congr_ae`, `IsStoppingTime`.

### 1.3 The lower bound

Prove `pow_le_oddsValue`: if `0 ≤ p i ≤ 1` for `i < n` and the product of the `1 − p i` over
`i < n` is at most `oneSuccessProb p 0 n` (when every `p i < 1`: the odds `p i/(1 − p i)`, `i < n`,
sum to at least `1`), then `oneSuccessProb p (oddsThreshold p n) n` is at least `(n/(n+1))^n` and
is greater than `e^{−1}` (Allaart and Islas, Theorem 2.2 and Lemma 2.3, for `p i < 1`; the bound
`e^{−1}` is Bruss 2003, as quoted there).

Route. The hypothesis says that `0` belongs to the set defining the threshold, so `n ≥ 1`, the
threshold `s` is the largest element of that set (a nonempty set of numbers below `n`), and with
`A`, `B` as in 1.2, `A s ≤ B s` and `A m > B m` for `s < m ≤ n` (for `m = n`, `A n = 1 > 0 = B n`). No `p j` with `j > s` equals `1`, since otherwise `A j = 0 ≤ B j`.
Write `r j = p j/(1 − p j)` for `j > s`. (i) If `p s = 1`, the value is `B s = A (s + 1)`, the odds
over `(s, n)` sum to less than `1` (this is `A (s + 1) > B (s + 1)` divided by `A (s + 1) > 0`),
and the arithmetic–geometric mean inequality (`Real.geom_mean_le_arith_mean_weighted`) gives
`A (s + 1)⁻¹ = ∏ (1 + r j) ≤ (1 + 1/u)^u` with `u = n − s − 1` (the value is `1` if `u = 0`).
(ii) If `p s < 1`, then `r s` is defined, and the value is `R ∏ (1 + r j)^{−1}` over `[s, n)`,
where `R` is the sum of the odds over `[s, n)`; let `t = n − s`. If `t = 1` the value is
`p (n − 1) ≥ 1/2`. If `t ≥ 2`, the odds over `(s, n)` sum to `x < 1` and `y = r s ≥ 1 − x`; the
arithmetic–geometric mean inequality bounds the product over `(s, n)` by `(1 + x/(t − 1))^{t−1}`,
and `(1 + y)/(x + y) ≤ 2 − x` because it decreases in `y`; so the inverse value is at most
`(2 − x)(1 + x/(t − 1))^{t−1}`, whose maximum over `0 ≤ x ≤ 1` is `((t + 1)/t)^t`, at
`x = (t − 1)/t`. In both cases the value is at least `(u/(u+1))^u` for some `u ≤ n`, which
decreases in `u` (the arithmetic–geometric mean inequality for `1` and `u` copies of `1 + 1/u`).
Finally `(1 + 1/n)^n < e` because `1 + 1/n < exp(1/n)` (`Real.add_one_lt_exp`).

**Checks.**
- For `n ≤ 6` and every vector with entries in `{0, 1/4, 1/3, 1/2, 2/3, 1}` satisfying the
  hypothesis, the value is at least `(n/(n+1))^n`; the smallest value found is the bound itself
  for `n ≤ 3` (`1/2`, `4/9`, `27/64`) and `27/64` for `n = 4, 5, 6`. For the vectors with every
  `p i < 1`, the hypothesis holds exactly when the odds sum to at least `1`.
- With `p 0 = 1`: for `n = 2` and `p = (1, 1/2)` the threshold is `1` and the value `1/2 ≥ 4/9`.
- The hypothesis is needed: for `n = 1` and `p 0 = 1/3` the value is `1/3 < 1/2`.

*Needs:* the Conventions identity for `p j < 1`; Mathlib `Nat.sSup_mem`, `le_csSup`,
`Real.geom_mean_le_arith_mean_weighted`, `Real.add_one_lt_exp`.

### 1.4 Sharpness

Prove `oddsValue_uniform_and_isGLB`: for `n ≥ 1` and `p ≡ 1/(n+1)` the value is exactly
`(n/(n+1))^n`, and `e^{−1}` is the greatest lower bound of the values
`oneSuccessProb q (oddsThreshold q m) m` over all `m` and all `q` with `0 ≤ q i ≤ 1` for `i < m`
satisfying the hypothesis of 1.3 (Allaart and Islas, Theorem 2.2 and Lemma 2.3).

Route: every odds is `1/n`, so the odds from `k` on sum to `(n − k)/n`, which is at least `1` only
at `k = 0`; the threshold is `0` and the value is `n · (1/(n+1)) · (n/(n+1))^{n−1}`. The values are
above `e^{−1}` by 1.3, and these exact values tend to `e^{−1}`
(`Real.tendsto_one_add_pow_exp_of_tendsto` with `g n = −1/(n + 1)`), so no larger number is a lower
bound.

**Checks.**
- `n = 1, 2, 3`: the values are `1/2`, `4/9`, `27/64`; for `n = 0` the value is `0` while
  `(0/1)^0 = 1`, so `n ≥ 1` is needed.

*Needs:* 1.3; Mathlib `Real.tendsto_one_add_pow_exp_of_tendsto`, `IsGLB`.

### Examples

The die of 1.2, the uniform odds of 1.4, and the classical secretary problem: for independent
uniform relative ranks `R i` the indicators `I i = 1{R i = 0}` are independent with
`p i = 1/(i + 1)`, and `lastSuccessReward n I` is the reward of OptimalStopping 2.1. Here
`p 0 = 1`, the odds are `1/i` for `i ≥ 1`, and for `n = 1, …, 10` the value of 1.2 is
`1, 1/2, 1/2, 11/24, 13/30, 77/180, 29/70, 459/1120, 341/840, 3349/8400`, the values listed in
OptimalStopping 2.3. For `n ≥ 2` the rule of 1.2 starts at the largest `k ≥ 1` with
`1/k + ⋯ + 1/(n − 1) ≥ 1`; for `n = 2` that is candidate `1`, whereas the threshold rule there
starts at candidate `0`, and both win with probability `1/2`.

### Dependencies

OptimalStopping 1.4 (in 1.2). Mathlib `hittingBtwn`, `hittingBtwn_le`, `stoppedValue`,
`iIndepFun`, `iIndepFun.meas_iInter`, `iIndepFun_iff_measure_inter_preimage_eq_mul`,
`iIndepFun.indep_comap_natural_of_lt`, `Indep`, `StronglyAdapted`, `StronglyAdapted.adapted`,
`StronglyMeasurable.mono`, `Adapted.isStoppingTime_hittingBtwn`, `condExp_indep_eq`,
`condExp_congr_ae`, `IsStoppingTime`, `Nat.sSup_mem`, `le_csSup`,
`Real.geom_mean_le_arith_mean_weighted`,
`Real.add_one_lt_exp`, `Real.tendsto_one_add_pow_exp_of_tendsto`, `IsGLB`.

## Layer 2: relative ranks, the postdoc and the best-or-worst problems

Standing hypotheses: `X i` is measurable for every `i`, `X 0, …, X (n − 1)` are independent and
identically distributed (`IdentDistrib (X i) (X 0) μ μ` for `i < n`), and `μ {X 0 = x} = 0` for
every real `x`. The filtration is `relRankFiltration X hX`, the natural filtration of the relative
ranks `R i = countAbove X {0, …, i − 1} i`.

### 2.1 The relative ranks are independent and uniform

Prove `isRelativeRanks_countAbove`: under the standing hypotheses the relative ranks satisfy
`IsRelativeRanks μ n` (copied verbatim from OptimalStopping 2.1): they are independent and the
`i`-th is uniform on `{0, …, i}` (Ferguson, §2.1, p. 2.2, and §2.2, p. 2.4, for a uniformly random
order; proved here).

Route: (a) for `i ≠ j` below `n`, `μ {X i = X j} = 0`: by independence the law of the pair is the
product of the two laws (`indepFun_iff_map_prod_eq_prod_map_map`), and the diagonal has product
measure `∫ ν {x} dν(x) = 0` (`Measure.prod_apply`). (b) The joint law of `X 0, …, X (n − 1)` is
the product of `n` copies of one law (`iIndepFun_iff_map_fun_eq_pi_map`), which is invariant under
permuting coordinates; so off the null set of ties each of the `n!` orderings of the candidates
has probability `1/n!`. (c) The relative ranks are a bijection from orderings to
`∏_{i<n} {0, …, i}`: the ordering is rebuilt by inserting candidate `i` below exactly `R i` of the
candidates before it. So the vector of relative ranks is uniform on that product of `n!` points,
which is the statement.

**Checks.**
- For `n ≤ 6` the `n!` orderings give each vector `(r_0, …, r_{n−1})` with `r_i ≤ i` exactly once;
  for `n = 3` these are the six vectors `(0, a, b)` with `a ≤ 1` and `b ≤ 2`.
- The absence of atoms is needed: for `n = 2` and `X 0 = X 1 = 0` (independent, identically
  distributed), every relative rank is `0`, and `μ {R 1 = 0} = 1 ≠ 1/2`.
- Identical distribution is needed: for `X 0` uniform on `(0, 1)` and `X 1` uniform on `(2, 3)`,
  independent and without atoms, `R 1 = 0` always.

*Needs:* Mathlib `indepFun_iff_map_prod_eq_prod_map_map`, `Measure.prod_apply`,
`iIndepFun_iff_map_fun_eq_pi_map`, `Measure.pi`, `IdentDistrib`, `IdentDistrib.measure_mem_eq`;
OptimalStopping 2.1 (`IsRelativeRanks`, copied).

### 2.2 The postdoc problem

Prove `postdoc_isGreatest`: under the standing hypotheses and `n ≥ 2`, with the reward `1` at
`i < n` when exactly one candidate is better than `i` and `0` otherwise, the number
`⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))` is the greatest expected reward over stopping times `τ < n` of the
relative-rank filtration, and it is the expected reward of the rule that passes over candidates
`0, …, ⌊n/2⌋ − 1` and stops at the first later candidate of relative rank `1` (or at `n − 1`)
(Vanderbei, Theorems 1 and 2 and the strategy after them; Bayón et al., §5, Theorem 7 and the
formula for `F_n^{PD}`).

Route. Write `D = n(n − 1)` and `V r = r(n − r)/D`, and let `k0 = ⌊n/2⌋ ≥ 1`; over the integers
`r(n − r)` is largest at `r = k0`. (a) *Ties and later ranks.* For `i ≠ j` below `n`,
`μ {X i = X j} = 0`, as in the route of 2.1 (the diagonal is null for a product of laws without
atoms). Off the ties, a candidate `j > i` beats `i` exactly when `R j ≤ a`, where `a` is the
number of candidates before `j` that beat `i`: if `j` beats `i`, every earlier candidate above `j`
is among those `a`; if not, those `a` and `i` itself are above `j`. So the number of candidates
better than `i` is obtained from `a = R i` by adding `1{R j ≤ a}` for `j = i + 1, …, n − 1` in
turn; it is `1` exactly when `R i ≤ 1` and the count increases `1 − R i` times.
(b) *Conditional winning probabilities.* By 2.1 the ranks are independent and `R j` is uniform on
`{0, …, j}`, and `𝓕 i` is generated by `R 0, …, R i`, independent of `R (i + 1), …, R (n − 1)`
(`iIndepFun.indepFun_finset`). Hence, for `E ∈ 𝓕 i`, the measure of `E` intersected with
"candidate `i` is second best" is the integral over `E` of `h i (R i)`, where
`h i 1 = g i = ∏_{i<j<n} (j − 1)/(j + 1) = (i + 1)i/D`,
`h i 0 = f i = Σ_{i<t<n} ((i + 1)/t) (1/(t + 1)) (t(t + 1)/D) = (i + 1)(n − 1 − i)/D`, and
`h i r = 0` for `r ≥ 2`. Summing over `{τ = i}`, the expected reward at `τ` equals that of the
adapted reward `Z i = h i (R i)`; `Z 0 = f 0 = 1/n`.
(c) *Envelope.* OptimalStopping 1.4 with horizon `n − 1` makes the value the mean of the Snell
envelope `U` of `Z`. By backward induction `U (i + 1)` is almost everywhere a function of
`R (i + 1)`, so its conditional expectation given `𝓕 i` is a constant `W i` (`condExp_indep_eq`).
With `W (n − 1) = 0` (as `Z ≥ 0`, `U i = max (Z i) (W i)` for every `i ≤ n − 1`),
`W (i − 1) = (max (f i) (W i) + max (g i) (W i))/(i + 1) + ((i − 1)/(i + 1)) W i` for
`1 ≤ i ≤ n − 1`; the value is `max (1/n) (W 0)`. We show `W i = V (max (i + 1) k0)` for
`i ≤ n − 1`, downwards. At `i = n − 1` both sides are `0`. If `k0 ≤ i`, then `f i = V (i + 1) = W i`
and `g i ≥ W i` (this says `i ≥ n − 1 − i`, true as `2 k0 ≥ n − 1`), so
`W (i − 1) = (i W i + g i)/(i + 1) = i(n − i)/D = V i`. If `1 ≤ i < k0`, then
`W i = V k0 ≥ V (i + 1) = f i` and `V k0 ≥ g i` (as `(i + 1)i ≤ k0(k0 − 1) ≤ k0(n − k0)`), so
`W (i − 1) = W i = V k0`. Hence `W 0 = V k0 ≥ V 1 = 1/n`, and the value is `V k0`.
(d) *The rule.* With `r = k0`, it stops at candidate `k − 1` (for `r < k ≤ n`) on a win exactly
when no candidate with index in `[r, k − 1)` has relative rank `1` (probability `r/(k − 1)`),
candidate `k − 1` has relative rank `1` (probability `1/k`), and it stays second best (probability
`g (k − 1)`, by (b)); each term is `r/D`, and the `n − r` terms sum to `r(n − r)/D`. A forced stop
at `n − 1` without relative rank `1` earns `0`.

**Checks.**
- For `n = 2, …, 9`, backward induction over all prefixes of relative-rank sequences of the `n!`
  orderings gives `1/2, 1/3, 1/3, 3/10, 3/10, 2/7, 2/7, 5/18`, equal to the formula and to the
  rule.
- The formula tends to `1/4`: it lies between `(n² − 1)/(4n(n − 1))` and `n²/(4n(n − 1))`.
- `n = 1`: there is no second best and the value is `0`; the formula reads `0/0`, so `n ≥ 2` is
  kept.

*Needs:* 2.1; OptimalStopping 1.4; Mathlib `setIntegral_condExp`, `iIndepFun.indepFun_finset`,
`hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`, `condExp_indep_eq`.

### 2.3 The best-or-worst problem

Prove `bestOrWorst_isGreatest`: under the standing hypotheses and `n ≥ 2`, with the reward `1` at
`i < n` when `X i` is the largest or the smallest of `X 0, …, X (n − 1)`, the greatest expected
reward over stopping times `τ < n` of the relative-rank filtration is
`2⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))` (Bayón et al., §4, Theorems 1 and 2 and the remark after the
formula for `F_n^{BW}`).

Route. Write `D = n(n − 1)`, `V' r = 2r(n − r)/D` and `k0 = ⌊n/2⌋ ≥ 1`. (a) Off the null set of
ties (2.2 (a)), candidate `i` is the best of all exactly when `R i = 0` and no later `j` has
`R j = 0` (the first later candidate that beats a relatively best `i` beats everyone before it),
and the worst exactly when `R i = i` and no later `j` has `R j = j`. (b) As in 2.2 (b), by 2.1 the
conditional probability given `𝓕 i` that `i` is best is
`1{R i = 0} ∏_{i<j<n} j/(j + 1) = 1{R i = 0} (i + 1)/n`, and likewise for worst with `R i = i`. For `i ≥ 1` these events are
disjoint, so the adapted reward is `Z i = c i · 1{R i ∈ {0, i}}` with `c i = (i + 1)/n`, an event
of probability `2/(i + 1)`. For `i = 0` both events have `R 0 = 0`, they cannot both occur when
`n ≥ 2` (candidate `1` is above or below candidate `0`), and `Z 0 = 2/n`.
(c) As in 2.2 (c), the value is `max (2/n) (W 0)` with `W (n − 1) = 0` and
`W (i − 1) = (2/(i + 1)) max (c i) (W i) + ((i − 1)/(i + 1)) W i` for `1 ≤ i ≤ n − 1`. We show
`W i = V' (max (i + 1) k0)` downwards. If `k0 ≤ i`, then `c i ≥ W i` (this says `2i ≥ n − 1`), so
`W (i − 1) = 2/n + ((i − 1)/(i + 1)) V' (i + 1) = 2i(n − i)/D = V' i`. If `1 ≤ i < k0`, then
`c i ≤ V' k0` (as `(i + 1)(n − 1) ≤ k0(n − 1) ≤ 2k0(n − k0)`), so `W (i − 1) = W i`. Hence
`W 0 = V' k0 ≥ V' 1 = 2/n`, and the value is `V' k0`. For `n = 2` stopping at candidate `1`
always wins and the formula gives `1`.

**Checks.**
- For `n = 2, …, 9` the backward induction of 2.2 gives `1, 2/3, 2/3, 3/5, 3/5, 4/7, 4/7, 5/9`,
  twice the postdoc values, and the rule that passes over the first `⌊n/2⌋` candidates and stops
  at the first later one of relative rank `0` or `i` attains them.
- `n ≥ 2` is needed: for `n = 1` the only candidate is best, the value is `1`, and the formula is
  `0`.
- The value tends to `1/2`.

*Needs:* 2.1; 2.2 route (a); OptimalStopping 1.4; Mathlib `setIntegral_condExp`,
`iIndepFun.indepFun_finset`, `condExp_indep_eq`.

### Examples

The orderings of three candidates; the values for `n ≤ 9` of 2.2 and 2.3; and, through 2.1 and
OptimalStopping 2.3, the classical secretary problem for independent identically distributed
qualities without atoms.

### Dependencies

OptimalStopping 1.4 and 2.1 (`IsRelativeRanks`, copied). Mathlib
`indepFun_iff_map_prod_eq_prod_map_map`, `Measure.prod_apply`, `iIndepFun_iff_map_fun_eq_pi_map`,
`Measure.pi`, `IdentDistrib`, `IdentDistrib.measure_mem_eq`, `iIndepFun.indepFun_finset`,
`setIntegral_condExp`, `hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`, `condExp_indep_eq`.

## Layer 3: full information with different laws

### 3.1 The lower bound

Prove `exists_stoppingTime_pow_le_bestChoice`: if `X 0, …, X n` are strongly measurable and
independent and `μ {X i = x} = 0` for every `i ≤ n` and every real `x`, there is a stopping time
`τ ≤ n` of the natural filtration of `X` with
`μ.real {X τ = max (X 0, …, X n)} ≥ (n/(n+1))^n` (Allaart and Islas, Theorem 1.1, for `n + 1`
observations, where the bound reads `(1 − 1/(n+1))^n`).

Route. This route is a direct argument with a single level; Allaart and Islas instead reduce to
two-point laws (their Lemmas 3.2–3.6). If `n = 0`, take `τ = 0`. Let `n ≥ 1` and
`F i z = μ.real {X i ≤ z}`. (a) Each `F i` is nondecreasing, tends to `1` at `+∞` and to `0` at
`−∞` (`tendsto_measure_Iic_atTop` and its dual), is right-continuous
(`tendsto_measure_iInter_atTop`), and is left-continuous because its left limit `μ.real {X i < z}`
(`tendsto_measure_iUnion_atTop`) differs from `F i z` by `μ.real {X i = z} = 0`.
(b) On the set `T` of `z` with `F i z > 0` for `1 ≤ i ≤ n`, an interval unbounded above, let
`φ z = Σ_{i=1}^{n} (1 − F i z)/F i z`. It is continuous and nonincreasing on `T`, tends to `0` at
`+∞`, and tends to `+∞` at the left end of `T` (some `F i` tends to `0` there). By the
intermediate value theorem (`intermediate_value_Icc'`) there is `z* ∈ T` with `φ z* = 1`.
(c) Let `τ = hittingBtwn X (Set.Ioi z*) 0 n`, the first `i ≤ n` with `X i > z*`, or `n`; it is a
stopping time of the natural filtration (`Adapted.isStoppingTime_hittingBtwn`). It wins on the
disjoint events `W₀ = {X 0 > z*} ∩ {X j ≤ X 0 for 1 ≤ j ≤ n}` (it stops at `0`) and
`W₁ = {X 0 ≤ z*} ∩ {exactly one j ∈ [1, n] has X j > z*}` (it stops at that `j`, which then
exceeds every other observation).
(d) For `y ≥ z*` the numbers `r i = (1 − F i y)/F i y` sum to at most `φ z* = 1`, and by the
arithmetic–geometric mean inequality (`Real.geom_mean_le_arith_mean_weighted`)
`∏_{i=1}^{n} F i y = ∏ (1 + r i)⁻¹ ≥ (1 + 1/n)^{−n} = (n/(n+1))^n`.
(e) By independence (`iIndepFun.indepFun_finset`, `indepFun_iff_map_prod_eq_prod_map_map`,
`Measure.prod_apply`), `μ W₀` is the integral over `{y > z*}` of `∏_{i≥1} F i y` against the law of
`X 0`, at least `(n/(n+1))^n μ {X 0 > z*}` by (d). By `iIndepFun.meas_iInter`, `μ W₁` is
`μ {X 0 ≤ z*}` times `Σ_{j} (1 − F j z*) ∏_{i ≠ j} F i z* = φ z* ∏ F i z* = ∏ F i z*`, at least
`(n/(n+1))^n μ {X 0 ≤ z*}` by (d). The sum is at least `(n/(n+1))^n`.

**Checks.**
- `n = 0`: the bound is `1`, and `τ = 0` always wins.
- `n = 1`: `z*` is a median of `X 1` (`F 1 z* = 1/2`), and the rule "stop at `0` if `X 0` exceeds
  it" wins with probability at least `1/2`.
- For 300 random families of `n + 1 ≤ 7` independent laws, each a mixture of up to three uniform
  laws on intervals, the win probability of the rule of the route, computed by quadrature, is at
  least the bound (the smallest margin found is `0` up to rounding errors of order `10⁻¹⁴`).

*Needs:* Mathlib `Filtration.natural`, `iIndepFun`, `iIndepFun.indepFun_finset`,
`iIndepFun.meas_iInter`, `indepFun_iff_map_prod_eq_prod_map_map`, `Measure.prod_apply`,
`tendsto_measure_Iic_atTop`, `tendsto_measure_iInter_atTop`, `tendsto_measure_iUnion_atTop`,
`intermediate_value_Icc'`, `hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`,
`Real.geom_mean_le_arith_mean_weighted`, `Finset.sup'`.

### 3.2 The bound is attained

Prove `bestChoice_le_pow_of_extremal`: if `X 0, …, X n` are strongly measurable and independent,
`X 0` is uniform on `(0, 1)`, and for `1 ≤ i ≤ n` the law of `X i` is `1/(n + 1)` times Lebesgue
measure on `(i + 1, i + 2)` plus `n/(n + 1)` times Lebesgue measure on `(−i − 1, −i)`, then every
stopping time `τ ≤ n` of the natural filtration of `X` has
`μ.real {X τ = max (X 0, …, X n)} ≤ (n/(n+1))^n` (Allaart and Islas, proof of Theorem 1.1, last
paragraph, and Lemma 3.2).

Route: apply 1.2 to `n + 1` trials with `𝓕` the natural filtration of `X` and the observations
`I' 0 = 1` and, for `1 ≤ i ≤ n`, `I' i = 1` when `X i > 0` and `0` otherwise (and `I' i = 0` for
`i > n`). `I'` is adapted; `I' (i + 1)` is a function of `X (i + 1)`, which is independent of
`𝓕 i` (`iIndepFun.indepFun_finset` with `{i + 1}` and `{0, …, i}`); and the success probabilities
are `p' 0 = 1` and `p' i = 1/(n + 1)`. Almost surely each `X i` lies in its open intervals, and
then the upper intervals lie above `(0, 1)` and increase with `i`, while the lower ones lie below
`0` and decrease. So `X i` is the largest of all exactly when `I' i = 1` and no later `I' j = 1`:
`X 0` is largest when no later observation is in its upper interval, and `X i` with `i ≥ 1` must
itself be in its upper interval (else `X 0` is larger) and not be followed by an upper value. Hence
the probability in the statement is `μ[stoppedValue (lastSuccessReward (n + 1) I') τ]`, at most
`oneSuccessProb p' (oddsThreshold p' (n + 1)) (n + 1)` by 1.2. For `n ≥ 1` the threshold is `1`:
from `k = 1` on there are `n` trials of odds `1/n` summing to `1`, so the products `A 1` and `B 1`
of 1.2 are both `(n/(n+1))^n`, while for `k ≥ 2` the odds sum to less than `1`. The value is
`(n/(n+1))^n`. For `n = 0` the threshold is `0` and the value is `1`.

**Checks.**
- For `n = 0, …, 7` the threshold of `p' = (1, 1/(n+1), …, 1/(n+1))` is `0` for `n = 0` and `1`
  otherwise, and `oneSuccessProb` gives `(n/(n+1))^n`.
- For `n + 1 ≤ 6`, the two-point version of these laws (`X 0 = 0`, `X i = ±i` with probability
  `1/(n+1)` for `+i`) has optimal value exactly `(n/(n+1))^n` by backward induction over all
  stopping rules, for `n = 0, …, 5`: `1, 1/2, 4/9, 27/64, 256/625, 3125/7776`.
- The masses `1/(n + 1)` and `n/(n + 1)` sum to `1`, so each law is a probability measure.

*Needs:* 1.2; Mathlib `Filtration.natural`, `Filtration.stronglyAdapted_natural`,
`iIndepFun.indepFun_finset`, `Measure.map`, `volume`, `Measure.restrict`, `Finset.sup'`.

### Examples

The extremal laws of 3.2 for `n = 1`: `X 0` uniform on `(0, 1)` and `X 1` on `(2, 3)` with
probability `1/2` and on `(−2, −1)` otherwise; both stopping at `0` and waiting win with
probability `1/2`.

### Dependencies

Layer 1 (1.2, in 3.2). Mathlib `Filtration.natural`, `Filtration.stronglyAdapted_natural`,
`iIndepFun`, `iIndepFun.indepFun_finset`, `iIndepFun.meas_iInter`,
`indepFun_iff_map_prod_eq_prod_map_map`, `Measure.prod_apply`, `tendsto_measure_Iic_atTop`,
`tendsto_measure_iInter_atTop`, `tendsto_measure_iUnion_atTop`, `intermediate_value_Icc'`,
`hittingBtwn`, `Adapted.isStoppingTime_hittingBtwn`, `Real.geom_mean_le_arith_mean_weighted`,
`Finset.sup'`, `Measure.map`, `Measure.restrict`, `volume`.

## Scope and ownership

This roadmap owns: the reward for stopping on the last success, the probability of exactly one
success, the odds threshold, the winning probability of the rules from a fixed index, the odds
theorem over all stopping times of a filtration with independent future trials, the lower bound
`(n/(n+1))^n > 1/e` and its sharpness; the uniformity and independence of the relative ranks of
independent identically distributed qualities without atoms; the optimal values of the postdoc
and best-or-worst problems; the sharp lower bound for the full-information problem with
independent laws without atoms.

Stated by OptimalStopping and used here: the Snell envelope and the value theorem 1.4, and the
predicate `IsRelativeRanks` of its 2.1 (copied). That roadmap owns the classical secretary
problem (its threshold, value and the limits `1/e`) and the prophet inequality; they are not
restated. Already in Mathlib: filtrations, natural filtrations, stopping and hitting times,
conditional expectation given an independent σ-algebra, independence and product measures.

Out of scope: an unknown or random number of trials, recall, several stops, unknown success
probabilities, Robbins' problem, the Gilbert–Mosteller full-information problem with identical
laws, additive and ratio prophet inequalities (among them the Hill–Kertz comparison of the stop
rule value with the expected maximum of independent variables with values in `[0, 1]`), and every
procedure for computing a threshold.

**Prior formalization.** Three public Lean libraries treat neighbouring problems; none has the
odds theorem, the postdoc or best-or-worst problems, or full information with different laws.

- cslib-frontier (`cslib-community/cslib-frontier`, author Samuel Schlesinger, Apache-2.0, read at
  commit 2fa0fb67), `CslibFrontier/Probability/OptimalStopping/`, with no `sorry`. `Basic.lean`
  sets up independent observations with possibly different laws as a probability mass function
  on lists (`jointLaw`), deterministic stopping rules on histories, and backward induction
  (`valueFrom`, `tsum_payoff_le_valueFrom`, `valueFrom_eq_iSup`). `Secretary.lean` proves the
  classical secretary problem over rank-based rules (`successProb_le_successProb_optimalCutoff`,
  `tendsto_successProb_optimalCutoff`); `FullInfoSecretary.lean` proves the Gilbert–Mosteller
  solution for independent uniform qualities (`winProb_le_gmValue`, `tendsto_gmValue_zero`), the
  identically distributed case of the full-information problem; further files of the folder treat
  prophet inequalities and matroid and transversal secretary problems. The setting differs from
  this roadmap's (probability mass functions and rules on lists, not stopping times on a
  probability space).
- atlas-lean (`facebookresearch/atlas-lean`, read at commit f99a5a5dc),
  `MathlibExt/Probability/OptimalStopping/`: `SnellEnvelope.lean` (a finite-horizon Snell
  envelope), `Secretary.lean`, `SecretaryModel.lean` and `SecretaryOptimality.lean` (the classical
  secretary problem over permutations, e.g. `card_rankRule_wins_div_factorial_le`,
  `tendsto_winProb_optimalThreshold`), and `SingleThresholdProphet.lean`.
- lean-pool (`LeanPool/lean-pool`, read at commit c948577dd), Formal MathFin by Raphael Coelho
  (Apache-2.0), `LeanPool/MathFin/Probability/Discrete/SnellEnvelope.lean` and
  `SnellDoobDecomposition.lean`, with no `sorry`: the discrete-time Snell envelope of an adapted
  reward on a filtered probability space (`snellEnvelope`), that it is a supermartingale
  (`snellEnvelope_supermartingale`) and the smallest one above the reward
  (`snellEnvelope_le_supermartingale`), used there for American and Bermudan options.

## Exact supplier contracts

### From TauCetiRoadmap.OptimalStopping

- 1.4 `isGreatest_integral_stoppedValue`: for a probability measure, a filtration `𝓕` on `ℕ`, a
  reward `Z` with `Z n` `𝓕 n`-strongly measurable and integrable for `n ≤ N`, the mean of the Snell
  envelope at `0` is the greatest `μ[stoppedValue Z τ]` over stopping times `τ ≤ N`.
- 2.1 `IsRelativeRanks μ n R`: `R 0, …, R (n − 1)` independent and `μ {R i = k} = 1/(i + 1)` for
  `k ≤ i < n` (definition copied verbatim).

### From Mathlib

- `Mathlib/Probability/Process/Filtration.lean`: `MeasureTheory.Filtration.natural u hum`;
  `Mathlib/Probability/Process/Adapted.lean`: `StronglyAdapted`, `StronglyAdapted.adapted`,
  `Filtration.stronglyAdapted_natural`.
- `Mathlib/Probability/Process/Stopping.lean`: `IsStoppingTime`, `stoppedValue`.
- `Mathlib/Probability/Process/HittingTime.lean`: `hittingBtwn u s n m` (least `k ∈ [n, m]` with
  `u k ω ∈ s`, else `m`), `hittingBtwn_le`, `Adapted.isStoppingTime_hittingBtwn` (adapted process,
  measurable set).
- `Mathlib/Probability/Independence/Basic.lean`: `Indep`, `iIndepFun`, `iIndepFun.meas_iInter`
  (finite index, measurable sets), `iIndepFun.indepFun_finset` (disjoint finite sets, measurable
  functions), `iIndepFun_iff_measure_inter_preimage_eq_mul`, `iIndepFun_iff_map_fun_eq_pi_map`
  (probability measure, almost everywhere measurable functions: independence is the product form
  of the joint law), `indepFun_iff_map_prod_eq_prod_map_map`.
- `Mathlib/Probability/BorelCantelli.lean`: `iIndepFun.indep_comap_natural_of_lt` (for an
  independent strongly measurable family on a linear order, `f j` is independent of the natural
  filtration at `i < j`).
- `Mathlib/Probability/ConditionalExpectation.lean`: `condExp_indep_eq` (for `f` strongly
  measurable for a σ-algebra independent of `m₂`, `μ[f | m₂]` is almost everywhere its mean);
  `Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`: `setIntegral_condExp`,
  `condExp_congr_ae`.
- `Mathlib/Probability/IdentDistrib.lean`: `IdentDistrib`, `IdentDistrib.measure_mem_eq`.
- `Mathlib/MeasureTheory/Constructions/Pi.lean`: `Measure.pi`;
  `Mathlib/MeasureTheory/Measure/Prod.lean`: `Measure.prod_apply`.
- `Mathlib/MeasureTheory/Measure/Continuity.lean`: `tendsto_measure_iInter_atTop`,
  `tendsto_measure_iUnion_atTop`; `Mathlib/MeasureTheory/Measure/Interval.lean`:
  `tendsto_measure_Iic_atTop`.
- `Mathlib/Topology/Order/IntermediateValue.lean`: `intermediate_value_Icc'`.
- `Mathlib/Analysis/MeanInequalities.lean`: `Real.geom_mean_le_arith_mean_weighted` (nonnegative
  weights of sum `1`, nonnegative numbers).
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.add_one_lt_exp`
  (`x ≠ 0 → x + 1 < exp x`).
- `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean`:
  `Real.tendsto_one_add_pow_exp_of_tendsto` (`n · g n → t` implies `(1 + g n)^n → exp t`).
- Basic Mathlib: `StronglyMeasurable.mono`, `Nat.sSup_mem`, `le_csSup`, `Finset.sup'`, `IsGreatest`, `IsGLB`, `Measure.map`,
  `Measure.restrict`, `volume`.

## References

- Pieter C. Allaart and José A. Islas, *A sharp lower bound for choosing the maximum of an
  independent sequence*, arXiv:1511.02211v2 (2016): Theorem 1.1, Remark 1.2, Theorem 2.1 (the odds
  theorem as stated there), Theorem 2.2 with its proof, Lemma 2.3, §3 Lemmas 3.2–3.6 and the proof of
  Theorem 1.1.
- Rémi Dendievel, *New developments of the odds theorem*, arXiv:1212.1391v1 (2012), §1, Theorem 1
  and the remark on the bound `1/e`.
- Robert J. Vanderbei, *The postdoc variant of the secretary problem*, preprint dated 6 November
  2011 on the author's page at Princeton (`vanderbei.princeton.edu`): equations (1)–(3), Theorems 1
  and 2.
- L. Bayón, P. Fortuny Ayuso, J. M. Grau, A. M. Oller-Marcén and M. M. Ruiz, *The best-or-worst and
  the postdoc problems*, arXiv:1706.07185v1 (2017): §4, Theorems 1 and 2 and the remark after the
  formula for `F_n^{BW}`; §5, Theorem 7 and the formula for `F_n^{PD}`.
- Thomas S. Ferguson, *Optimal Stopping and Applications*, online text on the author's page at
  UCLA, Chapter 2, §2.1 (p. 2.2) and §2.2 (pp. 2.4–2.5).
- The odds theorem is due to F. T. Bruss (Ann. Probab. 28, 2000) and the bound `1/e` to Bruss
  (Ann. Probab. 31, 2003), as Allaart and Islas and Dendievel attribute them; the postdoc problem
  was also solved by J. S. Rose (1982), as Vanderbei and Bayón et al. report.
