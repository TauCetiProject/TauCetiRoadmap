module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# The Kan–Quillen model structure: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib
and, from the pinned Tau Ceti, the homotopy groups `SSet.KanComplex.π` of Kan complexes, the
weakly contractible simplicial sets `SSet.IsWeaklyContractible`, and the realization weak
equivalences, the scoped instance `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences`,
which is active here since `SSet.modelCategoryQuillen` is open.

Cofibrations are the monomorphisms and fibrations the Kan fibrations, Mathlib's scoped classes in
`SSet.modelCategoryQuillen`. Weak equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence`,
which is in Tau Ceti `main` after the pinned revision `2fd255d` (file
`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`) and not at the pin. This
file therefore restates that definition as `IsWeakHomotopyEquivalence` below, with the same body,
and the statements are to be read with Tau Ceti's class in its place.

The file contains that class and the class of morphisms `weakHomotopyEquivalences`, and states,
each admitted with `sorry`: the existence of the model structure (README §1.2.1, §2.3.2), the
characterizations of trivial fibrations and of anodyne extensions (§2.3.2), left properness
(§1.2.2), right properness (§2.3.1), Whitehead's theorem for Kan complexes (§3.2.3), stability
under filtered colimits (§3.3.2), the simplexwise criterion (§3.4.1) and the comparison with the
realization weak equivalences (§6.1.1). The fibrant objects of
the model structure are the Kan complexes by Mathlib's definition of `SSet.KanComplex`, once its
fibrations are Mathlib's.

Headline statements not stated here, with what is missing at the pins:
* combinatoriality (§1.2.2): no class of combinatorial model categories exists at the pins (Part
  ModelCategories §4.1.1 defines one); for this structure its content is that the cofibrations
  are `modelCategoryQuillen.I.rlp.llp`, Tau Ceti's `SSet.modelCategoryQuillen.llp_rlp_I` after
  the pin, and the trivial cofibrations `modelCategoryQuillen.J.rlp.llp`, Mathlib's
  `SSet.anodyneExtensions_eq_llp_rlp` with `anodyneExtensions_eq` below;
* the second clause of §3.2.3, through `Ex^∞`: `SSet.exInfty` (§2.2.1) is built from the
  last-vertex map, which is not at the pin;
* the connectivity of diagonals (§4.4.3): it needs the `n`-connective maps of §4.1.2, defined
  through `SSet.exInfty`;
* the hypercover statement (§4.4.4): it needs the matching objects of an augmented simplicial
  object, whose matching object in degree 1 is a fiber product over the augmentation; the pinned
  `CategoryTheory.SimplicialObject.matchingMap` is for simplicial objects without augmentation.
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

/-- Weak homotopy equivalences are stable under filtered colimits. (README §3.3.2; Kerodon,
Prop. 3.2.8.3.) -/
theorem isStableUnderFilteredColimits_weakHomotopyEquivalences :
    weakHomotopyEquivalences.{u}.IsStableUnderFilteredColimits.{u, u} := by
  sorry

/-- Whitehead's theorem: a map of Kan complexes is a weak homotopy equivalence exactly when it
induces a bijection on `π₀` and a bijection on `π (n + 1)` at every vertex. (README §3.2.3;
Kerodon, Thm 3.2.7.1; Cisinski, Cor. 3.8.14.) -/
theorem isWeakHomotopyEquivalence_iff_bijective_mapπ {X Y : SSet.{u}} [KanComplex X]
    [KanComplex Y] (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ Function.Bijective (mapπ₀ f) ∧
      ∀ (n : ℕ) (x : X _⦋0⦌),
        Function.Bijective (KanComplex.π.map (n := n + 1) f (rfl : f.app _ x = _)) := by
  sorry

/-- The simplexwise criterion: a map whose pullback along every simplex of its target is weakly
contractible is a weak homotopy equivalence. (README §3.4.1; Kerodon, Cor. 3.4.2.17.) -/
theorem isWeakHomotopyEquivalence_of_isWeaklyContractible_pullback {X S : SSet.{u}} (p : X ⟶ S)
    (h : ∀ (k : ℕ) (σ : Δ[k] ⟶ S) (P : SSet.{u}) (fst : P ⟶ Δ[k]) (snd : P ⟶ X),
      IsPullback fst snd σ p → IsWeaklyContractible P) :
    IsWeakHomotopyEquivalence p := by
  sorry

/-- A map of simplicial sets is a weak homotopy equivalence exactly when its geometric
realization is a weak homotopy equivalence, that is, exactly when it is a weak equivalence for
Tau Ceti's scoped `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences`. (README §6.1.1;
Kerodon, Cor. 3.6.4.3.) -/
theorem isWeakHomotopyEquivalence_iff_weakEquivalence {X Y : SSet.{u}} (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ HomotopicalAlgebra.WeakEquivalence f := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.KanQuillen
