/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Cartesian double categories, tabulators and Beck–Chevalley conditions: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

This file cannot import the implementation of the Equipments roadmap, so it
restates the operations of a pseudo double category and the definitions of
companions and conjoints in the form fixed there. On top of them it fixes the
shape of: products of loose arrows over products of objects (README 0.1), local
products with their universal property for cells with arbitrary frames
(README 1.2), tabulators (README 2.1), unit-purity (README 2.3), the
Beck–Chevalley comparison cell of a commutative square (README 3.1), and the
sliding of a cell along companions with the notion of commuter (README 4.1).

The following are specified in README.md and not prototyped here: the axioms
of a pseudo double category, without which the admitted statements below are
only shapes of targets; adjoints to the diagonal in the 2-category of double
categories and the unpacking theorem; cocartesian double categories and local
coproducts; strong tabulators; the external Beck–Chevalley condition; the span
comparison functor; cocommuters and comonoid homomorphisms; the examples.
-/

universe u v w x

namespace TauCetiRoadmap.CartesianDoubleCategories

open CategoryTheory Limits

/-- The operations of a pseudo double category whose tight arrows are the
morphisms of the category `D`, as in the Equipments roadmap. The axioms are not
included. -/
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
  /-- The inverse of the left unitor, as a globular cell. -/
  leftUnitorInv : ∀ {a b : D} (m : Loose a b), Cell m (looseComp (looseId a) m) (𝟙 a) (𝟙 b)
  /-- The right unitor, as a globular cell. -/
  rightUnitor : ∀ {a b : D} (m : Loose a b), Cell (looseComp m (looseId b)) m (𝟙 a) (𝟙 b)

open PseudoDoubleCategoryStruct

variable {D : Type u} [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D]

/-- Globular cells: both frames are identities. -/
abbrev Globular {a b : D} (m n : Loose a b) : Type x :=
  Cell m n (𝟙 a) (𝟙 b)

/-- A globular cell with a two-sided inverse for tight composition. -/
def Globular.IsInvertible {a b : D} {m n : Loose a b} (α : Globular m n) : Prop :=
  ∃ β : Globular n m,
    vcomp α β (Category.id_comp _) (Category.id_comp _) = cellId m ∧
    vcomp β α (Category.id_comp _) (Category.id_comp _) = cellId n

/-- The unit and counit cells of a companion `f_!` of a tight arrow; the two
companion equations of the Equipments roadmap are omitted here. -/
structure Companion {a b : D} (f : a ⟶ b) where
  /-- The companion loose arrow `f_!`. -/
  loose : Loose a b
  /-- The cell with frames `(f, 𝟙)`. -/
  counit : Cell loose (looseId b) f (𝟙 b)
  /-- The cell with frames `(𝟙, f)`. -/
  unit : Cell (looseId a) loose (𝟙 a) f
  unit_vcomp_counit :
    vcomp unit counit (Category.id_comp f) (Category.comp_id f) = unitCell f

/-- The unit and counit cells of a conjoint `f^*` of a tight arrow. -/
structure Conjoint {a b : D} (f : a ⟶ b) where
  /-- The conjoint loose arrow `f^*`. -/
  loose : Loose b a
  /-- The cell with frames `(𝟙, f)`. -/
  counit : Cell loose (looseId b) (𝟙 b) f
  /-- The cell with frames `(f, 𝟙)`. -/
  unit : Cell (looseId a) loose f (𝟙 a)
  unit_vcomp_counit :
    vcomp unit counit (Category.comp_id f) (Category.id_comp f) = unitCell f

/-! ### Products of loose arrows and local products -/

/-- A product of loose arrows `m : a ⇸ b` and `m' : a' ⇸ b'` lying over the
products `a ⨯ a'` and `b ⨯ b'` of the tight category (README 0.1). -/
structure LooseProduct {a b a' b' : D} [HasBinaryProduct a a'] [HasBinaryProduct b b']
    (m : Loose a b) (m' : Loose a' b') where
  /-- The loose arrow `m × m'`. -/
  loose : Loose (a ⨯ a') (b ⨯ b')
  /-- The first projection cell. -/
  fst : Cell loose m prod.fst prod.fst
  /-- The second projection cell. -/
  snd : Cell loose m' prod.snd prod.snd
  /-- Pairing of cells. -/
  lift : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {f' : c ⟶ a'} {g : d ⟶ b} {g' : d ⟶ b'},
    Cell p m f g → Cell p m' f' g' → Cell p loose (prod.lift f f') (prod.lift g g')
  lift_fst : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {f' : c ⟶ a'} {g : d ⟶ b} {g' : d ⟶ b'}
    (α : Cell p m f g) (α' : Cell p m' f' g'),
    vcomp (lift α α') fst (prod.lift_fst f f') (prod.lift_fst g g') = α
  lift_snd : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {f' : c ⟶ a'} {g : d ⟶ b} {g' : d ⟶ b'}
    (α : Cell p m f g) (α' : Cell p m' f' g'),
    vcomp (lift α α') snd (prod.lift_snd f f') (prod.lift_snd g g') = α'
  lift_unique : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {f' : c ⟶ a'} {g : d ⟶ b}
    {g' : d ⟶ b'} (α : Cell p m f g) (α' : Cell p m' f' g')
    (φ : Cell p loose (prod.lift f f') (prod.lift g g')),
    vcomp φ fst (prod.lift_fst f f') (prod.lift_fst g g') = α →
    vcomp φ snd (prod.lift_snd f f') (prod.lift_snd g g') = α' → φ = lift α α'

/-- A local product of `m n : a ⇸ b`, with its universal property for cells
with arbitrary frames (README 1.2). -/
structure LocalProduct {a b : D} (m n : Loose a b) where
  /-- The loose arrow `m ∧ n`. -/
  loose : Loose a b
  /-- The first projection. -/
  fst : Globular loose m
  /-- The second projection. -/
  snd : Globular loose n
  /-- Pairing of cells with common frames. -/
  lift : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {g : d ⟶ b},
    Cell p m f g → Cell p n f g → Cell p loose f g
  lift_fst : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {g : d ⟶ b}
    (α : Cell p m f g) (β : Cell p n f g),
    vcomp (lift α β) fst (Category.comp_id f) (Category.comp_id g) = α
  lift_snd : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {g : d ⟶ b}
    (α : Cell p m f g) (β : Cell p n f g),
    vcomp (lift α β) snd (Category.comp_id f) (Category.comp_id g) = β
  lift_unique : ∀ {c d : D} {p : Loose c d} {f : c ⟶ a} {g : d ⟶ b}
    (α : Cell p m f g) (β : Cell p n f g) (φ : Cell p loose f g),
    vcomp φ fst (Category.comp_id f) (Category.comp_id g) = α →
    vcomp φ snd (Category.comp_id f) (Category.comp_id g) = β → φ = lift α β

/-- README 1.2: with the axioms of a pseudo double category, a product of `m`
and `n` in the category of loose arrows, a companion of the diagonal of `a` and
a conjoint of the diagonal of `b` give a local product whose loose arrow is
`Δ_! ⊙ (m × n) ⊙ Δ^*`. The axioms are not part of
`PseudoDoubleCategoryStruct`, so this signature records only the shape of the
target. -/
theorem exists_localProduct_of_looseProduct [HasBinaryProducts D] {a b : D} {m n : Loose a b}
    (P : LooseProduct m n) (Δa : Companion (diag a)) (Δb : Conjoint (diag b)) :
    ∃ L : LocalProduct m n, L.loose = looseComp (looseComp Δa.loose P.loose) Δb.loose :=
  sorry

/-! ### Tabulators and unit-purity -/

/-- A tabulator of a loose arrow, with its one-dimensional universal property
(README 2.1). -/
structure Tabulator {a b : D} (m : Loose a b) where
  /-- The tabulating object. -/
  pt : D
  /-- The left leg. -/
  fst : pt ⟶ a
  /-- The right leg. -/
  snd : pt ⟶ b
  /-- The tabulating cell. -/
  cell : Cell (looseId pt) m fst snd
  /-- The tight arrow induced by a cell out of a loose identity. -/
  lift : ∀ {h : D} {f : h ⟶ a} {g : h ⟶ b}, Cell (looseId h) m f g → (h ⟶ pt)
  lift_fst : ∀ {h : D} {f : h ⟶ a} {g : h ⟶ b} (θ : Cell (looseId h) m f g),
    lift θ ≫ fst = f
  lift_snd : ∀ {h : D} {f : h ⟶ a} {g : h ⟶ b} (θ : Cell (looseId h) m f g),
    lift θ ≫ snd = g
  fac : ∀ {h : D} {f : h ⟶ a} {g : h ⟶ b} (θ : Cell (looseId h) m f g),
    vcomp (unitCell (lift θ)) cell (lift_fst θ) (lift_snd θ) = θ
  lift_unique : ∀ {h : D} {f : h ⟶ a} {g : h ⟶ b} (θ : Cell (looseId h) m f g)
    (u : h ⟶ pt) (hf : u ≫ fst = f) (hg : u ≫ snd = g),
    vcomp (unitCell u) cell hf hg = θ → u = lift θ

/-- Every loose arrow has a tabulator. -/
class HasTabulators (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] :
    Prop where
  nonempty_tabulator : ∀ {a b : D} (m : Loose a b), Nonempty (Tabulator m)

/-- Unit-purity: the only cells between loose identities are unit cells
(README 2.3). -/
class IsUnitPure (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] :
    Prop where
  frame_eq : ∀ {a b : D} {f g : a ⟶ b}, Cell (looseId a) (looseId b) f g → f = g
  eq_unitCell : ∀ {a b : D} {f : a ⟶ b} (α : Cell (looseId a) (looseId b) f f), α = unitCell f

/-! ### The Beck–Chevalley comparison -/

/-- The comparison cell `p^* ⊙ q_! ⟶ f_! ⊙ g^*` of a commutative square
`p ≫ f = q ≫ g` (README 3.1). -/
def beckChevalleyCell {P A B C : D} {p : P ⟶ A} {q : P ⟶ B} {f : A ⟶ C} {g : B ⟶ C}
    (h : p ≫ f = q ≫ g) (pc : Conjoint p) (qc : Companion q) (fc : Companion f)
    (gc : Conjoint g) :
    Globular (looseComp pc.loose qc.loose) (looseComp fc.loose gc.loose) :=
  hcomp (vcomp pc.counit fc.unit (Category.id_comp _) rfl)
    (vcomp qc.counit gc.unit h.symm (Category.id_comp _))

/-- The internal Beck–Chevalley condition: the comparison cell of every
pullback square of tight arrows is invertible. -/
class HasBeckChevalley (D : Type u) [Category.{v} D]
    [PseudoDoubleCategoryStruct.{u, v, w, x} D] : Prop where
  isInvertible : ∀ {P A B C : D} {p : P ⟶ A} {q : P ⟶ B} {f : A ⟶ C} {g : B ⟶ C}
    (sq : IsPullback p q f g) (pc : Conjoint p) (qc : Companion q) (fc : Companion f)
    (gc : Conjoint g), (beckChevalleyCell sq.w pc qc fc gc).IsInvertible

/-- README 3.2: with the axioms of a pseudo double category, in a unit-pure
double category a tabulator of `f_! ⊙ g^*` is a pullback of `f` and `g`. The
axioms are not part of `PseudoDoubleCategoryStruct`, so this signature records
only the shape of the target. -/
theorem isPullback_of_tabulator [IsUnitPure.{u, v, w, x} D] {A B C : D} {f : A ⟶ C} {g : B ⟶ C}
    (fc : Companion f) (gc : Conjoint g) (T : Tabulator (looseComp fc.loose gc.loose)) :
    IsPullback T.fst T.snd f g :=
  sorry

/-! ### Commuters -/

/-- Sliding a cell along companions of its frames: `α_! : m ⊙ g_! ⟶ f_! ⊙ n`
(README 4.1). -/
def slide {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g) (fc : Companion f) (gc : Companion g) :
    Globular (looseComp m gc.loose) (looseComp fc.loose n) :=
  vcomp
    (vcomp (hcomp (leftUnitorInv m) (cellId gc.loose)) (hcomp (hcomp fc.unit α) gc.counit)
      (Category.id_comp _) (Category.id_comp _))
    (rightUnitor (looseComp fc.loose n)) (Category.id_comp _) (Category.id_comp _)

/-- A cell is a commuter when its slide along companions is invertible. -/
def IsCommuter {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g) (fc : Companion f) (gc : Companion g) : Prop :=
  (slide α fc gc).IsInvertible

/-- README 4.1: with the axioms of a pseudo double category and the second
companion equation, the unit cell of a tight arrow is a commuter. This
signature records only the shape of the target. -/
theorem isCommuter_unitCell {a c : D} (f : a ⟶ c) (fc : Companion f) :
    IsCommuter (unitCell f) fc fc :=
  sorry

end TauCetiRoadmap.CartesianDoubleCategories
