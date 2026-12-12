module

public import Mathlib
public import TauCeti.Analysis.Convex.LogConcave

/-!
# Ageing classes and coherent systems: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, theorems of the README together with the definitions their
statements need. The headlines are the Esary–Proschan bounds by minimal cuts and minimal
paths (`esaryProschan_bounds`), the S-shape of the reliability function of a coherent system with
at least two components (`reliability_sShape`), the power inequality behind the closure of the
IFRA class (`rpow_reliability_le`) and the closure theorems for monotone systems of independent
IFRA or NBU components (`isIFRA_map_lifetime`, `isNBU_map_lifetime`), together with the closure
of IFR under convolution (`IsIFR.conv`) and of DFR under mixtures (`isDFR_bind`).

A system on a finite set `ι` of components is the finite family `W : Finset (Finset ι)` of sets
of working components for which the system works. Survival functions are `μ.real (Ioi t)`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter Topology Function
open scoped ENNReal NNReal

namespace TauCetiRoadmap.AgeingClassesAndCoherentSystems

/-! ## Layer 1: systems and the reliability function -/

section Systems

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 1.1: a coherent system: the family of working sets is closed upwards and every component is
relevant, that is, some set without it fails and works once it is added. -/
def IsCoherent (W : Finset (Finset ι)) : Prop :=
  IsUpperSet (W : Set (Finset ι)) ∧ ∀ i, ∃ s, i ∉ s ∧ s ∉ W ∧ insert i s ∈ W

/-- 1.1: a monotone system: the family of working sets is closed upwards, the empty set fails and
the full set works. Components need not be relevant. -/
def IsMonotoneSystem (W : Finset (Finset ι)) : Prop :=
  IsUpperSet (W : Set (Finset ι)) ∧ ∅ ∉ W ∧ Finset.univ ∈ W

/-- 1.1: the dual system: `s` is in the dual exactly when the system fails once the components of
`s` fail and the others work. -/
def dual (W : Finset (Finset ι)) : Finset (Finset ι) :=
  Finset.univ.filter fun s ↦ sᶜ ∉ W

/-- 1.1: the minimal path sets: working sets none of whose proper subsets works. -/
def minimalPaths (W : Finset (Finset ι)) : Finset (Finset ι) :=
  W.filter fun P ↦ ∀ Q ∈ W, Q ⊆ P → Q = P

/-- 1.1: the minimal cut sets: the minimal sets whose failure, with every other component
working, makes the system fail; they are the minimal path sets of the dual. -/
def minimalCuts (W : Finset (Finset ι)) : Finset (Finset ι) :=
  minimalPaths (dual W)

/-- 1.1: the parallel system: it works when some component works. -/
def parallelSystem (ι : Type*) [Fintype ι] : Finset (Finset ι) :=
  Finset.univ.filter fun s ↦ s.Nonempty

/-- 1.1: the reliability function: the probability that the system works when component `i`
works with probability `p i`, independently. -/
def reliability (W : Finset (Finset ι)) (p : ι → ℝ) : ℝ :=
  ∑ s ∈ W, (∏ i ∈ s, p i) * ∏ i ∈ sᶜ, (1 - p i)

/-- 1.1: the set of components alive at time `t` when component `i` has lifetime `x i`. -/
def aliveSet (t : ℝ) (x : ι → ℝ) : Finset ι :=
  Finset.univ.filter fun i ↦ t < x i

/-- 1.1: the lifetime of the system: the largest, over working sets, of the smallest lifetime in
the set. For a monotone system every working set is nonempty and so is the family. -/
def lifetime (W : Finset (Finset ι)) (x : ι → ℝ) : ℝ :=
  ⨆ P : W, ⨅ i : (P : Finset ι), x i

/-- 1.1: with independent component lifetimes of laws `ν i`, the probability that the set of
components alive at `t` works is the reliability function at the component survival
probabilities. -/
theorem measureReal_aliveSet_mem (ν : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (ν i)]
    (W : Finset (Finset ι)) (t : ℝ) :
    (Measure.pi ν).real {x | aliveSet t x ∈ W} = reliability W fun i ↦ (ν i).real (Ioi t) := by
  sorry

/-- 1.2: for a system closed upwards the reliability function is monotone on `[0, 1]^ι`. -/
theorem reliability_mono {W : Finset (Finset ι)} (hW : IsUpperSet (W : Set (Finset ι)))
    {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hpq : p ≤ q) (hq : ∀ i, q i ≤ 1) :
    reliability W p ≤ reliability W q := by
  sorry

/-- 1.2: for a coherent system and probabilities in `(0, 1)`, the reliability function is
strictly increasing in each coordinate. -/
theorem reliability_update_zero_lt_one {W : Finset (Finset ι)} (hW : IsCoherent W)
    {p : ι → ℝ} (hp : ∀ j, p j ∈ Ioo 0 1) (i : ι) :
    reliability W (update p i 0) < reliability W (update p i 1) := by
  sorry

/-- 1.3 Esary–Proschan bounds: the reliability function lies between the product over minimal
cut sets of their parallel reliabilities and one minus the product over minimal path sets of the
failure probabilities of their series systems. -/
theorem esaryProschan_bounds {W : Finset (Finset ι)} (hW : IsUpperSet (W : Set (Finset ι)))
    {p : ι → ℝ} (hp : ∀ i, p i ∈ Icc 0 1) :
    ∏ K ∈ minimalCuts W, (1 - ∏ i ∈ K, (1 - p i)) ≤ reliability W p ∧
      reliability W p ≤ 1 - ∏ P ∈ minimalPaths W, (1 - ∏ i ∈ P, p i) := by
  sorry

/-- 1.4: for a system closed upwards, `h(p) ^ α ≤ h(p ^ α)` for `p ∈ [0, 1]^ι` and
`0 < α ≤ 1`. -/
theorem rpow_reliability_le {W : Finset (Finset ι)} (hW : IsUpperSet (W : Set (Finset ι)))
    {p : ι → ℝ} (hp : ∀ i, p i ∈ Icc 0 1) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≤ 1) :
    reliability W p ^ α ≤ reliability W fun i ↦ p i ^ α := by
  sorry

/-- 1.5: for a system closed upwards, `h(p q) ≤ h(p) h(q)` for `p, q ∈ [0, 1]^ι`, with the
product taken coordinatewise. -/
theorem reliability_mul_le {W : Finset (Finset ι)} (hW : IsUpperSet (W : Set (Finset ι)))
    {p q : ι → ℝ} (hp : ∀ i, p i ∈ Icc 0 1) (hq : ∀ i, q i ∈ Icc 0 1) :
    reliability W (fun i ↦ p i * q i) ≤ reliability W p * reliability W q := by
  sorry

/-- 1.6 S-shape: for a coherent system with at least two components and a common component
reliability `p`, there is `p₀ ∈ [0, 1]` with `h(p) < p` on `(0, p₀)` and `h(p) > p` on
`(p₀, 1)`. -/
theorem reliability_sShape {W : Finset (Finset ι)} (hW : IsCoherent W)
    (hι : 2 ≤ Fintype.card ι) :
    ∃ p₀ ∈ Icc (0 : ℝ) 1, (∀ p ∈ Ioo 0 p₀, reliability W (fun _ ↦ p) < p) ∧
      ∀ p ∈ Ioo p₀ 1, p < reliability W fun _ ↦ p := by
  sorry

end Systems

/-! ## Layer 2: ageing classes -/

section Ageing

/-- 2.1: increasing failure rate: a law on `[0, ∞)` whose survival function is log-concave on
`ℝ`. -/
def IsIFR (μ : Measure ℝ) : Prop :=
  μ (Iio 0) = 0 ∧ TauCeti.LogConcave fun x : ℝ ↦ μ (Ioi x)

/-- 2.2: increasing failure rate in average: `S(t) ^ α ≤ S(α t)` for `t ≥ 0` and `0 < α ≤ 1`. -/
def IsIFRA (μ : Measure ℝ) : Prop :=
  μ (Iio 0) = 0 ∧
    ∀ t, 0 ≤ t → ∀ α : ℝ, 0 < α → α ≤ 1 → μ.real (Ioi t) ^ α ≤ μ.real (Ioi (α * t))

/-- 2.2: new better than used: `S(s + t) ≤ S(s) S(t)` for `s, t ≥ 0`. -/
def IsNBU (μ : Measure ℝ) : Prop :=
  μ (Iio 0) = 0 ∧
    ∀ s t, 0 ≤ s → 0 ≤ t → μ.real (Ioi (s + t)) ≤ μ.real (Ioi s) * μ.real (Ioi t)

/-- 2.2: new better than used in expectation: a law on `[0, ∞)` with a finite mean `m` and
`E (X - t)⁺ ≤ S(t) m` for `t ≥ 0`. -/
def IsNBUE (μ : Measure ℝ) : Prop :=
  μ (Iio 0) = 0 ∧ Integrable id μ ∧
    ∀ t, 0 ≤ t → ∫ x, max (x - t) 0 ∂μ ≤ μ.real (Ioi t) * ∫ x, x ∂μ

/-- 2.4: decreasing failure rate: a law on `[0, ∞)` whose survival function is log-convex on
`[0, ∞)`. -/
def IsDFR (μ : Measure ℝ) : Prop :=
  μ (Iio 0) = 0 ∧
    ∀ s t a b : ℝ, 0 ≤ s → 0 ≤ t → 0 ≤ a → 0 ≤ b → a + b = 1 →
      μ.real (Ioi (a * s + b * t)) ≤ μ.real (Ioi s) ^ a * μ.real (Ioi t) ^ b

variable {μ ν : Measure ℝ}

/-- 2.1: a law on `[0, ∞)` is IFR exactly when, for every `h ≥ 0`, the conditional survival
`S(x + h) / S(x)` is nonincreasing in `x`, stated without division. -/
theorem isIFR_iff [IsFiniteMeasure μ] :
    IsIFR μ ↔ μ (Iio 0) = 0 ∧ ∀ x y h : ℝ, x ≤ y → 0 ≤ h →
      μ.real (Ioi (y + h)) * μ.real (Ioi x) ≤ μ.real (Ioi (x + h)) * μ.real (Ioi y) := by
  sorry

/-- 2.2: IFR implies IFRA. -/
theorem IsIFR.isIFRA [IsProbabilityMeasure μ] (h : IsIFR μ) : IsIFRA μ := by
  sorry

/-- 2.2: IFRA implies NBU. -/
theorem IsIFRA.isNBU [IsProbabilityMeasure μ] (h : IsIFRA μ) : IsNBU μ := by
  sorry

/-- 2.2: NBU with a finite mean implies NBUE. -/
theorem IsNBU.isNBUE [IsProbabilityMeasure μ] (h : IsNBU μ) (hμ : Integrable id μ) :
    IsNBUE μ := by
  sorry

/-- 2.3: the convolution of two IFR laws is IFR. -/
theorem IsIFR.conv [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] (hμ : IsIFR μ)
    (hν : IsIFR ν) : IsIFR (μ ∗ ν) := by
  sorry

/-- 2.4: a mixture of DFR laws is DFR. -/
theorem isDFR_bind {α : Type*} [MeasurableSpace α] (ρ : Measure α) [IsProbabilityMeasure ρ]
    (κ : Kernel α ℝ) [IsMarkovKernel κ] (h : ∀ᵐ a ∂ρ, IsDFR (κ a)) : IsDFR (κ ∘ₘ ρ) := by
  sorry

end Ageing

/-! ## Layer 3: closure under the formation of systems -/

section Closure

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 3.1 IFRA closure: a monotone system of independent components with IFRA laws has an IFRA
lifetime. -/
theorem isIFRA_map_lifetime {W : Finset (Finset ι)} (hW : IsMonotoneSystem W)
    (ν : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (ν i)] (h : ∀ i, IsIFRA (ν i)) :
    IsIFRA ((Measure.pi ν).map (lifetime W)) := by
  sorry

/-- 3.2 NBU closure: a monotone system of independent components with NBU laws has an NBU
lifetime. -/
theorem isNBU_map_lifetime {W : Finset (Finset ι)} (hW : IsMonotoneSystem W)
    (ν : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (ν i)] (h : ∀ i, IsNBU (ν i)) :
    IsNBU ((Measure.pi ν).map (lifetime W)) := by
  sorry

/-- 3.3: the parallel system of two independent exponential components of rates `1` and `2` has
an IFRA lifetime that is not IFR. -/
theorem isIFRA_and_not_isIFR_parallel_exp :
    IsIFRA ((Measure.pi fun i : Fin 2 ↦ expMeasure ((i : ℝ) + 1)).map
        (lifetime (parallelSystem (Fin 2)))) ∧
      ¬ IsIFR ((Measure.pi fun i : Fin 2 ↦ expMeasure ((i : ℝ) + 1)).map
        (lifetime (parallelSystem (Fin 2)))) := by
  sorry

end Closure

end TauCetiRoadmap.AgeingClassesAndCoherentSystems
