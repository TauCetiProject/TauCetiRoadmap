module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialCategory.HomotopyCategory
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence
public import TauCeti.CategoryTheory.Enriched.EnrichedCat

/-!
# Homotopy theory of enriched categories and enriched diagrams: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib
and, from the pinned Tau Ceti, the instance `CategoryTheory.EnrichedCat.category`, the category
`Cat(V)` of the Conventions on Mathlib's `EnrichedCat V`; the homotopy category
`TauCeti.SimplicialHomotopyCategory` of a simplicial category, which is `π₀ C` for simplicial sets
(§2.2.2), with the functor `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`; and the class
`SSet.IsWeakHomotopyEquivalence` of weak homotopy equivalences of simplicial sets, those of Part
KanQuillen.

The file contains:
* for simplicial categories: `IsDwyerKanEquivalence` (Conventions, §2.2.2), with the class of
  morphisms `dwyerKanEquivalences`; `IsLocalTrivialFibrationSurjective` with
  `localTrivialFibrationsSurjective`, `IsLocalKanFibration`, `IsLocallyKan` and `HasIsoLifting`
  (§4.1.1);
* the headline §4.4.3, admitted with `sorry`: `exists_modelCategory_simplicialCategories`, the model
  structure on small simplicial categories with weak equivalences the Dwyer–Kan equivalences, trivial
  fibrations the local trivial fibrations surjective on objects, every fibration a local Kan fibration,
  fibrations with locally Kan target the local Kan fibrations with the isomorphism lifting property,
  and fibrant objects the locally Kan simplicial categories, stated as: the map to a terminal
  simplicial category is a fibration exactly when the source is locally Kan.

Headline statements not stated here, with what is missing at the pins:
* the general Dwyer–Kan model structure (§3.2.2) and its fibrant objects and fibrations (§4.2.1,
  §4.3.2): the monoidal structure on the homotopy category of `V` as data, through which `π₀ C` and the
  Dwyer–Kan equivalences are defined for a general `V` (Part MonoidalModelCategories §2.3.1; its
  `Suggested.lean` states only the existence of such a structure, in
  `exists_monoidalCategory_localization`);
* the projective structure and its invariance (§5.1.1, §5.3.1): a `Category` instance on `V`-functors
  with the `V`-natural transformations `CenterUnitGradedNatTrans` as morphisms, and the functor
  `V`-category `[C, M]` of EnrichedCategories §3.2.1; EnrichedCategories' `Suggested.lean` defines
  `CenterUnitGradedNatTrans` with its identity, and the components of its vertical composite with the
  statement of their naturality (`CenterUnitGradedNatTrans.vcompApp`, `vcompApp_naturality`), but
  neither of these. Also
  MonoidalModelCategories' `IsModelCategoryOver` is a model category with a left action of `V`, not a
  `V`-enriched category, so it gives no carrier for `V`-functors into a `V`-model category `M`.
-/

public section

open CategoryTheory MorphismProperty HomotopicalAlgebra Simplicial Opposite
open SSet.modelCategoryQuillen

universe u u₁ u₂

namespace TauCetiRoadmap.ModelCategoryTheory.EnrichedHomotopyTheory

section Simplicial

variable {C : Type u₁} {D : Type u₂} [EnrichedCategory SSet.{u} C] [EnrichedCategory SSet.{u} D]

/-- A simplicial functor is a *Dwyer–Kan equivalence* when every map of mapping spaces is a weak
homotopy equivalence of Part KanQuillen and every object of the target is isomorphic in the homotopy
category to an object in the image. (README, Conventions, §2.2.2; Muro, §1.) -/
class IsDwyerKanEquivalence (F : EnrichedFunctor SSet.{u} C D) : Prop where
  /-- Every map of mapping spaces is a weak homotopy equivalence. -/
  isWeakHomotopyEquivalence_map (X Y : C) : SSet.IsWeakHomotopyEquivalence (F.map X Y)
  /-- The induced functor of homotopy categories is essentially surjective. -/
  essSurj : F.mapHomotopyCategory.EssSurj

/-- A simplicial functor is surjective on objects and a trivial fibration on every mapping space.
(README §3.2.2.) -/
def IsLocalTrivialFibrationSurjective (F : EnrichedFunctor SSet.{u} C D) : Prop :=
  Function.Surjective F.obj ∧ ∀ X Y : C, (monomorphisms SSet.{u}).rlp (F.map X Y)

/-- A simplicial functor is a Kan fibration on every mapping space. (README, Conventions.) -/
def IsLocalKanFibration (F : EnrichedFunctor SSet.{u} C D) : Prop :=
  ∀ X Y : C, fibrations SSet.{u} (F.map X Y)

/-- A simplicial category whose mapping spaces are Kan complexes. (README, Conventions, §4.4.3.) -/
def IsLocallyKan (E : Type u₂) [EnrichedCategory SSet.{u} E] : Prop :=
  ∀ X Y : E, SSet.KanComplex (X ⟶[SSet.{u}] Y)

/-- The isomorphism lifting property (README §4.1.1): the functor `F.mapHomotopyCategory` of homotopy
categories is an isofibration, that is, every isomorphism of the homotopy category of the target out of
the image of an object `X` is the image of an isomorphism out of `X`. -/
def HasIsoLifting (F : EnrichedFunctor SSet.{u} C D) : Prop :=
  ∀ (X : TauCeti.SimplicialHomotopyCategory C) (Y : TauCeti.SimplicialHomotopyCategory D)
    (e : F.mapHomotopyCategory.obj X ≅ Y),
    ∃ (X' : TauCeti.SimplicialHomotopyCategory C) (e' : X ≅ X')
      (h : F.mapHomotopyCategory.obj X' = Y),
      F.mapHomotopyCategory.map e'.hom ≫ eqToHom h = e.hom

end Simplicial

/-- The Dwyer–Kan equivalences, as a class of morphisms of small simplicial categories. (README
§2.2.2.) -/
def dwyerKanEquivalences : MorphismProperty (EnrichedCat.{u, u + 1, u} SSet.{u}) :=
  fun C D F ↦ IsDwyerKanEquivalence (C := C) (D := D) F

/-- The simplicial functors that are surjective on objects and trivial fibrations on mapping spaces,
as a class of morphisms of small simplicial categories. (README §3.2.2.) -/
def localTrivialFibrationsSurjective : MorphismProperty (EnrichedCat.{u, u + 1, u} SSet.{u}) :=
  fun C D F ↦ IsLocalTrivialFibrationSurjective (C := C) (D := D) F

/-- The model structure on small simplicial categories: its weak equivalences are the Dwyer–Kan
equivalences, its trivial fibrations the local trivial fibrations surjective on objects, every fibration
is a local Kan fibration, a functor with locally Kan target is a fibration exactly when it is a local
Kan fibration with the isomorphism lifting property, and the fibrant objects are the locally Kan
simplicial categories: the map from `C` to a terminal simplicial category is a fibration exactly
when `C` is locally Kan. (README §3.2.2, §4.1.2, §4.4.3; Bergner, Thm 1.1;
HTT, Ex. A.3.2.18, Thm A.3.2.24.) -/
theorem exists_modelCategory_simplicialCategories :
    ∃ M : ModelCategory (EnrichedCat.{u, u + 1, u} SSet.{u}),
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = dwyerKanEquivalences.{u} ∧
      @fibrations _ _ M.categoryWithFibrations ⊓ @weakEquivalences _ _ M.categoryWithWeakEquivalences =
        localTrivialFibrationsSurjective.{u} ∧
      (∀ ⦃C D : EnrichedCat.{u, u + 1, u} SSet.{u}⦄ (F : C ⟶ D),
        (@fibrations _ _ M.categoryWithFibrations) F → IsLocalKanFibration (C := C) (D := D) F) ∧
      (∀ ⦃C D : EnrichedCat.{u, u + 1, u} SSet.{u}⦄ (F : C ⟶ D), IsLocallyKan D →
        ((@fibrations _ _ M.categoryWithFibrations) F ↔
          IsLocalKanFibration (C := C) (D := D) F ∧ HasIsoLifting (C := C) (D := D) F)) ∧
      (∀ (T : EnrichedCat.{u, u + 1, u} SSet.{u}) (hT : Limits.IsTerminal T)
        (C : EnrichedCat.{u, u + 1, u} SSet.{u}),
        (@fibrations _ _ M.categoryWithFibrations) (hT.from C) ↔ IsLocallyKan C) := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.EnrichedHomotopyTheory
