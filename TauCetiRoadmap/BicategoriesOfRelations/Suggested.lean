/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Bicategories of relations: target signatures

The definitive document is `README.md` beside this file; the declarations here are suggested
forms of some of its targets, and the README specifies all required results.

The file fixes the encoding of the README's Conventions:

* "locally posetal" is a Mathlib `Bicategory` whose hom-categories are thin
  (`IsLocallyThin`), with `r ≤ s` meaning `Nonempty (r ⟶ s)`;
* composition is in diagrammatic order, as in Mathlib;
* a map is a 1-cell with `Bicategory.IsLeftAdjoint`;
* the cartesian structure is data in the form of Carboni–Walters: a tensor with
  its structural equivalences, and on every object a diagonal and a terminal
  1-cell with chosen right adjoints.

`CartesianBicategory` is the whole structure of README 1.1: the tensor, the four structural
equivalences with their naturality, the pentagon, triangle and hexagon isomorphisms, the
comonoids with coassociativity, both counit laws and cocommutativity, the compatibility of the
diagonals with the tensor, and the two lax naturality cells. The local meet, the Frobenius law,
the cup and cap, the involution and the transpose are written out so that their orientation is
unambiguous. Every `sorry` is the proof of a theorem and is a roadmap target.

## Headline theorems

Stated here: local meets and the local top (`le_localMeet_iff`, `le_localTop`); compact closure
(`nonempty_zigzag_iso`); the involution (`conv_mono`, `nonempty_conv_conv_iso`,
`nonempty_conv_comp_iso`); the transpose (`nonempty_untranspose_transpose_iso`,
`nonempty_transpose_untranspose_iso`); the calculus of maps (`nonempty_conv_iso_rightAdjoint`,
`isLeftAdjoint_iff`, `le_of_le_of_isLeftAdjoint`); the modular law (`modular_law`); the
Beck–Chevalley equality of README 4.1 (`pullback_exists_eq_exists_pullback`); associativity of
composition of relations in a regular category (`InternalRel.comp_assoc`); and the classification of
the maps of `Rel(E)` as the graphs (`InternalRel.isMap_iff_exists_graph`).

Supporting statements, not headlines: `codiag_diag_le` (README 2.1), `diag_tensor_le`
(README 3.2), and `InternalRel.graph_id_comp`, `InternalRel.graph_comp` and
`InternalRel.graph_injective` (README 4.1 and 4.2). `nonempty_adjunction_iff` (README 0.2) is
proved here: it is a check that the scoped preorder and `IsLocallyThin` encode adjunctions as
pairs of inequalities, and it holds by unfolding Mathlib's `Bicategory.Adjunction`.

Not stated here, with the carrier each one lacks:

* "the tensor is the cartesian product on the category of maps" (README 1.3) needs the category
  of maps `Map(B)` of README 0.3, a quotient category that this file does not construct;
* "`Rel(E)` is a bicategory of relations" (README 4.3) needs the `Bicategory` and
  `CartesianBicategory` instances on `Rel(E)` of README 4.1 and 4.3, whose construction is
  itself the target;
* the characterisation theorem (README 5.2) needs both of the above and the biequivalences of
  locally thin bicategories of README 0.4.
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

/-- In a locally thin bicategory an adjunction is a pair of inequalities (0.2). This is a
check of the encoding, not a target: the triangle identities are equations between 2-cells,
which local thinness discharges. -/
theorem nonempty_adjunction_iff {B : Type u} [Bicategory.{w, v} B] [IsLocallyThin B]
    {a b : B} (f : a ⟶ b) (g : b ⟶ a) :
    Nonempty (Bicategory.Adjunction f g) ↔ 𝟙 a ≤ f ≫ g ∧ g ≫ f ≤ 𝟙 b :=
  ⟨fun ⟨h⟩ => ⟨⟨h.unit⟩, ⟨h.counit⟩⟩,
    fun ⟨⟨u⟩, ⟨c⟩⟩ => ⟨⟨u, c, Subsingleton.elim _ _, Subsingleton.elim _ _⟩⟩⟩

/-- A cartesian structure on a locally thin bicategory, in the form of
Carboni–Walters (Layer 1.1). Since `B` is locally thin, every field whose type is a 2-cell or
an isomorphism of 1-cells is a subsingleton, so these fields are laws. -/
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
  /-- Naturality of the left unitor in all 1-cells. -/
  leftUnitor_naturality : ∀ {X Y : B} (r : X ⟶ Y),
    tensorHom (𝟙 unit) r ≫ (leftUnitor Y).hom ≅ (leftUnitor X).hom ≫ r
  /-- Naturality of the right unitor in all 1-cells. -/
  rightUnitor_naturality : ∀ {X Y : B} (r : X ⟶ Y),
    tensorHom r (𝟙 unit) ≫ (rightUnitor Y).hom ≅ (rightUnitor X).hom ≫ r
  /-- The pentagon. -/
  pentagon : ∀ W X Y Z : B,
    tensorHom (associator W X Y).hom (𝟙 Z) ≫ (associator W (tensorObj X Y) Z).hom ≫
        tensorHom (𝟙 W) (associator X Y Z).hom ≅
      (associator (tensorObj W X) Y Z).hom ≫ (associator W X (tensorObj Y Z)).hom
  /-- The triangle. -/
  triangle : ∀ X Y : B,
    (associator X unit Y).hom ≫ tensorHom (𝟙 X) (leftUnitor Y).hom ≅
      tensorHom (rightUnitor X).hom (𝟙 Y)
  /-- The first hexagon. -/
  hexagon_forward : ∀ X Y Z : B,
    (associator X Y Z).hom ≫ (braiding X (tensorObj Y Z)).hom ≫ (associator Y Z X).hom ≅
      tensorHom (braiding X Y).hom (𝟙 Z) ≫ (associator Y X Z).hom ≫
        tensorHom (𝟙 Y) (braiding X Z).hom
  /-- The second hexagon. -/
  hexagon_reverse : ∀ X Y Z : B,
    (associator X Y Z).inv ≫ (braiding (tensorObj X Y) Z).hom ≫ (associator Z X Y).inv ≅
      tensorHom (𝟙 X) (braiding Y Z).hom ≫ (associator X Z Y).inv ≫
        tensorHom (braiding X Z).hom (𝟙 Y)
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
  /-- The left counit law `Δ ≫ (t ⊗ 𝟙) ≫ λ ≅ 𝟙`. -/
  diag_counit_left : ∀ X : B,
    diag X ≫ tensorHom (toUnit X) (𝟙 X) ≫ (leftUnitor X).hom ≅ 𝟙 X
  /-- The right counit law `Δ ≫ (𝟙 ⊗ t) ≫ ρ ≅ 𝟙`. -/
  diag_counit_right : ∀ X : B,
    diag X ≫ tensorHom (𝟙 X) (toUnit X) ≫ (rightUnitor X).hom ≅ 𝟙 X
  /-- Cocommutativity `Δ ≫ σ ≅ Δ`. -/
  diag_comm : ∀ X : B, diag X ≫ (braiding X X).hom ≅ diag X
  /-- The diagonal of a tensor: `Δ_{X ⊗ Y} ≅ (Δ_X ⊗ Δ_Y) ≫ m`, with `m` the middle-four
  interchange `α ≫ (𝟙 ⊗ (α⁻¹ ≫ (σ ⊗ 𝟙) ≫ α)) ≫ α⁻¹`. -/
  diag_tensor : ∀ X Y : B,
    diag (tensorObj X Y) ≅
      tensorHom (diag X) (diag Y) ≫ (associator X X (tensorObj Y Y)).hom ≫
        tensorHom (𝟙 X)
          ((associator X Y Y).inv ≫ tensorHom (braiding X Y).hom (𝟙 Y) ≫
            (associator Y X Y).hom) ≫
        (associator X Y (tensorObj X Y)).inv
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
def IsDiscreteObject (X : B) : Prop :=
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
  isDiscreteObject : ∀ X : B, IsDiscreteObject X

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
theorem nonempty_zigzag_iso (X : B) :
    Nonempty ((leftUnitor X).inv ≫ tensorHom (cup X) (𝟙 X) ≫ (associator X X X).hom ≫
      tensorHom (𝟙 X) (cap X) ≫ (rightUnitor X).hom ≅ 𝟙 X) :=
  sorry

/-- The involution is involutive (Layer 2.4). -/
theorem nonempty_conv_conv_iso {X Y : B} (r : X ⟶ Y) : Nonempty (conv (conv r) ≅ r) :=
  sorry

/-- The involution reverses composition (Layer 2.4). -/
theorem nonempty_conv_comp_iso {X Y Z : B} (r : X ⟶ Y) (s : Y ⟶ Z) :
    Nonempty (conv (r ≫ s) ≅ conv s ≫ conv r) :=
  sorry

/-- The involution is monotone (Layer 2.4). -/
theorem conv_mono {X Y : B} {r s : X ⟶ Y} (h : r ≤ s) : conv r ≤ conv s :=
  sorry

/-- `untranspose` is a left inverse of transposition (Layer 2.5). -/
theorem nonempty_untranspose_transpose_iso {X Y : B} (r : X ⟶ Y) :
    Nonempty (untranspose (transpose r) ≅ r) :=
  sorry

/-- `untranspose` is a right inverse of transposition (Layer 2.5). -/
theorem nonempty_transpose_untranspose_iso {X Y : B} (s : tensorObj X Y ⟶ (unit : B)) :
    Nonempty (transpose (untranspose s) ≅ s) :=
  sorry

/-- For a map `f`, the involution computes the right adjoint (Layer 3.1). -/
theorem nonempty_conv_iso_rightAdjoint {X Y : B} (f : X ⟶ Y) [Bicategory.IsLeftAdjoint f] :
    Nonempty (conv f ≅ Bicategory.rightAdjoint f) :=
  sorry

/-- In a bicategory of relations a 1-cell is a map exactly when both lax comonoid
cells are invertible (Layer 3.1). -/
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

/-- The Beck–Chevalley equality for direct images along a pullback square in a
regular category (Layer 4.1). -/
theorem pullback_exists_eq_exists_pullback {P X Y Z : E} {f' : P ⟶ X} {g' : P ⟶ Y}
    {f : X ⟶ Z} {g : Y ⟶ Z} (h : IsPullback f' g' f g) (a : Subobject X) :
    (Subobject.pullback g).obj ((Subobject.exists f).obj a) =
      (Subobject.exists g').obj ((Subobject.pullback f').obj a) :=
  sorry

/-- A relation from `X` to `Y` in a regular category: a subobject of `X ⨯ Y`
(Layer 4.1). -/
abbrev InternalRel (X Y : E) : Type max u v :=
  Subobject (X ⨯ Y)

/-- The graph of a morphism (Layer 4.2). -/
noncomputable def InternalRel.graph {X Y : E} (f : X ⟶ Y) : InternalRel X Y :=
  haveI : Mono (prod.lift (𝟙 X) f) := mono_of_mono_fac (prod.lift_fst (𝟙 X) f)
  Subobject.mk (prod.lift (𝟙 X) f)

/-- Composition of relations in diagrammatic order: pull both relations back to
`X ⨯ (Y ⨯ Z)`, intersect, and take the image in `X ⨯ Z` (Layer 4.1). -/
noncomputable def InternalRel.comp {X Y Z : E} (r : InternalRel X Y) (s : InternalRel Y Z) :
    InternalRel X Z :=
  (Subobject.exists (prod.map (𝟙 X) (prod.snd : Y ⨯ Z ⟶ Z))).obj
    ((Subobject.pullback
        (prod.lift (prod.fst : X ⨯ (Y ⨯ Z) ⟶ X) (prod.snd ≫ prod.fst))).obj r ⊓
      (Subobject.pullback (prod.snd : X ⨯ (Y ⨯ Z) ⟶ Y ⨯ Z)).obj s)

/-- Composition of relations is associative; this uses regularity (Layer 4.1). -/
theorem InternalRel.comp_assoc {W X Y Z : E} (r : InternalRel W X) (s : InternalRel X Y)
    (t : InternalRel Y Z) :
    (r.comp s).comp t = r.comp (s.comp t) :=
  sorry

/-- The graph of the identity is a left unit (Layer 4.1). -/
theorem InternalRel.graph_id_comp {X Y : E} (r : InternalRel X Y) :
    (InternalRel.graph (𝟙 X)).comp r = r :=
  sorry

/-- Graphs compose (Layer 4.2). -/
theorem InternalRel.graph_comp {X Y Z : E} (f : X ⟶ Y) (g : Y ⟶ Z) :
    InternalRel.graph (f ≫ g) = (InternalRel.graph f).comp (InternalRel.graph g) :=
  sorry

/-- The graph construction is injective (Layer 4.2). -/
theorem InternalRel.graph_injective {X Y : E} :
    Function.Injective (InternalRel.graph : (X ⟶ Y) → _) :=
  sorry

/-- The maps of `Rel(E)` are exactly the graphs: a relation has a right adjoint
if and only if it is the graph of a morphism (Layer 4.2). -/
theorem InternalRel.isMap_iff_exists_graph {X Y : E} (r : InternalRel X Y) :
    (∃ s : InternalRel Y X,
        InternalRel.graph (𝟙 X) ≤ r.comp s ∧ s.comp r ≤ InternalRel.graph (𝟙 Y)) ↔
      ∃ f : X ⟶ Y, r = InternalRel.graph f :=
  sorry

end RelOfRegular

end TauCetiRoadmap.BicategoriesOfRelations
