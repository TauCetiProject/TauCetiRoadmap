# Roadmap: renewal theory with infinite mean

**Summary.** Let `F` be the law of the gaps of a renewal process on `[0, ∞)`, with tail
`F̄(x) = F((x, ∞))`, and suppose that `F̄` is regularly varying with index `−α`, `0 < α < 1`:
`F̄(tx)/F̄(t) → x^(−α)` for every `x > 0`. The gaps then have infinite mean, the renewal measure
`U = δ₀ + F + F ∗ F + ⋯` has density zero at infinity, and the questions are how fast its mass
grows and where the last renewal before a time `t` falls. The headline theorems are these.

- *The integrated renewal theorem.* `U([0, x]) F̄(x) → 1/(Γ(1 + α) Γ(1 − α))` as `x → ∞`, for
  `0 ≤ α < 1`.
- *The Dynkin–Lamperti theorem.* If `G_t` is the last renewal epoch at or before `t` and `R_t`
  the time from `t` to the next one, then `P(G_t ≤ s t, R_t > v t)` tends to
  `(sin πα/π) ∫₀ˢ w^(α−1) (1 + v − w)^(−α) dw` for `0 ≤ s ≤ 1` and `v ≥ 0`; in particular
  `G_t/t` converges in law to the Beta law `B(α, 1 − α)`, the generalized arcsine law.
- *The strong renewal theorem of Garsia–Lamperti and Erickson* for `1/2 < α < 1`. If `F` is
  carried by `hℕ` with `h` maximal, then `n U({nh}) F̄(nh) → sin(πα)/π`; if `F` is carried by
  no set `hℕ`, `h > 0`, then `x U([x, x + h]) F̄(x) → h sin(πα)/π` for `h > 0`.
- *The local large deviation bound* of Caravenna–Doney for nonnegative gaps: for any norming
  with `n F̄(aₙ) → 1`, `P(Sₙ ∈ [x, x + h]) ≤ C n F̄(x)/aₙ` for all `n` and all large `x`.

The roadmap builds on InfinitelyDivisibleLawsAndTriangularArrays, whose regular variation and
Karamata's Tauberian theorem for Laplace transforms give the integrated theorem and the stable
limit of the sums, and on StableLocalLimitTheorems, whose lattice and nonlattice local limit
theorems and uniform bound in a stable domain give the strong renewal theorem. Tau Ceti supplies
the renewal measure, the renewal process with its count, last epoch and excess, the lattice
spans of laws on the half-line and the unique ergodicity of irrational rotations of the circle.
The renewal theorems with finite mean are MarkovChainsAndRenewal's.

Layer 1 proves the Abelian estimate `1 − F̂(s) ∼ Γ(1 − α) F̄(1/s)` for the Laplace transform, the
stable limit of `Sₙ/aₙ` and the integrated renewal theorem. Layer 2 derives the decomposition at
the last renewal from the law of the excess and proves the Dynkin–Lamperti theorem; it uses no
local limit theorem. Layer 3 proves the local large deviation bound and, for `α > 1/2`, the
negligibility of the small indices.
Layer 4 proves the strong renewal theorems and the local form of the arcsine law.

## Conventions

- **Gap law.** `F` is a probability measure on `ℝ≥0`. Its tail is the function `tailFn F` on the
  real line, `x ↦ F((x, ∞))`; it equals `1` for `x < 0`, is nonincreasing and right-continuous,
  hence measurable. `F` may have an atom at `0`.
- **Regular variation** is that of InfinitelyDivisibleLawsAndTriangularArrays §6.1:
  `IsRegularlyVarying ρ V` means that `V` is eventually positive and `V(tx)/V(t) → x^ρ` for every
  `x > 0`. The standing hypothesis is `IsRegularlyVarying (−α) (tailFn F)` with `0 < α < 1`; §§1.1
  and 1.3 allow `0 ≤ α < 1`, and §§3.2 and 4.1–4.3 ask `1/2 < α < 1`. Under it `F̄(x) > 0` for
  every `x` (it is eventually positive and nonincreasing), so `F({0}) < 1` and `F̄(x) → 0`.
- **Renewal measure.** `U` is Tau Ceti's `MeasureTheory.Measure.renewalMeasure F`, the sum of the
  convolution powers `F^{∗n}` (`MeasureTheory.Measure.convolutionPower`), `F^{∗0} = δ₀` included.
  When `F({0}) < 1` it is finite on bounded sets, and its masses are real numbers (`U.real`).
- **Laplace transform.** `F̂(s) = ∫ e^(−sp) dF(p)` is Tau Ceti's `TauCeti.laplaceTransform F s`.
- **Renewal process.** `T : ℕ → Ω → ℝ≥0` are independent (`iIndepFun`) and identically distributed
  with `T 0` (`IdentDistrib`) on a probability space `(Ω, P)`, of law `F = P.map (T 0)`. Tau Ceti's
  `arrival T n = Sₙ = T 0 + ⋯ + T (n − 1)` (so `S₀ = 0`), `renewalCountNat T t = N_t` (the number of
  `n ≥ 1` with `Sₙ ≤ t` on paths with `Sₙ → ∞`, and `0` on the other paths) and
  `renewalExcess T t = R_t = S_(N_t + 1) − t`. The *last renewal* is `G_t = S_(N_t)`: on a path
  with `Sₙ → ∞` it is the largest `Sₙ ≤ t`, the epoch `S₀ = 0` included, and there
  `G_t ≤ t < G_t + T_(N_t)` and `R_t > 0`; on the other paths `G_t = 0` and `R_t = T 0 − t`,
  truncated at `0`. When `F({0}) < 1`, almost every path has `Sₙ → ∞`.
- **Normings.** A *quantile norming* is a sequence `aₙ > 0` with `n F̄(aₙ) → 1`. By §1.2 one
  exists, `aₙ → ∞`, and `a(mₙ)/aₙ → λ^(1/α)` for integers `mₙ` with `mₙ/n → λ > 0`.
- **Lattices.** Tau Ceti's `MeasureTheory.Measure.IsLatticeSpan F h`: `h > 0` and `F` is carried
  by `{0, h, 2h, …}`; the span `h` is *greatest* when no larger span exists. `F` is *nonlattice*
  when it has no lattice span (Tau Ceti's `MeasureTheory.Measure.IsLattice` fails). A nonlattice
  law may still be carried by a coset `x₀ + vℤ` of the line, `v > 0`, with `x₀/v` irrational;
  the laws carried by no coset `x₀ + vℤ` at all are the nonlattice laws of
  StableLocalLimitTheorems §3.1.
- **Constants.** `sin(πα)/π = 1/(Γ(α) Γ(1 − α)) = α/(Γ(1 + α) Γ(1 − α))` for `0 < α < 1`, by the
  reflection formula and `Γ(1 + α) = α Γ(α)`.
- **Asymptotics** `f ∼ c g` are stated as `f/g → c`. A sum `∑_{n ≤ M}` with real `M` runs over the
  integers `0 ≤ n ≤ ⌊M⌋`.
- The implementation namespace is `TauCeti`; the prototypes live in
  `TauCetiRoadmap.RenewalTheoryInInfiniteMean`.

## Layer 1: Laplace transforms, the stable limit and the renewal function

### 1.1 The Abelian estimate

Prove `tendsto_one_sub_laplaceTransform_div_tailFn`: if `0 ≤ α < 1` and `F̄` is regularly varying
with index `−α`, then `(1 − F̂(s))/F̄(1/s) → Γ(1 − α)` as `s ↓ 0`. (Proved here.)
InfinitelyDivisibleLawsAndTriangularArrays records this estimate in prose among the Examples of
its Layer 6, as the first step towards the renewal function of §1.3; it is stated here as a
target.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2, 6.4; Tau Ceti
`TauCeti.laplaceTransform`.

**Checks.**
- The Sibuya law of parameter `α`, with generating function `∑ F({n}) zⁿ = 1 − (1 − z)^α`, has
  `F̄(n) = Γ(n + 1 − α)/(Γ(1 − α) n!)` and `F̄(x) = F̄(⌊x⌋)` for `x ≥ 0`, regularly varying with
  index `−α`, and `1 − F̂(s) = (1 − e^(−s))^α`. At `α = 1/2`, `F̄(n) = C(2n, n)/4ⁿ`, and the ratio
  at `s = 1/n` is `1.7508`, `1.7702`, `1.7722` for `n = 10, 100, 1000`, tending to `Γ(1/2) = √π`.

*Route.* Let `ν` be the measure on `ℝ≥0` with density `F̄` with respect to Lebesgue measure; its
exponential kernel is integrable at every `s > 0` since `F̄ ≤ 1`, and its mass function is
`V(x) = ∫₀ˣ F̄` for `x ≥ 0`. Karamata's theorem (InfinitelyDivisibleLawsAndTriangularArrays §6.2,
for `F̄ ≥ 0`, bounded and regularly varying with index `−α ≥ −1`) gives `x F̄(x)/V(x) → 1 − α`. The
function `L(x) = x^α F̄(x)` is slowly varying, and
`V(x)/(x^(1−α) L(x)) = V(x)/(x F̄(x)) → 1/(1 − α)`.
The Abelian direction of Karamata's Tauberian theorem (§6.4 there, with `ρ = 1 − α ≥ 0` and
`c = Γ(2 − α)/(1 − α) = Γ(1 − α)`) gives `ν̂(s)/(s^(α−1) L(1/s)) → Γ(1 − α)`, and
`s^(α−1) L(1/s) = F̄(1/s)/s`. Integration by parts (§6.4 there) for `F` gives
`F̂(s) = s ∫₀^∞ F([0, v]) e^(−sv) dv`, and `s ∫₀^∞ e^(−sv) dv = 1`, so
`1 − F̂(s) = s ∫₀^∞ F̄(v) e^(−sv) dv = s ν̂(s)`.

### 1.2 The stable limit of the sums

Prove `exists_norming_tendstoInDistribution`: let `0 < α < 1`, let `T` be independent and
identically distributed with law `F` and `F̄` regularly varying with index `−α`. Then a quantile
norming exists, and there is a probability measure `ν` on `ℝ` with Laplace transform
`∫ e^(−λx) dν(x) = exp(−Γ(1 − α) λ^α)` for `λ ≥ 0` such that `Sₙ/aₙ` converges in distribution to
`ν` for every quantile norming `aₙ`, without centering. (Proved here.)

- The law `ν` is not a point mass: the transform of `δ_m` is `e^(−λm)`, and `exp(−Γ(1 − α) λ^α)`
  is not of this form since `α ≠ 1`. It is carried by `[0, ∞)`.
- For a quantile norming and integers `mₙ` with `mₙ/n → λ > 0`, `a(mₙ)/aₙ → λ^(1/α)`: if along
  a subsequence `a(mₙ)/aₙ ≤ μ < λ^(1/α)`, then `mₙ F̄(a(mₙ)) ≥ mₙ F̄(μ aₙ)`, whose limit along it
  is `λ μ^(−α) > 1`, a contradiction; the other side is symmetric. Under (DA), which this
  section gives, it is also the consequence of StableLocalLimitTheorems §1.3 for every norming;
  either proof serves.
- The law `ν` is Tau Ceti's stable law `TauCeti.Probability.stableMeasure α 1 s m` with
  `s = (Γ(1 − α) cos(πα/2))^(1/α) > 0` and `m = s tan(πα/2)`, whose `S₁` location
  `m − s tan(πα/2)` is `0`. By `TauCeti.Probability.mgf_id_stableMeasure_of_ne_one` (with
  `β = 1` and `t = −λ ≤ 0`) its transform at `λ ≥ 0` is
  `exp(−(sλ)^α/cos(πα/2)) = exp(−Γ(1 − α) λ^α)`, and by
  `TauCeti.Probability.support_stableMeasure_one_of_lt_one` its support is `[0, ∞)`. So both
  laws are images of probability measures on `ℝ≥0` whose Laplace transforms agree at every
  natural number, and `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq` makes these,
  hence the two laws, equal.
- This is the one-sided case, without centering, of the normings that
  InfinitelyDivisibleLawsAndTriangularArrays §7.4 records in prose for its domains of
  attraction, with the limit identified by its Laplace transform.

The stable law, its transform and support, and the uniqueness theorem serve the third bullet
only.

*Needs:* §1.1; InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4; Tau Ceti
`TauCeti.laplaceTransform_conv`, `TauCeti.Probability.hasLaw_arrival`,
`MeasureTheory.ProbabilityMeasure.tendsto_iff_forall_continuousAt_tendsto_cdf`,
`TauCeti.Probability.stableMeasure`, `TauCeti.Probability.mgf_id_stableMeasure_of_ne_one`,
`TauCeti.Probability.support_stableMeasure_one_of_lt_one`,
`TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq`.

**Checks.**
- The Sibuya law at `α = 1/2`: `F̄(x) ∼ (π x)^(−1/2)`, so `aₙ = n²/π` is asymptotic to every
  quantile norming, and `Sₙ/n²` has limiting transform `exp(−√π (λ/π)^(1/2)) = exp(−√λ)`. Here
  `2Sₙ − n` is the time the simple random walk needs to reach level `n`, whose limit after division
  by `n²` has transform `exp(−√(2λ))`, which is the same law at the scale `2n²`.
- Negative control for the absence of centering: at `α = 1/2` the centering
  `bₙ = n E(X; X ≤ aₙ)` of the general theory is not `o(aₙ)`; it is asymptotic to `aₙ`
  (Karamata, `E(X; X ≤ y) ∼ (α/(1 − α)) y F̄(y)`), so it changes the limit law by a translation.

*Route.* (a) For `n ≥ 1` let `qₙ = inf{y ≥ 0 : F̄(y) ≤ 1/n}`, attained since `F̄` is
right-continuous and tends to `0`, and put `aₙ = max(qₙ, 1)`, `a₀ = 1`; `qₙ → ∞` since `F̄ > 0`.
For `λ ∈ (0, 1)` and every `n` with `qₙ > 0`, so for all sufficiently large `n` (`q₁ = 0`),
`F̄(λqₙ) > 1/n`, so `1 ≥ n F̄(qₙ) ≥ F̄(qₙ)/F̄(λqₙ) → λ^α`; let `λ ↑ 1`.
(b) The law of `Sₙ` is `F^{∗n}` (`TauCeti.Probability.hasLaw_arrival`), so the law of `Sₙ/aₙ` on
`ℝ≥0` has transform `F̂(λ/aₙ)ⁿ` (`TauCeti.laplaceTransform_conv`). For `λ > 0`, §1.1 and regular
variation give `n (1 − F̂(λ/aₙ)) = n Γ(1 − α) F̄(aₙ/λ) (1 + o(1)) → Γ(1 − α) λ^α`, hence
`F̂(λ/aₙ)ⁿ → exp(−Γ(1 − α) λ^α)`. (c) The continuity theorem of
InfinitelyDivisibleLawsAndTriangularArrays §6.4 gives a measure `ν₀` on `ℝ≥0` representing
`φ(λ) = exp(−Γ(1 − α) λ^α)` on `(0, ∞)`, and convergence of the mass functions of the laws of
`Sₙ/aₙ` to that of `ν₀` at every point `ν₀` does not charge; `ν₀` has mass
`lim_{λ↓0} φ(λ) = 1` by monotone convergence, and it depends on `φ` only. Its push-forward `ν`
to `ℝ` has the stated transform; the distribution functions converge at every continuity point of
that of `ν` (below `0` all vanish), and Tau Ceti's Helly–Bray theorem
`MeasureTheory.ProbabilityMeasure.tendsto_iff_forall_continuousAt_tendsto_cdf` gives the
convergence in distribution. The ratio fact above uses only `n F̄(aₙ) → 1` and regular variation.

### 1.3 The integrated renewal theorem

Prove `tendsto_renewalMeasure_Iic_mul_tailFn`: if `0 ≤ α < 1` and `F̄` is regularly varying with
index `−α`, then `U([0, x]) F̄(x) → 1/(Γ(1 + α) Γ(1 − α))` as `x → ∞`. This is the asymptotic of
the renewal function (Resnick, *Heavy-Tail Phenomena*, (7.64)–(7.65), p. 246) that
InfinitelyDivisibleLawsAndTriangularArrays records among the Examples of its Layer 6, citing
(7.65); it is stated here as a target, with a route from the theorems of that layer. (Proved
here.)

- Consequence used in Layer 2: `U([0, tw])/U([0, t]) → w^α` for `w > 0`, and `U([0, t]) → ∞`.

*Needs:* §1.1; InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4; Tau Ceti
`MeasureTheory.Measure.renewalMeasure_apply`, `TauCeti.laplaceTransform_conv`,
`MeasureTheory.Measure.renewalMeasure_Iic_lt_top`.

**Checks.**
- The Sibuya law at `α = 1/2`: `U({k}) = C(2k, k)/4^k = F̄(k)`, `U([0, n]) = (2n + 1) C(2n, n)/4ⁿ`,
  and `U([0, n]) F̄(n) = 3/4`, `45/64`, `0.65195`, `0.63678` at `n = 1, 2, 10, 1000`, tending to
  `1/(Γ(3/2) Γ(1/2)) = 2/π = 0.63662`.
- Negative control for the factor `Γ(1 + α)`: the variant `1/Γ(1 − α)` would predict the limit
  `1/√π = 0.564` at `α = 1/2`.

*Route.* As `F({0}) < 1`, `U` is finite on bounded sets
(`MeasureTheory.Measure.renewalMeasure_Iic_lt_top`). For `s > 0`, Tonelli over the sum
`U = ∑ F^{∗n}` and the product rule for transforms give `∫ e^(−sp) dU = ∑ₙ F̂(s)ⁿ = 1/(1 − F̂(s))`,
finite since `F` charges `(0, ∞)`; so the kernel of `U` is integrable at every `s > 0`. The
function `L̃(y) = 1/(y^α F̄(y))` is slowly varying and `s^(−α) L̃(1/s) = 1/F̄(1/s)`, so by §1.1
`Û(s)/(s^(−α) L̃(1/s)) = F̄(1/s)/(1 − F̂(s)) → 1/Γ(1 − α)`. Karamata's Tauberian theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.4, `ρ = α`, `c = 1/Γ(1 − α)`) gives
`U([0, x])/(x^α L̃(x)) = U([0, x]) F̄(x) → 1/(Γ(1 − α) Γ(1 + α))`. The consequence follows from
`F̄(tw)/F̄(t) → w^(−α)` and `F̄(t) → 0`.

### Examples

- The Sibuya laws of the Checks, for every `α ∈ (0, 1)`: `U({n}) = Γ(n + α)/(Γ(α) n!)` and
  `U([0, n]) = Γ(n + 1 + α)/(Γ(1 + α) n!)`.

### Dependencies

§1.1 uses InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2, 6.4; §§1.2 and 1.3 use §1.1 and
InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4, with Tau Ceti's renewal measure and Laplace
transforms, and §1.2 with Tau Ceti's stable laws.

## Layer 2: the last renewal and the excess

### 2.1 The decomposition at the last renewal

`measureReal_lastRenewal_le_lt_renewalExcess`: for independent identically distributed gaps with
law `F`, every `t`, every `y ≤ t` and every `x ≥ 0`,
`P(G_t ≤ y, R_t > x) = ∫_{[0, y]} F((t − s + x, ∞)) dU(s)`. This is a consequence of Tau Ceti
and not a target; it is proved in `Suggested.lean`. At `y = t` it is Tau Ceti's
`TauCeti.Probability.measureReal_lt_renewalExcess`.

- With `x = 0`, and `R_t > 0` almost surely when `F({0}) < 1`:
  `P(G_t = s) = U({s}) F̄(t − s)` for `0 ≤ s ≤ t`.

*Needs:* Tau Ceti `TauCeti.Probability.lt_renewalExcess_iff`,
`TauCeti.Probability.renewalCountNat_eq_and_lt_renewalExcess_iff`,
`TauCeti.Probability.renewalCountNat_eq_zero_of_not_tendsto`,
`TauCeti.Probability.measureReal_lt_renewalExcess`.

**Checks.**
- The Sibuya law at `α = 1/2` and `t = n`: `P(G_n = k) = U({k}) F̄(n − k) = u_k u_(n−k)` for
  `0 ≤ k ≤ n`, with `u_k = C(2k, k)/4^k`, so `2G_n` has the law of the last zero at or before
  time `2n` of the simple random walk (RandomWalkFluctuationTheory §2.1, where `u_k` is written
  `u₂ₖ`): at `n = 2` the values `k = 0, 1, 2` have probabilities `3/8`, `1/4`, `3/8`. The sum
  over `k ≤ n` is `1` (computed for `n = 2, 3, 10`).
- Negative control for `y ≤ t`: for `F = δ₁`, `t = 1/2`, `y = 1`, `x = 0` the left side is
  `P(G ≤ 1) = 1`, while the right side is `F((1/2, ∞)) + F((0, ∞)) = 2`, since the truncated
  difference `t − s` is `0` at `s = 1`.

*Route.* For `y ≤ t`, on every path, `{G_t ≤ y, R_t > x} = {R_y > t − y + x}`. On a path with
`Sₙ → ∞`, both events say that some `Sₙ ≤ y` has `S_(n+1) > t + x`
(`TauCeti.Probability.lt_renewalExcess_iff` at `y`, and
`TauCeti.Probability.renewalCountNat_eq_and_lt_renewalExcess_iff` at `t`, which identifies that
`n` with `N_t`). On the other paths `N_t = N_y = 0`
(`TauCeti.Probability.renewalCountNat_eq_zero_of_not_tendsto`), `G_t = 0`, and both events say
`T 0 > t + x`. By `TauCeti.Probability.measureReal_lt_renewalExcess` at time `y`, the probability
is `∫_{[0, y]} F((y − s + (t − y + x), ∞)) dU(s)`, and `y − s + (t − y + x) = t − s + x` for
`s ≤ y ≤ t`.

### 2.2 The Dynkin–Lamperti theorem

Prove `tendsto_measureReal_lastRenewal_le_lt_renewalExcess`: if `0 < α < 1` and `F̄` is regularly
varying with index `−α`, then for `0 ≤ s ≤ 1` and `v ≥ 0`, as `t → ∞`,
`P(G_t ≤ s t, R_t > v t) → (sin(πα)/π) ∫₀ˢ w^(α−1) (1 + v − w)^(−α) dw`. (Basrak, Theorem 1.1,
p. 2, states the marginal law of `(t − G_t)/t` and refers its proof to Bingham–Goldie–Teugels;
the joint statement is proved here.)

- At `s = 1` it is the limit law of the excess:
  `P(R_t > v t) → (sin(πα)/π) ∫_v^∞ y^(−α)/(1 + y) dy`, the substitution `y = (1 + v − w)/w` turning
  one integral into the other.

*Needs:* §§1.3, 2.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1.

**Checks.**
- At `s = 1`, `v = 0` the limit is `(sin(πα)/π) B(α, 1 − α) = 1`.
- At `α = 1/2`, `s = 1`, `v = 1`: `(1/π) ∫₀¹ w^(−1/2) (2 − w)^(−1/2) dw = 1/2`, and
  `(1/π) ∫₁^∞ y^(−1/2)/(1 + y) dy = 1 − (2/π) arctan 1 = 1/2`.
- At `α = 0.6`, for the Sibuya law at `t = 2000`, the probabilities are `0.38426`, `0.49069`,
  `0.28479` at `(s, v) = (1/2, 0), (1, 1/2), (1/2, 1/2)`, against limits `0.38409`, `0.49058`,
  `0.28466` (25-digit arithmetic from `P(G_t = k, R_t > m) = U({k}) F̄(t − k + m)`).

*Route.* The case `s = 1`, `v = 0` holds since `G_t ≤ t` and `R_t > 0` almost surely, and the
limit is `1`. Otherwise `1 + v − s > 0`. By §2.1 with `y = st` and `x = vt`, the probability is
`∫_{[0, st]} F̄(t(1 + v) − r) dU(r) = U([0, t]) F̄(t) ∫_{[0, s]} φ_t dμ_t`, where `μ_t` is the
image of `U/U([0, t])` under `r ↦ r/t`, restricted to `[0, s]`, and
`φ_t(w) = F̄(t(1 + v − w))/F̄(t)`. The uniform convergence theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.1; `F̄` is measurable) on
`[1 + v − s, 1 + v] ⊂ (0, ∞)` gives `φ_t → φ`, `φ(w) = (1 + v − w)^(−α)`, uniformly on `[0, s]`,
and `μ_t([0, s]) → s^α` by §1.3, so `∫ φ_t dμ_t − ∫ φ dμ_t → 0`. Since `φ` is `C¹` and
nondecreasing on `[0, s]`, Tonelli gives `∫ φ dμ_t = φ(s) μ_t([0, s]) − ∫₀ˢ φ′(r) μ_t([0, r]) dr`;
by §1.3, `μ_t([0, r]) → r^α` for `r > 0`, bounded by `μ_t([0, s])`, so dominated convergence and an
integration by parts give the limit `∫₀ˢ φ(w) α w^(α−1) dw`. With
`U([0, t]) F̄(t) → 1/(Γ(1 + α) Γ(1 − α))` (§1.3) the constant is
`α/(Γ(1 + α) Γ(1 − α)) = sin(πα)/π`.

### 2.3 The generalized arcsine law

Prove `tendsto_measureReal_lastRenewal_le_betaMeasure`: under the hypotheses of §2.2, for every
real `s`, `P(G_t ≤ s t)` tends to the mass that Mathlib's Beta law `betaMeasure α (1 − α)` gives
to `(−∞, s]`. (Basrak, Theorem 1.1, p. 2, for the law of `1 − G_t/t`; proved here.)

*Needs:* §2.2; Mathlib `ProbabilityTheory.betaMeasure`, `Real.Gamma_mul_Gamma_one_sub`.

**Checks.**
- At `α = 1/2` the limit is the arcsine law `(2/π) arcsin √s`; for the Sibuya law at `t = 1000`,
  `P(G_t ≤ t/2) = 0.50032`, against `1/2`.

*Route.* For `s < 0` both sides vanish (`G_t ≥ 0`), and for `s ≥ 1` both are `1` (`G_t ≤ t` almost
surely). For `0 ≤ s ≤ 1` the event `R_t > 0` has probability one, so §2.2 with `v = 0` gives the
limit `(sin(πα)/π) ∫₀ˢ w^(α−1) (1 − w)^(−α) dw`. Mathlib's Beta density is
`w^(α−1) (1 − w)^(−α)/B(α, 1 − α)` on `(0, 1)` with `B(α, 1 − α) = Γ(α) Γ(1 − α)/Γ(1) = π/sin(πα)`
by the reflection formula.

### Examples

- `α = 1/2`: `G_t/t` tends to the arcsine law, as the last zero of the simple random walk does.

### Dependencies

§2.1 uses Tau Ceti's renewal process and its excess only. §2.2 uses §§1.3, 2.1 and
InfinitelyDivisibleLawsAndTriangularArrays §6.1; §2.3 uses §2.2 and Mathlib's Beta law. No local
limit theorem enters Layer 2.

## Layer 3: local bounds

### 3.1 The local large deviation bound

Prove `exists_measureReal_convolutionPower_Icc_le`: if `0 < α < 1`, `F̄` is regularly varying with
index `−α` and `aₙ` is a quantile norming, then for every `h ≥ 0` there are `C` and `x₀` with
`F^{∗n}([x, x + h]) ≤ C n F̄(x)/aₙ` for every `n` and every `x ≥ x₀`. (Caravenna–Doney,
Theorem 1.1, (1.6), p. 2, for a law in the domain of attraction of a stable law with `aₙ = A⁻¹(n)`;
its proof, §3, Steps 1–3, pp. 10–12, at `γ = 1`, with Markov's inequality in place of the
Fuk–Nagaev inequality cited in Step 1.)

*Needs:* §1.2; InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2; StableLocalLimitTheorems
§4.1; Mathlib `ProbabilityTheory.iIndepFun_infinitePi`.

**Checks.**
- Negative control for `x ≥ x₀`: at `n = 0`, `F^{∗0} = δ₀` gives mass `1` to `[0, h]` while the
  right side is `0`; the bound holds only from some `x₀ > 0` on.

*Route.* Let `Sₙ` be the sums of an independent sequence with law `F` (Mathlib
`ProbabilityTheory.iIndepFun_infinitePi` on `Measure.infinitePi`); `F^{∗n}` is the law of `Sₙ`.
By §1.2 the sums satisfy the hypothesis (DA) of StableLocalLimitTheorems with norming `aₙ`, no
centering, and a limit that is not a point mass, so its §4.1, applied with the window length
`max(h, 1)`, gives `C₁` with `P(Sₘ ∈ [y, y + h]) ≤ C₁/aₘ` for all `m` and `y`. Let `Mₙ` be the
largest of the first `n` gaps, `J = [x, x + h]`, and `x` large.
(i) *Truncated sums.* `P(Sₘ ≥ y, Mₘ ≤ y) ≤ (m/y) E(X; X ≤ y) ≤ (m/y) ∫₀^y F̄ ≤ C₂ m F̄(y)` for
`y ≥ y₀`, by Markov's inequality on the sum of the gaps truncated at `y` and Karamata's theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.2: `y F̄(y)/∫₀^y F̄ → 1 − α > 0`).
(ii) *No gap above `x/2`.* Put `m = ⌈n/2⌉`. On `{Sₙ ∈ J}` either `Sₘ ≥ x/2` or
`Sₙ − Sₘ > x/2`. Conditioning on the first `m` gaps, resp. on the last `n − m`, gives
`P(Sₙ ∈ J, Mₙ ≤ x/2) ≤ P(Sₘ ≥ x/2, Mₘ ≤ x/2) C₁/a(n − m) + P(S_(n−m) ≥ x/2, M_(n−m) ≤ x/2) C₁/aₘ`.
(iii) *A gap above `x/2`.* By exchangeability,
`P(Sₙ ∈ J, Mₙ > x/2) ≤ n P(X > x/2) sup_y P(S_(n−1) ∈ [y, y + h]) ≤ n F̄(x/2) C₁/a(n − 1)`.
(iv) *Normings.* By the ratio fact of §1.2, with `mₙ = ⌊n/2⌋`, `⌈n/2⌉` and `n − 1`, and since
`aₙ > 0`, there is `c > 0` with `a(⌊n/2⌋) ≥ c aₙ`,
`a(⌈n/2⌉) ≥ c aₙ` and `a(n − 1) ≥ c aₙ` for all `n ≥ 1`; and `F̄(x/2) ≤ 2^(α+1) F̄(x)` for large
`x`. Adding (ii) and (iii) bounds `F^{∗n}(J)` by a constant times `n F̄(x)/aₙ` for `n ≥ 1`, and the
case `n = 0` vanishes for `x > 0`.

### 3.2 Small indices are negligible when `α > 1/2`

Prove `exists_sum_convolutionPower_Icc_le`: if `1/2 < α < 1` and `F̄` is regularly varying with
index `−α`, then for every `h ≥ 0` and `ε > 0` there is `δ > 0` such that, for all large `x`,
`x F̄(x) ∑_{n ≤ 1/F̄(δx)} F^{∗n}([x, x + h]) ≤ ε`. (Caravenna–Doney, §4.1, (4.1) and the display
after it, p. 13, with `A = 1/F̄`.)

- The route bounds the left side by a multiple of `δ^(2α−1)`, which tends to `0` with `δ` because
  `α > 1/2`. For `α ≤ 1/2` the conclusion can fail: Caravenna–Doney show that it is equivalent to
  the strong renewal theorem ((4.1), p. 13) and that the latter fails for some laws (p. 3).
  Their Theorem 1.4, p. 4, makes the dichotomy exact for laws on `[0, ∞)`: for `α > 1/2` the
  strong renewal theorem holds with no assumption on `F` beyond the regular variation of its
  tail, which is why 4.1 and 4.2 carry no further hypothesis, while for `α ≤ 1/2` it holds if and
  only if an explicit integral condition on `F` holds (their `I₁⁺(δ; x)` asymptotically
  negligible).

*Needs:* §§1.2, 3.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4.

*Route.* Let `aₙ` be a quantile norming (§1.2) and `K = ⌊1/F̄(δx)⌋`. By §3.1,
`x F̄(x) ∑_{n ≤ K} F^{∗n}([x, x + h]) ≤ C x F̄(x)² ∑_{1 ≤ n ≤ K} n/aₙ` for large `x` (the term
`n = 0` vanishes for `x > 0`). Fix `η ∈ (0, α − 1/2)`. Potter's bound (StableLocalLimitTheorems
§1.4, for the measurable `F̄`, of index `−α`, with `ε = η`) holds with a constant `C₀ ≥ 1` on some
`[y₀, ∞)`; take `n₁` with `aₙ ≥ y₀` and `n F̄(aₙ) ∈ [1/2, 2]` for `n ≥ n₁`, and let `x` be so large
that `K ≥ n₁`. For `n₁ ≤ n ≤ K` with `aₙ < a_K`, Potter's bound for `F̄(a_K)/F̄(aₙ)` gives
`F̄(aₙ)/F̄(a_K) ≥ C₀⁻¹ (a_K/aₙ)^(α−η)`, while `F̄(aₙ)/F̄(a_K) ≤ (2/n)/(1/(2K)) = 4K/n`; so
`aₙ ≥ c (n/K)^(1/(α−η)) a_K` with `c = (4C₀)^(−1/(α−η)) ≤ 1`, which also holds when `aₙ ≥ a_K`.
Hence `∑_{n₁ ≤ n ≤ K} n/aₙ ≤ c⁻¹ K^(1/(α−η)) a_K⁻¹ ∑_{1 ≤ n ≤ K} n^(1 − 1/(α−η)) ≤ C′ K²/a_K`,
since `−1 < 1 − 1/(α − η) < 0` makes the last sum at most a constant times `K^(2 − 1/(α−η))`; `C′`
does not depend on `δ`. Since `K F̄(δx) → 1` and `K F̄(a_K) → 1`, `F̄(a_K)/F̄(δx) → 1`, and as `F̄`
is nonincreasing and regularly varying with index `−α ≠ 0`, `a_K/(δx) → 1`; and
`F̄(δx)/F̄(x) → δ^(−α)`, so `K F̄(x) → δ^α`. Therefore
`x F̄(x)² K²/a_K → δ^(2α)/δ = δ^(2α−1)`, which is below `ε/(2CC′)` for small `δ`. The indices
`n < n₁` contribute at most `C x F̄(x)² ∑_{n<n₁} n/aₙ → 0`, because Potter's bound gives
`F̄(x) ≤ C₀ F̄(y₀) (x/y₀)^(η−α)` for `x ≥ y₀`, so `x F̄(x)² = O(x^(1 − 2α + 2η)) → 0`.

### Dependencies

§3.1 uses §1.2, InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 and StableLocalLimitTheorems
§4.1; §3.2 uses §§1.2, 3.1, InfinitelyDivisibleLawsAndTriangularArrays §6.1 and
StableLocalLimitTheorems §1.4.

## Layer 4: the strong renewal theorem

### 4.1 The arithmetic case

Prove `tendsto_mul_renewalMeasure_lattice`: if `1/2 < α < 1`, `F̄` is regularly varying with index
`−α`, and `h` is the greatest lattice span of `F`, then `n U({nh}) F̄(nh) → sin(πα)/π`.
(Garsia–Lamperti for `h = 1`; Caravenna–Doney, Theorem 1.4, first bullet, p. 4, with (1.9) and
(SRT), p. 3, whose proof for `α > 1/2` is §4.1 and Remark 4.1, p. 13; Chi, Lemma 3.4, p. 14, for
the middle range.)

*Needs:* §§1.2, 1.3, 3.2; InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2;
StableLocalLimitTheorems §§1.1, 1.4, 2.1, 4.1; Tau Ceti
`MeasureTheory.Measure.renewalMeasure_cond_compl_zero`,
`MeasureTheory.Measure.map_renewalMeasure`,
`MeasureTheory.Measure.IsLatticeSpan.isGreatest_iff_setGcd_map_floor_div_cond_eq_one`,
`MeasureTheory.Measure.continuous_charFunDensity`; Mathlib
`ProbabilityTheory.iIndepFun_infinitePi`.

**Checks.**
- The Sibuya law at `α = 3/4` (greatest span `1`): `n U({n}) F̄(n) = 3/16`, `105/512`, `0.224657`,
  `0.225075` at `n = 1, 2, 100, 10⁴`, tending to `sin(3π/4)/π = 0.225079`.
- Negative control for the greatest span: the image of that law under `k ↦ 2k` has greatest span
  `2`; at `h = 1` the sequence `n U({n}) F̄(n)` vanishes at odd `n` and has no limit.

*Route.* (a) *Reduction.* Replacing `F` by `F` conditioned on `(0, ∞)` multiplies `U` by `F((0, ∞))`
(`MeasureTheory.Measure.renewalMeasure_cond_compl_zero`) and divides `F̄` by it, which leaves the
product unchanged; dividing by `h` (`MeasureTheory.Measure.map_renewalMeasure`) replaces `F̄(y)` by
`F̄(hy)`. So `F` is carried by the positive integers, and the greatest span `1` means that the gcd
of its support is `1` (`IsLatticeSpan.isGreatest_iff_setGcd_map_floor_div_cond_eq_one`). Write
`u_x = U({x}) = ∑ₙ P(Sₙ = x)` for integers `x`.
(b) *The lattice of the walk.* Among the pairs `(c, d)`, `d ≥ 1`, with `F` carried by `c + dℤ`,
`d` is bounded by the difference of two support points; take `d` largest. Then the law of the
gaps has maximal span `d` in the sense of StableLocalLimitTheorems §1.1, and `gcd(c, d) = 1`, since
a common prime factor would divide every support point. So `P(Sₙ = x) = 0` unless
`n ≡ r(x) (mod d)`, where `r(x) ≡ c⁻¹ x`.
(c) *Ranges.* Fix `δ ∈ (0, 1)` and let `aₙ` be a quantile norming, `K₁ = ⌊1/F̄(δx)⌋`,
`K₂ = ⌊1/F̄(x/δ)⌋`. Then `x F̄(x) u_x` is the sum of three parts. By §3.2,
`x F̄(x) ∑_{n ≤ K₁} P(Sₙ = x) ≤ ε(δ)` for large `x`, with `ε(δ) → 0` as `δ → 0` (the sum
decreases with `δ`). By StableLocalLimitTheorems §4.1, `P(Sₙ = x) ≤ C₁/aₙ`, and Potter's bound
(its §1.4) gives `∑_{n > K₂} 1/aₙ ≤ C′ K₂/a(K₂)`, the exponent `1/(α + η) > 1` for small `η`;
with `K₂ F̄(x) → δ^(−α)` and `a(K₂) ∼ x/δ` the third part is at most `C″ δ^(1−α)`.
(d) *Middle range.* By §1.2 the walk, built as in §3.1, satisfies (DA) with `aₙ`, no centering
and a limit `ν` that is not a point mass, so StableLocalLimitTheorems §2.1 gives
`(aₙ/d) P(Sₙ = x) − g(x/aₙ) → 0` uniformly over admissible `(n, x)`, where
`g = Measure.charFunDensity ν` is continuous (`MeasureTheory.Measure.continuous_charFunDensity`).
For `K₁ < n ≤ K₂` put `θₙ = n F̄(x)`, which
ranges over `[δ^α, δ^(−α)]` up to `o(1)`. From `n F̄(aₙ) → 1` and the uniform convergence theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.1) on `[δ/2, 2/δ]`,
`aₙ/x = θₙ^(1/α) (1 + o(1))` uniformly in that range. Hence
`x F̄(x) ∑_{K₁ < n ≤ K₂, n ≡ r(x)} P(Sₙ = x)` equals
`F̄(x) ∑_{K₁ < n ≤ K₂, n ≡ r(x)} d ψ(θₙ) + o(1)`, `ψ(θ) = θ^(−1/α) g(θ^(−1/α))`, a Riemann sum
of the continuous `ψ` with mesh `d F̄(x) → 0`. It tends to
`∫_{δ^α}^{δ^(−α)} ψ = α ∫_δ^(1/δ) z^(−α) g(z) dz =: C(δ)` (substitute `θ = z^(−α)`).
(e) *Limit.* So `limsup` and `liminf` of `x F̄(x) u_x` lie within `ε(δ) + C″ δ^(1−α)` of `C(δ)`.
`C(δ)` is nondecreasing as `δ ↓ 0` and bounded by `limsup x F̄(x) u_x + ε(δ) < ∞`, so it has a
limit `Λ`, and `x F̄(x) u_x → Λ`.
(f) *The constant.* Let `f(y) = 1/(⌈y⌉ F̄(⌈y⌉))` for `y > 0`; by the uniform convergence theorem it
is regularly varying with index `α − 1`, and by Karamata's theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.2) `∑_{1 ≤ k ≤ n} 1/(k F̄(k)) = ∫₀ⁿ f ∼ 1/(α F̄(n))`.
Since `u_k ∼ Λ/(k F̄(k))` and the sums diverge, `U([0, n]) F̄(n) → Λ/α`; §1.3 gives
`Λ = α/(Γ(1 + α) Γ(1 − α)) = sin(πα)/π`.

### 4.2 The nonlattice case

Prove `tendsto_mul_renewalMeasure_Icc`: if `1/2 < α < 1`, `F̄` is regularly varying with index
`−α`, and `F` is nonlattice, then for every `h > 0`, `x U([x, x + h]) F̄(x) → h sin(πα)/π`.
(Erickson; Caravenna–Doney, Theorem 1.4, first bullet, p. 4, for every law carried by no set
`hℕ`; Chi, Lemma 3.4, p. 14, and its proof, pp. 16–18, for the middle range, including the laws
carried by a coset `x₀ + vℤ` with `x₀/v` irrational.)

- Those coset laws are nonlattice, but lattice in the sense of StableLocalLimitTheorems §3.1.
  Chi's proof of Lemma 3.4, pp. 16–18, observes that Erickson's statement covers them while his
  argument overlooks their discreteness, and treats their middle range by the lattice local limit
  theorem and an irrational rotation of the circle, as case (b) of the route does.

*Needs:* §§1.2, 1.3, 3.2; InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2;
StableLocalLimitTheorems §§1.1, 1.4, 2.1, 3.1, 4.1; Tau Ceti `MeasureTheory.Measure.IsLattice`,
`MeasureTheory.Measure.continuous_charFunDensity`,
`TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`,
`TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`; Mathlib
`AddCircle.denseRange_zsmul_coe_iff`, `ProbabilityTheory.iIndepFun_infinitePi`.

**Checks.**
- Negative control for the nonlattice hypothesis: the Sibuya law at `α = 3/4` satisfies the other
  hypotheses and has greatest span `1`, and `U([x, x + 1/2]) = 0` at `x = n + 1/4` for every
  integer `n ≥ 0`, so the limit `sin(3π/4)/(2π) > 0` fails at `h = 1/2`.
- The law of `1 + √2 X`, with `X` of the Sibuya law at `α = 3/4`, has tail
  `F̄(x) = P(X > (x − 1)/√2)`, positive everywhere and regularly varying with index `−3/4`. It
  charges `1 + √2` and `1 + 2√2`, whose ratio `3 − √2` is irrational, so it has no lattice span
  and is nonlattice; it is carried by the coset `1 + √2ℤ`, with `1/√2` irrational. So 4.2
  applies to it, through case (b) of the route, while it is a lattice law in the sense of
  StableLocalLimitTheorems §3.1.

*Route.* Write `U([x, x + h]) = ∑ₙ P(Sₙ ∈ [x, x + h])` and split the indices at `K₁` and `K₂` as
in §4.1 (c); the two outer parts are bounded as there, by §3.2 and StableLocalLimitTheorems §4.1,
which hold for every law. In the middle range `θₙ = n F̄(x)` and `x/aₙ` stay in compact subsets of
`(0, ∞)`, on which `g = charFunDensity ν` is uniformly continuous. Two cases.
(a) *`F` is carried by no coset `x₀ + vℤ`, `v > 0`.* Stone's theorem (StableLocalLimitTheorems
§3.1, with (DA) from §1.2 as in §4.1 (d)) gives `aₙ P(Sₙ ∈ [x, x + h]) − h g(x/aₙ) → 0`
uniformly in `x`, and the Riemann sum of §4.1 (d), over every `n` with mesh `F̄(x)`, makes the
middle part tend to `h C(δ)`.
(b) *`F` is carried by a coset.* As in §4.1 (b), take `v` largest and `x₀ ∈ [0, v)` with `F`
carried by `x₀ + vℤ`. Then `θ = x₀/v` is irrational: `x₀ = pv/q` with integers `p ≥ 0`, `q ≥ 1`
would put `F` on `(v/q)ℕ`, making `v/q` a lattice span. The gaps `Yᵢ = (Tᵢ − x₀)/v` have
integer-valued versions whose law has maximal span `1` (StableLocalLimitTheorems §1.1: a carrier
`b + kℤ` of `Y₀` with `k ≥ 2` would give the carrier `x₀ + vb + vkℤ` of `F`), and by §1.2 their
sums satisfy (DA) with norming `aₙ/v`, centering `−nθ` and limit `ν`. StableLocalLimitTheorems
§2.1 gives
`(aₙ/v) P(Sₙ = nx₀ + vk) − g((nx₀ + vk)/aₙ) → 0` uniformly in `k ∈ ℤ`. The window `[x, x + h]`
holds `φ(x/v − nθ)` points of `nx₀ + vℤ`, where `φ(z)` is the number of integers in
`[z, z + h/v]`, a 1-periodic function, equal to `⌊h/v⌋` plus the indicator of a closed arc, with
`∫₀¹ φ = h/v`. Hence, as in §4.1 (d), the middle part is
`F̄(x) ∑_{K₁ < n ≤ K₂} v φ(x/v − nθ) ψ(θₙ) + o(1)`. Cut `(K₁, K₂]` into blocks of
`B = ⌈η/F̄(x)⌉` consecutive integers, boundedly many in number, on each of which `ψ(θₙ)` varies by
at most the modulus of continuity of `ψ` at `η + o(1)`. On a block starting at `n₀`, the sum of
`φ(x/v − nθ)` is `B` times a Birkhoff average of the rotation `z ↦ z − θ` of the circle `ℝ/ℤ`
started at `x/v − n₀θ`. This rotation is uniquely ergodic
(`TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`, with
`AddCircle.denseRange_zsmul_coe_iff` since `θ` is irrational), with the uniform probability as
invariant law, so for continuous 1-periodic `φ₋ ≤ φ ≤ φ₊` with `∫₀¹ (φ₊ − φ₋) < ε` the averages
of `φ±` over `B` steps tend to `∫₀¹ φ±` uniformly in the starting point
(`TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`). Each block sum is therefore
`B (h/v + O(ε) + o(1))`; with the last, shorter block, of contribution `O(η)`, the middle part
tends to `h C(δ)` up to `O(ε + η)` plus that modulus of continuity; let `ε` and `η` tend to `0`.
In both cases the argument of §4.1 (e) gives `x F̄(x) U([x, x + h]) → h Λ` for every `h > 0`, with
`Λ = lim_{δ→0} C(δ)` independent of `h`. For the constant, cover `(y₀, x]` by consecutive windows
of length `h`: from above by closed windows, from below by the half-open windows
`(y, y + h] ⊇ [y + h′, y + h]` with `h′ ↓ 0`; as in §4.1 (f) this gives
`U([0, x]) F̄(x) → Λ/α`, and §1.3 gives `Λ = sin(πα)/π`.

### 4.3 The local arcsine law

Prove `tendsto_mul_measureReal_lastRenewal_eq`: under the hypotheses of §4.1, with `F` the law of
independent gaps, for every `ε > 0`,
`n P(G_(nh) = kh) − (sin(πα)/π) (k/n)^(α−1) (1 − k/n)^(−α) → 0` uniformly over the integers `k` with
`εn ≤ k ≤ (1 − ε)n`. (Proved here.)

*Needs:* §§2.1, 4.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1.

**Checks.**
- The Sibuya law at `α = 3/4`, `n = 4000`, `k = 2000`: `n P(G_n = k) = 0.450116`, against the
  limit `2 sin(3π/4)/π = 0.450158`.

*Route.* By §2.1, `P(G_(nh) = kh) = U({kh}) F̄((n − k)h)`, so
`n P(G_(nh) = kh) = [k U({kh}) F̄(kh)] (n/k) F̄((n − k)h)/F̄(kh)`. The first factor tends to
`sin(πα)/π` by §4.1, uniformly since `k ≥ εn → ∞`. The ratio is `F̄(kh ρ)/F̄(kh)` with
`ρ = (n − k)/k ∈ [ε/(1 − ε), (1 − ε)/ε]`, which tends to `ρ^(−α)` uniformly by the uniform
convergence theorem (InfinitelyDivisibleLawsAndTriangularArrays §6.1). With `σ = k/n` the product
is `(sin(πα)/π) σ^(−1) ((1 − σ)/σ)^(−α) = (sin(πα)/π) σ^(α−1) (1 − σ)^(−α)`.

### Dependencies

§§4.1 and 4.2 use §§1.2, 1.3, 3.2, InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 and
StableLocalLimitTheorems §§1.1, 1.4, 2.1, 4.1, with its §3.1 for 4.2; §4.3 uses §§2.1, 4.1 and
InfinitelyDivisibleLawsAndTriangularArrays §6.1.

## Scope and ownership

**Owned here.** The Abelian estimate (1.1); the stable limit of the sums with a quantile norming
and its existence (1.2); the integrated renewal theorem (1.3); the Dynkin–Lamperti theorem (2.2)
and the generalized arcsine law (2.3); the local large deviation bound (3.1) and the negligibility
of small indices (3.2); the strong renewal theorems (4.1, 4.2) and the local arcsine law (4.3).
The definition `tailFn` is new; the copy of `IsRegularlyVarying` is owned by
InfinitelyDivisibleLawsAndTriangularArrays §6.1. The joint decomposition at the last renewal
(2.1) is a consequence of Tau Ceti and not a target; it is proved in `Suggested.lean`.

**Used here, owned elsewhere.** InfinitelyDivisibleLawsAndTriangularArrays owns regular variation,
the uniform convergence theorem and Karamata's theorems (§§6.1, 6.2, 6.4); its Examples of Layer 6
record the Abelian estimate and the integrated renewal theorem, and its §7.4 the normings of
domains of attraction, in prose, which 1.1, 1.3 and 1.2 state here as targets with routes from its
named theorems.
StableLocalLimitTheorems owns Potter's bounds (§1.4), the local limit theorems in stable domains
(§§2.1, 3.1) and the uniform bound (§4.1), and lists the strong renewal theorem as not treated
there. Tau Ceti owns the renewal measure, the renewal process, its excess and the identity
`TauCeti.Probability.measureReal_lt_renewalExcess`, from which 2.1 derives the joint law of the
last renewal and the excess; it owns the stable laws and the uniqueness of Laplace transforms used
in 1.2; it also proves that the renewal measure of a law of infinite mean has
vanishing mass on windows of fixed length, which 4.1 and 4.2 refine, and the unique ergodicity of
irrational rotations used in 4.2.

**Boundaries.** MarkovChainsAndRenewal owns the renewal theorems with finite mean (Blackwell's
theorem, the key renewal theorem, the limiting excess); nothing passes between it and this
roadmap. StablePopulationTheory has a renewal sequence `renewalSeq` and its renewal theorem with
infinite mean (the limit `0`); this roadmap works with Tau Ceti's renewal measure instead.

**Not treated here.** The strong renewal theorem for `α ≤ 1/2`, where Caravenna–Doney's
condition on `F` is necessary and sufficient, and their counterexamples; random walks with
a negative part and the strong renewal theorem for Lévy processes (Caravenna–Doney, Theorems 1.12
and 1.18); the local large deviation bounds under a truncation `Mₙ ≤ γx` with `γ < 1`
(Caravenna–Doney, (1.4)–(1.5)); the converse of the Dynkin–Lamperti theorem.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, Apache-2.0, commit
`6fbdced1b`), `PaperLib/Probability/Renewal/HeavyTail/Basic.lean`, defines the constants
`ProbabilityTheory.dynkinLampertiConst` `= 1/(Γ(α) Γ(1 − α))` and
`ProbabilityTheory.ericksonRenewalConst`, proves `ericksonRenewalConst_eq_sin_div` and the
Beta-integral identities of the generalized arcsine density, and proves that the Erickson constant
cannot normalize a limit law of the excess
(`not_forall_tendsto_measureReal_renewalExcess_div_ericksonRenewalConst`); it states none of the
limit theorems of this roadmap. Its `HasRegularlyVaryingRightTail` is a different predicate (a law
on `ℝ` with a named slowly varying factor); this roadmap uses the definition of
InfinitelyDivisibleLawsAndTriangularArrays §6.1.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.betaMeasure` (`Mathlib/Probability/Distributions/Beta.lean`), and
  `ProbabilityTheory.beta α β = Γ(α) Γ(β)/Γ(α + β)` there: the Beta law of 2.3.
- `Real.Gamma_mul_Gamma_one_sub` (`Mathlib/Analysis/SpecialFunctions/Gamma/Beta.lean`):
  `Γ(s) Γ(1 − s) = π/sin(πs)`, for the constants of 2.2, 2.3, 4.1, 4.2.
- `ProbabilityTheory.iIndepFun_infinitePi` (`Mathlib/Probability/Independence/InfinitePi.lean`): an
  independent sequence with law `F` on `Measure.infinitePi`, in 3.1, 4.1, 4.2.
- `TendstoInDistribution` (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`), in 1.2.
- `AddCircle.denseRange_zsmul_coe_iff` (`Mathlib/Topology/Instances/AddCircle/DenseSubgroup.lean`):
  the integer multiples of `a` are dense in `ℝ/pℤ` iff `a/p` is irrational, in 4.2.

### From Tau Ceti

- `MeasureTheory.Measure.renewalMeasure`, `MeasureTheory.Measure.renewalMeasure_apply`,
  `MeasureTheory.Measure.convolutionPower` (`TauCeti/Probability/Renewal/Measure.lean`,
  `TauCeti/MeasureTheory/Group/Convolution/Power.lean`), and
  `MeasureTheory.Measure.renewalMeasure_Iic_lt_top` (for `F({0}) < 1`).
- `MeasureTheory.Measure.map_renewalMeasure` (Measure.lean), for a measurable additive map, and
  `MeasureTheory.Measure.renewalMeasure_cond_compl_zero` (`Renewal/PositiveIncrements.lean`), for
  `F({0}) < 1`.
- `MeasureTheory.Measure.IsLatticeSpan` and `MeasureTheory.Measure.IsLattice`
  (`Renewal/Lattice/Basic.lean`), and
  `MeasureTheory.Measure.IsLatticeSpan.isGreatest_iff_setGcd_map_floor_div_cond_eq_one`
  (`Renewal/Lattice/Gap.lean`).
- `TauCeti.Probability.arrival`, `TauCeti.Probability.renewalCountNat`,
  `TauCeti.Probability.renewalExcess` (`Renewal/Basic.lean`, `Count.lean`, `Excess/Basic.lean`);
  `TauCeti.Probability.hasLaw_arrival` (independent identically distributed gaps);
  `TauCeti.Probability.lt_renewalExcess_iff` and
  `TauCeti.Probability.renewalCountNat_eq_and_lt_renewalExcess_iff` (on a path with `Sₙ → ∞`),
  `TauCeti.Probability.renewalCountNat_eq_zero_of_not_tendsto` (on the other paths) and
  `TauCeti.Probability.measureReal_lt_renewalExcess` (independent identically distributed gaps):
  in 2.1.
- `TauCeti.laplaceTransform` (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`)
  and `TauCeti.laplaceTransform_conv` (`Laplace/Convolution.lean`, s-finite measures).
- `TauCeti.Probability.stableMeasure` (`TauCeti/Probability/Distributions/Stable/Basic.lean`),
  `TauCeti.Probability.mgf_id_stableMeasure_of_ne_one` (`Stable/Laplace.lean`; `0 < α ≤ 2`,
  `α ≠ 1`, `|β| = 1`, `β t ≤ 0`), `TauCeti.Probability.support_stableMeasure_one_of_lt_one`
  (`Stable/Support.lean`; `0 < α < 1`, `s > 0`) and
  `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq` (`Laplace/Representation.lean`; finite
  measures on `ℝ≥0`): the identification of the limit law in 1.2.
- `MeasureTheory.Measure.charFunDensity` and `MeasureTheory.Measure.continuous_charFunDensity`
  (`TauCeti/Analysis/Bochner/CharFun/Inversion.lean`), every measure.
- `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`
  (`TauCeti/Dynamics/Ergodic/RotationUniquelyErgodic.lean`), for a compact metrizable additive group
  and an element with dense integer multiples, and
  `TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`
  (`TauCeti/Dynamics/Ergodic/UniquelyErgodic.lean`), for a continuous uniquely ergodic map of a
  compact metrizable space, an invariant probability and a continuous function: in 4.2.
- `MeasureTheory.ProbabilityMeasure.tendsto_iff_forall_continuousAt_tendsto_cdf`
  (`TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Cdf.lean`), countably generated filters.

### From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

- §6.1: `IsRegularlyVarying` (copied verbatim) and `IsRegularlyVarying.tendstoUniformlyOn`, for
  measurable regularly varying functions, on `[a, b]` with `a > 0`.
- §6.2: `IsRegularlyVarying.integral`, for `V ≥ 0` regularly varying with index `ρ ≥ −1` and
  integrable on every `(0, x]`.
- §6.4: `laplaceTransform_eq_mul_integral_massFunction` (`t > 0`, integrable kernel),
  `tendsto_massFunction_of_tendsto_laplaceTransform` (kernels integrable at every positive
  parameter, transforms converging on `(0, ∞)`), and `tendsto_laplaceTransform_div_iff` (`ρ ≥ 0`,
  `L` slowly varying, kernel integrable at every positive parameter).

### From TauCetiRoadmap.StableLocalLimitTheorems

- §1.4 `potter_bound`, for measurable regularly varying functions.
- §1.1 `HasMaximalSpan`, the lattice condition of §2.1.
- §2.1 `localLimit_stable_lattice` and §3.1 `localLimit_stable_nonlattice`, for independent
  identically distributed summands with (DA) and a limit that is not a point mass, integer valued
  with the maximal span of its §1.1, resp. real valued and carried by no coset `x₀ + vℤ`.
- §4.1 `exists_mul_measureReal_Icc_le`, under (DA) with a limit that is not a point mass.

## References

- [CD] F. Caravenna and R. Doney, *Local large deviations and the strong renewal theorem*,
  Electron. J. Probab. 24 (2019); arXiv:1612.07635v3, https://arxiv.org/abs/1612.07635v3.
  Theorem 1.1 and (1.6), p. 2; (1.9) and (SRT), p. 3; Theorem 1.4, p. 4; §3, pp. 10–12; §4.1 and
  Remark 4.1, p. 13.
- [Chi] Z. Chi, *Strong renewal theorems with infinite mean beyond local large deviations*, Ann.
  Appl. Probab. 25 (2015), 1513–1539; arXiv:1505.07622v1, https://arxiv.org/abs/1505.07622v1.
  Lemma 3.4, p. 14, and its proof, pp. 16–18.
- [Bas] B. Basrak, *Limits of renewal processes and Pitman–Yor distribution*, arXiv:1504.03897v1,
  https://arxiv.org/abs/1504.03897v1. Theorem 1.1, p. 2.
- A. Garsia and J. Lamperti, *A discrete renewal theorem with infinite mean*, Comment. Math. Helv.
  37 (1962), 221–234 (cited through [CD]).
- K. B. Erickson, *Strong renewal theorems with infinite mean*, Trans. Amer. Math. Soc. 151
  (1970), 263–291 (cited through [CD]).
- N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular variation*, Cambridge University Press,
  1989 (cited through [Bas]).
- S. I. Resnick, *Heavy-Tail Phenomena: Probabilistic and Statistical Modeling*, Springer, 2007,
  (7.64)–(7.65), p. 246 (InfinitelyDivisibleLawsAndTriangularArrays cites (7.65)).
