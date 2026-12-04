/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Pseudo double categories and equipments: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

This prototype fixes the shape of the data of a pseudo double category on a
category of tight arrows, the frame order `(top, bottom, left, right)` of a
cell, and the convention that tight composition of cells takes its composite
frames together with proofs of the two frame equalities. It states the
companion and conjoint axioms and the universal property of a restriction, and
records as an admitted theorem the direction of Layer 3.2 that builds
restrictions from companions and conjoints.

The following are specified in README.md and not prototyped here: the unit,
associativity, interchange and coherence axioms of Layer 0.1 (only the
operations and the unitor cells needed to state the companion axioms appear);
the category of loose arrows and the loose bicategory; double functors, tight
transformations and the 2-categories of Layer 1; extensions; the examples.
In the README the two frame equalities of `vcomp` are auto-parameters.
-/

universe u v w x

namespace TauCetiRoadmap.Equipments

open CategoryTheory

/-- The operations of a pseudo double category whose tight arrows are the
morphisms of the category `D`. The axioms of README Layer 0.1 are not included. -/
class PseudoDoubleCategoryStruct (D : Type u) [Category.{v} D] where
  /-- Loose arrows. -/
  Loose : D → D → Type w
  /-- Cells with boundary `(top, bottom, left, right)`. -/
  Cell : ∀ {a b c d : D}, Loose a b → Loose c d → (a ⟶ c) → (b ⟶ d) → Type x
  /-- The loose identity. -/
  looseId : ∀ a : D, Loose a a
  /-- Loose composition, in diagrammatic order. -/
  looseComp : ∀ {a b c : D}, Loose a b → Loose b c → Loose a c
  /-- The tight identity cell of a loose arrow. -/
  cellId : ∀ {a b : D} (m : Loose a b), Cell m m (𝟙 a) (𝟙 b)
  /-- Tight composition of cells, with the composite frames supplied. -/
  vcomp : ∀ {a b c d e e' : D} {m : Loose a b} {n : Loose c d} {p : Loose e e'}
    {f : a ⟶ c} {g : b ⟶ d} {f' : c ⟶ e} {g' : d ⟶ e'} {f'' : a ⟶ e} {g'' : b ⟶ e'},
    Cell m n f g → Cell n p f' g' → f ≫ f' = f'' → g ≫ g' = g'' → Cell m p f'' g''
  /-- The unit cell of a tight arrow. -/
  unitCell : ∀ {a c : D} (f : a ⟶ c), Cell (looseId a) (looseId c) f f
  /-- Loose composition of cells. -/
  hcomp : ∀ {a b c a' b' c' : D} {m : Loose a b} {m' : Loose b c}
    {n : Loose a' b'} {n' : Loose b' c'} {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'},
    Cell m n f g → Cell m' n' g h → Cell (looseComp m m') (looseComp n n') f h
  /-- The left unitor, as a globular cell. -/
  leftUnitor : ∀ {a b : D} (m : Loose a b), Cell (looseComp (looseId a) m) m (𝟙 a) (𝟙 b)
  /-- The inverse of the left unitor. -/
  leftUnitorInv : ∀ {a b : D} (m : Loose a b), Cell m (looseComp (looseId a) m) (𝟙 a) (𝟙 b)
  /-- The right unitor, as a globular cell. -/
  rightUnitor : ∀ {a b : D} (m : Loose a b), Cell (looseComp m (looseId b)) m (𝟙 a) (𝟙 b)
  /-- The inverse of the right unitor. -/
  rightUnitorInv : ∀ {a b : D} (m : Loose a b), Cell m (looseComp m (looseId b)) (𝟙 a) (𝟙 b)

open PseudoDoubleCategoryStruct

variable {D : Type u} [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D]

/-- Globular cells: both frames are identities. -/
abbrev Globular {a b : D} (m n : Loose a b) : Type x :=
  Cell m n (𝟙 a) (𝟙 b)

/-- A companion of a tight arrow (README 2.1). -/
structure Companion {a b : D} (f : a ⟶ b) where
  /-- The companion loose arrow `f_!`. -/
  loose : Loose a b
  /-- The cell with frames `(f, 𝟙)`. -/
  counit : Cell loose (looseId b) f (𝟙 b)
  /-- The cell with frames `(𝟙, f)`. -/
  unit : Cell (looseId a) loose (𝟙 a) f
  unit_vcomp_counit :
    vcomp unit counit (Category.id_comp f) (Category.comp_id f) = unitCell f
  unit_hcomp_counit :
    vcomp (vcomp (leftUnitorInv loose) (hcomp unit counit)
        (Category.id_comp _) (Category.id_comp _))
      (rightUnitor loose) (Category.id_comp _) (Category.id_comp _) = cellId loose

/-- A conjoint of a tight arrow (README 2.1). -/
structure Conjoint {a b : D} (f : a ⟶ b) where
  /-- The conjoint loose arrow `f^*`. -/
  loose : Loose b a
  /-- The cell with frames `(𝟙, f)`. -/
  counit : Cell loose (looseId b) (𝟙 b) f
  /-- The cell with frames `(f, 𝟙)`. -/
  unit : Cell (looseId a) loose f (𝟙 a)
  unit_vcomp_counit :
    vcomp unit counit (Category.comp_id f) (Category.id_comp f) = unitCell f
  counit_hcomp_unit :
    vcomp (vcomp (rightUnitorInv loose) (hcomp counit unit)
        (Category.id_comp _) (Category.id_comp _))
      (leftUnitor loose) (Category.id_comp _) (Category.id_comp _) = cellId loose

/-- A restriction of `n` along `(f, g)`: a loose arrow with a cartesian cell to
`n` (README 3.1). -/
structure Restriction {a b c d : D} (f : a ⟶ c) (n : Loose c d) (g : b ⟶ d) where
  /-- The restricted loose arrow. -/
  loose : Loose a b
  /-- The cartesian cell. -/
  cell : Cell loose n f g
  /-- Factorization of a cell through the cartesian cell. -/
  lift : ∀ {a' b' : D} {p : Loose a' b'} {h : a' ⟶ a} {k : b' ⟶ b}
    {f' : a' ⟶ c} {g' : b' ⟶ d}, h ≫ f = f' → k ≫ g = g' → Cell p n f' g' → Cell p loose h k
  lift_vcomp : ∀ {a' b' : D} {p : Loose a' b'} {h : a' ⟶ a} {k : b' ⟶ b}
    {f' : a' ⟶ c} {g' : b' ⟶ d} (hf : h ≫ f = f') (hg : k ≫ g = g') (θ : Cell p n f' g'),
    vcomp (lift hf hg θ) cell hf hg = θ
  lift_unique : ∀ {a' b' : D} {p : Loose a' b'} {h : a' ⟶ a} {k : b' ⟶ b}
    {f' : a' ⟶ c} {g' : b' ⟶ d} (hf : h ≫ f = f') (hg : k ≫ g = g') (θ : Cell p n f' g')
    (φ : Cell p loose h k), vcomp φ cell hf hg = θ → φ = lift hf hg θ

/-- Every tight arrow has a companion and a conjoint (README 3.2, condition 3). -/
class IsEquipment (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] :
    Prop where
  nonempty_companion : ∀ {a b : D} (f : a ⟶ b), Nonempty (Companion f)
  nonempty_conjoint : ∀ {a b : D} (f : a ⟶ b), Nonempty (Conjoint f)

/-- README 3.2: with the axioms of Layer 0.1, a companion of `f` and a conjoint
of `g` give a restriction of `n` along `(f, g)` whose loose arrow is
`f_! ⊙ n ⊙ g^*`. The axioms are not part of `PseudoDoubleCategoryStruct`, so
this signature records only the shape of the target. -/
theorem nonempty_restriction_of_companion_of_conjoint {a b c d : D} {f : a ⟶ c} {g : b ⟶ d}
    (F : Companion f) (G : Conjoint g) (n : Loose c d) :
    ∃ R : Restriction f n g, R.loose = looseComp (looseComp F.loose n) G.loose :=
  sorry

end TauCetiRoadmap.Equipments
