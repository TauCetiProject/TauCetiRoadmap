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
carries its own copy of the pseudo double category of Equipments 0.1: the class
`PseudoDoubleCategoryStruct` of operations and the class `PseudoDoubleCategory`
adding every law of Equipments 0.1 as a `Prop`-valued field, and the companions
and conjoints of Equipments 2.1 with both of their equations. The implementation
uses the definitions of Equipments and does not keep these copies.

Stated here, each over `PseudoDoubleCategory`:

* README 1.2, `exists_localProduct_of_looseProduct`: the local product
  `Δ_! ⊙ (m × n) ⊙ Δ^*`, with its universal property for cells of arbitrary frames;
* README 1.3, `exists_localCoproduct_of_looseCoproduct`: the local coproduct
  `∇^* ⊙ (m + n) ⊙ ∇_!`;
* README 2.4 (1), `mono_of_isInclusion`: in a unit-pure double category an
  inclusion is a monomorphism;
* README 3.2 (2), `isPullback_of_tabulator`: in a unit-pure double category a
  tabulator of `f_! ⊙ g^*` is a pullback of `f` and `g`;
* README 3.2 (3), `isInvertible_beckChevalleyCell_of_isStrong`: if that tabulator
  is strong, the pullback square is Beck–Chevalley;
* README 4.1, `isCommuter_of_isInvertible`: an invertible cell whose frames have
  companions is a commuter.

Headline theorems of README.md that are not stated here, with the carrier each
one lacks at the pins:

* the unpacking theorem of 0.1, cartesian double functors (0.2) and the
  cocartesian dual (0.3): lax and pseudo double functors, tight transformations
  and the 2-categories `DblCat`, `DblCatLax` of Equipments Layer 1 over this
  file's `PseudoDoubleCategory` (the pinned Tau Ceti has them over its own, in
  `TauCeti/CategoryTheory/DoubleCategory/Pseudo/`);
* the converse of 1.2, preservation of local products by restriction and the
  Frobenius comparison cell (1.4): the categories `D(a, b)` of Equipments 0.3
  and the functors `(f, g)^*` and `∐_{f,g}` of Equipments 3.4 with their
  adjunction;
* `HasTabulators D` iff `unit` has a right adjoint (2.1): the category
  `LooseArrow D` and the functor `unit` of Equipments 0.2;
* the characterization of unit-purity through the tight 2-category (2.3): the
  tight 2-category of Equipments 3.6 over this file's `PseudoDoubleCategory`
  (the pinned Tau Ceti has a tight 2-category, `TauCeti.TightBicat`, over its
  own, in `TauCeti/CategoryTheory/DoubleCategory/Pseudo/TightBicat.lean`);
* the external Beck–Chevalley condition (3.3): the comparison of Equipments 3.4;
* the span comparison functor (3.4): `SpanDbl` of Equipments 4.2 and oplax
  double functors over this file's `PseudoDoubleCategory` (the pinned Tau Ceti
  has `TauCeti.SpanDbl` and `TauCeti.OplaxDoubleFunctor` over its own);
* functoriality of sliding for tight transformations (4.2) and comonoid
  homomorphisms (4.3): the functors `×` and `I` of a cartesian double category;
* Layer 5: the double categories `RelDbl`, `SpanDbl`, `CospanDbl`, `ProfDbl` of
  Equipments Layer 4 over this file's `PseudoDoubleCategory` (the pinned
  Tau Ceti has them over its own, in
  `TauCeti/CategoryTheory/DoubleCategory/Examples/`).
-/

universe u v w x

namespace TauCetiRoadmap.CartesianDoubleCategories

open CategoryTheory Limits

/-- The operations of a pseudo double category whose tight arrows are the
morphisms of the category `D` (Equipments 0.1). The laws are the fields of
`PseudoDoubleCategory`. -/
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
  /-- The associator, as a globular cell. -/
  associator : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    Cell (looseComp (looseComp m n) p) (looseComp m (looseComp n p)) (𝟙 a) (𝟙 d)
  /-- The inverse of the associator. -/
  associatorInv : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    Cell (looseComp m (looseComp n p)) (looseComp (looseComp m n) p) (𝟙 a) (𝟙 d)

open PseudoDoubleCategoryStruct

/-- A pseudo double category whose tight arrows are the morphisms of the
category `D`: the operations of `PseudoDoubleCategoryStruct` with the laws of
Equipments 0.1. Globular cells are composed with the frame equality
`Category.id_comp (𝟙 _)`. -/
class PseudoDoubleCategory (D : Type u) [Category.{v} D] extends
    PseudoDoubleCategoryStruct.{u, v, w, x} D where
  id_vcomp : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g), vcomp (cellId m) α (Category.id_comp f) (Category.id_comp g) = α
  vcomp_id : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g), vcomp α (cellId n) (Category.comp_id f) (Category.comp_id g) = α
  vcomp_assoc : ∀ {a₁ b₁ a₂ b₂ a₃ b₃ a₄ b₄ : D} {m₁ : Loose a₁ b₁} {m₂ : Loose a₂ b₂}
    {m₃ : Loose a₃ b₃} {m₄ : Loose a₄ b₄} {f₁ : a₁ ⟶ a₂} {g₁ : b₁ ⟶ b₂} {f₂ : a₂ ⟶ a₃}
    {g₂ : b₂ ⟶ b₃} {f₃ : a₃ ⟶ a₄} {g₃ : b₃ ⟶ b₄} {f₁₂ : a₁ ⟶ a₃} {g₁₂ : b₁ ⟶ b₃}
    {f₂₃ : a₂ ⟶ a₄} {g₂₃ : b₂ ⟶ b₄} {f₁₂₃ : a₁ ⟶ a₄} {g₁₂₃ : b₁ ⟶ b₄}
    (α : Cell m₁ m₂ f₁ g₁) (β : Cell m₂ m₃ f₂ g₂) (γ : Cell m₃ m₄ f₃ g₃)
    (hf₁₂ : f₁ ≫ f₂ = f₁₂) (hg₁₂ : g₁ ≫ g₂ = g₁₂) (hf₂₃ : f₂ ≫ f₃ = f₂₃) (hg₂₃ : g₂ ≫ g₃ = g₂₃)
    (hf : f₁₂ ≫ f₃ = f₁₂₃) (hg : g₁₂ ≫ g₃ = g₁₂₃) (hf' : f₁ ≫ f₂₃ = f₁₂₃)
    (hg' : g₁ ≫ g₂₃ = g₁₂₃),
    vcomp (vcomp α β hf₁₂ hg₁₂) γ hf hg = vcomp α (vcomp β γ hf₂₃ hg₂₃) hf' hg'
  unitCell_id : ∀ a : D, unitCell (𝟙 a) = cellId (looseId a)
  unitCell_vcomp : ∀ {a b c : D} {f : a ⟶ b} {g : b ⟶ c} {k : a ⟶ c} (h : f ≫ g = k),
    vcomp (unitCell f) (unitCell g) h h = unitCell k
  hcomp_cellId : ∀ {a b c : D} (m : Loose a b) (m' : Loose b c),
    hcomp (cellId m) (cellId m') = cellId (looseComp m m')
  /-- The interchange law. -/
  hcomp_vcomp : ∀ {a b c a' b' c' a'' b'' c'' : D} {m : Loose a b} {m' : Loose b c}
    {n : Loose a' b'} {n' : Loose b' c'} {p : Loose a'' b''} {p' : Loose b'' c''}
    {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'} {f' : a' ⟶ a''} {g' : b' ⟶ b''} {h' : c' ⟶ c''}
    {f'' : a ⟶ a''} {g'' : b ⟶ b''} {h'' : c ⟶ c''}
    (α : Cell m n f g) (α' : Cell n p f' g') (β : Cell m' n' g h) (β' : Cell n' p' g' h')
    (hf : f ≫ f' = f'') (hg : g ≫ g' = g'') (hh : h ≫ h' = h''),
    hcomp (vcomp α α' hf hg) (vcomp β β' hg hh) = vcomp (hcomp α β) (hcomp α' β') hf hh
  leftUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c}
    {g : b ⟶ d} (α : Cell m n f g),
    vcomp (leftUnitor m) α (Category.id_comp f) (Category.id_comp g) =
      vcomp (hcomp (unitCell f) α) (leftUnitor n) (Category.comp_id f) (Category.comp_id g)
  rightUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c}
    {g : b ⟶ d} (α : Cell m n f g),
    vcomp (rightUnitor m) α (Category.id_comp f) (Category.id_comp g) =
      vcomp (hcomp α (unitCell g)) (rightUnitor n) (Category.comp_id f) (Category.comp_id g)
  associator_naturality : ∀ {a b c d a' b' c' d' : D} {m : Loose a b} {m' : Loose b c}
    {m'' : Loose c d} {n : Loose a' b'} {n' : Loose b' c'} {n'' : Loose c' d'}
    {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'} {k : d ⟶ d'}
    (α : Cell m n f g) (β : Cell m' n' g h) (γ : Cell m'' n'' h k),
    vcomp (associator m m' m'') (hcomp α (hcomp β γ)) (Category.id_comp f) (Category.id_comp k) =
      vcomp (hcomp (hcomp α β) γ) (associator n n' n'') (Category.comp_id f)
        (Category.comp_id k)
  leftUnitor_vcomp_inv : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitor m) (leftUnitorInv m) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp (looseId a) m)
  leftUnitorInv_vcomp : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitorInv m) (leftUnitor m) (Category.id_comp _) (Category.id_comp _) = cellId m
  rightUnitor_vcomp_inv : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitor m) (rightUnitorInv m) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp m (looseId b))
  rightUnitorInv_vcomp : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitorInv m) (rightUnitor m) (Category.id_comp _) (Category.id_comp _) =
      cellId m
  associator_vcomp_inv : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    vcomp (associator m n p) (associatorInv m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp (looseComp m n) p)
  associatorInv_vcomp : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    vcomp (associatorInv m n p) (associator m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp m (looseComp n p))
  pentagon : ∀ {a b c d e : D} (m : Loose a b) (n : Loose b c) (p : Loose c d) (q : Loose d e),
    vcomp (hcomp (associator m n p) (cellId q))
        (vcomp (associator m (looseComp n p) q) (hcomp (cellId m) (associator n p q))
          (Category.id_comp _) (Category.id_comp _))
        (Category.id_comp _) (Category.id_comp _) =
      vcomp (associator (looseComp m n) p q) (associator m n (looseComp p q))
        (Category.id_comp _) (Category.id_comp _)
  triangle : ∀ {a b c : D} (m : Loose a b) (n : Loose b c),
    vcomp (associator m (looseId b) n) (hcomp (cellId m) (leftUnitor n))
        (Category.id_comp _) (Category.id_comp _) =
      hcomp (rightUnitor m) (cellId n)

section Definitions

variable {D : Type u} [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D]

/-- Globular cells: both frames are identities. -/
abbrev Globular {a b : D} (m n : Loose a b) : Type x :=
  Cell m n (𝟙 a) (𝟙 b)

/-- A globular cell with a two-sided inverse for tight composition. -/
def Globular.IsInvertible {a b : D} {m n : Loose a b} (α : Globular m n) : Prop :=
  ∃ β : Globular n m,
    vcomp α β (Category.id_comp _) (Category.id_comp _) = cellId m ∧
    vcomp β α (Category.id_comp _) (Category.id_comp _) = cellId n

/-- A companion `f_!` of a tight arrow, with its two equations (Equipments 2.1). -/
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

/-- A conjoint `f^*` of a tight arrow, with its two equations (Equipments 2.1). -/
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

/-! ### Products and coproducts of loose arrows, local products and coproducts -/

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

/-- A coproduct of loose arrows `m : a ⇸ b` and `m' : a' ⇸ b'` lying over the
coproducts `a ⨿ a'` and `b ⨿ b'` of the tight category (README 0.3). -/
structure LooseCoproduct {a b a' b' : D} [HasBinaryCoproduct a a'] [HasBinaryCoproduct b b']
    (m : Loose a b) (m' : Loose a' b') where
  /-- The loose arrow `m + m'`. -/
  loose : Loose (a ⨿ a') (b ⨿ b')
  /-- The first injection cell. -/
  inl : Cell m loose coprod.inl coprod.inl
  /-- The second injection cell. -/
  inr : Cell m' loose coprod.inr coprod.inr
  /-- Copairing of cells. -/
  desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {f' : a' ⟶ c} {g : b ⟶ d} {g' : b' ⟶ d},
    Cell m p f g → Cell m' p f' g' → Cell loose p (coprod.desc f f') (coprod.desc g g')
  inl_desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {f' : a' ⟶ c} {g : b ⟶ d} {g' : b' ⟶ d}
    (α : Cell m p f g) (α' : Cell m' p f' g'),
    vcomp inl (desc α α') (coprod.inl_desc f f') (coprod.inl_desc g g') = α
  inr_desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {f' : a' ⟶ c} {g : b ⟶ d} {g' : b' ⟶ d}
    (α : Cell m p f g) (α' : Cell m' p f' g'),
    vcomp inr (desc α α') (coprod.inr_desc f f') (coprod.inr_desc g g') = α'
  desc_unique : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {f' : a' ⟶ c} {g : b ⟶ d}
    {g' : b' ⟶ d} (α : Cell m p f g) (α' : Cell m' p f' g')
    (φ : Cell loose p (coprod.desc f f') (coprod.desc g g')),
    vcomp inl φ (coprod.inl_desc f f') (coprod.inl_desc g g') = α →
    vcomp inr φ (coprod.inr_desc f f') (coprod.inr_desc g g') = α' → φ = desc α α'

/-- A local coproduct of `m n : a ⇸ b`, with its universal property for cells
with arbitrary frames (README 1.3). -/
structure LocalCoproduct {a b : D} (m n : Loose a b) where
  /-- The loose arrow `m ∨ n`. -/
  loose : Loose a b
  /-- The first injection. -/
  inl : Globular m loose
  /-- The second injection. -/
  inr : Globular n loose
  /-- Copairing of cells with common frames. -/
  desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {g : b ⟶ d},
    Cell m p f g → Cell n p f g → Cell loose p f g
  inl_desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m p f g) (β : Cell n p f g),
    vcomp inl (desc α β) (Category.id_comp f) (Category.id_comp g) = α
  inr_desc : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m p f g) (β : Cell n p f g),
    vcomp inr (desc α β) (Category.id_comp f) (Category.id_comp g) = β
  desc_unique : ∀ {c d : D} {p : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m p f g) (β : Cell n p f g) (φ : Cell loose p f g),
    vcomp inl φ (Category.id_comp f) (Category.id_comp g) = α →
    vcomp inr φ (Category.id_comp f) (Category.id_comp g) = β → φ = desc α β

/-! ### Tabulators, unit-purity and inclusions -/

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

/-- The globular cell `l^* ⊙ r_! ⟶ m` corresponding to the cell of a tabulator
with legs `l`, `r` (README 2.2). -/
def Tabulator.strongCell {a b : D} {m : Loose a b} (T : Tabulator m) (lc : Conjoint T.fst)
    (rc : Companion T.snd) : Globular (looseComp lc.loose rc.loose) m :=
  vcomp (hcomp (rightUnitorInv lc.loose) (cellId rc.loose))
    (vcomp (hcomp (hcomp lc.counit T.cell) rc.counit)
      (vcomp (rightUnitor (looseComp (looseId a) m)) (leftUnitor m)
        (Category.id_comp _) (Category.id_comp _))
      (Category.id_comp _) (Category.id_comp _))
    (Category.id_comp _) (Category.id_comp _)

/-- A tabulator is strong when the cell `l^* ⊙ r_! ⟶ m` is invertible
(README 2.2). -/
def Tabulator.IsStrong {a b : D} {m : Loose a b} (T : Tabulator m) (lc : Conjoint T.fst)
    (rc : Companion T.snd) : Prop :=
  (T.strongCell lc rc).IsInvertible

/-- Unit-purity: the only cells between loose identities are unit cells
(README 2.3). -/
class IsUnitPure (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] :
    Prop where
  frame_eq : ∀ {a b : D} {f g : a ⟶ b}, Cell (looseId a) (looseId b) f g → f = g
  eq_unitCell : ∀ {a b : D} {f : a ⟶ b} (α : Cell (looseId a) (looseId b) f f), α = unitCell f

/-- A tight arrow is an inclusion when the unit `U_a ⟶ f_! ⊙ f^*` is invertible
(README 2.4, Equipments 3.3). -/
def IsInclusion {a b : D} {f : a ⟶ b} (fc : Companion f) (fj : Conjoint f) : Prop :=
  Globular.IsInvertible
    (vcomp (leftUnitorInv (looseId a)) (hcomp fc.unit fj.unit)
      (Category.id_comp _) (Category.id_comp _))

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

end Definitions

section Theorems

variable {D : Type u} [Category.{v} D] [PseudoDoubleCategory.{u, v, w, x} D]

/-- README 1.2: a product of `m` and `n` in the category of loose arrows, a
companion of the diagonal of `a` and a conjoint of the diagonal of `b` give a
local product whose loose arrow is `Δ_! ⊙ (m × n) ⊙ Δ^*`. -/
theorem exists_localProduct_of_looseProduct [HasBinaryProducts D] {a b : D} {m n : Loose a b}
    (P : LooseProduct m n) (Δa : Companion (diag a)) (Δb : Conjoint (diag b)) :
    ∃ L : LocalProduct m n, L.loose = looseComp (looseComp Δa.loose P.loose) Δb.loose :=
  sorry

/-- README 1.3: a coproduct of `m` and `n` in the category of loose arrows, a
conjoint of the codiagonal of `a` and a companion of the codiagonal of `b` give
a local coproduct whose loose arrow is `∇^* ⊙ (m + n) ⊙ ∇_!`. -/
theorem exists_localCoproduct_of_looseCoproduct [HasBinaryCoproducts D] {a b : D}
    {m n : Loose a b} (P : LooseCoproduct m n) (codiagA : Conjoint (codiag a))
    (codiagB : Companion (codiag b)) :
    ∃ L : LocalCoproduct m n,
      L.loose = looseComp (looseComp codiagA.loose P.loose) codiagB.loose :=
  sorry

/-- README 2.4 (1): in a unit-pure double category an inclusion is a
monomorphism of the tight category. -/
theorem mono_of_isInclusion [IsUnitPure.{u, v, w, x} D] {a b : D} {f : a ⟶ b}
    (fc : Companion f) (fj : Conjoint f) (h : IsInclusion fc fj) : Mono f :=
  sorry

/-- README 3.2 (2): in a unit-pure double category a tabulator of `f_! ⊙ g^*`
is a pullback of `f` and `g`. -/
theorem isPullback_of_tabulator [IsUnitPure.{u, v, w, x} D] {A B C : D} {f : A ⟶ C} {g : B ⟶ C}
    (fc : Companion f) (gc : Conjoint g) (T : Tabulator (looseComp fc.loose gc.loose)) :
    IsPullback T.fst T.snd f g :=
  sorry

/-- README 3.2 (3): in a unit-pure double category, if the tabulator of
`f_! ⊙ g^*` is strong then the square of its legs over `f` and `g` is
Beck–Chevalley. -/
theorem isInvertible_beckChevalleyCell_of_isStrong [IsUnitPure.{u, v, w, x} D] {A B C : D}
    {f : A ⟶ C} {g : B ⟶ C} (fc : Companion f) (gc : Conjoint g)
    (T : Tabulator (looseComp fc.loose gc.loose)) (lc : Conjoint T.fst) (rc : Companion T.snd)
    (hT : T.IsStrong lc rc) (w : T.fst ≫ f = T.snd ≫ g) :
    (beckChevalleyCell w lc rc fc gc).IsInvertible :=
  sorry

/-- README 4.1: a cell with a two-sided inverse for tight composition, whose
frames are isomorphisms with companions, is a commuter. -/
theorem isCommuter_of_isInvertible {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c}
    {g : b ⟶ d} [IsIso f] [IsIso g] (α : Cell m n f g) (β : Cell n m (inv f) (inv g))
    (hαβ : vcomp α β (IsIso.hom_inv_id f) (IsIso.hom_inv_id g) = cellId m)
    (hβα : vcomp β α (IsIso.inv_hom_id f) (IsIso.inv_hom_id g) = cellId n)
    (fc : Companion f) (gc : Companion g) : IsCommuter α fc gc :=
  sorry

end Theorems

end TauCetiRoadmap.CartesianDoubleCategories
