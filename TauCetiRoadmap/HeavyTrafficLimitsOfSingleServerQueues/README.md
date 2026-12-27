# Roadmap: heavy-traffic limits of single-server queues

**Summary.** A single-server queue served in order of arrival has waiting times given by Lindley's
recursion `Wₖ₊₁ = max(Wₖ + ξₖ, 0)`, where `ξₖ` is the service time of customer `k` minus the time
until the next arrival. When the mean of `ξ` is negative but close to `0`, the queue is in heavy
traffic: waiting times are large, and after rescaling they have universal limits depending only on
the mean and variance of `ξ`. This roadmap proves the two classical limits.

- *Iglehart–Whitt.* Let the `n`-th queue have independent increments whose mean is `−c/√n` up to
  `o(1/√n)`, whose variance tends to `σ²`, and which satisfy Lindeberg's condition, and let its
  initial waiting time be about `w₀√n`. Then `t ↦ n^{-1/2} W_{⌊nt⌋}` converges in law, in the
  Skorokhod space `D([0,∞);ℝ)` with the J1 topology, to the reflected Brownian motion
  `ψ(w₀ + σB − c·id)`, where `ψ(x)(t) = x(t) + sup_{s≤t} max(−x(s), 0)` is the one-sided
  reflection map. For the GI/G/1 queue with gaps rescaled so that `√n` times the mean gap minus
  the mean service converges to `c`, the waiting times obey the same law.
- *Kingman.* Let the increment law have mean `−ε`, variances tending to `σ² > 0` and uniformly
  integrable squares. Then the stationary waiting time `W`, scaled to `εW`, converges in law as
  `ε → 0+` to the exponential law of mean `σ²/2`. For the GI/G/1 queue at traffic intensity
  `ρ → 1−`, `(1 − ρ) W` tends to the exponential law of mean `σ²/(2 E S)`. Only second moments
  are used.

The tools are the reflection map on càdlàg paths, which is J1-continuous and turns the step path
of the random walk into the step path of the queue, and, for the stationary law, an exact identity
between the characteristic functions of the waiting time, of the increment and of the unused
work `max(−(W + ξ), 0)`.

The roadmap builds on LindleyRecursionAndQueueRuinDuality, whose recursion, pathwise identity,
transition kernel and stationary law are used here; on SkorokhodSpace, whose J1 topology and
functional central limit theorem for triangular arrays drive the functional limit; on
QueueingTheory, whose queue inputs and waiting times are the GI/G/1 objects; and on Tau Ceti's
càdlàg paths, Lindeberg central limit theorem and exponential law.

Layer 1 defines the reflection map, proves its J1 continuity and identifies the queue as a
reflected walk. Layer 2 proves the Iglehart–Whitt limit and its GI/G/1 form. Layer 3 proves the
characteristic-function identity, the mean of the unused work, Kingman's limit, its GI/G/1 form
and the diffusion approximation of ruin probabilities.

## Conventions

- **Paths.** `D([0,∞);ℝ)` is Tau Ceti's `TauCeti.Cadlag ℝ`, càdlàg maps on `ℝ≥0`. Its topology is
  the J1 topology of SkorokhodSpace §1.2 (balls of the Ethier–Kurtz metric) and its σ-algebra the
  Borel one. A function is made into a path by `TauCeti.Cadlag.ofFun`, which returns the function
  when it is càdlàg and the constant path at its value at `0` otherwise; every formula below is
  càdlàg on the inputs the statements concern. The step path `Cadlag.stepPath c s` is
  `t ↦ s(⌊ct⌋)` (SkorokhodSpace §4.1); for `c ≤ 0` it is the constant `s(0)`.
- **The reflection map.** For a path `x`, `reflect x` is `ψ(x)(t) = x(t) + L(t)` with the
  regulator `L(t) = sup_{s≤t} max(−x(s), 0)`. Then `ψ(x) ≥ 0`, `L` is nondecreasing with
  `L(0) = max(−x(0), 0)`, and `ψ(x)(0) = max(x(0), 0)`.
- **The recursion.** `lindley w ξ 0 = w` and `lindley w ξ (k + 1) = max (lindley w ξ k + ξ k) 0`
  (LindleyRecursionAndQueueRuinDuality §1.1); the walk is `Sₖ = ∑ i ∈ range k, ξ i`, so `S₀ = 0`.
  `lindleyKernel m` is the transition kernel `x ↦ law of max(x + X, 0)`, `X ∼ m` (its §3.1).
- **Brownian motion.** A Wiener measure is a probability measure `W` on `C(ℝ≥0, ℝ)` under which
  the coordinate process is a Brownian motion in Mathlib's sense (`IsBrownianReal`). The drift
  path is `t ↦ t`, and `w₀ + σB − c·id` is the continuous path `t ↦ w₀ + σ ω(t) − c t` viewed in
  `D`. Convergence in law is Mathlib's `TendstoInDistribution`.
- **Scalings.** `n` ranges over `ℕ` and `√n` is `Real.sqrt n`; at `n = 0` the scaled paths are
  `0`, which does not affect limits. `σ²` in Layer 2 is a nonnegative real (`σ = 0` is allowed);
  in Layer 3 `σ² > 0`, because the limit law, the exponential law of rate `2/σ²`, needs it.
- **Unused work.** For `W ∼ π` and an independent `X ∼ m`, the unused work is
  `U = max(−(W + X), 0)`, the amount by which the recursion is pushed back to `0`; its law is
  `unusedWorkLaw m π`. Then `max(W + X, 0) − U = W + X` and `max(W + X, 0) · U = 0`.
- **Characteristic functions** are Mathlib's `charFun μ θ = ∫ e^{iθx} dμ(x)`. The exponential law
  of rate `r > 0` is Mathlib's `expMeasure r`, with characteristic function `r/(r − iθ)`.

## Layer 1: the reflection map on càdlàg paths

### 1.1 Continuity of the reflection map

Define `reflect` and prove `continuous_reflect`: the one-sided reflection map is continuous from
`D([0,∞);ℝ)` to itself for the J1 topology. (Whitt, *Stochastic-Process Limits*, pp. 439–440,
Lemmas 13.5.1–13.5.2 and Theorem 13.5.1, by the same argument on finite intervals; for continuous
paths the regulator and its minimality are in Harrison, Chapter 2, §2.)

The one-sided reflection map is asked for by StochasticCalculus §6.6, in the signed form used here:
it is defined on every path, negative starts included. Tau Ceti implements it as
`TauCeti.Cadlag.skorokhodReflection`, which agrees with `reflect` on every path, together with the
time-change identity and the factor-2 bound below; that implementation is not in the pinned Tau
Ceti, so `reflect` is a temporary definition, to be replaced by it. The J1 continuity is not part
of that implementation and is the target of this section.

- For every càdlàg `x`, the regulator `L` is finite, nondecreasing and right-continuous, so `ψ(x)`
  is càdlàg and `reflect x` is the formula of the Conventions at every time.
- For every increasing homeomorphism `λ` of `ℝ≥0`, `ψ(x ∘ λ) = ψ(x) ∘ λ`.
- For `t ≥ 0`, `|ψ(y)(t) − ψ(x)(t)| ≤ 2 sup_{s≤t} |y(s) − x(s)|`.

*Needs:* SkorokhodSpace §1.2; Tau Ceti `TauCeti.Cadlag.ofFun`, `TauCeti.Cadlag.coe_ofFun`,
`TauCeti.Cadlag.finite_setOf_jumpSize_gt`.

**Checks.**

- Addition is not J1-continuous (SkorokhodSpace §1.2, Checks), but `ψ` is: for
  `xₙ = −1_{[1+1/n,∞)} → x = −1_{[1,∞)}`, `ψ(xₙ) = 0 = ψ(x)`, the regulator absorbing each jump.
- A negative start: for the constant path `x = −1`, `L = 1` and `ψ(x) = 0`; for `x(t) = 1 − 2t`,
  `L(t) = max(2t − 1, 0)` and `ψ(x)(t) = max(1 − 2t, 0)`.
- The positive part matters: the regulator `sup_{s≤t} (−x(s))` without it would send the
  constant path `x = 1` to `1 − 1 = 0`, whereas `ψ(x) = 1`, the queue staying where it started.

Route. Monotone functions have left limits. Since `x` has compact closure of values on `[0,t]`
(Tau Ceti `TauCeti.Cadlag.finite_setOf_jumpSize_gt`), `L` is finite. For `h > 0`,
`L(t + h) = max(L(t), sup_{(t,t+h]} max(−x, 0))`, and the last supremum is at most
`max(−x(t), 0) + sup_{u∈(t,t+h]} |x(u) − x(t)|`, which tends to at most `L(t)` by
right-continuity of `x`; so `L` and `ψ(x)` are càdlàg and `TauCeti.Cadlag.coe_ofFun` applies. An
increasing homeomorphism maps `[0, t]` onto `[0, λ(t)]`, which gives the time-change identity.
The bound holds because `max(·, 0)` and suprema are `1`-Lipschitz. Now apply SkorokhodSpace §1.2's
`TauCetiRoadmap.SkorokhodSpace.Cadlag.tendsto_iff_exists_orderIso` to the filter `𝓝 x` and the
identity family: there are time changes
`λ_y` with `sup_t |λ_y(t) − t| → 0` and `sup_{t≤T} |y(λ_y t) − x(t)| → 0` as `y → x`, for every `T`.
With the same time changes, `|ψ(y)(λ_y t) − ψ(x)(t)| = |ψ(y ∘ λ_y)(t) − ψ(x)(t)|` is at most
`2 sup_{s≤t} |y(λ_y s) − x(s)|`, and the converse direction of the same equivalence gives
`ψ(y) → ψ(x)`.

### 1.2 The queue as a reflected walk

Prove `stepPath_lindley_eq_reflect`: for `w ≥ 0`, `a ≥ 0`, every real speed `c` and every real
sequence `ξ`, the step path of `k ↦ a · lindley w ξ k` equals `ψ` of the step path of
`k ↦ a (w + Sₖ)`. (Proved here.)

*Needs:* §1.1; LindleyRecursionAndQueueRuinDuality §§1.1, 1.2; SkorokhodSpace §4.1.

**Checks.**

- `ξ = (1, −2, 2)`, `w = 0`, `a = 1`, `c = 1`: the walk is `0, 1, −1, 1`, the recursion
  `0, 1, 0, 2`, and `ψ` of the walk's step path at `t ∈ [3, 4)` is `1 + max(0, 0, 1, 0) = 2`.
- `a ≥ 0` is needed: for `a = −1`, `w = 0`, `ξ ≡ 1`, `c = 1`, at `t = 1` the left side is `−1`,
  while `ψ` of any path is `≥ 0`.
- `w ≥ 0` is needed: for `w = −1`, `a = 1`, at `t = 0` the left side is `−1` and the right side
  `max(−1, 0) = 0`.

Route. For `c > 0` and `k = ⌊ct⌋₊` the values `⌊cu⌋₊` for `u ≤ t` are exactly `0, …, k`
(take `u = j/c`); for `c ≤ 0` they are `0` only and `k = 0`. So the regulator of the step path
`y` of `a (w + S)` at `t` is `a · max_{j≤k} max(−(w + Sⱼ), 0)`. By the pathwise identity
(LindleyRecursionAndQueueRuinDuality §1.2), `lindley w ξ k = max(w + Sₖ, max_{j≤k} (Sₖ − Sⱼ))`,
which is `xₖ + max_{j≤k} max(−xⱼ, 0)` with `xⱼ = w + Sⱼ`; multiply by `a ≥ 0`. Both step
functions are constant on the intervals
`[j/c, (j + 1)/c)` and have finitely many jumps on compacts, so they are càdlàg and both
applications of `TauCeti.Cadlag.ofFun` return the formulas.

### Dependencies

§1.1 uses SkorokhodSpace §1.2 and the Tau Ceti càdlàg paths. §1.2 uses §1.1,
LindleyRecursionAndQueueRuinDuality §§1.1, 1.2 and SkorokhodSpace §4.1.

## Layer 2: the Iglehart–Whitt functional limit

### 2.1 Reflected Brownian motion as the limit of waiting times

Prove `tendstoInDistribution_stepPath_lindley`. Let `μₙ` be probability measures on `ℝ` with
finite second moments, means `mₙ` with `√n mₙ → −c`, variances tending to `σ² ≥ 0`, and the
Lindeberg condition `∫_{ε√n ≤ |x − mₙ|} (x − mₙ)² dμₙ → 0` for every `ε > 0`. Let `wₙ ≥ 0` with
`wₙ/√n → w₀`. Under the product measure `μₙ^{⊗ℕ}` on increment sequences `ω`, the step path at
speed `n` of `k ↦ n^{-1/2} lindley wₙ ω k` converges in law in `D([0,∞);ℝ)` to `ψ(w₀ + σB − c·id)`
under a Wiener measure. (Proved here; the theorem bears the names of Iglehart and Whitt.)

*Needs:* §§1.1, 1.2; SkorokhodSpace §§1.2, 1.4, 4.1, 4.3; LevyProcesses §1.1; Tau Ceti
`ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg`,
`MeasureTheory.TendstoInDistribution.congr_map`; Mathlib
`MeasureTheory.TendstoInDistribution.tendsto_charFun`,
`MeasureTheory.TendstoInDistribution.of_tendsto_charFun`,
`MeasureTheory.ProbabilityMeasure.continuous_prod`,
`MeasureTheory.ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`,
`ProbabilityTheory.IsPreBrownianReal.hasIndepIncrements`, `MeasureTheory.Measure.infinitePi`,
`MeasureTheory.Measure.infinitePi_map_pi`.

**Checks.**

- A fixed centred law `Y` of variance `σ²`, shifted to `μₙ = law(Y − c/√n)`, satisfies the
  hypotheses: for `n ≥ 1`, `√n mₙ = −c` and the variance is `σ²`, and the Lindeberg integrals
  tend to `0` by dominated convergence.
- `σ = 0`, `c = 1`, `μₙ = δ_{−1/√n}`, `wₙ = 0`: the queue stays at `0`, and the limit is
  `ψ(−id) = 0`.
- `c = −1` (overload) is allowed: `μₙ = δ_{1/√n}`, `wₙ = 0` give `n^{-1/2} W_{⌊nt⌋} = ⌊nt⌋/n`,
  which tends to `ψ(id) = id`.

Route. Let `ρₙ` be the image of `μₙ` under `x ↦ x/√n`. The sum of `n` independent draws from `ρₙ`
is `Σ (xᵢ − mₙ)/√n + √n mₙ`. The first sum satisfies the hypotheses of Tau Ceti's Lindeberg
theorem (`ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg`): its terms are
independent and centred and, for `n ≥ 1`, their variances add up to the variance of `μₙ` and its
Lindeberg sum is the integral of the hypothesis (for `n = 0` both sums are empty, which does not
affect the limits). It converges to `N(0, σ²)`, so its characteristic functions
converge (Mathlib `TendstoInDistribution.tendsto_charFun`); multiplying them by `e^{iθ√n mₙ}`,
which tends to `e^{−iθc}`, gives the characteristic functions of the full sums, which tend to
that of `ν = N(−c, σ²)`, and Lévy's continuity theorem (Mathlib `of_tendsto_charFun`) gives
convergence in law to `ν`. This is the
hypothesis of SkorokhodSpace §4.3 with `k n = n`. Let `Q` be the law on `D` of `σB − c·id` under
the Wiener measure. Its coordinate process is a Lévy process in the sense of LevyProcesses §1.1:
coordinates are Borel (SkorokhodSpace §1.4), the value at `0` is `0` almost surely, increments are
independent (Mathlib `IsPreBrownianReal.hasIndepIncrements`, under an affine map),
`X_{s+t} − X_s` has law `N(−ct, σ²t)`, which is the law of `X_t`, and paths are continuous, which
gives continuity in probability and càdlàg paths. Its law at time `1` is `ν`. SkorokhodSpace §4.3
gives convergence of the step paths of the walks with steps `ρₙ` to `Q`; the coordinatewise
scaling carries `μₙ^{⊗ℕ}` to `ρₙ^{⊗ℕ}` (Mathlib `Measure.infinitePi_map_pi`), so the step paths
`Xₙ` of `n^{-1/2} S` under `μₙ^{⊗ℕ}` converge in law to `Q` (Tau Ceti `congr_map`). The
constants `aₙ = wₙ/√n → w₀` are deterministic. `D` is metrizable and separable (SkorokhodSpace
§1.2), hence second countable, so the product of laws is continuous (Mathlib
`ProbabilityMeasure.continuous_prod`); with the Dirac masses `δ_{aₙ} → δ_{w₀}` (for bounded
continuous `f`, `∫ f dδ_{aₙ} = f(aₙ) → f(w₀)`), the laws of `Xₙ` times `δ_{aₙ}` converge to `Q`
times `δ_{w₀}` on `D × ℝ`. The map `g(x, a) = ψ(x + a)` is continuous on `D × ℝ`, by §1.1 and
because, with the time changes of SkorokhodSpace §1.2,
`|(xᵢ + aᵢ)(λᵢ t) − (x + a)(t)| ≤ |xᵢ(λᵢ t) − x(t)| + |aᵢ − a|`; its images
(Mathlib `ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`) are the laws of `ψ(Xₙ + aₙ)`,
which converge to the law of `ψ(w₀ + σB − c·id)`. Finally §1.2 with `a = n^{-1/2}` identifies
`ψ` of the step path of `n^{-1/2}(wₙ + S)` with the step path of the scaled waiting times.
Measurability: step paths are measurable functions of the sequence (SkorokhodSpace §4.1), `ψ` is
continuous, and `ofContinuous` is continuous (SkorokhodSpace §1.2, closed embedding).

### 2.2 The GI/G/1 queue in heavy traffic

Prove `tendstoInDistribution_stepPath_waitingTime`. On a probability space, let the pairs
`(S k, A k)` of a service time and a gap be independent and identically distributed with finite
second moments. For each `n` let `Q n` be a queue input of QueueingTheory §2.1 with services
`S k` and gaps `aₙ A k`, and assume `√n (aₙ E A − E S) → c` and `Var(S − aₙ A) → σ²`. Then the
step paths at speed `n` of `k ↦ n^{-1/2}` times the waiting times of QueueingTheory §2.2 converge
in law to `ψ(σB − c·id)`. In a row with `aₙ E A > 0`, the mean gap is `aₙ E A`, the traffic
intensity is `ρₙ = E S/(aₙ E A)`, and `aₙ E A − E S`, the mean gap minus the mean service, is
`1 − ρₙ` times the mean gap. (Proved here.)

*Needs:* §2.1; QueueingTheory §§0.1, 2.1, 2.2; LindleyRecursionAndQueueRuinDuality §1.1;
SkorokhodSpace §4.1; Tau Ceti `MeasureTheory.TendstoInDistribution.congr_map`; Mathlib
`ProbabilityTheory.iIndepFun_iff_map_fun_eq_infinitePi_map`.

**Checks.**

- `c ≥ 0`, `aₙ = 1 + c/√n`, `S ≡ A ≡ 1`: the increments are `−c/√n`, `σ = 0`, and the queue
  and the limit `ψ(−c·id)` are `0`.
- `c ≥ 0`, exponential services of mean `1` and independent exponential gaps of mean `1`,
  `aₙ = 1 + c/√n`: `Var(S − aₙA) = 1 + aₙ² → 2`, so the limit is `ψ(√2 B − c·id)`.

Route. The increments `ξⁿ_k = S k − aₙ A k` are independent with a common law `μₙ`, of mean
`−(aₙ E A − E S)`, so `√n` times the mean tends to `−c`, and of variance tending to `σ²`. The
Lindeberg condition follows by domination. If `E A ≠ 0`, `aₙ E A − E S → 0`, so `|aₙ|` is bounded
by some `M`. If `E A = 0`, the gaps `aₙ A k` are nonnegative, so either every `aₙ` is `0`, or a
nonzero `aₙ` gives `A` a constant sign and then `A = 0` almost surely; in both cases take `M = 0`.
In every case the square of the centred increment,
`((S − E S) − aₙ (A − E A))² ≤ 2 (S − E S)² + 2 aₙ² (A − E A)²`, is at most
`G = 2 (S − E S)² + 2 M² (A − E A)²` almost surely, and `G` is integrable. On
`{ε√n ≤ |ξⁿ − E ξⁿ|}` the square is at least `ε² n`, so `G ≥ ε² n` there, and the Lindeberg
integrals are at most `E[G; G ≥ ε² n] → 0`. The waiting times of QueueingTheory §2.2 are
`lindley 0 ξⁿ` (both copies of the recursion agree by induction), and the law of `(ξⁿ_k)ₖ` is
`μₙ^{⊗ℕ}` (Mathlib `iIndepFun_iff_map_fun_eq_infinitePi_map`). Apply §2.1 with `wₙ = 0` and
transfer the laws (Tau Ceti `congr_map`; the step paths are measurable functions of the sequence
by SkorokhodSpace §4.1).

### Dependencies

§2.1 uses Layer 1, SkorokhodSpace §§1.2, 1.4, 4.1, 4.3 and LevyProcesses §1.1. §2.2 uses §2.1,
QueueingTheory §§0.1, 2.1, 2.2, LindleyRecursionAndQueueRuinDuality §1.1 and SkorokhodSpace §4.1.

## Layer 3: Kingman's heavy-traffic limit for the stationary law

### 3.1 The complementarity identity

Define `unusedWorkLaw` and prove `charFun_mul_one_sub_charFun`: for probability measures `m` and
`π` with `π` invariant for `lindleyKernel m`, and every real `θ`,
`φ_π(θ) (1 − φ_m(θ)) = 1 − φ_U(−θ)`, where `φ` denotes characteristic functions and `U` has law
`unusedWorkLaw m π`. No moment is assumed. (Proved here; the moment-generating form for bounded
increments is Varma–Jhunjhunwala–Hurtado-Lange–Maguluri, §2.3, equation (8).)

*Needs:* LindleyRecursionAndQueueRuinDuality §3.1; Mathlib `charFun`,
`ProbabilityTheory.Kernel.Invariant`.

**Checks.**

- `m = δ_{−1}`: `π = δ₀` is invariant and `U ≡ 1`, and both sides are `1 − e^{−iθ}`.
- At `θ = 0` both sides are `0`.

Route. Let `W ∼ π` and `X ∼ m` be independent, `W' = max(W + X, 0)` and `U = max(−(W + X), 0)`.
Since `W' − U = W + X` and `W'U = 0`, `(e^{iθW'} − 1)(e^{−iθU} − 1) = 0`, that is
`e^{iθ(W+X)} = e^{iθW'} + e^{−iθU} − 1`. Take expectations: the left side is `φ_π(θ) φ_m(θ)` by
independence, and invariance says that `W'` has law `π`, so `E e^{iθW'} = φ_π(θ)`. All integrands
are bounded.

### 3.2 The mean unused work

Prove `integral_unusedWorkLaw`: for an integrable probability measure `m` and an invariant
probability measure `π` of `lindleyKernel m`, the mean of `unusedWorkLaw m π` is `−∫ x dm`. No
moment of `π` is assumed. (Proved here.)

*Needs:* LindleyRecursionAndQueueRuinDuality §3.1; Mathlib
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- `m = p δ₁ + (1 − p) δ₋₁` with `p < 1/2`: `π({k}) = (1 − r) r^k` with `r = p/(1 − p)` is
  invariant, `U = 1` exactly when `W = 0` and `X = −1`, so `E U = (1 − r)(1 − p) = 1 − 2p`, which
  is `−E X`.

Route. With `W, X, W', U` as in §3.1, `π` is carried by `[0,∞)` (it is the law of `W' ≥ 0`), so
`U ≤ max(−X, 0)` and `U` is integrable. For `K > 0` put `f_K(w) = min(w, K)`; invariance gives
`E f_K(W') = E f_K(W)`. As `K → ∞`, `f_K(W') − f_K(W) → W' − W = X + U` pointwise, and
`|f_K(W') − f_K(W)| ≤ |X| + U ≤ 2|X|`. Dominated convergence gives `0 = E X + E U`.

### 3.3 Kingman's heavy-traffic limit

Prove `tendstoInDistribution_mul_of_invariant`. For `ε > 0` let `m ε` be a probability measure
with finite second moment and mean `−ε`, whose variances tend to `σ² > 0` and whose squares are
uniformly integrable as `ε → 0+`, and let `π ε` be an invariant probability measure of
`lindleyKernel (m ε)` (one exists by LindleyRecursionAndQueueRuinDuality §3.3). Then the law of
`εW` for `W ∼ π ε` converges, as `ε → 0+`, to the exponential law of mean `σ²/2`. (Kingman's
theorem, as stated in Boon–Janssen–van Leeuwaarden, §1, equation (2); their Theorem 1 proves a
version with exponential moments; proved here with second moments.)

*Needs:* §3.1, §3.2; Tau Ceti `TauCeti.Probability.charFun_expMeasure`,
`MeasureTheory.tendstoInDistribution_iff_forall_seq_tendsto`; Mathlib
`MeasureTheory.TendstoInDistribution.of_tendsto_charFun`.

**Checks.**

- `m ε = p δ₁ + (1 − p) δ₋₁` with `p = (1 − ε)/2` for `0 < ε ≤ 1`: the stationary law is
  geometric with ratio `r = (1 − ε)/(1 + ε)`, and for `u ≥ 0`,
  `P(εW > u) = r^{⌊u/ε⌋ + 1} → e^{−2u}`, the exponential law of mean `1/2 = σ²/2`. For `ε > 1`,
  `p` would be negative; to have a family for every `ε > 0`, take `m ε = δ_{−ε}` and `π ε = δ₀`
  for `ε > 1`, which changes no limit.
- `σ² > 0` is needed: `m ε = δ_{−ε}` has variance `0` and invariant law `π ε = δ₀`, so `εW = 0`;
  but with `σ² = 0` the rate `2/σ²` is `0` and `expMeasure 0` is the zero measure, since its
  density carries the factor `0¹`, so no random variable has that law.

Route. Fix `θ ≠ 0`. By §3.1 at `εθ`, `φ_π(εθ) D = N` with `D = 1 − φ_m(εθ)` and
`N = 1 − φ_U(−εθ)`. From `|e^{iv} − 1 − iv + v²/2| ≤ min(v², |v|³/6)`,
`D = iε²θ + ε²θ² E X²/2 + R` with `|R| ≤ ε²θ² sup E[X²; |X| > K] + ε³|θ|³ K E X²/6`, which is
`o(ε²)` by uniform integrability; and `E X² = Var X + ε² → σ²`. From `|e^{−iv} − 1 + iv| ≤ v²/2`,
`N = iεθ E U + R'` with `|R'| ≤ ε²θ² E U²/2`, `E U = ε` by §3.2, and
`E U² ≤ K E U + E[X²; |X| > K]` (on `|X| ≤ K`, `U ≤ K`), so `E U² → 0`. Hence `N/ε² → iθ` and
`D/ε² → iθ + θ²σ²/2 ≠ 0`, and the characteristic function of `εW` at `θ`, which is `φ_π(εθ)`,
tends to `1/(1 − iθσ²/2)`, that of the exponential law of rate `2/σ²` (Tau Ceti
`charFun_expMeasure`). Pass to sequences `εₖ → 0+` and apply Lévy's continuity theorem
(Mathlib `of_tendsto_charFun`).

### 3.4 Kingman's limit for the GI/G/1 queue

Define `scaledIncrementLaw` and prove `tendstoInDistribution_one_sub_mul_of_invariant`. Let the
pair (service, gap) have a law `κ` with finite second moments, `E S > 0`, `E A > 0` and
`σ² = Var(S − (E S/E A) A) > 0`. At traffic intensity `ρ ∈ (0, 1)` the gaps are rescaled to
`(E S/(ρ E A)) A`, of mean `E S/ρ`. If `π ρ` is an invariant probability measure of the Lindley
kernel of `S − (E S/(ρ E A)) A`, then the law of `(1 − ρ) W` for `W ∼ π ρ` converges, as
`ρ → 1−`, to the exponential law of mean `σ²/(2 E S)`. (Proved here.)

*Needs:* §3.3; LindleyRecursionAndQueueRuinDuality §3.1; Tau Ceti
`MeasureTheory.tendstoInDistribution_iff_forall_continuousAt_tendsto_cdf`,
`MeasureTheory.TendstoInDistribution.comp_tendsto`; Mathlib
`ProbabilityTheory.expMeasure`.

**Checks.**

- Exponential services of mean `1/μ` and independent exponential gaps: `σ² = 2/μ²` and the mean
  of the limit is `1/μ`, as for the M/M/1 queue, whose stationary waiting time has tail
  `ρ e^{−μ(1−ρ)u}` (LindleyRecursionAndQueueRuinDuality §4.1, rate `μ − λ = μ(1 − ρ)`), so that
  `P((1 − ρ) W > u) = ρ e^{−μu} → e^{−μu}`.

Route. Put `ε(ρ) = E S (1 − ρ)/ρ`, which decreases to `0` as `ρ → 1−`, with inverse
`ρ(ε) = E S/(E S + ε)`. The increment `S − (E S/(ρ E A)) A` has mean
`E S − E S/ρ = −ε(ρ)`, variance tending to `σ²`, and square at most `2S² + 8 (E S/E A)² A²` for
`ρ > 1/2`, an integrable bound, so its squares are uniformly integrable. §3.3 applied to the
families indexed by `ε`, `m ε` and `π (ρ(ε))`, gives `εW → Exp(2/σ²)` in law; since
`ρ ↦ ε(ρ)` tends to `0+` as `ρ → 1−`, this holds along `ρ → 1−` with `ε = ε(ρ)`
(Tau Ceti `comp_tendsto`). Let `G` be the distribution function of `Exp(2/σ²)`, which is
continuous. Since `1 − ρ = ε/(E S + ε)`,
`P((1 − ρ) W ≤ x) = P(εW ≤ x (E S + ε))`. For `δ > 0`, eventually
`x E S − δ ≤ x (E S + ε) ≤ x E S + δ`, so by monotonicity this probability lies between the
distribution functions of `εW` at `x E S ∓ δ`, which tend to `G(x E S ∓ δ)` (Tau Ceti
`tendstoInDistribution_iff_forall_continuousAt_tendsto_cdf`); letting `δ → 0`, it tends to
`G(x E S)`, the distribution function at `x` of the exponential law of rate `2 E S/σ²`, and the
same criterion concludes.

### 3.5 Diffusion approximation of the ruin probability

Prove `tendsto_ruinProb_sub`: for measurable, independent, identically distributed `ξ i` with
mean `0` and variance `σ² > 0`, and `u ≥ 0`, the probability that the walk with steps `ξ i − ε`
ever exceeds `u/ε` tends to `e^{−2u/σ²}` as `ε → 0+`. (Proved here.)

*Needs:* §3.3; LindleyRecursionAndQueueRuinDuality §3.3; Mathlib
`MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto`.

**Checks.**

- `u ≥ 0` is needed: for `u < 0` the walk exceeds `u/ε` at time `0`, so the ruin probability is
  `1`, while `e^{−2u/σ²} > 1`.
- `u = 0`: the ruin probability is the probability that the walk ever becomes positive. For each
  fixed `ε > 0` it is less than `1` (RuinTheory §1.3), and it tends to `1` as the negative drift
  `ε` tends to `0`.

Route. For `ε > 0`, LindleyRecursionAndQueueRuinDuality §3.3 applied to `ξ − ε` (measurable,
independent, identically distributed, of mean `−ε < 0`) gives an invariant probability measure
`π ε` with `π ε (Ioi v) = ruinProb P (ξ − ε) v` for every `v`. The laws `m ε` of `ξ 0 − ε` have
mean `−ε`, variance `σ²` and, for `ε < 1`, squares bounded by `(|ξ 0| + 1)²`, so §3.3 applies:
the law of `εW` under `π ε` tends to the exponential law of rate `2/σ²`. Its value on `Ioi u` is
`π ε (Ioi (u/ε))`, and `{u}` has exponential measure `0`, so the portmanteau theorem gives
convergence to `e^{−2u/σ²}`.

### Dependencies

§§3.1, 3.2 use LindleyRecursionAndQueueRuinDuality §3.1. §3.3 uses §§3.1, 3.2. §3.4 uses §3.3 and
LindleyRecursionAndQueueRuinDuality §3.1. §3.5 uses §3.3 and LindleyRecursionAndQueueRuinDuality
§3.3.

## Scope and ownership

This roadmap owns the J1 continuity of the reflection map on `D([0,∞);ℝ)` (§1.1), the step-path
identification of the queue (§1.2), the Iglehart–Whitt limit and its GI/G/1 form (§§2.1, 2.2), the
characteristic-function identity and the mean unused work for every invariant law (§§3.1, 3.2),
Kingman's limit and its GI/G/1 form (§§3.3, 3.4) and the ruin approximation (§3.5).

Stated elsewhere and used here: the J1 topology, step paths and the functional limit theorem for
triangular arrays (SkorokhodSpace §§1.2, 1.4, 4.1, 4.3); Lévy processes (LevyProcesses §1.1); the
recursion, its pathwise identity, its kernel and its stationary law
(LindleyRecursionAndQueueRuinDuality §§1.1, 1.2, 3.1, 3.3); queue inputs and waiting times
(QueueingTheory §§0.1, 2.1, 2.2). Already in the library: càdlàg paths, the Lindeberg theorem,
the exponential law and the distribution-function criterion for convergence in law (Tau Ceti),
Brownian motion, characteristic functions and weak convergence of products and images of laws
(Mathlib).

Not treated here: Brownian local time, the reflected Brownian barrier and rectangle models and the
two-sided reflection map (StochasticCalculus §6.6, which also asks for the one-sided reflection map
itself, with no topology on `D`; this roadmap's `reflect` is a temporary definition of it, see
§1.1); Little's law and the FIFO construction (QueueingTheory); the M/M/1 stationary law and the
existence and uniqueness of stationary laws (LindleyRecursionAndQueueRuinDuality);
generator-based diffusion approximation (MarkovProcesses); queue lengths and workloads in
continuous time, many-server and network limits; the stationary law of reflected Brownian motion
and the interchange of the limits `n → ∞` and `t → ∞`; convergence of moments.

Kingman's theorem is stated with uniformly integrable squares. As stated in
Boon–Janssen–van Leeuwaarden, §1.2, Kingman's original theorem allows a controlled dependence of
the laws on the load; uniform integrability of the squares plays that role here.

**Prior formalization.** In PaperLib (google-deepmind/formal-papers, Apache-2.0, commit
6fbdced1), sorry-free:

- `Probability/LevyProcess/SkorokhodReflection.lean`: `ProbabilityTheory.isCadlag_skorokhodReflect`,
  `isSkorokhodSolution_skorokhodReflect` and `eq_skorokhodReflect_of_isSkorokhodSolution`, the
  reflection map of càdlàg paths with its existence and uniqueness for the Skorokhod problem; no
  J1 continuity;
- `Topology/ConstrainedRoughPaths/Skorokhod.lean`: `RoughPath.skorokhodReflect` on continuous paths
  and its Lipschitz bound `abs_skorokhodReflect_sub_le`;
- `Probability/Queueing/KingmanBound.lean`: Kingman's bound
  `integral_id_lindleyStationaryMeasure_le_variance_div` and Spitzer's series;
  `Probability/Queueing/StationaryLindley.lean`: Loynes's stationary law;
- `Probability/FunctionalLimit/HalfLineDonsker.lean`: a half-line Donsker theorem.

In formal-papers-2023 (commit 07aeb630, `arxiv/2306.10187`), `SSQSteadyState.lean` proves the
moment-generating form of §3.1 (`ssq_mgf_steady_state`) and §3.2 (`ssq_expected_unused_eq_sub`)
for a discrete-time queue with bounded arrivals and services, and `SSQTailBounds.lean` proves
pre-limit tail bounds, with no limit in law. None of these is a dependency of Tau Ceti, and none
states a heavy-traffic limit in law.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.IsPreBrownianReal.hasIndepIncrements`
  (`Mathlib/Probability/BrownianMotion/Basic.lean`): Brownian motion and its independent increments.
- `MeasureTheory.TendstoInDistribution`
  (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`): convergence in law, for
  random variables on spaces that may vary with the index.
- `MeasureTheory.charFun` (`Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`),
  `MeasureTheory.TendstoInDistribution.tendsto_charFun` and
  `MeasureTheory.TendstoInDistribution.of_tendsto_charFun`
  (`Mathlib/MeasureTheory/Measure/LevyConvergence.lean`): convergence in law along `ℕ` in `ℝ`
  gives, and is given by, pointwise convergence of characteristic functions.
- `MeasureTheory.ProbabilityMeasure.continuous_prod`
  (`Mathlib/MeasureTheory/Measure/FiniteMeasureProd.lean`): the product of probability measures is
  continuous for second-countable pseudo-metrizable factors;
  `MeasureTheory.ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`
  (`Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`): continuous images preserve weak
  convergence.
- `MeasureTheory.Measure.infinitePi_map_pi` (`Mathlib/Probability/ProductMeasure.lean`) and
  `ProbabilityTheory.iIndepFun_iff_map_fun_eq_infinitePi_map`
  (`Mathlib/Probability/Independence/InfinitePi.lean`): coordinatewise images of product measures,
  and independence as a product law.
- `MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto`: portmanteau.
- `MeasureTheory.tendsto_integral_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`): dominated convergence along `ℕ`.
- `ProbabilityTheory.Kernel.Invariant`, `MeasureTheory.Measure.infinitePi`,
  `ProbabilityTheory.expMeasure`, `ProbabilityTheory.gaussianReal`.

### From Tau Ceti

- `TauCeti.Cadlag`, `TauCeti.Cadlag.ofFun`, `TauCeti.Cadlag.coe_ofFun`,
  `TauCeti.Cadlag.finite_setOf_jumpSize_gt`
  (`TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`):
  càdlàg paths, the function-to-path map that is the identity on càdlàg functions, and compact
  closure of the values on `[0, T]`.
- `ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg`
  (`TauCeti/Probability/CentralLimitTheorem/Lindeberg.lean`): for rows of independent, centred,
  square-integrable variables with variance sums tending to `v` and Lindeberg sums tending to `0`,
  the row sums converge in law to `N(0, v)`.
- `TauCeti.Probability.charFun_expMeasure`
  (`TauCeti/Probability/Distributions/Exponential/Basic.lean`):
  for `r > 0`, the characteristic function of `expMeasure r` is `r/(r − iθ)`.
- `MeasureTheory.TendstoInDistribution.congr_map`,
  `MeasureTheory.tendstoInDistribution_iff_forall_seq_tendsto`
  (`TauCeti/MeasureTheory/Function/TendstoInDistribution.lean`): transfer along equal laws, and
  reduction to sequences along a countably generated filter;
  `MeasureTheory.TendstoInDistribution.comp_tendsto` (same file): composition with a map of
  filters.
- `MeasureTheory.tendstoInDistribution_iff_forall_continuousAt_tendsto_cdf`
  (`TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Cdf.lean`): for real random variables along a
  countably generated filter, convergence in law is convergence of distribution functions at the
  continuity points of the limit.
- `TauCeti.Probability.ruinProb` (`TauCeti/Probability/Ruin/Basic.lean`): `P(∃ n, u < Sₙ)`.

### From TauCetiRoadmap.SkorokhodSpace

- §1.2: `Cadlag.logSlope`, `Cadlag.j1EDist`, the J1 topology and Borel σ-algebra, and
  `Cadlag.ofContinuous`, copied verbatim on the carrier `TauCeti.Cadlag`;
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.metrizableSpace`,
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.separableSpace` and
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.isClosedEmbedding_ofContinuous`;
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.tendsto_iff_exists_orderIso`
  ("`x i → y` iff there are time changes `λ i` with `sup_t |λ i t − t| → 0` and
  `sup_{t ≤ T} ρ(x i (λ i t), y t) → 0` for every `T`"), for every filter;
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.polishSpace`.
- §1.4: evaluations `x ↦ x(t)` are Borel (`TauCetiRoadmap.SkorokhodSpace.Cadlag.measurable_eval₂`).
- §4.1: `Cadlag.stepPath`, copied verbatim;
  `TauCetiRoadmap.SkorokhodSpace.Cadlag.measurable_stepPath` (step paths are measurable functions of
  the sequence).
- §4.3: `TauCetiRoadmap.SkorokhodSpace.tendstoInDistribution_stepPath_levy` ("if the sums of
  `k n → ∞` independent draws from
  `ρ n` converge in law to `ν`, … the step paths of the random walks with steps `ρ n` at speed
  `k n` converge in law, in `D([0,∞);ℝ)`, to every law under which the coordinate process is a
  Lévy process with law `ν` at time `1`").

### From TauCetiRoadmap.LevyProcesses

- §1.1: `TauCetiRoadmap.LevyProcesses.IsLevyProcessInLaw`,
  `TauCetiRoadmap.LevyProcesses.IsLevyProcess` (measurable coordinates, `X 0 = 0` almost surely,
  independent and stationary increments, continuity in probability, càdlàg paths almost surely),
  the hypothesis of SkorokhodSpace §4.3.

### From TauCetiRoadmap.LindleyRecursionAndQueueRuinDuality

- §1.1: `lindley`, copied verbatim. §1.2:
  `TauCetiRoadmap.LindleyRecursionAndQueueRuinDuality.lindley_eq_max_sup'` (for `w ≥ 0`,
  `lindley w ξ n = max (w + Sₙ) (max_{k ≤ n} ∑ i ∈ Ico k n, ξ i)`).
- §3.1: `lindleyKernel`, copied verbatim.
- §3.3: `TauCetiRoadmap.LindleyRecursionAndQueueRuinDuality.invariant_lindleyKernel_of_integral_neg`
  ("for measurable, independent, identically
  distributed increments with strictly negative mean, the Lindley kernel … has exactly one
  invariant probability measure `π`, and `π (Ioi u) = ruinProb P ξ u` for every real `u`").

### From TauCetiRoadmap.QueueingTheory

- §0.1: `SharedLindley.lindley` and the two-input `lindley`, copied verbatim.
- §2.1: `QueueInput` (measurable gaps in `ℝ≥0`, measurable services nonnegative almost surely),
  copied verbatim.
- §2.2: `QueueInput.waitingTime` ("empty-initial-condition waiting times from the shared
  recursion"), copied verbatim.

## References

- M. A. A. Boon, A. J. E. M. Janssen, J. S. H. van Leeuwaarden, *Heavy-traffic single-server
  queues and the transform method*, arXiv:2206.09844v1 (2022), §1, equation (2), and §1.2,
  Theorem 1.
  <https://arxiv.org/abs/2206.09844v1>
- J. M. Harrison, *Brownian Motion and Stochastic Flow Systems*, Wiley, 1985, Chapter 2, §2,
  pp. 19–21 (the one-sided regulator of continuous paths).
- D. L. Iglehart, W. Whitt, *Multiple channel queues in heavy traffic. I*, Advances in Applied
  Probability 2 (1970), 150–177 (named in §2.1; no statement or proof is taken from it).
- J. F. C. Kingman, *On queues in heavy traffic*, Journal of the Royal Statistical Society B 24
  (1962), 383–392 (cited second-hand, as stated in Boon–Janssen–van Leeuwaarden, §1, [18, 19]).
- S. M. Varma, P. R. Jhunjhunwala, D. Hurtado-Lange, S. T. Maguluri, *Transform method for
  stochastic processing and matching networks*, arXiv:2607.22618v2 (2026), §§2.1–2.3, equations
  (1)–(13). <https://arxiv.org/abs/2607.22618v2>
- W. Whitt, *Stochastic-Process Limits*, Springer, 2002, pp. 439–440, Lemmas 13.5.1–13.5.2 and
  Theorem 13.5.1 (continuity of the one-sided reflection map in the J1 topology).
