module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFC
public import TauCeti.ModelTheory.SetTheory.ZFSet
public import TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested
public import TauCetiRoadmap.MeasurableCardinalsAndUltrapowers.Suggested

/-!
# Gödel's constructible universe: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is in universe `0`. `definableSubsets`, `constructible` and `ordinalOf` restate the
universe-polymorphic definitions of the AdmissibleSets roadmap (its §§0.3 and 2.1) at universe `0`,
under its names; its declarations replace them. Transitive classes, the structure on a class, the
relative cardinal predicates and inner models are those of TransitiveModelsAndAbsoluteness, and
measurable cardinals those of MeasurableCardinalsAndUltrapowers, whose signatures are imported.

The well-order of README 2.1 and the Skolem hulls of README 3.1 are stated through their
properties; the sentence `V = L` of README 1.4 through its existence.
-/

@[expose] public section

namespace TauCetiRoadmap.ConstructibleUniverse

open FirstOrder FirstOrder.Language Cardinal Ordinal
open TauCetiRoadmap.TransitiveModelsAndAbsoluteness

/-! ## Restated from AdmissibleSets -/

/-- `Def(X)`: the subsets of `X` definable over `(X, ∈)` with parameters (AdmissibleSets §2.1). -/
noncomputable def definableSubsets (X : ZFSet.{0}) : ZFSet.{0} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{0}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- The constructible hierarchy `L_α` (AdmissibleSets §2.1). -/
noncomputable def constructible (α : Ordinal.{0}) : ZFSet.{0} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- The ordinal of a set (AdmissibleSets §0.3). -/
noncomputable def ordinalOf (A : ZFSet.{0}) : Ordinal.{0} :=
  sInf {α | α.toZFSet ∉ A}

/-! ## Layer 0: the constructible hierarchy -/

/-- README 0.1. -/
theorem card_definableSubsets {X : ZFSet.{0}} (hX : ℵ₀ ≤ X.card) :
    (definableSubsets X).card = X.card := sorry

/-- README 0.2. -/
theorem constructible_mem_constructible_succ (α : Ordinal.{0}) :
    constructible α ∈ constructible (Order.succ α) := sorry

/-- README 0.2. -/
theorem card_constructible {α : Ordinal.{0}} (hα : ω ≤ α) :
    (constructible α).card = α.card := sorry

/-- The constructible universe `L` (README 0.3). -/
def constructibleUniverse : Set ZFSet.{0} :=
  {x | ∃ α, x ∈ constructible α}

/-- The constructible rank: the least `α` with `x ∈ L_{α+1}` (README 0.3). -/
noncomputable def constructibleRank (x : ZFSet.{0}) : Ordinal.{0} :=
  sInf {α | x ∈ constructible (Order.succ α)}

/-- The successor of `κ` among the cardinals of `L` (README Conventions). -/
noncomputable def constructibleSucc (κ : Ordinal.{0}) : Ordinal.{0} :=
  sInf {μ | κ < μ ∧ IsCardinalIn constructibleUniverse μ}

/-- README 0.3. -/
theorem isTransitiveClass_constructibleUniverse :
    ZFClass.IsTransitive constructibleUniverse := sorry

/-- README 0.3. -/
theorem mem_constructible_iff {x : ZFSet.{0}} {α : Ordinal.{0}} :
    x ∈ constructible α ↔ x ∈ constructibleUniverse ∧ constructibleRank x < α := sorry

/-! ## Layer 1: `L` as an inner model -/

/-- Reflection for `L` (README 1.1). -/
theorem isClub_setOf_constructible_elementary :
    IsClub {β : Ordinal.{0} | ∃ f : constructible β ↪ₑ[Language.set] constructibleUniverse,
      ∀ x, (f x : ZFSet.{0}) = x} := sorry

/-- `L` is an inner model (README 1.2). -/
theorem isInnerModel_constructibleUniverse : IsInnerModel constructibleUniverse := sorry

/-- Absoluteness of the hierarchy (README 1.3), in the form for transitive models of ZF. -/
theorem constructible_mem_of_model_zf {M : Set ZFSet.{0}} (hM : ZFClass.IsTransitive M)
    [M ⊨ Theory.zf] {α : Ordinal.{0}} (hα : α.toZFSet ∈ M) : constructible α ∈ M := sorry

/-- Minimality of `L` (README 1.3). -/
theorem constructibleUniverse_subset {M : Set ZFSet.{0}} (hM : IsInnerModel M) :
    constructibleUniverse ⊆ M := sorry

/-- The axiom of constructibility (README 1.4), in the form for transitive models of ZF. -/
theorem exists_constructibility_sentence :
    ∃ σ : Language.set.Sentence,
      (∀ A : ZFSet.{0}, A.IsTransitive → A ⊨ Theory.zf →
        (A ⊨ σ ↔ A = constructible (ordinalOf A))) ∧
      (∀ M : Set ZFSet.{0}, IsInnerModel M → (M ⊨ σ ↔ M = constructibleUniverse)) := sorry

/-! ## Layer 2: the canonical well-order -/

/-- The properties of the canonical well-order `<_L` (README 2.1). -/
theorem exists_constructible_wellOrder :
    ∃ r : ZFSet.{0} → ZFSet.{0} → Prop,
      IsWellOrder constructibleUniverse (fun x y => r x.1 y.1) ∧
      (∀ x ∈ constructibleUniverse, ∀ y ∈ constructibleUniverse,
        constructibleRank x < constructibleRank y → r x y) ∧
      (∀ y ∈ constructibleUniverse, ∃ s ∈ constructibleUniverse,
        ∀ x, x ∈ s ↔ x ∈ constructibleUniverse ∧ r x y) ∧
      (∀ α, ∃ s ∈ constructibleUniverse, ∀ z, z ∈ s ↔
        ∃ x ∈ constructible α, ∃ y ∈ constructible α, r x y ∧ z = ZFSet.pair x y) ∧
      ∃ ψ : Language.set.Formula (Fin 2), ∀ δ : Ordinal.{0}, Order.IsSuccLimit δ → ω < δ →
        ∀ x y : constructible δ, ψ.Realize ![x, y] ↔ r x y := sorry

/-- `L` satisfies ZFC (README 2.2). -/
theorem constructibleUniverse_model_zfc : constructibleUniverse ⊨ Theory.zfc := sorry

/-- Inside `L`, `L_α` is the image of `α` for infinite `α` (README 2.2). -/
theorem exists_isSurjFunc_constructible {α : Ordinal.{0}} (hα : ω ≤ α) :
    ∃ f ∈ constructibleUniverse, ZFSet.IsSurjFunc α.toZFSet (constructible α) f := sorry

/-! ## Layer 3: condensation and the power sets of `L` -/

/-- Constructible subsets of an infinite ordinal `α` lie in `L_{|α|⁺}` (README 3.2). -/
theorem mem_constructible_succ_card {α : Ordinal.{0}} (hα : ω ≤ α) {x : ZFSet.{0}}
    (hx : x ∈ constructibleUniverse) (hxα : x ⊆ α.toZFSet) :
    x ∈ constructible (Order.succ α.card).ord := sorry

/-- The same bound computed in `L` (README 3.2). -/
theorem mem_constructible_constructibleSucc {κ : Ordinal.{0}} (hκ : ω ≤ κ)
    (hcard : IsCardinalIn constructibleUniverse κ) {x : ZFSet.{0}}
    (hx : x ∈ constructibleUniverse) (hxκ : x ⊆ κ.toZFSet) :
    x ∈ constructible (constructibleSucc κ) := sorry

/-- GCH in `L` (README 3.3): `L` contains a bijection between its set of subsets of `κ` and its
successor cardinal of `κ`. -/
theorem exists_bijection_powerset_constructibleSucc {κ : Ordinal.{0}} (hκ : ω ≤ κ)
    (hcard : IsCardinalIn constructibleUniverse κ) :
    ∃ f ∈ constructibleUniverse,
      ZFSet.IsInjFunc (ZFSet.sep (· ∈ constructibleUniverse) κ.toZFSet.powerset)
          (constructibleSucc κ).toZFSet f ∧
        ZFSet.IsSurjFunc (ZFSet.sep (· ∈ constructibleUniverse) κ.toZFSet.powerset)
          (constructibleSucc κ).toZFSet f := sorry

/-- `V = L` implies GCH (README 3.3). -/
theorem two_power_eq_succ_of_forall_mem (hVL : ∀ x : ZFSet.{0}, x ∈ constructibleUniverse)
    {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : 2 ^ κ = Order.succ κ := sorry

/-- `V = L` implies diamond on every stationary subset of a regular uncountable cardinal
(README 3.4). -/
theorem exists_diamond_of_forall_mem (hVL : ∀ x : ZFSet.{0}, x ∈ constructibleUniverse)
    {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hκ' : ℵ₀ < κ) {S : Set (Set.Iio κ.ord)}
    (hS : IsStationary S) :
    ∃ A : Set.Iio κ.ord → Set Ordinal.{0}, (∀ α, A α ⊆ Set.Iio α.1) ∧
      ∀ X : Set Ordinal.{0}, X ⊆ Set.Iio κ.ord →
        IsStationary (S ∩ {α | X ∩ Set.Iio α.1 = A α}) := sorry

/-! ## Layer 4: measurable cardinals and `L` -/

/-- Scott's theorem (README 4.1). -/
theorem exists_not_mem_of_isMeasurable {κ : Cardinal.{0}}
    (hκ : MeasurableCardinalsAndUltrapowers.IsMeasurable κ) :
    ∃ x : ZFSet.{0}, x ∉ constructibleUniverse := sorry

end TauCetiRoadmap.ConstructibleUniverse
