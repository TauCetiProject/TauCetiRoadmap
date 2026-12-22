import Mathlib
import TauCeti.CategoryTheory.Semisimple.Rigid

/-!
# Fusion matrices and fusion graphs of semisimple multitensor categories: target signatures

The roadmap is README.md; this file is not the roadmap. It suggests forms for the main definitions
and states, with `sorry`, headline theorems against the pinned Mathlib and Tau Ceti. It is not an
exhaustive list of the roadmap's targets.

The unit is not assumed simple and the simple classes are not assumed finite. Products of matrices
with finite rows are therefore written as sums over the finite support of a row.
-/

namespace TauCetiRoadmap.MultitensorFusionGraphs

open CategoryTheory MonoidalCategory TauCeti

universe w v u

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C]

/-! ## Layer 2: fusion matrices -/

section Matrices

variable [Preadditive C] [Linear k C] [MonoidalCategory C]

/-- The right fusion matrix of an arbitrary object `z` (2.1): the entry `(x, y)` is the multiplicity
of `y` in `x ⊗ z`. -/
noncomputable def rightFusionMatrix (z : C) : Matrix (SimpleClasses C) (SimpleClasses C) ℕ :=
  Matrix.of fun x y ↦ Module.finrank k (x.repr ⊗ z ⟶ y.repr)

/-- The left fusion matrix of an arbitrary object `z` (2.1): the entry `(x, y)` is the multiplicity
of `y` in `z ⊗ x`. -/
noncomputable def leftFusionMatrix (z : C) : Matrix (SimpleClasses C) (SimpleClasses C) ℕ :=
  Matrix.of fun x y ↦ Module.finrank k (z ⊗ x.repr ⟶ y.repr)

/-- For the representative of a simple class the left fusion matrix is the one of the library. -/
theorem leftFusionMatrix_repr (S : SimpleClasses C) :
    leftFusionMatrix k S.repr = fusionMatrix k S := sorry

end Matrices

variable [IsAlgClosed k] [Abelian C] [Linear k C] [IsFiniteSemisimpleCategory C]
  [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

/-- The rows of a right fusion matrix are finitely supported (2.1). -/
theorem finite_support_rightFusionMatrix (z : C) (x : SimpleClasses C) :
    (Function.support (rightFusionMatrix k z x)).Finite := sorry

/-- Right fusion matrices multiply as the objects do (2.2). The sum over `w` is finite. -/
theorem finsum_rightFusionMatrix_mul (a b : C) (x y : SimpleClasses C) :
    ∑ᶠ w, rightFusionMatrix k a x w * rightFusionMatrix k b w y =
      rightFusionMatrix k (a ⊗ b) x y := sorry

/-- Left fusion matrices multiply in the opposite order (2.2). -/
theorem finsum_leftFusionMatrix_mul (a b : C) (x y : SimpleClasses C) :
    ∑ᶠ w, leftFusionMatrix k a x w * leftFusionMatrix k b w y =
      leftFusionMatrix k (b ⊗ a) x y := sorry

/-- Left and right fusion matrices commute (2.2). -/
theorem finsum_leftFusionMatrix_mul_rightFusionMatrix (a b : C) (x y : SimpleClasses C) :
    ∑ᶠ w, leftFusionMatrix k a x w * rightFusionMatrix k b w y =
      ∑ᶠ w, rightFusionMatrix k b x w * leftFusionMatrix k a w y := sorry

section Rigid

variable [RigidCategory C]

/-- A simple object is isomorphic to its double dual, for any unit (1.2). -/
theorem nonempty_iso_rightDual_rightDual (z : C) [Simple z] : Nonempty (z ≅ (zᘁ)ᘁ) := sorry

/-- The transpose of a right fusion matrix is that of the dual object (2.2). -/
theorem rightFusionMatrix_rightDual (z : C) :
    rightFusionMatrix k (zᘁ) = (rightFusionMatrix k z).transpose := sorry

/-- Duality of simple classes exchanges left and right fusion matrices (2.2). -/
theorem leftFusionMatrix_eq_rightFusionMatrix_dual (z : C) (x y : SimpleClasses C) :
    leftFusionMatrix k z x y = rightFusionMatrix k (zᘁ) x.dual y.dual := sorry

end Rigid

/-! ## Layer 3: fusion graphs -/

/-- The vertices of the right fusion graph of `z` (3.1): the simple classes, with the object `z`
recorded in the type. -/
@[nolint unusedArguments]
def FusionGraph (_z : C) : Type _ := SimpleClasses C

/-- The arrows from `x` to `y` in the right fusion graph of `z` are indexed by the multiplicity of
`y` in `x ⊗ z` (3.1). -/
@[reducible]
noncomputable def fusionQuiver (z : C) : Quiver (FusionGraph z) where
  Hom x y := Fin (rightFusionMatrix k z x y)

/-- The right tensor powers `x ⊗ z ⊗ ⋯ ⊗ z`, bracketed to the left. -/
def tensorPow (x z : C) : ℕ → C
  | 0 => x
  | n + 1 => tensorPow x z n ⊗ z

/-- The number of paths of length `n` from `x` to `y` in the right fusion graph of `z` is the
multiplicity of `y` in `x ⊗ z^n` (3.1). -/
theorem card_path_eq_finrank (z : C) (x y : SimpleClasses C) (n : ℕ) :
    letI := fusionQuiver k z
    Nat.card {p : Quiver.Path (V := FusionGraph z) x y // p.length = n} =
      Module.finrank k (tensorPow x.repr z n ⟶ y.repr) := sorry

end TauCetiRoadmap.MultitensorFusionGraphs
