# Roadmap: the strong renewal theorem below one half

**Summary.** Let `F` be a probability law on `[0, ∞)` whose tail `F̄(x) = F((x, ∞))` is regularly
varying with index `−α`, `0 < α < 1`, and let `U = δ₀ + F + F ∗ F + ⋯` be its renewal measure.
Take `h` to be the greatest lattice span of `F` when `F` is carried by some `hℕ`, and any `h > 0`
otherwise. The *strong renewal theorem* is the local statement
`x F̄(x) U((x − h, x]) → h sin(πα)/π` as `x → ∞`. For `α > 1/2` it holds for every such `F`; for
`α ≤ 1/2` it can fail, because the first few convolution powers may put too much mass near `x`.
After Caravenna and Doney:

- *The criterion.* For every `0 < α < 1`, the strong renewal theorem holds if and only if
  `lim_{δ→0} limsup_{x→∞} x F̄(x) ∫_{1 ≤ z ≤ δx} F(x − dz) / (z F̄(z)²) = 0`.
- *The truncated local bound.* For independent gaps with law `F`, a norming `aₙ` with
  `n F̄(aₙ) → 1`, and `0 < γ < 1`, the probability that the `n`-th sum lies in `[x, x + w]` while
  every gap is at most `γx` is at most `C (n F̄(x))^k / aₙ`, with `k` the least integer `≥ 1/γ`.
- *Explicit conditions.* For `α ≤ 1/2`: a bound `F((x − y, x]) ≤ C (y/x)^γ F̄(x)` on
  `1 ≤ y ≤ x/2` with some `γ > 1 − 2α` suffices, and the theorem forces such a bound for every
  `γ < 1 − 2α`; at `α = 1/2`, `F̄(x) √x ≤ C F̄(s) √s` for `1 ≤ s ≤ x` suffices.
- *Counterexamples.* For `α < 1/2` and each nondecreasing `ζ(x) → ∞`, there is a law `F` with
  `F̄` regularly varying with index `−α` and `F((x − h, x]) = O(ζ(x) F̄(x)/x)` for every `h > 0`,
  for which the strong renewal theorem fails; at `α = 1/2` the condition of the previous bullet
  cannot be dropped.

The roadmap builds on RenewalTheoryInInfiniteMean (the stable limit of the sums, the untruncated
local bound, the theorem for `α > 1/2`), on Igor Kortchemski's StableLocalLimitTheorems (local
limit theorems, uniform bound, Potter bounds) and on InfinitelyDivisibleLawsAndTriangularArrays
(regular variation, Karamata's theorem).

## How to read the build

Layer 1 proves the Fuk–Nagaev inequality for nonnegative gaps and the truncated local bound.
Layer 2 computes the contribution of the indices `n` of the order of `1/F̄(x)` and reduces the
strong renewal theorem, for every `α`, to the negligibility of the small indices. Layer 3 bounds
the small indices with and without one large gap. Layer 4 proves the criterion. Layer 5 derives
the explicit conditions, Layer 6 the counterexamples. All fifteen numbered results are `sorry`
targets of `Suggested.lean`; none is proved there.

## Conventions

- **Gap law.** `F` is a probability measure on `ℝ≥0`; its tail `tailFn F` is `x ↦ F((x, ∞))` on
  the real line, a copy of the definition of RenewalTheoryInInfiniteMean (Conventions).
  `F` may have an atom at `0`.
- **Regular variation** is that of InfinitelyDivisibleLawsAndTriangularArrays §6.1, copied as
  `IsRegularlyVarying`: `V` is eventually positive and `V(tx)/V(t) → x^ρ` for every `x > 0`. The
  standing hypothesis is that `F̄` is regularly varying with index `−α`, `0 < α < 1`. Then
  `F̄(x) > 0` for every `x` (it is eventually positive and nonincreasing), and `F̄` is measurable.
  This excludes laws of bounded support and point masses.
- **The norming function** is `A = 1/F̄`: it is `≥ 1`, nondecreasing, right-continuous and
  regularly varying with index `α`. We write `N(y) = ⌊A(y)⌋` and, for `x ≥ 1`,
  `b_k(x) = A(x)^k/x = 1/(x F̄(x)^k)`.
- **Renewal measure and sums.** `U` is Tau Ceti's `MeasureTheory.Measure.renewalMeasure F`, the
  sum of the convolution powers `F^{∗n}` (`MeasureTheory.Measure.convolutionPower`), `F^{∗0} = δ₀`.
  Where the maximum of the gaps enters, the gaps are independent (`iIndepFun`) and identically
  distributed (`IdentDistrib`) `X i ≥ 0` on a probability space, with law `F = P.map (X 0)`,
  `Sₙ = X 0 + ⋯ + X (n − 1)` of law `F^{∗n}`, and `Mₙ = max_{i < n} X i`.
- **Windows.** `IsRenewalWindow F h` says that `h` is the greatest lattice span of `F` (Tau Ceti's
  `MeasureTheory.Measure.IsLatticeSpan F h`: `h > 0` and `F` is carried by `{0, h, 2h, …}`), or
  that `F` has no lattice span (`MeasureTheory.Measure.IsLattice` fails) and `h > 0`. This is
  Caravenna–Doney's convention (1.7): their "arithmetic with span `h`" is our greatest lattice
  span. A nonlattice law may still be carried by a coset `x₀ + vℤ` with `x₀/v` irrational. The
  window at `x` is `x + I = (x − h, x]`; in the lattice case, for `x ≥ 0`, it holds exactly one
  point of `hℕ`.
- **The strong renewal theorem** `HasStrongRenewal F α h` is
  `x F̄(x) U((x − h, x]) → h sin(πα)/π` as the real `x → ∞`. In the lattice case with `x = nh`
  it reads `n U({nh}) F̄(nh) → sin(πα)/π`, the form of RenewalTheoryInInfiniteMean §4.1. In the
  nonlattice case RenewalTheoryInInfiniteMean §4.2 states the limit for the windows `[x, x + h]`;
  the two forms, each required for every `h > 0`, are equivalent:
  `[x − h + η, x] ⊆ (x − h, x] ⊆ [x − h, x]` and `(x, x + h] ⊆ [x, x + h] ⊆ (x − η, x + h]` for
  `0 < η < h`, while `(x + u) F̄(x + u) ∼ x F̄(x)` for fixed `u`. The constant:
  `sin(πα)/π = 1/(Γ(α) Γ(1 − α)) = α/(Γ(1 + α) Γ(1 − α))`, Caravenna–Doney's `C` of (1.9) for
  laws on `[0, ∞)`.
- **Negligibility.** `IsAsymptoticallyNegligible F k J`, for `J(δ, x) ≥ 0`, says: for every
  `ε > 0` there is `δ₀ > 0` such that for every `δ ∈ (0, δ₀)`, eventually in `x`,
  `x F̄(x)^k J(δ, x) ≤ ε`. This is exactly `lim_{δ→0} limsup_{x→∞} J(δ, x)/b_k(x) = 0`, in that
  order (Caravenna–Doney, Definition 1.3, `k = 1`); stated with `ε` and `δ₀` it avoids the junk
  value of a `limsup` that is not bounded.
- **The quantities of the criterion**, all for `δ > 0` and real `x`:
  `smallIndexSum F h ℓ δ x = T_ℓ(δ; x) = ∑_{1 ≤ n ≤ N(δx)} n^ℓ F^{∗n}((x − h, x])`;
  `bigJumpIntegral F δ x = I₁⁺(δ; x) = ∫_{1 ≤ x − p ≤ δx} b₂(x − p) dF(p)`, with
  `b₂(z) = 1/(z F̄(z)²)`; and
  `smoothedBigJumpIntegral F δ x = Ĩ₁⁺(δ; x) = ∫_1^{δx} F((x − z, x]) b₂(z)/z dz`. The integrands
  are bounded on the domains, since `F̄(z) ≥ F̄(δx) > 0` there.
- **Normings.** A *quantile norming* is a sequence `aₙ > 0` with `n F̄(aₙ) → 1`. We use
  `qₙ = inf{y ≥ 0 : F̄(y) ≤ 1/n}` (attained, as `F̄` is right-continuous and tends to `0`) and
  `aₙ = max(qₙ, 1)`, `a₀ = 1`. Then, for `n ≥ 1` and `y ≥ 0`, `qₙ ≤ y` if and only if
  `n ≤ A(y)`; `aₙ` is nondecreasing; and `n F̄(aₙ) → 1`: `n F̄(qₙ) ≤ 1`, while for `λ < 1`,
  `n F̄(λqₙ) > 1`, so `1 ≥ n F̄(qₙ) ≥ F̄(qₙ)/F̄(λqₙ) → λ^α`.

### Replacing a smooth norming by `A = 1/F̄`

Caravenna–Doney take a norming function that is differentiable and strictly increasing, with
`F̄ ∼ 1/A`, "without loss of generality". This roadmap uses `A = 1/F̄` throughout. The reduction
is the following, and every route below uses only these facts.

- If `F̄ ∼ 1/A'` with `A'` bounded above and away from `0` on every `[1, y]`, then `A/A'` is
  bounded above and below on `[1, ∞)`. So `b_k`, `I₁⁺`, `Ĩ₁⁺` change by bounded factors,
  negligibility is unchanged, and the strong renewal theorem is Caravenna–Doney's
  `U(x + I) ∼ C h A'(x)/x`. The cutoff of `T_ℓ` is not a bounded factor: `A'(δx) = (1 + o(1)) A(δx)`
  lies between `N(δx/2)` and `N(2δx)` for large `x`, and the monotonicity of `T_ℓ` in `δ` absorbs
  the change.
- (N1) For `1 ≤ y ≤ y'`, `{n ≥ 1 : y < aₙ ≤ y'} = {n : A(y) < n ≤ A(y')}`, by the equivalence of
  the Conventions. This replaces their `{n : z/aₙ ∈ [1/2, 1]} = [A(z), A(2z)]`.
- (N2) *Potter's bounds on `[1, ∞)`.* For `ε > 0` there is `K` with
  `K⁻¹ ρ^(α+ε) ≤ A(ρs)/A(s) ≤ K ρ^(α−ε)` whenever `0 < ρ ≤ 1` and `ρs ≥ 1`. Proof:
  StableLocalLimitTheorems §1.4 gives it when `ρs ≥ x₀`. If `ρs < x₀ ≤ s`, then
  `A(ρs) ≤ A(x₀) ≤ K A(s)(x₀/s)^(α−ε)` with `x₀/s ≤ x₀ρ`, and
  `A(s) ≤ K A(x₀)(s/x₀)^(α+ε) ≤ K A(x₀) ρ^(−α−ε)` with `A(ρs) ≥ 1`. If `s < x₀`, both values lie
  in `[1, A(x₀)]` and `ρ > 1/x₀`.
- (N3) For `y ≥ 1`, `N = N(y)` satisfies `A(y)/2 ≤ N ≤ A(y)` and `c y ≤ a_N ≤ y`: `F̄(y) ≤ 1/N`
  gives `q_N ≤ y`; for large `y` and `c = 4^(−1/α)`, `F̄(cy) > 2F̄(y) ≥ 1/N` gives `q_N > cy`; for
  bounded `y`, `a_N ≥ 1`.
- (N4) *Sums.* For real `β` there is `K` with `∑_{1 ≤ n ≤ N} n^β/aₙ ≤ K N^(β+1)/a_N` when
  `β + 1 − 1/α > 0`, and `∑_{n > N} n^β/aₙ ≤ K N^(β+1)/a_N` when `β + 1 − 1/α < 0`, for all
  `N ≥ 1`. Proof: for `n, N ≥ n₁`, `F̄(aₙ)/F̄(a_N)` lies in `[N/(4n), 4N/n]`, and Potter's bound
  for `F̄` gives `aₙ ≥ c (n/N)^(1/(α−η)) a_N` for `n ≤ N` and `aₙ ≥ c (n/N)^(1/(α+η)) a_N` for
  `n ≥ N`, with `η > 0` so small that the power sums keep the sign of `β + 1 − 1/α`; the finitely
  many indices below `n₁` add a constant, which is `≤ K N^(β+1)/a_N` because the latter is bounded
  below in the first case.
- (N5) The constant of their Lemma 6.2 is explicit: `F̄(z) = 1/A(z)` exactly.

## Layer 1: local bounds for the sums

### 1.1 The Fuk–Nagaev inequality for nonnegative gaps

Prove `measureReal_sum_ge_le_fukNagaev`: for independent identically distributed `X i ≥ 0`,
every `n`, `0 < y ≤ x` and `0 < t ≤ 1`,
`P(Sₙ ≥ x, Mₙ ≤ y) ≤ e^(x/y) (n m/(x y^(t−1)))^(x/y)` with `m = E[X^t; X ≤ y]`. (Nagaev,
Theorem 1.1, cited through Caravenna–Doney, §3, Step 1, p. 11; proved here.)

- *Corollary used in 1.2.* If `F̄` is regularly varying with index `−α` and `α < t ≤ 1`, then
  `m ≤ K y^t F̄(y)` for all `y > 0` (layer-cake formula and Karamata's theorem,
  InfinitelyDivisibleLawsAndTriangularArrays §6.2, for `z^(t−1) F̄(z)`, of index `t − 1 − α > −1`),
  so for `0 < γ ≤ 1` and `x > 0`, `P(Sₙ ≥ x, Mₙ ≤ γx) ≤ e^(1/γ) (K_γ n F̄(x))^(1/γ)`.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2; Mathlib
`ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `ProbabilityTheory.iIndepFun.mgf_sum₀`.

**Checks.**
- At `n = 1`, `t = 1`, `X ≡ x = y`: the left side is `1`, the right side `e`.
- Degenerate cases: if `n = 0` or `m = 0`, both sides vanish: the sum is `0 < x`, resp. every
  gap is `0` or above `y`, and `0^(x/y) = 0`.

*Route.* Let `X̃ = X 1{X ≤ y}`; the event lies in `{S̃ₙ ≥ x}`. For `λ ≥ 0` and `0 ≤ u ≤ y`,
convexity gives `e^(λu) − 1 ≤ (u/y)(e^(λy) − 1) ≤ (u/y)^t (e^(λy) − 1)`, since `u/y ≤ 1` and
`t ≤ 1`. Hence `E e^(λX̃) ≤ exp((e^(λy) − 1) m/y^t)`, and the exponential Markov inequality with
independence gives the bound `exp(−λx + n m (e^(λy) − 1)/y^t)`. When `n m > 0`, take
`λ = y⁻¹ log(1 + x y^(t−1)/(n m))`: the bound becomes
`e^(x/y) (1 + x y^(t−1)/(n m))^(−x/y) ≤ e^(x/y) (n m/(x y^(t−1)))^(x/y)`.

### 1.2 The truncated local large deviation bound

Prove `exists_measureReal_sum_mem_Icc_max_le`: let the gaps be independent with law `F`, `F̄`
regularly varying with index `−α`, `0 < α < 1`, and `aₙ` a quantile norming. For `0 < γ < 1` and
`w ≥ 0` there is `C` with `P(Sₙ ∈ [x, x + w], Mₙ ≤ γx) ≤ C (n F̄(x))^k/aₙ` for all `n ≥ 1` and
`x ≥ 0`, where `k = ⌈1/γ⌉ ≥ 2`. (Caravenna–Doney, Theorem 1.1, (1.4)–(1.5), p. 2, for windows
`J ⊆ [0, w]`; proof §3, Steps 2–4, pp. 11–12. The case `γ ≥ 1`, `k = 1`, is
RenewalTheoryInInfiniteMean §3.1.)

*Needs:* §1.1; RenewalTheoryInInfiniteMean §§1.2, 3.1; StableLocalLimitTheorems §4.1;
InfinitelyDivisibleLawsAndTriangularArrays §6.1.

**Checks.**
- Negative control for `n ≥ 1`: at `n = 0`, `x = 0` the left side is `1` and the right side `0`.
- At `γ = 1/2` the exponent is `2`; at `γ = 0.45` it is `3`.

*Route.* By RenewalTheoryInInfiniteMean §1.2 the sums satisfy (DA) of StableLocalLimitTheorems
with norming `aₙ`, no centering, and a limit `ν` with Laplace transform `exp(−Γ(1 − α)λ^α)`;
`ν` is not a point mass, since `e^(−λm)` would force `2^α = 2` at `λ = 1, 2`. So
StableLocalLimitTheorems §4.1 gives `P(Sₙ ∈ [y, y + w']) ≤ C₁/aₙ` for all `n`, `y`. The ratio fact
of RenewalTheoryInInfiniteMean §1.2 gives `a(⌊n/2⌋), a(n − 1) ≥ c aₙ` for `n ≥ 1`. For `x ≤ x₀` the
bound follows from `C₁/aₙ` and `n F̄(x) ≥ F̄(x₀)`; let `x` be large.
(a) *Half-maximum bound:* `P(Sₙ ∈ x + J, Mₙ ≤ γx/2) ≤ K (n F̄(x))^(1/γ)/aₙ` for every
`0 < γ ≤ 1`. On `{Sₙ ∈ x + J}`, `Sₙ ≥ x`. Either `S_m ≥ x/2`, `m = ⌊n/2⌋`, or `S_m < x/2`;
reversing the order of the gaps maps the latter to `Sₙ − S_(m′) < x/2`, `m′ = ⌈n/2⌉`, which forces
`S_(m′) > x/2`. For `j ∈ {m, m′}`, conditioning on the first `j` gaps bounds
`P(Sₙ ∈ x + J, S_j ≥ x/2, Mₙ ≤ γx/2)` by `P(S_j ≥ x/2, M_j ≤ γ(x/2)) · sup_y P(S_(n−j) ∈ y + J)`,
which is at most `e^(1/γ)(K j F̄(x/2))^(1/γ) C₁/a(n − j)` by §1.1. This covers even and odd `n`
alike: for odd `n` the two terms differ (`n − j ∈ {m′, m}`), and for `n = 1` the term `j = 0`
vanishes. Finally `j F̄(x/2) ≤ K′ n F̄(x)` and `a(n − j) ≥ c aₙ`.
(b) *Induction on `k`.* For `k = 1` (`γ ≥ 1`) the bound is RenewalTheoryInInfiniteMean §3.1. Let
it hold for `γ′ ∈ [1/k, 1/(k − 1))` and let `γ ∈ [1/(k + 1), 1/k)`, `ε = 1/(2(k + 1))`. By (a)
with `2ε`, `{Mₙ ≤ εx}` contributes `K (n F̄(x))^(k+1)/aₙ`. On `{εx < Mₙ ≤ γx}`, by
exchangeability the probability is at most
`n F̄(εx) sup_{z ≥ (1−γ)x} P(S_(n−1) ∈ z + J, M_(n−1) ≤ γx)`. For `z ≥ (1 − γ)x`,
`γx ≤ γ′z` with `γ′ = γ/(1 − γ) ∈ [1/k, 1/(k − 1))`, so the induction hypothesis bounds the
supremum by `K (n F̄((1 − γ)x))^k/a(n − 1)` when `n ≥ 2`; for `n = 1` the event is empty, since
`S₁ = X 0 ≥ x > γx`. Regular variation turns the product into `K′ (n F̄(x))^(k+1)/aₙ`.

### Dependencies

§1.1 uses InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 and Mathlib's exponential Markov
inequality; §1.2 uses §1.1, RenewalTheoryInInfiniteMean §§1.2, 3.1, StableLocalLimitTheorems §4.1
and InfinitelyDivisibleLawsAndTriangularArrays §6.1.

## Layer 2: the strong renewal theorem and the small indices

### 2.1 The middle range

Prove `exists_tendsto_middle_sum`: if `F̄` is regularly varying with index `−α`, `0 < α < 1`, and
`IsRenewalWindow F h`, there is a function `C` with `C(δ) → sin(πα)/π` as `δ ↓ 0` such that for
every `0 < δ < 1`,
`x F̄(x) ∑_{N(δx) < n ≤ N(x/δ)} F^{∗n}((x − h, x]) → h C(δ)`. (Caravenna–Doney, Remark 4.1,
p. 13, a sketch citing Chi, Lemma 3.4; proved here.)

- `C(δ) = α ∫_δ^(1/δ) z^(−α) g(z) dz`, with `g` the continuous density of the law `ν` of
  RenewalTheoryInInfiniteMean §1.2; it depends on `α` only.
- RenewalTheoryInInfiniteMean proves this limit inside the routes of its §§4.1–4.2 for
  `α > 1/2`; it is stated here, for every `α`, as a target.

*Needs:* RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.1, 1.2, 2.1, 3.1;
InfinitelyDivisibleLawsAndTriangularArrays §6.1; Tau Ceti
`MeasureTheory.Measure.IsLatticeSpan.isGreatest_iff_setGcd_map_floor_div_cond_eq_one`,
`MeasureTheory.Measure.continuous_charFunDensity`,
`MeasureTheory.Measure.eq_withDensity_charFunDensity`,
`TauCeti.Probability.integrable_charFun_stableMeasure`,
`TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`,
`TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`; Mathlib
`AddCircle.denseRange_zsmul_coe_iff`, `ProbabilityTheory.iIndepFun_infinitePi`,
`Real.Gamma_eq_integral`, `Real.Gamma_mul_Gamma_one_sub`,
`MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`.

**Checks.**
- At `α = 1/2`, `ν` has density `g(z) = z^(−3/2) e^(−π/(4z))/2` (its Laplace transform is
  `exp(−√(πλ))`), and `C(δ) = (e^(−πδ/4) − e^(−π/(4δ)))/π`: `C(1/2) = 0.14876`,
  `C(1/100) = 0.31582`, tending to `1/π = 0.31831`.
- Negative control for the window convention: the greatest span matters. For the image of a law
  on `ℕ` of span `1` under `k ↦ 2k`, the window `(x − 1, x]` at odd integers `x` has mass `0`,
  and no limit `C(δ)` can hold with `h = 1`.

*Route.* (a) *Normings.* Let `aₙ` be the norming of the Conventions and `θₙ = n F̄(x)`; on the
range, `θₙ` lies in `[δ^α, δ^(−α)]` up to `o(1)`. Uniformly there, `aₙ/x − θₙ^(1/α) → 0`: by the
uniform convergence theorem (InfinitelyDivisibleLawsAndTriangularArrays §6.1),
`F̄(ux)/F̄(x) = u^(−α) + o(1)` uniformly for `u` in compact subsets of `(0, ∞)`, while
`F̄(ux) > F̄(x)/θₙ` for `u < qₙ/x` and `F̄(ux) ≤ F̄(x)/θₙ` for `u ≥ qₙ/x`.
(b) *The density.* By StableLocalLimitTheorems §1.2, `ν` is a stable law of positive scale, so
its characteristic function is integrable (`TauCeti.Probability.integrable_charFun_stableMeasure`)
and `ν` has the continuous density `g = charFunDensity ν`
(`MeasureTheory.Measure.eq_withDensity_charFunDensity`). As a limit of laws on `[0, ∞)`, `ν` is
carried by `[0, ∞)` (portmanteau on a closed set), and `ν({0}) = 0`.
(c) *Local limit theorems.* Build the gaps on `Measure.infinitePi`. Three cases.
(i) `h` is the greatest lattice span; scale to `h = 1`. The gcd of the positive support is `1`
(`isGreatest_iff_setGcd_map_floor_div_cond_eq_one`). The differences of support points generate
`dℤ`, `F` is carried by `c + dℤ` with `d` maximal, which is `HasMaximalSpan c d` of
StableLocalLimitTheorems §1.1, and `gcd(c, d) = 1`. The window holds the one integer `k = ⌊x⌋`,
and `P(Sₙ = k) = 0` unless `n ≡ r(k) (mod d)`. StableLocalLimitTheorems §2.1 gives
`(aₙ/d) P(Sₙ = k) − g(k/aₙ) → 0` uniformly.
(ii) `F` is carried by no coset `x₀ + vℤ`: StableLocalLimitTheorems §3.1 for the windows
`[x − h + η′, x]` and `[x − h, x]` gives `aₙ P(Sₙ ∈ (x − h, x]) − h g(x/aₙ) → 0` uniformly.
(iii) `F` is nonlattice and carried by `x₀ + vℤ`, `v` maximal. Then `θ = x₀/v` is irrational
(otherwise `F` is carried by `(v/q)ℕ`). The integer gaps `(X i − x₀)/v` have maximal span `1`,
their sums satisfy (DA) with norming `aₙ/v` and centering `−nθ`, and §2.1 gives
`(aₙ/v) P(Sₙ = nx₀ + vj) − g((nx₀ + vj)/aₙ) → 0` uniformly in `j`. The window holds
`φ(x/v − nθ)` points of `nx₀ + vℤ`, where `φ(w) = ⌊w⌋ − ⌊w − h/v⌋` is `1`-periodic with
`∫₀¹ φ = h/v`.
(d) *Riemann sums.* With `x/aₙ = θₙ^(−1/α) + o(1)` and `g` uniformly continuous on compacts,
`x F̄(x) F^{∗n}((x − h, x]) = F̄(x) wₙ ψ(θₙ) + o(F̄(x))`, where `ψ(θ) = θ^(−1/α) g(θ^(−1/α))` and
`wₙ` is `d 1{n ≡ r(k)}`, `h`, or `v φ(x/v − nθ)`; the errors add up to `o(1)` by (N3). In case
(i) the sum is a Riemann sum of mesh `d F̄(x)` over one residue class, in case (ii) of mesh `F̄(x)`.
In case (iii) cut the range into blocks of `B = ⌈η/F̄(x)⌉` consecutive indices: `ψ` varies by at
most its modulus of continuity at `η + o(1)` on a block, and the block sum of `φ(x/v − nθ)` is
`B` times a Birkhoff average of the rotation by `−θ` of `ℝ/ℤ`, which is uniquely ergodic
(`TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`, `AddCircle.denseRange_zsmul_coe_iff`);
squeezing `φ` between continuous `φ₋ ≤ φ ≤ φ₊` with `∫₀¹ (φ₊ − φ₋) < ε`, the averages tend to
`h/v` up to `ε`, uniformly in the starting point
(`TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`). In all cases the limit is
`h ∫_(δ^α)^(δ^(−α)) ψ = h C(δ)`, by the substitution `θ = z^(−α)`.
(e) *The constant.* By monotone convergence `C(δ) → α ∫₀^∞ z^(−α) g = α E_ν[Y^(−α)]`. With
`y^(−α) = Γ(α)⁻¹ ∫₀^∞ λ^(α−1) e^(−λy) dλ` for `y > 0` (`Real.Gamma_eq_integral`) and Tonelli,
`E_ν[Y^(−α)] = Γ(α)⁻¹ ∫₀^∞ λ^(α−1) exp(−Γ(1 − α)λ^α) dλ = 1/(α Γ(α) Γ(1 − α))`, so the limit is
`1/(Γ(α) Γ(1 − α)) = sin(πα)/π` (`Real.Gamma_mul_Gamma_one_sub`).

### 2.2 The reformulation

Prove `hasStrongRenewal_iff_isAsymptoticallyNegligible_smallIndexSum`: if `F̄` is regularly
varying with index `−α`, `0 < α < 1`, and `IsRenewalWindow F h`, the strong renewal theorem holds
if and only if `T₀` is asymptotically negligible. (Caravenna–Doney, (4.1) and Remark 4.1, p. 13,
where it is recalled as known; proved here.)

- RenewalTheoryInInfiniteMean §3.2 proves the negligibility of `T₀` for `α > 1/2`, and its §§4.1,
  4.2 the theorem there; what is new here is the equivalence for every `α`, without that
  restriction.

*Needs:* §2.1; RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.4, 4.1; Tau Ceti
`MeasureTheory.Measure.renewalMeasure_apply`.

**Checks.**
- The Sibuya law of parameter `α` (generating function `1 − (1 − z)^α`, greatest span `1`) has
  `U({n}) = Γ(n + α)/(Γ(α) n!)` and `F̄(n) = Γ(n + 1 − α)/(Γ(1 − α) n!)`, and
  `n U({n}) F̄(n)` equals `3/16`, `105/512` at `n = 1, 2` and `0.2250787` at `n = 10⁵` for
  `α = 1/4`, against `sin(π/4)/π = 0.2250791`; and `1/4`, `9/32`, `0.3183091` for `α = 1/2`,
  against `1/π = 0.3183099`.

*Route.* For `x ≥ h` the index `n = 0` does not charge the window, and
`U((x − h, x]) = T₀(δ; x) + M(δ; x) + L(δ; x)` over `1 ≤ n ≤ N(δx)`, the middle range of §2.1,
and `n > N(x/δ)`. By StableLocalLimitTheorems §4.1 (with (DA) as in §1.2) and (N4) with `β = 0`,
`L ≤ C₁ K N(x/δ)/a(N(x/δ))`, and (N3) gives `x F̄(x) L ≤ K′ δ^(1−α)` for large `x`. If `T₀` is
negligible, then `|x F̄(x) U − h sin(πα)/π|` has limit superior at most
`ε + K′δ^(1−α) + h |C(δ) − sin(πα)/π|` for every `δ < δ₀(ε)`, by §2.1. Conversely, since `L ≥ 0`,
`x F̄(x) T₀ ≤ x F̄(x) U − x F̄(x) M → h (sin(πα)/π − C(δ))`, which is below `ε` for all small `δ`.

### Dependencies

§2.1 uses RenewalTheoryInInfiniteMean §1.2, StableLocalLimitTheorems §§1.1, 1.2, 2.1, 3.1 and
InfinitelyDivisibleLawsAndTriangularArrays §6.1; §2.2 uses §2.1, RenewalTheoryInInfiniteMean §1.2
and StableLocalLimitTheorems §§1.4, 4.1.

## Layer 3: big and small maxima at small indices

### 3.1 Big jumps

Prove `exists_sum_bigJump_le`: if `F̄` is regularly varying with index `−α`, `0 < α < 1`, and the
gaps are independent with law `F`, there is `η > 0` such that for `0 < γ < 1` and every integer
`ℓ ≥ κ_α = ⌊1/α⌋ − 1` there is `C` with
`∑_{1 ≤ n ≤ N(δx)} n^ℓ P(Sₙ ∈ (zₙ − h, zₙ], Mₙ > γx) ≤ C δ^η b_(ℓ+1)(x)` for all `0 < δ ≤ 1`,
all `x` with `δx ≥ 1`, and all real sequences `zₙ`. (Caravenna–Doney, Lemma 4.2, pp. 13–14.)

*Needs:* RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.4, 4.1.

**Checks.**
- Negative control for `δx ≥ 1`: with `A = 1/F̄ ≥ 1`, `N(δx) ≥ 1` for every `δ`, so at fixed `x`
  the term `n = 1`, `sup_z F((z − h, z] ∩ (γx, ∞))`, does not tend to `0` with `δ`, while the
  right side does. Caravenna–Doney's normalization `A(1) = 1` makes the sum empty for `δx < 1`.
- `κ_α = 1` for `1/3 < α ≤ 1/2` and `κ_α = 0` for `α > 1/2`; `η = (α(κ_α + 2))^(1/2) − 1` is
  `0.2247` at `α = 1/2` and `0.0607` at `α = 0.375`.

*Route.* Conditioning on the gap that exceeds `γx`, exchangeability and
StableLocalLimitTheorems §4.1 give
`P(Sₙ ∈ z + I, Mₙ > γx) ≤ n F̄(γx) sup_y P(S_(n−1) ∈ y + I) ≤ K n F̄(x)/aₙ`. By (N4) with
`β = ℓ + 1`, admissible since `ℓ + 2 > 1/α`, and (N3), the sum is at most
`K F̄(x) A(δx)^(ℓ+2)/(δx)`. Potter's bound (N2) with `ε = (1 − b)α` gives `A(δx) ≤ K δ^(bα) A(x)`,
so the sum is at most `K δ^(bα(ℓ+2)−1) b_(ℓ+1)(x) ≤ K δ^(bα(κ_α+2)−1) b_(ℓ+1)(x)`, as `δ ≤ 1`. With
`b = (α(κ_α + 2))^(−1/2)` the exponent is `η = (α(κ_α + 2))^(1/2) − 1 > 0`, because
`κ_α + 2 = ⌊1/α⌋ + 1 > 1/α`.

### 3.2 No big jump

Prove `exists_sum_noBigJump_le`: under the hypotheses of §3.1 and for `0 < γ < α/(1 − α)` there
is `θ > 0` such that for every `ℓ ≥ 0` there is `C` with
`∑_{1 ≤ n ≤ N(δx)} n^ℓ P(Sₙ ∈ (x − h, x], Mₙ ≤ γx) ≤ C δ^θ b_(ℓ+1)(x)` for all `0 < δ ≤ 1` and
all `x` with `δx ≥ 1`. (Caravenna–Doney, Lemma 4.3, p. 14.)

*Needs:* §1.2; RenewalTheoryInInfiniteMean §§1.2, 3.1; StableLocalLimitTheorems §1.4.

**Checks.**
- `α/(1 − α)` is `1` at `α = 1/2` and `1/3` at `α = 1/4`; for `α ≤ 1/2` every admissible `γ` is
  below `1`, the range of §1.2.

*Route.* Fix `γ′` with `γ < γ′ < min(1, α/(1 − α))` if `γ < 1`, and `γ′ = γ` if `γ ≥ 1`; in
both cases `γ′ < α/(1 − α)`, that is, `1/γ′ > (1 − α)/α`. For `n ≤ N(δx)`,
`n F̄(x) ≤ F̄(x)/F̄(δx) ≤ 1`. Take `x₁ ≥ h` so large that `F̄(x − h) ≤ 2F̄(x)` for `x ≥ x₁`, with
moreover `x₁ ≥ γ′h/(γ′ − γ)` if `γ < 1`, and `x₁ − h` above the threshold of
RenewalTheoryInInfiniteMean §3.1 if `γ ≥ 1`.
(a) *Each term, for `x ≥ x₁`.* If `γ < 1`, then `γ′(x − h) − γx = (γ′ − γ)x − γ′h ≥ 0`, so the
event `{Sₙ ∈ (x − h, x], Mₙ ≤ γx}` lies in `{Sₙ ∈ [x − h, x], Mₙ ≤ γ′(x − h)}`; §1.2 with `γ′`, at
the point `x − h ≥ 0` and with `w = h`, bounds its probability by
`C (n F̄(x − h))^⌈1/γ′⌉/aₙ ≤ K (n F̄(x))^(1/γ′)/aₙ`, since `n F̄(x − h) ≤ 2n F̄(x) ≤ 2` and
`⌈1/γ′⌉ ≥ 1/γ′`. Applying §1.2 at `x − h` with `γ` itself would only bound the smaller event
`{Mₙ ≤ γ(x − h)}`. Caravenna–Doney's reduction to windows in `[0, ∞)` (§3, p. 10) sets
`x′ = x + min J`, which turns the constraint into `Mₙ ≤ γ(x′ − min J)`; here the margin `γ′ > γ`
accounts for the shift. If `γ ≥ 1`, which needs `α > 1/2`, the constraint is void, since `Sₙ ≤ x`
forces `Mₙ ≤ x`, and RenewalTheoryInInfiniteMean §3.1 at `x − h` gives
`K n F̄(x)/aₙ ≤ K (n F̄(x))^(1/γ′)/aₙ`, as `1/γ′ ≤ 1`.
(b) *The sum, for `x ≥ x₁`.* By (N4) with `β = ℓ + 1/γ′`, admissible since `1/γ′ > (1 − α)/α`,
and (N3), the sum is at most `K F̄(x)^(1/γ′) A(δx)^(ℓ+1/γ′+1)/(δx)`, and (N2) bounds this by
`K δ^θ b_(ℓ+1)(x)` with `θ = (α − ε)(1/γ′ + 1) − 1`, which is positive for small `ε` because
`α(1/γ′ + 1) > α((1 − α)/α + 1) = 1`; `θ` does not depend on `ℓ`.
(c) *Bounded `x`.* If `1 ≤ δx ≤ x < x₁`, then `δ > 1/x₁`, `b_(ℓ+1)(x) ≥ 1/x > 1/x₁`, and the sum
has at most `N(x₁)` terms, each at most `N(x₁)^ℓ`; so it is at most
`N(x₁)^(ℓ+1) ≤ N(x₁)^(ℓ+1) x₁^(θ+1) δ^θ b_(ℓ+1)(x)`.

### Dependencies

§3.1 uses RenewalTheoryInInfiniteMean §1.2 and StableLocalLimitTheorems §§1.4, 4.1; §3.2 uses
§1.2, RenewalTheoryInInfiniteMean §§1.2, 3.1 and StableLocalLimitTheorems §1.4.

## Layer 4: the criterion

### 4.1 Necessity

Prove `isAsymptoticallyNegligible_bigJumpIntegral`: if `F̄` is regularly varying with index `−α`,
`0 < α < 1`, `IsRenewalWindow F h`, and `T₀` is asymptotically negligible, then so is `I₁⁺`.
(Caravenna–Doney, §5.1, pp. 15–16.)

*Needs:* §2.1; RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §§1.1, 2.1, 3.1, 4.1.

**Checks.**
- The Sibuya law satisfies the window bound of §5.2 with `γ = 1`, since `F({n}) = α F̄(n)/(n − α)`
  exactly. So `I₁⁺` is negligible for it at every `α`: for `α ≤ 1/2` the strong renewal theorem
  holds by §5.2, for `α > 1/2` by RenewalTheoryInInfiniteMean §4.1 (greatest span `1`), and §4.3
  turns it into the negligibility of `I₁⁺`; this is consistent with the Checks of §2.2.

*Route.* Let `v` be the span of the lattice that carries the sums (`d` in case (i) of §2.1, `v`
in case (iii)) or `v = h` in case (ii), and `J = (−v, 0]`.
(a) The sum `T_J` over `1 ≤ n ≤ N(δx)` with windows `x + J` is negligible: cover `x + J` by the
windows `x − jh + I`, `j < ⌈v/h⌉`, and use `N(δx) ≤ N(2δ(x − jh))` and `b₁(x − jh) ∼ b₁(x)`. In
particular `P(S_k ∈ x + W) = o(b₁(x))` for fixed `k` and every bounded window `W`.
(b) Choose `[κ₁, κ₂] ⊂ (0, ∞)`, `κ₁ < κ₂`, on which `g ≥ 2c₀ > 0` (it is continuous with mass one
on `(0, ∞)`). The local limit theorems of §2.1 (c) give `n₁` and `c₁` with
`P(Sₙ ∈ z + J) ≥ c₁/aₙ` for `n ≥ n₁` and `z/aₙ ∈ [κ₁, κ₂]`: each window of length `v` holds one
point of the lattice of `Sₙ`. StableLocalLimitTheorems §4.1 gives `P(Sₙ ∈ z + J) ≤ c₂/aₙ`; choose
`C` with `n F([C aₙ, ∞)) c₂/a(n − 1) ≤ c₁/(2aₙ)`, so that
`P(Sₙ ∈ z + J, Mₙ < C aₙ) ≥ c₁/(2aₙ)` in that range.
(c) The events "the `i`-th gap is `≥ C aₙ` and the others are below it" are disjoint, so
`P(S_(n+1) ∈ x + J) ≥ (c₁/2)(n/aₙ) ∫ F(x − dz) 1{κ₁ ≤ z/aₙ < κ₂, z ≤ x − C aₙ}`. For
`n ≤ N(δx)`, `aₙ ≤ δx` by (N3), so `C aₙ ≤ x/2` once `δ ≤ 1/(2C)`.
(d) For `z ∈ [z₂, κ₁δx]`, `κ₁ ≤ z/aₙ < κ₂` means `z/κ₂ < aₙ ≤ z/κ₁`, so (N1) gives
`{n : κ₁ ≤ z/aₙ < κ₂} = (A(z/κ₂), A(z/κ₁)]`, inside
`[n₁, N(δx)]`, and `∑ n/aₙ` over it is at least
`(A(z/κ₁) − A(z/κ₂) − 1) A(z/κ₂) κ₁/z ≥ c b₂(z)`, since `A(z/κ₁)/A(z/κ₂) → (κ₂/κ₁)^α > 1`.
Summing (c) over `n₁ ≤ n ≤ N(δx)` gives
`T_J(2δ; x) ≥ c (I₁⁺(κ₁δ; x) − sup_{[1, z₂]} b₂ · F([x − z₂, x − 1]))`, and the last mass is
`o(b₁(x))` by (a). Caravenna–Doney take `[1/2, 1]`, using the positivity of the stable density;
any interval where `g > 0` serves.

### 4.2 Sufficiency

Prove `isAsymptoticallyNegligible_smallIndexSum`: if `F̄` is regularly varying with index `−α`,
`0 < α < 1`, and `I₁⁺` is asymptotically negligible, then for every `h` and every `ℓ ≥ 0`, `T_ℓ`
is asymptotically negligible with respect to `b_(ℓ+1)`. (Caravenna–Doney, Theorem 6.1, with
Lemma 6.2 and (6.4)–(6.8), pp. 18–21.)

- The window `h` need not be admissible here.

*Needs:* §§3.1, 3.2; RenewalTheoryInInfiniteMean §1.2; StableLocalLimitTheorems §4.1.

**Checks.**
- At `ℓ = 0` the conclusion is the negligibility of `T₀`, the right side of §2.2.

*Route.* (a) *Exponential bound below the scale* (their Lemma 6.2):
`P(Sₙ ∈ z + I) ≤ (C/aₙ) e^(−n F̄(z)/2)` for `n ≥ 0`, `z ≥ 0`. For `n = 2m`,
`P(Sₙ ∈ z + I) = ∫_[0,z] P(S_m ∈ dy) P(S_m ∈ z − y + I) ≤ (C₁/a_m) P(M_m ≤ z)
= (C₁/a_m)(1 − F̄(z))^m ≤ (C₁/a_m) e^(−n F̄(z)/2)`. For odd `n = 2m + 1`, the same split into
`m` and `m + 1` gaps gives `(C₁/a(m + 1))(1 − F̄(z))^m ≤ (C₁/a(m + 1)) e^(1/2) e^(−n F̄(z)/2)`, as
`m = (n − 1)/2` and `F̄ ≤ 1`; and `a_m, a(m + 1) ≥ c aₙ`. Consequently
`sup_{z ≤ x̄} ∑ₙ n^ℓ P(Sₙ ∈ z + I) = C(x̄, ℓ) < ∞`.
(b) *Consequences of the hypothesis.* `F(x + W) = o(b₁(x))` for every bounded window `W`, since
`I₁⁺(δ; x′) ≥ inf_{[1, 1+w]} b₂ · F([x′ − 1 − w, x′ − 1])`; and `I₁⁺(1 − γ; x) = O(b₁(x))` for
fixed `γ ∈ (0, 1)`: on `δ̄x ≤ z ≤ (1 − γ)x`, `b₂(z) ≤ A(x)²/(δ̄x)` and the mass is at most
`F̄(γx − 1) ≤ K F̄(x)`.
(c) *The case `ℓ ≥ κ_α`.* Fix `γ < min(1, α/(1 − α))`; split each probability on `{Mₙ > γx}`
and `{Mₙ ≤ γx}` and apply §3.1 (with `zₙ = x`) and §3.2: `T_ℓ ≤ K(δ^η + δ^θ) b_(ℓ+1)(x)`.
(d) *Backward induction for `ℓ < κ_α`*, assuming the conclusion for `ℓ + 1`. The part on
`{Mₙ ≤ γx}` is bounded by §3.2. The term `n = 1` is `F(x + I) = o(b₁) = o(b_(ℓ+1))`. The rest is at
most `2^(ℓ+1) ∫_{0 ≤ z < (1−γ)x} F(x − dz) ∑_{1 ≤ m ≤ N(δx)} m^(ℓ+1) P(S_m ∈ z + I)`. For
`z < 1` it is at most `C(1, ℓ + 1) F((x − 1, x]) = o(b₁)`. For `z ≥ 1` and `m > A(εz)`, so that
`a_m ≥ εz` by (N1), (a) and the bound `∑_m (m/A)^(ℓ+1) e^(−m/(2A))/A ≤ K` give
`K_ε A(z)^(ℓ+2)/z`, nonzero only for `z < δx/ε`; integrated this is at most
`K_ε A(x)^ℓ I₁⁺(δ/ε; x)`, negligible for fixed `ε`. For `m ≤ A(εz)` the inner sum is
`T_(ℓ+1)(ε; z) ≤ η′ b_(ℓ+2)(z)` for `z ≥ x̄`, by the induction hypothesis with `ε` small, and
integrated this is at most `η′ A(x)^ℓ I₁⁺(1 − γ; x) ≤ K η′ b_(ℓ+1)(x)` by (b); for `z ≤ x̄` it is at
most `C(x̄, ℓ + 1) F([x − x̄, x − 1]) = o(b₁)`. Let `x → ∞`, then `δ → 0`, then `η′ → 0`.

### 4.3 The criterion

Prove `hasStrongRenewal_iff_isAsymptoticallyNegligible_bigJumpIntegral`: if `F̄` is regularly
varying with index `−α`, `0 < α < 1`, and `IsRenewalWindow F h`, the strong renewal theorem holds
if and only if `I₁⁺` is asymptotically negligible. (Caravenna–Doney, Theorem 1.4, p. 4, stated
there for `α ≤ 1/2`; for `α > 1/2` both sides hold, by RenewalTheoryInInfiniteMean §§4.1, 4.2 and
this theorem.)

*Needs:* §§2.2, 4.1, 4.2.

**Checks.**
- Spelled out, the condition reads
  `lim_{δ→0} limsup_{x→∞} x F̄(x) ∫_{1 ≤ z ≤ δx} F(x − dz)/(z F̄(z)²) = 0`, Caravenna–Doney's
  display after Theorem 1.4.

*Route.* §2.2 turns the theorem into the negligibility of `T₀`; §4.1 derives that of `I₁⁺` from
it, and §4.2 with `ℓ = 0` the converse.

### Dependencies

§4.1 uses §2.1, RenewalTheoryInInfiniteMean §1.2 and StableLocalLimitTheorems §§1.1, 2.1, 3.1,
4.1; §4.2 uses §§3.1, 3.2, RenewalTheoryInInfiniteMean §1.2 and StableLocalLimitTheorems §4.1;
§4.3 uses §§2.2, 4.1, 4.2.

## Layer 5: explicit conditions

### 5.1 The smoothed criterion

Prove `isAsymptoticallyNegligible_bigJumpIntegral_of_smoothed`: if `F̄` is regularly varying with
index `−α`, `0 < α ≤ 1/2`, then negligibility of `Ĩ₁⁺` implies that of `I₁⁺`, and for `α < 1/2`
the two are equivalent. (Caravenna–Doney, Proposition 1.11, p. 5; proof §9.3, p. 39.)

*Needs:* StableLocalLimitTheorems §1.4.

**Checks.**
- By Fubini, `Ĩ₁⁺(δ; x) = ∫ F(dp) 1{0 ≤ x − p < δx} ∫_{max(1, x − p)}^{δx} b₂(z)/z dz`, since
  `{p : x − z < p ≤ x} = {p : 0 ≤ x − p < z}`.

*Route.* By the Fubini identity of the Check, for `y = x − p ∈ [1, δx/2]` the inner integral is
at least `∫_y^(2y) b₂(z)/z dz ≥ y A(y)²/(4y²) = b₂(y)/4`, as `A` is nondecreasing; so
`Ĩ₁⁺(δ; x) ≥ I₁⁺(δ/2; x)/4`. For `α < 1/2`, `b₂(z)/z` is regularly varying with index
`2α − 2 < −1`, and Potter's bound (StableLocalLimitTheorems §1.4) with dominated convergence gives
`∫_y^∞ b₂(z)/z dz ≤ K b₂(y)` for `y ≥ 1`, and a finite bound `K₀` for `y < 1`. So
`Ĩ₁⁺(δ; x) ≤ K I₁⁺(δ; x) + K₀ F((x − 1, x])`, and the last term is `o(b₁(x))` under the
negligibility of `I₁⁺`: for `δ(x + 1) ≥ 2`, the points `p ∈ (x − 1, x]` have
`x + 1 − p ∈ [1, 2)`, so `I₁⁺(δ; x + 1) ≥ inf_{[1, 2]} b₂ · F((x − 1, x]) ≥ F((x − 1, x])/2`, and
`b₁(x + 1) ∼ b₁(x)`.

### 5.2 Window conditions

Prove `hasStrongRenewal_of_window_bound`: let `F̄` be regularly varying with index `−α`,
`0 < α ≤ 1/2`, and `IsRenewalWindow F h`. If for some `γ > 1 − 2α` and `C`, for all large `x`,
`F((x − y, x]) ≤ C (y/x)^γ F̄(x)` for all `y ∈ [1, x/2]`, the strong renewal theorem holds.
Conversely, if it holds, then for every `γ < 1 − 2α` there is `C` with such a bound for large `x`.
(Caravenna–Doney, Proposition 1.7, p. 5; proof §9.2, p. 38.)

- *The condition of Doney and of Vatutin–Topchii.* If `F((x − h, x]) ≤ C/(x A(x))` for large `x`,
  then covering `(x − y, x]` by `⌈y/h⌉ + 1` windows gives the bound with `γ = 1 > 1 − 2α`, so the
  theorem holds (Caravenna–Doney, (1.15) and Remark 1.8).

*Needs:* §§4.3, 5.1; InfinitelyDivisibleLawsAndTriangularArrays §6.2; StableLocalLimitTheorems
§1.4.

**Checks.**
- The Sibuya law has `F({n}) = α F̄(n)/(n − α)`, so the bound holds with `γ = 1`.
- Negative control (`α = 1/4`). Let `F = (S + Q)/2`, `S` the Sibuya law and
  `Q({10^k}) = (√10 − 1) 10^(−k/2)`, `k ≥ 1`. Then `F̄ ∼ S̄/2` (the tail of `Q` is `O(x^(−1/2))`),
  so `F̄` is regularly varying with index `−1/4`, and the greatest span is `1`. At `x = 10^k`,
  `x U({x}) F̄(x) ≥ x F({x}) F̄(x)`, with `F({x}) = (S({x}) + Q({x}))/2`; this is `1.94`, `14.49`,
  `140.04` at `k = 2, 6, 10` and grows like `10^(k/4)`, so the theorem fails; and the window bound
  at `y = 1` fails for every `γ ∈ (1/4, 1/2)`, as the converse requires.
- At `α = 1/2` the converse asks only `γ < 0`, which every `F` satisfies:
  `F((x − y, x]) ≤ F̄(x/2 − 1) ≤ K F̄(x)` and `(y/x)^γ ≥ 1`.

*Route.* (a) For `δ < 1/2` and large `x`, the hypothesis gives
`Ĩ₁⁺(δ; x) ≤ C F̄(x) x^(−γ) ∫_1^(δx) z^(γ−2) A(z)² dz`, and Karamata's theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.2, applied to `1{z ≥ 1} z^(γ−2) A(z)²`, which is
integrable on every `(0, x]` and regularly varying with index `γ − 2 + 2α > −1`) bounds the integral
by `K (δx)^(γ−1) A(δx)²`. So `x F̄(x) Ĩ₁⁺(δ; x) ≤ CK δ^(γ−1) A(δx)²/A(x)² → CK δ^(γ−1+2α)`, which
tends to `0` with `δ`; §5.1 and §4.3 conclude.
(b) For `α = 1/2` see the last Check. For `α < 1/2`, by §4.3 `I₁⁺` is negligible. Then
`F((x − 1, x]) = o(b₁(x))`, since `I₁⁺(δ; x + 1) ≥ F((x − 1, x])/2` once `δ(x + 1) ≥ 2` (the points
`p ∈ (x − 1, x]` have `x + 1 − p ∈ [1, 2)`, where `b₂ ≥ 1/2`) and `b₁(x + 1) ∼ b₁(x)`. And
`I₁⁺(1/2; x) ≤ K b₁(x)` for large `x`: fix `δ̄ ∈ (0, 1/2)` with `I₁⁺(δ̄; x) ≤ b₁(x)` eventually; on
the rest of the range, `δ̄x < z = x − p ≤ x/2`, `b₂(z) ≤ A(x)²/(δ̄x)` as `A` is nondecreasing, and
the mass is at most `F([x/2, ∞)) ≤ F̄(x/2 − 1) ≤ K F̄(x)`, so this part is at most `K b₁(x)/δ̄`.
Split `F((x − y, x]) ≤ F((x − 1, x]) + F((x − y, x − 1])`. The first is at most `(y/x)^γ F̄(x)` for
large `x`: for `γ ≥ 0`, `(y/x)^γ ≥ x^(−γ)` as `y ≥ 1`, and `b₁(x)/(x^(−γ) F̄(x)) = x^(γ−1) A(x)²` is
regularly varying with negative index `γ − 1 + 2α`; for `γ < 0`, `(y/x)^γ ≥ 1`, and
`F((x − 1, x]) = o(F̄(x))`, as `b₁(x)/F̄(x) = A(x)²/x` tends to `0`. For the second, `b₂` is
regularly varying with index `2α − 1 < 0`, so Potter's bound gives `inf_{[1, y]} b₂ ≥ c b₂(y)` and
`b₂(x)/b₂(y) ≤ K (y/x)^γ` for `1 ≤ y ≤ x`; hence
`F((x − y, x − 1]) ≤ I₁⁺(1/2; x)/(c b₂(y)) ≤ K′ F̄(x) b₂(x)/b₂(y) ≤ K″ (y/x)^γ F̄(x)`.
Caravenna–Doney restrict `I₁⁺` to `0 ≤ z < y`, which includes `z < 1`, outside its range; the split
above treats that part.

### 5.3 The class at one half

Prove `hasStrongRenewal_of_sqrt_bound`: if `F̄` is regularly varying with index `−1/2`,
`IsRenewalWindow F h`, and for some `C`, for all large `x`, `F̄(x) √x ≤ C F̄(s) √s` for every
`s ∈ [1, x]`, the strong renewal theorem holds. (Caravenna–Doney, Theorem 1.5, first part, p. 4,
condition (1.14) written for `A = 1/F̄`; proof §9.1, p. 37.)

*Needs:* §4.3.

**Checks.**
- With `F̄(x) √x = ℓ(x)⁻¹` slowly varying: `ℓ(x) = log(e + x)` satisfies the condition (its
  supremum over `[1, x]` is at `x`), and so does any `ℓ` with a positive limit;
  `ℓ(x) = 1/log(e + x)` fails it, since `ℓ(1)/ℓ(x) → ∞`.

*Route.* The condition gives `b₂(z) ≤ C² A(x)²/x` for `z ∈ [1, x]`, so
`I₁⁺(δ; x) ≤ C² (A(x)²/x) F([(1 − δ)x, x − 1]) ≤ C² (A(x)²/x)(F̄((1 − δ)x − 1) − F̄(x))`, and
`x F̄(x) I₁⁺(δ; x) ≤ C² ((1 − 2δ)^(−1/2) − 1 + o(1))`, which tends to `0` with `δ`; §4.3
concludes.

### Dependencies

§5.1 uses StableLocalLimitTheorems §1.4; §5.2 uses §§4.3, 5.1,
InfinitelyDivisibleLawsAndTriangularArrays §6.2 and StableLocalLimitTheorems §1.4; §5.3 uses §4.3.

## Layer 6: counterexamples

### 6.1 Atoms close to the tail

Prove `exists_measure_singleton_ge`: for `0 < α < 1`, a measurable `A` regularly varying with
index `α`, reals `xₙ → ∞` and `εₙ > 0` with `εₙ → 0`, there is a probability law `F` on `ℝ≥0`
without atom at `0`, with `A(x) F̄(x) → 1`, and with `F({xₙ}) ≥ εₙ/A(xₙ)` for infinitely many `n`.
(Caravenna–Doney, Lemma 10.2 and Remark 10.1, pp. 41–42, for their increasing `A`; the
construction of the first summand is changed here.)

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4.

**Checks.**
- Without `εₙ → 0` the statement would be false: `F({x}) ≤ F̄(x − 1) − F̄(x) = o(F̄(x))` for every
  `F` with regularly varying tail, so `F({xₙ}) ≥ 1/A(xₙ)` cannot hold along a sequence `xₙ → ∞`
  with `A F̄ → 1`.

*Route.* Potter's bound (StableLocalLimitTheorems §1.4) gives `x₀ ≥ 1` with `A > 0` on `[x₀, ∞)`
and `A(t) ≥ K⁻¹ A(s)` for `t ≥ s ≥ x₀`. (a) *Smooth part.* `f(t) = 1/(t A(t))` is measurable and
regularly varying with index `−1 − α`, and `∫_x^∞ f ∼ 1/(α A(x))`: the ratio is
`∫_1^∞ f(xs)/f(x) ds`, with pointwise limit `s^(−1−α)` and the dominating function
`K s^(−1−α+ε)` from Potter's bound. Take `x₁ ≥ x₀` with `2α ∫_(x₁)^∞ f ≤ 1` and
`F₁ = (1 − 2α ∫_(x₁)^∞ f) δ_(x₁) + 2α f(t) 1{t > x₁} dt`; then `F̄₁(x) = 2α ∫_x^∞ f ∼ 2/A(x)`. This
replaces their law on the integers, whose tail they compute by Karamata's theorem for sums.
(b) *Atoms.* Pick `n_k` with `x(n_k) ≥ x₀` and
`ε(n_(k+1))/A(x(n_(k+1))) ≤ ε(n_k)/(2A(x(n_k)))`, possible since `εₙ/A(xₙ) → 0`; put mass
`c₂ ε(n_k)/A(x(n_k))` at `x(n_k)` for `k ≥ k₀`, with `c₂ ≥ 2` normalizing. If `k̄` is the least
`k` with `x(n_k) > x`, then `F̄₂(x) ≤ 2c₂ ε(n_k̄)/A(x(n_k̄)) ≤ 2c₂K ε(n_k̄)/A(x) = o(1/A(x))`, since
`k̄ → ∞`. (c) `F = (F₁ + F₂)/2` has `A F̄ → 1` and `F({x(n_k)}) ≥ ε(n_k)/A(x(n_k))`.

### 6.2 Failure at one half

Prove `exists_not_hasStrongRenewal_half`: let `A` be measurable, regularly varying with index
`1/2` and bounded above on every `[1, x]`, and suppose that no `C` gives `A(s)/√s ≤ C A(x)/√x` for
all `s ∈ [1, x]` and all large `x`. Then there is a probability law `F` on `ℝ≥0` with
`A(x) F̄(x) → 1` for which the strong renewal theorem fails for every `h` with
`IsRenewalWindow F h`. (Caravenna–Doney, Theorem 1.5, second part, p. 4; proof §9.1, pp. 37–38.)

*Needs:* §§4.3, 6.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1.

**Checks.**
- Negative control for the bound on `[1, x]`: `A(s) = 1/(s − 1)` on `(1, 2)` and `A(s) = √s`
  elsewhere is measurable and regularly varying with index `1/2`, and the condition fails at
  every `x ≥ 2` because `A` is unbounded near `1`. But every `F` with `A F̄ → 1` has
  `F̄(x) √x → 1` and `F̄(s) √s ≥ F̄(x₀) > 0` on `[1, x₀]`, so §5.3 gives the theorem: without the
  boundedness hypothesis the conclusion is false.

*Route.* Write `A(x) = ℓ(x) √x`. The failure gives `xₙ → ∞` and `1 ≤ sₙ ≤ xₙ` with
`A(sₙ) > 0` and `εₙ = ℓ(xₙ)/ℓ(sₙ) → 0`; the uniform convergence theorem
(InfinitelyDivisibleLawsAndTriangularArrays §6.1) for the measurable slowly varying `ℓ` forces
`sₙ = o(xₙ)`. §6.1 gives `F` with `A F̄ → 1` and `F({xₙ}) ≥ εₙ/A(xₙ)` infinitely often.
For `s ≥ 1` with `A(s) > 0`, `F̄(s) ≤ K/A(s)`: for large `s` by `A F̄ → 1`, on `[1, x₀]` because
`F̄ ≤ 1` and `A ≤ M` there. Hence, for large such `n` and any fixed `δ`,
`I₁⁺(δ; xₙ + sₙ) ≥ b₂(sₙ) F({xₙ}) ≥ c A(sₙ)² εₙ/(sₙ A(xₙ)) = c ℓ(sₙ)/√xₙ`, while
`b₁(xₙ + sₙ) ∼ ℓ(xₙ)/√xₙ`; the ratio is at least `c/εₙ → ∞`. So `I₁⁺` is not negligible, and §4.3
concludes.

### 6.3 Sharpness of the local condition

Prove `exists_not_hasStrongRenewal_local`: for `0 < α < 1/2`, a measurable `A` regularly varying
with index `α`, and a nondecreasing `ζ` with `ζ(x) → ∞`, there is a nonlattice probability law `F`
on `ℝ≥0` with `A(x) F̄(x) → 1` and, for every `h`, `F((x − h, x]) ≤ C_h ζ(x)/(x A(x))` for large
`x`, for which the strong renewal theorem fails for every `h > 0`. (Caravenna–Doney,
Proposition 1.6, p. 5; proof §10.2, pp. 42–43, for their increasing `A`.)

*Needs:* §§4.3, 6.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems
§1.4.

**Checks.**
- The exponent: with `θ, ε > 0` small, `1 − 2(1 + θ)(α + ε) > 0` needs `α < 1/2`; at `α = 1/2` the
  construction gives nothing, consistently with §5.3 for `A(x) = √x`.

*Route.* Replace `ζ` by `ζ̃ = min(ζ, log(2 + x))`, still nondecreasing and unbounded; a bound with
`ζ̃` implies one with `ζ`. Let `xₙ = 2ⁿ` and `zₙ = xₙ/(2ζ̃(x(n−1))^(1+θ))`, so `zₙ → ∞` and
`zₙ = o(xₙ)`. Let `F₂` have density `c ζ̃(x(n−1))/(xₙ A(xₙ))` on `(xₙ − zₙ, xₙ]` for `n ≥ n₀`;
the piece masses decrease geometrically (`A(xₙ) ≥ 2^(α/2) A(x(n−1))` eventually), so `c`
normalizes, and `F̄₂(x) = O(1/(A(x) ζ̃(x/2)^θ)) = o(1/A(x))` by Potter's bound. A window
`(x − h, x]` meets at most two pieces, each of density at most `K ζ(x)/(x A(x))` by Potter's bound
and the monotonicity of `ζ̃`. With `F₁` of §6.1 (a), whose windows have mass `O(1/(x A(x)))`,
`F = (F₁ + F₂)/2` has `A F̄ → 1`, the window bound, and an absolutely continuous part, so it is
nonlattice. Finally
`I₁⁺(δ; xₙ) ≥ ½ ∫_(zₙ/2)^(zₙ) c ζ̃(x(n−1))/(xₙ A(xₙ)) b₂(z) dz`, which is at least
`c′ ζ̃(x(n−1)) A(zₙ)²/(xₙ A(xₙ))`, and
Potter's bound `A(zₙ)/A(xₙ) ≥ c (zₙ/xₙ)^(α+ε)` makes this at least
`c″ ζ̃(x(n−1))^(1−2(1+θ)(α+ε)) b₁(xₙ)`, which is not `O(b₁(xₙ))`. §4.3 concludes.

### Dependencies

§6.1 uses InfinitelyDivisibleLawsAndTriangularArrays §6.1 and StableLocalLimitTheorems §1.4;
§6.2 uses §§4.3, 6.1 and InfinitelyDivisibleLawsAndTriangularArrays §6.1; §6.3 uses §§4.3, 6.1,
InfinitelyDivisibleLawsAndTriangularArrays §6.1 and StableLocalLimitTheorems §1.4.

## Scope and ownership

**Owned here.** The Fuk–Nagaev inequality for nonnegative gaps (1.1); the truncated local bound
for `γ < 1` (1.2); the middle range for every `α` (2.1); the reformulation for every `α` (2.2);
the big- and no-big-jump bounds (3.1, 3.2); necessity, sufficiency and the criterion (4.1–4.3);
the smoothed criterion, the window conditions and the class at one half (5.1–5.3); the
counterexamples (6.1–6.3). The definitions `IsRenewalWindow`, `HasStrongRenewal`,
`smallIndexSum`, `IsAsymptoticallyNegligible`, `bigJumpIntegral` and `smoothedBigJumpIntegral`
are new. `IsRegularlyVarying` is a copy of InfinitelyDivisibleLawsAndTriangularArrays §6.1 and
`tailFn` a copy of RenewalTheoryInInfiniteMean (Conventions).

**Used here, owned elsewhere.** RenewalTheoryInInfiniteMean owns the stable limit of the sums
and the quantile normings (§1.2), the untruncated local bound (§3.1), the negligibility of the
small indices for `α > 1/2` (§3.2) and the strong renewal theorem for `α > 1/2` (§§4.1, 4.2); its
Scope lists as not treated "The strong renewal theorem for `α ≤ 1/2`, where Caravenna–Doney's
condition on `F` is necessary and sufficient, and their counterexamples", and "the local large
deviation bounds under a truncation `Mₙ ≤ γx` with `γ < 1` (Caravenna–Doney, (1.4)–(1.5))": this
roadmap supplies both. StableLocalLimitTheorems owns Potter's bounds (§1.4), the maximal span and
the identification of the limit law (§§1.1, 1.2), the local limit theorems (§§2.1, 3.1) and the
uniform bound (§4.1). InfinitelyDivisibleLawsAndTriangularArrays owns regular variation, the
uniform convergence theorem and Karamata's theorem (§§6.1, 6.2). Tau Ceti owns the renewal
measure, convolution powers, lattice spans, the inversion theorem and unique ergodicity of
irrational rotations.

**Consumers.** None verified. The only pointers are the Scope line of RenewalTheoryInInfiniteMean
quoted above and the bullet of its §3.2 on Caravenna–Doney, Theorem 1.4, which explains why the
conclusion is automatic above one half.

**Not treated here.** Random walks with a negative part and Lévy processes (Caravenna–Doney,
Theorems 1.12 and 1.18, with their conditions on `I_k` for `α ≤ 1/3` and the counterexample of
Proposition 1.16), and local bounds for windows that reach below `x` under a truncation. The
counterexamples start from a measurable norming `A`; they are not stated for a norming that is
not measurable.

**Prior formalization.** None of the targets is formalized in a public Lean library that we found.
Related work, for comparison only: google-deepmind/formal-papers (PaperLib, Apache-2.0),
`PaperLib/Probability/Renewal/HeavyTail/Basic.lean`, defines regularly varying right tails and the
Erickson and Dynkin–Lamperti constants, proves `ericksonRenewalConst_eq_sin_div`, and proves, for
`0 < α < 1`, that the law of the renewal excess divided by `t` cannot converge to the integral
of `c*(α) y^(−α) (y + 1)^(−1)` over `(0, x]`, whose limit as `x → ∞` is `1/(1 − α) > 1`; it has
no local renewal theorem;
`PaperLib/Probability/Martingale/FukNagaev.lean` proves martingale Fuk–Nagaev inequalities with
moments of order `p ≥ 2`. igor-kortchemski/random-trees-lean (Apache-2.0),
`BGW/Probability/OneLargeJump/FukNagaev.lean`, `fukNagaev_truncated_le`, is a Bennett-type truncated
bound for integer steps `≥ −1` under a second-moment envelope, and
`BGW/Probability/OneLargeJump/LocalBigJump.lean` treats integer steps of finite mean with regularly
varying atoms. prove2me/or-formalization-drive,
`envs/0df444a/Theorems/Thm_NagaevLD_FukNagaev_theorem_1_3.lean`, states Nagaev's Theorem 1.3, the
case `t ≥ 2`. Other Fuk–Nagaev work is for centred summands with moments of order at least `2`:
nitromannitol/Lattice-Probability, `LatticeProb/Prob/BernsteinMomentBounds/FukNagaev.lean`,
`fukNagaev_bound_one_sided`, for independent real summands of mean `0` with moments of order
`p ≥ 2`; google-deepmind/formal-papers-2025,
`arxiv/2505.14214/Papers/arxiv_2505_14214/FukNagaev.lean`, `hilbert_fukNagaev_sum_tail`, for
independent vectors of mean `0` in a Hilbert space with moments of an integer order `q ≥ 3`; and
competemath/tengoku, `Tengoku/Randomsettheory/RandomSetTheory/MartingaleFukNagaev.lean`, steps
toward a martingale version: centring a truncation does not increase the (conditional) second
moment, and Bernstein's exponent splits into a Gaussian and a polynomial term. None of these
proves a Fuk–Nagaev bound with a truncated moment of order `0 < t ≤ 1`, the strong renewal
theorem, or a criterion for it.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (`Mathlib/Probability/Moments/Basic.lean`) and
  `ProbabilityTheory.iIndepFun.mgf_sum₀` (same file; a.e.-measurable summands), in 1.1.
- `ProbabilityTheory.iIndepFun_infinitePi` (`Mathlib/Probability/Independence/InfinitePi.lean`),
  for building the gaps, in 2.1.
- `Real.Gamma_eq_integral` and `Real.Gamma_mul_Gamma_one_sub`
  (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`, `.../Gamma/Beta.lean`), in 2.1.
- `AddCircle.denseRange_zsmul_coe_iff` (`Mathlib/Topology/Instances/AddCircle/DenseSubgroup.lean`):
  the multiples of `a` are dense in `ℝ/pℤ` iff `a/p` is irrational, in 2.1.
- `MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`
  (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`), in 2.1.

### From Tau Ceti

- `MeasureTheory.Measure.renewalMeasure`, `MeasureTheory.Measure.renewalMeasure_apply`
  (`TauCeti/Probability/Renewal/Measure.lean`) and `MeasureTheory.Measure.convolutionPower`
  (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`): the definitions, and 2.2.
- `MeasureTheory.Measure.IsLatticeSpan`, `MeasureTheory.Measure.IsLattice`
  (`TauCeti/Probability/Renewal/Lattice/Basic.lean`) and
  `MeasureTheory.Measure.IsLatticeSpan.isGreatest_iff_setGcd_map_floor_div_cond_eq_one`
  (`Renewal/Lattice/Gap.lean`, probability measures): the windows, and 2.1.
- `MeasureTheory.Measure.continuous_charFunDensity` and
  `MeasureTheory.Measure.eq_withDensity_charFunDensity`
  (`TauCeti/Analysis/Bochner/CharFun/Inversion.lean`; finite measures with integrable
  characteristic function), and `TauCeti.Probability.integrable_charFun_stableMeasure`
  (`TauCeti/Probability/Distributions/Stable/PDF.lean`, positive scale), in 2.1.
- `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul`
  (`TauCeti/Dynamics/Ergodic/RotationUniquelyErgodic.lean`) and
  `TauCeti.UniquelyErgodic.tendstoUniformly_birkhoffAverage`
  (`TauCeti/Dynamics/Ergodic/UniquelyErgodic.lean`; continuous uniquely ergodic map of a compact
  metrizable space, continuous function), in 2.1.

### From TauCetiRoadmap.RenewalTheoryInInfiniteMean

- Conventions: `tailFn` (copied verbatim).
- §1.2 `exists_norming_tendstoInDistribution`: a quantile norming exists, and for every quantile
  norming `Sₙ/aₙ` converges in distribution, without centering, to a law with Laplace transform
  `exp(−Γ(1 − α)λ^α)`; with the ratio fact `a(mₙ)/aₙ → λ^(1/α)` for `mₙ/n → λ > 0` (proved in its
  route from `n F̄(aₙ) → 1` and regular variation). In 1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2.
- §3.1 `exists_measureReal_convolutionPower_Icc_le`: `F^{∗n}([x, x + h]) ≤ C n F̄(x)/aₙ` for all `n`
  and `x ≥ x₀`, for a quantile norming. In 1.2 and 3.2.

### From TauCetiRoadmap.StableLocalLimitTheorems

- §1.1 `HasMaximalSpan`, §1.2 `exists_eq_stableMeasure` (the limit is a stable law of positive
  scale), §2.1 `localLimit_stable_lattice`, §3.1 `localLimit_stable_nonlattice`: under (DA) with a
  limit that is not a point mass, in 2.1 and 4.1.
- §1.4 `potter_bound`, for measurable regularly varying functions: in (N2), (N4), 2.2, 3.1, 3.2,
  5.1, 5.2, 6.1, 6.3.
- §4.1 `exists_mul_measureReal_Icc_le`, under (DA) with a limit that is not a point mass: in 1.2,
  2.2, 3.1, 4.1, 4.2.

### From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

- §6.1: `IsRegularlyVarying` (copied verbatim) and `IsRegularlyVarying.tendstoUniformlyOn`, for
  measurable regularly varying functions, on `[a, b]` with `a > 0`: in 1.1, 1.2, 2.1, 6.1–6.3.
- §6.2: `IsRegularlyVarying.integral`, for `V ≥ 0` regularly varying with index `ρ ≥ −1` and
  integrable on every `(0, x]`: in 1.1 and 5.2.

## References

- [CD] F. Caravenna and R. Doney, *Local large deviations and the strong renewal theorem*,
  Electron. J. Probab. 24 (2019), paper no. 72; arXiv:1612.07635v3,
  https://arxiv.org/abs/1612.07635v3; page numbers are those of arXiv v3. Theorem 1.1,
  (1.4)–(1.6), p. 2; (1.7)–(1.9), p. 3; Definition 1.3, Theorems 1.4 and 1.5, p. 4;
  Propositions 1.6, 1.7, 1.11, Remark 1.8, p. 5; §§2–4, pp. 9–14; §5.1, pp. 15–16; §6,
  pp. 18–21; §§9.1–9.3, pp. 37–39; §§10.1–10.2, pp. 41–43.
- S. V. Nagaev, *Large deviations of sums of independent random variables*, Ann. Probab. 7
  (1979), 745–789, Theorem 1.1 (cited through [CD]).
- Z. Chi, *Strong renewal theorems with infinite mean beyond local large deviations*, Ann. Appl.
  Probab. 25 (2015), 1513–1539, Lemma 3.4 and Appendix (cited through [CD]).
- R. A. Doney, *One-sided local large deviation and renewal theorems in the case of infinite
  mean*, Probab. Theory Related Fields 107 (1997), 451–465 (cited through [CD]).
- V. A. Vatutin and V. A. Topchii, *A key renewal theorem for heavy tail distributions with
  β ∈ (0, 0.5]*, Theory Probab. Appl. 58 (2014), 387–396 (cited through [CD]).
- A. Garsia and J. Lamperti, *A discrete renewal theorem with infinite mean*, Comment. Math.
  Helv. 37 (1962), 221–234 (cited through [CD]).
