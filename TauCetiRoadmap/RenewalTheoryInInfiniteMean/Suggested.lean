import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
import Mathlib.Probability.Distributions.Beta
import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation
import TauCeti.Probability.Renewal.Excess.Basic
import TauCeti.Probability.Renewal.Lattice.Basic

/-!
# Renewal theory with infinite mean: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states the headline theorems of the README against the pinned Mathlib and Tau Ceti,
together with the one new definition they need, which has a real body. Every numbered statement
of the README is statable at the pins and is stated here under its README name. Each target has
`sorry`; the statement of 2.1 is a consequence of Tau Ceti and not a target, and it is proved here
from Tau Ceti's law of the excess.

Conventions. The gap law `F` is a probability measure on `ℝ≥0`; its tail is `tailFn F`, the
function `x ↦ F((x, ∞))` on the real line. The renewal measure is Tau Ceti's
`MeasureTheory.Measure.renewalMeasure F`, and `F^{∗n}` is `MeasureTheory.Measure.convolutionPower`.
For a renewal process with independent identically distributed gaps `T`, Tau Ceti's
`arrival T n` is the `n`-th epoch, `renewalCountNat T t` the count, and `renewalExcess T t` the
excess; the last renewal epoch at or before `t` is `arrival T (renewalCountNat T t ω) ω`.
A quantile norming is a sequence `a n > 0` with `n F̄(a n) → 1`.

Copied definition. `IsRegularlyVarying` is a verbatim copy of
InfinitelyDivisibleLawsAndTriangularArrays §6.1, to be replaced by that declaration when it is
implemented.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Finset TauCeti.Probability
open scoped Topology ENNReal NNReal Real

namespace TauCetiRoadmap.RenewalTheoryInInfiniteMean

/-! ## Layer 1: Laplace transforms, the stable limit and the renewal function -/

/-- Copy of InfinitelyDivisibleLawsAndTriangularArrays §6.1 `IsRegularlyVarying`, to be replaced
by that declaration: `U` is regularly varying at `∞` with index `ρ`: eventually positive, and
`U (t x) / U t → x ^ ρ` as `t → ∞` for every `x > 0`. -/
def IsRegularlyVarying (ρ : ℝ) (U : ℝ → ℝ) : Prop :=
  (∀ᶠ t in atTop, 0 < U t) ∧ ∀ x > 0, Tendsto (fun t ↦ U (t * x) / U t) atTop (𝓝 (x ^ ρ))

/-- Conventions: the tail `x ↦ F((x, ∞))` of a measure `F` on `ℝ≥0`, as a function on the real
line; it equals the total mass for `x < 0`. -/
def tailFn (F : Measure ℝ≥0) (x : ℝ) : ℝ := F.real {p : ℝ≥0 | x < p}

/-- 1.1 **The Abelian estimate.** If `0 ≤ α < 1` and the tail of `F` is regularly varying with
index `−α`, then `(1 − F̂(s)) / F̄(1/s) → Γ(1 − α)` as `s ↓ 0`. -/
theorem tendsto_one_sub_laplaceTransform_div_tailFn (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {α : ℝ} (hα : α ∈ Ico (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) :
    Tendsto (fun s ↦ (1 - TauCeti.laplaceTransform F s) / tailFn F s⁻¹) (𝓝[>] 0)
      (𝓝 (Real.Gamma (1 - α))) := by
  sorry

/-- 1.2 **The stable limit of the sums.** For independent identically distributed gaps whose tail
is regularly varying with index `−α`, `0 < α < 1`, a quantile norming exists, and there is a
probability measure `ν` on `ℝ` with Laplace transform `exp(−Γ(1 − α) λ^α)` such that `Sₙ / aₙ`
converges in distribution to `ν`, without centering, for every quantile norming `aₙ`. -/
theorem exists_norming_tendstoInDistribution {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P)
    (hid : ∀ n, IdentDistrib (T n) (T 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (T 0)))) :
    (∃ a : ℕ → ℝ, (∀ n, 0 < a n) ∧
      Tendsto (fun n : ℕ ↦ n * tailFn (P.map (T 0)) (a n)) atTop (𝓝 1)) ∧
    ∃ ν : Measure ℝ, ∃ _ : IsProbabilityMeasure ν,
      (∀ l : ℝ, 0 ≤ l →
        ∫ x, Real.exp (-(l * x)) ∂ν = Real.exp (-(Real.Gamma (1 - α) * l ^ α))) ∧
      ∀ a : ℕ → ℝ, (∀ n, 0 < a n) →
        Tendsto (fun n : ℕ ↦ n * tailFn (P.map (T 0)) (a n)) atTop (𝓝 1) →
        TendstoInDistribution (fun (n : ℕ) (ω : Ω) ↦ (∑ i ∈ range n, (T i ω : ℝ)) / a n) atTop
          id (fun _ ↦ P) ν := by
  sorry

/-- 1.3 **The integrated renewal theorem.** If `0 ≤ α < 1` and the tail of `F` is regularly
varying with index `−α`, then `U([0, x]) F̄(x) → 1 / (Γ(1 + α) Γ(1 − α))`. -/
theorem tendsto_renewalMeasure_Iic_mul_tailFn (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {α : ℝ} (hα : α ∈ Ico (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) :
    Tendsto (fun x : ℝ≥0 ↦ F.renewalMeasure.real (Iic x) * tailFn F x) atTop
      (𝓝 (Real.Gamma (1 + α) * Real.Gamma (1 - α))⁻¹) := by
  sorry

/-! ## Layer 2: the last renewal and the excess -/

/-- 2.1 **The decomposition at the last renewal.** For independent identically distributed gaps,
`t`, `y ≤ t` and `x`, the probability that the last renewal at or before `t` is at most `y` and
the excess at `t` exceeds `x` is `∫_{[0, y]} F((t − s + x, ∞)) dU(s)`. A consequence of Tau Ceti,
proved here: on every path the event is the event that the excess at `y` exceeds `t − y + x`. -/
theorem measureReal_lastRenewal_le_lt_renewalExcess {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P)
    (hid : ∀ n, IdentDistrib (T n) (T 0) P P) {t y : ℝ≥0} (hy : y ≤ t) (x : ℝ≥0) :
    P.real {ω | arrival T (renewalCountNat T t ω) ω ≤ y ∧ x < renewalExcess T t ω} =
      ∫ s in Iic y, (P.map (T 0)).real (Ioi (t - s + x)) ∂(P.map (T 0)).renewalMeasure := by
  have hyx : y + (t - y + x) = t + x := by rw [← add_assoc, add_tsub_cancel_of_le hy]
  have hset : {ω | arrival T (renewalCountNat T t ω) ω ≤ y ∧ x < renewalExcess T t ω} =
      {ω | t - y + x < renewalExcess T y ω} := by
    ext ω
    change (_ ∧ _) ↔ t - y + x < renewalExcess T y ω
    by_cases hω : Tendsto (fun n ↦ arrival T n ω) atTop atTop
    · rw [lt_renewalExcess_iff (t := y) (x := t - y + x) hω, hyx]
      constructor
      · rintro ⟨hG, hx⟩
        exact ⟨_, hG, ((renewalCountNat_eq_and_lt_renewalExcess_iff hω).1 ⟨rfl, hx⟩).2⟩
      · rintro ⟨n, hn, hnx⟩
        obtain ⟨hN, hx⟩ := (renewalCountNat_eq_and_lt_renewalExcess_iff hω).2 ⟨hn.trans hy, hnx⟩
        exact ⟨hN ▸ hn, hx⟩
    · simp only [renewalExcess_def, renewalCountNat_eq_zero_of_not_tendsto T hω, zero_add]
      rw [lt_tsub_iff_left, lt_tsub_iff_left, hyx, arrival_zero]
      exact and_iff_right (zero_le (a := y))
  rw [hset, measureReal_lt_renewalExcess hindep hid, renewalConv_def]
  refine setIntegral_congr_fun measurableSet_Iic fun s hs ↦ ?_
  have hs : s ≤ y := hs
  rw [show y - s + (t - y + x) = t - s + x by
    rw [← add_assoc, add_comm (y - s), tsub_add_tsub_cancel hy hs]]

/-- 2.2 **The Dynkin–Lamperti theorem.** If the tail of the gap law is regularly varying with
index `−α`, `0 < α < 1`, then for `0 ≤ s ≤ 1` and `v ≥ 0` the probability that the last renewal
at or before `t` is at most `s t` and the excess exceeds `v t` tends to
`(sin(πα)/π) ∫₀ˢ w^(α−1) (1 + v − w)^(−α) dw`. -/
theorem tendsto_measureReal_lastRenewal_le_lt_renewalExcess {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P)
    (hid : ∀ n, IdentDistrib (T n) (T 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (T 0)))) {s v : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hv : 0 ≤ v) :
    Tendsto (fun t : ℝ≥0 ↦ P.real {ω | (arrival T (renewalCountNat T t ω) ω : ℝ) ≤ s * t ∧
        v * t < renewalExcess T t ω}) atTop
      (𝓝 (Real.sin (π * α) / π * ∫ w in (0 : ℝ)..s, w ^ (α - 1) * (1 + v - w) ^ (-α))) := by
  sorry

/-- 2.3 **The generalized arcsine law.** Under the hypotheses of 2.2, for every real `s`, the
probability that the last renewal at or before `t` is at most `s t` tends to the mass that the
Beta law `B(α, 1 − α)` gives to `(−∞, s]`. -/
theorem tendsto_measureReal_lastRenewal_le_betaMeasure {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P)
    (hid : ∀ n, IdentDistrib (T n) (T 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (T 0)))) (s : ℝ) :
    Tendsto (fun t : ℝ≥0 ↦ P.real {ω | (arrival T (renewalCountNat T t ω) ω : ℝ) ≤ s * t})
      atTop (𝓝 ((betaMeasure α (1 - α)).real (Iic s))) := by
  sorry

/-! ## Layer 3: local bounds -/

/-- 3.1 **The local large deviation bound.** If the tail of `F` is regularly varying with index
`−α`, `0 < α < 1`, and `a` is a quantile norming, then for every `h ≥ 0` there are `C` and `x₀`
with `F^{∗n}([x, x + h]) ≤ C n F̄(x) / aₙ` for every `n` and every `x ≥ x₀`. -/
theorem exists_measureReal_convolutionPower_Icc_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) (a : ℕ → ℝ)
    (ha : ∀ n, 0 < a n) (han : Tendsto (fun n : ℕ ↦ n * tailFn F (a n)) atTop (𝓝 1))
    (h : ℝ≥0) :
    ∃ C x₀ : ℝ, ∀ n : ℕ, ∀ x : ℝ≥0, x₀ ≤ x →
      (F.convolutionPower n).real (Icc x (x + h)) ≤ C * n * tailFn F x / a n := by
  sorry

/-- 3.2 **Small indices are negligible when `α > 1/2`.** If the tail of `F` is regularly varying
with index `−α`, `1/2 < α < 1`, then for every `h ≥ 0` and `ε > 0` there is `δ > 0` such that
`x F̄(x) ∑_{n ≤ 1/F̄(δx)} F^{∗n}([x, x + h]) ≤ ε` for all large `x`. -/
theorem exists_sum_convolutionPower_Icc_le (F : Measure ℝ≥0) [IsProbabilityMeasure F] {α : ℝ}
    (hα : α ∈ Ioo (1 / 2 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) (h : ℝ≥0) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ᶠ x : ℝ≥0 in atTop,
      x * tailFn F x * ∑ n ∈ range (⌊(tailFn F (δ * x))⁻¹⌋₊ + 1),
        (F.convolutionPower n).real (Icc x (x + h)) ≤ ε := by
  sorry

/-! ## Layer 4: the strong renewal theorem -/

/-- 4.1 **The strong renewal theorem, arithmetic case** (Garsia–Lamperti). If the tail of `F` is
regularly varying with index `−α`, `1/2 < α < 1`, and `h` is the greatest lattice span of `F`,
then `n U({n h}) F̄(n h) → sin(πα)/π`. -/
theorem tendsto_mul_renewalMeasure_lattice (F : Measure ℝ≥0) [IsProbabilityMeasure F] {α : ℝ}
    (hα : α ∈ Ioo (1 / 2 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0}
    (hmax : IsGreatest {b | F.IsLatticeSpan b} h) :
    Tendsto (fun n : ℕ ↦ n * F.renewalMeasure.real {(n : ℝ≥0) * h} * tailFn F (n * h)) atTop
      (𝓝 (Real.sin (π * α) / π)) := by
  sorry

/-- 4.2 **The strong renewal theorem, nonlattice case** (Erickson). If the tail of `F` is
regularly varying with index `−α`, `1/2 < α < 1`, and `F` is nonlattice (it has no lattice span),
then `x U([x, x + h]) F̄(x) → h sin(πα)/π` for every `h > 0`. -/
theorem tendsto_mul_renewalMeasure_Icc (F : Measure ℝ≥0) [IsProbabilityMeasure F] {α : ℝ}
    (hα : α ∈ Ioo (1 / 2 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F))
    (hnl : ¬ F.IsLattice) {h : ℝ≥0} (hh : 0 < h) :
    Tendsto (fun x : ℝ≥0 ↦ x * F.renewalMeasure.real (Icc x (x + h)) * tailFn F x) atTop
      (𝓝 (h * Real.sin (π * α) / π)) := by
  sorry

/-- 4.3 **The local arcsine law.** Under the hypotheses of 4.1 for the gap law of a renewal
process, for every `ε > 0`, `n P(G_(nh) = kh)` is within any `η > 0` of
`(sin(πα)/π) (k/n)^(α−1) (1 − k/n)^(−α)` for all large `n`, uniformly over `εn ≤ k ≤ (1 − ε)n`,
where `G_t` is the last renewal epoch at or before `t`. -/
theorem tendsto_mul_measureReal_lastRenewal_eq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (T : ℕ → Ω → ℝ≥0) (hindep : iIndepFun T P)
    (hid : ∀ n, IdentDistrib (T n) (T 0) P P) {α : ℝ} (hα : α ∈ Ioo (1 / 2 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (T 0)))) {h : ℝ≥0}
    (hmax : IsGreatest {b | (P.map (T 0)).IsLatticeSpan b} h)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ η > (0 : ℝ), ∀ᶠ n : ℕ in atTop, ∀ k : ℕ, ε * n ≤ k → (k : ℝ) ≤ (1 - ε) * n →
      |n * P.real {ω | arrival T (renewalCountNat T (n * h) ω) ω = k * h} -
        Real.sin (π * α) / π * ((k : ℝ) / n) ^ (α - 1) * (1 - (k : ℝ) / n) ^ (-α)| ≤ η := by
  sorry

end TauCetiRoadmap.RenewalTheoryInInfiniteMean
