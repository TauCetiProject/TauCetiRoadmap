# Roadmap: identifiability of finite mixtures

**Summary.** A family of probability laws `F θ`, indexed by a parameter set `Θ`, has
identifiable finite mixtures when a mixture `∑ w θ · F θ`, with finitely many positive weights
summing to one, determines its weights `w`. This roadmap builds the general criteria and the
classical families.

- **Yakowitz–Spragins.** Finite mixtures of a family of probability measures are identifiable
  exactly when the family is linearly independent over ℝ as real functions on measurable sets.
- **Teicher's criterion.** Suppose the parameters are linearly ordered, each law has a transform
  `t ↦ ∫ g t dF θ` defined on a domain `S θ` that grows with `θ`, and for `θ < θ'` the ratio of
  the transform of `F θ'` to that of `F θ` tends to `0` along a fixed approach within `S θ` (to a
  boundary point, say), along which the transform of `F θ` does not vanish. Then finite
  mixtures of the family are identifiable. Gamma laws (shape and rate varying) and real normal
  laws (mean and variance varying, variance `0` allowed) follow.
- **Binomial mixtures.** Mixtures of the binomial laws `Bin(n, p)`, `p ∈ [0, 1]`, with at most
  `k` components are identifiable if and only if `2k ≤ n + 1`.
- **Arbitrary mixing laws.** A mixed Poisson law determines its mixing measure, and so does a
  normal variance mixture with fixed mean; here the mixing measure is any finite measure on
  `[0, ∞)`.
- **Teicher's product theorem.** For nonempty parameter sets, finite mixtures of the products
  `F θ ⊗ G θ'` are identifiable if and only if finite mixtures of `F` and of `G` are.

Everything rests on Mathlib's measures, Bochner integrals, characteristic and moment generating
functions, Vandermonde determinants and Lagrange interpolation, and on pinned Tau Ceti: mixed
Poisson laws, gamma moment generating functions, characteristic functions of mixtures, and the
determinacy of finite measures by moments and by Laplace transforms.

Layer 1 defines mixtures and identifiability and proves the linear-independence criterion.
Layer 2 is Teicher's criterion, Layer 3 its gamma and normal cases. Layer 4 is the binomial
threshold. Layer 5 treats mixtures over arbitrary mixing measures, and Layer 6 products.

## Conventions

- **Mixing weights.** Weights are finitely supported functions `w : Θ →₀ ℝ≥0`; the support of
  `w` is the set of parameters with positive weight. `IsMixingWeights w` says the weights sum to
  `1`. No structure on `Θ` is assumed: no measurable space, topology or order, except where a
  theorem states one.
- **Finite mixture.** `finiteMixture F w` is the measure `∑_{θ ∈ supp w} w θ • F θ`. For a
  finite parameter type and weights `p : StdSimplex ℝ≥0 Θ` it equals Tau Ceti's
  `TauCeti.Probability.finiteMixtureMeasure p F` when `w` has the weights of `p`, since terms of
  weight `0` vanish; here the parameter set may be infinite and weights are finitely supported,
  so that two mixtures of the same family are compared through their weights.
- **Identifiability.** `FiniteMixtureIdentifiable F` says that two mixing weights with the same
  finite mixture are equal; `IdentifiableUpTo F k` says this for mixing weights supported on at
  most `k` parameters. The first holds exactly when the second holds for every `k`. Equal weights
  are asked for, not equal mixtures up to a relabelling: the parameters carry the labels. If
  `F θ = F θ'` for `θ ≠ θ'`, the point masses at `θ` and `θ'` give the same mixture, so neither
  notion holds once `k ≥ 1`.
- **Measures.** `(F θ).real s` is `(F θ s).toReal`. Linear independence in 1.1 is Mathlib's
  `LinearIndependent ℝ` for the family `θ ↦ (s ↦ (F θ).real s)` of real functions on the type of
  measurable sets of `Ω`. Products are Mathlib's `Measure.prod`.
- **Families.** `gammaMeasure a r` is Mathlib's gamma law with shape `a` and rate `r`, a
  probability measure for `a, r > 0`; its parameter set in 3.1 is the subtype of pairs `(a, r)`
  with both positive. `gaussianReal m v` is Mathlib's normal law with mean `m` and variance
  `v : ℝ≥0`; for `v = 0` it is the point mass at `m` (`gaussianReal_zero_var`). `binomial n p`
  (`Bin(n, p)`) is Mathlib's binomial law on `ℕ` with `p` in `unitInterval`.
- **Arbitrary mixtures.** `TauCeti.Probability.mixedPoissonMeasure ρ` is `ρ.bind poissonMeasure`
  for a measure `ρ` on the rates `ℝ≥0`; the normal variance mixture of 5.2 is
  `ρ.bind (fun v => gaussianReal m v)`. In Layer 5 the mixing measures are finite, not
  necessarily of mass one.
- **Transforms.** In Layer 2, `t` ranges over an arbitrary type `T`, `g t : Ω → ℝ` is a test
  function and `∫ x, g t x ∂(F θ)` is the transform of `F θ` at `t`. The approach to a boundary
  point is a filter `l θ` on `T` that is not `⊥` and contains `S θ`, for instance
  `𝓝[<] r` with `S θ = Iio r`. "Domains increase" is `Monotone S`.

## Layer 1: mixtures and the linear-independence criterion

### 1.1 Yakowitz–Spragins

**Definitions** (`finiteMixture`, `IsMixingWeights`, `FiniteMixtureIdentifiable`,
`IdentifiableUpTo`): as in Conventions.

**Theorem** (`finiteMixtureIdentifiable_iff_linearIndependent`). For a family `F : Θ → Measure Ω`
of probability measures, finite mixtures of `F` are identifiable if and only if the functions
`s ↦ (F θ).real s` on measurable sets, `θ ∈ Θ`, are linearly independent over ℝ.

Route (Setiawaty, Theorem 2.16, with its proof; the theorem is due to Yakowitz and Spragins). By
`linearIndependent_iff`, linear independence says that a finitely supported `c : Θ →₀ ℝ` with
`∑ c θ · (F θ).real s = 0` for every measurable `s` is `0`.
(⇐) Let `w`, `w'` be mixing weights with the same mixture and `c = w − w'`, a real finitely
supported function. On a measurable `s` the mixture of `w` takes the finite value
`∑ w θ · F θ s`, so `∑ c θ · (F θ).real s = 0` for every measurable `s`; hence `c = 0` and
`w = w'`.
(⇒) Let `c ≠ 0` satisfy the relation. At `s = Ω` it gives `∑ c θ = 0`, since every `F θ` has
mass one. So `c` takes both signs; put `b = ∑_{c θ > 0} c θ > 0`, `w θ = max (c θ) 0 / b` and
`w' θ = max (− c θ) 0 / b`. These are mixing weights with disjoint nonempty supports, so
`w ≠ w'`, and the relation rearranges to equal finite values of their mixtures on every
measurable set, so the two mixtures are equal and finite mixtures are not identifiable.

**Checks.**
- The probability hypothesis is needed for (⇒). Take `Θ = {0, 1}`, `F 0 = δ₀` and `F 1 = 2 δ₀`
  on a one-point space. Then `2 F 0 − F 1 = 0`, so the family is linearly dependent. Mixing
  weights `w` give the mixture `(w 0 + 2 w 1) δ₀`, and `w 0 + w 1 = 1` makes `w 1` the mass
  minus one, so the mixture determines `w`.
- Uniform laws: `2 U[0, 2] = U[0, 1] + U[1, 2]` on every Borel set, since each side is Lebesgue
  measure on `[0, 2]` (the point `1` is null). So the uniform family is linearly dependent, and
  `U[0, 2]` and `½ U[0, 1] + ½ U[1, 2]` are one mixture with two different mixing weights.

*Needs:* Mathlib `linearIndependent_iff`.

### Examples

A family with `F θ = F θ'` for some `θ ≠ θ'` is linearly dependent (`F θ − F θ' = 0`) and not
identifiable, in agreement with 1.1 and with Conventions.

### Dependencies

Mathlib `linearIndependent_iff`.

## Layer 2: Teicher's criterion

### 2.1 Dominance forces linear independence

**Theorem** (`eq_zero_of_dominance`). Let `Θ` be linearly ordered, `φ : Θ → T → ℝ`, `S : Θ → Set T`
monotone, and `l θ` filters on `T`, none equal to `⊥`, with `S θ ∈ l θ`. Suppose `φ θ t ≠ 0`
eventually along `l θ`, and `φ θ' t / φ θ t → 0` along `l θ` whenever `θ < θ'`. If a finitely
supported `c : Θ →₀ ℝ` satisfies `∑ c θ · φ θ t = 0` for every `t` in the intersection of the
`S θ` over the support of `c`, then `c = 0`.

Route (Proved here; it is the limiting step of Teicher's proof as printed in Setiawaty,
Theorem 2.11, with the relation asked for only on the common domain of the support). Suppose
`c ≠ 0` and let `θ₀` be the least point of its support. Since `S` is monotone, the intersection
of the `S θ` over the support is `S θ₀`, which belongs to `l θ₀`. So eventually along `l θ₀` we
have `t ∈ S θ₀` and `φ θ₀ t ≠ 0`, and dividing the relation by `φ θ₀ t` gives
`c θ₀ = − ∑_{θ > θ₀} c θ · φ θ t / φ θ₀ t`, the sum running over the rest of the support. The
right side tends to `0` along `l θ₀`, and the left side is constant; as `l θ₀` is not `⊥`, limits
are unique (`tendsto_nhds_unique`), so `c θ₀ = 0`, contradicting `θ₀` in the support.

**Checks.**
- The non-vanishing hypothesis is needed. If `φ θ₀ = 0` for the least element `θ₀` of `Θ`, the
  ratios `φ θ' / φ θ₀` are `x / 0 = 0` and tend to `0`; yet `c` with `c θ₀ = 1` and `0`
  elsewhere satisfies the relation.
- Exponential laws of rates `1 < 3`, ordered by rate: the transforms `1/(1 − t)` on `t < 1` and
  `3/(3 − t)` on `t < 3`, with `l = 𝓝[<] 1` and `𝓝[<] 3`, satisfy the hypotheses; the ratio
  `3 (1 − t)/(3 − t)` tends to `0` as `t → 1⁻`.

*Needs:* Mathlib `tendsto_nhds_unique`, `Finset.min'`.

### 2.2 Teicher's theorem

**Theorem** (`finiteMixtureIdentifiable_of_dominance`). Let `Θ` be linearly ordered and
`F : Θ → Measure Ω` a family of finite measures. Let `g : T → Ω → ℝ`, `S : Θ → Set T` monotone,
and filters `l θ ≠ ⊥` with `S θ ∈ l θ`. Suppose `g t` is `F θ`-integrable for `t ∈ S θ`,
`∫ g t dF θ ≠ 0` eventually along `l θ`, and `(∫ g t dF θ') / (∫ g t dF θ) → 0` along `l θ`
whenever `θ < θ'`. Then finite mixtures of `F` are identifiable.

Route (Teicher's theorem, Setiawaty, Theorem 2.11, there for distribution functions with an
injective linear transform; the proof is written here in full). Let `w`, `w'` be mixing weights
with the same mixture. Put `u = min w w'`, `a = w − u` and `b = w' − u` (pointwise, in `ℝ≥0`).
Then `finiteMixture F w = finiteMixture F u + finiteMixture F a`, and likewise for `w'` with `b`.
The measure `finiteMixture F u` is finite, so it cancels (`Measure.add_left_inj`):
`finiteMixture F a = finiteMixture F b`. The supports of `a` and `b` are disjoint, and their
union is the support of the real function `c = a − b = w − w'`. For `t` in the intersection of the
`S θ` over that support, `g t` is integrable against every component of the two mixtures, so
`∫ g t d(finiteMixture F a) = ∑ a θ · ∫ g t dF θ` (`integral_add_measure`,
`integral_smul_measure`), and the same for `b`. Hence `∑ c θ · ∫ g t dF θ = 0` there, and 2.1 with
`φ θ t = ∫ g t dF θ` gives `c = 0`, that is `w = w'`.

**Checks.**
- Distinct parameters with equal components are excluded by the hypotheses. If `F θ = F θ'` with
  `θ < θ'`, the ratio of their transforms is `1` wherever the transform of `F θ` is nonzero, which
  is eventually along `l θ`; it does not tend to `0`.

*Needs:* 2.1; Mathlib `Measure.add_left_inj`, `integral_add_measure`, `integral_smul_measure`,
`Integrable.add_measure`, `Integrable.smul_measure`.

### Examples

For the exponential laws `expMeasure 1` and `expMeasure 3`, the moment generating functions are
`1/(1 − t)` and `3/(3 − t)`. The mixture `½ Exp(1) + ½ Exp(3)` has moment generating function
`1 + 3/5 = 8/5` at `t = 1/2`.

### Dependencies

2.1 into 2.2. Mathlib `tendsto_nhds_unique`, `Finset.min'`, `Measure.add_left_inj`,
`integral_add_measure`, `integral_smul_measure`, `Integrable.add_measure`,
`Integrable.smul_measure`.

## Layer 3: gamma and normal laws

### 3.1 Gamma mixtures

**Theorem** (`finiteMixtureIdentifiable_gammaMeasure`). Finite mixtures of the gamma laws
`gammaMeasure a r`, with shape `a > 0` and rate `r > 0` both varying, are identifiable.

Route (Setiawaty, Lemma 2.13, there with the Laplace transform; here with the moment generating
function). Order the parameters by rate, and for equal rates by decreasing shape: the linear order
pulled back from `(a, r) ↦ toLex (r, − a)` (`LinearOrder.lift'`, the map is injective; the conclusion of 2.2 does not mention the order,
so this instance is passed to 2.2 explicitly and the parameter type needs no order of its own). Apply 2.2
with `T = ℝ`, `g t x = exp (t x)`, `S (a, r) = Iio r` and `l (a, r) = 𝓝[<] r`; `S` is monotone
because the order compares rates first. The laws are probability measures
(`isProbabilityMeasure_gammaMeasure`). For `t < r`, `exp (t x)` is integrable
(`TauCeti.Probability.integrable_exp_mul_id_gammaMeasure`) and its integral is
`(1 − t / r) ^ (− a) > 0` (`TauCeti.Probability.mgf_id_gammaMeasure`). Let `(a, r) < (a', r')`. If
`r < r'`, then as `t → r⁻` the numerator `(1 − t / r') ^ (− a')` tends to the finite value
`(1 − r / r') ^ (− a')` (`Real.continuousAt_rpow_const`, the base being positive) and the
denominator `(1 − t / r) ^ (− a)` tends to `∞` because `− a < 0` and `1 − t / r → 0⁺`
(`tendsto_rpow_neg_nhdsGT_zero`), so the ratio tends to `0` (`Filter.Tendsto.div_atTop`). If
`r = r'` and `a > a'`, the ratio is `(1 − t / r) ^ (a − a')`, which tends to `0 ^ (a − a') = 0`
(`Real.continuousAt_rpow_const` with a positive exponent, `Real.zero_rpow`). In both cases the
ratio tends to `0`.

*Needs:* 2.2; Mathlib `LinearOrder.lift'`, `isProbabilityMeasure_gammaMeasure`,
`Real.continuousAt_rpow_const`, `tendsto_rpow_neg_nhdsGT_zero`, `Filter.Tendsto.div_atTop`,
`Real.zero_rpow`; Tau Ceti
`TauCeti.Probability.integrable_exp_mul_id_gammaMeasure`,
`TauCeti.Probability.mgf_id_gammaMeasure`.

### 3.2 Normal mixtures

**Theorem** (`finiteMixtureIdentifiable_gaussianReal`). Finite mixtures of the real normal laws
`gaussianReal m v`, with mean `m ∈ ℝ` and variance `v ≥ 0` both varying, are identifiable.

Route (Setiawaty, Lemma 2.12, there for positive variance; the same argument covers `v = 0`).
Order the parameters by decreasing variance, and for equal variances by decreasing mean: the order
pulled back from `(m, v) ↦ toLex (− v, − m)`, passed to 2.2 explicitly as in 3.1. Apply 2.2 with `T = ℝ`, `g t x = exp (t x)`,
`S = univ` and `l = atTop`. Every `exp (t x)` is integrable (`integrable_exp_mul_gaussianReal`)
with integral `exp (m t + v t² / 2) > 0` (`mgf_id_gaussianReal`), also for `v = 0`. For
`(m, v) < (m', v')`, the ratio is `exp ((m' − m) t + (v' − v) t² / 2)`. If `v' < v`, for `t > 0` the
exponent is `t² · ((v' − v) / 2 + (m' − m) / t)`, where `t² → ∞` and the second factor tends to
`(v' − v) / 2 < 0`; if `v' = v`, then `m' < m` and the exponent is `t · (m' − m)`. In both cases
the exponent tends to `− ∞` (`Filter.Tendsto.atTop_mul_neg`), so the ratio tends to `0`
(`Real.tendsto_exp_atBot`).

*Needs:* 2.2; Mathlib `LinearOrder.lift'`, `integrable_exp_mul_gaussianReal`, `mgf_id_gaussianReal`,
`Filter.Tendsto.atTop_mul_neg`, `Real.tendsto_exp_atBot`.

### Examples

- The point mass `δ₀ = gaussianReal 0 0` and `N(0, 1)` have moment generating functions `1` and
  `exp (t² / 2)`; their ratio `exp (− t² / 2)` tends to `0`, as the order of 3.2 requires.
- Restricting the gamma parameters to shape `1` gives the exponential laws `expMeasure r`
  (`expMeasure r = gammaMeasure 1 r` by definition). Mixing weights on a subset of the parameters
  are mixing weights on the whole set, so finite mixtures of exponential laws are identifiable.

### Dependencies

2.2. Mathlib `LinearOrder.lift'`, `isProbabilityMeasure_gammaMeasure`,
`integrable_exp_mul_gaussianReal`, `mgf_id_gaussianReal`; Tau Ceti
`TauCeti.Probability.integrable_exp_mul_id_gammaMeasure`,
`TauCeti.Probability.mgf_id_gammaMeasure`.

## Layer 4: binomial mixtures

### 4.1 The threshold `2k ≤ n + 1`

**Theorem** (`identifiableUpTo_binomial_iff`). For all `n, k : ℕ`, mixtures of the binomial laws
`Bin(n, p)`, `p ∈ [0, 1]`, with at most `k` components are identifiable if and only if
`2k ≤ n + 1`. For `k ≥ 1` this is `n ≥ 2k − 1`.

Route (Proved here; Ye and Bickel, Appendix A, state the result and attribute it to Teicher,
1963). Two facts are used.
(a) For `r ≤ n` and `p ∈ [0, 1]`,
`∑_{j ≤ n} C(j, r) · C(n, j) p^j (1 − p)^(n − j) = C(n, r) p^r`. Indeed
`C(j, r) C(n, j) = C(n, r) C(n − r, j − r)` for `r ≤ j ≤ n`, the terms with `j < r` vanish, and
the remaining sum is `C(n, r) p^r (p + (1 − p))^(n − r)` by the binomial theorem
(`Nat.choose_mul`, `add_pow`).
(b) For distinct reals `x₀ < x₁ < … < x_{n+1}`, put `v_i = 1 / ∏_{j ≠ i} (x_i − x_j)`. Then
`∑ v_i q(x_i) = 0` for every real polynomial `q` of degree at most `n`, and `v_i` has the sign
`(−1)^(n + 1 − i)`. Indeed, for a polynomial of degree less than the number `n + 2` of nodes, its
coefficient of `X^(n+1)` is `∑ q(x_i) v_i` (`Lagrange.coeff_eq_sum`), and that coefficient is `0`
when the degree is at most `n`. The sign: `x_i − x_j` is negative exactly for the `n + 1 − i`
indices `j > i`.

Sufficiency. Let `2k ≤ n + 1` and let `w`, `w'` be mixing weights with at most `k` support
points each and equal mixtures. The real function `c = w − w'` is supported on a set `Z` of at
most `2k ≤ n + 1` points. Comparing masses at `j ≤ n` (`binomial_real_singleton`),
`∑_{p ∈ Z} c p · C(n, j) p^j (1 − p)^(n − j) = 0`. Multiplying by `C(j, r)` and summing over
`j ≤ n`, (a) gives `C(n, r) · ∑_{p ∈ Z} c p · p^r = 0`, and `C(n, r) > 0`, so
`∑_{p ∈ Z} c p · p^r = 0` for every `r ≤ n`, in particular for `r < |Z|`. The Vandermonde matrix
of the distinct points of `Z` is invertible (`Matrix.det_vandermonde`), so `c = 0` and `w = w'`.
When `k = 0` there are no mixing weights with empty support, and the
statement is vacuous.

Necessity. Let `2k ≥ n + 2`. Take `x_i = i / (n + 1)` for `i = 0, …, n + 1`, distinct points of
`[0, 1]`, and `v_i` as in (b). For each `j ≤ n` the mass `C(n, j) p^j (1 − p)^(n − j)` is a
polynomial in `p` of degree at most `n`, so `∑ v_i · Bin(n, x_i){j} = 0`, and `q = 1` gives
`∑ v_i = 0`. The `v_i` alternate in sign, so the positive ones occupy `⌈(n + 2)/2⌉` indices and
the negative ones `⌊(n + 2)/2⌋`, both at most `k`. With `b = ∑_{v_i > 0} v_i > 0`, the weights
`v_i / b` on the `x_i` with `v_i > 0` and `− v_i / b` on those with `v_i < 0` are two mixing
weights with disjoint supports and at most `k` points each, and their binomial mixtures have the
same mass at every `j`. Measures on `ℕ` agreeing on singletons are equal
(`Measure.ext_of_singleton`), so the two mixtures coincide.

**Checks.**
- `n = 2`, `k = 2` (`2k = 4 > 3`): with nodes `0, 1/3, 2/3, 1` the construction gives
  `¼ δ₀ + ¾ δ_{2/3}` and `¾ δ_{1/3} + ¼ δ₁`. Both mixtures put mass `1/3` on each of `0, 1, 2`:
  `Bin(2, 2/3)` has masses `1/9, 4/9, 4/9`, and `¼ · 1 + ¾ · 1/9 = 1/3`.
- `n = 3`, `k = 2` (`2k = 4 ≤ 4`): the same two weights now give the different mixtures
  `(5/18, 1/6, 1/3, 2/9)` and `(2/9, 1/3, 1/6, 5/18)` on `0, …, 3`.
- `n = 1`, `k = 2`: `½ δ₀ + ½ δ₁` and `δ_{1/2}` both give the Bernoulli law with parameter `½`.
- `n = 0`, `k = 1` (`2 > 1`): `Bin(0, p) = δ₀` for every `p`, so the point masses at `p = 0` and
  `p = 1` give the same mixture. `n = 1`, `k = 1` (`2 ≤ 2`): `Bin(1, p)` has mass `p` at `1`, so it
  determines `p`.

*Needs:* Mathlib `binomial_real_singleton`, `Nat.choose_mul`, `add_pow`, `Matrix.det_vandermonde`,
`Lagrange.coeff_eq_sum`,
`Measure.ext_of_singleton`.

### Examples

Since `k` can exceed `(n + 1)/2`, finite mixtures of `Bin(n, p)`, `p ∈ [0, 1]`, are never
identifiable for a fixed `n`.

### Dependencies

Mathlib `binomial_real_singleton`, `Nat.choose_mul`, `add_pow`, `Matrix.det_vandermonde`,
`Lagrange.coeff_eq_sum`,
`Measure.ext_of_singleton`.

## Layer 5: arbitrary mixing measures

### 5.1 Mixed Poisson laws

**Theorem** (`eq_of_mixedPoissonMeasure_eq`). For finite measures `ρ`, `ρ'` on `ℝ≥0`, equal mixed
Poisson laws `mixedPoissonMeasure ρ = mixedPoissonMeasure ρ'` force `ρ = ρ'`.

Route (Proved here). Let `ν` be the image under `x ↦ (x : ℝ)` of `ρ` with density `exp (− x)`,
and `ν'` likewise. By `TauCeti.Probability.mixedPoissonMeasure_real_singleton` the mass of the
mixed Poisson law at `k` is `∫ exp (− x) x^k / k! dρ`, so `∫ y^k dν = k! · (mass at k)`
(`integral_map`, `integral_withDensity_eq_integral_smul`), and the moments of `ν` and `ν'`
agree. Moreover `exp (|y| / 2)` is `ν`-integrable: it is continuous and
`∫⁻ exp (|y| / 2) dν = ∫⁻ exp (− x / 2) dρ ≤ ρ(ℝ≥0) < ∞`; likewise for `ν'`. So `TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp` gives `ν = ν'`. The
coercion `ℝ≥0 → ℝ` is a measurable embedding (`NNReal.isClosedEmbedding_coe`,
`Topology.IsClosedEmbedding.measurableEmbedding`), so `ρ` and `ρ'` with density `exp (− x)` are
equal (`MeasurableEmbedding.map_injective`). Taking density `exp x` once more returns `ρ` and `ρ'`
(`withDensity_mul`, `withDensity_one`).

**Checks.**
- The mixing measure need not have mass one: for `ρ = 2 δ₁` the mixed Poisson law is twice the
  Poisson law of rate `1`, with mass `2 e^(−1)` at `0`.

*Needs:* Mathlib `integral_map`, `integral_withDensity_eq_integral_smul`,
`NNReal.isClosedEmbedding_coe`, `Topology.IsClosedEmbedding.measurableEmbedding`,
`MeasurableEmbedding.map_injective`, `withDensity_mul`, `withDensity_one`; Tau Ceti
`TauCeti.Probability.mixedPoissonMeasure_real_singleton`,
`TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp`.

### 5.2 Normal variance mixtures

**Theorem** (`eq_of_bind_gaussianReal_eq`). Fix `m ∈ ℝ`. For finite measures `ρ`, `ρ'` on the
variances `ℝ≥0`, if `ρ.bind (gaussianReal m ·) = ρ'.bind (gaussianReal m ·)` then `ρ = ρ'`.

Route (Proved here). The kernel `v ↦ gaussianReal m v` is measurable (`measurable_gaussianReal`
composed with `v ↦ (m, v)`), and the mixture has the finite mass `ρ(ℝ≥0)` (`Measure.bind_apply`
at the whole space). By `Measure.charFun_bind` and `charFun_gaussianReal`, its characteristic
function at `t` is `exp (i t m) · ∫ exp (− v t² / 2) dρ(v)`. Equal mixtures and
`exp (i t m) ≠ 0` give `∫ exp (− (t² / 2) v) dρ = ∫ exp (− (t² / 2) v) dρ'` for every real `t`
(`integral_complex_ofReal` turns the complex integrals into real ones). Every `u ≥ 0` is `t² / 2`
for `t = √(2u)`, so the Laplace transforms of `ρ` and `ρ'` agree on `[0, ∞)`, and
`TauCeti.Measure.ext_of_forall_integral_exp_neg_mul_eq` gives `ρ = ρ'`.

**Checks.**
- For `ρ = δ₀` the mixture is `δ_m`, and for `ρ = δ₁` it is `N(m, 1)`; their characteristic
  functions `exp (i t m)` and `exp (i t m − t² / 2)` differ at every `t ≠ 0`.

*Needs:* Mathlib `measurable_gaussianReal`, `Measure.bind_apply`, `charFun_gaussianReal`,
`integral_complex_ofReal`, `MeasureTheory.integral_const_mul`; Tau Ceti `Measure.charFun_bind`,
`TauCeti.Measure.ext_of_forall_integral_exp_neg_mul_eq`.

### Examples

A finite mixture is the case of a finitely supported mixing measure: for mixing weights `w` on
`ℝ≥0`, `mixedPoissonMeasure (∑ w r · δ_r) = ∑ w r · poissonMeasure r`. So 5.1 contains the
identifiability of finite Poisson mixtures, and 5.2 that of finite normal variance mixtures with
a common mean.

### Dependencies

Mathlib `integral_map`, `integral_withDensity_eq_integral_smul`, `NNReal.isClosedEmbedding_coe`,
`Topology.IsClosedEmbedding.measurableEmbedding`, `MeasurableEmbedding.map_injective`,
`withDensity_mul`, `withDensity_one`, `measurable_gaussianReal`, `Measure.bind_apply`,
`charFun_gaussianReal`, `integral_complex_ofReal`, `MeasureTheory.integral_const_mul`; Tau Ceti
`TauCeti.Probability.mixedPoissonMeasure_real_singleton`,
`TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp`,
`Measure.charFun_bind`, `TauCeti.Measure.ext_of_forall_integral_exp_neg_mul_eq`.

## Layer 6: products

### 6.1 Teicher's product theorem

**Theorem** (`finiteMixtureIdentifiable_prod_iff`). Let `F : Θ → Measure Ω` and
`G : Θ' → Measure Ω'` be families of probability measures with `Θ` and `Θ'` nonempty. Finite
mixtures of `(θ, θ') ↦ F θ ⊗ G θ'` are identifiable if and only if finite mixtures of `F` and
finite mixtures of `G` are.

Route (Setiawaty, Theorem 2.19 with its proof for arbitrary mixtures and Theorem 2.20 for finite
ones, after Teicher, 1967, there for products of members of one family; the finite case for two
families is written here in full). First, for a family of
probability measures with identifiable finite mixtures, any two weights `w`, `w' : Θ →₀ ℝ≥0`,
not necessarily of total mass one, with the same mixture are equal: the total masses of the
mixtures are `∑ w` and `∑ w'`, so these agree; if they are `0` both weights vanish, and otherwise
dividing by them gives mixing weights with the same mixture.
(⇐) Let `W`, `W'` be mixing weights on `Θ × Θ'` with the same product mixture. Fix a measurable
`A ⊆ Ω` and put `c_A(θ') = ∑_θ W (θ, θ') · F θ A`, a finitely supported weight on `Θ'`, and
`c'_A` likewise. For measurable `B ⊆ Ω'`, `Measure.prod_prod` gives that the mixture of `W` has
value `∑_{θ'} c_A(θ') · G θ' B` on `A ×ˢ B`. So the measures `finiteMixture G c_A` and
`finiteMixture G c'_A` agree on measurable sets, and by the first step `c_A = c'_A`. Hence for
every `θ'` the weights `W (·, θ')` and `W' (·, θ')` give the same values `∑_θ W (θ, θ') · F θ A`
on every measurable `A`, so the same mixture of `F`, and by the first step they are equal.
So `W = W'`.
(⇒) Fix `θ'₀ ∈ Θ'`. For mixing weights `w` on `Θ`, the product mixture of the image of `w`
under `θ ↦ (θ, θ'₀)` is `(finiteMixture F w).prod (G θ'₀)`: both take the value
`(∑ w θ · F θ A) · G θ'₀ B` on every rectangle `A ×ˢ B` (`Measure.prod_prod`), which determines
the product measure (`Measure.prod_eq`). So two mixing weights on `Θ` with equal mixtures of `F`
have images with equal product mixtures; these images are mixing weights on `Θ × Θ'`, so they
are equal, and so are the weights (`Finsupp.mapDomain_injective`; the mixture of an image is
computed by `Finsupp.sum_mapDomain_index`). The same with a fixed
`θ₀ ∈ Θ` gives the statement for `G`.

**Checks.**
- The nonempty hypotheses are needed for (⇒). If `Θ` is empty, the product family has no
  parameters, so its finite mixtures are identifiable for want of mixing weights; but `G` can be
  any family, for instance two parameters with the same law, whose mixtures are not identifiable.

*Needs:* Mathlib `Measure.prod_prod`, `Measure.prod_eq`,
`Finsupp.mapDomain_injective`, `Finsupp.sum_mapDomain_index`.

### Examples

By 3.1 and 6.1, finite mixtures of products `Γ(a, r) ⊗ Γ(a', r')` of two gamma laws, all four
parameters varying, are identifiable; by 3.2 and 6.1 the same holds for products of two real
normal laws with free means and variances.

### Dependencies

Mathlib `Measure.prod_prod`, `Measure.prod_eq`,
`Finsupp.mapDomain_injective`, `Finsupp.sum_mapDomain_index`.

## Scope and ownership

**Owned here.** Finite mixtures over arbitrary parameter sets and the two identifiability notions
(Layer 1); the Yakowitz–Spragins characterization (1.1); Teicher's dominance criterion (2.1,
2.2); gamma and real normal finite mixtures (3.1, 3.2); the binomial threshold (4.1); mixed
Poisson laws and normal variance mixtures over arbitrary finite mixing measures (5.1, 5.2);
Teicher's product theorem for finite mixtures (6.1).

**Used from the libraries.** Pinned Tau Ceti supplies the mixed Poisson law and its point masses,
the gamma moment generating function, the characteristic function of a mixture, and determinacy of
finite measures by moments and by Laplace transforms; Tau Ceti's `finiteMixtureMeasure` and
`gaussianMixtureMeasure` are finite mixtures over a finite index set, which Conventions relates to
`finiteMixture`. Pinned Tau Ceti identifies the mixing measure of an i.i.d. mixture
(`TauCeti.MeasureTheory.Measure.ext_of_bind_infinitePi_eq`, the uniqueness in de Finetti's
theorem), a mixture over a different kind of family; neither pinned Mathlib nor pinned Tau Ceti
has an identifiability result for finite mixtures of a parametric family, for mixed Poisson laws
or for normal variance mixtures.

**Neighbours.** HankelFormsAndRealMomentProblems (2.1 there) proves that two measures
representing the same moments up to degree `2k` coincide when the Hankel section of size `k + 1`
is not positive definite; the sufficiency half of 4.1 needs moments only up to degree
`2k − 1`, for signed measures on at most `2k` given points, and uses the Vandermonde determinant
directly. StandardDistributions
describes mixtures as `Measure.bind` and does not treat identifiability.
KMeansAndHierarchicalClustering leaves Gaussian-mixture identifiability out of its scope.
HiddenMarkovIdentifiabilityAndGrowthTransforms treats the equivalence and identifiability of hidden
Markov models, a different notion, and assumes linear independence of emission rows instead of
deriving it.

**Not treated.** Teicher's results for binomial mixtures with distinct numbers of trials, for
negative binomial laws and for additively closed families; location and location-scale mixtures
(uniform, triangular, Cauchy) and elliptical families; mixtures of multivariate normal laws; the
identifiability of arbitrary (not finitely supported) mixtures beyond 5.1 and 5.2; product
theorems for arbitrary mixing measures; estimation, the EM algorithm and rates of convergence.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`,
Apache-2.0) proves, without `sorry`, in
`PaperLib/MeasureTheory/OptimalTransport/MixtureWasserstein/GaussianIdentifiability.lean`:
`MeasureTheory.IsIdentifiableMixtureFamily`, identifiability of a set of measures through lists
indexed by `Fin J` with positive weights, distinct components and a matching bijection; the
sufficient direction of 1.1 in transform form,
`MeasureTheory.isIdentifiableMixtureFamily_of_linearIndependent_transform`; identifiable finite
mixtures of multivariate normal laws on `EuclideanSpace ℝ ι` with positive semidefinite covariance,
`MeasureTheory.isIdentifiableMixtureFamily_multivariateGaussian_posSemidef`, which contains 3.2 on
that carrier; and the uniform counterexample of 1.1,
`MeasureTheory.not_isIdentifiableMixtureFamily_Icc_uniform`. In
`PaperLib/Statistics/Bayesian/MixtureLikelihood.lean` it defines identifiability over arbitrary
mixing probability measures for density kernels, `ProbabilityTheory.IsMixtureIdentifiable`, and
proves the case `n = 1`, `k = 2` of the failure in 4.1,
`ProbabilityTheory.not_isMixtureIdentifiable_bernoulliMixtureKernel`.
google-deepmind/formal-papers-2021 (commit `1f8df356f`), in
`arxiv/2107.09296/Papers/arxiv_2107_09296/PoissonIdentifiability.lean`, proves 5.1 for probability
mixing measures, `Papers.arxiv_2107_09296.isMixtureIdentifiable_poissonKernel1D`, through the
bivariate case, with mixtures written as mixed probability mass functions.
google-deepmind/formal-papers-2022 (commit `8ef8ddd10`), in
`arxiv/2206.11094/Papers/arxiv_2206_11094/GeometricExtensions.lean`, proves 5.1 for probability
mixing measures in Tau Ceti's `mixedPoissonMeasure` form,
`Papers.arxiv_2206_11094.mixedPoissonMeasure_injective`, through the probability generating
function. Our 5.1 has the same conclusion for finite mixing measures of any mass; its form, an
equality of the two mixed Poisson laws implying equality of the mixing measures, is the standard
statement of injectivity. These libraries are not dependencies of Tau Ceti; this roadmap restates
for Tau Ceti results that PaperLib and those collections have in Lean.

**Relation to PaperLib.** PaperLib identifies a mixture with a set of component measures and
compares two representations by a bijection of index lists. Here mixtures are indexed by a
parameter set and compared through finitely supported weights, so that identifiability includes
the injectivity of the parametrization and the statements of Layers 3–6 are about the parameters
of the families. For an injective family the two notions agree. PaperLib's criterion takes any
transform that is linear on mixtures; 1.1 is the characterization itself, with both directions,
and Layer 2 supplies the transforms.

## Exact supplier contracts

### From Mathlib

- `linearIndependent_iff` (`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`): a family is
  linearly independent iff every finitely supported combination equal to `0` is `0`.
- `tendsto_nhds_unique` (`Mathlib/Topology/Separation/Hausdorff.lean`): limits along a filter
  that is not `⊥` in a Hausdorff space are unique.
- `Finset.min'` (`Mathlib/Data/Finset/Max.lean`): least element of a nonempty finset.
- `MeasureTheory.Measure.add_left_inj`
  (`Mathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean`):
  `ν₁ + μ = ν₂ + μ ↔ ν₁ = ν₂` for σ-finite `μ`.
- `MeasureTheory.integral_add_measure`, `MeasureTheory.integral_smul_measure`,
  `MeasureTheory.Integrable.add_measure`, `MeasureTheory.Integrable.smul_measure`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`,
  `Mathlib/MeasureTheory/Function/L1Space/Integrable.lean`):
  integrals and integrability against sums and finite multiples of measures.
- `LinearOrder.lift'` (`Mathlib/Order/Basic.lean`): the linear order pulled back along an
  injective map.
- `ProbabilityTheory.isProbabilityMeasure_gammaMeasure`
  (`Mathlib/Probability/Distributions/Gamma.lean`):
  `0 < a → 0 < r → IsProbabilityMeasure (gammaMeasure a r)`.
- `ProbabilityTheory.integrable_exp_mul_gaussianReal`, `ProbabilityTheory.mgf_id_gaussianReal`,
  `ProbabilityTheory.charFun_gaussianReal`, `ProbabilityTheory.measurable_gaussianReal`
  (`Mathlib/Probability/Distributions/Gaussian/Real.lean`): `exp (t x)` is integrable for every
  `t`, the moment generating function is `exp (μ t + v t² / 2)`, the characteristic function is
  `exp (t μ i − v t² / 2)`, and `gaussianReal` is jointly measurable in mean and variance.
- `ProbabilityTheory.binomial_real_singleton`
  (`Mathlib/Probability/Distributions/Binomial.lean`):
  `Bin(n, p).real {k} = C(n, k) p^k (1 − p)^(n − k)`.
- `Matrix.det_vandermonde` (`Mathlib/LinearAlgebra/Vandermonde.lean`): the Vandermonde
  determinant is `∏_{i < j} (v j − v i)`.
- `MeasureTheory.Measure.ext_of_singleton` (`Mathlib/MeasureTheory/Measure/Dirac/Basic.lean`):
  measures on a countable type agreeing on singletons are equal.
- `MeasureTheory.integral_map` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): change of
  variables under an a.e.-measurable map.
- `integral_withDensity_eq_integral_smul`, `integral_complex_ofReal`
  (`Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean`): the integral against
  `μ.withDensity f` for a measurable `f : X → ℝ≥0` is `∫ f x • g x dμ`; the complex integral of a
  real function is the real integral.
- `MeasureTheory.withDensity_mul`, `MeasureTheory.withDensity_one`
  (`Mathlib/MeasureTheory/Measure/WithDensity.lean`): `μ.withDensity (f * g)` is
  `(μ.withDensity f).withDensity g` for measurable `f`, `g`, and `μ.withDensity 1 = μ`.
- `MeasurableEmbedding.map_injective` (`Mathlib/MeasureTheory/Measure/Map.lean`),
  `NNReal.isClosedEmbedding_coe` (`Mathlib/Topology/MetricSpace/Basic.lean`),
  `Topology.IsClosedEmbedding.measurableEmbedding`
  (`Mathlib/MeasureTheory/Constructions/BorelSpace/Basic.lean`): images of measures under a
  measurable embedding determine the measures; the coercion `ℝ≥0 → ℝ` is a closed embedding, hence
  a measurable embedding.
- `MeasureTheory.Measure.bind_apply` (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`): the value
  of `m.bind f` on a measurable set is `∫⁻ f a s dm` for an a.e.-measurable kernel.
- `MeasureTheory.Measure.prod_prod`, `MeasureTheory.Measure.prod_eq`
  (`Mathlib/MeasureTheory/Measure/Prod.lean`), `Finsupp.mapDomain_injective`,
  `Finsupp.sum_mapDomain_index` (`Mathlib/Data/Finsupp/Basic.lean`): product measures on
  rectangles, a σ-finite product measure is determined by its values on measurable rectangles,
  injectivity of `Finsupp.mapDomain` along an injective map, sums over an image weight.
- `Nat.choose_mul`, `add_pow`: `C(n, k) C(k, s) = C(n, s) C(n − s, k − s)` for `s ≤ k`, and the
  binomial theorem.
- `Lagrange.coeff_eq_sum` (`Mathlib/LinearAlgebra/Lagrange.lean`): for distinct nodes and a
  polynomial `P` of degree less than their number `N`, the coefficient of `X^(N−1)` in `P` is
  `∑_i P(x_i) / ∏_{j ≠ i} (x_i − x_j)`.
- `Real.continuousAt_rpow_const`, `tendsto_rpow_neg_nhdsGT_zero`, `Real.zero_rpow`,
  `Filter.Tendsto.div_atTop`, `Filter.Tendsto.atTop_mul_neg`, `Real.tendsto_exp_atBot`,
  `MeasureTheory.integral_const_mul`: continuity of `x ↦ x ^ q` where `x ≠ 0` or `q ≥ 0`;
  `x ^ y → ∞` as `x → 0⁺` for `y < 0`; `0 ^ y = 0` for `y ≠ 0`; a bounded-limit numerator over a
  denominator tending to `∞` tends to `0`; `f · g → −∞` when `f → ∞` and `g` tends to a negative
  limit; `exp x → 0` as `x → −∞`; constants leave the integral.

### From Tau Ceti

- `TauCeti.Probability.mixedPoissonMeasure`,
  `TauCeti.Probability.mixedPoissonMeasure_real_singleton`
  (`TauCeti/Probability/Distributions/Poisson/Mixed/Basic.lean`): `ρ.bind poissonMeasure`, and its
  mass at `k` is `∫ exp (− x) x^k / k! dρ`, for every measure `ρ` on `ℝ≥0`.
- `TauCeti.Probability.integrable_exp_mul_id_gammaMeasure`,
  `TauCeti.Probability.mgf_id_gammaMeasure` (`TauCeti/Probability/Distributions/Gamma/Basic.lean`):
  for `a, r > 0` and `t < r`, `exp (t x)` is integrable against `gammaMeasure a r` and its integral
  is `(1 − t / r) ^ (− a)`.
- `MeasureTheory.Measure.charFun_bind` (`TauCeti/Probability/Distributions/Mixture.lean`): for an
  a.e.-measurable kernel and a finite mixture, the characteristic function of `ρ.bind K` is
  `∫ charFun (K a) t dρ`.
- `TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp`
  (`TauCeti/Probability/Moments/Determinacy.lean`): two measures on `ℝ` with some finite
  `∫ exp (a |x|)`, `a > 0`, and equal moments are equal.
- `TauCeti.Measure.ext_of_forall_integral_exp_neg_mul_eq`
  (`TauCeti/Probability/Moments/LaplaceDeterminacy.lean`): two finite measures on `ℝ≥0` with equal
  `∫ exp (− t x)` for every `t ≥ 0` are equal.

## References

- B. Setiawaty, *A survey on the identifiability of finite mixtures*, Journal of Mathematics and
  Its Applications (IPB) 3(2) (2004), 29–44: Definition 2.8, Theorems 2.11, 2.16, 2.19, 2.20,
  Lemmas 2.12, 2.13, Corollary 2.14.
- Y. Ye and P. J. Bickel, *Binomial mixture model with U-shape constraint*, arXiv:2107.13756v1
  (2021), Appendix A.
- P. J. Green, *Introduction to finite mixtures*, arXiv:1705.01505v1 (2017), §3.1.
- H. Holzmann, A. Munk and T. Gneiting, *Identifiability of finite mixtures of elliptical
  distributions*, Scand. J. Statist. 33 (2006), 753–763, §2.2 and §4.
- H. Teicher, *Identifiability of finite mixtures*, Ann. Math. Statist. 34 (1963), 1265–1269.
- H. Teicher, *Identifiability of mixtures of product measures*, Ann. Math. Statist. 38 (1967),
  1300–1302.
- S. J. Yakowitz and J. D. Spragins, *On the identifiability of finite mixtures*, Ann. Math.
  Statist. 39 (1968), 209–214.
