# Roadmap: dimension of Brownian paths

**Summary.** The path of a Brownian motion is a random fractal: its range in the plane, its
graph over the time line, and the set of times at which it returns to its starting level have
Hausdorff dimensions `2`, `3/2` and at most `1/2`. This roadmap proves these statements for a
standard Brownian motion in a real inner-product space `E` with an orthonormal basis of `d`
vectors (its coordinates in the basis are independent scalar Brownian motions), and for a linear
Brownian motion `B` in Mathlib's sense (Gaussian finite-dimensional laws, almost surely continuous
paths). The dimension statements hold almost surely, with one exceptional null set for all time
sets at once except where a time set or a level is fixed in advance.

The headline theorems are these.

- **Range.** If `d ≥ 2`, almost surely the image of every time set with nonempty interior,
  bounded or not, has Hausdorff dimension `2`.
- **Dimension doubling (McKean).** Almost surely, simultaneously for all time sets `A`, the image
  of `A` has dimension at most `2 dimH A`. If `A` is closed and `2 dimH A ≤ d`, then almost surely
  its image has dimension exactly `2 dimH A`.
- **Graph.** Almost surely, over every time set with nonempty interior the graph of `B` has
  Hausdorff dimension `3/2`, and over every bounded such set both box-counting dimensions are
  `3/2`.
- **Level sets and record times.** For every real `c`, almost surely the level set
  `{t : B t = c}` has upper box-counting dimension at most `1/2` on every bounded time set, hence
  Hausdorff dimension at most `1/2`. Almost surely, for every `T > 0`, the record times
  `{t ≤ T : B s ≤ B t for all s ≤ t}` have Hausdorff dimension at least `1/2`. On the way, the
  probability that `B` vanishes somewhere in `[a, a + ε]`, `a > 0`, is `(2/π) arctan √(ε/a)`.

The probabilistic inputs are named theorems of StochasticCalculus (Lévy's uniform modulus, the
reflection principle) and Mathlib's Brownian motion (Gaussian increments, the weak Markov property,
symmetry, shifts), with the negative moments of a Gaussian vector derived from Tau Ceti's chi
distribution. The geometric inputs are FractalGeometry's box-counting dimensions, its mass
distribution principle and energy criterion, and the capacitary dimension of compact sets of
ProjectionsSlicesAndKakeya; this roadmap is the "random fractals and Brownian paths" topic that
FractalGeometry leaves outside its scope.

Layer 1 copies the definitions. Layer 2 treats the range: the uniform upper bound, McKean's
theorem through the energy of the image of a capacitary measure, and the range of time sets with
nonempty interior. Layer 3 computes the
Hausdorff and box dimensions of the Brownian graph. Layer 4 computes the zero-hitting
probability, bounds the level sets by counting dyadic intervals, and bounds the record times
from below by the mass distribution principle.

## Conventions

- **Probability.** `(Ω, P)` is a measurable space with a measure. `IsBrownianReal B P` is Mathlib's
  predicate for `B : ℝ≥0 → Ω → ℝ`; it forces `P` to be a probability measure (the law of `B 0` is
  one, Mathlib `HasLaw.isProbabilityMeasure`). For a real inner-product space `E`,
  `b : OrthonormalBasis (Fin d) ℝ E` and `X : ℝ≥0 → Ω → E`, the hypothesis is
  `IsBrownianVector P (fun i t ω => b.repr (X t ω) i)`: the coordinates of `X` in `b` satisfy
  StochasticCalculus §6.4's predicate, which is the standard Brownian motion in `E` of that
  section. `E` is then finite-dimensional of dimension `d`. For `d = 0`, `E` is a point and every
  statement of Layer 2 is trivial.
- **Almost surely.** `∀ᵐ ω ∂P, p ω` says that `{ω | ¬ p ω}` lies in a measurable `P`-null set. No
  measurability of `ω ↦ dimH (…)` is used or claimed. `P S` for an arbitrary set `S ⊆ Ω` is the
  outer measure; every event of Layer 4 differs from a measurable event by a null set (route of
  4.1).
- **Metrics.** Times carry the metric of `ℝ≥0`. Images lie in `E` with its norm; graphs
  `{((t : ℝ), B t) : t ∈ I}` lie in `ℝ × ℝ` with Mathlib's product metric, the maximum of the two
  coordinate distances. It is within a factor `√2` of the Euclidean metric, and Hausdorff and box
  dimensions are unchanged under such a change.
- **Box dimensions.** `upperBoxDim` and `lowerBoxDim` are FractalGeometry §2.1's, copied: the
  infimum of the `d ≥ 0` with `N(ε, A) ≤ ε^(−d)` for all small, respectively arbitrarily small,
  `ε > 0`, where `N(ε, A)` is Mathlib's internal covering number (closed balls of radius `ε`
  centred in `A`). The empty set has both dimensions `0`; an unbounded set has both equal to `∞`.
- **Energy.** The `s`-energy of a measure `μ` on a metric space is
  `∫⁻ x, ∫⁻ y, edist x y ^ (−s) ∂μ ∂μ`, with value `∞` on the diagonal for `s > 0`, as in
  FractalGeometry 3.3 and ProjectionsSlicesAndKakeya 1.1.
- **Sets of times.** The level set at `c` is `{t | B t ω = c}`; the record times up to `T` are
  `{t | t ≤ T ∧ ∀ s ≤ t, B s ω ≤ B t ω}`; `M t = max_{s ≤ t} B s` is the running maximum.
- **BP** is the Bishop–Peres draft (References), cited by its printed page numbers.

**Route steps used throughout (derived here).**

- *(V) A measurable continuous version.* Let `F` be `ℝ` or `E`, and `X : ℝ≥0 → Ω → F` with every
  `X t` almost everywhere measurable and almost every path continuous. Choose measurable `g q`
  with `X q = g q` a.e. for each rational `q ≥ 0`, and a measurable set `G` of full measure on
  which every path is continuous and `X q = g q` for all rational `q`
  (`exists_measurable_superset_of_null` applied to the complement). Put `Y t ω = X t ω` for
  `ω ∈ G` and `0` otherwise. For `ω ∈ G`, `X t ω` is the limit of `g qₙ ω` along rationals
  `qₙ → t`, so each `Y t` is a pointwise limit of measurable functions (`Set.indicator`,
  `measurable_of_tendsto_metrizable`); every path of `Y` is continuous, so `(t, ω) ↦ Y t ω` is
  measurable (`measurable_uncurry_of_continuous_of_measurable`). As `Y t ω = X t ω` for all `t`
  and all `ω ∈ G`, every almost-sure statement about the paths of `X` may be proved for `Y`, and
  `Y t − Y s` has the law of `X t − X s`. For a Brownian `B` the hypotheses hold by
  `IsPreBrownianReal.aemeasurable` and the continuity field; for `X` in `E`, by the same for each
  coordinate, since `X t = b.repr.symm (fun i => b.repr (X t) i)`.
- *(H) Hölder paths.* For `IsBrownianReal B P`: almost surely, for every `γ ∈ [0, 1/2)` and every
  `T`, `B` is `γ`-Hölder on `[0, T]`. Apply StochasticCalculus' `brownian_exact_uniform_modulus`
  at every integer horizon `n ≥ 1` and intersect with the continuity event; fix `ω` there and
  `n`. Let `S(h)` be the supremum of `|B t − B s|` over `s, t ≤ n` with `|t − s| ≤ h`; the path is
  continuous on `[0, n]`, so this set is bounded and `|B t − B s| ≤ S(h)` whenever `|t − s| ≤ h`.
  The limit gives `h₀ ∈ (0, 1)` with `S(h) ≤ 2 √(2 h log(1/h))` for `0 < h ≤ h₀`. For `0 ≤ γ < 1/2`
  the function `√(2 log(1/h)) h^(1/2 − γ)` is at most `K_γ = √(2/(e(1 − 2γ)))` on `(0, 1)` (its
  maximum, at `h = e^(−1/(1 − 2γ))`). For `0 < |t − s| ≤ h₀` take `h = |t − s|`:
  `|B t − B s| ≤ 2 K_γ |t − s|^γ`. For `|t − s| > h₀`, `|B t − B s| ≤ 2 max_{[0, n]} |B|`, which
  is at most `2 max_{[0, n]} |B| · h₀^(−γ) |t − s|^γ`. So `B` is Hölder with exponent `γ` on
  `[0, n]`, for every `γ ∈ [0, 1/2)` at once, and on `[0, T]` for every `T ≤ n`. For `X` in `E`,
  `‖X t − X s‖ = ‖b.repr (X t − X s)‖ ≤ Σᵢ |b.repr (X t) i − b.repr (X s) i|`, so `X` is Hölder
  with the same exponents.
- *(M) Monotonicity and order of the box dimensions.* If `A ⊆ A'` then
  `upperBoxDim A ≤ upperBoxDim A'` and `lowerBoxDim A ≤ lowerBoxDim A'` (FractalGeometry 2.4, from
  Mathlib's `coveringNumber_subset_le`, `N(ε, A) ≤ N(ε/2, A')`), and
  `lowerBoxDim A ≤ upperBoxDim A` (FractalGeometry 2.1). With FractalGeometry's
  `dimH_le_lowerBoxDim` (2.2), `dimH A ≤ lowerBoxDim A ≤ upperBoxDim A`.
- *(R) Rational windows.* A set `I ⊆ ℝ≥0` with nonempty interior contains `[q, q']` for some
  rationals `0 ≤ q < q'`, and `dimH [q, q'] = 1` (`isometry_subtype_coe`, `Isometry.dimH_image`,
  `Real.dimH_of_nonempty_interior`). Every `I ⊆ ℝ≥0` has `dimH I ≤ 1`, the dimension of `ℝ`
  (`Real.dimH_univ_eq_finrank`).
- *(G) Negative moments of a Gaussian vector.* If `E` is a finite-dimensional real inner-product
  space with `n = finrank E ≥ 1` and `α` is real, then `∫⁻ ‖x‖ₑ^(−α) d(stdGaussian E) < ∞` if and
  only if `α < n` (BP p. 173 and p. 199 use the finiteness for `α < d`). Tau Ceti's
  `TauCeti.Probability.stdGaussian_map_norm` says that the image of `stdGaussian E` under the norm
  is `chiMeasure n 1`, and `TauCeti.Probability.integrable_rpow_chiMeasure_iff` (at `k = n > 0`,
  `s = 1`, `q = −α`) says that the real power `r ↦ r^(−α)` is integrable for `chiMeasure n 1` if
  and only if `−n < −α`; with `integrable_map_measure`, `x ↦ ‖x‖^(−α)` (the real power) is
  integrable for `stdGaussian E` if and only if `α < n`. The two integrands can differ only at
  `x = 0`, where Lean's real power `0^(−α)` is `0` for `α ≠ 0` while `‖0‖ₑ^(−α)` is `∞` for
  `α > 0`; for `x ≠ 0`, `ENNReal.ofReal_rpow_of_pos` gives `‖x‖ₑ^(−α) = ofReal (‖x‖^(−α))`.
  The point `0` is `stdGaussian E`-null: the preimage of `{0}` under the norm is `{0}`, and
  `chiMeasure n 1` has a density for `n > 0` (`TauCeti.Probability.chiMeasure_eq_withDensity`,
  `withDensity_absolutelyContinuous`), so it does not charge `{0}`. The real integrand is
  nonnegative and measurable, so its integrability is the finiteness of `∫⁻ ofReal (‖x‖^(−α))`
  (`hasFiniteIntegral_iff_ofReal`), which equals the lower integral above (`lintegral_congr_ae`).
  For `α < n`, `TauCeti.Probability.integral_rpow_chiMeasure` gives the value
  `E ‖G‖^(−α) = 2^(−α/2) Γ((n − α)/2)/Γ(n/2)`: `√(π/2)` for `n = 2`, `α = 1`, and `1` for `n = 3`,
  `α = 2`. The hypothesis `n ≥ 1` is needed: for `E = 0` the standard Gaussian is the unit mass at
  `0`, and the lower integral is `‖0‖ₑ^(−α)`: `∞` for `α > 0`, `1` for `α = 0` and `0` for
  `α < 0`. It is finite exactly for `α ≤ 0`, whereas `α < n` reads `α < 0`.

## Layer 1: definitions

### 1.1 Copied definitions

Copy verbatim, in this roadmap's namespace, `IsBrownianVector` from StochasticCalculus §6.4 and
`upperBoxDim`, `lowerBoxDim` from FractalGeometry §2.1, with the same declaration lines and binders.
The copies are what the statements below mention; the theorems of those roadmaps about them are
cited, not restated.

### Examples

For the increment `X t − X s` of 2.2's route in `E` of dimension `2`, `t ≠ s`, the moment of (G)
with `α = 1` is `|t − s|^(−1/2) √(π/2)`; integrated over `[0, 1]²` this gives
`(8/3) √(π/2)`, the expected `1`-energy of the occupation measure of BP (6.4.2), using
`∫₀¹ ∫₀¹ |t − s|^(−1/2) ds dt = 8/3`.

### Dependencies

1.1 copies from StochasticCalculus §6.4 and FractalGeometry §2.1.

## Layer 2: the range and dimension doubling

### 2.1 The uniform upper bound

Prove `ae_forall_dimH_image_le`: if the coordinates of `X` in `b` satisfy `IsBrownianVector`, then
almost surely, for every `A ⊆ ℝ≥0`, `dimH X(A) ≤ 2 dimH A` (BP Corollary 6.4.2, p. 171, for
`d = 1`, and the upper half of the proof of Theorem 7.1.2, p. 199).

Route (proved here). Work on the event of (H) for `X`. For `γ < 1/2` and `n ∈ ℕ`, `X` is Hölder of
exponent `γ` on `A ∩ [0, n]` (`HolderOnWith.mono`), so Mathlib's `HolderOnWith.dimH_image_le`
gives `dimH X(A ∩ [0, n]) ≤ dimH (A ∩ [0, n]) / γ ≤ dimH A / γ`. Since `X(A)` is the union over
`n` of these images, `dimH_iUnion` gives `dimH X(A) ≤ dimH A / γ`. Let `γ = 1/2 − 1/k`,
`k → ∞`: `dimH A / γ` decreases to `2 dimH A` (`dimH A ≤ 1` is finite, (R)).

**Checks.**

- `d = 1`, `A = [0, 1]`: the bound is `2`, while `X(A)` is an interval in a line, of dimension at
  most `1`; the bound is not sharp when `2 dimH A > d`.
- For `d = 0` every image is a point or empty, of dimension `0`.

*Needs:* (H), (R); Mathlib `HolderOnWith.mono`, `HolderOnWith.dimH_image_le`, `dimH_iUnion`.

### 2.2 McKean's dimension doubling

Prove `ae_dimH_image_eq_two_mul`: if the coordinates of `X` in `b` satisfy `IsBrownianVector`,
`A ⊆ ℝ≥0` is closed and `2 dimH A ≤ d`, then almost surely `dimH X(A) = 2 dimH A`
(BP Theorem 7.1.2, p. 199, McKean 1955).

Route (BP's proof, with the capacitary measure taken from ProjectionsSlicesAndKakeya). The upper
bound is 2.1. If `dimH A = 0` there is nothing more to prove; otherwise `d ≥ 1`. Fix a rational
`α` with `0 < α < dimH A`; it suffices to show `dimH X(A) ≥ 2α` almost surely, since countably
many `α` approach `dimH A`.

- *A measure of finite energy on `A`.* `A = ⋃ₙ A ∩ [0, n]`, so by `dimH_iUnion` some `n ≥ 1` has
  `dimH (A ∩ [0, n]) > α`. Its image `K` in `ℝ` is compact (`A` is closed, `[0, n]` compact) and
  has the same dimension. ProjectionsSlicesAndKakeya's `dimH_eq_iSup_capacity` gives `s` with
  `capacity s K ≠ 0` and `α < s`; by the definition of `capacity` there is a probability measure
  `μ` on `ℝ` with `μ Kᶜ = 0` and finite `s`-energy. For `x, y ∈ K`, `|x − y| ≤ n` and
  `|x − y|^(−α) ≤ n^(s − α) |x − y|^(−s)` (both sides `∞` when `x = y`), so `μ` has finite
  `α`-energy. As `α > 0` the kernel is `∞` on the diagonal, so `μ ⊗ μ` does not charge it.
- *The image measure.* Replace `X` by its version `Y` of (V) and let `ν_ω` be the image of `μ` under
  `x ↦ Y x.toNNReal ω`, a probability measure on `E` with its Borel σ-algebra. By Tonelli, using
  the joint measurability of (V),
  `E ∫⁻∫⁻ ‖u − v‖ₑ^(−2α) dν_ω dν_ω = ∫⁻∫⁻ E ‖Y x − Y y‖^(−2α) dμ(x) dμ(y)`.
- *The Gaussian increment.* For `x ≠ y` in `K`, the coordinates of `X x − X y` in `b` are
  `Bᵢ x − Bᵢ y`. They are independent (`iIndepFun.comp` with the measurable maps
  `w ↦ w x − w y` of paths) and each has law `gaussianReal 0 |x − y|`
  (`IsPreBrownianReal.hasLaw_sub`), which is the image of `gaussianReal 0 1` under multiplication
  by `√|x − y|` (`gaussianReal_map_const_mul`). The joint law of the coordinates is the product of
  these laws (`iIndepFun_iff_map_fun_eq_pi_map`), and with `stdGaussian_eq_map_pi_orthonormalBasis`
  for `b`, `X x − X y` has the law of `√|x − y| · G`, `G` standard Gaussian in `E`. Hence
  `E ‖Y x − Y y‖^(−2α) = |x − y|^(−α) · m` with `m = E ‖G‖^(−2α)`, finite by (G) (with
  `n = d ≥ 1`) because `2α < 2 dimH A ≤ d`.
- *Conclusion.* So `E E_{2α}(ν_ω) = m · E_α(μ) < ∞` (the diagonal is `μ ⊗ μ`-null) and
  `E_{2α}(ν_ω) < ∞` for almost every `ω`. The preimage of `Y(A)` under `x ↦ Y x.toNNReal` contains
  `K`, so `ν_ω (Y(A)) ≥ μ K = 1` (Mathlib `Measure.le_map_apply`). FractalGeometry's
  `hausdorffMeasure_eq_top_of_energy_ne_top` gives `μH[2α] Y(A) = ∞`, hence
  `dimH Y(A) ≥ 2α` (`le_dimH_of_hausdorffMeasure_ne_zero`), and `Y(A) = X(A)` off a null set.

**Checks.**

- `d = 1`, `A = [0, 1]`: `2 dimH A = 2 > 1`, the hypothesis fails, and so does the conclusion:
  `X(A)` is an interval containing `0` and `X 1`, which is nonzero almost surely, so
  `dimH X(A) = 1 ≠ 2`.
- `A = ∅` or `A` finite: both sides are `0`.
- `A = {0} ∪ {1/n : n ≥ 1}` is closed with `dimH A = 0`, and its image is countable: both sides
  are `0`, although the upper box dimension of `A` is `1/2` (FractalGeometry 2.3).
- The null set depends on `A`: for `d = 1` the zero set `{t | X t = 0}`, closed for each
  continuous path and of dimension at most `1/2` by 4.3, is mapped to `{0}`; a version of the
  theorem uniform in `A` would give it dimension `0`, which BP Theorem 6.10.6 (p. 187) excludes.

*Needs:* (G), 2.1, (V); ProjectionsSlicesAndKakeya 1.1 (`capacity`) and 1.2
(`dimH_eq_iSup_capacity`); FractalGeometry 3.3 (`hausdorffMeasure_eq_top_of_energy_ne_top`);
Mathlib `IsPreBrownianReal.hasLaw_sub`, `iIndepFun.comp`, `iIndepFun_iff_map_fun_eq_pi_map`,
`gaussianReal_map_const_mul`, `stdGaussian_eq_map_pi_orthonormalBasis`, `lintegral_lintegral_swap`,
`Measure.le_map_apply`, `le_dimH_of_hausdorffMeasure_ne_zero`,
`dimH_iUnion`, `Isometry.dimH_image`.

### 2.3 The range has dimension two

Prove `ae_dimH_image_eq_two`: if `d ≥ 2` and the coordinates of `X` in `b` satisfy
`IsBrownianVector`, then almost surely every `I ⊆ ℝ≥0` with nonempty interior has
`dimH X(I) = 2` (BP Theorem 6.4.3, p. 172, for `I = [0, 1]`).

Route (proved here). For each pair of rationals `0 ≤ q < q'`, `[q, q']` is closed with dimension
`1` and `2 · 1 ≤ d`, so 2.2 gives `dimH X([q, q']) = 2` almost surely; intersect these countably
many events with the event of 2.1. For `I` with nonempty interior, (R) gives `[q, q'] ⊆ I`, so
`dimH X(I) ≥ 2`, and 2.1 with (R) gives `dimH X(I) ≤ 2 dimH I ≤ 2`. BP's own proof for `[0, 1]`
uses the occupation measure, the image of Lebesgue measure on `[0, 1]`, in place of `μ`; its
`α`-energy is finite for `α < 1`, which is 2.2's route at `A = [0, 1]`.

**Checks.**

- `I = {t}` or `I = ∅` has empty interior and `X(I)` is a point or empty, of dimension `0`.
- `I = ℚ≥0 ∩ [0, 1]` is dense in `[0, 1]` but has empty interior; `X(I)` is countable, of
  dimension `0`. Nonempty interior cannot be weakened to density.
- `d = 1`: `X([0, 1])` is an interval, of dimension `1`.
- `I = [0, ∞)` is allowed: the range of the whole path has dimension `2`.

*Needs:* 2.1, 2.2, (R).

### Examples

In the plane (`d = 2`), almost surely every arc `X([s, t])`, `s < t`, has Hausdorff dimension `2`,
while the arc `X([0, 1])` has two-dimensional Hausdorff measure zero almost surely (Lévy; BP
Remark 6.4.7, p. 173; not proved here): dimension `2` does not mean positive area.

### Dependencies

Layer 1; StochasticCalculus 6.3 through (H); Tau Ceti's chi distribution through (G);
ProjectionsSlicesAndKakeya 1.1–1.2; FractalGeometry 3.3.

## Layer 3: the graph

### 3.1 The graph of linear Brownian motion

Prove `ae_dimH_graph_eq`: if `IsBrownianReal B P`, then almost surely, for every `I ⊆ ℝ≥0` with
nonempty interior, the graph `{((t : ℝ), B t) : t ∈ I}` has Hausdorff dimension `3/2`, and if `I`
is moreover bounded, lower and upper box dimension `3/2` (BP Theorem 6.4.3, p. 172, proof of Part 1,
p. 174, for `I = [0, 1]`; Corollary 6.4.1, p. 171).

Route.

- *Upper bounds (proved here).* On the event of (H), for `n ≥ 1` and `γ < 1/2` the function
  `x ↦ B x.toNNReal` is `γ`-Hölder on `[0, n]` (`Real.toNNReal` is `1`-Lipschitz), and its graph
  over `[0, n]` is the graph of `B` over `[0, n] ⊆ ℝ≥0`. Its upper box dimension is at most
  `2 − γ` (BP Lemma 5.1.2, pp. 136–137), by the following count. Let `C` be the Hölder constant
  and `0 < ε ≤ 1`. Cut `[0, n]` into `⌈n/ε⌉ ≤ 2n/ε` intervals of length at most `ε`. Over each,
  with left end `x₀`, the graph lies in the rectangle of width `ε` and height `2 C ε^γ` centred at
  height `B x₀`, which is covered by at most `2 C ε^(γ − 1) + 2` closed balls of the product metric
  of radius `ε/2`. So the external covering number at radius `ε/2` is at most
  `(2n/ε)(2 C ε^(γ − 1) + 2) ≤ 4n(C + 1) ε^(γ − 2)`, using `ε ≤ 1` and `γ ≤ 1`, and Mathlib's
  `coveringNumber_two_mul_le_externalCoveringNumber` bounds the internal covering number at
  radius `ε` by the same quantity. For every `δ > 0` this is at most `ε^(−(2 − γ + δ))` for small
  `ε`, so the upper box dimension is at most `2 − γ + δ` for every `δ`, and letting `γ ↑ 1/2`, at
  most `3/2`. A bounded `I` lies in some `[0, n]`, and (M) gives
  `upperBoxDim ≤ 3/2` for the graph over `I`. For any `I`, the graph over `I` is the union over
  `n` of the graphs over `I ∩ [0, n]`, and `dimH ≤ lowerBoxDim ≤ upperBoxDim ≤ 3/2` on each
  (M), so `dimH_iUnion` gives `dimH ≤ 3/2`.
- *Lower bound (BP's proof).* Fix rationals `0 ≤ q < q'` and a rational `α ∈ (1, 3/2)`; use the
  version `Y` of (V). Let `μ_ω` be the image of Lebesgue measure on `[q, q']` under
  `x ↦ (x, Y x.toNNReal ω)`; it gives mass `q' − q > 0` to the graph over `[q, q']`. The product
  distance is at least `2^(−1/2)` times the Euclidean one, so by Tonelli the expected `α`-energy is
  at most `2^(α/2) ∫∫ g(|x − y|) dx dy` over `[q, q']²`, where
  `g(u) = E (u² + u Z²)^(−α/2)`, `Z` standard Gaussian, because `B x − B y` has the law of
  `√|x − y| Z` (`IsPreBrownianReal.hasLaw_sub`). Splitting at `|z| = √u` and at `|z| = 1`, for
  `0 < u ≤ 1`:
  `g(u) ≤ 2 ∫₀^√u u^(−α) φ + 2 u^(−α/2) ∫_√u^∞ z^(−α) φ(z) dz
  ≤ (2/√(2π)) (1 + 1/(α − 1)) u^(1/2 − α) + u^(−α/2)`, with `φ ≤ 1/√(2π)` the normal density,
  `∫_√u^1 z^(−α) dz ≤ u^((1 − α)/2)/(α − 1)` and `2 ∫₁^∞ φ ≤ 1`; and `g(u) ≤ u^(−α) ≤ 1` for
  `u ≥ 1`. Both exponents exceed `−1` because `α < 3/2`, so the expected energy is finite, the
  energy is finite almost surely, and FractalGeometry 3.3 with `le_dimH_of_hausdorffMeasure_ne_zero`
  gives `dimH ≥ α` for the graph over `[q, q']`. Intersect over the countably many `q, q', α`.
- *Conclusion.* For `I` with nonempty interior, (R) gives `[q, q'] ⊆ I`, so the graph over `I` has
  `dimH ≥ 3/2`. If `I` is bounded, `3/2 ≤ dimH ≤ lowerBoxDim ≤ upperBoxDim ≤ 3/2` by (M).

**Checks.**

- `I = [0, ∞)`: the graph is unbounded, so both box dimensions are `∞`, while the Hausdorff
  dimension is `3/2`; boundedness is needed for the box statement.
- A single time `I = {t}` has empty interior; its graph is a point.
- At `α = 3/2` the first exponent of the route's bound is `1/2 − α = −1`, and `∫₀¹ du/u = ∞`: the
  bound stops exactly at the claimed dimension.

*Needs:* (V), (H), (M), (R); FractalGeometry 2.1, 2.2 (`dimH_le_lowerBoxDim`), 2.4 and 3.3;
Mathlib `Metric.coveringNumber_two_mul_le_externalCoveringNumber`,
Mathlib `IsPreBrownianReal.hasLaw_sub`, `lintegral_lintegral_swap`,
`le_dimH_of_hausdorffMeasure_ne_zero`, `dimH_iUnion`.

### Examples

With `α = 1.2` the route's bound reads `g(u) ≤ 4.79 u^(−0.7) + u^(−0.6)` on `(0, 1]` (the constant
is `(2/√(2π)) · 6`), integrable on `(0, 1]`; at `α = 1.49` the first exponent is `−0.99`.

### Dependencies

Layer 1; StochasticCalculus 6.3 through (H); FractalGeometry 2.1, 2.2, 2.4 and 3.3.

## Layer 4: level sets and record times

### 4.1 Hitting zero in a window

Prove `measure_exists_eq_zero_eq`: if `IsBrownianReal B P`, `a > 0` and `ε ≥ 0`, then
`P{∃ t ∈ [a, a + ε], B t = 0} = (2/π) arctan √(ε/a)` (BP Exercise 6.12 asks for this value; BP
Lemma 6.10.4, p. 185, proves the bound `C √(ε/(a + ε))`).

Route (proved here; it replaces the conditioning in BP's proof of Lemma 6.10.4 by the reflection
principle). Work for a general level `c`; `c = 0` gives this statement and 4.2 the bound.

- *Restart at the fixed time `a`.* Replace `B` by its version `Y` of (V); it is again
  `IsBrownianReal` (`IsPreBrownianReal.congr`, with continuous paths), and its path map is
  measurable for the product σ-algebra. `W u = B (a + u) − B a` is Brownian
  (`IsBrownianReal.shift`) and, as a path, independent of `B a`
  (`IsPreBrownianReal.indepFun_shift`, composed with the evaluation at `a`, and `IndepFun.congr`).
- *A measurable description.* On the event where the path of `B` is continuous, `W 0 = 0` and the
  intermediate value theorem give: some `t ∈ [a, a + ε]` has `B t = c` if and only if
  `min_{[0, ε]} W ≤ c − B a ≤ max_{[0, ε]} W`, and the minimum and maximum are the infimum and
  supremum over the countable set of rationals in `[0, ε]` together with `ε`. So the event agrees
  off a null set with `{(W, B a) ∈ S}` for a set `S` measurable for the product σ-algebra of
  paths and the Borel σ-algebra of `ℝ`; the same holds for the events of 4.3.
- *Freezing `B a`.* By independence the law of `(W, B a)` is the product of the two laws
  (`indepFun_iff_map_prod_eq_prod_map_map`), so the probability is
  `∫ P{∃ u ≤ ε, W u = c − x} d(gaussianReal 0 a)(x)` (`Measure.prod_apply_symm`).
- *Reflection.* The point `x = c` is null for `gaussianReal 0 a`, `a > 0`. For `x ≠ c` let
  `σ = ±1` be the sign of `c − x`; `σ W` is Brownian (`IsBrownianReal.neg`), and on continuous
  paths `∃ u ≤ ε, W u = c − x` holds if and only if `∃ u ≤ ε, |c − x| ≤ σ W u`. StochasticCalculus'
  `brownian_reflection` gives probability `2 P{|c − x| ≤ σ W ε} = P{|c − x| ≤ |W ε|}`, by the
  symmetry of `gaussianReal 0 ε` (for `ε = 0` all three are `0`).
- *The Gaussian computation.* Hence the probability is `P{|c − √a G| ≤ √ε |G'|}` for independent
  standard Gaussians `G`, `G'`. For `c = 0` and `ε > 0`, polar coordinates
  (`lintegral_comp_polarCoord_symm`) make the angle `θ` of `(G, G')` uniform on `(−π, π]`, and the
  event is `|tan θ| ≥ √(a/ε)`, of probability `1 − (2/π) arctan √(a/ε) = (2/π) arctan √(ε/a)`
  (`Real.arctan_inv_of_pos`). For `ε = 0` the event is `G = 0`, of probability `0 = arctan 0`.

**Checks.**

- `ε = a`: probability `(2/π)(π/4) = 1/2`; `ε = 3a`: `(2/π)(π/3) = 2/3`; `ε = a/3`: `1/3`.
- Equivalently `(2/π) arccos √(a/(a + ε))`, since `cos (arctan √(ε/a)) = √(a/(a + ε))`.
- `a = 0` is excluded: `B 0 = 0` almost surely, so the event has probability `1`, whereas the
  formula would read `arctan √(ε/0) = arctan 0 = 0` with Lean's division.
- `arctan x ≤ x` gives `(2/π) √(ε/a)`, the case `c = 0` of 4.2.

*Needs:* (V); StochasticCalculus 6.2 (`brownian_reflection`); Mathlib `IsBrownianReal.shift`,
`IsBrownianReal.neg`, `IsPreBrownianReal.congr`, `IsPreBrownianReal.indepFun_shift`,
`IndepFun.congr`, `IsPreBrownianReal.hasLaw_eval`, `indepFun_iff_map_prod_eq_prod_map_map`,
`Measure.prod_apply_symm`, `lintegral_comp_polarCoord_symm`, `Real.arctan_inv_of_pos`,
`intermediate_value_Icc`.

### 4.2 Hitting a level in a window

Prove `measure_exists_eq_le`: if `IsBrownianReal B P`, `c ∈ ℝ`, `a > 0` and `ε ≥ 0`, then
`P{∃ t ∈ [a, a + ε], B t = c} ≤ (2/π) √(ε/a)` (BP Lemma 6.10.4, p. 185, for `c = 0`).

Route (proved here). By 4.1's route the probability is `P{|c − √a G| ≤ √ε |G'|}`. Conditionally on
`G' = w`, this is the probability that `√a G` lies in an interval of length `2 √ε |w|`, at most
`2 √ε |w| / √(2π a)` since the density of `√a G` is at most `1/√(2π a)`. Integrating,
`E |G'| = √(2/π)` gives `(2 √ε/√(2π a)) √(2/π) = (2/π) √(ε/a)`.

**Checks.**

- `ε = 0`: the bound is `0`, and `P{B a = c} = 0` because `B a` has a density.
- `ε = a`, `c = 0`: the probability is `1/2` by 4.1 and the bound is `2/π`.
- `a = 0`, `c = 0`: the probability is `1`; the bound is not claimed there.

*Needs:* 4.1 (its route); Mathlib `gaussianReal_of_var_ne_zero`.

### 4.3 Level sets have dimension at most one half

Prove `ae_upperBoxDim_levelSet_le`: if `IsBrownianReal B P` and `c ∈ ℝ`, then almost surely
`upperBoxDim ({t | B t = c} ∩ I) ≤ 1/2` for every bounded `I ⊆ ℝ≥0`, and
`dimH {t | B t = c} ≤ 1/2` (BP Lemma 6.10.5 and the estimate after it, p. 186, for `c = 0` and
`[0, 1]`).

Route (BP's proof, with 4.2 in place of Lemma 6.10.4). Fix `n ≥ 1` and write `L = {t | B t = c}`.

- *Expected count.* For `m ≥ 0` split `[0, n]` into the `2^m` intervals
  `J_k = [(k − 1) n 2^(−m), k n 2^(−m)]`, `1 ≤ k ≤ 2^m`, and let `N_m` count those that meet `L`
  (with the measurable events of 4.1's route). For `k ≥ 2`, 4.2 with `a = (k − 1) n 2^(−m)` and
  `ε = n 2^(−m)` gives probability at most `(2/π) (k − 1)^(−1/2)`; for `k = 1` use `1`. As
  `Σ_{j ≤ J} j^(−1/2) ≤ 2 √J`, `E N_m ≤ 1 + (4/π) 2^(m/2) ≤ 3 · 2^(m/2)`.
- *Borel–Cantelli.* For rational `δ > 0`, `E Σ_m N_m 2^(−m(1/2 + δ)) ≤ 3 Σ_m 2^(−mδ) < ∞`
  (`lintegral_tsum`), so almost surely `N_m ≤ 2^(m(1/2 + δ))` for all large `m`.
- *Covering.* Choosing a point of `L` in each `J_k` that meets it gives a cover of `L ∩ [0, n]` by
  closed balls of radius `n 2^(−m)` centred in the set, so `N(n 2^(−m), L ∩ [0, n]) ≤ N_m`. For
  `n 2^(−m−1) ≤ ε < n 2^(−m)`, Mathlib's `coveringNumber_anti` gives
  `N(ε) ≤ N_{m+1} ≤ 2^((m+1)(1/2 + δ)) ≤ (2n/ε)^(1/2 + δ) ≤ ε^(−(1/2 + 2δ))` for small `ε`. So
  `upperBoxDim (L ∩ [0, n]) ≤ 1/2 + 2δ`; let `δ ↓ 0` through rationals.
- *Conclusion.* Intersect over `n` and `δ`. A bounded `I` lies in some `[0, n]`, and (M) gives the
  first claim. `L` is the union of the `L ∩ [0, n]`, each with `dimH ≤ upperBoxDim ≤ 1/2` by (M),
  and `dimH_iUnion` gives the second.

**Checks.**

- A level `c > 0` is not reached on `[0, T]`, `T > 0`, with probability
  `1 − 2 P{c ≤ B T} > 0` (StochasticCalculus' `brownian_reflection`); on that event
  `L ∩ [0, T] = ∅`, whose box dimensions are `0`. Negative levels follow by symmetry. A Brownian
  motion started at `x`, `x + B`, has zero set `{t | B t = −x}`, the level set at `c = −x`.
- `I` unbounded: for `c = 0`, StochasticCalculus' `brownian_lil` makes `B` take both signs at
  arbitrarily large times, so `L` is unbounded and its box dimensions are `∞`; the box statement is
  for bounded `I`.
- At `m = 4`, `Σ_{j=1}^{15} j^(−1/2) = 6.41… ≤ 2 √15 = 7.74…`, and `1 + (2/π) · 6.41… = 5.08… ≤ 12`.

*Needs:* 4.2, (M); FractalGeometry 2.1, 2.2 (`dimH_le_lowerBoxDim`) and 2.4; Mathlib
`lintegral_tsum`, `ae_lt_top`, `Metric.coveringNumber_anti`, `dimH_iUnion`.

### 4.4 Record times have dimension at least one half

Prove `ae_le_dimH_recordTimes`: if `IsBrownianReal B P`, then almost surely, for every `T > 0`,
the set `{t ≤ T : B s ≤ B t for all s ≤ t}` has Hausdorff dimension at least `1/2`
(BP Lemma 6.10.3, p. 184, for `T = 1`).

Route (BP's proof, written out).

- *A positive maximum.* For `t > 0` and `k ≥ 1`, StochasticCalculus' `brownian_reflection` gives
  `P{∃ s ≤ t, 1/k ≤ B s} = 2 P{1/k ≤ B t}`, which tends to `2 · (1/2) = 1` as `k → ∞`. These events
  lie in `{M t > 0}`, so `P{M t > 0} = 1`; intersect over `t = 1/j` to get, almost surely,
  `M T > 0` for every `T > 0`. Intersect with the events of (H), of path continuity and of
  `B 0 = 0` (`IsPreBrownianReal.eval_zero_ae_eq_zero`).
- *The measure of the running maximum.* Fix such `ω`, `T > 0` and `γ < 1/2`. `M` is continuous and
  nondecreasing with `M 0 = 0`; let `ν` be the measure on `ℝ≥0` obtained from the Stieltjes measure
  of `x ↦ M (min (max x 0) T)` on `ℝ` (`StieltjesFunction.measure`) by restriction to `ℝ≥0`. It
  gives `(u, v]` the mass `M v − M u` for `u ≤ v ≤ T` (`StieltjesFunction.measure_Ioc`), has no
  atoms, and does not charge `(T, ∞)`.
- *Ball bound.* For `u ≤ v ≤ T`, `M v − M u ≤ max_{[u, v]} B − B u ≤ C (v − u)^γ` with the Hölder
  constant `C` of (H) on `[0, T]`, because `M u ≥ B u`. So every closed ball of radius `r` has
  `ν`-mass at most `C (2r)^γ`.
- *`ν` lives on the record times `R`.* The set `U = {t ≤ T : B t < M t}` is relatively open in
  `[0, T]` and does not contain `0`. If `[u, v] ⊆ U` then `M v = M u`: otherwise the maximum of `B`
  on `[u, v]` exceeds `M u` and is attained at some `w`, which is then a record time. So `U` is the
  union of the countably many `ν`-null intervals `(u, v]` with rational `u` and `v` rational or
  equal to `T` and `[u, v] ⊆ U`, and `ν(R) = ν([0, T]) = M T > 0`.
- *Conclusion.* FractalGeometry's `measure_le_mul_hausdorffMeasure` with `s = γ` and constant
  `C 2^γ` gives `0 < M T ≤ C 2^γ μH[γ] R`, so `μH[γ] R ≠ 0` and `dimH R ≥ γ`
  (`le_dimH_of_hausdorffMeasure_ne_zero`); let `γ ↑ 1/2` through rationals.

**Checks.**

- `T = 0`: the set is `{0}`, of dimension `0`; `T > 0` is needed.
- A window not starting at `0` may contain no record time: on the event
  `{B s < −2, max_{u ≤ T − s} (B (s + u) − B s) < 1}`, of positive probability by the weak Markov
  property, `B < −1 < 0 ≤ M s` on `[s, T]`, so no `t ∈ [s, T]` is a record time.
- BP (pp. 183–187) obtains the lower bound `1/2` for the zero set from this one through Lévy's
  theorem that `M − B` is a Markov process with the transition kernels of `|B|` (BP Theorem 6.9.5,
  p. 182); that step is not taken here (Scope).

*Needs:* (H); StochasticCalculus 6.2 (`brownian_reflection`); FractalGeometry 3.1
(`measure_le_mul_hausdorffMeasure`); Mathlib `StieltjesFunction.measure`,
`StieltjesFunction.measure_Ioc`, `StieltjesFunction.measure_Icc`, `Measure.comap`,
`IsPreBrownianReal.eval_zero_ae_eq_zero`, `IsPreBrownianReal.hasLaw_eval`,
`le_dimH_of_hausdorffMeasure_ne_zero`.

### Examples

On `[0, 1]` with `m = 10`, the expected number of the `1024` dyadic intervals in which `B` vanishes
is at most `1 + (2/π) Σ_{j=1}^{1023} j^(−1/2) = 40.8…`, against `2^(m/2) = 32` and `3 · 32 = 96`:
the count grows like the square root of the number of intervals.

### Dependencies

StochasticCalculus 6.2 and 6.3; FractalGeometry 2.1, 2.2, 2.4 and 3.1; Mathlib's Brownian
motion.

## Scope and ownership

This roadmap owns: the uniform upper bound and McKean's dimension doubling for Brownian motion
in a finite-dimensional inner-product space (2.1, 2.2); the dimension of the range (2.3); the
dimension of the Brownian graph (3.1); the zero-hitting probability in a window and its bound at
every level (4.1, 4.2); the upper bound for level sets (4.3); the lower bound for record times
(4.4).

Already owned elsewhere and therefore not targets:

- Mathlib owns Brownian motion (`IsPreBrownianReal`, `IsBrownianReal`) with Gaussian increments,
  the weak Markov property (`IsPreBrownianReal.indepFun_shift`), shifts, symmetry and scaling,
  the standard Gaussian measure on an inner-product space, the Hausdorff dimension with
  `HolderOnWith.dimH_image_le`, and covering numbers.
- Tau Ceti owns the chi distribution as the law of the norm of a standard Gaussian vector and its
  real moments (`TauCeti.Probability.stdGaussian_map_norm`,
  `TauCeti.Probability.integrable_rpow_chiMeasure_iff`,
  `TauCeti.Probability.integral_rpow_chiMeasure`), from which (G) derives the negative moments
  that 2.2 uses.
- StochasticCalculus owns Lévy's uniform modulus (6.3, `brownian_exact_uniform_modulus`), the
  reflection principle (6.2), the strong Markov property (6.1), the local time and the Tanaka
  formula (6.6), and the predicate `IsBrownianVector` (6.4), copied here. Its §1.1 constructs a
  Brownian motion with Hölder paths of every exponent below `1/2` in prose; (H) derives the
  property for every `IsBrownianReal` from its 6.3 statement. YoungIntegrationAndRoughPaths 7.2
  contains Hölder exponents in `(1/3, 1/2)` inside its rough-path lift.
- FractalGeometry owns the box-counting dimensions (copied), `dimH_le_lowerBoxDim` (2.2), the mass
  distribution principle (3.1), Frostman's lemma for compact sets (3.2) and the energy criterion
  (3.3); it lists random fractals and Brownian paths among the topics outside it.
  ProjectionsSlicesAndKakeya owns Riesz capacity and the capacitary dimension of compact sets
  (1.1, 1.2), which 2.2 consumes.

Not treated here:

- The lower bound `dimH {t | B t = 0} ≥ 1/2`, hence the equality `1/2` (BP Theorem 6.10.6). BP
  transfers it from the record times through Lévy's identity in law of `M − B` and `|B|` as
  processes (BP Theorem 6.9.5 and Proposition 6.9.6, whose proof is an outline), and the transfer
  needs a measurable event of paths carrying the dimension statement. A pathwise route through
  StochasticCalculus 6.6 (`|B| = β + L` with `β` the Tanaka integral, `L` the local time at `0`,
  then Skorokhod's reflection to identify the zero set with the record times of `−β`) needs `β` to
  be Brownian; StochasticCalculus states no bracket of an Itô integral and states the Skorokhod
  maps in prose only, so that route rests on statements that do not exist as Lean statements.
- The upper bound for record times, the perfectness and uncountability of the zero set (BP
  Theorem 6.10.1, which uses the strong Markov property at first zeros after rational times), and
  level sets uniform in the level.
- Kaufman's uniform dimension doubling for `d ≥ 2` (stated as BP Theorem 6.4.5, p. 172; proved as
  BP Theorem 7.1.5, p. 200, for `d ≥ 3`, with `d = 2` left as Exercise 7.1), the vanishing of the
  two-dimensional measure of planar Brownian paths (BP Theorem 6.8.2), exact Hausdorff measure
  functions, McKean's theorem for Borel or analytic time sets (which needs Frostman's lemma beyond
  compact sets, a statement no roadmap on main makes; google-deepmind's formal-papers proves it for
  analytic subsets of Euclidean space, `exists_frostmanMeasure_of_analyticSet` in
  `PaperLib/MeasureTheory/Geometric/FrostmanLemma.lean`, and formal-papers-2023 proves McKean's
  theorem for Borel time sets, see Prior formalization), packing dimension, and fractional
  Brownian motion.

Prior formalization. Two collections of google-deepmind (Apache-2.0) prove, without `sorry`,
dimensions of Brownian sets; neither is a dependency of Tau Ceti, so the statements below remain
targets here.
formal-papers-2023 (commit `757f8f12`), in its formalisation of Kern and Pleschberger
(arXiv:2312.13800), proves in `arxiv/2312.13800/Papers/arxiv_2312_13800/MainResults.lean` the
theorem `cor_dim_range_stable_ennreal`: for an isotropic `α`-stable Lévy process `X` with values
in `EuclideanSpace ℝ (Fin d)` (its predicate `IsIsotropicStableLevyProcess`) and every Borel
`T ⊆ [0, ∞)`, almost surely `dimH X(T) = min (α dimH T) d`. At `α = 2` this is McKean's theorem
(2.2) for Borel rather than closed time sets and without the condition `2 dimH T ≤ d`; it is
stated for that predicate on `EuclideanSpace ℝ (Fin d)`, into which formal-papers turns
independent Brownian coordinates (`IsIndepBrownian.isIsotropicStableLevyProcess`, which needs
every path continuous and started at `0`, and
`IsIndepBrownian.exists_isIsotropicStableLevyProcess_modification`, in
`PaperLib/Probability/LevyProcess/IsotropicStable/Basic.lean`), whereas 2.2 is stated for
`IsBrownianVector` coordinates in an orthonormal basis of an inner-product space. For `d ≥ 2` the
same theorem gives dimension `2` for one fixed time set with nonempty interior; 2.3 asks for all
such sets outside one null set. formal-papers (commit `73c76b4b`) proves, in
`PaperLib/Probability/StochasticProcess/FractionalGraph.lean`,
`dimH_euclideanGraphSet_brownian_fin_one_ae`: for `IsBrownianReal B P` and fixed `0 ≤ a < b`,
almost surely the graph of `B` over `[a, b]`, in `EuclideanSpace ℝ (Fin 2)`, has Hausdorff
dimension `3/2`. 3.1 asks for every time set with nonempty interior outside one null set, in
`ℝ × ℝ`, and adds both box dimensions `3/2` over bounded sets. The same file proves
`IsFractionalBrownianMotion.ae_memHolderOn_Icc` (almost surely, Hölder of every exponent below the
Hurst index on every `[0, T]`), whose Brownian case is (H) for positive exponents. In
`PaperLib/Probability/BrownianMotion/ArcsineLaws/LastZero.lean`,
`IsBrownianReal.hasLaw_brownianLastZero_of_pos` gives the arcsine law of the last zero before `θ`
for `IsBrownianReal W P` with measurable coordinates; with that hypothesis 4.1 follows from it at
`θ = a + ε`, since a continuous path vanishes in `[a, a + ε]` exactly when that last zero is at
least `a`, and `(2/π) arccos √(a/(a + ε)) = (2/π) arctan √(ε/a)`; 4.1 is stated without it. Apart
from these, no Lean statement of a Hausdorff or box dimension of a Brownian set was found in
Mathlib, Tau Ceti, the other roadmaps of this repository, or the public collections atlas-lean,
LeanPool, cslib-frontier, physlib, math-proof/lemma, formal-conjectures, lean-CA, lean-CKMA and
lean-NASC. Hölder continuity of Brownian paths, the content of (H), is proved in three
of them: atlas-lean (facebookresearch, commit `f99a5a5dc`),
`MathlibExt/Probability/BrownianHolder.lean`, `IsBrownianReal.ae_holderOnWith` (for each exponent
below `1/2` and each horizon, almost every path of an `IsBrownianReal` process is Hölder on
`[0, T]`, by Kolmogorov's criterion); lean-CKMA (Bastiaan Braams, commit `a3d5c53`),
`CKMA/Probability/BrownianTheory/HolderPath.lean`, `exists_continuous_holder_modification` (an
everywhere continuous, measurable modification of a pre-Brownian process, almost surely Hölder of
every exponent below `1/2` on every `[0, T]`, which also covers (V) for scalar processes); and
LeanPool (commit `c948577d`), `LeanPool/KLS/BrownianMotion/Gaussian/BrownianMotion.lean`,
`IsPreBrownianReal.memHolder_mk` (local Hölder continuity of the continuous modification, by Rémy
Degenne). (H) is derived here from StochasticCalculus 6.3 so that the routes rest on statements of
this repository. formal-papers also proves, in
`PaperLib/MeasureTheory/Geometric/GraphDimension/HolderOscillation.lean`,
the theorem upperBoxDim_graphOn_Icc_le_of_holderOnWith: the graph of a function Hölder of exponent
`σ ∈ (0, 1]` on `[a, b]` has upper box dimension at most `2 − σ` (with its own `upperBoxDim`); the
covering count in 3.1's route is that statement for the Brownian path, written out because the
roadmap does not depend on that collection, and no target on graphs of general Hölder functions is
stated here. Sascha Troscheit's lean-fractal-geometry (commit
`2f3f258`) contains, in `BrownianImages/`, a sorry-free formalisation of his paper on distinguishing
time sets and measures from their planar Brownian images (correlation profiles, Minkowski
reconstruction of the occupation measure); it states no Hausdorff dimension of a Brownian range,
graph, level set or record set. Its `BrownianImages/JointMeasurability.lean` proves, as
`IsPlanarBrownian.exists_jointlyMeasurable`, the jointly measurable version of (V) for planar
Brownian motion. Rémy Degenne's brownian-motion project (the development behind Mathlib's Brownian
motion) and Scott Armstrong's MarkovProcess contain Brownian motion, continuity and hitting-time
material but no dimension statement on Brownian paths.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/BrownianMotion/Basic.lean`: `IsBrownianReal B P` (extends
  `IsPreBrownianReal B P`, field `cont : ∀ᵐ ω ∂P, Continuous (B · ω)`);
  `IsPreBrownianReal.aemeasurable`, `IsPreBrownianReal.hasLaw_eval`
  (`HasLaw (B t) (gaussianReal 0 t) P`), `IsPreBrownianReal.hasLaw_sub`
  (`HasLaw (B s − B t) (gaussianReal 0 (nndist s t)) P`), `IsPreBrownianReal.eval_zero_ae_eq_zero`,
  `IsPreBrownianReal.indepFun_shift` (the path `t ↦ B (t₀ + t) − B t₀` is independent of
  `(B t)_{t ≤ t₀}`), `IsBrownianReal.shift`, `IsBrownianReal.neg`.
- `Mathlib/Probability/HasLaw.lean`: `HasLaw.isProbabilityMeasure`.
- `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`: `stdGaussian E`
  (finite-dimensional real inner-product space), `stdGaussian_eq_map_pi_orthonormalBasis`.
  `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `gaussianReal`,
  `gaussianReal_of_var_ne_zero` (density `gaussianPDF` for nonzero variance).
- `integrable_map_measure`, `hasFiniteIntegral_iff_ofReal` (nonnegative `f`:
  `HasFiniteIntegral f μ ↔ ∫⁻ ofReal (f a) ∂μ < ∞`), `ENNReal.ofReal_rpow_of_pos`,
  `withDensity_absolutelyContinuous`, `lintegral_congr_ae`.
  `Mathlib/Analysis/SpecialFunctions/PolarCoord.lean`: `lintegral_comp_polarCoord_symm`.
  `Real.arctan_inv_of_pos`.
- `Mathlib/Topology/MetricSpace/HausdorffDimension.lean`: `HolderOnWith.dimH_image_le`
  (`dimH (f '' s) ≤ dimH s / r`, `0 < r`), `dimH_iUnion` (countable index), `dimH_mono`,
  `Isometry.dimH_image`, `Real.dimH_of_nonempty_interior`; `isometry_subtype_coe`;
  `le_dimH_of_hausdorffMeasure_ne_zero`.
- `Mathlib/Topology/MetricSpace/CoveringNumbers.lean`: `Metric.coveringNumber`,
  `Metric.coveringNumber_subset_le` (`A ⊆ B → N(ε, A) ≤ N(ε/2, B)`), `Metric.coveringNumber_anti`,
  `Metric.coveringNumber_two_mul_le_externalCoveringNumber`.
- Measure theory: `exists_measurable_superset_of_null`, `measurable_of_tendsto_metrizable`,
  `measurable_uncurry_of_continuous_of_measurable`, `lintegral_lintegral_swap` (a.e.-measurable
  integrand for the product of s-finite measures), `lintegral_tsum`, `ae_lt_top`,
  `Measure.le_map_apply` (`μ (f ⁻¹' s) ≤ μ.map f s` for a.e.-measurable `f`, any `s`),
  `Measure.prod_apply_symm`, `Measure.comap`, `iIndepFun.comp`,
  `indepFun_iff_map_prod_eq_prod_map_map` (finite measure), `StieltjesFunction.measure`,
  `StieltjesFunction.measure_Ioc`, `StieltjesFunction.measure_Icc`, `HolderOnWith.mono`,
  `intermediate_value_Icc`.

### From Tau Ceti

- `TauCeti/Probability/Distributions/Chi/Gaussian.lean`: `TauCeti.Probability.stdGaussian_map_norm
  (E)` (`E` a finite-dimensional real inner-product space with Borel σ-algebra):
  `(stdGaussian E).map (fun x ↦ ‖x‖) = chiMeasure (Module.finrank ℝ E) 1`. Used in (G).
- `TauCeti/Probability/Distributions/Chi/Moments.lean`:
  `TauCeti.Probability.integrable_rpow_chiMeasure_iff (hk : 0 < k) (hs : 0 < s) (q : ℝ)`:
  `Integrable (fun x : ℝ ↦ x ^ q) (chiMeasure k s) ↔ -k < q`; and
  `TauCeti.Probability.integral_rpow_chiMeasure (hk : 0 < k) (hs : 0 < s) (hq : -k < q)`:
  `∫ x, x ^ q ∂chiMeasure k s = s ^ q * 2 ^ (q / 2) * Γ((k + q) / 2) / Γ(k / 2)`. Used in (G).
- `TauCeti/Probability/Distributions/Chi/Basic.lean`: `TauCeti.Probability.chiMeasure_eq_withDensity
  (hk : 0 < k) (hs : 0 < s)`: `chiMeasure k s` is Lebesgue measure with the chi density. Used in
  (G).

Tau Ceti's Brownian files (filtered Brownian motion, Girsanov, the exponential martingale,
geometric Brownian motion) contain no statement on path geometry and are not used.

### From TauCetiRoadmap.StochasticCalculus

- §6.4, `IsBrownianVector {d : ℕ} (P : Measure Ω) (B : Fin d → ℝ≥0 → Ω → ℝ)`: every coordinate
  `IsBrownianReal`, coordinate paths `iIndepFun` (copied in 1.1).
- §6.3, `brownian_exact_uniform_modulus (P) [IsProbabilityMeasure P] (B) (hB : IsBrownianReal B P)
  (T : ℝ≥0) (hT : 0 < T)`: almost surely, as `h → 0⁺`, the supremum of `|B t − B s|` over
  `s, t ≤ T` with `dist s t ≤ h`, divided by `√(2 h log(1/h))`, tends to `1`. Used in (H).
- §6.2, `brownian_reflection (P) [IsProbabilityMeasure P] (B) (hB : IsBrownianReal B P) (t : ℝ≥0)
  (a : ℝ) (ha : 0 < a)`: `P {ω | ∃ s ≤ t, a ≤ B s ω} = 2 * P {ω | a ≤ B t ω}`. Used in 4.1 and 4.4.

### From TauCetiRoadmap.FractalGeometry

- §2.1, `upperBoxDim`, `lowerBoxDim` on a `PseudoEMetricSpace` (copied in 1.1).
- §2.1, the fact `lowerBoxDim A ≤ upperBoxDim A` listed under the definitions. Used in (M).
- §2.2, `dimH_le_lowerBoxDim (A : Set X)` on an `EMetricSpace`: `dimH A ≤ lowerBoxDim A`.
- §2.4, the fact that both box-counting dimensions are monotone in the set. Used in (M).
- §3.1, `measure_le_mul_hausdorffMeasure (μ) (hs : 0 ≤ s) (hC : C ≠ 0) (hε : 0 < ε)
  (h : ∀ x ∈ E, ∀ r, 0 < r → r ≤ ε → μ (closedBall x r) ≤ C * ENNReal.ofReal r ^ s)`:
  `μ E ≤ C * μH[s] E`, on a Borel metric space. Used in 4.4.
- §3.3, `hausdorffMeasure_eq_top_of_energy_ne_top (μ) (hA : μ A ≠ 0) (hs : 0 < s)
  (h : ∫⁻ x, ∫⁻ y, edist x y ^ (-s) ∂μ ∂μ ≠ ∞)`: `μH[s] A = ∞`, on a Borel metric space. Used in
  2.2 and 3.1.

### From TauCetiRoadmap.ProjectionsSlicesAndKakeya

- §1.1, `capacity s A`: the supremum, over probability measures `μ` with `μ Aᶜ = 0`, of the inverse
  `s`-energy.
- §1.2, `dimH_eq_iSup_capacity (hK : IsCompact K)` in a finite-dimensional real normed space with
  Borel σ-algebra: `dimH K = ⨆ (s : ℝ) (_ : capacity s K ≠ 0), ENNReal.ofReal s`. Used in 2.2 with
  `K ⊆ ℝ`.

## References

- Christopher J. Bishop and Yuval Peres, *Fractals in Probability and Analysis*, draft of
  1 December 2015,
  [book1Dec15.pdf](https://www.math.stonybrook.edu/~bishop/classes/math324.F15/book1Dec15.pdf):
  Lemma 5.1.2, pp. 136–137; Corollaries 6.4.1–6.4.2, p. 171; Theorem 6.4.3 with both parts of
  its proof, pp. 172–174; Theorem 6.4.5, p. 172; Theorem 6.4.6, p. 173; Lemmas 6.10.3–6.10.5
  and Theorem 6.10.6, pp. 184–187; Theorem 7.1.2, p. 199; Theorem 7.1.5, p. 200.
