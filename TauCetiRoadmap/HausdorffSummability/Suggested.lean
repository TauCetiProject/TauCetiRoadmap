module

public import Mathlib

/-!
# Hausdorff summability and the classical regular methods: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the targets of the README, together with the definitions their statements
need. The headlines are Hausdorff's theorems on conservative and regular Hausdorff methods
(`isConservativeMethod_hausdorffMatrix_iff`, `isRegularMethod_hausdorffMatrix_iff`), the
inclusion theorem (`hausdorffMean_inclusion_iff`), Mercer's theorem (`tendsto_of_mercer`), the
Knopp–Schnee theorem (`tendsto_cesaroMean_iff_tendsto_holderMean`) and the inclusion of Cesàro
means of real orders (`tendsto_cesaro_of_le`).

Sequences and matrices are real. A matrix `A : ℕ → ℕ → ℝ` acts on `s : ℕ → ℝ` by
`m ↦ ∑' n, A m n * s n`; Hausdorff matrices are lower triangular and act by finite sums.
`Represents` and `IsCompletelyMonotoneSeq` are copied verbatim from
`HankelFormsAndRealMomentProblems`.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology

namespace TauCetiRoadmap.HausdorffSummability

/-! ## Copied definitions -/

/-- Conventions. `μ` represents `m`: every power `xᵏ` is `μ`-integrable and `∫ xᵏ dμ = m k`
(copied verbatim from HankelFormsAndRealMomentProblems 1.2). -/
def Represents (μ : Measure ℝ) (m : ℕ → ℝ) : Prop :=
  ∀ k, Integrable (fun x : ℝ => x ^ k) μ ∧ ∫ x, x ^ k ∂μ = m k

/-- Conventions. A sequence is completely monotone when `∑_{j ≤ n} (−1)ʲ C(n, j) m (k + j) ≥ 0`
for all `n` and `k` (copied verbatim from HankelFormsAndRealMomentProblems 3.3). -/
def IsCompletelyMonotoneSeq (m : ℕ → ℝ) : Prop :=
  ∀ n k : ℕ, 0 ≤ ∑ j ∈ Finset.range (n + 1), (-1 : ℝ) ^ j * (n.choose j : ℝ) * m (k + j)

/-! ## Layer 1: matrix methods -/

/-- 1.1. The transform of `s` by the matrix `A`: `m ↦ ∑' n, A m n * s n`. -/
def summabilityTransform (A : ℕ → ℕ → ℝ) (s : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑' n, A m n * s n

/-- 1.1. `A` is conservative: it maps every convergent sequence to a sequence whose rows are
summable and whose transform converges. -/
def IsConservativeMethod (A : ℕ → ℕ → ℝ) : Prop :=
  ∀ (s : ℕ → ℝ) (l : ℝ), Tendsto s atTop (𝓝 l) →
    (∀ m, Summable fun n => A m n * s n) ∧ ∃ t, Tendsto (summabilityTransform A s) atTop (𝓝 t)

/-- 1.2. `A` is regular: it maps every sequence converging to `l` to a sequence whose rows are
summable and whose transform converges to `l`. -/
def IsRegularMethod (A : ℕ → ℕ → ℝ) : Prop :=
  ∀ (s : ℕ → ℝ) (l : ℝ), Tendsto s atTop (𝓝 l) →
    (∀ m, Summable fun n => A m n * s n) ∧ Tendsto (summabilityTransform A s) atTop (𝓝 l)

/-- 1.1. The Kojima–Schur theorem: `A` is conservative iff its rows are absolutely summable
with bounded `ℓ¹` norms, every column converges and the row sums converge. -/
theorem isConservativeMethod_iff (A : ℕ → ℕ → ℝ) :
    IsConservativeMethod A ↔
      (∀ m, Summable fun n => |A m n|) ∧ BddAbove (Set.range fun m => ∑' n, |A m n|) ∧
        (∀ n, ∃ d, Tendsto (fun m => A m n) atTop (𝓝 d)) ∧
          ∃ a, Tendsto (fun m => ∑' n, A m n) atTop (𝓝 a) := by
  sorry

/-- 1.2. The Silverman–Toeplitz theorem: `A` is regular iff its rows are absolutely summable
with bounded `ℓ¹` norms, every column tends to `0` and the row sums tend to `1`. -/
theorem isRegularMethod_iff (A : ℕ → ℕ → ℝ) :
    IsRegularMethod A ↔
      (∀ m, Summable fun n => |A m n|) ∧ BddAbove (Set.range fun m => ∑' n, |A m n|) ∧
        (∀ n, Tendsto (fun m => A m n) atTop (𝓝 0)) ∧
          Tendsto (fun m => ∑' n, A m n) atTop (𝓝 1) := by
  sorry

/-! ## Layer 2: Hausdorff matrices -/

/-- 2.1. The Hausdorff matrix of `μ`: its entry in row `m` and column `n ≤ m` is
`C(m, n) ∑_{j ≤ m − n} (−1)ʲ C(m − n, j) μ (n + j)`, and it is `0` for `n > m`. -/
def hausdorffMatrix (μ : ℕ → ℝ) (m n : ℕ) : ℝ :=
  if n ≤ m then
    (m.choose n : ℝ) *
      ∑ j ∈ Finset.range (m - n + 1), (-1 : ℝ) ^ j * ((m - n).choose j : ℝ) * μ (n + j)
  else 0

/-- 2.1. The transform of `s` by a lower triangular matrix: `m ↦ ∑_{n ≤ m} A m n * s n`. -/
def lowerTransform (A : ℕ → ℕ → ℝ) (s : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ n ∈ Finset.range (m + 1), A m n * s n

/-- 2.1. The Hausdorff mean of `s` with generating sequence `μ`. -/
def hausdorffMean (μ s : ℕ → ℝ) : ℕ → ℝ :=
  lowerTransform (hausdorffMatrix μ) s

/-- 2.1. The difference transform `m ↦ ∑_{n ≤ m} (−1)ⁿ C(m, n) s n`. -/
def diffTransform (s : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ n ∈ Finset.range (m + 1), (-1 : ℝ) ^ n * (m.choose n : ℝ) * s n

/-- 2.1. The difference transform is its own inverse, the Hausdorff mean of `μ` is the
difference transform, then multiplication by `μ`, then the difference transform, and Hausdorff
means multiply by multiplying their generating sequences (so any two of them commute). -/
theorem hausdorffMean_hausdorffMean (μ ν s : ℕ → ℝ) :
    diffTransform (diffTransform s) = s ∧
      hausdorffMean μ s = diffTransform (μ * diffTransform s) ∧
        hausdorffMean μ (hausdorffMean ν s) = hausdorffMean (μ * ν) s := by
  sorry

/-- 2.2. If the entries of `μ` are pairwise distinct, the lower triangular matrices whose
transforms commute with the Hausdorff mean of `μ` are exactly the Hausdorff matrices. -/
theorem commute_hausdorffMean_iff {μ : ℕ → ℝ} (hμ : Function.Injective μ)
    {A : ℕ → ℕ → ℝ} (hA : ∀ m n, m < n → A m n = 0) :
    (∀ s, lowerTransform A (hausdorffMean μ s) = hausdorffMean μ (lowerTransform A s)) ↔
      ∃ ν, A = hausdorffMatrix ν := by
  sorry

/-- 2.3. The generating sequence of the Cesàro method of real order `k`:
`n ↦ Γ(n + 1) Γ(k + 1) / Γ(n + k + 1)`. -/
def cesaroSeq (k : ℝ) (n : ℕ) : ℝ :=
  Real.Gamma (n + 1) * Real.Gamma (k + 1) / Real.Gamma (n + k + 1)

/-- 2.3. The Cesàro mean of real order `k` of `s`, in binomial form with Mathlib's
`Ring.choose`: `m ↦ C(k + m, m)⁻¹ ∑_{n ≤ m} C(k − 1 + (m − n), m − n) s n`. -/
def cesaroMean (k : ℝ) (s : ℕ → ℝ) (m : ℕ) : ℝ :=
  (∑ n ∈ Finset.range (m + 1), Ring.choose (k - 1 + ((m - n : ℕ) : ℝ)) (m - n) * s n) /
    Ring.choose (k + m) m

/-- 2.3. For real `k > −1` the Cesàro mean of order `k` is the Hausdorff mean of
`cesaroSeq k`. -/
theorem cesaroMean_eq_hausdorffMean {k : ℝ} (hk : -1 < k) (s : ℕ → ℝ) :
    cesaroMean k s = hausdorffMean (cesaroSeq k) s := by
  sorry

/-- 4.3. The arithmetic mean `m ↦ (s 0 + ⋯ + s m)/(m + 1)`. -/
def arithMean (s : ℕ → ℝ) (m : ℕ) : ℝ :=
  (∑ n ∈ Finset.range (m + 1), s n) / (m + 1)

/-- 4.4. The Hölder mean of order `k`: the arithmetic mean applied `k` times. -/
def holderMean (k : ℕ) (s : ℕ → ℝ) : ℕ → ℝ :=
  arithMean^[k] s

/-! ## Layer 3: Hausdorff's theorems -/

/-- 3.3. `μ` is a moment sequence of a signed measure on `[0, 1]`: `μ = m₁ − m₂` with `m₁`,
`m₂` represented by measures carried by `[0, 1]`. -/
def IsSignedMomentSeq (μ : ℕ → ℝ) : Prop :=
  ∃ (ν₁ ν₂ : Measure ℝ) (m₁ m₂ : ℕ → ℝ), (∀ᵐ x ∂ν₁, x ∈ Set.Icc (0 : ℝ) 1) ∧
    (∀ᵐ x ∂ν₂, x ∈ Set.Icc (0 : ℝ) 1) ∧ Represents ν₁ m₁ ∧ Represents ν₂ m₂ ∧ μ = m₁ - m₂

/-- 3.4. `μ` is a regular moment sequence: a moment sequence of a signed measure on `[0, 1]`
with no mass at `0` and total mass `1`. -/
def IsRegularMomentSeq (μ : ℕ → ℝ) : Prop :=
  ∃ (ν₁ ν₂ : Measure ℝ) (m₁ m₂ : ℕ → ℝ), (∀ᵐ x ∂ν₁, x ∈ Set.Icc (0 : ℝ) 1) ∧
    (∀ᵐ x ∂ν₂, x ∈ Set.Icc (0 : ℝ) 1) ∧ Represents ν₁ m₁ ∧ Represents ν₂ m₂ ∧ μ = m₁ - m₂ ∧
      ν₁.real {0} = ν₂.real {0} ∧ μ 0 = 1

/-- 3.1. The rows of the Hausdorff matrix of `μ` have bounded `ℓ¹` norms iff `μ` is the
difference of two completely monotone sequences. -/
theorem bddAbove_hausdorffMatrix_iff (μ : ℕ → ℝ) :
    BddAbove (Set.range fun m => ∑ n ∈ Finset.range (m + 1), |hausdorffMatrix μ m n|) ↔
      ∃ α β, IsCompletelyMonotoneSeq α ∧ IsCompletelyMonotoneSeq β ∧ μ = α - β := by
  sorry

/-- 3.2. The columns of a Hausdorff matrix generated by a signed moment sequence: column `0`
tends to the mass of the signed measure at `0`, and every other column tends to `0`. -/
theorem tendsto_hausdorffMatrix_of_represents {ν₁ ν₂ : Measure ℝ} {m₁ m₂ : ℕ → ℝ}
    (h₁ : ∀ᵐ x ∂ν₁, x ∈ Set.Icc (0 : ℝ) 1) (h₂ : ∀ᵐ x ∂ν₂, x ∈ Set.Icc (0 : ℝ) 1)
    (hm₁ : Represents ν₁ m₁) (hm₂ : Represents ν₂ m₂) :
    Tendsto (fun m => hausdorffMatrix (m₁ - m₂) m 0) atTop (𝓝 (ν₁.real {0} - ν₂.real {0})) ∧
      ∀ n, 0 < n → Tendsto (fun m => hausdorffMatrix (m₁ - m₂) m n) atTop (𝓝 0) := by
  sorry

/-- 3.3. Hausdorff's theorem on conservative methods: the Hausdorff matrix of `μ` is
conservative iff `μ` is the moment sequence of a signed measure on `[0, 1]`. -/
theorem isConservativeMethod_hausdorffMatrix_iff (μ : ℕ → ℝ) :
    IsConservativeMethod (hausdorffMatrix μ) ↔ IsSignedMomentSeq μ := by
  sorry

/-- 3.4. Hausdorff's theorem on regular methods: the Hausdorff matrix of `μ` is regular iff
`μ` is a regular moment sequence. -/
theorem isRegularMethod_hausdorffMatrix_iff (μ : ℕ → ℝ) :
    IsRegularMethod (hausdorffMatrix μ) ↔ IsRegularMomentSeq μ := by
  sorry

/-! ## Layer 4: inclusion and the classical methods -/

/-- 4.1. The inclusion theorem: if no `μ n` vanishes, the Hausdorff method of `μ'` sums every
sequence that the method of `μ` sums, to the same value, iff `μ' / μ` is a regular moment
sequence. -/
theorem hausdorffMean_inclusion_iff {μ : ℕ → ℝ} (hμ : ∀ n, μ n ≠ 0) (μ' : ℕ → ℝ) :
    (∀ (s : ℕ → ℝ) (l : ℝ), Tendsto (hausdorffMean μ s) atTop (𝓝 l) →
        Tendsto (hausdorffMean μ' s) atTop (𝓝 l)) ↔
      IsRegularMomentSeq (μ' / μ) := by
  sorry

/-- 4.2. For `a, b > 0` the sequence `n ↦ (a / b) (n + b) / (n + a)` is a regular moment
sequence. -/
theorem isRegularMomentSeq_div_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    IsRegularMomentSeq fun n => a / b * ((n + b) / (n + a)) := by
  sorry

/-- 4.3. Mercer's theorem: for `α > 0`, if `α s m + (1 − α) (s 0 + ⋯ + s m)/(m + 1)` tends to
`l`, then `s m` tends to `l`. -/
theorem tendsto_of_mercer {α : ℝ} (hα : 0 < α) {s : ℕ → ℝ} {l : ℝ}
    (h : Tendsto (fun m => α * s m + (1 - α) * arithMean s m) atTop (𝓝 l)) :
    Tendsto s atTop (𝓝 l) := by
  sorry

/-- 4.4. The Knopp–Schnee theorem: for natural `k` the Cesàro and Hölder means of order `k`
of `s` converge to the same limits. -/
theorem tendsto_cesaroMean_iff_tendsto_holderMean (k : ℕ) (s : ℕ → ℝ) (l : ℝ) :
    Tendsto (cesaroMean (k : ℝ) s) atTop (𝓝 l) ↔ Tendsto (holderMean k s) atTop (𝓝 l) := by
  sorry

/-- 4.5. Inclusion of Cesàro means of real orders: for `−1 < j ≤ k`, if the Cesàro mean of
order `j` of `s` tends to `l`, so does the Cesàro mean of order `k`. -/
theorem tendsto_cesaro_of_le {j k : ℝ} (hj : -1 < j) (hjk : j ≤ k) {s : ℕ → ℝ} {l : ℝ}
    (h : Tendsto (cesaroMean j s) atTop (𝓝 l)) :
    Tendsto (cesaroMean k s) atTop (𝓝 l) := by
  sorry

end TauCetiRoadmap.HausdorffSummability
