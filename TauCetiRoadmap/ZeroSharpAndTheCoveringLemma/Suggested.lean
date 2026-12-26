module

public import Mathlib
public import TauCeti.ModelTheory.Encoding.BoundedFormula
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFSet
public import TauCeti.SetTheory.Cardinal.Partition.Basic

/-!
# Zero sharp, Silver indiscernibles and Jensen's covering lemma: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is in universe `0`. The constructible universe and the relative cardinal predicates are
not in the pinned libraries. The structure on a class, `IsCardinalIn`, `IsRegularIn`,
`IsStrongLimitIn` and `IsInaccessibleIn` restate TransitiveModelsAndAbsoluteness §§0.1–0.2;
`definableSubsets`, `constructible`, `constructibleUniverse`, `constructibleSucc` and
`toZFSet_mem_constructibleUniverse` restate ConstructibleUniverse (its Conventions and §0.3); and
`IsMeasurable` restates MeasurableCardinalsAndUltrapowers §1.2; all at universe `0` and under
their names. The declarations of those roadmaps replace them.

The proposition that `0#` exists is prototyped by its characterization through Silver
indiscernibles (README 1.4), `ZeroSharpExists`, and `0#` as a set of natural numbers by the codes
of the formulas true in `L` of `ℵ_1 < … < ℵ_n` (README 1.5), `zeroSharp`.

Not statable at the pins: that `0#` is the unique Ehrenfeucht–Mostowski blueprint for `L` that is
well-founded, unbounded and remarkable (README 1.2–1.3). Well-foundedness is a property of the
models `M(T, α)`, and the Ehrenfeucht–Mostowski term model they are taken from is not in the
pinned Tau Ceti (HanfNumbers §§2.3–2.4 plan it).
-/

@[expose] public section

namespace TauCetiRoadmap.ZeroSharpAndTheCoveringLemma

open FirstOrder FirstOrder.Language Cardinal Ordinal

/-! ## Restated from the supplier roadmaps -/

/-- The elements of a class form a structure for the language of set theory, with membership
inherited from `ZFSet` (TransitiveModelsAndAbsoluteness §0.1). -/
instance (C : Set ZFSet.{0}) : Language.set.Structure C where
  RelMap | .mem => fun x ↦ (x 0 : ZFSet.{0}) ∈ (x 1 : ZFSet.{0})

/-- `α` is a cardinal in the class `C`: `C` contains no injection of `α` into a smaller ordinal
(TransitiveModelsAndAbsoluteness §0.2). -/
def IsCardinalIn (C : Set ZFSet.{0}) (α : Ordinal.{0}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet β.toZFSet f

/-- `α` is a regular cardinal in the class `C` (TransitiveModelsAndAbsoluteness §0.2). -/
def IsRegularIn (C : Set ZFSet.{0}) (α : Ordinal.{0}) : Prop :=
  ω ≤ α ∧ IsCardinalIn C α ∧
    ∀ β < α, ∀ f ∈ C, ZFSet.IsFunc β.toZFSet α.toZFSet f →
      ∃ γ < α, ∀ ξ δ : Ordinal.{0}, ZFSet.pair ξ.toZFSet δ.toZFSet ∈ f → δ ≤ γ

/-- `α` is a strong limit in the class `C` (TransitiveModelsAndAbsoluteness §0.2). -/
def IsStrongLimitIn (C : Set ZFSet.{0}) (α : Ordinal.{0}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet (ZFSet.powerset β.toZFSet) f

/-- `α` is inaccessible in the class `C` (TransitiveModelsAndAbsoluteness §0.2). -/
def IsInaccessibleIn (C : Set ZFSet.{0}) (α : Ordinal.{0}) : Prop :=
  ω < α ∧ IsRegularIn C α ∧ IsStrongLimitIn C α

/-- `Def(X)`: the subsets of `X` definable over `(X, ∈)` with parameters (ConstructibleUniverse
Conventions). -/
noncomputable def definableSubsets (X : ZFSet.{0}) : ZFSet.{0} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{0}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- The constructible hierarchy `L_α` (ConstructibleUniverse Conventions). -/
noncomputable def constructible (α : Ordinal.{0}) : ZFSet.{0} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- The constructible universe `L` (ConstructibleUniverse §0.3). -/
def constructibleUniverse : Set ZFSet.{0} :=
  {x | ∃ α, x ∈ constructible α}

/-- The successor of `κ` among the cardinals of `L` (ConstructibleUniverse Conventions). -/
noncomputable def constructibleSucc (κ : Ordinal.{0}) : Ordinal.{0} :=
  sInf {μ | κ < μ ∧ IsCardinalIn constructibleUniverse μ}

/-- Every ordinal is constructible (ConstructibleUniverse §0.3). -/
theorem toZFSet_mem_constructibleUniverse (o : Ordinal.{0}) :
    o.toZFSet ∈ constructibleUniverse := sorry

/-- A measurable cardinal: an uncountable cardinal `κ` carrying a nonprincipal `κ`-complete
ultrafilter (MeasurableCardinalsAndUltrapowers §1.2). -/
def IsMeasurable (κ : Cardinal.{0}) : Prop :=
  ℵ₀ < κ ∧ ∃ U : Ultrafilter κ.ord.ToType,
    CardinalInterFilter (U : Filter κ.ord.ToType) κ ∧ ∀ a, U ≠ pure a

/-! ## Indiscernibles, `0#` and partition relations -/

/-- An ordinal as an element of `L` (README Conventions). -/
noncomputable def ordL (o : Ordinal.{0}) : constructibleUniverse :=
  ⟨o.toZFSet, toZFSet_mem_constructibleUniverse o⟩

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

/-- Membership, the one relation symbol of set theory, has the code `0`. With this coding of the
symbols, formulas of set theory have the natural-number codes `BoundedFormula.code` of Tau Ceti
(README 1.5). -/
instance : Encodable (Σ n, Language.set.Relations n) :=
  Encodable.ofLeftInverse (fun _ ↦ (0 : ℕ)) (fun _ ↦ ⟨2, Language.mem⟩)
    (by rintro ⟨_, ⟨⟩⟩; rfl)

/-- The codes of the formulas `φ(v_0, …, v_{n-1})` of set theory that `L` satisfies at
`ℵ_1, …, ℵ_n`. When `0#` exists, this is `0#` under a recursive recoding of formulas
(README 1.5). -/
def zeroSharp : Set ℕ :=
  {m | ∃ (n : ℕ) (φ : Language.set.Formula (Fin n)), BoundedFormula.code φ = m ∧
    φ.Realize fun i ↦ ordL (ℵ_ (((i : ℕ) + 1 : ℕ) : Ordinal.{0})).ord}

/-- The Erdős partition relation `λ → (ω₁)^{<ω}_2`. -/
def ErdosOmegaOne (μ : Cardinal.{0}) : Prop :=
  ∀ (J : Type) [LinearOrder J], #J = μ → ∀ c : ∀ n : ℕ, (Fin n ↪o J) → Bool,
    ∃ H : Set J, #H = ℵ₁ ∧ ∀ n, TauCeti.IsHomogeneousOn (c n) H

/-! ## Layer 1: `0#` and Silver indiscernibles -/

/-- The class of Silver indiscernibles is unique (README 1.4). -/
theorem silverIndiscernibles_unique {I I' : Set Ordinal.{0}} (hI : SilverIndiscernibles I)
    (hI' : SilverIndiscernibles I') : I = I' := sorry

/-- For Silver indiscernibles `γ < δ`, the inclusion of `L_γ` in `L_δ` is an elementary embedding
(README 1.4). -/
theorem silverIndiscernibles_elementary {I : Set Ordinal.{0}} (hI : SilverIndiscernibles I)
    {γ δ : Ordinal.{0}} (hγ : γ ∈ I) (hδ : δ ∈ I) (hγδ : γ < δ) :
    ∃ f : constructible γ ↪ₑ[Language.set] constructible δ, ∀ x, (f x : ZFSet.{0}) = x := sorry

/-- Uncountable cardinals are inaccessible in `L` (README 1.5). -/
theorem isInaccessibleIn_of_zeroSharpExists (h : ZeroSharpExists) {κ : Cardinal.{0}}
    (hκ : ℵ₀ < κ) : IsInaccessibleIn constructibleUniverse κ.ord := sorry

/-- `|P(α) ∩ L| = |α|` (README 1.5). -/
theorem card_powerset_inter_of_zeroSharpExists (h : ZeroSharpExists) {α : Ordinal.{0}}
    (hα : ω ≤ α) :
    (ZFSet.sep (· ∈ constructibleUniverse) α.toZFSet.powerset).card = α.card := sorry

/-- Silver: `0#` is not constructible. No constructible set has exactly the members of
`zeroSharp` as its natural numbers (README 1.5). -/
theorem zeroSharp_not_mem_constructibleUniverse (h : ZeroSharpExists) {x : ZFSet.{0}}
    (hx : x ∈ constructibleUniverse) :
    ∃ m : ℕ, ¬ ((m : Ordinal.{0}).toZFSet ∈ x ↔ m ∈ zeroSharp) := sorry

/-! ## Layer 2: embeddings of `L` and large cardinals -/

/-- Kunen's theorem with its converse (README 1.5, 2.1). -/
theorem zeroSharpExists_iff_exists_elementaryEmbedding :
    ZeroSharpExists ↔ ∃ j : constructibleUniverse ↪ₑ[Language.set] constructibleUniverse,
      ∃ x, j x ≠ x := sorry

/-- A measurable cardinal gives `0#` (README 2.2). -/
theorem zeroSharpExists_of_isMeasurable {κ : Cardinal.{0}} (hκ : IsMeasurable κ) :
    ZeroSharpExists := sorry

/-- `λ → (ω₁)^{<ω}_2` gives `0#` (README 1.3, 2.2). -/
theorem zeroSharpExists_of_erdosOmegaOne {μ : Cardinal.{0}} (h : ErdosOmegaOne μ) :
    ZeroSharpExists := sorry

/-! ## Layer 3: the covering lemma -/

/-- Jensen's covering lemma (README 3.5; Mitchell, Theorem 1.1). -/
theorem exists_mem_constructibleUniverse_superset (h : ¬ ZeroSharpExists) {x : ZFSet.{0}}
    (hx : ∀ y ∈ x, ∃ o : Ordinal.{0}, y = o.toZFSet) :
    ∃ y ∈ constructibleUniverse, x ⊆ y ∧ y.card = max x.card ℵ₁ := sorry

/-! ## Layer 4: consequences for cardinals -/

/-- Singular cardinals are singular in `L` (README 4.1). -/
theorem not_isRegularIn_of_not_zeroSharpExists (h : ¬ ZeroSharpExists) {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (hsing : κ.ord.cof < κ) : ¬ IsRegularIn constructibleUniverse κ.ord := sorry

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
