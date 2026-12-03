/-
Copyright (c) 2026 Pascal van den Bosch. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import TauCeti.Analysis.Normed.Operator.WeaklyCompact

/-!
# Marcinkiewicz spaces and the Grothendieck property: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, the roadmap's headline theorems that are statable there, each with `sorry`,
together with the definitions their statements need: the distribution function, the decreasing
rearrangement and the atomless predicate of Layer 1, and the Grothendieck property and the
countable interpolation property of Layer 3.

Headline theorems of the README that are not statable at the pins, and what each lacks:

* Layer 2, completeness and full symmetry of the Marcinkiewicz space and the identification of
  weak `L^p`: the Banach function space `E_ρ(μ)` and the Marcinkiewicz space `M_ψ(μ)`, which
  Layer 2 builds.
* Layer 3, the theorems of Kühn and Lotz, the dual disjointification and the criterion for
  order continuity of the dual norm: the lattice structure on `StrongDual ℝ E` for a Banach
  lattice `E`, which Layer 3 builds.
* Layer 4, the endpoint criteria, the transfer theorem and the sigma-finite and weak `L^p`
  results: the Marcinkiewicz space `M_ψ(μ)` and the fully symmetric spaces `E(μ)`.

No stand-in for `M_ψ(μ)` is given.
-/

open MeasureTheory Filter Topology Set
open scoped ENNReal ZeroAtInfty

namespace TauCetiRoadmap.MarcinkiewiczSpaces

/-! ## Layer 1: distribution functions and rearrangements -/

section Rearrangement

variable {X : Type*} [MeasurableSpace X] (μ : Measure X)

/-- The distribution function `d_f(s) = μ {x | s < f x}`. -/
noncomputable def distribution (f : X → ℝ≥0∞) (s : ℝ≥0∞) : ℝ≥0∞ :=
  μ {x | s < f x}

/-- The decreasing rearrangement `f*(t) = inf {s | d_f(s) ≤ t}`. Only `t > 0` is used. -/
noncomputable def decreasingRearrangement (f : X → ℝ≥0∞) (t : ℝ) : ℝ≥0∞ :=
  sInf {s | distribution μ f s ≤ ENNReal.ofReal t}

/-- A measure is atomless if every measurable set of positive measure contains a measurable
subset of strictly smaller positive measure. This is stronger than `NoAtoms`. -/
def IsAtomless : Prop :=
  ∀ A, MeasurableSet A → 0 < μ A → ∃ B ⊆ A, MeasurableSet B ∧ 0 < μ B ∧ μ B < μ A

variable {μ}

/-- The duality between the rearrangement and the distribution function. -/
theorem decreasingRearrangement_le_iff (f : X → ℝ≥0∞) (t : ℝ) (s : ℝ≥0∞) :
    decreasingRearrangement μ f t ≤ s ↔ distribution μ f s ≤ ENNReal.ofReal t := by
  sorry

/-- The rearrangement only depends on the almost-everywhere class. -/
theorem decreasingRearrangement_congr_ae {f g : X → ℝ≥0∞} (h : f =ᵐ[μ] g) :
    decreasingRearrangement μ f = decreasingRearrangement μ g := by
  sorry

/-- Equimeasurability: `f*` on `(0, ∞)` with Lebesgue measure has the distribution function
of `f`. -/
theorem distribution_decreasingRearrangement (f : X → ℝ≥0∞) (s : ℝ≥0∞) :
    distribution (volume.restrict (Ioi (0 : ℝ))) (decreasingRearrangement μ f) s =
      distribution μ f s := by
  sorry

/-- The rearrangement preserves the integral. -/
theorem lintegral_decreasingRearrangement [SFinite μ] {f : X → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ t in Ioi (0 : ℝ), decreasingRearrangement μ f t = ∫⁻ x, f x ∂μ := by
  sorry

/-- The truncation formula `∫_{(0,t]} f* = inf_c (∫ (f - c) dμ + t c)`. -/
theorem lintegral_Ioc_decreasingRearrangement [SFinite μ] {f : X → ℝ≥0∞} (hf : Measurable f)
    {t : ℝ} (ht : 0 ≤ t) :
    ∫⁻ s in Ioc 0 t, decreasingRearrangement μ f s =
      ⨅ c : ℝ≥0∞, (∫⁻ x, (f x - c) ∂μ) + ENNReal.ofReal t * c := by
  sorry

/-- Subadditivity of the integrated rearrangement. -/
theorem lintegral_Ioc_decreasingRearrangement_add_le [SFinite μ] {f g : X → ℝ≥0∞}
    (hf : Measurable f) (hg : Measurable g) {t : ℝ} (ht : 0 ≤ t) :
    ∫⁻ s in Ioc 0 t, decreasingRearrangement μ (f + g) s ≤
      (∫⁻ s in Ioc 0 t, decreasingRearrangement μ f s) +
        ∫⁻ s in Ioc 0 t, decreasingRearrangement μ g s := by
  sorry

/-- Sierpiński's theorem: an atomless measure takes every value below the measure of a set of
finite measure on its measurable subsets. -/
theorem IsAtomless.exists_subset_measure_eq (hμ : IsAtomless μ) {C : Set X}
    (hC : MeasurableSet C) (hCfin : μ C ≠ ∞) {t : ℝ≥0∞} (ht : t ≤ μ C) :
    ∃ A ⊆ C, MeasurableSet A ∧ μ A = t := by
  sorry

/-- On an atomless sigma-finite space, the integrated rearrangement is a supremum of integrals
over sets of the given measure. -/
theorem IsAtomless.lintegral_Ioc_decreasingRearrangement [SigmaFinite μ] (hμ : IsAtomless μ)
    {f : X → ℝ≥0∞} (hf : Measurable f) {t : ℝ} (ht : 0 ≤ t)
    (htX : ENNReal.ofReal t ≤ μ univ) :
    ∫⁻ s in Ioc 0 t, decreasingRearrangement μ f s =
      ⨆ (A : Set X) (_ : MeasurableSet A) (_ : μ A = ENNReal.ofReal t), ∫⁻ x in A, f x ∂μ := by
  sorry

end Rearrangement

/-! ## Layer 3: Grothendieck spaces -/

section Grothendieck

variable (𝕜 : Type*) (E : Type*) [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- A normed space is *Grothendieck* if every weak-star convergent sequence in its dual
converges weakly to the same limit. -/
def IsGrothendieck : Prop :=
  ∀ (x : ℕ → StrongDual 𝕜 E) (x₀ : StrongDual 𝕜 E),
    Tendsto (fun n ↦ StrongDual.toWeakDual (x n)) atTop
        (𝓝 (StrongDual.toWeakDual x₀)) →
      Tendsto (fun n ↦ toWeakSpace 𝕜 (StrongDual 𝕜 E) (x n)) atTop
        (𝓝 (toWeakSpace 𝕜 (StrongDual 𝕜 E) x₀))

variable {𝕜 E}

/-- A Banach space is Grothendieck iff every bounded operator into `c₀` is weakly compact. -/
theorem isGrothendieck_iff_forall_isWeaklyCompact [CompleteSpace E] :
    IsGrothendieck 𝕜 E ↔ ∀ T : E →L[𝕜] C₀(ℕ, 𝕜), T.IsWeaklyCompact := by
  sorry

/-- The Grothendieck property passes to images under surjective bounded operators. -/
theorem IsGrothendieck.of_surjective {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [CompleteSpace E] [CompleteSpace F] (hE : IsGrothendieck 𝕜 E) (T : E →L[𝕜] F)
    (hT : Function.Surjective T) : IsGrothendieck 𝕜 F := by
  sorry

/-- The Grothendieck property passes to closed complemented subspaces. -/
theorem IsGrothendieck.of_closedComplemented (hE : IsGrothendieck 𝕜 E) {p : Submodule 𝕜 E}
    (hp : p.ClosedComplemented) : IsGrothendieck 𝕜 p := by
  sorry

/-- Separable reduction: a Banach space is Grothendieck when every sequence lies in a closed
Grothendieck subspace. -/
theorem isGrothendieck_of_forall_seq [CompleteSpace E]
    (h : ∀ x : ℕ → E, ∃ p : Submodule 𝕜 E,
      IsClosed (p : Set E) ∧ IsGrothendieck 𝕜 p ∧ ∀ n, x n ∈ p) :
    IsGrothendieck 𝕜 E := by
  sorry

/-- Check: `c₀` is not Grothendieck. -/
theorem not_isGrothendieck_zeroAtInfty : ¬ IsGrothendieck 𝕜 C₀(ℕ, 𝕜) := by
  sorry

end Grothendieck

/-! ## Layer 3: Banach lattices -/

section BanachLattice

variable {E : Type*} [NormedAddCommGroup E] [Lattice E] [IsOrderedAddMonoid E]
  [HasSolidNorm E] [NormedSpace ℝ E] [CompleteSpace E]

variable (E) in
/-- The countable interpolation property: between an increasing sequence and a decreasing
sequence that dominates it there is an element. -/
def CountableInterpolation : Prop :=
  ∀ u v : ℕ → E, Monotone u → Antitone v → (∀ n, u n ≤ v n) →
    ∃ w : E, ∀ n, u n ≤ w ∧ w ≤ v n

/-- In a Grothendieck Banach lattice every norm-bounded disjoint sequence is weakly null. -/
theorem IsGrothendieck.tendsto_weakSpace_of_pairwise_disjoint (hE : IsGrothendieck ℝ E)
    {x : ℕ → E} (hx : Bornology.IsBounded (range x))
    (hdisj : Pairwise fun m n ↦ |x m| ⊓ |x n| = 0) :
    Tendsto (fun n ↦ toWeakSpace ℝ E (x n)) atTop (𝓝 0) := by
  sorry

end BanachLattice

end TauCetiRoadmap.MarcinkiewiczSpaces
