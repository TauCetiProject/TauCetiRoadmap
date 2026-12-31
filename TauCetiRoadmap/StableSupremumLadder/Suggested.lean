import Mathlib
import TauCetiRoadmap.SpectrallyPositiveLevyProcesses.Suggested

/-!
# The supremum of a spectrally positive stable process: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies. It is read as suggested forms, never as an
exhaustive checklist: the README's route steps and most of its Checks are not restated.

**Conventions** are the README's: `1 < α < 2`; `Q` the stable law of `coord` on `Cadlag ℝ`; `N` the
excursion measure of `X - I` (SpectrallyPositiveLevyProcesses' `n`); `L` a local time of the
drawdown `S - X` at `0`, with inverse `supInverse (L x)`, and `Nstar` its excursion measure `N*`.

**Import.** The pinned Tau Ceti provides `Cadlag`, `IsLevyProcess` and `IsPoissonRandomMeasure`,
but not the stable process and its excursion theory: `coord`, `IsStableSpectrallyPositive`,
`restart`, `stopBefore` and `IsExcursionMeasure` are stated in SpectrallyPositiveLevyProcesses'
`Suggested.lean`, on its own path carrier. That file is imported, with SkorokhodSpace, LevyProcesses
and SpatialPointProcessFoundations behind it, and nothing of it is redeclared.

Proved declarations: `ladderExponent_zero_right`, a check, and `exists_isSupMarkovLocalTime`,
from the target `exists_tendsto_supGapCount`. Every other theorem is a target.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.StableSupremumLadder

open TauCetiRoadmap.SkorokhodSpace
open TauCetiRoadmap.SpectrallyPositiveLevyProcesses
open TauCetiRoadmap.LevyProcesses.InfinitelyDivisibleLawsAndTriangularArrays (LevyTriplet
  HasLevyTriplet)

variable {α : ℝ} {Q N : Measure (Cadlag ℝ)} {L : Cadlag ℝ → C(ℝ≥0, ℝ)}

/-! ## Layer 1: a Lévy path, its jumps and the zeros of its drawdown -/

/-- 1.1 The path reversed at `t`: `s ↦ x t - x((t - s)-)` for `s < t`, then `x t` (DLG, p. 20). -/
def reverseAt (t : ℝ≥0) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦
    if s < t then x t - Function.leftLim (fun u : ℝ≥0 ↦ x u) (t - s) else x t

/-- 1.1 **The reversal is Borel**, jointly in the time and the path. -/
theorem measurable_reverseAt : Measurable fun p : ℝ≥0 × Cadlag ℝ ↦ reverseAt p.1 p.2 := by
  sorry

/-- 1.1 **Duality**: reversed at `t`, a Lévy path has the law of the path stopped at `t`. This is
an equality of measures only; the measurability is `measurable_reverseAt`. -/
theorem map_reverseAt (hQ : LevyProcesses.IsLevyProcess coord Q) (t : ℝ≥0) :
    Q.map (reverseAt t) = Q.map (Cadlag.stop t) := by
  sorry

/-- 1.2 The jumps of a path: `∑ δ_{(s, x s - x(s-))}` over the times `s` where `x` jumps. -/
def jumpPointMeasure (x : Cadlag ℝ) : Measure (ℝ≥0 × ℝ) :=
  Measure.sum fun s : {s : ℝ≥0 // Function.leftLim (fun u : ℝ≥0 ↦ x u) s ≠ x s} ↦
    Measure.dirac ((s : ℝ≥0), x s - Function.leftLim (fun u : ℝ≥0 ↦ x u) s)

/-- 1.2 The jump measure is a Borel function of the path. -/
theorem measurable_jumpPointMeasure : Measurable jumpPointMeasure := by
  sorry

/-- 1.2 **Compensation formula for the jumps** of a Lévy process on `D`: they have compensator
`ds ⊗ ν`, `ν` the Lévy measure (proved here from LevyProcesses 2.1; K14, Theorem 4.4). -/
theorem lintegral_jumpPointMeasure {T : LevyTriplet} (hX : LevyProcesses.IsLevyProcess coord Q)
    (hT : HasLevyTriplet (Q.map (coord 1)) T) {G : ℝ≥0 → Cadlag ℝ → ℝ → ℝ≥0∞}
    (hG : Measurable fun p : ℝ≥0 × Cadlag ℝ × ℝ ↦ G p.1 p.2.1 p.2.2) :
    ∫⁻ x, ∫⁻ p, G p.1 (stopBefore (p.1 : ℝ≥0∞) x) p.2 ∂(jumpPointMeasure x) ∂Q =
      ∫⁻ x, ∫⁻ s in Ioi (0 : ℝ), ∫⁻ r,
        G s.toNNReal (stopBefore (s.toNNReal : ℝ≥0∞) x) r ∂T.levyMeasure ∂volume ∂Q := by
  sorry

/-- 1.3 **The zero set of the drawdown is closed** on a path without negative jumps: there
`S - x` is lower semicontinuous. -/
theorem isClosed_setOf_runningSup_eq {x : Cadlag ℝ}
    (hx : ∀ u : ℝ≥0, Function.leftLim (fun v : ℝ≥0 ↦ x v) u ≤ x u) :
    IsClosed {u : ℝ≥0 | Cadlag.runningSup x u = x u} := by
  sorry

/-- 1.3 **Zero tests on the stopped prefix**: one Borel set `B` such that, on every path without
negative jumps, the drawdown vanishes somewhere on `[r, r']` iff the path stopped at `r'` lies in
`B` (`B`: the infimum of `S - x` over the rational times of `[r, r')` and `r'` is `0`). -/
theorem exists_measurableSet_stop_iff_exists_runningSup_eq (r r' : ℝ≥0) :
    ∃ B : Set (Cadlag ℝ), MeasurableSet B ∧ ∀ x : Cadlag ℝ,
      (∀ u : ℝ≥0, Function.leftLim (fun v : ℝ≥0 ↦ x v) u ≤ x u) →
        ((∃ u ∈ Icc r r', Cadlag.runningSup x u = x u) ↔ Cadlag.stop r' x ∈ B) := by
  sorry

/-- 1.3 **The zero set of `S - X`** is a.s. Lebesgue-null, and no jump of `X` starts from the
running supremum: `X_{u-} = S_{u-}` forces `X_u = X_{u-}` (DLG, p. 20). -/
theorem ae_supZeroSet (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q) :
    ∀ᵐ x ∂Q, volume {s : ℝ | 0 ≤ s ∧ Cadlag.runningSup x s.toNNReal = x s.toNNReal} = 0 ∧
      ∀ u : ℝ≥0, Function.leftLim (fun v : ℝ≥0 ↦ x v) u =
          Function.leftLim (fun v : ℝ≥0 ↦ Cadlag.runningSup x v) u →
        x u = Function.leftLim (fun v : ℝ≥0 ↦ x v) u := by
  sorry

/-! ## Layer 2: a Markov local time and the marked excursions -/

/-- 2.1 The inverse local time `A_z = inf {t | z < ℓ t}`, in `[0, ∞]`: SkorokhodSpace 3.2's
`Cadlag.firstPassage z` of `ℓ` read as a path. -/
def supInverse (ℓ : C(ℝ≥0, ℝ)) (z : ℝ) : ℝ≥0∞ :=
  Cadlag.firstPassage z (Cadlag.ofContinuous ℓ)

/-- 2.1 `A_{z-} = sup_{0 ≤ y < z} A_y`. -/
def supInverseLeft (ℓ : C(ℝ≥0, ℝ)) (z : ℝ) : ℝ≥0∞ :=
  ⨆ (y : ℝ) (_ : 0 ≤ y) (_ : y < z), supInverse ℓ y

/-- 2.1 `L` is a **Markov local time** of `S - X` at `0`: Borel, `0` at `0` and nondecreasing on
every path, a.s. a function of the path stopped at each time, increasing exactly across the zero
set of `S - X`, and additive at its a.s. finite inverse (B96, §IV.2). The constant is free. -/
structure IsSupMarkovLocalTime (Q : Measure (Cadlag ℝ)) (L : Cadlag ℝ → C(ℝ≥0, ℝ)) : Prop where
  measurable : Measurable L
  zero_monotone : ∀ x, L x 0 = 0 ∧ Monotone (L x)
  exists_measurable_stop : ∀ t : ℝ≥0, ∃ G : Cadlag ℝ → ℝ, Measurable G ∧
    ∀ᵐ x ∂Q, L x t = G (Cadlag.stop t x)
  ae_lt_iff : ∀ᵐ x ∂Q, ∀ s t : ℝ≥0, s < t →
    (L x s < L x t ↔ ∃ u ∈ Ioo s t, Cadlag.runningSup x u = x u)
  ae_restart : ∀ z : ℝ, 0 ≤ z → ∀ᵐ x ∂Q, supInverse (L x) z < ⊤ ∧ ∀ s : ℝ≥0,
    L x ((supInverse (L x) z).toNNReal + s) = z + L (restart (supInverse (L x) z).toNNReal x) s

/-- 2.1 B96's count `N_a(t)`: the number of zeros `g < t` of `S - x` with no zero in `(g, g + a]`.
When the zero set is closed (no negative jump, §1.3), these are the left ends of the excursion
intervals of length `> a`; otherwise a left end may lie outside the zero set and go uncounted.
These `g` are `a`-separated, so the set is finite for `a > 0`. -/
def supGapCount (a : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  Set.ncard {g : ℝ≥0 | g < t ∧ Cadlag.runningSup x g = x g ∧
    ∀ u : ℝ≥0, g < u → (u : ℝ) ≤ (g : ℝ) + a → Cadlag.runningSup x u ≠ x u}

/-- 2.1 **The local time by counting** (B96, Theorem IV.4): for some `γ > 0` and some Markov local
time `L`, almost surely `a ^ γ N_a(t) → L_t` as `a ↓ 0`, for every `t` at once. -/
theorem exists_tendsto_supGapCount (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) :
    ∃ L : Cadlag ℝ → C(ℝ≥0, ℝ), IsSupMarkovLocalTime Q L ∧ ∃ γ : ℝ, 0 < γ ∧
      ∀ᵐ x ∂Q, ∀ t : ℝ≥0,
        Tendsto (fun a : ℝ ↦ a ^ γ * supGapCount a x t) (𝓝[>] 0) (𝓝 (L x t)) := by
  sorry

/-- 2.1 **A Markov local time exists**: the first part of `exists_tendsto_supGapCount` (proved
from that target). -/
theorem exists_isSupMarkovLocalTime (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) :
    ∃ L : Cadlag ℝ → C(ℝ≥0, ℝ), IsSupMarkovLocalTime Q L := by
  obtain ⟨L, hL, -⟩ := exists_tendsto_supGapCount hα hQ
  exact ⟨L, hL⟩

/-- 2.2 **Regeneration at the inverse local time**: `restart A_z X` is independent of the path
stopped at `A_z` and has law `Q`. -/
theorem IsSupMarkovLocalTime.lintegral_stop_mul_restart (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) {z : ℝ}
    (hz : 0 ≤ z) {F G : Cadlag ℝ → ℝ≥0∞} (hF : Measurable F) (hG : Measurable G) :
    ∫⁻ x, F (Cadlag.stop (supInverse (L x) z).toNNReal x) *
        G (restart (supInverse (L x) z).toNNReal x) ∂Q =
      (∫⁻ x, F (Cadlag.stop (supInverse (L x) z).toNNReal x) ∂Q) * ∫⁻ x, G x ∂Q := by
  sorry

/-- 2.2 **The ladder law** of a Markov local time: `E exp(-q A_z - λ S_{A_z}) = exp(-z κ°(q, λ))`
for some `κ°`, before `κ°` is computed (3.1). -/
theorem IsSupMarkovLocalTime.exists_ladder (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) :
    ∃ κ : ℝ → ℝ → ℝ, ∀ z q lam : ℝ, 0 ≤ z → 0 ≤ q → 0 ≤ lam →
      ∫⁻ x, ENNReal.ofReal (Real.exp (-(q * (supInverse (L x) z).toReal +
          lam * Cadlag.runningSup x (supInverse (L x) z).toNNReal))) ∂Q =
        ENNReal.ofReal (Real.exp (-(z * κ q lam))) := by
  sorry

/-- 2.3 The excursion below the supremum at local time `z`, with its final jump (DLG, p. 21):
`s ↦ x ((A_{z-} + s) ∧ A_z) - x (A_{z-})`. -/
def supExcursionAt (ℓ : C(ℝ≥0, ℝ)) (z : ℝ) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦
    x (min ((supInverseLeft ℓ z).toNNReal + s) (supInverse ℓ z).toNNReal) -
      x (supInverseLeft ℓ z).toNNReal

/-- 2.3 `∑ δ_{(z, ω_z)}` over the local times `z > 0` with `A_{z-} < A_z < ∞`. -/
def supExcursionPointMeasure (L : Cadlag ℝ → C(ℝ≥0, ℝ)) (x : Cadlag ℝ) :
    Measure (ℝ × Cadlag ℝ) :=
  Measure.sum fun z : {z : ℝ // 0 < z ∧ supInverseLeft (L x) z < supInverse (L x) z ∧
      supInverse (L x) z < ⊤} ↦
    Measure.dirac ((z : ℝ), supExcursionAt (L x) z x)

/-- 2.3 The duration `σ(ω) = inf {t | ω is constant on [t, ∞)}`, `⊤` if there is none. -/
def freezeTime (ω : Cadlag ℝ) : ℝ≥0∞ :=
  ⨅ (t : ℝ≥0) (_ : ∀ r : ℝ≥0, t ≤ r → ω r = ω t), (t : ℝ≥0∞)

/-- 2.3 The duration is Borel (tests at rational times). -/
theorem measurable_freezeTime : Measurable freezeTime := by
  sorry

/-- 2.3 `N*` is the excursion measure of `S - X` that goes with `L`: σ-finite, and the marked
excursions form a Poisson random measure with intensity `Leb|_{(0,∞)} ⊗ N*`. -/
structure IsSupExcursionMeasure (Q : Measure (Cadlag ℝ)) (L : Cadlag ℝ → C(ℝ≥0, ℝ))
    (Nstar : Measure (Cadlag ℝ)) : Prop where
  sigmaFinite : SigmaFinite Nstar
  isPoissonRandomMeasure : SpatialPointProcessFoundations.IsPoissonRandomMeasure Q
    (supExcursionPointMeasure L) ((volume.restrict (Ioi (0 : ℝ))).prod Nstar)

/-- 2.3 **The excursions**: a.s., each is negative inside its gap and nonnegative at its end, and
its duration is the length of the gap. -/
theorem IsSupMarkovLocalTime.ae_supExcursionAt (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) :
    ∀ᵐ x ∂Q, ∀ z : ℝ, 0 < z → supInverseLeft (L x) z < supInverse (L x) z →
      supInverse (L x) z < ⊤ →
        freezeTime (supExcursionAt (L x) z x) = supInverse (L x) z - supInverseLeft (L x) z ∧
        (∀ s : ℝ≥0, 0 < s → (s : ℝ≥0∞) < supInverse (L x) z - supInverseLeft (L x) z →
          supExcursionAt (L x) z x s < 0) ∧
        0 ≤ supExcursionAt (L x) z x
          (supInverse (L x) z - supInverseLeft (L x) z).toNNReal := by
  sorry

/-- 2.3 **The marked excursions below the supremum** form a Poisson random measure: exactly one
`N*` for each Markov local time. -/
theorem IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) :
    ∃! Nstar : Measure (Cadlag ℝ), IsSupExcursionMeasure Q L Nstar := by
  sorry

/-- 2.3 **The support of `N*`**: `ω 0 = 0`, `0 < σ < ∞`, `ω < 0` on `(0, σ)` and `ω σ ≥ 0`. -/
theorem IsSupExcursionMeasure.ae_freezeTime (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L)
    {Nstar : Measure (Cadlag ℝ)} (hN : IsSupExcursionMeasure Q L Nstar) :
    ∀ᵐ ω ∂Nstar, ω 0 = 0 ∧ 0 < freezeTime ω ∧ freezeTime ω < ⊤ ∧
      (∀ s : ℝ≥0, 0 < s → (s : ℝ≥0∞) < freezeTime ω → ω s < 0) ∧
      0 ≤ ω (freezeTime ω).toNNReal := by
  sorry

/-- 2.3 **Compensation formula under `N*`**: a test of the start `A_{z-}`, the path before it and
the excursion, summed over the excursions, has mean `∫ dz ∫ N*(dω)` of the test at `A_z`. -/
theorem IsSupExcursionMeasure.lintegral_supExcursionPointMeasure (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L)
    {Nstar : Measure (Cadlag ℝ)} (hN : IsSupExcursionMeasure Q L Nstar)
    {G : ℝ≥0∞ → Cadlag ℝ → Cadlag ℝ → ℝ≥0∞}
    (hG : Measurable fun p : ℝ≥0∞ × Cadlag ℝ × Cadlag ℝ ↦ G p.1 p.2.1 p.2.2) :
    ∫⁻ x, ∫⁻ p, G (supInverseLeft (L x) p.1) (stopBefore (supInverseLeft (L x) p.1) x) p.2
        ∂(supExcursionPointMeasure L x) ∂Q =
      ∫⁻ x, ∫⁻ z in Ioi (0 : ℝ), ∫⁻ ω,
        G (supInverse (L x) z) (stopBefore (supInverse (L x) z) x) ω ∂Nstar ∂volume ∂Q := by
  sorry

/-- 2.4 `y + x` up to its first passage strictly above `0`, then constant: the excursion below the
supremum after an age at which it is at `y` (`Cadlag.firstPassage`, strict). -/
def stoppedAbove (y : ℝ) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦ y + x (if (s : ℝ≥0∞) < Cadlag.firstPassage (-y) x then s
    else (Cadlag.firstPassage (-y) x).toNNReal)

/-- 2.4 **The Markov property under `N*`**: after `t > 0`, the excursion is `stoppedAbove (ω t)`. -/
theorem IsSupExcursionMeasure.lintegral_stop_mul_shift (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L)
    {Nstar : Measure (Cadlag ℝ)} (hN : IsSupExcursionMeasure Q L Nstar) {t : ℝ≥0} (ht : 0 < t)
    {F G : Cadlag ℝ → ℝ≥0∞} (hF : Measurable F) (hG : Measurable G) :
    ∫⁻ ω in {ω : Cadlag ℝ | (t : ℝ≥0∞) < freezeTime ω},
        F (Cadlag.stop t ω) * G (Cadlag.shift t ω) ∂Nstar =
      ∫⁻ ω in {ω : Cadlag ℝ | (t : ℝ≥0∞) < freezeTime ω},
        F (Cadlag.stop t ω) * ∫⁻ x, G (stoppedAbove (ω t) x) ∂Q ∂Nstar := by
  sorry

/-! ## Layer 3: the ladder exponent, the normalized local time and the ladder process -/

/-- 3.1 `κ(q, λ) = (q - λ^α)/(q^{1/α} - λ)`, `α λ^{α-1}` where `q^{1/α} = λ`. -/
def ladderExponent (α q lam : ℝ) : ℝ :=
  if q ^ (1 / α) = lam then α * lam ^ (α - 1) else (q - lam ^ α) / (q ^ (1 / α) - lam)

/-- 3.1 A check, not a target: the ladder-height marginal `κ(0, λ) = λ^{α-1}`, `λ > 0`. -/
theorem ladderExponent_zero_right {lam : ℝ} (hα : α ∈ Ioo 1 2) (hlam : 0 < lam) :
    ladderExponent α 0 lam = lam ^ (α - 1) := by
  have hα0 : 0 < α := lt_trans zero_lt_one hα.1
  have h1 : (0 : ℝ) ^ (1 / α) = 0 := Real.zero_rpow (one_div_ne_zero hα0.ne')
  have hne : (0 : ℝ) ^ (1 / α) ≠ lam := by rw [h1]; exact hlam.ne
  simp only [ladderExponent, hne, ↓reduceIte]
  rw [h1, zero_sub, zero_sub, neg_div_neg_eq, Real.rpow_sub hlam, Real.rpow_one]

/-- 3.1 **The ladder exponent of a Markov local time** is `b κ` for a constant `b > 0`, which also
multiplies the occupation measure of its excursion measure (proved here from
SpectrallyPositiveLevyProcesses 2.3; B96, Theorem VII.4 (ii), up to its constant). -/
theorem IsSupMarkovLocalTime.exists_pos_ladder (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) :
    ∃ b : ℝ, 0 < b ∧
      (∀ z q lam : ℝ, 0 ≤ z → 0 ≤ q → 0 ≤ lam →
        ∫⁻ x, ENNReal.ofReal (Real.exp (-(q * (supInverse (L x) z).toReal +
            lam * Cadlag.runningSup x (supInverse (L x) z).toNNReal))) ∂Q =
          ENNReal.ofReal (Real.exp (-(z * (b * ladderExponent α q lam))))) ∧
      ∀ Nstar : Measure (Cadlag ℝ), IsSupExcursionMeasure Q L Nstar →
        ∀ B : Set ℝ, MeasurableSet B → B ⊆ Iio 0 →
          ∫⁻ ω, volume {s : ℝ | 0 ≤ s ∧ ENNReal.ofReal s < freezeTime ω ∧ ω s.toNNReal ∈ B}
              ∂Nstar = ENNReal.ofReal b * volume B := by
  sorry

/-- 3.2 `ε⁻¹ Leb {s ∈ [0, t] | S_s - x s < ε}`, approximating the local time of `S - X` at `0`. -/
def supApprox (ε : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  (volume {s : ℝ | s ∈ Icc 0 (t : ℝ) ∧
    Cadlag.runningSup x s.toNNReal - x s.toNNReal < ε}).toReal / ε

/-- 3.2 `L` is the local time of `S - X` at `0`, normalized by its occupation approximation. -/
def IsSupLocalTime (Q : Measure (Cadlag ℝ)) (L : Cadlag ℝ → C(ℝ≥0, ℝ)) : Prop :=
  ∀ t : ℝ≥0, TendstoInMeasure Q (fun (ε : ℝ) (x : Cadlag ℝ) ↦ supApprox ε x t) (𝓝[>] 0)
    fun x ↦ L x t

/-- 3.2 A **good sequence** `ε k ↓ 0`: a.s. convergence at every time at once (DLG, (1.6)). -/
def IsGoodSequence (Q : Measure (Cadlag ℝ)) (L : Cadlag ℝ → C(ℝ≥0, ℝ)) (ε : ℕ → ℝ) : Prop :=
  StrictAnti ε ∧ (∀ k : ℕ, 0 < ε k) ∧ Tendsto ε atTop (𝓝 0) ∧
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0, Tendsto (fun k : ℕ ↦ supApprox (ε k) x t) atTop (𝓝 (L x t))

/-- 3.2 **The normalization**: every Markov local time is a positive multiple of a normalized one;
the constant depends on the Markov local time. -/
theorem IsSupMarkovLocalTime.exists_pos_isSupLocalTime_smul (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupMarkovLocalTime Q L) :
    ∃ b : ℝ, 0 < b ∧ IsSupLocalTime Q fun x ↦ b • L x := by
  sorry

/-- 3.2 **Normalization** (DLG, (1.2)): the occupation measure of `(-∞, 0)` under `N*` is `Leb`. -/
theorem IsSupExcursionMeasure.lintegral_occupation (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L)
    {Nstar : Measure (Cadlag ℝ)} (hN : IsSupExcursionMeasure Q L Nstar) {B : Set ℝ}
    (hB : MeasurableSet B) (hB0 : B ⊆ Iio 0) :
    ∫⁻ ω, volume {s : ℝ | 0 ≤ s ∧ ENNReal.ofReal s < freezeTime ω ∧ ω s.toNNReal ∈ B} ∂Nstar =
      volume B := by
  sorry

/-- 3.2 **The local time at the supremum exists**: Borel, `0` at `0`, nondecreasing, with a good
sequence. -/
theorem exists_isSupLocalTime (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q) :
    ∃ L : Cadlag ℝ → C(ℝ≥0, ℝ), Measurable L ∧ IsSupLocalTime Q L ∧
      (∀ x, L x 0 = 0 ∧ Monotone (L x)) ∧ ∃ ε : ℕ → ℝ, IsGoodSequence Q L ε := by
  sorry

/-- 3.2 **Prefix functionals**: `L_t` is a.s. a Borel function of the path stopped at `t`. -/
theorem IsSupLocalTime.exists_measurable_stop (hL : IsSupLocalTime Q L) (t : ℝ≥0) :
    ∃ G : Cadlag ℝ → ℝ, Measurable G ∧ ∀ᵐ x ∂Q, L x t = G (Cadlag.stop t x) := by
  sorry

/-- 3.2 **Uniqueness**, for any measure. -/
theorem IsSupLocalTime.ae_eq {L' : Cadlag ℝ → C(ℝ≥0, ℝ)} (hL : IsSupLocalTime Q L)
    (hL' : IsSupLocalTime Q L') : ∀ᵐ x ∂Q, L x = L' x := by
  sorry

/-- 3.2 **A normalized local time is a Markov local time** once it is Borel, `0` at `0` and
nondecreasing on every path, so Layer 2 applies to it. -/
theorem IsSupLocalTime.isSupMarkovLocalTime (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L) (hLm : Measurable L)
    (hmono : ∀ x, L x 0 = 0 ∧ Monotone (L x)) : IsSupMarkovLocalTime Q L := by
  sorry

/-- 3.2 **The count, normalized**: §2.1's limit with power `1 - 1/α` and constant `Γ(1/α)`. -/
theorem IsSupLocalTime.tendsto_supGapCount (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L) :
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0, Tendsto (fun a : ℝ ↦ Real.Gamma (1 / α) * a ^ (1 - 1 / α) *
      supGapCount a x t) (𝓝[>] 0) (𝓝 (L x t)) := by
  sorry

/-- 3.3 **The ladder process** `(A_z, J_z = S_{A_z})`: restart and exponent (proved here from
SpectrallyPositiveLevyProcesses 2.3; DLG, Lemma 1.1.2, for the height marginal). -/
theorem IsSupLocalTime.ladder (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hL : IsSupLocalTime Q L) {z : ℝ} (hz : 0 ≤ z) :
    (∀ᵐ x ∂Q, supInverse (L x) z < ⊤ ∧ ∀ s : ℝ≥0,
      L x ((supInverse (L x) z).toNNReal + s) =
        z + L (restart (supInverse (L x) z).toNNReal x) s) ∧
    ∀ q lam : ℝ, 0 ≤ q → 0 ≤ lam →
      ∫⁻ x, ENNReal.ofReal (Real.exp (-(q * (supInverse (L x) z).toReal +
          lam * Cadlag.runningSup x (supInverse (L x) z).toNNReal))) ∂Q =
        ENNReal.ofReal (Real.exp (-(z * ladderExponent α q lam))) := by
  sorry

/-! ## Layer 4: supports, overshoots, records and the duality with `N` -/

/-- 4.1 **`dL` and `dS` have the same support**: `L` increases on `(s, t)` iff `S` does. -/
theorem IsSupLocalTime.ae_lt_iff (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hL : IsSupLocalTime Q L) :
    ∀ᵐ x ∂Q, ∀ s t : ℝ≥0, s < t → (L x s < L x t ↔
      Cadlag.runningSup x s < Function.leftLim (fun u : ℝ≥0 ↦ Cadlag.runningSup x u) t) := by
  sorry

/-- 4.1 **The terminal jump** (DLG, (1.3)), on positive overshoots only:
`N*(f(Δω_σ, ω_σ); ω_σ > 0) = ∫ π(dr) ∫_0^r f(r, z) dz`. -/
theorem IsSupExcursionMeasure.lintegral_terminalJump (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L)
    {Nstar : Measure (Cadlag ℝ)} (hN : IsSupExcursionMeasure Q L Nstar)
    {f : ℝ → ℝ → ℝ≥0∞} (hf : Measurable (Function.uncurry f)) :
    ∫⁻ ω, {ω' : Cadlag ℝ | 0 < ω' (freezeTime ω').toNNReal}.indicator
        (fun ω' ↦ f (ω'.jumpSize (freezeTime ω').toNNReal) (ω' (freezeTime ω').toNNReal)) ω
        ∂Nstar =
      ∫⁻ r in Ioi (0 : ℝ), (∫⁻ z in Ioc 0 r, f r z) *
        ENNReal.ofReal (r ^ (-1 - α) / Real.Gamma (-α)) := by
  sorry

/-- 4.2 The number of jumps of `S` of size in `(δ, u]` on `[0, t]` (a count of record jumps for
`0 < δ < u`). -/
def recordJumpCount (δ u : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  Set.ncard {s : ℝ≥0 | s ≤ t ∧ δ < (Cadlag.runningSup x).jumpSize s ∧
    (Cadlag.runningSup x).jumpSize s ≤ u}

/-- 4.2 For `0 < δ < u`, `w(δ, u) = ∫ ((r - δ)⁺ ∧ (u - δ)) π(dr)`, `π(dr) = r^{-1-α}/Γ(-α) dr`,
the rate of record jumps of size in `(δ, u]` per unit of local time. -/
def recordWeight (α δ u : ℝ) : ℝ :=
  ∫ r in Ioi δ, min (r - δ) (u - δ) * (r ^ (-1 - α) / Real.Gamma (-α))

/-- 4.2 **The record-jump approximation** (DLG, (2.10)). -/
theorem IsSupLocalTime.tendsto_recordJumpCount (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L) {u : ℝ} (hu : 0 < u)
    (t : ℝ≥0) :
    ∀ᵐ x ∂Q, Tendsto (fun δ : ℝ ↦ recordJumpCount δ u x t / recordWeight α δ u) (𝓝[>] 0)
      (𝓝 (L x t)) := by
  sorry

/-- 4.3 **Duality between `N` and the ladder process** (DLG, Proposition 1.1.4). -/
theorem lintegral_reverseAt_excursion (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hL : IsSupLocalTime Q L) {F : Cadlag ℝ → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal, F (reverseAt t.toNNReal ω) ∂volume ∂N =
      ∫⁻ x, ∫⁻ z in Ioi (0 : ℝ), F (Cadlag.stop (supInverse (L x) z).toNNReal x) ∂volume ∂Q := by
  sorry

end TauCetiRoadmap.StableSupremumLadder
