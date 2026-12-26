/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Double categories of relations: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

This file cannot import the implementations of the Equipments and
CartesianDoubleCategories roadmaps, so it begins with a self-contained copy of
what the definition needs: the class `PseudoDoubleCategory` with the axioms of
Equipments 0.1, flatness, companions and conjoints with both of their
equations, equipments, and cartesian double categories in the unpacked form of
the main theorem of CartesianDoubleCategories 0.1. Those declarations are owned
by the two supplier roadmaps and are not targets here. On top of them the file
declares `IsDoubleCategoryOfRelations` (README 0.1) and states:

* README 0.1: the half of the Frobenius equation that holds in every equipment;
* README 1.2: the rules for the reverse, and the correspondence of cells that
  underlies the equivalence with the loose opposite;
* README 1.3 and 1.4: the modular laws and Frobenius reciprocity;
* README 1.5: symmetry of the relation `≈` on parallel tight arrows;
* README 2.3: a subobject comprehension scheme implies unit-purity;
* README 3.3: the tight category is regular, under a subobject comprehension
  scheme;
* README 4.2 and 4.3: division and right adjoints to pullback of subobjects,
  under a subobject comprehension scheme; powers give division and a subobject
  classifier, and correspond to power objects of the tight category.

The companion, the conjoint and the product of loose arrows used below
(`companion`, `conjoint`, `prodLoose`) are chosen with `Nonempty.some`, where
the file of CartesianDoubleCategories takes `Companion` and `Conjoint`
structures as explicit arguments. The choice affects no statement: companions,
conjoints and products of loose arrows are unique up to invertible globular
cells, loose composition preserves `LooseIso`, and every statement here is made
up to `LooseIso` or `LooseLE`.

Headline theorems that are not stated here, each with the carrier it lacks at
the pinned Mathlib and Tau Ceti:

* README 1.1, the loose bicategory is a bicategory of relations: the loose
  bicategory of a pseudo double category (Equipments 0.3) and the classes of
  BicategoriesOfRelations 1.1 and 2.2.
* README 1.2, the equivalence of a double category of relations with its loose
  opposite: pseudo double functors, the loose opposite and equivalences of
  double categories (Equipments 0.4, 1.1, 1.4).
* README 3.1 and 3.2, `Rel(E)` is a double category of relations: the pseudo
  double category `Rel(E)`, whose construction uses the associativity and unit
  laws owned by BicategoriesOfRelations 4.1.
* README 3.4 and 3.5, the comparison adjunction and the characterization
  theorem: lax and oplax double functors, adjunctions and equivalences of
  double categories (Equipments 1.1, 1.4) and `Rel(E)`.
* README Layer 5, double ologs: strict double functors and `RelDbl`
  (Equipments 1.1, 4.1).
-/

universe u v w x

namespace TauCetiRoadmap.DoubleCategoriesOfRelations

open CategoryTheory Limits

/-! ### Pseudo double categories (Equipments 0.1) -/

/-- The operations of a pseudo double category whose tight arrows are the
morphisms of the category `D`. -/
class PseudoDoubleCategoryStruct (D : Type u) [Category.{v} D] where
  /-- Loose arrows. -/
  Loose : D → D → Type w
  /-- Cells with boundary `(top, bottom, left, right)`. -/
  Cell : ∀ {a b c d : D}, Loose a b → Loose c d → (a ⟶ c) → (b ⟶ d) → Type x
  /-- The loose identity `U_a`. -/
  looseId : ∀ a : D, Loose a a
  /-- Loose composition `m ⊙ n`, in diagrammatic order. -/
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
  /-- The associator, as a globular cell. -/
  associator : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    Cell (looseComp (looseComp m n) p) (looseComp m (looseComp n p)) (𝟙 a) (𝟙 d)
  /-- The inverse of the associator. -/
  associatorInv : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c) (p : Loose c d),
    Cell (looseComp m (looseComp n p)) (looseComp (looseComp m n) p) (𝟙 a) (𝟙 d)
  /-- The left unitor, as a globular cell. -/
  leftUnitor : ∀ {a b : D} (m : Loose a b), Cell (looseComp (looseId a) m) m (𝟙 a) (𝟙 b)
  /-- The inverse of the left unitor. -/
  leftUnitorInv : ∀ {a b : D} (m : Loose a b), Cell m (looseComp (looseId a) m) (𝟙 a) (𝟙 b)
  /-- The right unitor, as a globular cell. -/
  rightUnitor : ∀ {a b : D} (m : Loose a b), Cell (looseComp m (looseId b)) m (𝟙 a) (𝟙 b)
  /-- The inverse of the right unitor. -/
  rightUnitorInv : ∀ {a b : D} (m : Loose a b), Cell m (looseComp m (looseId b)) (𝟙 a) (𝟙 b)

open PseudoDoubleCategoryStruct

/-- A pseudo double category on the category `D` of tight arrows: the
operations together with the axioms of Equipments 0.1. -/
class PseudoDoubleCategory (D : Type u) [Category.{v} D] extends
    PseudoDoubleCategoryStruct.{u, v, w, x} D where
  id_vcomp : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g), vcomp (cellId m) α (Category.id_comp f) (Category.id_comp g) = α
  vcomp_id : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g), vcomp α (cellId n) (Category.comp_id f) (Category.comp_id g) = α
  vcomp_assoc : ∀ {a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : D} {m₀ : Loose a₀ b₀} {m₁ : Loose a₁ b₁}
    {m₂ : Loose a₂ b₂} {m₃ : Loose a₃ b₃} {f₁ : a₀ ⟶ a₁} {g₁ : b₀ ⟶ b₁} {f₂ : a₁ ⟶ a₂}
    {g₂ : b₁ ⟶ b₂} {f₃ : a₂ ⟶ a₃} {g₃ : b₂ ⟶ b₃} {f₁₂ : a₀ ⟶ a₂} {g₁₂ : b₀ ⟶ b₂}
    {f₂₃ : a₁ ⟶ a₃} {g₂₃ : b₁ ⟶ b₃} {f₁₂₃ : a₀ ⟶ a₃} {g₁₂₃ : b₀ ⟶ b₃}
    (α : Cell m₀ m₁ f₁ g₁) (β : Cell m₁ m₂ f₂ g₂) (γ : Cell m₂ m₃ f₃ g₃)
    (hf₁₂ : f₁ ≫ f₂ = f₁₂) (hg₁₂ : g₁ ≫ g₂ = g₁₂) (hf₂₃ : f₂ ≫ f₃ = f₂₃) (hg₂₃ : g₂ ≫ g₃ = g₂₃)
    (hf : f₁₂ ≫ f₃ = f₁₂₃) (hg : g₁₂ ≫ g₃ = g₁₂₃) (hf' : f₁ ≫ f₂₃ = f₁₂₃)
    (hg' : g₁ ≫ g₂₃ = g₁₂₃),
    vcomp (vcomp α β hf₁₂ hg₁₂) γ hf hg = vcomp α (vcomp β γ hf₂₃ hg₂₃) hf' hg'
  unitCell_id : ∀ a : D, unitCell (𝟙 a) = cellId (looseId a)
  unitCell_comp : ∀ {a b c : D} (f : a ⟶ b) (g : b ⟶ c),
    vcomp (unitCell f) (unitCell g) rfl rfl = unitCell (f ≫ g)
  hcomp_cellId : ∀ {a b c : D} (m : Loose a b) (n : Loose b c),
    hcomp (cellId m) (cellId n) = cellId (looseComp m n)
  interchange : ∀ {a₀ b₀ c₀ a₁ b₁ c₁ a₂ b₂ c₂ : D} {m₀ : Loose a₀ b₀} {n₀ : Loose b₀ c₀}
    {m₁ : Loose a₁ b₁} {n₁ : Loose b₁ c₁} {m₂ : Loose a₂ b₂} {n₂ : Loose b₂ c₂}
    {f : a₀ ⟶ a₁} {g : b₀ ⟶ b₁} {h : c₀ ⟶ c₁} {f' : a₁ ⟶ a₂} {g' : b₁ ⟶ b₂} {h' : c₁ ⟶ c₂}
    {f'' : a₀ ⟶ a₂} {g'' : b₀ ⟶ b₂} {h'' : c₀ ⟶ c₂}
    (α : Cell m₀ m₁ f g) (α' : Cell m₁ m₂ f' g') (β : Cell n₀ n₁ g h) (β' : Cell n₁ n₂ g' h')
    (hf : f ≫ f' = f'') (hg : g ≫ g' = g'') (hh : h ≫ h' = h''),
    hcomp (vcomp α α' hf hg) (vcomp β β' hg hh) = vcomp (hcomp α β) (hcomp α' β') hf hh
  associator_vcomp_associatorInv : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c)
    (p : Loose c d),
    vcomp (associator m n p) (associatorInv m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId _
  associatorInv_vcomp_associator : ∀ {a b c d : D} (m : Loose a b) (n : Loose b c)
    (p : Loose c d),
    vcomp (associatorInv m n p) (associator m n p) (Category.id_comp _) (Category.id_comp _) =
      cellId _
  leftUnitor_vcomp_leftUnitorInv : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitor m) (leftUnitorInv m) (Category.id_comp _) (Category.id_comp _) = cellId _
  leftUnitorInv_vcomp_leftUnitor : ∀ {a b : D} (m : Loose a b),
    vcomp (leftUnitorInv m) (leftUnitor m) (Category.id_comp _) (Category.id_comp _) = cellId _
  rightUnitor_vcomp_rightUnitorInv : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitor m) (rightUnitorInv m) (Category.id_comp _) (Category.id_comp _) =
      cellId _
  rightUnitorInv_vcomp_rightUnitor : ∀ {a b : D} (m : Loose a b),
    vcomp (rightUnitorInv m) (rightUnitor m) (Category.id_comp _) (Category.id_comp _) =
      cellId _
  associator_naturality : ∀ {a b c d a' b' c' d' : D} {m : Loose a b} {n : Loose b c}
    {p : Loose c d} {m' : Loose a' b'} {n' : Loose b' c'} {p' : Loose c' d'}
    {f : a ⟶ a'} {g : b ⟶ b'} {h : c ⟶ c'} {k : d ⟶ d'}
    (α : Cell m m' f g) (β : Cell n n' g h) (γ : Cell p p' h k),
    vcomp (hcomp (hcomp α β) γ) (associator m' n' p') (Category.comp_id f) (Category.comp_id k) =
      vcomp (associator m n p) (hcomp α (hcomp β γ)) (Category.id_comp f) (Category.id_comp k)
  leftUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c}
    {g : b ⟶ d} (α : Cell m n f g),
    vcomp (hcomp (unitCell f) α) (leftUnitor n) (Category.comp_id f) (Category.comp_id g) =
      vcomp (leftUnitor m) α (Category.id_comp f) (Category.id_comp g)
  rightUnitor_naturality : ∀ {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c}
    {g : b ⟶ d} (α : Cell m n f g),
    vcomp (hcomp α (unitCell g)) (rightUnitor n) (Category.comp_id f) (Category.comp_id g) =
      vcomp (rightUnitor m) α (Category.id_comp f) (Category.id_comp g)
  pentagon : ∀ {a b c d e : D} (m : Loose a b) (n : Loose b c) (p : Loose c d) (q : Loose d e),
    vcomp
        (vcomp (hcomp (associator m n p) (cellId q)) (associator m (looseComp n p) q)
          (Category.id_comp _) (Category.id_comp _))
        (hcomp (cellId m) (associator n p q)) (Category.id_comp _) (Category.id_comp _) =
      vcomp (associator (looseComp m n) p q) (associator m n (looseComp p q))
        (Category.id_comp _) (Category.id_comp _)
  triangle : ∀ {a b c : D} (m : Loose a b) (n : Loose b c),
    vcomp (associator m (looseId b) n) (hcomp (cellId m) (leftUnitor n))
        (Category.id_comp _) (Category.id_comp _) =
      hcomp (rightUnitor m) (cellId n)

variable {D : Type u} [Category.{v} D] [PseudoDoubleCategory.{u, v, w, x} D]

/-- A cell is an isomorphism for tight composition: it has a two-sided inverse
whose frames are inverse to its frames. -/
def IsIsoCell {a b c d : D} {m : Loose a b} {n : Loose c d} {f : a ⟶ c} {g : b ⟶ d}
    (α : Cell m n f g) : Prop :=
  ∃ (f' : c ⟶ a) (g' : d ⟶ b) (β : Cell n m f' g') (hf : f ≫ f' = 𝟙 a) (hg : g ≫ g' = 𝟙 b)
    (hf' : f' ≫ f = 𝟙 c) (hg' : g' ≫ g = 𝟙 d),
    vcomp α β hf hg = cellId m ∧ vcomp β α hf' hg' = cellId n

/-- `m ≤ n`: there is a globular cell `m ⇒ n`. -/
def LooseLE {a b : D} (m n : Loose a b) : Prop :=
  Nonempty (Cell m n (𝟙 a) (𝟙 b))

/-- `m ≅ n`: there is an invertible globular cell `m ⇒ n`. In a flat double
category this is `m ≤ n` and `n ≤ m`. -/
def LooseIso {a b : D} (m n : Loose a b) : Prop :=
  ∃ α : Cell m n (𝟙 a) (𝟙 b), IsIsoCell α

variable (D) in
/-- Flatness (Equipments 0.3): at most one cell for each frame. -/
class IsFlat : Prop where
  subsingleton_cell : ∀ {a b c d : D} (m : Loose a b) (n : Loose c d) (f : a ⟶ c) (g : b ⟶ d),
    Subsingleton (Cell m n f g)

/-! ### Companions, conjoints and equipments (Equipments 2.1, 3.2) -/

/-- A companion of a tight arrow. -/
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

/-- A conjoint of a tight arrow. -/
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

variable (D) in
/-- An equipment: every tight arrow has a companion and a conjoint. -/
class IsEquipment : Prop where
  nonempty_companion : ∀ {a b : D} (f : a ⟶ b), Nonempty (Companion f)
  nonempty_conjoint : ∀ {a b : D} (f : a ⟶ b), Nonempty (Conjoint f)

/-- A chosen companion `f_! : a ⇸ b`. -/
noncomputable def companion [IsEquipment D] {a b : D} (f : a ⟶ b) : Loose a b :=
  (IsEquipment.nonempty_companion f).some.loose

/-- A chosen conjoint `f^* : b ⇸ a`. -/
noncomputable def conjoint [IsEquipment D] {a b : D} (f : a ⟶ b) : Loose b a :=
  (IsEquipment.nonempty_conjoint f).some.loose

/-! ### Cartesian double categories (CartesianDoubleCategories 0.1) -/

/-- A product of loose arrows `m : a ⇸ b` and `m' : a' ⇸ b'` over the products
`a ⨯ a'` and `b ⨯ b'` of the tight category. -/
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

variable (D) in
/-- A terminal loose arrow `I : 1 ⇸ 1` over the terminal object of the tight
category. -/
structure LooseTerminal [HasTerminal D] where
  /-- The loose arrow `I`. -/
  loose : Loose (⊤_ D) (⊤_ D)
  /-- The cell from a loose arrow to `I`. -/
  toLoose : ∀ {c d : D} (p : Loose c d), Cell p loose (terminal.from c) (terminal.from d)
  toLoose_unique : ∀ {c d : D} (p : Loose c d)
    (φ : Cell p loose (terminal.from c) (terminal.from d)), φ = toLoose p

variable (D) in
/-- A cartesian double category, in the unpacked form of the main theorem of
CartesianDoubleCategories 0.1: finite products of loose arrows over the finite
products of the tight category, with the four comparison cells invertible. -/
class IsCartesian [HasFiniteProducts D] : Prop where
  nonempty_looseProduct : ∀ {a b a' b' : D} (m : Loose a b) (m' : Loose a' b'),
    Nonempty (LooseProduct m m')
  nonempty_looseTerminal : Nonempty (LooseTerminal D)
  isIsoCell_lift_unitCell : ∀ {a a' : D} (P : LooseProduct (looseId a) (looseId a')),
    IsIsoCell (P.lift (unitCell prod.fst) (unitCell prod.snd))
  isIsoCell_lift_hcomp : ∀ {a b c a' b' c' : D} {m : Loose a b} {n : Loose b c}
    {m' : Loose a' b'} {n' : Loose b' c'} (P : LooseProduct m m') (Q : LooseProduct n n')
    (R : LooseProduct (looseComp m n) (looseComp m' n')),
    IsIsoCell (R.lift (hcomp P.fst Q.fst) (hcomp P.snd Q.snd))
  isIsoCell_toLoose_looseId : ∀ T : LooseTerminal D, IsIsoCell (T.toLoose (looseId (⊤_ D)))
  isIsoCell_toLoose_looseComp : ∀ T : LooseTerminal D,
    IsIsoCell (T.toLoose (looseComp T.loose T.loose))

variable [HasFiniteProducts D]

/-- A chosen product `m × n : a × c ⇸ b × d` of loose arrows. -/
noncomputable def prodLoose [IsCartesian D] {a b c d : D} (m : Loose a b) (n : Loose c d) :
    Loose (a ⨯ c) (b ⨯ d) :=
  (IsCartesian.nonempty_looseProduct m n).some.loose

/-! ### Double categories of relations (README 0.1) -/

/-- The tight arrow `(x₁, x₂) ↦ (x₁, x₂, x₂)`, written `δ₁` in README 0.1. -/
noncomputable def dupSnd (x : D) : x ⨯ x ⟶ x ⨯ (x ⨯ x) :=
  prod.lift prod.fst (prod.lift prod.snd prod.snd)

/-- The tight arrow `(x₁, x₂) ↦ (x₁, x₁, x₂)`, written `δ₂` in README 0.1. -/
noncomputable def dupFst (x : D) : x ⨯ x ⟶ x ⨯ (x ⨯ x) :=
  prod.lift prod.fst (prod.lift prod.fst prod.snd)

/-- README 0.1: the object `x` is discrete when the Frobenius equation
`Δ^* ⊙ Δ_! ≅ δ₁_! ⊙ δ₂^*` holds. -/
def IsDiscreteObject [IsEquipment D] (x : D) : Prop :=
  LooseIso
    (looseComp (conjoint (diag x)) (companion (diag x)))
    (looseComp (companion (dupSnd x)) (conjoint (dupFst x)))

variable (D) in
/-- README 0.1: a double category of relations is a flat cartesian equipment in
which every object is discrete. -/
class IsDoubleCategoryOfRelations : Prop extends IsFlat D, IsEquipment D, IsCartesian D where
  isDiscreteObject : ∀ x : D, IsDiscreteObject x

/-- README 0.1: one half of the Frobenius equation holds in every equipment. -/
theorem conjoint_diag_comp_companion_diag_le [IsEquipment D] (x : D) :
    LooseLE
      (looseComp (conjoint (diag x)) (companion (diag x)))
      (looseComp (companion (dupSnd x)) (conjoint (dupFst x))) :=
  sorry

/-! ### The calculus of Layer 1 -/

section Calculus

/-- The local product `m ∧ n = Δ_! ⊙ (m × n) ⊙ Δ^*` (CartesianDoubleCategories 1.2). -/
noncomputable def localProd [IsEquipment D] [IsCartesian D] {a b : D} (m n : Loose a b) :
    Loose a b :=
  looseComp (looseComp (companion (diag a)) (prodLoose m n)) (conjoint (diag b))

/-- README 1.2: the unit `η_a = !^* ⊙ Δ_! : 1 ⇸ a × a`. -/
noncomputable def cup [IsEquipment D] (a : D) : Loose (⊤_ D) (a ⨯ a) :=
  looseComp (conjoint (terminal.from a)) (companion (diag a))

/-- README 1.2: the counit `ε_a = Δ^* ⊙ !_! : a × a ⇸ 1`. -/
noncomputable def cap [IsEquipment D] (a : D) : Loose (a ⨯ a) (⊤_ D) :=
  looseComp (conjoint (diag a)) (companion (terminal.from a))

/-- README 1.2: the reverse `r° : b ⇸ a` of `r : a ⇸ b`, as the composite
`ρ⁻¹_! ⊙ (U_b × η_a) ⊙ α⁻¹_! ⊙ ((U_b × r) × U_a) ⊙ (ε_b × U_a) ⊙ λ_!`. -/
noncomputable def reverse [IsEquipment D] [IsCartesian D] {a b : D} (r : Loose a b) :
    Loose b a :=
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

variable [IsDoubleCategoryOfRelations D]

/-- README 1.2: `r°° ≅ r`. -/
theorem reverse_reverse {a b : D} (r : Loose a b) : LooseIso (reverse (reverse r)) r :=
  sorry

/-- README 1.2: `(r ⊙ s)° ≅ s° ⊙ r°`. -/
theorem reverse_looseComp {a b c : D} (r : Loose a b) (s : Loose b c) :
    LooseIso (reverse (looseComp r s)) (looseComp (reverse s) (reverse r)) :=
  sorry

/-- README 1.2: `(f_!)° ≅ f^*`. -/
theorem reverse_companion {a b : D} (f : a ⟶ b) :
    LooseIso (reverse (companion f)) (conjoint f) :=
  sorry

/-- README 1.2: a cell with boundary `(m, n, f, g)` exists if and only if a
cell with boundary `(m°, n°, g, f)` exists. -/
theorem nonempty_cell_reverse_iff {a b c d : D} (m : Loose a b) (n : Loose c d) (f : a ⟶ c)
    (g : b ⟶ d) : Nonempty (Cell (reverse m) (reverse n) g f) ↔ Nonempty (Cell m n f g) :=
  sorry

/-- README 1.3, first law: `(f^* ⊙ m) ∧ n ≅ f^* ⊙ (m ∧ (f_! ⊙ n))`. -/
theorem localProd_conjoint_looseComp {a b c : D} (f : a ⟶ b) (m : Loose a c) (n : Loose b c) :
    LooseIso (localProd (looseComp (conjoint f) m) n)
      (looseComp (conjoint f) (localProd m (looseComp (companion f) n))) :=
  sorry

/-- README 1.3, second law: `(p ⊙ f_!) ∧ q ≅ (p ∧ (q ⊙ f^*)) ⊙ f_!`. -/
theorem localProd_looseComp_companion {a b c : D} (f : a ⟶ b) (p : Loose c a) (q : Loose c b) :
    LooseIso (localProd (looseComp p (companion f)) q)
      (looseComp (localProd p (looseComp q (conjoint f))) (companion f)) :=
  sorry

/-- README 1.3: the modular law `(r ⊙ s) ∧ t ≤ r ⊙ (s ∧ (r° ⊙ t))`. -/
theorem localProd_looseComp_le {a b c : D} (r : Loose a b) (s : Loose b c) (t : Loose a c) :
    LooseLE (localProd (looseComp r s) t)
      (looseComp r (localProd s (looseComp (reverse r) t))) :=
  sorry

/-- README 1.3: the modular law `(r ⊙ s) ∧ t ≤ (r ∧ (t ⊙ s°)) ⊙ s`. -/
theorem localProd_looseComp_le' {a b c : D} (r : Loose a b) (s : Loose b c) (t : Loose a c) :
    LooseLE (localProd (looseComp r s) t)
      (looseComp (localProd r (looseComp t (reverse s))) s) :=
  sorry

/-- README 1.4, Frobenius reciprocity:
`∐_{f,g} (m ∧ (f, g)^* p) ≅ (∐_{f,g} m) ∧ p`, with `(f, g)^* p = f_! ⊙ p ⊙ g^*` and
`∐_{f,g} m = f^* ⊙ m ⊙ g_!`. -/
theorem frobenius_reciprocity {x y z w : D} (f : x ⟶ z) (g : y ⟶ w) (m : Loose x y)
    (p : Loose z w) :
    LooseIso
      (looseComp
        (looseComp (conjoint f)
          (localProd m (looseComp (looseComp (companion f) p) (conjoint g))))
        (companion g))
      (localProd (looseComp (looseComp (conjoint f) m) (companion g)) p) :=
  sorry

/-- README 1.5: the relation `f ≈ g` on parallel tight arrows is symmetric. -/
theorem nonempty_cell_looseId_symm {a b : D} {f g : a ⟶ b}
    (h : Nonempty (Cell (looseId a) (looseId b) f g)) :
    Nonempty (Cell (looseId a) (looseId b) g f) :=
  sorry

end Calculus

/-! ### Tabulators and the subobject comprehension scheme (README 2.3) -/

/-- A tabulator of a loose arrow, with its one-dimensional universal property
(CartesianDoubleCategories 2.1). -/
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

variable (D) in
/-- README 2.3, in the second of its two equivalent forms: a flat equipment has
a subobject comprehension scheme when it has tabulators, every tabulator is
strong, and every monomorphism `⟨u, v⟩ : s ⟶ a × b` is a tabulator of
`u^* ⊙ v_!`. -/
class HasSubobjectComprehension [IsFlat D] [IsEquipment D] : Prop where
  nonempty_tabulator : ∀ {a b : D} (m : Loose a b), Nonempty (Tabulator m)
  looseIso_of_tabulator : ∀ {a b : D} {m : Loose a b} (T : Tabulator m),
    LooseIso (looseComp (conjoint T.fst) (companion T.snd)) m
  exists_tabulator_of_mono : ∀ {s a b : D} (u : s ⟶ a) (v : s ⟶ b) [Mono (prod.lift u v)],
    ∃ (T : Tabulator (looseComp (conjoint u) (companion v))) (e : s ≅ T.pt),
      e.hom ≫ T.fst = u ∧ e.hom ≫ T.snd = v

/-- README 2.3: a subobject comprehension scheme implies unit-purity. -/
theorem eq_of_cell_looseId [IsFlat D] [IsEquipment D] [HasSubobjectComprehension D] {a b : D}
    {f g : a ⟶ b} (θ : Cell (looseId a) (looseId b) f g) : f = g :=
  sorry

/-- README 1.2: for a strong tabulator of `m` with legs `l`, `r`, the reverse of
`m` is `r^* ⊙ l_!`. -/
theorem reverse_looseIso_of_tabulator [IsDoubleCategoryOfRelations D] {a b : D} {m : Loose a b}
    (T : Tabulator m) (h : LooseIso (looseComp (conjoint T.fst) (companion T.snd)) m) :
    LooseIso (reverse m) (looseComp (conjoint T.snd) (companion T.fst)) :=
  sorry

/-- README 3.3: the tight category of a double category of relations with a
subobject comprehension scheme is regular. The comprehension scheme is the
standing hypothesis of the section of the source that contains
[La22, Theorem 9.4]. -/
theorem regular_of_hasSubobjectComprehension [IsDoubleCategoryOfRelations D]
    [HasSubobjectComprehension D] : Regular D :=
  sorry

/-! ### Division and powers (README Layer 4) -/

variable (D) in
/-- README 4.1: for every `p : a ⇸ b` and `q : a ⇸ c` there is `q / p : b ⇸ c` with
`p ⊙ n ≤ q` if and only if `n ≤ q / p`. -/
class HasDivision : Prop where
  exists_div : ∀ {a b c : D} (p : Loose a b) (q : Loose a c),
    ∃ d : Loose b c, ∀ n : Loose b c, LooseLE (looseComp p n) q ↔ LooseLE n d

/-- README 4.2: a double category of relations with a subobject comprehension
scheme has division if and only if pullback of subobjects along every tight
arrow has a right adjoint. The comprehension scheme is used by the proof of
[La22, Theorem 11.2] and is absent from its printed statement. -/
theorem hasDivision_iff_isLeftAdjoint_pullback [IsDoubleCategoryOfRelations D]
    [HasSubobjectComprehension D] [HasPullbacks D] :
    HasDivision D ↔ ∀ {x y : D} (f : x ⟶ y), (Subobject.pullback f).IsLeftAdjoint :=
  sorry

variable (D) in
/-- README 4.3: every object `a` has a power `P a` with `∈_a : P a ⇸ a` such that
every `R : x ⇸ a` is `(χ_R)_! ⊙ ∈_a` for a unique tight arrow `χ_R : x ⟶ P a`. -/
class HasPowers [IsEquipment D] : Prop where
  exists_power : ∀ a : D, ∃ (P : D) (mem : Loose P a), ∀ {x : D} (R : Loose x a),
    ∃! χ : x ⟶ P, LooseIso R (looseComp (companion χ) mem)

variable (D) in
/-- README 4.3: the category `D` has power objects: for every `a` an object `P` and a
subobject `mem` of `P ⨯ a` such that every subobject of `x ⨯ a` is the pullback of
`mem` along `χ × 𝟙` for a unique `χ : x ⟶ P`. -/
def HasPowerObjects [HasPullbacks D] : Prop :=
  ∀ a : D, ∃ (P : D) (mem : Subobject (P ⨯ a)), ∀ {x : D} (R : Subobject (x ⨯ a)),
    ∃! χ : x ⟶ P, (Subobject.pullback (prod.map χ (𝟙 a))).obj mem = R

/-- README 4.3: under a subobject comprehension scheme, `D` has powers if and only
if its tight category has power objects. -/
theorem hasPowers_iff_hasPowerObjects [IsDoubleCategoryOfRelations D]
    [HasSubobjectComprehension D] [HasPullbacks D] : HasPowers D ↔ HasPowerObjects D :=
  sorry

/-- README 4.3: powers and a subobject comprehension scheme give division. -/
theorem hasDivision_of_hasPowers [IsDoubleCategoryOfRelations D] [HasSubobjectComprehension D]
    [HasPowers D] : HasDivision D :=
  sorry

/-- README 4.3: powers and a subobject comprehension scheme give a subobject
classifier of the tight category. -/
theorem hasSubobjectClassifier_of_hasPowers [IsDoubleCategoryOfRelations D]
    [HasSubobjectComprehension D] [HasPowers D] : HasSubobjectClassifier D :=
  sorry

end TauCetiRoadmap.DoubleCategoriesOfRelations
