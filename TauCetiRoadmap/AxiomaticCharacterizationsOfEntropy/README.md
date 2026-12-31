# Roadmap: axiomatic characterizations of entropy

**Summary.** Shannon entropy, relative entropy, the q-logarithmic (Tsallis) entropies and the
Hill numbers of ecology are each determined, up to a constant factor or exactly, by a short list
of algebraic properties together with at most a mild regularity condition. This roadmap proves
those uniqueness theorems for probability distributions on finite sets, together with the
functional equations they rest on.

Headline theorems:

- **Faddeev's theorem, chain-rule form.** A sequence of functions `I` on the simplices is
  continuous on each simplex and satisfies the chain rule
  `I(w ∘ (p¹, …, pⁿ)) = I(w) + ∑ wᵢ I(pⁱ)` exactly when it is a constant multiple of Shannon
  entropy. No symmetry is assumed.
- **Information loss (Baez, Fritz and Leinster).** A real function `K` on measure-preserving maps
  between finite probability spaces that vanishes on isomorphisms, is additive under composition,
  satisfies `K(λf ⊔ (1 − λ)f′) = λK(f) + (1 − λ)K(f′)` for `λ ∈ [0, 1]` and is continuous in the
  source distribution is `c (H(s) − H(f s))` for one constant `c`.
- **Relative entropy.** A function on pairs `(p, r)` with `supp p ⊆ supp r` that is measurable in
  `r`, invariant under simultaneous permutation, zero at `p = r` and satisfies the chain rule is a
  constant multiple of `∑ pᵢ log(pᵢ/rᵢ)`.
- **Tsallis entropies and Hill numbers.** For `q ≠ 1`, the symmetric `I` with
  `I(w ⊗ p) = I(w) + (∑_{supp w} wᵢ^q) I(p)` are exactly the multiples of the q-logarithmic
  entropy, with no regularity at all. For `q > 0`, the Hill number of order `q` is the only
  positive, continuous, symmetric effective number that obeys a power-mean chain rule of order
  `1 − q` for some weighting.

Shannon entropy and weighted power means are taken from MeansMajorizationAndDiscreteInequalities,
whose definitions are copied verbatim. The chain rule for Shannon entropy of finite-valued labels
is a target of ProbabilisticAndMetricNumberTheory; its form for composite distributions is a
target here. For information loss and relative entropy only the characterizing direction is
stated; the converse directions (that these functions have the listed properties) are direct
computations and are not targets. The measurable Cauchy equation enters through Mathlib's
continuity of measurable additive maps.

Layer 1 proves the functional equations: measurable logarithms on `(0, 1]`, the
Erdős–Kátai–Máté theorem on logarithmic sequences, the product formula of the q-logarithm and the
q-logarithm equation. Layer 2 proves the chain rule of Shannon entropy, the density of
distributions with positive rational entries, Faddeev's theorem and the characterization of
information loss. Layer 3 characterizes relative
entropy. Layer 4 characterizes the q-logarithmic entropy and relative entropy, proves the chain
rule of the Hill numbers and characterizes the Hill number of a given order.

## Conventions

- **Distributions.** A distribution on a finite type `ι` is `p : ι → ℝ` with `IsDistribution p`:
  `p` is the weight vector of a point of Mathlib's standard simplex `Convexity.StdSimplex ℝ ι`,
  that is, `pᵢ ≥ 0` and `∑ pᵢ = 1` (`Convexity.StdSimplex.range_toFun_comp_weights`).
  Statements use the functions `ι → ℝ`, with the topology of `ι → ℝ`, rather than points of
  `Convexity.StdSimplex`, because the composites and tensor products below are built entrywise.
  `supp p = {i | pᵢ ≠ 0}`. `uₙ` is the uniform distribution `(1/n, …, 1/n)` on `Fin n`.
- **Sequences of functions on simplices.** A function `I : (n : ℕ) → (Fin n → ℝ) → ℝ` stands for
  Leinster's sequence `(I : Δₙ → ℝ)_{n ≥ 1}`. Every hypothesis and conclusion concerns its values
  at distributions only; there are none on `Fin 0`, so `n ≥ 1` is automatic.
- **Composition and tensor product.** For a distribution `w` on `Fin n` and distributions `pⁱ` on
  `Fin kᵢ`, `composite w p` is the distribution on `Fin (∑ i, k i)` whose entry at the
  lexicographic position of `(i, j)` (Mathlib's `finSigmaFinEquiv`) is `wᵢ pⁱⱼ`.
  `tensorDist w p` on `Fin (n * k)` has entry `wᵢ pⱼ` at the lexicographic position of `(i, j)`
  (`finProdFinEquiv`); it is the composite with all `pⁱ = p`, up to the identification of the
  index types. The order matters for 2.3, which assumes no symmetry.
- **Logarithms.** `log` is the natural logarithm. The q-logarithm is
  `qLog q x = (x^(1−q) − 1)/(1 − q)` for `q ≠ 1` and `log x` for `q = 1`, used for `x > 0`.
- **Entropies.** `entropy p = ∑ −pᵢ log pᵢ` (`Real.negMulLog`, so `0 log 0 = 0`).
  `qLogEntropy q p = ∑_{supp p} pᵢ qLog q (1/pᵢ)`, `relEntropy p r = ∑_{supp p} pᵢ log(pᵢ/rᵢ)` and
  `qLogRelEntropy q p r = −∑_{supp p} pᵢ qLog q (rᵢ/pᵢ)`; in Lean the sums run over all `i` and the
  factor `pᵢ` kills the terms off the support. `supportPowerSum q p = ∑_{supp p} pᵢ^q`, a sum over
  the support also when `q ≤ 0`.
- **Hill numbers and escorts.** `hillNumber q p` is `exp (entropy p)` for `q = 1` and
  `(supportPowerSum q p)^(1/(1−q))` otherwise, for real `q`. `escort q w` is
  `wᵢ^q / supportPowerSum q w` on `supp w` and `0` off it. `powerMean w x r` is
  MeansMajorizationAndDiscreteInequalities' weighted power mean: `∏ xᵢ^{wᵢ}` at `r = 0` and
  `(∑ wᵢ xᵢ^r)^{1/r}` otherwise; it is used with `x > 0`, where terms of zero weight drop out.
- **Dominated pairs.** `IsDominatedPair p r`: both are distributions and `rᵢ = 0` forces `pᵢ = 0`
  (Leinster's `Aₙ`). Permutations act by `p ↦ p ∘ σ`.
- **Finite probability spaces.** In 2.4 a measure-preserving map is a map `f : Y → X` of finite
  types in `Type` together with a distribution `s` on `Y`; its target distribution is the
  pushforward `pushforward f s`, `x ↦ ∑_{f y = x} s y`. An isomorphism is such a map with `f`
  bijective. `λf ⊔ (1 − λ)f′` is `Sum.map f f'` with source distribution
  `Sum.elim (λ • s) ((1 − λ) • s')`.

## Layer 1: functional equations

### 1.1 Measurable logarithms on `(0, 1]`

**Theorem** (`exists_eq_mul_log_of_map_mul_Ioc`). If `f : ℝ → ℝ` is measurable on `(0, 1]` (its
restriction to that set is measurable) and `f(xy) = f(x) + f(y)` for all `x, y ∈ (0, 1]`, then
`f(x) = c log x` on `(0, 1]` for some real `c`.

*Needs:* Mathlib `MeasureTheory.Measure.AddMonoidHom.continuous_of_measurable`,
`AddMonoidHom.toRealLinearMap`, `Real.measurable_exp`. (Leinster, Corollaries 1.1.13 and
1.1.14.)

*Route.* Put `g(u) = f(e^(−u))` for `u ≥ 0`; `g` is measurable on `[0, ∞)` and
`g(u + v) = g(u) + g(v)` there, so `g(0) = 0`. Define `G(x) = g(x)` for `x ≥ 0` and
`G(x) = −g(−x)` for `x < 0`. If `a − b = a′ − b′` with `a, b, a′, b′ ≥ 0`, then
`a + b′ = a′ + b` and additivity of `g` gives `g(a) − g(b) = g(a′) − g(b′)`; so
`G(a − b) = g(a) − g(b)` for all `a, b ≥ 0`. Writing `x = a − b`, `y = a′ − b′` gives
`x + y = (a + a′) − (b + b′)` and `G(x + y) = G(x) + G(y)`. `G` is measurable, being measurable on
the two measurable pieces. So `G` is a measurable additive map `ℝ → ℝ`, hence continuous by
`MeasureTheory.Measure.AddMonoidHom.continuous_of_measurable`, hence `ℝ`-linear
(`AddMonoidHom.toRealLinearMap`): `G(x) = G(1) x`. For `x ∈ (0, 1]`, `−log x ≥ 0` and
`f(x) = g(−log x) = −G(1) log x`, so `c = −G(1)`.

### 1.2 The Erdős–Kátai–Máté theorem

**Theorem** (`exists_eq_mul_log_of_logarithmic`). Let `f : ℕ → ℝ` satisfy `f(mn) = f(m) + f(n)`
for all `m, n ≥ 1`, and suppose that for every `ε > 0`, `f(n + 1) − f(n) ≥ −ε` for all large `n`
(that is, `liminf (f(n + 1) − f(n)) ≥ 0`). Then `f(n) = c log n` for all `n ≥ 1`, for some real
`c`.

*Needs:* nothing beyond real arithmetic. (Leinster, Theorem 1.2.2, after Aczél and Daróczy.)

*Route.* `f(1) = f(1) + f(1)` gives `f(1) = 0`. Fix `N ≥ 2`; it suffices to show
`liminf_{n → ∞} f(n)/log n = f(N)/log N`, since then all `f(N)/log N` with `N ≥ 2` equal the same
real number `c`. Upper bound: `f(N^r)/log(N^r) = f(N)/log N` for all `r`. Lower bound: let
`ε > 0` and choose `k` with `f(n + 1) − f(n) ≥ −ε` for `n ≥ N^k`. For `n ≥ N^k` write
`n = N m + a` with `0 ≤ a < N`; then `f(n) ≥ f(Nm) − aε ≥ f(m) + f(N) − Nε`. Iterating while the
quotient stays `≥ N^k`, after `ℓ − k + 1` steps (`ℓ = ⌊log_N n⌋`) one reaches a number below
`N^k`, so `f(n) ≥ A + (ℓ − k + 1)(f(N) − Nε)` with `A = min{f(1), …, f(N^k)}`. Dividing by
`log_N n` and using `ℓ / log_N n → 1` gives `liminf f(n)/log_N n ≥ f(N) − Nε`, for every `ε`.

**Checks.**

- The hypothesis on the increments cannot be dropped. The `2`-adic valuation `v₂` satisfies
  `v₂(mn) = v₂(m) + v₂(n)`, but `v₂(2^k + 1) − v₂(2^k) = −k`, so the increment bound fails for
  every `ε < 1`; and `v₂` is not `c log n`, since `v₂(2) = 1` forces `c = 1/log 2` while
  `v₂(3) = 0`.

### 1.3 The product formula of the q-logarithm

**Theorem** (`qLog_mul`). For real `q` and `x, y > 0`,
`qLog q (xy) = qLog q x + x^(1−q) qLog q y`.

*Needs:* Mathlib `Real.mul_rpow`, `Real.rpow_zero`, `Real.log_mul`. (Leinster, equation (1.18).)

*Route.* For `q = 1`, `x^0 = 1` (`Real.rpow_zero`) and the formula is `Real.log_mul`. For `q ≠ 1`,
`(xy)^(1−q) = x^(1−q) y^(1−q)` (`Real.mul_rpow`) and
`(x^(1−q) y^(1−q) − 1)/(1 − q) = (x^(1−q) − 1)/(1 − q) + x^(1−q) (y^(1−q) − 1)/(1 − q)`.

**Checks.**

- The hypotheses `x, y > 0` are used: at `q = 1`, `x = 2`, `y = 0`, Lean's `log 0 = 0` makes the
  left side `0` and the right side `log 2`.

### 1.4 The q-logarithm equation

**Theorem** (`qLog_functional_equation_iff`). Let `f : ℝ → ℝ` be measurable on `(0, ∞)`. There
is a function `g : ℝ → ℝ` with `f(xy) = f(x) + g(x) f(y)` for all `x, y > 0` if and only if either
`f = c · qLog q` on `(0, ∞)` for some real `c, q`, or `f` is constant on `(0, ∞)`.

*Needs:* 1.3; Mathlib `MeasureTheory.Measure.AddMonoidHom.continuous_of_measurable`,
`AddMonoidHom.toRealLinearMap`, `Real.measurable_exp`, `Real.measurable_log`,
`Real.rpow_def_of_pos`. (Leinster, Theorem 1.3.2.)

*Route.* Two auxiliary facts, each by the argument of 1.1 applied on all of `ℝ` with no extension
step: (ii) a measurable `h` on `(0, ∞)` with `h(xy) = h(x) + h(y)` is `c log` (apply the linearity
argument to `u ↦ h(eᵘ)`); (iii) a measurable `h > 0` on `(0, ∞)` with `h(xy) = h(x) h(y)` is
`x ↦ x^t` (apply (ii) to `log h`). If `f = c qLog q`, take `g(x) = x^(1−q)` and use 1.3. If
`f` is constant, take `g = 0`. Conversely, symmetry of `xy` gives
`f(x)(1 − g(y)) = f(y)(1 − g(x))`. If `f = 0` on `(0, ∞)` it is constant. Otherwise pick `y₀` with
`f(y₀) ≠ 0` and put `a = (1 − g(y₀))/f(y₀)`; then `g = 1 − a f` on `(0, ∞)`, so `g` is measurable
there. If `a = 0`, `f(xy) = f(x) + f(y)` and (ii) gives `f = c log = c qLog 1`. If `a ≠ 0`,
substituting gives `g(xy) = g(x) g(y)`, so `g(x) = g(√x)² ≥ 0`; if `g(x₀) = 0` for one `x₀` then
`g(x) = g(x₀) g(x/x₀) = 0` for all `x` and `f = 1/a` is constant; otherwise `g > 0`, (iii) gives
`g(x) = x^t`, `t ≠ 0` because `f ≠ 0`, and `f = (1 − x^t)/a = −(t/a) qLog (1 − t)`.

### Examples

- `f(x) = 1 − x²` satisfies 1.4 with `g(x) = x²`; it is `−2 qLog (−1)`, since
  `qLog (−1) x = (x² − 1)/2`.
- The Erdős theorem (Leinster, Theorem 1.2.1) is the case of 1.2 for increasing `f`, which then
  has `c = f(2)/log 2 ≥ 0`.

### Dependencies

Mathlib only (continuity of measurable additive maps, real exponential, logarithm and powers).

## Layer 2: Shannon entropy and information loss

### 2.1 The chain rule of Shannon entropy

**Theorem** (`entropy_composite`). Let `w` be any real vector on `Fin n` and let `pⁱ` be real
vectors on `Fin kᵢ` with `∑ⱼ pⁱⱼ = 1` for every `i`. Then
`entropy (composite w p) = entropy w + ∑ᵢ wᵢ entropy pⁱ`. In particular this holds whenever `w`
and every `pⁱ` are distributions.

*Needs:* Mathlib `Real.negMulLog_mul`, `Equiv.sum_comp`, `finSigmaFinEquiv`, `Finset.sum_sigma`.
(Leinster, Proposition 2.2.8, stated there for distributions.)

*Route.* Reindex the sum over `Fin (∑ k i)` along `finSigmaFinEquiv.symm` (`Equiv.sum_comp`) and
split it into blocks (`Finset.sum_sigma`). `Real.negMulLog_mul` holds for all real arguments, so
`∑ᵢ ∑ⱼ negMulLog(wᵢ pⁱⱼ) = ∑ᵢ (∑ⱼ pⁱⱼ) negMulLog(wᵢ) + ∑ᵢ wᵢ ∑ⱼ negMulLog(pⁱⱼ)`, and
`∑ⱼ pⁱⱼ = 1`.

**Checks.**

- `entropy (1/2, 1/4, 1/4) = (3/2) log 2`, and `(1/2, 1/4, 1/4) = composite (1/2, 1/2) (u₁, u₂)`
  gives `log 2 + (1/2) log 2`.
- The block sums are used: with `w = u₂`, `p¹ = (1/2)` on `Fin 1` and `p² = (1)`, the composite
  is `(1/4, 1/2)` with entropy `log 2`, while the right side is `(5/4) log 2`.

### 2.2 Density of distributions with positive rational entries

**Theorem** (`setOf_isDistribution_subset_closure_rat`). For a finite type `ι`, the set of
distributions on `ι` is contained in the closure, in `ι → ℝ` with the product topology, of the set
of distributions all of whose entries are positive rationals.

*Needs:* Mathlib `Convexity.StdSimplex.range_toFun_comp_weights`, `Nat.floor_le`,
`Nat.lt_floor_add_one`, `tendsto_pi_nhds`, `mem_closure_of_tendsto`. (Proved here; Leinster uses
the density in the proof of Theorem 2.5.1.)

*Route.* If `ι` is empty there is no distribution on `ι`. Otherwise let `p` be a distribution,
`m = |ι|`, and for `N ≥ 1` put `aᵢ = ⌊N pᵢ⌋₊ + 1`, `S = ∑ⱼ aⱼ` and `rᴺᵢ = aᵢ / S`, a distribution
with positive rational entries. From `N pᵢ < aᵢ ≤ N pᵢ + 1` (`Nat.floor_le`,
`Nat.lt_floor_add_one`) and `∑ pⱼ = 1`: `0 < aᵢ/N − pᵢ ≤ 1/N` and `N < S ≤ N + m`, so
`0 ≤ aᵢ/N − aᵢ/S = aᵢ (S − N)/(N S) ≤ m/N` as `aᵢ ≤ S`. Hence `|rᴺᵢ − pᵢ| ≤ (m + 1)/N`,
`rᴺ → p` (`tendsto_pi_nhds`) and `p` is in the closure (`mem_closure_of_tendsto`).

In the routes below, 2.2 is used in two forms. Two functions continuous on the distributions on
`Fin n` that agree on those with positive rational entries agree on all distributions
(`Set.EqOn.of_subset_closure`). A distribution on `Fin n` with positive rational entries is
`(k₁/k, …, k_n/k)` with integers `kᵢ ≥ 1` and `k = ∑ kᵢ`, over a common denominator.

**Checks.**

- At the boundary point `p = (1, 0, 0)` and `N = 10`, `a = (11, 1, 1)` and
  `r¹⁰ = (11/13, 1/13, 1/13)`, within `(3 + 1)/10` of `p` in each entry.

### 2.3 Faddeev's theorem, chain-rule form

**Theorem** (`entropy_characterization`). Let `I : (n : ℕ) → (Fin n → ℝ) → ℝ`. The following are
equivalent: (i) each `I n` is continuous on the distributions, and
`I(composite w p) = I(w) + ∑ᵢ wᵢ I(pⁱ)` whenever `w` and every `pⁱ` are distributions; (ii) there
is a real `c` with `I(p) = c · entropy p` for every distribution `p` on every `Fin n`.

*Needs:* 1.2, 2.1, 2.2; Mathlib `Real.continuous_negMulLog`, `ContinuousOn.congr`,
`Set.EqOn.of_subset_closure`, `Filter.Tendsto.cesaro`, `finSigmaFinEquiv_apply`, `Equiv.sum_comp`,
`Finset.sum_sigma`, `Convexity.StdSimplex.range_toFun_comp_weights`. (Leinster, Theorem 2.5.1,
Lemmas 1.2.4 and 2.5.3–2.5.7.)

*Route.* (ii) ⇒ (i): `entropy` is continuous (`Real.continuous_negMulLog`), so `I n`, equal to
`c · entropy` on the distributions, is continuous there (`ContinuousOn.congr`). For distributions
`w` and `pⁱ`, `composite w p` is a distribution: its entries `wᵢ pⁱⱼ` are nonnegative and,
reindexed as in 2.1, sum to `∑ᵢ wᵢ ∑ⱼ pⁱⱼ = 1`. So `I(composite w p) = c entropy(composite w p)`,
which 2.1 turns into `I(w) + ∑ wᵢ I(pⁱ)`.
(i) ⇒ (ii): (a) `composite uₘ (fun _ ↦ uₙ) = u_{mn}`, so
`a(n) := I(uₙ)` satisfies `a(mn) = a(m) + a(n)`, and `a(1) = 0`. (b) `I(1, 0) = 0`: the distribution
`(1, 0, 0)` is both `composite (1, 0) ((1, 0), u₁)` and `composite (1, 0) (u₁, (1, 0))`, so
`2 I(1, 0) = I(1, 0, 0) = I(1, 0)`. (c) `u_{n+1} = composite (n/(n+1), 1/(n+1)) (uₙ, u₁)`, so
`b(n) := a(n + 1) − (n/(n+1)) a(n) = I(n/(n+1), 1/(n+1)) → I(1, 0) = 0` by continuity of `I 2`.
(d) From `n a(n) = ∑_{m ≤ n} m b′(m)` (with `b′(m) = a(m) − ((m−1)/m) a(m−1)`, `b′(1) = a(1)`),
`a(n)/(n + 1)` is half the mean of the first `n(n+1)/2` terms of the sequence
`b′(1), b′(2), b′(2), b′(3), b′(3), b′(3), …`, which tends to `0`; so `a(n)/(n+1) → 0` by
`Filter.Tendsto.cesaro`, and `a(n + 1) − a(n) = b(n) − a(n)/(n+1) → 0`. (e) 1.2 gives
`a(n) = c log n = c · entropy uₙ`. (f) If `p = (k₁/k, …, k_n/k)` with all `kᵢ ≥ 1` and
`k = ∑ kᵢ`, then `composite p (fun i ↦ u_{kᵢ}) = u_k`, so the chain rule for `I` and 2.1 for
`entropy` give `I(p) + ∑ pᵢ c log kᵢ = c log k = c entropy(p) + ∑ pᵢ c log kᵢ`. (g) By 2.2 these
are all the distributions with positive rational entries, and `I n` and `c · entropy` are
continuous on the distributions, so they agree on all of them (`Set.EqOn.of_subset_closure`).

**Checks.**

- The constant is `c = I(u₂)/log 2`, and every real `c` occurs, negative included: `c · entropy`
  satisfies (i).

### 2.4 The Baez–Fritz–Leinster characterization of information loss

**Theorem** (`exists_eq_mul_infoLoss`). Let `K` assign a real number `K(f, s)` to every map
`f : Y → X` of finite types and every function `s` on `Y`, and suppose, for distributions `s`, `s′`:
(a) `K(f, s) = 0` if `f` is bijective; (b) `K(g ∘ f, s) = K(g, f s) + K(f, s)`, where `f s` is the
pushforward; (c) `K(Sum.map f f′, Sum.elim (λs) ((1 − λ)s′)) = λ K(f, s) + (1 − λ) K(f′, s′)` for
`λ ∈ [0, 1]`; (d) `s ↦ K(f, s)` is continuous on the distributions on `Y`, for every `f`. Then
there is a real `c` with `K(f, s) = c (entropy s − entropy (f s))` for every `f` and every
distribution `s`.

*Needs:* 2.3; Mathlib `Fintype.equivFin`, `finSigmaFinEquiv_apply`. (Leinster, Theorems 10.2.1 and
10.2.2. Baez, Fritz and Leinster, Theorem 2, is the form with values in `[0, ∞)`, no separate
axiom on isomorphisms and conclusion `c ≥ 0`; the real-valued form with (a) is Leinster's.)

*Route.* For a distribution `p` on `X` put `J(X, p) = K(!, p)`, `!` the map to `Unit`. Since
`! ∘ f = !`, (b) gives `K(f, s) = J(Y, s) − J(X, f s)`. So by (a), `J(Y, s) = J(X, e s)` for every
bijection `e`, and by (d) each `J(Y, ·)` is continuous on distributions. Chain rule: for `w` on
`Fin n` and `pⁱ` on `Fin kᵢ`, let `π : (i : Fin n) × Fin (kᵢ) → Fin n` be the projection, with
source distribution `wᵢ pⁱⱼ` and target `w`. Induction on `n` with (c) shows
`K(π, ·) = ∑ wᵢ K(!, pⁱ)`: for `n + 1` blocks, split off the last block `n`, apply (c) with
`λ = 1 − wₙ` and the weights of the first `n` blocks divided by `λ` (any distribution on the first
blocks when `λ = 0`), and move between `(i : Fin (n+1)) × …` and the sum type
`((i : Fin n) × …) ⊕ Fin kₙ` through bijections, on which `K` vanishes by (a) and composes by
(b); the codomain `Fin n ⊕ Unit` is identified with `Fin (n+1)` the same way. Hence
`J(composite w p) − J(w) = ∑ wᵢ J(pⁱ)`, using the bijection `finSigmaFinEquiv` and invariance
of `J` under bijections. Now 2.3 applied to `I n p = J(Fin n, p)` gives
`J(Fin n, p) = c entropy p`; for a finite type `Y` take `e = Fintype.equivFin Y`,
so `J(Y, s) = J(Fin _, e s) = c entropy(e s) = c entropy s` (entropy is
a sum over `Y`, invariant under `e` by `Equiv.sum_comp`).
So `K(f, s) = c (entropy s − entropy (f s))`.

**Checks.**

- The two-to-one map from four equally likely points to two loses `log 4 − log 2 = log 2`, one bit:
  information loss `entropy s − entropy (f s)` with `s = u₄`.
- `entropy s − entropy (f s)` itself satisfies (a)–(d): (c) is 2.1 for the two-block composite
  with weights `(λ, 1 − λ)`, moved to sum types through bijections.

### Examples

- For a bijection `f`, information loss is `0`, and for `f : Y → Unit` it is `entropy s`.

### Dependencies

Layer 1 (1.2). Mathlib: `Real.negMulLog` and its derivation rule, continuity, Cesàro means,
`finSigmaFinEquiv`, closures and integer parts.

## Layer 3: relative entropy

### 3.1 Characterization of relative entropy

**Theorem** (`exists_eq_mul_relEntropy`). Let `I : (n : ℕ) → (Fin n → ℝ) → (Fin n → ℝ) → ℝ` be
such that, for every distribution `p`, `r ↦ I(p, r)` is measurable on `{r | (p, r) dominated}`;
`I(p ∘ σ, r ∘ σ) = I(p, r)` for every dominated pair and permutation `σ`; `I(p, p) = 0` for every
distribution `p`; and `I(composite w p, composite w′ p′) = I(w, w′) + ∑ wᵢ I(pⁱ, p′ⁱ)` whenever
`(w, w′)` and every `(pⁱ, p′ⁱ)` are dominated pairs. Then `I(p, r) = c · relEntropy p r` on all
dominated pairs, for some real `c`.

*Needs:* 1.1; Mathlib `Continuous.measurable`, `Measurable.subtype_mk`. (Leinster, Theorem
3.5.1, Lemmas 3.5.2–3.5.5.)

*Route.* Put `L(α) = I((1, 0), (α, 1 − α))`, defined for `α ∈ (0, 1]`. (i) If `(p, r)` is dominated
with `pᵢ = 0` for `i > k` (`1 ≤ k ≤ n`), then `R = r₁ + ⋯ + r_k > 0` and
`I(p, r) = L(R) + I(p′, r′)` with `p′ = (p₁, …, p_k)`, `r′ = (r₁, …, r_k)/R`: for `k = n` this is
`L(1) = I((1,0),(1,0)) = 0` by vanishing, and for `k < n` write `p = composite (1, 0) (p′, r″)`,
`r = composite (R, 1 − R) (r′, r″)` with `r″` the normalized tail of `r` (any distribution if the
tail is `0`), and apply the chain rule (the term with weight `0` vanishes).
(ii) `L(αβ) = L(α) + L(β)`
on `(0, 1]`: the pair `(composite (1,0) ((1,0),(1,0)), composite (α, 1−α) ((β,1−β),(β,1−β)))`
equals, by the chain rule, `L(α) + L(β)`, and by (i) with `k = 1`, `L(αβ) + I(u₁, u₁) = L(αβ)`.
(iii) `L` is measurable on `(0, 1]`: it is the measurable restriction of `I((1, 0), ·)` to
`{r | ((1, 0), r) dominated}` composed with `α ↦ (α, 1 − α)`, which is measurable into that
subtype by `Continuous.measurable` and `Measurable.subtype_mk`.
So 1.1 gives `L(α) = −c log α`. (iv) If `p` has full support, so has `r`; choose `α ∈ (0, 1]` with
`rᵢ − α pᵢ ≥ 0` and compute `x = I((p, 0), (αp, r − αp))` on `Fin (2n)` in two ways: by (i) and
vanishing, `x = L(α) + I(p, p) = −c log α`; by permutation-invariance, `x` is the value at the
interleaved pair `(composite p ((1,0),…,(1,0)), composite r ((αpᵢ/rᵢ, 1 − αpᵢ/rᵢ))ᵢ)`, which the
chain rule evaluates to `I(p, r) + ∑ pᵢ L(αpᵢ/rᵢ) = I(p, r) − c log α − c relEntropy p r`. So
`I(p, r) = c relEntropy p r`. (v) In general, permute so that `supp p = {1, …, k}`; (i) and (iv)
give `I(p, r) = −c log R + c relEntropy p′ r′`, and the same computation for `relEntropy` (a direct
calculation from its definition) gives `c relEntropy p r` the same value.

**Checks.**

- Vanishing cannot be dropped. Cross entropy `(p, r) ↦ −∑_{supp p} pᵢ log rᵢ` is continuous in `r`
  on dominated pairs, permutation-invariant and satisfies the chain rule (expand
  `log(w′ᵢ p′ⁱⱼ)`), but at `p = r = u₂` it is `log 2 ≠ 0`, so it is not a multiple of
  `relEntropy`, which vanishes there.

### Examples

- `relEntropy p uₙ = log n − entropy p` for every distribution `p` on `Fin n`.

### Dependencies

Layer 1 (1.1). Mathlib: real logarithm, measurability of restrictions.

## Layer 4: q-logarithmic entropies and Hill numbers

### 4.1 The q-logarithmic entropy

**Theorem** (`qLogEntropy_characterization`). Let `q ≠ 1` and `I : (n : ℕ) → (Fin n → ℝ) → ℝ`.
The following are equivalent: (i) `I(p ∘ σ) = I(p)` for every distribution `p` and permutation
`σ`, and `I(tensorDist w p) = I(w) + supportPowerSum q w · I(p)` for all distributions `w`, `p`;
(ii) `I = c · qLogEntropy q` on all distributions, for some real `c`. No regularity is assumed.

*Needs:* 1.3; Mathlib `Real.inv_rpow`, `Real.rpow_neg`, `Real.mul_rpow`, `Equiv.sum_comp`,
`finProdFinEquiv`. (Leinster, Theorem 4.1.5 and equations (4.3), (4.4).)

*Route.* (ii) ⇒ (i): `qLogEntropy q` is a sum over the index set, so invariant under permutations
(`Equiv.sum_comp`). For the tensor rule, on a term with `wᵢ pⱼ > 0`,
`qLog q (1/(wᵢ pⱼ)) = qLog q (1/wᵢ) + wᵢ^(q−1) qLog q (1/pⱼ)`, by 1.3 with `x = 1/wᵢ`,
`y = 1/pⱼ` and `(1/wᵢ)^(1−q) = wᵢ^(q−1)` (`Real.inv_rpow`, `Real.rpow_neg`); multiplying by
`wᵢ pⱼ` and summing over `j` and then `i ∈ supp w` gives
`qLogEntropy q w + supportPowerSum q w · qLogEntropy q p`; terms with `wᵢ pⱼ = 0` vanish on both
sides. (i) ⇒ (ii): `p ⊗ w` and `w ⊗ p` differ by the permutation `(i, j) ↦ (j, i)` (after
identifying `Fin (k * n)` with `Fin (n * k)` through `k * n = n * k`), so symmetry and the tensor
rule give `(supportPowerSum q w − 1) I(p) = (supportPowerSum q p − 1) I(w)`. Take `w = u₂`:
`supportPowerSum q u₂ − 1 = 2^(1−q) − 1 ≠ 0` as `q ≠ 1`, and
`supportPowerSum q p − 1 = (1 − q) qLogEntropy q p`; so `I = c qLogEntropy q` with
`c = (1 − q) I(u₂)/(2^(1−q) − 1)`.

**Checks.**

- `qLogEntropy 0 p = |supp p| − 1` and `qLogEntropy 2 p = 1 − ∑ pᵢ²`; for `p = (1/2, 1/4, 1/4)`
  these are `2` and `5/8`.
- The sum `supportPowerSum q w` is over the support: for `q = 0` and `w = (1, 0)` it is `1`, while
  `∑ᵢ wᵢ^0` with Lean's `0^0 = 1` would be `2`, and the tensor rule with the latter sum fails at
  `I = qLogEntropy 0`, `w = (1, 0)`, `p = u₂` (`1 ≠ 0 + 2 · 1`).

### 4.2 The q-logarithmic relative entropy

**Theorem** (`qLogRelEntropy_characterization`). Let `q ≠ 1` and
`I : (n : ℕ) → (Fin n → ℝ) → (Fin n → ℝ) → ℝ`. The following are equivalent: (i) `I` is invariant
under simultaneous permutation of dominated pairs, and for dominated pairs `(w, w′)`, `(p, p′)`,
`I(w ⊗ p, w′ ⊗ p′) = I(w, w′) + (∑_{supp w} wᵢ^q w′ᵢ^(1−q)) I(p, p′)`; (ii)
`I = c · qLogRelEntropy q` on all dominated pairs, for some real `c`.

*Needs:* 1.3; Mathlib `Real.inv_rpow`, `Real.rpow_neg`, `Real.mul_rpow`, `Equiv.sum_comp`.
(Leinster, Theorem 4.1.9 and equation (4.6).)

*Route.* (ii) ⇒ (i) is 1.3 with `x = w′ᵢ/wᵢ`, `y = p′ⱼ/pⱼ` applied to
`qLog q (w′ᵢ p′ⱼ/(wᵢ pⱼ))` on terms with `wᵢ pⱼ > 0` (where `w′ᵢ p′ⱼ > 0` by domination), as in
4.1. (i) ⇒ (ii): as in 4.1,
`(∑_{supp p} pᵢ^q p′ᵢ^(1−q) − 1) I(r, r′) = (∑_{supp r} rᵢ^q r′ᵢ^(1−q) − 1) I(p, p′)`; take
`(r, r′) = ((1, 0), u₂)`, a dominated pair with `∑_{supp r} rᵢ^q r′ᵢ^(1−q) − 1 = 2^(q−1) − 1 ≠ 0`,
and use `∑_{supp p} pᵢ^q p′ᵢ^(1−q) − 1 = (q − 1) qLogRelEntropy q p p′`; so
`c = (q − 1) I((1,0), u₂)/(2^(q−1) − 1)`.

**Checks.**

- `qLogRelEntropy 2 (1, 0) u₂ = 1 = (2^(2−1) − 1)/(2 − 1)`, as the constant formula requires.

### 4.3 The chain rule for Hill numbers

**Theorem** (`hillNumber_composite`). For real `q`, a distribution `w` on `Fin n` and
distributions `pⁱ` on `Fin kᵢ`,
`hillNumber q (composite w p) = hillNumber q w · powerMean (escort q w) d (1 − q)`, where
`dᵢ = hillNumber q pⁱ`.

*Needs:* Mathlib `Real.mul_rpow`, `Real.rpow_mul`, `Real.exp_sum`, `Real.exp_log`,
`Real.rpow_def_of_pos`, `finSigmaFinEquiv_apply`, `Finset.sum_sigma`; 2.1.
(Proved here; Leinster, Propositions 4.4.10 and 4.4.12 and Lemma 4.4.11.)

*Route.* Each `dᵢ > 0`. For `q ≠ 1`: `wᵢ pⁱⱼ ≠ 0` exactly when both factors are, and then
`(wᵢ pⁱⱼ)^q = wᵢ^q (pⁱⱼ)^q` (`Real.mul_rpow`), so
`supportPowerSum q (composite w p) = ∑_{supp w} wᵢ^q supportPowerSum q pⁱ`, which is
`∑_{supp w} wᵢ^q dᵢ^(1−q)`
because `supportPowerSum q pⁱ = dᵢ^(1−q)` (`Real.rpow_mul` with `(1 − q)⁻¹ (1 − q) = 1`). Writing
`P = supportPowerSum q w > 0`, the last sum is `P ∑ᵢ escortᵢ dᵢ^(1−q)`, and raising to `1/(1 − q)`
(`Real.mul_rpow`) gives `hillNumber q w · powerMean (escort q w) d (1 − q)`. For `q = 1`,
`escort 1 w = w` since `supportPowerSum 1 w = ∑_{supp w} wᵢ = 1`; 2.1 and
`Real.exp_sum` give `exp(entropy w) ∏ (exp entropy pⁱ)^{wᵢ} = hillNumber 1 w · powerMean w d 0`.

**Checks.**

- Effective numbers: `hillNumber q uₙ = (n · n^(−q))^(1/(1−q)) = n` for `q ≠ 1`, and `exp(log n)`
  for `q = 1`.
- The escort weighting is needed. With `q = 2`, `w = (3/4, 1/4)`, `p¹ = u₁`, `p² = u₂`, the
  composite is `(3/4, 1/8, 1/8)` with `hillNumber 2 = 32/19`; `hillNumber 2 w = 8/5`,
  `escort 2 w = (9/10, 1/10)`, `d = (1, 2)` and `powerMean (9/10, 1/10) (1, 2) (−1) = 20/19`, with
  product `32/19`; weighting by `w` instead gives `powerMean (3/4, 1/4) (1, 2) (−1) = 8/7` and
  `64/35 ≠ 32/19`.

### 4.4 The Hill number of a given order

**Theorem** (`hillNumber_characterization`). Let `q > 0` and `D : (n : ℕ) → (Fin n → ℝ) → ℝ`. The
following are equivalent: (i) `D(p) > 0` for every distribution `p`; each `D n` is continuous on
the distributions; `D(p ∘ σ) = D(p)` for every distribution `p` and permutation `σ`;
`D(uₙ) = n` for `n ≥ 1`; and for each `n` there is a map `θ` from distributions on `Fin n` to
distributions on `Fin n` with
`D(composite w p) = D(w) · powerMean (θ w) (fun i ↦ D(pⁱ)) (1 − q)` for all distributions `w` and
`pⁱ`; (ii) `D(p) = hillNumber q p` for every distribution `p`.

*Needs:* 1.3, 2.2, 4.3; Mathlib `Real.continuousAt_rpow_const`, `Real.continuous_negMulLog`,
`Real.rpow_def_of_pos`, `Real.mul_rpow`, `Real.rpow_mul`, `Real.rpow_neg`, `Real.exp_log`,
`Set.EqOn.of_subset_closure`. (Leinster, Theorem 4.5.1, Lemmas 4.2.29, 4.4.6(ii) and
4.5.2–4.5.4.)

*Route.* (ii) ⇒ (i): `hillNumber q p > 0`; for `q > 0`, `0^q = 0`, so `supportPowerSum q p = ∑ pᵢ^q`
is continuous and positive on distributions and `hillNumber q` is continuous there
(`Real.continuousAt_rpow_const`; `exp ∘ entropy` at `q = 1`); symmetry is reindexing;
`hillNumber q uₙ = n` for `n ≥ 1`, since for `q ≠ 1` `supportPowerSum q uₙ = n · n^(−q) = n^(1−q)`
and `(n^(1−q))^(1/(1−q)) = n` (`Real.rpow_mul`), and for `q = 1` `entropy uₙ = log n` and
`exp(log n) = n` (`Real.exp_log`); and `θ = escort q` with 4.3 gives the chain rule.
(i) ⇒ (ii): first, for `x > 0` and a distribution `t`,
`qLog q (powerMean t x (1 − q)) = ∑ tᵢ qLog q xᵢ` (Leinster, Lemma 4.2.29; for `q ≠ 1` both sides
are `(∑ tᵢ xᵢ^(1−q) − 1)/(1 − q)`, for `q = 1` it is `log ∏ xᵢ^{tᵢ}`). (a) With
`p^♯ = composite p (u₂, u₁, …, u₁)`, the chain rule, `D(u₂) = 2`, `D(u₁) = 1` and this identity give
`θ₁(p) = qLog q (D(p^♯)/D(p)) / qLog q 2`, and similarly for each coordinate; `qLog q 2 ≠ 0`. So
`θ` is continuous on distributions. (b) Applying (a) to a composite and the quotient formula
`qLog q (x/y) = y^(q−1)(qLog q x − qLog q y)` for `x, y > 0` (1.3 with `y` and `x/y` in place of
`x` and `y`, and `Real.rpow_neg`; Leinster, equation (1.20)) gives, at the position of `(j, 1)` in
`composite w p` (the first entry of block `j`, whose split is `composite w` of the family with
`pʲ` replaced by `(pʲ)^♯`),
`θ_(j,1)(composite w p) = θⱼ(w) D(pʲ)^(1−q) θ₁(pʲ) / ∑ᵢ θᵢ(w) D(pⁱ)^(1−q)`. (c) Symmetry of
`D` gives `θ(uₙ) = uₙ`, as the composites defining `θ₁(uₙ)` and `θᵢ(uₙ)` are permutations of
each other. Every distribution `w` with positive rational entries is `(k₁/k, …, k_n/k)` with
`kᵢ ≥ 1` (2.2); then `composite w (u_{kᵢ}) = u_k`, and (b) with
`θ(u_k) = u_k`, `θ(u_{kⱼ}) = u_{kⱼ}` and `D(u_{kⱼ}) = kⱼ` gives
`1/k = θⱼ(w) kⱼ^(−q) / ∑ᵢ θᵢ(w) kᵢ^(1−q)`, that is,
`θⱼ(w) = wⱼ^q ∑ᵢ θᵢ(w) wᵢ^(1−q)` for every `j`, so `θ(w)` is proportional to `(wⱼ^q)` and equals
`escort q w`. `escort q` is continuous on distributions for `q > 0`, so continuity of `θ` and 2.2
(`Set.EqOn.of_subset_closure`) give `θ = escort q` on all distributions. (d) For such rational `w`,
applying `D` and `hillNumber q` to `composite w (u_{kᵢ}) = u_k` gives
`D(w) · powerMean (escort q w) (kᵢ) (1 − q) = k` and
`hillNumber q w · powerMean (escort q w) (kᵢ) (1 − q) = k`
by the hypothesis and 4.3, so `D(w) = hillNumber q w`; continuity of both and 2.2 finish.

**Checks.**

- For `p = (1/2, 1/4, 1/4)`: `hillNumber 0 p = 3`, `hillNumber 1 p = 2^(3/2)` and
  `hillNumber 2 p = 8/3`.
- `q > 0` is used: `hillNumber 0` is not continuous on distributions (it jumps from `2` at
  `(1 − t, t)`, `t > 0`, to `1` at `(1, 0)`).

### Examples

- `hillNumber q (composite w (fun _ ↦ p)) = hillNumber q w · hillNumber q p`, since
  `powerMean (escort q w) (fun _ ↦ d) (1 − q) = d` for a constant family: the Hill numbers are
  multiplicative under the tensor product.

### Dependencies

Layer 1 (1.3), Layer 2 (2.1 and 2.2). MeansMajorizationAndDiscreteInequalities: the definitions
`powerMean` and `entropy`, copied verbatim. Mathlib: real powers, exponential and logarithm,
closures.

## Scope and ownership

**Owned here.** The measurable logarithm equation on `(0, 1]`, the Erdős–Kátai–Máté theorem, the
product formula of the q-logarithm and the q-logarithm equation (Layer 1); the chain rule of
Shannon entropy for composite distributions, the density of distributions with positive rational
entries, Faddeev's theorem in chain-rule form and the characterization of information loss
(Layer 2); the characterization of relative entropy (Layer 3); the
characterizations of the q-logarithmic entropy and relative entropy, the chain rule of the Hill
numbers and the characterization of the Hill number of a given positive order (Layer 4); the
definitions `IsDistribution`, `IsDominatedPair`, `composite`, `tensorDist`, `qLog`,
`supportPowerSum`, `qLogEntropy`, `relEntropy`, `qLogRelEntropy`, `hillNumber`, `escort` and
`pushforward`.

**Used from other roadmaps.** MeansMajorizationAndDiscreteInequalities: `powerMean` (§1.1) and
`entropy` (§5.4) are copied verbatim; its Schur-concavity of entropy, the maximum
`entropy p ≤ log n` and its characterization of homogeneous means (§1.3) are not restated, and
Leinster's Chapter 5 on means is left to it. ProbabilisticAndMetricNumberTheory §5.1a owns the
entropy of finite-valued labels and its chain rule `H(X, Y) = H(Y) + H(X | Y)`; the form for
composite vectors on `Fin (∑ k i)` with any real weights, which 2.3, 4.3 and 4.4 use, is 2.1 here.
The converse halves of 2.4 and 3.1 (that information loss and relative entropy have the listed
properties) are not stated. StatisticalLearningTheory 1.3 owns the decomposition of cross
entropy as entropy plus relative entropy, used in no route. EntropyAndSourceCoding (Shannon
theory of labels: Shearer, Fano, source coding) and RenyiDivergenceAndPrivacy (Rényi
divergence of measures) are neighbours with different objects; the Hill numbers here are of
finite distributions. Relative entropy of measures and its chain rule are Mathlib's
`InformationTheory.klDiv` and Tau Ceti's `TauCeti/InformationTheory/KullbackLeibler/` files;
`relEntropy` here is the finite-vector form on dominated pairs, where it equals the real value of
`klDiv` of the corresponding finite measures.

**Not treated.** The characterization of the Hill numbers of unknown order (Leinster, Theorem
7.4.3); the q-analogue of information loss without continuity (Leinster, Theorem 10.2.4); entropy
modulo a prime (Leinster, Chapter 11); similarity-sensitive diversity; Faddeev's theorem with
symmetry and measurability in place of continuity (Lee's theorem); characterizations through
monotonicity on uniform distributions (Shannon's and Khinchin's axioms).

**Prior formalization.** Faddeev-type characterizations of Shannon entropy are proved in outside
Lean developments, in files without `sorry`, each in a different form from 2.3, which assumes
the general chain rule and no symmetry. zariuq/ks-foundations-of-inference (commit `c19eba7d`),
`InformationTheory/ShannonEntropy/Faddeev.lean`, `InformationTheory.faddeev_H_eq_shannon`,
restated by zariuq/MeTTapedia (commit `c25804cf`, MIT) as
`Mettapedia.InformationTheory.faddeev_H_eq_shannon` in
`lean/mettapedia/Mettapedia/InformationTheory/ShannonEntropy/Faddeev.lean`: Faddeev's original
axioms (symmetry, continuity of the binary entropy, the recursivity rule for the first two
entries, normalization `H(1/2, 1/2) = 1`). dcond/TraceableAgency (commit `8a70c056`, Apache-2.0),
`TraceableAgency/PureTrace/Support/GenericFaddeev.lean`,
`TraceableAgency.GenericFaddeev.finiteFaddeev_characterization`: a functional on all finite
types, assumed nonnegative, zero on point masses, unchanged by deleting zero entries, invariant
under relabelling of distributions of full support and satisfying grouping, with binary
continuity, built on a vendored copy of SamuelSchlesinger/shannon-1948-formalization (commit
`6886b919`, MIT), whose `Shannon/Entropy/Final.lean`, `entropyNat_unique`, proves Shannon's 1948
characterization (continuity, strict monotonicity on uniform distributions, grouping, relabelling).
google-deepmind/formal-papers (PaperLib, commit `91adefe6`, Apache-2.0),
`PaperLib/InformationTheory/Entropy/KhinchinAxioms.lean`:
`InformationTheory.eq_mul_pmfEntropyBase_two_of_khinchin` (continuity, monotonicity on uniform
distributions and coarse-graining, on `PMF`) and `InformationTheory.eq_mul_log_of_mono_mul`, the
increasing case of 1.2 (Leinster, Theorem 1.2.1). PaperLib also defines `tsallisEntropy`
(`Tsallis.lean`) and an extended-real `qLog` (`QDeformed.lean`), with no characterization
theorem, and in `ParametricEntropy/FundamentalEquation.lean` solves the fundamental equation of
information of degree `α` (`isParametricInfoSolution_iff_exists_eq`), the functional equation
behind Daróczy's characterization of the entropies of degree `α`, which is not a statement here.
The chain rule 2.1 for probability vectors on a sigma type is
`Mettapedia.InformationTheory.shannonEntropyFin_comp` in MeTTapedia (same commit),
`lean/mettapedia/Mettapedia/InformationTheory/ShannonEntropy/Shannon1948.lean`. The density of
distributions with positive rational entries in the open simplex is proved in LeanPool/lean-pool
(commit `6b508831`, Apache-2.0), `LeanPool/CencovPetz/RationalDensity.lean`,
`LeanPool.CencovPetz.Simplex.dense_setOf_isRational`, and in PaperLib,
`PaperLib/InformationTheory/FisherInformation/FisherRao/Chentsov.lean`,
`InformationTheory.dense_rational_openProbSimplex`; 2.2 is the statement for the closed simplex.
None of these libraries is a dependency of Tau Ceti; 2.3 restates for Tau Ceti a theorem
proved there in other forms, and 2.1 and 2.2, which the routes here need, are stated here as
targets. No Lean development of 1.1, the Erdős–Kátai–Máté theorem, 1.3, 1.4, 2.4, 3.1 or
Layer 4 was found.

**Relation to the outside formalizations.** (1) Distributions here are functions `Fin n → ℝ`
with `IsDistribution` (ks-foundations-of-inference and MeTTapedia: `ProbVec n`;
TraceableAgency: a `Dist A` structure; PaperLib: Mathlib's `PMF`, valued in `ℝ≥0∞`). (2) The
chain rule here is the general composite rule with lexicographic order and no symmetry
hypothesis; the outside forms assume symmetry or relabelling invariance and a two-entry
recursion, grouping or coarse-graining along maps. (3) The conclusion here is an arbitrary real
multiple of natural-log entropy; ks-foundations-of-inference, MeTTapedia and PaperLib normalize
to base `2`, TraceableAgency gives a nonnegative multiple under its nonnegativity hypothesis.

## Exact supplier contracts

### From Mathlib

- `Real.negMulLog_mul (x y : ℝ) : negMulLog (x * y) = y * negMulLog x + x * negMulLog y` and
  `Real.continuous_negMulLog`, `Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`.
- `MeasureTheory.Measure.AddMonoidHom.continuous_of_measurable` (a measurable additive map from a
  locally compact normed group to a real normed space is continuous),
  `Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean`.
- `AddMonoidHom.toRealLinearMap` and `AddMonoidHom.coe_toRealLinearMap` (a continuous additive map
  between real vector spaces is `ℝ`-linear), `Mathlib/Topology/Instances/RealVectorSpace.lean`.
- `Filter.Tendsto.cesaro` (`u → l` implies `(1/n) ∑_{i < n} u i → l`),
  `Mathlib/Analysis/Asymptotics/SpecificAsymptotics.lean`.
- `finSigmaFinEquiv` and `finSigmaFinEquiv_apply` (the position of `⟨i, j⟩` is
  `∑_{i′ < i} k i′ + j`), `Mathlib/Algebra/BigOperators/Fin.lean`; `finProdFinEquiv` (the position
  of `(i, j)` in `Fin (n * k)` is `j + k * i`), `Mathlib/Logic/Equiv/Fin/Basic.lean`.
- `Finset.sum_sigma`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`; `Equiv.sum_comp`;
  `Fintype.equivFin`.
- `Real.mul_rpow` (`0 ≤ x`, `0 ≤ y`), `Real.rpow_mul` (`0 ≤ x`), `Real.inv_rpow` (`0 ≤ x`),
  `Real.rpow_neg` (`0 ≤ x`), `Real.rpow_zero`, `Real.rpow_def_of_pos`,
  `Mathlib/Analysis/SpecialFunctions/Pow/Real.lean`;
  `Real.continuousAt_rpow_const` (`x ≠ 0 ∨ 0 ≤ q`),
  `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean`.
- `Real.exp_sum`, `Mathlib/Analysis/Complex/Exponential.lean`; `Real.exp_log` (`0 < x`),
  `Real.log_mul` (`x ≠ 0`, `y ≠ 0`), `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`.
- `Real.measurable_exp`, `Real.measurable_log`,
  `Mathlib/MeasureTheory/Function/SpecialFunctions/Basic.lean`.
- `Set.EqOn.of_subset_closure` (functions continuous on `t`, with `s ⊆ t ⊆ closure s`, into a
  Hausdorff space, that agree on `s` agree on `t`), `Mathlib/Topology/Separation/Hausdorff.lean`;
  `ContinuousOn.congr`, `Mathlib/Topology/ContinuousOn.lean`; `mem_closure_of_tendsto`,
  `Mathlib/Topology/Neighborhoods.lean`; `tendsto_pi_nhds`, `Mathlib/Topology/Constructions.lean`.
- `Nat.floor_le` (`0 ≤ a`) and `Nat.lt_floor_add_one`, `Mathlib/Algebra/Order/Floor/Semiring.lean`.
- `Convexity.StdSimplex.range_toFun_comp_weights` (the weight vectors of the standard simplex
  are the nonnegative vectors with sum `1`), `Mathlib/Geometry/Convex/ConvexSpace/Defs.lean`.

### From Tau Ceti

No declaration of the pinned Tau Ceti library is used. Its relative entropies are of measures
(`TauCeti/InformationTheory/KullbackLeibler/`) and of matrices (`Matrix.relEntropy`), and it
states no characterization of an entropy.

### From TauCetiRoadmap.MeansMajorizationAndDiscreteInequalities

- `powerMean (w x : ι → ℝ) (r : ℝ) : ℝ` (§1.1) and `entropy (p : ι → ℝ) : ℝ` (§5.4), both for a
  `Fintype ι`, copied verbatim into `Suggested.lean` with that citation. No theorem of that
  roadmap is used in a route.

## References

- Tom Leinster, *Entropy and Diversity: The Axiomatic Approach*, Cambridge University Press, 2021;
  arXiv:2012.02113v4 (read for Corollaries 1.1.11, 1.1.13, 1.1.14, Theorems 1.2.1, 1.2.2, Lemma
  1.2.4, Theorem 1.3.2, Proposition 2.2.8, Theorem 2.5.1 with Lemmas 2.5.3–2.5.7, Theorem 3.5.1
  with Lemmas 3.5.2–3.5.5, Theorems 4.1.5, 4.1.9, Lemma 4.2.29, Lemma 4.4.6, Propositions 4.4.10,
  4.4.12, Lemma 4.4.11, Theorem 4.5.1 with Lemmas 4.5.2–4.5.4, Theorems 10.2.1 and 10.2.2,
  equations (1.18) and (1.20)).
  https://arxiv.org/abs/2012.02113v4
- John C. Baez, Tobias Fritz and Tom Leinster, *A characterization of entropy in terms of
  information loss*, Entropy 13 (2011), 1945–1957; arXiv:1106.1791v3, Theorem 2.
  https://arxiv.org/abs/1106.1791v3
- D. K. Faddeev, *On the concept of entropy of a finite probabilistic scheme*, Uspekhi Mat. Nauk
  11 (1956), 227–231 (cited by Leinster; the route of 2.3 is Leinster's).
