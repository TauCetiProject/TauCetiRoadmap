import Mathlib

/-!
# Cardinal invariants of topological spaces: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body.

A cardinal invariant enters a statement only through a bound by a cardinal `κ : Cardinal.{u}`
for a space `X : Type u`: "the character of `X` is at most `κ`" is the proposition
`CharacterLE X κ`, and so on. No invariant is defined as an infimum or supremum, so no statement
depends on the value of `sInf ∅` or on the convention of adding `ℵ₀`.
-/

noncomputable section

open Set Filter Topology Cardinal TopologicalSpace

universe u

namespace TauCetiRoadmap.CardinalInvariantsOfTopologicalSpaces

variable (X : Type u) [TopologicalSpace X]

/-- 1.1 Character at most `κ`: every point has a neighbourhood basis (of not necessarily open
sets) with at most `κ` members. -/
def CharacterLE (κ : Cardinal.{u}) : Prop :=
  ∀ x : X, ∃ B : Set (Set X), #B ≤ κ ∧ (𝓝 x).HasBasis (fun s => s ∈ B) id

/-- 1.1 Pseudocharacter at most `κ`: every point is the intersection of a family of at most `κ`
open sets. -/
def PseudoCharacterLE (κ : Cardinal.{u}) : Prop :=
  ∀ x : X, ∃ 𝒰 : Set (Set X), #𝒰 ≤ κ ∧ (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x}

/-- 1.1 Lindelöf number at most `κ`: every open cover has a subcover with at most `κ`
members. -/
def LindelofNumberLE (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = Set.univ

/-- 1.1 Hereditary Lindelöf number at most `κ`: every family of open sets has a subfamily with
at most `κ` members and the same union. -/
def HereditaryLindelofNumberLE (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = ⋃₀ 𝒰

/-- 1.1 Spread at most `κ`: every subset that is discrete in the subspace topology has at most
`κ` points. -/
def SpreadLE (κ : Cardinal.{u}) : Prop :=
  ∀ D : Set X, DiscreteTopology D → #D ≤ κ

/-- 1.1 Cellularity at most `κ`: every family of pairwise disjoint nonempty open sets has at
most `κ` members. -/
def CellularityLE (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒞 : Set (Set X), (∀ U ∈ 𝒞, IsOpen U ∧ U.Nonempty) → 𝒞.PairwiseDisjoint id → #𝒞 ≤ κ

variable {X}

/-! ## Layer 1: bounds through a dense set -/

/-- 1.2 A Hausdorff space with a dense set `D` has at most `2 ^ 2 ^ #D` points. -/
theorem mk_le_two_pow_two_pow_of_dense [T2Space X] {D : Set X} (hD : Dense D) :
    #X ≤ (2 : Cardinal) ^ (2 : Cardinal) ^ #D := by
  sorry

/-- 1.3 A Hausdorff space with a dense set `D` and character at most `λ` has at most `#D ^ λ`
points. -/
theorem mk_le_pow_of_dense_of_characterLE [T2Space X] {D : Set X} (hD : Dense D)
    {lam : Cardinal.{u}} (hχ : CharacterLE X lam) : #X ≤ #D ^ lam := by
  sorry

/-- 1.4 A regular space with a dense set `D` has a basis with at most `2 ^ #D` members. -/
theorem exists_isTopologicalBasis_mk_le_two_pow_of_dense [RegularSpace X] {D : Set X}
    (hD : Dense D) : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ 2 ^ #D := by
  sorry

/-! ## Layer 2: the bounds `2 ^ κ` -/

/-- 2.1 Hajnal–Juhász, first inequality: a space with spread and pseudocharacter at most
`κ` has at most `2 ^ κ` points. -/
theorem mk_le_two_pow_of_spreadLE_of_pseudoCharacterLE {κ : Cardinal.{u}}
    (hs : SpreadLE X κ) (hψ : PseudoCharacterLE X κ) : #X ≤ 2 ^ κ := by
  sorry

/-- 2.2 Hajnal–Juhász, second inequality: a Hausdorff space with cellularity and character at
most `κ` has at most `2 ^ κ` points. -/
theorem mk_le_two_pow_of_cellularityLE_of_characterLE [T2Space X] {κ : Cardinal.{u}}
    (hc : CellularityLE X κ) (hχ : CharacterLE X κ) : #X ≤ 2 ^ κ := by
  sorry

/-- 2.3 A Hausdorff space with hereditary Lindelöf number at most `κ` has at most `2 ^ κ`
points. -/
theorem mk_le_two_pow_of_hereditaryLindelofNumberLE [T2Space X] {κ : Cardinal.{u}}
    (h : HereditaryLindelofNumberLE X κ) : #X ≤ 2 ^ κ := by
  sorry

/-- 2.4 Arhangel'skii's theorem: a Hausdorff space with character and Lindelöf number at most
`κ` has at most `2 ^ κ` points. -/
theorem mk_le_two_pow_of_characterLE_of_lindelofNumberLE [T2Space X] {κ : Cardinal.{u}}
    (hχ : CharacterLE X κ) (hL : LindelofNumberLE X κ) : #X ≤ 2 ^ κ := by
  sorry

/-- 2.5 A first-countable Lindelöf Hausdorff space has at most continuum many points. -/
theorem mk_le_continuum_of_lindelofSpace_of_firstCountable [T2Space X] [LindelofSpace X]
    [FirstCountableTopology X] : #X ≤ 𝔠 := by
  sorry

/-! ## Layer 3: compact Hausdorff spaces -/

/-- 3.1 Čech–Pospíšil: if every neighbourhood basis of every point of a nonempty compact
Hausdorff space has at least `κ` members, for an infinite `κ`, the space has at least `2 ^ κ`
points. -/
theorem two_pow_le_mk_of_forall_hasBasis [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (h : ∀ x : X, ∀ B : Set (Set X), (𝓝 x).HasBasis (fun s => s ∈ B) id → κ ≤ #B) :
    2 ^ κ ≤ #X := by
  sorry

/-- 3.2 A compact Hausdorff space with fewer than continuum many points is scattered: every
nonempty subset has a point that is isolated in it. -/
theorem exists_isolated_of_mk_lt_continuum [CompactSpace X] [T2Space X] (hX : #X < 𝔠)
    {A : Set X} (hA : A.Nonempty) : ∃ x ∈ A, ∃ U : Set X, IsOpen U ∧ U ∩ A = {x} := by
  sorry

/-- 3.3 In a compact Hausdorff space, a family `𝒩` such that every open set is a union of
members of `𝒩` yields a basis with at most `#𝒩` members. -/
theorem exists_isTopologicalBasis_mk_le_of_network [CompactSpace X] [T2Space X]
    {𝒩 : Set (Set X)} (h𝒩 : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ N ∈ 𝒩, x ∈ N ∧ N ⊆ U) :
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ #𝒩 := by
  sorry

end TauCetiRoadmap.CardinalInvariantsOfTopologicalSpaces
