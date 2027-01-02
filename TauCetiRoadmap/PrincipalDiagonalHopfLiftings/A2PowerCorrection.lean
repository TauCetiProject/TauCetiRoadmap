module

public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.RingTheory.MvPolynomial.Ideal
public import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# A2 Cartan-power scalar corrections

The polynomial coactions encode the normalized A2 power coproduct in
arXiv:1509.01622v2, (1.7) and §1.2.5. The lower-power correction makes the
scalar map colinear and preserves the generated scalar ideal. These are
algebraic boundary checks; they do not construct the roadmap's Hopf carriers.
-/

public section

namespace TauCetiRoadmap.PrincipalDiagonalHopfLiftings.A2PowerCorrection

open MvPolynomial
open scoped TensorProduct

variable (K : Type*) [CommRing K]

/-- Three normalized Cartan powers. -/
abbrev Coinvariants := MvPolynomial (Fin 3) K

/-- Cartan powers and the two inverse group-like coordinates. -/
abbrev PowerAlgebra := MvPolynomial (Fin 5) K

variable {K}

/-- The normalized coproduct, with the nonprimitive cross term in the third power. -/
noncomputable def powerCoaction (c : K) :
    PowerAlgebra K →ₐ[K] PowerAlgebra K ⊗[K] PowerAlgebra K :=
  aeval ![X 0 ⊗ₜ[K] X 3 + 1 ⊗ₜ[K] X 0,
    X 1 ⊗ₜ[K] X 4 + 1 ⊗ₜ[K] X 1,
    X 2 ⊗ₜ[K] (X 3 * X 4) + 1 ⊗ₜ[K] X 2 +
      algebraMap K _ c * (X 0 ⊗ₜ[K] (X 3 * X 1)),
    X 3 ⊗ₜ[K] X 3, X 4 ⊗ₜ[K] X 4]

/-- The right coaction on the polynomial algebra of normalized powers. -/
noncomputable def coinvariantCoaction (c : K) :
    Coinvariants K →ₐ[K] Coinvariants K ⊗[K] PowerAlgebra K :=
  aeval ![X 0 ⊗ₜ[K] X 3 + 1 ⊗ₜ[K] X 0,
    X 1 ⊗ₜ[K] X 4 + 1 ⊗ₜ[K] X 1,
    X 2 ⊗ₜ[K] (X 3 * X 4) + 1 ⊗ₜ[K] X 2 +
      algebraMap K _ c * (X 0 ⊗ₜ[K] (X 3 * X 1))]

/-- The uncorrected scalar relations in normalized coordinates. -/
noncomputable def scalarRelation (param : Fin 3 → K) : Fin 3 → PowerAlgebra K :=
  ![X 0 - C (param 0) * X 3, X 1 - C (param 1) * X 4,
    X 2 - C (param 2) * (X 3 * X 4)]

/-- The third image includes the first scalar times the second scalar relation. -/
noncomputable def correctedImage (c : K) (param : Fin 3 → K) :
    Fin 3 → PowerAlgebra K :=
  ![scalarRelation param 0, scalarRelation param 1,
    scalarRelation param 2 - (C c * C (param 0) * X 3) * scalarRelation param 1]

/-- The algebra map determined by the corrected images. -/
noncomputable def scalarMap (c : K) (param : Fin 3 → K) :
    Coinvariants K →ₐ[K] PowerAlgebra K := aeval (correctedImage c param)

/-- Evaluation on a polynomial generator gives its corrected image. -/
@[simp] theorem scalarMap_X (c : K) (param : Fin 3 → K) (i : Fin 3) :
    scalarMap c param (X i) = correctedImage c param i := by
  simp [scalarMap]

/-- The nonprimitive image retains the mixed scalar correction. -/
theorem scalarMap_X_two (c : K) (param : Fin 3 → K) :
    scalarMap c param (X 2) = X 2 - C (param 2) * (X 3 * X 4) -
      (C c * C (param 0) * X 3) * (X 1 - C (param 1) * X 4) := by
  simp [scalarMap, correctedImage, scalarRelation]

/-- Colinearity holds for all parameters, including simultaneous nonzero simple powers. -/
theorem scalarMap_colinear (c : K) (param : Fin 3 → K) :
    (powerCoaction c).comp (scalarMap c param) =
      (Algebra.TensorProduct.map (scalarMap c param) (AlgHom.id K _)).comp
        (coinvariantCoaction c) := by
  apply MvPolynomial.algHom_ext
  intro i
  fin_cases i <;>
    simp [powerCoaction, scalarMap, correctedImage, scalarRelation, coinvariantCoaction,
      Algebra.TensorProduct.map_tmul, TensorProduct.sub_tmul,
      Algebra.TensorProduct.tmul_mul_tmul]
  all_goals ring_nf
  simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.add_tmul,
    TensorProduct.neg_tmul]
  ring

/-- Simultaneous scalar subtraction without the lower-power correction. -/
noncomputable def uncorrectedScalarMap (param : Fin 3 → K) :
    Coinvariants K →ₐ[K] PowerAlgebra K := aeval (scalarRelation param)

/-- The uncorrected map has precisely the nonprimitive coproduct defect. -/
theorem uncorrected_colinearity_defect (c : K) (param : Fin 3 → K) :
    (powerCoaction c) (uncorrectedScalarMap param (X 2)) -
      (Algebra.TensorProduct.map (uncorrectedScalarMap param) (AlgHom.id K _))
        (coinvariantCoaction c (X 2)) =
      algebraMap K _ c * ((C (param 0) * X 3) ⊗ₜ[K] (X 3 * X 1)) := by
  simp [powerCoaction, uncorrectedScalarMap, scalarRelation, coinvariantCoaction,
    Algebra.TensorProduct.map_tmul, TensorProduct.sub_tmul]
  ring_nf
  simp only [TensorProduct.add_tmul, TensorProduct.neg_tmul]
  ring

/-- The augmentation ideal maps to precisely the original scalar-relation ideal. -/
theorem map_augmentationIdeal (c : K) (param : Fin 3 → K) :
    Ideal.map (scalarMap c param).toRingHom (MvPolynomial.idealOfVars (Fin 3) K) =
      Ideal.span (Set.range (scalarRelation param)) := by
  rw [MvPolynomial.idealOfVars, Ideal.map_span]
  have hset : (scalarMap c param).toRingHom '' Set.range X =
      {scalarRelation param 0, scalarRelation param 1,
        scalarRelation param 2 - (C c * C (param 0) * X 3) * scalarRelation param 1} := by
    ext p
    constructor
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩
      fin_cases i <;> simp [scalarMap, correctedImage]
    · intro hp
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨X 0, ⟨0, rfl⟩, by simp [scalarMap, correctedImage]⟩
      · exact ⟨X 1, ⟨1, rfl⟩, by simp [scalarMap, correctedImage]⟩
      · exact ⟨X 2, ⟨2, rfl⟩, by simp [scalarMap, correctedImage]⟩
  rw [hset]
  have hrange : Set.range (scalarRelation param) =
      {scalarRelation param 0, scalarRelation param 1, scalarRelation param 2} := by
    ext p
    constructor
    · rintro ⟨i, rfl⟩
      fin_cases i <;> simp
    · intro hp
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
      rcases hp with rfl | rfl | rfl
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
      · exact ⟨2, rfl⟩
  rw [hrange]
  simpa only [Ideal.span_insert, mul_comm (C c * C (param 0) * X 3)
    (scalarRelation param 1)] using
    congrArg (fun I : Ideal (PowerAlgebra K) => Ideal.span {scalarRelation param 0} ⊔ I)
      (Ideal.span_pair_sub_left_mul (scalarRelation param 1) (scalarRelation param 2)
        (C c * C (param 0) * X 3))

end TauCetiRoadmap.PrincipalDiagonalHopfLiftings.A2PowerCorrection
