module

public import Mathlib

/-!
# Anti-properties of topological spaces: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states some of its
definitions and headline theorems against the pinned Mathlib, with `sorry` for proofs. The forms
below are suggestions, not an exhaustive checklist.
-/

@[expose] public section

namespace TauCetiRoadmap.TopologicalAntiProperties

open Set Topology

universe u

/-! ## Layer 1: spectra and anti-properties -/

/-- A property of topological spaces. -/
abbrev SpaceProperty : Type (u + 1) := ∀ (X : Type u) [TopologicalSpace X], Prop

/-- Invariance under homeomorphism. -/
def IsHomeoInvariant (P : SpaceProperty.{u}) : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y], (X ≃ₜ Y) → P X → P Y

/-- Inheritance by subspaces. -/
def IsHereditary (P : SpaceProperty.{u}) : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] (s : Set X), P X → P s

/-- `X` is in the spectrum of `P` if every topology on `X` has `P`. -/
def InSpectrum (P : SpaceProperty.{u}) (X : Type u) : Prop := ∀ t : TopologicalSpace X, @P X t

/-- The anti-property of `P`. -/
def Anti (P : SpaceProperty.{u}) : SpaceProperty.{u} :=
  fun X _ ↦ ∀ s : Set X, P s → InSpectrum P s

/-- 1.1 The spectrum only depends on the cardinality. -/
theorem inSpectrum_congr {P : SpaceProperty.{u}} (hP : IsHomeoInvariant P) {X Y : Type u}
    (e : X ≃ Y) : InSpectrum P X ↔ InSpectrum P Y := sorry

/-- 1.2 Anti-properties are hereditary. -/
theorem isHereditary_anti {P : SpaceProperty.{u}} (hP : IsHomeoInvariant P) :
    IsHereditary (Anti P) := sorry

/-- 1.2 A space with a hereditary property is anti-anti of it. -/
theorem anti_anti_of_isHereditary {P : SpaceProperty.{u}} (hP : IsHereditary P) {X : Type u}
    [TopologicalSpace X] (hX : P X) : Anti (Anti P) X := sorry

/-! ## Layer 2: separation axioms and connectedness -/

variable {X : Type u} [TopologicalSpace X]

/-- 2.1 Anti-T₀ spaces are the indiscrete spaces. -/
theorem anti_t0Space_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ T0Space Y) X ↔ IndiscreteTopology X := sorry

/-- 2.1 Anti-T₂ spaces are those with a total specialisation preorder. -/
theorem anti_t2Space_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ T2Space Y) X ↔ ∀ x y : X, x ⤳ y ∨ y ⤳ x := sorry

/-- 2.1 The open sets form a chain exactly when specialisation is total. -/
theorem isChain_isOpen_iff :
    IsChain (· ⊆ ·) {U : Set X | IsOpen U} ↔ ∀ x y : X, x ⤳ y ∨ y ⤳ x := sorry

/-- 2.1 The T₁ spaces are those which are anti- "the open sets form a chain". -/
theorem anti_isChain_isOpen_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ IsChain (· ⊆ ·) {U : Set Y | IsOpen U}) X ↔
      T1Space X := sorry

/-- 2.2 Anti-connected means totally disconnected. -/
theorem anti_preconnectedSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ PreconnectedSpace Y) X ↔ TotallyDisconnectedSpace X :=
  sorry

/-! ## Layer 3: compactness -/

/-- 3.1 Anti-compact means that compact sets are finite. -/
theorem anti_compactSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ CompactSpace Y) X ↔
      ∀ s : Set X, IsCompact s → s.Finite := sorry

/-- 3.2 A sequential anti-compact T₁ space is discrete. -/
theorem discreteTopology_of_anti_compactSpace [T1Space X] [SequentialSpace X]
    (h : Anti (fun Y [TopologicalSpace Y] ↦ CompactSpace Y) X) : DiscreteTopology X := sorry

/-- 3.4 Anti-Lindelöf means that Lindelöf sets are countable. -/
theorem anti_lindelofSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ LindelofSpace Y) X ↔
      ∀ s : Set X, IsLindelof s → s.Countable := sorry

/-! ## Layer 4: KC and US spaces -/

/-- A space is KC if its compact sets are closed. -/
class KCSpace (X : Type*) [TopologicalSpace X] : Prop where
  isClosed_of_isCompact : ∀ s : Set X, IsCompact s → IsClosed s

/-- A space is US if no sequence has two limits. -/
class USSpace (X : Type*) [TopologicalSpace X] : Prop where
  eq_of_tendsto : ∀ (f : ℕ → X) (x y : X),
    Filter.Tendsto f Filter.atTop (𝓝 x) → Filter.Tendsto f Filter.atTop (𝓝 y) → x = y

/-- 4.1 A sequential space is KC if and only if it is US. -/
theorem kcSpace_iff_usSpace [SequentialSpace X] : KCSpace X ↔ USSpace X := sorry

/-- 4.2 When the one-point compactification is KC. -/
theorem kcSpace_onePoint_iff :
    KCSpace (OnePoint X) ↔
      KCSpace X ∧
        ∀ A : Set X, (∀ K : Set X, IsCompact K → IsClosed (A ∩ K)) → IsClosed A := sorry

/-! ## Layer 5: hyperconnectedness, ultraconnectedness and sobriety -/

/-- 5.1 Anti-hyperconnected spaces are the quasi-sober T₁ spaces. -/
theorem anti_preirreducibleSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ PreirreducibleSpace Y) X ↔ T1Space X ∧ QuasiSober X :=
  sorry

/-- A space is ultraconnected if any two nonempty closed sets meet. -/
class UltraconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  nonempty_inter : ∀ s t : Set X, IsClosed s → IsClosed t → s.Nonempty → t.Nonempty →
    (s ∩ t).Nonempty

/-- 5.3 Anti-ultraconnected spaces are the T₁ spaces. -/
theorem anti_ultraconnectedSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ UltraconnectedSpace Y) X ↔ T1Space X := sorry

/-- 5.3 Anti-sober spaces are the indiscrete spaces. -/
theorem anti_sober_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ T0Space Y ∧ QuasiSober Y) X ↔
      IndiscreteTopology X := sorry

/-! ## Layer 6: normality -/

/-- 6.1 The topology whose nonempty open sets are those containing `a`. -/
@[reducible] def particularPoint {Y : Type*} (a : Y) : TopologicalSpace Y where
  IsOpen s := s.Nonempty → a ∈ s
  isOpen_univ _ := mem_univ a
  isOpen_inter _ _ hs ht := fun ⟨x, hx⟩ ↦ ⟨hs ⟨x, hx.1⟩, ht ⟨x, hx.2⟩⟩
  isOpen_sUnion _ hS := fun ⟨x, s, hs, hx⟩ ↦ ⟨s, hs, hS s hs ⟨x, hx⟩⟩

/-- 6.2 The classification of anti-normal spaces. The three-point space is written as
`Option Bool` with the particular point `none`. -/
theorem anti_normalSpace_iff :
    Anti (fun Y [TopologicalSpace Y] ↦ NormalSpace Y) X ↔
      (∀ x y z : X, x = y ∨ x = z ∨ y = z) ∨
        Nonempty (@Homeomorph X (ULift.{u} (Option Bool)) _
          (particularPoint (ULift.up none))) := sorry

/-! ## Layer 7: perfect, resolvable and Luzin spaces -/

/-- A space is resolvable if it has two disjoint dense subsets. -/
def IsResolvable (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∃ s t : Set Y, Dense s ∧ Dense t ∧ Disjoint s t

/-- 7.1 Only the empty types are in the spectrum of perfectness. -/
theorem inSpectrum_perfectSpace_iff {Y : Type u} :
    InSpectrum (fun Z [TopologicalSpace Z] ↦ PerfectSpace Z) Y ↔ IsEmpty Y := sorry

/-- 7.2 Only the empty types are in the spectrum of resolvability. -/
theorem inSpectrum_isResolvable_iff {Y : Type u} :
    InSpectrum (fun Z [TopologicalSpace Z] ↦ IsResolvable Z) Y ↔ IsEmpty Y := sorry

/-- 7.3 The spectrum of the Luzin property consists of the countable types. -/
theorem inSpectrum_luzin_iff {Y : Type u} :
    InSpectrum (fun Z [TopologicalSpace Z] ↦ ∀ s : Set Z, IsNowhereDense s → s.Countable) Y ↔
      Countable Y := sorry

end TauCetiRoadmap.TopologicalAntiProperties
