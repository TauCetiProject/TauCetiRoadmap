# Roadmap: first-passage percolation: the time constant and the shape theorem

**Summary.** First-passage percolation gives the nearest-neighbour edges of `ℤ^d` (`d ≥ 1`)
independent nonnegative weights with a common law `ν` and studies the passage time `T(x, y)`, the
infimum of the total weights of the lattice paths from `x` to `y`. When `E T(0, e₀) < ∞`, the
quotient `T(0, n e₀) / n` converges almost surely to the axial time constant `μ(e₀)`, the infimum
of `E T(0, n e₀) / n` over `n ≥ 1`. This roadmap goes from there to the shape of the random ball
`B(t)`, the set of points of `ℝ^d` whose coordinatewise integer part is reached from the origin
by time `t`. Below `‖y‖₁` is the sum and `‖y‖` the largest of the `|yᵢ|`. The headline theorems
are these.

- *The time constant is a seminorm.* If `E T(0, e₀) < ∞`, the time constant extends to a seminorm
  `μ` on `ℝ^d`, invariant under the symmetries of the lattice, with
  `μ(e₀) ‖y‖ ≤ μ(y) ≤ μ(e₀) ‖y‖₁`; so `μ` vanishes identically or is a norm.
- *Bounds.* For `d ≥ 2` and a law with finite mean that is not a point mass, `μ(e₀) < E τ`
  (Hammersley–Welsh). If `(2d − 1) ν{0} < 1`, then `μ(e₀) > 0`, and for some `c > 0` almost
  surely `T(0, n e₀) ≥ c n` for all large `n`.
- *The shape theorem.* If `E exp(s τ) < ∞` for some `s > 0`, then almost surely
  `|T(0, x) − μ(x)| / ‖x‖₁ → 0` as `‖x‖₁ → ∞`. If moreover `μ(e₀) > 0`, then for every
  `0 < ε < 1`, almost surely `(1 − ε) B_μ ⊆ B(t) / t ⊆ (1 + ε) B_μ` for all large `t`, where
  `B_μ = {μ ≤ 1}`; if `μ(e₀) = 0`, then almost surely `B(t) / t` contains every ball centred at
  the origin for all large `t`.
- *A moment is necessary.* If the `d`-th moment of the least of the `2d` weights at a vertex is
  infinite, then almost surely, for every `C`, infinitely many `x` have `T(0, x) > C ‖x‖₁`.

The roadmap continues SubadditiveAndMultiplicativeErgodicTheorems, which defines the passage time
and the axial time constant, proves the almost sure axial limit, states in prose that the limit
exists and is almost surely constant in every lattice direction, and proves Kingman's theorem in
`L¹`, with which Layer 1 identifies those limits with infima of means. It
uses the lattice graph and the count of its self-avoiding paths from BernoulliPercolation for
positivity, and Mathlib's product measures, Chernoff bound and Borel–Cantelli lemmas.

Layer 1 extends the time constant to `ℝ^d`, proves the dichotomy, and identifies the almost sure
and `L¹` limit in each lattice direction. Layer 2 bounds the axial time constant from above and
below. Layer 3 proves a local bound on passage times, uniform convergence in all directions, the
two forms of the shape theorem, and the necessity of a moment condition.

## Conventions

- **Lattice and edges.** `ℤ^d` is `Fin d → ℤ` with `d ≥ 1` (`NeZero d`); coordinates are indexed
  by `0, …, d − 1` and `eᵢ` is `Pi.single i 1`. The edge `(i, z)` joins `z` and `z + eᵢ`; the `2d`
  edges at `x` are `(i, x)` and `(i, x − eᵢ)` for `i < d`.
- **Weights.** A configuration is `τ : Fin d × (Fin d → ℤ) → ℝ≥0`. The law `ν` is a probability
  measure on `ℝ≥0` with its Borel σ-algebra, and the weights are i.i.d. with law `ν`: their joint
  law is `P_ν = Measure.infinitePi fun _ ↦ ν`. "Almost surely" refers to `P_ν`. Expectations of
  nonnegative quantities are lower Lebesgue integrals in `ℝ≥0∞`; `E τ` is `∫⁻ t, t ∂ν`.
- **Paths and passage times.** Lattice paths (lists of unit steps), their travel times, the passage
  time `passageTime τ x y` and the axial time constant `timeConstant ν` (the infimum over `n ≥ 1`
  of `E T(0, n e₀) / n`, in `ℝ≥0∞`) are those of SubadditiveAndMultiplicativeErgodicTheorems §7.2.
  `Suggested.lean` carries verbatim copies, each to be replaced by the declaration implementing
  that section in Tau Ceti. The passage time is a finite nonnegative real and `T(x, x) = 0`.
- **Norms.** For `x` in `ℤ^d` or `ℝ^d`, `‖x‖₁` is the sum of the `|xᵢ|`, and `‖y‖` is Mathlib's
  norm on `Fin d → ℝ`, the largest `|yᵢ|`. The integer part `⌊y⌋` is taken coordinatewise.
- **Time constants.** `timeConstantAt ν x` is the infimum over `n ≥ 1` of `E T(0, n x) / n` in
  `ℝ≥0∞`; at `x = e₀` it is `timeConstant ν`. The time constant on `ℝ^d` is
  `μ(y) = timeConstantFun ν y`, the limit (Mathlib's `Filter.limUnder` along `atTop`) of the real
  numbers `timeConstantAt ν ⌊n y⌋ / n`, where `ℝ≥0∞` values are sent to `ℝ` by `toReal` (so `⊤`
  becomes `0`). Without a moment hypothesis these are junk values; every statement about `μ` assumes
  `E T(0, e₀) < ∞` or an exponential moment. We write `μ(e₀)` for `timeConstant ν`, a value in
  `[0, ∞]`; when `E T(0, e₀) < ∞` it is finite (SubadditiveAndMultiplicativeErgodicTheorems §7.2),
  and its real value `(timeConstant ν).toReal`, which 1.2 uses, is the time constant on `ℝ^d` at
  the point `e₀` (1.1).
- **Moment hypotheses.** *Finite mean passage time*: `E T(0, e₀) < ∞`, the hypothesis of
  SubadditiveAndMultiplicativeErgodicTheorems §7.2. *Exponential moment*: for some `s > 0` the
  function `t ↦ exp(s t)` is integrable for `ν`. An exponential moment gives `E τ < ∞`, since
  `s t ≤ exp(s t)`, and `E T(0, e₀) ≤ E τ` through the one-step path.
- **Shapes.** The limit shape is `B_μ = limitShape ν = {y : μ(y) ≤ 1}`. The wet region at a real
  time `t` is `B(t) = wetRegion τ t = {y ∈ ℝ^d : T(0, ⌊y⌋) ≤ t}`, the union of the cubes
  `x + [0, 1)^d` over the lattice points `x` with `T(0, x) ≤ t`; it is empty for `t < 0`. Scalar
  multiples `r • S` of sets are pointwise, and `B(t) / t` is `t⁻¹ • B(t)`.
- **Limits.** "For all large `t`" is `Filter.atTop` on `ℝ`; "as `‖x‖₁ → ∞`" and "infinitely many
  `x`" are the cofinite filter on `ℤ^d`.
- **Sources.** ADH is Auffinger–Damron–Hanson and CT is Cerf–Théret (see References).

## Layer 1: The time constant in every direction

### 1.1 The time constant is a seminorm

Prove `exists_seminorm_eq_timeConstantFun`: let `ν` be a probability law on `ℝ≥0` with
`E T(0, e₀) < ∞`. Then `timeConstantAt ν x < ∞` for every `x ∈ ℤ^d`; for every `y ∈ ℝ^d` the
numbers `timeConstantAt ν ⌊n y⌋ / n` converge to `μ(y)`; `μ` is a seminorm (some
`Seminorm ℝ (Fin d → ℝ)` has `μ` as its function); `μ(x) = (timeConstantAt ν x).toReal` at every
lattice point `x`; and `μ` is invariant under every permutation of the coordinates and under
changing the sign of one coordinate. ADH
states these properties for rational directions in §2.1 (the list after (2.4), p. 11) without
proof. (Proved here.)

*Needs:* SubadditiveAndMultiplicativeErgodicTheorems §7.2; Mathlib `Subadditive.tendsto_lim`,
`MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`, `Seminorm`, `Filter.limUnder`.

**Checks.**

- Constant weights, `ν` the point mass at `c ≥ 0`: a lattice path from `0` to `x` has at least
  `‖x‖₁` steps and a monotone path has exactly `‖x‖₁`, so `T(0, x) = c ‖x‖₁`,
  `timeConstantAt ν x = c ‖x‖₁`, and `μ(y) = c ‖y‖₁` because `‖⌊n y⌋‖₁ / n → ‖y‖₁`. On `ℤ²` the
  limit shape is the square `|y₀| + |y₁| ≤ 1/c` for `c > 0`, not a Euclidean disc.
- `d = 1`: every path from `0` to `n` crosses each of the `|n|` edges between them, so `T(0, n)` is
  the sum of those weights and `timeConstantAt ν x = E τ · |x|`; when `E τ < ∞`,
  `μ(y) = E τ · |y|`.
- At `x = e₀` the infimum defining `timeConstantAt ν e₀` is the one defining `timeConstant ν`, term
  by term (`n • e₀` in both).

**Route.** Write `g(a) = E T(0, a)` for `a ∈ ℤ^d`.

1. *Symmetries of the law.* A permutation of the coordinates or a change of sign of one
   coordinate is a map `σ` of `ℤ^d` fixing `0`, and it induces a bijection `σ̂` of the edges with
   `T_τ(σ x, σ y) = T_{τ ∘ σ̂}(x, y)`: map a path step by step. Composing a configuration with a
   bijection of the edges preserves `P_ν` (Mathlib
   `MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`). Hence `g ∘ σ = g`, and
   `E T(z, z + a) = g(a)` by the translation covariance of
   SubadditiveAndMultiplicativeErgodicTheorems §7.2 and the same invariance for translations.
   Reversing a path (reverse the list of steps and flip each direction) gives a path back over the
   same edges, so `T(x, y) = T(y, x)`; with translation, `g(−a) = g(a)`.
2. *Means.* By the triangle inequality of §7.2 and step 1, `g(a + b) ≤ g(a) + g(b)`. Since
   `g(±eᵢ) = g(e₀) < ∞`, `g(a) ≤ ‖a‖₁ g(e₀)` is finite for every `a`.
3. *Lattice directions.* For fixed `a`, `n ↦ g(n a)` is a subadditive sequence of nonnegative reals,
   so by Fekete's lemma (Mathlib `Subadditive.tendsto_lim`) `g(n a) / n` converges to its infimum
   over `n ≥ 1`, which is `timeConstantAt ν a`; write `μ_ℤ(a)` for this finite value. Passing to
   the limit in step 2 and along subsequences: `μ_ℤ(k a) = k μ_ℤ(a)` for `k ∈ ℕ`,
   `μ_ℤ(a + b) ≤ μ_ℤ(a) + μ_ℤ(b)`, `μ_ℤ ∘ σ = μ_ℤ` for the maps `σ` of step 1,
   `μ_ℤ(−a) = μ_ℤ(a)`, and `μ_ℤ(a) ≤ ‖a‖₁ μ_ℤ(e₀)`. Hence `|μ_ℤ(a) − μ_ℤ(b)| ≤ μ_ℤ(e₀) ‖a − b‖₁`.
4. *Extension.* For `y ∈ ℝ^d` put `aₙ = ⌊n y⌋`. Each coordinate of `m aₙ − n aₘ` has absolute value
   at most `m + n`, so by step 3
   `|μ_ℤ(aₙ)/n − μ_ℤ(aₘ)/m| = |μ_ℤ(m aₙ) − μ_ℤ(n aₘ)| / (n m) ≤ d μ_ℤ(e₀) (1/n + 1/m)`. The sequence
   is Cauchy; its limit is `μ(y)`, and `|μ_ℤ(aₙ)/n − μ(y)| ≤ d μ_ℤ(e₀) / n`. At a lattice point
   `aₙ = n x` and the sequence is constant, equal to `μ_ℤ(x)`.
5. *Seminorm.* The coordinates of `⌊n y⌋ − ⌊n y'⌋` differ from those of `n (y − y')` by less than
   `1`, and those of `⌊n (y + y')⌋ − ⌊n y⌋ − ⌊n y'⌋` lie in `{0, 1}`; dividing step 3 by `n` gives
   `|μ(y) − μ(y')| ≤ μ_ℤ(e₀) ‖y − y'‖₁` and `μ(y + y') ≤ μ(y) + μ(y')`. Along the subsequence `n k`,
   `μ(k y) = k μ(y)` for `k ∈ ℕ`, hence `μ(q y) = q μ(y)` for rational `q ≥ 0` and, by continuity,
   for real `q ≥ 0`. Since `⌊−n y⌋ + ⌊n y⌋` has coordinates in `{0, −1}` and `μ_ℤ(−a) = μ_ℤ(a)`,
   `μ(−y) = μ(y)`. So `μ` is nonnegative, subadditive and absolutely homogeneous: a seminorm.
6. *Symmetries.* `⌊n (y ∘ σ)⌋ = ⌊n y⌋ ∘ σ` for a permutation `σ`, and changing the sign of
   coordinate `i` of `y` changes that coordinate of `⌊n y⌋` to `−⌊n yᵢ⌋` up to `1`; the invariance
   of `μ_ℤ` and its Lipschitz bound (step 3) give the invariance of `μ`.

### 1.2 Zero or a norm

Prove `timeConstant_mul_norm_le_timeConstantFun`: under `E T(0, e₀) < ∞`, for every `y ∈ ℝ^d`,

    μ(e₀) ‖y‖ ≤ μ(y) ≤ μ(e₀) ‖y‖₁.

So either `μ(e₀) = 0` and `μ` vanishes identically, or `μ(e₀) > 0` and `μ` is a norm on `ℝ^d`
whose unit ball `B_μ` is compact, convex and symmetric, between the `ℓ¹` ball and the cube of
radius `1/μ(e₀)`. ADH, Theorem 2.6, p. 11, states the dichotomy without proof; the constants are
proved here. (Proved here.)

*Needs:* §1.1.

**Checks.**

- Point mass at `c > 0`, `d = 2`: `μ(y) = c ‖y‖₁`; the upper bound is an equality for every `y`, the
  lower bound is an equality at `y = e₀` and strict at `y = e₀ + e₁` (`c < 2c`).
- `d = 1`: both bounds read `μ(y) = E τ · |y|`, matching the Check of 1.1.

**Route.** By 1.1, `μ(eᵢ) = μ(e₀)` (a permutation exchanging `0` and `i`) and `μ(e₀)` is
`(timeConstantAt ν e₀).toReal = (timeConstant ν).toReal`. The upper bound is subadditivity and
homogeneity applied to `y = Σ yᵢ eᵢ`. For the lower bound, let `y'` be `y` with the sign of
coordinate `i` changed; by 1.1 `μ(y') = μ(y)`, and `y − y' = 2 yᵢ eᵢ`, so
`2 |yᵢ| μ(e₀) = μ(y − y') ≤ μ(y) + μ(y') = 2 μ(y)`. Take the largest `|yᵢ|`. If `μ(e₀) > 0` the
lower bound makes `μ` definite.

### 1.3 The limit in each lattice direction

Prove `tendsto_passageTime_div_timeConstantAt`: let `ν` be a probability law on `ℝ≥0` with
`E T(0, e₀) < ∞`. Then almost surely, for every `x ∈ ℤ^d` at once, `T(0, n x) / n` converges to
`(timeConstantAt ν x).toReal`, and for every `x ∈ ℤ^d` the mean of
`|T(0, n x) / n − (timeConstantAt ν x).toReal|` tends to `0`. By 1.1 the limit is `μ(x)`, so the
almost surely constant limit in the direction `x` of SubadditiveAndMultiplicativeErgodicTheorems
§7.2 is the infimum of means; this is ADH (2.4), p. 11, for lattice directions. (Proved here.)

*Needs:* §1.1; SubadditiveAndMultiplicativeErgodicTheorems §2.1, §2.4, §7.2 (its triangle
inequality, translation covariance and the prose target "Other directions", which has no Lean
statement); Mathlib `MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`, `Measurable.iInf`.

**Checks.**

- `d = 1`: `T(0, n x)` is the sum of the `n |x|` weights between `0` and `n x`, so the statement is
  the strong law of large numbers and its `L¹` form, with limit `E τ · |x|`.
- The hypothesis is needed. If the least weight `Y` of the `2d` edges at `0` has `E Y = ∞`, then
  `E T(0, n e₀) ≥ E Y = ∞` for every `n ≥ 1`, so `timeConstant ν = ∞` and its real value is `0`,
  while almost surely `T(0, n e₀) / n` is unbounded (the "Moment condition" target of
  SubadditiveAndMultiplicativeErgodicTheorems §7.2). For instance `d = 2` and `P(τ > t) = t^(−1/4)`
  for `t ≥ 1` (with `τ ≥ 1`) give `P(Y > t) = 1/t` for `t ≥ 1`.

**Route.** Fix `x ∈ ℤ^d`. The passage time is a measurable function of the configuration, an
infimum over the countably many lattice paths of finite sums of coordinates (Mathlib
`Measurable.iInf`). The functions `fₙ(τ) = T(0, n x)` form a subadditive process
(SubadditiveAndMultiplicativeErgodicTheorems §2.1) over the translation of the weights by `x`,
which preserves `P_ν` (Mathlib `MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`), by the
triangle inequality and translation covariance of §7.2 of that roadmap. They are integrable: a
permutation or a sign change of the coordinates maps lattice paths to lattice paths and induces a
bijection of the edges, and composing a configuration with it preserves `P_ν` (the same Mathlib
lemma), so every `T(0, ±eᵢ)` has the law of `T(0, e₀)`; with the triangle inequality and
translation, `E T(0, a) ≤ ‖a‖₁ E T(0, e₀) < ∞` for every `a ∈ ℤ^d`. The growth constant
`inf_{n ≥ 1} E fₙ / n` is `timeConstantAt ν x`, finite and nonnegative. The `L¹` form of Kingman's
theorem (§2.4 of that roadmap) gives almost sure and `L¹` convergence of `fₙ / n` to an integrable
invariant function whose integral is `(timeConstantAt ν x).toReal`. By the "Other directions"
target of its §7.2 this limit is almost surely constant, so it equals that integral almost surely.
Countably many `x` give the statement for all `x` at once.

### Dependencies

§1.1 uses SubadditiveAndMultiplicativeErgodicTheorems §7.2 and Mathlib `Subadditive.tendsto_lim`,
`MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`, `Seminorm` and `Filter.limUnder`. §1.2
uses §1.1. §1.3 uses §1.1, SubadditiveAndMultiplicativeErgodicTheorems §2.1, §2.4 and §7.2, and
Mathlib `MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj` and `Measurable.iInf`.

## Layer 2: Bounds on the time constant

### 2.1 The Hammersley–Welsh inequality

Prove `timeConstant_lt_lintegral`: if `d ≥ 2`, `E τ < ∞` and `ν` is not a point mass, then
`timeConstant ν < E τ` (ADH, Theorem 2.4, with its proof on p. 10; Hammersley and Welsh).

*Needs:* SubadditiveAndMultiplicativeErgodicTheorems §7.2; Mathlib
`MeasureTheory.Measure.infinitePi_pi`.

**Checks.**

- Point mass at `c`: `T(0, n e₀) = n c` and `timeConstant ν = c = E τ`, so the inequality is not
  strict; the hypothesis that `ν` is not a point mass is needed.
- `d = 1`: `T(0, n e₀)` is the sum of `n` weights and `timeConstant ν = E τ` for every `ν` with
  finite mean (the `d = 1` Check of SubadditiveAndMultiplicativeErgodicTheorems §7.2); `d ≥ 2` is
  needed.
- `ν` uniform on `{1, 2}`, `d = 2`, with `a = 1`, `b = 2`, `n = 3` in the route: the event has
  probability `(1/2)³ (1/2)⁵ = 1/256`, on it the straight path weighs `6` and the detour `5`, so
  `E T(0, 3 e₀) ≤ 9/2 − 1/256` and `timeConstant ν ≤ 3/2 − 1/768 < 3/2 = E τ`.

**Route.** Since `ν` is not a point mass, its distribution function `F` takes a value strictly
between `0` and `1` at some `a` (a distribution function with values in `{0, 1}` jumps from `0` to
`1` at one point, and `ν` is the point mass there); then `ν((a, ∞)) > 0`, so `ν([b, ∞)) > 0` for
some `b > a`. Fix `n > 2a / (b − a)`. Let `D` be the travel time of the straight path from `0` to
`n e₀`, through the edges `(0, k e₀)` for `k < n`, and let the detour go from `0` to `e₁`, along
`n` steps in direction `e₀`, and down to `n e₀`: `n + 2` edges, disjoint from those of the straight
path (this uses `d ≥ 2`). On the event that the straight edges have weight at least `b` and the
detour edges at most `a`, which has probability `ν([b, ∞))ⁿ F(a)ⁿ⁺² > 0` (Mathlib
`MeasureTheory.Measure.infinitePi_pi`), the detour weighs at most `(n + 2) a < n b ≤ D`. Everywhere
`T(0, n e₀) ≤ D`, `E D = n E τ < ∞`, and `D − T(0, n e₀)` is positive on an event of positive
probability, so `E T(0, n e₀) < n E τ`. The time constant is at most `E T(0, n e₀) / n`.

### 2.2 Positivity when few weights vanish

Prove `timeConstant_pos`: if `(2d − 1) ν{0} < 1`, there is `c > 0` such that almost surely
`T(0, n e₀) ≥ c n` for all large `n`, and `timeConstant ν > 0`. No moment hypothesis is made.
(Proved here.)

*Needs:* BernoulliPercolation §5.1; SubadditiveAndMultiplicativeErgodicTheorems §7.2; Tau Ceti
`TauCeti.latticeGraph`, `TauCeti.latticeGraph_adj_iff_exists`; Mathlib `SimpleGraph.Walk.bypass`,
`SimpleGraph.Walk.bypass_isPath`, `SimpleGraph.Walk.edges_bypass_subset_edges`,
`ProbabilityTheory.iIndepFun_infinitePi`, `MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- `ν` the point mass at `0`: `T ≡ 0` and `timeConstant ν = 0`; the hypothesis fails, since
  `(2d − 1) · 1 ≥ 1`.
- `d = 1`: the hypothesis is `ν{0} < 1`, and indeed `timeConstant ν = E τ > 0`.
- `ν = (δ₀ + 3 δ₁)/4` on `ℤ²` (`ν{0} = 1/4 < 1/3`): in the route
  `3 E exp(−λ τ) = 3/4 + (9/4) exp(−λ)`, which is below `1` exactly when `λ > log 9`.

**Route.** Let `φ(λ) = E exp(−λ τ)`; by dominated convergence `φ(λ) → ν{0}` as `λ → ∞`, so some
`λ` has `(2d − 1) φ(λ) < 1`, and some `c > 0` has `r = (2d − 1) exp(λ c) φ(λ) < 1`.

1. *Paths.* The lattice graph of BernoulliPercolation §1.1 is implemented in Tau Ceti as
   `TauCeti.latticeGraph`, whose neighbours of `z` are the points `z ± eᵢ`
   (`TauCeti.latticeGraph_adj_iff_exists`). Sending the edge `(i, z)` to the graph edge
   `{z, z + eᵢ}` is a bijection onto the edges of that graph: `{z, z + eᵢ} = {w, w + eⱼ}` forces
   `z = w` and `i = j`, since `z = w + eⱼ` and `w = z + eᵢ` would give `eᵢ + eⱼ = 0`; and by
   `TauCeti.latticeGraph_adj_iff_exists` every graph edge is `{z, z + eᵢ}` or `{z, z − eᵢ}`, the
   image of `(i, z)` or of `(i, z − eᵢ)`. So distinct edges of a path in the graph are distinct
   coordinates of the configuration. A lattice path from `0` to `n e₀` is a walk in that graph;
   its loop erasure (Mathlib `SimpleGraph.Walk.bypass`, a path by
   `SimpleGraph.Walk.bypass_isPath`) uses only edges of the walk
   (`SimpleGraph.Walk.edges_bypass_subset_edges`), each once, and has length `m ≥ n`, the `ℓ¹`
   distance. Weights are nonnegative, so the walk weighs at least the path.
2. *One path.* For a self-avoiding path `γ` with `m` edges, the edges are distinct, their weights
   independent (Mathlib `ProbabilityTheory.iIndepFun_infinitePi`), and by Markov's inequality
   `P(weight(γ) < c m) ≤ exp(λ c m) φ(λ)^m`.
3. *All paths.* By BernoulliPercolation §5.1 at most `2d (2d − 1)^(m − 1)` self-avoiding paths of
   length `m` start at `0`. By steps 1–2, `P(T(0, n e₀) < c n)` is at most the sum over `m ≥ n` of
   `2d (2d − 1)^(m − 1) exp(λ c m) φ(λ)^m ≤ (2d / (2d − 1)) rⁿ / (1 − r)`, which is summable in `n`.
   The Borel–Cantelli lemma (Mathlib `MeasureTheory.measure_limsup_atTop_eq_zero`) gives
   `T(0, n e₀) ≥ c n` for all large `n`, almost surely.
4. *The time constant.* Every path from `0` to `n e₀`, `n ≥ 1`, starts with an edge at `0`, so
   `T(0, n e₀)` is at least the least weight `Y` of the `2d` edges at `0`, and
   `P(Y > 0) = (1 − ν{0})^(2d) > 0` since `ν{0} < 1`; so `E T(0, n e₀) > 0` for each `n`. By step
   3, `E T(0, n e₀) / n ≥ c (1 − P(T(0, n e₀) < c n)) ≥ c / 2` for large `n`. The infimum over
   `n ≥ 1` is therefore positive.

### Dependencies

§2.1 uses SubadditiveAndMultiplicativeErgodicTheorems §7.2 and Mathlib
`MeasureTheory.Measure.infinitePi_pi`. §2.2 uses BernoulliPercolation §5.1,
SubadditiveAndMultiplicativeErgodicTheorems §7.2, Tau Ceti's lattice graph and Mathlib's walks,
loop erasure, product independence and Borel–Cantelli lemma. Layer 2 uses no section of Layer 1.

## Layer 3: The shape theorem

### 3.1 A local bound on passage times

Prove `exists_passageTime_le_of_near`: under an exponential moment there is a constant `C` such
that for every `ε > 0`, almost surely there is `R` with `T(x, y) ≤ C ε ‖x‖₁` for all lattice points
`x, y` with `‖x‖₁ ≥ R` and `‖y − x‖₁ ≤ ε ‖x‖₁`. CT prove this as Lemma 1, p. 16, for their
regularised passage times from an exponential tail bound (their Proposition 1); here that tail
bound is replaced by a Chernoff bound along one path. (Proved here.)

*Needs:* SubadditiveAndMultiplicativeErgodicTheorems §7.2; Mathlib
`ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `ProbabilityTheory.iIndepFun.mgf_sum`,
`ProbabilityTheory.iIndepFun_infinitePi`, `MeasureTheory.measure_limsup_cofinite_eq_zero`.

**Checks.**

- Point mass at `c`: `T(x, y) = c ‖y − x‖₁ ≤ c ε ‖x‖₁`, so the bound holds with `C = c` and every
  `R`.

**Route.** Let `M = E exp(s τ) ≥ 1` and `C = (1 + log M) / s`. For lattice points `x, y` with
`k = ‖y − x‖₁ ≤ ε ‖x‖₁`, the monotone path from `x` to `y` (all steps in coordinate `0`, then
coordinate `1`, and so on) has `k` distinct edges; let `S` be its weight. By Chernoff's bound
(Mathlib `ProbabilityTheory.measure_ge_le_exp_mul_mgf`, with `ProbabilityTheory.iIndepFun.mgf_sum`
and `ProbabilityTheory.iIndepFun_infinitePi`),
`P(S ≥ C ε ‖x‖₁) ≤ exp(−s C ε ‖x‖₁) M^k ≤ exp(−ε ‖x‖₁)`. At most `(2r + 1)^d` lattice points lie
within `ℓ¹` distance `r` of a point, and at most `(2n + 1)^d` have `‖x‖₁ = n`, so the sum over all
such pairs is at most the sum over `n` of `(2n + 1)^d (2 ε n + 1)^d exp(−ε n) < ∞`. By the
Borel–Cantelli lemma for a countable family (Mathlib
`MeasureTheory.measure_limsup_cofinite_eq_zero`), almost surely only finitely many pairs have
`S ≥ C ε ‖x‖₁`; take `R` beyond their `‖x‖₁`. Since `T(x, y) ≤ S`, the bound follows.

### 3.2 Uniform convergence in all directions

Prove `tendsto_passageTime_sub_timeConstantFun`: under an exponential moment, almost surely
`|T(0, x) − μ(x)| / ‖x‖₁ → 0` as `x` leaves every finite subset of `ℤ^d` (CT, Lemma 2 and its proof,
pp. 16–18; ADH, proof of Theorem 2.16, pp. 17–19).

*Needs:* §§1.1–1.3, §3.1; SubadditiveAndMultiplicativeErgodicTheorems §7.2.

**Checks.**

- Point mass at `c`: `T(0, x) = c ‖x‖₁ = μ(x)` and the quotient is `0` for every `x ≠ 0`.
- `d = 1`: the statement is the strong law of large numbers for the weights to the right and to the
  left of `0`, with `μ(x) = E τ · |x|`.

**Route.** The exponential moment gives `E T(0, e₀) < ∞`, so Layer 1 applies.

1. *Lattice directions.* By 1.3 and 1.1, almost surely `T(0, n x) / n → μ(x)` for every
   `x ∈ ℤ^d` at once.
2. *Contradiction.* Suppose that on an event of positive probability there are `δ > 0` and
   lattice points `yₙ` with `‖yₙ‖₁ → ∞` and `|T(0, yₙ) − μ(yₙ)| > δ ‖yₙ‖₁`. Fix a configuration in
   that event at which step 1 holds and 3.1 holds for every `ε = 1/k`, `k ≥ 1`. Pass to a
   subsequence with `yₙ / ‖yₙ‖₁ → z`. Given `η > 0`, choose `z' ∈ ℤ^d` with
   `‖z − z' / ‖z'‖₁‖₁ ≤ η`, let `hₙ` be the integer part of `‖yₙ‖₁ / ‖z'‖₁` and `y'ₙ = hₙ z'`;
   then `‖yₙ − y'ₙ‖₁ ≤ 3 η ‖yₙ‖₁` for large `n`. Take `η = 1/(3k)` for an integer `k`.
3. *Estimates.* Reversing a path (reverse the list of steps and flip each direction) gives a path
   back over the same edges, so `T(x, y) = T(y, x)`. With the triangle inequality and 3.1 for
   `ε = 3 η`, `|T(0, yₙ) − T(0, y'ₙ)| ≤ T(yₙ, y'ₙ) ≤ 3 C η ‖yₙ‖₁`. By step 1,
   `|T(0, hₙ z') − hₙ μ(z')| ≤ η hₙ ‖z'‖₁ ≤ η ‖yₙ‖₁` for large `n`. By 1.1 and 1.2,
   `|μ(yₙ) − hₙ μ(z')| ≤ μ(e₀) ‖yₙ − y'ₙ‖₁ ≤ 3 μ(e₀) η ‖yₙ‖₁`. Together,
   `|T(0, yₙ) − μ(yₙ)| ≤ (3 C + 1 + 3 μ(e₀)) η ‖yₙ‖₁` for large `n`, which contradicts the choice
   of `δ` when `η` is small.

### 3.3 The shape theorem

Prove `shape_theorem`: under an exponential moment and `timeConstant ν > 0`, for every `ε` with
`0 < ε < 1`, almost surely

    (1 − ε) • limitShape ν ⊆ t⁻¹ • wetRegion τ t ⊆ (1 + ε) • limitShape ν   for all large t.

Here `limitShape` and `wetRegion` are the sets `B_μ` and `B(t)` of the Conventions. This is the
Cox–Durrett shape theorem (ADH, Theorem 2.16, p. 15: for `d ≥ 2`, under the condition that the
least of `2d` weights has finite `d`-th moment and `ν{0} < p_c(d)`; for `d = 1` that condition
does not suffice, since `T(0, n)` is a sum of `n` weights and a weight may have infinite mean while
the least of two weights has finite mean), here under an exponential moment in every dimension;
the deduction from 3.2 is CT's proof of Theorem 3 (ii), p. 18.

*Needs:* §§1.1–1.2, §3.2.

**Checks.**

- Point mass at `c > 0`: `B_μ = {‖y‖₁ ≤ 1/c}` and `B(t) = {y : c ‖⌊y⌋‖₁ ≤ t}`.
- Some upper bound on `ε` is needed: for `ε = 3`, `(1 − ε) • B_μ = 2 • B_μ` (`B_μ` is
  symmetric) contains `2 e₀ / c` for the point mass at `c > 0`, while
  `T(0, ⌊2 t / c⌋ e₀) = c ⌊2 t / c⌋ > t` for `t ≥ c`, so the first inclusion fails for every large
  `t`.
- For `d ≥ 2`, `μ(e₀) > 0` is needed. If `μ ≡ 0`, then `B_μ = ℝ^d` and the first inclusion says
  `B(t) = ℝ^d`. For `ν = p δ₀ + (1 − p) δ₁` with `p_c(d) < p < 1`, the time constant vanishes by
  Kesten's theorem (ADH, Theorem 2.5), while for each `t` almost surely some lattice point `x`
  with `‖x‖₁ > t + 1` has weight `1` on every edge whose endpoints both lie within `ℓ¹` distance
  `t + 1` of `x`; a path from `0` to `x` ends with at least `⌊t + 1⌋ > t` such edges, so `x` is
  not reached by time `t`.

**Route.** By 1.2 and `μ(e₀) > 0`, `μ(x) ≥ μ(e₀) ‖x‖₁ / d`. Fix `δ > 0` and, by 3.2, `R` (depending
on `τ`) with `|T(0, x) − μ(x)| ≤ δ ‖x‖₁` for `‖x‖₁ ≥ R`; let `K` be the largest `T(0, x)` with
`‖x‖₁ < R`. For `y ∈ ℝ^d` let `x = ⌊t y⌋`, so `‖t y − x‖₁ ≤ d` and, by 1.1 and 1.2,
`|μ(t y) − μ(x)| ≤ d μ(e₀)`.

- *Second inclusion.* If `T(0, x) ≤ t` and `‖x‖₁ ≥ R`, then
  `μ(x) ≤ t + δ ‖x‖₁ ≤ t + (d δ / μ(e₀)) μ(x)`, so `μ(t y) ≤ t / (1 − d δ / μ(e₀)) + d μ(e₀)`. If
  `‖x‖₁ < R`, `μ(t y) ≤ μ(e₀) (R + d)`. For `δ` small and `t` large both are at most `(1 + ε) t`.
- *First inclusion.* If `μ(y) ≤ 1 − ε` and `‖x‖₁ ≥ R`, then
  `T(0, x) ≤ μ(x) (1 + d δ / μ(e₀)) ≤ ((1 − ε) t + d μ(e₀)) (1 + d δ / μ(e₀))`, at most `t` for `δ`
  small and `t` large; if `‖x‖₁ < R`, `T(0, x) ≤ K ≤ t` for `t ≥ K`.

### 3.4 The shape theorem for a zero time constant

Prove `closedBall_subset_wetRegion_of_timeConstant_eq_zero`: under an exponential moment, if
`timeConstant ν = 0`, then almost surely, for every `M`, `t⁻¹ • wetRegion τ t` contains the closed
ball of radius `M` about `0` (for the norm `‖·‖`) for all large `t`. ADH, Remark 2.17, p. 15,
states, after Kesten and without proof, that when the least of `2d` weights has finite `d`-th
moment this holds exactly when `ν{0} ≥ p_c(d)`; the deduction from 3.2 is proved here. (Proved
here.)

*Needs:* §1.2, §3.2.

**Checks.**

- `ν` the point mass at `0`: `T ≡ 0`, so `B(t) = ℝ^d` for every `t ≥ 0`.

**Route.** By 1.2, `μ ≡ 0`, so by 3.2 almost surely, for each `δ > 0`, there is `R` with
`T(0, x) ≤ δ ‖x‖₁` for `‖x‖₁ ≥ R`; let `K` be the largest `T(0, x)` with `‖x‖₁ < R`. It suffices to
treat `M ∈ ℕ` (countably many, and the balls increase with `M`). For `‖y‖ ≤ M` and `t ≥ 1`,
`x = ⌊t y⌋` has `‖x‖₁ ≤ d (t M + 1)`; with `δ = 1 / (2 d (M + 1))`, either `‖x‖₁ ≥ R` and
`T(0, x) ≤ (t M + 1) / (2 (M + 1)) ≤ t`, or `T(0, x) ≤ K ≤ t` once `t ≥ K`. So `t y ∈ B(t)`.

### 3.5 A moment condition is necessary

Prove `frequently_lt_passageTime_of_lintegral_eq_top`: let `Y` be the least weight of the `2d`
edges at `0`. If `E Y^d = ∞`, then almost surely, for every real `C`, infinitely many `x ∈ ℤ^d` have
`T(0, x) > C ‖x‖₁` (ADH, Remark 2.18, p. 16, with its proof there). No other hypothesis on `ν` is
made.

*Needs:* SubadditiveAndMultiplicativeErgodicTheorems §7.2; Mathlib
`ProbabilityTheory.measure_limsup_eq_one`, `ProbabilityTheory.iIndepFun_infinitePi`.

**Checks.**

- `d = 2` and `P(τ > t) = t^(−1/2)` for `t ≥ 1` (and `τ ≥ 1`): the least of four weights has
  `P(Y > t) = t^(−2)` for `t ≥ 1`, so `E Y = 1 + 1 = 2` and `E T(0, e₀) < ∞` (the moment condition
  of SubadditiveAndMultiplicativeErgodicTheorems §7.2), while `E Y² = 1 + ∫ 2 t · t^(−2) dt` over
  `t ≥ 1` is infinite: the axial time constant exists but `T(0, x) / ‖x‖₁` is unbounded.
- Under an exponential moment `E Y^d ≤ E τ^d < ∞`, so the hypothesis fails, consistently with 3.2.

**Route.** Let `m(x)` be the least weight of the `2d` edges at `x`. For `x ≠ 0` every path from `0`
to `x` ends with an edge at `x`, so `T(0, x) ≥ m(x)`. Two points of `(2ℤ)^d` are never neighbours,
so their sets of edges are disjoint, and the `m(x)`, `x ∈ (2ℤ)^d`, are independent with the law of
`Y` (Mathlib `ProbabilityTheory.iIndepFun_infinitePi`). It suffices to treat `C ∈ ℕ`, `C ≥ 1`. The
points of `(2ℤ)^d` with `‖x‖₁ < r` include those with all `|xᵢ| < r / d`, at least
`(r / d − 1)^d` of them when `r ≥ d`, so the sum over `x ∈ (2ℤ)^d` of `P(Y > C ‖x‖₁)`, which is
`E` of the number of such `x` with `C ‖x‖₁ < Y`, is at least `E (Y / (C d) − 1)^d` over `Y ≥ C d`,
which is infinite when `E Y^d = ∞`. Enumerating `(2ℤ)^d`, the second Borel–Cantelli lemma (Mathlib
`ProbabilityTheory.measure_limsup_eq_one`) gives infinitely many `x` with `m(x) > C ‖x‖₁`, almost
surely.

### Dependencies

§3.1 uses SubadditiveAndMultiplicativeErgodicTheorems §7.2 and Mathlib's Chernoff bound, product
independence and Borel–Cantelli lemma. §3.2 uses §§1.1–1.3, §3.1 and
SubadditiveAndMultiplicativeErgodicTheorems §7.2. §3.3 uses §§1.1–1.2 and §3.2.
§3.4 uses §1.2 and §3.2. §3.5 uses SubadditiveAndMultiplicativeErgodicTheorems §7.2 and Mathlib's
second Borel–Cantelli lemma and product independence. Layer 3 uses no section of Layer 2.

## Scope and ownership

Owned here: the time constant in every lattice direction `timeConstantAt` and on `ℝ^d`
`timeConstantFun`, the limit shape `limitShape` and the wet region `wetRegion`; the theorems of
1.1–3.5, among them (1.3) the identification of the almost sure and `L¹` limit in each lattice
direction with the infimum of means.

Stated by SubadditiveAndMultiplicativeErgodicTheorems §7.2 and used here: lattice paths, travel and
passage times and the axial time constant (copied verbatim in `Suggested.lean`), the triangle
inequality, translation covariance, the almost sure axial limit, and the almost surely constant
limit in every lattice direction ("Other directions"); its §2.1 and §2.4 (subadditive processes,
Kingman's theorem in `L¹`). BernoulliPercolation §5.1 supplies the count of self-avoiding paths
in the lattice graph of its §1.1, which pinned Tau Ceti implements. That roadmap's §5.2 proves
`1/(2d − 1) ≤ p_c(d)`, so the hypothesis of 2.2 lies inside the range `ν{0} < p_c(d)` of Kesten's
theorem.

Not treated here:

- Kesten's theorem that, when `E T(0, e₀) < ∞`, `μ(e₀) > 0` exactly when `ν{0} < p_c(d)` (ADH,
  Theorem 2.5, p. 11, for the constant of their Theorem 2.1, defined under condition (2.1), p. 8,
  which for `d ≥ 2` is equivalent to `E T(0, e₀) < ∞`). Without that hypothesis the
  equivalence fails for `timeConstant ν`, which is `∞` whenever the least of the `2d` weights at
  `0` has infinite mean, whatever `ν{0}` is; CT, §1.2, pp. 4–5, keep the moment-free limit in
  probability apart for that case. CT prove its two non-critical halves (their Propositions 4
  and 5, pp. 24–25) from an estimate of Kesten for `ν{0} < p_c(d)` and from the uniqueness of the
  infinite cluster of zero-weight edges, which BernoulliPercolation lists as not treated there.
- The shape theorem for `d ≥ 2` under the optimal Cox–Durrett condition (finite `d`-th moment of
  the least of `2d` weights, whose necessity in every dimension is 3.5); its sufficiency needs a
  renormalisation argument. For `d = 1` that condition does not suffice: the edge weight itself
  needs a finite mean.
- Continuity of the time constant in `ν` (Cox–Kesten), the van den Berg–Kesten comparison,
  curvature, flat edges and strict convexity of `B_μ`, fluctuations, concentration, geodesics,
  Busemann functions, and Richardson's growth model.

**Prior formalization.**

- nitromannitol/FPP-Geodesics (commit `9e730be7ed4d`, Apache-2.0):
  `AhlbergHoffman.Strict.Shape.exists_isShapeNorm_of_iid` in
  `AhlbergHoffman/Strict/Infra/Shape/Theorem.lean` proves without `sorry`, on `ℤ²` and for
  i.i.d. weights whose atom at `0` is below the bond-percolation threshold of `ℤ²` and whose least
  of four weights has a finite second moment, that a norm `μ` with `T(0, z) = μ(z) + o(|z|)` almost
  surely exists; `AhlbergHoffman.Shape.exists_isShapeNorm` in
  `AhlbergHoffman/Infra/Shape/Theorem.lean` is the atomless case. It treats `d = 2` only and no
  zero time constant; it does not state 2.1, 3.5 or the moment-free positivity of 2.2.
- openai/math (commit `231fff3d8465`, Apache-2.0): `lean/OAI/Probability/LatticePassage/`
  (`MeanTimeConstant.lean`, `TimeConstantNorm.lean`, `MeanPositivity.lean`,
  `DirectionalConvergence.lean`) treats exponential weights of mean one on `ℤ²`: directional time
  constants from means, a seminorm extending them, their positivity and directional convergence.
- random-fields/percolation (commit `a230d96c9182`): `Percolation/Extensions/FirstPassage.lean` and
  `FirstPassageMean.lean` define passage times and a wet region of closed cubes on `ℤ^d`, with the
  triangle inequality, translation and the mean axial time constant by Fekete's lemma; no almost
  sure limit and no shape theorem.
- amardeepsarkar/visibility-fpp-dynamics (commit `e87d42a0f971`): `lean/FPPVisibility/Kesten.lean`,
  `FPPVisibility.kesten`, a linear lower bound on the weight of long self-avoiding paths for laws
  without an atom at `0` on graphs of bounded degree.
- facebookresearch/atlas-lean (commit `59666f062ffb`):
  `MathlibExt/Probability/Percolation/PlanarFirstPassage.lean`, definitions for planar
  first-passage percolation (`IsTimeConstant`, `limitShape`) with no limit theorem.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.infinitePi` (`Mathlib/Probability/ProductMeasure.lean`): the product of a
  family of probability measures; `MeasureTheory.Measure.infinitePi_pi` (same file): the measure of
  a product of measurable sets over finitely many coordinates is the product of the measures.
- `MeasureTheory.Measure.map_infinitePi_infinitePi_of_inj`
  (`Mathlib/Probability/Independence/InfinitePi.lean`): for an injective reindexing `f`, the image
  of the product measure under `ω ↦ ω ∘ f` is the product over the new index set.
- `ProbabilityTheory.iIndepFun_infinitePi` (`Mathlib/Probability/Independence/InfinitePi.lean`):
  the coordinates are independent under the product of probability measures.
- `Subadditive.tendsto_lim` (`Mathlib/Analysis/Subadditive.lean`): a subadditive real sequence with
  `u n / n` bounded below converges after division by `n` to `Subadditive.lim`, its infimum over
  `n ≥ 1`.
- `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (`Mathlib/Probability/Moments/Basic.lean`): for a
  finite measure, `t ≥ 0` and `exp(t X)` integrable, `P(X ≥ ε) ≤ exp(−t ε) mgf X t`;
  `ProbabilityTheory.iIndepFun.mgf_sum` (same file): the moment generating function of a finite sum
  of independent measurable variables is the product.
- `MeasureTheory.measure_limsup_atTop_eq_zero` and `MeasureTheory.measure_limsup_cofinite_eq_zero`
  (`Mathlib/MeasureTheory/OuterMeasure/BorelCantelli.lean`): the first Borel–Cantelli lemma for
  sequences and for countable families; `ProbabilityTheory.measure_limsup_eq_one`
  (`Mathlib/Probability/BorelCantelli.lean`): the second, for independent measurable events.
- `SimpleGraph.Walk.bypass`, `SimpleGraph.Walk.bypass_isPath`,
  `SimpleGraph.Walk.edges_bypass_subset_edges` (`Mathlib/Combinatorics/SimpleGraph/Paths.lean`): the
  loop erasure of a walk is a path whose edges are edges of the walk.
- `Measurable.iInf` (`Mathlib/MeasureTheory/Constructions/BorelSpace/Order.lean`): a countable
  infimum of measurable functions is measurable. Used in 1.3.
- `Seminorm` (`Mathlib/Analysis/Seminorm.lean`) and `Filter.limUnder`
  (`Mathlib/Topology/Defs/Filter.lean`).

### From Tau Ceti

- `TauCeti.latticeGraph` and `TauCeti.latticeGraph_adj_iff_exists`
  (`TauCeti/Combinatorics/SimpleGraph/LatticeGraph.lean`): the nearest-neighbour graph on `ℤ^d`
  (two points adjacent when their `ℓ¹` distance is `1`), the graph of BernoulliPercolation §1.1,
  and the description of the neighbours of `x` as the points `x ± eᵢ`. Used in 2.2.

### From TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems

- §7.2: the definitions of lattice steps, paths, travel times, `passageTime` and `timeConstant`,
  copied verbatim; the triangle inequality
  `TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems.passageTime_le_add` (for all
  configurations and points) and translation covariance
  `TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems.passageTime_translate`; the prose
  target "Other directions": if `E T(0, e₀) < ∞`, for every `x ∈ ℤ^d` the limit of `T(0, n x) / n`
  exists almost surely and is almost surely constant; the prose target "Moment condition", whose
  last clause gives `limsup T(0, n e₀) / n = ∞` almost surely when the least of `2d` weights has
  infinite mean (a Check of 1.3). Used in 1.1, 1.3, 2.1, 2.2, 3.1, 3.2 and 3.5.
- §2.1: `TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems.IsSubadditiveProcess`, for a
  measure-preserving map. §2.4:
  `TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems.IsSubadditiveProcess.tendsto_L1`: an
  integrable subadditive process with growth constant above `⊥` converges almost everywhere and in
  `L¹` to an integrable invariant function whose integral is the growth constant
  `inf_{n ≥ 1} (∫ fₙ) / n`. Used in 1.3.

### From TauCetiRoadmap.BernoulliPercolation

- §5.1: `TauCetiRoadmap.BernoulliPercolation.card_isPath_length_le`: for `n ≥ 1` and `x ∈ ℤ^d`
  there are finitely many paths of length `n` from `x` in the lattice graph, at most
  `2d (2d − 1)^(n − 1)` of them. Used in 2.2.

## References

- A. Auffinger, M. Damron and J. Hanson, *50 years of first-passage percolation*, University
  Lecture Series 68, American Mathematical Society, 2017; arXiv:1511.03262v2. Used: §2.1,
  condition (2.1), p. 8; Theorem 2.4 with its proof, p. 10; (2.4), the list of properties after
  it and Theorem 2.6, p. 11;
  Theorem 2.5, p. 11; Theorem 2.16 and Remark 2.17, p. 15; Remark 2.18, p. 16; proof of
  Theorem 2.16, pp. 17–19. Pages are those of the arXiv version.
- R. Cerf and M. Théret, *Weak shape theorem in first passage percolation with infinite passage
  times*, Annales de l'Institut Henri Poincaré, Probabilités et Statistiques 52 (2016);
  arXiv:1404.4539v2. Used: §1.2, pp. 4–5; Lemma 1 and Lemma 2 with their proofs, pp. 16–18; proof of
  Theorem 3 (ii), p. 18; Propositions 4 and 5, pp. 24–25. Pages are those of the arXiv version.
- J. M. Hammersley and D. J. A. Welsh, *First-passage percolation, subadditive processes,
  stochastic networks, and generalized renewal theory*, in Bernoulli–Bayes–Laplace Anniversary
  Volume, Springer, 1965, 61–110 (cited through Auffinger–Damron–Hanson).
- J. T. Cox and R. Durrett, *Some limit theorems for percolation processes with necessary and
  sufficient conditions*, Annals of Probability 9 (1981), 583–603 (cited through
  Auffinger–Damron–Hanson).
- H. Kesten, *Aspects of first passage percolation*, École d'Été de Probabilités de Saint-Flour
  XIV, Lecture Notes in Mathematics 1180, Springer, 1986, 125–264 (cited through
  Auffinger–Damron–Hanson).
