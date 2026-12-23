import Mathlib
import TauCeti.CategoryTheory.Monoidal.TensorPow.Basic
import TauCeti.CategoryTheory.Semisimple.Rigid

/-!
# Fusion matrices and fusion graphs of semisimple multitensor categories: target signatures

The roadmap is README.md; this file is not the roadmap. It suggests forms for the main definitions
and states, with `sorry`, headline theorems against the pinned Mathlib and Tau Ceti. It is not an
exhaustive list of the roadmap's targets.

The unit is not assumed simple and the simple classes are not assumed finite. Products of matrices
with finite rows are therefore written as sums over the finite support of a row.

Every headline theorem of the README is statable at the pins. The first main theorem is stated in
Layer 2. Of the second, the path count, the matching under duality and the finiteness at different
roots are stated in Layer 3. The part of a fusion graph reachable from a root is connected by its
definition; the graph is locally finite by the finiteness of rows and the transpose identity of
Layer 2, and for a self-dual object it is undirected by the transpose identity and the invariance of
the matrices under isomorphism.
-/

namespace TauCetiRoadmap.MultitensorFusionGraphs

open CategoryTheory MonoidalCategory TauCeti

universe w v u

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C]

/-! ## Layer 1: components and multiplicities -/

/-- A simple object is isomorphic to its double dual, for any unit (1.2). -/
theorem nonempty_iso_rightDual_rightDual [Abelian C] [IsFiniteSemisimpleCategory C]
    [MonoidalCategory C] [MonoidalPreadditive C] [RigidCategory C] (z : C) [Simple z] :
    Nonempty (z ≅ (zᘁ)ᘁ) := sorry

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

/-- The left fusion matrix of the representative of a simple class is the library's fusion matrix
of that class, so the two put `z` on the same side. -/
example (S : SimpleClasses C) : leftFusionMatrix k S.repr = fusionMatrix k S := rfl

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

/-- The transpose of a right fusion matrix is that of the dual object (2.2). -/
theorem rightFusionMatrix_rightDual (z : C) :
    rightFusionMatrix k (zᘁ) = (rightFusionMatrix k z).transpose := sorry

/-- Duality of simple classes exchanges left and right fusion matrices (2.2). -/
theorem leftFusionMatrix_eq_rightFusionMatrix_dual (z : C) (x y : SimpleClasses C) :
    leftFusionMatrix k z x y = rightFusionMatrix k (zᘁ) x.dual y.dual := sorry

end Rigid

/-! ## Layer 3: fusion graphs -/

/-- The vertices of the right fusion graph of `z` over `k` (3.1): the simple classes, with the
field and the object `z` recorded in the type, so that the arrows are an instance. -/
@[nolint unusedArguments]
def FusionGraph (_k : Type w) (_z : C) : Type u := SimpleClasses C

/-- The arrows from `x` to `y` in the right fusion graph of `z` are indexed by the multiplicity of
`y` in `x ⊗ z` (3.1). -/
noncomputable instance fusionQuiver (z : C) : Quiver (FusionGraph k z) where
  Hom x y := Fin (rightFusionMatrix k z x y)

/-- The number of paths of length `n` from `x` to `y` in the right fusion graph of `z` is the
multiplicity of `y` in `x ⊗ z^n` (3.1). -/
theorem card_path_eq_finrank (z : C) (x y : SimpleClasses C) (n : ℕ) :
    Nat.card {p : Quiver.Path (V := FusionGraph k z) x y // p.length = n} =
      Module.finrank k (x.repr ⊗ tensorPow z n ⟶ y.repr) := sorry

/-- The vertices of the right fusion graph of `z` seen from the simple class `x` (3.2): the simple
classes that occur in `x ⊗ z^n` for some `n`. -/
def reachableClasses (z : C) (x : SimpleClasses C) : Set (SimpleClasses C) :=
  {y | ∃ n, Module.finrank k (x.repr ⊗ tensorPow z n ⟶ y.repr) ≠ 0}

section SelfDual

variable [RigidCategory C]

/-- **Matching** (3.3). Let `z` be self-dual, let `i` and `j` be the classes of two simple summands
of the unit, and let `y` be a simple class of source `i` and target `j`, that is, with
`i ⊗ y` and `y ⊗ j` nonzero. Then for every `n` the multiplicity of `y` in `i ⊗ z^n` is that of
`y*` in `j ⊗ z^n`. So `y ↦ y*` is a depth-preserving bijection from the vertices of target `j`
seen from `i` to the vertices of target `i` seen from `j`. -/
theorem finrank_tensorPow_hom_eq_dual (z : C) (hz : Nonempty (z ≅ zᘁ))
    (i j y : SimpleClasses C) (hi : simpleMultiplicities (𝟙_ C) i ≠ 0)
    (hj : simpleMultiplicities (𝟙_ C) j ≠ 0) (hyi : ¬ Limits.IsZero (i.repr ⊗ y.repr))
    (hyj : ¬ Limits.IsZero (y.repr ⊗ j.repr)) (n : ℕ) :
    Module.finrank k (i.repr ⊗ tensorPow z n ⟶ y.repr) =
      Module.finrank k (j.repr ⊗ tensorPow z n ⟶ y.dual.repr) := sorry

/-- **Finiteness at different roots** (3.3). Let `z` be self-dual and let `i` and `j` be the
classes of two simple summands of the unit such that `i ⊗ z^m ⊗ j` is nonzero for some `m`. Then
the graph of `z` seen from `i` is finite exactly when the one seen from `j` is. -/
theorem finite_reachableClasses_iff (z : C) (hz : Nonempty (z ≅ zᘁ))
    (i j : SimpleClasses C) (hi : simpleMultiplicities (𝟙_ C) i ≠ 0)
    (hj : simpleMultiplicities (𝟙_ C) j ≠ 0)
    (hm : ∃ m, ¬ Limits.IsZero (i.repr ⊗ tensorPow z m ⊗ j.repr)) :
    (reachableClasses k z i).Finite ↔ (reachableClasses k z j).Finite := sorry

end SelfDual

end TauCetiRoadmap.MultitensorFusionGraphs
