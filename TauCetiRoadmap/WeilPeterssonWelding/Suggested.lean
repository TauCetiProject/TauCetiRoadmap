module

public import Mathlib
public import TauCeti.Analysis.Sobolev.Fractional.Basic
public import TauCetiRoadmap.PlanarQuasiconformalMaps.Suggested

/-!
# Weil–Petersson welding by matching boundary lengths

**This file is not the roadmap.** The README is the definitive specification.
These suggested interfaces are illustrative. The theorems with `sorry` are targets.
The import from PlanarQuasiconformalMaps keeps its dilatation convention, the
two-sided bound on adjacent intervals and the precise Beurling–Ahlfors extension.
-/

public section

noncomputable section

open MeasureTheory Set TopologicalSpace Filter
open scoped ENNReal Topology
open TauCetiRoadmap.PlanarQuasiconformalMaps

namespace TauCetiRoadmap.WeilPeterssonWelding

/-- Homogeneous energy, with no prefactor or inhomogeneous norm. -/
def energy (u : ℝ → ℝ) : ℝ≥0∞ :=
  TauCeti.slobodeckijEnergy volume (1 / 2) 2 u

/-- Real representatives are retained because a constant affects every length. -/
def HasHalfEnergy (u : ℝ → ℝ) : Prop :=
  AEMeasurable u volume ∧ energy u < ⊤

/-- Boundary length with log density u. -/
def lengthMeasure (u : ℝ → ℝ) : Measure ℝ :=
  volume.withDensity fun x => ENNReal.ofReal (Real.exp (u x))

/-- The oriented length from zero. -/
def coord (u : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..x, Real.exp (u t)

/-- Both directions preserve null sets under preimages. -/
def Nonsingular (h : ℝ ≃o ℝ) : Prop :=
  QuasiMeasurePreserving h volume volume ∧ QuasiMeasurePreserving h.symm volume volume

/-- Match each interval, with the origin marked on each copy of the line. -/
def Matches (u v : ℝ → ℝ) (h : ℝ ≃o ℝ) : Prop :=
  h 0 = 0 ∧ ∀ a b : ℝ, a ≤ b →
    (∫ x in a..b, Real.exp (u x)) = ∫ y in h a..h b, Real.exp (v y)

/-- Boundary condition in terms of the logarithm of the ordinary derivative. -/
def HasFiniteLogDerivative (h : ℝ ≃o ℝ) : Prop :=
  (∀ a b : ℝ, AbsolutelyContinuousOnInterval h a b) ∧
  (∀ᵐ x ∂volume, 0 < deriv h x) ∧ HasHalfEnergy (fun x => Real.log (deriv h x))

variable {u v : ℝ → ℝ} {h : ℝ ≃o ℝ}

/-- Sanity check for §1.1. Adding a constant preserves energy. -/
theorem energy_add_const (u : ℝ → ℝ) (c : ℝ) :
    energy (fun x => u x + c) = energy u := by
  simp [energy, TauCeti.slobodeckijEnergy_def]

/-- Sanity check for §1.3. A constant log density gives dilation on both rays. -/
theorem coord_const (c x : ℝ) : coord (fun _ => c) x = Real.exp c * x := by
  simp [coord, mul_comm]

/-- The lower integral detects constancy on a.e. measurable representatives. -/
theorem energy_zero_iff (hu : AEMeasurable u volume) :
    energy u = 0 ↔ ∃ c : ℝ, ∀ᵐ x ∂volume, u x = c := by sorry

/-- Finite energy supplies local square integrability. -/
theorem local_square (hu : HasHalfEnergy u) :
    LocallyIntegrable u volume ∧ LocallyIntegrable (fun x => u x ^ 2) volume := by sorry

/-- Exponential integrability with one bound over all intervals. -/
theorem exponential_average (hu : HasHalfEnergy u) (p : ℝ) (hp : 0 < p) :
    ∃ C : ℝ, 0 < C ∧ ∀ a b : ℝ, a < b →
      let m := (∫ x in a..b, u x) / (b - a)
      let w := fun x => Real.exp (p * |u x - m|)
      IntervalIntegrable w volume a b ∧ (∫ x in a..b, w x) ≤ C * (b - a) := by sorry

/-- The length coordinate is onto and has a locally absolutely continuous inverse. -/
theorem length_coordinate (hu : HasHalfEnergy u) :
    LocallyIntegrable (fun x => Real.exp (u x)) volume ∧
    ∃ U : ℝ ≃o ℝ, ⇑U = coord u ∧ Nonsingular U ∧
      (∀ a b : ℝ, AbsolutelyContinuousOnInterval U a b ∧
        AbsolutelyContinuousOnInterval U.symm a b) ∧
      (∀ᵐ x ∂volume, HasDerivAt U (Real.exp (u x)) x) ∧
      (∀ᵐ x ∂volume, HasDerivAt U.symm (Real.exp (-u (U.symm x))) x) ∧
      (∃ M : ℝ, 1 ≤ M ∧ IsQuasisymmetric M U) := by sorry

/-- The equality on intervals fixes the signed coordinates on both rays. -/
theorem match_coord (hh : Matches u v h) (x : ℝ) : coord u x = coord v (h x) := by
  unfold coord
  rcases le_total 0 x with hx | hx
  · simpa only [hh.1] using hh.2 0 x hx
  · rw [intervalIntegral.integral_symm, intervalIntegral.integral_symm (a := h x) (b := 0)]
    simpa only [hh.1] using congrArg Neg.neg (hh.2 x 0 hx)

/-- Recover interval masses by taking differences of coordinates. -/
theorem coord_sub (hi : LocallyIntegrable (fun x => Real.exp (u x)) volume) (a b : ℝ) :
    coord u b - coord u a = ∫ x in a..b, Real.exp (u x) := by
  have int (x : ℝ) : IntervalIntegrable (fun x => Real.exp (u x)) volume 0 x :=
    (intervalIntegrable_iff').2 (hi.integrableOn_isCompact isCompact_uIcc)
  exact intervalIntegral.integral_interval_sub_left (int b) (int a)

/-- Existence and uniqueness from the two length coordinates. -/
theorem matching_exists (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) :
    ∃! h : ℝ ≃o ℝ, Matches u v h := by
  obtain ⟨iu, U, eu, -⟩ := length_coordinate hu
  obtain ⟨iv, V, ev, -⟩ := length_coordinate hv
  let k := U.trans V.symm
  have hk (x : ℝ) : coord v (k x) = coord u x := by
    rw [← ev, ← eu]
    exact V.apply_symm_apply _
  refine ⟨k, ⟨V.injective ?_, ?_⟩, ?_⟩
  · rw [ev, hk]
    simp [coord]
  · intro a b _
    rw [← coord_sub iu, ← coord_sub iv, hk, hk]
  · intro h hh
    ext x
    apply V.injective
    rw [ev, hk, match_coord hh]

/-- Sanity check for §1.4. The identity matches a density with itself. -/
theorem match_id (u : ℝ → ℝ) : Matches u u (OrderIso.refl ℝ) :=
  ⟨rfl, fun _ _ _ => rfl⟩

/-- Reversing the matching swaps the densities. -/
theorem match_inverse (hh : Matches u v h) : Matches v u h.symm := by
  refine ⟨h.symm_apply_eq.mpr hh.1.symm, ?_⟩
  intro a b hab
  simpa only [OrderIso.apply_symm_apply] using
    (hh.2 (h.symm a) (h.symm b) (h.symm.monotone hab)).symm

/-- Matching through the intermediate density composes in that order. -/
theorem match_trans {w : ℝ → ℝ} {k : ℝ ≃o ℝ} (hh : Matches u v h) (hk : Matches v w k) :
    Matches u w (h.trans k) := by
  refine ⟨by simp [hh.1, hk.1], ?_⟩
  exact fun a b hab => (hh.2 a b hab).trans (hk.2 _ _ (h.monotone hab))

/-- The matched map transports the whole measure, even though its total mass is infinite. -/
theorem matching_map (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) (hh : Matches u v h) :
    (lengthMeasure u).map h = lengthMeasure v ∧ Nonsingular h ∧
      (∀ a b : ℝ, AbsolutelyContinuousOnInterval h a b ∧
        AbsolutelyContinuousOnInterval h.symm a b) ∧
      (∃ M : ℝ, 1 ≤ M ∧ IsQuasisymmetric M h) ∧
      ∀ᵐ x ∂volume, HasDerivAt h (Real.exp (u x - v (h x))) x := by sorry

/-- Two-sided metric control in the bounded case. -/
theorem bounded_matching (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) (hh : Matches u v h)
    {A B : ℝ} (ha : ∀ᵐ x ∂volume, |u x| ≤ A) (hb : ∀ᵐ x ∂volume, |v x| ≤ B) :
    ∀ x y : ℝ, Real.exp (-(A + B)) * |x - y| ≤ |h x - h y| ∧
      |h x - h y| ≤ Real.exp (A + B) * |x - y| := by sorry

/-- Value of the level-k step function on its half-open dyadic cell. -/
def levelValue (a : ℤ → ℤ → ℝ) (k : ℤ) (x : ℝ) : ℝ :=
  a k ⌊(2 : ℝ) ^ k * x⌋

/-- Adjacent differences are summed in the extended nonnegative reals. -/
def horizontal (a : ℤ → ℤ → ℝ) (k : ℤ) : ℝ≥0∞ :=
  ∑' j : ℤ, ‖a k (j + 1) - a k j‖ₑ ^ (2 : ℕ)

/-- Vertical differences between two successive levels. -/
def vertical (a : ℤ → ℤ → ℝ) (k : ℤ) : ℝ≥0∞ :=
  ENNReal.ofReal ((2 : ℝ) ^ k) *
    ∫⁻ x, ‖levelValue a (k + 1) x - levelValue a k x‖ₑ ^ (2 : ℕ)

/-- Recover the energy using all integer levels, including the case of infinite cost. -/
theorem dyadic_recovery :
    ∃ C : ℝ, 0 < C ∧ ∀ (a : ℤ → ℤ → ℝ) (w : ℝ → ℝ), AEMeasurable w volume →
      (∀ᵐ x ∂volume, Tendsto (fun k : ℤ => levelValue a k x) atTop (𝓝 (w x))) →
      energy w ≤ ENNReal.ofReal C * ∑' k : ℤ, (vertical a k + horizontal a k) := by sorry

/-- Pointwise composition requires preimages of exceptional sets to be null. -/
theorem energy_comp (M : ℝ) (hm : 1 ≤ M) :
    ∃ C : ℝ, 0 < C ∧ ∀ h : ℝ ≃o ℝ, IsQuasisymmetric M h →
      QuasiMeasurePreserving h volume volume →
      ∀ u : ℝ → ℝ, HasHalfEnergy u →
        HasHalfEnergy (u ∘ h) ∧ energy (u ∘ h) ≤ ENNReal.ofReal C * energy u := by sorry

/-- The log derivative is taken with the target density evaluated at the image. -/
theorem matching_log (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) (hh : Matches u v h) :
    HasFiniteLogDerivative h ∧
      ∀ᵐ x ∂volume, Real.log (deriv h x) = u x - v (h x) := by sorry

/-- The log derivative determines the map up to its value at zero. -/
theorem log_coordinate (hh : HasFiniteLogDerivative h) (x : ℝ) :
    h x = h 0 + coord (fun t => Real.log (deriv h t)) x := by
  have he : (fun t => Real.exp (Real.log (deriv h t))) =ᵐ[volume] deriv h := by
    filter_upwards [hh.2.1] with t ht using Real.exp_log ht
  unfold coord
  rw [intervalIntegral.integral_congr_ae (he.mono fun _ eq _ => eq),
    (hh.1 0 x).integral_deriv_eq_sub]
  abel

/-- Sanity check for §2.3. The identity has log derivative zero. -/
theorem log_id : HasFiniteLogDerivative (OrderIso.refl ℝ) := by
  refine ⟨fun a b => LipschitzWith.id.lipschitzOnWith.absolutelyContinuousOnInterval, ?_, ?_⟩
  · simp
  · simp [HasHalfEnergy, energy, TauCeti.slobodeckijEnergy_def]

/-- The inverse and composition rules for maps with finite log-derivative energy. -/
theorem log_group {k : ℝ ≃o ℝ} (hh : HasFiniteLogDerivative h) (hk : HasFiniteLogDerivative k) :
    HasFiniteLogDerivative h.symm ∧ HasFiniteLogDerivative (h.trans k) ∧
      (∀ᵐ x ∂volume, Real.log (deriv h.symm x) = -Real.log (deriv h (h.symm x))) ∧
      (∀ᵐ x ∂volume, Real.log (deriv (h.trans k) x) =
        Real.log (deriv h x) + Real.log (deriv k (h x))) := by sorry

/-- Mean square oscillation on the interval with center x and radius y. -/
def oscillation (u : ℝ → ℝ) (x y : ℝ) : ℝ :=
  let m := (∫ t in (x - y)..(x + y), u t) / (2 * y)
  (∫ t in (x - y)..(x + y), (u t - m) ^ 2) / (2 * y)

/-- Hyperbolic area on the upper half-plane has density y⁻². -/
def hyperbolicIntegral (f : ℂ → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ z in UpperHalfPlane.upperHalfPlaneSet, f z / ‖z.im‖ₑ ^ (2 : ℕ)

/-- Hyperbolic energy of a complex dilatation. -/
def dilatationEnergy (μ : ℂ → ℂ) : ℝ≥0∞ :=
  hyperbolicIntegral fun z => ‖μ z‖ₑ ^ (2 : ℕ)

/-- The coefficient of the actual Beurling–Ahlfors extension. -/
def extensionCoeff (h : ℝ ≃o ℝ) (z : ℂ) : ℂ :=
  TauCeti.conjWirtingerDeriv (beurlingAhlfors h) z 1 /
    TauCeti.wirtingerDeriv (beurlingAhlfors h) z 1

/-- Exact conversion of interval oscillations to boundary energy. -/
theorem oscillation_integral (hu : HasHalfEnergy u) :
    hyperbolicIntegral (fun z => ENNReal.ofReal (oscillation u z.re z.im)) =
      energy u / 6 := by sorry

/-- The distortion estimate uses an interval-independent constant. -/
theorem coeff_bound (hh : HasFiniteLogDerivative h) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℂ, 0 < z.im →
      ‖extensionCoeff h z‖ ^ 2 ≤ C * oscillation (fun x => Real.log (deriv h x)) z.re z.im := by sorry

/-- Integrate any pointwise estimate, retaining its original constant. -/
theorem dilatation_le {u : ℝ → ℝ} (hu : HasHalfEnergy u) {μ : ℂ → ℂ}
    {C : ℝ} (hc : 0 ≤ C)
    (bound : ∀ z : ℂ, 0 < z.im → ‖μ z‖ ^ 2 ≤ C * oscillation u z.re z.im) :
    dilatationEnergy μ ≤ ENNReal.ofReal C * (energy u / 6) := by
  rw [← oscillation_integral hu]
  unfold dilatationEnergy hyperbolicIntegral
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem UpperHalfPlane.isOpen_upperHalfPlaneSet.measurableSet] with z hz
  have H := ENNReal.ofReal_le_ofReal (bound z hz)
  rw [ENNReal.ofReal_mul hc, ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm] at H
  rw [← mul_div_assoc]
  exact ENNReal.div_le_div_right H _

/-- A specific extension witnesses Weil–Petersson membership. -/
theorem wp_extension (hh : HasFiniteLogDerivative h) :
    IsQuasiconformalOn ⟨UpperHalfPlane.upperHalfPlaneSet, UpperHalfPlane.isOpen_upperHalfPlaneSet⟩
      (beurlingAhlfors h) (extensionCoeff h) ∧
    dilatationEnergy (extensionCoeff h) < ⊤ := by sorry

/-- The two conformal charts are specified only on their respective closed half-planes. -/
structure Welds (h : ℝ ≃o ℝ) (f g : ℂ → ℂ) : Prop where
  upper : ContinuousOn f {z | 0 ≤ z.im}
  lower : ContinuousOn g {z | z.im ≤ 0}
  injUpper : InjOn f {z | 0 ≤ z.im}
  injLower : InjOn g {z | z.im ≤ 0}
  holUpper : DifferentiableOn ℂ f {z | 0 < z.im}
  holLower : DifferentiableOn ℂ g {z | z.im < 0}
  separate : Disjoint (f '' {z | 0 < z.im}) (g '' {z | z.im < 0})
  cover : (f '' {z | 0 ≤ z.im}) ∪ (g '' {z | z.im ≤ 0}) = univ
  boundary : ∀ x : ℝ, f x = g (h x)
  zero : f 0 = 0
  one : f 1 = 1

/-- A plane quasiline has a global quasiconformal parametrization. -/
def IsQuasiline (Γ : Set ℂ) : Prop :=
  ∃ (F : ℂ ≃ₜ ℂ) (μ : ℂ → ℂ), IsQuasiconformalOn ⊤ F μ ∧ Γ = range (fun x : ℝ => F x)

/-- Existence and uniqueness on the closed half-planes for every quasisymmetric matching. -/
theorem weld_quasisymmetric {M : ℝ} (hm : 1 ≤ M) (hq : IsQuasisymmetric M h) :
    (∃ f g : ℂ → ℂ, Welds h f g) ∧
      ∀ f g : ℂ → ℂ, Welds h f g → ∀ f' g' : ℂ → ℂ, Welds h f' g' →
        EqOn f f' {z | 0 ≤ z.im} ∧ EqOn g g' {z | z.im ≤ 0} := by sorry

/-- Both charts tend to infinity through their respective closed sides. -/
theorem weld_atInfinity {M : ℝ} (hm : 1 ≤ M) (hq : IsQuasisymmetric M h)
    {f g : ℂ → ℂ} (hw : Welds h f g) :
    Tendsto f (cocompact ℂ ⊓ 𝓟 {z : ℂ | 0 ≤ z.im}) (cocompact ℂ) ∧
    Tendsto g (cocompact ℂ ⊓ 𝓟 {z : ℂ | z.im ≤ 0}) (cocompact ℂ) := by sorry

/-- The common boundary has an ambient quasiconformal parametrization. -/
theorem seam_quasiline {M : ℝ} (hm : 1 ≤ M) (hq : IsQuasisymmetric M h)
    {f g : ℂ → ℂ} (hw : Welds h f g) :
    IsQuasiline (range fun x : ℝ => f x) := by sorry

/-- Both boundary measures give the same locally finite measure with full support on the seam. -/
theorem weld_measure (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) (hh : Matches u v h)
    {f g : ℂ → ℂ} (hw : Welds h f g) :
    let m := (lengthMeasure u).map (fun x : ℝ => f x)
    m = (lengthMeasure v).map (fun x : ℝ => g x) ∧ IsLocallyFiniteMeasure m ∧
      m.support = range (fun x : ℝ => f x) := by sorry

/-- Finite-energy lengths determine the matching and its normalized conformal welding. -/
theorem weld_lengths (hu : HasHalfEnergy u) (hv : HasHalfEnergy v) :
    ∃ h : ℝ ≃o ℝ, Matches u v h ∧ HasFiniteLogDerivative h ∧
      IsQuasiconformalOn ⟨UpperHalfPlane.upperHalfPlaneSet, UpperHalfPlane.isOpen_upperHalfPlaneSet⟩
        (beurlingAhlfors h) (extensionCoeff h) ∧
      dilatationEnergy (extensionCoeff h) < ⊤ ∧ ∃ f g : ℂ → ℂ, Welds h f g ∧
        IsQuasiline (range fun x : ℝ => f x) := by
  obtain ⟨h, hh, _⟩ := matching_exists hu hv
  obtain ⟨_, _, _, ⟨M, hm, hq⟩, _⟩ := matching_map hu hv hh
  obtain ⟨f, g, hw⟩ := (weld_quasisymmetric hm hq).1
  have he := (matching_log hu hv hh).1
  exact ⟨h, hh, he, (wp_extension he).1, (wp_extension he).2, f, g, hw, seam_quasiline hm hq hw⟩

end TauCetiRoadmap.WeilPeterssonWelding
