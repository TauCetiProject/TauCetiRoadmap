# Roadmap: the Jonckheere–Terpstra test and trend tests

**Summary.** Observations are divided into `k` groups that carry a hypothesized order, and the
question is whether the observations tend to increase along that order. The Jonckheere–Terpstra
statistic `J` counts, over all pairs of observations from two different groups, the pairs in
which the observation from the later group is the larger one, a tie counting one half. It is the
sum, over the pairs of groups `i < j`, of the Mann–Whitney counts of group `j` against group
`i`. When every group has one member, `2J` minus a constant is the Mann–Kendall trend statistic
`S = Σ_{p<q} sign(x_q − x_p)`. The null
hypothesis is that the observations are exchangeable: an i.i.d. sample from a law without atoms,
or, where ties are allowed, any exchangeable law.

The headline theorems are these. Write `N` for the number of observations and `nᵢ` for the
group sizes.

- *Terpstra's decomposition.* For an i.i.d. sample from a law without atoms, `J` is the sum of
  `k` independent counts, the count of group `j` against all earlier groups having the null law
  of the Mann–Whitney statistic with sample sizes `n₁ + ⋯ + n_{j−1}` and `nⱼ`. Hence `J` has mean
  `(N² − Σ nᵢ²)/4` and variance `(N²(2N + 3) − Σ nᵢ²(2nᵢ + 3))/72`.
- *Ties.* Given the observed values, with tie groups of sizes `t`, the average of `J` over all
  rearrangements of the values is the same mean, and its variance is Terpstra's
  `(N⁽³⁾ − Σ nᵢ⁽³⁾)(N⁽³⁾ − Σ t⁽³⁾)/(36 N⁽³⁾) + (N⁽²⁾ − Σ nᵢ⁽²⁾)(N⁽²⁾ − Σ t⁽²⁾)/(8 N⁽²⁾)`, with
  falling factorials `N⁽ʳ⁾ = N(N − 1)⋯(N − r + 1)` and a quotient by zero read as `0`. Under any
  exchangeable law the variance of `J` is the expectation of this quantity. For the Mann–Kendall
  statistic it gives `(N(N − 1)(2N + 5) − Σ t(t − 1)(2t + 5))/18`.
- *Normal limit.* For an i.i.d. sample from a law without atoms, along any sequence of layouts
  with `(N³ − Σ nᵢ³)/N² → ∞`, the standardized statistic converges in law to `N(0, 1)`. The
  number of groups may vary and groups may have one member, so the Mann–Kendall statistic is
  covered. The condition fails for one group of size `N − 1` and one of size `1`, and there the
  limit is uniform.
- *Consistency.* For independent observations with arbitrary laws, `Var J ≤ N³/4`. So the test
  that rejects for `J` above its null mean plus a fixed multiple of its null standard deviation
  has power tending to `1` whenever `E J` exceeds the null mean by more than any multiple of
  `N^{3/2}`.

The roadmap builds on MathematicalStatisticsNonparametric (ranks, the Mann–Whitney statistic and
its null moments, Kendall's tau), on MathematicalStatisticsAsymptotic (the Hájek projection,
Lindeberg's theorem, Slutsky's lemma) and on FriedmanAndBlockedRankTests (the sum of squares of
midranks, which evaluates the tie terms). Layer 1 relates `J` to Kendall's `S`, Layer 2 treats the
null law without ties, Layer 3 ties and the Mann–Kendall statistic, Layer 4 the projection, the
normal limit and consistency.

## Conventions

- **Namespace.** The prototypes live in `TauCetiRoadmap.JonckheereTerpstraAndTrendTests`.
- **Data.** `x : Fin N → ℝ` and a group map `g : Fin N → Fin k`; observation `p` belongs to
  group `g p`, and the hypothesized trend increases with the group index. `nᵢ = groupSize g i`
  is the number of `p` with `g p = i`; groups may be empty, and `Σ nᵢ = N`.
- **Pair score.** `pairScore a b` is `1` if `a < b`, `1/2` if `a = b`, and `0` if `a > b`.
- **Statistics.** `jonckheere g x = J = Σ_{g p < g q} pairScore (x p) (x q)`, summed over ordered
  pairs. `kendallS g x = S = Σ_{g p < g q} sign(x q − x p)`; with `g` the identity of `Fin N`,
  `S` is the Mann–Kendall statistic `Σ_{p<q} sign(x q − x p)`.
- **Null quantities.** `jonckheereNullMean g = (N² − Σ nᵢ²)/4`, the number of pairs in different
  groups divided by two; `jonckheereNullVariance g = (N²(2N + 3) − Σ nᵢ²(2nᵢ + 3))/72`. For a vector
  `v`, `tieSize v u` is the number of `p` with `v p = u`, and the tie groups of `v` are the values
  `u` it takes. `jonckheereTiedVariance g v` is the formula of the second headline, written in `ℝ`
  with Lean's division: its first quotient is `0` when `N ≤ 2` and its second when `N ≤ 1`, and in
  both cases the numerator is `0` as well.
- **Laws.** The i.i.d. null law is `Measure.pi (fun _ : Fin N ↦ P)` with `P` a probability
  measure without atoms (`NullSingletonClass P`); `F = cdf P`. A law `μ` on `Fin N → ℝ` is
  exchangeable when the coordinates form an exchangeable family in Tau Ceti's sense
  (`TauCeti.Probability.ExchangeableFamily μ (fun p x ↦ x p)`). Under alternatives the observations
  are independent with laws `Q p`, the law `Measure.pi Q`.
- **Moments and limits.** Means are Bochner integrals, variances Mathlib's `Var[·; ·]`; every
  statistic here is bounded and measurable, so all moments are finite. Convergence in law is
  Mathlib's `TendstoInDistribution`, along a sequence of layouts `g ν : Fin (N ν) → Fin (k ν)`.

## Layer 1: the statistic and Kendall's S

### 1.1 Terpstra's identity

For every `g` and `x`:

- `2J − S = 2 · jonckheereNullMean g = Σ_{i<j} nᵢ nⱼ`;
- `N(N − 1)/2 · kendallTau z = S`, where `z p = (g p, x p)` and `kendallTau` is Kendall's tau of
  MathematicalStatisticsNonparametric 3.3; for `N ≤ 1` both sides are `0`.

So the Jonckheere–Terpstra test is Kendall's test of association between the group label and the
observation, with the ties of the group label counted as Kendall's `S` counts them.

Lean: `two_mul_jonckheere_sub_kendallS`. Source: Terpstra, §3, (3.2), p. 328, states the first
identity. (Proved here.) For all reals `a`, `b`, `2 pairScore a b − sign(b − a) = 1`, so `2J − S`
is the number of ordered pairs `(p, q)` with `g p < g q`, which is `Σ_{i<j} nᵢ nⱼ`, and
`2 Σ_{i<j} nᵢ nⱼ = N² − Σ nᵢ²`. For the second identity, `kendallTau z` is
`(N(N − 1))⁻¹` times the sum over ordered pairs `p ≠ q` of `sign((g p − g q)(x p − x q))`, which
is `sign(g p − g q) sign(x p − x q)`. A pair with `g p = g q` contributes `0`; a pair with
`g p < g q` and its reverse each contribute `sign(x q − x p)`. So the sum is `2S`. For `N ≤ 1`
there are no pairs, and the prefactor `N(N − 1)` is `0`.

*Needs:* MathematicalStatisticsNonparametric 3.3 (the definitions `kendallTau` and `uStatistic`,
copied).

**Checks.**

- `g = (0, 0, 1)`, `x = (2, 1, 1)`: the pairs `(0, 2)` and `(1, 2)` score `0` and `1/2`, so
  `J = 1/2`; `S = −1 + 0 = −1`; `2J − S = 2 = n₀ n₁`.
- Negative control: the strict count `#{g p < g q, x p < x q}`, which is `0` here, does not satisfy
  the identity: `0 − (−1) = 1 ≠ 2`.
- Exact check over 200 random tied layouts with `N ≤ 7` and up to three groups: both identities.

### Examples

- With `g` the identity of `Fin N`, `nᵢ = 1`, and `S = 2J − N(N − 1)/2` is the Mann–Kendall
  statistic.

### Dependencies

MathematicalStatisticsNonparametric 3.3 (definitions copied).

## Layer 2: the null law without ties

Throughout, `P` is a probability measure on `ℝ` without atoms and the sample has the law
`Measure.pi (fun _ : Fin N ↦ P)`.

### 2.1 Terpstra's decomposition

Let `terpstraComponent g x j = Σ pairScore (x p) (x q)` over the pairs with `g p < j` and
`g q = j`: the Mann–Whitney count of group `j` against the union of the groups before it. Then:

- `J = Σ_j terpstraComponent g x j` for every `x`;
- the components `j ↦ terpstraComponent g x j` are independent;
- the component `j` has the law of `mannWhitney y y'` (MathematicalStatisticsNonparametric 3.3)
  for independent samples `y` of size `aⱼ = #{p | g p < j}` and `y'` of size `nⱼ` from `P`.

Lean: `jonckheere_terpstra_decomposition`. Source: Terpstra, §4, Lemma 1, Theorem I and Lemma 2,
p. 329. (Proved here, along Terpstra's argument.) The decomposition: a pair with
`g p < g q` is counted in the component `j = g q` and in no other. The sample is injective almost
surely, since `P` has no atoms, and on injective samples `pairScore (x p) (x q) = 1` exactly when
`rank x p < rank x q`; the rank vector minus one is a uniform random permutation
(MathematicalStatisticsNonparametric 3.1, `measure_rank_eq_perm` with the whole space as `A`).
Write `G_j` for the observations with `g p ≤ j` and `cⱼ = aⱼ + nⱼ` for their number. For a
permutation `r` let `Sⱼ(r)` be the set of positions, among `1, …, cⱼ`, that the members of group
`j` occupy in the relative order of `G_j`, and `Tⱼ(r)` the relative order within group `j`. The
relative order of `G_j` is determined by that of `G_{j−1}`, by `Sⱼ` and by `Tⱼ`, and every choice
of these occurs, so `r ↦ (Sⱼ(r), Tⱼ(r))_j` is a bijection from the permutations of `Fin N` onto
the product over `j` of the `nⱼ`-subsets of `{1, …, cⱼ}` and the orderings of group `j`; both
sides have `N! = Π_j C(cⱼ, nⱼ) nⱼ!` elements. A uniform permutation is therefore sent to the
uniform law on the product, so the `Sⱼ` are independent and each is uniform on the `nⱼ`-subsets
of `{1, …, cⱼ}`. The member of group `j` at relative position `s` lies above
`s − (its position within group j)` members of earlier groups, so
`terpstraComponent g x j = Σ_{s ∈ Sⱼ} s − nⱼ(nⱼ + 1)/2`, a function of `Sⱼ`: the components are
independent. Likewise `mannWhitney y y'` is the rank sum of `y'` in the pooled sample minus
`nⱼ(nⱼ + 1)/2` (MathematicalStatisticsNonparametric 3.3, its rank-sum identity, on the almost
sure event that the pooled sample is injective), and by 3.1
applied to the pooled sample, whose law is `Measure.pi` on `Fin (aⱼ + nⱼ)`, the set of ranks of `y'`
is uniform on the `nⱼ`-subsets of `{1, …, cⱼ}`: the two laws agree.

*Needs:* MathematicalStatisticsNonparametric 3.1 (`measure_rank_eq_perm`, the definition
`rank`), 3.3 (`mannWhitney`, copied; its rank-sum identity).

**Checks.**

- Sizes `(1, 2, 2)`: the components have the Mann–Whitney laws with sizes `(1, 2)` (uniform on
  `{0, 1, 2}`) and `(3, 2)`; over all `120` orderings their joint law is the product of the
  marginals.
- Full enumeration of all orderings, for ten layouts with `N ≤ 6` (groups interleaved in the index
  set, empty groups, one group): independence, the marginal laws, and the moments of 2.2.
- Negative control: the components are not identically distributed: for sizes `(2, 2)` the
  component of group `0` is `0` and that of group `1` has variance `5/3`.

### 2.2 The exact null mean and variance

`E J = (N² − Σ nᵢ²)/4` and `Var J = (N²(2N + 3) − Σ nᵢ²(2nᵢ + 3))/72`.

Lean: `integral_variance_jonckheere`. Source: Terpstra, §4, Theorem II, (4.2), pp. 329–330, derives
it from Kendall's variance of `S`. (Proved here, from 2.1.) By 2.1 and
MathematicalStatisticsNonparametric 3.3 (`integral_variance_mannWhitney`) the component `j` has
mean `aⱼ nⱼ/2` and variance `aⱼ nⱼ (aⱼ + nⱼ + 1)/12`. Summing the means,
`Σ_j aⱼ nⱼ = Σ_{i<j} nᵢ nⱼ = (N² − Σ nᵢ²)/2`. The components are independent and bounded, so their
variances add (Mathlib `IndepFun.variance_sum`). With `f(c) = c²(2c + 3)/6`,
`f(a + n) − f(a) − f(n) = a n (a + n + 1)`, and `a_{j+1} = aⱼ + nⱼ`, so the sum telescopes:
`Σ_j aⱼ nⱼ (aⱼ + nⱼ + 1) = f(N) − Σ_j f(nⱼ)`, and dividing by `12` gives the variance.

*Needs:* 2.1; MathematicalStatisticsNonparametric 3.3 (`integral_variance_mannWhitney`);
Mathlib `IndepFun.variance_sum`, `integral_map`.

**Checks.**

- Enumeration of all orderings: sizes `(2, 2)`: `E J = 2`, `Var J = 5/3`; `(1, 2, 2)`: `4`, `11/3`;
  `(2, 2, 2)`: `6`, `19/3`; `(1, 1, 1, 1, 1)`: `5`, `25/6`.
- `k = 2`: the formula is `n₀ n₁ (N + 1)/12`, the Mann–Whitney variance.
- One group, or `N ≤ 1`: `J = 0`, and both formulas give `0`.
- Negative control: the variance of a sum of `Σ_{i<j} nᵢ nⱼ` independent fair coins,
  `Σ_{i<j} nᵢ nⱼ/4`, is `1` for sizes `(2, 2)`, not `5/3`: the pair scores are positively
  correlated.

### Examples

- Sizes `(1, 2, 2)`: `Var J = 2/3 + 3 = 11/3`, the sum of the component variances
  `1·2·4/12` and `3·2·6/12`.

### Dependencies

Layer 1 (definitions); MathematicalStatisticsNonparametric 3.1, 3.3; Mathlib.

## Layer 3: ties

### 3.1 The moments given the observed values

For every `g` and every `v : Fin N → ℝ`, ties allowed, the average over the `N!` permutations `σ`
of `Fin N` of `J(g, v ∘ σ)` is `(N² − Σ nᵢ²)/4`, and the average of its squared deviation from
this mean is `jonckheereTiedVariance g v`:

`(N⁽³⁾ − Σ nᵢ⁽³⁾)(N⁽³⁾ − Σ t⁽³⁾)/(36 N⁽³⁾) + (N⁽²⁾ − Σ nᵢ⁽²⁾)(N⁽²⁾ − Σ t⁽²⁾)/(8 N⁽²⁾)`,

with `t` running over the tie sizes of `v`.

Lean: `sum_perm_jonckheere`. Source: Terpstra, §6, p. 333, states the formula, from Kendall's
book, without proof. (Proved here.) Write `a_{pq} = sign(g q − g p)` and `b_{pq} = sign(v q − v p)`,
antisymmetric arrays vanishing on the diagonal, and `Γ_σ = Σ_{p,q} a_{pq} b_{σp σq}`. By 1.1,
`J(g, v ∘ σ) − (N² − Σ nᵢ²)/4 = Γ_σ/4`. For `p ≠ q`, `(σp, σq)` is uniform on the ordered pairs of
distinct indices, and `Σ_{r ≠ s} b_{rs} = 0`, so the mean of `Γ_σ` is `0`. In
`Γ_σ² = Σ a_{pq} a_{p'q'} b_{σp σq} b_{σp' σq'}`
the average over `σ` of the last product depends only
on which of `p, q, p', q'` coincide:

- `(p', q') = (p, q)` gives `B₂/N⁽²⁾` and `(p', q') = (q, p)` gives `−B₂/N⁽²⁾`, with
  `B₂ = Σ b_{rs}²`;
- exactly one coincidence gives `±D_b/N⁽³⁾`, with `D_b = Σ_r b_r² − B₂` and `b_r = Σ_s b_{rs}`:
  `+` when `p' = p` or `q' = q`, `−` when `p' = q` or `q' = p`;
- four distinct indices give `0`: `(Σ b_{rs})² = 0`, and the coincident terms subtracted from it
  sum to `B₂ − B₂ + D_b − D_b − D_b + D_b = 0`.

The same coincidence classes of `a` sum to `A₂`, `−A₂` and `±D_a`, so the average of `Γ_σ²` is
`2A₂B₂/N⁽²⁾ + 4 D_a D_b/N⁽³⁾`; when `N⁽³⁾ = 0` there are no three distinct indices and
`D_a = D_b = 0`, and when `N⁽²⁾ = 0` likewise `A₂ = B₂ = 0`. Now `A₂ = N⁽²⁾ − Σ nᵢ⁽²⁾` (ordered
pairs in different groups) and `B₂ = N⁽²⁾ − Σ t⁽²⁾`. For the `D` terms,
`b_r = #{s | v s > v r} − #{s | v s < v r} = N + 1 − 2 midrank v r`, by
FriedmanAndBlockedRankTests 1.1 (the midrank is `(#{s | v s < v r} + 1 + rank v r)/2`, and
`rank v r` counts the `s` with `v s ≤ v r`). Hence, by FriedmanAndBlockedRankTests 1.2,
`Σ_r b_r² = 4 Σ_r (midrank v r − (N + 1)/2)² = (N³ − N − Σ (t³ − t))/3`, and
`D_b = (N³ − N − Σ(t³ − t))/3 − N² + Σ t² = (N⁽³⁾ − Σ t⁽³⁾)/3`, using `Σ t = N`. The same argument
for the vector of group labels `p ↦ g p` gives `D_a = (N⁽³⁾ − Σ nᵢ⁽³⁾)/3`. Dividing the average of
`Γ_σ²` by `16` gives the formula.

*Needs:* 1.1; FriedmanAndBlockedRankTests 1.1 (`sum_midrank`), 1.2 (`sum_sq_midrank_sub`).

**Checks.**

- `g = (0, 0, 1, 1)`, `v = (1, 1, 2, 3)`: average `2`, variance `3/2 = 2/3 + 5/6`, by enumeration of
  the `24` permutations; the formula without ties gives `5/3`, so the tie correction is needed.
- Twenty layouts with exact enumeration, among them sizes `(1, 2, 2)` with values
  `(1, 1, 2, 2, 3)`: `49/15`; `(2, 2, 2)` with `(1, 1, 2, 2, 3, 3)`: `86/15`; `(1, 2, 3)` with
  `(1, 1, 1, 2, 2, 3)`: mean `11/2`, `201/40`; `(2, 3, 2)` with `(1, 1, 2, 2, 2, 3, 4)`: `306/35`;
  `(2, 2, 3)` with `(1, 1, 1, 1, 2, 2, 3)`: `269/35`; and sixty random layouts with `N ≤ 7`.
- Degenerate cases: all values equal, `Var = 0` (sizes `(2, 2, 1)`); one group, `J = 0`; `N = 2`
  with `v = (5, 5)`: `J = 1/2` and variance `0`, the formula's first quotient being `0/0 = 0`.
- The formula equals the three-term form `A/72 + B/(36 N⁽³⁾) + C/(8 N⁽²⁾)` in which it is often
  quoted, with `A = N⁽²⁾(2N + 5) − Σ nᵢ⁽²⁾(2nᵢ + 5) − Σ t⁽²⁾(2t + 5)`, `B = (Σ nᵢ⁽³⁾)(Σ t⁽³⁾)` and
  `C = (Σ nᵢ⁽²⁾)(Σ t⁽²⁾)`, on every layout above and on 3000 random layouts with `N ≤ 30`.

### 3.2 The moments under an exchangeable law

If `μ` is an exchangeable probability measure on `Fin N → ℝ`, ties allowed, then
`E J = (N² − Σ nᵢ²)/4` and `Var J = E[jonckheereTiedVariance g x]`. When `x` is injective
`μ`-almost surely the integrand is `jonckheereNullVariance g` (all `t = 1`).

Lean: `integral_variance_jonckheere_of_exchangeable`. (Proved here.) Exchangeability with the
selections `σ` and the identity gives `μ.map (· ∘ σ) = μ` for every permutation `σ` (Tau Ceti
`blockLaw`). So `E J(x) = E J(x ∘ σ)` and `E (J(x) − m)² = E (J(x ∘ σ) − m)²`, `m` the null mean.
Averaging over `σ` and exchanging the finite sum with the integral, 3.1 gives `E J = m`, and then
`Var J = E (J − m)² = E[jonckheereTiedVariance g x]`. Both integrands are bounded and measurable:
`J` is a finite sum of multiples of indicators of the sets `{x p < x q}` and `{x p = x q}`, and
`jonckheereTiedVariance g x` depends only on which coordinates of `x` are equal.

*Needs:* 3.1; Tau Ceti `ExchangeableFamily`, `blockLaw`.

**Checks.**

- The i.i.d. law on `{0, 1, 2}` with probabilities `(1/2, 1/3, 1/6)`, sizes `(2, 2)`: `E J = 2` and
  `Var J = 7/6`, equal to `E[jonckheereTiedVariance g x]`, by exact summation over the `81`
  samples; the mixture with weights `1/3`, `2/3` of this law and the i.i.d. law with probabilities
  `(1/5, 4/5)` on `{0, 1}` (exchangeable, not i.i.d.): `Var J = 367/450`, again equal.
- For an i.i.d. law without atoms, 3.2 recovers 2.2.

### 3.3 The Mann–Kendall statistic

Let `g` be the identity of `Fin N` and `S = Σ_{p<q} sign(x q − x p)`. Under an exchangeable law,
`E S = 0` and `Var S = E[(N(N − 1)(2N + 5) − Σ t(t − 1)(2t + 5))/18]`, the sum over the tie groups
of `x`; if `x` is injective almost surely, `Var S = N(N − 1)(2N + 5)/18`.

Lean: `integral_variance_mannKendall`. Source: Terpstra, §1, p. 327, relates Mann's trend count
to Kendall's `S`. (Proved here.) By 1.1, `S = 2J − N(N − 1)/2`, so `E S = 0` and `Var S = 4 Var J`
by 3.2. With all `nᵢ = 1`, `Σ nᵢ⁽²⁾ = Σ nᵢ⁽³⁾ = 0` and
`4 · jonckheereTiedVariance = (N⁽³⁾ − Σ t⁽³⁾)/9 + (N⁽²⁾ − Σ t⁽²⁾)/2`; for `N ≤ 2` the first term is
`0` on both readings, since every `t ≤ 2`. Since `2c⁽³⁾ + 9c⁽²⁾ = c(c − 1)(2c + 5)`, this is the
stated integrand. Without ties every `t(t − 1)` vanishes.

*Needs:* 1.1, 3.2.

**Checks.**

- Values `(1, 1, 2, 2, 2)` rearranged uniformly: `Var S = 12 = (300 − 18 − 66)/18`; values
  `(1, 2, 3, 4, 5)`: `50/3`; `(1, 1, 1, 2)`: `5`; `(3, 3)`: `0`; all by enumeration.
- `N = 2` without ties: `S = ±1`, variance `1 = 2 · 1 · 9/18`.
- MathematicalStatisticsNonparametric 3.3 gives `Var τ̂ = 2(2N + 5)/(9N(N − 1))` for Kendall's tau
  of two independent atomless coordinates; by 1.1, `S = N(N − 1)τ̂/2` for the pairs `(p, x p)`, and
  `(N(N − 1)/2)² · 2(2N + 5)/(9N(N − 1)) = N(N − 1)(2N + 5)/18` agrees.

### Examples

- `N = 4`, data `(1, 2, 2, 3)`: one tie of size `2`, `S = 5`, and the null variance given the
  values is `(4 · 3 · 13 − 2 · 9)/18 = 23/3`.

### Dependencies

Layer 1; FriedmanAndBlockedRankTests 1.1, 1.2; Tau Ceti exchangeability.

## Layer 4: projection, normal limit and consistency

### 4.1 The Hájek projection and its remainder

Let `P` be without atoms, `F = cdf P`, and `wₚ = #{q | g q < g p} − #{q | g p < g q}`
(`trendWeight`). Let `Ĵ` be the Hájek projection of `J` (MathematicalStatisticsAsymptotic 6.1,
`hajekProjection`, copied). Then:

- `Ĵ(x) = (N² − Σ nᵢ²)/4 + Σ_p wₚ (F(x p) − 1/2)` for every `x`;
- `Var Ĵ = Σ_p wₚ²/12`;
- `Var(J − Ĵ) = (N² − Σ nᵢ²)/24`.

Lean: `hajekProjection_jonckheere`. (Proved here.) Let `M = Σ_{i<j} nᵢ nⱼ` be the number of
scored pairs. `P` has no atoms, so `P(Y < a) = P(Y ≤ a) = F(a)` and, by Fubini, two independent
draws are equal with probability `0`. Fix `i` and `x`. In `∫ J(update y i (x i)) dy`, a pair
`(i, q)` contributes `P(Y > x i) = 1 − F(x i)`, a pair `(p, i)` contributes `F(x i)`, and a pair
avoiding `i` contributes `1/2`, by symmetry of the two coordinates. Summing over `i` and
subtracting `(N − 1) E J = (N − 1)M/2`, a pair `(p, q)` contributes
`(1 − F(x p)) + F(x q) + (N − 2)/2 − (N − 1)/2 = 1/2 − (F(x p) − 1/2) + (F(x q) − 1/2)`, and
collecting the terms of each observation gives the formula, with `M/2` the null mean. By the
probability integral transform (Tau Ceti `cdf_map_eq_volume_restrict`) the `F(X p)` are independent
and uniform on `[0, 1]`, with variance `1/12`, which gives `Var Ĵ`. For the remainder,
`J − Ĵ = Σ_π h_π` over the scored pairs `π = (p, q)`, with
`h_π = pairScore (x p) (x q) − 1/2 + (F(x p) − 1/2) − (F(x q) − 1/2)`. For fixed `a`,
`∫ h(a, Y) dP(Y) = (1 − F(a)) − 1/2 + (F(a) − 1/2) − 0 = 0`, since `E F(Y) = 1/2`, and likewise
`∫ h(Y, b) dP(Y) = 0`. Hence `E h_π h_π' = 0` for `π ≠ π'`: integrate first over a coordinate that
lies in one pair and not in the other. In `pairScore − 1/2 = −(F(x p) − 1/2) + (F(x q) − 1/2) + h_π`
the three terms are orthogonal, and `pairScore` takes the values `0` and `1` almost surely, with
mean `1/2`, so `1/4 = 1/12 + 1/12 + E h_π²` and `E h_π² = 1/12`. So `Var(J − Ĵ) = M/12`.

*Needs:* 2.2 (the mean); MathematicalStatisticsAsymptotic 6.1 (`hajekProjection`, copied); Tau
Ceti `cdf_map_eq_volume_restrict`; Mathlib `iIndepFun_pi`, `IndepFun.variance_sum`.

**Checks.**

- Exactly, for 3000 random size vectors (up to seven groups of up to thirty): the null variance of
  2.2 minus `Σ wₚ²/12` equals `(N² − Σ nᵢ²)/24`. For instance sizes `(2, 3)`:
  `w = (−3, −3, 2, 2, 2)`,
  `Σ w²/12 = 5/2`, `Var J = 3`, difference `1/2 = 12/24`.
- Negative control: the remainder is not negligible at fixed `N`: for sizes `(1, 1)`, `J` is `0`
  or `1`, `Ĵ = F(x 1) − F(x 0) + 1/2`, and `Var(J − Ĵ) = 1/12`, a third of `Var J = 1/4`.

### 4.2 The normal limit

Let `P` be without atoms and `g ν : Fin (N ν) → Fin (k ν)` a sequence of layouts with
`(N³ − Σ nᵢ³)/N² → ∞`. Then
`(J − (N² − Σ nᵢ²)/4)/√(jonckheereNullVariance)` converges in law to `N(0, 1)`.

Lean: `tendstoInDistribution_jonckheere`. Source: Terpstra, §4, Theorem III and (4.3), p. 330,
proves the limit by characteristic functions when all group sizes are comparable to a common size
`n`, `0 < A < nᵢ/n < B`, as `n` or the number `k` of groups tends to infinity. Under that
condition with `k ≥ 2`, `(N³ − Σ nᵢ³)/N² ≥ N − max nᵢ ≥ (k − 1)An → ∞`, since
`Σ nᵢ³ ≤ (max nᵢ) N²`; so the hypothesis here is weaker, and the route is different. (Proved
here.) Write `v` for the null variance. Since `72v = 2(N³ − Σ nᵢ³) + 3(N² − Σ nᵢ²)` and the
second bracket is nonnegative, `v ≥ (N³ − Σ nᵢ³)/36`, so `v/N² → ∞`; in particular `v > 0`
eventually. By 2.2 `Var J = v`, and by 4.1 `Var(J − Ĵ) ≤ N²/24`,
so `Var(J − Ĵ)/Var J → 0`. The residual `J − Ĵ` is orthogonal to `Ĵ`
and has mean `0` (MathematicalStatisticsAsymptotic 6.1, `integral_sub_hajekProjection_mul_eq_zero`,
with `Ĵ` a sum of functions of one coordinate), so `Var J = Var Ĵ + Var(J − Ĵ)` and
`Var J/Var Ĵ → 1`. The projection theorem (MathematicalStatisticsAsymptotic 6.1,
`tendsto_integral_sq_standardized_sub_of_isProjection`) gives that the standardized `J` minus the
standardized `Ĵ` tends to `0` in `L²`, hence in probability (Mathlib
`tendstoInMeasure_of_tendsto_eLpNorm`). The standardized `Ĵ` is `Σ_p Y_p` with
`Y_p = wₚ(F(X p) − 1/2)/√(Var Ĵ)` independent, centred, with variances summing to `1`, and
`|Y_p| ≤ N/(2√(Var Ĵ))`, which tends to `0` because `Var Ĵ ≥ v − N²/24`. So for every `ε > 0` the
Lindeberg sum is `0` from some `ν` on, and Lindeberg's theorem
(MathematicalStatisticsAsymptotic 1.2, `tendstoInDistribution_sum_of_lindeberg`, in dimension one
with `S` the `1 × 1` identity, transported to `ℝ` by Mathlib `TendstoInDistribution.continuous_comp`
applied to the coordinate map, whose image law is `gaussianReal 0 1` by Mathlib
`measurePreserving_eval_multivariateGaussian`) gives `N(0, 1)`. Slutsky's
lemma (MathematicalStatisticsAsymptotic 1.1, `TendstoInDistribution.of_tendstoInProbability_dist`)
finishes.

*Needs:* 2.2, 4.1; MathematicalStatisticsAsymptotic 1.1, 1.2, 6.1; Tau Ceti
`cdf_map_eq_volume_restrict`; Mathlib `tendstoInMeasure_of_tendsto_eLpNorm`,
`TendstoInDistribution.continuous_comp`, `measurePreserving_eval_multivariateGaussian`.

**Checks.**

- Proportional sizes: if `nᵢ ≤ (1 − δ)N` for all `i`, then `Σ nᵢ³ ≤ (max nᵢ) N² ≤ (1 − δ)N³`, and
  the ratio is at least `δN`.
- The Mann–Kendall statistic: `nᵢ = 1`, ratio `(N³ − N)/N² → ∞`.
- `k = 2`: the ratio is `3 n₀ n₁/N`, which tends to infinity exactly when both sizes do, the
  hypothesis of the Mann–Whitney limit of MathematicalStatisticsNonparametric 4.2.
- Negative control: sizes `(1, N − 1)`. The ratio is `3 − 3/N`, `J` is uniform on
  `{0, 1, …, N − 1}` (exact enumeration for `N ≤ 6`), `v = (N² − 1)/12`, and the standardized
  statistic converges to the uniform law on `[−√3, √3]`, not to `N(0, 1)`.

### 4.3 Consistency

Let the observations be independent with arbitrary laws `Q ν p`. Then, for every `ν`:

- `E J = Σ_{g p < g q} (P(Xₚ < X_q) + P(Xₚ = X_q)/2)`;
- `Var J ≤ N³/4`;

and if `(E J − (N² − Σ nᵢ²)/4)/N^{3/2} → ∞`, then for every real `c` the probability that `J`
exceeds `(N² − Σ nᵢ²)/4 + c √(jonckheereNullVariance)` tends to `1`.

Lean: `jonckheere_consistency`. Source: Terpstra, §5, Theorem IV, pp. 331–332, proves
consistency under his condition (b), the same rate. The variance bound here holds without
continuity and has a shorter proof; it is not comparable with his (5.4), which bounds the variance
by `¼ Σ_{i<j} nᵢ nⱼ (nᵢ + nⱼ − 1) + 2 Σ_{i<j<k} nᵢ nⱼ n_k`. Expanding, (5.4) minus `N³/4` equals
`(2N³ + 10 Σ nᵢ³ + 3 Σ nᵢ² − 18 N Σ nᵢ² − 3N²)/24`, so `N³/4` is the smaller bound exactly when
this numerator is positive: for `N ≥ 10` groups of size one, for ten or more groups of equal size,
and for nine equal groups of size at least `3`. (5.4) is the smaller one for `1 ≤ N ≤ 9` groups of
size one, for at most eight nonempty groups of equal size (two groups of size `m`: `m²(2m − 1)/4`
against `2m³`) and for nine equal groups of size `1` or `2`. (Proved here.) The mean: the pair
`(Xₚ, X_q)` has the law `Q p ⊗ Q q`. The variance: `J` is a sum of `M ≤ N²/2` pair scores with
values in `[0, 1]`; by Mathlib `variance_sum` its variance is the sum of their covariances; two
scores whose pairs are disjoint are independent, and every covariance is at most `1/4`
(Cauchy–Schwarz, each variance being at most `1/4`). A fixed pair shares an index with at most
`2N − 3` pairs, itself included, so `Var J ≤ M(2N − 3)/4 ≤ N³/4`. The power: the hypothesis forces
`N ≥ 1` eventually, and then `v ≤ 5N³/72`. Write `D = E J − (N² − Σ nᵢ²)/4`. Eventually `D > |c|√v`,
and the event `J ≤ (N² − Σ nᵢ²)/4 + c√v` is contained in `|J − E J| ≥ D − |c|√v`, of probability at
most `(N³/4)/(D − |c|√v)²` by Chebyshev's inequality (Mathlib `meas_ge_le_variance_div_sq`), which
tends to `0` because `(D − |c|√v)/N^{3/2} ≥ D/N^{3/2} − |c|√(5/72) → ∞`.

*Needs:* 2.2 (the null quantities); Mathlib `variance_sum`, `meas_ge_le_variance_div_sq`,
`iIndepFun_pi`.

**Checks.**

- Exact summation for independent non-identical laws on `{0, 1, 2}` and five layouts with
  `N ≤ 5`: the mean formula, `Var J ≤ M(2N − 3)/4` and `Var J ≤ N³/4`.
- Comparison with (5.4), exactly in rational arithmetic on 313930 size vectors (every multiset of at
  most twelve sizes in `{0, …, 8}` and random ones with up to thirty groups): the expansion holds on
  each. Groups of size one: `177` against `729/4` at `N = 9`, `1005/4` against `250` at `N = 10`,
  `913/2` against `432` at `N = 12`; equal groups: `N³/4` is the smaller for nine groups of size
  `3` to `59` and for ten to thirteen groups of size `1` to `59`, and never for at most eight equal
  groups.
- Normal shifts: if group `i` has law `N(θᵢ, 1)` with `θ` increasing, `E J − E₀ J` is
  `Σ_{i<j} nᵢ nⱼ (Φ((θⱼ − θᵢ)/√2) − 1/2)`; with fixed `k`, fixed `θ` and sizes proportional to
  `N` it is of order `N²`, and the test is consistent.
- Negative control: without the rate the conclusion fails: under the i.i.d. atomless null, along
  layouts satisfying the hypothesis of 4.2, `E J − E₀ J = 0` and the rejection probability tends
  to `1 − Φ(c)` by 4.2, not to `1`.

### Examples

- With `c = z_α`, the upper `α`-quantile of `N(0, 1)`, the test of 4.3 has asymptotic level `α`
  under the i.i.d. null by 4.2, and is consistent under the rate of 4.3.

### Dependencies

Layers 2 and 3; MathematicalStatisticsAsymptotic 1.1, 1.2, 6.1; Tau Ceti; Mathlib.

## Scope and ownership

**Owned here.** The Jonckheere–Terpstra statistic and Kendall's `S` for a grouped ordering
(Layer 1); Terpstra's decomposition and the exact null moments (Layer 2); the exact moments given
the observed values with ties, under exchangeable laws, and for the Mann–Kendall statistic
(Layer 3); the Hájek projection of `J`, its normal limit and its consistency (Layer 4).

**Used from other roadmaps.** MathematicalStatisticsNonparametric: the definitions `mannWhitney`,
`kendallTau` and its `uStatistic` are copied; the law of the ranks (3.1), the rank-sum form of the
Mann–Whitney statistic and its null moments (3.3) are cited. For `k = 2` and no ties, 2.2 is its
Mann–Whitney variance, and 4.2 contains its Mann–Whitney limit (4.2 there) with the same
hypothesis. Its Kendall null variance (3.3) concerns two random coordinates; the Mann–Kendall
statistic has one deterministic coordinate, and its variance here comes from 3.2.
MathematicalStatisticsAsymptotic: `hajekProjection` is copied, and its orthogonality, the
projection theorem (6.1), Lindeberg's theorem (1.2) and Slutsky's lemma (1.1) are cited.
FriedmanAndBlockedRankTests: its midrank identities (1.1, 1.2) are cited in the route of 3.1; its
Page statistic is the trend test for block designs, and nothing of it is restated.

**Carriers.** Groups are indexed by `Fin k` with its order; any finite linearly ordered index set
is order-isomorphic to one of these. Observations are real, matching the rank vocabulary of the
suppliers and the distribution function used in Layer 4. The identity `2J − S = Σ_{i<j} nᵢ nⱼ` of
1.1 and the rearrangement moments of 3.1 use only the order of the values.

**Not treated.** Exact null tables and recursions (computations); the normal limit with ties,
which would need a central limit theorem for rearrangements of fixed values; the Pitman efficiency
of the test against normal location alternatives; the converse of Terpstra's consistency theorem;
multiple comparisons and umbrella alternatives; Sen's slope estimator.

**Related formal work.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`,
Apache-2.0), without `sorry`, in `PaperLib/Statistics/Nonparametric/RankSum/Basic.lean`, proves
for two samples on any finite index types the identity of the tie-adjusted Mann–Whitney count with
the midrank sum (`ProbabilityTheory.wilcoxonRankSum_eq_mannWhitneyU_add`) and the variance of a
midrank sum over the subsets of a fixed size, ties allowed
(`ProbabilityTheory.variance_subsetRankSum_powersetCard`). The latter is the case `k = 2` of 3.1,
written with midranks; that library is not a dependency of Tau Ceti, so 3.1 is stated here for
every `k`. In the same library and commit, without `sorry`,
`PaperLib/Statistics/Nonparametric/TheilSen.lean` proves the symmetry and the Mahonian generating
function of the inversion count of a permutation
(`PaperLib.Equiv.Perm.card_filter_inversions_eq_sub`,
`PaperLib.Equiv.Perm.sum_pow_card_inversions`),
from which the null law of the Mann–Kendall statistic without ties follows by counting, and Sen's
pairwise-slope interval; it states no moments of the statistic and nothing with ties or under an
exchangeable law. No formalization of the Jonckheere–Terpstra statistic, Terpstra's decomposition
or the moments of the Mann–Kendall statistic was found.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.IndepFun.variance_sum`
  (variance of a sum of pairwise independent `L²` variables), `ProbabilityTheory.variance_sum`
  (variance of a finite sum as the double sum of covariances, finite measure, `L²` summands),
  `ProbabilityTheory.meas_ge_le_variance_div_sq` (Chebyshev's inequality, `L²`, `c > 0`).
- `Mathlib/Probability/Independence/Basic.lean`: `ProbabilityTheory.iIndepFun_pi` (coordinatewise
  maps of a product of probability measures are independent).
- `Mathlib/MeasureTheory/Constructions/Pi.lean`: `MeasureTheory.Measure.pi_map_pi`.
- `Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`:
  `MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm` (convergence in `Lᵖ`, `p ≠ 0`, implies
  convergence in measure).
- `Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`:
  `MeasureTheory.TendstoInDistribution`, `TendstoInDistribution.continuous_comp`.
- `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`:
  `ProbabilityTheory.measurePreserving_eval_multivariateGaussian` (a coordinate of
  `multivariateGaussian μ S` has the law `gaussianReal (μ i) (S i i)`).

### From Tau Ceti

- `TauCeti/Probability/Exchangeability/Family.lean`: `TauCeti.Probability.ExchangeableFamily`
  (the law of `(X (k i))_i` is the same for any two injective selections `k`), with
  `TauCeti.Probability.blockLaw` from `TauCeti/Probability/Process/PathLaw/Basic.lean`.
- `TauCeti/Probability/Quantile.lean`: `MeasureTheory.Measure.cdf_map_eq_volume_restrict` (for an
  atomless probability measure `ν` on `ℝ`, `cdf ν` maps `ν` to Lebesgue measure on `[0, 1]`).

### From TauCetiRoadmap.MathematicalStatisticsNonparametric

- 3.1: the definition `rank`; `measure_rank_eq_perm` (under an atomless i.i.d. law the rank vector
  is uniform on the permutations).
- 3.3: the definitions `mannWhitney`, `kendallTau` and the local `uStatistic` (copied verbatim);
  the rank-sum identity of `mannWhitney` (without ties, the Mann–Whitney count is the rank sum
  of the second sample minus `n(n + 1)/2`); `integral_variance_mannWhitney` (null mean
  `mn/2`, variance `mn(m + n + 1)/12`, common atomless law).

### From TauCetiRoadmap.MathematicalStatisticsAsymptotic

- 1.1: `TendstoInDistribution.of_tendstoInProbability_dist` (Slutsky's lemma on varying spaces).
- 1.2: `tendstoInDistribution_sum_of_lindeberg` (Lindeberg–Feller for row-wise independent
  centred vectors in `EuclideanSpace ℝ (Fin k)`).
- 6.1: the definition `hajekProjection` (copied verbatim);
  `integral_sub_hajekProjection_mul_eq_zero`
  (the residual is orthogonal to sums of one-coordinate `L²` functions);
  `tendsto_integral_sq_standardized_sub_of_isProjection` (the projection theorem).

### From TauCetiRoadmap.FriedmanAndBlockedRankTests

- 1.1: `sum_midrank` (the midrank of `x i` is `(#{j | x j < x i} + 1 + rank x i)/2`).
- 1.2: `sum_sq_midrank_sub` (`Σ (midrank x i − (k + 1)/2)² = (k³ − k)/12 − (1/12) Σ (t³ − t)`).

## References

- T. J. Terpstra, *The asymptotic normality and consistency of Kendall's test against trend, when
  ties are present in one ranking*, Indagationes Mathematicae 14 (1952), 327–333,
  https://ir.cwi.nl/pub/8258/8258D.pdf (§1, p. 327: Mann's trend count and Kendall's `S`; §3,
  (3.1)–(3.2), p. 328: the statistic and `2T − S = Σ_{i<j} nᵢ nⱼ`; §4, Lemmas 1–2 and
  Theorems I–III, pp. 329–330: the decomposition, independence, null moments and the normal
  limit; §5, (5.4) and Theorem IV, pp. 331–332: consistency; §6, pp. 332–333: the moments with
  ties).
