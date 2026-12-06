import Mathlib
import TauCeti.Probability.Process.MarkovChain

/-!
# The ergodic theorem and the central limit theorem for countable Markov chains: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive and carries every
target, its route and its Checks. This file states the roadmap's headline theorems against the
pinned Mathlib and Tau Ceti APIs, each with `sorry`, together with the few definitions they need:
the first return time of a state (copied verbatim from MarkovChainsAndRenewal), the sums of an
observable along a path up to the first entrance to a state and up to the first return to it, the
first-entrance solution of the Poisson equation, and the regenerative variance. Every headline
theorem of the README is statable at the pins and is stated here.

The chain is a Markov kernel `κ` on a countable state space `S` with measurable singletons, its
path law from an initial probability `ν` is Tau Ceti's `markovChainLaw ν κ` on `ℕ → S`, and
irreducibility is Mathlib's `Kernel.IsIrreducible Measure.count κ`.
-/

open MeasureTheory ProbabilityTheory Filter Finset TauCeti.Probability
open scoped ENNReal NNReal Topology

noncomputable section

namespace TauCetiRoadmap.CountableMarkovChainErgodicTheoremAndCLT

section Copied

variable {S : Type*} [MeasurableSpace S] [Countable S]
  [MeasurableSingletonClass S] [Nonempty S]
  (κ : Kernel S S) [IsMarkovKernel κ]

/-- Conventions (copied verbatim from MarkovChainsAndRenewal, Layer 2 of its `Suggested.lean`).
The first return time `T_x⁺ = inf {n ≥ 1 | X n = x}` of a path to `x`, as opposed to the
entrance time at time zero; it is `⊤` when the path never returns. -/
def firstReturn (x : S) : (ℕ → S) → WithTop ℕ :=
  hittingAfter (fun n (w : ℕ → S) => w n) {x} 1

end Copied

variable {S : Type*} [MeasurableSpace S] [Countable S]
  [MeasurableSingletonClass S] [Nonempty S]

/-- Conventions. The sum `∑_{k < T_x⁺} h (X k)` of an observable over the times before the first
return to `x`; on the null set of paths that never return the empty sum `0` is taken. -/
def cycleSum (x : S) (h : S → ℝ) (w : ℕ → S) : ℝ :=
  ∑ k ∈ range ((firstReturn x w).untopD 0), h (w k)

/-- Conventions. The sum `∑_{k < H_x} h (X k)` of an observable over the times before the first
entrance to `x`, the entrance time `H_x = inf {n ≥ 0 | X n = x}` counting time zero; it is `0` on
paths started at `x`, and on the null set of paths that never reach `x` the empty sum is taken. -/
def entranceSum (x : S) (h : S → ℝ) (w : ℕ → S) : ℝ :=
  ∑ k ∈ range ((hittingAfter (fun n (w : ℕ → S) => w n) {x} 0 w).untopD 0), h (w k)

/-- 2.1. The first-entrance solution of the Poisson equation for `f` at the reference state `x`:
`ĝ_x y = 𝔼_y ∑_{k < H_x} (f (X k) − E_π f)`. -/
def poissonSolution (κ : Kernel S S) [IsMarkovKernel κ] (π : Measure S) (f : S → ℝ) (x : S) :
    S → ℝ :=
  fun y => ∫ w, entranceSum x (fun z => f z - ∫ u, f u ∂π) w ∂(markovChainLaw (Measure.dirac y) κ)

/-- 2.3. The regenerative variance of `f` at the reference state `x`:
`σ²_x(f) = π {x} · 𝔼_x (∑_{k < T_x⁺} (f (X k) − E_π f))²`. -/
def regenerativeVariance (κ : Kernel S S) [IsMarkovKernel κ] (π : Measure S) (f : S → ℝ)
    (x : S) : ℝ :=
  π.real {x} * ∫ w, (cycleSum x (fun z => f z - ∫ u, f u ∂π) w) ^ 2
    ∂(markovChainLaw (Measure.dirac x) κ)

variable (κ : Kernel S S) [IsMarkovKernel κ]

/-! ## Layer 1: the ratio limit theorem and the strong law -/

/-- 1.1. **The ratio limit theorem.** Let `κ` be irreducible and recurrent (the chain started at
`x` returns to `x` almost surely), and let `μ` be an invariant measure. For `μ`-integrable `f`,
`g` with `∫ g ∂μ ≠ 0` and every initial probability `ν`, almost surely
`(∑_{k<n} f (X k)) / (∑_{k<n} g (X k)) → (∫ f ∂μ) / (∫ g ∂μ)`. -/
theorem ae_tendsto_sum_div_sum [Kernel.IsIrreducible Measure.count κ] (x : S)
    (hx : ∀ᵐ w ∂(markovChainLaw (Measure.dirac x) κ), firstReturn x w ≠ ⊤)
    (μ : Measure S) (hμ : κ.Invariant μ) {f g : S → ℝ} (hf : Integrable f μ)
    (hg : Integrable g μ) (hg0 : ∫ y, g y ∂μ ≠ 0) (ν : Measure S) [IsProbabilityMeasure ν] :
    ∀ᵐ w ∂(markovChainLaw ν κ),
      Tendsto (fun n : ℕ => (∑ k ∈ range n, f (w k)) / ∑ k ∈ range n, g (w k)) atTop
        (𝓝 ((∫ y, f y ∂μ) / ∫ y, g y ∂μ)) := by
  sorry

/-- 1.2. **The strong law of large numbers.** Let `κ` be irreducible with an invariant
probability `π`. For every `f : S → ℝ≥0∞` and every initial probability `ν`, almost surely
`n⁻¹ ∑_{k<n} f (X k) → ∫⁻ f ∂π` in `ℝ≥0∞`; the limit may be `∞`. -/
theorem ae_tendsto_inv_mul_sum_lintegral [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) (f : S → ℝ≥0∞)
    (ν : Measure S) [IsProbabilityMeasure ν] :
    ∀ᵐ w ∂(markovChainLaw ν κ),
      Tendsto (fun n : ℕ => (n : ℝ≥0∞)⁻¹ * ∑ k ∈ range n, f (w k)) atTop
        (𝓝 (∫⁻ y, f y ∂π)) := by
  sorry

/-! ## Layer 2: the Poisson equation and the regenerative variance -/

/-- 2.1. **The first-entrance solution of the Poisson equation.** Let `κ` be irreducible with an
invariant probability `π`, and `f` be `π`-integrable. For every reference state `x` and every
state `y`, the entrance sum of `f − E_π f` is integrable from `y`, the function `ĝ_x` is
integrable for `κ y`, and `ĝ_x y − ∫ ĝ_x ∂(κ y) = f y − E_π f`. -/
theorem poissonSolution_sub_integral [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {f : S → ℝ}
    (hf : Integrable f π) (x y : S) :
    Integrable (entranceSum x (fun z => f z - ∫ u, f u ∂π))
        (markovChainLaw (Measure.dirac y) κ) ∧
      Integrable (poissonSolution κ π f x) (κ y) ∧
      poissonSolution κ π f x y - ∫ z, poissonSolution κ π f x z ∂(κ y) = f y - ∫ u, f u ∂π := by
  sorry

/-- 2.2. **Integrable harmonic functions are constant.** Let `κ` be irreducible with an invariant
probability `π`. A `π`-integrable `u` with `∫ u ∂(κ y) = u y` for every state `y` is constant. -/
theorem exists_eq_const_of_integral_eq [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {u : S → ℝ}
    (hu : Integrable u π) (hharm : ∀ y, ∫ z, u z ∂(κ y) = u y) :
    ∃ c : ℝ, ∀ y, u y = c := by
  sorry

/-- 2.3. **The regenerative variance through the Poisson equation.** Let `κ` be irreducible with
an invariant probability `π`, `x` a state, and `f` such that `∑_{k < T_x⁺} |f (X k) − E_π f|` is
square integrable from `x`. Then, with `f̄ = f − E_π f` and `ĝ = ĝ_x`,
`σ²_x(f) = 2 ∫ f̄ ĝ ∂π − ∫ f̄² ∂π = ∫ (ĝ² − (P ĝ)²) ∂π`, where `(P ĝ) y = ∫ ĝ ∂(κ y)`. -/
theorem regenerativeVariance_eq [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {f : S → ℝ} (x : S)
    (hf : MemLp (cycleSum x (fun z => |f z - ∫ u, f u ∂π|)) 2
      (markovChainLaw (Measure.dirac x) κ)) :
    regenerativeVariance κ π f x =
        2 * ∫ y, (f y - ∫ u, f u ∂π) * poissonSolution κ π f x y ∂π
          - ∫ y, (f y - ∫ u, f u ∂π) ^ 2 ∂π ∧
      regenerativeVariance κ π f x =
        ∫ y, (poissonSolution κ π f x y ^ 2 - (∫ z, poissonSolution κ π f x z ∂(κ y)) ^ 2) ∂π := by
  sorry

/-- 2.4. **When the regenerative variance vanishes.** Let `κ` be irreducible with an invariant
probability `π`, `f` be `π`-integrable, and `x` a state from which `∑_{k < T_x⁺} (f (X k) − E_π f)`
is square integrable. Then `σ²_x(f) = 0` exactly when `f − E_π f` is a coboundary along the
transitions: there is `u` with `f y − E_π f = u y − u z` whenever `κ y {z} > 0`. -/
theorem regenerativeVariance_eq_zero_iff [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {f : S → ℝ}
    (hf : Integrable f π) (x : S)
    (hf2 : MemLp (cycleSum x (fun z => f z - ∫ u, f u ∂π)) 2
      (markovChainLaw (Measure.dirac x) κ)) :
    regenerativeVariance κ π f x = 0 ↔
      ∃ u : S → ℝ, ∀ y z, 0 < κ y {z} → f y - ∫ v, f v ∂π = u y - u z := by
  sorry

/-! ## Layer 3: the central limit theorem -/

/-- 3.1. **The central limit theorem from every initial law.** Let `κ` be irreducible with an
invariant probability `π`, `x` a state, and `f` such that `∑_{k < T_x⁺} |f (X k) − E_π f|` is
square integrable from `x`. For every initial probability `ν`, under `markovChainLaw ν κ`,
`n^{-1/2} ∑_{k<n} (f (X k) − E_π f)` converges in law to `N(0, σ²_x(f))`. Aperiodicity is not
assumed. -/
theorem tendstoInDistribution_markovChainLaw [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {f : S → ℝ} (x : S)
    (hf : MemLp (cycleSum x (fun z => |f z - ∫ u, f u ∂π|)) 2
      (markovChainLaw (Measure.dirac x) κ))
    (ν : Measure S) [IsProbabilityMeasure ν]
    {Ω' : Type*} [MeasurableSpace Ω'] {μ' : Measure Ω'} [IsProbabilityMeasure μ'] {Z : Ω' → ℝ}
    (hZ : HasLaw Z (gaussianReal 0 (regenerativeVariance κ π f x).toNNReal) μ') :
    TendstoInDistribution
      (fun (n : ℕ) (w : ℕ → S) => (Real.sqrt n)⁻¹ * ∑ k ∈ range n, (f (w k) - ∫ u, f u ∂π))
      atTop Z (fun _ => markovChainLaw ν κ) μ' := by
  sorry

/-- 3.2. **The autocovariance series.** Under the hypotheses of 3.1, suppose moreover that the
first-entrance solution `ĝ_x` is square integrable for `π` and that the covariances
`γ_k = 𝔼_π[(f (X 0) − E_π f)(f (X k) − E_π f)]` of the stationary chain have a convergent series
`∑_{k ≥ 1} γ_k = s`. Then `σ²_x(f) = γ_0 + 2 s`. Aperiodicity is not assumed. -/
theorem regenerativeVariance_eq_add_two_mul [Kernel.IsIrreducible Measure.count κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) {f : S → ℝ} (x : S)
    (hf : MemLp (cycleSum x (fun z => |f z - ∫ u, f u ∂π|)) 2
      (markovChainLaw (Measure.dirac x) κ))
    (hg : MemLp (poissonSolution κ π f x) 2 π) {s : ℝ}
    (hs : HasSum (fun k : ℕ => ∫ w, (f (w 0) - ∫ u, f u ∂π) * (f (w (k + 1)) - ∫ u, f u ∂π)
      ∂(markovChainLaw π κ)) s) :
    regenerativeVariance κ π f x = ∫ y, (f y - ∫ u, f u ∂π) ^ 2 ∂π + 2 * s := by
  sorry

end TauCetiRoadmap.CountableMarkovChainErgodicTheoremAndCLT
