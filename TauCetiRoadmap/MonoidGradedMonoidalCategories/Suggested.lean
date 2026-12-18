import Mathlib.Tactic.Abel
import Mathlib.CategoryTheory.GradedObject.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# MonoidGradedMonoidalCategories: target signatures

README.md is definitive. The scalar category, naturality, zero-valued
character, composition and explicit all-slot cocycle normalization have complete
proofs. Invertibility is also proved by an explicit natural inverse and
a constant ULift(k) test object. The remaining admitted forms specify all monoidal identity
endomorphism classification, homogeneous-line dualizability and strong
pushforward on native all-graded modules. The finite-total normalized carrier,
its automorphisms, duals and gauge changes are consumed from TauCeti.
The full unnormalized category/equivalence headlines require the extended
unitor data of README3.1 and are not asserted by this file's scalar formulas.
-/

namespace TauCetiRoadmap.MonoidGradedMonoidalCategories

open CategoryTheory MonoidalCategory

universe u v

/-- README 1.1: labels with the scalar group recorded in the object type. -/
structure ScalarObject (S : Type u) (A : Type v) where
  grade : S

/-- Equal labels carry genuine scalar morphisms; different labels have no arrows. -/
structure ScalarHom {S : Type u} {A : Type v}
    (X Y : ScalarObject S A) where
  grade_eq : X.grade = Y.grade
  scalar : A

/-- The scalar-labelled category, with all category laws proved. -/
instance scalarCategory (S : Type u) (A : Type v) [CommGroup A] :
    Category (ScalarObject S A) where
  Hom X Y := ScalarHom X Y
  id X := ⟨rfl, 1⟩
  comp f g := ⟨f.grade_eq.trans g.grade_eq, f.scalar * g.scalar⟩
  id_comp f := by cases f; simp
  comp_id f := by cases f; simp
  assoc f g h := by cases f; cases g; cases h; simp [mul_assoc]

/-- README 1.1: object multiplication keeps the order of a noncommutative monoid. -/
def scalarTensorObject {S : Type u} {A : Type v} [Monoid S]
    (X Y : ScalarObject S A) : ScalarObject S A := ⟨X.grade * Y.grade⟩

/-- README 0.1: native multiplicative grading, expressed through Additive. -/
abbrev MonoidGraded (k S : Type u) [Field k] :=
  GradedObject (Additive S) (ModuleCat k)

/-- README 0.1: the actual homogeneous line. -/
noncomputable def homogeneousLine (k S : Type u) [Field k] [DecidableEq S] (s : S) :
    MonoidGraded k S := (GradedObject.single (Additive.ofMul s)).obj (ModuleCat.of k k)

/-- README 2.1: native coproduct pushforward, with its fibre formula. -/
noncomputable def gradingPushforward (k S T : Type u) [Field k]
    [Monoid S] [Monoid T] (f : S →* T) :
    MonoidGraded k S ⥤ MonoidGraded k T :=
  GradedObject.map (ModuleCat k) (fun s : Additive S => Additive.ofMul (f s.toMul))

/-- README 2.2: actual scalar components, including zero scalars. -/
def diagonalNat {k S : Type u} [Field k] [Monoid S] (χ : S →* k) :
    𝟭 (MonoidGraded k S) ⟶ 𝟭 (MonoidGraded k S) where
  app V s := ModuleCat.ofHom (χ s.toMul • LinearMap.id)
  naturality V W f := by funext s; ext v; simp

/-- Sanity check: evaluation of the scalar natural-transformation definition. -/
theorem diagonalNat_component {k S : Type u} [Field k] [Monoid S]
    (χ : S →* k) (V : MonoidGraded k S) (s : S) (v : V (Additive.ofMul s)) :
    ((diagonalNat χ).app V (Additive.ofMul s)).hom v = χ s • v := by
  rfl

/-- Composition is pointwise multiplication, not composition of label maps. -/
theorem diagonalNat_mul {k S : Type u} [Field k] [Monoid S] (χ ψ : S →* k) :
    diagonalNat (χ * ψ) = diagonalNat χ ≫ diagonalNat ψ := by
  ext V s v
  change (χ s.toMul * ψ s.toMul) • v = ψ s.toMul • (χ s.toMul • v)
  simp only [smul_smul]
  rw [mul_comm]

/-- The elementary monoid character giving degree-zero projection, README 2.2. -/
def degreeZeroCharacter (k : Type u) [Field k] : Multiplicative ℕ →* k where
  toFun n := if n.toAdd = 0 then 1 else 0
  map_one' := by simp
  map_mul' a b := by simp only [toAdd_mul, Nat.add_eq_zero_iff]; split_ifs <;> simp_all

/-- Sanity check: the degree-zero character vanishes at positive additive degrees. -/
theorem degreeZeroCharacter_positive (k : Type u) [Field k] (n : ℕ) (hn : 0 < n) :
    degreeZeroCharacter k (Multiplicative.ofAdd n) = 0 := by
  simp [degreeZeroCharacter, hn.ne']

/-- README 3.1: the source 2-cochain differential, with its actual orientation. -/
def cochainDifferential {G k : Type u} [Group G] [Field k]
    (b : G → G → kˣ) (g h l : G) : kˣ :=
  b h l * b g (h * l) / (b (g * h) l * b g h)

/-- README 3.1: explicit unit-normalizing cochain, not merely its existence. -/
noncomputable def normalizationCochain {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ) (g h : G) : kˣ := by
  classical
  exact if g = 1 then (ω 1 1 h)⁻¹ else if h = 1 then ω g 1 1 else 1

/-- Tensorator for source ω and target ω·d b uses b⁻¹, README 3.1. -/
def gaugeTensorScalar {G k : Type u} [Group G] [Field k]
    (b : G → G → kˣ) (g h : G) : kˣ := (b g h)⁻¹


/-- The cocycle identity determines the middle-unit associator. -/
theorem cocycle_middle_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω g 1 h = ω g 1 1 * ω 1 1 h := by
  have he : ω g 1 h * (ω g 1 1 * ω 1 1 h) = ω g 1 h * ω g 1 h := by
    simpa [mul_comm, mul_left_comm, mul_assoc] using hω g 1 1 h
  exact (mul_left_cancel he).symm

/-- The explicit cochain normalizes the middle-unit associator. -/
theorem normalization_middle_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω g 1 h * cochainDifferential (normalizationCochain ω) g 1 h = 1 := by
  classical
  have he : (ω 1 1 1 * ω 1 1 1) * ω 1 1 1 =
      (ω 1 1 1 * ω 1 1 1) * 1 := by
    simpa [mul_assoc] using hω 1 1 1 1
  have h111 : ω 1 1 1 = 1 := mul_left_cancel he
  have hb : normalizationCochain ω g 1 = ω g 1 1 := by
    by_cases hg : g = 1
    · subst g; simp [normalizationCochain, h111]
    · simp [normalizationCochain, hg]
  have hc : normalizationCochain ω 1 h = (ω 1 1 h)⁻¹ := by
    simp [normalizationCochain]
  simp only [cochainDifferential, one_mul, mul_one]
  rw [hb, hc, cocycle_middle_unit ω hω]
  simp [div_eq_mul_inv, mul_assoc]


/-- The native convolution instance under the declared preservation imports. -/
noncomputable instance monoidGradedMonoidal (k S : Type u) [Field k] [Monoid S]
    [DecidableEq S] : MonoidalCategory (MonoidGraded k S) := inferInstance

/-- Every multiplicative scalar character gives a monoidal transformation. -/
theorem diagonalNat_monoidal {k S : Type u} [Field k] [Monoid S]
    [DecidableEq S] (χ : S →* k) : NatTrans.IsMonoidal (diagonalNat χ) := by
  constructor
  · change (diagonalNat χ).app (𝟙_ (MonoidGraded k S)) = 𝟙 _
    funext s
    by_cases hs : s = 0
    · subst s; ext v; simp [diagonalNat]
    · apply (GradedObject.Monoidal.isInitialTensorUnitApply s hs).hom_ext
  · intro V W
    change (diagonalNat χ).app (V ⊗ W) = (diagonalNat χ).app V ⊗ₘ (diagonalNat χ).app W
    funext s
    apply GradedObject.Monoidal.tensorObj_ext
    intro i j hij
    change GradedObject.Monoidal.ιTensorObj V W i j s hij ≫
        (diagonalNat χ).app (V ⊗ W) s =
      GradedObject.Monoidal.ιTensorObj V W i j s hij ≫
        GradedObject.Monoidal.tensorHom ((diagonalNat χ).app V) ((diagonalNat χ).app W) s
    rw [GradedObject.Monoidal.ι_tensorHom]
    apply ModuleCat.MonoidalCategory.tensor_ext
    intro x y
    simp [diagonalNat, ← TensorProduct.smul_tmul', smul_smul, ← hij, map_mul, mul_comm]

/-- All monoidal endomorphisms, including noninvertible ones, are scalar characters. -/
theorem monoidalNat_character {k S : Type u} [Field k] [Monoid S] [DecidableEq S]
    (η : 𝟭 (MonoidGraded k S) ⟶ 𝟭 (MonoidGraded k S)) [NatTrans.IsMonoidal η] :
    ∃! χ : S →* k, η = diagonalNat χ := by
  sorry

/-- Invertibility detects nonzero character values, without a group hypothesis. -/
theorem diagonalNat_isIso_iff {k S : Type u} [Field k] [Monoid S]
    (χ : S →* k) : IsIso (diagonalNat.{u,max u v} χ) ↔ ∀ s, χ s ≠ 0 := by
  constructor
  · intro hi
    let := hi
    intro s hz
    let V : MonoidGraded.{u,max u v} k S := fun _ => ModuleCat.of k (ULift.{v} k)
    have e := congrArg (fun η => (η.app V (Additive.ofMul s)).hom (1 : ULift.{v} k))
      (IsIso.hom_inv_id (diagonalNat.{u,max u v} χ))
    change ((inv (diagonalNat.{u,max u v} χ)).app V (Additive.ofMul s)).hom (χ s • (1 : ULift.{v} k)) = (1 : ULift.{v} k) at e
    simp [hz] at e
  · intro hχ
    let β : 𝟭 (MonoidGraded.{u,max u v} k S) ⟶ 𝟭 (MonoidGraded.{u,max u v} k S) :=
      { app := fun V s => ModuleCat.ofHom ((χ s.toMul)⁻¹ • LinearMap.id)
        naturality := by intro V W f; funext s; ext v; simp }
    have hab : diagonalNat.{u,max u v} χ ≫ β = 𝟙 _ := by
      ext V s v
      change (χ s.toMul)⁻¹ • (χ s.toMul • v) = v
      simp [smul_smul, hχ]
    have hba : β ≫ diagonalNat.{u,max u v} χ = 𝟙 _ := by
      ext V s v
      change χ s.toMul • ((χ s.toMul)⁻¹ • v) = v
      simp [smul_smul, hχ]
    exact ⟨⟨β, hab, hba⟩⟩

/-- Every scalar character on a group grading acts by invertible components. -/
theorem diagonalNat_isIso_group {k G : Type u} [Field k] [Group G]
    (χ : G →* k) : IsIso (diagonalNat.{u,max u v} χ) := by
  apply (diagonalNat_isIso_iff χ).2
  intro g hg
  have e : χ g * χ g⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  simp [hg] at e

/-- The natural-number character transported to the coefficient universe. -/
def liftedDegreeZeroCharacter (k : Type u) [Field k] :
    ULift.{u} (Multiplicative ℕ) →* k where
  toFun n := degreeZeroCharacter k n.down
  map_one' := (degreeZeroCharacter k).map_one
  map_mul' a b := (degreeZeroCharacter k).map_mul a.down b.down

/-- The positive-degree projection is not invertible on all-graded modules. -/
theorem degreeZeroCharacter_not_isIso (k : Type u) [Field k] :
    ¬ IsIso (diagonalNat.{u,max u v} (liftedDegreeZeroCharacter k)) := by
  intro h
  have hn := (diagonalNat_isIso_iff _).1 h (ULift.up (Multiplicative.ofAdd 1))
  exact hn (degreeZeroCharacter_positive k 1 Nat.zero_lt_one)

/-- A homogeneous line has a right dual exactly at an invertible monoid degree. -/
theorem homogeneousLine_hasRightDual_iff {k S : Type u} [Field k] [Monoid S]
    [DecidableEq S] (s : S) : Nonempty (HasRightDual (homogeneousLine k S s)) ↔ IsUnit s := by
  sorry

/-- Native grading pushforward admits the strong monoidal comparison of the roadmap. -/
theorem gradingPushforward_monoidal {k S T : Type u} [Field k] [Monoid S] [Monoid T]
    [DecidableEq S] [DecidableEq T] (f : S →* T) :
    Nonempty (Functor.Monoidal (gradingPushforward k S T f)) := by
  sorry

/-- The first unit slot is determined by the cocycle equation. -/
theorem cocycle_first_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω 1 g h * ω 1 1 g = ω 1 1 (g*h) := by
  have he : ω 1 g h * (ω 1 g h * ω 1 1 g) = ω 1 g h * ω 1 1 (g*h) := by
    simpa [mul_assoc] using hω 1 1 g h
  exact mul_left_cancel he

/-- The last unit slot is determined by the cocycle equation. -/
theorem cocycle_last_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω g h 1 * ω h 1 1 = ω (g*h) 1 1 := by
  have he : ω g h 1 * (ω g h 1 * ω h 1 1) = ω g h 1 * ω (g*h) 1 1 := by
    simpa [mul_comm, mul_left_comm, mul_assoc] using hω g h 1 1
  exact mul_left_cancel he

/-- The explicit cochain has the required last boundary value. -/
theorem normalization_boundary {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g : G) :
    normalizationCochain ω g 1 = ω g 1 1 := by
  classical
  have h111 : ω 1 1 1 = 1 := by
    have he : (ω 1 1 1 * ω 1 1 1) * ω 1 1 1 =
      (ω 1 1 1 * ω 1 1 1) * 1 := by simpa [mul_assoc] using hω 1 1 1 1
    exact mul_left_cancel he
  by_cases hg : g = 1
  · subst g; simp [normalizationCochain, h111]
  · simp [normalizationCochain, hg]

/-- The explicit cochain normalizes the first unit slot. -/
theorem normalization_first_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω 1 g h * cochainDifferential (normalizationCochain ω) 1 g h = 1 := by
  classical
  simp only [cochainDifferential, one_mul]
  have hb (x : G) : normalizationCochain ω 1 x = (ω 1 1 x)⁻¹ := by
    simp [normalizationCochain]
  rw [hb (g*h), hb g]
  have he := cocycle_first_unit ω hω g h
  calc
    _ = (ω 1 g h * ω 1 1 g) / ω 1 1 (g*h) := by
      simp [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc]
    _ = 1 := by rw [he]; simp

/-- The explicit cochain normalizes the last unit slot. -/
theorem normalization_last_unit {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    ω g h 1 * cochainDifferential (normalizationCochain ω) g h 1 = 1 := by
  simp only [cochainDifferential, mul_one]
  rw [normalization_boundary ω hω h, normalization_boundary ω hω (g*h)]
  have he := cocycle_last_unit ω hω g h
  calc
    _ = (ω g h 1 * ω h 1 1) / ω (g*h) 1 1 := by
      simp [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc]
    _ = 1 := by rw [he]; simp


/-- A multiplicative two-cochain differential satisfies the three-cocycle equation. -/
theorem cochainDifferential_cocycle {G k : Type u} [Group G] [Field k]
    (b : G → G → kˣ) (g h l m : G) :
    cochainDifferential b h l m * cochainDifferential b g (h*l) m *
        cochainDifferential b g h l =
      cochainDifferential b (g*h) l m * cochainDifferential b g h (l*m) := by
  let B (x y : G) : Additive kˣ := Additive.ofMul (b x y)
  change (B l m + B h (l*m) - (B (h*l) m + B h l)) +
    (B (h*l) m + B g ((h*l)*m) - (B (g*(h*l)) m + B g (h*l))) +
    (B h l + B g (h*l) - (B (g*h) l + B g h)) =
    (B l m + B (g*h) (l*m) - (B ((g*h)*l) m + B (g*h) l)) +
    (B h (l*m) + B g (h*(l*m)) - (B (g*h) (l*m) + B g h))
  simp only [mul_assoc]
  abel

/-- Multiplication by a two-cochain differential preserves the cocycle equation. -/
theorem cochain_change_preserves_cocycle {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ) (b : G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h l m : G) :
    (ω h l m * cochainDifferential b h l m) *
        (ω g (h*l) m * cochainDifferential b g (h*l) m) *
        (ω g h l * cochainDifferential b g h l) =
      (ω (g*h) l m * cochainDifferential b (g*h) l m) *
        (ω g h (l*m) * cochainDifferential b g h (l*m)) := by
  calc
    _ = (ω h l m * ω g (h*l) m * ω g h l) *
        (cochainDifferential b h l m * cochainDifferential b g (h*l) m *
          cochainDifferential b g h l) := by
        simp [mul_comm, mul_left_comm, mul_assoc]
    _ = (ω (g*h) l m * ω g h (l*m)) *
        (cochainDifferential b (g*h) l m * cochainDifferential b g h (l*m)) := by
        rw [hω, cochainDifferential_cocycle]
    _ = _ := by simp [mul_comm, mul_left_comm, mul_assoc]

/-- The explicit cochain makes every unit slot equal to one. -/
theorem normalization_all_units {G k : Type u} [Group G] [Field k]
    (ω : G → G → G → kˣ)
    (hω : ∀ g h l m, ω h l m * ω g (h*l) m * ω g h l =
      ω (g*h) l m * ω g h (l*m)) (g h : G) :
    (ω 1 g h * cochainDifferential (normalizationCochain ω) 1 g h = 1) ∧
    (ω g 1 h * cochainDifferential (normalizationCochain ω) g 1 h = 1) ∧
    (ω g h 1 * cochainDifferential (normalizationCochain ω) g h 1 = 1) :=
  ⟨normalization_first_unit ω hω g h, normalization_middle_unit ω hω g h,
    normalization_last_unit ω hω g h⟩


end TauCetiRoadmap.MonoidGradedMonoidalCategories
