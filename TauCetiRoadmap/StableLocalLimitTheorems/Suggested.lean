import Mathlib
import TauCeti.Analysis.Bochner.CharFun.Inversion
import TauCeti.Probability.Distributions.Stable.PDF
import TauCetiRoadmap.LocalLimitTheorems.Suggested
import TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.Suggested

/-!
# Local limit theorems in stable domains of attraction: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
one definition they need, which has a real body, and one proved check. Every headline of the
README is statable at the pins and is stated here. The README's route steps, Checks and
examples are not restated.

**Conventions.** Summands are random variables `X : ℕ → Ω → ℤ` or `X : ℕ → Ω → ℝ` on a
probability space, mutually independent (`iIndepFun`) and identically distributed with `X 0`
(`IdentDistrib`); partial sums are `∑ i ∈ Finset.range n, X i ω`, so `S₀ = 0`. The step law lies
in the domain of attraction of a nondegenerate law `ν` with norming `a n > 0` and centering
`b n`: `(Sₙ − bₙ)/aₙ` converges in distribution to `ν` (Mathlib's `TendstoInDistribution`, with
limit `id` on `(ℝ, ν)`). The limit density is Tau Ceti's `Measure.charFunDensity ν`, the Fourier
inversion of the characteristic function of `ν`; by 1.2 it is the density `stablePDFReal` of a
stable law of positive scale. Probabilities are real (`P.real`).

**Imports of other roadmaps.** Tau Ceti at the pin has neither of the following, and restating
them here would duplicate the definitions of two roadmaps on `main`, so their `Suggested.lean`
files are imported:
* LocalLimitTheorems, for `HasMaximalSpanOne` (its 1.1), which the proved check
  `hasMaximalSpan_one_iff` compares with `HasMaximalSpan`;
* InfinitelyDivisibleLawsAndTriangularArrays, for `IsDegenerate` (its 1.3),
  `IsStableLawWithIndex` (its 7.2), and `IsRegularlyVarying` and `IsSlowlyVarying` (its 6.1).
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Finset
open scoped Topology ENNReal NNReal

open TauCetiRoadmap.LocalLimitTheorems (HasMaximalSpanOne)
open TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays
  (IsDegenerate IsStableLawWithIndex IsRegularlyVarying IsSlowlyVarying)
open TauCeti.Probability (stableMeasure)

namespace TauCetiRoadmap.StableLocalLimitTheorems

/-! ## Layer 1: the setting -/

/-- 1.1 A law `μ` on `ℤ` is lattice with maximal span `d`, carried by the coset `c + dℤ`: `d ≥ 1`,
the complement of `c + dℤ` is `μ`-null, and for every `h > d` and every `b`, `μ` gives positive
mass to the complement of `b + hℤ`. -/
def HasMaximalSpan (μ : Measure ℤ) (c : ℤ) (d : ℕ) : Prop :=
  0 < d ∧ μ {k : ℤ | ¬ ((d : ℤ) ∣ k - c)} = 0 ∧
    ∀ b : ℤ, ∀ h : ℕ, d < h → μ {k : ℤ | ¬ ((h : ℤ) ∣ k - b)} ≠ 0

/-- 1.1 Check (proved, not a target): maximal span `1` is LocalLimitTheorems' `HasMaximalSpanOne`,
whatever the coset representative `c`. -/
theorem hasMaximalSpan_one_iff (μ : Measure ℤ) (c : ℤ) :
    HasMaximalSpan μ c 1 ↔ HasMaximalSpanOne μ := by
  constructor
  · rintro ⟨-, -, h⟩ b k hk
    exact h b k hk
  · intro h
    exact ⟨one_pos, by simp, fun b k hk ↦ h b k hk⟩

/-- 1.2 **The limit law.** If the normalized sums `(Sₙ − bₙ)/aₙ` of an i.i.d. real sequence
converge in distribution to a nondegenerate law `ν`, then `ν` is stable with an index
`α ∈ (0, 2]`, and it is the stable law `stableMeasure α β s m` (Nolan's `S₀` parametrization)
for some skewness `|β| ≤ 1`, scale `s > 0` and location `m`. In particular
`Measure.charFunDensity ν = stablePDFReal α β s m` is a bounded continuous density of `ν`. -/
theorem exists_eq_stableMeasure {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P) (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : ¬ IsDegenerate ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, X i ω) - b n) / a n) atTop id (fun _ ↦ P) ν) :
    ∃ α ∈ Set.Ioc (0 : ℝ) 2, IsStableLawWithIndex α ν ∧
      ∃ β : ℝ, |β| ≤ 1 ∧ ∃ s : ℝ≥0, 0 < s ∧ ∃ m : ℝ, ν = stableMeasure α β s m := by
  sorry

/-- 1.3 **The norming sequence.** In the domain of attraction of a stable law `ν` of index `α`,
every norming sequence tends to infinity and is regularly varying with index `1/α`:
`aₙ = n^{1/α} L(n)` for `n ≥ 1`, with `L` measurable and slowly varying. -/
theorem exists_isSlowlyVarying_norming {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P) (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] {α : ℝ} (hνα : IsStableLawWithIndex α ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, X i ω) - b n) / a n) atTop id (fun _ ↦ P) ν) :
    Tendsto a atTop atTop ∧
      ∃ L : ℝ → ℝ, Measurable L ∧ IsSlowlyVarying L ∧
        ∀ n : ℕ, 1 ≤ n → a n = (n : ℝ) ^ α⁻¹ * L n := by
  sorry

/-- 1.4 **Potter's bounds.** If `U` is measurable and regularly varying with index `ρ`, then for
every `ε > 0` there are `C` and `x₀ > 0` such that `U > 0` on `[x₀, ∞)` and
`U y / U x ≤ C max ((y/x)^{ρ+ε}, (y/x)^{ρ−ε})` for all `x, y ≥ x₀`. -/
theorem potter_bound {ρ : ℝ} {U : ℝ → ℝ} (hU : Measurable U) (h : IsRegularlyVarying ρ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ C x₀ : ℝ, 0 < x₀ ∧ (∀ x : ℝ, x₀ ≤ x → 0 < U x) ∧
      ∀ x y : ℝ, x₀ ≤ x → x₀ ≤ y →
        U y / U x ≤ C * max ((y / x) ^ (ρ + ε)) ((y / x) ^ (ρ - ε)) := by
  sorry

/-- 1.5 **The characteristic function at the scale `aₙ`.** In the domain of attraction of a
stable law of index `α`, there are `δ > 0` and `c > 0` such that, for all large `n`,
`|φ(t/aₙ)|ⁿ ≤ exp(−c |t|^{α/2})` whenever `1 ≤ |t| ≤ δ aₙ`, where `φ` is the characteristic
function of `X 0`. -/
theorem exists_norm_charFun_pow_le_exp {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P) (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] {α : ℝ} (hνα : IsStableLawWithIndex α ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, X i ω) - b n) / a n) atTop id (fun _ ↦ P) ν) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop, ∀ t : ℝ, 1 ≤ |t| → |t| ≤ δ * a n →
      ‖charFun (P.map (X 0)) (t / a n)‖ ^ n ≤ Real.exp (-c * |t| ^ (α / 2)) := by
  sorry

/-! ## Layer 2: Gnedenko's local limit theorem in a stable domain -/

/-- 2.1 **Gnedenko's lattice local limit theorem in a stable domain.** Let `X 0, X 1, …` be
independent, identically distributed and integer valued, with the law of `X 0` of maximal span
`d`, carried by `c + dℤ`, and let `(Sₙ − bₙ)/aₙ` converge in distribution to a nondegenerate law
`ν` with density `g = charFunDensity ν`. Then, uniformly over the integers `k ∈ n c + dℤ`,
`(aₙ/d) P(Sₙ = k) − g((k − bₙ)/aₙ) → 0`. -/
theorem localLimit_stable_lattice {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℤ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P) {c : ℤ} {d : ℕ}
    (hspan : HasMaximalSpan (P.map (X 0)) c d) (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : ¬ IsDegenerate ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, (X i ω : ℝ)) - b n) / a n) atTop id
      (fun _ ↦ P) ν) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ k : ℤ, (d : ℤ) ∣ k - (n : ℤ) * c →
      |a n / (d : ℝ) * P.real {ω | ∑ i ∈ range n, X i ω = k} -
        ν.charFunDensity (((k : ℝ) - b n) / a n)| ≤ ε := by
  sorry

/-! ## Layer 3: Stone's local limit theorem in a stable domain -/

/-- 3.1 **Stone's local limit theorem in a stable domain.** Let `X 0, X 1, …` be independent,
identically distributed and real, with the law of `X 0` carried by no coset `x₀ + hℤ`, and let
`(Sₙ − bₙ)/aₙ` converge in distribution to a nondegenerate law `ν` with density
`g = charFunDensity ν`. Then for every `h > 0`, uniformly in the real `x`,
`aₙ P(Sₙ ∈ [x, x + h]) − h g((x − bₙ)/aₙ) → 0`. -/
theorem localLimit_stable_nonlattice {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P)
    (hnl : ∀ x₀ h : ℝ, 0 < h → P.map (X 0) (Set.range fun j : ℤ ↦ x₀ + h * j)ᶜ ≠ 0)
    (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n) (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hν : ¬ IsDegenerate ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, X i ω) - b n) / a n) atTop id (fun _ ↦ P) ν)
    {h : ℝ} (hh : 0 < h) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ x : ℝ,
      |a n * P.real {ω | (∑ i ∈ range n, X i ω) ∈ Set.Icc x (x + h)} -
        h * ν.charFunDensity ((x - b n) / a n)| ≤ ε := by
  sorry

/-! ## Layer 4: uniform bounds and first passage of left-continuous walks -/

/-- 4.1 **The uniform bound at scale `aₙ`.** For an i.i.d. real sequence in the domain of
attraction of a nondegenerate law, lattice or not, and every `h > 0`, there is `C` with
`aₙ P(Sₙ ∈ [x, x + h]) ≤ C` for every `n` and every real `x`. -/
theorem exists_mul_measureReal_Icc_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hindep : iIndepFun X P)
    (hident : ∀ i : ℕ, IdentDistrib (X i) (X 0) P P) (a b : ℕ → ℝ) (ha : ∀ n : ℕ, 0 < a n)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : ¬ IsDegenerate ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, X i ω) - b n) / a n) atTop id (fun _ ↦ P) ν)
    {h : ℝ} (hh : 0 < h) :
    ∃ C : ℝ, ∀ n : ℕ, ∀ x : ℝ,
      a n * P.real {ω | (∑ i ∈ range n, X i ω) ∈ Set.Icc x (x + h)} ≤ C := by
  sorry

/-- 4.2 **First passage of a left-continuous walk.** Let the integer steps `Y i ≥ −1` be
independent and identically distributed, with the law of `Y 0` of maximal span `d`, carried by
`c + dℤ`, and in the domain of attraction of a nondegenerate law `ν` with density
`g = charFunDensity ν`. For `k ∈ ℕ` let `τ` be the first time the walk `k + Y 0 + ⋯` hits `0`.
Then, uniformly over the `k` with `k + n c ∈ dℤ`,
`|(aₙ/d) n P(τ = n) − k g((−k − bₙ)/aₙ)| ≤ ε k` for all large `n`. -/
theorem localLimit_firstHit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (Y : ℕ → Ω → ℤ) (hindep : iIndepFun Y P)
    (hident : ∀ i : ℕ, IdentDistrib (Y i) (Y 0) P P) (hstep : ∀ᵐ ω ∂P, -1 ≤ Y 0 ω)
    {c : ℤ} {d : ℕ} (hspan : HasMaximalSpan (P.map (Y 0)) c d) (a b : ℕ → ℝ)
    (ha : ∀ n : ℕ, 0 < a n) (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : ¬ IsDegenerate ν)
    (hconv : TendstoInDistribution
      (fun (n : ℕ) (ω : Ω) ↦ ((∑ i ∈ range n, (Y i ω : ℝ)) - b n) / a n) atTop id
      (fun _ ↦ P) ν) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ k : ℕ, (d : ℤ) ∣ (k : ℤ) + (n : ℤ) * c →
      |a n / (d : ℝ) * n *
          P.real {ω | (∀ s : ℕ, s < n → 0 < (k : ℤ) + ∑ i ∈ range s, Y i ω) ∧
            (k : ℤ) + ∑ i ∈ range n, Y i ω = 0} -
        k * ν.charFunDensity ((-(k : ℝ) - b n) / a n)| ≤ ε * k := by
  sorry

end TauCetiRoadmap.StableLocalLimitTheorems
