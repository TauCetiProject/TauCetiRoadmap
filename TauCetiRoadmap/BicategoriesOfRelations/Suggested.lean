/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Bicategories of relations: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md` beside it; these are suggested forms only, and the markdown specifies
all required results.

The prototype fixes the encoding pinned in the README's Conventions:

* "locally posetal" is a Mathlib `Bicategory` whose hom-categories are thin
  (`IsLocallyThin`), with `r ≤ s` meaning `Nonempty (r ⟶ s)`;
* composition is in diagrammatic order, as in Mathlib;
* a map is a 1-cell with `Bicategory.IsLeftAdjoint`;
* the cartesian structure is data in the form of Carboni–Walters: a tensor with
  its structural equivalences, and on every object a diagonal and a terminal
  1-cell with chosen right adjoints.

`CartesianBicategory` below lists the tensor, the comonoid data and the lax
naturality cells. The README (Layer 1.1) also requires the pentagon, triangle,
hexagon and unit-naturality isomorphisms, the counit and cocommutativity
isomorphisms and the compatibility of the diagonals with the tensor; they are
not repeated in this prototype. The local meet, the
Frobenius law, the cup and cap, the involution and the transpose are written out
so that their orientation is unambiguous. The `sorry`s are roadmap targets.
-/

universe w v u

namespace TauCetiRoadmap.BicategoriesOfRelations

open CategoryTheory Bicategory

/-- A bicategory is locally thin when any two parallel 1-cells have at most one
2-cell between them. -/
class IsLocallyThin (B : Type u) [Bicategory.{w, v} B] : Prop where
  subsingleton_hom₂ : ∀ {a b : B} (r s : a ⟶ b), Subsingleton (r ⟶ s)

attribute [instance] IsLocallyThin.subsingleton_hom₂

/-- The preorder on parallel 1-cells: `r ≤ s` when there is a 2-cell `r ⟶ s`. -/
scoped instance homPreorder {B : Type u} [Bicategory.{w, v} B] {a b : B} :
    Preorder (a ⟶ b) where
  le r s := Nonempty (r ⟶ s)
  le_refl r := ⟨𝟙 r⟩
  le_trans _ _ _ := fun ⟨α⟩ ⟨β⟩ => ⟨α ≫ β⟩

/-- In a locally thin bicategory an adjunction is a pair of inequalities (0.2). -/
theorem nonempty_adjunction_iff {B : Type u} [Bicategory.{w, v} B] [IsLocallyThin B]
    {a b : B} (f : a ⟶ b) (g : b ⟶ a) :
    Nonempty (Bicategory.Adjunction f g) ↔ 𝟙 a ≤ f ≫ g ∧ g ≫ f ≤ 𝟙 b :=
  sorry

/-- A cartesian structure on a locally thin bicategory, in the form of
Carboni–Walters (Layer 1.1). Selected fields; see the module docstring. -/
class CartesianBicategory (B : Type u) [Bicategory.{w, v} B] [IsLocallyThin B] where
  /-- The tensor on objects. -/
  tensorObj : B → B → B
  /-- The tensor on 1-cells. -/
  tensorHom : ∀ {X₁ Y₁ X₂ Y₂ : B}, (X₁ ⟶ Y₁) → (X₂ ⟶ Y₂) →
    (tensorObj X₁ X₂ ⟶ tensorObj Y₁ Y₂)
  /-- The tensor is monotone in both variables. -/
  tensorHom₂ : ∀ {X₁ Y₁ X₂ Y₂ : B} {r r' : X₁ ⟶ Y₁} {s s' : X₂ ⟶ Y₂},
    (r ⟶ r') → (s ⟶ s') → (tensorHom r s ⟶ tensorHom r' s')
  /-- The tensor preserves identities up to isomorphism. -/
  tensorId : ∀ X Y : B, tensorHom (𝟙 X) (𝟙 Y) ≅ 𝟙 (tensorObj X Y)
  /-- The tensor preserves composition up to isomorphism. -/
  tensorComp : ∀ {X₁ Y₁ Z₁ X₂ Y₂ Z₂ : B} (r : X₁ ⟶ Y₁) (r' : Y₁ ⟶ Z₁)
    (s : X₂ ⟶ Y₂) (s' : Y₂ ⟶ Z₂),
    tensorHom (r ≫ r') (s ≫ s') ≅ tensorHom r s ≫ tensorHom r' s'
  /-- The unit object. -/
  unit : B
  /-- The associator, an equivalence in `B`. -/
  associator : ∀ X Y Z : B,
    Bicategory.Equivalence (tensorObj (tensorObj X Y) Z) (tensorObj X (tensorObj Y Z))
  /-- The left unitor. -/
  leftUnitor : ∀ X : B, Bicategory.Equivalence (tensorObj unit X) X
  /-- The right unitor. -/
  rightUnitor : ∀ X : B, Bicategory.Equivalence (tensorObj X unit) X
  /-- The symmetry. -/
  braiding : ∀ X Y : B, Bicategory.Equivalence (tensorObj X Y) (tensorObj Y X)
  /-- Naturality of the associator in all 1-cells. -/
  associator_naturality : ∀ {X X' Y Y' Z Z' : B} (r : X ⟶ X') (s : Y ⟶ Y') (t : Z ⟶ Z'),
    tensorHom (tensorHom r s) t ≫ (associator X' Y' Z').hom ≅
      (associator X Y Z).hom ≫ tensorHom r (tensorHom s t)
  /-- Naturality of the symmetry in all 1-cells. -/
  braiding_naturality : ∀ {X X' Y Y' : B} (r : X ⟶ X') (s : Y ⟶ Y'),
    tensorHom r s ≫ (braiding X' Y').hom ≅ (braiding X Y).hom ≫ tensorHom s r
  /-- The symmetry is an involution. -/
  braiding_braiding : ∀ X Y : B, (braiding X Y).hom ≫ (braiding Y X).hom ≅ 𝟙 _
  /-- The diagonal `Δ_X : X ⟶ X ⊗ X`. -/
  diag : ∀ X : B, X ⟶ tensorObj X X
  /-- Its right adjoint `Δ_X^* : X ⊗ X ⟶ X`. -/
  codiag : ∀ X : B, tensorObj X X ⟶ X
  /-- `Δ_X ⊣ Δ_X^*`. -/
  diagAdj : ∀ X : B, Bicategory.Adjunction (diag X) (codiag X)
  /-- The terminal 1-cell `t_X : X ⟶ I`. -/
  toUnit : ∀ X : B, X ⟶ unit
  /-- Its right adjoint `t_X^* : I ⟶ X`. -/
  fromUnit : ∀ X : B, unit ⟶ X
  /-- `t_X ⊣ t_X^*`. -/
  toUnitAdj : ∀ X : B, Bicategory.Adjunction (toUnit X) (fromUnit X)
  /-- Coassociativity of the diagonal. -/
  diag_coassoc : ∀ X : B,
    diag X ≫ tensorHom (diag X) (𝟙 X) ≫ (associator X X X).hom ≅
      diag X ≫ tensorHom (𝟙 X) (diag X)
  /-- Every 1-cell is a lax comonoid homomorphism for the diagonals. -/
  diag_lax : ∀ {X Y : B} (r : X ⟶ Y), r ≫ diag Y ⟶ diag X ≫ tensorHom r r
  /-- Every 1-cell is a lax comonoid homomorphism for the terminal 1-cells. -/
  toUnit_lax : ∀ {X Y : B} (r : X ⟶ Y), r ≫ toUnit Y ⟶ toUnit X

section Cartesian

variable {B : Type u} [Bicategory.{w, v} B] [IsLocallyThin B] [CartesianBicategory B]

open CartesianBicategory

/-- The local meet `r ∧ s = Δ_X ≫ (r ⊗ s) ≫ Δ_Y^*` (Layer 1.2). -/
def localMeet {X Y : B} (r s : X ⟶ Y) : X ⟶ Y :=
  diag X ≫ tensorHom r s ≫ codiag Y

/-- The local top `⊤ = t_X ≫ t_Y^*` (Layer 1.2). -/
def localTop (X Y : B) : X ⟶ Y :=
  toUnit X ≫ fromUnit Y

/-- `localMeet r s` is the greatest lower bound of `r` and `s`. -/
theorem le_localMeet_iff {X Y : B} (r s u : X ⟶ Y) :
    u ≤ localMeet r s ↔ u ≤ r ∧ u ≤ s :=
  sorry

/-- `localTop X Y` is the greatest 1-cell `X ⟶ Y`. -/
theorem le_localTop {X Y : B} (r : X ⟶ Y) : r ≤ localTop X Y :=
  sorry

/-- The Frobenius law at `X` (Layer 2.1): `Δ^* ≫ Δ ≅ (Δ ⊗ 1) ≫ α ≫ (1 ⊗ Δ^*)`. -/
def IsDiscrete (X : B) : Prop :=
  Nonempty (codiag X ≫ diag X ≅
    tensorHom (diag X) (𝟙 X) ≫ (associator X X X).hom ≫ tensorHom (𝟙 X) (codiag X))

/-- One half of the Frobenius law holds at every object of a cartesian
bicategory (Layer 2.1). -/
theorem codiag_diag_le (X : B) :
    codiag X ≫ diag X ≤
      tensorHom (diag X) (𝟙 X) ≫ (associator X X X).hom ≫ tensorHom (𝟙 X) (codiag X) :=
  sorry

variable (B) in
/-- A bicategory of relations: a cartesian bicategory in which every object is
discrete (Layer 2.2). -/
class IsBicategoryOfRelations : Prop where
  isDiscrete : ∀ X : B, IsDiscrete X

/-- The unit of the self-duality of `X`: `η_X = t_X^* ≫ Δ_X` (Layer 2.3). -/
def cup (X : B) : (unit : B) ⟶ tensorObj X X :=
  fromUnit X ≫ diag X

/-- The counit of the self-duality of `X`: `ε_X = Δ_X^* ≫ t_X` (Layer 2.3). -/
def cap (X : B) : tensorObj X X ⟶ (unit : B) :=
  codiag X ≫ toUnit X

/-- The involution `r ↦ r°` (Layer 2.4). -/
def conv {X Y : B} (r : X ⟶ Y) : Y ⟶ X :=
  (leftUnitor Y).inv ≫ tensorHom (cup X) (𝟙 Y) ≫ tensorHom (tensorHom (𝟙 X) r) (𝟙 Y) ≫
    (associator X Y Y).hom ≫ tensorHom (𝟙 X) (cap Y) ≫ (rightUnitor X).hom

/-- The transpose `B(X, Y) → B(X ⊗ Y, I)` (Layer 2.5). -/
def transpose {X Y : B} (r : X ⟶ Y) : tensorObj X Y ⟶ (unit : B) :=
  tensorHom r (𝟙 Y) ≫ cap Y

/-- The inverse transpose `B(X ⊗ Y, I) → B(X, Y)` (Layer 2.5). -/
def untranspose {X Y : B} (s : tensorObj X Y ⟶ (unit : B)) : X ⟶ Y :=
  (rightUnitor X).inv ≫ tensorHom (𝟙 X) (cup Y) ≫ (associator X Y Y).inv ≫
    tensorHom s (𝟙 Y) ≫ (leftUnitor Y).hom

section Relations

variable [IsBicategoryOfRelations B]

/-- The zigzag law for the self-duality (Layer 2.3). -/
theorem cup_cap_zigzag (X : B) :
    Nonempty ((leftUnitor X).inv ≫ tensorHom (cup X) (𝟙 X) ≫ (associator X X X).hom ≫
      tensorHom (𝟙 X) (cap X) ≫ (rightUnitor X).hom ≅ 𝟙 X) :=
  sorry

/-- The involution is involutive (Layer 2.4). -/
theorem conv_conv {X Y : B} (r : X ⟶ Y) : Nonempty (conv (conv r) ≅ r) :=
  sorry

/-- The involution reverses composition (Layer 2.4). -/
theorem conv_comp {X Y Z : B} (r : X ⟶ Y) (s : Y ⟶ Z) :
    Nonempty (conv (r ≫ s) ≅ conv s ≫ conv r) :=
  sorry

/-- The involution is monotone (Layer 2.4). -/
theorem conv_mono {X Y : B} {r s : X ⟶ Y} (h : r ≤ s) : conv r ≤ conv s :=
  sorry

/-- Transposition is inverse to `untranspose` (Layer 2.5). -/
theorem untranspose_transpose {X Y : B} (r : X ⟶ Y) :
    Nonempty (untranspose (transpose r) ≅ r) :=
  sorry

/-- For a map `f`, the involution computes the right adjoint (Layer 3.1). -/
theorem conv_iso_rightAdjoint {X Y : B} (f : X ⟶ Y) [Bicategory.IsLeftAdjoint f] :
    Nonempty (conv f ≅ Bicategory.rightAdjoint f) :=
  sorry

/-- A 1-cell is a map exactly when both lax comonoid cells are invertible
in a bicategory
of relations (Layer 3.1). -/
theorem isLeftAdjoint_iff {X Y : B} (f : X ⟶ Y) :
    Bicategory.IsLeftAdjoint f ↔
      diag X ≫ tensorHom f f ≤ f ≫ diag Y ∧ toUnit X ≤ f ≫ toUnit Y :=
  sorry

/-- Comparable maps are isomorphic (Layer 3.1). -/
theorem le_of_le_of_isLeftAdjoint {X Y : B} (f g : X ⟶ Y) [Bicategory.IsLeftAdjoint f]
    [Bicategory.IsLeftAdjoint g] (h : f ≤ g) : g ≤ f :=
  sorry

/-- The sliding inequality `Δ_X ≫ (r ⊗ 1) ≤ r ≫ Δ_Y ≫ (1 ⊗ r°)` (Layer 3.2). -/
theorem diag_tensor_le {X Y : B} (r : X ⟶ Y) :
    diag X ≫ tensorHom r (𝟙 X) ≤ r ≫ diag Y ≫ tensorHom (𝟙 Y) (conv r) :=
  sorry

/-- The modular law `(r ≫ s) ∧ t ≤ (r ∧ (t ≫ s°)) ≫ s` (Layer 3.2). -/
theorem modular_law {X Y Z : B} (r : X ⟶ Y) (s : Y ⟶ Z) (t : X ⟶ Z) :
    localMeet (r ≫ s) t ≤ localMeet r (t ≫ conv s) ≫ s :=
  sorry

end Relations

end Cartesian

section RelOfRegular

open Limits

variable {E : Type u} [Category.{v} E] [Regular E]

/-- A relation from `X` to `Y` in a regular category: a subobject of `X ⨯ Y`
(Layer 4.1). -/
abbrev RelHom (X Y : E) : Type max u v :=
  Subobject (X ⨯ Y)

/-- The graph of a morphism (Layer 4.2). -/
noncomputable def RelHom.graph {X Y : E} (f : X ⟶ Y) : RelHom X Y :=
  haveI : Mono (prod.lift (𝟙 X) f) := mono_of_mono_fac (prod.lift_fst (𝟙 X) f)
  Subobject.mk (prod.lift (𝟙 X) f)

/-- Composition of relations in diagrammatic order: pull both relations back to
`X ⨯ (Y ⨯ Z)`, intersect, and take the image in `X ⨯ Z` (Layer 4.1). -/
noncomputable def RelHom.comp {X Y Z : E} (r : RelHom X Y) (s : RelHom Y Z) : RelHom X Z :=
  (Subobject.exists (prod.map (𝟙 X) (prod.snd : Y ⨯ Z ⟶ Z))).obj
    ((Subobject.pullback
        (prod.lift (prod.fst : X ⨯ (Y ⨯ Z) ⟶ X) (prod.snd ≫ prod.fst))).obj r ⊓
      (Subobject.pullback (prod.snd : X ⨯ (Y ⨯ Z) ⟶ Y ⨯ Z)).obj s)

/-- Composition of relations is associative; this uses regularity (Layer 4.1). -/
theorem RelHom.comp_assoc {W X Y Z : E} (r : RelHom W X) (s : RelHom X Y) (t : RelHom Y Z) :
    (r.comp s).comp t = r.comp (s.comp t) :=
  sorry

/-- The graph of the identity is a left unit (Layer 4.1). -/
theorem RelHom.graph_id_comp {X Y : E} (r : RelHom X Y) :
    (RelHom.graph (𝟙 X)).comp r = r :=
  sorry

/-- Graphs compose (Layer 4.2). -/
theorem RelHom.graph_comp {X Y Z : E} (f : X ⟶ Y) (g : Y ⟶ Z) :
    RelHom.graph (f ≫ g) = (RelHom.graph f).comp (RelHom.graph g) :=
  sorry

/-- The graph construction is injective (Layer 4.2). -/
theorem RelHom.graph_injective {X Y : E} : Function.Injective (RelHom.graph : (X ⟶ Y) → _) :=
  sorry

end RelOfRegular

/-- For `E = Type u`, relations are subsets of the product (Layer 4.4). -/
noncomputable example (X Y : Type u) : Subobject (X × Y) ≃o Set (X × Y) :=
  Types.subobjectEquivSet (X × Y)

end TauCetiRoadmap.BicategoriesOfRelations
