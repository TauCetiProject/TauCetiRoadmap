module

public import Mathlib.Algebra.RingQuot
public import Mathlib.RingTheory.FreeRing
public import Mathlib.Analysis.Quaternion
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Category.ModuleCat.Simple
public import Mathlib.RingTheory.Artinian.Defs
public import TauCeti.Algebra.Category.ModuleCat.RepresentationFinite
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Species and hereditary artinian rings: interface prototypes

The roadmap is README.md; this file is not the roadmap. The genuine carriers below
test an ordered species, its noncommutative tensor-ring presentation, and the
positive-definiteness form of the finite-type theorem for a species over a field.
The concrete real/complex and real/quaternion rings use native matrix subrings.
Only theorem proofs are admitted; no carrier or property is an unspecified `Prop`.

The full modulation theorem additionally needs the compatible bimodule duals and
the Cartan/root comparison from README Layers 1–4. The full DRS theorem needs the
choice-independent basic-ring species, iterated semilinear dual certificates and
branch-system construction of Layers 5–6. In particular a pair of initial dimensions
is not a substitute for these missing carriers. The uniform dihedral existence
theorem is stated using two simple classes and `m` indecomposable classes.
The proved recurrence check does not discharge that admitted existence theorem
or the division-ring construction required in README Layer 7.3.
-/

@[expose] public noncomputable section

open MulOpposite CategoryTheory
open scoped BigOperators

namespace TauCetiRoadmap.RepresentationTheory.SpeciesAndHereditaryArtinianRings

universe u

/-- Arrow `i → j` has left scalars `D j` and right scalars `D i`.
Zero bimodules represent absent arrows; parallel arrows have been summed. -/
structure Species (n : ℕ) where
  D : Fin n → Type u
  divisionRing : ∀ i, DivisionRing (D i)
  M : Fin n → Fin n → Type u
  addCommGroup : ∀ i j, AddCommGroup (M i j)
  leftModule : ∀ i j, Module (D j) (M i j)
  rightModule : ∀ i j, Module (D i)ᵐᵒᵖ (M i j)
  commute : ∀ i j, SMulCommClass (D j) (D i)ᵐᵒᵖ (M i j)
  finiteLeft : ∀ i j, Module.Finite (D j) (M i j)
  finiteRight : ∀ i j, Module.Finite (D i)ᵐᵒᵖ (M i j)

attribute [instance] Species.divisionRing Species.addCommGroup Species.leftModule
  Species.rightModule Species.commute Species.finiteLeft Species.finiteRight

namespace Species

variable {n : ℕ} (S : Species.{u} n)

/-- A chosen topological ordering of the support. -/
def IsOrdered : Prop := ∀ i j, Nontrivial (S.M i j) → i < j

/-- Generators of the tensor ring: vertex coefficients and arrow-bimodule elements. -/
def Generators : Type u := (Σ i, S.D i) ⊕ (Σ i, Σ j, S.M i j)

/-- A coefficient at one vertex, in the free-ring presentation. -/
def coefficient (i : Fin n) (d : S.D i) : FreeRing S.Generators :=
  FreeRing.of (.inl ⟨i, d⟩)

/-- An arrow-bimodule element in the free-ring presentation. -/
def arrow (i j : Fin n) (m : S.M i j) : FreeRing S.Generators :=
  FreeRing.of (.inr ⟨i, j, m⟩)

/-- Relations for the tensor ring over the product of the vertex division rings.
In particular there are no relations killing products along composable paths. -/
inductive TensorRel : FreeRing S.Generators → FreeRing S.Generators → Prop
  | coefficient_add (i) (d e : S.D i) :
      TensorRel (S.coefficient i (d + e)) (S.coefficient i d + S.coefficient i e)
  | coefficient_mul (i) (d e : S.D i) :
      TensorRel (S.coefficient i (d * e)) (S.coefficient i d * S.coefficient i e)
  | orthogonal (i j) (h : i ≠ j) (d : S.D i) (e : S.D j) :
      TensorRel (S.coefficient i d * S.coefficient j e) 0
  | unit : TensorRel (∑ i, S.coefficient i 1) 1
  | arrow_add (i j) (m m' : S.M i j) :
      TensorRel (S.arrow i j (m + m')) (S.arrow i j m + S.arrow i j m')
  | left_action (i j) (e : S.D j) (m : S.M i j) :
      TensorRel (S.coefficient j e * S.arrow i j m) (S.arrow i j (e • m))
  | right_action (i j) (d : S.D i) (m : S.M i j) :
      TensorRel (S.arrow i j m * S.coefficient i d) (S.arrow i j (op d • m))
  | left_zero (i j k) (h : k ≠ j) (d : S.D k) (m : S.M i j) :
      TensorRel (S.coefficient k d * S.arrow i j m) 0
  | right_zero (i j k) (h : k ≠ i) (d : S.D k) (m : S.M i j) :
      TensorRel (S.arrow i j m * S.coefficient k d) 0

/-- A genuine ring presentation of the noncommutative tensor ring. Layer 2 proves
the universal property and comparison with the direct sum of balanced tensor powers. -/
abbrev TensorRing := RingQuot S.TensorRel

end Species

/-- A species over a common central field. The two scalar-tower laws express the
agreement of that field's left and right actions on each arrow bimodule. -/
structure FieldSpecies (𝕜 : Type u) [Field 𝕜] (n : ℕ) extends Species.{u} n where
  algebra : ∀ i, Algebra 𝕜 (D i)
  finiteDivision : ∀ i, Module.Finite 𝕜 (D i)
  groundModule : ∀ i j, Module 𝕜 (M i j)
  leftTower : ∀ i j, IsScalarTower 𝕜 (D j) (M i j)
  rightTower : ∀ i j, IsScalarTower 𝕜 (D i)ᵐᵒᵖ (M i j)
  finiteArrow : ∀ i j, Module.Finite 𝕜 (M i j)

attribute [instance] FieldSpecies.algebra FieldSpecies.finiteDivision
  FieldSpecies.groundModule FieldSpecies.leftTower FieldSpecies.rightTower
  FieldSpecies.finiteArrow

/-- The real extension of the weighted Tits form. No perfection assumption is needed. -/
def FieldSpecies.titsForm {𝕜 : Type u} [Field 𝕜] {n : ℕ}
    (S : FieldSpecies 𝕜 n) (x : Fin n → ℝ) : ℝ :=
  (∑ i, (Module.finrank 𝕜 (S.D i) : ℝ) * x i ^ 2) -
    ∑ i, ∑ j, (Module.finrank 𝕜 (S.M i j) : ℝ) * x i * x j

/-- Gabriel–Dlab–Ringel in its quadratic-form version for ordered field species.
The module universe equals the universe of the coefficient rings. -/
theorem FieldSpecies.finiteType_iff_positiveDefinite {𝕜 : Type u} [Field 𝕜]
    {n : ℕ} (S : FieldSpecies 𝕜 n) (hS : S.toSpecies.IsOrdered) :
    TauCeti.IsRepresentationFinite.{u} S.toSpecies.TensorRing ↔
      ∀ x : Fin n → ℝ, x ≠ 0 → 0 < S.titsForm x := sorry

/-- The lower triangular ring with real upper-left entry and entries in `D` below
and at the lower-right corner. This is the one-arrow ring `T(ℝ,D;D)`. -/
def realTriangularSubring (D : Type*) [Ring D] [Algebra ℝ D] :
    Subring (Matrix (Fin 2) (Fin 2) D) where
  carrier := {a | a 0 1 = 0 ∧ a 0 0 ∈ (algebraMap ℝ D).range}
  zero_mem' := ⟨rfl, (algebraMap ℝ D).range.zero_mem⟩
  one_mem' := ⟨by simp, (algebraMap ℝ D).range.one_mem⟩
  add_mem' := by
    intro a b ha hb
    exact ⟨by simpa using congrArg₂ (· + ·) ha.1 hb.1,
      (algebraMap ℝ D).range.add_mem ha.2 hb.2⟩
  neg_mem' := by
    intro a ha
    exact ⟨by simpa using congrArg Neg.neg ha.1,
      (algebraMap ℝ D).range.neg_mem ha.2⟩
  mul_mem' := by
    intro a b ha hb
    constructor
    · simp [Matrix.mul_apply, Fin.sum_univ_two, ha.1, hb.1]
    · simpa [Matrix.mul_apply, Fin.sum_univ_two, ha.1] using
        (algebraMap ℝ D).range.mul_mem ha.2 hb.2

/-- Concrete real–complex triangular ring. -/
abbrev RealComplexRing := ↥(realTriangularSubring ℂ)

/-- Concrete real–quaternion triangular ring. -/
abbrev RealQuaternionRing := ↥(realTriangularSubring (Quaternion ℝ))

/-- Isomorphism classes of finitely generated indecomposable left modules, using
exactly the full subcategory appearing in `TauCeti.IsRepresentationFinite`. -/
abbrev IndecomposableClasses (A : Type u) [Ring A] :=
  Skeleton (ObjectProperty.FullSubcategory
    fun M : ModuleCat.{u} A ↦ Module.Finite A M ∧ Indecomposable M)

/-- The real–complex ring is representation-finite. -/
theorem realComplex_finiteType :
    TauCeti.IsRepresentationFinite.{0} RealComplexRing := sorry

/-- The full module problem has four classes; the subspace problem has three. -/
theorem realComplex_count : Nat.card (IndecomposableClasses RealComplexRing) = 4 := sorry

/-- The explicit family in README Layer 7.2 witnesses infinite representation type. -/
theorem realQuaternion_infiniteType :
    ¬ TauCeti.IsRepresentationFinite.{0} RealQuaternionRing := sorry

/-- Simple-module isomorphism classes in the same module universe. -/
abbrev SimpleClasses (A : Type u) [Ring A] :=
  Skeleton (ObjectProperty.FullSubcategory fun M : ModuleCat.{u} A ↦ Simple M)

/-- The finite-order quantum-chain realization: a two-sided hereditary artinian ring
with two simple classes and `m` indecomposable classes. Heredity is stated intrinsically
as projectivity of left ideals of the ring and of its opposite. Layer 7.3 requires
the division-ring construction and identifies its DRS diagram with I₂(m). -/
theorem dihedral_exists (m : ℕ) (hm : 4 ≤ m) :
    ∃ (A : Type) (ringA : Ring A),
      letI : Ring A := ringA
      IsArtinianRing A ∧ IsArtinianRing Aᵐᵒᵖ ∧
        (∀ I : Ideal A, Module.Projective A I) ∧
        (∀ I : Ideal Aᵐᵒᵖ, Module.Projective Aᵐᵒᵖ I) ∧
        TauCeti.IsRepresentationFinite.{0} A ∧
        Nat.card (SimpleClasses A) = 2 ∧
        Nat.card (IndecomposableClasses A) = m := sorry

/-- The five-class existence statement historically established by Schofield. -/
theorem schofield_exists :
    ∃ (A : Type) (ringA : Ring A),
      letI : Ring A := ringA
      IsArtinianRing A ∧ IsArtinianRing Aᵐᵒᵖ ∧
        (∀ I : Ideal A, Module.Projective A I) ∧
        (∀ I : Ideal Aᵐᵒᵖ, Module.Projective Aᵐᵒᵖ I) ∧
        TauCeti.IsRepresentationFinite.{0} A ∧
        Nat.card (SimpleClasses A) = 2 ∧
        Nat.card (IndecomposableClasses A) = 5 :=
  dihedral_exists 5 (by decide)

/-- Real–complex quadratic form. -/
def complexForm (a b : ℝ) : ℝ := a ^ 2 + 2 * b ^ 2 - 2 * a * b

/-- Real–quaternion quadratic form. -/
def quaternionForm (a b : ℝ) : ℝ := a ^ 2 + 4 * b ^ 2 - 4 * a * b

/-- The quaternion form has a nonzero isotropic vector. -/
theorem quaternionForm_square (a b : ℝ) : quaternionForm a b = (a - 2 * b) ^ 2 := by
  dsimp [quaternionForm]
  ring

/-- Long roots in the real–complex example do not have value one. -/
example : complexForm 0 1 = 2 ∧ complexForm 2 1 = 2 := by
  norm_num [complexForm]

/-- DRS dimension sequences, with insertion between consecutive entries.
Closure under cyclic rotation is a theorem, not an extra unverified identification. -/
inductive IsDimensionSequence : List ℕ → Prop
  | base : IsDimensionSequence [0, 0]
  | insert (l r : List ℕ) (a b : ℕ) :
      IsDimensionSequence (l ++ a :: b :: r) →
      IsDimensionSequence (l ++ (a + 1) :: 1 :: (b + 1) :: r)

/-- The cyclic dimension sequence required in Schofield's example. -/
theorem schofield_dimensionSequence : IsDimensionSequence [1, 2, 2, 1, 3] := by
  have h₃ : IsDimensionSequence [1, 1, 1] :=
    IsDimensionSequence.insert [] [] 0 0 IsDimensionSequence.base
  have h₄ : IsDimensionSequence [1, 2, 1, 2] :=
    IsDimensionSequence.insert [1] [] 1 1 h₃
  exact IsDimensionSequence.insert [1, 2] [] 1 2 h₄

/-- Iterating the integral branch recurrence, retaining every vector after `curr`. -/
def branchTail : List ℕ → (ℤ × ℤ) → (ℤ × ℤ) → List (ℤ × ℤ)
  | [], _, _ => []
  | a :: as, prev, curr =>
      let next := ((a : ℤ) * curr.1 - prev.1, (a : ℤ) * curr.2 - prev.2)
      next :: branchTail as curr next

/-- The five nonnegative branch vectors include the initial `(0,1)`; the final
`(0,-1)` terminates the recurrence and is not an indecomposable dimension. -/
example : branchTail [1, 2, 2, 1, 3] (-1, 0) (0, 1) =
    [(1, 1), (2, 1), (3, 1), (1, 0), (0, -1)] := by
  norm_num [branchTail]

/-- The left-dual rotation for the extension with right-dual period `(1,2,2,1,3)`
gives the dimension coordinates used for the realization in README Layer 7.3. -/
example : branchTail [1, 3, 1, 2, 2] (-1, 0) (0, 1) =
    [(1, 1), (3, 2), (2, 1), (1, 0), (0, -1)] := by
  norm_num [branchTail]

end TauCetiRoadmap.RepresentationTheory.SpeciesAndHereditaryArtinianRings
