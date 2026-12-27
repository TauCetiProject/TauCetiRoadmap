module

public import Mathlib

/-!
# Modular functors and anomaly reconstruction: target signatures

The roadmap is README.md; this file is not the roadmap. The headline
surface-category, modular-functor, weighted-TQFT and genus-zero
reconstruction theorems are not yet statable at the pins because their
geometric and categorical carriers are not present. README.md is definitive.
The declarations below are proved sanity checks of the scalar/signature and
fusion-character conventions that can already be expressed at the pinned
Mathlib; they do not constitute the missing mathematical implementation or
source verification.

The full surface category, sewing functor, relative ribbon-graph bordism
maps and perfect duality of README.md require the actual topology and
category constructions specified there. They are not replaced by
Prop-valued placeholders or an invented modular-functor carrier here.
In particular the Maslov form itself must be constructed before its
signature is used as the geometric correction. The signature below only
combines Mathlib's existing positive/negative inertia indices. At this pin,
the definitions are root-level `sigPos`/`sigNeg`, despite the source overview
listing them under `QuadraticForm`.
-/

public section

open CategoryTheory MonoidalCategory Limits

namespace TauCetiRoadmap.ModularFunctorsAndAnomalyReconstruction

noncomputable section

/-- The integer signature used by the Maslov supplier, on its actual quadratic form. -/
def signedSignature {E : Type*} [AddCommGroup E] [Module ℝ E]
    (Q : QuadraticForm ℝ E) : ℤ :=
  (_root_.sigPos Q : ℤ) - (_root_.sigNeg Q : ℤ)

/-- Negating the form negates the difference of its Mathlib inertia indices. -/
theorem signedSignature_neg {E : Type*} [AddCommGroup E] [Module ℝ E]
    (Q : QuadraticForm ℝ E) :
    signedSignature (-Q) = -signedSignature Q := by
  simp [signedSignature]

section Scalars

variable {K I : Type*} [CommRing K]

/-- README 3.3: increasing the geometric weight by n multiplies by κ^n. -/
def weightedScalar (κ : Kˣ) (n : ℤ) (v : K) : K :=
  ((κ ^ n : Kˣ) : K) * v

/-- README 3.3: the integer-weight action itself is an actual action. -/
theorem weightedScalar_add (κ : Kˣ) (m n : ℤ) (v : K) :
    weightedScalar κ (m + n) v =
      weightedScalar κ m (weightedScalar κ n v) := by
  simp [weightedScalar, zpow_add, mul_assoc]

/-- README 3.2: outgoing normalization on a handle-index summand. -/
def handleFactor (D : Kˣ) (d : I → Kˣ) (g : ℕ) (a : Fin g → I) : Kˣ :=
  D ^ (1 - (g : ℤ)) * ∏ h : Fin g, d (a h)

/-- At genus zero the outgoing handle correction is D, not D⁻¹. -/
theorem handleFactor_zero (D : Kˣ) (d : I → Kˣ) (a : Fin 0 → I) :
    handleFactor D d 0 a = D := by
  simp [handleFactor]

/-- README 4.2: the actual i-block sewing correction in the source's gauge. -/
def sewingGauge (dual : I → I) (α f : I → Kˣ) (i : I) : Kˣ :=
  (α i * α (dual i) * f i)⁻¹

/-- The scalar-root equation implies the required dual-block quasi-isomorphism law. -/
theorem sewingGauge_dual (dual : I → I) (hdual : Function.Involutive dual)
    (α f : I → Kˣ)
    (hroot : ∀ i, (α i * α (dual i)) ^ 2 * f i * f (dual i) = 1) (i : I) :
    sewingGauge dual α f i * sewingGauge dual α f (dual i) = 1 := by
  rw [sewingGauge, sewingGauge, hdual i, ← mul_inv]
  have hproduct :
      (α i * α (dual i) * f i) * (α (dual i) * α i * f (dual i)) = 1 := by
    simpa [pow_two, mul_assoc, mul_left_comm, mul_comm] using hroot i
  rw [hproduct, inv_one]

/-- The stronger compatible choice produces strict sewing, not just quasi-isomorphism. -/
theorem sewingGauge_strict (dual : I → I) (α f : I → Kˣ)
    (hroot : ∀ i, α i * α (dual i) = (f i)⁻¹) (i : I) :
    sewingGauge dual α f i = 1 := by
  simp [sewingGauge, hroot]

end Scalars

section Characters

variable {K I C : Type*} [CommRing K] [Category C] [MonoidalCategory C]
  [HasZeroMorphisms C]

/-- README 4.5: a character on the actual nonzero categorical three-point spaces.
This data is not an assertion that a fundamental symplectic character exists. -/
structure FusionLabelCharacter (dual : I → I) (X : I → C) where
  toFun : I → Kˣ
  dual_mul : ∀ i, toFun i * toFun (dual i) = 1
  triple_mul : ∀ i j l,
    (∃ v : 𝟙_ C ⟶ X i ⊗ (X j ⊗ X l), v ≠ 0) →
    toFun i * toFun j * toFun l = 1

/-- The pointwise product again satisfies the same actual fusion conditions. -/
def FusionLabelCharacter.mul {dual : I → I} {X : I → C}
    (χ ψ : FusionLabelCharacter (K := K) dual X) :
    FusionLabelCharacter (K := K) dual X :=
  { toFun := fun i ↦ χ.toFun i * ψ.toFun i
    dual_mul := fun i ↦ by
      rw [mul_mul_mul_comm, χ.dual_mul, ψ.dual_mul, mul_one]
    triple_mul := fun i j l h ↦ by
      rw [show (χ.toFun i * ψ.toFun i) * (χ.toFun j * ψ.toFun j) *
          (χ.toFun l * ψ.toFun l) =
          (χ.toFun i * χ.toFun j * χ.toFun l) *
            (ψ.toFun i * ψ.toFun j * ψ.toFun l) by ac_rfl,
        χ.triple_mul i j l h, ψ.triple_mul i j l h, one_mul] }

end Characters

end

end TauCetiRoadmap.ModularFunctorsAndAnomalyReconstruction
