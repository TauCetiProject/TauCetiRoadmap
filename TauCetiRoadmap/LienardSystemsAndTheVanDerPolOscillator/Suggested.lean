import Mathlib
import TauCeti.Analysis.ODE.APrioriBound
import TauCeti.Analysis.ODE.LyapunovStability.Basic

/-!
# Liénard systems and the van der Pol oscillator: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, together with the definitions they need; every
definition has a real body. Each target is stated with `sorry`; 1.2 is a consequence of Tau Ceti
and Mathlib and is proved here.

The Liénard plane is `ℝ × ℝ` with points `z = (x, y)`. For `f : ℝ → ℝ` the Liénard field is
`(x, y) ↦ (y − f x, −x)`, and the van der Pol field with parameter `μ` in the phase plane
`(x, x')` is `(x, v) ↦ (v, μ (1 − x²) v − x)`. Solutions are Mathlib integral curves: a forward
solution is a curve `γ` with `IsIntegralCurveOn γ (fun _ ↦ F) (Set.Ici 0)`, a complete solution
one with `IsIntegralCurve γ (fun _ ↦ F)`. The positive `y`-axis `{(0, y) | y > 0}` is `L⁺` in the
README.

Forward solutions and global asymptotic stability are Tau Ceti's `TauCeti.forwardSolutions` and
`TauCeti.IsGloballyAsymptoticallyStable` (`TauCeti.Analysis.ODE.LyapunovStability.Basic`).
-/

noncomputable section

open Filter Topology Metric Set
open scoped Manifold

namespace TauCetiRoadmap.LienardSystemsAndTheVanDerPolOscillator

/-! ## Layer 1: the Liénard plane -/

/-- 1.1 The Liénard field `(x, y) ↦ (y − f x, −x)` of the characteristic `f`. -/
def lienardField (f : ℝ → ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (z.2 - f z.1, -z.1)

/-- 1.2 **Forward solutions.** For a continuously differentiable `f` with `x f x` bounded below
by `−c`, there is a forward solution of the Liénard field from every point, two forward solutions
from one point agree on `[0, ∞)`, and `x² + y²` grows at most like `2 c t`. A consequence of
Tau Ceti and Mathlib, proved here; not a target. -/
theorem forwardSolutions_lienardField {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f) {c : ℝ}
    (hc : ∀ x, -c ≤ x * f x) (z : ℝ × ℝ) :
    (TauCeti.forwardSolutions (lienardField f) z).Nonempty ∧
      (∀ γ₁ ∈ TauCeti.forwardSolutions (lienardField f) z,
        ∀ γ₂ ∈ TauCeti.forwardSolutions (lienardField f) z, EqOn γ₁ γ₂ (Ici 0)) ∧
      ∀ γ ∈ TauCeti.forwardSolutions (lienardField f) z, ∀ t, 0 ≤ t →
        (γ t).1 ^ 2 + (γ t).2 ^ 2 ≤ z.1 ^ 2 + z.2 ^ 2 + 2 * c * t := by
  have hF : ContDiff ℝ 1 (lienardField f) :=
    (contDiff_snd.sub (hf.comp contDiff_fst)).prodMk contDiff_fst.neg
  -- The energy bound on `[0, b]` for a solution on any set containing `[0, b]`.
  have energy : ∀ {γ : ℝ → ℝ × ℝ} {s : Set ℝ} {b t : ℝ},
      IsIntegralCurveOn γ (fun _ ↦ lienardField f) s → Icc 0 b ⊆ s → t ∈ Icc 0 b →
      (γ t).1 ^ 2 + (γ t).2 ^ 2 ≤ (γ 0).1 ^ 2 + (γ 0).2 ^ 2 + 2 * c * t := by
    intro γ s b t hγ hs ht
    have hd : ∀ u ∈ Icc 0 b, HasDerivWithinAt (fun u ↦ (γ u).1 ^ 2 + (γ u).2 ^ 2)
        (-2 * ((γ u).1 * f (γ u).1)) (Icc 0 b) u := by
      intro u hu
      have h := (hγ u (hs hu)).mono hs
      convert ((hasFDerivAt_fst.comp_hasDerivWithinAt u h).pow 2).add
        ((hasFDerivAt_snd.comp_hasDerivWithinAt u h).pow 2) using 1
      · rfl
      · simp [lienardField]; ring
    refine image_le_of_deriv_right_le_deriv_boundary
      (f' := fun u ↦ -2 * ((γ u).1 * f (γ u).1))
      (B := fun u ↦ (γ 0).1 ^ 2 + (γ 0).2 ^ 2 + 2 * c * u) (B' := fun _ ↦ 2 * c)
      (fun u hu ↦ (hd u hu).continuousWithinAt) (fun u hu ↦ ?_) (by simp) (by fun_prop)
      (fun u _ ↦ ?_) (fun u _ ↦ by nlinarith [hc (γ u).1]) ht
    · exact (hd u (Ico_subset_Icc_self hu)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hu)
    · simpa using (((hasDerivAt_id u).const_mul (2 * c)).const_add
        ((γ 0).1 ^ 2 + (γ 0).2 ^ 2)).hasDerivWithinAt
  refine ⟨?_, fun γ₁ h₁ γ₂ h₂ ↦ TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt h₁ h₂
    fun _ _ ↦ hF.contDiffAt, fun γ hγ t ht ↦ ?_⟩
  swap
  · rw [← hγ.1]; exact energy hγ.2 Icc_subset_Ici_self ⟨ht, le_rfl⟩
  -- Existence: the maximal integral curve is defined on `[0, ∞)` by the escape lemma.
  set η := maximalIntegralCurve (I := 𝓘(ℝ, ℝ × ℝ)) (fun y ↦ lienardField f y) z
  have hη := hF.isIntegralCurveOn_maximalIntegralCurve z
  have hvM := contMDiff_vectorSpace_iff_contDiff (V := fun y ↦ lienardField f y) |>.2 hF
  have h0 := zero_mem_maximalIntegralCurveInterval (x := z) hvM.contMDiffAt
  have hJ : Ici 0 ⊆ maximalIntegralCurveInterval (I := 𝓘(ℝ, ℝ × ℝ))
      (fun y ↦ lienardField f y) z := fun T hT ↦ by
    refine mem_maximalIntegralCurveInterval_of_isCompact_of_mapsTo_Ico hvM
      (isCompact_closedBall 0 √(z.1 ^ 2 + z.2 ^ 2 + 2 * |c| * T)) hT fun u ⟨huJ, hu⟩ ↦ ?_
    have hE := energy hη (ordConnected_maximalIntegralCurveInterval.out h0 huJ) ⟨hu.1, le_rfl⟩
    have hz : η 0 = z := maximalIntegralCurve_zero
    change (η u).1 ^ 2 + (η u).2 ^ 2 ≤ (η 0).1 ^ 2 + (η 0).2 ^ 2 + 2 * c * u at hE
    rw [hz] at hE
    change η u ∈ _
    rw [mem_closedBall, dist_zero_right, Prod.norm_def]
    have : c * u ≤ |c| * T := by nlinarith [le_abs_self c, abs_nonneg c, hu.1, hu.2.le]
    refine max_le (Real.le_sqrt_of_sq_le ?_) (Real.le_sqrt_of_sq_le ?_) <;>
      rw [Real.norm_eq_abs, sq_abs] <;> nlinarith [sq_nonneg (η u).1, sq_nonneg (η u).2]
  exact ⟨η, maximalIntegralCurve_zero, hη.mono hJ⟩

/-- 1.3 **Global attraction of the origin** (Teschl, Theorem 7.5). If `x f x ≥ 0` for all `x`
and `x f x > 0` for `0 < |x| < ε`, the origin is globally asymptotically stable. The route
applies `isGloballyAsymptoticallyStable_of_lyapunov` of LyapunovStabilityOfODEs 3.4. -/
theorem isGloballyAsymptoticallyStable_lienardField {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f)
    (hnn : ∀ x, 0 ≤ x * f x) {ε : ℝ} (hε : 0 < ε)
    (hpos : ∀ x, 0 < |x| → |x| < ε → 0 < x * f x) :
    TauCeti.IsGloballyAsymptoticallyStable (lienardField f) 0 := sorry

/-! ## Layer 2: the half-return map -/

/-- 2.1 The standing hypotheses on the characteristic: `f` is continuously differentiable and
odd, negative on `(0, a)`, positive on `(a, ∞)`, and monotone on `[a, ∞)`, for some `a > 0`. -/
structure IsLienardCharacteristic (f : ℝ → ℝ) (a : ℝ) : Prop where
  contDiff : ContDiff ℝ 1 f
  odd : ∀ x, f (-x) = -f x
  pos_a : 0 < a
  neg_of_lt : ∀ x, 0 < x → x < a → f x < 0
  pos_of_gt : ∀ x, a < x → 0 < f x
  monotoneOn : MonotoneOn f (Ici a)

open scoped Classical in
/-- 2.1 A forward solution of the Liénard field from `z`: the chosen element of
`TauCeti.forwardSolutions (lienardField f) z` when that set is nonempty, the constant curve
otherwise. -/
def lienardOrbit (f : ℝ → ℝ) (z : ℝ × ℝ) : ℝ → ℝ × ℝ :=
  if h : (TauCeti.forwardSolutions (lienardField f) z).Nonempty then h.choose else fun _ ↦ z

/-- 2.1 The first positive time at which the solution from `(0, y₀)` is back on the `y`-axis. -/
def halfReturnTime (f : ℝ → ℝ) (y₀ : ℝ) : ℝ :=
  sInf {t | 0 < t ∧ (lienardOrbit f (0, y₀) t).1 = 0}

/-- 2.1 The half-return map: the `y`-coordinate of the solution from `(0, y₀)` at its first
positive return to the `y`-axis. -/
def halfReturn (f : ℝ → ℝ) (y₀ : ℝ) : ℝ :=
  (lienardOrbit f (0, y₀) (halfReturnTime f y₀)).2

/-- 2.1 **The half-return map is defined** (Teschl, Lemmas 7.6 and 7.7). The solution from a
point `(0, y₀)` of `L⁺` stays in the right half-plane until a first positive time, at which it
lies on the negative `y`-axis. -/
theorem halfReturn_spec {f : ℝ → ℝ} {a : ℝ} (hf : IsLienardCharacteristic f a) {y₀ : ℝ}
    (hy₀ : 0 < y₀) :
    0 < halfReturnTime f y₀ ∧ halfReturn f y₀ < 0 ∧
      lienardOrbit f (0, y₀) (halfReturnTime f y₀) = (0, halfReturn f y₀) ∧
      ∀ t ∈ Ioo 0 (halfReturnTime f y₀), 0 < (lienardOrbit f (0, y₀) t).1 := sorry

/-- 2.2 **Every solution other than the origin reaches `L⁺`** (Teschl, Lemma 7.7). -/
theorem exists_mem_posAxis {f : ℝ → ℝ} {a : ℝ} (hf : IsLienardCharacteristic f a)
    {γ : ℝ → ℝ × ℝ} (hγ : IsIntegralCurveOn γ (fun _ ↦ lienardField f) (Ici 0))
    (h0 : γ 0 ≠ 0) : ∃ t, 0 ≤ t ∧ (γ t).1 = 0 ∧ 0 < (γ t).2 := sorry

/-- 2.3 **Half-orbits are nested**: the half-return map is strictly decreasing on `(0, ∞)`. -/
theorem strictAntiOn_halfReturn {f : ℝ → ℝ} {a : ℝ} (hf : IsLienardCharacteristic f a) :
    StrictAntiOn (halfReturn f) (Ioi 0) := sorry

/-- 2.4 **The energy change changes sign once** (Teschl, (7.28) to (7.31) and the paragraph
before Theorem 7.8). There is `y₁ > 0` such that the half-return map increases `y²` from every
`y ∈ (0, y₁)` and decreases it from every `y > y₁`. -/
theorem exists_sign_change_halfReturn {f : ℝ → ℝ} {a : ℝ} (hf : IsLienardCharacteristic f a) :
    ∃ y₁, 0 < y₁ ∧ ∀ y, 0 < y →
      (y < y₁ → y ^ 2 < halfReturn f y ^ 2) ∧ (y₁ < y → halfReturn f y ^ 2 < y ^ 2) := sorry

/-! ## Layer 3: Liénard's theorem -/

/-- 3.1 **Liénard's theorem: existence and uniqueness of the cycle** (Teschl, Theorem 7.8). The
Liénard field has a nonconstant periodic solution, and every nonconstant periodic solution has
the same range. -/
theorem exists_periodic_unique_lienardField {f : ℝ → ℝ} {a : ℝ}
    (hf : IsLienardCharacteristic f a) :
    ∃ η : ℝ → ℝ × ℝ, ∃ T : ℝ, 0 < T ∧ IsIntegralCurve η (fun _ ↦ lienardField f) ∧
      Function.Periodic η T ∧ η 0 ≠ 0 ∧
      ∀ ζ : ℝ → ℝ × ℝ, ∀ S : ℝ, 0 < S → IsIntegralCurve ζ (fun _ ↦ lienardField f) →
        Function.Periodic ζ S → ζ 0 ≠ 0 → range ζ = range η := sorry

/-- 3.2 **Liénard's theorem: global attraction** (Teschl, Theorem 7.8). Every forward solution
other than the origin approaches a nonconstant periodic solution `η`, and its ω-limit set is the
range of `η`. -/
theorem tendsto_infDist_range_lienardField {f : ℝ → ℝ} {a : ℝ}
    (hf : IsLienardCharacteristic f a) {η : ℝ → ℝ × ℝ} {T : ℝ} (hT : 0 < T)
    (hη : IsIntegralCurve η (fun _ ↦ lienardField f)) (hper : Function.Periodic η T)
    (hη0 : η 0 ≠ 0) {γ : ℝ → ℝ × ℝ}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ lienardField f) (Ici 0)) (hγ0 : γ 0 ≠ 0) :
    Tendsto (fun t ↦ infDist (γ t) (range η)) atTop (𝓝 0) ∧
      {y | MapClusterPt y atTop γ} = range η := sorry

/-! ## Layer 4: the van der Pol oscillator -/

/-- 4.1 The van der Pol field in the phase plane `(x, x')`: `x'' − μ (1 − x²) x' + x = 0`. -/
def vanDerPolField (μ : ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (z.2, μ * (1 - z.1 ^ 2) * z.2 - z.1)

/-- 4.1 **The van der Pol limit cycle** (Teschl, after Theorem 7.8). For every `μ > 0` the van der
Pol equation has a nonconstant periodic solution, every nonconstant periodic solution has the
same range, and every forward solution other than the origin approaches it. -/
theorem exists_limitCycle_vanDerPolField {μ : ℝ} (hμ : 0 < μ) :
    ∃ η : ℝ → ℝ × ℝ, ∃ T : ℝ, 0 < T ∧ IsIntegralCurve η (fun _ ↦ vanDerPolField μ) ∧
      Function.Periodic η T ∧ η 0 ≠ 0 ∧
      (∀ ζ : ℝ → ℝ × ℝ, ∀ S : ℝ, 0 < S → IsIntegralCurve ζ (fun _ ↦ vanDerPolField μ) →
        Function.Periodic ζ S → ζ 0 ≠ 0 → range ζ = range η) ∧
      ∀ γ : ℝ → ℝ × ℝ, IsIntegralCurveOn γ (fun _ ↦ vanDerPolField μ) (Ici 0) → γ 0 ≠ 0 →
        Tendsto (fun t ↦ infDist (γ t) (range η)) atTop (𝓝 0) := sorry

/-- 4.2 **The amplitude of the van der Pol cycle tends to 2.** There are `K` and `μ₀ > 0` such
that for `0 < μ ≤ μ₀` every point `(x, x')` of every nonconstant periodic solution satisfies
`|√(x² + x'²) − 2| ≤ K μ`. -/
theorem abs_sqrt_sub_two_le_vanDerPolField :
    ∃ K μ₀ : ℝ, 0 < μ₀ ∧ ∀ μ : ℝ, 0 < μ → μ ≤ μ₀ →
      ∀ η : ℝ → ℝ × ℝ, ∀ T : ℝ, 0 < T → IsIntegralCurve η (fun _ ↦ vanDerPolField μ) →
        Function.Periodic η T → η 0 ≠ 0 →
          ∀ t, |√((η t).1 ^ 2 + (η t).2 ^ 2) - 2| ≤ K * μ := sorry

end TauCetiRoadmap.LienardSystemsAndTheVanDerPolOscillator
