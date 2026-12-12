# Roadmap: shot noise and Campbell's theorem

**Summary.** Shot noise is the random signal `X(t) = Σ_i g(t − τ_i, M_i)` produced when a
homogeneous Poisson process of rate λ ≥ 0 on the whole real line, with points `τ_i`, triggers
copies of a response `g`, each copy modulated by an independent random mark `M_i` with law ν. With
a constant mark this is the filtered Poisson process `Σ_i h(t − τ_i)`; with real marks and
`g(s, m) = m h(s)` it has random amplitudes. The marked points form a Poisson random measure `N`
on `ℝ × E` with intensity `λ Leb ⊗ ν`, and `X(t) = ∫ g(t − s, m) N(ds, dm)`. The roadmap proves
the classical formulas for it.

- Integrals against a Poisson random measure: for a Poisson random measure `N` with intensity Λ
  on any measurable space and a measurable real `f`, `f` is almost surely integrable against `N`
  when `∫ min(|f|, 1) dΛ < ∞`, and almost surely not when that integral is infinite; in the first
  case `E exp(i ∫ f dN) = exp(∫ (e^{i f} − 1) dΛ)`. For `f` integrable against Λ,
  `E ∫ f dN = ∫ f dΛ`; for `f, h` integrable and square integrable,
  `Cov(∫ f dN, ∫ h dN) = ∫ f h dΛ`; for bounded integrable `f` the cumulant generating function
  of `∫ f dN` is `θ ↦ ∫ (e^{θ f} − 1) dΛ`; and for `f` integrable and square integrable and
  intensities `λ Λ` with λ → ∞, `(∫ f dN − λ ∫ f dΛ)/√λ` has characteristic functions converging
  to those of the centred normal law of variance `∫ f² dΛ`. No σ-finiteness of Λ is assumed.
- Campbell's theorem for shot noise, as instances: for `g` integrable against `Leb ⊗ ν`, `X(t)`
  is integrable with mean `λ ∫ g`; if `g` is also square integrable, `X(t)` is square integrable
  and `Cov(X(t), X(t + τ)) = λ ∫ g(s, m) g(s + τ, m)`. For a bounded integrable kernel the
  cumulant generating function of `X(t)` is `θ ↦ λ ∫ (e^{θ g} − 1)`, so the n-th cumulant is
  `λ ∫ gⁿ`.
- For every measurable kernel the process `t ↦ X(t)` is strictly stationary, and as λ → ∞ the
  standardised process `(X(t) − λ ∫ g)/√λ` converges, in the sense of finite-dimensional
  characteristic functions, to the centred Gaussian process with covariance
  `C(τ) = ∫ g(s, m) g(s + τ, m)`, for `g` integrable and square integrable.

The roadmap rests on the Tau Ceti library of Poisson random measures: their definition through
independent Poisson counts, the Campbell formula for random measures, the Laplace functional, the
mapping theorem and uniqueness of the law, and, for σ-finite intensities, the law that identifies
the intensity of a Poisson random measure with its parameter. Layer 1 proves the integrability
dichotomy, the characteristic functional, the mean, the covariance, the cumulants and the Gaussian
limit on a general space; Layer 2 reads off Campbell's theorem and the cumulants for shot noise;
Layer 3 proves stationarity and the Gaussian limit of the shot-noise process. A worked example
reads off the stationary law of the infinite-server queue.

## Conventions

1. **Poisson random measures.** A Poisson random measure with intensity Λ on a measurable space
   `X` is a map `N : Ω → Measure X` on a probability space `(Ω, P)` satisfying Tau Ceti's
   `TauCeti.Probability.IsPoissonRandomMeasure P N Λ`: `N` is measurable, its counts on finitely
   many disjoint measurable sets of finite intensity are independent with Poisson laws of means
   their intensities, and its count on a measurable set of infinite intensity is almost surely
   infinite. No σ-finiteness of Λ is assumed in Layer 1.
2. **Integrals.** For `f : X → [0, ∞]` the integral `∫ f dN` is the lower Lebesgue integral. For
   real `f` it is the Bochner integral against `N ω`, which is zero when `f` is not integrable
   against `N ω`. For a counting measure `Σ_i δ_{x_i}` and a measurable `f`, integrability of `f`
   is the absolute summability of the family `f(x_i)`, and the integral is its sum. Measurability
   is needed: on two points `a ≠ b` with the trivial σ-algebra, `f(a) = 0` and `f(b) = 1`, the
   family is summable with sum 1 against `δ_a + δ_b`, but every measurable function is constant
   and that measure has no nonempty null set, so `f` is not integrable and its integral is 0.
3. **The marked model.** In Layers 2–3 and the worked example, `X = ℝ × E` for a measurable space
   `E` of marks, ν is a probability measure on `E`, the rate λ lies in `ℝ≥0`, and the intensity is
   `λ Leb ⊗ ν`. The rate zero is allowed: then `N = 0` almost surely. Every integral over `ℝ × E`
   without a measure is against `Leb ⊗ ν`, and `∫ g` abbreviates it. Kernels are functions
   `g : ℝ × E → ℝ` of the pair `(s, m)`; the shot noise is
   `markedShotNoise g N t = X(t) = ∫ g(t − s, m) N(ds, dm)`.
4. **Moments.** Covariance is Mathlib's `covariance`, the cumulant generating function is `cgf`
   (the logarithm of `mgf`), and the n-th cumulant is the n-th derivative of `cgf` at zero.
5. **Proved here.** "(Proved here.)" and "route proved here" mark a statement whose proof is
   written out in full in its route in this README; they make no claim that a formal proof
   exists.

## Layer 1: integrals against a Poisson random measure

### 1.1 The library's Poisson calculus

This section has no target. It lists the facts about a Poisson random measure `N` with intensity
Λ that the routes below use, each a library declaration or a short consequence of them. Layer 1
has no sections numbered 1.2 and 1.3.
- Campbell's formula: for σ-finite Λ, `E ∫ f dN = ∫ f dΛ` in `[0, ∞]` for measurable `f ≥ 0`.
  The intensity of `N`, the mixture `P.bind N`, equals Λ: `N` has the law `poissonLaw Λ`
  (`TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw`), whose mixture is Λ
  (`MeasureTheory.Measure.join_poissonLaw`). Tau Ceti's formula for the intensity of a random
  measure, `MeasureTheory.Measure.lintegral_intensity`, then gives the identity.
- The Laplace functional: `E exp(−∫ f dN) = exp(−∫ (1 − e^{−f}) dΛ)` for measurable
  `f : X → [0, ∞]`, with `exp(−∞) = 0`
  (`TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`).
- Counts: on a measurable set of finite intensity the count is almost surely finite, on a set of
  intensity zero it is almost surely zero, and counts on disjoint sets of finite intensity are
  independent Poisson variables.
- Images and laws: the image of `N` under a measurable map is a Poisson random measure with the
  image intensity, and two Poisson random measures with one intensity have one law.
- Restriction: for a measurable `S ⊆ X`, `ω ↦ (N ω)|_S` is a Poisson random measure with intensity
  `Λ|_S` (`TauCeti.Probability.IsPoissonRandomMeasure.restrict`).
- Existence: for σ-finite Λ the library builds a Poisson random measure with intensity Λ. On the
  half-line, the arrival times of independent exponential gaps of rate λ form one with intensity
  λ Leb.

*Needs:* Tau Ceti `MeasureTheory.Measure.lintegral_intensity`,
`TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw`,
`MeasureTheory.Measure.join_poissonLaw`,
`TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`,
`TauCeti.Probability.IsPoissonRandomMeasure.restrict`.

### 1.4 Integrability

For a Poisson random measure `N` with intensity Λ on a measurable space `X` and a measurable
`f : X → ℝ`: if `∫ min(|f|, 1) dΛ < ∞`, then almost surely `f` is integrable against `N`; if
`∫ min(|f|, 1) dΛ = ∞`, then almost surely it is not (`integrable_dichotomy`). No σ-finiteness
of Λ is needed. Source: Last–Penrose, Proposition 12.1 (for an s-finite intensity). Route (proved
here, from the Laplace functional). Write `F(ω) = ∫ |f| dN ∈ [0, ∞]`; integrability of `f`
against `N ω` is `F(ω) < ∞`, as `f` is measurable. For `0 < u ≤ 1`, the Laplace functional at
`u |f|` gives `E e^{−u F} = exp(−∫ (1 − e^{−u|f|}) dΛ)`. If `∫ min(|f|, 1) dΛ < ∞`, then as
`u ↓ 0` the integrand `1 − e^{−u|f|}` tends to zero pointwise and is bounded by
`min(u|f|, 1) ≤ min(|f|, 1)`, so the right side tends to 1 by dominated convergence; on the left,
`e^{−uF}` tends to the indicator of `{F < ∞}` with bound 1, so `P(F < ∞) = 1`. If
`∫ min(|f|, 1) dΛ = ∞`, use `1 − e^{−y} ≥ (1 − e^{−1}) min(y, 1)` for `y ≥ 0` (concavity on
`[0, 1]`, monotonicity beyond): then `∫ (1 − e^{−|f|}) dΛ = ∞`, so `E e^{−F} = 0` and `F = ∞`
almost surely.

*Needs:* Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`; Mathlib
`MeasureTheory.tendsto_lintegral_of_dominated_convergence`.

**Checks.**
- `X = ℝ`, Λ = λ Leb with λ > 0: `f(s) = 1/(1 + |s|)` is square integrable but
  `∫ min(|f|, 1) dΛ = ∞`, so `f` is almost surely not integrable against `N`; `f(s) = |s|^{−1/2}`
  on `(0, 1)` and zero elsewhere is integrable, with `∫ f dΛ = 2λ`, not square integrable, and
  almost surely integrable against `N`.
- An infinite atom, for `X` with measurable singletons: for Λ = `∞ · δ_a`, `∫ min(|f|, 1) dΛ` is
  `0` when `f(a) = 0` and `∞` otherwise. Almost surely `N({a}) = ∞` and `N(X ∖ {a}) = 0`, so
  `∫ |f| dN = ∞ · |f(a)|` is finite exactly when `f(a) = 0`, as the statement says.

### 1.5 The characteristic functional

For a Poisson random measure `N` with intensity Λ on a measurable space `X` and a measurable
`f : X → ℝ` with `∫ min(|f|, 1) dΛ < ∞`,

```text
E exp(i ∫ f dN) = exp(∫ (e^{i f} − 1) dΛ)
```

(`integral_cexp_integral`). The integrand on the right is integrable, as
`|e^{ix} − 1| ≤ min(|x|, 2) ≤ 2 min(|x|, 1)`. (Proved here; Last–Penrose, Theorem 3.9, is the
nonnegative analogue.)

*The finite-window formula*, the lemma behind 1.5, 1.7 and 1.8 (stated in the README only; proved
here). Let `A ⊆ X` be measurable with `Λ(A) < ∞`, let `f` be measurable with `|f| ≤ C` and
`f = 0` outside `A`, and let `w = i` or `w = θ` with θ real. Then `e^{w ∫ f dN}` is integrable and

```text
E exp(w ∫ f dN) = exp(∫ (e^{w f} − 1) dΛ).
```

Route. Almost surely `N(A) < ∞`, and then `f` is integrable against `N` with
`|∫ f dN| ≤ C N(A)`. *Simple `f`.* Let `f = Σ_{j<n} c_j 1_{A_j}` with disjoint measurable
`A_j ⊆ A`. Almost surely `∫ f dN = Σ_j c_j K_j` with `K_j = N(A_j)`, and the `K_j` are independent
Poisson variables of means `Λ(A_j)`. The characteristic function of a Poisson variable of mean
`a` is `exp(a(e^{iu} − 1))` and its moment generating function is `exp(a(e^{θ} − 1))`, finite for
every θ; by independence the left side is `Π_j exp(Λ(A_j)(e^{w c_j} − 1))`, which is the right
side because `e^{wf} − 1 = Σ_j (e^{w c_j} − 1) 1_{A_j}`. *Bounded `f`.* Put
`s_k = 1_A ⌊k f⌋/k`, simple with `|s_k − f| ≤ 1/k` and `|s_k| ≤ C + 1`. Where `N(A) < ∞`,
`|∫ s_k dN − ∫ f dN| ≤ N(A)/k → 0`. The left sides converge by dominated convergence, with bound
1 for `w = i` and `e^{|θ|(C+1)N(A)}` for `w = θ`, integrable because `N(A)` is Poisson. The right
sides converge because the integrands vanish outside `A`, have modulus at most `2e^{|w|(C+1)}`
and converge pointwise, and `Λ(A) < ∞`.

*Limit.* For `k ≥ 1` put `f_k = f · 1{1/k ≤ |f| ≤ k}`. It is bounded by `k` and vanishes
outside `A_k = {|f| ≥ 1/k}`, and `Λ(A_k) ≤ k ∫ min(|f|, 1) dΛ < ∞`, so the finite-window formula
with `w = i` gives the identity for `f_k`. As `k → ∞`, `f_k → f` pointwise with `|f_k| ≤ |f|`. By
1.4, `f` is almost surely integrable against `N`, so `∫ f_k dN → ∫ f dN` almost surely; the left
sides converge with bound 1 and the exponents on the right converge with the integrable bound
`2 min(|f|, 1)`.

*Needs:* §1.4; Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure.iIndepFun`,
`TauCeti.Probability.IsPoissonRandomMeasure.hasLaw`,
`TauCeti.Probability.IsPoissonRandomMeasure.ae_lt_top`,
`TauCeti.Probability.mgf_id_map_cast_poissonMeasure`; Mathlib
`ProbabilityTheory.charFun_map_cast_poissonMeasure`,
`ProbabilityTheory.iIndepFun.charFun_map_fun_sum_eq_prod`, `ProbabilityTheory.iIndepFun.mgf_sum`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**
- The integrability hypothesis is needed. Take `X = ℝ × E`, Λ = λ Leb ⊗ ν with λ > 0 and ν a
  probability measure, `f = 2π` on `[0, ∞) × E` and `f = 1` on `[−1, 0) × E`. Then
  `e^{if} − 1` is integrable and the right side is `exp(λ(e^{i} − 1))`, of modulus
  `exp(−λ(1 − cos 1)) < 1`; but `∫ min(|f|, 1) dΛ = ∞`, so by 1.4 `f` is almost surely not
  integrable against `N`, the Bochner integral is zero and the left side is 1.
- `f = u 1_B` with `Λ(B) < ∞`: the formula gives `exp(Λ(B)(e^{iu} − 1))`, the characteristic
  function of a Poisson count of mean `Λ(B)` at `u`.

### 1.6 The mean

For a Poisson random measure `N` with intensity Λ on a measurable space `X` and `f : X → ℝ`
integrable against Λ, the random variable `∫ f dN` is integrable and `E ∫ f dN = ∫ f dΛ`
(`mean_poissonIntegral`). No σ-finiteness of Λ is needed. Source: Last–Penrose, Proposition 2.7.
Route (proved here). *Reduction to measurable `f`.* Choose a measurable `f'` equal to `f` outside
a measurable Λ-null set `Z`. Almost surely `N(Z) = 0`, as `Z` has intensity zero, and then `f` and
`f'` agree `N ω`-almost everywhere, so `∫ f dN = ∫ f' dN` almost surely; replace `f` by `f'`. For
measurable `f`, `ω ↦ ∫ f dN` is measurable: it is the integral of a fixed function against the
kernel `ω ↦ N ω`. *Restriction.* The set `S = {f ≠ 0}` is the union over `k ≥ 1` of the sets
`{|f| ≥ 1/k}`, each of intensity at most `k ∫ |f| dΛ < ∞`, so `Λ|_S` is σ-finite. The restriction
`N|_S` is a Poisson random measure with intensity `Λ|_S` (1.1), and every function vanishing
outside `S` has the same integral against `N ω` and against `(N ω)|_S`, and the same integral
against Λ and against `Λ|_S`. *Campbell.* Campbell's formula (1.1) for `N|_S` and `|f|` gives
`E ∫ |f| dN = ∫ |f| dΛ < ∞`. So `f` is almost surely integrable against `N`, and
`|∫ f dN| ≤ ∫ |f| dN` makes `∫ f dN` integrable. Where `f` is integrable against `N ω`,
`∫ f dN = ∫ f⁺ dN − ∫ f⁻ dN`, and Campbell's formula for each part gives
`E ∫ f dN = ∫ f⁺ dΛ − ∫ f⁻ dΛ = ∫ f dΛ`.

*Needs:* Tau Ceti `MeasureTheory.Measure.lintegral_intensity`,
`TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw`,
`MeasureTheory.Measure.join_poissonLaw`,
`TauCeti.Probability.IsPoissonRandomMeasure.restrict`,
`TauCeti.Probability.IsPoissonRandomMeasure.ae_eq_zero`; Mathlib
`MeasureTheory.StronglyMeasurable.integral_kernel`,
`MeasureTheory.integral_eq_lintegral_pos_part_sub_lintegral_neg_part`.

**Checks.**
- `f = 1_B` with `Λ(B) < ∞`: `E N(B) = Λ(B)`, the mean of a Poisson count of mean `Λ(B)`.
- An intensity of infinite mass: `X = (0, 1)`, `Λ(dx) = x^{−3/2} dx` and `f(x) = x`. Then
  `Λ(X) = ∞`, `∫ f dΛ = ∫_0^1 x^{−1/2} dx = 2`, and the sum of the points of `N` has mean 2.
- Integrability cannot be dropped: for `X = (0, 1)`, Λ Lebesgue measure and `f(x) = 1/x`,
  `∫ min(|f|, 1) dΛ = 1`, so by 1.4 `f` is almost surely integrable against `N`, but
  `E ∫ f dN = ∫ f dΛ = ∞` by Campbell's formula: `∫ f dN` is not integrable, and the right side
  is the Bochner value zero.

### 1.7 The covariance

For a Poisson random measure `N` with intensity Λ on a measurable space `X` and `f, h : X → ℝ`
integrable and square integrable against Λ, the random variable `∫ f dN` is square integrable and

```text
Cov(∫ f dN, ∫ h dN) = ∫ f h dΛ
```

(`covariance_poissonIntegral`). No σ-finiteness of Λ is needed. Source: Last–Penrose,
Lemma 12.2. Route (own organisation). Reduce to measurable `f` and `h` as in 1.6.
*Second moment.* For measurable `p ≥ 0` with `∫ p dΛ < ∞`,
`E(∫ p dN)² = ∫ p² dΛ + (∫ p dΛ)²` in `[0, ∞]`. For `p` bounded by `C` and zero outside a
measurable `A` with `Λ(A) < ∞`, the finite-window formula of 1.5 with `w = θ` gives
`E e^{θ ∫ p dN} = exp(∫ (e^{θ p} − 1) dΛ)` for every real θ. Since `0 ≤ ∫ p dN ≤ C N(A)`, for
`|θ| ≤ 1` the θ-derivatives of order at most two of `e^{θ ∫ p dN}` are bounded by
`(1 + C N(A))² e^{C N(A)}`, integrable because `N(A)` is Poisson, so two derivatives at `θ = 0`
may be taken under the expectation; on the right the second derivative at zero is
`∫ p² dΛ + (∫ p dΛ)²`. For general `p` put `p_k = min(p, k) 1{p ≥ 1/k}` for `k ≥ 1`: it is
bounded by `k`, zero outside `{p ≥ 1/k}`, of intensity at most `k ∫ p dΛ`, and `p_k ↑ p`; use
monotone convergence on both sides.
*Polarisation.* For measurable `p, q ≥ 0` with `∫ p, ∫ q, ∫ p², ∫ q²` finite against Λ, apply the
second moment to `p + q`, `p` and `q` and subtract:
`E[∫ p dN · ∫ q dN] = ∫ p q dΛ + ∫ p dΛ · ∫ q dΛ`.
*Signed functions.* Split `f` and `h` into positive and negative parts. Each part has a finite
second moment, so `∫ f dN`, almost surely the difference of the integrals of its parts (1.6), is in
`L²`. Expanding the product into four terms gives
`E[∫ f dN · ∫ h dN] = ∫ f h dΛ + ∫ f dΛ · ∫ h dΛ`; subtract the product of the means (1.6).

*Needs:* §1.5, §1.6; Mathlib `ProbabilityTheory.covariance`.

**Checks.**
- `f = 1_A` and `h = 1_B` with `Λ(A), Λ(B) < ∞`: `Cov(N(A), N(B)) = Λ(A ∩ B)`.
- Marks of infinite total mass: `X = ℝ × (0, 1)`, Λ = `λ Leb ⊗ ν` with λ > 0 and
  `ν(dm) = m^{−3/2} dm`, which has infinite mass, and `f(s, m) = m 1_{[0,1)}(s)`. Then `∫ f dN` is
  the sum of the marks of the points in `[0, 1) × (0, 1)`, with mean `λ ∫ m ν(dm) = 2λ` (1.6) and
  variance `λ ∫ m² ν(dm) = 2λ/3`.
- Integrability cannot be dropped: for `X = ℝ`, Λ Lebesgue measure and `f = h = 1/(1 + |s|)`,
  `f` is square integrable with `∫ f² dΛ = 2`, but `∫ min(|f|, 1) dΛ = ∞`, so by 1.4
  `∫ f dN = 0` almost surely and the covariance is zero.

### 1.8 Cumulants

For a Poisson random measure `N` with intensity Λ on a measurable space `X` and `f : X → ℝ`
integrable against Λ and bounded (`|f| ≤ C` everywhere), the cumulant generating function of
`∫ f dN` is

```text
cgf(θ) = ∫ (e^{θ f} − 1) dΛ,   θ ∈ ℝ,
```

and its n-th derivative at zero is `∫ fⁿ dΛ` for every `n ≥ 1` (`cgf_poissonIntegral`). No
σ-finiteness of Λ is needed. (Proved here.) Route. Reduce to measurable `f` as in 1.6, truncating
the measurable version at `±C` so that it is still bounded by `C`. For `k ≥ 1` put
`f_k = f 1{|f| ≥ 1/k}`: it is bounded by `C` and vanishes outside `A_k = {|f| ≥ 1/k}`, and
`Λ(A_k) ≤ k ∫ |f| dΛ < ∞`. The finite-window formula of 1.5 with `w = θ` gives
`E e^{θ ∫ f_k dN} = exp(∫ (e^{θ f_k} − 1) dΛ)`. As `k → ∞`, `f_k → f` pointwise and the right side
converges to `exp(∫ (e^{θ f} − 1) dΛ)` by dominated convergence, using
`|e^{θx} − 1| ≤ |θ| e^{|θ|C} |x|` for `|x| ≤ C`. On the left, `f` is almost surely integrable
against `N` (1.6), so `∫ f_k dN → ∫ f dN` almost surely; the second moments
`E e^{2θ ∫ f_k dN} = exp(∫ (e^{2θ f_k} − 1) dΛ) ≤ exp(2|θ| e^{2|θ|C} ∫ |f| dΛ)` are bounded in
`k`, so the family is uniformly integrable, the limit `e^{θ ∫ f dN}` is integrable by Fatou's
lemma, and the expectations converge to `E e^{θ ∫ f dN}`
(`MeasureTheory.tendsto_Lp_finite_of_tendsto_ae` with `p = 1`). Hence `mgf` is the positive
number `exp(∫ (e^{θ f} − 1) dΛ)` and `cgf` is its exponent. For `n ≥ 1`, the n-th derivative of
`θ ↦ ∫ (e^{θ f} − 1) dΛ` is `∫ fⁿ e^{θ f} dΛ`, by induction with
`hasDerivAt_integral_of_dominated_loc_of_deriv_le` and, for `θ'` within 1 of `θ`, the bound
`|fⁿ e^{θ' f}| ≤ C^{n−1} e^{(|θ|+1)C} |f|`; at zero it is `∫ fⁿ dΛ`.

*Needs:* §1.5, §1.6; Mathlib `ProbabilityTheory.cgf`, `ProbabilityTheory.mgf`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`,
`MeasureTheory.tendsto_Lp_finite_of_tendsto_ae`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `f = u 1_B` with `Λ(B) < ∞`: `cgf(θ) = Λ(B)(e^{θu} − 1)`, the cumulant generating function of
  `u` times a Poisson count of mean `Λ(B)`; the n-th cumulant is `uⁿ Λ(B)`.
- Integrability cannot be dropped: for `X = ℝ`, Λ Lebesgue measure and the bounded
  `f = 1/(1 + |s|)`, `∫ f dN = 0` almost surely (1.4), so `cgf` vanishes identically and so do its
  derivatives, while `∫ f² dΛ = 2`.

### 1.9 The Gaussian limit at high intensity

Let rates `λ_n → ∞` and, for each `n`, a Poisson random measure `N_n` with intensity `λ_n Λ` on a
measurable space `X`, all on one probability space, and let `f : X → ℝ` be integrable and square
integrable against Λ. Then

```text
E exp(i (∫ f dN_n − λ_n ∫ f dΛ)/√λ_n)  →  exp(−½ ∫ f² dΛ)
```

(`tendsto_cexp_standardized_poissonIntegral`). No σ-finiteness of Λ is needed. The statement is
at frequency one; applied to `u f`, which satisfies the same hypotheses, it gives the limit
`exp(−½ u² ∫ f² dΛ)` at every real frequency `u`. (Proved here.) Route. Reduce to measurable `f` as in 1.6: a Λ-null set has intensity zero for every `λ_n Λ`.
Consider `n` with `λ_n > 0` and put `f_n = f/√λ_n`. Then
`∫ min(|f_n|, 1) d(λ_n Λ) ≤ √λ_n ∫ |f| dΛ < ∞`, so 1.5 gives
`E exp(i ∫ f_n dN_n) = exp(λ_n ∫ (e^{i f/√λ_n} − 1) dΛ)`; as `∫ f_n dN_n = (∫ f dN_n)/√λ_n`,
multiplying by `exp(−i √λ_n ∫ f dΛ)` gives

```text
E exp(i (∫ f dN_n − λ_n ∫ f dΛ)/√λ_n) = exp(λ_n ∫ (e^{i f/√λ_n} − 1 − i f/√λ_n) dΛ).
```

Pointwise, `λ (e^{iy/√λ} − 1 − iy/√λ) → −y²/2` as `λ → ∞`, and
`|e^{ix} − 1 − ix| ≤ x²/2` bounds the integrand by `f²/2`, which is integrable; dominated
convergence gives the limit `exp(−½ ∫ f² dΛ)`.

*Needs:* §1.5; Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure.ae_eq_zero`; Mathlib
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**
- `f = 1_B` with `Λ(B) = 1`: the statement is the normal approximation of a Poisson count of mean
  `λ_n`, standardised by `√λ_n`, at frequency one; the limit is `e^{−1/2}`.
- Square integrability cannot be dropped: for `X = (0, 1)`, Λ Lebesgue measure and
  `f(x) = x^{−1/2}`, the exponent above is `2 ∫_{1/√λ_n}^∞ (e^{iy} − 1 − iy) y^{−3} dy`, whose real
  part tends to `−∞`, so the left side tends to 0, while `∫ f² dΛ` is the Bochner value zero and
  the right side is 1.
- Integrability cannot be dropped: for `X = ℝ`, Λ Lebesgue measure and `f = 1/(1 + |s|)`, every
  `∫ f dN_n` with `λ_n > 0` is zero almost surely (1.4) and `∫ f dΛ` is the Bochner value zero, so
  the left side tends to 1, while the right side is `e^{−1}`.

### Dependencies

1.1 records library facts; 1.4 uses the library's Laplace functional; 1.5 uses 1.4; 1.6 uses the
library's Campbell formula, law and restriction theorem; 1.7 and 1.8 use 1.5 and 1.6; 1.9 uses 1.5.

## Layer 2: Campbell's theorem for shot noise

### 2.1 The mean

The marked shot noise is `markedShotNoise g N t = ∫ g(t − s, m) N(ds, dm)`. For a Poisson random
measure `N` with intensity `λ Leb ⊗ ν`, `g` integrable against `Leb ⊗ ν` and every `t`, `X(t)` is
integrable and `E X(t) = λ ∫ g` (`integral_markedShotNoise`). Source: Last–Penrose,
equation (15.20) and Example 15.14 (the Poisson driven shot noise), from Proposition 2.7.
Route. Put `f_t(s, m) = g(t − s, m)`, so that `X(t) = ∫ f_t dN`. The map `(s, m) ↦ (t − s, m)`
preserves `Leb ⊗ ν`, so `f_t` is integrable against `λ Leb ⊗ ν` with integral `λ ∫ g`; 1.6 with
Λ = `λ Leb ⊗ ν` and `f = f_t` gives the claim.

*Needs:* §1.6; Mathlib `MeasureTheory.Measure.measurePreserving_sub_left`,
`MeasureTheory.Measure.map_prod_map`.

**Checks.**
- Integrability cannot be dropped: for the constant mark and `g(s) = 1/s` on `(0, 1)`, zero
  elsewhere, `∫ min(|g|, 1) = 1`, so by 1.4 `X(t)` is almost surely a finite sum, but
  `E X(t) = λ ∫ g = ∞` for λ > 0 by Campbell's formula, and `X(t)` is not integrable.

### 2.2 The covariance

For `g` integrable and square integrable and all `t, τ`, `X(t)` is square integrable and

```text
Cov(X(t), X(t + τ)) = λ ∫ g(s, m) g(s + τ, m) ds ν(dm)
```

(`covariance_markedShotNoise`). Source: Last–Penrose, Proposition 15.13 and Lemma 12.2. Route.
With `f_t` as in 2.1, the reflection makes `f_t` and `f_{t+τ}` integrable and square integrable
against `λ Leb ⊗ ν`, and 1.7 with Λ = `λ Leb ⊗ ν` gives the square integrability and
`Cov(X(t), X(t + τ)) = λ ∫ g(t − s, m) g(t + τ − s, m) ds ν(dm)`; substitute `r = t − s`.

*Needs:* §1.7, §2.1; Mathlib `MeasureTheory.Measure.measurePreserving_sub_left`,
`MeasureTheory.Measure.map_prod_map`.

**Checks.**
- `g = 1_{[0,a)}` (constant mark): `X(t)` counts the points in `(t − a, t]`, a Poisson count; mean
  `λa`, variance `λa`, and `Cov(X(t), X(t + τ)) = λ (a − |τ|)⁺`, the mean count of the overlap.
- `g(s) = e^{−s} 1_{s≥0}`: mean λ, variance `λ/2`, covariance `λ e^{−|τ|}/2`.
- `g = 1_{[0,1)} − 1_{[1,2)}` (signed): mean 0, variance `2λ`, and covariance `−λ` at `τ = 1`, which
  is `−Var N(t − 1, t]` computed directly.
- Integrability cannot be dropped: `g(s) = 1/(1 + |s|)` is square integrable, by 1.4 it is almost
  surely not integrable against `N` when λ > 0, so `X(t) = 0` almost surely and the covariance is
  zero, while `λ ∫ g² = 2λ > 0`. Square integrability cannot be dropped:
  `g(s) = s^{−1/2} 1_{(0,1)}(s)` is integrable and `E X(t)² = ∞`.

### 2.3 Cumulants

For `g` integrable and bounded (`|g| ≤ C` everywhere) and every `t`, the cumulant generating
function of `X(t)` is

```text
cgf_{X(t)}(θ) = λ ∫ (e^{θ g} − 1),   θ ∈ ℝ,
```

and its n-th derivative at zero is `λ ∫ gⁿ` for every `n ≥ 1` (`cgf_markedShotNoise`).
Route. With `f_t` as in 2.1, `|f_t| ≤ C`, and the reflection makes `f_t` integrable against
`λ Leb ⊗ ν` with `∫ (e^{θ f_t} − 1) d(λ Leb ⊗ ν) = λ ∫ (e^{θ g} − 1)` and
`∫ f_tⁿ d(λ Leb ⊗ ν) = λ ∫ gⁿ`; 1.8 with Λ = `λ Leb ⊗ ν` and `f = f_t` gives both claims.

*Needs:* §1.8, §2.1; Mathlib `MeasureTheory.Measure.measurePreserving_sub_left`,
`MeasureTheory.Measure.map_prod_map`.

**Checks.**
- `g = 1_{[0,a)}`: `cgf(θ) = λa(e^θ − 1)`, the cumulant generating function of a Poisson count of
  mean `λa`; every cumulant equals `λa = λ ∫ gⁿ`.
- `g(s) = e^{−s} 1_{s≥0}`: the cumulants are `λ/n` for `n ≥ 1`.
- Boundedness cannot be dropped: for the integrable `g(s) = s^{−1/2} 1_{(0,1)}(s)` and λ > 0,
  `E e^{θX(t)} = ∞` for `θ > 0`, so `mgf` and `cgf` are zero there, while for `θ < 0`
  `cgf(θ) = λ ∫ (e^{θ g} − 1)` has difference quotients tending to `λ ∫ g = 2λ` as `θ ↑ 0`; so `cgf`
  is not differentiable at zero and its derivative there is zero, not `λ ∫ g = 2λ`.
  Integrability cannot be dropped: for the bounded `g(s) = 1/(1 + |s|)`, `X(t) = 0` almost surely
  (1.4) and every derivative of `cgf` vanishes, while `λ ∫ g² = 2λ`.

### Examples

- Random amplitudes: for `E = ℝ`, `g(s, m) = m h(s)` with `h` integrable and square integrable and
  ν with finite second moment, 2.1 and 2.2 give mean `λ E[M] ∫ h` and covariance
  `λ E[M²] ∫ h(s) h(s + τ) ds`.

### Dependencies

2.1 defines the shot noise and uses 1.6; 2.2 uses 1.7 and 2.1; 2.3 uses 1.8 and 2.1.

## Layer 3: stationarity and the Gaussian limit

### 3.1 Strict stationarity

For every measurable kernel `g` and every `s`, the path map `ω ↦ (t ↦ X(t)(ω))` is measurable for
the product σ-algebra on `ℝ → ℝ`, and the law of `t ↦ X(t + s)` equals the law of `t ↦ X(t)`
(`map_markedShotNoise_shift`). Source: Last–Penrose, Exercise 15.10 (finite-dimensional laws, for
the Poisson driven shot noise); route proved here. Let `Φ` send a measure `μ` on `ℝ × E` to the
path `t ↦ ∫ g(t − r, m) μ(dr, dm)`. Each coordinate of `Φ` is measurable, as the integral of a
fixed measurable function against the identity kernel of the space of measures, so `Φ` is
measurable, and so is the path map `Φ ∘ N`. Let `σ(r, m) = (r − s, m)`, a measurable
equivalence. Then `X(t + s)(ω) = ∫ g(t − q_1, q_2) (σ_* N ω)(dq)`, so the shifted path map is
`Φ ∘ σ_* N`. By the mapping theorem `σ_* N` is a Poisson random measure with intensity
`σ_*(λ Leb ⊗ ν) = λ Leb ⊗ ν`, Lebesgue measure being translation invariant, so `σ_* N` and `N`
have one law, and so do `Φ ∘ σ_* N` and `Φ ∘ N`.

*Needs:* §2.1; Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure.map`,
`TauCeti.Probability.IsPoissonRandomMeasure.identDistrib`; Mathlib
`MeasureTheory.StronglyMeasurable.integral_kernel`, `MeasurableEmbedding.integral_map`,
`MeasureTheory.Measure.map_prod_map`, `ProbabilityTheory.IdentDistrib.comp`.

### 3.2 The Gaussian limit at high density

Let rates `λ_n → ∞` and, for each `n`, a Poisson random measure `N_n` with intensity
`λ_n Leb ⊗ ν`, the same mark law ν, all on one probability space; let `g` be integrable and square
integrable, and write `X_n` for the shot noise of `N_n` and `c = ∫ g`. For every `k`, times
`t_1, …, t_k` and `u ∈ ℝ^k`,

```text
E exp(i Σ_j u_j (X_n(t_j) − λ_n c)/√λ_n)  →  exp(−½ Σ_{j,l} u_j u_l C(t_l − t_j)),
C(τ) = ∫ g(s, m) g(s + τ, m) ds ν(dm)
```

(`tendsto_cexp_standardized_markedShotNoise`). Route. Choose a measurable `g'` equal to `g`
outside a measurable `Leb ⊗ ν`-null set `Z`. The preimages of `Z` under the maps
`(r, m) ↦ (t_j − r, m)` are null, so almost surely no `N_n` charges them, and each `X_n(t_j)` is
almost surely the shot noise of `g'`; so assume `g` measurable. Put
`F(r, m) = Σ_j u_j g(t_j − r, m)`, integrable and square integrable against `Leb ⊗ ν` by the
reflection, with `∫ F = c Σ_j u_j`. By 1.4, as `min(|x|, 1) ≤ |x|`, each `g(t_j − ·, ·)` is almost
surely integrable against `N_n`, so `Σ_j u_j X_n(t_j) = ∫ F dN_n` almost surely and the left side
is `E exp(i (∫ F dN_n − λ_n ∫ F)/√λ_n)`. By 1.9 with Λ = `Leb ⊗ ν` and `f = F` it tends to
`exp(−½ ∫ F²)`. Expanding `F²` and substituting `r' = t_j − r` gives
`∫ F² = Σ_{j,l} u_j u_l C(t_l − t_j)`.

*Needs:* §1.4, §1.9, §2.1; Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure.ae_eq_zero`; Mathlib
`MeasureTheory.Measure.measurePreserving_sub_left`, `MeasureTheory.Measure.map_prod_map`.

**Checks.**
- `g(s) = e^{−s} 1_{s≥0}`: the limit covariance is `C(τ) = e^{−|τ|}/2`, the stationary
  Ornstein–Uhlenbeck covariance with unit relaxation rate and stationary variance ½.
- `g = 1_{[0,1)}`: at one time the statement is the normal approximation of a Poisson count of mean
  `λ_n`, standardised by `√λ_n`.
- Integrability cannot be dropped: for `g(s) = 1/(1 + |s|)` every `X_n(t)` with `λ_n > 0` is zero
  almost surely, `∫ g` is the Bochner value zero, and the left side tends to 1, while the right
  side is `e^{−u²}` at one time (`C(0) = 2`). Square integrability cannot be dropped: for
  `g(s) = s^{−1/2} 1_{(0,1)}(s)` and `u > 0` the exponent is
  `2u² ∫_{u/√λ_n}^∞ (e^{iy} − 1 − iy) y^{−3} dy`, whose real part tends to `−∞`, so the left side
  tends to 0, while `C(0)` is the Bochner value zero and the right side is 1.

### Examples

- A constant mark recovers the filtered Poisson process `Σ_i h(t − τ_i)`: stationarity for every
  measurable `h`, and the Gaussian limit with covariance `∫ h(s) h(s + τ) ds`.

### Dependencies

3.1 uses the definition in 2.1 and the library's mapping theorem and uniqueness of laws; 3.2 uses
1.4, 1.9 and 2.1.

## Worked examples

### The infinite-server queue

Take marks in `ℝ≥0`, read as service times with law ν: a point `(s, x)` is a customer who arrives
at `s` and is present during `[s, s + x)`, and the number of customers present at time `t` is the
count `N(B_t)` of `B_t = {(s, x) : s ≤ t < s + x}`, in `[0, ∞]`. The set `B_t` is measurable, and
by Tonelli `(Leb ⊗ ν)(B_t) = ∫ Leb{s : t − x < s ≤ t} ν(dx) = m`, the mean service time, so
`B_t` has intensity `λ m`. If `m < ∞`, the number in system at time `t` therefore has the Poisson
law of mean `λ m`, by the definition of a Poisson random measure; if `λ > 0` and `m = ∞`, the
intensity of `B_t` is infinite and infinitely many customers are present almost surely. Popov
(2024), p. 3, gives the queue started empty at time 0.
- Exponential service of rate μ: mean `λ/μ`, the stationary law of the M/M/∞ queue. Deterministic
  service `d`: Poisson of mean `λd`.
- By 2.2 with the kernel `g(s, x) = 1{0 ≤ s < x}` (integrable when `m < ∞`), the covariance of the
  numbers in system at `t` and `t + τ` is `λ E(M − |τ|)⁺`; for exponential service it is
  `(λ/μ) e^{−μ|τ|}`.
- A service law with an atom at zero contributes customers present for no time; they are never
  counted, and `m` does not see them.
- The rate zero: for `λ = 0` the intensity of `B_t` is `0 · m = 0` even when `m = ∞`, and the
  number in system is zero almost surely.
- The queue started empty at time 0: the customers arriving in `(0, t]` and still present at `t`
  are counted on `B' = {(s, x) : 0 < s ≤ t < s + x}`, of measure `E(M ∧ t)` under `Leb ⊗ ν`, so
  their number is Poisson of mean `λ E(M ∧ t)`.

## Scope and ownership

Owned here: for a Poisson random measure on a general measurable space with any intensity, the
integrability dichotomy, the characteristic functional, the mean, the covariance, the cumulants
and the Gaussian limit at high intensity of `∫ f dN` (Layer 1); shot noise with its mean,
covariance and cumulants (Layer 2); strict stationarity and the high-density Gaussian limit of the
shot-noise process (Layer 3).

Already in the library: Poisson random measures on a measurable space with their count laws,
existence for σ-finite intensities, uniqueness of the law, the mapping, restriction, marking and
superposition theorems, the Laplace functional of a Poisson random measure and the Campbell formula
for the intensity of a random measure, and, on the half-line, the Poisson random measure of the
arrival times of independent exponential gaps. SpatialPointProcessFoundations states the intensity
of a Poisson random measure for every intensity (§5.1), the Laplace functional (§5.2), the Mecke
equation (§5.3) and the operations of its Layer 6; this roadmap does not use them. Stated by
MarkovChainsAndRenewal (Layer 7): exponential renewals form a Poisson process on the half-line, with
the microscopic characterisation, restarting, thinning and superposition; this roadmap does not use
them. Infinitely divisible laws and compound Poisson approximation are
InfinitelyDivisibleLawsAndTriangularArrays.

Not treated here: Palm theory, Cox processes driven by shot noise, shot noise of Poisson processes
that are not homogeneous in time, spectral densities of shot noise, and departure processes of
queues.

Prior formalization: the PaperLib library of the google-deepmind/formal-papers repository
(Apache License 2.0) proves the following for Tau Ceti's Poisson random measures, each for a
measurable real function. In `PaperLib/Probability/PointProcess/KingmanCharacteristic.lean`:
ae_integrable_iff, that `f` is almost surely integrable against `N` if and only if
`min(|f|, 1)` is integrable against Λ (the first half of 1.4, but not the almost sure failure in
its second half), and charFun_integral_eq, the characteristic functional of 1.5. In
`PaperLib/Probability/StochasticGeometry/CampbellMecke/Basic.lean`, with no σ-finiteness:
integrable_integral and integral_integral_eq, the integrability and the mean of 1.6 for
`f ∈ L¹(Λ)`. In `PaperLib/Probability/StochasticGeometry/CampbellMecke/Covariance.lean`, for
σ-finite Λ and `f, g, f², g²` integrable against Λ: memLp_two_integral (`∫ f dN ∈ L²`) and
covariance_integral, the covariance of 1.7. In
`PaperLib/Probability/StochasticGeometry/MarkedThinning.lean`, for the field
`S(y) = ∫ h(x, y) N(dx)` with `h(·, y)` measurable: integrable_shotNoise and integral_shotNoise
(integrability and mean for `h(·, y) ∈ L¹(Λ)`, no σ-finiteness), and, for σ-finite Λ and each
slice `h(·, y)` used both integrable and of integrable square, memLp_two_shotNoise and
covariance_shotNoise (square integrability and covariance). It is not a dependency of Tau Ceti,
so these are stated here. In
`PaperLib/Probability/Distributions/PoissonGaussianLimit.lean`,
tendstoInDistribution_pi_gaussianReal_of_pi_poissonMeasure is the Gaussian limit in distribution
of a vector of independent Poisson variables with means tending to infinity, each standardised by
its own mean. The cumulants of 1.8, the Gaussian limits of 1.9 and 3.2 for general integrands and
kernels, and the stationarity of the path law in 3.1 are not stated in the files named in this
paragraph; the Malliavin–Stein bound for Kabanov integrals
(`PaperLib/Probability/PointProcess/ConfigurationShift.lean`) is a quantitative normal
approximation of another form.

Downstream: Layer 1 is a calculus of real integrals against Poisson random measures for work on
noise processes and Lévy–Itô constructions; Layer 3 supplies the Gaussian approximation of
high-density shot noise.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.poissonMeasure (r : ℝ≥0)`
  (`Mathlib/Probability/Distributions/Poisson/Basic.lean`) and
  `ProbabilityTheory.charFun_map_cast_poissonMeasure` (same file): the characteristic function of
  the real Poisson law of mean `r` is `t ↦ exp(r(e^{it} − 1))`.
- `ProbabilityTheory.iIndepFun.charFun_map_fun_sum_eq_prod`
  (`Mathlib/Probability/Independence/CharacteristicFunction.lean`) and
  `ProbabilityTheory.iIndepFun.mgf_sum` (`Mathlib/Probability/Moments/Basic.lean`): the
  characteristic function and the moment generating function of a finite sum of independent
  real variables are the products of those of the summands.
- `MeasureTheory.StronglyMeasurable.integral_kernel`
  (`Mathlib/Probability/Kernel/MeasurableIntegral.lean`): the integral of a fixed strongly
  measurable function against a kernel is strongly measurable, with no finiteness assumption on
  the kernel.
- `MeasureTheory.integral_eq_lintegral_pos_part_sub_lintegral_neg_part`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): for an integrable real function.
- `MeasureTheory.tendsto_lintegral_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/Lebesgue/DominatedConvergence.lean`) and
  `MeasureTheory.tendsto_integral_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`): an integrable bound, almost
  everywhere bounds and almost everywhere convergence.
  `MeasureTheory.tendsto_Lp_finite_of_tendsto_ae`
  (`Mathlib/MeasureTheory/Function/UniformIntegrable.lean`): finite measure, `1 ≤ p < ∞`, uniform
  integrability, a limit in `Lᵖ` and a.e. convergence give `Lᵖ` convergence.
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le`
  (`Mathlib/Analysis/Calculus/ParametricIntegral.lean`): differentiation under the integral sign,
  for an integrand integrable near the base point and a derivative with an integrable bound
  uniform on a neighbourhood.
- `MeasureTheory.Measure.measurePreserving_sub_left`
  (`Mathlib/MeasureTheory/Group/Measure.lean`) and `MeasureTheory.Measure.map_prod_map`
  (`Mathlib/MeasureTheory/Measure/Prod.lean`): reflections and translations preserve Lebesgue
  measure, and the image of a product of s-finite measures under a product map is the product of
  the images. `MeasureTheory.Measure.prod_apply_symm` (same file): Tonelli for the measure of a
  measurable set.
- `MeasurableEmbedding.integral_map` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`) and
  `ProbabilityTheory.IdentDistrib.comp` (`Mathlib/Probability/IdentDistrib.lean`).
- `ProbabilityTheory.covariance` (`Mathlib/Probability/Moments/Covariance.lean`);
  `ProbabilityTheory.mgf`, `ProbabilityTheory.cgf`
  (`Mathlib/Probability/Moments/Basic.lean`).

### From Tau Ceti

- `TauCeti.Probability.IsPoissonRandomMeasure`
  (`TauCeti/Probability/PointProcess/Poisson/Basic.lean`, module
  `TauCeti.Probability.PointProcess.Poisson.Basic`). In the same file and namespace:
  `TauCeti.Probability.IsPoissonRandomMeasure.restrict` (the restriction to a measurable set is a
  Poisson random measure with the restricted intensity),
  `TauCeti.Probability.IsPoissonRandomMeasure.hasLaw` (the count of a measurable set of finite
  intensity has the Poisson law of its intensity),
  `TauCeti.Probability.IsPoissonRandomMeasure.iIndepFun` (counts of disjoint measurable sets of
  finite intensity are independent), `TauCeti.Probability.IsPoissonRandomMeasure.ae_lt_top`,
  `TauCeti.Probability.IsPoissonRandomMeasure.ae_eq_zero` (a set of intensity zero, measurable or
  not, is almost surely not charged), `TauCeti.Probability.IsPoissonRandomMeasure.ae_eq_top` and
  `TauCeti.Probability.IsPoissonRandomMeasure.map` (the mapping theorem, for any measurable map).
- `TauCeti.Probability.IsPoissonRandomMeasure.identDistrib`
  (`TauCeti/Probability/PointProcess/Poisson/Law.lean`): two Poisson random measures with one
  intensity, possibly on different sample spaces, are identically distributed.
- `TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw` and
  `MeasureTheory.Measure.join_poissonLaw`
  (`TauCeti/Probability/PointProcess/Poisson/Construction.lean`): for σ-finite Λ a Poisson random
  measure with intensity Λ has the law `poissonLaw Λ`, and the mixture of that law is Λ.
- `TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`
  (`TauCeti/Probability/PointProcess/Poisson/Laplace.lean`), for every measurable
  `f : X → [0, ∞]` and every intensity, with `MeasureTheory.Measure.laplaceFunctional`
  (`TauCeti/Probability/RandomMeasure/LaplaceFunctional.lean`).
- `MeasureTheory.Measure.lintegral_intensity` and `MeasureTheory.Measure.intensity`
  (`TauCeti/Probability/RandomMeasure/Intensity.lean`): for an almost everywhere measurable
  random measure `N` and a test function `f : X → [0, ∞]` that is almost everywhere measurable
  against `intensity P N`, `∫ f d(intensity) = E ∫ f dN`.
- `TauCeti.Probability.mgf_id_map_cast_poissonMeasure`
  (`TauCeti/Probability/Distributions/Poisson/Basic.lean`): the moment generating function of the
  real Poisson law of mean `r` is `t ↦ exp(r(e^{t} − 1))`, finite everywhere.
- `MeasureTheory.Measure.isPoissonRandomMeasure_poissonLaw`
  (`TauCeti/Probability/PointProcess/Poisson/Construction.lean`) and
  `TauCeti.Probability.isPoissonRandomMeasure_renewalArrivalMeasure_of_expMeasure`
  (`TauCeti/Probability/Renewal/Exponential/Poisson.lean`): the existence results quoted in 1.1.

## References

- G. Last and M. Penrose, *Lectures on the Poisson Process*, IMS Textbooks, Cambridge University
  Press, 2017; authors' version of 21 August 2017 (open PDF on the authors' pages).
  Proposition 2.7 (p. 13), Theorem 3.9 (p. 23), Proposition 12.1 (p. 111), Lemma 12.2 (p. 112),
  equations (15.18)–(15.20) and Proposition 15.13 (p. 161), Example 15.14 (p. 162),
  Exercise 15.10 (p. 165). Its historical notes trace Proposition 2.7 to N. Campbell, *The study
  of discontinuous phenomena*, Proc. Cambridge Philos. Soc. 15 (1909), 117–136.
- S. Popov, *On transience of M/G/∞ queues*, arXiv:2406.03517v2 (2024).
