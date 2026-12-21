module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFSet

/-!
# The fine structure of the constructible hierarchy: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Everything is in universe `0`. The hierarchy is Schindler–Zeman's: `jensen α` is the level `S_α`
built from their fifteen basis functions, and is `J_α` for limit `α` (README Conventions). The
definitions used from other roadmaps (the Lévy hierarchy, `Σ_n`-elementary maps and cardinals in a
class of TransitiveModelsAndAbsoluteness, and `Def`, `L_α` and the class `L` of
ConstructibleUniverse) are restated here under their names, so that this file imports no other
roadmap.

Statements are made for the pure structures `J_α`, without a predicate. These headline theorems
are not statable at the pins:

- Theorem 1.15 in its coded form (README 1.3), a single `Σ₁` formula `Ψ(i, a, y)` that is a Skolem
  function for every `Σ₁` formula at once: it needs a coding, inside `J_α`, of formulas by natural
  numbers and of finite assignments by sets, which neither Mathlib nor Tau Ceti has. Its
  consequence for one formula at a time, uniformly in `α`, is
  `exists_uniform_sigma_one_uniformization`.
- The soundness and solidity of every `J_α` (README 5.1), the extension of embeddings (README
  Layer 3) and the fine ultrapowers (README Layer 4): they need `J`-structures with a predicate and
  the reducts `M^{n,p}`, structures for the language `set⁺` with one predicate of README 0.4, which
  the pins lack; solidity also needs the standard witnesses, collapses of hulls of such structures,
  and the fine ultrapowers extenders over such structures.
-/

@[expose] public section

namespace TauCetiRoadmap.FineStructureOfL

open FirstOrder FirstOrder.Language Cardinal Ordinal

/-! ## Restated from TransitiveModelsAndAbsoluteness and ConstructibleUniverse -/

mutual
  /-- The `Σ_n` formulas of the Lévy hierarchy (TransitiveModelsAndAbsoluteness §1.1). -/
  inductive IsLevySigma {α : Type} : ℕ → ∀ {k : ℕ}, Language.set.BoundedFormula α k → Prop
    | zero {k : ℕ} {φ : Language.set.BoundedFormula α k} (h : φ.IsDeltaZero) : IsLevySigma 0 φ
    | of_pi {n k : ℕ} {φ : Language.set.BoundedFormula α k} (h : IsLevyPi n φ) :
        IsLevySigma (n + 1) φ
    | ex {n k : ℕ} {φ : Language.set.BoundedFormula α (k + 1)} (h : IsLevySigma (n + 1) φ) :
        IsLevySigma (n + 1) φ.ex
  /-- The `Π_n` formulas of the Lévy hierarchy (TransitiveModelsAndAbsoluteness §1.1). -/
  inductive IsLevyPi {α : Type} : ℕ → ∀ {k : ℕ}, Language.set.BoundedFormula α k → Prop
    | zero {k : ℕ} {φ : Language.set.BoundedFormula α k} (h : φ.IsDeltaZero) : IsLevyPi 0 φ
    | of_sigma {n k : ℕ} {φ : Language.set.BoundedFormula α k} (h : IsLevySigma n φ) :
        IsLevyPi (n + 1) φ
    | all {n k : ℕ} {φ : Language.set.BoundedFormula α (k + 1)} (h : IsLevyPi (n + 1) φ) :
        IsLevyPi (n + 1) φ.all
end

/-- A map of structures of the language of set theory is `Σ_n`-elementary when it preserves and
reflects every `Σ_n` formula (TransitiveModelsAndAbsoluteness §1.2). -/
def IsSigmaElementary (n : ℕ) {M N : Type*} [Language.set.Structure M] [Language.set.Structure N]
    (f : M → N) : Prop :=
  ∀ (k : ℕ) (φ : Language.set.Formula (Fin k)), IsLevySigma n φ →
    ∀ v : Fin k → M, φ.Realize (f ∘ v) ↔ φ.Realize v

/-- `α` is a cardinal in the class `C`: `C` contains no injection of `α` into a smaller ordinal
(TransitiveModelsAndAbsoluteness §0.2). -/
def IsCardinalIn (C : Set ZFSet.{0}) (α : Ordinal.{0}) : Prop :=
  ∀ β < α, ∀ f ∈ C, ¬ ZFSet.IsInjFunc α.toZFSet β.toZFSet f

/-- `Def(X)`: the subsets of `X` definable over `(X, ∈)` with parameters
(ConstructibleUniverse §0.1). -/
noncomputable def definableSubsets (X : ZFSet.{0}) : ZFSet.{0} :=
  X.powerset.sep fun y => ∃ (k : ℕ) (φ : Language.set.Formula (Fin 1 ⊕ Fin k)) (w : Fin k → X),
    ∀ (z : ZFSet.{0}) (hz : z ∈ X), z ∈ y ↔ φ.Realize (Sum.elim ![⟨z, hz⟩] w)

/-- The constructible hierarchy `L_α` (ConstructibleUniverse §0.2). -/
noncomputable def constructible (α : Ordinal.{0}) : ZFSet.{0} :=
  Ordinal.limitRecOn α ∅ (fun _ X => definableSubsets X)
    (fun o _ ih => ZFSet.iUnion fun β : Set.Iio o => ih β.1 β.2)

/-- The constructible universe `L` (ConstructibleUniverse §0.3). -/
def constructibleUniverse : Set ZFSet.{0} :=
  {x | ∃ α, x ∈ constructible α}

/-! ## Layer 0: rudimentary functions and the Jensen hierarchy -/

/-- The ordinal of a set: the least ordinal that is not a member (README 0.3). -/
noncomputable def ordinalOf (A : ZFSet.{0}) : Ordinal.{0} :=
  sInf {α | α.toZFSet ∉ A}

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
/-- Schindler–Zeman's basis functions `F_0, …, F_14` (README 0.1). -/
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

/-- Lemma 1.4 (README 0.2): for a transitive set `U`, the subsets of `U` in the rudimentary closure
of `U ∪ {U}` are exactly the subsets of `U` definable over `(U, ∈)` with parameters. -/
theorem rud_inter_powerset_eq_definableSubsets {U : ZFSet.{0}} (hU : U.IsTransitive) :
    {y | ∃ (k : ℕ) (f : (Fin k → ZFSet.{0}) → ZFSet.{0}) (x : Fin k → ZFSet.{0}),
      IsRud f ∧ (∀ i, x i ∈ insert U U) ∧ y = f x ∧ y ⊆ U} =
      (definableSubsets U : Set ZFSet.{0}) := sorry

/-- `J_{α+ω}` is the rudimentary closure of `J_α ∪ {J_α}` (README 0.3). -/
theorem jensen_add_omega {α : Ordinal.{0}} (hα : α = 0 ∨ Order.IsSuccLimit α) :
    (jensen (α + ω) : Set ZFSet.{0}) =
      {y | ∃ (k : ℕ) (f : (Fin k → ZFSet.{0}) → ZFSet.{0}) (x : Fin k → ZFSet.{0}),
        IsRud f ∧ (∀ i, x i ∈ insert (jensen α) (jensen α)) ∧ y = f x} := sorry

/-- `J_α ∩ On = α` for limit `α` (README 0.3). -/
theorem ordinalOf_jensen {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    ordinalOf (jensen α) = α := sorry

/-- `J_{α+ω} ∩ P(J_α) = Def(J_α)` (README 0.3; Schindler–Zeman, Lemma 1.7). -/
theorem sep_subset_jensen_add_omega {α : Ordinal.{0}} (hα : α = 0 ∨ Order.IsSuccLimit α) :
    (jensen (α + ω)).sep (· ⊆ jensen α) = definableSubsets (jensen α) := sorry

/-! ## Layer 1: `J`-structures and `Σ₁` definability -/

/-- `Σ₁` uniformization over the levels, uniformly in `α` (README 1.3; a consequence of
Schindler–Zeman, Theorem 1.15): for every `Σ₁` formula `φ(x, y, w⃗)` there is one `Σ₁` formula
`ψ(x, y, w⃗)` that, in every `J_α` with `α` a limit and for all parameters `w⃗`, defines a partial
function of `x` with the same domain as `φ` whose graph is contained in `φ`. -/
theorem exists_uniform_sigma_one_uniformization {k : ℕ}
    (φ : Language.set.Formula (Fin 2 ⊕ Fin k)) (hφ : IsLevySigma 1 φ) :
    ∃ ψ : Language.set.Formula (Fin 2 ⊕ Fin k), IsLevySigma 1 ψ ∧
      ∀ α : Ordinal.{0}, Order.IsSuccLimit α → ∀ w : Fin k → jensen α,
        (∀ x : jensen α, (∃ y, φ.Realize (Sum.elim ![x, y] w)) →
          ∃ y, ψ.Realize (Sum.elim ![x, y] w)) ∧
        ∀ x y : jensen α, ψ.Realize (Sum.elim ![x, y] w) →
          φ.Realize (Sum.elim ![x, y] w) ∧ ∀ y', ψ.Realize (Sum.elim ![x, y'] w) → y' = y := sorry

/-- Lemma 1.17 (README 1.3): for a limit `α`, a partial map of `α` onto `J_α` that is `Σ₁` over
`J_α` with parameters. -/
theorem exists_sigma_one_surjection {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    ∃ (k : ℕ) (φ : Language.set.Formula (Fin 2 ⊕ Fin k)) (w : Fin k → jensen α),
      IsLevySigma 1 φ ∧
      (∀ ξ x x' : jensen α, φ.Realize (Sum.elim ![ξ, x] w) →
        φ.Realize (Sum.elim ![ξ, x'] w) → x = x') ∧
      (∀ ξ x : jensen α, φ.Realize (Sum.elim ![ξ, x] w) → ξ.1 ∈ α.toZFSet) ∧
      ∀ x : jensen α, ∃ ξ : jensen α, φ.Realize (Sum.elim ![ξ, x] w) := sorry

/-- Condensation for the pure levels (README 1.4; Schindler–Zeman, Theorem 1.16). -/
theorem exists_eq_jensen_of_isSigmaElementary {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {X : ZFSet.{0}} (hX : X.IsTransitive) (π : X → jensen α) (hπ : IsSigmaElementary 1 π) :
    ∃ β ≤ α, (β = 0 ∨ Order.IsSuccLimit β) ∧ X = jensen β := sorry

/-- Acceptability of `J_α` (README 1.5; Schindler–Zeman, Definition 1.20). -/
def IsAcceptable (α : Ordinal.{0}) : Prop :=
  ∀ ξ < α, Order.IsSuccLimit ξ → ∀ τ < ξ,
    (∃ x ∈ jensen (ξ + ω), x ⊆ τ.toZFSet ∧ x ∉ jensen ξ) →
      ∃ f ∈ jensen (ξ + ω), ZFSet.IsSurjFunc τ.toZFSet ξ.toZFSet f

/-- `L_α ⊆ J_{ω·α} ⊆ L_{ω·α}` for every ordinal `α` (README 1.6). -/
theorem constructible_subset_jensen (α : Ordinal.{0}) :
    constructible α ⊆ jensen (ω * α) ∧ jensen (ω * α) ⊆ constructible (ω * α) := sorry

/-- `J_α = L_α` whenever `ω·α = α` (README 1.6). -/
theorem jensen_eq_constructible {α : Ordinal.{0}} (hα : ω * α = α) :
    jensen α = constructible α := sorry

/-- `L` is the union of the `J_λ` over limit ordinals `λ` (README 1.6). -/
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
