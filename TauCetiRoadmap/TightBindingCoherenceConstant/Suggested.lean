module

public import Mathlib
public import TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum

/-!
# The dimensionless coherence constant and the lattice mass gap: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib and Tau Ceti, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.TightBindingCoherenceConstant

open Real Filter
open scoped Topology

/-! ## Layer 1: The coherence constant -/

/-- Fundamental standing-wave angle `θ_d = π / (d + 1)`. -/
noncomputable def theta (d : ℕ) : ℝ := Real.pi / ((d : ℝ) + 1)

/-- Squared dimensionless constant `C_N(d)²` in closed form. -/
noncomputable def coherenceConstantSq (d : ℕ) : ℝ :=
  2 * ((d : ℝ) - 1) / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) *
    (((((d : ℝ) + 1) ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)

/-- The dimensionless constant `C_N(d) = √(C_N(d)²)`. -/
noncomputable def coherenceConstant (d : ℕ) : ℝ := Real.sqrt (coherenceConstantSq d)

/-- The asymptotic value `C_N^∞ = √(π² / 3 - 2)`: the limit of `C_N(d)` as the finite size `d`
grows, attained by no chain (`coherenceConstantSq d < π² / 3 - 2` for `4 ≤ d`, `1.2`). -/
noncomputable def coherenceConstantInf : ℝ := Real.sqrt (Real.pi ^ 2 / 3 - 2)

/-- The excess `C_N(d) - 1` of `C_N(d)` over `1`. -/
noncomputable def geometricGap (d : ℕ) : ℝ := coherenceConstant d - 1

/-- The asymptotic excess `δ_∞ = C_N^∞ - 1`, a limiting value attained by no finite chain. -/
noncomputable def deltaInf : ℝ := coherenceConstantInf - 1

/-- `README.md`, `1.1` (sanity check of the definitions): saturation at `d = 2`. -/
theorem coherenceConstantSq_two : coherenceConstantSq 2 = 1 := by
  sorry

/-- `README.md`, `1.1` (sanity check of the definitions): saturation at `d = 3`. -/
theorem coherenceConstantSq_three : coherenceConstantSq 3 = 1 := by
  sorry

/-- `README.md`, `1.1`: closed form of `C_N(4)² = (99 - 42 √5) / 5`. -/
theorem coherenceConstantSq_four_eq :
    coherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5 := by
  sorry

/-- `README.md`, `1.1`: saturation `C_N(d)² = 1` holds for `d ≥ 2` iff `d = 2` or
`d = 3`. -/
theorem coherenceConstantSq_eq_one_iff {d : ℕ} (hd : 2 ≤ d) :
    coherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3 := by
  sorry

/-- `README.md`, `1.2` (sanity check of the definitions): strict positivity of
`C_N(4) - 1` at `d = 4`. -/
theorem geometricGap_four_pos : 0 < geometricGap 4 := by
  sorry

/-- `README.md`, `1.2`: `coherenceConstantSq` is strictly increasing for `3 ≤ d`. -/
theorem coherenceConstantSq_strictMonoOn :
    StrictMonoOn coherenceConstantSq {d : ℕ | 3 ≤ d} := by
  sorry

/-- `README.md`, `1.2`: for every `4 ≤ d`, `1 < coherenceConstantSq d < π² / 3 - 2`. -/
theorem one_lt_coherenceConstantSq_lt {d : ℕ} (hd : 4 ≤ d) :
    1 < coherenceConstantSq d ∧ coherenceConstantSq d < Real.pi ^ 2 / 3 - 2 := by
  sorry

/-- `README.md`, `1.3`: asymptotic limit `C_N(d) → √(π² / 3 - 2)`. -/
theorem tendsto_coherenceConstant :
    Tendsto coherenceConstant atTop (𝓝 coherenceConstantInf) := by
  sorry

/-- `README.md`, `1.3` (sanity check of the definitions): positivity of the asymptotic
excess `δ_∞ = √(π² / 3 - 2) - 1`. -/
theorem deltaInf_pos : 0 < deltaInf := by
  sorry

/-! ## Layer 2: The path gap, the mass constant, and the unified gap -/

/-- Dimensionless spectral gap `2 cos (π / (N + 1)) - 2 cos (2π / (N + 1))` of the open chain,
in units of the hopping `|t|`. -/
noncomputable def chainSpectralGap (N : ℕ) : ℝ :=
  2 * Real.cos (Real.pi / (N + 1)) - 2 * Real.cos (2 * Real.pi / (N + 1))

/-- Dimensionless mass constant `C_N(d)² - 1`. -/
noncomputable def massConstantSq (d : ℕ) : ℝ := coherenceConstantSq d - 1

/-- Unified lattice gap: the smaller of the chain spectral gap and the mass constant. -/
noncomputable def latticeUnifiedGap (N d : ℕ) : ℝ := min (chainSpectralGap N) (massConstantSq d)

/-- `README.md`, `2.1`: for `2 ≤ N`, `chainSpectralGap N` is the gap between the two largest
eigenvalues of the adjacency matrix of the path `P_N`, counted with multiplicity. -/
theorem chainSpectralGap_eq_adjSpectrum_gap {N : ℕ} (hN : 2 ≤ N) :
    ∃ l₁ l₂ : ℝ, l₁ ∈ (SimpleGraph.pathGraph N).adjSpectrum ∧
      l₂ ∈ (SimpleGraph.pathGraph N).adjSpectrum.erase l₁ ∧
      (∀ μ ∈ (SimpleGraph.pathGraph N).adjSpectrum, μ ≤ l₁) ∧
      (∀ μ ∈ (SimpleGraph.pathGraph N).adjSpectrum.erase l₁, μ ≤ l₂) ∧
      l₁ - l₂ = chainSpectralGap N := by
  sorry

/-- `README.md`, `2.1`: the open-chain spectral gap is positive for `2 ≤ N`. -/
theorem chainSpectralGap_pos {N : ℕ} (hN : 2 ≤ N) : 0 < chainSpectralGap N := by
  sorry

/-- `README.md`, `2.1`: at `N = 4` the spectral gap is `φ - (φ - 1) = 1`. -/
theorem chainSpectralGap_four : chainSpectralGap 4 = 1 := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions):
the mass constant vanishes at `d = 2`. -/
theorem massConstantSq_two : massConstantSq 2 = 0 := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions):
the mass constant vanishes at `d = 3`. -/
theorem massConstantSq_three : massConstantSq 3 = 0 := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions): closed form at `d = 4`. -/
theorem massConstantSq_four_eq : massConstantSq 4 = (94 - 42 * Real.sqrt 5) / 5 := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions): positivity for `4 ≤ d`. -/
theorem massConstantSq_pos {d : ℕ} (hd : 4 ≤ d) : 0 < massConstantSq d := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions):
for `2 ≤ d`, zero exactly at `d = 2, 3`. -/
theorem massConstantSq_eq_zero_iff {d : ℕ} (hd : 2 ≤ d) :
    massConstantSq d = 0 ↔ d = 2 ∨ d = 3 := by
  sorry

/-- `README.md`, `2.3` (sanity check of the definitions): the unified lattice gap is
positive. -/
theorem latticeUnifiedGap_pos {N d : ℕ} (hN : 2 ≤ N) (hd : 4 ≤ d) :
    0 < latticeUnifiedGap N d := by
  sorry

/-- `README.md`, `2.3`: at `N = d = 4` the mass constant is the smaller gap. -/
theorem latticeUnifiedGap_four_four : latticeUnifiedGap 4 4 = massConstantSq 4 := by
  sorry

/-- The Mandelstam–Tamm / Cramér–Rao ratio `1 / C_N(d)²` of the maximal-current state. -/
noncomputable def mandelstamTammRatio (d : ℕ) : ℝ := 1 / coherenceConstantSq d

/-- `README.md`, `2.4` (sanity check of the definitions): attained at `d = 2`. -/
theorem mandelstamTammRatio_two : mandelstamTammRatio 2 = 1 := by
  sorry

/-- `README.md`, `2.4` (sanity check of the definitions): attained at `d = 3`. -/
theorem mandelstamTammRatio_three : mandelstamTammRatio 3 = 1 := by
  sorry

/-- `README.md`, `2.4` (sanity check of the definitions): missed for `4 ≤ d`. -/
theorem mandelstamTammRatio_lt_one {d : ℕ} (hd : 4 ≤ d) : mandelstamTammRatio d < 1 := by
  sorry

/-- `README.md`, `2.4` (sanity check of the definitions): the deficit is the mass constant
over `C_N(d)²`. -/
theorem one_sub_mandelstamTammRatio {d : ℕ} (hC : coherenceConstantSq d ≠ 0) :
    1 - mandelstamTammRatio d = massConstantSq d / coherenceConstantSq d := by
  sorry

end TauCetiRoadmap.TightBindingCoherenceConstant
