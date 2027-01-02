module

public import TauCetiRoadmap.SmallPresheaves.Suggested
public import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
public import Mathlib.CategoryTheory.Yoneda
public import Mathlib.CategoryTheory.Adjunction.FullyFaithful
public import Mathlib.CategoryTheory.Limits.FilteredColimitCommutesFiniteLimit

/-!
# Left Kan extension of small copresheaves

The accompanying README is the normative mathematical specification.
This prototype reuses the basic small-copresheaf API in the SmallPresheaves roadmap.
Its Lean declarations and names are suggested forms.
-/

@[expose] public section

/-! ## Left Kan extension of corepresentables -/

namespace TauCetiRoadmap.SmallPresheaves.CovariantKan

open CategoryTheory Opposite

universe u u' w
variable {C : Type u} [Category.{w} C] {D : Type u'} [Category.{w} D]
variable (L : C ⥤ D) [∀ F : C ⥤ Type w, Functor.HasLeftKanExtension L F]

/-- The specified corepresentable unit sends each source arrow to its image under L. -/
def corepresentableUnit (X : C) :
    coyoneda.obj (op X) ⟶ L ⋙ coyoneda.obj (op (L.obj X)) where
  app Y := ↾fun f ↦ L.map f
  naturality {_Y _Z} f := by
    ext g
    exact L.map_comp g f

/-- Extend that unit using the actual left Kan extension's universal property. -/
noncomputable def corepresentableHom (X : C) :
    L.lan.obj (coyoneda.obj (op X)) ⟶ coyoneda.obj (op (L.obj X)) :=
  Functor.descOfIsLeftKanExtension _ (L.lanUnit.app (coyoneda.obj (op X))) _
    (corepresentableUnit L X)

/-- The comparison has precisely the original corepresentable unit as its Kan transpose. -/
theorem corepresentableHom_unit (X : C) :
    L.lanUnit.app (coyoneda.obj (op X)) ≫
      Functor.whiskerLeft L (corepresentableHom L X) = corepresentableUnit L X := by
  exact Functor.descOfIsLeftKanExtension_fac _ _ _ _

/-- The inverse comparison is the element represented by the original Kan unit at id_X. -/
noncomputable def corepresentableInv (X : C) :
    coyoneda.obj (op (L.obj X)) ⟶ L.lan.obj (coyoneda.obj (op X)) :=
  coyonedaEquiv.symm ((L.lanUnit.app (coyoneda.obj (op X))).app X (𝟙 X))

/-- The represented element recovers the target corepresentable's identity arrow. -/
theorem corepresentableInv_hom_id (X : C) :
    corepresentableInv L X ≫ corepresentableHom L X = 𝟙 _ := by
  apply coyonedaEquiv.injective
  rw [coyonedaEquiv_comp]
  dsimp only [corepresentableInv]
  rw [Equiv.apply_symm_apply]
  change (corepresentableHom L X).app (L.obj X)
    ((L.lanUnit.app (coyoneda.obj (op X))).app X (𝟙 X)) = 𝟙 (L.obj X)
  have h := congrArg (fun t ↦ t.app X (𝟙 X)) (corepresentableHom_unit L X)
  exact h.trans (L.map_id X)

/-- Kan uniqueness and unit naturality prove the other actual comparison round trip. -/
theorem corepresentableHom_inv_id (X : C) :
    corepresentableHom L X ≫ corepresentableInv L X = 𝟙 _ := by
  apply Functor.hom_ext_of_isLeftKanExtension _ (L.lanUnit.app (coyoneda.obj (op X)))
  rw [Functor.whiskerLeft_comp, ← Category.assoc, corepresentableHom_unit,
    Functor.whiskerLeft_id', Category.comp_id]
  apply NatTrans.ext
  funext Y
  ext f
  change (L.lan.obj (coyoneda.obj (op X))).map (L.map f)
      ((L.lanUnit.app (coyoneda.obj (op X))).app X (𝟙 X)) =
    (L.lanUnit.app (coyoneda.obj (op X))).app Y f
  have h := congrArg (fun t ↦ t (𝟙 X))
    ((L.lanUnit.app (coyoneda.obj (op X))).naturality f)
  simpa using h.symm

/-- The actual left Kan extension of a corepresentable is the prescribed target corepresentable. -/
noncomputable def corepresentableIso (X : C) :
    L.lan.obj (coyoneda.obj (op X)) ≅ coyoneda.obj (op (L.obj X)) where
  hom := corepresentableHom L X
  inv := corepresentableInv L X
  hom_inv_id := corepresentableHom_inv_id L X
  inv_hom_id := corepresentableInv_hom_id L X

end TauCetiRoadmap.SmallPresheaves.CovariantKan

/-! ## Closure under left Kan extension -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits Opposite

universe u u' w
variable {C : Type u} [Category.{w} C] {D : Type u'} [Category.{w} D]
variable (L : C ⥤ D) [∀ F : C ⥤ Type w, Functor.HasLeftKanExtension L F]

/-- The actual Kan left adjoint takes every small copresheaf to a small copresheaf. -/
theorem isSmallCopresheaf_lan (F : C ⥤ Type w) (hF : IsSmallCopresheaf F) :
    IsSmallCopresheaf (L.lan.obj F) := by
  obtain ⟨P⟩ := hF
  have : L.lan.IsLeftAdjoint := (L.lanAdjunction (Type w)).isLeftAdjoint
  apply isSmallCopresheaf_of_isColimit (P.diagram ⋙ coyoneda ⋙ L.lan)
    (L.lan.mapCocone P.cocone) (isColimitOfPreserves L.lan P.coconeIsColimit)
  intro j
  exact (isSmallCopresheaf_iff_of_iso
    (CovariantKan.corepresentableIso L (P.diagram.obj j).unop)).mpr
      (isSmallCopresheaf_corepresentable (L.obj (P.diagram.obj j).unop))

/-- Lift the actual Kan left adjoint, retaining its entire underlying functor. -/
noncomputable def smallCopresheafLan : SmallCopresheaves C ⥤ SmallCopresheaves D :=
  ObjectProperty.lift IsSmallCopresheaf (smallCopresheavesInclusion C ⋙ L.lan)
    (fun F ↦ isSmallCopresheaf_lan L F.obj F.property)

/-- The inclusion after the small-copresheaf Kan functor is the prescribed whole Kan action. -/
theorem smallCopresheafLan_inclusion :
    smallCopresheafLan L ⋙ smallCopresheavesInclusion D =
      smallCopresheavesInclusion C ⋙ L.lan := rfl

end TauCetiRoadmap.SmallPresheaves

/-! ## The small-source adjunction -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits

universe u w
variable {C : Type w} [SmallCategory C] {D : Type u} [Category.{w} D]
variable (L : C ⥤ D) [∀ F : C ⥤ Type w, Functor.HasLeftKanExtension L F]

/-- The original Kan functor lifted on all source functors, with the prescribed small codomain. -/
noncomputable def smallDomainLan : (C ⥤ Type w) ⥤ SmallCopresheaves D :=
  ObjectProperty.lift IsSmallCopresheaf L.lan
    (fun F ↦ isSmallCopresheaf_lan L F (isSmallCopresheaf_of_smallBase F))

/-- Its whole underlying functor is the original Kan functor, including every arrow map. -/
theorem smallDomainLan_inclusion : smallDomainLan L ⋙ smallCopresheavesInclusion D = L.lan := rfl

/-- The prescribed right adjoint is the underlying functor restricted to the small source. -/
def smallDomainRestriction : SmallCopresheaves D ⥤ (C ⥤ Type w) :=
  smallCopresheavesInclusion D ⋙ (Functor.whiskeringLeft C D (Type w)).obj L

/-- Restrict the original Kan/restriction hom equivalence through the full small subcategory. -/
noncomputable def smallDomainLanHomEquiv (F : C ⥤ Type w) (G : SmallCopresheaves D) :
    ((smallDomainLan L).obj F ⟶ G) ≃ (F ⟶ (smallDomainRestriction L).obj G) where
  toFun α := ((L.lanAdjunction (Type w)).homEquiv F G.obj) α.hom
  invFun β := ObjectProperty.homMk (((L.lanAdjunction (Type w)).homEquiv F G.obj).symm β)
  left_inv α := by
    apply ObjectProperty.hom_ext
    exact Equiv.symm_apply_apply _ _
  right_inv β := Equiv.apply_symm_apply _ _

/-- The actual small-copresheaf Kan left adjoint and the specified restriction right adjoint. -/
noncomputable def smallDomainLanAdjunction : smallDomainLan L ⊣ smallDomainRestriction L :=
  Adjunction.mkOfHomEquiv
    { homEquiv := smallDomainLanHomEquiv L
      homEquiv_naturality_left_symm := fun {_F' _F _G} f β ↦ by
        apply ObjectProperty.hom_ext
        exact (L.lanAdjunction (Type w)).homEquiv_naturality_left_symm f β
      homEquiv_naturality_right := fun {_F _G _G'} α β ↦
        (L.lanAdjunction (Type w)).homEquiv_naturality_right α.hom β.hom }

/-- Full faithfulness of the original Kan functor is retained by the actual lifted functor. -/
noncomputable def smallDomainLanFullyFaithful [(L.lan (H := Type w)).Full]
    [(L.lan (H := Type w)).Faithful] :
    (smallDomainLan L).FullyFaithful := by
  unfold smallDomainLan
  exact Functor.FullyFaithful.ofFullyFaithful _

end TauCetiRoadmap.SmallPresheaves

/-! ## Pointwise evaluation of left Kan extensions -/

namespace TauCetiRoadmap.SmallPresheaves.CovariantKan

open CategoryTheory CategoryTheory.Limits

universe u w
variable {C : Type w} [SmallCategory C] {D : Type u} [Category.{w} D]
variable (L : C ⥤ D) [∀ F : C ⥤ Type w, Functor.HasPointwiseLeftKanExtension L F]

/-- The original Kan functor evaluated at x is the actual comma-diagram colimit functor. -/
noncomputable def evaluationIso (x : D) :
    L.lan ⋙ (evaluation D (Type w)).obj x ≅
      (Functor.whiskeringLeft (CostructuredArrow L x) C (Type w)).obj
        (CostructuredArrow.proj L x) ⋙ colim :=
  NatIso.ofComponents (fun F ↦ L.leftKanExtensionObjIsoColimit F x) (by
    intro F G α
    let θ : L.leftKanExtension F ⟶ L.leftKanExtension G := L.lan.map α
    change θ.app x ≫ (L.leftKanExtensionObjIsoColimit G x).hom =
      (L.leftKanExtensionObjIsoColimit F x).hom ≫
        colim.map (Functor.whiskerLeft (CostructuredArrow.proj L x) α)
    apply (cancel_epi (L.leftKanExtensionObjIsoColimit F x).inv).mp
    apply colimit.hom_ext
    intro i
    simp only [Iso.inv_hom_id_assoc]
    rw [L.ι_leftKanExtensionObjIsoColimit_inv_assoc F x i, θ.naturality_assoc i.hom]
    have hu := (congrArg (fun t ↦ t.app i.left) (L.lanUnit.naturality α)).symm
    change (L.leftKanExtensionUnit F).app i.left ≫ θ.app (L.obj i.left) =
      α.app i.left ≫ (L.leftKanExtensionUnit G).app i.left at hu
    rw [← Category.assoc, hu, Category.assoc]
    rw [L.ι_leftKanExtensionObjIsoColimit_hom G x i]
    exact (colimit.ι_map (Functor.whiskerLeft (CostructuredArrow.proj L x) α) i).symm)

/-- Filtered comma categories imply left exactness of the actual whole Kan functor. -/
theorem lan_preservesFiniteLimits [∀ x : D, IsFiltered (CostructuredArrow L x)] :
    PreservesFiniteLimits (L.lan (H := Type w)) := by
  apply preservesFiniteLimits_of_evaluation
  intro x
  have : PreservesFiniteLimits
      ((Functor.whiskeringLeft (CostructuredArrow L x) C (Type w)).obj
        (CostructuredArrow.proj L x) ⋙ colim) := inferInstance
  exact preservesFiniteLimits_of_natIso (evaluationIso L x).symm

end TauCetiRoadmap.SmallPresheaves.CovariantKan

/-! ## Left exactness of the small-copresheaf Kan functor -/

namespace TauCetiRoadmap.SmallPresheaves

open CategoryTheory CategoryTheory.Limits

universe u w
variable {C : Type w} [SmallCategory C] {D : Type u} [Category.{w} D]
variable (L : C ⥤ D) [∀ F : C ⥤ Type w, Functor.HasPointwiseLeftKanExtension L F]

/-- Left exactness of the whole raw Kan functor reflects through the full small inclusion. -/
theorem smallDomainLan_preservesFiniteLimits
    [∀ x : D, IsFiltered (CostructuredArrow L x)] : PreservesFiniteLimits (smallDomainLan L) := by
  have : PreservesFiniteLimits (L.lan (H := Type w)) := CovariantKan.lan_preservesFiniteLimits L
  have : PreservesFiniteLimits (smallDomainLan L ⋙ smallCopresheavesInclusion D) := by
    rw [smallDomainLan_inclusion]
    infer_instance
  exact preservesFiniteLimits_of_reflects_of_preserves _ (smallCopresheavesInclusion D)

end TauCetiRoadmap.SmallPresheaves
