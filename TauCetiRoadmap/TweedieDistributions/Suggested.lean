import Mathlib
import TauCeti.Probability.InfinitelyDivisible.Basic

/-!
# Exponential dispersion models and Tweedie distributions

**This file is not the roadmap.** The roadmap is `README.md`. These are suggested
signatures for its headline theorems, not an exhaustive checklist. The definitions
have bodies and the proofs are targets. Both the model classification and the
pointwise existence and uniqueness statements are included. The five-branch
construction of the measure, intermediate results and checks are specified in
the README. No headline is omitted.
-/

open MeasureTheory Filter

namespace TauCetiRoadmap.TweedieDistributions

/-- The powers outside the open unit interval. -/
def IsTweediePower (p : ℝ) : Prop := p ≤ 0 ∨ 1 ≤ p

/-- A law of positive mean whose local cumulant function solves the power
variance equation. Finiteness near zero rules out spurious values of the CGF. -/
def IsPowerLawAt (P : Measure ℝ) (p μ φ : ℝ) : Prop :=
  IsProbabilityMeasure P ∧ 0 < μ ∧ 0 < φ ∧
  (∫ x, x ∂P) = μ ∧
  ∀ᶠ t : ℝ in nhds 0,
    Integrable (fun x : ℝ => Real.exp (t * x)) P ∧
    0 < deriv (ProbabilityTheory.cgf id P) t ∧
    deriv (deriv (ProbabilityTheory.cgf id P)) t =
      φ * (deriv (ProbabilityTheory.cgf id P) t) ^ p

/-- A reproductive model on an open interval, with every positive dispersion.
Only the restrictions of the fields to the indicated domains are constrained. -/
structure ReproductiveModel where
  /-- Canonical parameter interval. -/
  domain : Set ℝ
  nonempty : domain.Nonempty
  isOpen_domain : IsOpen domain
  interval : Set.OrdConnected domain
  /-- Unit cumulant function. -/
  κ : ℝ → ℝ
  smooth : ContDiffOn ℝ 2 κ domain
  curvature : ∀ θ ∈ domain, 0 < deriv (deriv κ) θ
  /-- Law indexed by the canonical parameter and dispersion, in that order. -/
  law : ℝ → ℝ → Measure ℝ
  prob : ∀ θ ∈ domain, ∀ φ : ℝ, 0 < φ → IsProbabilityMeasure (law θ φ)
  transform : ∀ θ ∈ domain, ∀ φ : ℝ, 0 < φ → ∀ t : ℝ, θ + φ * t ∈ domain →
    Integrable (fun x : ℝ => Real.exp (t * x)) (law θ φ) ∧
    ProbabilityTheory.cgf id (law θ φ) t = (κ (θ + φ * t) - κ θ) / φ

/-- Section 0.2. Precision-weighted averaging at a common canonical parameter. -/
theorem ReproductiveModel.hasLaw_precisionWeightedAverage
    (M : ReproductiveModel) {θ : ℝ} (hθ : θ ∈ M.domain)
    {ι : Type*} [Fintype ι] [Nonempty ι] {φ : ι → ℝ} (hφ : ∀ i, 0 < φ i)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ι → Ω → ℝ} (hind : ProbabilityTheory.iIndepFun X P)
    (hX : ∀ i, ProbabilityTheory.HasLaw (X i) (M.law θ (φ i)) P) :
    ProbabilityTheory.HasLaw
      (fun ω ↦ (∑ i, (φ i)⁻¹ * X i ω) / (∑ i, (φ i)⁻¹))
      (M.law θ ((∑ i, (φ i)⁻¹)⁻¹)) P := by
  sorry

/-- Section 0.2. Divide a draw at dispersion nφ by n to obtain a convolution root. -/
theorem ReproductiveModel.convolutionPower_div
    (M : ReproductiveModel) {θ φ : ℝ} (hθ : θ ∈ M.domain) (hφ : 0 < φ)
    (n : ℕ) (hn : 0 < n) :
    ((M.law θ ((n : ℝ) * φ)).map (fun x : ℝ ↦ x / (n : ℝ))).convolutionPower n =
      M.law θ φ := by
  sorry

/-- Section 0.2. Every law of a model admitting all positive dispersions is
infinitely divisible, with no assumption on the form of the variance function. -/
theorem ReproductiveModel.isInfinitelyDivisible
    (M : ReproductiveModel) {θ φ : ℝ} (hθ : θ ∈ M.domain) (hφ : 0 < φ) :
    TauCeti.IsInfinitelyDivisible (M.law θ φ) := by
  sorry

/-- The mean range is exactly the positive half-line and V(μ) = μ^p there. -/
def ReproductiveModel.HasPowerVariance (M : ReproductiveModel) (p : ℝ) : Prop :=
  (deriv M.κ) '' M.domain = Set.Ioi (0 : ℝ) ∧
  ∀ θ ∈ M.domain, deriv (deriv M.κ) θ = (deriv M.κ θ) ^ p

/-- Section 1.1. The local equation and initial mean determine the law. -/
theorem unique_powerLawAt {P Q : Measure ℝ} {p μ φ : ℝ}
    (hP : IsPowerLawAt P p μ φ) (hQ : IsPowerLawAt Q p μ φ) : P = Q := by
  sorry

/-- Section 1.2. A concrete obstruction at mean one in the forbidden interval. -/
theorem no_powerLawAt_one {P : Measure ℝ} {p φ : ℝ} (hp : 0 < p) (hp' : p < 1)
    (hφ : 2 / (p * (1 - p)) < φ) : ¬ IsPowerLawAt P p 1 φ := by
  sorry

/-- Section 4.1. Pointwise existence at every positive mean and dispersion. -/
theorem exists_powerLawAt_iff (p : ℝ) :
    (∀ μ φ : ℝ, 0 < μ → 0 < φ → ∃ P : Measure ℝ, IsPowerLawAt P p μ φ) ↔
      IsTweediePower p := by
  sorry

/-- Section 4.1. One common reproductive model realizes the entire family. -/
theorem exists_reproductiveModel_iff (p : ℝ) :
    (∃ M : ReproductiveModel, M.HasPowerVariance p) ↔ IsTweediePower p := by
  sorry

end TauCetiRoadmap.TweedieDistributions
