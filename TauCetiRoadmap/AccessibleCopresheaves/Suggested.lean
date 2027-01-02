module

public import TauCetiRoadmap.SmallPresheaves.Suggested
public import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
public import Mathlib.CategoryTheory.Presentable.Uniformization
public import Mathlib.CategoryTheory.Presentable.Type
public import Mathlib.CategoryTheory.Limits.Yoneda
public import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
public import Mathlib.CategoryTheory.Presentable.Limits
public import Mathlib.CategoryTheory.Presentable.LocallyPresentable

/-!
# Small copresheaves on accessible categories

The accompanying README is the normative mathematical specification.
This prototype reuses the basic small-copresheaf API in the SmallPresheaves roadmap.
Its Lean declarations and names are suggested forms.
-/

@[expose] public section

/-! ## Small covers and relations -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits CategoryTheory.ConcreteCategory Opposite

universe u w
variable {X : Type u} [Category.{w} X]

/-- A small corepresentable family jointly covering a copresheaf pointwise. -/
structure CopresheafCover (F : X ⥤ Type w) where
  index : Type w
  objects : index → X
  legs : ∀ i, coyoneda.obj (op (objects i)) ⟶ F
  covers : ∀ (x : X) (y : F.obj x), ∃ (i : index) (f : objects i ⟶ x), (legs i).app x f = y

/-- A small relation family for each pair of generators, covering all equal-image pairs. -/
structure CopresheafRelationFamily {F : X ⥤ Type w} (C : CopresheafCover F) where
  index : C.index → C.index → Type w
  objects : ∀ i j, index i j → X
  left : ∀ i j r, C.objects i ⟶ objects i j r
  right : ∀ i j r, C.objects j ⟶ objects i j r
  compatible : ∀ i j r,
    (C.legs i).app (objects i j r) (left i j r) =
      (C.legs j).app (objects i j r) (right i j r)
  factors : ∀ i j (x : X) (f : C.objects i ⟶ x) (g : C.objects j ⟶ x),
    (C.legs i).app x f = (C.legs j).app x g →
      ∃ (r : index i j) (h : objects i j r ⟶ x), left i j r ≫ h = f ∧ right i j r ≫ h = g

namespace CopresheafCover

variable {F : X ⥤ Type w} (C : CopresheafCover F)

/-- Choose a generator representation of one element of the covered functor. -/
noncomputable def representation (x : X) (y : F.obj x) : Σ i, C.objects i ⟶ x :=
  ⟨Classical.choose (C.covers x y), Classical.choose (Classical.choose_spec (C.covers x y))⟩

/-- The chosen representation has exactly the original element as its image. -/
theorem representation_spec (x : X) (y : F.obj x) :
    (C.legs (C.representation x y).1).app x (C.representation x y).2 = y :=
  Classical.choose_spec (Classical.choose_spec (C.covers x y))

end CopresheafCover

namespace CopresheafRelationFamily

variable {F : X ⥤ Type w} {C : CopresheafCover F} (R : CopresheafRelationFamily C)

/-- The small multispan shape, with relations on the left and generators on the right. -/
def shape : MultispanShape.{w, w} where
  L := (i : C.index) × (j : C.index) × R.index i j
  R := C.index
  fst r := r.1
  snd r := r.2.1

/-- The corepresentable multispan is encoded by its representing objects in Xᵒᵖ. -/
def representingIndex : MultispanIndex R.shape Xᵒᵖ where
  left r := op (R.objects r.1 r.2.1 r.2.2)
  right i := op (C.objects i)
  fst r := (R.left r.1 r.2.1 r.2.2).op
  snd r := (R.right r.1 r.2.1 r.2.2).op

/-- Equal generator images give the two equal natural maps out of each relation corepresentable. -/
theorem relation_comm (i j : C.index) (r : R.index i j) :
    coyoneda.map (R.left i j r).op ≫ C.legs i =
      coyoneda.map (R.right i j r).op ≫ C.legs j := by
  apply coyonedaEquiv.injective
  rw [coyonedaEquiv_comp, coyonedaEquiv_coyoneda_map,
    coyonedaEquiv_comp, coyonedaEquiv_coyoneda_map]
  exact R.compatible i j r

set_option backward.isDefEq.respectTransparency false in
/-- The relation diagram maps naturally into the covered copresheaf. -/
def cocone : Cocone (R.representingIndex.multispan ⋙ coyoneda) where
  pt := F
  ι :=
    { app a := match a with
        | .left r => coyoneda.map (R.left r.1 r.2.1 r.2.2).op ≫ C.legs r.1
        | .right i => C.legs i
      naturality {_a _b} f := by
        cases f with
        | id a => simp
        | fst r => rfl
        | snd r =>
          change coyoneda.map (R.right r.1 r.2.1 r.2.2).op ≫ C.legs r.2.1 =
            (coyoneda.map (R.left r.1 r.2.1 r.2.2).op ≫ C.legs r.1) ≫ 𝟙 F
          rw [Category.comp_id]
          exact (R.relation_comm _ _ _).symm }

/-- The universal candidate sends a chosen generator representation through the given cocone. -/
noncomputable def descValue (s : Cocone (R.representingIndex.multispan ⋙ coyoneda))
    (x : X) (y : F.obj x) : s.pt.obj x :=
  (s.ι.app (.right (C.representation x y).1)).app x (C.representation x y).2

set_option backward.isDefEq.respectTransparency false in
/-- Relation coverage makes the candidate independent of the generator representation. -/
theorem descValue_image (s : Cocone (R.representingIndex.multispan ⋙ coyoneda))
    (x : X) (i : C.index) (f : C.objects i ⟶ x) :
    R.descValue s x ((C.legs i).app x f) = (s.ι.app (.right i)).app x f := by
  let a := C.representation x ((C.legs i).app x f)
  have ha : (C.legs a.1).app x a.2 = (C.legs i).app x f :=
    C.representation_spec x ((C.legs i).app x f)
  obtain ⟨r, h, hleft, hright⟩ := R.factors a.1 i x a.2 f ha
  have hfst := congr_hom (NatTrans.congr_app
    (s.ι.naturality (WalkingMultispan.Hom.fst (J := R.shape) ⟨a.1, i, r⟩)) x) h
  have hsnd := congr_hom (NatTrans.congr_app
    (s.ι.naturality (WalkingMultispan.Hom.snd (J := R.shape) ⟨a.1, i, r⟩)) x) h
  change (s.ι.app (.right a.1)).app x (R.left a.1 i r ≫ h) =
    (s.ι.app (.left ⟨a.1, i, r⟩)).app x h at hfst
  change (s.ι.app (.right i)).app x (R.right a.1 i r ≫ h) =
    (s.ι.app (.left ⟨a.1, i, r⟩)).app x h at hsnd
  change (s.ι.app (.right a.1)).app x a.2 = (s.ι.app (.right i)).app x f
  rw [← hleft, ← hright]
  exact hfst.trans hsnd.symm

set_option backward.isDefEq.respectTransparency false in
/-- The representation-independent universal functions form a natural transformation. -/
noncomputable def desc (s : Cocone (R.representingIndex.multispan ⋙ coyoneda)) : F ⟶ s.pt where
  app x := ↾(R.descValue s x)
  naturality {x y} f := by
    ext z
    let a := C.representation x z
    have ha : (C.legs a.1).app x a.2 = z := C.representation_spec x z
    have hmap : F.map f z = (C.legs a.1).app y (a.2 ≫ f) := by
      rw [← ha]
      exact (congr_hom ((C.legs a.1).naturality f) a.2).symm
    change R.descValue s y (F.map f z) = s.pt.map f (R.descValue s x z)
    calc
      R.descValue s y (F.map f z) = (s.ι.app (.right a.1)).app y (a.2 ≫ f) := by
        rw [hmap]
        exact R.descValue_image s y a.1 (a.2 ≫ f)
      _ = s.pt.map f ((s.ι.app (.right a.1)).app x a.2) :=
        congr_hom ((s.ι.app (.right a.1)).naturality f) a.2
      _ = s.pt.map f (R.descValue s x z) := rfl

set_option backward.isDefEq.respectTransparency false in
/-- The given relation cocone has the full colimit universal property. -/
noncomputable def coconeIsColimit : IsColimit R.cocone where
  desc s := R.desc s
  fac s a := by
    apply NatTrans.ext
    funext x
    ext h
    cases a with
    | right i => exact R.descValue_image s x i h
    | left r =>
      change R.descValue s x ((C.legs r.1).app x (R.left r.1 r.2.1 r.2.2 ≫ h)) =
        (s.ι.app (.left r)).app x h
      rw [R.descValue_image]
      exact congr_hom (NatTrans.congr_app
        (s.ι.naturality (WalkingMultispan.Hom.fst (J := R.shape) r)) x) h
  uniq s m hm := by
    apply NatTrans.ext
    funext x
    ext y
    let a := C.representation x y
    have ha : (C.legs a.1).app x a.2 = y := C.representation_spec x y
    have h := congr_hom (NatTrans.congr_app (hm (.right a.1)) x) a.2
    change m.app x ((C.legs a.1).app x a.2) = (s.ι.app (.right a.1)).app x a.2 at h
    change m.app x y = R.descValue s x y
    rw [ha] at h
    exact h

/-- The small relation multispan supplies an actual small corepresentable presentation. -/
noncomputable def presentation : SmallCopresheafPresentation F where
  J := WalkingMultispan R.shape
  diagram := R.representingIndex.multispan
  legs := R.cocone.ι
  isColimit := R.coconeIsColimit

/-- A small cover together with small, jointly generating relations proves smallness. -/
theorem isSmallCopresheaf (R : CopresheafRelationFamily C) : IsSmallCopresheaf F :=
  ⟨presentation R⟩

end CopresheafRelationFamily

end TauCetiRoadmap.SmallPresheaves

/-! ## Small presentations of accessible functors -/

namespace TauCetiRoadmap.SmallPresheaves.AccessibleCopresheaf

open CategoryTheory CategoryTheory.Limits CategoryTheory.ConcreteCategory Opposite

universe u w
variable {X : Type u} [Category.{w} X]
variable (P : ObjectProperty X) [ObjectProperty.Small.{w} P]
variable (F : X ⥤ Type w)

/-- Generator objects together with a chosen element of their functor value. -/
abbrev ElementIndex := Σ x : Subtype P, F.obj x.val

/-- Decode the small index without changing the represented object or element. -/
noncomputable def element (i : Shrink.{w} (ElementIndex P F)) : ElementIndex P F :=
  (equivShrink.{w} (ElementIndex P F)).symm i

variable (κ : Cardinal.{w}) [Fact κ.IsRegular] (hP : P.IsCardinalFilteredGenerator κ)
variable [hF : F.IsCardinalAccessible κ]

include hP hF

/-- Elements at the small presentable generator family cover every functor value. -/
noncomputable def cover : CopresheafCover F where
  index := Shrink.{w} (ElementIndex P F)
  objects i := (element P F i).1.val
  legs i := coyonedaEquiv.symm (element P F i).2
  covers x a := by
    obtain ⟨J, _, _, ⟨p⟩⟩ := hP.exists_colimitsOfShape x
    have : PreservesColimitsOfShape J F :=
      Functor.preservesColimitsOfShape_of_isCardinalAccessible F κ J
    obtain ⟨j, b, hb⟩ := Types.jointly_surjective_of_isColimit
      (isColimitOfPreserves F p.isColimit) a
    let t : ElementIndex P F := ⟨⟨p.diag.obj j, p.prop_diag_obj j⟩, b⟩
    refine ⟨equivShrink.{w} (ElementIndex P F) t, ?_⟩
    let Q (s : ElementIndex P F) : Prop :=
      ∃ f : s.1.val ⟶ x, (coyonedaEquiv.symm s.2).app x f = a
    change Q (element P F (equivShrink.{w} (ElementIndex P F) t))
    rw [show element P F (equivShrink.{w} (ElementIndex P F) t) = t from
      Equiv.symm_apply_apply _ _]
    refine ⟨p.ι.app j, ?_⟩
    rw [coyonedaEquiv_symm_app_apply]
    exact hb

/-- The covering leg has the stipulated Yoneda formula on any representing arrow. -/
theorem cover_leg_apply (i : (cover P F κ hP).index) (x : X)
    (f : (cover P F κ hP).objects i ⟶ x) :
    ((cover P F κ hP).legs i).app x f = F.map f (element P F i).2 :=
  coyonedaEquiv_symm_app_apply _ _ _

/-- A relation is a pair of generator arrows into one presentable generator with equal image. -/
abbrev RelationDatum (i j : (cover P F κ hP).index) :=
  Σ z : Subtype P, { a : ((cover P F κ hP).objects i ⟶ z.val) ×
      ((cover P F κ hP).objects j ⟶ z.val) //
    F.map a.1 (element P F i).2 = F.map a.2 (element P F j).2 }

/-- Decode a small relation index with its representing object, arrows, and equality. -/
noncomputable def relation (i j : (cover P F κ hP).index)
    (r : Shrink.{w} (RelationDatum P F κ hP i j)) : RelationDatum P F κ hP i j :=
  (equivShrink.{w} (RelationDatum P F κ hP i j)).symm r

/-- Presentability and filtered-colimit preservation give a complete small relation family. -/
noncomputable def relations : CopresheafRelationFamily (cover P F κ hP) where
  index i j := Shrink.{w} (RelationDatum P F κ hP i j)
  objects i j r := (relation P F κ hP i j r).1.val
  left i j r := (relation P F κ hP i j r).2.val.1
  right i j r := (relation P F κ hP i j r).2.val.2
  compatible i j r := by
    simpa only [cover_leg_apply] using (relation P F κ hP i j r).2.property
  factors i j x f g h := by
    have : IsCardinalPresentable ((cover P F κ hP).objects i) κ :=
      hP.le_isCardinalPresentable _ (element P F i).1.property
    have : IsCardinalPresentable ((cover P F κ hP).objects j) κ :=
      hP.le_isCardinalPresentable _ (element P F j).1.property
    obtain ⟨J, _, _, ⟨p⟩⟩ := hP.exists_colimitsOfShape x
    have : IsFiltered J := isFiltered_of_isCardinalFiltered J κ
    have : PreservesColimitsOfShape J F :=
      Functor.preservesColimitsOfShape_of_isCardinalAccessible F κ J
    obtain ⟨a, u, hu⟩ := IsCardinalPresentable.exists_hom_of_isColimit κ p.isColimit f
    obtain ⟨b, v, hv⟩ := IsCardinalPresentable.exists_hom_of_isColimit κ p.isColimit g
    let l := IsFiltered.max a b
    let u' := u ≫ p.diag.map (IsFiltered.leftToMax a b)
    let v' := v ≫ p.diag.map (IsFiltered.rightToMax a b)
    have hu' : u' ≫ p.ι.app l = f := by
      dsimp [u', l]
      rw [Category.assoc, p.toColimitPresentation.w, hu]
    have hv' : v' ≫ p.ι.app l = g := by
      dsimp [v', l]
      rw [Category.assoc, p.toColimitPresentation.w, hv]
    have hh : F.map f (element P F i).2 = F.map g (element P F j).2 := by
      simpa only [cover_leg_apply] using h
    have he : F.map (p.ι.app l) (F.map u' (element P F i).2) =
        F.map (p.ι.app l) (F.map v' (element P F j).2) := by
      change (F.map u' ≫ F.map (p.ι.app l)) (element P F i).2 =
        (F.map v' ≫ F.map (p.ι.app l)) (element P F j).2
      rw [← F.map_comp, ← F.map_comp, hu', hv']
      exact hh
    obtain ⟨k, s, t, hst⟩ :=
      (Types.FilteredColimit.isColimit_eq_iff (p.diag ⋙ F)
        (isColimitOfPreserves F p.isColimit)).mp he
    let left := u' ≫ p.diag.map s
    let right := v' ≫ p.diag.map t
    have hr : F.map left (element P F i).2 = F.map right (element P F j).2 := by
      dsimp only [left, right]
      rw [F.map_comp u' (p.diag.map s), F.map_comp v' (p.diag.map t)]
      exact hst
    let d : RelationDatum P F κ hP i j :=
      ⟨⟨p.diag.obj k, p.prop_diag_obj k⟩, ⟨(left, right), hr⟩⟩
    refine ⟨equivShrink.{w} (RelationDatum P F κ hP i j) d, ?_⟩
    let Q (r : RelationDatum P F κ hP i j) : Prop :=
      ∃ h : r.1.val ⟶ x, r.2.val.1 ≫ h = f ∧ r.2.val.2 ≫ h = g
    change Q (relation P F κ hP i j (equivShrink.{w} (RelationDatum P F κ hP i j) d))
    rw [show relation P F κ hP i j (equivShrink.{w} (RelationDatum P F κ hP i j) d) = d from
      Equiv.symm_apply_apply _ _]
    refine ⟨p.ι.app k, ?_, ?_⟩
    · change left ≫ p.ι.app k = f
      dsimp [left]
      rw [Category.assoc, p.toColimitPresentation.w, hu']
    · change right ≫ p.ι.app k = g
      dsimp [right]
      rw [Category.assoc, p.toColimitPresentation.w, hv']

/-- The constructed cover and complete relations give an actual small copresheaf presentation. -/
theorem isSmallCopresheaf : IsSmallCopresheaf F :=
  (relations P F κ hP).isSmallCopresheaf

end TauCetiRoadmap.SmallPresheaves.AccessibleCopresheaf

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory

universe u w
variable {X : Type u} [Category.{w} X]

/-- An accessible set-valued functor on an accessible large base is a small copresheaf. -/
theorem isSmallCopresheaf_of_isAccessible [IsAccessibleCategory.{w} X] (F : X ⥤ Type w)
    [Functor.IsAccessible.{w} F] : IsSmallCopresheaf F := by
  obtain ⟨κ, hκ, hX, _, hF, _⟩ := IsCardinalAccessibleCategory.uniformization F
  have : Fact κ.IsRegular := hκ
  have : IsCardinalAccessibleCategory X κ := hX
  have : F.IsCardinalAccessible κ := hF
  obtain ⟨P, hSmall, hP⟩ := HasCardinalFilteredGenerator.exists_small_generator X κ
  have : ObjectProperty.Small.{w} P := hSmall
  exact AccessibleCopresheaf.isSmallCopresheaf P F κ hP

end TauCetiRoadmap.SmallPresheaves

/-! ## Evaluation detects limits in the full subcategory -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe u w t z
variable {X : Type u} [Category.{w} X]

/-- The genuine small corepresentable object, with no smallness assumption on the base. -/
def smallCorepresentable (x : X) : SmallCopresheaves X :=
  ⟨coyoneda.obj (op x), isSmallCopresheaf_corepresentable x⟩

/-- Evaluation on the small completion is corepresented in that actual completion. -/
def smallEvaluationCorepresentableBy (x : X) :
    (smallCopresheavesInclusion X ⋙ (evaluation X (Type w)).obj x).CorepresentableBy
      (smallCorepresentable x) where
  homEquiv := (ObjectProperty.fullyFaithfulι IsSmallCopresheaf).homEquiv.trans coyonedaEquiv
  homEquiv_comp g f := coyonedaEquiv_comp f.hom g.hom

/-- All limits that exist in P(X) are preserved by its whole underlying copresheaf inclusion. -/
theorem smallCopresheavesInclusion_preservesLimits :
    PreservesLimitsOfSize.{z, t} (smallCopresheavesInclusion X) := by
  apply preservesLimits_of_evaluation
  intro x
  have : (smallCopresheavesInclusion X ⋙ (evaluation X (Type w)).obj x).IsCorepresentable :=
    (smallEvaluationCorepresentableBy x).isCorepresentable
  infer_instance

end TauCetiRoadmap.SmallPresheaves

/-! ## Accessibility and closure under small limits -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe u w
variable {X : Type u} [Category.{w} X] {J : Type w} [SmallCategory J]

/-- Pointwise colimits preserve uniform cardinal accessibility, without a filtered shape. -/
theorem colimit_isCardinalAccessible (F : J ⥤ X ⥤ Type w) (κ : Cardinal.{w})
    [Fact κ.IsRegular] [∀ j, (F.obj j).IsCardinalAccessible κ] :
    (colimit F).IsCardinalAccessible κ where
  preservesColimitOfShape K _ _ := by
    have : PreservesColimitsOfShape K F.flip :=
      preservesColimitsOfShape_of_evaluation F.flip K (fun j ↦
        Functor.preservesColimitsOfShape_of_isCardinalAccessible (F.obj j) κ K)
    have : PreservesColimitsOfShape K (colim : (J ⥤ Type w) ⥤ Type w) := inferInstance
    exact preservesColimitsOfShape_of_natIso (colimitFlipIsoCompColim F.flip).symm

variable [IsAccessibleCategory.{w} X]

/-- A small colimit of accessible set-valued functors is accessible on the entire large base. -/
theorem colimit_isAccessible (F : J ⥤ X ⥤ Type w)
    [∀ j, Functor.IsAccessible.{w} (F.obj j)] : Functor.IsAccessible.{w} (colimit F) := by
  obtain ⟨κ, hκ, _hX, _hSet, hF, _⟩ :=
    IsCardinalAccessibleCategory.uniformization_of_small (fun j ↦ F.obj j)
  have : Fact κ.IsRegular := hκ
  have (j : J) : (F.obj j).IsCardinalAccessible κ := hF j
  have : (colimit F).IsCardinalAccessible κ := colimit_isCardinalAccessible F κ
  exact Functor.isAccessible_of_isCardinalAccessible _ κ

/-- Every genuine small copresheaf on an accessible base is an accessible functor. -/
theorem isAccessible_of_smallCopresheaf {F : X ⥤ Type w} (hF : IsSmallCopresheaf F) :
    Functor.IsAccessible.{w} F := by
  obtain ⟨P⟩ := hF
  have (j : P.J) : Functor.IsAccessible.{w} ((P.diagram ⋙ coyoneda).obj j) :=
    inferInstanceAs (IsPresentable.{w} (P.diagram.obj j).unop)
  have : Functor.IsAccessible.{w} (colimit (P.diagram ⋙ coyoneda)) :=
    colimit_isAccessible _
  obtain ⟨κ, hκ, h⟩ := Functor.IsAccessible.exists_cardinal (colimit (P.diagram ⋙ coyoneda))
  have : Fact κ.IsRegular := hκ
  have : (colimit (P.diagram ⋙ coyoneda)).IsCardinalAccessible κ := h
  have : F.IsCardinalAccessible κ := Functor.isCardinalAccessible_of_natIso
    (colimit.isoColimitCocone ⟨P.cocone, P.isColimit⟩) κ
  exact Functor.isAccessible_of_isCardinalAccessible _ κ

/-- On accessible bases, the actual small-copresheaf and accessible-functor predicates coincide. -/
theorem isSmallCopresheaf_iff_isAccessible (F : X ⥤ Type w) :
    IsSmallCopresheaf F ↔ Functor.IsAccessible.{w} F :=
  ⟨isAccessible_of_smallCopresheaf, fun h ↦ by
    have : Functor.IsAccessible.{w} F := h
    exact isSmallCopresheaf_of_isAccessible F⟩

/-- A small pointwise limit becomes accessible at a regular cardinal exceeding its arrow set. -/
theorem smallLimit_isAccessible (F : J ⥤ X ⥤ Type w)
    [∀ j, Functor.IsAccessible.{w} (F.obj j)] : Functor.IsAccessible.{w} (limit F) := by
  obtain ⟨κ₀, hκ₀, _hX, _hSet, hF, _⟩ :=
    IsCardinalAccessibleCategory.uniformization_of_small (fun j ↦ F.obj j)
  have : Fact κ₀.IsRegular := hκ₀
  have (j : J) : (F.obj j).IsCardinalAccessible κ₀ := hF j
  obtain ⟨κ₁, hκ₁, hJ⟩ := HasCardinalLT.exists_regular_cardinal.{w} (Arrow J)
  have : Fact κ₁.IsRegular := ⟨hκ₁⟩
  obtain ⟨κ, hκ, h₀, h₁⟩ := Cardinal.SharplyLT.exists_of_pair κ₀ κ₁
  have : Fact κ.IsRegular := hκ
  have (j : J) : (F.obj j).IsCardinalAccessible κ :=
    Functor.isCardinalAccessible_of_le (F.obj j) h₀.le
  have : (limit F).IsCardinalAccessible κ :=
    Functor.isCardinalAccessible_of_isLimit _ (limit.isLimit F) κ (hJ.of_le h₁.le)
  exact Functor.isAccessible_of_isCardinalAccessible _ κ

/-- Arbitrary small pointwise limits of actual small copresheaves are themselves small. -/
theorem isSmallCopresheaf_smallLimit_of_accessible
    (F : J ⥤ X ⥤ Type w) (hF : ∀ j, IsSmallCopresheaf (F.obj j)) :
    IsSmallCopresheaf (limit F) := by
  have (j : J) : Functor.IsAccessible.{w} (F.obj j) := isAccessible_of_smallCopresheaf (hF j)
  have : Functor.IsAccessible.{w} (limit F) := smallLimit_isAccessible F
  exact isSmallCopresheaf_of_isAccessible _

instance smallCopresheaves_closedUnderSmallLimits_of_accessible :
    ObjectProperty.IsClosedUnderLimitsOfShape
      (IsSmallCopresheaf : ObjectProperty (X ⥤ Type w)) J where
  limitsOfShape_le := by
    rintro F ⟨P⟩
    have hsmall := isSmallCopresheaf_smallLimit_of_accessible P.diag P.prop_diag_obj
    let e := P.isLimit.conePointUniqueUpToIso (limit.isLimit P.diag)
    exact (isSmallCopresheaf_iff_of_iso e).mpr hsmall

/-- The genuine small completion of an accessible large base has all small limits. -/
instance smallCopresheaves_hasSmallLimits_of_accessible :
    HasLimitsOfSize.{w, w} (SmallCopresheaves X) where
  has_limits_of_shape _ _ := inferInstance

end TauCetiRoadmap.SmallPresheaves

/-! ## Admissibility of accessible functors -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory Opposite

universe u v w

/-- Accessibility gives admissibility for every small copresheaf, by corepresentable testing. -/
theorem pAdmissible_of_isAccessible {X : Type u} [Category.{w} X] {Y : Type v} [Category.{w} Y]
    [IsAccessibleCategory.{w} X] [IsAccessibleCategory.{w} Y] (f : X ⥤ Y)
    [Functor.IsAccessible.{w} f] : PAdmissible f :=
  (pAdmissible_iff_corepresentables f).mpr (fun y ↦
    isSmallCopresheaf_of_isAccessible (f ⋙ coyoneda.obj (op y)))

end TauCetiRoadmap.SmallPresheaves
