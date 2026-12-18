module

public import Mathlib
public import TauCeti.SetTheory.Cardinal.Partition.Basic
public import TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested
public import TauCetiRoadmap.MeasurableCardinalsAndUltrapowers.Suggested
public import TauCetiRoadmap.ConstructibleUniverse.Suggested

/-!
# Zero sharp, Silver indiscernibles and Jensen's covering lemma: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is in universe `0`. The proposition that `0#` exists is prototyped by its
characterization through Silver indiscernibles (README 1.4), `ZeroSharpExists`; the blueprint
`0#` itself, its models and the suitable sets of the covering argument are specified in the
README only.
-/

@[expose] public section

namespace TauCetiRoadmap.ZeroSharpAndTheCoveringLemma

open FirstOrder FirstOrder.Language Cardinal Ordinal
open TauCetiRoadmap.TransitiveModelsAndAbsoluteness TauCetiRoadmap.ConstructibleUniverse

/-- An ordinal as an element of `L` (README Conventions). -/
noncomputable def ordL (o : Ordinal.{0}) : constructibleUniverse :=
  ⟨o.toZFSet, isInnerModel_constructibleUniverse.toZFSet_mem o⟩

/-- A class of ordinals is indiscernible in `L`: increasing tuples of the same length satisfy the
same formulas. -/
def IsIndiscernibleInL (I : Set Ordinal.{0}) : Prop :=
  ∀ (n : ℕ) (φ : Language.set.Formula (Fin n)) (a b : Fin n → Ordinal.{0}),
    StrictMono a → StrictMono b → (∀ i, a i ∈ I) → (∀ i, b i ∈ I) →
      (φ.Realize (ordL ∘ a) ↔ φ.Realize (ordL ∘ b))

/-- A class of Silver indiscernibles (README 1.4). -/
def SilverIndiscernibles (I : Set Ordinal.{0}) : Prop :=
  IsClub I ∧ (∀ κ : Cardinal.{0}, ℵ₀ < κ → κ.ord ∈ I) ∧ IsIndiscernibleInL I ∧
    ∀ x : constructibleUniverse, ∃ (n : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin n))
      (a : Fin n → Ordinal.{0}), (∀ i, a i ∈ I) ∧
        ∀ y : constructibleUniverse, φ.Realize (Sum.elim ![y] (ordL ∘ a)) ↔ y = x

/-- `0#` exists, in the form of README 1.4. -/
def ZeroSharpExists : Prop :=
  ∃ I : Set Ordinal.{0}, SilverIndiscernibles I

/-- The Erdős partition relation `λ → (ω₁)^{<ω}_2`. -/
def ErdosOmegaOne (μ : Cardinal.{0}) : Prop :=
  ∀ (J : Type) [LinearOrder J], #J = μ → ∀ c : ∀ n : ℕ, (Fin n ↪o J) → Bool,
    ∃ H : Set J, #H = ℵ₁ ∧ ∀ n, TauCeti.IsHomogeneousOn (c n) H

/-! ## Layer 1: `0#` and Silver indiscernibles -/

/-- The class of Silver indiscernibles is unique (README 1.4). -/
theorem silverIndiscernibles_unique {I I' : Set Ordinal.{0}} (hI : SilverIndiscernibles I)
    (hI' : SilverIndiscernibles I') : I = I' := sorry

/-- Uncountable cardinals are inaccessible in `L` (README 1.5). -/
theorem isInaccessibleIn_of_zeroSharpExists (h : ZeroSharpExists) {κ : Cardinal.{0}}
    (hκ : ℵ₀ < κ) : IsInaccessibleIn constructibleUniverse κ.ord := sorry

/-- `|P(α) ∩ L| = |α|` (README 1.5). -/
theorem card_powerset_inter_of_zeroSharpExists (h : ZeroSharpExists) {α : Ordinal.{0}}
    (hα : ω ≤ α) :
    (ZFSet.sep (· ∈ constructibleUniverse) α.toZFSet.powerset).card = α.card := sorry

/-! ## Layer 2: embeddings of `L` and large cardinals -/

/-- Kunen's theorem with its converse (README 1.5, 2.1). -/
theorem zeroSharpExists_iff_exists_elementaryEmbedding :
    ZeroSharpExists ↔ ∃ j : constructibleUniverse ↪ₑ[Language.set] constructibleUniverse,
      ∃ x, j x ≠ x := sorry

/-- A measurable cardinal gives `0#` (README 2.2). -/
theorem zeroSharpExists_of_isMeasurable {κ : Cardinal.{0}}
    (hκ : MeasurableCardinalsAndUltrapowers.IsMeasurable κ) : ZeroSharpExists := sorry

/-- `λ → (ω₁)^{<ω}_2` gives `0#` (README 1.3, 2.2). -/
theorem zeroSharpExists_of_erdosOmegaOne {μ : Cardinal.{0}} (h : ErdosOmegaOne μ) :
    ZeroSharpExists := sorry

/-! ## Layer 3: the covering lemma -/

/-- Jensen's covering lemma (README 3.5; Mitchell, Theorem 1.1). -/
theorem exists_mem_constructibleUniverse_superset (h : ¬ ZeroSharpExists) {x : ZFSet.{0}}
    (hx : ∀ y ∈ x, ∃ o : Ordinal.{0}, y = o.toZFSet) :
    ∃ y ∈ constructibleUniverse, x ⊆ y ∧ y.card = max x.card ℵ₁ := sorry

/-! ## Layer 4: consequences for cardinals -/

/-- Singular cardinals keep their successors in `L` (README 4.1). -/
theorem constructibleSucc_eq_of_not_zeroSharpExists (h : ¬ ZeroSharpExists) {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (hsing : κ.ord.cof < κ) :
    constructibleSucc κ.ord = (Order.succ κ).ord := sorry

/-- `ℵ_ω` is regular in `L` exactly when `0#` exists (README 4.1). -/
theorem isRegularIn_aleph_omega_iff :
    IsRegularIn constructibleUniverse (ℵ_ ω).ord ↔ ZeroSharpExists := sorry

/-- Jensen's dichotomy (README 4.1). -/
theorem covering_or_inaccessible :
    (∀ x : ZFSet.{0}, (∀ y ∈ x, ∃ o : Ordinal.{0}, y = o.toZFSet) → ℵ₀ < x.card →
        ∃ y ∈ constructibleUniverse, x ⊆ y ∧ y.card = x.card) ∨
      ∀ κ : Cardinal.{0}, ℵ₀ < κ → IsInaccessibleIn constructibleUniverse κ.ord := sorry

/-- The singular cardinal hypothesis without `0#` (README 4.2; Mitchell, Theorem 2.1). -/
theorem power_cof_eq_of_not_zeroSharpExists (h : ¬ ZeroSharpExists) {μ : Cardinal.{0}}
    (hμ : ℵ₀ ≤ μ) (hsing : μ.ord.cof < μ) :
    μ ^ μ.ord.cof = max (Order.succ μ) (2 ^ μ.ord.cof) := sorry

end TauCetiRoadmap.ZeroSharpAndTheCoveringLemma
