/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Pseudo double categories and equipments: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

## What is here

* `PseudoDoubleCategoryStruct`: the operations of a pseudo double category on a
  category of tight arrows, with the frame order `(top, bottom, left, right)` of
  a cell and with tight composition of cells taking its composite frames
  together with proofs of the two frame equalities.
* `PseudoDoubleCategory`: the operations together with all the axioms of README
  0.1 as `Prop`-valued fields: unit and associativity laws of tight composition
  of cells, functoriality of the unit cell and of loose composition (including
  interchange), the inverse laws of the unitors and the associator, their
  naturality against all cells, and the pentagon and triangle identities.
* `LooseArrow D` with its `Category` instance and the functor
  `srcTgt D : LooseArrow D ⥤ D × D` (README 0.2).
* `Companion`, `Conjoint` (README 2.1), `Restriction`, `Extension` (README 3.1)
  and `IsEquipment` (README 3.2).
* The main theorem of README 3.2, the characterization of equipments, as the
  two equivalences `isEquipment_iff_isFibered_srcTgt` and
  `isEquipment_iff_isFibered_srcTgt_op` with Mathlib's `Functor.IsFibered`, and
  the two explicit formulas `exists_restriction_of_companion_of_conjoint` and
  `exists_extension_of_conjoint_of_companion`.

## Headline theorems of README.md that are not stated here

Each of the following lacks a carrier that this file does not construct.

* `f_! ⊣ f^*` in the loose bicategory (README 2.3): lacks the `Bicategory`
  instance on the wrapper `LooseBicat D` of README 0.3.
* `∐_{f,g} ⊣ (f, g)^*` (README 3.4): lacks the hom-categories `LooseHom a b` of
  README 0.3 and the functors `restrict` and `extend` of README 3.2 between
  them.
* Strictness of the bicategories `DblCat`, `DblCatLax` and `DblCatOplax`
  (README 1.3): lacks lax, oplax and pseudo double functors and tight
  transformations (README 1.1, 1.2).
* The equivalence between equipments and proarrow equipments (README 3.6): lacks
  the tight 2-category of an equipment and the loose bicategory.
* That `RelDbl`, `SpanDbl C`, `CospanDbl C` and `ProfDbl` are equipments (README
  Layer 4): lacks the four `PseudoDoubleCategory` instances.

In the README the two frame equalities of `vcomp` are auto-parameters; here they
are explicit arguments.
-/

universe u v w x

namespace TauCetiRoadmap.Equipments

open CategoryTheory

/-- The operations of a pseudo double category whose tight arrows are the
morphisms of the category `D` (README 0.1). The axioms are the fields of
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
category `D` (README 0.1): the operations of `PseudoDoubleCategoryStruct`
subject to the axioms of [Sh, Definition 2.1]. Every frame equality that a law
needs is supplied explicitly; the laws for other proofs of the same equalities
follow by proof irrelevance, and for other composite frames by substitution. -/
class PseudoDoubleCategory (D : Type u) [Category.{v} D] extends
    PseudoDoubleCategoryStruct.{u, v, w, x} D where
  /-- Left unit law of tight composition of cells. -/
  id_vcomp : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g),
    vcomp (cellId m) α (Category.id_comp f) (Category.id_comp g) = α
  /-- Right unit law of tight composition of cells. -/
  vcomp_id : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g),
    vcomp α (cellId n) (Category.comp_id f) (Category.comp_id g) = α
  /-- Associativity of tight composition of cells, for every choice of the
  intermediate and total composite frames. -/
  vcomp_assoc : ∀ {a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : D}
    {m₀ : Loose a₀ b₀} {m₁ : Loose a₁ b₁} {m₂ : Loose a₂ b₂} {m₃ : Loose a₃ b₃}
    {f₁ : a₀ ⟶ a₁} {g₁ : b₀ ⟶ b₁} {f₂ : a₁ ⟶ a₂} {g₂ : b₁ ⟶ b₂} {f₃ : a₂ ⟶ a₃} {g₃ : b₂ ⟶ b₃}
    {f₁₂ : a₀ ⟶ a₂} {g₁₂ : b₀ ⟶ b₂} {f₂₃ : a₁ ⟶ a₃} {g₂₃ : b₁ ⟶ b₃}
    {f₁₂₃ : a₀ ⟶ a₃} {g₁₂₃ : b₀ ⟶ b₃}
    (α : Cell m₀ m₁ f₁ g₁) (β : Cell m₁ m₂ f₂ g₂) (γ : Cell m₂ m₃ f₃ g₃)
    (hf₁₂ : f₁ ≫ f₂ = f₁₂) (hg₁₂ : g₁ ≫ g₂ = g₁₂) (hf₂₃ : f₂ ≫ f₃ = f₂₃) (hg₂₃ : g₂ ≫ g₃ = g₂₃)
    (hf : f₁₂ ≫ f₃ = f₁₂₃) (hg : g₁₂ ≫ g₃ = g₁₂₃) (hf' : f₁ ≫ f₂₃ = f₁₂₃) (hg' : g₁ ≫ g₂₃ = g₁₂₃),
    vcomp (vcomp α β hf₁₂ hg₁₂) γ hf hg = vcomp α (vcomp β γ hf₂₃ hg₂₃) hf' hg'
  /-- The unit cell of an identity tight arrow is an identity cell. -/
  unitCell_id : ∀ a : D, unitCell (𝟙 a) = cellId (looseId a)
  /-- The unit cell of a tight composite is the tight composite of unit cells. -/
  unitCell_comp : ∀ {a b c : D} (f : a ⟶ b) (g : b ⟶ c) (fg : a ⟶ c) (h : f ≫ g = fg),
    vcomp (unitCell f) (unitCell g) h h = unitCell fg
  /-- Loose composition of cells preserves identity cells. -/
  hcomp_cellId : ∀ {a b c : D} (m : Loose a b) (m' : Loose b c),
    hcomp (cellId m) (cellId m') = cellId (looseComp m m')
  /-- The interchange law. -/
  interchange : ∀ {a b c a' b' c' a'' b'' c'' : D}
    {m : Loose a b} {m' : Loose b c} {n : Loose a' b'} {n' : Loose b' c'}
    {p : Loose a'' b''} {p' : Loose b'' c''}
    {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'} {f' : a' ⟶ a''} {g' : b' ⟶ b''} {h' : c' ⟶ c''}
    {f'' : a ⟶ a''} {g'' : b ⟶ b''} {h'' : c ⟶ c''}
    (α : Cell m n f g) (α' : Cell n p f' g') (β : Cell m' n' g h) (β' : Cell n' p' g' h')
    (hf : f ≫ f' = f'') (hg : g ≫ g' = g'') (hh : h ≫ h' = h''),
    hcomp (vcomp α α' hf hg) (vcomp β β' hg hh) = vcomp (hcomp α β) (hcomp α' β') hf hh
  /-- The left unitor followed by its inverse. -/
  leftUnitor_vcomp_inv : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitor m) (leftUnitorInv m) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp (looseId a) m)
  /-- The inverse of the left unitor followed by the left unitor. -/
  leftUnitorInv_vcomp : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitorInv m) (leftUnitor m) (Category.id_comp _) (Category.id_comp _) = cellId m
  /-- The right unitor followed by its inverse. -/
  rightUnitor_vcomp_inv : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitor m) (rightUnitorInv m) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp m (looseId b))
  /-- The inverse of the right unitor followed by the right unitor. -/
  rightUnitorInv_vcomp : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitorInv m) (rightUnitor m) (Category.id_comp _) (Category.id_comp _) = cellId m
  /-- The associator followed by its inverse. -/
  associator_vcomp_inv : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    vcomp (associator m n p) (associatorInv m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp (looseComp m n) p)
  /-- The inverse of the associator followed by the associator. -/
  associatorInv_vcomp : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    vcomp (associatorInv m n p) (associator m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId (looseComp m (looseComp n p))
  /-- Naturality of the left unitor against an arbitrary cell. -/
  leftUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g),
    vcomp (hcomp (unitCell f) α) (leftUnitor n) (Category.comp_id f) (Category.comp_id g) =
      vcomp (leftUnitor m) α (Category.id_comp f) (Category.id_comp g)
  /-- Naturality of the right unitor against an arbitrary cell. -/
  rightUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g),
    vcomp (hcomp α (unitCell g)) (rightUnitor n) (Category.comp_id f) (Category.comp_id g) =
      vcomp (rightUnitor m) α (Category.id_comp f) (Category.id_comp g)
  /-- Naturality of the associator against arbitrary cells. -/
  associator_naturality : ∀ {a b c d a' b' c' d' : D}
    {m : Loose a b} {m' : Loose b c} {m'' : Loose c d}
    {n : Loose a' b'} {n' : Loose b' c'} {n'' : Loose c' d'}
    {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'} {k : d ⟶ d'}
    (α : Cell m n f g) (β : Cell m' n' g h) (γ : Cell m'' n'' h k),
    vcomp (hcomp (hcomp α β) γ) (associator n n' n'') (Category.comp_id f) (Category.comp_id k) =
      vcomp (associator m m' m'') (hcomp α (hcomp β γ)) (Category.id_comp f) (Category.id_comp k)
  /-- The pentagon identity. -/
  pentagon : ∀ {a b c d e : D} (m : Loose a b) (n : Loose b c) (p : Loose c d) (q : Loose d e),
    vcomp
        (vcomp (hcomp (associator m n p) (cellId q)) (associator m (looseComp n p) q)
          (Category.id_comp _) (Category.id_comp _))
        (hcomp (cellId m) (associator n p q)) (Category.id_comp _) (Category.id_comp _) =
      vcomp (associator (looseComp m n) p q) (associator m n (looseComp p q))
        (Category.id_comp _) (Category.id_comp _)
  /-- The triangle identity. -/
  triangle : ∀ {a b c : D} (m : Loose a b) (n : Loose b c),
    vcomp (associator m (looseId b) n) (hcomp (cellId m) (leftUnitor n))
        (Category.id_comp _) (Category.id_comp _) =
      hcomp (rightUnitor m) (cellId n)

section Struct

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

/-- An extension of `m` along `(f, g)`: a loose arrow with an opcartesian cell
from `m` (README 3.1). -/
structure Extension {a b c d : D} (f : a ⟶ c) (m : Loose a b) (g : b ⟶ d) where
  /-- The extended loose arrow. -/
  loose : Loose c d
  /-- The opcartesian cell. -/
  cell : Cell m loose f g
  /-- Factorization of a cell through the opcartesian cell. -/
  desc : ∀ {c' d' : D} {p : Loose c' d'} {h : c ⟶ c'} {k : d ⟶ d'}
    {f' : a ⟶ c'} {g' : b ⟶ d'}, f ≫ h = f' → g ≫ k = g' → Cell m p f' g' → Cell loose p h k
  vcomp_desc : ∀ {c' d' : D} {p : Loose c' d'} {h : c ⟶ c'} {k : d ⟶ d'}
    {f' : a ⟶ c'} {g' : b ⟶ d'} (hf : f ≫ h = f') (hg : g ≫ k = g') (θ : Cell m p f' g'),
    vcomp cell (desc hf hg θ) hf hg = θ
  desc_unique : ∀ {c' d' : D} {p : Loose c' d'} {h : c ⟶ c'} {k : d ⟶ d'}
    {f' : a ⟶ c'} {g' : b ⟶ d'} (hf : f ≫ h = f') (hg : g ≫ k = g') (θ : Cell m p f' g')
    (φ : Cell loose p h k), vcomp cell φ hf hg = θ → φ = desc hf hg θ

end Struct

/-- Every tight arrow has a companion and a conjoint (README 3.2, condition 3). -/
class IsEquipment (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] :
    Prop where
  nonempty_companion : ∀ {a b : D} (f : a ⟶ b), Nonempty (Companion f)
  nonempty_conjoint : ∀ {a b : D} (f : a ⟶ b), Nonempty (Conjoint f)

/-- An object of the category `D₁` of loose arrows (README 0.2): two objects of
`D` and a loose arrow between them. -/
structure LooseArrow (D : Type u) [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D] where
  /-- The source. -/
  src : D
  /-- The target. -/
  tgt : D
  /-- The loose arrow. -/
  loose : Loose src tgt

namespace LooseArrow

/-- A morphism of loose arrows: two tight arrows and a cell with these frames. -/
structure Hom {D : Type u} [Category.{v} D] [PseudoDoubleCategoryStruct.{u, v, w, x} D]
    (X Y : LooseArrow.{u, v, w, x} D) where
  /-- The left frame. -/
  left : X.src ⟶ Y.src
  /-- The right frame. -/
  right : X.tgt ⟶ Y.tgt
  /-- The cell. -/
  cell : Cell X.loose Y.loose left right

variable {D : Type u} [Category.{v} D]

/-- Morphisms of loose arrows are equal when their tight components are equal and their cells
are heterogeneously equal. -/
theorem Hom.ext' [PseudoDoubleCategoryStruct.{u, v, w, x} D] {X Y : LooseArrow.{u, v, w, x} D}
    {φ ψ : Hom X Y} (hl : φ.left = ψ.left) (hr : φ.right = ψ.right) (hc : HEq φ.cell ψ.cell) :
    φ = ψ := by
  cases φ; cases ψ; cases hl; cases hr; cases hc; rfl

variable [PseudoDoubleCategory.{u, v, w, x} D]

/-- The category `D₁` of loose arrows (README 0.2): morphisms are cells,
composed by tight composition. Its unit and associativity laws are those of
`PseudoDoubleCategory`. -/
instance : Category.{max v x} (LooseArrow.{u, v, w, x} D) where
  Hom X Y := Hom X Y
  id X := ⟨𝟙 X.src, 𝟙 X.tgt, cellId X.loose⟩
  comp φ ψ := ⟨φ.left ≫ ψ.left, φ.right ≫ ψ.right, vcomp φ.cell ψ.cell rfl rfl⟩
  id_comp φ := by
    refine Hom.ext' (Category.id_comp _) (Category.id_comp _) ?_
    have key : ∀ {f'' : _ ⟶ _} {g'' : _ ⟶ _} (hf : 𝟙 _ ≫ φ.left = f'') (hg : 𝟙 _ ≫ φ.right = g''),
        HEq (vcomp (cellId _) φ.cell hf hg) φ.cell := by
      intro f'' g'' hf hg
      have hf' := (Category.id_comp _).symm.trans hf
      have hg' := (Category.id_comp _).symm.trans hg
      subst hf' hg'
      exact heq_of_eq (PseudoDoubleCategory.id_vcomp φ.cell)
    exact key rfl rfl
  comp_id φ := by
    refine Hom.ext' (Category.comp_id _) (Category.comp_id _) ?_
    have key : ∀ {f'' : _ ⟶ _} {g'' : _ ⟶ _} (hf : φ.left ≫ 𝟙 _ = f'') (hg : φ.right ≫ 𝟙 _ = g''),
        HEq (vcomp φ.cell (cellId _) hf hg) φ.cell := by
      intro f'' g'' hf hg
      have hf' := (Category.comp_id _).symm.trans hf
      have hg' := (Category.comp_id _).symm.trans hg
      subst hf' hg'
      exact heq_of_eq (PseudoDoubleCategory.vcomp_id φ.cell)
    exact key rfl rfl
  assoc φ ψ χ := by
    refine Hom.ext' (Category.assoc _ _ _) (Category.assoc _ _ _) ?_
    have key : ∀ {f'' : _ ⟶ _} {g'' : _ ⟶ _} (hf : φ.left ≫ ψ.left ≫ χ.left = f'')
        (hg : φ.right ≫ ψ.right ≫ χ.right = g''),
        HEq (vcomp φ.cell (vcomp ψ.cell χ.cell rfl rfl) hf hg)
          (vcomp φ.cell (vcomp ψ.cell χ.cell rfl rfl) rfl rfl) := by
      intro f'' g'' hf hg
      subst hf hg
      rfl
    exact (heq_of_eq (PseudoDoubleCategory.vcomp_assoc φ.cell ψ.cell χ.cell rfl rfl rfl rfl
      rfl rfl (Category.assoc _ _ _).symm (Category.assoc _ _ _).symm)).trans (key _ _)

end LooseArrow

variable (D : Type u) [Category.{v} D] [PseudoDoubleCategory.{u, v, w, x} D]

/-- The source–target functor `D₁ ⥤ D × D` (README 0.2). -/
def srcTgt : LooseArrow.{u, v, w, x} D ⥤ D × D where
  obj X := (X.src, X.tgt)
  map φ := (φ.left, φ.right)

/-- README 3.2, conditions 1 and 3: a pseudo double category is an equipment
iff its source–target functor is a fibration. -/
theorem isEquipment_iff_isFibered_srcTgt :
    IsEquipment.{u, v, w, x} D ↔ (srcTgt.{u, v, w, x} D).IsFibered :=
  sorry

/-- README 3.2, conditions 2 and 3: a pseudo double category is an equipment
iff its source–target functor is an opfibration, stated as: the opposite functor
is a fibration. -/
theorem isEquipment_iff_isFibered_srcTgt_op :
    IsEquipment.{u, v, w, x} D ↔ (srcTgt.{u, v, w, x} D).op.IsFibered :=
  sorry

variable {D}

/-- README 3.2: a companion of `f` and a conjoint of `g` give a restriction of
`n` along `(f, g)` whose loose arrow is `f_! ⊙ n ⊙ g^*`. -/
theorem exists_restriction_of_companion_of_conjoint {a b c d : D} {f : a ⟶ c} {g : b ⟶ d}
    (F : Companion f) (G : Conjoint g) (n : Loose c d) :
    ∃ R : Restriction f n g, R.loose = looseComp (looseComp F.loose n) G.loose :=
  sorry

/-- README 3.2: a conjoint of `f` and a companion of `g` give an extension of
`m` along `(f, g)` whose loose arrow is `f^* ⊙ m ⊙ g_!`. -/
theorem exists_extension_of_conjoint_of_companion {a b c d : D} {f : a ⟶ c} {g : b ⟶ d}
    (F : Conjoint f) (G : Companion g) (m : Loose a b) :
    ∃ E : Extension f m g, E.loose = looseComp (looseComp F.loose m) G.loose :=
  sorry

end TauCetiRoadmap.Equipments
