# Roadmap: e-values, numeraires and reverse information projections

**Summary.** An *e-variable* for a set `S` of measures, the null hypothesis, is a measurable
function `X` with values in `[0, ∞]` and with `∫ X dμ ≤ 1` for every `μ ∈ S`. Its value on the
observed data, the *e-value*, measures evidence against `S`: a large value is unlikely if `S` is
true, by Markov's inequality, and it can be averaged with, or multiplied by, other e-values. This
roadmap develops the theory of the best e-variable against a given alternative. Nothing is assumed
about `S`: no topology, no dominating measure, no convexity, no compactness.

Headline theorems, for a set `S` of measures of mass at most `1`:

- *Existence and uniqueness of the numeraire* (Larsson–Ramdas–Ruf). For every finite measure `P`
  there is an e-variable `X*` for `S` such that `∫ (X/X*) dP ≤ P(0 < X* < ∞)` for every e-variable
  `X`, with the conventions `0/0 = ∞/∞ = 0`. It is unique up to `P`-null sets, positive `P`-almost
  everywhere, and it maximizes `∫ log X dP` among e-variables. The same existence theorem holds with
  a bounded utility in place of the logarithm, and for any convex class of functions which contains
  `1` and is closed under lower limits.
- *Strong duality.* Let `P` be a probability measure. The measure with density `1/X*` with respect
  to `P` is the *reverse information projection* of `P` on `S`. It belongs to the *effective null*,
  the set of measures under which every e-variable for `S` has integral at most `1`, and the
  greatest value of `∫ log X dP` over e-variables is the least value of the Kullback–Leibler
  divergence from `P` to the effective null, attained at this projection.
- *Data processing and products.* A Markov kernel applied to `P` and to `S` does not increase the
  greatest expected utility. For the logarithm the greatest expected utility for a product of nulls
  and a product alternative is the sum of the two, and the numeraire is the product of the
  numeraires.
- *Divergences between hypotheses.* Balancing the growth rates against two nulls `S` and `T` defines
  a Rényi and a Chernoff divergence between `S` and `T`. On singletons they are the classical ones,
  and for `δ < η` in `(0, 1)` their values for the hypotheses "the mean is at most `δ`" and "the
  mean is at least `η`" on `[0, 1]` are those of the Bernoulli laws `Ber δ` and `Ber η`.

**Existing Lean code.** Almost all of this roadmap is already formalized in the Lean library
[Statlib](https://github.com/stat-lib/statlib) (Apache 2.0), with the definitions specified here.
**Take code from it.** The files that this roadmap marks *copy* may be copied and adapted without
asking. Credit them in a `## Provenance` section of the module docstring. The section
[Implementation provenance: Statlib](#implementation-provenance-statlib) lists the files for every
section, with their authors, and gives the attribution to use. One file must be redone from the
mathematics: it is marked there.

[FDivergencesAndStatisticalInformation](../FDivergencesAndStatisticalInformation/README.md) supplies
the extended integral of functions with values in `[−∞, ∞]`, the variational formulas of the Rényi
and Chernoff divergences, and Bernoulli laws.
[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) owns tests and
p-values for parametric experiments; §1.2 connects e-variables to both.
[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) proves Komlós lemmas for bounded
and for uniformly integrable sequences; §1.4 proves the one for nonnegative functions with no
integrability.

Layer 1 defines e-variables, relates them to tests, and proves the compactness lemma. Layer 2
defines utilities of an e-value and the maximal expected utility. Layer 3 constructs numeraires.
Layer 4 proves the duality with the reverse information projection. Layer 5 treats products,
divergences between hypotheses, and Bernoulli and bounded models.

## Conventions

- **Measures.** `X`, `Y` are e-variables and `𝓧`, `𝓨` measurable spaces, with no further hypothesis.
  A null hypothesis is a set `S : Set (Measure 𝓧)`. Its elements are arbitrary measures; the
  hypothesis that they have mass at most `1` (*sub-probability null*) is stated where it is used. It
  says that `1` is an e-variable. The alternative `P` is a measure, finite or of mass `1` as stated.
- **Functions.** E-variables have values in `ℝ≥0∞` and are measurable, not only almost everywhere
  measurable: there is no reference measure. The value `∞` is allowed, and is needed: it is the
  evidence of an observation that is impossible under the null.
- **Arithmetic.** Quotients are in `ℝ≥0∞`, with Lean's conventions `0/0 = 0`, `∞/∞ = 0`, `y/∞ = 0`,
  and `y/0 = ∞` for `y > 0`. So `∫⁻ X/X dP = P(0 < X < ∞)`.
- **Convexity** of sets of functions `𝓧 → ℝ≥0∞` is `Convex ℝ≥0∞`: closure under `a • X + b • Y` with
  `a + b = 1`.
- **Expected utilities** are extended integrals: `∫ g dP` for `g : 𝓧 → EReal` is Tau Ceti's
  `erealIntegral`, `∫⁻ g⁺ dP − ∫⁻ g⁻ dP`, which is `⊥` as soon as `∫⁻ g⁻ dP = ∞`
  (FDivergencesAndStatisticalInformation §5.1). An expected utility is therefore always defined.
- **Utilities.** The word *utility* is reserved in the names of this roadmap to the prefix
  `EVarUtility`: a function of the value of an e-variable (§2.1), not of wealth or consumption.
- **Bernoulli laws** `Ber p` are on `Bool`, with mass `p` at `true`, and `klBin p q` is Tau Ceti's
  binary Kullback–Leibler divergence.
- **Logarithm** of `x : ℝ≥0∞` is Mathlib's `ENNReal.log x : EReal`, with `log 0 = ⊥` and
  `log ∞ = ⊤`.
- **Names** are those of Statlib, except `Utility`, `logUtility`, `boundedLogUtility`, `maxUtility`
  and `maxRandUtility`, which are renamed `EVarUtility`, `EVarUtility.log`,
  `EVarUtility.boundedLog`, `maxEVarUtility` and `maxRandEVarUtility`, and `eintegral`, which is Tau
  Ceti's `erealIntegral`.

## Layer 1: e-variables

### 1.1 E-variables and randomized e-variables

`IsEVar X S`: `X : 𝓧 → ℝ≥0∞` is measurable and `∫⁻ X dμ ≤ 1` for every `μ ∈ S`. `IsRandEVar κ S`:
`κ : Kernel 𝓧 ℝ≥0∞` is a Markov kernel and `∫⁻ ω, ∫⁻ x, x ∂(κ ω) ∂μ ≤ 1` for every `μ ∈ S`: the
e-value is drawn after seeing the data.

**Targets.**

1. *First properties.* `0` is an e-variable; `1` is one if and only if the measures of `S` have mass
   at most `1`; every measurable function is one for `S = ∅`. Domination by an e-variable;
   antitonicity in `S`; e-variables for `S ∪ T` are those for both; invariance under changes on sets
   that are null for every `μ ∈ S`. An e-variable is finite `μ`-almost everywhere for `μ ∈ S`.
2. *Closure.* The set of e-variables for `S` is convex, and is closed under the lower limit of a
   sequence (`isEVar_liminf`). For independent data see §5.1.
3. *Randomization.* `κ` is a randomized e-variable if and only if its mean `ω ↦ ∫⁻ x, x ∂(κ ω)` is
   an e-variable (`isRandEVar_iff_isEVar`).
4. *Pullback.* If `Y` is an e-variable for the images of `S` by a measurable map `φ`, `Y ∘ φ` is one
   for `S`; if `ξ` is a randomized e-variable for the images of `S` by a Markov kernel `κ`, `ξ ∘ₖ κ`
   is one for `S`.

*Needs:* Mathlib `lintegral`, `lintegral_liminf_le`, `ProbabilityTheory.Kernel`.

**Checks.**

- `S = {Ber (1/4)}`: `X` is an e-variable if and only if `X true / 4 + 3 X false / 4 ≤ 1`; for
  instance `(X true, X false) = (4, 0)`, `(2, 2/3)` and `(1, 1)`.
- `S = {δ_0}` on `{0, 1}`: `X` with `X 0 = 1` and `X 1 = ∞` is an e-variable.
- For the set of all probability measures on `𝓧`, the e-variables are the measurable functions
  `X ≤ 1`.

### 1.2 Tests, p-variables and calibration

A *p-variable* for `S` is a measurable `p : 𝓧 → ℝ≥0∞` with `μ {p ≤ u} ≤ u` for every `u` and
`μ ∈ S`.

**Targets.** For an e-variable `X` for `S`:

1. *Markov.* `μ {X ≥ 1/α} ≤ α` for `μ ∈ S` and `α : ℝ≥0∞`: rejecting when the e-value is at least
   `1/α` is a test of level `α`. Equivalently `1/X` is a p-variable for `S`.
2. *Tests.* For `0 < α < ∞` and a measurable `φ : 𝓧 → [0, 1]`, `φ` is a randomized test of level
   `α`, that is `∫⁻ φ dμ ≤ α` for every `μ ∈ S`, if and only if `φ/α` is an e-variable. So tests of
   level `α` are the e-variables bounded by `1/α`.
3. *Calibration* (Vovk–Wang). Let `f : ℝ≥0∞ → ℝ≥0∞` be antitone, zero on `(1, ∞]`, with
   `∫⁻_{[0, 1]} f(u) du ≤ 1`. Then `f ∘ p` is an e-variable for `S` for every p-variable `p` for
   `S`. Conversely an antitone `f`, zero on `(1, ∞]`, for which this holds with `S` the uniform law
   on `[0, 1]` satisfies `∫⁻_{[0, 1]} f(u) du ≤ 1`.

*Route.* Target 3: `∫⁻ f ∘ p dμ = ∫⁻ μ{f ∘ p > t} dt` by the layer-cake formula. The set `{f > t}`
is an interval starting at `0`, of length `s_t ≤ 1`; it is `[0, s_t]` or `[0, s_t)`, so
`μ{f ∘ p > t} ≤ s_t`, and `∫ s_t dt = ∫ f`. For the converse take the uniform law on `[0, 1]` and
`p` the identity.

*Needs:* §1.1; Mathlib `mul_meas_ge_le_lintegral`, `MeasureTheory.lintegral_eq_lintegral_meas_lt`,
`volume`.

**Checks.**

- `f(u) = u^(−1/2)/2` on `(0, 1]` is a calibrator: `∫ f = 1`; it turns `p = 0.01` into the e-value
  `5`, while `1/p = 100`. The function `1/u` is not a calibrator, since its integral is infinite.
- Target 1 is an equality for `X = 1_A/α` with `μ(A) = α`.

### 1.3 Convex classes closed under lower limits

`IsEVarClass 𝓔`, for a set `𝓔` of functions `𝓧 → ℝ≥0∞`: its elements are measurable, `1 ∈ 𝓔`, `𝓔` is
convex, and `𝓔` contains `liminf X_n` for every sequence `(X_n)` in `𝓔`. This is all that the
construction of numeraires uses.

**Targets.**

1. The e-variables for a sub-probability null form such a class (`isEVarClass_isEVar`). The
   intersection of a class with a convex set of functions that contains `1` and is closed under
   lower limits is a class (`IsEVarClass.inter`): for example the e-variables bounded by a constant
   `c ≥ 1`, or measurable with respect to a sub-σ-algebra.
2. *Largest infinite set.* For an s-finite measure `P` there is `Z ∈ 𝓔` such that for every `X ∈ 𝓔`,
   `Z = ∞` `P`-almost everywhere on `{X = ∞}`.

*Route.* Target 2: take a sequence `X_n` whose sets `{X_n = ∞}` nearly exhaust the supremum of their
measures, and the lower limit of the finite combinations `Σ_{k ≤ n} 2^(−k−1) X_k + 2^(−n−1)`.

*Needs:* §1.1; Mathlib `Convex`, `Filter.liminf`.

**Checks.**

- `{X measurable : ∫⁻ X dμ = 1}`, for `μ` the uniform law on `[0, 1]`, is convex and contains `1`,
  but it is not a class: `n 1_{(0, 1/n)}` has lower limit `0`.
- For `S = {δ_0}` on `{0, 1}` and `P = Ber (1/2)`, target 2 gives `Z` with `Z 1 = ∞`.

### 1.4 A Komlós lemma for nonnegative functions

*Theorem.* Let `P` be an s-finite measure and `(X_n)` a sequence of measurable functions with values
in `[0, ∞]`. There are `Y_n` in the convex hull of `{X_n, X_{n+1}, …}` and a measurable `Y` with
values in `[0, ∞]` such that `Y_n → Y` `P`-almost everywhere. No integrability or boundedness is
assumed, and the limit may be infinite.

*Route.* It is enough to treat a finite `P`. Let `φ(X) = ∫ e^(−2X) dP`, with values in `[0, P(𝓧)]`.
Choose `Y_n` in the convex hull of the tail such that `φ(Y_n)` is within `1/n` of the infimum of `φ`
on it. These infima increase and are bounded, so for `n, m` large the defect
`½ φ(Y_n) + ½ φ(Y_m) − φ(½(Y_n + Y_m))` is small. Since `e^(−(x + y)) = e^(−x) e^(−y)`, this defect
equals `½ ∫ (e^(−Y_n) − e^(−Y_m))² dP`. So `(e^(−Y_n))` is a Cauchy sequence in `L²(P)`, and a
subsequence converges almost everywhere; along it, `Y_n` converges in `[0, ∞]`.

GeneralTheoryOfProcesses §3.1 has the Komlós lemmas in Hilbert spaces and for uniformly integrable
sequences, with convergence in norm. Here the functions may be infinite and the convergence is
almost everywhere.

*Needs:* Mathlib `convexHull`, `MeasureTheory.Lp`,
`MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`, `ENNReal.ofReal`.

**Checks.**

- `X_n = n`: every choice of `Y_n` tends to `∞`.
- `X_n = 1 + r_n` with `r_n` the Rademacher functions on `[0, 1]`: no subsequence of `(X_n)`
  converges almost everywhere, but the averages `(X_n + ⋯ + X_{n² − 1})/(n² − n)`, for `n ≥ 2`, tend
  to `1` almost everywhere, since their variances are summable.
- Without convex combinations the statement is false (the previous item), and with limits in
  `[0, ∞)` too (the first one).

## Layer 2: utilities

### 2.1 Utilities of an e-value

An `EVarUtility` is a function `U : ℝ≥0∞ → EReal` that is nondecreasing, continuous, concave over
`ℝ≥0`, finite on `(0, ∞)`, and `C¹` on `(0, ∞)` as a real function. The values `U 0 = ⊥` and
`U ∞ = ⊤` are allowed.

**Targets.**

1. *Derivative.* `U.deriv : ℝ≥0∞ → EReal` is the derivative on `(0, ∞)`, extended to `0` and `∞` by
   its limits. It is nonnegative, antitone and continuous.
2. *Tangent inequality.* `U x ≤ U y + U.deriv y · (x − y)` for `0 < y < ∞`, `x < ∞`, and its
   extensions to `y ∈ {0, ∞}` where the right side is not an indeterminate form.
3. *Monotonicity of the derivative.* `0 ≤ U.deriv x · (y − x) + U.deriv y · (x − y)` when no term is
   infinite; the inequality is strict for `x ≠ y` if `U.deriv` is strictly antitone on `[0, ∞)`.
4. *Bounded utilities.* If `U ≤ b` for a real `b`, then `U.deriv ∞ = 0`.

*Needs:* FDivergencesAndStatisticalInformation §5.1 (the action of `ℝ≥0` on `EReal`); Mathlib
`ConcaveOn`, `ContDiffOn`, `EReal`.

**Checks.**

- `x ↦ −1/x`, the power utility of exponent `−1`, is an `EVarUtility` with `U 0 = ⊥`, `U ∞ = 0` and
  derivative `x^(−2)`, infinite at `0`.
- The constant function `0` is an `EVarUtility`, for which every e-variable is optimal: uniqueness
  in §3.1 needs a strictly decreasing derivative.
- `min(x, 1)` is not one: it is not differentiable at `1`.

### 2.2 The logarithm and its bounded versions

- `EVarUtility.log` is `ENNReal.log`, with derivative `x ↦ 1/x`.
- For real `N > 0`, `EVarUtility.boundedLog N` is `x ↦ log ((x⁻¹ + N⁻¹)⁻¹)`: the logarithm of the
  *harmonic truncation* `xN/(x + N)` of `x` at `N`. It is an `EVarUtility`, at most `log N`, with
  derivative `1/x − 1/(x + N)`, which is strictly decreasing on `[0, ∞)`. As `N → ∞`, the
  truncations increase to `x`, and the derivatives increase to `1/x`.

*Needs:* §2.1; Mathlib `ENNReal.log`, `Real.deriv_log`.

**Checks.**

- At `N = 1` and `x = 1` the value is `log (1/2) = −0.693`, not `0`:
  `boundedLog N 1 = −log(1 + 1/N)`, which is negative. So `min(log x, log N)`, which is not `C¹`, is
  not the function meant here.
- `boundedLog N ∞ = log N` and `boundedLog N 0 = ⊥`.

### 2.3 The maximal expected utility

`maxEVarUtility P S U = sup {∫ U(X) dP : X an e-variable for S}`, in `EReal`; and
`maxRandEVarUtility P S U` is the supremum of `∫ U d(κ ∘ₘ P)` over the randomized e-variables `κ`
for `S`.

**Targets.**

1. *Randomization is useless*: the two suprema are equal (`maxRandEVarUtility_eq_maxEVarUtility`).
2. *Order.* It is antitone in `S`; for `S = ∅` it is `U(∞) · P(𝓧)`; for a sub-probability null it is
   at least `0` for the logarithm.
3. *Data processing.* For a Markov kernel `κ`,
   `maxEVarUtility (κ ∘ₘ P) {κ ∘ₘ μ | μ ∈ S} U ≤ maxEVarUtility P S U`, with equality for a
   measurable embedding of a nonempty space.
4. *Convexity.* `P ↦ maxEVarUtility P S U` is convex. *Symmetry*: for a measurable involution `φ`,
   the value for the image of `S` is the value for the image of `P`.

*Route.* Target 1 is Jensen's inequality for `U` under `κ ω`, and §1.1 target 3. Target 3 follows
from target 1 and §1.1 target 4, by composition of kernels.

*Needs:* §1.1, §2.1; FDivergencesAndStatisticalInformation §5.1.

**Checks.**

- `S = {Ber (1/4)}`, `P = Ber (1/2)`, for the logarithm: the maximum of `½ log x + ½ log y` for
  `x/4 + 3y/4 = 1` is at `x = 2`, `y = 2/3`, with value `½ log(4/3) = 0.14384`.
- Merging the two points gives the null `{δ}` and the alternative `δ`, with value `0 ≤ 0.14384`.
- Target 1 needs concavity: if `S` is the set of all probability measures, e-variables are at most
  `1`, and for `x ↦ x²` a fair coin that gives `0` or `2`, of mean `1`, does better than each of
  them.

## Layer 3: numeraires

### 3.1 Numeraires of a class

For a set `𝓔` of functions, `IsNumeraireFor U X 𝓔 P`: `X ∈ 𝓔` and for every `Y ∈ 𝓔` the extended
integral `∫ U'(X) (Y − X) dP` is at most `0` and is not `−∞`. This is the first-order condition for
the maximality of `∫ U(X) dP` in `𝓔`. `IsNumeraire X S P` is the case of the logarithm and of the
e-variables for `S`. *The value `−∞` is excluded* because the extended integral takes it whenever
the integral of the negative part is infinite, also if that of the positive part is.

**Targets.**

1. *Optimality.* `∫ U(Y) dP ≤ ∫ U(X) dP` for `Y ∈ 𝓔` (`IsNumeraireFor.eintegral_utility_le`); for
   the e-variables for `S`, `maxEVarUtility P S U = ∫ U(X) dP`.
2. *Uniqueness.* If `U'` is strictly decreasing on `[0, ∞)`, two numeraires are equal `P`-almost
   everywhere.
3. *Support.* If `U'(0) = ∞` and `1 ∈ 𝓔`, a numeraire is positive `P`-almost everywhere. If `U' > 0`
   on `[0, ∞)`, a numeraire is infinite `P`-almost everywhere where some `Y ∈ 𝓔` is.
4. *The logarithm.* For a finite measure `P`, `X ∈ 𝓔` is a numeraire if and only if
   `∫⁻ Y/X dP ≤ P(0 < X < ∞)` for every `Y ∈ 𝓔` (`isLogNumeraireFor_iff`), and if and only if
   `∫⁻ Y/X dP ≤ ∫⁻ X/X dP` for every `Y ∈ 𝓔`. Then also `∫ log(Y/X) dP ≤ 0`.
5. *When `1` is a numeraire.* For a probability measure `P` and a class `𝓔` as in §1.3, `1` is a
   numeraire if and only if `U'(1) = 0` or every `Y ∈ 𝓔` is an e-variable for `P`. In particular if
   `P ∈ S` and `S` is a sub-probability null, `1` is a numeraire and the maximal expected logarithm
   is `0`.

*Route.* Target 1: the tangent inequality of §2.1. Target 2: §2.1 target 3 for the two numeraires.
Target 4: `U'(X)(Y − X) = Y/X − X/X` for the logarithm.

*Needs:* §1.3, §§2.1–2.3; FDivergencesAndStatisticalInformation §5.1.

**Checks.**

- `S = {Q}` with `P ≪ Q`: the likelihood ratio `dP/dQ` is the numeraire, and
  `∫⁻ Y/(dP/dQ) dP = ∫⁻_{dP/dQ > 0} Y dQ ≤ 1`.
- `S = {Ber q : q ≤ 1/4}` and `P = Ber p` with `p ≥ 1/4`: the numeraire is `4p` at `true` and
  `4(1 − p)/3` at `false`. If `p < 1/4` this function is not an e-variable for `Ber 0 ∈ S`, and the
  numeraire is `1`.
- `S = ∅`: the numeraire for the logarithm is `∞`.

### 3.2 Existence

*Theorem.* Let `𝓔` be a class as in §1.3 and `P` a finite measure.

1. *Bounded utility.* If `U ≤ b` for some real `b`, there is a numeraire for `U`, `𝓔` and `P`
   (`IsEVarClass.exists_isNumeraireFor`).
2. *Logarithm.* There is a numeraire for the logarithm (`IsEVarClass.exists_isLogNumeraireFor`),
   even if `sup ∫ log X dP = ∞`. Hence there is a numeraire of the e-variables for every
   sub-probability null (`exists_isNumeraire`).

A numeraire `numeraire P S` is then chosen. It is an e-variable for `S`, `P`-almost everywhere equal
to every numeraire, and `maxEVarUtility P S EVarUtility.log = ∫ log (numeraire P S) dP`.

*Route* (Larsson–Ramdas–Ruf, Lemmas 2.9 and 2.10). Part 1: take a sequence whose expected utilities
tend to the supremum. By the Komlós lemma (§1.4) and concavity, there are convex combinations of its
tails, still maximizing, which converge `P`-almost everywhere; their lower limit is in `𝓔`, and is a
maximizer by Fatou's lemma, since `U` is bounded above. To have a maximizer that is infinite
wherever this is possible, mix it with the function `Z` of §1.3 target 2 (infinite values of the
maximizer matter where `U' = 0`). The first-order condition follows from the concavity of
`t ↦ ∫ U((1 − t) X + t Y) dP` and monotone convergence as `t ↓ 0`. Part 2: apply part 1 to
`boundedLog N`, for `N = 1, 2, …`, extract convergent convex combinations of the numeraires `X_N`,
and pass to the limit in `∫⁻ Y (1/X_N − 1/(X_N + N)) dP ≤ ∫⁻ X_N (1/X_N − 1/(X_N + N)) dP ≤ P(𝓧)`,
using that `x ↦ 1/x` is convex.

*Needs:* §§1.3–1.4, §§2.1–2.2, §3.1.

**Checks.**

- No domination is needed: on `[0, 1]` with `S` the set of Dirac masses, the e-variables are the
  measurable functions `X ≤ 1`, and `1` is the numeraire for every `P`.
- `S = {δ_0}` on `{0, 1}` and `P = Ber (1/2)`: the numeraire is `1` at `0` and `∞` at `1`, and
  `∫⁻ X/X dP = 1/2 = P(0 < X < ∞)`. The bound `P(𝓧) = 1` for the ratios would not characterize it.
- The supremum may be infinite with a finite numeraire: `Q` uniform on `(0, 1)` and `dP/dQ` with
  `∫ (dP/dQ) log(dP/dQ) dQ = ∞`.

## Layer 4: the reverse information projection

### 4.1 The projection and the effective null

`ripr P S` is the measure with density `(numeraire P S)⁻¹` with respect to `P`. The *effective null*
`effectiveSet S` is the set of the measures `μ` such that `∫⁻ X dμ ≤ 1` for every e-variable `X` for
`S`. `klIntegral μ ν`, in `EReal`, is `∫ log(dμ/dν) dμ` if `μ ≪ ν` and `log(dμ/dν)` is
`μ`-integrable, and `⊤` otherwise. It is Mathlib's `klDiv μ ν` if `μ` and `ν` have the same finite
mass, but not in general: `klDiv` adds `ν(𝓧) − μ(𝓧)`.

**Targets.** For a sub-probability null `S`:

1. *Mass.* `ripr P S` has mass at most `P(0 < numeraire P S < ∞)`, hence at most `P(𝓧)`. If `P` is
   finite and the numeraire is finite `P`-almost everywhere, then `P ≪ ripr P S` and
   `dP/d(ripr P S)` is the numeraire.
2. *Effective null.* `S ⊆ effectiveSet S`; the two sets have the same e-variables, and
   `effectiveSet (effectiveSet S) = effectiveSet S`; its elements have mass at most `1`.
3. *Membership.* For a probability measure `P`, `ripr P S ∈ effectiveSet S`
   (`ripr_mem_effectiveSet`).

*Route.* Target 3 is `∫⁻ Y/X* dP ≤ 1` (§3.1 target 4).

*Needs:* §1.1, §§3.1–3.2; Mathlib `Measure.withDensity`, `MeasureTheory.llr`,
`InformationTheory.klDiv`.

**Checks.**

- *The projection need not be in `S`.* On `Bool`, `S = {Ber (1/4), Ber (3/4)}` and `P = Ber (1/2)`:
  `P` is the average of the two laws, so every e-variable for `S` is one for `P`, the numeraire is
  `1` and `ripr P S = P`.
- *It can lose mass.* `S = {Q}` and `P = Q(· | A)`: the numeraire is `1/Q(A)` on `A`, and `ripr P S`
  is the restriction of `Q` to `A`, of mass `Q(A)`.
- For `S = {δ_0}` and `P = Ber (1/2)` on `{0, 1}`, `ripr P S = ½ δ_0`.

### 4.2 Strong duality

**Targets.** Let `S` be a sub-probability null and `U` the logarithm.

1. For finite `P`, `maxEVarUtility P S U = klIntegral P (ripr P S)`
   (`maxEVarUtility_eq_klIntegral_ripr`).
2. *Weak duality.* For a probability measure `P` and `μ ∈ effectiveSet S`,
   `maxEVarUtility P S U ≤ klIntegral P μ`.
3. *Strong duality.* For a probability measure `P`,
   `maxEVarUtility P S U = min {klIntegral P μ : μ ∈ effectiveSet S}`, attained at `ripr P S`
   (`maxEVarUtility_eq_iInf_klIntegral_effectiveSet`).
4. *A single law.* For probability measures `P`, `Q`, `maxEVarUtility P {Q} U = klDiv P Q`.

*Route.* Target 2: `∫ log(X dμ/dP) dP ≤ log ∫⁻ X (dμ/dP) dP ≤ log 1`, by Jensen's inequality. Target
1: §3.2 and §4.1 target 1; if the numeraire is infinite with positive probability, both sides are
`∞`.

*Needs:* §§3.1–3.2, §4.1; FDivergencesAndStatisticalInformation §5.1.

**Checks.**

- *Mathlib's `klDiv` does not work in target 3.* For `P = Q(· | A)` and `S = {Q}`, the value is
  `−log Q(A)`, equal to `klIntegral P (Q restricted to A)`, while
  `klDiv P (Q restricted to A) = −log Q(A) + Q(A) − 1` is smaller.
- `S = {Ber q : q ≤ 1/4}`, `P = Ber (1/2)`: the projection is `Ber (1/4)`, and the value is
  `klBin (1/2) (1/4) = 0.14384`.
- `S = {Ber (1/4), Ber (3/4)}`, `P = Ber (1/2)`: the value is `0`, while
  `min {klDiv P Q : Q ∈ S} = 0.14384`. Over `S` alone there is a duality gap.

## Layer 5: products and divergences between hypotheses

### 5.1 Products

**Targets.** Let `S`, `T` be sub-probability nulls on `𝓧` and `𝓨`, and
`S × T = {μ.prod ν : μ ∈ S, ν ∈ T}`.

1. *Products of e-variables* for `S` and `T` are e-variables for `S × T`.
2. *Numeraires.* For finite `P`, `Q`, `(x, y) ↦ numeraire P S x · numeraire Q T y` is a numeraire
   for `S × T` and `P.prod Q` (`isNumeraire_prod_numeraire`), and the same for finite products.
3. *Additivity.* For probability measures and the logarithm, the maximal expected utility for
   `P.prod Q` and `S × T` is the sum of the two maximal expected utilities; for finite measures each
   one is multiplied by the mass of the other measure.
4. *Dependent alternatives.* For a finite measure `R` on `𝓧 × 𝓨`, the sum of the maximal expected
   logarithms for its marginals is at most the maximal expected logarithm for `R` and `S × T`.

*Route.* Target 2: for an e-variable `Z` for `S × T`, `x ↦ ∫⁻ Z(x, y)/Y*(y) dQ(y)` is an e-variable
for `S`: exchange the integrals and use that `y ↦ ∫⁻ Z(x, y) dμ(x)` is an e-variable for `T`.

*Needs:* §1.1, §§3.1–3.2; Mathlib `Measure.prod`, `Measure.pi`, `lintegral_lintegral_swap`.

**Checks.**

- `S = T = {Ber (1/4)}` and `P = Q = Ber (1/2)`: the numeraire at `(true, true)` is `4`, and the
  value is `2 · 0.14384`.
- The inequality in target 4 can be strict: for a fair bit `B`, `R` the law of `(B, B)` and
  `S = T = {Ber (1/2)}`, the marginal values are `0` and the joint value is the mutual information
  `log 2`.

### 5.2 Rényi and Chernoff divergences between hypotheses

For sets `S`, `T` of measures and an order `α : ℝ≥0∞`, `α < 1`, with `g_S(R)` the positive part of
`maxEVarUtility R S EVarUtility.log`, and `R` ranging over probability measures:

- `erenyiDiv α S T = (1 − α)⁻¹ inf_R (α g_S(R) + (1 − α) g_T(R))`;
- `echernoffDiv S T = inf_R max(g_S(R), g_T(R))`.

They measure how fast evidence can grow against at least one of the two hypotheses, under the most
difficult law.

**Targets.**

1. *Singletons.* For probability measures and `0 < α < 1`, `erenyiDiv α {P} {Q} = renyiDiv α P Q`;
   and `echernoffDiv {P} {Q} = chernoffDiv 1 P Q`.
2. *Order.* Both are antitone in `S` and in `T`; `(1 − α) erenyiDiv α S T ≤ echernoffDiv S T`;
   `echernoffDiv` is symmetric.
3. *Data processing* for Markov kernels.
4. *Products.* For sub-probability nulls,
   `erenyiDiv α (S₁ × T₁) (S₂ × T₂) = erenyiDiv α S₁ S₂ + erenyiDiv α T₁ T₂`, and `echernoffDiv` is
   subadditive.
5. *Symmetric pairs.* If a measurable involution maps `S` to `T`, then
   `erenyiDiv (1/2) S T = 2 · echernoffDiv S T = 2 inf_R g_S(R)`, where the infimum is over the
   invariant probability measures `R`.

*Route.* Target 1 is the variational formula of the Rényi divergence, with §4.2 target 4. Target 4:
§5.1 targets 3 and 4. Target 5: convexity of `g_S` (§2.3).

*Needs:* §2.3, §4.2, §5.1; FDivergencesAndStatisticalInformation §5.4, §5.7;
RenyiDivergenceAndPrivacy §1.2.

**Checks.**

- If a probability measure is in `S ∩ T`, all these divergences are `0`.
- `S = {Ber (1/2)}`, `T = {Ber (1/4)}`: `erenyiDiv (1/2) S T = 0.06934` and
  `echernoffDiv S T = 0.034688`, a little more than `½ · 0.069336 = 0.034668`.

### 5.3 Bernoulli laws

**Targets.** Let `0 < δ < 1`, and let `S` be the set of the laws `Ber q` with `q ≤ δ`.

1. *E-variables.* `X : Bool → ℝ≥0∞` is an e-variable for `S` if and only if `X false ≤ 1` and
   `δ X true + (1 − δ) X false ≤ 1`.
2. *Numeraire.* For `p ≥ δ` it is the likelihood ratio, `p/δ` at `true` and `(1 − p)/(1 − δ)` at
   `false`; the maximal expected logarithm is `klBin p δ`, as for the null `{Ber δ}`. For `p ≤ δ` it
   is `0`. The symmetric statements for `{Ber q : q ≥ η}`.
3. *Divergences.* For `0 < δ < η < 1`, `T = {Ber q : q ≥ η}` and `α < 1`,
   `erenyiDiv α S T = renyiDiv α (Ber δ) (Ber η)` and
   `echernoffDiv S T = chernoffDiv 1 (Ber δ) (Ber η)`. The first one holds also for `δ = η`.
4. *A symmetric pair.* For `η = 1 − δ`, `δ ≤ 1/2`, `erenyiDiv (1/2) S T = log(1/(4δ(1 − δ)))`, twice
   `echernoffDiv S T`.

*Route.* Target 3: at the optimal `R = Ber r`, `δ ≤ r ≤ η`, so the values for the composite nulls
are the ones for the end points.

*Needs:* §§3.1–3.2, §5.2; FDivergencesAndStatisticalInformation §5.2, §5.4, §5.7; Tau Ceti `klBin`.

**Checks.**

- `δ = 0.1`, `η = 0.9`: `erenyiDiv (1/2) = log(1/0.36) = 1.02165` and
  `echernoffDiv = 0.51083 = klBin (1/2) (1/10)`.
- `δ = 1/4`, `η = 3/4`: `0.28768` and `0.14384`.
- Target 1: the function `(4, 0)` is an e-variable for `δ = 1/4`; `(0, 4/3)` is one for
  `{Ber (1/4)}` and not for `S`, which contains `Ber 0`.

### 5.4 Bounded observations with separated means

**Targets.** Let `δ`, `η ∈ (0, 1)`.

1. *Bounded laws.* For sets `C₁`, `C₂` of real numbers, the divergences of §5.2 between the
   probability measures on `[0, 1]` with mean in `C₁` and those with mean in `C₂` are the
   divergences between the Bernoulli laws with parameter in `C₁` and those with parameter in `C₂`.
   In particular for `δ < η` and `α < 1`, for the means at most `δ` and at least `η`, they are
   `renyiDiv α (Ber δ) (Ber η)` and `chernoffDiv 1 (Ber δ) (Ber η)`.
2. *Separation by a statistic.* Let `S`, `T` be sets of probability measures on `𝓧` and
   `f : 𝓧 → [0, 1]` measurable, with mean at most `δ` under the laws of `S` and at least `η` under
   those of `T`, `δ < η`. Then `renyiDiv α (Ber δ) (Ber η) ≤ erenyiDiv α S T` and
   `chernoffDiv 1 (Ber δ) (Ber η) ≤ echernoffDiv S T`.

*Route.* Target 1: data processing in both directions, for the kernel `x ↦ Ber x` from `[0, 1]` to
`Bool`, which preserves means, and for the inclusion of `{0, 1}` in `[0, 1]`. Target 2: data
processing for `f`.

*Needs:* §§5.2–5.3.

**Checks.**

- A test of `S` against `T` with both error probabilities at most `1/10`, as the statistic `f`,
  gives `echernoffDiv S T ≥ 0.51083`.
- The bound is attained for the Bernoulli laws themselves, with `f` the identity of `{0, 1}`.
- The reduction to Bernoulli laws uses that `f` is bounded: for real random variables with mean
  `≤ 0` and `≥ 1`, all the divergences are `0`: a mean can be changed by moving a small mass far
  away.

## Worked examples

The null `{Ber q : q ≤ 1/4}` against `Ber (1/2)` has the numeraire `(2, 2/3)`, the projection
`Ber (1/4)` and the growth rate `0.14384` (§§2.3–5.3). The null `{Ber (1/4), Ber (3/4)}` against
`Ber (1/2)` has a projection outside the null (§4.1) and a duality gap if the effective null is
replaced with the null (§4.2). The null `{δ_0}` against `Ber (1/2)` has an infinite numeraire
(§3.2).

## Scope and ownership

This roadmap owns e-variables for a set of measures and their relation to tests and p-variables;
classes of functions closed under convex combinations and lower limits; the almost everywhere Komlós
lemma for `[0, ∞]`-valued functions; utilities of an e-value; numeraires, their existence and
uniqueness; the reverse information projection, the effective null and the duality; and the Rényi
and Chernoff divergences between sets of measures.

Left to other roadmaps:

- FDivergencesAndStatisticalInformation owns the extended integral, the variational formula of the
  Rényi divergence, and the divergences between two measures.
- MathematicalStatisticsFoundations owns statistical models, most powerful tests and p-values of
  families of tests.
- GeneralTheoryOfProcesses §3.1 owns the Komlós lemmas in `L²` and `L¹`.
- PortfolioTheory owns the expected utility of wealth, and DiscreteTimeFinance the numeraires of a
  market. No statement here is about a market.

Outside the scope: e-processes, test martingales, sequential tests and confidence sequences;
multiple testing with e-values; and the choice of a prior on a composite alternative.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean` and neighbours: `lintegral`, Fatou's lemma
  `lintegral_liminf_le`, monotone convergence, Markov's inequality `mul_meas_ge_le_lintegral`.
- `Mathlib/Analysis/SpecialFunctions/Log/ENNRealLog.lean`: `ENNReal.log`, an order isomorphism from
  `ℝ≥0∞` to `EReal`.
- `Mathlib/MeasureTheory/Measure/LogLikelihoodRatio.lean`: `llr`;
  `Mathlib/InformationTheory/KullbackLeibler/Basic.lean`: `klDiv`, with the mass correction
  described in §4.1.
- `Mathlib/Probability/Kernel/Defs.lean`: `Kernel`, `IsMarkovKernel`.

### From FDivergencesAndStatisticalInformation

- §5.1: the action of `ℝ≥0` and `ℝ≥0∞` on `EReal`; the algebra of the extended integral
  `erealIntegral`: sums, strict monotonicity, the upper-limit form of Fatou's lemma, `EIntegrable`,
  and the integral against `κ ∘ₘ μ`.
- §5.2: the Rényi divergence of Bernoulli laws. §5.4:
  `(1 − a) renyiDiv a P Q = inf_R (a klDiv R P + (1 − a) klDiv R Q)` over probability measures `R`,
  for probability measures `P`, `Q` and `0 < a < 1`.
- §5.7: `chernoffDiv 1 P Q = inf_R max(klDiv R P, klDiv R Q)`, and its value for Bernoulli laws.

### From RenyiDivergenceAndPrivacy

- §1.2: `renyiDiv`, for all orders `a ≥ 0`.

### From Tau Ceti

- `TauCeti/MeasureTheory/Integral/EReal/Basic.lean`: `erealIntegral`, with `erealIntegral_mono`,
  `erealIntegral_eq_bot_iff` and monotone convergence.
- `TauCeti/InformationTheory/KullbackLeibler/Bernoulli.lean`: `klBin` and `klDiv_bernoulliMeasure`.

## Implementation provenance: Statlib

Almost every target of this roadmap, except those of §1.2, is proved in Lean in
[Statlib](https://github.com/stat-lib/statlib) at commit
[`8c95743db43600d829d675bf3f8675be65e1ef10`](https://github.com/stat-lib/statlib/tree/8c95743db43600d829d675bf3f8675be65e1ef10),
under the Apache 2.0 licence. The table below lists the files behind each section. It is a map, not
a specification: where the roadmap differs from the code (a name, a hypothesis, the place of a
lemma), follow the roadmap.

- **Copy freely.** Rémy Degenne and Gaëtan Serré are the only authors named in the headers of the
  files marked *copy*. They agree to contributors copying and adapting them into Tau Ceti; no
  permission request is needed.
- **Redo the other.** The file marked *redo* names other authors. Do not copy its code. Prove its
  result from the mathematics stated in §1.4.
- **Give credit.** Keep Tau Ceti's usual file header. In every Tau Ceti file that contains copied or
  adapted code, add a `## Provenance` section to the module docstring, for example:

  ```
  ## Provenance

  Adapted from Statlib (https://github.com/stat-lib/statlib), commit
  `8c95743db43600d829d675bf3f8675be65e1ef10`, Apache 2.0, Copyright (c) 2025 Rémy Degenne:
  file `Statlib/EValues/NumeraireExistence.lean` by Rémy Degenne and Gaëtan Serré,
  declarations `IsEVarClass.exists_isNumeraireFor`, `IsEVarClass.exists_isLogNumeraireFor`.
  ```

  Use the copyright year and holder given in the table, and name all the authors it lists for the
  file. Name the source files in the pull request description as well.

| Section | File | Reuse | Authors to credit |
| --- | --- | --- | --- |
| §1.1 | `Statlib/EValues/EVariable.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §1.3 | `Statlib/EValues/EVarClass.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne |
| §1.4 | `Statlib/ForMathlib/MeasureTheory/Komlos.lean` | redo from the mathematics | Rémy Degenne, Jonas Bayer, Simon (Citronhat) |
| §2.1 | `Statlib/EValues/Utility/Basic.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §2.2 | `Statlib/EValues/Utility/Log.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §2.3 | `Statlib/EValues/DPI.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §2.3 | `Statlib/ForMathlib/ISup.lean` | copy (© 2025 Gaëtan Serré) | Gaëtan Serré |
| §3.1 | `Statlib/EValues/Numeraire.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne |
| §3.2 | `Statlib/EValues/NumeraireExistence.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §4.1 | `Statlib/EValues/RIPr.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.1 | `Statlib/EValues/Product.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne |
| §5.2 | `Statlib/EValues/Divergence.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §5.3 | `Statlib/EValues/Bernoulli.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |
| §5.4 | `Statlib/EValues/LowerBound.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, Gaëtan Serré |

The files behind the extended integral (`Statlib/ForMathlib/MeasureTheory/Integral/EReal/` and
`Statlib/ForMathlib/EReal.lean`) and the general lemmas about Bernoulli laws are in the table of
FDivergencesAndStatisticalInformation. When copying, rename `Utility`, `logUtility`,
`boundedLogUtility`, `maxUtility`, `maxRandUtility` and the declarations named after them as said in
the Conventions.

## References

- M. Larsson, A. Ramdas, J. Ruf, *The numeraire e-variable and reverse information projection*, Ann.
  Statist. 53 (2025), 1015–1043; arXiv:2402.18810. Definitions and results of Layers 3 and 4.
- P. Grünwald, R. de Heide, W. Koolen, *Safe testing*, J. R. Stat. Soc. Ser. B 86 (2024), 1091–1128:
  growth-rate optimal e-variables and the reverse information projection.
- A. Ramdas, R. Wang, *Hypothesis testing with e-values*, Foundations and Trends in Statistics,
  2025; arXiv:2410.23614.
- V. Vovk, R. Wang, *E-values: calibration, combination and applications*, Ann. Statist. 49 (2021),
  1736–1754: calibrators (§1.2).
- J. Komlós, *A generalization of a problem of Steinhaus*, Acta Math. Acad. Sci. Hungar. 18 (1967),
  217–229; F. Delbaen, W. Schachermayer, *A general version of the fundamental theorem of asset
  pricing*, Math. Ann. 300 (1994), 463–520, Lemma A1.1: convex combinations of nonnegative functions
  (§1.4).
