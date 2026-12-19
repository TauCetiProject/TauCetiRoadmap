import Mathlib
import TauCeti.Probability.Distributions.Poisson.Mixed.Basic

/-!
# Identifiability of finite mixtures: target signatures

The roadmap is `README.md`; this file states its theorems against the pinned Mathlib and Tau Ceti,
each with `sorry`, and the four definitions they need. The headlines are the Yakowitz–Spragins
characterization of identifiable families by linear independence (1.1), Teicher's dominance
criterion (2.2), the binomial threshold `2k ≤ n + 1` (4.1), the identifiability of arbitrary mixed
Poisson laws and of normal variance mixtures (5.1, 5.2), and Teicher's product theorem (6.1).
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.IdentifiabilityOfFiniteMixtures

section Definitions

variable {Θ Ω : Type*} [MeasurableSpace Ω]

/-- 1.1. The finite mixture of a family of measures `F` with finitely supported weights `w`:
the measure `∑_{θ ∈ supp w} w θ • F θ`. -/
noncomputable def finiteMixture (F : Θ → Measure Ω) (w : Θ →₀ ℝ≥0) : Measure Ω :=
  w.sum fun θ a => (a : ℝ≥0∞) • F θ

/-- 1.1. Mixing weights: finitely supported nonnegative weights of total mass one. -/
def IsMixingWeights (w : Θ →₀ ℝ≥0) : Prop :=
  (w.sum fun _ a => a) = 1

/-- 1.1. Finite mixtures of `F` are identifiable: two mixing weights with the same mixture are
equal. -/
def FiniteMixtureIdentifiable (F : Θ → Measure Ω) : Prop :=
  ∀ w w' : Θ →₀ ℝ≥0, IsMixingWeights w → IsMixingWeights w' →
    finiteMixture F w = finiteMixture F w' → w = w'

/-- 1.1. Mixtures of `F` with at most `k` components are identifiable: two mixing weights, each
supported on at most `k` parameters, with the same mixture are equal. -/
def IdentifiableUpTo (F : Θ → Measure Ω) (k : ℕ) : Prop :=
  ∀ w w' : Θ →₀ ℝ≥0, IsMixingWeights w → IsMixingWeights w' →
    w.support.card ≤ k → w'.support.card ≤ k →
    finiteMixture F w = finiteMixture F w' → w = w'

end Definitions

/-! ### Layer 1: the linear-independence criterion -/

/-- 1.1. Yakowitz–Spragins: finite mixtures of a family of probability measures are identifiable
if and only if the family is linearly independent, as real functions on the measurable sets. -/
theorem finiteMixtureIdentifiable_iff_linearIndependent {Θ Ω : Type*} [MeasurableSpace Ω]
    (F : Θ → Measure Ω) [∀ θ, IsProbabilityMeasure (F θ)] :
    FiniteMixtureIdentifiable F ↔
      LinearIndependent ℝ (fun θ (s : {s : Set Ω // MeasurableSet s}) => (F θ).real s.1) := by
  sorry

/-! ### Layer 2: Teicher's dominance criterion -/

/-- 2.1. Dominance forces linear independence: if `φ θ` eventually does not vanish along `l θ`,
`φ θ' / φ θ → 0` along `l θ` for `θ < θ'`, and the domains `S θ` increase with `θ` and belong to
`l θ`, then a finitely supported linear relation among the `φ θ` that holds on the common domain of
its support is trivial. -/
theorem eq_zero_of_dominance {Θ T : Type*} [LinearOrder Θ] (φ : Θ → T → ℝ) (S : Θ → Set T)
    (l : Θ → Filter T) [∀ θ, (l θ).NeBot] (hS : Monotone S) (hSl : ∀ θ, S θ ∈ l θ)
    (hne : ∀ θ, ∀ᶠ t in l θ, φ θ t ≠ 0)
    (hdom : ∀ θ θ', θ < θ' → Tendsto (fun t => φ θ' t / φ θ t) (l θ) (𝓝 0))
    (c : Θ →₀ ℝ) (hc : ∀ t ∈ ⋂ θ ∈ c.support, S θ, (c.sum fun θ a => a * φ θ t) = 0) :
    c = 0 := by
  sorry

/-- 2.2. Teicher's criterion: a family of finite measures whose transforms
`t ↦ ∫ g t dF θ`, defined on increasing domains `S θ`, are dominated in the sense of 2.1 has
identifiable finite mixtures. -/
theorem finiteMixtureIdentifiable_of_dominance {Θ T Ω : Type*} [MeasurableSpace Ω] [LinearOrder Θ]
    (F : Θ → Measure Ω) [∀ θ, IsFiniteMeasure (F θ)] (g : T → Ω → ℝ) (S : Θ → Set T)
    (l : Θ → Filter T) [∀ θ, (l θ).NeBot] (hS : Monotone S) (hSl : ∀ θ, S θ ∈ l θ)
    (hint : ∀ θ, ∀ t ∈ S θ, Integrable (g t) (F θ))
    (hne : ∀ θ, ∀ᶠ t in l θ, ∫ x, g t x ∂(F θ) ≠ 0)
    (hdom : ∀ θ θ', θ < θ' →
      Tendsto (fun t => (∫ x, g t x ∂(F θ')) / ∫ x, g t x ∂(F θ)) (l θ) (𝓝 0)) :
    FiniteMixtureIdentifiable F := by
  sorry

/-! ### Layer 3: gamma and normal families -/

/-- 3.1. Finite mixtures of gamma laws, shape and rate both varying over `(0, ∞)`, are
identifiable. -/
theorem finiteMixtureIdentifiable_gammaMeasure :
    FiniteMixtureIdentifiable
      (fun p : {p : ℝ × ℝ // 0 < p.1 ∧ 0 < p.2} => gammaMeasure p.1.1 p.1.2) := by
  sorry

/-- 3.2. Finite mixtures of real normal laws, mean in `ℝ` and variance in `[0, ∞)` both varying,
are identifiable. -/
theorem finiteMixtureIdentifiable_gaussianReal :
    FiniteMixtureIdentifiable (fun p : ℝ × ℝ≥0 => gaussianReal p.1 p.2) := by
  sorry

/-! ### Layer 4: binomial mixtures -/

/-- 4.1. Binomial mixtures with `n` trials and at most `k` components are identifiable if and only
if `2k ≤ n + 1`, that is `2k − 1 ≤ n` for `k ≥ 1`. -/
theorem identifiableUpTo_binomial_iff (n k : ℕ) :
    IdentifiableUpTo (fun p : unitInterval => binomial n p) k ↔ 2 * k ≤ n + 1 := by
  sorry

/-! ### Layer 5: arbitrary mixing laws -/

/-- 5.1. A mixed Poisson law determines its mixing measure, for every finite mixing measure on the
rates. -/
theorem eq_of_mixedPoissonMeasure_eq {ρ ρ' : Measure ℝ≥0} [IsFiniteMeasure ρ]
    [IsFiniteMeasure ρ']
    (h : TauCeti.Probability.mixedPoissonMeasure ρ = TauCeti.Probability.mixedPoissonMeasure ρ') :
    ρ = ρ' := by
  sorry

/-- 5.2. A normal variance mixture with fixed mean `m` determines its mixing measure on the
variances, for every finite mixing measure. -/
theorem eq_of_bind_gaussianReal_eq (m : ℝ) {ρ ρ' : Measure ℝ≥0} [IsFiniteMeasure ρ]
    [IsFiniteMeasure ρ']
    (h : ρ.bind (fun v => gaussianReal m v) = ρ'.bind (fun v => gaussianReal m v)) :
    ρ = ρ' := by
  sorry

/-! ### Layer 6: products -/

/-- 6.1. Teicher's product theorem for finite mixtures: for nonempty parameter sets, finite
mixtures of the product family `(θ, θ') ↦ F θ ⊗ G θ'` are identifiable if and only if finite
mixtures of `F` and of `G` are. -/
theorem finiteMixtureIdentifiable_prod_iff {Θ Θ' Ω Ω' : Type*} [MeasurableSpace Ω]
    [MeasurableSpace Ω'] [Nonempty Θ] [Nonempty Θ'] (F : Θ → Measure Ω) (G : Θ' → Measure Ω')
    [∀ θ, IsProbabilityMeasure (F θ)] [∀ θ', IsProbabilityMeasure (G θ')] :
    FiniteMixtureIdentifiable (fun p : Θ × Θ' => (F p.1).prod (G p.2)) ↔
      FiniteMixtureIdentifiable F ∧ FiniteMixtureIdentifiable G := by
  sorry

end TauCetiRoadmap.IdentifiabilityOfFiniteMixtures
