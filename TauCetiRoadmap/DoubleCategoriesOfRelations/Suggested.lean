/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Double categories of relations: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

The file has three parts.

* A stand-in for the operations of a flat cartesian equipment that are needed
  to type the Frobenius equation of README 0.1, the local product, the unit and
  counit of the compact closed structure and the reverse of README 1.2. The
  real definitions are those of the Equipments and CartesianDoubleCategories
  roadmaps; the stand-in carries no axioms, so nothing is proved about it here.
* The model of relations between types (`RelDbl` of Equipments 4.1), where the
  Frobenius equation, the modular laws, Frobenius reciprocity and division are
  stated as theorems about `Prop`-valued relations.
* Composition of relations in a regular category on Mathlib's `Subobject`, and
  its associativity, the first obligation of README 3.1.

Not prototyped: tabulators and comprehension (Layer 2), the double category
`Rel(E)` and the characterization theorems (Layer 3), powers (Layer 4), double
ologs and instances (Layer 5).
-/

universe u v w

namespace TauCetiRoadmap.DoubleCategoriesOfRelations

open CategoryTheory Limits

/-! ### Typing the definition -/

/-- Stand-in for the operations of a flat cartesian equipment on a category of
tight arrows with finite products: loose arrows, the order given by globular
cells, loose identities and composites, companions, conjoints and the product
of loose arrows. No axioms are included. -/
class FlatCartesianEquipmentStruct (D : Type u) [Category.{v} D] [HasFiniteProducts D] where
  /-- Loose arrows. -/
  Loose : D → D → Type w
  /-- `le m n` holds when there is a globular cell `m ⇒ n`. -/
  le : ∀ {a b : D}, Loose a b → Loose a b → Prop
  /-- The loose identity `U_a`. -/
  looseId : ∀ a : D, Loose a a
  /-- Loose composition `m ⊙ n`, in diagrammatic order. -/
  looseComp : ∀ {a b c : D}, Loose a b → Loose b c → Loose a c
  /-- The companion `f_!`. -/
  companion : ∀ {a b : D}, (a ⟶ b) → Loose a b
  /-- The conjoint `f^*`. -/
  conjoint : ∀ {a b : D}, (a ⟶ b) → Loose b a
  /-- The product `m × n` of loose arrows. -/
  prodLoose : ∀ {a b c d : D}, Loose a b → Loose c d → Loose (a ⨯ c) (b ⨯ d)

open FlatCartesianEquipmentStruct

variable {D : Type u} [Category.{v} D] [HasFiniteProducts D]
  [FlatCartesianEquipmentStruct.{u, v, w} D]

/-- Isomorphism of parallel loose arrows in a flat double category. -/
def LooseIso {a b : D} (m n : Loose a b) : Prop :=
  le m n ∧ le n m

/-- The tight arrow `(x₁, x₂) ↦ (x₁, x₂, x₂)`, written `δ₁` in README 0.1. -/
noncomputable def dupSnd (x : D) : x ⨯ x ⟶ x ⨯ (x ⨯ x) :=
  prod.lift prod.fst (prod.lift prod.snd prod.snd)

/-- The tight arrow `(x₁, x₂) ↦ (x₁, x₁, x₂)`, written `δ₂` in README 0.1. -/
noncomputable def dupFst (x : D) : x ⨯ x ⟶ x ⨯ (x ⨯ x) :=
  prod.lift prod.fst (prod.lift prod.fst prod.snd)

/-- README 0.1: the Frobenius equation `Δ^* ⊙ Δ_! ≅ δ₁_! ⊙ δ₂^*` for an object. -/
def IsDiscreteObject (x : D) : Prop :=
  LooseIso
    (looseComp (conjoint (diag x)) (companion (diag x)))
    (looseComp (companion (dupSnd x)) (conjoint (dupFst x)))

/-- The local product `m ∧ n = Δ_! ⊙ (m × n) ⊙ Δ^*` (CartesianDoubleCategories 1.2). -/
noncomputable def localProd {a b : D} (m n : Loose a b) : Loose a b :=
  looseComp (looseComp (companion (diag a)) (prodLoose m n)) (conjoint (diag b))

/-- README 1.2: the unit `η_a = !^* ⊙ Δ_! : 1 ⇸ a × a`. -/
noncomputable def cup (a : D) : Loose (⊤_ D) (a ⨯ a) :=
  looseComp (conjoint (terminal.from a)) (companion (diag a))

/-- README 1.2: the counit `ε_a = Δ^* ⊙ !_! : a × a ⇸ 1`. -/
noncomputable def cap (a : D) : Loose (a ⨯ a) (⊤_ D) :=
  looseComp (conjoint (diag a)) (companion (terminal.from a))

/-- README 1.2: the reverse `r° : b ⇸ a` of `r : a ⇸ b`, as the composite
`ρ⁻¹_! ⊙ (U_b × η_a) ⊙ α⁻¹_! ⊙ ((U_b × r) × U_a) ⊙ (ε_b × U_a) ⊙ λ_!`. -/
noncomputable def reverse {a b : D} (r : Loose a b) : Loose b a :=
  looseComp
    (looseComp
      (looseComp
        (looseComp
          (looseComp
            (companion (prod.lift (𝟙 b) (terminal.from b)))
            (prodLoose (looseId b) (cup a)))
          (companion (prod.associator b a a).inv))
        (prodLoose (prodLoose (looseId b) r) (looseId a)))
      (prodLoose (cap b) (looseId a)))
    (companion (prod.snd : (⊤_ D) ⨯ a ⟶ a))

/-! ### Relations between types -/

section Types

variable {X Y Z W : Type u}

/-- The companion of a function in relations between types. -/
def graph (f : X → Y) : X → Y → Prop := fun x y => f x = y

/-- The conjoint of a function in relations between types. -/
def cograph (f : X → Y) : Y → X → Prop := fun y x => f x = y

/-- README 0.1, check: every type satisfies the Frobenius equation. -/
theorem frobenius_equation (X : Type u) :
    Relation.Comp (cograph fun x : X => (x, x)) (graph fun x : X => (x, x)) =
      Relation.Comp (graph fun p : X × X => (p.1, p.2, p.2))
        (cograph fun p : X × X => (p.1, p.1, p.2)) :=
  sorry

/-- README 1.3, first form: `(f^* ⊙ m) ∧ n ≤ f^* ⊙ (m ∧ f_! ⊙ n)`. -/
theorem modular_conjoint (f : X → Y) (m : X → Z → Prop) (n : Y → Z → Prop) (y : Y) (z : Z)
    (h : Relation.Comp (cograph f) m y z ∧ n y z) :
    Relation.Comp (cograph f) (fun x z => m x z ∧ Relation.Comp (graph f) n x z) y z :=
  sorry

/-- README 1.3, second form: `(p ⊙ f_!) ∧ q ≤ (p ∧ q ⊙ f^*) ⊙ f_!`. -/
theorem modular_companion (f : X → Y) (p : Z → X → Prop) (q : Z → Y → Prop) (z : Z) (y : Y)
    (h : Relation.Comp p (graph f) z y ∧ q z y) :
    Relation.Comp (fun z x => p z x ∧ Relation.Comp q (cograph f) z x) (graph f) z y :=
  sorry

/-- README 1.3: the modular law for arbitrary relations,
`(r ⊙ s) ∧ t ≤ r ⊙ (s ∧ r° ⊙ t)`. -/
theorem modular (r : X → Y → Prop) (s : Y → Z → Prop) (t : X → Z → Prop) (x : X) (z : Z)
    (h : Relation.Comp r s x z ∧ t x z) :
    Relation.Comp r (fun y z => s y z ∧ Relation.Comp (Function.swap r) t y z) x z :=
  sorry

/-- README 1.4: Frobenius reciprocity,
`∐_{f,g} (m ∧ (f, g)^* p) = (∐_{f,g} m) ∧ p`. -/
theorem frobenius_reciprocity (f : X → Z) (g : Y → W) (m : X → Y → Prop) (p : Z → W → Prop)
    (z : Z) (w : W) :
    (∃ x y, f x = z ∧ g y = w ∧ m x y ∧ p (f x) (g y)) ↔
      (∃ x y, f x = z ∧ g y = w ∧ m x y) ∧ p z w :=
  sorry

/-- README 4.1: division of `q : X ⇸ Z` by `p : X ⇸ Y`. -/
def div (q : X → Z → Prop) (p : X → Y → Prop) : Y → Z → Prop :=
  fun y z => ∀ x, p x y → q x z

/-- README 4.1: `p ⊙ n ≤ q` if and only if `n ≤ q / p`. -/
theorem comp_le_iff_le_div (p : X → Y → Prop) (n : Y → Z → Prop) (q : X → Z → Prop) :
    (∀ x z, Relation.Comp p n x z → q x z) ↔ ∀ y z, n y z → div q p y z :=
  sorry

end Types

/-! ### Relations in a regular category -/

section Regular

variable {E : Type u} [Category.{v} E] [Regular E]

/-- README 3.1: the composite of `R : A ⇸ B` and `S : B ⇸ C` in a regular
category, as the image in `A ⨯ C` of the meet of the two pullbacks to
`A ⨯ (B ⨯ C)`. -/
noncomputable def relComp {A B C : E} (R : Subobject (A ⨯ B)) (S : Subobject (B ⨯ C)) :
    Subobject (A ⨯ C) :=
  (Subobject.exists (prod.lift prod.fst (prod.snd ≫ prod.snd) : A ⨯ (B ⨯ C) ⟶ A ⨯ C)).obj
    ((Subobject.pullback
        (prod.lift prod.fst (prod.snd ≫ prod.fst) : A ⨯ (B ⨯ C) ⟶ A ⨯ B)).obj R ⊓
      (Subobject.pullback (prod.snd : A ⨯ (B ⨯ C) ⟶ B ⨯ C)).obj S)

/-- README 3.1: the loose identity, the diagonal subobject. -/
noncomputable def relId (A : E) : Subobject (A ⨯ A) :=
  Subobject.mk (diag A)

/-- README 3.1: composition of relations in a regular category is associative. -/
theorem relComp_assoc {A B C D' : E} (R : Subobject (A ⨯ B)) (S : Subobject (B ⨯ C))
    (T : Subobject (C ⨯ D')) :
    relComp (relComp R S) T = relComp R (relComp S T) :=
  sorry

/-- README 3.1: the diagonal is a left unit. -/
theorem relId_relComp {A B : E} (R : Subobject (A ⨯ B)) : relComp (relId A) R = R :=
  sorry

/-- README 3.1: the diagonal is a right unit. -/
theorem relComp_relId {A B : E} (R : Subobject (A ⨯ B)) : relComp R (relId B) = R :=
  sorry

end Regular

end TauCetiRoadmap.DoubleCategoriesOfRelations
