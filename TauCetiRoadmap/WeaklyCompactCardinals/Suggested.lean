import Mathlib.ModelTheory.Semantics
import Mathlib.Order.PiLex
import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.SetTheory.ZFC.VonNeumann
import TauCeti.SetTheory.Cardinal.Partition.Basic

/-!
# Weakly compact cardinals, trees and reflection: target signatures

The roadmap is `README.md`; this file is not the roadmap, nor an exhaustive checklist. It states
the headline theorems against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, together
with the simple definitions they need; every definition has a real body.

Weak compactness is `ℵ₀ < κ` together with Tau Ceti's partition relation
`Cardinal.PartitionRel κ κ 2 2`. Clubs, stationary sets and the levels `V_α` are Mathlib's.

`IsMahlo` is the definition of MeasurableCardinalsAndUltrapowers §1.3, restated verbatim here so
that §2.3 can be stated.

Every headline of the README is stated here.
-/

universe u

namespace TauCetiRoadmap.WeaklyCompactCardinals

open Cardinal Ordinal FirstOrder FirstOrder.Language

/-! ## Layer 0: Sierpiński's negative partition relation -/

/-- 0.1: for infinite `κ` and a well-ordered `ι` with `#ι ≤ κ`, the lexicographic order on
`ι → Bool` has no strictly monotone and no strictly antitone sequence of length `κ⁺`. -/
theorem not_strictMono_and_not_strictAnti {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {ι : Type u}
    [LinearOrder ι] [WellFoundedLT ι] (hι : #ι ≤ κ)
    (f : (Order.succ κ).ord.ToType → Lex (ι → Bool)) : ¬ StrictMono f ∧ ¬ StrictAnti f := sorry

/-- 0.2, Sierpiński's theorem: `2 ^ λ → (λ⁺)²₂` fails for every infinite `λ`. -/
theorem not_partitionRel_two_power {lam : Cardinal.{u}} (hlam : ℵ₀ ≤ lam) :
    ¬ PartitionRel (2 ^ lam) (Order.succ lam) 2 2 := sorry

/-! ## Layer 1: trees, linear orders and the equivalence -/

/-- 1.1: the height of a node, its rank for `<`. -/
noncomputable def height {T : Type u} [PartialOrder T] [WellFoundedLT T] (x : T) :
    Ordinal.{u} :=
  WellFounded.rank (α := T) (· < ·) x

/-- 1.1: a `κ`-tree: predecessors form chains, all heights are below `κ`, every height below `κ`
occurs, and the level of each node has fewer than `κ` elements. -/
structure IsKappaTree (κ : Cardinal.{u}) (T : Type u) [PartialOrder T] [WellFoundedLT T] :
    Prop where
  isChain_Iio : ∀ x : T, IsChain (· ≤ ·) (Set.Iio x)
  height_lt : ∀ x : T, height x < κ.ord
  exists_height_eq : ∀ o < κ.ord, ∃ x : T, height x = o
  mk_level_lt : ∀ x : T, #{y : T // height y = height x} < κ

/-- 1.1: the tree property: every `κ`-tree has a branch of length `κ`, a strictly monotone
sequence of length `κ` whose term at `i` has height `i`. For a `κ`-tree this amounts to a chain
of cardinality `κ` (README §1.1). -/
def HasTreeProperty (κ : Cardinal.{u}) : Prop :=
  ∀ (T : Type u) [PartialOrder T] [WellFoundedLT T], IsKappaTree κ T →
    ∃ b : κ.ord.ToType → T, StrictMono b ∧ ∀ i, height (b i) = (Ordinal.ToType.toOrd i).1

/-- 1.1: the linear-order property: every linear order of cardinality `κ` has a strictly monotone
or strictly antitone sequence of length `κ`. -/
def HasLinearOrderProperty (κ : Cardinal.{u}) : Prop :=
  ∀ (L : Type u) [LinearOrder L], #L = κ →
    ∃ f : κ.ord.ToType → L, StrictMono f ∨ StrictAnti f

/-- 1.1: a weakly compact cardinal: uncountable with `κ → (κ)²₂`. -/
def IsWeaklyCompact (κ : Cardinal.{u}) : Prop :=
  ℵ₀ < κ ∧ PartitionRel κ κ 2 2

/-- 1.2: a weakly compact cardinal is inaccessible. -/
theorem IsWeaklyCompact.isInaccessible {κ : Cardinal.{u}} (h : IsWeaklyCompact κ) :
    κ.IsInaccessible := sorry

/-- 1.3: `κ → (κ)²₂` implies the linear-order property. -/
theorem hasLinearOrderProperty_of_partitionRel {κ : Cardinal.{u}}
    (h : PartitionRel κ κ 2 2) : HasLinearOrderProperty κ := sorry

/-- 1.4: for regular `κ`, the linear-order property implies the tree property. -/
theorem hasTreeProperty_of_hasLinearOrderProperty {κ : Cardinal.{u}} (hκ : κ.IsRegular)
    (h : HasLinearOrderProperty κ) : HasTreeProperty κ := sorry

/-- 1.5: for inaccessible `κ` with the tree property, `κ → (κ)²` with `μ` colours for `μ < κ`. -/
theorem partitionRel_of_hasTreeProperty {κ : Cardinal.{u}} (hκ : κ.IsInaccessible)
    (h : HasTreeProperty κ) {μ : Cardinal.{u}} (hμ : μ < κ) : PartitionRel κ κ 2 μ := sorry

/-- 1.6, the Erdős–Tarski equivalence for uncountable `κ`. -/
theorem tfae_isWeaklyCompact {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) :
    List.TFAE [IsWeaklyCompact κ, κ.IsInaccessible ∧ HasLinearOrderProperty κ,
      κ.IsInaccessible ∧ HasTreeProperty κ, ∀ μ < κ, PartitionRel κ κ 2 μ] := sorry

/-! ## Layer 2: reflection of stationary sets -/

/-- 2.1: a bounded set of infinite cardinals that is nonstationary below every regular cardinal
carries an injective regressive function. -/
theorem exists_injOn_regressive {A : Set Cardinal.{u}} (hA : ∀ c ∈ A, ℵ₀ ≤ c)
    (hb : BddAbove A)
    (hns : ∀ μ : Cardinal.{u}, μ.IsRegular →
      ¬ IsStationary {x : μ.ord.ToType | ∃ c ∈ A, (Ordinal.ToType.toOrd x).1 = c.ord}) :
    ∃ f : Cardinal.{u} → Ordinal.{u}, Set.InjOn f A ∧ ∀ c ∈ A, f c < c.ord := sorry

/-- 2.2: a stationary subset of a weakly compact cardinal is stationary below some uncountable
regular cardinal. -/
theorem IsWeaklyCompact.exists_isStationary_inter {κ : Cardinal.{u}} (h : IsWeaklyCompact κ)
    {S : Set κ.ord.ToType} (hS : IsStationary S) :
    ∃ a : κ.ord.ToType, (∃ c : Cardinal.{u}, ℵ₀ < c ∧ c.IsRegular ∧
      (Ordinal.ToType.toOrd a).1 = c.ord) ∧
      IsStationary {x : Set.Iio a | (x : κ.ord.ToType) ∈ S} := sorry

/-- 2.3: a Mahlo cardinal, the definition of MeasurableCardinalsAndUltrapowers §1.3 restated
verbatim so that §2.3 can be stated: an inaccessible cardinal below which the regular cardinals
form a stationary set. -/
def IsMahlo (κ : Cardinal.{u}) : Prop :=
  κ.IsInaccessible ∧ IsStationary {a : κ.ord.ToType | ∃ c : Cardinal.{u}, c.IsRegular ∧
    (Ordinal.ToType.toOrd a).1 = c.ord}

/-- 2.3: a weakly compact cardinal is Mahlo. -/
theorem IsWeaklyCompact.isMahlo {κ : Cardinal.{u}} (h : IsWeaklyCompact κ) : IsMahlo κ := sorry

/-- 2.3: below a weakly compact cardinal the Mahlo cardinals form a stationary set. -/
theorem IsWeaklyCompact.isStationary_setOf_isMahlo {κ : Cardinal.{u}} (h : IsWeaklyCompact κ) :
    IsStationary {a : κ.ord.ToType | ∃ c : Cardinal.{u}, IsMahlo c ∧
      (Ordinal.ToType.toOrd a).1 = c.ord} := sorry

/-- 2.3: a cardinal that is at most every Mahlo cardinal is not weakly compact. -/
theorem not_isWeaklyCompact_of_forall_isMahlo_le {κ : Cardinal.{u}}
    (hmin : ∀ c : Cardinal.{u}, IsMahlo c → κ ≤ c) : ¬ IsWeaklyCompact κ := sorry

/-! ## Layer 3: describability and `Π¹₁`-indescribability -/

/-- 3.1: the relation symbols of `(V_α, ∈, A, X)`: membership and two unary predicates. -/
inductive LevelRel : ℕ → Type
  | mem : LevelRel 2
  | pred : LevelRel 1
  | var : LevelRel 1

/-- 3.1: the language of the expansions `(V_α, ∈, A, X)`, with no function symbols. -/
def levelLang : Language :=
  ⟨fun _ ↦ Empty, LevelRel⟩

/-- 3.1: the data of an expansion `(V_α, ∈, A, X)`: the level `α` and the two predicates. -/
structure LevelExpansion : Type (u + 1) where
  ord : Ordinal.{u}
  pred : Set ZFSet.{u}
  var : Set ZFSet.{u}

/-- 3.1: the carrier of an expansion, the elements of `V_α`. -/
def LevelExpansion.Carrier (E : LevelExpansion.{u}) : Type (u + 1) :=
  {x : ZFSet.{u} // x ∈ ZFSet.vonNeumann E.ord}

/-- 3.1: the expansion `(V_α, ∈, A, X)` as a structure for `levelLang`. -/
instance (E : LevelExpansion.{u}) : levelLang.Structure E.Carrier where
  funMap f _ := Empty.elim f
  RelMap
    | .mem, v => (v 0).val ∈ (v 1).val
    | .pred, v => (v 0).val ∈ E.pred
    | .var, v => (v 0).val ∈ E.var

/-- 3.1: `κ` is first-order describable: some sentence holds in `(V_κ, ∈, A, X)` for every `X`
and in no `(V_α, ∈, A, X)` with `α < κ`. -/
def IsFirstOrderDescribable (κ : Cardinal.{u}) : Prop :=
  ∃ (A : Set ZFSet.{u}) (φ : levelLang.Sentence),
    (∀ X : Set ZFSet.{u}, (⟨κ.ord, A, X⟩ : LevelExpansion.{u}).Carrier ⊨ φ) ∧
      ∀ α < κ.ord, ∀ X : Set ZFSet.{u}, ¬ (⟨α, A, X⟩ : LevelExpansion.{u}).Carrier ⊨ φ

/-- 3.1: `κ` is `Π¹₁`-indescribable: every statement "for all `X`, `φ`" true of `(V_κ, ∈, A)` is
true of some `(V_α, ∈, A)` with `α < κ`. -/
def IsPiOneOneIndescribable (κ : Cardinal.{u}) : Prop :=
  ∀ (A : Set ZFSet.{u}) (φ : levelLang.Sentence),
    (∀ X : Set ZFSet.{u}, (⟨κ.ord, A, X⟩ : LevelExpansion.{u}).Carrier ⊨ φ) →
      ∃ α < κ.ord, ∀ X : Set ZFSet.{u}, (⟨α, A, X⟩ : LevelExpansion.{u}).Carrier ⊨ φ

/-- 3.1: a cardinal that is not inaccessible is first-order describable. -/
theorem isFirstOrderDescribable_of_not_isInaccessible {κ : Cardinal.{u}}
    (hκ : ¬ κ.IsInaccessible) : IsFirstOrderDescribable κ := sorry

/-- 3.2: a `Π¹₁`-indescribable cardinal is weakly compact. -/
theorem IsPiOneOneIndescribable.isWeaklyCompact {κ : Cardinal.{u}}
    (h : IsPiOneOneIndescribable κ) : IsWeaklyCompact κ := sorry

end TauCetiRoadmap.WeaklyCompactCardinals
