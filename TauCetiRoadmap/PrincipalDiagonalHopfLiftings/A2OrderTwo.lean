module

public import Mathlib.Algebra.FreeAlgebra
import Mathlib.Tactic.Abel

/-!
# A2 at order two

The free-algebra word witness distinguishes the minimal power-deleted quotient
from the distinguished pre-Nichols presentation in README §1.1.
-/

public section

namespace TauCetiRoadmap.PrincipalDiagonalHopfLiftings.A2OrderTwo

variable {K : Type*} [CommRing K]

/-- The second braided adjoint at diagonal entry `-1`. The first bracket has
weight `χ₁χ₂`, so its braiding coefficient with `x₁` is `-q`. -/
theorem secondAdjoint_eq (x₁ x₂ : FreeAlgebra K Bool) (q : K) :
    x₁ * (x₁ * x₂ - q • (x₂ * x₁)) + q • ((x₁ * x₂ - q • (x₂ * x₁)) * x₁) =
      x₁ * x₁ * x₂ - q ^ 2 • (x₂ * x₁ * x₁) := by
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
    pow_two, mul_assoc]
  abel

/-- The canonical map to the word-basis monoid algebra. -/
private noncomputable def toWords :
    FreeAlgebra K Bool →ₐ[K] MonoidAlgebra K (FreeMonoid Bool) :=
  FreeAlgebra.lift K fun b => MonoidAlgebra.of K (FreeMonoid Bool) (FreeMonoid.of b)

/-- The coefficient of the word `x₁x₁x₂` stays `1` for any proposed commutation scalar. -/
theorem squareCommute_ne_zero [Nontrivial K] (c : K) :
    let x₁ := FreeAlgebra.ι K false
    let x₂ := FreeAlgebra.ι K true
    x₁ * x₁ * x₂ - c • (x₂ * x₁ * x₁) ≠ 0 := by
  dsimp only
  classical
  intro h
  have hc := congrArg (fun f =>
    (toWords f).coeff (FreeMonoid.of false * FreeMonoid.of false * FreeMonoid.of true)) h
  have hw : FreeMonoid.of false * FreeMonoid.of false * FreeMonoid.of true ≠
      FreeMonoid.of true * FreeMonoid.of false * FreeMonoid.of false := by
    intro heq
    have hl := congrArg FreeMonoid.toList heq
    simp only [FreeMonoid.toList_mul, FreeMonoid.toList_of, List.cons_append,
      List.nil_append, List.cons.injEq, Bool.false_eq_true, false_and] at hl
  simp [toWords, MonoidAlgebra.of, hw] at hc

end TauCetiRoadmap.PrincipalDiagonalHopfLiftings.A2OrderTwo
