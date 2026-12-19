import Mathlib

/-!
# Scattered spaces and the Cantor–Bendixson rank: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib, each with `sorry`, using Mathlib's iterated derived sets
`iteratedDerivedSet` (notation `sᵈ[a]`, scoped in `CantorBendixson`) and perfect kernel
`perfectKernel`. Every headline theorem of the README is statable at the pins and
is stated here.
-/

open Set Function Topology MeasureTheory Ordinal
open scoped CantorBendixson

universe u

namespace TauCetiRoadmap.ScatteredSpacesAndCantorBendixsonRank

/-! ## Layer 1: Scattered spaces -/

/-- 1.1 A topological space is scattered when every nonempty subset `s` contains a point that is
not an accumulation point of `s`, that is, a point isolated in `s`. -/
def IsScattered (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Nonempty → ∃ x ∈ s, x ∉ derivedSet s

/-- 1.2 Four equivalent forms of scatteredness: every nonempty subset has a point isolated in it
by Mathlib's derived set; every nonempty subset `s` has a point `x` and an open `U` with
`U ∩ s = {x}`; the perfect kernel of the space is empty; some iterated derived set of the space
is empty. -/
theorem isScattered_tfae (X : Type u) [TopologicalSpace X] :
    List.TFAE [IsScattered X,
      ∀ s : Set X, s.Nonempty → ∃ x ∈ s, ∃ U : Set X, IsOpen U ∧ U ∩ s = {x},
      perfectKernel (univ : Set X) = ∅,
      ∃ a : Ordinal.{u}, (univ : Set X)ᵈ[a] = ∅] := by
  sorry

/-- 1.3 The product of two scattered spaces is scattered. -/
theorem IsScattered.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsScattered X) (hY : IsScattered Y) : IsScattered (X × Y) := by
  sorry

/-- 1.4 A continuous image of a compact scattered space in a Hausdorff space is scattered. -/
theorem IsScattered.of_surjective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f)
    (hX : IsScattered X) : IsScattered Y := by
  sorry

/-! ## Layer 2: The Cantor–Bendixson rank -/

/-- 2.1 In a second-countable space the iterated derived sets of any set reach its perfect kernel
at a countable ordinal. -/
theorem exists_lt_omega_one_iteratedDerivedSet_eq_perfectKernel {X : Type u}
    [TopologicalSpace X] [SecondCountableTopology X] (s : Set X) :
    ∃ a : Ordinal.{u}, a < ω₁ ∧ sᵈ[a] = perfectKernel s := by
  sorry

/-- 2.2 A nonempty compact scattered space has an iterated derived set that is finite and
nonempty and whose derived set is empty. -/
theorem IsScattered.exists_finite_nonempty_iteratedDerivedSet {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [Nonempty X] (hX : IsScattered X) :
    ∃ a : Ordinal.{u}, ((univ : Set X)ᵈ[a]).Finite ∧ ((univ : Set X)ᵈ[a]).Nonempty ∧
      (univ : Set X)ᵈ[a + 1] = ∅ := by
  sorry

/-! ## Layer 3: Countable compact spaces -/

/-- 3.1 A countable compact Hausdorff space is metrizable. -/
theorem metrizableSpace_of_countable (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Countable X] : TopologicalSpace.MetrizableSpace X := by
  sorry

/-- 3.2 Mazurkiewicz–Sierpiński: a countable compact Hausdorff space whose `a`-th derived set,
for some `a > 0`, has exactly `n ≥ 1` points is homeomorphic to the ordinal interval
`[0, ω ^ a * n]`. -/
theorem nonempty_homeomorph_Iic_opow_mul {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Countable X] {a : Ordinal.{u}} (ha : 0 < a) {n : ℕ} (hn : 0 < n)
    (hX : ((univ : Set X)ᵈ[a]).encard = n) :
    Nonempty (X ≃ₜ Iic (ω ^ a * n : Ordinal.{u})) := by
  sorry

/-- 3.3 Every nonempty countable compact Hausdorff space is homeomorphic to an interval `[0, γ]`
of ordinals with `γ` countable. -/
theorem exists_lt_omega_one_nonempty_homeomorph_Iic (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] [Nonempty X] :
    ∃ γ : Ordinal.{u}, γ < ω₁ ∧ Nonempty (X ≃ₜ Iic γ) := by
  sorry

/-! ## Layer 4: Compact scattered spaces, maps onto the interval and measures -/

/-- 4.1 A compact Hausdorff space is scattered if and only if it admits no
continuous map onto the unit interval. -/
theorem isScattered_iff_not_exists_surjective_unitInterval (K : Type*) [TopologicalSpace K]
    [CompactSpace K] [T2Space K] :
    IsScattered K ↔ ¬ ∃ f : C(K, unitInterval), Surjective f := by
  sorry

/-- 4.2 On a compact T1 scattered space, every finite outer-regular Borel measure is the
sum of its point masses. -/
theorem IsScattered.measure_eq_sum_dirac {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [T1Space K] [MeasurableSpace K] [BorelSpace K] (hK : IsScattered K) (μ : Measure K)
    [IsFiniteMeasure μ] [μ.OuterRegular] :
    μ = Measure.sum (fun x : K => μ {x} • Measure.dirac x) := by
  sorry

end TauCetiRoadmap.ScatteredSpacesAndCantorBendixsonRank
