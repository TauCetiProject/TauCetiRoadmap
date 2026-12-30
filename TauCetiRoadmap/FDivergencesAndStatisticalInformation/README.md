# Roadmap: f-divergences, statistical information and Rényi divergences

**Summary.** This roadmap builds the theory of the divergences that compare two finite measures `μ`
and `ν` on an arbitrary measurable space, from the point of view of statistics: how well can a test
tell the two apart? The `f`-divergence of a convex function `f` with `f(1) = 0` is
`D_f(μ, ν) = ∫ f(dμ/dν) dν + f'(∞) μ_s(X)`, where `μ_s` is the part of `μ` singular to `ν` and
`f'(∞)` is the slope of `f` at infinity. No absolute continuity is assumed. The function `f` may
take the value `∞`, and all values are in `[0, ∞]`. Total variation, the Kullback–Leibler
divergence, the Hellinger divergences of every order and the Jensen–Shannon divergence are
`f`-divergences, and each Rényi divergence is a function of a Hellinger divergence. The statistical
information (DeGroot) of `μ` and `ν` for a prior on two hypotheses is what an observation is worth
in the test between them: the least error probability without the observation minus the least error
probability with it.

Headline theorems:

- *Data processing and approximation.* A Markov kernel does not increase an `f`-divergence, with no
  hypothesis on the measurable spaces; `D_f(μ, ν)` is jointly convex, vanishes only when `μ = ν` if
  `f` is strictly convex near `1`, and is the supremum of its values on the finite sub-σ-algebras.
- *Every `f`-divergence is an average of statistical informations* (Liese–Vajda). For finite
  measures of the same mass, `D_f(μ, ν) = ∫ I_y(μ, ν) γ_f(dy)`, where `I_y` is the statistical
  information for the prior weights `(1, y)` and `γ_f` is the curvature measure of `f`, the second
  derivative of `f` in the sense of Stieltjes measures.
- *Lower bounds on Bayes risks.* In an estimation problem with a loss in `[0, 1]`, the
  `f`-divergence between the Bernoulli laws whose parameters are the Bayes risks of two experiments
  is at most the `f`-divergence between the two joint laws of the parameter and the observation.
  Fano's inequality for an arbitrary loss follows, with the mutual information of the parameter and
  the observation.
- *The Rényi divergence of order `a ∈ (0, 1)` as a minimum.* For probability measures,
  `(1 − a) D_a(P ‖ Q) = min_R {a KL(R ‖ P) + (1 − a) KL(R ‖ Q)}`, attained at the normalized
  geometric mean of `P` and `Q` when they are not mutually singular.
- *Chain rule and countable products.* For finite measures, Markov kernels on arbitrary spaces and
  every order `a > 0`, the Rényi divergence of two joint laws is the divergence of the first
  marginals plus a conditional divergence averaged under the geometric mean of the marginals. For
  `a > 0` the divergence of countable products of probability measures is the sum of the
  divergences.
- *Chernoff's divergence.* `min_R max(KL(R ‖ P), KL(R ‖ Q)) = sup_{0 ≤ a ≤ 1} (1 − a) D_a(P ‖ Q)`.
- *Mutual information.* The mutual information of a pair is the Kullback–Leibler divergence from its
  law to the product of the marginals; for a fair or biased bit and an observation it is the
  Jensen–Shannon divergence of the two conditional laws.

**Existing Lean code.** Almost all of this roadmap is already formalized in the Lean library
[Statlib](https://github.com/stat-lib/statlib) (Apache 2.0), with the definitions specified here.
**Take code from it.** The files listed in this roadmap may be copied and adapted without asking.
Credit them in a `## Provenance` section of the module docstring. The section [Implementation
provenance: Statlib](#implementation-provenance-statlib) lists the files for every section, with
their authors, and gives the attribution to use.

[RenyiDivergenceAndPrivacy](../RenyiDivergenceAndPrivacy/README.md) defines the Hellinger integral
and the Rényi divergence of every order `a ≥ 0` (order `1` is the Kullback–Leibler divergence, order
`0` is `−log Q(p > 0)`), with monotonicity in the order, data processing and finite products; this
roadmap starts from its definition.
[MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md) owns the
Hellinger distance and the chi-squared divergence of probability measures and the minimax method
built on them; both are Hellinger divergences here.
[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) owns statistical
experiments, tests and the comparison of experiments.

Layer 1 studies divergence functions: slope at infinity, conjugation, and the curvature measure.
Layer 2 defines `f`-divergences and proves their general theory. Layer 3 treats the Bayesian test
between two measures, the statistical information, the integral representation and the lower bounds
on Bayes risks. Layer 4 specializes to total variation, Kullback–Leibler, Hellinger and
Jensen–Shannon. Layer 5 proves the variational formula, the chain rule and the countable products of
Rényi divergences, and treats Chernoff's divergence. Layer 6 treats mutual information.

## Conventions

- **Measures.** `μ` and `ν` are measures on a measurable space `X`. Definitions make sense for all
  measures. Theorems are stated for finite measures, whose masses need not be equal, unless they say
  "σ-finite" or "probability measures". Kernels are Mathlib's `ProbabilityTheory.Kernel`; `κ ∘ₘ μ`
  is the law of the output, `μ ⊗ₘ κ` the joint law. No hypothesis is made on measurable spaces
  unless stated; "under the countability hypothesis on `(X, Y)`" means
  `MeasurableSpace.CountableOrCountablyGenerated X Y`.
- **Values.** Divergences have values in `ℝ≥0∞`. A formula that involves negative terms is stated by
  moving them to the other side, or in `EReal`, or for `toReal` with the finiteness it needs.
- **Densities.** `dμ/dν` is Mathlib's `Measure.rnDeriv`, the density of the absolutely continuous
  part; `μ_s = μ.singularPart ν`.
- **Divergence functions are functions on `[0, ∞]`.** A divergence function is an element of
  `DivFunction` (§1.1): a convex continuous function `f : ℝ≥0∞ → ℝ≥0∞` with `f 1 = 0`. A convex
  `φ : ℝ → ℝ` on `(0, ∞)` with `φ(1) = 0` which takes negative values is first replaced by
  `φ(x) − c (x − 1)`, with `c` a slope of a supporting line at `1`. This is nonnegative, and for
  measures of the same mass it gives the same divergence. For the Kullback–Leibler divergence it
  turns `x log x` into `x log x + 1 − x`, as in Mathlib's `InformationTheory.klFun`.
- **Priors on two points.** The hypotheses are the points of `Bool`: `false` stands for `μ`, `true`
  for `ν`, so the experiment is Mathlib's `Kernel.boolKernel μ ν`. A prior is a finite measure on
  `Bool`, not necessarily a probability: `boolMeasure a b` has mass `a` at `false` and `b` at `true`
  (§3.1).
- **Bernoulli laws.** `Ber p`, for `p` in the unit interval, is Mathlib's `Ber(true, false, p)`, the
  law on `Bool` with mass `p` at `true`. The binary Kullback–Leibler divergence is Tau Ceti's
  `klBin`.
- **Total variation** is Mathlib's `etvDist μ ν`, the total mass of `|μ − ν|`, and its real version
  `tvDist μ ν`. For probability measures it lies in `[0, 2]`; the statistical "TV" is
  `tvDist μ ν / 2`.
- **Hellinger divergences** are normalized so that order `1/2` is `∫ (√p − √q)²`, Tau Ceti's
  `sqHellinger`, with values in `[0, 2]` for probability measures. No second squared Hellinger
  distance is defined. (Statlib's `sqHellinger` is half of it, with values in `[0, 1]`: adapt the
  constants when copying.)
- **Rényi divergence** is the `renyiDiv` of RenyiDivergenceAndPrivacy §1.2, defined for all finite
  measures through their normalizations. Orders are written `a`; `renyiDiv 1 μ ν` is the
  Kullback–Leibler divergence of the normalized measures.
- **Logarithms** are natural.
- **Names.** The names in this README are those of Statlib, except where a Tau Ceti or Mathlib
  declaration already exists, which is then used, and except `statInfo`, `statInfoFun` and
  `statInfoDivFun`, which are renamed `deGrootInfo`, `deGrootInfoFun` and `deGrootInfoDivFun`, also
  inside the names of theorems. Statlib's names `klBerReal`, `eintegral` and `sqHellinger`
  correspond to Tau Ceti's `klBin`, `erealIntegral` and (up to the factor `2`) `sqHellinger`.

## Layer 1: divergence functions

### 1.1 Divergence functions

A *divergence function* is a function `f : ℝ≥0∞ → ℝ≥0∞` with `f 1 = 0`, convex over `ℝ≥0` on `ℝ≥0∞`
and continuous (`DivFunction`, a structure with a coercion to functions).

**Targets.**

1. *Module structure.* Divergence functions form an `ℝ≥0`-module for the pointwise operations.
2. *Shape.* `f` is antitone on `[0, 1]` and monotone on `[1, ∞]`. Its effective domain `{f ≠ ∞}` is
   an interval with end points `xmin f = sInf {x | f x ≠ ∞} < 1 < xmax f = sSup {x | f x ≠ ∞}`.
3. *The real function.* `f.realFun x = (f (ENNReal.ofReal x)).toReal` is convex on the interior of
   the effective domain, and continuous there. `f.rightDeriv` is its right derivative. `f` lies
   above its supporting lines, and is the supremum of its supporting lines at rational points.
4. *Extension by continuity.* An equality or inequality between two divergence functions on `(0, ∞)`
   holds on `[0, ∞]`.
5. *Jensen's inequality.* For a probability measure `μ` and an a.e. measurable `g : X → ℝ≥0∞` with
   `∫⁻ g dμ ≠ ∞`, `f (∫⁻ g dμ) ≤ ∫⁻ f ∘ g dμ` (`DivFunction.map_lintegral_le`), and the version with
   averages for a finite nonzero measure (`DivFunction.map_laverage_le`).
6. *Zeros.* If `f` is strictly convex on a neighbourhood of `1`, then `f x = 0 ↔ x = 1`.
7. *Construction from a real function.* For `φ : ℝ → ℝ` convex on `(0, ∞)` with `φ 1 = 0`,
   `DivFunction.ofReal φ` is `ENNReal.ofReal ∘ φ` on `(0, ∞)`, extended to `0` and `∞` by its
   limits. For nonnegative `φ` its real function is `φ` on `(0, ∞)`, and for an absolutely
   continuous pair the lower integral of `ofReal φ` along the density is finite exactly when `φ`
   along the density is integrable, and is then its Bochner integral.

*Route.* Target 5: `f` is the supremum of its supporting lines at rational points (target 3), each
of which passes under the integral sign.

*Needs:* Mathlib `ConvexOn`, `ConvexOn.monotoneOn_derivWithin`, `ENNReal.ofReal`, `lintegral`.

**Checks.**
- `x ↦ |1 − x|`, `x ↦ x log x + 1 − x` and `x ↦ (x − 1)²` are divergence functions; so is the
  function equal to `max(0, x − 1) / (2 − x)` on `[0, 2)` and to `∞` on `[2, ∞]`, whose `xmax` is
  `2`.
- `ofReal` truncates negative values: `ofReal (x log x)` vanishes on `(0, 1]`, so it is not the
  Kullback–Leibler function `x log x + 1 − x`, whose value at `1/2` is `0.1534`.
- Without continuity the class would contain the indicator (with value `1`) of `{0}`, for which
  target 4 fails.

### 1.2 The slope at infinity and the mixture function

`f.derivAtTop = limsup_{y → ∞} f y / y`, an element of `ℝ≥0∞`, written `f'(∞)`.

**Targets.**

1. *It is a limit*, also of `f y / (y − c)` for every `c ≠ ∞` (`tendsto_div_nhdsLT_top`), and of the
   right derivative of `f`. It is additive, homogeneous and monotone in `f`. For `ofReal φ` it is
   the slope at infinity of `φ`, truncated at `0`.
2. *Subadditivity.* `f x ≤ f y + f'(∞) (x − y)` for `y ≤ x` (`le_add_derivAtTop`), so
   `f (x + y) ≤ f x + f'(∞) y`. In particular `f'(∞) = ∞` if `f x = ∞` for some real `x ≥ 1`, and
   `f'(∞) = 0` only if `f` vanishes on `[1, ∞]`.
3. *The mixture function.* `f.mixtureFun p = (1 − p) f (p / (1 − p))` for `p < 1`, and `f'(∞)` for
   `p ≥ 1`. It is continuous on `ℝ≥0∞`, with `mixtureFun 0 = f 0` and `mixtureFun (1/2) = 0`.

*Needs:* §1.1; Mathlib `Filter.limsup`.

**Checks.**
- `f'(∞) = 1` for `|1 − x|`, `∞` for `x log x + 1 − x`, and `1` for `(√x − 1)²`.
- The mixture function of `|1 − x|` is `|1 − 2p|` on `[0, 1]`.

### 1.3 Conjugation and affine substitution

- *The conjugate* `f.conj` is `x ↦ x f(1/x)` on `(0, ∞)`, `f'(∞)` at `0`, and `∞ · f 0` at `∞`. It
  is a divergence function, `f.conj.conj = f`, `f.conj'(∞) = f 0`, and
  `f.conj.mixtureFun p = f.mixtureFun (1 − p)` for `p ∈ [0, 1]`.
- *Affine substitution.* For `a, b ≥ 0` with `a + b = 1`, `f.compAffine a b : x ↦ f (a x + b)` is a
  divergence function with slope `a f'(∞)` at infinity.

*Route.* Convexity of the conjugate: `x f(1/x)` is the perspective of `f`. Continuity at `0` and `∞`
is §1.2 target 1.

*Needs:* §§1.1–1.2.

**Checks.**
- `|1 − x|` and `(√x − 1)²` are their own conjugates. The conjugate of `x log x + 1 − x` is
  `x − 1 − log x`.

### 1.4 Stieltjes measures of extended-real functions

The right derivative of a divergence function can be `−∞` below its effective domain and `+∞` above
it. Its Stieltjes measure is defined for such functions here.

**Targets.** Let `F : ℝ → EReal` be monotone and right-continuous (`ERealStieltjes`).

1. *The measure.* There is a Borel measure `F.measure` on `ℝ` with
   `F.measure (Ioc a b) = (F b − F a).toENNReal` for all `a`, `b`. The masses of the other intervals
   and of points are the corresponding limits; for instance
   `F.measure (Ioo a b) = (F(b−) − F a).toENNReal`, and the mass of a point is `∞` if `F` jumps
   there by `∞`.
2. *Regions of infinite value.* `F.measure` does not charge `{F = ⊥}` nor
   `{x | F y = ⊤ for some y < x}`.
3. *Linearity.* `(c • F).measure = c • F.measure` for `c : ℝ≥0`. The sum `F + G` is defined as
   `−(−F − G)`, which is `⊤` where one of the two is `⊤`, so that it is right-continuous. Then
   `(F + G).measure` is the restriction of `F.measure + G.measure` to
   `{x | (F + G) x ≠ ⊥ and (F + G) y ≠ ⊤ for every y < x}`.
4. *Real case.* For real-valued `F` it is Mathlib's `StieltjesFunction.measure`.

*Route.* The construction of Mathlib's `StieltjesFunction`: the outer measure of the length function
`Ioc a b ↦ (F b − F a).toENNReal`.

*Needs:* Mathlib `StieltjesFunction`, `MeasureTheory.OuterMeasure.ofFunction`, `EReal.toENNReal`.

**Checks.**
- `F = ⊥` on `(−∞, 0)`, `F = log` on `(0, ∞)` with `F 0 = ⊥`: the measure is `dx / x` on `(0, ∞)`,
  with infinite mass on every `(0, ε)` and no atom at `0`.
- `F = ⊥` on `(−∞, 0)`, `F = 0` on `[0, 1)` and `F = ⊤` on `[1, ∞)`: the measure is
  `∞ • δ₀ + ∞ • δ₁`.

### 1.5 The curvature measure

The right derivative of `f`, set to `−∞` at `x < 0`, is a function as in §1.4. The *curvature
measure* `γ_f` is the image of its Stieltjes measure in `ℝ≥0∞` (`DivFunction.curvatureMeasure`), and
`curvatureMeasureReal` is the same measure on `ℝ`.

**Targets.**

1. *Values.* `γ_f (Ioc a b)` is the increment of the right derivative for `0 ≤ a ≤ b < ∞`; it is
   additive and homogeneous in `f` on the interior of the effective domain. If `f` is `C²` on
   `(0, ∞)`, then `γ_f` is `f''(x) dx` there.
2. *Taylor's formula at `1`* (`taylor_one_right`, `taylor_one_left`). With `f'(1)` the right
   derivative at `1`, which is nonnegative, for `1 ≤ b < ∞`,
   `f b = f'(1) (b − 1) + ∫⁻_{(1, b]} (b − x) γ_f(dx)`, and for `b ≤ 1`,
   `f b + f'(1) (1 − b) = ∫⁻_{(b, 1]} (x − b) γ_f(dx)`.

*Route.* Target 2: Fubini for `∫∫ 1{x < t ≤ b} γ_f(dx) dt`, and the fundamental theorem for the
convex real function on the effective domain; outside it both sides are `∞`.

*Needs:* §§1.1–1.2, §1.4; Mathlib `StieltjesFunction`, `lintegral_lintegral_swap`.

**Checks.**
- For `|1 − x|`: `γ_f = 2 δ₁` on `(0, ∞)`, since the right derivative jumps from `−1` to `1`.
- For `x log x + 1 − x`: `γ_f = dx / x` on `(0, ∞)`. For `(x − 1)²`: `2 dx`.
- Taylor's formula for `|1 − x|` at `b = 3`: `f'(1) (b − 1) = 2` and the integral over `(1, 3]` is
  `0`; at `b = 0`: `f 0 + f'(1) = 1 + 1 = 2`, the integral of `x` over `(0, 1]` against `2 δ₁`. The
  half-open intervals matter: the atom at `1` is counted on the left and not on the right.

## Layer 2: f-divergences

### 2.1 Definition and values

`fDiv f μ ν = ∫⁻ f (dμ/dν) dν + f'(∞) · μ_s(X)`.

**Targets.**

1. *One integral.* For σ-finite measures, `fDiv f μ ν = ∫⁻ f.mixtureFun (dμ/d(μ + ν)) d(μ + ν)`
   (`fDiv_eq_lintegral_mixtureFun`).
2. *Extreme cases.* `fDiv f μ μ = 0`; `fDiv f 0 ν = f 0 · ν(X)`; `fDiv f μ 0 = f'(∞) · μ(X)`; for
   mutually singular measures the value is `f 0 · ν(X) + f'(∞) · μ(X)`, and this is an upper bound
   for all finite measures.
3. *Finiteness.* For finite measures the divergence is finite if and only if `∫⁻ f (dμ/dν) dν < ∞`
   and (`f'(∞) ≠ ∞` or `μ ≪ ν`).
4. *Linearity in `f`*: `fDiv (f + g) = fDiv f + fDiv g` and `fDiv (c • f) = c · fDiv f` for
   `c : ℝ≥0`; `fDiv 0 = 0`.
5. *Homogeneity*: `fDiv f (c • μ) (c • ν) = c · fDiv f μ ν`. *Restriction*: `fDiv f μ ν` is the sum
   of the divergences of the restrictions to a measurable set and to its complement.
6. *Measurable embeddings* preserve `f`-divergences.

*Needs:* §§1.1–1.2; Mathlib `Measure.rnDeriv`, `Measure.singularPart`,
`Measure.haveLebesgueDecomposition_add`.

**Checks.**
- `μ = Ber (1/2)`, `ν = Ber (1/4)` and `f = |1 − x|`:
  `fDiv f μ ν = 1/4 · |1 − 2| + 3/4 · |1 − 2/3| = 1/2`.
- `δ₀` and `δ₁` with `f = |1 − x|`: the value is `2`. Without the singular term it would be `1`.
- `μ = 2 • δ₀`, `ν = δ₀` and `f = x log x + 1 − x`: the value is `2 log 2 − 1 = 0.3863`, not `0`.

### 2.2 Lower bounds, positivity and comparison of functions

**Targets.** For finite measures:

1. *Bound by the masses.* `ν(X) · f (μ(X) / ν(X)) ≤ fDiv f μ ν` (`le_fDiv`).
2. *Positivity.* If `f` is strictly convex on a neighbourhood of `1`, `fDiv f μ ν = 0 ↔ μ = ν`
   (`fDiv_eq_zero_iff`).
3. *Monotonicity in `f`.* If `f ≤ c g` on `(0, ∞)`, then `fDiv f μ ν ≤ c · fDiv g μ ν`, for
   `c : ℝ≥0`.
4. *Comparison of second derivatives* (`fDiv_ofReal_le_of_deriv2_le`). Let `φ`, `ψ` be convex and
   twice differentiable on `(0, ∞)` with `φ(1) = ψ(1) = 0`, `φ'(1) = c ψ'(1)` and `φ'' ≤ c ψ''` on
   `(0, ∞)`, where `c : ℝ≥0`. Then `fDiv (ofReal φ) μ ν ≤ c · fDiv (ofReal ψ) μ ν`.

*Route.* Target 1: Jensen (§1.1) for `ν` normalized, and `f x + f'(∞) y ≥ f (x + y)` (§1.2). Target
4: `c ψ − φ` is convex with a critical zero at `1`, so it is nonnegative.

*Needs:* §§1.1–1.2, §2.1; Mathlib `convexOn_of_deriv2_nonneg`.

**Checks.**
- Target 2 needs strict convexity at `1`: for `f x = max(0, 3x − 4)` and `μ = Ber (1/2)`,
  `ν = Ber (0.45)`, the density is at most `10/9 < 4/3`, so the divergence is `0` although `μ ≠ ν`.
- Target 1 with `f = x log x + 1 − x`, `μ = 2 • δ₀`, `ν = δ₀` is an equality.

### 2.3 Data processing

**Targets.** For finite `μ`, `ν`:

1. *Measurable maps*: `fDiv f (μ.map g) (ν.map g) ≤ fDiv f μ ν` (`fDiv_map_le`), with equality if
   `g` has a measurable left inverse. *Sub-σ-algebras*:
   `fDiv f (μ.trim hm) (ν.trim hm) ≤ fDiv f μ ν`, and the left side is
   `∫⁻ f.mixtureFun (E[dμ/d(μ + ν) | m]) d(μ + ν)`, with the conditional expectation for `μ + ν`.
   *Events*: the divergence between the laws of the indicator of an event is at most the divergence.
2. *Kernels*: `fDiv f (κ ∘ₘ μ) (κ ∘ₘ ν) ≤ fDiv f μ ν` for a Markov kernel `κ`
   (`fDiv_comp_right_le`), with equality if a Markov kernel `η` has `η ∘ₖ κ = Kernel.id`.
3. *Joint laws*: `fDiv f (μ ⊗ₘ κ) (ν ⊗ₘ κ) = fDiv f μ ν` for a Markov kernel `κ`; the marginals of
   two joint laws have a smaller divergence than the joint laws;
   `fDiv f (μ.prod ξ) (ν.prod ξ) = ξ(Y) · fDiv f μ ν` for a finite measure `ξ`.
4. *The likelihood ratio is sufficient*: restricting both measures to the σ-algebra generated by
   `dμ/d(μ + ν)` does not change the divergence.

*Route.* Conditional Jensen for `[0, ∞]`-valued functions (`DivFunction.map_condLExp_le`), applied
to the mixture function through §2.1 target 1, gives sub-σ-algebras; maps are the σ-algebras
`comap g`; kernels are the second projection of `μ ⊗ₘ κ`, whose density with respect to `ν ⊗ₘ κ` is
`(dμ/dν) ∘ fst`. No disintegration is used, so no hypothesis on the spaces is needed.

*Needs:* §§1.1–1.2, §2.1; Mathlib `MeasureTheory.condLExp`,
`ProbabilityTheory.rnDeriv_measure_compProd_left`, `Measure.snd_compProd`.

**Checks.**
- The kernel that sends everything to one point gives `fDiv f δ δ = 0` for probability measures, and
  `ν(X) f (μ(X)/ν(X))` in general: this is §2.2 target 1.
- `μ = (1/2, 1/2, 0)`, `ν = (1/4, 1/4, 1/2)` on three points: merging the first two, on which the
  likelihood ratio is constant, preserves every `f`-divergence.

### 2.4 Symmetry, mixtures and joint convexity

**Targets.** For finite measures and `a, b ≥ 0`:

1. *Exchange*: `fDiv f.conj μ ν = fDiv f ν μ` (`fDiv_conj`).
2. *Mixtures*: for `a + b = 1`, `fDiv f (a • μ + b • ν) ν = fDiv (f.compAffine a b) μ ν`, and
   `fDiv f μ (a • μ + b • ν)` and `fDiv f ν (a • μ + b • ν)` are the `f`-divergences of `μ` and `ν`
   for `x ↦ (a x + b) f (x / (a x + b))` and `x ↦ (a x + b) f (1 / (a x + b))`.
3. *Subadditivity*: `fDiv f (μ₀ + μ₁) (ν₀ + ν₁) ≤ fDiv f μ₀ ν₀ + fDiv f μ₁ ν₁`.
4. *Joint convexity*:
   `fDiv f (a • μ₀ + b • μ₁) (a • ν₀ + b • ν₁) ≤ a · fDiv f μ₀ ν₀ + b · fDiv f μ₁ ν₁`.

*Route.* Target 1 from §2.1 target 1 and `f.conj.mixtureFun p = f.mixtureFun (1 − p)`. Target 3:
data processing for the projection from `Bool × X`.

*Needs:* §1.3, §2.1, §2.3.

**Checks.**
- With `f = x log x + 1 − x`: `fDiv f (Ber (1/2)) (Ber (1/4)) = 0.14384` and
  `fDiv f.conj (Ber (1/2)) (Ber (1/4)) = 0.13081 = KL(Ber (1/4) ‖ Ber (1/2))`.

### 2.5 Approximation by finite σ-algebras

**Targets.** For finite `μ`, `ν`:

1. *Filtrations.* If `(ℱ_n)` is a filtration indexed by `ℕ` with supremum `m`, the divergences of
   the restrictions to `ℱ_n` converge to the divergence of the restrictions to `m`, finite or not.
   The same holds for measurable maps `g_n` whose σ-algebras increase to the whole σ-algebra.
2. *One sequence for all `f`.* There is a filtration of finite σ-algebras, depending on `μ` and `ν`
   only, along which `fDiv f` of the restrictions converges to `fDiv f μ ν` for every divergence
   function `f` (`exists_tendsto_fDiv_trim`).
3. `fDiv f μ ν` is the supremum of the divergences of the restrictions to the finite sub-σ-algebras
   (`fDiv_eq_iSup_fDiv_trim`).

*Route.* Target 1: the densities of the restrictions converge by Lévy's upward theorem; the mixture
function is continuous, and Fatou's lemma and data processing give the limit. Target 2: dyadic
partitions according to the value of `dμ/d(μ + ν)`, by §2.3 target 4.

*Needs:* §1.2, §2.1, §2.3; Mathlib `MeasureTheory.tendsto_ae_condExp`,
`ProbabilityTheory.partitionFiltration`.

**Checks.**
- For two laws on `ℕ` with masses `(p_k)`, `(q_k)`, all positive, the finite partitions
  `{0}, …, {n}, {k > n}` give partial sums plus one term for the tail, and target 1 is the
  convergence of the series `Σ q_k f(p_k / q_k)`.

### 2.6 Conditional f-divergences

`condFDiv f κ η μ = fDiv f (μ ⊗ₘ κ) (μ ⊗ₘ η)`, for kernels `κ`, `η : Kernel X Y`. This definition
makes sense without any hypothesis on the spaces; the integral of `fDiv f (κ x) (η x)` needs its
integrand to be measurable.

**Targets.** For finite kernels, under the countability hypothesis on `(X, Y)`:

1. *Measurability.* `x ↦ fDiv f (κ x) (η x)` is measurable (`measurable_fDiv`).
2. *Integral formula.* `condFDiv f κ η μ = ∫⁻ fDiv f (κ x) (η x) dμ(x)` for σ-finite `μ`
   (`condFDiv_eq_lintegral`), with the characterization of finiteness.

Without that hypothesis:

3. *Convexity.* `fDiv f (κ ∘ₘ μ) (η ∘ₘ μ) ≤ condFDiv f κ η μ`.
4. *Iteration.* The conditional divergence for `μ ⊗ₘ ξ` is an iterated conditional divergence
   (`condFDiv_measure_compProd`).

*Route.* Singular parts and densities of composition-products: `(μ ⊗ₘ κ)` has density
`(x, y) ↦ (dκ x/dη x)(y)` and singular part `μ ⊗ₘ (κ_s)` with respect to `μ ⊗ₘ η`.

*Needs:* §2.1, §2.3; Mathlib `ProbabilityTheory.Kernel.rnDeriv`,
`ProbabilityTheory.Kernel.singularPart`, `Measure.lintegral_compProd`.

**Checks.**
- For constant kernels `κ = const P`, `η = const Q`, the conditional divergence is
  `μ(X) · fDiv f P Q`.

### 2.7 Bernoulli laws

Write `d_f(p, q) = fDiv f (Ber p) (Ber q)` for `p, q ∈ [0, 1]`.

**Targets.**

1. *Formula.* `d_f(p, q) = q f(p/q) + (1 − q) f((1 − p)/(1 − q))` for `q ∉ {0, 1}`;
   `d_f(p, 0) = f'(∞) p + f(1 − p)` and `d_f(p, 1) = f(p) + f'(∞) (1 − p)`. The value does not
   depend on the two points, if a measurable set separates them.
2. *Shape.* `(p, q) ↦ d_f(p, q)` is jointly convex. For fixed `q`, `p ↦ d_f(p, q)` is antitone on
   `[0, q]` and monotone on `[q, 1]`; for fixed `p`, `q ↦ d_f(p, q)` is antitone on `[0, p]` and
   monotone on `[p, 1]`. For `q ∉ {0, 1}` it is continuous in `p`, and for every `q` it is
   continuous at every `p ≠ q`.
3. *Means of `[0, 1]`-valued functions.* If `g : X → [0, 1]` is measurable with means `p` under `μ`
   and `q` under `ν`, for probability measures `μ`, `ν`, then `d_f(p, q) ≤ fDiv f μ ν`
   (`fDiv_bernoulliMeasure_le_of_integral_comp_eq`); likewise for a Markov kernel into `[0, 1]`.

*Route.* Target 3: data processing for the kernel `x ↦ Ber (g x)`.

*Needs:* §2.1, §§2.3–2.4; Mathlib `ProbabilityTheory.bernoulliMeasure`; Tau Ceti
`klDiv_bernoulliMeasure`.

**Checks.**
- For `f = x log x + 1 − x` and `q ∈ (0, 1)`, `d_f(p, q)` is `ENNReal.ofReal (klBin p q)`;
  `d_f(1/2, 1/4) = 0.14384`.
- At `q = 0` and `f = x log x + 1 − x`, `d_f(0, 0) = 0` and `d_f(p, 0) = ∞` for `p > 0`:
  `p ↦ d_f(p, 0)` is not continuous at `p = q = 0`, as target 2 says.
- `X = [0, 1]`, `g = id`, `μ = δ_{1/2}`, `ν` uniform: both means are `1/2`, and
  `0 = d_f(1/2, 1/2) ≤ fDiv f μ ν`.

### 2.8 The best constant between two f-divergences

*Theorem* (Sason–Verdú, Theorem 1). Let `f`, `g` be divergence functions. For all measures `μ`, `ν`,
`fDiv f μ ν / fDiv g μ ν ≤ sup_{t ∉ {0, 1, ∞}} f t / g t`, with quotients in `ℝ≥0∞`
(`fDiv_div_fDiv_le_iSup_div`). If `X` has a measurable set `E` with `E` and its complement nonempty,
and the real function of `g` is differentiable at `1`, the supremum of the left side over pairs of
probability measures equals the right side (`iSup_fDiv_div_fDiv_eq_iSup_div`).

*Route.* Two-point laws `μ = (tε, 1 − tε)`, `ν = (ε, 1 − ε)` with `ε → 0`:
`D_f = ε f(t) + (1 − ε) f(1 − ε(t − 1)/(1 − ε)) ≥ ε f(t)`, and the second term of `D_g / ε` tends to
`(1 − t) g'(1) = 0`, since `g` has a minimum at `1`.

*Needs:* §1.2, §2.1, §2.2, §2.7.

**Checks.**
- `f = x log x + 1 − x`, `g = (x − 1)²`: the ratio tends to `1` at `0`, is `1/2` at `t → 1` and
  decreases, so the supremum is `1`, giving `KL ≤ χ²`. On `Ber (1/2)`, `Ber (1/4)`: `0.14384 ≤ 1/3`.
- Differentiability is needed: with `g = |1 − x|` and `f = max(0, x − 1)` the supremum on the right
  is `1`, but for probability measures `fDiv f = fDiv g / 2`.

## Layer 3: testing and statistical information

### 3.1 The 0–1 loss and Bayes risks

Risks are Mathlib's: `avgRisk ℓ P κ π`, `bayesRisk ℓ P π` and `riskIncrease ℓ P π`, the difference
between the Bayes risk without observation and the Bayes risk with it.

**Targets.**

1. *Measures on `Bool`.* `boolMeasure a b = a • δ_false + b • δ_true`; every measure on `Bool` is of
   this form; integrals, restrictions, scaling, densities, and the law `boolMeasure (μ Eᶜ) (μ E)` of
   the indicator of an event. It is a finite, or a probability, measure under the evident conditions
   on `a` and `b`.
2. *The 0–1 loss.* `zeroOneLoss θ z` is `0` if `θ = z` and `1` otherwise. For a loss with values in
   `{0, 1}` the average risk is the probability of `{ℓ = 1}` under the joint law of the parameter
   and the action.
3. *The maximum a posteriori estimator.* Let `Θ` be a countable standard Borel space, nonempty,
   `P : Kernel Θ X` a finite kernel and `π` a finite measure on `Θ`. Then an estimator maximizing
   `z ↦ π{z} · dP_z/d(P ∘ₘ π)` exists, it is a Bayes estimator for the 0–1 loss, and
   `bayesRisk zeroOneLoss P π = (P ∘ₘ π)(X) − ∫⁻ sup_z π{z} (dP_z/d(P ∘ₘ π)) d(P ∘ₘ π)`.
4. *Bayes risk from densities.* If a problem has an argmin estimator (Mathlib `HasArgminEstimator`)
   and `Θ` is countable, or the countability hypothesis on `(Θ, X)` holds and `P θ ≪ P ∘ₘ π` for
   almost every `θ`, then
   `bayesRisk ℓ P π = ∫⁻ inf_y ∫⁻ (dP_θ/d(P ∘ₘ π))(x) ℓ(θ, y) dπ(θ) d(P ∘ₘ π)(x)`.
5. *Garbling.* For a Markov kernel `η`, `riskIncrease ℓ P π` is `riskIncrease ℓ (η ∘ₖ P) π` plus the
   increase of the Bayes risk from `P` to `η ∘ₖ P`.

*Route.* Target 3: the posterior of a singleton is `π{z} · dP_z/d(P ∘ₘ π)` almost everywhere
(Bayes), and Mathlib's `IsArgminEstimator.isBayesEstimator`.

*Needs:* Mathlib `bayesRisk`, `riskIncrease`, `IsArgminEstimator`, `HasArgminEstimator`,
`ProbabilityTheory.posterior`.

**Checks.**
- Three equiprobable hypotheses and no information (`P` constant): the Bayes risk is `2/3`.
- `Θ = Bool`, uniform prior, `P = boolKernel (Ber (1/2)) (Ber (1/4))`: the Bayes risk is
  `1 − max(1/4, 1/8) − max(1/4, 3/8) = 3/8`.

### 3.2 The Bayes risk of the test between two measures

`bayesBinaryRisk μ ν π = bayesRisk zeroOneLoss (boolKernel μ ν) π`, for a measure `π` on `Bool`.

**Targets.** For finite `μ`, `ν`, `π`, with `a = π{false}` and `b = π{true}`:

1. *Formulas.* The Bayes risk is `inf_κ (a (κ ∘ₘ μ){true} + b (κ ∘ₘ ν){false})` over Markov kernels
   `κ : Kernel X Bool`; `inf_E (a μ(E) + b ν(Eᶜ))` over measurable sets; and
   `∫⁻ min(a dμ/dν, b) dν`. The test that answers `true` where `a dμ/dξ ≤ b dν/dξ`,
   `ξ = a • μ + b • ν`, attains it (`binaryArgminEstimator`).
2. *Weights.* It is the Bayes risk of `a • μ` and `b • ν` for the prior `boolMeasure 1 1`, is
   homogeneous in `π`, and is unchanged by exchanging `μ` and `ν` together with the two weights.
3. *Bounds.* It is at most `min(a μ(X), b ν(X))`. For `a, b > 0` it is `0` if and only if `μ` and
   `ν` are mutually singular. For `μ = ν` it is `min(a, b) μ(X)`.
4. *Data processing.* It does not decrease under a Markov kernel applied to both measures.

*Needs:* §3.1; Mathlib `Kernel.boolKernel`.

**Checks.**
- `μ = Ber (1/2)`, `ν = Ber (1/4)`: for the weights `(1, 1)` the risk is
  `min(1/2, 1/4) + min(1/2, 3/4) = 3/4`; for the weights `(1, 3)` it is
  `min(1/2, 3/4) + min(1/2, 9/4) = 1`, the risk of the test that always answers `true`.
- For probability measures and weights `(1, 1)` it is Tau Ceti's
  `iInf_kernel_test_eq_one_sub_tvDist`.

### 3.3 The statistical information

`deGrootInfo μ ν π = riskIncrease zeroOneLoss (boolKernel μ ν) π`: what the observation is worth for
the prior `π` (DeGroot 1962).

**Targets.** For finite `μ`, `ν`, `π`, with weights `(a, b)` as in §3.2:

1. *Formula.* `deGrootInfo μ ν π = min(a μ(X), b ν(X)) − bayesBinaryRisk μ ν π`. It is `0` if `μ`,
   `ν` or `π` is `0` or if `μ = ν`; it is at most `min(a μ(X), b ν(X))` and finite; it depends on
   `a • μ` and `b • ν` only, is homogeneous in `π`, and is symmetric under the exchange of `false`
   and `true`.
2. *Data processing*: `deGrootInfo (κ ∘ₘ μ) (κ ∘ₘ ν) π ≤ deGrootInfo μ ν π` for a Markov kernel `κ`
   (`deGrootInfo_comp_le`).
3. *Events.* `deGrootInfo μ ν π` is the supremum over measurable `E` of `b ν(E) − a μ(E)`, minus the
   positive part of `b ν(X) − a μ(X)`. If `μ(X) ≤ ν(X)`, then
   `deGrootInfo μ ν (boolMeasure 1 1) = sup_E (μ(E) − ν(E))`.
4. *Integrals.* If `a μ(X) ≤ b ν(X)`, it is `∫⁻ (a dμ/dν − b)⁺ dν + a μ_s(X)`; if `a μ(X) ≥ b ν(X)`,
   it is `∫⁻ (b − a dμ/dν)⁺ dν`; and
   `2 · deGrootInfo = ∫ |a dμ/dξ − b dν/dξ| dξ − |a μ(X) − b ν(X)|` for `ξ = a • μ + b • ν`, as real
   numbers.

*Route.* Target 2 is Mathlib's `riskIncrease_comp_le` for the kernel `boolKernel μ ν`: it checks the
definition, and gives the inequality a name.

*Needs:* §§3.1–3.2; Mathlib `riskIncrease_eq_iInf_sub'`, `riskIncrease_comp_le`.

**Checks.**
- `μ = Ber (1/2)`, `ν = Ber (1/4)`: the statistical information is `1 − 3/4 = 1/4` for the weights
  `(1, 1)`, `1/8` for `(1, 3/2)`, and `0` for `(1, 3)`: an observation can be worthless although
  `μ ≠ ν`.
- For the uniform prior probability `(1/2, 1/2)` it is `1/2 − 3/8 = 1/8`: homogeneity.

### 3.4 The hockey-stick functions

`deGrootInfoFun β γ x = max(0, γ − β x)` if `γ ≤ β`, and `max(0, β x − γ)` otherwise, for real `β`,
`γ`; and `deGrootInfoDivFun β γ` is its divergence function (§1.1 target 7).

**Targets.**

1. *Regularity.* `deGrootInfoFun β γ` is convex and continuous, vanishes at `1`, and is jointly
   measurable in `(β, γ, x)`. The values of its right derivative and of its slope at infinity, for
   `β, γ ≥ 0`: the slope is `0` if `γ ≤ β` and `β` if `γ > β`.
2. *Curvature.* For `β, γ ≥ 0`, `β > 0`, the curvature measure of `deGrootInfoDivFun β γ` is
   `β δ_{γ/β}` on `(0, ∞)`, and has an atom of infinite mass at `0` on `[0, ∞]`.
3. *Statistical information is an `f`-divergence.* For finite `μ`, `ν` of the same mass and a finite
   prior `π`, `deGrootInfo μ ν π = fDiv (deGrootInfoDivFun π{false} π{true}) μ ν`
   (`deGrootInfo_eq_fDiv`). For different masses the two differ by the explicit term
   `|β μ(X) − γ ν(X)|` or `0`, according to the signs of `β − γ` and `β μ(X) − γ ν(X)`
   (`toReal_fDiv_deGrootInfoDivFun_eq_deGrootInfo_of_nonneg`).

*Needs:* §§1.1–1.2, §§1.4–1.5, §2.1, §3.3.

**Checks.**
- For probability measures and `y ≥ 1`, `fDiv (deGrootInfoDivFun 1 y) μ ν = sup_E (μ(E) − y ν(E))`,
  the hockey-stick divergence of differential privacy: `1/8` for `Ber (1/2)`, `Ber (1/4)` at
  `y = 3/2`.
- `2 · deGrootInfoFun 1 1 x` is `2 max(0, 1 − x)`, not `|1 − x|`; the two give the same divergence
  for equal masses only.

### 3.5 Every f-divergence is an average of statistical informations

**Targets.** Let `f` be a divergence function with right derivative `f'(1)` at `1` and curvature
measure `γ_f`.

1. *Pointwise.* If `f` is finite on `[0, ∞)`, `f t = f'(1) (t − 1) + ∫ deGrootInfoFun 1 y t γ_f(dy)`
   for `t > 0` (`realFun_eq_integral_deGrootInfoFun`), and a corresponding identity for the slopes
   at infinity.
2. *Finite measures.*
   `fDiv f μ ν + f'(1) ν(X) = ∫⁻ fDiv (deGrootInfoDivFun 1 y) μ ν γ_f(dy) + f'(1) μ(X)`
   (`fDiv_add_eq_lintegral_fDiv_deGrootInfoDivFun_add`).
3. *Liese–Vajda.* For finite measures with `μ(X) = ν(X)`,
   `fDiv f μ ν = ∫⁻ deGrootInfo μ ν (boolMeasure 1 y) γ_f(dy)` (`fDiv_eq_lintegral_deGrootInfo`). In
   terms of prior probabilities, `fDiv f μ ν = ∫⁻ deGrootInfo μ ν (boolMeasure p (1 − p)) Γ_f(dp)`,
   where `Γ_f` is the image of `(1 + y) γ_f(dy)` by `y ↦ 1/(1 + y)`
   (`fDiv_eq_lintegral_deGrootInfo_prior`).

*Route.* Target 1 is Taylor's formula (§1.5): `deGrootInfoFun 1 y t` is `(t − y)⁺` for `y > 1` and
`(y − t)⁺` for `y ≤ 1`. Then Tonelli.

*Needs:* §1.5, §2.1, §§3.3–3.4.

**Checks.**
- Total variation: `γ_f = 2 δ₁` on `(0, ∞)`, so
  `etvDist μ ν = 2 · deGrootInfo μ ν (boolMeasure 1 1)` for equal masses.
- Kullback–Leibler: `γ_f = dy/y`. For `Ber (1/2)`, `Ber (1/4)`, the statistical information for
  `(1, y)` is `0` outside `[2/3, 2]`, `3y/4 − 1/2` on `[2/3, 1]` and `1/2 − y/4` on `[1, 2]`; the
  integral against `dy/y` is `(1/4 − ½ log(3/2)) + (½ log 2 − 1/4) = ½ log(4/3) = 0.14384`, the
  Kullback–Leibler divergence.
- The masses must agree in target 3: for `μ = 2 • δ₀`, `ν = δ₀`, every statistical information is
  `0` and the Kullback–Leibler divergence is `2 log 2 − 1`.

### 3.6 Lower bounds on Bayes risks

**Targets.** Let `Θ`, `X`, `Y` be measurable spaces, `ℓ : Θ → Y → ℝ≥0∞` a measurable loss with
`ℓ ≤ 1`, `P`, `Q : Kernel Θ X` Markov kernels and `π`, `ξ` probability measures on `Θ`. Write
`R(Q, π)` for the Bayes risk.

1. `d_f(R(Q, π), R(P, ξ)) ≤ fDiv f (π ⊗ₘ Q) (ξ ⊗ₘ P)` (`fDiv_bernoulliMeasure_bayesRisk_le`), and
   the same for the average risks of any estimator.
2. For the Kullback–Leibler divergence, with `klBin`: `ENNReal.ofReal (klBin (R(Q, π)) (R(P, ξ))) ≤
   KL(π ⊗ₘ Q ‖ ξ ⊗ₘ P) = KL(π ‖ ξ) + KL(π ⊗ₘ Q ‖ π ⊗ₘ P)`, and the forms for the test between two
   measures (§3.2), in particular against the uninformative experiment `boolKernel ζ ζ`.

*Route.* §2.7 target 3 for the loss of an estimator, as a function on `Θ × Y`, then data processing.
A Bayes estimator need not exist: use estimators whose risk tends to the Bayes risk, and the
continuity of `p ↦ d_f(p, q)` away from `q`.

*Sources.* Gerchinovitz–Ménard–Stoltz, Corollary 2, for the reduction of a function with values in
`[0, 1]` to Bernoulli laws. Chen–Guntuboyina–Zhang, Lemma 3.3, for target 1 when the loss has values
in `{0, 1}`, the priors are equal and `P` is constant.

*Needs:* §2.3, §2.4, §2.7, §3.1, §3.2; Tau Ceti `klBin`, `klDiv_bernoulliMeasure`; Mathlib
`InformationTheory.klDiv_compProd_eq_add`.

**Checks.**
- `Θ = Bool`, the uniform prior and `Q = boolKernel (Ber (1/2)) (Ber (1/4))`, `P = boolKernel ζ ζ`
  with `ζ = Ber (3/8)`: `R(Q) = 3/8`, `R(P) = 1/2`, and `klBin (3/8) (1/2) = 0.03158 ≤ 0.03382`, the
  value of the right side.
- The loss must be bounded by `1`: with a loss `2 · 1{θ ≠ z}` the Bayes risks are `3/4` and `1`, and
  `klBin (3/4) 1` would be `∞` as a divergence.

## Layer 4: the classical divergences

### 4.1 Total variation

**Targets.** For finite measures:

1. *Three formulas.* `etvDist μ ν = fDiv |1 − x| μ ν` (`fDiv_tvDivFun`);
   `tvDist μ ν = 2 (deGrootInfo μ ν (boolMeasure 1 1)).toReal + |μ(X) − ν(X)|`; and
   `bayesBinaryRisk μ ν (boolMeasure 1 1) = (μ(X) + ν(X) − etvDist μ ν) / 2`.
2. *Data processing* for Markov kernels, measurable maps and events.
3. *Any dominating measure.* For σ-finite `ζ` with `μ, ν ≪ ζ`,
   `tvDist μ ν = ∫ |dμ/dζ − dν/dζ| dζ = μ(X) + ν(X) − 2 ∫ min(dμ/dζ, dν/dζ) dζ`.
4. *Suprema.* `etvDist μ ν = sup_E (μ(E) − ν(E))⁺ + sup_E (ν(E) − μ(E))⁺`, which is
   `2 sup_E (μ(E) − ν(E))` for equal masses; and `tvDist μ ν` is the supremum of `∫ g dμ − ∫ g dν`
   over measurable `g` with `|g| ≤ 1`.

*Route.* Target 4: a Hahn decomposition of `μ − ν`.

*Needs:* §2.1, §2.3, §3.2, §3.3; Mathlib `etvDist`, `tvDist`,
`tvDist_eq_integral_abs_rnDeriv_add_singularPart`, `Measure.toSignedMeasure`.

**Checks.**
- `etvDist (Ber (1/2)) (Ber (1/4)) = 1/2`, twice the statistical information `1/4` of §3.3.
- `μ = 2 • δ₀`, `ν = δ₀`: the statistical information is `0` and `tvDist = 1`, the difference of the
  masses.

### 4.2 The Kullback–Leibler divergence as an f-divergence, and conditionally

`klDiv` is Mathlib's; its convexity, tensorization and variational formulas are in Tau Ceti.
`condKL κ η μ = klDiv (μ ⊗ₘ κ) (μ ⊗ₘ η)`, for kernels `κ`, `η`.

**Targets.**

1. *Identification.* `klDiv μ ν = fDiv klDivFun μ ν` for finite measures, with `klDivFun` the
   divergence function of `klFun`; its slope at infinity is `∞`, it is strictly convex, and its
   conjugate is `x − 1 − log x`.
2. *Conditional divergence.* For finite `μ`, finite kernels and the countability hypothesis,
   `condKL κ η μ = ∫⁻ klDiv (κ x) (η x) dμ(x)`, with the characterization of finiteness.
3. *Chain rules.* On arbitrary spaces, for finite measures and Markov kernels,
   `klDiv (μ ⊗ₘ κ) (ν ⊗ₘ η) = klDiv μ ν + condKL κ η μ`; and
   `condKL (κ₁ ⊗ₖ κ₂) (η₁ ⊗ₖ η₂) μ = condKL κ₁ η₁ μ + condKL κ₂ η₂ (μ ⊗ₘ κ₁)`. With `X` standard
   Borel and nonempty and `κ†μ` the posterior,
   `klDiv (μ ⊗ₘ κ) (ν ⊗ₘ η) = klDiv (κ ∘ₘ μ) (η ∘ₘ ν) + condKL (κ†μ) (η†ν) (κ ∘ₘ μ)`
   (`klDiv_compProd_eq_add_condKL_posterior`).
4. *Chain rule for an event* `s`: `klDiv μ ν` is the divergence of the laws of the indicator of `s`,
   plus `μ(s) klDiv μ[|s] ν[|s] + μ(sᶜ) klDiv μ[|sᶜ] ν[|sᶜ]` (`klDiv_eq_klDiv_boolMeasure_add_add`).
5. *Mixtures over two points.* For a finite measure `ρ` on `Bool` and finite `μ`, `ν`, `ξ`,
   `klDiv (ρ ⊗ₘ boolKernel μ ν) (ρ.prod ξ) = ρ{false} klDiv μ ξ + ρ{true} klDiv ν ξ`, and the same
   with the arguments of `klDiv` exchanged.

*Needs:* §2.1, §2.6; Mathlib `InformationTheory.klDiv`, `InformationTheory.klDiv_compProd_eq_add`,
`ProbabilityTheory.posterior`; Tau Ceti `TauCeti.InformationTheory.KullbackLeibler.ChainRule`.

**Checks.**
- For `f = x log x` without the correction `1 − x`, target 1 fails for unequal masses: Mathlib's
  `klDiv (2 • δ₀) δ₀` is `2 log 2 − 1`, not `2 log 2`.
- Target 4 for `Ber (1/2)`, `Ber (1/4)` and the event `{true}`: the conditional laws are Dirac
  masses, and the divergence is that of the indicator.

### 4.3 The Hellinger divergences

`hellingerFun a x = (x^a − 1 − a (x − 1)) / (a − 1)` for `a > 0`, `a ≠ 1`, and `x log x + 1 − x` for
`a = 1`; `hellingerDiv a = fDiv (hellingerDivFun a)`, and `0` for `a ≤ 0`.

**Targets.**

1. *The functions.* `hellingerFun a` is convex and nonnegative, vanishes at `1` with its derivative,
   and has second derivative `a x^(a−2)`. The value at `0` is `1`; the slope at infinity is
   `a/(1 − a)` for `a < 1` and `∞` for `a ≥ 1`. The conjugate of `hellingerDivFun a` is
   `a/(1 − a) · hellingerDivFun (1 − a)` for `0 < a < 1`.
2. *Special orders.* `hellingerDiv 1 = klDiv` for finite measures; for probability measures
   `hellingerDiv (1/2) μ ν` is `ENNReal.ofReal (sqHellinger μ ν)` and
   `hellingerDiv 2 μ ν = chiSqDiv μ ν`.
3. *The Hellinger integral.* For finite measures and `H = hellingerIntegral a μ ν`,
   `H + (1 − a) hellingerDiv a μ ν = (1 − a) ν(X) + a μ(X)` for `0 < a < 1`, and
   `H + (a − 1) ν(X) = a μ(X) + (a − 1) hellingerDiv a μ ν` for `a > 1`.
4. *Finiteness.* For `0 < a < 1` it is finite; for `a > 1` it is finite if and only if `μ ≪ ν` and
   `(dμ/dν)^a` is `ν`-integrable.
5. *Skew symmetry.* `(1 − a) hellingerDiv a μ ν = a hellingerDiv (1 − a) ν μ` for `0 < a < 1`.
6. *Scaling* of either measure, joint convexity and data processing (cases of §§2.3–2.4), and the
   conditional divergence `condHellingerDiv a κ η μ = hellingerDiv a (μ ⊗ₘ κ) (μ ⊗ₘ η)` with its
   integral formula (case of §2.6).

*Needs:* §1.1, §1.3, §§2.1–2.4, §2.6, §4.2; RenyiDivergenceAndPrivacy §1.1;
MathematicalStatisticsNonparametric §§1.1–1.2; Mathlib `Real.rpow`; Tau Ceti `hellingerIntegral`,
`sqHellinger`, `chiSqDiv`.

**Checks.**
- `Ber (1/2)`, `Ber (1/4)`: `hellingerDiv (1/2) = 0.06815`, `hellingerDiv 2 = 1/3`,
  `hellingerDiv (1/4) = 0.03333`; and target 5 reads
  `(3/4) · 0.033329 = (1/4) · 0.099987 = 0.024997`, with
  `hellingerDiv (3/4) (Ber (1/4)) (Ber (1/2)) = 0.099987`.
- `δ₀`, `δ₁`: `hellingerDiv (1/2) = 1 + 1 = 2`, and `hellingerDiv a = 1/(1 − a)` for `0 < a < 1`.

### 4.4 Total variation against Hellinger and general f-divergences

The comparisons of `sqHellinger`, `klDiv` and `tvDist` for probability measures are targets of
MathematicalStatisticsNonparametric §1.4 and are in Tau Ceti. This section has the statements for
finite measures and for other divergences. Write `h = hellingerDiv (1/2) μ ν` and `d = etvDist μ ν`.

**Targets.**

1. *Finite measures.* `h ≤ d`, and `d² ≤ h (2 μ(X) + 2 ν(X) − h)`.
2. *A Bretagnolle–Huber inequality for `f`-divergences.* For probability measures,
   `f(1 + d/2) + f(1 − d/2) ≤ fDiv f μ ν`, and the same with `f.conj` in place of `f` on the left.
   With the conjugate of the Kullback–Leibler function this is `−log(1 − (d/2)²) ≤ klDiv μ ν`.
3. *Order above one.* For probability measures and `a > 0`,
   `hellingerDiv (1 + a) μ ν ≥ ((1 − d/2)^(−a) − 2) / a`.

*Route.* Target 2: apply data processing to a set `E` with `μ(E) − ν(E) = d/2` and Jensen's
inequality for `f` along the two events.

*Needs:* §1.3, §§2.1–2.4, §§4.1–4.3; Mathlib `Real.inner_le_Lp_mul_Lq`.

**Checks.**
- `Ber (1/2)`, `Ber (1/4)`: `h = 0.0681 ≤ d = 1/2`, and `d² = 0.25 ≤ 0.0681 · 3.9319 = 0.2680`.
- Target 2 on the same pair, for Kullback–Leibler: `0.0632 ≤ 0.1438` with `f` and
  `−log(15/16) = 0.0645 ≤ 0.1438` with its conjugate.
- For `δ₀`, `δ₁`: `d = 2` and the bound of target 2 is `f 2 + f 0`, at most `f 0 + f'(∞)`.

### 4.5 The Jensen–Shannon divergence

`jensenShannon α μ ν = α klDiv μ ξ + (1 − α) klDiv ν ξ` with `ξ = α • μ + (1 − α) • ν`, for
`α : ℝ≥0`, `α ≤ 1` (Lin 1991).

**Targets.** For finite measures and `α ≤ 1`:

1. *It is an `f`-divergence*, for `α x log x − (α x + 1 − α) log(α x + 1 − α)`
   (`jensenShannon_eq_fDiv`), whose second derivative is `α (1 − α) / (x (α x + 1 − α))`.
2. *First properties.* `JS_α(μ, ν) = JS_{1−α}(ν, μ)`; it is `0` for `α ∈ {0, 1}`; for `0 < α < 1` it
   is finite, and is `0` if and only if `μ = ν`; data processing.
3. *Against Hellinger divergences* (Cheng–Hirche–Rouzé, Lemma 3.7 and Corollary 3.8, with
   `λ = 1 − β`, for probability measures and more generally for quantum states). For `0 < α < 1` and
   `0 < β < 1`,
   `JS_α(μ, ν) ≤ ((1 − α)^(1−β) α^β / (β^(1−β) (1 − β)^β)) · (1 − β) · hellingerDiv β μ ν`
   (`jensenShannon_le_hellingerDiv`). In particular `JS_α ≤ α hellingerDiv (1 − α)`,
   `JS_α ≤ α klDiv`, and `JS_α ≤ α^(1−β) hellingerDiv (1 − β)` for `0 ≤ β ≤ 1/2`.

*Route.* Target 1 from §2.4 target 2. Target 3 from §2.2 target 4: the ratio of second derivatives
is `α(1 − α) x^(1−β) / (β (α x + 1 − α))`, maximized by the weighted inequality of the means.

*Needs:* §§2.1–2.4, §§4.2–4.3; Mathlib `Real.geom_mean_le_arith_mean2_weighted`.

**Checks.**
- `δ₀`, `δ₁`: `JS_α` is the binary entropy of `α`, `log 2` at `α = 1/2` and `0.5623` at `α = 1/4`.
- `Ber (1/2)`, `Ber (1/4)`:
  `JS_{1/2} = 0.03382 ≤ ½ · hellingerDiv (1/2) = 0.03407 ≤ ½ KL = 0.07192`, and
  `JS_{1/4} = 0.02605`, which is `JS_{3/4}` of the exchanged pair.

## Layer 5: Rényi and Chernoff divergences

The definition of `renyiDiv`, its values at orders `0` and `1`, positivity, monotonicity in the
order, the limits at order `1`, data processing, finite products and the chain bound are targets of
RenyiDivergenceAndPrivacy.

### 5.1 The extended integral of a log-likelihood ratio

For `g : X → EReal`, Tau Ceti's `erealIntegral μ g = ∫⁻ g⁺ dμ − ∫⁻ g⁻ dμ`, in `EReal`. It is `−∞` as
soon as `∫⁻ g⁻ dμ = ∞`. This section completes its algebra. The statements follow Mathlib's draft
pull request #41549, which calls the same integral `∫ᵉ x, g x ∂μ`.

**Targets.**

1. *Any decomposition.* If `g = u − v` with `u`, `v : X → ℝ≥0∞` a.e. measurable and one of
   `∫⁻ u dμ`, `∫⁻ v dμ` finite, then the integral of `g` is `∫⁻ u dμ − ∫⁻ v dμ`.
2. *Linearity.* The integral of a sum, or of a difference, is the sum, or the difference, of the
   integrals when no indeterminate form `⊤ − ⊤` occurs, in the function almost everywhere and in the
   integrals; multiplication by a real constant.
3. *Order.* Strict monotonicity; Fatou's lemma for the limit superior of functions bounded above by
   one with finite positive integral.
4. *Integrable functions.* `EIntegrable g μ`: `g` is a.e. measurable and one of `∫⁻ g⁺ dμ`,
   `∫⁻ g⁻ dμ` is finite. The integral is additive in the measure, and for a measurable `g` and a
   finite kernel, the integral against `κ ∘ₘ μ` is the iterated integral when one of the two parts
   is finite.
5. *Likelihood ratios.* For finite `μ ≪ ν` the negative part of `log(dμ/dν)` has a finite integral
   under `μ`, and `klDiv μ ν + μ(X) = ∫ log(dμ/dν) dμ + ν(X)`, with the extended integral, finite or
   not.
6. *Scalars.* `ℝ≥0` and `ℝ≥0∞` act on `EReal` by multiplication, `c • x = c * x`, which gives a
   meaning to `ConvexOn ℝ≥0` and `ConcaveOn ℝ≥0` for functions with values in `EReal`. Mathlib has
   no such instances. For `ℝ≥0` this is a module structure.

*Needs:* Mathlib `EReal.toENNReal`, `MeasureTheory.llr`, `InformationTheory.klDiv`; Tau Ceti
`TauCeti.MeasureTheory.Integral.EReal.Basic`.

**Checks.**
- `g = 1/x` on `(0, 1)` and `g = −1/|x|` on `(−1, 0)`, for Lebesgue measure: the integral is `−∞`,
  not `0`.
- Target 6 is not a module structure for `ℝ≥0∞`: `∞ * (1 + (−1)) = 0`, but `∞ * 1 + ∞ * (−1) = ⊥`.
- `μ = Ber (1/2)`, `ν = δ_false`: `μ` is not absolutely continuous, and the log-likelihood ratio is
  not used. For `μ = δ_false`, `ν = Ber (1/2)` target 5 reads `log 2 + 1 = log 2 + 1`.

### 5.2 Rényi divergences and Hellinger divergences

**Targets.** For probability measures and `a > 0`, `a ≠ 1`:

1. *Formula.* `renyiDiv a μ ν` is `log(1 + (a − 1) hellingerDiv a μ ν) / (a − 1)`, with value `∞` if
   `hellingerDiv a μ ν = ∞`, or if `a < 1` and the logarithm is `−∞`. For finite nonzero measures,
   with `H` the Hellinger integral (§4.3 target 3) and `H ∉ {0, ∞}`,
   `renyiDiv a μ ν = (log H − a log μ(X) − (1 − a) log ν(X)) / (a − 1)`.
2. *Transfer.* For finite measures with the same masses, an inequality between Hellinger divergences
   of order `a` gives the same inequality between Rényi divergences of order `a`
   (`le_renyiDiv_of_le_hellingerDiv`).
3. *Order `1/2`.* `renyiDiv (1/2) μ ν = −2 log(1 − h/2)` with `h = hellingerDiv (1/2) μ ν`, and
   `h ≤ renyiDiv (1/2) μ ν`.
4. *Testing.* If `μ` and `ν` are not mutually singular, with `R = renyiDiv (1/2) μ ν` and `n : ℕ`,
   `½ exp(−n R) ≤ 1 − tvDist (μ^n) (ν^n) / 2 ≤ exp(−n R / 2)`, for the product measures on
   `Fin n → X`; the upper bound always holds.
5. *Bernoulli laws.*
   `renyiDiv a (Ber p) (Ber q) = log(p^a q^(1−a) + (1 − p)^a (1 − q)^(1−a)) / (a − 1)` for
   `0 < a < 1`, and `0` for order `0` and `p, q ∈ (0, 1)`.

*Needs:* §4.3, §4.4; RenyiDivergenceAndPrivacy §§1.1–1.3, §3.2; MathematicalStatisticsNonparametric
§1.4.

**Checks.**
- `Ber (1/2)`, `Ber (1/4)`: `R_{1/2} = 0.06934`, `h = 0.06815`, and at `n = 1`,
  `0.4665 ≤ 0.75 ≤ 0.9659`.
- For `a > 1` the argument `1 + (a − 1) hellingerDiv a μ ν` of the logarithm is at least `1`, which
  gives `renyiDiv a μ ν ≥ 0`; for `a < 1` it lies in `[0, 1]`.

### 5.3 The order zero and continuity in the order

**Targets.** For finite measures:

1. `renyiDiv a μ ν → renyiDiv 0 μ ν = −log(ν{dμ/dν > 0} / ν(X))` as `a` decreases to `0`
   (`tendsto_renyiDiv_nhdsGT_zero`).
2. `a ↦ renyiDiv a μ ν` is continuous on `[0, 1]`, and on `[0, b]` if `renyiDiv b μ ν ≠ ∞`, for
   `μ ≠ 0` (van Erven–Harremoës, Theorem 7).
3. `sup_{0 < a < 1} (1 − a) renyiDiv a μ ν = sup_{0 ≤ a ≤ 1} (1 − a) renyiDiv a μ ν`.

*Route.* Target 1: dominated convergence for `(dμ/dν)^a`, which tends to the indicator of
`{dμ/dν > 0}`. Target 2: Hölder's inequality makes `(1 − a) renyiDiv a` concave; at `1` use
RenyiDivergenceAndPrivacy §2.1.

*Needs:* §5.2; RenyiDivergenceAndPrivacy §1.2, §§2.1–2.2; Tau Ceti
`convexOn_log_toReal_hellingerIntegral`.

**Checks.**
- `P = Q(· | A)`: `renyiDiv a P Q = −log Q(A)` for every `a ≥ 0`, order `0` included.
- `μ = Ber (1/2)`, `ν = δ_false`: `renyiDiv a μ ν = a log 2 / (1 − a)` for `a < 1`, which tends to
  `0` at `0` and to `∞ = klDiv μ ν` at `1`.

### 5.4 The variational formula

`renyiMeasure a μ ν` is the measure with density `p^a q^(1−a) exp((1 − a) R)` with respect to
`μ + ν`, where `p`, `q` are the densities of `μ`, `ν` and `R = (renyiDiv a μ ν).toReal`: the
normalized geometric mean of `μ` and `ν`.

**Targets.**

1. *The measure.* For probability measures, `a > 0` and `renyiDiv a μ ν ≠ ∞`, it is a probability
   measure. It is `≪ μ` for `a > 0` and `≪ ν` for `a < 1`; its densities with respect to `μ` and to
   `ν`; `renyiMeasure 1 μ ν = μ`; scaling of `μ` and `ν` by `c`, `d ∈ (0, ∞)` multiplies it by
   `c^a d^(1−a)`.
2. *Compensation identity.* For probability measures `μ`, `ν`, `ξ` with `ξ ≪ μ`, `ξ ≪ ν` and
   `0 < a < 1`, `a klDiv ξ μ + (1 − a) klDiv ξ ν = klDiv ξ (renyiMeasure a μ ν) + (1 − a) renyiDiv a
   μ ν` (`mul_klDiv_add_mul_klDiv`).
3. *Variational formula* (van Erven–Harremoës, Theorem 30). For probability measures and
   `0 < a < 1`, `(1 − a) renyiDiv a μ ν = inf_ξ (a klDiv ξ μ + (1 − a) klDiv ξ ν)` over probability
   measures `ξ` (`mul_renyiDiv_eq_iInf_klDiv`), attained at `renyiMeasure a μ ν` if `μ` and `ν` are
   not mutually singular, where both divergences are finite.
4. *In terms of a prior.* `(1 − a) renyiDiv a μ ν = inf_ξ klDiv (π_a × ξ) (π_a ⊗ₘ boolKernel μ ν)`,
   with `π_a = boolMeasure a (1 − a)`.

*Route.* The identity `a log(dξ/dμ) + (1 − a) log(dξ/dν) = log(dξ/d(renyiMeasure)) + (1 − a) R`
holds `ξ`-almost everywhere; integrate it with §5.1, which allows infinite values.

*Needs:* §4.2, §5.1, §5.2; RenyiDivergenceAndPrivacy §§1.1–1.3.

**Checks.**
- `Ber (1/2)`, `Ber (1/4)`, `a = 1/2`: the Rényi measure is `Ber 0.36603`, and
  `½ KL(· ‖ Ber (1/2)) + ½ KL(· ‖ Ber (1/4)) = 0.034668 = ½ · 0.069336`.
- `δ₀`, `δ₁`: no `ξ` has both divergences finite, and both sides are `∞`.
- Gaussian laws `N(0, 1)`, `N(1, 1)`: the Rényi measure of order `a` is `N(1 − a, 1)`, and
  `a (1 − a)²/2 + (1 − a) a²/2 = a (1 − a)/2`, which is `(1 − a) · a/2`.

### 5.5 Conditional Rényi divergences and the chain rule

`condRenyiDiv a κ η μ = renyiDiv a (μ ⊗ₘ κ) (μ ⊗ₘ η)`.

**Targets.**

1. *First properties.* Values at orders `0` and `1`; invariance under scaling of `μ`;
   `renyiDiv a (κ ∘ₘ μ) (η ∘ₘ μ) ≤ condRenyiDiv a κ η μ`.
2. *Chain rule.* For finite measures `μ`, `ν`, Markov kernels `κ`, `η` and `a > 0`, on arbitrary
   measurable spaces, `renyiDiv a (μ ⊗ₘ κ) (ν ⊗ₘ η) = renyiDiv a μ ν + condRenyiDiv a κ η
   (renyiMeasure a μ ν)` (`renyiDiv_compProd_eq_add_condRenyiDiv`).
3. *Chain rule with posteriors.* For `X` standard Borel and nonempty and finite kernels, the left
   side is also `renyiDiv a (κ ∘ₘ μ) (η ∘ₘ ν) + condRenyiDiv a (κ†μ) (η†ν) (renyiMeasure a (κ ∘ₘ μ)
   (η ∘ₘ ν))`.

*Sources.* Polyanskiy–Wu, §7.12: the conditional divergence is in Definition 7.24, and the chain rule
is (7.77), where the Rényi measure (7.78) is called the tilting of `μ` towards `ν`. Target 3 is the
same rule with the other variable first.

*Route.* With `ρ` the Rényi measure, whose density with respect to `ν` is `(dμ/dν)^a` up to a
constant, `d(μ ⊗ₘ κ)/d(ν ⊗ₘ η) = (dμ/dν) · d(μ ⊗ₘ κ)/d(μ ⊗ₘ η)` and
`d(ρ ⊗ₘ κ)/d(ρ ⊗ₘ η) = d(μ ⊗ₘ κ)/d(μ ⊗ₘ η)`. So the Hellinger integrals are proportional. At `a = 1`
it is the chain rule of §4.2.

*Needs:* §4.2, §§5.2–5.4; Mathlib `ProbabilityTheory.posterior`.

**Checks.**
- `μ = ν` uniform on two points, `κ 0 = η 0`, `κ 1 = Ber (1/2)`, `η 1 = Ber (1/4)` and `a = 2`: the
  Rényi measure is `μ` and the conditional divergence is `log(7/6) = 0.15415`, the value in the
  Checks of RenyiDivergenceAndPrivacy §3.3.
- For constant kernels the conditional divergence does not depend on the Rényi measure, and the
  chain rule is additivity.

### 5.6 Countable products

**Targets.** Let `(μ_i)`, `(ν_i)` be families of probability measures on spaces `X_i`.

1. *Approximation.* For finite measures and `a > 0`, if the σ-algebras generated by measurable maps
   `g_n` increase to the whole σ-algebra, the divergences of the images by `g_n` converge to
   `renyiDiv a μ ν`.
2. *Products.* For a countable index set and `a > 0`,
   `renyiDiv a (⊗ μ_i) (⊗ ν_i) = ∑ i, renyiDiv a μ_i ν_i` in `ℝ≥0∞` (`renyiDiv_infinitePi`; van
   Erven–Harremoës, Theorem 28).
3. *Any index set, any order.* `∑ i, renyiDiv a μ_i ν_i ≤ renyiDiv a (⊗ μ_i) (⊗ ν_i)` for `a ≥ 0`.

*Route.* Target 1 is §2.5 for the Hellinger divergence and the formula of §5.2. Target 2: target 1
along the first `n` coordinates, and finite products.

*Needs:* §2.5, §5.2; RenyiDivergenceAndPrivacy §3.1, §3.2; Mathlib `Measure.infinitePi`.

**Checks.**
- `μ_i = N(0, 1)`, `ν_i = N(c_i, 1)`: the divergence of the products is `(a/2) Σ c_i²`, finite
  exactly when `Σ c_i² < ∞`, in agreement with Kakutani's theorem in Tau Ceti.
- Order `0` must be excluded from target 2: with `c_i = 1` every factor has divergence `0` at order
  `0`, but the products are mutually singular and their divergence is `∞`.

### 5.7 Chernoff's divergence

`chernoffDiv a μ ν = inf_ξ max(renyiDiv a ξ μ, renyiDiv a ξ ν)` over probability measures `ξ`.

**Targets.** For finite measures and `a ≥ 0`:

1. *First properties.* Symmetry, invariance under scaling of `μ` and `ν`, value `∞` if one of them
   is `0`, monotonicity in `a`. For probability measures
   `chernoffDiv 1 μ ν = inf_ξ max(klDiv ξ μ, klDiv ξ ν)`.
2. *Chernoff's formula.* `chernoffDiv 1 μ ν = sup_{0 ≤ a ≤ 1} (1 − a) renyiDiv a μ ν`
   (`chernoffDiv_one_eq_iSup_mul_renyiDiv`). Van Erven–Harremoës, Theorem 32 with (56), is the case
   of probability measures with `klDiv μ ν ≠ ∞` for which the Rényi measure of some order in `(0, 1)`
   has the same divergence to `μ` and to `ν`; the general case is by the route below.
3. *Products.* `chernoffDiv a (⊗ μ_i) (⊗ ν_i) ≤ ∑ i, chernoffDiv a μ_i ν_i` for finite products.
4. *Bernoulli laws.* For `0 < p < q < 1`, `chernoffDiv 1 (Ber p) (Ber q) = klBin r p = klBin r q`
   with `r = log((1 − p)/(1 − q)) / (log(q/p) + log((1 − p)/(1 − q)))`.

*Route.* Target 2: by target 1, let `μ` and `ν` be probability measures. `≥` is §5.4, and if `μ`
and `ν` are mutually singular both sides are `∞`. For `≤` in the other case, let
`g(a) = (1 − a) renyiDiv a μ ν`, which is finite and concave on `(0, 1)` and has the same supremum
there as on `[0, 1]` (§5.3 target 3), and let `ρ_a = renyiMeasure a μ ν`. Then
`klDiv ρ_a μ = g(a) + (1 − a) g'(a)` and `klDiv ρ_a ν = g(a) − a g'(a)`. If `g` has a maximum at
some `a ∈ (0, 1)`, both are equal to `g(a)`. Otherwise `g` is monotone. If it is increasing, the larger
one is `klDiv ρ_a μ`, and it tends to `sup g` as `a → 1`: `g` has the finite limit
`−log μ{dν/dμ > 0}`, and `0 ≤ (1 − a) g'(a) ≤ g(a) − g(2a − 1)` for `a > 1/2`, by concavity. The
decreasing case is the same one after the exchange of `μ` and `ν`.

*Needs:* §§5.3–5.4; RenyiDivergenceAndPrivacy §1.3, §§2.1–2.2, §3.2; Tau Ceti `klBin`.

**Checks.**
- `Ber (1/4)`, `Ber (1/2)`: `r = 0.36907` and `chernoffDiv 1 = 0.034688`, larger than the value
  `0.034668` of `(1 − a) renyiDiv a` at `a = 1/2`.
- The supremum in target 2 may not be attained: for `μ = Ber (1/2)` and `ν = δ_false`,
  `(1 − a) renyiDiv a μ ν` is `a log 2` for `a < 1` and `0` for `a = 1`, and
  `chernoffDiv 1 μ ν = log 2`, the divergence of `δ_false` from `μ`.
- The inequality for products can be strict. The Chernoff divergence of `Ber (1/4) ⊗ Ber (1/2)` and
  `Ber (1/2) ⊗ Ber (1/10)` is `0.14676`, less than `0.03469 + 0.11238 = 0.14707`: the suprema of
  target 2 for the two factors are attained at the different orders `0.488` and `0.542`.

## Layer 6: mutual information

### 6.1 Mutual information of a pair

`mutualInfo ρ = klDiv ρ (ρ.fst.prod ρ.snd)` for a measure `ρ` on `X × Y`, with values in `ℝ≥0∞`, and
`condMutualInfo κ ν = klDiv (ν ⊗ₘ κ) (ν ⊗ₘ (κ.fst ×ₖ κ.snd))` for a kernel `κ : Kernel Z (X × Y)`.

**Targets.**

1. *Input and channel.*
   `mutualInfo (μ ⊗ₘ κ) = klDiv (μ ⊗ₘ κ) (μ × (κ ∘ₘ μ)) = condKL κ (const (κ ∘ₘ μ)) μ` for a Markov
   kernel `κ`.
2. *Symmetry*, and *data processing*: Markov kernels applied to each coordinate separately do not
   increase it (`mutualInfo_parallelComp_comp_le`); in particular `I(X; Z) ≤ I(X; Y)` for a Markov
   chain `X → Y → Z`.
3. *Compensation identity.* For a probability measure `μ`, a Markov kernel `κ` and a finite `ξ`,
   `klDiv (μ ⊗ₘ κ) (μ.prod ξ) = mutualInfo (μ ⊗ₘ κ) + klDiv (κ ∘ₘ μ) ξ`.
4. *Conditional version.* Under the countability hypothesis on `(Z, X × Y)`, for finite `ν` and `κ`,
   `condMutualInfo κ ν = ∫⁻ mutualInfo (κ z) dν(z)`.
5. *Agreement with the finite notions.* For probability laws on finite alphabets, `mutualInfo` is
   `ENNReal.ofReal` of the finite mutual information `H(X) + H(Y) − H(X, Y)`; for the uniform law on
   `Fin M` and laws `P j`, it is the `mutualInfoUniform` of the minimax theory.

*Needs:* §4.2; ProbabilisticAndMetricNumberTheory §5.2; MathematicalStatisticsNonparametric §2.4;
Mathlib `Measure.fst`, `Measure.snd`, `ProbabilityTheory.Kernel.parallelComp`.

**Checks.**
- A pair `(X, X)` with `X` uniform on two points: `mutualInfo = log 2`. For a product law it is `0`.
- `X` uniform on `[0, 1]` and `Y = X`: the joint law is singular to the product, and the mutual
  information is `∞`.

### 6.2 A bit and an observation

Let `π_α = boolMeasure α (1 − α)` and `ξ` range over probability measures.

**Targets.** For probability measures `μ`, `ν` and `α ≤ 1`:

1. `mutualInfo (π_α ⊗ₘ boolKernel μ ν) = jensenShannon α μ ν` (`mutualInfo_compProd_boolKernel`).
2. *Compensation identity*, for finite measures:
   `α klDiv μ ξ + (1 − α) klDiv ν ξ = jensenShannon α μ ν + klDiv (α • μ + (1 − α) • ν) ξ`. Hence,
   for probability measures `μ` and `ν`,
   `jensenShannon α μ ν = inf_ξ (α klDiv μ ξ + (1 − α) klDiv ν ξ)`.
3. *Products.* `jensenShannon α (⊗ μ_i) (⊗ ν_i) ≤ ∑ i, jensenShannon α μ_i ν_i` for finite products.

*Needs:* §4.2, §4.5, §6.1.

**Checks.**
- `Ber (1/2)`, `Ber (1/4)`, `α = 1/2`: the mutual information of a fair bit and the observation is
  `0.03382`, at most `log 2`.
- Compare with §5.4: with the arguments of `klDiv` exchanged, the infimum is
  `(1 − α) renyiDiv α μ ν`, `0.03467` here.
- Products are only subadditive: for mutually singular factors both sides are `log 2` and `n log 2`.

### 6.3 Left and right f-mutual informations

For a divergence function `f`, a measure `μ` and a kernel `κ`:
`mutualInfoLeft f μ κ = inf_ξ fDiv f (μ × ξ) (μ ⊗ₘ κ)` and
`mutualInfoRight f μ κ = inf_ξ fDiv f (μ ⊗ₘ κ) (μ × ξ)`, over probability measures `ξ`. The right
information is the `f`-informativity of Csiszár (1972); the left one is the right one for the
conjugate function (§1.3).

**Targets.**

1. *Data processing* on the output, for both.
2. *Kullback–Leibler.* For a probability measure `μ` and a Markov kernel, the right information for
   `klDivFun` is `mutualInfo (μ ⊗ₘ κ)`.
3. *Kullback–Leibler, for a bit.* For a probability measure `π` on `Bool` with `π{false} ≠ 0` and a
   Markov kernel `κ`, the right information for `klDivFun` is
   `jensenShannon π{false} (κ false) (κ true)`, and the left information for `klDivFun` is
   `π{true} · renyiDiv π{false} (κ false) (κ true)`.

*Needs:* §2.3, §4.2, §5.4, §§6.1–6.2.

**Checks.**
- `klDivFun`, uniform prior and `Ber (1/2)`, `Ber (1/4)`: the right information is `0.03382` and the
  left one `0.03467`.
- Target 3 is about `klDivFun` only: for `|1 − x|`, the uniform prior and `δ₀`, `δ₁`, the right
  information is `1`, while the Jensen–Shannon divergence is `log 2`.

### 6.4 Fano's inequality

Let `ℓ : Θ → Y → ℝ≥0∞` be a measurable loss with `ℓ ≤ 1`, `π` a probability measure on `Θ` and
`P : Kernel Θ X` a Markov kernel. Write `R₀` for the Bayes risk without observations, that is with
Mathlib's `Kernel.discard Θ`, and `R` for the Bayes risk of `P`.

**Targets.**

1. `d_f(R₀, R) ≤ mutualInfoLeft f π P` and `d_f(R, R₀) ≤ mutualInfoRight f π P`.
2. *Fano.* `ENNReal.ofReal (klBin R R₀) ≤ mutualInfo (π ⊗ₘ P)`
   (`ofReal_klBin_bayesRisk_le_mutualInfo`).

*Sources.* Chen–Guntuboyina–Zhang, Theorem 3.2, is the second inequality of target 1 for a loss with
values in `{0, 1}`; Gerchinovitz–Ménard–Stoltz extend Fano's inequality to random variables with
values in `[0, 1]`.

*Route.* §3.6 for the experiment `P` and the constant experiment `ξ`; the Bayes risk of a constant
experiment is `R₀`, for every `ξ`.

*Needs:* §3.6, §6.1, §6.3.

**Checks.**
- `Θ = Fin M`, uniform prior and 0–1 loss: `R₀ = 1 − 1/M`, and target 2 with
  `klBin R (1 − 1/M) = klBin (1 − R) (1/M) ≥ (1 − R) log M − log 2` is the inequality of
  MathematicalStatisticsNonparametric §2.4, `R ≥ 1 − (I + log 2)/log M`.
- A bit, uniform prior, `Ber (1/2)`, `Ber (1/4)`: `klBin (3/8) (1/2) = 0.03158 ≤ 0.03382`.

## Worked examples

The pair `Ber (1/2)`, `Ber (1/4)` runs through the Checks: it is absolutely continuous in both
directions, and all the divergences are computable by hand. The pair `δ₀`, `δ₁` tests the singular
part of every formula, `2 • δ₀` against `δ₀` tests unequal masses, and `Ber (1/2)` against `δ_false`
tests infinite values. The Gaussian pair `N(0, 1)`, `N(1, 1)`, with `renyiDiv a = a/2` for every
`a ≥ 0`, makes the variational formula (§5.4), Chernoff's divergence (`sup (1 − a) a/2 = 1/8`, at
the midpoint `N(1/2, 1)`) and countable products (§5.6) explicit.

## Downstream consumers

- The theory of e-variables: the expected logarithm of an e-variable is an extended integral (§5.1).
- Lower bounds on the sample complexity of testing, in the fixed-sample and sequential settings,
  start from §3.6, §5.2 and §6.4.

## Scope and ownership

This roadmap owns `f`-divergences of arbitrary finite measures, their general theory and conditional
versions; the Stieltjes measure of an extended-real monotone function and the curvature measure; the
Bayesian test between two measures, the statistical information and the integral representation; the
Hellinger divergences of all orders; the Jensen–Shannon divergence; the variational formula, the
exact chain rule, continuity on `[0, 1]` and countable products of Rényi divergences; Chernoff's
divergence; mutual information on arbitrary spaces; and the general Fano-type bounds on Bayes risks.

Left to other roadmaps:

- RenyiDivergenceAndPrivacy owns the Hellinger integral and the definition of the Rényi divergence
  for all orders `a ≥ 0`, with positivity, Gaussian laws, the limits at order `1`, monotonicity in
  the order, data processing, finite products, the chain bound with a supremum, and differential
  privacy.
- MathematicalStatisticsNonparametric §§1.1–1.4 owns the Hellinger affinity and distance, the
  chi-squared divergence, their Gaussian values and the comparison inequalities for probability
  measures; its Layer 2 owns minimax lower bounds (Le Cam, Fano, Assouad). §§4.3–4.4 identify the
  objects and state only what is not there: other orders, and measures of arbitrary mass.
- MathematicalStatisticsFoundations owns tests and power functions, the Neyman–Pearson lemma and the
  comparison of experiments (Blackwell). The converse of data processing for all statistical
  informations is Blackwell's theorem for two hypotheses, §7.5 there.
- ChannelCoding owns capacity and the coding theorems, for finite alphabets.
- The quantum `f`-divergences belong to TraceInequalitiesAndQuantumEntropy.

Already in the libraries, and therefore not targets: Mathlib's `klDiv` with its chain rule and data
processing, its `tvDist`, and its Bayes risks; and in Tau Ceti, for `klDiv`, joint convexity,
products (finite and countable), measurability in kernels, Pinsker's and Bretagnolle–Huber's
inequalities, the Donsker–Varadhan formula and lower semicontinuity.

Outside the scope: error exponents and asymptotics of tests, change-of-measure lower bounds,
sequential tests and sample complexity; negative and infinite orders; and estimation of divergences
from data.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`: `Measure.rnDeriv`,
  `Measure.singularPart` and the Lebesgue decomposition.
- `Mathlib/MeasureTheory/Measure/Stieltjes.lean`: `StieltjesFunction` and its measure, the model of
  §1.4.
- `Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`: `etvDist` (in `ℝ≥0∞`; `∞` if one of the
  measures is not finite) and `tvDist`; `Basic.lean`:
  `tvDist_eq_integral_abs_rnDeriv_add_singularPart`.
- `Mathlib/InformationTheory/KullbackLeibler/`: `klFun`, `klDiv`, `klDiv_compProd_eq_add` and the
  data-processing inequalities.
- `Mathlib/Probability/Decision/Risk/Defs.lean`: `avgRisk`, `bayesRisk`; `Risk/RiskIncrease.lean`:
  `riskIncrease`, `riskIncrease_comp_le`; `BayesEstimator.lean`: `IsBayesEstimator`,
  `IsArgminEstimator`, `HasArgminEstimator`.
- `Mathlib/Probability/Kernel/Basic.lean`: `Kernel.boolKernel` (`false ↦ μ`, `true ↦ ν`),
  `Kernel.discard`; `Kernel/RadonNikodym.lean`: `Kernel.rnDeriv` and `Kernel.singularPart`, under
  `CountableOrCountablyGenerated`; `Kernel/Posterior.lean`: `posterior`, for a standard Borel
  parameter space.
- `Mathlib/Probability/Distributions/Bernoulli.lean`: `bernoulliMeasure x y p`, the law with mass
  `p` at `x`.

Two Mathlib pull requests, both drafts, treat objects of this roadmap; their statements are the ones
to follow. #27579 defines the statistical information of §3.3, with the same formula, under the name
`deGrootInfo`, together with `zeroOneLoss`, `bayesBinaryRisk` and `boolMeasure`. #41549 defines the
integral of §5.1, under the name `eintegral`. This roadmap does not wait for them.

### From Tau Ceti

- `TauCeti/InformationTheory/Hellinger/`: `hellingerIntegral`, `hellingerAffinity`, `sqHellinger`
  and their properties for probability measures; `convexOn_log_toReal_hellingerIntegral`, for
  σ-finite measures that are not mutually singular; `chiSqDiv` in
  `TauCeti/InformationTheory/ChiSquaredDivergence/`.
- `TauCeti/InformationTheory/RenyiDivergence/`: `renyiDiv`. The values at the orders `0` and `1` and
  the normalization of the arguments are the target of RenyiDivergenceAndPrivacy §1.2.
- `TauCeti/InformationTheory/KullbackLeibler/`: `klBin`, `klDiv_bernoulliMeasure`,
  `klDiv_infinitePi`, `klDiv_smul_add_smul_le`, `ProbabilityTheory.Kernel.measurable_klDiv`.
- `TauCeti/Statistics/Testing/Affinity.lean`: `iInf_kernel_test_eq_one_sub_tvDist`.
- `TauCeti/MeasureTheory/Integral/EReal/Basic.lean`: `erealIntegral`, its values `⊥` and `⊤`,
  monotonicity, negation and monotone convergence.

The version of Tau Ceti that `Suggested.lean` is compiled against has `chiSqDiv`
(`TauCeti/InformationTheory/ChiSquaredDivergence/Basic.lean`) and does not have `erealIntegral` and
`convexOn_log_toReal_hellingerIntegral`. `Suggested.lean` writes out the definition of
`erealIntegral` and does not use the other two.

### From RenyiDivergenceAndPrivacy

- §1.1: the Hellinger integral, its independence of the dominating measure and its range.
- §1.2: the definition of `renyiDiv` for all finite measures and its scaling invariance;
  `renyiDiv 1 μ ν = klDiv μ ν` for probability measures, and `renyiDiv 0 μ ν = −log ν{dμ/dν > 0}`.
- §1.3: positivity and infinite values. §§2.1–2.2: limits at order `1` and monotonicity. §§3.1–3.2:
  data processing and finite products, for `a ≥ 0`.

### From MathematicalStatisticsNonparametric

- §§1.1–1.2: `sqHellinger` and `chiSqDiv`. §1.4: `h ≤ tvDist ≤ √(h (4 − h))` for probability
  measures. §2.4: `mutualInfoUniform`.

### From ProbabilisticAndMetricNumberTheory

- §5.2: the finite mutual information `finiteMutualInformation`, built on the entropies of §5.1a
  there, for the comparison in §6.1 only.

## Implementation provenance: Statlib

Almost every target of this roadmap is proved in Lean in
[Statlib](https://github.com/stat-lib/statlib) at commit
[`8c95743db43600d829d675bf3f8675be65e1ef10`](https://github.com/stat-lib/statlib/tree/8c95743db43600d829d675bf3f8675be65e1ef10),
under the Apache 2.0 licence. The table below lists the files behind each section. It is a map, not
a specification: where the roadmap differs from the code (a name, a hypothesis, the place of a
lemma), follow the roadmap.

- **Copy freely.** Rémy Degenne, Lorenzo Luccioli and Gaëtan Serré are the only authors named in the
  headers of these files. They agree to contributors copying and adapting them into Tau Ceti; no
  permission request is needed.
- **Give credit.** Keep Tau Ceti's usual file header. In every Tau Ceti file that contains copied or
  adapted code, add a `## Provenance` section to the module docstring, for example:

  ```
  ## Provenance

  Adapted from Statlib (https://github.com/stat-lib/statlib), commit
  `8c95743db43600d829d675bf3f8675be65e1ef10`, Apache 2.0, Copyright (c) 2024 Rémy Degenne:
  file `Statlib/Divergence/FDiv/IntegralRepresentation.lean` by Rémy Degenne and Lorenzo
  Luccioli, declarations `fDiv_eq_lintegral_statInfo`, `fDiv_eq_lintegral_statInfo_prior`;
  that file is adapted from testing-lower-bounds
  (https://github.com/RemyDegenne/testing-lower-bounds).
  ```

  Use the copyright year and holder given in the table, and name all the authors it lists for the
  file. Where the table says *testing-lower-bounds*, keep the sentence of the file which says that
  it is adapted from that project of Rémy Degenne and Lorenzo Luccioli
  (https://github.com/RemyDegenne/testing-lower-bounds). Name the source files in the pull request
  description as well.

| Section | File | Reuse | Authors to credit |
| --- | --- | --- | --- |
| §1.1 | `Statlib/Divergence/FDiv/DivFunction/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli |
| §1.1 | `Statlib/Divergence/FDiv/DivFunction/OfReal.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne |
| §1.1 | `Statlib/ForMathlib/Convex.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré (*testing-lower-bounds*) |
| §1.1 | `Statlib/ForMathlib/ENNReal.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré |
| §1.1 | `Statlib/ForMathlib/Analysis/Convex/Deriv.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.1 | `Statlib/ForMathlib/Analysis/Calculus/LocalExtr/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §1.1 | `Statlib/ForMathlib/Topology/Order/MonotoneConvergence.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §1.2 | `Statlib/Divergence/FDiv/DivFunction/DerivAtTop.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §1.2 | `Statlib/ForMathlib/Analysis/Convex/DerivAtTop.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §1.3 | `Statlib/Divergence/FDiv/DivFunction/Conj.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §1.3 | `Statlib/Divergence/FDiv/DivFunction/CompAffine.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §1.4 | `Statlib/ForMathlib/MeasureTheory/Measure/ERealStieltjes.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*), and Mathlib's `StieltjesFunction`: Johannes Hölzl, Yury Kudryashov, Sébastien Gouëzel |
| §1.5 | `Statlib/Divergence/FDiv/DivFunction/RightDerivStieltjes.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §1.5 | `Statlib/Divergence/FDiv/DivFunction/CurvatureMeasure.lean` | copy (© 2024 Lorenzo Luccioli) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §1.5 | `Statlib/ForMathlib/MeasureTheory/Measure/Lebesgue/Basic.lean` | copy (© 2024 Lorenzo Luccioli) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.1 | `Statlib/Divergence/FDiv/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli |
| §2.1 | `Statlib/ForMathlib/MeasureTheory/Measure/Decomposition/IntegralRNDeriv.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.1 | `Statlib/ForMathlib/MeasureTheory/Measure/Decomposition/RadonNikodym.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.2 | `Statlib/Divergence/FDiv/Convex.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §2.3 | `Statlib/Divergence/FDiv/Trim.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §2.3 | `Statlib/Divergence/FDiv/CompProd.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.3 | `Statlib/ForMathlib/Probability/Kernel/Composition/MeasureCompProd.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.3 | `Statlib/ForMathlib/Probability/Kernel/Composition/RadonNikodym.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.4 | `Statlib/Divergence/FDiv/Conj.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §2.5 | `Statlib/Divergence/FDiv/TrimApprox.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.5 | `Statlib/ForMathlib/Probability/Process/PartitionFiltration.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.6 | `Statlib/Divergence/FDiv/CondFDiv.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.6 | `Statlib/Divergence/FDiv/Measurable.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §2.7 | `Statlib/Divergence/FDiv/Binary.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.7 | `Statlib/ForMathlib/Probability/Distributions/Bernoulli.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §2.7 | `Statlib/ForMathlib/InformationTheory/KullbackLeibler/Bernoulli.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.8 | `Statlib/Divergence/FDiv/SupRatio.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/Probability/Decision/ZeroOneLoss.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/Probability/Decision/BayesEstimator.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.1 | `Statlib/ForMathlib/Probability/Decision/Risk/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/Probability/Kernel/Posterior.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/Probability/Kernel/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/MeasureTheory/Measure/Bool.lean` | copy (© 2024 Lorenzo Luccioli) | Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.1 | `Statlib/ForMathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `Statlib/ForMathlib/Analysis/SpecialFunctions/Pow/NNReal.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.2 | `Statlib/Testing/Binary.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.3 | `Statlib/Divergence/StatInfo/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.3 | `Statlib/Divergence/StatInfo/Event.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.3 | `Statlib/ForMathlib/MeasureTheory/Measure/Decomposition/Hahn.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.3 | `Statlib/ForMathlib/MeasureTheory/Measure/Real.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.4 | `Statlib/Divergence/StatInfo/StatInfoFun.lean` | copy (© 2024 Lorenzo Luccioli) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.4 | `Statlib/Divergence/StatInfo/StatInfoDivFun.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.4 | `Statlib/Divergence/StatInfo/CurvatureMeasure.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.4 | `Statlib/Divergence/StatInfo/FDiv.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.5 | `Statlib/Divergence/FDiv/IntegralRepresentation.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §3.6 | `Statlib/Divergence/FDiv/Estimation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.6 | `Statlib/Divergence/KullbackLeibler/Estimation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.1 | `Statlib/Divergence/TotalVariation.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §4.1 | `Statlib/Divergence/TotalVariation/Event.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.1 | `Statlib/Divergence/TotalVariation/Integral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `Statlib/Divergence/KullbackLeibler/KLDivFun.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.2 | `Statlib/Divergence/KullbackLeibler/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.2 | `Statlib/Divergence/KullbackLeibler/CondKL.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.2 | `Statlib/Divergence/KullbackLeibler/Event.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `Statlib/ForMathlib/InformationTheory/KullbackLeibler/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.2 | `Statlib/ForMathlib/InformationTheory/KullbackLeibler/ChainRule.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `Statlib/ForMathlib/InformationTheory/KullbackLeibler/DataProcessing.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.2 | `Statlib/ForMathlib/Analysis/SpecialFunctions/Log/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `Statlib/Divergence/Hellinger/HellingerFun.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.3 | `Statlib/Divergence/Hellinger/HellingerDivFun.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.3 | `Statlib/Divergence/Hellinger/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.3 | `Statlib/Divergence/Hellinger/CondHellinger.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.3 | `Statlib/ForMathlib/MeasureTheory/Measure/Decomposition/IntegralRPowRNDeriv.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §4.3 | `Statlib/ForMathlib/Analysis/SpecialFunctions/Pow/Real.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `Statlib/ForMathlib/Analysis/SpecialFunctions/Pow/Deriv.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `Statlib/Divergence/Hellinger/TotalVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `Statlib/Divergence/BretagnolleHuber.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §4.4 | `Statlib/ForMathlib/MeasureTheory/Integral/MeanInequalities.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `Statlib/Divergence/JensenShannon/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `Statlib/Divergence/JensenShannon/Hellinger.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/EReal.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré (*testing-lower-bounds*) |
| §5.1 | `Statlib/ForMathlib/MeasureTheory/Integral/EReal/EIntegral.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré, Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/MeasureTheory/Integral/EReal/EIntegrable.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré, Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/MeasureTheory/Integral/EReal/Bochner.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré, Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/MeasureTheory/Integral/EReal/Kernel.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré, Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/MeasureTheory/Measure/LogLikelihoodRatio.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.1 | `Statlib/ForMathlib/InformationTheory/KullbackLeibler/EIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `Statlib/Divergence/Renyi/Basic.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §5.2 | `Statlib/Divergence/Renyi/DataProcessing.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §5.2 | `Statlib/Divergence/Renyi/Bernoulli.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `Statlib/Divergence/Hellinger/Renyi.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `Statlib/Divergence/Hellinger/Prod.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.3 | `Statlib/Divergence/Renyi/Order.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.3 | `Statlib/Divergence/Renyi/Order/Limits.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.4 | `Statlib/Divergence/Renyi/Variational.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §5.5 | `Statlib/Divergence/Renyi/CondRenyi.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne, Lorenzo Luccioli (*testing-lower-bounds*) |
| §5.5 | `Statlib/Divergence/Renyi/ChainRule.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/Divergence/Renyi/Prod.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/Divergence/Renyi/ProdCountable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/ForMathlib/MeasureTheory/Constructions/Pi.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/ForMathlib/MeasureTheory/Integral/Pi.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/ForMathlib/MeasureTheory/Measure/Prod.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/ForMathlib/MeasureTheory/Measure/Decomposition/RNDerivProd.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `Statlib/ForMathlib/Probability/Process/Filtration.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.7 | `Statlib/Divergence/Chernoff.lean` | copy (© 2024 Rémy Degenne) | Rémy Degenne (*testing-lower-bounds*) |
| §5.7 | `Statlib/Divergence/Chernoff/Prod.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.7 | `Statlib/Divergence/Chernoff/Properties.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.1 | `Statlib/Divergence/MutualInformation/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.1 | `Statlib/ForMathlib/Probability/Kernel/Composition/Lemmas.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `Statlib/Divergence/JensenShannon/Variational.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `Statlib/Divergence/MutualInformation/Bool.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `Statlib/ForMathlib/MeasureTheory/Measure/Typeclasses/Probability.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `Statlib/Divergence/MutualInformation/LeftRight.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.4 | `Statlib/Divergence/MutualInformation/Estimation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |

`Suggested.lean` declares only some of the names in this README; the others are those of Statlib,
renamed as said in the Conventions. When copying, apply the same renaming to `statInfo`,
`statInfoFun`, `statInfoDivFun` and the declarations named after them. Statlib's `klBerReal` is Tau Ceti's `klBin`: when copying a file
that uses it, use Tau Ceti's function and lemmas, and take from
`Statlib/ForMathlib/InformationTheory/KullbackLeibler/Bernoulli.lean` and
`Statlib/ForMathlib/Probability/Distributions/Bernoulli.lean` only what Tau Ceti lacks. The same
holds for `eintegral` and `erealIntegral` (§5.1). The part of `Statlib/Divergence/Renyi/` about
positivity, Gaussian laws, monotonicity, data processing and binary products belongs to
RenyiDivergenceAndPrivacy, whose workers may copy it under the same conditions.

## References

- J. Bretagnolle, C. Huber, *Estimation des densités : risque minimax*, Z.
  Wahrscheinlichkeitstheorie verw. Gebiete 47 (1979), 119–137.
- X. Chen, A. Guntuboyina, Y. Zhang, *On Bayes risk lower bounds*, J. Mach. Learn. Res. 17 (2016),
  no. 218, 1–58; arXiv:1410.0503. Lower bounds on Bayes risks by `f`-informativities (§3.6, §6.4).
- H.-C. Cheng, C. Hirche, C. Rouzé, *Sample complexity of locally differentially private quantum
  hypothesis testing*, IEEE International Symposium on Information Theory (2024), 2921–2926; full
  version arXiv:2406.18658. Lemma 3.7 and Corollary 3.8 of the full version are §4.5 target 3.
- I. Csiszár, *A class of measures of informativity of observation channels*, Period. Math. Hungar.
  2 (1972), 191–213: the right `f`-mutual information (§6.3).
- M. H. DeGroot, *Uncertainty, information, and sequential experiments*, Ann. Math. Statist. 33
  (1962), 404–419.
- T. van Erven, P. Harremoës, *Rényi divergence and Kullback–Leibler divergence*, IEEE Trans.
  Inform. Theory 60 (2014), 3797–3820; arXiv:1206.2459.
- S. Gerchinovitz, P. Ménard, G. Stoltz, *Fano's inequality for random variables*, Statist. Sci. 35
  (2020), 178–201; arXiv:1702.05985 (§3.6, §6.4).
- F. Liese, I. Vajda, *On divergences and informations in statistics and information theory*, IEEE
  Trans. Inform. Theory 52 (2006), 4394–4412.
- J. Lin, *Divergence measures based on the Shannon entropy*, IEEE Trans. Inform. Theory 37 (1991),
  145–151.
- Y. Polyanskiy, Y. Wu, *Information Theory: From Coding to Learning*, Cambridge University Press,
  2024, §7.12: the chain rule for Rényi divergences (§5.5).
- I. Sason, S. Verdú, *f-divergence inequalities*, IEEE Trans. Inform. Theory 62 (2016), 5973–6006.
- A. B. Tsybakov, *Introduction to Nonparametric Estimation*, Springer, 2009, §2.4.
