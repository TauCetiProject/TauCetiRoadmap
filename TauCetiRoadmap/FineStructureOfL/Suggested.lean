module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFSet
public import TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested
public import TauCetiRoadmap.ConstructibleUniverse.Suggested

/-!
# The fine structure of the constructible hierarchy: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is in universe `0`. The hierarchy is Schindler–Zeman's: `jensen α` is the level `S_α`
built from their fifteen basis functions, and is `J_α` for limit `α` (README Conventions).
Statements are made for the pure structures `J_α`, without a predicate; `J`-structures with a
predicate, reducts and the higher projecta of README Layers 2–4 need the language `set⁺` of
AdmissibleSets and are specified in the README only.
-/

@[expose] public section

namespace TauCetiRoadmap.FineStructureOfL

open FirstOrder FirstOrder.Language Cardinal Ordinal
open TauCetiRoadmap.TransitiveModelsAndAbsoluteness TauCetiRoadmap.ConstructibleUniverse

open scoped Classical in
/-- The first coordinate of an ordered pair, and `∅` for a set that is not an ordered pair. -/
noncomputable def pairLeft (y : ZFSet.{0}) : ZFSet.{0} :=
  if h : ∃ u v, y = ZFSet.pair u v then h.choose else ∅

open scoped Classical in
/-- The second coordinate of an ordered pair, and `∅` for a set that is not an ordered pair. -/
noncomputable def pairRight (y : ZFSet.{0}) : ZFSet.{0} :=
  if h : ∃ u v, y = ZFSet.pair u v then h.choose_spec.choose else ∅

/-- The triple `⟨a, b, c⟩ = ⟨a, ⟨b, c⟩⟩`. -/
noncomputable def triple (a b c : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.pair a (ZFSet.pair b c)

open scoped Classical in
/-- The image `x''{z} = {v | ⟨z, v⟩ ∈ x}`. -/
noncomputable def relImage (x z : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sUnion (ZFSet.range fun p : x =>
    if (∃ u v, p.1 = ZFSet.pair u v) ∧ pairLeft p.1 = z then {pairRight p.1} else ∅)

open scoped Classical in
/-- Schindler–Zeman's basis functions `F_0, …, F_14` (README 0.3). -/
noncomputable def basisFn : Fin 15 → ZFSet.{0} → ZFSet.{0} → ZFSet.{0}
  | 0, x, y => {x, y}
  | 1, x, y => x \ y
  | 2, x, y => ZFSet.prod x y
  | 3, x, y => ZFSet.sUnion (ZFSet.range fun t : x × y =>
      if ∃ u v, t.2.1 = ZFSet.pair u v then {triple (pairLeft t.2.1) t.1.1 (pairRight t.2.1)}
      else ∅)
  | 4, x, y => ZFSet.sUnion (ZFSet.range fun t : x × y =>
      if ∃ u v, t.2.1 = ZFSet.pair u v then {triple (pairLeft t.2.1) (pairRight t.2.1) t.1.1}
      else ∅)
  | 5, x, _ => ZFSet.sUnion x
  | 6, x, _ => ZFSet.sUnion (ZFSet.range fun p : x =>
      if ∃ u v, p.1 = ZFSet.pair u v then {pairLeft p.1} else ∅)
  | 7, x, _ => (ZFSet.prod x x).sep fun p => pairLeft p ∈ pairRight p
  | 8, x, y => ZFSet.range fun z : y => relImage x z.1
  | 9, x, y => ZFSet.pair x y
  | 10, x, y => relImage x y
  | 11, x, y => triple (pairLeft y) x (pairRight y)
  | 12, x, y => triple (pairLeft y) (pairRight y) x
  | 13, x, y => {pairLeft y, ZFSet.pair (pairRight y) x}
  | 14, x, y => {pairLeft y, ZFSet.pair x (pairRight y)}

/-- The operator `S(U) = ⋃_i F_i''(U ∪ {U})²` (README 0.3). -/
noncomputable def jensenStep (U : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.range fun t : Fin 15 × ↥(insert U U : ZFSet.{0}) × ↥(insert U U : ZFSet.{0}) =>
    basisFn t.1 t.2.1.1 t.2.2.1

/-- The hierarchy `S_α`; for a limit ordinal `α` this is `J_α` (README 0.3). -/
noncomputable def jensen (α : Ordinal.{0}) : ZFSet.{0} :=
  Ordinal.limitRecOn α ∅ (fun _ U => jensenStep U)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-! ## Layer 0: rudimentary functions and the Jensen hierarchy -/

/-- The rudimentary functions (README 0.1; Schindler–Zeman, Definition 1.1, with `A = ∅`). -/
inductive IsRud : ∀ {k : ℕ}, ((Fin k → ZFSet.{0}) → ZFSet.{0}) → Prop
  | proj {k : ℕ} (i : Fin k) : IsRud fun x => x i
  | diff {k : ℕ} (i j : Fin k) : IsRud fun x => x i \ x j
  | pair {k : ℕ} (i j : Fin k) : IsRud fun x => {x i, x j}
  | comp {k l : ℕ} {h : (Fin l → ZFSet.{0}) → ZFSet.{0}} {g : Fin l → (Fin k → ZFSet.{0}) → ZFSet.{0}}
      (hh : IsRud h) (hg : ∀ j, IsRud (g j)) : IsRud fun x => h fun j => g j x
  | iUnion {k : ℕ} {g : (Fin (k + 1) → ZFSet.{0}) → ZFSet.{0}} (hg : IsRud g) :
      IsRud fun x => ZFSet.sUnion (ZFSet.range fun y : x 0 => g (Fin.cons y.1 (Fin.tail x)))

/-- The basis functions are rudimentary (README 0.1). -/
theorem isRud_basisFn (i : Fin 15) : IsRud fun x : Fin 2 → ZFSet.{0} => basisFn i (x 0) (x 1) :=
  sorry

/-- `J_{α+ω}` is the rudimentary closure of `J_α ∪ {J_α}` (README 0.3). -/
theorem jensen_add_omega {α : Ordinal.{0}} (hα : α = 0 ∨ Order.IsSuccLimit α) :
    (jensen (α + ω) : Set ZFSet.{0}) =
      {y | ∃ (k : ℕ) (f : (Fin k → ZFSet.{0}) → ZFSet.{0}) (x : Fin k → ZFSet.{0}),
        IsRud f ∧ (∀ i, x i ∈ insert (jensen α) (jensen α)) ∧ y = f x} := sorry

/-- `J_α ∩ On = α` for limit `α` (README 0.3). -/
theorem ordinalOf_jensen {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    ordinalOf (jensen α) = α := sorry

/-- Schindler–Zeman, Lemma 1.7 (README 0.3). -/
theorem sep_subset_jensen_add_omega {α : Ordinal.{0}} (hα : α = 0 ∨ Order.IsSuccLimit α) :
    (jensen (α + ω)).sep (· ⊆ jensen α) = definableSubsets (jensen α) := sorry

/-! ## Layer 1: `J`-structures and `Σ₁` definability -/

/-- Condensation for the pure levels (README 1.4; Schindler–Zeman, Theorem 1.16). -/
theorem exists_eq_jensen_of_isSigmaElementary {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {X : ZFSet.{0}} (hX : X.IsTransitive) (π : X → jensen α) (hπ : IsSigmaElementary 1 π) :
    ∃ β ≤ α, (β = 0 ∨ Order.IsSuccLimit β) ∧ X = jensen β := sorry

/-- Acceptability of `J_α` (README 1.5; Schindler–Zeman, Definition 1.20). -/
def IsAcceptable (α : Ordinal.{0}) : Prop :=
  ∀ ξ < α, Order.IsSuccLimit ξ → ∀ τ < ξ,
    (∃ x ∈ jensen (ξ + ω), x ⊆ τ.toZFSet ∧ x ∉ jensen ξ) →
      ∃ f ∈ jensen (ξ + ω), ZFSet.IsSurjFunc τ.toZFSet ξ.toZFSet f

/-- README 1.6. -/
theorem constructible_subset_jensen (α : Ordinal.{0}) :
    constructible α ⊆ jensen (ω * α) ∧ jensen (ω * α) ⊆ constructible (ω * α) := sorry

/-- README 1.6. -/
theorem jensen_eq_constructible {α : Ordinal.{0}} (hα : ω * α = α) :
    jensen α = constructible α := sorry

/-- README 1.6. -/
theorem constructibleUniverse_eq :
    constructibleUniverse = {x | ∃ α, Order.IsSuccLimit α ∧ x ∈ jensen α} := sorry

/-! ## Layer 2: the first projectum -/

/-- A subset of `X` that is `Σ_n` over `(X, ∈)` with parameters. -/
def IsSigmaDefinableOver (n : ℕ) (X : ZFSet.{0}) (s : Set ZFSet.{0}) : Prop :=
  s ⊆ X ∧ ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    IsLevySigma n φ ∧ ∀ (z : ZFSet.{0}) (hz : z ∈ X), z ∈ s ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- The first projectum of `J_α` (README 2.1; Schindler–Zeman, Definition 2.1). -/
noncomputable def firstProjectum (α : Ordinal.{0}) : Ordinal.{0} :=
  sInf {ρ | ∃ s : Set ZFSet.{0}, s ⊆ (ρ.toZFSet : Set ZFSet.{0}) ∧
    IsSigmaDefinableOver 1 (jensen α) s ∧ ∀ y ∈ jensen α, (y : Set ZFSet.{0}) ≠ s}

/-- Schindler–Zeman, Lemma 2.2 (README 2.1). -/
theorem isCardinalIn_firstProjectum {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (h : firstProjectum α < α) :
    IsCardinalIn (jensen α : Set ZFSet.{0}) (firstProjectum α) := sorry

/-! ## Layer 5: the fine structure of `L` -/

/-- Every `J_α` is acceptable (README 5.1; Schindler–Zeman, Lemma 9.1). -/
theorem isAcceptable_jensen {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) : IsAcceptable α := sorry

/-- Jensen's `Σ_n` uniformization theorem (README 5.2). -/
theorem exists_sigma_uniformization {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) {n : ℕ}
    (hn : 1 ≤ n) {k : ℕ} (φ : Language.set.Formula (Fin 2 ⊕ Fin k)) (hφ : IsLevySigma n φ)
    (w : Fin k → jensen α) :
    ∃ (m : ℕ) (ψ : Language.set.Formula (Fin 2 ⊕ Fin m)) (w' : Fin m → jensen α),
      IsLevySigma n ψ ∧
      (∀ x : jensen α, (∃ y, φ.Realize (Sum.elim ![x, y] w)) →
        ∃ y, ψ.Realize (Sum.elim ![x, y] w')) ∧
      ∀ x y : jensen α, ψ.Realize (Sum.elim ![x, y] w') →
        φ.Realize (Sum.elim ![x, y] w) ∧ ∀ y', ψ.Realize (Sum.elim ![x, y'] w') → y' = y := sorry

/-- `□_κ`: a coherent family of closed unbounded sets of order type at most `κ` (README 5.3). -/
def Square (κ : Cardinal.{0}) : Prop :=
  ∃ C : Ordinal.{0} → Set Ordinal.{0}, ∀ ν, Order.IsSuccLimit ν → κ.ord < ν →
    ν < (Order.succ κ).ord →
      C ν ⊆ Set.Iio ν ∧ IsClub {x : Set.Iio ν | x.1 ∈ C ν} ∧
      (∃ f : C ν → Ordinal.{0}, StrictMono f ∧ ∀ x, f x < κ.ord) ∧
      ∀ μ < ν, Order.IsSuccLimit μ → IsLUB (C ν ∩ Set.Iio μ) μ → C μ = C ν ∩ Set.Iio μ

/-- Jensen: `V = L` implies `□_κ` for every uncountable cardinal `κ` (README 5.3). -/
theorem square_of_forall_mem (hVL : ∀ x : ZFSet.{0}, x ∈ constructibleUniverse)
    {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) : Square κ := sorry

end TauCetiRoadmap.FineStructureOfL
