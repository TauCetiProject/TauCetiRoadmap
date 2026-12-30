module
public import Mathlib
public import TauCeti.Probability.LevyProcesses.Basic
public import TauCeti.Probability.Process.Filtration.Measurable
public import TauCeti.Probability.Process.SkorokhodSpace.Basic
public import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation

/-!
# Scale functions and two-sided exit

This file is not the roadmap. The README is definitive. These suggested forms
are not an exhaustive checklist. Theorems are targets. The coordinate space,
passages and spectral predicate specialize SkorokhodSpace and
SpectrallyPositiveLevyProcesses to the library carrier. Driver uses the three
fields of IsSpectrallyPositive with TauCeti.IsLevyProcess on TauCeti.Cadlag ℝ.
The functions psi and phi are logLaplace and logLaplaceRightInv applied to
the time-one law. To use these declarations after import,
activate `attribute [local instance] TauCetiRoadmap.LevyScaleFunctions.coordSpace`.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped ENNReal NNReal Topology

namespace TauCetiRoadmap.LevyScaleFunctions

/-- Coordinate space of SkorokhodSpace §1.4. -/
local instance coordSpace : MeasurableSpace (Cadlag ℝ) :=
  MeasurableSpace.comap (fun w : Cadlag ℝ ↦ (w : ℝ≥0 → ℝ)) inferInstance

/-- The path w is the process with positive jumps. The process of interest is x − w. -/
structure Driver (Q : Measure (Cadlag ℝ)) : Prop where
  isLevyProcess : IsLevyProcess (fun t (w : Cadlag ℝ) ↦ w t) Q
  ae_leftLim_le : ∀ᵐ w : Cadlag ℝ ∂Q, ∀ t : ℝ≥0, Function.leftLim (⇑w) t ≤ w t
  not_ae_monotone : ¬ (∀ᵐ w : Cadlag ℝ ∂Q, Monotone (⇑w))

/-- The probability normalization already follows from the pinned process predicate. -/
lemma Driver.probability {Q : Measure (Cadlag ℝ)} (h : Driver Q) : IsProbabilityMeasure Q :=
  h.isLevyProcess.toIsLevyProcessInLaw.isProbabilityMeasure

/-- SpectrallyPositiveLevyProcesses §1.2 in law. -/
def psi (Q : Measure (Cadlag ℝ)) (s : ℝ) : ℝ :=
  cgf id (Q.map (fun w ↦ w 1)) (-s)

/-- Largest root, including the case q = 0. -/
def phi (Q : Measure (Cadlag ℝ)) (q : ℝ) : ℝ :=
  sSup {s : ℝ | 0 ≤ s ∧ psi Q s = q}

/-- §1.2. The scale function includes the right value at the origin. -/
structure IsScale (Q : Measure (Cadlag ℝ)) (q : ℝ) (W : ℝ → ℝ) : Prop where
  neg : ∀ x : ℝ, x < 0 → W x = 0
  mono : Monotone W
  cont : ContinuousOn W (Ici 0)
  pos : ∀ x : ℝ, 0 < x → 0 < W x
  finite : ∀ s : ℝ, phi Q q < s →
    IntegrableOn (fun y : ℝ ↦ Real.exp (-(s * y)) * W y) (Ioi 0)
  transform : ∀ s : ℝ, phi Q q < s →
    (∫ y in Ioi (0 : ℝ), Real.exp (-(s * y)) * W y) = (psi Q s - q)⁻¹

variable {Q : Measure (Cadlag ℝ)} {q r x b : ℝ} {W V : ℝ → ℝ}

/-- §1.1. The tilted potential measure, including any atom at zero. -/
theorem potential (h : Driver Q) (hq : 0 ≤ q) :
    ∃! U : Measure ℝ≥0, IsLocallyFiniteMeasure U ∧
      (∀ y : ℝ≥0, 0 < y → U {y} = 0 ∧ 0 < U (Iic y)) ∧
      ∀ s > (0 : ℝ), Integrable (fun y : ℝ≥0 ↦ Real.exp (-(s * y))) U ∧
        laplaceTransform U s = s / (psi Q (s + phi Q q) - q) := by sorry

/-- §1.2. Existence also at zero discount. -/
theorem existsUnique_scale (h : Driver Q) (hq : 0 ≤ q) : ∃! W, IsScale Q q W := by sorry

open Classical in
/-- §1.2. A total choice whose body only uses the defining predicate. -/
noncomputable def scaleFn (Q : Measure (Cadlag ℝ)) (q : ℝ) : ℝ → ℝ :=
  if h : ∃ W, IsScale Q q W then Classical.choose h else 0

/-- §1.2. Check the choice against the proposed existence theorem. -/
lemma scaleFn_spec (h : Driver Q) (hq : 0 ≤ q) : IsScale Q q (scaleFn Q q) := by
  have he := (existsUnique_scale h hq).exists
  rw [scaleFn, dite_eq_left he]
  exact Classical.choose_spec he

/-- §1.2. Identify the mass function used in the two Tauberian applications. -/
theorem scale_eq_mass (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W)
    {U : Measure ℝ≥0}
    (hu : ∀ s > (0 : ℝ), Integrable (fun y : ℝ≥0 ↦ Real.exp (-(s * y))) U ∧
      laplaceTransform U s = s / (psi Q (s + phi Q q) - q)) (x : ℝ) :
    W x = Real.exp (phi Q q * x) * U.real {y : ℝ≥0 | (y : ℝ) ≤ x} := by sorry

/-- §1.2. Drift in the bounded-variation case controls the atom. -/
theorem origin (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W) :
    Tendsto (fun s : ℝ ↦ s / psi Q s) atTop (𝓝 (W 0)) := by sorry

/-- §1.2. The two origin values using the supplier's dichotomy for ψ(s)/s. -/
theorem origin_cases (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W) :
    (Tendsto (fun s : ℝ ↦ psi Q s / s) atTop atTop → W 0 = 0) ∧
    ∀ d > (0 : ℝ), Tendsto (fun s : ℝ ↦ psi Q s / s) atTop (𝓝 d) → W 0 = d⁻¹ := by sorry

/-- §1.3. Renewal in the killing rate. -/
theorem renewal (h : Driver Q) (hr : 0 ≤ r) (hq : 0 ≤ q)
    (hw : IsScale Q q W) (hv : IsScale Q r V) (x : ℝ) :
    W x - V x = (q - r) * ∫ y in Ioc 0 x, W (x - y) * V y := by sorry

/-- §1.3. Compact uniformity down to zero. -/
theorem discount_limit (h : Driver Q) {K : Set ℝ} (hk : IsCompact K) :
    TendstoUniformlyOn (scaleFn Q) (scaleFn Q 0) (𝓝[>] 0) K := by sorry

/-- §1.3. Monotonicity in the discount at every spatial argument. -/
theorem discount_mono (h : Driver Q) (hr : 0 ≤ r) (hq : r ≤ q) :
    scaleFn Q r ≤ scaleFn Q q := by sorry

/-- §2.1. First strict upper passage. -/
def up (x b : ℝ) (w : Cadlag ℝ) : ℝ≥0∞ :=
  ⨅ t : ℝ≥0, ⨅ (_ : b < x - w t), (t : ℝ≥0∞)

/-- §2.1. First strict lower passage. -/
def down (x : ℝ) (w : Cadlag ℝ) : ℝ≥0∞ :=
  ⨅ t : ℝ≥0, ⨅ (_ : x - w t < 0), (t : ℝ≥0∞)

/-- §2.1. The winning time is always finite on the paying event. -/
def pay (q : ℝ) (τ σ : ℝ≥0∞) : ℝ :=
  if τ < σ then Real.exp (-(q * τ.toReal)) else 0

/-- §2.1. The right-continuous hull from SpectrallyPositiveLevyProcesses §2.1. -/
def history : Filtration ℝ≥0 (inferInstance : MeasurableSpace (Cadlag ℝ)) :=
  (Filtration.naturalOfMeasurable (fun (t : ℝ≥0) (w : Cadlag ℝ) ↦ w t)
    (fun t ↦ (measurable_pi_apply t).comp
      (show Measurable (fun w : Cadlag ℝ ↦ (w : ℝ≥0 → ℝ)) from Measurable.of_comap_le le_rfl))).rightCont

/-- §2.1. Strict passages on the coordinate space, before choosing a law. -/
theorem measurable_passages :
    Measurable (fun p : ℝ × ℝ × Cadlag ℝ ↦ up p.1 p.2.1 p.2.2) ∧
    Measurable (fun p : ℝ × Cadlag ℝ ↦ down p.1 p.2) ∧
    ∀ x b : ℝ, IsStoppingTime history (fun w ↦ (up x b w : WithTop ℝ≥0)) ∧
      IsStoppingTime history (fun w ↦ (down x w : WithTop ℝ≥0)) := by sorry

/-- §2.1. Check that zero discount counts precisely the strict wins. -/
lemma pay_zero {τ σ : Cadlag ℝ → ℝ≥0∞}
    (ht : Measurable τ) (hs : Measurable σ) :
    (∫ w, pay 0 (τ w) (σ w) ∂Q) = Q.real {w | τ w < σ w} := by
  simpa [pay, Set.indicator] using
    (integral_indicator_one (μ := Q) (measurableSet_lt ht hs))

/-- §2.1. Starting on either boundary is allowed. -/
theorem passages (h : Driver Q) (hb : 0 < b) (hx : x ∈ Icc 0 b) :
    Integrable (fun w ↦ (min (up x b w) (down x w)).toReal) Q ∧
    ∀ᵐ w ∂Q, min (up x b w) (down x w) < ⊤ ∧ up x b w ≠ down x w := by sorry

/-- §2.1. Restart after lower exit, retaining the time and exit position. -/
theorem lower_restart (h : Driver Q) (hb : 0 < b) (hx : x ∈ Icc 0 b)
    {C : Set (ℝ≥0∞ × ℝ)} (hc : MeasurableSet C) :
    let E := {w : Cadlag ℝ | down x w < up x b w ∧
      (down x w, x - w (down x w).toNNReal) ∈ C}
    let post := fun w : Cadlag ℝ ↦ Cadlag.ofFun fun t ↦
      w ((down x w).toNNReal + t) - w (down x w).toNNReal
    (Q.restrict E).map post = (Q E) • Q := by sorry

/-- §2.2. Time integrand of the killed resolvent. -/
def occ (Q : Measure (Cadlag ℝ)) (q x : ℝ) (τ : Cadlag ℝ → ℝ≥0∞)
    (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  Real.exp (-(q * t)) *
    ∫ w, if ENNReal.ofReal t < τ w then f (x - w t.toNNReal) else 0 ∂Q

/-- §2.2. Occupation below the upper boundary. -/
theorem half_line (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W) (hx : x ≤ b)
    {f : ℝ → ℝ} (hf : Measurable f) (hb : ∃ M : ℝ, ∀ y, |f y| ≤ M) (hc : HasCompactSupport f) :
    IntegrableOn (occ Q q x (up x b) f) (Ioi 0) ∧
    (∫ t in Ioi (0 : ℝ), occ Q q x (up x b) f t) =
      ∫ y in Iic b, (Real.exp (-(phi Q q * (b - x))) * W (b - y) - W (x - y)) * f y :=
  by sorry

/-- §2.3. Second scale function on the nonnegative axis. -/
def Z (q : ℝ) (W : ℝ → ℝ) (x : ℝ) : ℝ :=
  1 + q * ∫ y in Ioc 0 x, W y

/-- §2.3. Both exits, with strict passage even at zero discount. -/
theorem exits (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W) (hb : 0 < b)
    (hx : x ∈ Icc 0 b) :
    (∫ w, pay q (up x b w) (down x w) ∂Q) = W x / W b ∧
    (∫ w, pay q (down x w) (up x b w) ∂Q) = Z q W x - W x / W b * Z q W b := by sorry

/-- §2.3. The resolvent between the barriers. -/
theorem interval (h : Driver Q) (hq : 0 ≤ q) (hw : IsScale Q q W) (hb : 0 < b)
    (hx : x ∈ Icc 0 b) {f : ℝ → ℝ} (hf : Measurable f)
    (hf' : ∃ M : ℝ, ∀ y ∈ Icc 0 b, |f y| ≤ M) :
    IntegrableOn (occ Q q x (up x b ⊓ down x) f) (Ioi 0) ∧
    (∫ t in Ioi (0 : ℝ), occ Q q x (up x b ⊓ down x) f t) =
      ∫ y in Icc 0 b, (W x / W b * W (b - y) - W (x - y)) * f y := by sorry

/-- §3.1. Reciprocal-scale transform at zero discount for zero largest root. -/
def H (Q : Measure (Cadlag ℝ)) (t : ℝ) : ℝ := (t * psi Q t⁻¹)⁻¹

/-- §3.1. Large barriers, including the critical index one. -/
theorem large (h : Driver Q) (h0 : phi Q 0 = 0) (hw : IsScale Q 0 W)
    {α : ℝ} (ha : α ∈ Icc 1 2)
    (hv : ∀ u > (0 : ℝ), Tendsto (fun s ↦ psi Q (s * u) / psi Q s) (𝓝[>] 0) (𝓝 (u ^ α)))
    {u : ℝ} (hu : u ∈ Ioo 0 1) :
    Tendsto (fun t ↦ W t / H Q t) atTop (𝓝 (Real.Gamma α)⁻¹) ∧
    Tendsto (fun t ↦ ∫ w, pay 0 (down (t * u) w) (up (t * u) t w) ∂Q)
      atTop (𝓝 (1 - u ^ (α - 1))) := by sorry

/-- §3.1. In the stable case the power profile is exact. -/
theorem stable (h : Driver Q) (hw : IsScale Q 0 W) {α : ℝ} (ha : α ∈ Ioc 1 2)
    (hs : ∀ s > (0 : ℝ), psi Q s = s ^ α) (hx : 0 < x) :
    W x = x ^ (α - 1) / Real.Gamma α := by sorry

/-- §3.2. The increment condition forces the critical index. -/
theorem critical_index (h : Driver Q) (h0 : phi Q 0 = 0)
    {L : ℝ → ℝ} (hp : ∀ᶠ t in atTop, 0 < L t)
    (hi : ∀ v > (0 : ℝ), Tendsto (fun t ↦ (H Q (t * v) - H Q t) / L t)
      atTop (𝓝 (Real.log v))) :
    ∀ v > (0 : ℝ), Tendsto (fun s ↦ psi Q (s * v) / psi Q s) (𝓝[>] 0) (𝓝 v) := by sorry

/-- §3.2. The hypotheses spell out DeHaanTheory's Π condition with coefficient one. -/
theorem critical (h : Driver Q) (h0 : phi Q 0 = 0) (hw : IsScale Q 0 W)
    {L : ℝ → ℝ} (hm : Measurable L) (hp : ∀ᶠ t in atTop, 0 < L t)
    (hs : ∀ v > (0 : ℝ), Tendsto (fun t ↦ L (t * v) / L t) atTop (𝓝 1))
    (hi : ∀ v > (0 : ℝ), Tendsto (fun t ↦ (H Q (t * v) - H Q t) / L t)
      atTop (𝓝 (Real.log v))) {u : ℝ} (hu : u ∈ Ioo 0 1) :
    Tendsto (fun t ↦ (W t - H Q t) / L t) atTop (𝓝 Real.eulerMascheroniConstant) ∧
    Tendsto (fun t ↦ H Q t / L t *
      ∫ w, pay 0 (down (t * u) w) (up (t * u) t w) ∂Q)
      atTop (𝓝 (Real.log u⁻¹)) := by sorry

/-- §3.3. A critical example obtained by mixing stable Lévy measures. -/
theorem logarithmic :
    ∃ (Q : Measure (Cadlag ℝ)) (W : ℝ → ℝ), Driver Q ∧ IsScale Q 0 W ∧
      (∀ s > (0 : ℝ), psi Q s = ∫ a in Ioo (1 : ℝ) 2, s ^ a) ∧
      Tendsto (fun t ↦ W t - Real.log t) atTop (𝓝 Real.eulerMascheroniConstant) ∧
      ∀ u ∈ Ioo (0 : ℝ) 1, Tendsto (fun t ↦ Real.log t *
        ∫ w, pay 0 (down (t * u) w) (up (t * u) t w) ∂Q)
        atTop (𝓝 (Real.log u⁻¹)) := by sorry

end TauCetiRoadmap.LevyScaleFunctions
