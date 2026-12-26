module

public import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Equal-weight exterior mixing

A native exterior-algebra counterexample to fixed-component preservation
in arXiv:1605.03113v4, Lemma 5.5. AI assistance: aided by Muse Spark and Codex. -/

open scoped TensorProduct

public section

namespace TauCetiRoadmap.PrincipalDiagonalHopfLiftings.EqualWeightMixing

variable (K : Type*) [Field K] [CharZero K]

/-- The equal-weight degree-one space. -/
abbrev V := K × K

/-- The two original isolated generators. -/
def e₀ : V K := (1, 0)
/-- The second original isolated generator. -/
def e₁ : V K := (0, 1)

/-- The mixing matrix has columns `(1,1)` and `(1,-1)`. -/
def mix : V K →ₗ[K] V K where
  toFun v := (v.1 + v.2, v.1 - v.2)
  map_add' u v := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

/-- Its inverse is half the same matrix. -/
def unmix : V K →ₗ[K] V K where
  toFun v := ((v.1 + v.2) / 2, (v.1 - v.2) / 2)
  map_add' u v := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

/-- Characteristic zero makes the basis change invertible. -/
def mixingEquiv : V K ≃ₗ[K] V K where
  toLinearMap := mix K
  invFun := unmix K
  left_inv v := by
    ext <;> simp [mix, unmix]
  right_inv v := by
    ext <;> simp [mix, unmix] <;> ring

/-- The induced automorphism of the native quotient by all vector squares. -/
noncomputable def exteriorEquiv : ExteriorAlgebra K (V K) ≃ₐ[K] ExteriorAlgebra K (V K) where
  toFun := ExteriorAlgebra.map (mix K)
  invFun := ExteriorAlgebra.map (unmix K)
  left_inv := ExteriorAlgebra.leftInverse_map_iff.mpr (mixingEquiv K).left_inv
  right_inv := ExteriorAlgebra.leftInverse_map_iff.mpr (mixingEquiv K).right_inv
  map_mul' := (ExteriorAlgebra.map (mix K)).map_mul
  map_add' := (ExteriorAlgebra.map (mix K)).map_add
  map_smul' := fun r v => map_smul (ExteriorAlgebra.map (mix K)) r v

/-- The induced quotient map is the native exterior-algebra map. -/
theorem exteriorEquiv_apply (v : ExteriorAlgebra K (V K)) :
    exteriorEquiv K v = ExteriorAlgebra.map (mix K) v := by
  simp only [exteriorEquiv, AlgEquiv.coe_mk]

/-- Images of the original generators under the quotient automorphism. -/
theorem exteriorEquiv_e₀ :
    exteriorEquiv K (ExteriorAlgebra.ι K (e₀ K)) =
      ExteriorAlgebra.ι K (e₀ K) + ExteriorAlgebra.ι K (e₁ K) := by
  rw [exteriorEquiv_apply]
  rw [ExteriorAlgebra.map_apply_ι, ← map_add]
  congr 1
  ext <;> simp [mix, e₀, e₁]

/-- The second image is the difference of the generators. -/
theorem exteriorEquiv_e₁ :
    exteriorEquiv K (ExteriorAlgebra.ι K (e₁ K)) =
      ExteriorAlgebra.ι K (e₀ K) - ExteriorAlgebra.ι K (e₁ K) := by
  rw [exteriorEquiv_apply]
  rw [ExteriorAlgebra.map_apply_ι, ← map_sub]
  congr 1
  ext <;> simp [mix, e₀, e₁]

/-- Neither original line contains the first image; hence no component permutation works. -/
theorem image_e₀_not_original_lines :
    (∀ r : K, exteriorEquiv K (ExteriorAlgebra.ι K (e₀ K)) ≠
      r • ExteriorAlgebra.ι K (e₀ K)) ∧
    (∀ r : K, exteriorEquiv K (ExteriorAlgebra.ι K (e₀ K)) ≠
      r • ExteriorAlgebra.ι K (e₁ K)) := by
  constructor
  · intro r h
    rw [exteriorEquiv_apply] at h
    rw [ExteriorAlgebra.map_apply_ι, ← map_smul, ExteriorAlgebra.ι_inj] at h
    have hh := congrArg Prod.snd h
    simp [mix, e₀] at hh
  · intro r h
    rw [exteriorEquiv_apply] at h
    rw [ExteriorAlgebra.map_apply_ι, ← map_smul, ExteriorAlgebra.ι_inj] at h
    have hh := congrArg Prod.fst h
    simp [mix, e₀, e₁] at hh

omit [CharZero K] in
/-- Both mixed generators square to zero and satisfy the exterior cross relation. -/
theorem mixed_relations :
    let x := ExteriorAlgebra.ι K (mix K (e₀ K))
    let y := ExteriorAlgebra.ι K (mix K (e₁ K))
    x * x = 0 ∧ y * y = 0 ∧ x * y + y * x = 0 := by
  exact ⟨ExteriorAlgebra.ι_sq_zero _, ExteriorAlgebra.ι_sq_zero _,
    ExteriorAlgebra.ι_add_mul_swap _ _⟩

omit [CharZero K] in
/-- Equal weights with all four entries `-1` have the negative-flip braiding. -/
def braiding : V K ⊗[K] V K →ₗ[K] V K ⊗[K] V K :=
  -(TensorProduct.comm K (V K) (V K)).toLinearMap

omit [CharZero K] in
/-- The braiding coefficient is `-1` on every pair, including the new components. -/
theorem braiding_tmul (v w : V K) :
    braiding K (v ⊗ₜ[K] w) = -(w ⊗ₜ[K] v) := by
  simp [braiding]

omit [CharZero K] in
/-- Simultaneous mixing commutes with the actual tensor-product braiding. -/
theorem preserves_braiding :
    (TensorProduct.map (mix K) (mix K)).comp (braiding K) =
      (braiding K).comp (TensorProduct.map (mix K) (mix K)) := by
  apply TensorProduct.ext'
  intro v w
  simp [braiding]

end TauCetiRoadmap.PrincipalDiagonalHopfLiftings.EqualWeightMixing
