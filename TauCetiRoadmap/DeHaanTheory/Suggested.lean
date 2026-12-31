module

public import Mathlib
public import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation
public import TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.Suggested

/-!
# De Haan theory

This file is not the roadmap. The README is definitive and these signatures are not
an exhaustive checklist. The supplier import shares its slow variation and mass function
until these are available at the pin. All limits below are real limits.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal
namespace TauCetiRoadmap.DeHaanTheory
open TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

/-- §1.1. Multiplicative increments, including the zero coefficient. -/
structure IsPiVariation (f L : ℝ → ℝ) (c : ℝ) : Prop where
  measurable : Measurable f
  aux : Measurable L
  slow : IsSlowlyVarying L
  inc : ∀ u : ℝ, 0 < u → Tendsto (fun t ↦ (f (t * u) - f t) / L t)
    atTop (𝓝 (c * Real.log u))

variable {f L g : ℝ → ℝ} {a b c : ℝ}

/-- §1.1. A nonzero change of auxiliary has a forced scale. -/
theorem IsPiVariation.compare (h : IsPiVariation f L c) (k : IsPiVariation f g b)
    (hb : b ≠ 0) : Tendsto (fun t ↦ g t / L t) atTop (𝓝 (c / b)) := by sorry

/-- §1.1. A negligible disturbance preserves all increments. -/
theorem IsPiVariation.perturb (h : IsPiVariation f L c) (hg : Measurable g)
    (he : Tendsto (fun t ↦ (g t - f t) / L t) atTop (𝓝 0)) :
    IsPiVariation g L c := by sorry

/-- §1.1. A fixed summand cancels even with a vanishing auxiliary. -/
theorem IsPiVariation.add_const (h : IsPiVariation f L c) (d : ℝ) :
    IsPiVariation (fun t ↦ f t + d) L c := by sorry

/-- §1.1. The replacement auxiliary inherits slow variation. -/
theorem IsPiVariation.congr_aux (h : IsPiVariation f L c) (hg : Measurable g)
    (he : Tendsto (fun t ↦ g t / L t) atTop (𝓝 1)) :
    IsPiVariation f g c := by sorry

/-- §1.2. Compact multiplier intervals. -/
theorem IsPiVariation.uniform (h : IsPiVariation f L c) (ha : 0 < a) :
    TendstoUniformlyOn (fun t u ↦ (f (t * u) - f t) / L t)
      (fun u ↦ c * Real.log u) atTop (Icc a b) := by sorry

/-- §1.3. The lower cutoff concerns both arguments. -/
theorem IsPiVariation.bound (h : IsPiVariation f L c) {δ : ℝ} (hd : 0 < δ) :
    ∃ C X : ℝ, 0 < C ∧ 0 < X ∧ ∀ t y : ℝ, X ≤ t → X ≤ y →
      |(f y - f t) / L t| ≤ C * max ((y / t) ^ δ) ((y / t) ^ (-δ)) := by sorry

/-- §1.3. A one-argument bound for the moving-cutoff terms. -/
theorem IsPiVariation.growth (h : IsPiVariation f L c) {δ : ℝ} (hd : 0 < δ) :
    ∃ C > (0 : ℝ), ∀ᶠ t : ℝ in atTop, |f t| / L t ≤ C * t ^ δ := by sorry

/-- §2.1. Center by a moving average starting at X. -/
def residual (f : ℝ → ℝ) (X x : ℝ) : ℝ :=
  f x - (∫ y in Ioc X x, f y) / x

/-- §2.1. No integrability at the origin is required. -/
theorem IsPiVariation.residual_limit (h : IsPiVariation f L c) :
    ∃ X : ℝ, 0 < X ∧ ∀ Y : ℝ, X ≤ Y →
      (∀ z : ℝ, IntegrableOn f (Ioc Y z)) ∧
      Tendsto (fun t ↦ residual f Y t / L t) atTop (𝓝 c) := by sorry

/-- §2.1. The cumulative mass and generalized inverse are integrable near zero. -/
theorem IsPiVariation.residual_zero (h : IsPiVariation f L c)
    (hi : ∀ z : ℝ, IntegrableOn f (Ioc 0 z)) :
    Tendsto (fun t ↦ residual f 0 t / L t) atTop (𝓝 c) := by sorry

/-- §2.2. The same coefficient function may be used twice. -/
theorem pi_iff_representation (hf : Measurable f) (hm : Measurable L)
    (hl : IsSlowlyVarying L) (c : ℝ) :
    IsPiVariation f L c ↔ ∃ (X : ℝ) (r : ℝ → ℝ), 0 < X ∧ Measurable r ∧
      (∀ z : ℝ, IntegrableOn (fun t ↦ r t / t) (Ioc X z)) ∧
      Tendsto (fun t ↦ r t / L t) atTop (𝓝 c) ∧
      ∀ x : ℝ, X ≤ x → f x = r x + ∫ t in Ioc X x, r t / t := by sorry

/-- §2.2. Every positive measurable slowly varying auxiliary is realized. -/
theorem exists_pi (hm : Measurable L) (hl : IsSlowlyVarying L) (c : ℝ) :
    ∃ f : ℝ → ℝ, IsPiVariation f L c := by sorry

/-- §2.3. The endpoint monotone density theorem. -/
theorem primitive_pi_iff (hm : Measurable L) (hl : IsSlowlyVarying L)
    (a : ℝ) (hg : ∀ z : ℝ, IntegrableOn g (Ioc a z)) (X : ℝ)
    (hmon : AntitoneOn g (Ici X) ∨ MonotoneOn g (Ici X)) (c : ℝ) :
    IsPiVariation (fun x ↦ ∫ t in Ioc a x, g t) L c ↔
      Tendsto (fun t ↦ t * g t / L t) atTop (𝓝 c) := by sorry

/-- §3.1. The first truncated moment of a positive measure. -/
def moment (μ : Measure ℝ≥0) (x : ℝ) : ℝ :=
  ∫ p in {p : ℝ≥0 | (p : ℝ) ≤ x}, (p : ℝ) ∂μ

/-- §3.2. Reciprocal-scale Laplace transform. -/
def profile (μ : Measure ℝ≥0) (x : ℝ) : ℝ := TauCeti.laplaceTransform μ x⁻¹

variable {μ : Measure ℝ≥0}

/-- §3.1. The atom at zero is included in the mass function. -/
theorem mass_pi_iff (hμ : IsLocallyFiniteMeasure μ) (hm : Measurable L)
    (hl : IsSlowlyVarying L) (c : ℝ) :
    IsPiVariation (massFunction μ) L c ↔
      Tendsto (fun x ↦ moment μ x / (x * L x)) atTop (𝓝 c) := by sorry

/-- §3.2. Recover the increments from the transform and conversely. -/
theorem laplace_pi_iff (hμ : ∀ s > (0 : ℝ), Integrable (fun p : ℝ≥0 ↦ Real.exp (-(s * p))) μ)
    (hm : Measurable L) (hl : IsSlowlyVarying L) (c : ℝ) :
    IsPiVariation (profile μ) L c ↔ IsPiVariation (massFunction μ) L c := by sorry

/-- §3.2. Both the cumulative mass and its transform are monotone on a tail. -/
theorem IsPiVariation.nonneg (h : IsPiVariation f L c) {X : ℝ} (hf : MonotoneOn f (Ici X)) :
    0 ≤ c := by sorry

/-- §3.3. Mass minus transform, in this order. -/
theorem mass_sub_profile (hμ : ∀ s > (0 : ℝ), Integrable (fun p : ℝ≥0 ↦ Real.exp (-(s * p))) μ)
    (h : IsPiVariation (massFunction μ) L c) :
    Tendsto (fun x ↦ (massFunction μ x - profile μ x) / L x)
      atTop (𝓝 (c * Real.eulerMascheroniConstant)) := by sorry

/-- §3.3. The same signed correction starting with the transform. -/
theorem mass_sub_of_profile (hμ : ∀ s > (0 : ℝ), Integrable (fun p : ℝ≥0 ↦ Real.exp (-(s * p))) μ)
    (h : IsPiVariation (profile μ) L c) :
    Tendsto (fun x ↦ (massFunction μ x - profile μ x) / L x)
      atTop (𝓝 (c * Real.eulerMascheroniConstant)) := by sorry

/-- §4.1. Right-continuous increasing profiles on the positive half-line, allowing ties. -/
structure Profile (F : ℝ → ℝ) : Prop where
  mono : MonotoneOn F (Ici 0)
  right : ∀ x ≥ (0 : ℝ), ContinuousWithinAt F (Ici x) x
  nonneg : 0 ≤ F 0
  unbounded : Tendsto F atTop atTop

/-- §4.2. The strict upper inverse. -/
def quant (F : ℝ → ℝ) (t : ℝ) : ℝ := sInf {x : ℝ | 0 ≤ x ∧ t < F x}

/-- §4.1. Self-neglecting on all bounded shift sets. -/
structure SelfNeglecting (g : ℝ → ℝ) : Prop where
  pos : ∀ᶠ x in atTop, 0 < g x
  sublinear : Tendsto (fun x ↦ g x / x) atTop (𝓝 0)
  uniform : ∀ A : ℝ, TendstoUniformlyOn (fun x u ↦ g (x + u * g x) / g x)
    (fun _ ↦ (1 : ℝ)) atTop (Icc (-A) A)

/-- §4.1. Gamma variation with the specified shift scale. -/
structure IsGammaVariation (F g : ℝ → ℝ) : Prop extends Profile F where
  pos_aux : ∀ᶠ x in atTop, 0 < g x
  ratio : ∀ u : ℝ, Tendsto (fun x ↦ F (x + u * g x) / F x) atTop (𝓝 (Real.exp u))

variable {F : ℝ → ℝ}

/-- §4.1. Compact uniformity, self-neglect and rapid growth. -/
theorem IsGammaVariation.shift (h : IsGammaVariation F g) :
    SelfNeglecting g ∧ (∀ u : ℝ, Tendsto (fun x ↦ x + u * g x) atTop atTop) ∧
    (∀ A : ℝ, TendstoUniformlyOn (fun x u ↦ F (x + u * g x) / F x)
      Real.exp atTop (Icc (-A) A)) ∧
    ∀ u > (1 : ℝ), Tendsto (fun x ↦ F (x * u) / F x) atTop atTop := by sorry

/-- §4.1. The shift scale is unique up to asymptotic equivalence. -/
theorem IsGammaVariation.compare (h : IsGammaVariation F g) (k : IsGammaVariation F L) :
    Tendsto (fun x ↦ L x / g x) atTop (𝓝 1) := by sorry

/-- §4.1. Changing the scale by a negligible relative error. -/
theorem IsGammaVariation.congr_aux (h : IsGammaVariation F g)
    (he : Tendsto (fun x ↦ L x / g x) atTop (𝓝 1)) :
    IsGammaVariation F L := by sorry

/-- §4.1. Stability of self-neglect under relative perturbations. -/
theorem SelfNeglecting.congr (h : SelfNeglecting g)
    (he : Tendsto (fun x ↦ L x / g x) atTop (𝓝 1)) :
    SelfNeglecting L := by sorry

/-- §4.1. A profile vanishing at zero and having a constant shift scale. -/
theorem exp_sub_one : IsGammaVariation (fun x ↦ Real.exp x - 1) (fun _ ↦ 1) := by sorry

/-- §4.2. The relative jump at the crossing vanishes. -/
theorem IsGammaVariation.overshoot (h : IsGammaVariation F g) :
    Tendsto (fun t ↦ F (quant F t) / t) atTop (𝓝 1) := by sorry

/-- §4.2. The generalized inverse only evaluates g on the nonnegative axis. -/
theorem IsGammaVariation.inverse (h : IsGammaVariation F g)
    (hg : Measurable (fun x : Ici (0 : ℝ) ↦ g x)) :
    IsPiVariation (quant F) (g ∘ quant F) 1 := by sorry

/-- §4.2. No prescribed interpolation on a flat stretch of F. -/
theorem Profile.gamma_of_inverse (h : Profile F) (hi : IsPiVariation (quant F) L 1) :
    IsGammaVariation F (L ∘ F) := by sorry

/-- §4.3. The canonical auxiliary. -/
def meanScale (F : ℝ → ℝ) (x : ℝ) : ℝ :=
  (∫ y in Ioc 0 x, F y) / F x

/-- §4.3. Integral normalization and closure under integration at infinity. -/
theorem IsGammaVariation.meanScale_limit (h : IsGammaVariation F g) :
    Tendsto (fun x ↦ meanScale F x / g x) atTop (𝓝 1) ∧
    IsGammaVariation (fun x ↦ ∫ y in Ioc 0 x, F y) g := by sorry

/-- §4.3. Representation with a chosen equivalent self-neglecting auxiliary. -/
theorem gamma_iff_representation (h : Profile F) :
    IsGammaVariation F g ↔ ∃ (X limit : ℝ) (r b : ℝ → ℝ), 0 < X ∧ SelfNeglecting b ∧
      Tendsto (fun x ↦ b x / g x) atTop (𝓝 1) ∧
      (∀ x ≥ X, 0 < b x) ∧ (∀ z : ℝ, IntegrableOn (fun x ↦ (b x)⁻¹) (Ioc X z)) ∧
      Tendsto r atTop (𝓝 limit) ∧ ∀ x ≥ X, F x = Real.exp (r x + ∫ y in Ioc X x, (b y)⁻¹) := by sorry

end TauCetiRoadmap.DeHaanTheory
