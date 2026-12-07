module

public import Mathlib

/-!
# The Kan–Quillen model structure: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It states the
existence of the Kan–Quillen model structure and its main properties, each admitted with `sorry`.
Cofibrations are the monomorphisms and fibrations the Kan fibrations, Mathlib's scoped classes in
`SSet.modelCategoryQuillen`. Weak equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`;
this file imports only Mathlib, so it restates that definition as `IsWeakHomotopyEquivalence`
below, and the statements are to be read with Tau Ceti's class in its place.
-/

public section

open CategoryTheory Limits MorphismProperty HomotopicalAlgebra Simplicial Opposite
open SSet SSet.modelCategoryQuillen

universe u

namespace TauCetiRoadmap.ModelCategoryTheory.KanQuillen

/-- A map `f : X ⟶ Y` of simplicial sets is a weak homotopy equivalence if, for every Kan complex
`Z`, precomposition with `f` induces a bijection `π₀ Fun(Y, Z) → π₀ Fun(X, Z)`. This is the
definition of Tau Ceti's `SSet.IsWeakHomotopyEquivalence`, stated against Mathlib alone. (README,
Conventions; Kerodon, Def. 3.1.7.12.) -/
class IsWeakHomotopyEquivalence {X Y : SSet.{u}} (f : X ⟶ Y) : Prop where
  bijective_mapπ₀_pre_app (Z : SSet.{u}) [KanComplex Z] :
    Function.Bijective (mapπ₀ ((MonoidalClosed.pre f).app Z))

/-- The weak homotopy equivalences, as a class of morphisms. (README, Conventions; Kerodon,
Def. 3.1.7.12.) -/
def weakHomotopyEquivalences : MorphismProperty SSet.{u} :=
  fun _ _ f ↦ IsWeakHomotopyEquivalence f

/-- The Kan–Quillen model structure exists: cofibrations the monomorphisms, weak equivalences the
weak homotopy equivalences, fibrations the Kan fibrations. (README §1.2.1, §2.3.2; Cisinski,
Thms 3.1.8, 3.1.29.) -/
theorem exists_modelCategoryKanQuillen :
    ∃ M : ModelCategory SSet.{u},
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = weakHomotopyEquivalences.{u} ∧
        @cofibrations _ _ M.categoryWithCofibrations = monomorphisms SSet.{u} ∧
        @fibrations _ _ M.categoryWithFibrations = fibrations SSet.{u} := by
  sorry

/-- The maps with the right lifting property against all monomorphisms are exactly the Kan
fibrations that are weak homotopy equivalences. (README §2.3.2; Cisinski, Thm 3.1.29.) -/
theorem rlp_monomorphisms_eq :
    (monomorphisms SSet.{u}).rlp = fibrations SSet.{u} ⊓ weakHomotopyEquivalences.{u} := by
  sorry

/-- The anodyne extensions are exactly the monomorphisms that are weak homotopy equivalences.
(README §2.3.2; Cisinski, Thm 3.1.29.) -/
theorem anodyneExtensions_eq :
    anodyneExtensions.{u} = monomorphisms SSet.{u} ⊓ weakHomotopyEquivalences.{u} := by
  sorry

/-- Left properness: a pushout of a weak homotopy equivalence along a monomorphism is a weak
homotopy equivalence. (README §1.2.2.) -/
theorem isWeakHomotopyEquivalence_of_isPushout {A B C D : SSet.{u}} {f : A ⟶ C} {i : A ⟶ B}
    {j : C ⟶ D} {g : B ⟶ D} (h : IsPushout f i j g) [Mono i] [IsWeakHomotopyEquivalence f] :
    IsWeakHomotopyEquivalence g := by
  sorry

/-- Right properness: a pullback of a weak homotopy equivalence along a Kan fibration is a weak
homotopy equivalence. (README §2.3.1; Cisinski, Cor. 3.1.28.) -/
theorem isWeakHomotopyEquivalence_of_isPullback {P T X S : SSet.{u}} {fst : P ⟶ T}
    {snd : P ⟶ X} {v : T ⟶ S} {p : X ⟶ S} (h : IsPullback fst snd v p) [Fibration p]
    [IsWeakHomotopyEquivalence v] : IsWeakHomotopyEquivalence snd := by
  sorry

/-- Weak homotopy equivalences are stable under filtered colimits. (README §3.3.2.) -/
theorem isStableUnderFilteredColimits_weakHomotopyEquivalences :
    weakHomotopyEquivalences.{u}.IsStableUnderFilteredColimits.{u, u} := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.KanQuillen
