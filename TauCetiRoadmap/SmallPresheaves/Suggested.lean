module

public import Mathlib.CategoryTheory.Yoneda
public import Mathlib.CategoryTheory.Limits.FunctorCategory.Basic
public import Mathlib.CategoryTheory.PUnit
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import Mathlib.CategoryTheory.Whiskering
public import Mathlib.CategoryTheory.EssentiallySmall
public import Mathlib.CategoryTheory.Limits.Types.Colimits
public import Mathlib.CategoryTheory.ObjectProperty.ColimitsOfShape
public import Mathlib.CategoryTheory.Limits.FullSubcategory
public import Mathlib.CategoryTheory.Limits.Presheaf
public import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory

/-!
# Small copresheaves and admissible restriction

The accompanying README is the normative mathematical specification. This file gives suggested
Lean interfaces and proofs for small presentations and admissible precomposition.

The object universes of the bases are independent of the common hom and value universe `w`.
The indexing categories for small colimits have both object and hom types in `Type w`.
-/

@[expose] public section

/-! ## Small copresheaf presentations and restriction -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe u w
variable {X : Type u} [Category.{w} X]

/-- A small diagram of corepresentables with a colimiting cocone having point F. -/
structure SmallCopresheafPresentation (F : X ⥤ Type w) where
  J : Type w
  [category : SmallCategory J]
  diagram : J ⥤ Xᵒᵖ
  legs : diagram ⋙ coyoneda ⟶ (Functor.const J).obj F
  isColimit : IsColimit (Cocone.mk F legs)

attribute [instance] SmallCopresheafPresentation.category

namespace SmallCopresheafPresentation

/-- The specified cocone of the small presentation. -/
def cocone {F : X ⥤ Type w} (P : SmallCopresheafPresentation F) :
    Cocone (P.diagram ⋙ coyoneda) := ⟨F, P.legs⟩

/-- The presentation cocone satisfies its actual universal property. -/
def coconeIsColimit {F : X ⥤ Type w} (P : SmallCopresheafPresentation F) :
    IsColimit P.cocone := P.isColimit

set_option backward.defeqAttrib.useBackward true in
/-- A corepresentable is the colimit of a one-object diagram. -/
def corepresentable (x : X) : SmallCopresheafPresentation (coyoneda.obj (op x)) where
  J := Discrete PUnit.{w + 1}
  diagram := Functor.fromPUnit (op x)
  legs := { app := fun _ ↦ 𝟙 _ }
  isColimit :=
    { desc := fun s ↦ s.ι.app ⟨PUnit.unit⟩
      uniq := fun _ _ h ↦ h ⟨PUnit.unit⟩ }

/-- Transport a presentation along an isomorphism of copresheaves. -/
def ofIso {F G : X ⥤ Type w} (P : SmallCopresheafPresentation F) (e : F ≅ G) :
    SmallCopresheafPresentation G where
  J := P.J
  diagram := P.diagram
  legs := P.legs ≫ (Functor.const P.J).map e.hom
  isColimit := IsColimit.ofIsoColimit P.isColimit (Cocone.ext e)

end SmallCopresheafPresentation

/-- A small copresheaf is a small colimit of corepresentables, without chosen presentation data. -/
def IsSmallCopresheaf (F : X ⥤ Type w) : Prop := Nonempty (SmallCopresheafPresentation F)

/-- Corepresentables are small copresheaves even when the base has a large object type. -/
theorem isSmallCopresheaf_corepresentable (x : X) : IsSmallCopresheaf (coyoneda.obj (op x)) :=
  ⟨SmallCopresheafPresentation.corepresentable x⟩

/-- Smallness is invariant under isomorphism of copresheaves. -/
theorem isSmallCopresheaf_iff_of_iso {F G : X ⥤ Type w} (e : F ≅ G) :
    IsSmallCopresheaf F ↔ IsSmallCopresheaf G :=
  ⟨fun ⟨P⟩ ↦ ⟨P.ofIso e⟩, fun ⟨P⟩ ↦ ⟨P.ofIso e.symm⟩⟩

/-- P(X) is the full subcategory of small copresheaves, with no smallness assumption on X. -/
abbrev SmallCopresheaves (X : Type u) [Category.{w} X] :=
  ObjectProperty.FullSubcategory (IsSmallCopresheaf : ObjectProperty (X ⥤ Type w))

/-- The fully faithful inclusion retains the actual underlying copresheaf. -/
abbrev smallCopresheavesInclusion (X : Type u) [Category.{w} X] :
    SmallCopresheaves X ⥤ (X ⥤ Type w) :=
  ObjectProperty.ι (IsSmallCopresheaf : ObjectProperty (X ⥤ Type w))

universe v z
variable {Y : Type v} [Category.{w} Y] {Z : Type z} [Category.{w} Z]

/-- A functor is admissible if precomposition preserves smallness of all copresheaves. -/
def PAdmissible (f : X ⥤ Y) : Prop :=
  ∀ F : Y ⥤ Type w, IsSmallCopresheaf F → IsSmallCopresheaf (f ⋙ F)

/-- Identity restriction is admissible. -/
theorem pAdmissible_id : PAdmissible (𝟭 X) := fun F hF ↦
  (isSmallCopresheaf_iff_of_iso (Functor.leftUnitor F)).mpr hF

/-- Admissibility is closed under composition. -/
theorem PAdmissible.comp {f : X ⥤ Y} {g : Y ⥤ Z} (hf : PAdmissible f)
    (hg : PAdmissible g) : PAdmissible (f ⋙ g) := fun F hF ↦ hf (g ⋙ F) (hg F hF)

/-- Restriction along an admissible base functor, with its induced action on natural transformations. -/
def smallCopresheafRestriction (f : X ⥤ Y) (hf : PAdmissible f) :
    SmallCopresheaves Y ⥤ SmallCopresheaves X where
  obj F := ⟨f ⋙ F.obj, hf F.obj F.property⟩
  map t := ObjectProperty.homMk (Functor.whiskerLeft f t.hom)
  map_id F := by
    apply ObjectProperty.hom_ext
    rfl
  map_comp t s := by
    apply ObjectProperty.hom_ext
    rfl

end TauCetiRoadmap.SmallPresheaves

/-! ## Local smallness -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits

universe u w
variable {X : Type u} [Category.{w} X]

namespace SmallCopresheafPresentation

/-- A transformation out of F is recorded by its values on the small presentation's generators. -/
def transformationValues {F G : X ⥤ Type w} (P : SmallCopresheafPresentation F) (t : F ⟶ G) :
    (j : P.J) → G.obj (P.diagram.obj j).unop :=
  fun j ↦ coyonedaEquiv (P.legs.app j ≫ t)

/-- The colimit property and the covariant Yoneda lemma make these values determining. -/
theorem transformationValues_injective {F G : X ⥤ Type w}
    (P : SmallCopresheafPresentation F) : Function.Injective (P.transformationValues (G := G)) := by
  intro t s h
  apply P.isColimit.hom_ext
  intro j
  apply coyonedaEquiv.injective
  exact congrFun h j

end SmallCopresheafPresentation

/-- Natural transformations out of a small copresheaf form a small set, even on a large base. -/
theorem small_natTrans_of_smallCopresheaf {F : X ⥤ Type w} (hF : IsSmallCopresheaf F)
    (G : X ⥤ Type w) : Small.{w} (F ⟶ G) := by
  obtain ⟨P⟩ := hF
  exact small_of_injective (P.transformationValues_injective (G := G))

/-- The category of small copresheaves has small hom sets; its object type may still be large. -/
instance smallCopresheaves_locallySmall : LocallySmall.{w} (SmallCopresheaves X) where
  hom_small F G := by
    have : Small.{w} (F.obj ⟶ G.obj) :=
      small_natTrans_of_smallCopresheaf F.property G.obj
    exact small_of_injective (f := fun t : F ⟶ G ↦ t.hom)
      (fun _ _ h ↦ ObjectProperty.hom_ext _ h)

end TauCetiRoadmap.SmallPresheaves

/-! ## Closure under arbitrary small colimits -/

namespace TauCetiRoadmap.SmallPresheaves.SmallCopresheafPresentation

open CategoryTheory CategoryTheory.Limits CategoryTheory.ConcreteCategory Opposite

universe u w
variable {X : Type u} [Category.{w} X]
variable {J : Type w} [SmallCategory J] {D : J ⥤ (X ⥤ Type w)}

/-- The small object type containing all generators of all presentations. -/
def Total (P : ∀ j, SmallCopresheafPresentation (D.obj j)) : Type w := Σ j, (P j).J

/-- A constructor retaining the total-category type for category-instance inference. -/
abbrev Total.mk (P : ∀ j, SmallCopresheafPresentation (D.obj j)) (j : J) (i : (P j).J) :
    Total P := ⟨j, i⟩

/-- The representing object of a total generator. -/
def Total.representingObject {P : ∀ j, SmallCopresheafPresentation (D.obj j)} (k : Total P) :
    Xᵒᵖ := (P k.1).diagram.obj k.2

/-- A base arrow together with a compatible arrow between the corepresentables. -/
@[ext]
structure Total.Hom {P : ∀ j, SmallCopresheafPresentation (D.obj j)} (k l : Total P) where
  base : k.1 ⟶ l.1
  repr : k.representingObject ⟶ l.representingObject
  comm : (P k.1).legs.app k.2 ≫ D.map base = coyoneda.map repr ≫ (P l.1).legs.app l.2

/-- Composition of compatible presentation arrows. -/
def Total.Hom.comp {P : ∀ j, SmallCopresheafPresentation (D.obj j)} {k l m : Total P}
    (f : Total.Hom k l) (g : Total.Hom l m) : Total.Hom k m where
  base := f.base ≫ g.base
  repr := f.repr ≫ g.repr
  comm := by
    erw [D.map_comp, coyoneda.map_comp, ← Category.assoc, f.comm, Category.assoc,
      g.comm, ← Category.assoc]

instance totalCategory (P : ∀ j, SmallCopresheafPresentation (D.obj j)) :
    SmallCategory (Total P) where
  Hom := Total.Hom
  id k :=
    { base := 𝟙 k.1
      repr := 𝟙 k.representingObject
      comm := by
        erw [D.map_id, coyoneda.map_id]
        rfl }
  comp := Total.Hom.comp
  id_comp f := Total.Hom.ext (Category.id_comp _) (Category.id_comp _)
  comp_id f := Total.Hom.ext (Category.comp_id _) (Category.comp_id _)
  assoc f g h := Total.Hom.ext (Category.assoc _ _ _) (Category.assoc _ _ _)

/-- The small diagram of all representing objects. -/
def totalDiagram (P : ∀ j, SmallCopresheafPresentation (D.obj j)) : Total P ⥤ Xᵒᵖ where
  obj := Total.representingObject
  map f := f.repr
  map_id _ := rfl
  map_comp _ _ := rfl

/-- A corepresentable map into a presented copresheaf factors through a generator. -/
theorem factors_through_generator {F : X ⥤ Type w} (P : SmallCopresheafPresentation F)
    (x : X) (t : coyoneda.obj (op x) ⟶ F) :
    ∃ (i : P.J) (f : op x ⟶ P.diagram.obj i), t = coyoneda.map f ≫ P.legs.app i := by
  let ev := (evaluation X (Type w)).obj x
  have h := isColimitOfPreserves ev P.isColimit
  obtain ⟨i, y, hy⟩ := Types.jointly_surjective_of_isColimit h (coyonedaEquiv t)
  refine ⟨i, y.op, ?_⟩
  apply coyonedaEquiv.injective
  rw [coyonedaEquiv_comp, coyonedaEquiv_coyoneda_map]
  exact hy.symm

/-- Every base arrow can be lifted out of any total generator. -/
theorem total_exists_lift (P : ∀ j, SmallCopresheafPresentation (D.obj j))
    {j j' : J} (i : (P j).J) (f : j ⟶ j') :
    ∃ (i' : (P j').J) (g : Total.mk P j i ⟶ Total.mk P j' i'), g.base = f := by
  obtain ⟨i', repr, hrepr⟩ := factors_through_generator (P j')
    ((P j).diagram.obj i).unop ((P j).legs.app i ≫ D.map f)
  exact ⟨i', ⟨f, repr, hrepr⟩, rfl⟩

/-- Each individual presentation sits in the total diagram. -/
def Total.inclusion (P : ∀ j, SmallCopresheafPresentation (D.obj j)) (j : J) :
    (P j).J ⥤ Total P where
  obj i := Total.mk P j i
  map f :=
    { base := 𝟙 j
      repr := (P j).diagram.map f
      comm := by
        erw [D.map_id]
        exact ((P j).legs.naturality f).symm }
  map_id i := Total.Hom.ext rfl ((P j).diagram.map_id i)
  map_comp f g := Total.Hom.ext (Category.id_comp _).symm ((P j).diagram.map_comp f g)

set_option backward.isDefEq.respectTransparency false in
/-- Restrict a cocone over the total diagram to one of the individual presentations. -/
def innerCocone (P : ∀ j, SmallCopresheafPresentation (D.obj j))
    (s : Cocone (totalDiagram P ⋙ coyoneda)) (j : J) :
    Cocone ((P j).diagram ⋙ coyoneda) where
  pt := s.pt
  ι :=
    { app i := s.ι.app (Total.mk P j i)
      naturality {_i _i'} f := s.ι.naturality ((Total.inclusion P j).map f) }

set_option backward.isDefEq.respectTransparency false in
/-- The universal maps from the individual presentations form a cocone over the outer diagram. -/
def outerCocone (P : ∀ j, SmallCopresheafPresentation (D.obj j))
    (s : Cocone (totalDiagram P ⋙ coyoneda)) : Cocone D where
  pt := s.pt
  ι :=
    { app j := (P j).isColimit.desc (innerCocone P s j)
      naturality {j j'} f := by
        apply (P j).isColimit.hom_ext
        intro i
        obtain ⟨i', g, hg⟩ := total_exists_lift P i f
        have hnat := s.ι.naturality g
        dsimp only [Functor.const_obj_map] at hnat ⊢
        erw [Category.comp_id] at hnat ⊢
        erw [← Category.assoc, ← hg, g.comm, Category.assoc,
          (P j').isColimit.fac, (P j).isColimit.fac]
        exact hnat }

set_option backward.isDefEq.respectTransparency false in
/-- The composite cocone maps every corepresentable generator into the outer cocone point. -/
def compositeLegs (P : ∀ j, SmallCopresheafPresentation (D.obj j)) (c : Cocone D) :
    totalDiagram P ⋙ coyoneda ⟶ (Functor.const (Total P)).obj c.pt where
  app k := (P k.1).legs.app k.2 ≫ c.ι.app k.1
  naturality {k l} f := by
    change coyoneda.map f.repr ≫ ((P l.1).legs.app l.2 ≫ c.ι.app l.1) =
      ((P k.1).legs.app k.2 ≫ c.ι.app k.1) ≫ 𝟙 c.pt
    erw [← Category.assoc, ← f.comm, Category.assoc, c.ι.naturality f.base]
    rfl

set_option backward.isDefEq.respectTransparency false in
/-- Compose arbitrary small corepresentable presentations with an outer colimit cocone. -/
def bind (P : ∀ j, SmallCopresheafPresentation (D.obj j)) (c : Cocone D) (hc : IsColimit c) :
    SmallCopresheafPresentation c.pt where
  J := Total P
  diagram := totalDiagram P
  legs := compositeLegs P c
  isColimit :=
    { desc := fun s ↦ hc.desc (outerCocone P s)
      fac := fun s k ↦ by
        change ((P k.1).legs.app k.2 ≫ c.ι.app k.1) ≫ hc.desc (outerCocone P s) =
          s.ι.app k
        erw [Category.assoc, hc.fac]
        exact (P k.1).isColimit.fac (innerCocone P s k.1) k.2
      uniq := fun s m hm ↦ by
        apply hc.hom_ext
        intro j
        apply (P j).isColimit.hom_ext
        intro i
        erw [hc.fac]
        change (P j).legs.app i ≫ c.ι.app j ≫ m =
          (P j).legs.app i ≫ (P j).isColimit.desc (innerCocone P s j)
        erw [← Category.assoc, hm (Total.mk P j i)]
        exact ((P j).isColimit.fac (innerCocone P s j) i).symm }

end TauCetiRoadmap.SmallPresheaves.SmallCopresheafPresentation

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits

universe u w
variable {X : Type u} [Category.{w} X]

/-- Any small colimit cocone of small copresheaves has a small copresheaf as its point. -/
theorem isSmallCopresheaf_of_isColimit {J : Type w} [SmallCategory J]
    (D : J ⥤ (X ⥤ Type w)) (c : Cocone D) (hc : IsColimit c)
    (hD : ∀ j, IsSmallCopresheaf (D.obj j)) : IsSmallCopresheaf c.pt := by
  classical
  exact ⟨SmallCopresheafPresentation.bind (fun j ↦ Classical.choice (hD j)) c hc⟩

instance smallCopresheaf_colimitsClosed (J : Type w) [SmallCategory J] :
    ObjectProperty.IsClosedUnderColimitsOfShape
      (IsSmallCopresheaf : ObjectProperty (X ⥤ Type w)) J where
  colimitsOfShape_le := by
    rintro F ⟨P⟩
    exact isSmallCopresheaf_of_isColimit P.diag (Cocone.mk F P.ι) P.isColimit P.prop_diag_obj

/-- P(X) has all small colimits without a smallness assumption on the base object type. -/
instance smallCopresheaves_hasColimits : HasColimitsOfSize.{w, w} (SmallCopresheaves X) where
  has_colimits_of_shape _J _ := inferInstance

/-- The inclusion of P(X) preserves the small colimits, which are computed pointwise. -/
instance smallCopresheavesInclusion_preservesColimits :
    PreservesColimitsOfSize.{w, w} (smallCopresheavesInclusion X) where
  preservesColimitsOfShape {_J} _ := inferInstance

end TauCetiRoadmap.SmallPresheaves

/-! ## Small bases -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe w u

/-- Every set-valued functor on a small base is genuinely a small corepresentable colimit. -/
theorem isSmallCopresheaf_of_smallBase {C : Type w} [SmallCategory C] (F : C ⥤ Type w) :
    IsSmallCopresheaf F := by
  apply isSmallCopresheaf_of_isColimit
    ((Functor.Elements.π F).op ⋙ shrinkYoneda.{w}.flip)
    (Functor.Elements.shrinkCoyonedaCocone F)
    (Functor.Elements.isColimitShrinkCoyonedaCocone F)
  intro j
  change IsSmallCopresheaf (shrinkCoyoneda.{w}.obj (op j.unop.obj))
  exact (isSmallCopresheaf_iff_of_iso
    (shrinkCoyonedaIsoCoyoneda.app (op j.unop.obj))).mpr
      (isSmallCopresheaf_corepresentable j.unop.obj)

/-- Any functor whose domain is actually small satisfies the all-small admissibility condition. -/
theorem pAdmissible_of_smallBase {C : Type w} [SmallCategory C]
    {D : Type u} [Category.{w} D] (L : C ⥤ D) : PAdmissible L :=
  fun F _ ↦ isSmallCopresheaf_of_smallBase (L ⋙ F)

end TauCetiRoadmap.SmallPresheaves

/-! ## Equivalence over a small base -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory

universe w
variable (C : Type w) [SmallCategory C]

/-- Every original functor is retained as the same small copresheaf, with all transformations. -/
def rawFunctorToSmallCopresheaf : (C ⥤ Type w) ⥤ SmallCopresheaves C where
  obj F := ⟨F, isSmallCopresheaf_of_smallBase F⟩
  map a := ObjectProperty.homMk a

/-- The original inclusion is an equivalence onto the whole original functor category. -/
def smallBaseCompletionEquivalence : SmallCopresheaves C ≌ (C ⥤ Type w) where
  functor := smallCopresheavesInclusion C
  inverse := rawFunctorToSmallCopresheaf C
  unitIso := NatIso.ofComponents (fun _ ↦ ObjectProperty.isoMk _ (Iso.refl _))
  counitIso := Iso.refl _

instance rawFunctorToSmallCopresheaf_isEquivalence :
    (rawFunctorToSmallCopresheaf C).IsEquivalence :=
  (smallBaseCompletionEquivalence C).isEquivalence_inverse

/-- The entire forward functor is literally the original inclusion. -/
theorem smallBaseCompletionEquivalence_functor :
    (smallBaseCompletionEquivalence C).functor = smallCopresheavesInclusion C := rfl

/-- The entire inverse retains every original family and every original transformation. -/
theorem rawFunctorToSmallCopresheaf_inclusion :
    rawFunctorToSmallCopresheaf C ⋙ smallCopresheavesInclusion C = 𝟭 (C ⥤ Type w) := rfl

end TauCetiRoadmap.SmallPresheaves

/-! ## The corepresentable test and colimit preservation -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe u v w
variable {X : Type u} [Category.{w} X] {Y : Type v} [Category.{w} Y]

/-- The all-small-copresheaves condition is equivalent to checking each corepresentable. -/
theorem pAdmissible_iff_corepresentables (f : X ⥤ Y) :
    PAdmissible f ↔ ∀ y : Y, IsSmallCopresheaf (f ⋙ coyoneda.obj (op y)) := by
  constructor
  · intro hf y
    exact hf _ (isSmallCopresheaf_corepresentable y)
  · intro hf F hF
    obtain ⟨P⟩ := hF
    let W := (Functor.whiskeringLeft X Y (Type w)).obj f
    have hcolim := isColimitOfPreserves W P.isColimit
    exact isSmallCopresheaf_of_isColimit _ (W.mapCocone P.cocone) hcolim
      (fun j ↦ hf (P.diagram.obj j).unop)

/-- Admissible restriction preserves all small colimits in the genuine small completions. -/
theorem smallCopresheafRestriction_preservesColimits (f : X ⥤ Y) (hf : PAdmissible f) :
    PreservesColimitsOfSize.{w, w} (smallCopresheafRestriction f hf) := by
  let W := (Functor.whiskeringLeft X Y (Type w)).obj f
  have h : smallCopresheafRestriction f hf ⋙ smallCopresheavesInclusion X =
      smallCopresheavesInclusion Y ⋙ W := rfl
  have : PreservesColimitsOfSize.{w, w}
      (smallCopresheafRestriction f hf ⋙ smallCopresheavesInclusion X) := by
    rw [h]
    infer_instance
  exact preservesColimits_of_reflects_of_preserves
    (smallCopresheafRestriction f hf) (smallCopresheavesInclusion X)

end TauCetiRoadmap.SmallPresheaves
