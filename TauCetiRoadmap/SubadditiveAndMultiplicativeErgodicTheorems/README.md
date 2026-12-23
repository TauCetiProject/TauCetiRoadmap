# Roadmap: Subadditive and multiplicative ergodic theorems

**Summary.** This roadmap builds the ergodic theory of subadditive processes and of products of
matrices along the orbits of a measure-preserving map, and applies it to random walks,
first-passage percolation and longest common subsequences.

- Fekete's lemma for real subadditive sequences without a lower bound, with limit in `[−∞, ∞)`.
- Kingman's subadditive ergodic theorem: if `f_{m+n} ≤ f_m + f_n ∘ T^m` almost everywhere and the
  positive part of `f_1` is integrable, then `f_n / n` converges almost everywhere to an invariant
  limit in `[−∞, ∞)`; when the growth constant `γ = inf_n (1/n) ∫ f_n` is finite the limit is
  integrable, the convergence holds in `L¹` and the limit has integral `γ`; for ergodic `T` the
  limit is `γ`.
- The `k`-volume growth `‖⋀ᵏ B‖` of a linear map, equal to the product of its `k` largest singular
  values, submultiplicative and log-concave in `k`.
- Linear cocycles `A_n(x) = A(T^{n−1}x) ⋯ A(x)` of invertible operators of a finite-dimensional
  real inner product space with `log⁺‖A‖` and `log⁺‖A⁻¹‖` integrable; the Furstenberg–Kesten
  theorem for every exterior power, which defines the Lyapunov exponents `λ_0 ≥ ⋯ ≥ λ_{d−1}`
  with multiplicity; their invariance, their sum `E[log |det A| | invariant σ-algebra]`, and the
  identification of the extremal ones with the growth rates of the norm and the conorm.
- Exponents at every point, for cocycles that need not be invertible and for derivative cocycles
  of maps and flows: the exponent of a vector, the maximal exponent and its integral. One-frequency
  cocycles over a rotation of the circle, with values in complex matrices: their averaged and
  partial exponents, phase complexification and acceleration; Schrödinger cocycles and discrete
  Schrödinger operators; and the division of the analytic `SL(2, ℂ)` cocycles that are not
  uniformly hyperbolic into subcritical, critical and supercritical ones.
- Oseledets' multiplicative ergodic theorem: almost everywhere every nonzero vector grows at an
  exact exponential rate, which is an exponent, with an invariant filtration by slow subspaces of
  the right dimensions, and the exponents are the growth rates of the singular values; for an
  invertible base, an invariant splitting into Oseledets spaces on which the growth rate is the
  same forward and backward. Oseledets splittings at Lyapunov regular points of cocycles over
  actions of `ℤ^k × ℝ^ℓ`, with coarse Lyapunov exponents, spaces, stable distributions and leaves.
- Products of independent identically distributed invertible matrices: almost surely constant
  exponents and Furstenberg's theorem that, for a strongly irreducible law whose generated
  semigroup is unbounded modulo scalars, the top exponent exceeds the mean exponent
  `(1/d) E log |det g|` (it is positive on `SL(d, ℝ)`); the convolution of a measure on a monoid
  with a measure on a space it acts on, and stationary measures.
- Applications of Kingman's theorem: the Kesten–Spitzer–Whitman theorem that the range of a walk
  with stationary increments grows like `n` times the conditional probability of never returning;
  the time constant of first-passage percolation on `ℤ^d`; and the Chvátal–Sankoff constant of the
  longest common subsequence of two random words.

The roadmap is a synthesis. Kingman's theorem is taken in the forms of Viana (*Lectures on
Lyapunov Exponents*), Viana and Oliveira (*Foundations of Ergodic Theory*), Kallenberg
(*Foundations of Modern Probability*, 3rd ed.) and Durrett (*Probability: Theory and Examples*,
5th ed.); the exterior-power approach to exponents and the singular-value characterisation follow
Barreira (*Lyapunov Exponents*); the multiplicative ergodic theorem combines Viana's statements
with Barreira's proof through exterior powers; Furstenberg's theorem is stated in the generality of
Benoist and Quint (*Random Walks on Reductive Groups*), with Viana's two-dimensional form as the
special case; the applications come from Durrett and Kallenberg. The layers follow proof
dependency, not the organisation of any of these books.

**Place in Tau Ceti.** The roadmap consumes Birkhoff's pointwise ergodic theorem from
[ProbabilisticAndMetricNumberTheory](../ProbabilisticAndMetricNumberTheory/README.md), in its
conditional-expectation form; it enters the sum of the exponents and the range theorem. It consumes
the norm of an exterior power as a product of singular values, with its submultiplicativity, and
Horn's product inequality for complex matrices from
[EigenvalueAndSingularValueInequalities](../EigenvalueAndSingularValueInequalities/README.md),
and Mathlib's Fekete lemma, exterior powers and singular values and Tau Ceti's singular systems
and one-sided path shift. The classical-ergodic-theory roadmap
[ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) (factors, mixing, entropy, natural
extensions) and the hyperbolic-dynamics roadmap
[HyperbolicDynamicsAndThermodynamicFormalism][hdtf] are neighbours: neither treats Kingman's
theorem or Lyapunov exponents, and the second excludes nonuniform hyperbolicity, for which the
exponents of Layers 4 and 5 are the input, and supplies the exponential stable sets from which
the coarse Lyapunov leaves are built, and the partially hyperbolic sets and strong stable sets from
which those of partially hyperbolic actions are built. The roadmap
[BernoulliPercolation](../BernoulliPercolation/README.md) supplies the percolation threshold that
Kesten's characterisation of a zero time constant needs; that characterisation lies in Beyond.

## How to read the build

There are seven layers. Layer 1 is Fekete's lemma in `EReal`. Layer 2 proves Kingman's theorem in
its almost-everywhere, `L¹` and ergodic forms. Layer 3 is linear algebra: the volume growth of a
linear map through exterior powers, whose product formula and submultiplicativity are consumed from
EigenvalueAndSingularValueInequalities §2.4 and whose consequences are proved here. Layer 4 builds
linear cocycles and proves the Furstenberg–Kesten theorem for all exterior powers, which defines
the Lyapunov exponents. It also defines the exponent of a single vector and the maximal exponent
for cocycles that need not be invertible and for derivative cocycles, and the one-frequency theory:
quasi-periodic cocycles with their averaged and partial exponents and acceleration, Schrödinger
cocycles, uniform hyperbolicity and the subcritical, critical and supercritical regimes. Layer 5
proves the multiplicative ergodic theorem in its one-sided and two-sided forms, and ends with
Oseledets splittings at Lyapunov regular points of cocycles over actions of `ℤ^k × ℝ^ℓ`, their
Lyapunov functionals, coarse Lyapunov exponents and distributions, and the coarse Lyapunov leaves
of partially hyperbolic actions. Layer 6 specialises to
products of independent matrices, defines the convolution of a measure on a monoid with a measure
on a space it acts on and the stationary measures, and proves Furstenberg's positivity theorem.
Layer 7 applies Layer 2 to the range of a random walk, first-passage percolation and longest
common subsequences.
Layer 3 depends only on the library and EigenvalueAndSingularValueInequalities §2.4, and Layer 7
only on Layers 2 and 6.1, so they can be built in parallel with Layers 4–5.

Each subsection states its targets, with locators into the sources for the results taken from
them and a proof route where the proof is not immediate; a target with a Lean name is a
declaration in `Suggested.lean`. Each subsection ends with a *Needs:* line naming what it uses.
Locators give the theorem or section number and the printed page.

## Conventions

- **Systems.** A system is a map `T : Ω → Ω` with `MeasurePreserving T μ μ` for a probability
  measure `μ` (`IsProbabilityMeasure μ`). Iterates are `T^[n]`. Invariance of a function `g`
  means `g ∘ T =ᵐ[μ] g`; the invariant σ-algebra is `MeasurableSpace.invariants T`. Ergodicity is
  Mathlib's `Ergodic T μ`. For the two-sided theorem the base is `T : Ω ≃ᵐ Ω`.
- **Subadditive processes** are indexed by `n ≥ 1`. The inequality
  `f (m + n) ≤ f m + f n ∘ T^[m]` is required almost everywhere, separately for each pair
  `m, n ≥ 1`; the term `f 0` is never used. Every hypothesis of integrability is for `n ≥ 1`.
- **Infinite values.** A limit that can be `−∞` is stated in `EReal`, through the coercion from
  `ℝ`; the growth constant `γ` is an `EReal` infimum over `n ≥ 1`. A rate that can be `+∞` (the
  time constant of first-passage percolation) is stated in `ℝ≥0∞` with lower Lebesgue integrals.
  Bochner integrals appear only for integrable functions. A measurable function `φ` with values in
  `[−∞, ∞]` whose positive part has finite lower Lebesgue integral has the integral
  `∫ φ⁺ − ∫⁻ φ⁻` in `[−∞, ∞)` (4.4, 4.5).
- **Operators.** Unless a section says otherwise, `E` is a finite-dimensional real inner product
  space of dimension `d` (`finrank ℝ E`); operators are `E →L[ℝ] E` with the operator norm. The
  inverse is `Ring.inverse`, which is the inverse on units. `log⁺` is `Real.posLog`. A cocycle
  generator `A` satisfies, unless a section says otherwise, `AEStronglyMeasurable A μ`,
  `IsUnit (A x)` for almost every `x`, and integrability of `log⁺ ‖A‖` and `log⁺ ‖A⁻¹‖`; no
  measurable structure on the operator space is needed for this.
  Layer 6, where operators are random variables, puts the Borel σ-algebra on `E →L[ℝ] E`.
- **Exterior powers.** `⋀[ℝ]^k E` carries Mathlib's inner product
  (`exteriorPower.inner_ιMulti_ιMulti`: the Gram determinant on wedges), and `‖⋀ᵏ B‖` is the
  operator norm of `exteriorPower.map k B`. For `k > d` the power is `0`; for `k = 0` it is `1`.
- **Exponents.** `lyapunovSum A T k x` is the growth rate of `‖⋀ᵏ A_n(x)‖`, defined with
  Mathlib's `limUnder` and meaningful where the limit exists; `lyapunovExponent A T i x` is
  `lyapunovSum A T (i + 1) x − lyapunovSum A T i x`. Exponents are indexed from `0`, listed with
  multiplicity, and decreasing: `λ_0` is the top exponent. Singular values are Mathlib's
  `LinearMap.singularValues`, indexed from `0`, decreasing, and `0` from index `d` on.
- **Logarithms.** `Real.log 0 = 0` in Mathlib. Outside 4.4, 4.5 and 5.6, logarithms of norms are
  taken only of invertible cocycles, where every `‖⋀ᵏ A_n(x)‖` with `k ≤ d` is positive, so this
  value never enters. In 4.4, 4.5 and 5.6, where a norm, a product of singular values or a
  distance may vanish, the logarithm is `ENNReal.log` of it as an element of `ℝ≥0∞`, valued in
  `EReal` with `log 0 = −∞`.
- **Path space.** One-sided path space is `ℕ → S` with Tau Ceti's shift `TauCeti.Probability.shift`
  and the product law `Measure.infinitePi fun _ ↦ ν`.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems`.

## Layer 1: Subadditive sequences

### 1.1 Fekete's lemma without a lower bound

Mathlib's `Subadditive.tendsto_lim` proves that `u n / n` converges for a subadditive real
sequence when `u n / n` is bounded below. Kingman's theorem needs the version without a bound.

**Targets.**

- **Fekete in `EReal`** (`tendsto_div_ereal_of_subadditive`): for `u : ℕ → ℝ` with
  `Subadditive u`, `u n / n` converges in `EReal` to `inf_{n ≥ 1} u n / n`, which may be `⊥`.
  Viana, Lemma 3.4, p. 21; Kallenberg, Lemma 25.19, p. 570.
- **Superadditive form** (prose target): for superadditive `u`, `u n / n` converges in `EReal` to
  `sup_{n ≥ 1} u n / n`, possibly `⊤`. It is the statement for `−u`.

**Proof route.** Kallenberg's: for fixed `k`, `u n ≤ ⌊n/k⌋ u k + max_{j < k} u j`, so
`limsup u n / n ≤ u k / k` for every `k ≥ 1`; and `inf ≤ liminf` is trivial. When the infimum is
finite this is `Subadditive.tendsto_lim`, whose limit is `Subadditive.lim`.

**Checks.**

- `u n = −n²` is subadditive (`−(m + n)² ≤ −m² − n²`) and `u n / n = −n` tends to `⊥`, the
  infimum; Mathlib's bounded form does not apply to it.
- `u n = n²` is superadditive and not subadditive (`4 > 1 + 1` at `m = n = 1`).

*Needs:* `Subadditive`, `Subadditive.tendsto_lim`.

## Layer 2: Kingman's subadditive ergodic theorem

### 2.1 Subadditive processes

**Definition.** `IsSubadditiveProcess μ T f` holds for `f : ℕ → Ω → ℝ` when each `f n`, `n ≥ 1`,
is almost everywhere strongly measurable and `f (m + n) ≤ f m + f n ∘ T^[m]` almost everywhere for
all `m, n ≥ 1`. The growth constant `subadditiveRate μ f` is
`inf_{n ≥ 1} (∫ f n ∂μ) / n` in `EReal`; it is used for processes with integrable terms.

**Targets.**

- **Birkhoff sums** (`isSubadditiveProcess_birkhoffSum`): for almost everywhere strongly measurable
  `φ`, the Birkhoff sums `birkhoffSum T φ n` form a subadditive process (with equality).
  Viana, Example 3.1, p. 21; Viana and Oliveira, Example 3.3.1, p. 78.
- **Closure** (prose target): the sum of a subadditive process and the Birkhoff sums of an
  integrable function is a subadditive process; so is the pointwise maximum of a subadditive
  process and `n ↦ c n` for a constant `c`, which is Kallenberg's truncation (p. 572).

**Checks.**

- `f n = −n²` (constant in `x`) is a subadditive process with `γ = ⊥`, the case the `EReal`
  statements of 2.2, 2.3 and 2.5 are written for.
- The norms `log ‖A_n‖` of a cocycle form a subadditive process (Layer 4), but the entries
  `log (A_n)₀₀` of products of positive matrices are superadditive, not subadditive
  (Durrett, Example 6.5.1, p. 300); the sign convention matters.

*Needs:* `birkhoffSum`, `MeasurePreserving`.

### 2.2 Expectations

**Targets.**

- **Growth of expectations** (`IsSubadditiveProcess.tendsto_integral_div`): for an integrable
  subadditive process, `(∫ f n) / n → subadditiveRate μ f` in `EReal`. Durrett, Thm 6.4.1(a),
  pp. 296–297; Kallenberg, Thm 25.20(i), p. 570.

**Proof route.** By measure preservation `∫ f n ∘ T^[m] = ∫ f n`, so `n ↦ ∫ f n` is subadditive
on `n ≥ 1`; apply 1.1 to the sequence extended by `0` at `n = 0`.

*Needs:* 1.1; `MeasureTheory.MeasurePreserving.integral_comp'`.

### 2.3 Almost-everywhere convergence

**Targets.**

- **Kingman's theorem** (`IsSubadditiveProcess.ae_tendsto`): if the positive part of `f 1` is
  integrable, there is an almost everywhere measurable `g : Ω → EReal`, invariant, almost
  everywhere different from `⊤`, with integrable positive part, such that
  `f n x / n → g x` in `EReal` for almost every `x`. Viana, Thm 3.3, p. 21; Viana and Oliveira,
  Thm 3.3.3, p. 78; Kallenberg, Thm 25.20(i), p. 570.

**Proof route.** Viana's route (§§3.1.1–3.1.4, pp. 21–27), which does not use Birkhoff's
theorem and is the Avila–Bochi proof of Viana and Oliveira (p. 79): `f n ≤ ∑_{j < n} f 1 ∘ T^j`
controls the positive parts; `φ₋ = liminf f n / n` is invariant (`φ₋ ∘ T ≥ φ₋` and measure
preservation); the fundamental lemma (§3.1.2, p. 23) covers orbit segments by blocks on which
`f` is close to `n φ₋` when `φ₋ > −∞`, giving `∫ φ₋ ≥ γ`, and §3.1.4 bounds `φ₊ = limsup f n / n`
by `γ` from above; truncation at `−K n` (2.1, Closure) removes the assumption `φ₋ > −∞`.
Kallenberg's route through Birkhoff's theorem and a stationary coupling (pp. 571–572) is an
alternative.

*Needs:* 1.1, 2.1, 2.2.

### 2.4 Convergence in `L¹`

**Targets.**

- **`L¹` form** (`IsSubadditiveProcess.tendsto_L1`): for an integrable subadditive process with
  `γ > ⊥`, the limit is a real integrable invariant function `g`, `f n / n → g` almost
  everywhere and in `L¹`, and `∫ g = γ`. Durrett, Thm 6.4.1(b), p. 297; Kallenberg,
  Thm 25.20(ii), p. 570; Viana, Thm 3.3, p. 21 (the integral identity).

**Proof route.** Kallenberg, pp. 571–572: the bound `γ > −∞` with `f n⁺ ≤ ∑ f 1⁺ ∘ T^j` gives
uniform integrability of `f n / n` from both sides; Vitali (`tendsto_Lp_finite_of_tendsto_ae`)
turns the almost-everywhere limit of 2.3 into an `L¹` limit, and the integrals converge to `γ` by
2.2.

*Needs:* 2.2, 2.3; Mathlib uniform integrability and Vitali's theorem.

### 2.5 The ergodic case

**Targets.**

- **Ergodic limit** (`IsSubadditiveProcess.ae_tendsto_rate_of_ergodic`): for ergodic `T` and an
  integrable subadditive process, `f n x / n → γ` in `EReal` for almost every `x`, also when
  `γ = ⊥`. Durrett, Thm 6.4.1(c), p. 297; Kallenberg, Thm 25.20(iii), p. 570.

**Proof route.** The limit of 2.3 is invariant, hence almost everywhere constant; when `γ > ⊥` its
integral is `γ` by 2.4; when `γ = ⊥`, the truncations `max (f n) (−K n)` have limits
`max(g, −K)` with integrals `γ_K ↓ ⊥`, so the constant is `⊥`.

**Checks.**

- For `T` the identity on a two-point space with mass `1/2` each (not ergodic) and
  `f n x = n · φ x` with `φ = (0, 2)`, the limit is `φ`, not the constant `γ = 1`: ergodicity is
  needed.

*Needs:* 2.3, 2.4; Mathlib `Ergodic`.

## Layer 3: Volume growth of linear maps

### 3.1 Exterior-power norms (consumed)

**Definition.** For `B : E →L[ℝ] F` between finite-dimensional real inner product spaces,
`wedgeNorm k B` is the operator norm of `exteriorPower.map k B` on `⋀[ℝ]^k E` with Mathlib's inner
product, written as the expression `‖LinearMap.toContinuousLinearMap (exteriorPower.map k B)‖`
that EigenvalueAndSingularValueInequalities §2.4 uses, so that its theorems apply to `wedgeNorm`
by unfolding. It is the largest factor by which `B` multiplies `k`-dimensional volumes. Barreira,
(7.1), p. 137.
*In Tau Ceti:* `ContinuousLinearMap.wedgeNorm`.

**Consumed from EigenvalueAndSingularValueInequalities §2.4**, not restated here:

- `‖⋀ᵏ B‖` is the product `σ_0(B) ⋯ σ_{k−1}(B)` of the `k` largest singular values, `1` at
  `k = 0` and `0` beyond the rank (Barreira, (7.2), p. 138, states the same identity);
- submultiplicativity `‖⋀ᵏ (C ∘ B)‖ ≤ ‖⋀ᵏ C‖ ‖⋀ᵏ B‖`.

Both are stated there for linear maps between finite-dimensional real inner product spaces; here
they are applied to the underlying linear maps of continuous linear maps.

### 3.2 Consequences for volume growth

**Targets.**

- **Degree one**: `‖⋀¹ B‖ = ‖B‖`. Barreira, p. 138.
  *In Tau Ceti:* `ContinuousLinearMap.wedgeNorm_one`.
- **Top degree**: for an endomorphism, `‖⋀ᵈ B‖ = |det B|`.
  *In Tau Ceti:* `ContinuousLinearMap.wedgeNorm_finrank`.
- **Log-concavity**:
  `‖⋀ᵏ B‖ ‖⋀ᵏ⁺² B‖ ≤ ‖⋀ᵏ⁺¹ B‖²`, so `k ↦ log ‖⋀ᵏ B‖` is concave where positive.
  *In Tau Ceti:* `ContinuousLinearMap.wedgeNorm_mul_wedgeNorm_le_sq`.
- **Positivity**: for invertible `B` and `k ≤ d`, `‖⋀ᵏ B‖ > 0`.
  *In Tau Ceti:* `ContinuousLinearMap.wedgeNorm_pos`, for every injective `B`.

**Proof route.** All four come from the product formula of 3.1. Degree one: the product is
`σ_0(B)`, the largest singular value, which is `‖B‖` (Tau Ceti's
`LinearMap.norm_apply_le_singularValues_mul_norm` at index `0`, with equality at the first right
singular vector `LinearMap.rightSingularBasis`). Top degree: the product of all singular values
is `|det B|` (`LinearMap.det` on the line `⋀ᵈ E`, or `det (B* B) = ∏ σ_i²`). Log-concavity is
`σ_{k+1} ≤ σ_k` (`LinearMap.singularValues_antitone`); positivity is `σ_{d−1} > 0` for
invertible `B`.

**Checks.**

- `B = diag(3, 2, 1)`: `‖⋀¹ B‖ = 3`, `‖⋀² B‖ = 6`, `‖⋀³ B‖ = 6 = det B`.
- For `B = [[0, 1], [0, 0]]` (nilpotent), `‖⋀¹ B‖ = 1` and `‖⋀² B‖ = 0`, while the spectral
  radius is `0`: the volume growth sees singular values, not eigenvalues.
- For `k > d`, `‖⋀ᵏ B‖ = 0`, matching the empty tail of singular values; for `k = 0` it is `1`.

*Needs:* 3.1 (EigenvalueAndSingularValueInequalities §2.4); `LinearMap.singularValues`,
`LinearMap.singularValues_antitone`, `LinearMap.det`; Tau Ceti `LinearMap.rightSingularBasis`,
`LinearMap.norm_apply_le_singularValues_mul_norm`.

## Layer 4: Linear cocycles and the Furstenberg–Kesten theorem

### 4.1 Cocycles

**Definition.** For a generator `A : Ω → M` with values in a monoid `M`, `cocycle A T n x` is the
product `A(T^{n−1} x) ⋯ A(x)`, by recursion with `cocycle A T 0 x = 1`. For operators the product is
composition, `A(T^{n−1} x) ∘ ⋯ ∘ A(x)` with `cocycle A T 0 x = id`. The cocycle identity below holds
in every monoid, with the product in place of `∘`; the subadditivity target is for the operators
`E →L[ℝ] E` of the Conventions; 4.4, 4.5 and 4.6 also use complex square matrices, invertible or
not.
*In Tau Ceti:* `TauCeti.cocycle`.

**Targets.**

- **Cocycle identity**: `A_{m+n}(x) = A_n(T^m x) ∘ A_m(x)`. Viana, p. 21 (Example 3.2).
  *In Tau Ceti:* `TauCeti.cocycle_add`.
- **Subadditivity** (`isSubadditiveProcess_log_wedgeNorm`): for an almost everywhere invertible
  generator, `n ↦ log ‖⋀ᵏ A_n‖` is a subadditive process, for every `k`. Barreira, (10.6),
  p. 207; Viana, Example 3.2, p. 21 (for `k = 1`).
  *In Tau Ceti:* the two conditions of 2.1,
  `MeasureTheory.AEStronglyMeasurable.log_wedgeNorm_cocycle` and
  `MeasureTheory.QuasiMeasurePreserving.ae_log_wedgeNorm_cocycle_add_le`.

**Proof route.** Induction on `n`; then submultiplicativity (3.1, from
EigenvalueAndSingularValueInequalities §2.4) and positivity (3.2), almost everywhere along the
orbit by measure preservation. For `k > d` both sides are `0`.

**Checks.**

- For a constant generator `A x = B`, `cocycle A T n x = Bⁿ`.
  *In Tau Ceti:* `TauCeti.cocycle_const`.

*Needs:* 2.1, 3.1 (EigenvalueAndSingularValueInequalities §2.4), 3.2.

### 4.2 Exponents

**Definitions.** `lyapunovSum A T k x` is the limit of `(1/n) log ‖⋀ᵏ A_n(x)‖` and
`lyapunovExponent A T i x` is `lyapunovSum A T (i + 1) x − lyapunovSum A T i x`. The exponent of a
single vector and the maximal exponent, at every point and for every cocycle, are those of 4.4.

**Targets.** Assume an almost everywhere invertible generator with `log⁺ ‖A‖` and
`log⁺ ‖A⁻¹‖` integrable.

- **Furstenberg–Kesten for every exterior power** (`tendsto_lyapunovSum`): for each `k`,
  `(1/n) log ‖⋀ᵏ A_n‖` converges almost everywhere and in `L¹` to `lyapunovSum A T k`, which is
  integrable and invariant, and `(1/n) ∫ log ‖⋀ᵏ A_n‖ → ∫ lyapunovSum A T k`. Viana, Thm 3.12,
  p. 28 (for `k = 1`); Barreira, Thm 10.1.8 and its proof, (10.7), pp. 207–208.
- **Extremal exponents** (`tendsto_log_norm_cocycle`): for `E ≠ 0`, `(1/n) log ‖A_n‖ → λ_0` and
  `(1/n) log ‖A_n⁻¹‖⁻¹ → λ_{d−1}` almost everywhere. Viana, Thm 3.12, p. 28; Barreira,
  (10.8)–(10.9), p. 208.

**Proof route.** `|log ‖⋀ᵏ A‖| ≤ k (log⁺ ‖A‖ + log⁺ ‖A⁻¹‖)` by the product formula of 3.1, so the
process of 4.1 is integrable with `γ > −∞`; apply 2.3–2.4. For the extremes, `‖⋀¹ B‖ = ‖B‖` and
`‖B⁻¹‖⁻¹ = σ_{d−1}(B) = ‖⋀ᵈ B‖ / ‖⋀ᵈ⁻¹ B‖` by the product formula of 3.1.

**Checks.**

- On a one-point space with `A = diag(2, 1/2)`: `λ_0 = log 2`, `λ_1 = −log 2`.
- With `A = [[1, 1], [0, 1]]` (a Jordan block): `‖Aⁿ‖ ≍ n`, so `λ_0 = λ_1 = 0`; polynomial growth
  is invisible to the exponents (numerically `(1/n) log ‖Aⁿ‖ ≈ 1.4 · 10⁻⁵` at `n = 10⁶`).

*Needs:* 2.3, 2.4, 3.1 (EigenvalueAndSingularValueInequalities §2.4), 3.2, 4.1; `Real.posLog`,
`Ring.inverse`.

### 4.3 Order, invariance and the determinant

**Targets.** Same hypotheses.

- **Order** (`lyapunovExponent_antitone`): almost everywhere `λ_j ≤ λ_i` for `i ≤ j < d`.
- **Sum** (`sum_lyapunovExponent`): `∑_{i < d} λ_i` is almost everywhere the conditional
  expectation of `log |det A|` on the invariant σ-algebra. Viana, (4.40), p. 56.
- **Invariance** (`lyapunovExponent_comp_ae`): `λ_i ∘ T = λ_i` almost everywhere, and for ergodic
  `T` each `λ_i` is almost everywhere constant. Viana, Thm 4.1(a), p. 39.

**Proof route.** Order: 3.2 log-concavity passes to the limits. Sum: `lyapunovSum A T d` is the
limit of `(1/n) log |det A_n| = (1/n) ∑_{j < n} log |det A| ∘ T^j` (3.2, top degree, and
`LinearMap.det_comp`), which is Birkhoff's theorem from ProbabilisticAndMetricNumberTheory §4.1 for
the integrable function `log |det A|` (`|log |det A|| ≤ d (log⁺ ‖A‖ + log⁺ ‖A⁻¹‖)`). Invariance:
from the invariance of `lyapunovSum` in 4.2.

**Checks.**

- For `|det A| = 1` the exponents sum to `0`; for `A = 2 · id` on `ℝ²` all exponents equal `log 2`
  and their sum `2 log 2 = log det A`.

*Needs:* 3.2, 4.2; ProbabilisticAndMetricNumberTheory §4.1; `MeasurableSpace.invariants`,
`MeasureTheory.condExp`, `LinearMap.det_comp`.

### 4.4 Exponents of vectors and the maximal exponent

The exponents of 4.2 are limits that exist almost everywhere for invertible cocycles with
integrable logarithms. The exponent of a single vector and the maximal exponent are upper limits,
defined at every point, for every cocycle, invertible or not, and for derivative cocycles of maps
and flows. The slow subspace `V_t(x)` of 5.1 is the set of the `v` with `χ(x, v) ≤ t`.

**Definitions.** Let `V` be a finite-dimensional normed space over `ℝ` or `ℂ` and `F = (F_t)` a
family of linear maps `F_t : V → W_t` into normed spaces, indexed by `t ∈ ℕ` or by real `t ≥ 0`.
The exponent of `v ∈ V` is `χ(F, v) = limsup_{t→∞} t⁻¹ log ‖F_t v‖` and the maximal exponent is
`χ(F) = limsup_{t→∞} t⁻¹ log ‖F_t‖`, both in `[−∞, ∞]` with `log 0 = −∞` (Conventions). The
families are:

- the cocycle of 4.1 at `x`, for a generator with values in the operators of `V`, among them the
  complex matrices `Matrix (Fin k) (Fin k) ℂ` acting on `ℂ^k`, invertible or not:
  `χ(x, v) = χ((A_n(x))_n, v)` and `χ(x) = χ((A_n(x))_n)`;
- its restriction to a subspace `W` at a point `x` with `A(T^j x) W ⊆ W` for all `j`: the top
  exponent `χ_W(x)` is the maximal exponent of `(A_n(x)|_W)_n`, and `χ_W(x) = −∞` for `W = 0`,
  where every operator norm is `0`. For products of independent invertible matrices of one law
  with finite first moment, over the Bernoulli shift, and `W ≠ 0` invariant under the closed
  semigroup generated by the support of the law, `χ_W` is almost everywhere the top exponent
  `λ_1(W)` of Aoun and Sert (p. 2); their Theorem 1.5(ii), p. 4, applies `λ_1` to `W′ ∩ W`, which
  may be `0`, and is read with this convention;
- the derivative cocycle of a C¹ map `f : M → M` of a C¹ manifold modelled on a finite-dimensional
  real normed space, whose tangent spaces carry a continuous Riemannian metric (Mathlib's
  `Bundle.ContinuousRiemannianMetric`, registered through `Bundle.RiemannianBundle`):
  `F_n = D_x(f^n) : T_x M → T_{f^n x} M`, the `mfderiv` of `f^[n]` at `x`, which by the chain rule
  is `D_{f^{n−1} x} f ∘ ⋯ ∘ D_x f`. For a C¹ map of an open subset of `ℝ^d` that maps a set `D`
  into itself, this is the cocycle of 4.1 over `f` restricted to `D`, generated by the Fréchet
  derivative;
- the derivative cocycle of a flow `g` (Mathlib's `Flow ℝ M`) whose time-`t` maps are C¹:
  `F_t = D_x(g^t)` for real `t ≥ 0`.

For a probability `μ` with `MeasurePreserving T μ μ` and an almost everywhere strongly measurable
generator with `log⁺ ‖A‖` integrable, the integrated maximal exponent is
`χ(μ) = ∫ χ(x) dμ(x) ∈ [−∞, ∞)`, the integral of the Conventions, which the second target
defines. For a C¹ map `f` of a compact manifold `M` as above and a Borel probability `μ` on `M`,
the integrated maximal exponent of the derivative cocycle is `χ(μ) = ∫ χ(x) dμ(x) ∈ [−∞, ∞)` in
the same sense, with `χ(x)` the maximal exponent of `(D_x(f^n))_n`; the second target defines it.

**Targets.**

- **Vector exponents** (prose target): `χ(F, c v) = χ(F, v)` for `c ≠ 0` and
  `χ(F, v + w) ≤ max(χ(F, v), χ(F, w))`, so `{v : χ(F, v) ≤ s}` is a subspace for every `s`;
  `χ(F, v) ≤ χ(F)`, and `χ(F)` is the largest `χ(F, e_i)` for every basis `(e_i)` of `V`, hence
  the largest exponent of a vector. For the cocycles of 4.1, `χ(T x, A(x) v) = χ(x, v)` for every
  generator, invertible or not.
- **Finiteness** (prose target): if `log⁺ ‖A‖` is integrable, `χ` is almost everywhere measurable
  and the integral of its positive part is at most `∫ log⁺ ‖A‖ dμ`; for a C¹ map of a compact
  manifold, `x ↦ ‖D_x(f^n)‖` is continuous for each `n`, so `χ` is a Borel function, and
  `χ ≤ max_y log⁺ ‖D_y f‖` everywhere.
- **Agreement with 4.2** (prose target): under the hypotheses of 4.2 and for `E ≠ 0`, `χ = λ_0`
  almost everywhere and `χ(μ) = ∫ λ_0 dμ`.

**Proof route.** `‖F_t v‖ ≤ ‖F_t‖ ‖v‖`, and `‖F_t‖ ≤ C max_i ‖F_t e_i‖` with `C` depending only on
the basis and the norm of `V`; the logarithm of a maximum of finitely many terms is the maximum of
their logarithms. Invariance: `A_{n+1}(x) = A_n(T x) A(x)` (4.1) and `(n + 1)/n → 1`. Finiteness:
`log ‖A_n‖ ≤ ∑_{j<n} log⁺ ‖A‖ ∘ T^j`, whose averages converge almost everywhere, by Birkhoff's
theorem of ProbabilisticAndMetricNumberTheory §4.1, to the conditional expectation of
`log⁺ ‖A‖` on the invariant σ-algebra. On a compact manifold, `D_x(f^n)` is continuous in `x` in
local trivialisations and so is the metric at `x` and at `f^n x`, and the chain rule gives
`‖D_x(f^n)‖ ≤ (max_y ‖D_y f‖)^n`. Agreement: the extremal exponents of 4.2.

**Checks.**

- The constant cocycle `diag(2, 1/3)`: `χ(e₁) = log 2`, `χ(e₂) = −log 3` and `χ = log 2`. The
  constant nilpotent `[[0, 1], [0, 0]]` has `A_n = 0` for `n ≥ 2`, so `χ(v) = χ = −∞` for every
  `v`.
- The cat map `[[2, 1], [1, 1]]` of `ℝ²/ℤ²` with the flat metric has constant derivative: at every
  point `χ = log((3 + √5)/2)`, attained by every vector off the stable eigenline, whose nonzero
  vectors have exponent `−log((3 + √5)/2)`.
- On a compact manifold two continuous Riemannian metrics satisfy `K⁻¹ |v| ≤ |v|' ≤ K |v|` for a
  constant `K`, and `t⁻¹ log K → 0`: the exponents do not depend on the metric.
- On the unit circle of `ℂ` with arc length, `h(z) = (2z + 1)/(z + 2)` fixes `−1` and `1`, where it
  multiplies arc length by `|h'(z)| = 3/|z + 2|²`, that is by `3` and `1/3`. So
  `χ(δ_{−1}) = log 3`, `χ(δ_1) = −log 3` and `χ(½ δ_{−1} + ½ δ_1) = 0`, while for this last measure
  `n⁻¹ log ∫ ‖D_x(h^n)‖ dμ(x) = n⁻¹ log((3ⁿ + 3⁻ⁿ)/2) → log 3`: the exponent is integrated, not
  the norm.

*Needs:* 4.1, 4.2; ProbabilisticAndMetricNumberTheory §4.1; Mathlib `ENNReal.log`, `mfderiv`,
`Bundle.ContinuousRiemannianMetric`, `Bundle.RiemannianBundle`, `Flow`.

### 4.5 Quasi-periodic cocycles

**Definitions.** `𝕋 = ℝ/ℤ` is Mathlib's `UnitAddCircle` with its Lebesgue probability measure, and
`R_α x = x + α` for `α ∈ ℝ`. A one-frequency (quasi-periodic) cocycle `(α, A)` is a continuous
`A : 𝕋 → Matrix (Fin k) (Fin k) ℂ`, `k ≥ 1`, invertible or not. It acts on `𝕋 × ℂ^k` by the skew
product `(x, w) ↦ (x + α, A(x) w)`, whose `n`-th iterate is `(x, w) ↦ (x + nα, A_n(x) w)` with
`A_n = cocycle A R_α n` (4.1), that is `A_n(x) = A(x + (n − 1)α) ⋯ A(x)`. Matrices carry the
operator norm of the Euclidean norm of `ℂ^k`. The cocycle is analytic on the strip of width
`h > 0` when `x ↦ A(x mod 1)` extends to a `1`-periodic map `Ã` on `{z ∈ ℂ : |Im z| < h}` with
holomorphic entries; the extension is unique, and for `|ε| < h` the phase complexification
`A_ε(x) = Ã(x + iε)` is a one-frequency cocycle, analytic on the strip of width `h − |ε|` (Avila,
§1.3, pp. 6–7, for `SL(2, ℂ)`). The averaged exponent is
`L(α, A) = inf_{n ≥ 1} n⁻¹ ∫_𝕋 log ‖A_n(x)‖ dx`, in `[−∞, ∞)`, with `log 0 = −∞` and the integral
of the Conventions (`log ‖A_n‖` is bounded above); Avila, (4), p. 2, defines it as the limit of the
target below. For `0 ≤ j ≤ k`, the sum of the first `j` exponents is
`L^j(α, A) = inf_{n ≥ 1} n⁻¹ ∫_𝕋 log (σ_0(A_n(x)) ⋯ σ_{j−1}(A_n(x))) dx ∈ [−∞, ∞)`, where
`σ_0 ≥ σ_1 ≥ ⋯` are the singular values (`LinearMap.singularValues`) of the matrix acting on
Euclidean `ℂ^k` (`Matrix.toEuclideanLin`), continuous in `x` and each at most `‖A_n(x)‖`;
`L^0 = 0`, and `L^1 = L` since `σ_0(B) = ‖B‖`. For `1 ≤ j ≤ k` the `j`-th exponent is
`L_j(α, A) = L^j(α, A) − L^{j−1}(α, A)` when `L^{j−1}(α, A) > −∞`, and `−∞` otherwise.
Equivalently, by the target below, both are limits in `[−∞, ∞)`:
`L^j(α, A) = lim_{n→∞} n⁻¹ ∫_𝕋 log (σ_0(A_n(x)) ⋯ σ_{j−1}(A_n(x))) dx` and
`L_j(α, A) = lim_{n→∞} n⁻¹ ∫_𝕋 log σ_{j−1}(A_n(x)) dx`, the averaged growth rate of the `j`-th
singular value.

**Targets.**

- **Averaged exponent as a limit** (prose target): `n⁻¹ ∫_𝕋 log ‖A_n(x)‖ dx → L(α, A)`.
- **Partial exponents as limits** (prose target): for `0 ≤ j ≤ k`,
  `n⁻¹ ∫_𝕋 log (σ_0(A_n(x)) ⋯ σ_{j−1}(A_n(x))) dx → L^j(α, A)`, and for `1 ≤ j ≤ k`,
  `n⁻¹ ∫_𝕋 log σ_{j−1}(A_n(x)) dx → L_j(α, A)`, in `[−∞, ∞)`; hence `L_1 ≥ L_2 ≥ ⋯ ≥ L_k`.
- **Agreement with 4.4** (prose target): if every `A(x)` is invertible, `L(α, A)` is the
  integrated maximal exponent `χ(μ)` of 4.4 for the cocycle over `R_α` and the Lebesgue measure
  `μ`, and `n⁻¹ log ‖A_n(x)‖ → χ(x)` for almost every `x`.
- **Complexification** (prose target): `(A_n)_ε = (A_ε)_n` for `|ε| < h`; if `A` has values in
  `SL(k, ℂ)`, so has every `A_ε`, and `L(α, A_ε) ≥ 0`.

**Proof route.** Lebesgue measure is invariant under `R_α`, so `a_n = ∫ log ‖A_n‖` is subadditive
by the cocycle identity of 4.1: if some `a_m` is `−∞`, every later term is, and otherwise 1.1
applies. For invertible `A`, continuity on the compact `𝕋` bounds `log ‖A‖` and `log ‖A⁻¹‖`, so
`log ‖A_n‖` is a real integrable subadditive process (2.1) with `γ > −∞`, and 2.4 gives the limit
and its integral. For the partial exponents, `σ_0(B) ⋯ σ_{j−1}(B)` is submultiplicative in `B`
over `ℂ` (Horn's product inequality, EigenvalueAndSingularValueInequalities §5.2), so
`n ↦ ∫ log (σ_0(A_n) ⋯ σ_{j−1}(A_n))` is subadditive and converges as for `j = 1`. The limits of
the `L_j` follow by subtraction where `L^{j−1} > −∞`, every term
`n⁻¹ ∫ log (σ_0(A_n) ⋯ σ_{j−2}(A_n))` being then finite, and otherwise from `σ_{j−1} ≤ σ_{i−1}`
for the least `i` with `L^i = −∞`. `Ã(z + (n − 1)α) ⋯ Ã(z)` is periodic and holomorphic on the
strip and extends `A_n`, and the identity theorem gives uniqueness; `det Ã` is holomorphic and
equal to `1` on `ℝ`, and `‖B‖^k ≥ |det B|` for every `B ∈ Matrix (Fin k) (Fin k) ℂ`.

**Checks.**

- A constant generator `B` gives `A_n = Bⁿ` and `L(α, B) = log ρ(B)` for the spectral radius `ρ`
  (Gelfand's formula), `−∞` for nilpotent `B`.
- For `m ≥ 1`, the `m`-step cocycle, generated by `A_m` over `R_{mα}`, has `n`-th product
  `A_{nm}` by the cocycle identity, so `L(mα, A_m) = m · L(α, A)` and, by the limits,
  `L^j(mα, A_m) = m · L^j(α, A)` and `L_j(mα, A_m) = m · L_j(α, A)` for every `j`; the infima
  alone give only `L^j(mα, A_m) ≥ m · L^j(α, A)`. For a constant invertible matrix `C`,
  `L^j(α, C⁻¹ A C) = L^j(α, A)`: by Horn's inequality the `n`-th integrands
  `log (σ_0 ⋯ σ_{j−1})` of `C⁻¹ A_n C` and of `A_n` differ by at most
  `log (σ_0(C) ⋯ σ_{j−1}(C) · σ_0(C⁻¹) ⋯ σ_{j−1}(C⁻¹))`, which `n⁻¹` removes in the limit.
- `L` does not depend on the norm of the matrices: two norms differ by a bounded factor, which
  `n⁻¹ log` does not see.
- `L^k(α, A) = ∫_𝕋 log |det A(x)| dx`: the product of all `k` singular values of `B` is
  `|det B|`, so the `n`-th integrand is `∑_{j<n} log |det A(x + jα)|`, whose integral is
  `n ∫_𝕋 log |det A(x)| dx` for every `n` by the invariance of Lebesgue measure under `R_α`.
- For the constant `diag(2, 1, 1/3)`, `L_1 = log 2`, `L_2 = 0` and `L_3 = −log 3`; for the constant
  `diag(1, 0)`, `L_1 = 0` and `L_2 = −∞`.

*Needs:* 1.1, 2.1, 2.4, 4.1, 4.4; EigenvalueAndSingularValueInequalities §5.2; Mathlib
`UnitAddCircle`, `ENNReal.log`, `LinearMap.singularValues`, `Matrix.toEuclideanLin`.

### 4.5a Acceleration

**Definition.** Let `(α, A)` be analytic on the strip of width `h` (4.5), with `L(α, A_ε) > −∞` for
`|ε| < h`, for instance with values in `SL(k, ℂ)`. Its acceleration at `ε ∈ (−h, h)` is
`ω(α, A_ε) = lim_{δ→0⁺} (L(α, A_{ε+δ}) − L(α, A_ε)) / (2πδ)`, where the limit exists: the right
derivative of `ε ↦ L(α, A_ε)`, divided by `2π` (Avila, (6), p. 7, at `ε = 0`). The acceleration of
`(α, A)` is its value at `ε = 0`; since `(A_ε)_δ = A_{ε+δ}`, the acceleration of `A_ε` at `0` is
that of `A` at `ε`. The factor `2π` goes with the period `1` of the phase.

**Checks.**

- A constant cocycle `B` with spectral radius `ρ(B) > 0` has `L(α, A_ε) = L(α, A) = log ρ(B)` for
  every `ε`, and acceleration `0`.
- For `A(z) = diag(e^{2πimz}, e^{−2πimz})` with `m ∈ ℤ`, the diagonal entries of `(A_ε)_n(x)` have
  moduli `e^{−2πmnε}` and `e^{2πmnε}`, so `L(α, A_ε) = 2π|m||ε|`; the acceleration is `|m|` at
  `ε = 0` and for `ε > 0`, and `−|m|` for `ε < 0`.

*Needs:* 4.5.

### 4.6 Schrödinger cocycles

**Definitions.** For a map `T : Ω → Ω`, a potential `v : Ω → ℂ` and an energy `E ∈ ℂ`, the
Schrödinger cocycle is generated by `A_E(x) = [[E − v(x), −1], [1, 0]]`, of determinant `1`; its
products `A_{E,n}(x) = A_E(T^{n−1} x) ⋯ A_E(x)` (4.1) are the transfer matrices along
`x, T x, …, T^{n−1} x` (Avila, (2)–(3), p. 2, over a rotation, for real `E` and `v`). For bijective
`T`, the discrete Schrödinger operator `H_x` acts on sequences `u : ℤ → ℂ` by
`(H_x u)_n = u_{n+1} + u_{n−1} + v(T^n x) u_n`; for bounded `v` it restricts to a bounded operator
on `ℓ²(ℤ)` (Mathlib's `lp` with exponent `2`). In the quasi-periodic case, `Ω = 𝕋`, `T = R_α` and
`v` continuous, `A_E` is a one-frequency cocycle (4.5), analytic on every strip on which `v` is,
with phase complexification `A_{E,ε}(x) = [[E − ṽ(x + iε), −1], [1, 0]]` for the holomorphic
extension `ṽ` of `v`; a trigonometric polynomial is analytic on every strip. There
`L(E) = L(α, A_E)`, for analytic `v` the acceleration is `ω(E) = ω(α, A_E)` (4.5a), and the spectrum
is `Σ(v, α) = ⋃_{x ∈ 𝕋} σ(H_x)`, with `σ` Mathlib's `spectrum ℂ` in the bounded operators of
`ℓ²(ℤ)`.

**Targets.**

- **Transfer recurrence** (prose target): a sequence `u : ℤ → ℂ` satisfies `H_x u = E u` exactly
  when `(u_{n+1}, u_n)ᵀ = A_E(T^n x) (u_n, u_{n−1})ᵀ` for all `n ∈ ℤ`, and then
  `(u_n, u_{n−1})ᵀ = A_{E,n}(x) (u_0, u_{−1})ᵀ` for `n ≥ 0`.
- **The operator** (prose target): for bounded `v`, `‖H_x‖ ≤ 2 + sup |v|`, and `H_x` is
  self-adjoint when `v` is real; then `σ(H_x) ⊆ [−2 − sup |v|, 2 + sup |v|]`.

**Checks.**

- `det A_E(x) = (E − v(x)) · 0 − (−1) · 1 = 1` for every `E` and `v`.
- For `v = 0` and `E = 2`, the constant sequence `u_n = 1` solves `H_x u = 2u`, and
  `[[2, −1], [1, 0]] (1, 1)ᵀ = (1, 1)ᵀ`.
- For `v = 0` the cocycle is constant, with eigenvalues `λ` solving `λ + λ⁻¹ = E`: by 4.5,
  `L(E) = 0` for real `|E| ≤ 2` and `L(E) = log((|E| + √(E² − 4))/2)` for real `|E| > 2`, while
  `Σ(0, α) = [−2, 2]`, Fourier series carrying `H_x` to multiplication by `2 cos 2πθ`. Here the
  exponent vanishes exactly on the spectrum.

*Needs:* 4.1, 4.5, 4.5a; Mathlib `lp`, `spectrum`.

### 4.6a Subcritical, critical and supercritical cocycles

**Definitions.** Let `(α, A)` be a one-frequency cocycle with values in `SL(2, ℂ)`, analytic on a
strip of width `h` (4.5). It is uniformly hyperbolic when there are lines `E^s(x)` and `E^u(x)` of
`ℂ²`, depending continuously on `x ∈ 𝕋` (their orthogonal projections do), with
`ℂ² = E^s(x) ⊕ E^u(x)`, `A(x) E^s(x) = E^s(x + α)` and `A(x) E^u(x) = E^u(x + α)`, and constants
`C, c > 0` such that `‖A_n(x) w‖ ≤ C e^{−cn} ‖w‖` for `w ∈ E^s(x)` and
`‖A_n(x)⁻¹ w‖ ≤ C e^{−cn} ‖w‖` for `w ∈ E^u(x + nα)`, for all `x ∈ 𝕋` and `n ≥ 0` (Zhang,
Definition 2, p. 4, for `SL(2, ℝ)`, which asks no continuity of the lines; over a compact base,
for a homeomorphism and a continuous cocycle, his Corollary 1, p. 4, gives it). It is subcritical
when there is `δ ∈ (0, h]` with
`L(α, A_ε) = 0` for all `|ε| < δ`; critical when `L(α, A) = 0` and it is not subcritical, that is
when every neighbourhood of `0` contains an `ε` with `L(α, A_ε) > 0`; and supercritical when
`L(α, A) > 0` and it is not uniformly hyperbolic (Avila, §1.1, pp. 2–3, for the energies of
Schrödinger operators, and §§1.3–1.4, pp. 6–8). A uniformly hyperbolic cocycle has
`‖A_n(x) w‖ ≥ C⁻¹ e^{cn} ‖w‖` for `w ∈ E^u(x)`, hence `L(α, A) ≥ c > 0` by the limit of 4.5. Since
`L(α, A_ε) ≥ 0` (4.5), each such cocycle is of exactly one of four kinds, uniformly hyperbolic,
subcritical, critical or supercritical, and the kind does not depend on `h`. For a real potential
`v` analytic on a strip, an energy `E` of the spectrum `Σ(v, α)` (4.6) is subcritical when its
Schrödinger cocycle `A_E` is subcritical, critical when `A_E` is critical, and supercritical when
`L(E) > 0`; since `L(E) ≥ 0`, these classes partition the spectrum into its subcritical, critical
and supercritical parts.

These definitions make sense for every real `α`; the three names are in use for irrational `α`,
where they are usually stated through the exponent and the acceleration (4.5a). That description
is not a target here: it rests on Avila's global theory and on Johnson's theorem, which lie in
Beyond, as follows. For irrational `α` and a real-analytic `SL(2, ℝ)`-valued cocycle, Avila's
theory gives that `ε ↦ L(α, A_ε)` is convex, so that the acceleration exists, and, by the
quantization of the acceleration, piecewise affine with slopes in `2πℤ` (Avila, §1.3 and Thm 5,
p. 7). The function is even (Checks; Avila, Remark 3, p. 7), so the acceleration is `≥ 0` and
vanishes exactly when the function is constant near `ε = 0`. With Avila's theorem that a cocycle
with `L(α, A) > 0` is uniformly hyperbolic exactly when `ε ↦ L(α, A_ε)` is affine near `0` (Avila,
Thm 6 with Definition 2, p. 7), the cocycle is then uniformly hyperbolic, subcritical,
critical or supercritical according as `L(α, A) > 0` and `ω(α, A) = 0`, `L(α, A) = 0` and
`ω(α, A) = 0`, `L(α, A) = 0` and `ω(α, A) > 0`, or `L(α, A) > 0` and `ω(α, A) > 0`; in particular
`L(α, A) = 0` together with acceleration `0` implies subcriticality, the converse of the last Check
below. For a real potential `v` analytic on a strip, the energies of `Σ(v, α)` are real (4.6), so
each `A_E` with `E ∈ Σ(v, α)` is such a cocycle, and by Johnson's theorem (Zhang, Thm 4, p. 7) it
is not uniformly hyperbolic. So the subcritical, critical and supercritical parts of the spectrum
are the sets of the `E ∈ Σ(v, α)` with `L(E) = 0` and `ω(E) = 0`, with `L(E) = 0` and `ω(E) > 0`,
and with `L(E) > 0` and `ω(E) > 0`.

**Checks.**

- A constant rotation matrix is subcritical: its products have norm `1`, and the cocycle does not
  depend on the phase. The constant `diag(2, 1/2)` is uniformly hyperbolic, with `E^s = ℂ e₂`,
  `E^u = ℂ e₁`, `C = 1` and `c = log 2`: it has `L = log 2 > 0` and is in none of the three
  classes, while a definition of supercriticality by `L(α, A) > 0` alone would include it.
- For `α = 0` and `A(x) = [[3 cos 2πx, −1], [1, 0]]` (the Schrödinger cocycle of
  `v(x) = −3 cos 2πx` at `E = 0`), `A_n(x) = A(x)ⁿ`, and `n⁻¹ log ‖A(x)ⁿ‖` tends to
  `log ρ(A(x))` and lies between `0` and `log ‖A(x)‖`; `ρ(A(x)) > 1` where `|3 cos 2πx| > 2`, so by
  dominated convergence and the limit of 4.5, `L(0, A) = ∫_𝕋 log ρ(A(x)) dx > 0`. At `x = 1/4` the
  matrix is the quarter turn `[[0, −1], [1, 0]]` and `‖A_n(1/4)‖ = 1` for all `n`, while a
  uniformly hyperbolic cocycle has `‖A_n(x)‖ ≥ C⁻¹ e^{cn}` at every `x`: the cocycle is
  supercritical.
- `A(z) = diag(e^{2πiz}, e^{−2πiz})` (4.5a) is critical: `L(α, A) = 0`, but
  `L(α, A_ε) = 2π|ε| > 0` for `ε ≠ 0`. A definition by `L(α, A) = 0` alone would call it
  subcritical.
- If `Ã` is real on `ℝ`, then `Ã(x − iε)` is the complex conjugate of `Ã(x + iε)`, and conjugation
  preserves the operator norm, so `L(α, A_{−ε}) = L(α, A_ε)`: for a real cocycle subcriticality is
  decided on `ε ≥ 0`.
- For `v = 0` every energy of `Σ(0, α) = [−2, 2]` is subcritical: `A_E` does not depend on the
  phase and `L(E) = 0` (4.6).
- A subcritical cocycle has `L(α, A) = 0` and acceleration `0` (4.5a): `ε ↦ L(α, A_ε)` vanishes on
  `(−δ, δ)`, so its right derivative at `0` exists and is `0`.

*Needs:* 4.5, 4.5a, 4.6.

## Layer 5: The multiplicative ergodic theorem

### 5.1 Slow subspaces

**Definition.** `slowSubspace A T x t` is the subspace of `v` such that for every `ε > 0` there is
`C` with `‖A_n(x) v‖ ≤ C e^{n(t + ε)}` for all `n`: the vectors of forward growth rate at most
`t`. It is a submodule for every `x` and `t`, without hypotheses.

**Targets.**

- **Monotonicity** (prose target): `t ≤ s` gives `V_t(x) ≤ V_s(x)`.
- **Invariance** (`map_slowSubspace`): at every `x` with `A x` invertible,
  `A(x) V_t(x) = V_t(T x)`. Viana, Thm 4.1(a), p. 39.

**Proof route.** `A_n(T x) A(x) = A_{n+1}(x)` (4.1, `m = 1`), and the constant absorbs one factor
`e^{t+ε}`; conversely apply `A(x)⁻¹`.

**Checks.**

- On a one-point space with `A = diag(2, 1/2)`: `V_t = 0` for `t < −log 2`, `V_t = ℝ e₂` for
  `−log 2 ≤ t < log 2`, and `V_t = ℝ²` for `t ≥ log 2`. The slow subspace contains the contracted
  direction, not the expanded one: a definition by the expanded direction gets the middle range
  wrong.

*Needs:* 4.1.

### 5.2 One-sided theorem

**Targets.** Assume an almost everywhere invertible generator with `log⁺ ‖A‖` and
`log⁺ ‖A⁻¹‖` integrable.

- **Oseledets, one-sided** (`oseledets`): for almost every `x`, every nonzero `v` has an exact
  growth rate `lim (1/n) log ‖A_n(x) v‖ = λ_i(x)` for some `i < d`, and for every `t`
  the slow subspace `V_t(x)` has dimension `#{i < d : λ_i(x) ≤ t}`. Viana, Thm 4.1, pp. 38–39;
  Barreira, Thm 10.1.8, p. 207. Together with 5.1 this is Viana's invariant Oseledets flag
  `V_{λ_i}(x)`, and the limit for `v ∈ V_{λ_i} \ V_{<λ_i}` is `λ_i`.
- **Singular values** (`tendsto_log_singularValues_cocycle`): for almost every `x` and `i < d`,
  `(1/n) log σ_i(A_n(x)) → λ_i(x)`. Barreira, Thm 7.1.2, p. 139, and (10.9), p. 208.
- **Measurability** (prose target): the maps `x ↦ λ_i(x)` are almost everywhere measurable, and
  `x ↦ V_t(x)` is measurable in the sense that the orthogonal projection onto `V_t(x)` is an
  almost everywhere strongly measurable function of `x`. Viana, Thm 4.1(b), p. 39.

**Proof route.** Barreira's route (§10.1 with §7.1): 4.2 gives the limits of `(1/n) log ‖⋀ᵏ A_n‖`
for all `k`, hence by the product formula of 3.1 those of `(1/n) log σ_i(A_n)`; this is the
singular-value target. Raghunathan's lemma (Barreira, Thm 7.1.2, whose proof rests on his Thm 6.2.2)
then says that a tempered sequence whose singular values have exponential growth rates is forward
regular: the spans of the right singular vectors of `A_n(x)` for the singular values of rate at most
`t` converge to `V_t(x)`, and vectors in `V_t \ V_{<t}` grow at rate exactly `t`. Temperedness,
`(1/n) log⁺ ‖A(T^n x)^{±1}‖ → 0`, is Barreira's Lemma 10.1.9 (p. 207), from Birkhoff's theorem of
ProbabilisticAndMetricNumberTheory §4.1 applied to `log⁺ ‖A^{±1}‖`. Viana's induction on the number
of exponents (§4.2, pp. 40–53) is an alternative.

**Checks.**

- On a one-point space with `A = diag(2, 1/2)`: `v = e₁ + e₂` has rate `log 2 = λ_0`, `v = e₂`
  has rate `−log 2 = λ_1`; `dim V_t` is `0, 1, 2` on the three ranges of 5.1.
- With the Jordan block `[[1, 1], [0, 1]]` every nonzero vector has rate `0`, `V_t = 0` for
  `t < 0` and `V_t = ℝ²` for `t ≥ 0`, although `e₁` is the only eigendirection.

*Needs:* 3.1 (EigenvalueAndSingularValueInequalities §2.4), 3.2, 4.2, 4.3, 5.1;
ProbabilisticAndMetricNumberTheory §4.1;
`LinearMap.singularValues`, Tau Ceti `LinearMap.rightSingularBasis`.

### 5.3 Two-sided theorem

**Definitions.** For invertible `T : Ω ≃ᵐ Ω`, `backwardGenerator A T` is `y ↦ A(T⁻¹ y)⁻¹`; its
cocycle over `T⁻¹` at `x` is `A_{−n}(x) = A_n(T^{−n} x)⁻¹`. The Oseledets space
`oseledetsSpace A T x t` is the intersection of the slow subspace of `A` at rate `t` with the slow
subspace of the backward cocycle at rate `−t`. Oseledets splittings at a point, for derivative
cocycles and for actions of `ℤ^k × ℝ^ℓ`, are those of 5.4, of which these spaces give the case of
an invertible base.

**Targets.** Same hypotheses, with `T` invertible.

- **Oseledets, two-sided** (`oseledets_twoSided`): for almost every `x`, `E` is the internal
  direct sum (`DirectSum.IsInternal`) of the spaces `E_t(x)` over the distinct exponents
  `t ∈ {λ_i(x)}`; `A(x) E_t(x) = E_t(T x)` for every `t`; a nonzero `v ∈ E_t(x)` has
  `(1/n) log ‖A_n(x) v‖ → t` and `(1/n) log ‖A_{−n}(x) v‖ → −t`; and `dim E_t(x)` is the
  multiplicity `#{i < d : λ_i(x) = t}`. Viana, Thm 4.2(a)–(b), p. 39.
- **Backward exponents** (`lyapunovExponent_backwardGenerator`): almost everywhere the exponents of
  the backward cocycle are `−λ_{d−1−i}`. Viana, Thm 3.20, p. 34 (for `d = 2`); Barreira, p. 208
  (the coherence of the forward and backward filtrations).
- **Subexponential angles** (prose target): for disjoint sets `I, J` of distinct exponents,
  `(1/n) log sin ∠(⊕_{t ∈ I} E_t(T^n x), ⊕_{t ∈ J} E_t(T^n x)) → 0` as `n → ±∞`, where the angle
  between subspaces is the least angle between nonzero vectors; equivalently, the norms of the
  projections of the splitting at `T^n x` grow subexponentially. Viana, Thm 4.2(c), p. 39.
- **Determinants on sums of Oseledets spaces** (prose target): for a set `I` of distinct
  exponents, `(1/n) log |det (A_n(x)|_{⊕_{t∈I} E_t(x)})| → ∑_{t ∈ I} t · dim E_t(x)` as
  `n → ±∞`. Viana, (4.39), p. 56.

**Proof route.** Viana §4.3 (pp. 53–59): apply 5.2 to `A` over `T` and to the backward cocycle over
`T⁻¹`; the backward exponents are `−λ` by the determinant identity of 4.3 and the coherence of
the two filtrations (Barreira, p. 208); set `E_t = V_t ∩ V⁻_{−t}` and show by dimension count
that the intersections form a splitting; subexponential angles are Viana §4.3.2 (p. 55), from
temperedness (5.2).

**Checks.**

- On a one-point space (`T = id`) with `A = diag(2, 1/2)`: `E_{log 2} = ℝ e₁`,
  `E_{−log 2} = ℝ e₂`, and `E_t = 0` for other `t`.
- With the Jordan block `[[1, 1], [0, 1]]`: one exponent `0` with `E_0 = ℝ²`, although the block is
  not diagonalisable; the splitting is coarser than an eigenspace decomposition.

*Needs:* 4.3, 5.1, 5.2.

### 5.4 Oseledets splittings and Lyapunov regular points

**Definitions.** Let `G = ℤ^k × ℝ^ℓ` with `k + ℓ ≥ 1`, inside `ℝ^{k+ℓ}` with a norm `‖a‖`, act on a
set `Ω`, written `a · x`. A linear cocycle over the action assigns to each `x` a finite-dimensional
real inner product space `V_x`, and to each `a ∈ G` an operator `A(a, x) : V_x → V_{a·x}`, with
`A(0, x) = id` and `A(a + b, x) = A(b, a · x) ∘ A(a, x)`; then `A(a, x)` is invertible, with
inverse `A(−a, a · x)`. The cases are:

- `G = ℤ`, `V_x = E`, an invertible base `T : Ω ≃ᵐ Ω` and a generator `A` with every `A(x)`
  invertible: `A(n, x)` is `A_n(x)` of 4.1 for `n ≥ 0`, and `A(−m, x)` is the backward cocycle
  `A_{−m}(x) = A_m(T^{−m} x)⁻¹` of 5.3 for `m > 0`;
- the derivative cocycle of an action of `G` on a manifold `M` by C¹ diffeomorphisms (Mathlib's
  `Diffeomorph`), with `V_x = T_x M` normed by a continuous Riemannian metric as in 4.4 and
  `A(a, x)` the derivative (`mfderiv`) at `x` of the action of `a`: a diffeomorphism for `G = ℤ`, a
  flow with C¹ time-`t` maps for `G = ℝ`, commuting diffeomorphisms for `G = ℤ^k`, and C¹ actions
  of `ℝ^k`.

An Oseledets splitting at `x` is a finite set `Δ(x)` of distinct linear functionals
`χ : ℝ^{k+ℓ} → ℝ` with a decomposition `V_x = ⊕_{χ ∈ Δ(x)} E_χ(x)` into nonzero subspaces
(`DirectSum.IsInternal`) such that every nonzero `v ∈ E_χ(x)` has
`(log ‖A(a, x) v‖ − χ(a)) / ‖a‖ → 0` as `‖a‖ → ∞` in `G`. The `χ ∈ Δ(x)` are the Lyapunov
functionals at `x`, the zero functional included when it occurs, and `dim E_χ(x)` is the
multiplicity of `χ` (Spatzier–Vinhage, §4.2, p. 19, for `ℝ^k` and almost every point of an ergodic
invariant measure). For `G = ℤ` or `ℝ` a functional is `t ↦ λ t`, and the numbers `λ` are the
Lyapunov exponents at `x`. The point `x` is Lyapunov regular when it has an Oseledets splitting
with

- tempered projections: for each `χ ∈ Δ(x)`, the projection `P_χ(a)` of `V_{a·x}` onto
  `A(a, x) E_χ(x)` along the sum of the other `A(a, x) E_ψ(x)` has `log ‖P_χ(a)‖ / ‖a‖ → 0` as
  `‖a‖ → ∞`;
- volume growth: `(log ‖⋀ᵈ A(a, x)‖ − ∑_{χ ∈ Δ(x)} dim E_χ(x) · χ(a)) / ‖a‖ → 0` as `‖a‖ → ∞`,
  where `d = dim V_x` and `‖⋀ᵈ A(a, x)‖` is the volume factor `wedgeNorm d` of 3.1.

None of these conditions depends on the norm of `ℝ^{k+ℓ}`. That almost every point is Lyapunov
regular is the agreement target below in the first case; for derivative cocycles and for actions of
higher rank it is the multiplicative ergodic theorem of Beyond.

**Targets.**

- **Uniqueness** (prose target): a point has at most one Oseledets splitting.
- **Invariance** (prose target): if `x` is Lyapunov regular, so is `b · x` for every `b ∈ G`, with
  the same functionals and `E_χ(b · x) = A(b, x) E_χ(x)`.
- **Uniform rates** (prose target): if `x` has an Oseledets splitting with volume growth, then for
  each `χ ∈ Δ(x)` the convergence `(log ‖A(a, x) v‖ − χ(a)) / ‖a‖ → 0` is uniform over the unit
  vectors `v` of `E_χ(x)`, and the projections are tempered. So `x` is Lyapunov regular exactly
  when it has an Oseledets splitting with volume growth, and exactly when it has one with volume
  growth and rates uniform on the unit sphere of each summand.
- **Agreement with 5.3** (prose target): under the hypotheses of 5.3, almost every `x` (in the
  invariant set of full measure where every `A(T^n x)`, `n ∈ ℤ`, is invertible) is Lyapunov
  regular in the first case, with exponents the distinct values of the `λ_i(x)` and
  `E_λ(x) = oseledetsSpace A T x λ`; and for each `i < d` the orthogonal projection onto
  `oseledetsSpace A T x (λ_i(x))` is an almost everywhere strongly measurable function of `x`, as
  in 5.2.

**Proof route.** Uniqueness: choose `a ∈ G` at which any two distinct functionals of the two
splittings take distinct values. Along `n ↦ n a` the summand of largest rate dominates a sum, so
the forward slow subspaces `⊕_{χ(a) ≤ t} E_χ(x)` and their backward counterparts are determined by
the cocycle, and `E_χ(x)` is the intersection of the forward one at `χ(a)` with the backward one at
`−χ(a)`. Each summand of one splitting is thus a summand of the other, with functionals agreeing at
a spanning set of such `a`, hence equal. Invariance: `A(a, b · x) = A(a + b, x) ∘ A(b, x)⁻¹`, and
`‖⋀ᵈ ·‖` is multiplicative under composition. Uniform rates: let `γ(y) ∈ (0, 1]` be the volume of
the parallelepiped spanned by orthonormal bases of the summands of the splitting at `y`, the
splitting at `a · x` being that of the `A(a, x) E_χ(x)`, and `B_χ` the restriction of `A(a, x)`
from `E_χ(x)` to `A(a, x) E_χ(x)`, with `d_χ = dim E_χ(x)`. Then
`‖⋀ᵈ A(a, x)‖ γ(x) = γ(a · x) ∏_χ ‖⋀^{d_χ} B_χ‖`. A basis of `E_χ(x)` gives
`log ‖B_χ‖ ≤ χ(a) + o(‖a‖)`; with `γ(a · x) ≤ 1` and volume growth the identity gives
`log ‖⋀^{d_χ} B_χ‖ ≥ d_χ χ(a) − o(‖a‖)`, and the least singular value of `B_χ` is at least
`‖⋀^{d_χ} B_χ‖ / ‖B_χ‖^{d_χ − 1}`. The identity then gives `γ(a · x) ≥ γ(x) e^{−o(‖a‖)}`, and each
projection of the splitting at `a · x` has norm at most `d^{d/2} / γ(a · x)`, `d = dim V_x`.
Agreement: the two-sided theorem, the subexponential
angles and the determinants on sums of Oseledets spaces of 5.3, with the top degree of 3.2,
`‖⋀ᵈ B‖ = |det B|`; measurability from the Measurability target of 5.2 for `A` and for the
backward cocycle.

**Checks.**

- The cat map of `ℝ²/ℤ²` with the flat metric: every point is Lyapunov regular, with exponents
  `±log((3 + √5)/2)` and, as splitting, the two eigenlines of `[[2, 1], [1, 1]]`, constant in the
  flat trivialisation.
- The constant cocycle `diag(2, 2, 1/2)` over a point: `E_{log 2} = span(e₁, e₂)` and
  `E_{−log 2} = span(e₃)`, and the volume growth is `log det = log 2 = 2 log 2 − log 2`.
- The action of `ℝ²` on `ℝ²` by `(s, t) · w = diag(e^s, e^t) w`: at every point the functionals
  are `(s, t) ↦ s` and `(s, t) ↦ t`, on the two coordinate axes. The element `(1, 1)` acts by
  `e · id`, with the single exponent `1` on all of `ℝ²`: the joint splitting is finer than that of
  this element.
- Two-sided rates are needed: over `T x = x + 1` on `ℤ`, with `A(x) = diag(2, 1/2)` for `x ≥ 0`
  and `diag(1/2, 2)` for `x < 0`, `log ‖A(n, 0) v‖ / |n|` tends to `log 2` for `v ∉ ℝ e₂` and to
  `−log 2` for nonzero `v ∈ ℝ e₂`, as `n → +∞` and as `n → −∞` alike. A vector of a summand `E_λ`
  needs the limit `λ` as `n → +∞` and `−λ` as `n → −∞`, so `0` has no Oseledets splitting,
  although every vector has an exact forward rate.

*Needs:* 3.1, 3.2, 4.1, 4.4, 5.2, 5.3; Mathlib `DirectSum.IsInternal`, `Diffeomorph`, `mfderiv`.

### 5.5 Coarse Lyapunov exponents

**Definitions.** Two nonzero linear functionals `χ, χ'` on `ℝ^{k+ℓ}` are positively proportional
when `χ' = c χ` for a real `c > 0`. This is an equivalence relation, and the class `[χ]` determines
the Lyapunov hyperplane `ker χ` and the half-spaces `{a : χ(a) > 0}` and `{a : χ(a) < 0}`. The
coarse Lyapunov exponents at a Lyapunov regular point `x` (5.4) are the classes of the nonzero
Lyapunov functionals at `x`; they form a finite set `Δ̂(x)` (Spatzier–Vinhage, §4.2 and Lemma 4.7,
p. 19). The relation, the hyperplanes and the half-spaces are defined for every nonzero functional,
a Lyapunov functional or not; 5.6 attaches a stable distribution to every class.

**Checks.**

- `χ` and `2χ` have the same class, hyperplane and half-spaces; `χ` and `−χ` have different classes
  and the same hyperplane, so proportionality by an arbitrary nonzero factor is the wrong relation.
- The functionals `(a, b) ↦ a`, `(a, b) ↦ 2a` and `(a, b) ↦ b` on `ℝ²` form two classes.
- For `G = ℤ` or `ℝ` there are at most two coarse exponents: the class of the positive exponents
  and that of the negative ones.

*Needs:* 5.4.

### 5.6 Coarse Lyapunov spaces and distributions

**Definitions.** Let `A` be a cocycle over an action of `G` as in 5.4.

- At a Lyapunov regular point `x`, the coarse Lyapunov space of a class `[χ]` is
  `E^{[χ]}(x) = ⊕ E_ψ(x)` over the `ψ ∈ Δ(x)` positively proportional to `χ` (Spatzier–Vinhage,
  §4.2, p. 19). Then
  `V_x = E_0(x) ⊕ ⊕_{[χ] ∈ Δ̂(x)} E^{[χ]}(x)`, where `E_0(x)` is the space of the zero functional,
  `0` when the zero functional is not in `Δ(x)`.
- At every point `x`, the stable subspace `E^s_a(x)` of `a ∈ G` is the set of the `v ∈ V_x` whose
  exponent (4.4) for the family `F_n = A(n a, x)`, `n ∈ ℕ`, is negative: the vectors that the
  iterates of `a` contract at an exponential rate. It is a subspace by 4.4. The coarse stable
  distribution of a nonzero `χ` is `E^{[χ]}_s(x) = ⋂ E^s_a(x)` over the `a ∈ G` with `χ(a) < 0`; it
  depends only on `[χ]`, and no invariant measure enters.
- For the derivative cocycle of an action on a Hausdorff manifold `M` (5.4), let `ρ` be the
  Riemannian extended distance of the metric (Mathlib's `Manifold.riemannianEDist`, which may be
  `∞`). The stable set `W^s_a(x)` of `a ∈ G` at `x` is the exponential stable set `W^s_exp(x)` of
  HyperbolicDynamicsAndThermodynamicFormalism §6.9 for the map `y ↦ a · y` and the distance
  `min(1, ρ)`. The truncation does not change it: for the distances `d_n` of `(n a) · x` and
  `(n a) · y` for `ρ` or for `min(1, ρ)`, `limsup_{n→∞} n⁻¹ log d_n < 0` forces `d_n → 0`, so the
  two distances agree from some `n` on, and
  `W^s_a(x) = {y ∈ M : limsup_{n→∞} n⁻¹ log ρ((n a) · x, (n a) · y) < 0}`, with `log 0 = −∞`.
  The coarse Lyapunov leaf `W^{[χ]}(x)` of a nonzero `χ` at `x` is the path component of `x` in
  `⋂ W^s_a(x)`, the intersection over the `a ∈ G` with `χ(a) < 0`, with the topology induced from
  `M`. For each `a` the relation `y ∈ W^s_a(x)` is an equivalence relation
  (HyperbolicDynamicsAndThermodynamicFormalism §6.9), so for each `χ` the intersections are the
  classes of an equivalence relation, and their path components, the leaves, partition `M`; they
  depend only on `[χ]`, and neither an invariant measure nor the integrability of `E^{[χ]}_s`
  enters. The leaves of partially hyperbolic actions, built from strong stable sets, are those of
  5.7.

**Targets.**

- **Agreement** (prose target): at a Lyapunov regular point,
  `E^s_a(x) = ⊕_{ψ ∈ Δ(x), ψ(a) < 0} E_ψ(x)` for every `a ∈ G`, and `E^{[χ]}_s(x) = E^{[χ]}(x)`
  for every nonzero `χ`.

**Proof route.** A summand with `ψ(a) < 0` has exponent `ψ(a)` along `n ↦ n a`, so the right side
lies in `E^s_a(x)` by 4.4. If `v` has a nonzero component `v_ψ` with `ψ(a) ≥ 0`, then
`‖A(n a, x) v_ψ‖ ≤ ‖P_ψ(n a)‖ ‖A(n a, x) v‖`, and the projections are tempered, so `v` has exponent
at least `ψ(a) ≥ 0`. Hence `E^{[χ]}_s(x)` is the sum of the `E_ψ(x)` over the `ψ` that are negative
at every `a ∈ G` at which `χ` is. Such a `ψ` is `≤ 0` on the closed half-space `{χ ≤ 0}`, the
closure of the cone over `{a ∈ G : χ(a) < 0}`, so it vanishes on `ker χ` and is a positive multiple
of `χ`.

**Checks.**

- The action of `ℝ²` on `ℝ³` by `(a, b) · w = diag(e^a, e^{2a}, e^b) w` has the two coarse classes
  of `(a, b) ↦ a` and `(a, b) ↦ b`, with coarse Lyapunov spaces `span(e₁, e₂)` and `span(e₃)` at
  every point. The stable subspace of `(a, b)` is spanned by the `e_i` whose functional is negative
  there, and the intersection over all `(a, b)` with `a < 0`, `b` of either sign, is
  `span(e₁, e₂)`.
- In the same action `χ(a, b) = a + b` is not a coarse exponent, and `E^{[χ]}_s = 0`: `(1, −2)` and
  `(−2, 1)` have `χ < 0`, with stable subspaces `span(e₃)` and `span(e₁, e₂)`.
- In the same action, with the Euclidean distance, `dist(n(a, b) · w, n(a, b) · w')` is the norm
  of `diag(e^{na}, e^{2na}, e^{nb})(w − w')`, so `W^s_{(a,b)}(w)` is `w` plus the span of the `e_i`
  whose functional is negative at `(a, b)`. The coarse Lyapunov leaves are the affine planes
  `w + span(e₁, e₂)` and the affine lines `w + ℝ e₃`, and those of `a + b` are points. A C¹ curve
  tangent to a constant subspace `S` stays in a translate of `S`, so here the leaves are also the
  sets reached from `w` by C¹ curves tangent to the coarse stable distribution.
- For hyperbolic automorphisms `f` and `g` of `ℝ²/ℤ²`, the action `(i, j) · (p, q) = (f^i p, g^j q)`
  of `ℤ²` on their product with the flat metric, and `χ(i, j) = −i`: with `S_f(p)`, `S_g(q)` and
  `U_g(q)` the projected stable and unstable eigenlines through `p` and `q`, the stable set of
  `(i, j)`, `i > 0`, at `(p, q)` is `S_f(p) × S_g(q)` for `j > 0`, `S_f(p) × U_g(q)` for `j < 0`
  and `S_f(p) × {q}` for `j = 0`, the distance in the second factor being constant when `j = 0`.
  The elements with `j ≠ 0` alone intersect in `S_f(p) × (S_g(q) ∩ U_g(q))`, whose second factor
  is the countable dense set of the points homoclinic to `q`; its path component at `(p, q)`, and
  the intersection over all `(i, j)` with `i > 0`, are both `S_f(p) × {q}`, the leaf.

*Needs:* 4.4, 5.4, 5.5; HyperbolicDynamicsAndThermodynamicFormalism §6.9; Mathlib
`Manifold.riemannianEDist`, `ENNReal.log`.

### 5.7 Coarse Lyapunov leaves of partially hyperbolic actions

**Definitions.** Let `G` act on a compact smooth manifold `M` by C¹ diffeomorphisms as in 5.4,
and let `E^c` be a continuous subbundle of `TM` (HyperbolicDynamicsAndThermodynamicFormalism
§7.8). An element `a ∈ G` is `E^c`-partially hyperbolic when `M` is a partially hyperbolic set of
the diffeomorphism `y ↦ a · y` with a splitting `E^s_a ⊕ E^c ⊕ E^u_a`
(HyperbolicDynamicsAndThermodynamicFormalism §7.12); `a` and `E^c` determine `E^s_a` and `E^u_a`
(target below). Its strong stable set `W^{ss}_a(x)` is that of
HyperbolicDynamicsAndThermodynamicFormalism §8.9 for the splitting `E^s_a ⊕ (E^c ⊕ E^u_a)`, in
which `E^s_a` is uniformly contracting and dominated by `E^c ⊕ E^u_a`. The `E^c`-coarse Lyapunov
leaf `W^{[χ]}_{E^c}(x)` of a nonzero `χ` at `x` is the path component of `x` in `⋂ W^{ss}_a(x)`,
the intersection over the `E^c`-partially hyperbolic `a ∈ G` with `χ(a) < 0`, with the topology
induced from `M` (Spatzier–Vinhage, §1, p. 4, and §4.1, p. 17, for the Anosov elements of an
action of `ℝ^k`). The strong stable sets of each `a` partition `M`
(HyperbolicDynamicsAndThermodynamicFormalism §8.9), so these leaves partition `M`; they depend
only on `[χ]`, and no invariant measure enters. When the factor `ℝ^ℓ` of `G` acts locally freely
(its generating vector fields are linearly independent at every point) and `dim M > ℓ`, the
Anosov elements of the action are the elements that are `E^c`-partially hyperbolic for `E^c` the
tangent bundle of the orbits of `ℝ^ℓ`, which is `0` when `ℓ = 0`: the elements normally
hyperbolic to the orbit foliation (Spatzier–Vinhage, Definition 4.1, p. 17, and the proof of
Lemma 4.5, p. 18). That definition allows zero stable and unstable bundles, which
HyperbolicDynamicsAndThermodynamicFormalism §7.12 does not. For `dim M > ℓ` both are nonzero: a
power of the element maps each component of `M` to itself, the derivatives of its iterates are
bounded on the orbit directions, and a transversal bundle all contracted, or all expanded, would
change the volume of that component. For `dim M = ℓ` the orbits are open and every element is
normally hyperbolic with `E^s_a = E^u_a = 0`, so none is `E^c`-partially hyperbolic.

**Targets.**

- **Uniqueness of the splitting** (prose target): if `E^s ⊕ E^c ⊕ E^u` and `E'^s ⊕ E^c ⊕ E'^u`
  are partially hyperbolic splittings of `M` for the same `a`, then `E^s = E'^s` and `E^u = E'^u`.
- **Anosov elements** (prose target): for an Anosov element `a`, `W^{ss}_a(x) = W^s_a(x)`, the
  stable set of 5.6, for every `x ∈ M`.

**Proof route.** Uniqueness: let `v ∈ E'^s_x` have a nonzero component `w` in `E^c_x ⊕ E^u_x`.
By the bounded projections (HyperbolicDynamicsAndThermodynamicFormalism §7.8),
`‖D(a^n) v‖ ≥ C⁻¹ ‖D(a^n) w‖`. A nonzero component of `w` in `E^u_x` grows exponentially, against
the contraction of `E'^s`; otherwise `‖D(a^n) w‖` is at least the least singular value of
`D(a^n)` on `E^c_x` times `‖w‖`, against `E'^s ≺ E^c`. So `E'^s ⊆ E^s`, symmetrically
`E^s ⊆ E'^s`, and the same for `a⁻¹` gives `E^u = E'^u`. Anosov elements: the derivative of
`y ↦ a · y` carries the vector field generated by each `b ∈ ℝ^ℓ` to itself, so on `E^c` the
derivatives of the iterates are bounded above and below; hence `E^c ⊕ E^u_a` is not contracted,
the splitting has a strong stable gap with `c = 0`, and HyperbolicDynamicsAndThermodynamicFormalism
§8.9 gives `W^{ss}_a(x) = W^s_exp(x)`, which is `W^s_a(x)` because on the compact `M` the distance
of 5.6 and the distance used there are bi-Lipschitz equivalent.

**Checks.**

- On the product of the last Check of 5.6, with `μ_f, μ_g > 1` the moduli of the expanding
  eigenvalues of `f` and `g`: for `E^c = 0` the Anosov elements are the `(i, j)` with
  `i ≠ 0 ≠ j`, whose strong stable sets are the stable sets computed there; those with `i > 0`
  intersect in `S_f(p) × (S_g(q) ∩ U_g(q))`, whose path component `S_f(p) × {q}` is the leaf
  `W^{[χ]}_0(p, q)`, while the intersection itself is the union of the countably many sets
  `S_f(p) × {h}`, `h` homoclinic to `q`.
- On the same product, for `E^c` the tangent bundle of the second factor, `(i, j)` is
  `E^c`-partially hyperbolic exactly when `|i| log μ_f > |j| log μ_g`. For `i > 0` and
  `0 < j log μ_g < i log μ_f` the strong stable set of `(i, j)` at `(p, q)` is `S_f(p) × {q}`,
  smaller than its stable set `S_f(p) × S_g(q)` of 5.6, in which the centre is contracted at the
  rate `μ_g^{−j}`; the `E^c`-coarse Lyapunov leaf at `(p, q)` is again `S_f(p) × {q}`.

*Needs:* 5.4, 5.5, 5.6; HyperbolicDynamicsAndThermodynamicFormalism §§7.8, 7.12 and 8.9.

## Layer 6: Products of independent random matrices

The base is the shift on `ℕ → (E →L[ℝ] E)` with the product law `Measure.infinitePi fun _ ↦ ν`,
and the generator is `ω ↦ ω 0`, so `A_n(ω) = ω (n − 1) ⋯ ω 0`. The operator space carries its Borel
σ-algebra. The law `ν` is supported on invertible operators and has
`log⁺ ‖g‖ + log⁺ ‖g⁻¹‖` integrable.

### 6.1 Constant exponents

**Targets.**

- **Almost sure exponents** (`lyapunovExponent_iid`): there are constants `c_i` with
  `λ_i = c_i` almost surely for all `i`, and `(1/n) E log ‖A_n‖ → c_0`. Kallenberg, Thm 25.21,
  p. 572 (positive matrices); Viana, §2.1.1, p. 7, and Thm 3.12, p. 28.
- **Positive matrices** (prose target): if `ν` is carried by matrices with positive entries and
  `E |log g_{ij}| < ∞` for all entries, then `(1/n) log (A_n)_{ij} → c_0` almost surely and in
  `L¹` for all `i, j`. Kallenberg, Thm 25.21, p. 572; Durrett, Example 6.5.1, pp. 300–301.

**Proof route.** The Bernoulli shift is ergodic: Tau Ceti proves it in
`TauCeti/Probability/Ergodic/BernoulliShift.lean` through Kolmogorov's zero–one law
(`ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`). Apply 4.3 and 4.2. For
positive matrices, Kallenberg's comparison of entries with the norm.

**Checks.**

- `ν = ½ δ_{diag(2, 1/2)} + ½ δ_{diag(1/3, 3)}`: the products are diagonal, the exponents are
  `±(½ log 3 − ½ log 2) = ±0.2027…`; simulation over `2 · 10⁵` steps gives `0.2045`.
- `ν` carried by rotations: `λ_0 = λ_1 = 0` (simulation `≈ 10⁻¹⁷`).

*Needs:* 4.2, 4.3; Tau Ceti `TauCeti.Probability.shift`; `Measure.infinitePi`.

### 6.2 Strong irreducibility

**Definition.** `IsStronglyIrreducible S` holds for a set `S` of operators when no nonempty finite
family of proper nonzero subspaces is permuted by every invertible element of `S`: for each such
family `𝓕` some invertible `g ∈ S` maps some `W ∈ 𝓕` outside `𝓕`. Benoist and Quint, §4.7, p. 70
(for the semigroup `Γ_μ`; a family is invariant under the support exactly when it is invariant
under the closed semigroup it generates in the invertible group).

**Checks.**

- `{diag(2, 1/2), [[0, 1], [−1, 0]]}` is not strongly irreducible: the pair of coordinate axes is
  permuted. It is irreducible (no common invariant line).
- In dimension `2`, the rotation by an irrational multiple of `π` is strongly irreducible.

*Needs:* nothing beyond Mathlib's `Submodule.map`.

### 6.2a Convolution along an action

**Definitions.** Let a monoid `G` with a σ-algebra act on a measurable space `X`, with measurable
action map `(g, x) ↦ g x` on `G × X` (Mathlib's `MeasurableSMul₂`). A continuous action, one of the
two spaces being second countable, with Borel σ-algebras, is of this kind (Mathlib's
`ContinuousSMul.measurableSMul₂`). For s-finite measures `μ` on `G` and `ν` on `X`, the
convolution `μ ∗ ν` is the image of `μ ⊗ ν` under the action map, so that
`∫ f d(μ ∗ ν) = ∫∫ f(g x) dμ(g) dν(x)` for measurable `f ≥ 0`; it is `ν.bind P_μ` (Mathlib's
`Measure.bind`) for the kernel `P_μ(x)`, the image of `μ` under `g ↦ g x`, which is a Markov
kernel when `μ` is a probability. For `X = G` acting on itself by left multiplication it is
Mathlib's convolution `Measure.mconv`, and the convolution powers `μ^{∗n}` of a measure `μ` on `G`
are Tau Ceti's `MeasureTheory.Measure.mconvolutionPower`: `μ^{∗0} = δ_1` and
`μ^{∗(n+1)} = μ^{∗n} ∗ μ`, which for s-finite `μ` is also `μ ∗ μ^{∗n}`
(`mconvolutionPower_succ'`). For independent `g_1, g_2, …` of laws `μ_1, μ_2, …` and `x` of law
`ν`, independent of them, `μ_n ∗ (⋯ ∗ (μ_1 ∗ ν))` is the law of `g_n ⋯ g_1 x`; for `μ_i = μ` and
`ν = δ_x` it is `μ^{∗n} ∗ δ_x`, the law at time `n` of the `μ`-random walk on `X` started at `x`.
Benoist and Quint, §2.4, define `μ ∗ ν` and the kernel `x ↦ μ ∗ δ_x` in this way for
probabilities, a second countable locally compact semigroup and a compact metrizable space on
which it acts continuously.

RandomWalksOnFiniteGroups §1.1 convolves measures on a finite group by `Measure.mconv`, the case
`X = G`, and its `convPow` has the recursion of `mconvolutionPower`; the convolution `conv` of
KestenAmenabilityAndSpectralRadius §1.1, of summable functions on a group, agrees on nonnegative
functions, when the group is countable, with the case of a countable discrete group acting on
itself. Other cases are the invertible operators of `E` acting on `ℙ ℝ E` (6.2b), `SL(2, ℝ)`
acting on a quotient `SL(2, ℝ)/Λ`, the affine group of `ℝ` acting on `ℝ`, and a group of C¹
diffeomorphisms of a manifold with a σ-algebra for which the evaluation `(g, p) ↦ g(p)` is
measurable.

**Checks.**

- `δ_g ∗ δ_x = δ_{g x}`, `δ_1 ∗ ν = ν`, and `(μ ∗ ν)(X) = μ(G) ν(X)`.
- When multiplication `G × G → G` is measurable (Mathlib's `MeasurableMul₂`), so that `μ₁ ∗ μ₂` is
  defined for measures on `G`, associativity: `(μ₁ ∗ μ₂) ∗ ν = μ₁ ∗ (μ₂ ∗ ν)` for s-finite
  measures, from `(g h) x = g (h x)`; for `X = G` this is Mathlib's `Measure.mconv_assoc`.
- For a countable group acting on itself, `(μ ∗ ν)({x}) = ∑_s μ({s}) ν({s⁻¹ x})`: the order of the
  factors matters when the group is not commutative.

*Needs:* Mathlib `MeasurableSMul₂`, `MeasurableMul₂`, `ContinuousSMul.measurableSMul₂`,
`Measure.mconv`, `Measure.mconv_assoc`, `Measure.bind`; Tau Ceti
`MeasureTheory.Measure.mconvolutionPower`, `MeasureTheory.Measure.mconvolutionPower_succ'`.

### 6.2b Stationary measures

**Definition.** With `G` and `X` as in 6.2a and a probability `μ` on `G`, a probability `ν` on `X`
is `μ`-stationary when `μ ∗ ν = ν`: `ν(B) = ∫ ν({x : g x ∈ B}) dμ(g)` for measurable `B`,
equivalently `∫ f dν = ∫∫ f(g x) dμ(g) dν(x)` for bounded measurable `f`, equivalently `ν` is
invariant for the Markov kernel `P_μ` of 6.2a (Mathlib's `ProbabilityTheory.Kernel.Invariant`).
Benoist and Quint, §2.4, give this definition and its equivalence with invariance of the kernel
for the actions that 6.2a cites them for.
So `ν` is a stationary law of the chain `x ↦ g_n ⋯ g_1 x`; invariance under each `g` is not
required. A probability `μ` carried by a measurable submonoid `H` of `G` is read on `H`, and the
definition then applies to every measurable space on which `H` acts with measurable action map,
whether `G` acts on it or not: an `H`-invariant measurable subset of `X`, or a space receiving an
`H`-equivariant measurable map from one. For instance, if every element of the support of a law
`μ` on the invertible operators of `E` maps a subspace `W` into itself, `μ` is carried by the
closed subgroup `H` of the invertible operators that map `W` onto itself, which acts
continuously, hence measurably (6.2a), on the complement of `ℙ ℝ W` in `ℙ ℝ E` and, through the
induced operators, on `ℙ ℝ (E ⧸ W)`; when `0 ≠ W ≠ E`, the whole group neither preserves the
first nor induces maps of the second. In 6.3, `G` is the group of invertible operators of `E`,
with the Borel σ-algebra of its topology as an open subset of `E →L[ℝ] E`, acting on `ℙ ℝ E`
with `borel (ℙ ℝ E)` by `Projectivization.map`; a law on `E →L[ℝ] E` carried by the invertible
operators is read on this group. The law `ν` of Layer 6 is the `μ` of this section, and the
stationary probability is written `η` there.

**Targets.**

- **Projective action** (prose target): the action of the invertible operators on `ℙ ℝ E` is
  continuous and both spaces are second countable, so the action map is measurable for the Borel
  σ-algebras (`MeasurableSMul₂`).

**Checks.**

- For `μ = δ_1` every probability is stationary, and a probability invariant under every element of
  the support of a finitely supported `μ` is `μ`-stationary.
- Stationary is weaker than invariant: for `g₀ x = x/2` and `g₁ x = (x + 1)/2` on `ℝ` and
  `μ = ½ δ_{g₀} + ½ δ_{g₁}`, Lebesgue measure on `[0, 1]` is `μ`-stationary, its images being the
  uniform laws on `[0, ½]` and `[½, 1]`, and it is invariant under neither map.
- A measurable map `φ : X → Y` with `φ(g x) = g φ(x)` carries `μ`-stationary probabilities to
  `μ`-stationary probabilities, since `φ_*(μ ∗ ν) = μ ∗ φ_* ν`.

*Needs:* 6.2a; Mathlib `ProbabilityTheory.Kernel.Invariant`, `MeasurableSMul₂`,
`Projectivization.map`, `borel`, `Measure.support`.

### 6.3 Furstenberg's positivity theorem

**Targets.**

- **Furstenberg** (`lyapunovExponent_zero_gt_iid`): for `d ≥ 2`, if the support of `ν` is strongly
  irreducible and the semigroup it generates (`Subsemigroup.closure` of `Measure.support`) is
  unbounded after normalising each element to determinant `±1`, then almost surely
  `λ_0 > (1/d) ∫ log |det g| dν`. Benoist and Quint, Thm 4.31, p. 70, for `GL(V)`: the right
  side is their `δ_μ` of (4.13)–(4.14), and the unboundedness hypothesis is theirs for the image
  of `Γ_μ` in the projective linear group; Viana, Thm 6.11, p. 105 (for `SL(2, ℝ)`).
- **Positivity on `SL(d, ℝ)`** (prose target, the case `det = 1`): `λ_0 > 0`. Benoist and Quint,
  Cor 4.32, p. 71.
- **Furstenberg's formula** (prose target): for strongly irreducible `ν`,
  `λ_0 = ∫∫ log (‖g v‖ / ‖v‖) dν(g) dη([v])` for every `ν`-stationary probability `η` on the
  projective space `ℙ ℝ E`, on which an invertible `g` acts by `Projectivization.map`. Viana,
  Thm 6.8, p. 102, for every stationary `η`; without strong irreducibility his Prop 6.7, p. 101,
  gives `λ_0` only as the maximum of the double integral over stationary `η`. Benoist and Quint,
  Thm 4.28(a), p. 67, prove the formula for every stationary `η` when the semigroup generated by
  the support is irreducible, under the integrability of Layer 6. Mathlib gives `ℙ ℝ E` the
  quotient topology (`Projectivization.instTopologicalSpace`) but no σ-algebra; the measures are
  taken for its Borel σ-algebra `borel (ℙ ℝ E)`.

**Proof route.** Benoist and Quint, §4.7 (from p. 70), the Guivarc'h–Raugi argument: the ratio of
the norm cocycle to the determinant cocycle has Birkhoff sums that diverge linearly unless a
stationary measure on projective space is invariant, and an invariant measure with unbounded
`Γ_μ` contradicts strong irreducibility. Viana's §6.3 (pp. 105–112) gives the two-dimensional
proof through convergence of `A_n^* η` to Dirac masses.

**Checks.**

- The pair of Check 6.2 (each with probability `½`) generates an unbounded group of determinant
  `1`, yet `λ_0 = 0` (simulation `8 · 10⁻⁴` over `2 · 10⁵` steps): strong irreducibility cannot be
  weakened to irreducibility. Benoist and Quint, Remark 4.34, p. 71.
- Replacing the quarter turn by the rotation by `π/4` gives a strongly irreducible unbounded law,
  and simulation gives `λ_0 ≈ 0.17 > 0`.
- A law carried by rotations, one of them by an irrational multiple of `π`: strongly irreducible
  but bounded, and `λ_0 = 0`.

*Needs:* 2.3, 4.2, 6.1, 6.2, 6.2b; ProbabilisticAndMetricNumberTheory §4.1; `Measure.support`,
`Subsemigroup.closure`; for the formula, `Projectivization.map` and `borel`.

## Layer 7: Subadditive limits in probability and combinatorics

### 7.1 The range of a random walk

Let `G` be a countable abelian group with all sets measurable, `ω : ℕ → G` the increments and
`S_k = ω 0 + ⋯ + ω (k − 1)`.

**Definitions.** `rangeCard ω n` is the number of distinct sites among `S_1, …, S_n`; `noReturn G`
is the event that `S_k ≠ 0` for all `k ≥ 1`.

**Targets.**

- **Subadditivity** (`isSubadditiveProcess_rangeCard`): for a shift-invariant law, `n ↦ R_n` is a
  subadditive process. Durrett, Example 6.4.3, p. 297.
- **Kesten–Spitzer–Whitman, stationary form** (`tendsto_rangeCard_div`): for a shift-invariant
  probability `m`, `R_n / n → m[1_{noReturn} | invariant σ-algebra]` almost surely. Durrett,
  Thm 6.3.1, p. 294.
- **Kesten–Spitzer–Whitman** (`tendsto_rangeCard_div_iid`): for i.i.d. increments,
  `R_n / n → P(noReturn)` almost surely. Durrett, p. 293 (the remark before Thm 6.3.1).
- **Recurrence criterion** (prose target): for i.i.d. increments, the walk returns to `0` almost
  surely exactly when `R_n / n → 0` almost surely.

**Proof route.** Durrett's (p. 294): `R_n ≥ ∑_{1 ≤ j ≤ n} 1_{noReturn} ∘ shift^j` and
`R_n ≤ k + ∑_{1 ≤ j ≤ n−k} 1_{A_k} ∘ shift^j`, with `A_k` the event of no return within `k` steps;
Birkhoff's theorem from ProbabilisticAndMetricNumberTheory §4.1 on both sides, then monotone
convergence of conditional expectations as `k → ∞`. The i.i.d. form uses ergodicity of the
Bernoulli shift (6.1). Subadditivity is the inclusion
`{S_{m+1}, …, S_{m+n}} = S_m + {S'_1, …, S'_n}`.

**Checks.**

- The nearest-neighbour walk on `ℤ` with `P(+1) = p = 0.7` has escape probability `|2p − 1| = 0.4`;
  simulation over `2 · 10⁵` steps gives `R_n / n = 0.3998`.
- The symmetric walk on `ℤ` is recurrent and `R_n / n → 0` (simulation `0.0034`).

*Needs:* 2.1, 6.1; ProbabilisticAndMetricNumberTheory §4.1; `TauCeti.Probability.shift`.

### 7.2 First-passage percolation

The edges of `ℤ^d`, `d ≥ 1`, are the pairs `(i, z)` joining `z` and `z + e_i`. Edge weights are
`τ : Fin d × (Fin d → ℤ) → ℝ≥0`, i.i.d. with law `ν`.

**Definitions.** A lattice path from `x` is a list of unit steps (`stepVec`, with endpoint
`pathEnd`); its travel time `pathWeight τ x p` is the sum of the weights of the edges it crosses;
`passageTime τ x y` is the infimum of travel times over paths from `x` to `y`. `timeConstant ν` is
`inf_{n ≥ 1} E T(0, n e₀) / n` in `ℝ≥0∞`.

**Targets.**

- **Triangle inequality** (`passageTime_le_add`): `T(x, z) ≤ T(x, y) + T(y, z)`.
- **Translation covariance** (`passageTime_translate`): translating the weights by `z` translates
  the passage times by `z`.
- **Time constant** (`tendsto_passageTime_div`): if `E T(0, e₀) < ∞`, the time constant is finite
  and `T(0, n e₀) / n` converges to it almost surely. Durrett, Example 6.5.4, p. 302.
- **Moment condition** (prose target): `E T(0, e₀) < ∞` holds when `E τ < ∞`, and, for `d ≥ 2`,
  more generally when the minimum of `2d` independent copies of `τ` has finite mean (through `2d`
  edge-disjoint paths from `0` to `e₀`, which exist exactly when `d ≥ 2`); in every dimension, if
  that minimum has infinite mean then `limsup T(0, n e₀)/n = ∞` almost surely. Durrett, p. 302
  and p. 303.
- **Other directions** (prose target): if `E T(0, e₀) < ∞` (by the symmetry of the lattice, the
  same as `E T(0, e_i) < ∞` for every `i`), then for every `x ∈ ℤ^d` the limit
  `μ(x) = lim T(0, n x) / n` exists almost surely and is constant; `μ(k x) = k μ(x)`,
  `μ(x + y) ≤ μ(x) + μ(y)`, `μ` is invariant under coordinate permutations and sign changes, and
  `μ(x) ≤ ‖x‖₁ E τ`.
- **Convergence in `L¹`** (prose target): under `E T(0, e₀) < ∞`, `T(0, n e₀)/n → μ(e₀)` in `L¹`.

**Proof route.** `f n τ = T(0, n e₀)` is a subadditive process over translation by `e₀`, by the
triangle inequality and translation covariance; translation preserves the product law
(`Measure.map_infinitePi_infinitePi_of_inj` along the translation of edges). Apply 2.3–2.4. The
limit is constant by Durrett's argument: changing finitely many weights changes `T(0, n e₀)` by a
bounded amount, so the limit is measurable for the tail of an enumeration of the edges, and
Kolmogorov's zero–one law (`ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`)
applies.

**Checks.**

- `d = 1`: the only path from `0` to `n e₀` without backtracking crosses the edges `0, …, n − 1`,
  so `T(0, n e₀) = τ_0 + ⋯ + τ_{n−1}` and the time constant is `E τ` (the strong law).
- `d = 1` and `P(τ > t) = t^{−2/3}` for `t ≥ 1`: the minimum of two copies has tail `t^{−4/3}` and
  mean `1 + 3 = 4`, while `E T(0, e₀) = E τ = ∞`. For `d = 1` the moment condition is `E τ < ∞`,
  and the clause on `2d` copies is false there.
- Constant weights `τ ≡ c`: `T(0, n e₀) = n c` in every dimension, and the time constant is `c`.

*Needs:* 2.3, 2.4; `Measure.infinitePi`, `Measure.map_infinitePi_infinitePi_of_inj`.

### 7.3 Longest common subsequences

**Definitions.** `lcsLength u v` is the length of a longest common subsequence of the lists `u, v`
(a longest list that is a sublist of both); for `ω : ℕ → α × α`, `lcsPrefix ω n` is the
`lcsLength` of the first `n` letters of the two coordinate words.

**Targets.**

- **Superadditivity** (`lcsPrefix_add_le`): `L_m(ω) + L_n(shift^m ω) ≤ L_{m+n}(ω)`. Durrett,
  Example 6.4.4, p. 297.
- **Chvátal–Sankoff limit** (`tendsto_lcsPrefix_div`): for a finite alphabet and a shift-ergodic
  law of letter pairs, `L_n / n → sup_{n ≥ 1} E L_n / n` almost surely. Durrett, Example 6.4.4,
  p. 297.
- **Bounds** (`lcs_constant_bounds`): for two independent i.i.d. words with letter law `ν`, the
  constant `γ` satisfies `ν{a} ≤ γ ≤ 1` for every letter `a`.

**Proof route.** Concatenating common subsequences of the two blocks gives superadditivity; apply
2.5 to `−L_n`. Bounds: `L_n ≥ min(#a in X_{<n}, #a in Y_{<n})` and the strong law; `L_n ≤ n`. The
i.i.d. law of pairs is ergodic by 6.1.

**Checks.**

- `lcsLength [0, 1, 0] [1, 0, 1] = 2`.
- A one-letter alphabet gives `γ = 1`; two uniform letters give `γ ≈ 0.81` (simulation `0.80`
  at `n = 800`), above the bound `½`; four uniform letters give `≈ 0.64 ≥ ¼`.

*Needs:* 2.5, 6.1.

## Downstream consumers

- Nonuniform hyperbolicity (Pesin theory, the Ruelle inequality and the Pesin entropy formula),
  which [HyperbolicDynamicsAndThermodynamicFormalism][hdtf] excludes, starts from the derivative
  cocycles and their exponents of 4.4 and the Oseledets splittings at Lyapunov regular points of
  5.4.
- Random Schrödinger operators: the Lyapunov exponent of the transfer-matrix cocycle and its
  positivity (6.3) give Anderson localisation in one dimension.
- First-passage percolation's shape theorem builds on 7.2.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved. The headlines with a Lean name are stated in `Suggested.lean`, each
with every conclusion this README attaches to it; that file is not an exhaustive acceptance test,
and the other headlines here are targets of the same standing, stated in prose.

Owned here:

- Fekete's lemma in `EReal` and its superadditive form;
- subadditive processes `IsSubadditiveProcess`, their growth constant `subadditiveRate` and
  Kingman's theorem in its almost-everywhere, `L¹` and ergodic forms;
- the consequences of 3.2 for the exterior-power norm `wedgeNorm` (degree one, top degree,
  log-concavity, positivity);
- linear cocycles `cocycle`, the exponent sums `lyapunovSum` and exponents `lyapunovExponent`, the
  Furstenberg–Kesten theorem for all exterior powers and the theorems of 4.3;
- the exponents of vectors, the maximal exponent and its integral, for cocycles that need not be
  invertible and for derivative cocycles of maps and flows (4.4);
- one-frequency cocycles with their phase complexification and averaged and partial exponents, the
  acceleration, Schrödinger cocycles with the discrete Schrödinger operators and spectra they come
  from, and the uniform hyperbolicity and the subcritical, critical and supercritical regimes of
  one-frequency `SL(2, ℂ)` cocycles (4.5, 4.5a, 4.6, 4.6a);
- slow subspaces `slowSubspace`, the backward generator `backwardGenerator`, Oseledets spaces
  `oseledetsSpace` and the multiplicative ergodic theorem in both forms, with the singular-value
  characterisation of the exponents;
- cocycles over actions of `ℤ^k × ℝ^ℓ`, Oseledets splittings, Lyapunov functionals and Lyapunov
  regular points (5.4); coarse Lyapunov exponents, coarse Lyapunov spaces, stable subspaces, coarse
  stable distributions and the coarse Lyapunov leaves built from the exponential stable sets of
  HyperbolicDynamicsAndThermodynamicFormalism §6.9 (5.5, 5.6); the elements of an action that are
  partially hyperbolic for a centre bundle, among them the Anosov elements, and their coarse
  Lyapunov leaves (5.7);
- strong irreducibility `IsStronglyIrreducible`, the exponents of i.i.d. products and
  Furstenberg's positivity theorem and formula;
- the convolution of a measure on a monoid with a measure on a space it acts on, and stationary
  measures (6.2a, 6.2b);
- the range `rangeCard` and `noReturn` with the Kesten–Spitzer–Whitman theorem; lattice paths,
  `passageTime` and `timeConstant` of first-passage percolation; `lcsLength`, `lcsPrefix` and the
  Chvátal–Sankoff limit.

**Not owned here.**

- Birkhoff's pointwise ergodic theorem: ProbabilisticAndMetricNumberTheory §4.1 owns it and it is
  consumed. Kingman's theorem contains it (Viana, Corollary 3.10, p. 27), but that derivation is
  not a target.
- Mixing, spectral theory, entropy, natural extensions, the Ornstein–Weiss limit lemma for
  subadditive functions on finite subsets of amenable groups, and Rokhlin towers are the subject of
  the classical-ergodic-theory roadmap
  [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md). The subadditive limits here are
  along `ℕ`, and the two-sided theorem works with an invertible base directly rather than through
  natural extensions.
- Uniform hyperbolicity of diffeomorphisms and flows, the exponential stable sets of continuous
  maps, partially hyperbolic sets, the strong stable sets of dominated splittings, thermodynamic
  formalism and equilibrium states are the subject of
  [HyperbolicDynamicsAndThermodynamicFormalism][hdtf], which excludes Lyapunov exponents and
  Pesin theory; its §6.9 is consumed in 5.6 and its §§7.8, 7.12 and 8.9 in 5.7.
- The norm of an exterior power as a product of singular values, its submultiplicativity, and the
  singular-value inequalities for products of matrices (the log-majorisation of Gelfand–Naimark and
  Horn, Weyl's majorant theorem) belong to
  [EigenvalueAndSingularValueInequalities](../EigenvalueAndSingularValueInequalities/README.md);
  its §2.4 is consumed in 3.1 and its §5.2 in 4.5.
- Bernoulli percolation and its critical probability belong to
  [BernoulliPercolation](../BernoulliPercolation/README.md) (§1.3); random walks on `ℤ^d`
  beyond the range theorem (Pólya, fluctuation theory) to
  [MarkovChainsAndRenewal](../MarkovChainsAndRenewal/README.md) and RandomWalkFluctuationTheory.

## Exact supplier contracts

### From Mathlib

- `Subadditive`, `Subadditive.tendsto_lim`, `Subadditive.lim` (`Mathlib/Analysis/Subadditive.lean`):
  Fekete's lemma for real sequences with `u n / n` bounded below.
- `birkhoffSum`, `birkhoffAverage` (`Mathlib/Dynamics/BirkhoffSum/Basic.lean`,
  `Mathlib/Dynamics/BirkhoffSum/Average.lean`); `MeasurePreserving`, `Ergodic`,
  `MeasurableSpace.invariants` (`Mathlib/Dynamics/Ergodic/`); `MeasureTheory.condExp`;
  `MeasureTheory.MeasurePreserving.integral_comp'`.
- `exteriorPower.map` (`Mathlib/LinearAlgebra/ExteriorPower/`), `exteriorPower.inner_ιMulti_ιMulti`
  (`Mathlib/Analysis/InnerProductSpace/ExteriorPower.lean`): the inner product on `⋀[ℝ]^k E`,
  with finite dimension.
- `LinearMap.singularValues`, `LinearMap.singularValues_antitone`
  (`Mathlib/Analysis/InnerProductSpace/SingularValues.lean`); `LinearMap.det`, `LinearMap.det_comp`.
- `Real.posLog` (`Mathlib/Analysis/SpecialFunctions/Log/PosLog.lean`), `Ring.inverse`.
- `Measure.infinitePi`, `Measure.map_infinitePi_infinitePi_of_inj`
  (`Mathlib/Probability/ProductMeasure.lean`),
  `ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`
  (`Mathlib/Probability/Independence/ZeroOne.lean`): product laws, their invariance under
  injective reindexing, and Kolmogorov's zero–one law.
- `Measure.support`, `Subsemigroup.closure`, `DirectSum.IsInternal`, `limUnder`.
- `Projectivization.instTopologicalSpace`, `Projectivization.map`
  (`Mathlib/Topology/Algebra/Projectivization.lean`, `Mathlib/LinearAlgebra/Projectivization/`)
  and `borel`: the quotient topology on `ℙ ℝ E`, the action of injective linear maps, and the Borel
  σ-algebra, for Furstenberg's formula in 6.3.
- `ENNReal.log` (`Mathlib/Analysis/SpecialFunctions/Log/ENNRealLog.lean`): the logarithm
  `ℝ≥0∞ → EReal` with `log 0 = ⊥`, for norms, products of singular values and distances that may
  vanish (4.4, 4.5, 5.6).
- `mfderiv` (`Mathlib/Geometry/Manifold/MFDeriv/Defs.lean`), `Diffeomorph`
  (`Mathlib/Geometry/Manifold/Diffeomorph.lean`), `Bundle.ContinuousRiemannianMetric`,
  `Bundle.RiemannianBundle` (`Mathlib/Topology/VectorBundle/Riemannian.lean`) and `Flow`
  (`Mathlib/Dynamics/Flow.lean`): the derivative cocycles of maps, flows and actions on manifolds,
  with tangent spaces normed by a continuous Riemannian metric (4.4, 5.4).
- `Manifold.riemannianEDist` (`Mathlib/Geometry/Manifold/Riemannian/PathELength.lean`): the
  extended distance on a manifold whose tangent spaces are normed, the infimum of the lengths of
  C¹ paths, for the stable sets of 5.6.
- `UnitAddCircle` (`Mathlib/Topology/Instances/AddCircle/Real.lean`), `lp`
  (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`), `spectrum`
  (`Mathlib/Algebra/Algebra/Spectrum/Basic.lean`) and `Matrix.toEuclideanLin`
  (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`): the circle of one-frequency cocycles, `ℓ²(ℤ)`,
  the spectrum of discrete Schrödinger operators, and square matrices as linear maps of Euclidean
  `ℂ^k`, whose singular values give the partial exponents (4.5, 4.6).
- `MeasurableSMul₂`, `MeasurableMul₂` (`Mathlib/MeasureTheory/Group/Arithmetic.lean`),
  `ContinuousSMul.measurableSMul₂` (`Mathlib/MeasureTheory/Constructions/BorelSpace/Basic.lean`),
  `Measure.mconv`, `Measure.mconv_assoc` (`Mathlib/MeasureTheory/Group/Convolution.lean`),
  `Measure.bind` (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`) and
  `ProbabilityTheory.Kernel.Invariant` (`Mathlib/Probability/Kernel/Invariance.lean`): jointly
  measurable actions and multiplications, the measurability of continuous actions for Borel
  σ-algebras, the convolution of measures on a monoid, and invariant measures of Markov kernels
  (6.2a, 6.2b).

### From Tau Ceti

- `TauCeti.Probability.shift` (`TauCeti/Probability/Process/PathLaw/Basic.lean`): the one-sided
  shift on `ℕ → α`.
- `LinearMap.rightSingularBasis`, `LinearMap.norm_apply_le_singularValues_mul_norm`
  (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean`): the right singular basis, left
  singular vectors and the singular-value bounds of a linear map between finite-dimensional inner
  product spaces.
- The ergodicity of the Bernoulli shift for an i.i.d. product law
  (`TauCeti/Probability/Ergodic/BernoulliShift.lean`), used in 6.1, 7.1 and 7.3.
- `MeasureTheory.Measure.mconvolutionPower`, `MeasureTheory.Measure.mconvolutionPower_succ'`
  (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`): the convolution powers of a measure on a
  measurable monoid, the point mass at `1` at `0` and convolved with the measure on the right at
  each step, and, for s-finite measures and jointly measurable multiplication, the same powers
  convolved on the left; used in 6.2a.

### From other roadmaps

- [ProbabilisticAndMetricNumberTheory](../ProbabilisticAndMetricNumberTheory/README.md) §4.1:
  Birkhoff's pointwise theorem, for a measure-preserving map of a probability space and an
  integrable real function, with almost-everywhere convergence of the Birkhoff averages to the
  conditional expectation on the invariant σ-algebra, and its ergodic form with limit the
  integral. Used in 4.3, 4.4, 5.2, 6.3 and 7.1.

### From EigenvalueAndSingularValueInequalities

- [EigenvalueAndSingularValueInequalities](../EigenvalueAndSingularValueInequalities/README.md)
  §2.4 (Exterior powers): for a linear map `A` between finite-dimensional real inner product
  spaces and every `k`, the operator norm of `exteriorPower.map k A` (through
  `LinearMap.toContinuousLinearMap`) is the product of the first `k` singular values
  `LinearMap.singularValues`, and the operator norm of the `k`-th exterior power of a composite is
  at most the product of the operator norms. No hypothesis beyond finite dimension. Used in 3.1,
  3.2, 4.1, 4.2 and 5.2.
- [EigenvalueAndSingularValueInequalities](../EigenvalueAndSingularValueInequalities/README.md)
  §5.2 (Horn's product inequality): for linear maps `A : F →ₗ[𝕜] G` and `B : E →ₗ[𝕜] F` between
  finite-dimensional inner product spaces over `𝕜 = ℝ` or `ℂ` and every `k`,
  `∏_{i<k} sᵢ(A ∘ B) ≤ ∏_{i<k} sᵢ(A) sᵢ(B)` for the singular values `sᵢ`. Used in 4.5, for
  complex matrices acting on Euclidean `ℂ^k`.

### From HyperbolicDynamicsAndThermodynamicFormalism

- [HyperbolicDynamicsAndThermodynamicFormalism][hdtf] §6.9 (global stable and unstable sets): for a
  continuous map `T` of a metric space with distance `d` and a point `x`, the exponential stable set
  `W^s_exp(x)` of the points `y` with `limsup_{n→∞} n⁻¹ log d(T^n y, T^n x) < 0`, where
  `log 0 = −∞`; each relation `y ∈ W^s_exp(x)` is an equivalence relation. Used in 5.6, for the maps
  `y ↦ a · y`.
- [HyperbolicDynamicsAndThermodynamicFormalism][hdtf] §7.8 (continuous invariant splittings):
  continuous subbundles of `TM` over a set, invariance under a C¹ diffeomorphism, and the uniform
  bound on the projections of a continuous invariant splitting over a compact invariant set. Used
  in 5.7.
- [HyperbolicDynamicsAndThermodynamicFormalism][hdtf] §7.12 (partially hyperbolic sets): a compact
  invariant set of a C¹ diffeomorphism with a continuous invariant splitting `E^s ⊕ E^c ⊕ E^u`,
  dominated in this order, with `E^s` uniformly contracting, `E^u` uniformly expanding and both
  nonzero at every point; the centre is constrained by domination only. Used in 5.7.
- [HyperbolicDynamicsAndThermodynamicFormalism][hdtf] §8.9 (strong stable sets of dominated
  splittings): for a continuous invariant splitting `E ⊕ F` over a compact invariant set with `E`
  uniformly contracting and dominated by `F`, the strong stable set `W^ss(x)` of the points whose
  orbits approach that of `x` exponentially and faster than the derivative contracts `F`; these
  sets are equal or disjoint, lie in the exponential stable set `W^s_exp(x)`, and equal it under a
  strong stable gap with `c = 0`. Used in 5.7.

### Mathlib results followed

- The pointwise ergodic theorem for normed spaces, built on the maximal ergodic theorem: where
  Mathlib has it, it replaces the supplier of ProbabilisticAndMetricNumberTheory §4.1 in the proof
  routes here; no statement of this roadmap changes.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Hammersley's theorem and Ulam's problem.** The longest increasing subsequence `ℓ(π_n)` of a
  uniform permutation satisfies `ℓ(π_n)/√n → γ` by Kingman's theorem applied to the Poisson process
  in the plane (Durrett, Example 6.5.2, pp. 301–302), and `γ = 2` by Logan–Shepp and
  Vershik–Kerov. It needs Poisson point processes on `ℝ²`.
- **Liggett's subadditive theorem** for arrays `X_{m,n}` stationary only along arithmetic
  progressions (Durrett, Thm 6.4.1 in full; Kallenberg, Thm 25.20), with age-dependent branching
  processes as the application (Durrett, Example 6.5.5).
- **Kesten's theorems on first-passage percolation**: the time constant vanishes exactly when
  `P(τ = 0) ≥ p_c`; the Cox–Durrett shape theorem; concentration and fluctuation bounds.
- **Noninvertible cocycles**: Raghunathan's and Ruelle's multiplicative ergodic theorem for
  matrices that need not be invertible, with exponents in `[−∞, ∞)`; cocycles of operators on
  Banach spaces (Ruelle, Mañé, Thieullen, Lian–Lu).
- **Simplicity and continuity of exponents**: the Guivarc'h–Raugi and Gol'dsheid–Margulis
  simplicity criteria, Avila–Viana's pinching and twisting criterion, continuity of exponents of
  i.i.d. products (Viana, Chapters 8–10), and the Mañé–Bochi theorem.
- **Limit theorems for random matrix products**: the central limit theorem and large deviations
  for `log ‖A_n v‖` (Benoist and Quint, Chapters 12–14).
- **Multiplicative ergodic theorems on manifolds and in higher rank**: Oseledets' theorem for the
  derivative cocycles of diffeomorphisms and flows of manifolds and for measure-preserving actions
  of `ℤ^k` and `ℝ^k`, by which almost every point is Lyapunov regular in the sense of 5.4; for
  totally Anosov and totally partially hyperbolic actions, those with a dense set of elements
  partially hyperbolic for one centre `E^c`, the Hölder continuity and integrability of the coarse
  Lyapunov distributions, the theorem that for each coarse Lyapunov exponent the leaves
  `W^{[χ]}_{E^c}` of 5.7 are already cut out by finitely many partially hyperbolic elements and
  form a Hölder foliation with smooth leaves, tangent to the coarse Lyapunov spaces of 5.6 at the
  Lyapunov regular points of an invariant measure, and the comparison of these leaves with the
  leaves `W^{[χ]}` of 5.6.
- **Avila's global theory of one-frequency cocycles**: convexity of `ε ↦ L(α, A_ε)` for analytic
  `SL(2, ℂ)` cocycles (Avila, §1.3, p. 7); for irrational `α`, quantization of the acceleration
  (Avila, Thm 5, p. 7), the resulting piecewise linearity, and the theorem that a cocycle with
  `L(α, A) > 0` is uniformly hyperbolic exactly when `L(α, A_ε)` is affine for `ε` near `0` (Avila,
  Thm 6 with Definition 2, p. 7); Johnson's theorem that, for a real continuous potential and
  irrational `α`, a real energy lies outside `Σ(v, α)` exactly when `A_E` is uniformly hyperbolic
  (Zhang, Thm 4, p. 7); and the resulting descriptions by the exponent and the acceleration, for
  irrational `α`, of the four kinds of real-analytic `SL(2, ℝ)` cocycles and, for real potentials
  analytic on a strip, of the subcritical, critical and supercritical parts of the spectrum (4.6a).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0; design
  ideas and provenance), at commit `f4bd822`: `CKMA/Dynamics/Ergodic/Pointwise.lean` proves,
  without `sorry`, Birkhoff's pointwise theorem and Kingman's theorem in the `L¹` form of 2.4, with
  supporting files `CKMA/Dynamics/Ergodic/Pointwise/Kingman*.lean` following the Avila–Bochi
  truncation. Its synopsis entries 10.7 (Kingman), 10.40 (Furstenberg–Kesten) and
  10.41 (Oseledets) are targets here; the `EReal` forms of 2.3 and 2.5 and all of Layers 3–7 are
  not formalized there.
- **Mathlib.** The pinned Mathlib proves the maximal ergodic theorem for a measure-preserving map,
  for integrable real functions and, for a finite measure, in weak-type form for integrable
  normed-space-valued ones (`Mathlib/Dynamics/BirkhoffSum/Maximal.lean`), but not the pointwise
  ergodic theorem; no Mathlib development treats subadditive processes or Lyapunov exponents.

## References

- R. Aoun and C. Sert, *Stationary probability measures on projective spaces 2: the critical
  case*, arXiv:2305.02879v2, 2023. Used: p. 2; Thm 1.5(ii), p. 4.
- A. Avila, *Global theory of one-frequency Schrödinger operators I: stratified analyticity of the
  Lyapunov exponent and the boundary of nonuniform hyperbolicity*, arXiv:0905.3902v1, 2009,
  published as *Global theory of one-frequency Schrödinger operators*, Acta Math. 215 (2015); the
  locators are those of arXiv v1. Used: (2)–(4) and §1.1, pp. 2–3; §1.3, pp. 6–7, with (6),
  Thm 5, Definition 2, Remark 3 and Thm 6, p. 7; §1.4, p. 8.
- Y. Benoist and J.-F. Quint, *Random Walks on Reductive Groups*, Ergebnisse der Mathematik 62,
  Springer, 2016. Used: §2.4; Thm 4.28(a), p. 67; §4.7, Thm 4.31, p. 70; Cor 4.32 and
  Remark 4.34, p. 71.
- L. Barreira, *Lyapunov Exponents*, Birkhäuser, 2017. Used: (7.1), p. 137; (7.2), p. 138;
  Thm 7.1.2, p. 139; Thm 10.1.8 and Lemma 10.1.9, p. 207; (10.6)–(10.9), pp. 207–208.
- R. Durrett, *Probability: Theory and Examples*, 5th ed., Cambridge University Press, 2019.
  Used: Thm 6.3.1, p. 294; Thm 6.4.1, pp. 296–297; Examples 6.4.3 and 6.4.4, p. 297;
  Example 6.5.1, pp. 300–301; Example 6.5.2, pp. 301–302; Example 6.5.4, pp. 302–303.
- O. Kallenberg, *Foundations of Modern Probability*, 3rd ed., Springer, 2021. Used: Lemma 25.19
  and Thm 25.20, p. 570; proof of Thm 25.20, pp. 571–572; Thm 25.21, p. 572.
- R. Spatzier and K. Vinhage, *Cartan actions of higher rank abelian groups and their
  classification*, arXiv:1901.06559v5, 2023. Used: §1, p. 4; Definition 4.1 and §4.1, p. 17; proof
  of Lemma 4.5, p. 18; §4.2 and Lemma 4.7, p. 19.
- M. Viana, *Lectures on Lyapunov Exponents*, Cambridge Studies in Advanced Mathematics 145,
  Cambridge University Press, 2014. Used: §2.1.1, p. 7; Examples 3.1–3.2, Thm 3.3 and Lemma 3.4,
  p. 21; §3.1.2, p. 23; Corollary 3.10, p. 27; Thm 3.12, p. 28; Thm 3.20, p. 34;
  §§4.2–4.3, pp. 40–59; Thm 4.1, pp. 38–39; Thm 4.2,
  p. 39; (4.39)–(4.40), p. 56; Prop 6.7, p. 101; Thm 6.8, p. 102; Thm 6.11, p. 105.
- M. Viana and K. Oliveira, *Foundations of Ergodic Theory*, Cambridge Studies in Advanced
  Mathematics 151, Cambridge University Press, 2016. Used: Example 3.3.1 and Thm 3.3.3, p. 78.
- Z. Zhang, *Uniform hyperbolicity and its relation with spectral analysis of 1D discrete
  Schrödinger operators*, arXiv:1305.4226v4, 2019. Used: Definition 2 and Corollary 1, p. 4;
  Thm 4 (Johnson's theorem), p. 7.

[hdtf]: ../HyperbolicDynamicsAndThermodynamicFormalism/README.md
