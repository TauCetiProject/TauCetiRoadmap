import Mathlib.CategoryTheory.GradedObject.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic

/-!
# Suggested interfaces for monoid-graded monoidal categories

These are suggested forms, never an exhaustive checklist. The README is
the definitive specification. Laws and theorem proofs remain admitted;
the displayed objects, morphisms and natural-transformation components
are actual data. No second graded category or dummy condition is introduced.
The small-universe signatures below represent the general-universe README.
-/

namespace TauCetiRoadmap.MonoidGradedMonoidalCategories

open CategoryTheory

universe u v

/-- README 1.1: labels with the scalar group recorded in the object type. -/
structure ScalarObject (S : Type u) (A : Type v) where
  grade : S

/-- Equal labels carry genuine scalar morphisms; different labels have no arrows. -/
structure ScalarHom {S : Type u} {A : Type v}
    (X Y : ScalarObject S A) where
  grade_eq : X.grade = Y.grade
  scalar : A

instance scalarCategory (S : Type u) (A : Type v) [CommGroup A] :
    Category (ScalarObject S A) where
  Hom X Y := ScalarHom X Y
  id X := ⟨rfl, 1⟩
  comp f g := ⟨f.grade_eq.trans g.grade_eq, f.scalar * g.scalar⟩
  id_comp := by intros; sorry
  comp_id := by intros; sorry
  assoc := by intros; sorry

/-- README 1.1: object multiplication keeps the order of a noncommutative monoid. -/
def scalarTensorObject {S : Type u} {A : Type v} [Monoid S]
    (X Y : ScalarObject S A) : ScalarObject S A := ⟨X.grade * Y.grade⟩

/-- README 0.1: native multiplicative grading, expressed through Additive. -/
abbrev MonoidGraded (k S : Type) [Field k] :=
  GradedObject (Additive S) (ModuleCat k)

/-- README 0.1: the actual homogeneous line. -/
noncomputable def homogeneousLine (k S : Type) [Field k] (s : S) :
    MonoidGraded k S := by
  classical
  exact (GradedObject.single (Additive.ofMul s)).obj (ModuleCat.of k k)

/-- README 2.1: native coproduct pushforward, with its fibre formula. -/
noncomputable def gradingPushforward (k S T : Type) [Field k]
    [Monoid S] [Monoid T] (f : S →* T) :
    MonoidGraded k S ⥤ MonoidGraded k T :=
  GradedObject.map (ModuleCat k) (fun s : Additive S => Additive.ofMul (f s.toMul))

/-- README 2.2: actual scalar components, including zero scalars. -/
def diagonalNat {k S : Type} [Field k] [Monoid S] (χ : S →* k) :
    𝟭 (MonoidGraded k S) ⟶ 𝟭 (MonoidGraded k S) where
  app V s := ModuleCat.ofHom (χ s.toMul • LinearMap.id)
  naturality := by intros; sorry

theorem diagonalNat_component {k S : Type} [Field k] [Monoid S]
    (χ : S →* k) (V : MonoidGraded k S) (s : S) (v : V (Additive.ofMul s)) :
    ((diagonalNat χ).app V (Additive.ofMul s)).hom v = χ s • v := by
  sorry

/-- Composition is pointwise multiplication, not composition of label maps. -/
theorem diagonalNat_mul {k S : Type} [Field k] [Monoid S] (χ ψ : S →* k) :
    diagonalNat (χ * ψ) = diagonalNat χ ≫ diagonalNat ψ := by
  sorry

/-- The elementary monoid character giving degree-zero projection, README 2.2. -/
def degreeZeroCharacter (k : Type) [Field k] : Multiplicative ℕ →* k where
  toFun n := if n.toAdd = 0 then 1 else 0
  map_one' := by sorry
  map_mul' := by intros; sorry

theorem degreeZeroCharacter_positive (k : Type) [Field k] (n : ℕ) (hn : 0 < n) :
    degreeZeroCharacter k (Multiplicative.ofAdd n) = 0 := by
  sorry

/-- README 3.1: the source 2-cochain differential, with its actual orientation. -/
def cochainDifferential {G k : Type} [Group G] [Field k]
    (b : G → G → kˣ) (g h l : G) : kˣ :=
  b h l * b g (h * l) / (b (g * h) l * b g h)

/-- README 3.1: explicit unit-normalizing cochain, not merely its existence. -/
noncomputable def normalizationCochain {G k : Type} [Group G] [Field k]
    (ω : G → G → G → kˣ) (g h : G) : kˣ := by
  classical
  exact if g = 1 then (ω 1 1 h)⁻¹ else if h = 1 then ω g 1 1 else 1

/-- Tensorator for source ω and target ω·d b uses b⁻¹, README 3.1. -/
def gaugeTensorScalar {G k : Type} [Group G] [Field k]
    (b : G → G → kˣ) (g h : G) : kˣ := (b g h)⁻¹

end TauCetiRoadmap.MonoidGradedMonoidalCategories
