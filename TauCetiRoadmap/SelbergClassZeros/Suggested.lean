import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.NumberTheory.LSeries.Basic
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Tactic.NormNum

/-!
# Zeros off the critical line in the Selberg class

The accompanying README.md is the definitive roadmap. This file suggests signatures
for selected targets. The first two goals treat the two cases for zeta. The third
constructs the family from the prime estimate. The fourth extracts a conjugate pair
from the discs. The last two theorems combine these goals to deduce the unconditional
existence result and the negation of the critical-line assertion.

The interfaces refer to the uncompleted function. They allow arbitrary positive gamma
slopes and use the same coefficients for membership and the local factor conclusions.
See *Zeros off the critical line in the Selberg class*, Zenodo v2,
https://doi.org/10.5281/zenodo.25378276, especially the guide, pp. 1, 13–17.
-/

noncomputable section

namespace TauCetiRoadmap.SelbergClassZeros

open Filter
open scoped Classical ComplexConjugate Topology

/-- The completion in the Selberg normalization. -/
def completion {r : ℕ} (Q : ℝ) (scale : Fin r → ℝ) (μ : Fin r → ℂ)
    (F : ℂ → ℂ) (s : ℂ) : ℂ :=
  (Q : ℂ) ^ s * (∏ j, Complex.Gamma ((scale j : ℂ) * s + μ j)) * F s

/-- Membership with degree and both coefficient sequences exposed. -/
structure IsMember (F : ℂ → ℂ) (a b : ℕ → ℂ) (d : ℝ) : Prop where
  zero : a 0 = 0
  one : a 1 = 1
  ramanujan : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ n : ℕ, 0 < n → ‖a n‖ ≤ C * (n : ℝ) ^ ε
  series : ∀ s : ℂ, 1 < s.re → LSeriesHasSum a s (F s)
  mero : Meromorphic F
  regular : ∀ s : ℂ, s ≠ 1 → DifferentiableAt ℂ F s
  growth : ∃ (m : ℕ) (H : ℂ → ℂ) (A : ℝ) (k : ℕ), 0 < A ∧ Differentiable ℂ H ∧
    (∀ s : ℂ, s ≠ 1 → H s = (s - 1) ^ m * F s) ∧
    ∀ s : ℂ, ‖H s‖ ≤ Real.exp (A * (1 + ‖s‖) ^ k)
  symmetry : ∃ (r : ℕ) (Q : ℝ) (scale : Fin r → ℝ) (μ : Fin r → ℂ) (ω : ℂ),
    0 < Q ∧ (∀ j, 0 < scale j) ∧ (∀ j, 0 ≤ (μ j).re) ∧ ‖ω‖ = 1 ∧
    2 * ∑ j, scale j = d ∧
    let Λ := completion Q scale μ F
    Meromorphic Λ ∧ Meromorphic (fun s => ω * conj (Λ (1 - conj s))) ∧
    ∀ w : ℂ, ∀ᶠ s in 𝓝[≠] w, Λ s = ω * conj (Λ (1 - conj s))
  support : ∀ n, b n ≠ 0 → ∃ p k : ℕ, p.Prime ∧ 0 < k ∧ n = p ^ k
  bound : ∃ θ C : ℝ, θ < 1 / 2 ∧ 0 < C ∧
    ∀ n : ℕ, 0 < n → ‖b n‖ ≤ C * (n : ℝ) ^ θ
  eulerLog : ∀ s : ℂ, 1 < s.re →
    LSeriesSummable b s ∧ F s = Complex.exp (LSeries b s)

/-- Real coefficients and Euler parameters of modulus one, with repetitions allowed. -/
def RealUnitEuler (F : ℂ → ℂ) (a b : ℕ → ℂ) (m : ℕ) : Prop :=
  (∀ n, conj (a n) = a n) ∧ ∃ α : Nat.Primes → Fin m → ℂ,
    (∀ p j, ‖α p j‖ = 1) ∧
    (∀ (p : Nat.Primes) (k : ℕ), 0 < k →
      b ((p : ℕ) ^ k) = (∑ j, α p j ^ k) / (k : ℂ)) ∧
    ∀ s : ℂ, 1 < s.re →
      HasProd (fun p : Nat.Primes =>
        (∏ j, (1 - α p j * ((p : ℕ) : ℂ) ^ (-s)))⁻¹) (F s)

/-- A zero with positive imaginary part and real part in (1/2, 1), and its conjugate. -/
def RightPair (F : ℂ → ℂ) (z : ℂ) : Prop :=
  1 / 2 < z.re ∧ z.re < 1 ∧ 0 < z.im ∧ F z = 0 ∧ F (conj z) = 0

/-- Pole removal with the residue as the value at one. -/
def Z (s : ℂ) : ℂ := if s = 1 then 1 else (s - 1) * riemannZeta s

/-- Lower bound on the number of primes in a half-open interval for every large real x. -/
def ShortIntervalPrimes : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ᶠ x : ℝ in atTop, ∃ S : Finset ℕ,
    (∀ p ∈ S, p.Prime ∧ x < (p : ℝ) ∧ (p : ℝ) ≤ x + x ^ (4 / 5 : ℝ)) ∧
    c * x ^ (4 / 5 : ℝ) / Real.log x ≤ (S.card : ℝ)

/-- In each prescribed open disc, the same function has exactly one zero, which is simple. -/
def DiscZeros (N : ℕ) (F : ℂ → ℂ) : Prop :=
  let L := Real.log (N : ℝ)
  ∀ j : ℤ, |2 * Real.pi * j| ≤ 32 * L →
    let c : ℂ := 9 / 16 + ((2 * Real.pi * j / (16 * L) : ℝ) : ℂ) * Complex.I
    let D := Metric.ball c (1 / (16 * L))
    ∃ z ∈ D, F z = 0 ∧ deriv F z ≠ 0 ∧ ∀ w ∈ D, F w = 0 → w = z

/-- The zeta branch retains the given zero up to conjugation. -/
theorem zetaPower_of_zero (s : ℂ) (h : 1 / 2 < s.re) (hz : Z s = 0) :
    let F := fun w => riemannZeta w ^ 25
    ∃ (a b : ℕ → ℂ) (z : ℂ), IsMember F a b 25 ∧ RealUnitEuler F a b 25 ∧
      (z = s ∨ z = conj s) ∧ RightPair F z := by
  sorry

/-- The integrated Perron argument is used only in the zero-free case. -/
theorem primes_of_zeroFree (h : ∀ s : ℂ, 1 / 2 < s.re → Z s ≠ 0) :
    ShortIntervalPrimes := by
  sorry

/-- Conditional family. In particular the function is chosen before the disc index. -/
theorem family_of_primes (h : ShortIntervalPrimes) :
    ∀ᶠ N : ℕ in atTop, ∃ (F : ℂ → ℂ) (a b : ℕ → ℂ),
      IsMember F a b 25 ∧ RealUnitEuler F a b 25 ∧ Differentiable ℂ F ∧
      (∀ s, F (conj s) = conj (F s)) ∧ DiscZeros N F := by
  sorry

/-- The two discs with indices one and minus one give the nonreal pair. -/
theorem pair_of_discs {N : ℕ} {F : ℂ → ℂ} (hN : 10 ≤ Real.log (N : ℝ))
    (hs : ∀ s, F (conj s) = conj (F s)) (hd : DiscZeros N F) :
    ∃ z, RightPair F z := by
  sorry

/-- Neither branch condition occurs in the conclusion. -/
theorem exists_degree25 :
    ∃ (F : ℂ → ℂ) (a b : ℕ → ℂ) (z : ℂ),
      IsMember F a b 25 ∧ RealUnitEuler F a b 25 ∧ RightPair F z := by
  by_cases h : ∃ s : ℂ, 1 / 2 < s.re ∧ Z s = 0
  · obtain ⟨s, hs, hz⟩ := h
    obtain ⟨a, b, z, hm, he, _, hp⟩ := zetaPower_of_zero s hs hz
    exact ⟨fun w => riemannZeta w ^ 25, a, b, z, hm, he, hp⟩
  have hp := primes_of_zeroFree (fun s hs hz => h ⟨s, hs, hz⟩)
  have hl : ∀ᶠ N : ℕ in atTop, 10 ≤ Real.log (N : ℝ) :=
    (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).eventually (eventually_ge_atTop _)
  obtain ⟨N, hN, F, a, b, hm, he, _, hs, hd⟩ := (hl.and (family_of_primes hp)).exists
  obtain ⟨z, hz⟩ := pair_of_discs hN hs hd
  exact ⟨F, a, b, z, hm, he, hz⟩

/-- The universal critical-line assertion for the full Selberg class. -/
def CriticalLine : Prop :=
  ∀ (F : ℂ → ℂ) (a b : ℕ → ℂ) (d : ℝ), IsMember F a b d →
    ∀ z : ℂ, 0 < z.re → z.re < 1 → F z = 0 → z.re = 1 / 2

theorem not_criticalLine : ¬ CriticalLine := by
  intro h
  obtain ⟨F, a, b, z, hm, _, hl, hu, _, hz, _⟩ := exists_degree25
  have hpos : 0 < z.re := lt_trans (by norm_num : (0 : ℝ) < 1 / 2) hl
  exact (ne_of_gt hl) (h F a b 25 hm z hpos hu hz)

end TauCetiRoadmap.SelbergClassZeros

end
