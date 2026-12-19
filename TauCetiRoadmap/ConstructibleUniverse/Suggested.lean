module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFC
public import TauCeti.ModelTheory.SetTheory.ZFSet

/-!
# Gödel's constructible universe: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is stated for an arbitrary universe `u`. `definableSubsets`, `constructible` and
`ordinalOf` restate the definitions of the AdmissibleSets roadmap (its §§0.3 and 2.1) under its
names; its declarations replace them. The namespace `Restated` restates, under their names, the
definitions of TransitiveModelsAndAbsoluteness that the statements use (transitive classes, the
structure on a class, cardinals in a class and inner models, its §§0.1, 0.2 and 2.4) and the
measurable cardinals of MeasurableCardinalsAndUltrapowers (its §1.2); the declarations of those
roadmaps replace them.

The well-order of README 2.1 is stated through its properties and the sentence `V = L` of
README 1.4 through its existence.

README 1.3 and 1.4 state absoluteness and the axiom of constructibility for transitive classes
and sets satisfying Kripke–Platek set theory, and README 1.3 describes the sets that such a class
believes constructible through the formula for `y = L_α` of AdmissibleSets §2.3. These forms are
not statable at the pins, which have neither AdmissibleSets' theory `KP.theory` nor that formula.
`constructible_mem_of_model_zf` and `exists_constructibility_sentence` are stated for transitive
models of ZF, which satisfy `KP.theory` by README 1.3, and the clause on the sets a class believes
constructible is not stated.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.ConstructibleUniverse

open FirstOrder FirstOrder.Language Cardinal Ordinal

/-! ## Restated from TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers -/

namespace Restated

/-- A class is transitive when it contains every member of each of its members
(TransitiveModelsAndAbsoluteness §0.1). -/
def ZFClass.IsTransitive (C : ZFClass.{u}) : Prop :=
  ∀ ⦃x⦄, x ∈ C → ∀ ⦃y⦄, y ∈ x → y ∈ C

/-- The elements of a class form a structure for the language of set theory, with membership
inherited from `ZFSet` (TransitiveModelsAndAbsoluteness §0.1). -/
instance instStructureClass (C : Set ZFSet.{u}) : Language.set.Structure C where
  RelMap | .mem => fun x ↦ (x 0 : ZFSet.{u}) ∈ (x 1 : ZFSet.{u})

/-- `α` is a cardinal in the class `C`: `C` contains no injection of `α` into a smaller ordinal
(TransitiveModelsAndAbsoluteness §0.2). -/
def IsCardinalIn (C : Set ZFSet.{u}) (α : Ordinal.{u}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet β.toZFSet f

/-- An inner model: a transitive class containing all ordinals and satisfying ZF
(TransitiveModelsAndAbsoluteness §2.4). -/
structure IsInnerModel (C : Set ZFSet.{u}) : Prop where
  isTransitive : ZFClass.IsTransitive C
  toZFSet_mem : ∀ α : Ordinal.{u}, α.toZFSet ∈ C
  model_zf : C ⊨ Theory.zf

/-- A measurable cardinal: an uncountable cardinal `κ` carrying a nonprincipal `κ`-complete
ultrafilter (MeasurableCardinalsAndUltrapowers §1.2). -/
def IsMeasurable (κ : Cardinal.{u}) : Prop :=
  ℵ₀ < κ ∧ ∃ U : Ultrafilter κ.ord.ToType,
    CardinalInterFilter (U : Filter κ.ord.ToType) κ ∧ ∀ a, U ≠ pure a

end Restated

open Restated

/-! ## Restated from AdmissibleSets -/

/-- `Def(X)`: the subsets of `X` definable over `(X, ∈)` with parameters (AdmissibleSets §2.1). -/
noncomputable def definableSubsets (X : ZFSet.{u}) : ZFSet.{u} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{u}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- The constructible hierarchy `L_α` (AdmissibleSets §2.1). -/
noncomputable def constructible (α : Ordinal.{u}) : ZFSet.{u} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- The ordinal of a set (AdmissibleSets §0.3). -/
noncomputable def ordinalOf (A : ZFSet.{u}) : Ordinal.{u} :=
  sInf {α | α.toZFSet ∉ A}

/-! ## Layer 0: the constructible hierarchy -/

/-- README 0.1. -/
theorem card_definableSubsets {X : ZFSet.{u}} (hX : ℵ₀ ≤ X.card) :
    (definableSubsets X).card = X.card := sorry

/-- README 0.2. -/
theorem constructible_mem_constructible_succ (α : Ordinal.{u}) :
    constructible α ∈ constructible (Order.succ α) := sorry

/-- README 0.2. -/
theorem card_constructible {α : Ordinal.{u}} (hα : ω ≤ α) :
    (constructible α).card = α.card := sorry

/-- The constructible universe `L` (README 0.3). -/
def constructibleUniverse : Set ZFSet.{u} :=
  {x | ∃ α, x ∈ constructible α}

/-- The constructible rank: the least `α` with `x ∈ L_{α+1}` (README 0.3). -/
noncomputable def constructibleRank (x : ZFSet.{u}) : Ordinal.{u} :=
  sInf {α | x ∈ constructible (Order.succ α)}

/-- The successor of `κ` among the cardinals of `L` (README Conventions). -/
noncomputable def constructibleSucc (κ : Ordinal.{u}) : Ordinal.{u} :=
  sInf {μ | κ < μ ∧ IsCardinalIn constructibleUniverse μ}

/-- README 0.3. -/
theorem isTransitiveClass_constructibleUniverse :
    ZFClass.IsTransitive constructibleUniverse.{u} := sorry

/-- README 0.3. -/
theorem mem_constructible_iff {x : ZFSet.{u}} {α : Ordinal.{u}} :
    x ∈ constructible α ↔ x ∈ constructibleUniverse ∧ constructibleRank x < α := sorry

/-! ## Layer 1: `L` as an inner model -/

/-- Reflection for `L` (README 1.1). -/
theorem isClub_setOf_constructible_elementary :
    IsClub {β : Ordinal.{u} | ∃ f : constructible β ↪ₑ[Language.set] constructibleUniverse,
      ∀ x, (f x : ZFSet.{u}) = x} := sorry

/-- `L` is an inner model (README 1.2). -/
theorem isInnerModel_constructibleUniverse : IsInnerModel constructibleUniverse.{u} := sorry

/-- Absoluteness of the hierarchy (README 1.3), in the form for transitive models of ZF. -/
theorem constructible_mem_of_model_zf {M : Set ZFSet.{u}} (hM : ZFClass.IsTransitive M)
    [M ⊨ Theory.zf] {α : Ordinal.{u}} (hα : α.toZFSet ∈ M) : constructible α ∈ M := sorry

/-- Minimality of `L` (README 1.3). -/
theorem constructibleUniverse_subset {M : Set ZFSet.{u}} (hM : IsInnerModel M) :
    constructibleUniverse ⊆ M := sorry

/-- The axiom of constructibility (README 1.4), in the form for transitive models of ZF. -/
theorem exists_constructibility_sentence :
    ∃ σ : Language.set.Sentence,
      (∀ A : ZFSet.{u}, A.IsTransitive → A ⊨ Theory.zf →
        (A ⊨ σ ↔ A = constructible (ordinalOf A))) ∧
      (∀ M : Set ZFSet.{u}, IsInnerModel M → (M ⊨ σ ↔ M = constructibleUniverse)) := sorry

/-! ## Layer 2: the canonical well-order -/

/-- The properties of the canonical well-order `<_L` (README 2.1). -/
theorem exists_constructible_wellOrder :
    ∃ r : ZFSet.{u} → ZFSet.{u} → Prop,
      IsWellOrder constructibleUniverse (fun x y => r x.1 y.1) ∧
      (∀ x ∈ constructibleUniverse, ∀ y ∈ constructibleUniverse,
        constructibleRank x < constructibleRank y → r x y) ∧
      (∀ y ∈ constructibleUniverse, ∃ s ∈ constructibleUniverse,
        ∀ x, x ∈ s ↔ x ∈ constructibleUniverse ∧ r x y) ∧
      (∀ α, ∃ s ∈ constructibleUniverse, ∀ z, z ∈ s ↔
        ∃ x ∈ constructible α, ∃ y ∈ constructible α, r x y ∧ z = ZFSet.pair x y) ∧
      ∃ ψ : Language.set.Formula (Fin 2), ∀ δ : Ordinal.{u}, Order.IsSuccLimit δ → ω < δ →
        ∀ x y : constructible δ, ψ.Realize ![x, y] ↔ r x y := sorry

/-- `L` satisfies ZFC (README 2.2). -/
theorem constructibleUniverse_model_zfc : constructibleUniverse.{u} ⊨ Theory.zfc := sorry

/-- Inside `L`, `L_α` is the image of `α` for infinite `α` (README 2.2). -/
theorem exists_isSurjFunc_constructible {α : Ordinal.{u}} (hα : ω ≤ α) :
    ∃ f ∈ constructibleUniverse, ZFSet.IsSurjFunc α.toZFSet (constructible α) f := sorry

/-! ## Layer 3: condensation and the power sets of `L` -/

/-- Constructible subsets of an infinite ordinal `α` lie in `L_{|α|⁺}` (README 3.2). -/
theorem mem_constructible_succ_card {α : Ordinal.{u}} (hα : ω ≤ α) {x : ZFSet.{u}}
    (hx : x ∈ constructibleUniverse) (hxα : x ⊆ α.toZFSet) :
    x ∈ constructible (Order.succ α.card).ord := sorry

/-- The same bound computed in `L` (README 3.2). -/
theorem mem_constructible_constructibleSucc {κ : Ordinal.{u}} (hκ : ω ≤ κ)
    (hcard : IsCardinalIn constructibleUniverse κ) {x : ZFSet.{u}}
    (hx : x ∈ constructibleUniverse) (hxκ : x ⊆ κ.toZFSet) :
    x ∈ constructible (constructibleSucc κ) := sorry

/-- GCH in `L` (README 3.3): `L` contains a bijection between its set of subsets of `κ` and its
successor cardinal of `κ`. -/
theorem exists_bijection_powerset_constructibleSucc {κ : Ordinal.{u}} (hκ : ω ≤ κ)
    (hcard : IsCardinalIn constructibleUniverse κ) :
    ∃ f ∈ constructibleUniverse,
      ZFSet.IsInjFunc (ZFSet.sep (· ∈ constructibleUniverse) κ.toZFSet.powerset)
          (constructibleSucc κ).toZFSet f ∧
        ZFSet.IsSurjFunc (ZFSet.sep (· ∈ constructibleUniverse) κ.toZFSet.powerset)
          (constructibleSucc κ).toZFSet f := sorry

/-- `V = L` implies GCH (README 3.3). -/
theorem two_power_eq_succ_of_forall_mem (hVL : ∀ x : ZFSet.{u}, x ∈ constructibleUniverse)
    {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) : 2 ^ κ = Order.succ κ := sorry

/-- `V = L` implies diamond on every stationary subset of a regular uncountable cardinal
(README 3.4). -/
theorem exists_diamond_of_forall_mem (hVL : ∀ x : ZFSet.{u}, x ∈ constructibleUniverse)
    {κ : Cardinal.{u}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ) {S : Set (Set.Iio κ.ord)}
    (hS : IsStationary S) :
    ∃ A : Set.Iio κ.ord → Set Ordinal.{u}, (∀ α, A α ⊆ Set.Iio α.1) ∧
      ∀ X : Set Ordinal.{u}, X ⊆ Set.Iio κ.ord →
        IsStationary (S ∩ {α | X ∩ Set.Iio α.1 = A α}) := sorry

/-! ## Layer 4: measurable cardinals and `L` -/

/-- Scott's theorem (README 4.1). -/
theorem exists_not_mem_of_isMeasurable {κ : Cardinal.{u}}
    (hκ : IsMeasurable κ) :
    ∃ x : ZFSet.{u}, x ∉ constructibleUniverse := sorry

end TauCetiRoadmap.ConstructibleUniverse
