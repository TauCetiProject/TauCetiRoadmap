import Mathlib

/-!
# Liénard systems and the van der Pol oscillator: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body.

The Liénard plane is `ℝ × ℝ` with points `z = (x, y)`. For `f : ℝ → ℝ` the Liénard field is
`(x, y) ↦ (y − f x, −x)`, and the van der Pol field with parameter `μ` in the phase plane
`(x, x')` is `(x, v) ↦ (v, μ (1 − x²) v − x)`. Solutions are Mathlib integral curves: a forward
solution is a curve `γ` with `IsIntegralCurveOn γ (fun _ ↦ F) (Set.Ici 0)`, a complete solution
one with `IsIntegralCurve γ (fun _ ↦ F)`. The positive `y`-axis `{(0, y) | y > 0}` is `L⁺` in the
README.

The definitions `forwardSolutions`, `IsLyapunovStable` and `IsGloballyAsymptoticallyStable` are
copied verbatim from LyapunovStabilityOfODEs (its 1.1 to 1.3).
-/

noncomputable section

open Filter Topology Metric Set

namespace TauCetiRoadmap.LienardSystemsAndTheVanDerPolOscillator

section Copied

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 1.2 The forward solutions of `x' = f x` from `x` (copied verbatim from
LyapunovStabilityOfODEs 1.1). -/
def forwardSolutions (f : E → E) (x : E) : Set (ℝ → E) :=
  {γ | γ 0 = x ∧ IsIntegralCurveOn γ (fun _ ↦ f) (Ici 0)}

/-- 1.3 Lyapunov stability (copied verbatim from LyapunovStabilityOfODEs 1.2). -/
def IsLyapunovStable (f : E → E) (x₀ : E) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, dist x x₀ < δ →
    (forwardSolutions f x).Nonempty ∧
      ∀ γ ∈ forwardSolutions f x, ∀ t, 0 ≤ t → dist (γ t) x₀ < ε

/-- 1.3 Global asymptotic stability (copied verbatim from LyapunovStabilityOfODEs 1.3). -/
def IsGloballyAsymptoticallyStable (f : E → E) (x₀ : E) : Prop :=
  IsLyapunovStable f x₀ ∧ ∀ x,
    (forwardSolutions f x).Nonempty ∧ ∀ γ ∈ forwardSolutions f x, Tendsto γ atTop (𝓝 x₀)

end Copied

/-! ## Layer 1: the Liénard plane -/

/-- 1.1 The Liénard field `(x, y) ↦ (y − f x, −x)` of the characteristic `f`. -/
def lienardField (f : ℝ → ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (z.2 - f z.1, -z.1)

/-- 1.2 **Forward solutions.** For a continuously differentiable `f` with `x f x` bounded below
by `−c`, there is a forward solution of the Liénard field from every point, two forward solutions
from one point agree on `[0, ∞)`, and `x² + y²` grows at most like `2 c t`. -/
theorem forwardSolutions_lienardField {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f) {c : ℝ}
    (hc : ∀ x, -c ≤ x * f x) (z : ℝ × ℝ) :
    (forwardSolutions (lienardField f) z).Nonempty ∧
      (∀ γ₁ ∈ forwardSolutions (lienardField f) z, ∀ γ₂ ∈ forwardSolutions (lienardField f) z,
        EqOn γ₁ γ₂ (Ici 0)) ∧
      ∀ γ ∈ forwardSolutions (lienardField f) z, ∀ t, 0 ≤ t →
        (γ t).1 ^ 2 + (γ t).2 ^ 2 ≤ z.1 ^ 2 + z.2 ^ 2 + 2 * c * t := sorry

/-- 1.3 **Global attraction of the origin** (Teschl, Theorem 7.5). If `x f x ≥ 0` for all `x`
and `x f x > 0` for `0 < |x| < ε`, the origin is globally asymptotically stable. The route
applies `isGloballyAsymptoticallyStable_of_lyapunov` of LyapunovStabilityOfODEs 3.4. -/
theorem isGloballyAsymptoticallyStable_lienardField {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f)
    (hnn : ∀ x, 0 ≤ x * f x) {ε : ℝ} (hε : 0 < ε)
    (hpos : ∀ x, 0 < |x| → |x| < ε → 0 < x * f x) :
    IsGloballyAsymptoticallyStable (lienardField f) 0 := sorry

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
`forwardSolutions (lienardField f) z` when that set is nonempty, the constant curve otherwise. -/
def lienardOrbit (f : ℝ → ℝ) (z : ℝ × ℝ) : ℝ → ℝ × ℝ :=
  if h : (forwardSolutions (lienardField f) z).Nonempty then h.choose else fun _ ↦ z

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
