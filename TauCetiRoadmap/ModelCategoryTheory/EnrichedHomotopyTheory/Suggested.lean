module

public import Mathlib
public import TauCetiRoadmap.EnrichedCategories.Suggested
public import TauCetiRoadmap.ModelCategoryTheory.KanQuillen.Suggested

/-!
# Homotopy theory of enriched categories and enriched diagrams: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib,
the `Suggested.lean` of the roadmap EnrichedCategories, for its instance
`TauCetiRoadmap.EnrichedCategories.enrichedCatCategory`, the category `Cat(V)` of the Conventions on
Mathlib's `EnrichedCat V` (Tau Ceti's `CategoryTheory.EnrichedCat.category`, at Tau Ceti `main`, not
yet at the pinned revision), and Part KanQuillen's `Suggested.lean`, for its class
`KanQuillen.IsWeakHomotopyEquivalence` of weak homotopy equivalences of simplicial sets.

The file contains:
* for simplicial categories: `IsInverseInHomotopyCategory` and `IsoInHomotopyCategory`, describing
  isomorphisms of `π₀ C` through vertices of mapping spaces (Conventions; Tau Ceti's
  `TauCeti.SimplicialHomotopyCategory`, at Tau Ceti `main`, not yet at the pinned revision);
  `IsDwyerKanEquivalence` (Conventions, §2.2.2), with the class of morphisms
  `dwyerKanEquivalences`; `IsLocalTrivialFibrationSurjective` with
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

/-- Vertices `f : X ⟶ Y` and `g : Y ⟶ X` of the mapping spaces of a simplicial category are inverse in
its homotopy category `π₀ C`: both composites lie in the components of the identities. (README,
Conventions.) -/
def IsInverseInHomotopyCategory {X Y : C} (f : (X ⟶[SSet.{u}] Y) _⦋0⦌)
    (g : (Y ⟶[SSet.{u}] X) _⦋0⦌) : Prop :=
  SSet.π₀.mk ((eComp SSet.{u} X Y X).app (op ⦋0⦌) (f, g)) =
      SSet.π₀.mk ((eId SSet.{u} X).app (op ⦋0⦌) PUnit.unit) ∧
    SSet.π₀.mk ((eComp SSet.{u} Y X Y).app (op ⦋0⦌) (g, f)) =
      SSet.π₀.mk ((eId SSet.{u} Y).app (op ⦋0⦌) PUnit.unit)

/-- Two objects of a simplicial category are isomorphic in its homotopy category `π₀ C`. (README,
Conventions.) -/
def IsoInHomotopyCategory (X Y : C) : Prop :=
  ∃ (f : (X ⟶[SSet.{u}] Y) _⦋0⦌) (g : (Y ⟶[SSet.{u}] X) _⦋0⦌), IsInverseInHomotopyCategory f g

/-- A simplicial functor is a *Dwyer–Kan equivalence* when every map of mapping spaces is a weak
homotopy equivalence of Part KanQuillen and every object of the target is isomorphic in the homotopy
category to an object in the image. (README, Conventions, §2.2.2; Muro, §1.) -/
class IsDwyerKanEquivalence (F : EnrichedFunctor SSet.{u} C D) : Prop where
  /-- Every map of mapping spaces is a weak homotopy equivalence. -/
  isWeakHomotopyEquivalence_map (X Y : C) : KanQuillen.IsWeakHomotopyEquivalence (F.map X Y)
  /-- Every object of the target is isomorphic in the homotopy category to an object in the image. -/
  essSurj (Y : D) : ∃ X : C, IsoInHomotopyCategory (F.obj X) Y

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

/-- The isomorphism lifting property (README §4.1.1): every isomorphism of the homotopy category of the
target out of `F.obj X`, given by inverse vertices `f`, `g`, lifts to an isomorphism out of `X` whose
image has the component of `f`. -/
def HasIsoLifting (F : EnrichedFunctor SSet.{u} C D) : Prop :=
  ∀ (X : C) (Y : D) (f : (F.obj X ⟶[SSet.{u}] Y) _⦋0⦌) (g : (Y ⟶[SSet.{u}] F.obj X) _⦋0⦌),
    IsInverseInHomotopyCategory f g →
      ∃ (X' : C) (f' : (X ⟶[SSet.{u}] X') _⦋0⦌) (g' : (X' ⟶[SSet.{u}] X) _⦋0⦌)
        (h : F.obj X' = Y),
        IsInverseInHomotopyCategory f' g' ∧
          SSet.π₀.mk (cast (congrArg (fun Z ↦ (F.obj X ⟶[SSet.{u}] Z) _⦋0⦌) h)
            ((F.map X X').app (op ⦋0⦌) f')) = SSet.π₀.mk f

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
