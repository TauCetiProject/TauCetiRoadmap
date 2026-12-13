module

public import Mathlib

/-!
# Limits of accessible categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms for
definitions the roadmap introduces and states its headline theorems, each admitted with `sorry`: the
ranked forms for the equifier, the inserter and the pseudopullback (README §1.2.4, §2.1.4, §3.1.1),
the cardinal-free forms of Layers 5 and 6 (README §6.1.1, §6.2.1), and the theorems of Layer 7.

The equivalence of README §3.2.2 between the strict pullback along an isofibration and the
pseudopullback is not stated: the strict pullback of two functors as a category is a carrier this
file does not have.

The standing hypothesis `(κ, λ)` of README Layers 1–5 is written out in each ranked statement, with
`l` for `λ`.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.AccessibleLimits

open CategoryTheory Limits

universe w v v' v'' u u' u''

/-! ## Layer 1: equifiers -/

section Equifier

variable {K : Type u} [Category.{v} K] {L : Type u'} [Category.{v'} L] {F G : K ⥤ L}

/-- The equifier of two natural transformations: the objects on which they agree. (README
§1.2.1.) -/
def equifier (φ ψ : F ⟶ G) : ObjectProperty K := fun X ↦ φ.app X = ψ.app X

/-- Under `(κ, λ)`, if `F` preserves κ-presentable objects, the equifier is κ-accessible and its
κ-presentable objects are those κ-presentable in `K`. (README §1.2.4; Positselski, Thm 3.1.) -/
theorem isCardinalAccessibleCategory_equifier (κ l : Cardinal.{w}) [Fact κ.IsRegular]
    (hl : Cardinal.aleph0 ≤ l) (hlκ : l < κ)
    [IsCardinalAccessibleCategory K κ] [IsCardinalAccessibleCategory L κ]
    [HasColimitsOfShape l.ord.ToType K] [HasColimitsOfShape l.ord.ToType L]
    [F.IsCardinalAccessible κ] [G.IsCardinalAccessible κ]
    [PreservesColimitsOfShape l.ord.ToType F] [PreservesColimitsOfShape l.ord.ToType G]
    [F.PreservesCardinalPresentable κ] (φ ψ : F ⟶ G) :
    IsCardinalAccessibleCategory (equifier φ ψ).FullSubcategory κ ∧
      ∀ X : (equifier φ ψ).FullSubcategory,
        IsCardinalPresentable X κ ↔ IsCardinalPresentable X.obj κ := by
  sorry

/-- The equifier of two natural transformations between accessible functors of accessible categories
is accessible. (README §6.1.1; Positselski, Cor. 9.2.) -/
theorem isAccessibleCategory_equifier [IsAccessibleCategory.{w} K] [IsAccessibleCategory.{w} L]
    [F.IsAccessible.{w}] [G.IsAccessible.{w}] (φ ψ : F ⟶ G) :
    IsAccessibleCategory.{w} (equifier φ ψ).FullSubcategory := by
  sorry

end Equifier

/-! ## Layer 2: inserters -/

section Inserter

variable {K : Type u} [Category.{v} K] {L : Type u'} [Category.{v'} L]

/-- Under `(κ, λ)`, if `F` preserves κ-presentable objects, the inserter is κ-accessible and
`(X, ψ)` is κ-presentable exactly when `X` is. (README §2.1.4; Positselski, Thm 4.1.) -/
theorem isCardinalAccessibleCategory_inserter (κ l : Cardinal.{w}) [Fact κ.IsRegular]
    (hl : Cardinal.aleph0 ≤ l) (hlκ : l < κ)
    [IsCardinalAccessibleCategory K κ] [IsCardinalAccessibleCategory L κ]
    [HasColimitsOfShape l.ord.ToType K] [HasColimitsOfShape l.ord.ToType L]
    (F G : K ⥤ L) [F.IsCardinalAccessible κ] [G.IsCardinalAccessible κ]
    [PreservesColimitsOfShape l.ord.ToType F] [PreservesColimitsOfShape l.ord.ToType G]
    [F.PreservesCardinalPresentable κ] :
    IsCardinalAccessibleCategory (Inserter F G) κ ∧
      ∀ X : Inserter F G, IsCardinalPresentable X κ ↔ IsCardinalPresentable X.obj κ := by
  sorry

/-- The inserter of two accessible functors between accessible categories is accessible. (README
§6.1.1; Positselski, Cor. 9.2.) -/
theorem isAccessibleCategory_inserter [IsAccessibleCategory.{w} K] [IsAccessibleCategory.{w} L]
    (F G : K ⥤ L) [F.IsAccessible.{w}] [G.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (Inserter F G) := by
  sorry

end Inserter

/-! ## Layer 3: pseudopullbacks and isofibrations -/

section Pullback

variable {A : Type u} [Category.{v} A] {B : Type u'} [Category.{v'} B] {C : Type u''}
  [Category.{v''} C]

/-- Under `(κ, λ)`, if `F` and `G` preserve κ-presentable objects, the pseudopullback is
κ-accessible and a triple `(a, c, θ)` is κ-presentable exactly when `a` and `c` are. (README §3.1.1;
Positselski, Cor. 5.1.) -/
theorem isCardinalAccessibleCategory_categoricalPullback (κ l : Cardinal.{w}) [Fact κ.IsRegular]
    (hl : Cardinal.aleph0 ≤ l) (hlκ : l < κ)
    [IsCardinalAccessibleCategory A κ] [IsCardinalAccessibleCategory B κ]
    [IsCardinalAccessibleCategory C κ] [HasColimitsOfShape l.ord.ToType A]
    [HasColimitsOfShape l.ord.ToType B] [HasColimitsOfShape l.ord.ToType C]
    (F : A ⥤ B) (G : C ⥤ B) [F.IsCardinalAccessible κ] [G.IsCardinalAccessible κ]
    [PreservesColimitsOfShape l.ord.ToType F] [PreservesColimitsOfShape l.ord.ToType G]
    [F.PreservesCardinalPresentable κ] [G.PreservesCardinalPresentable κ] :
    IsCardinalAccessibleCategory (CategoricalPullback F G) κ ∧
      ∀ X : CategoricalPullback F G,
        IsCardinalPresentable X κ ↔
          IsCardinalPresentable X.fst κ ∧ IsCardinalPresentable X.snd κ := by
  sorry

/-- The pseudopullback of accessible functors between accessible categories is accessible. (README
§6.1.1; Positselski, Cor. 9.2.) -/
theorem isAccessibleCategory_categoricalPullback [IsAccessibleCategory.{w} A]
    [IsAccessibleCategory.{w} B] [IsAccessibleCategory.{w} C] (F : A ⥤ B) (G : C ⥤ B)
    [F.IsAccessible.{w}] [G.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (CategoricalPullback F G) := by
  sorry

/-- A functor is an isofibration when every isomorphism out of the image of an object lifts to an
isomorphism out of that object. (README §3.2.1.) -/
def Functor.IsIsofibration (P : A ⥤ B) : Prop :=
  ∀ (a : A) (b : B) (i : P.obj a ≅ b), ∃ (a' : A) (j : a ≅ a') (h : P.obj a' = b),
    i = P.mapIso j ≪≫ eqToIso h

/-- The inclusion of a replete full subcategory is an isofibration. (README §3.2.1.) This holds by
unfolding `Functor.IsIsofibration`; it is stated as a sanity check on that definition, and it is the
instance README §6.2.1 uses. -/
theorem Functor.isIsofibration_ι (P : ObjectProperty A) [P.IsClosedUnderIsomorphisms] :
    Functor.IsIsofibration P.ι := by
  sorry

end Pullback

/-! ## Layer 5: algebras and coalgebras -/

section Algebra

variable {C : Type u} [Category.{v} C]

/-- An algebra for a pointed endofunctor `(R, η)`: an object `X` with a retraction `R X ⟶ X` of
`η_X`. (README §5.1.2.) -/
structure PointedEndofunctor.Algebra (R : C ⥤ C) (η : 𝟭 C ⟶ R) where
  /-- The underlying object. -/
  obj : C
  /-- The structure map. -/
  str : R.obj obj ⟶ obj
  unit : η.app obj ≫ str = 𝟙 obj

namespace PointedEndofunctor.Algebra

variable {R : C ⥤ C} {η : 𝟭 C ⟶ R}

/-- A morphism of algebras for a pointed endofunctor: a map of underlying objects commuting with the
structure maps. -/
@[ext]
structure Hom (A B : PointedEndofunctor.Algebra R η) where
  /-- The underlying morphism. -/
  f : A.obj ⟶ B.obj
  comm : R.map f ≫ B.str = A.str ≫ f

instance : Category (PointedEndofunctor.Algebra R η) where
  Hom := Hom
  id A := ⟨𝟙 A.obj, by simp⟩
  comp u v := ⟨u.f ≫ v.f, by rw [Functor.map_comp, Category.assoc, v.comm, reassoc_of% u.comm]⟩
  id_comp u := Hom.ext (Category.id_comp u.f)
  comp_id u := Hom.ext (Category.comp_id u.f)
  assoc u v x := Hom.ext (Category.assoc u.f v.f x.f)

end PointedEndofunctor.Algebra

/-- A coalgebra for a copointed endofunctor `(L, ε)`: an object `X` with a section `X ⟶ L X` of
`ε_X`. (README §5.1.2.) -/
structure CopointedEndofunctor.Coalgebra (L : C ⥤ C) (ε : L ⟶ 𝟭 C) where
  /-- The underlying object. -/
  obj : C
  /-- The structure map. -/
  str : obj ⟶ L.obj obj
  counit : str ≫ ε.app obj = 𝟙 obj

namespace CopointedEndofunctor.Coalgebra

variable {L : C ⥤ C} {ε : L ⟶ 𝟭 C}

/-- A morphism of coalgebras for a copointed endofunctor: a map of underlying objects commuting with
the structure maps. -/
@[ext]
structure Hom (A B : CopointedEndofunctor.Coalgebra L ε) where
  /-- The underlying morphism. -/
  f : A.obj ⟶ B.obj
  comm : A.str ≫ L.map f = f ≫ B.str

instance : Category (CopointedEndofunctor.Coalgebra L ε) where
  Hom := Hom
  id A := ⟨𝟙 A.obj, by simp⟩
  comp u v := ⟨u.f ≫ v.f, by rw [Functor.map_comp, reassoc_of% u.comm, v.comm, Category.assoc]⟩
  id_comp u := Hom.ext (Category.id_comp u.f)
  comp_id u := Hom.ext (Category.comp_id u.f)
  assoc u v x := Hom.ext (Category.assoc u.f v.f x.f)

end CopointedEndofunctor.Coalgebra

variable [IsAccessibleCategory.{w} C]

/-- Coalgebras for an accessible endofunctor form an accessible category. (README §6.1.1.) -/
theorem isAccessibleCategory_endofunctorCoalgebra (T : C ⥤ C) [T.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (Endofunctor.Coalgebra T) := by
  sorry

/-- Coalgebras for an accessible copointed endofunctor form an accessible category. (README
§6.1.1.) -/
theorem isAccessibleCategory_copointedEndofunctorCoalgebra {T : C ⥤ C} [T.IsAccessible.{w}]
    (ε : T ⟶ 𝟭 C) : IsAccessibleCategory.{w} (CopointedEndofunctor.Coalgebra T ε) := by
  sorry

/-- Coalgebras for an accessible comonad form an accessible category. (README §6.1.1.) -/
theorem isAccessibleCategory_comonadCoalgebra (T : Comonad C) [T.toFunctor.IsAccessible.{w}] :
    IsAccessibleCategory.{w} T.Coalgebra := by
  sorry

/-- Algebras for an accessible endofunctor form an accessible category. (README §6.1.1.) -/
theorem isAccessibleCategory_endofunctorAlgebra (T : C ⥤ C) [T.IsAccessible.{w}] :
    IsAccessibleCategory.{w} (Endofunctor.Algebra T) := by
  sorry

/-- Algebras for an accessible pointed endofunctor form an accessible category. (README §6.1.1.) -/
theorem isAccessibleCategory_pointedEndofunctorAlgebra {T : C ⥤ C} [T.IsAccessible.{w}]
    (η : 𝟭 C ⟶ T) : IsAccessibleCategory.{w} (PointedEndofunctor.Algebra T η) := by
  sorry

/-- Algebras for an accessible monad form an accessible category. (README §6.1.1; Adámek–Rosický,
Thm 2.78.) -/
theorem isAccessibleCategory_monadAlgebra (T : Monad C) [T.toFunctor.IsAccessible.{w}] :
    IsAccessibleCategory.{w} T.Algebra := by
  sorry

end Algebra

/-! ## Layer 6: preimages of accessibly embedded subcategories -/

section Preimage

variable {K : Type u} [Category.{v} K] {M : Type u'} [Category.{v'} M]
  [IsAccessibleCategory.{w} K] [IsAccessibleCategory.{w} M] (F : K ⥤ M) [F.IsAccessible.{w}]
  (P : ObjectProperty M) [P.IsClosedUnderIsomorphisms] [IsAccessibleCategory.{w} P.FullSubcategory]

/-- The preimage of an accessible, accessibly embedded replete full subcategory under an accessible
functor is accessible. (README §6.2.1; Adámek–Rosický, Rem. 2.50.) -/
theorem isAccessibleCategory_inverseImage (κ : Cardinal.{w}) [Fact κ.IsRegular]
    [P.IsClosedUnderCardinalFilteredColimits κ] :
    IsAccessibleCategory.{w} (P.inverseImage F).FullSubcategory := by
  sorry

/-- The preimage of an accessible, accessibly embedded replete full subcategory under an accessible
functor is accessibly embedded. (README §6.2.1; Adámek–Rosický, Rem. 2.50.) -/
theorem exists_isClosedUnderCardinalFilteredColimits_inverseImage (κ : Cardinal.{w})
    [Fact κ.IsRegular] [P.IsClosedUnderCardinalFilteredColimits κ] :
    ∃ (μ : Cardinal.{w}) (_ : Fact μ.IsRegular),
      (P.inverseImage F).IsClosedUnderCardinalFilteredColimits μ := by
  sorry

end Preimage

/-! ## Layer 7: locally presentable categories -/

section LocallyPresentable

variable (C : Type u) [Category.{v} C] {D : Type u'} [Category.{v'} D]

/-- A locally presentable category is complete. (README §7.1.1; Adámek–Rosický, Cor. 1.28.) -/
theorem hasLimitsOfSize_of_isLocallyPresentable [IsLocallyPresentable.{w} C] :
    HasLimitsOfSize.{w, w} C := by
  sorry

/-- An accessible category is complete exactly when it is cocomplete. (README §7.1.3;
Adámek–Rosický, Cor. 2.47.) -/
theorem hasLimitsOfSize_iff_hasColimitsOfSize [IsAccessibleCategory.{w} C] :
    HasLimitsOfSize.{w, w} C ↔ HasColimitsOfSize.{w, w} C := by
  sorry

variable {C}

/-- A functor from a locally presentable category to a locally small category is a left adjoint
exactly when it preserves small colimits. (README §7.1.2; Adámek–Rosický, Thm 1.66.) -/
theorem isLeftAdjoint_iff_preservesColimitsOfSize [IsLocallyPresentable.{w} C]
    [LocallySmall.{w} D] (F : C ⥤ D) :
    F.IsLeftAdjoint ↔ PreservesColimitsOfSize.{w, w} F := by
  sorry

/-- A functor between locally presentable categories is a right adjoint exactly when it is
accessible and preserves small limits. (README §7.1.2; Adámek–Rosický, Thm 1.66.) -/
theorem isRightAdjoint_iff_isAccessible_and_preservesLimitsOfSize [IsLocallyPresentable.{w} C]
    [IsLocallyPresentable.{w} D] (G : D ⥤ C) :
    G.IsRightAdjoint ↔ G.IsAccessible.{w} ∧ PreservesLimitsOfSize.{w, w} G := by
  sorry

end LocallyPresentable

end TauCetiRoadmap.ModelCategoryTheory.AccessibleLimits
