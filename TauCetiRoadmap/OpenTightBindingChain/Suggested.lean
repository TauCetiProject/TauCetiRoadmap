module

public import Mathlib
public import TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum

/-!
# The open tight-binding chain: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib and Tau Ceti, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.OpenTightBindingChain

open Real Matrix TauCeti
open scoped InnerProductSpace

/-! ## Layer 1: The chain, its observables, and its standing waves -/

/-- The real adjacency matrix `A(P_N)` of the open `N`-site chain on `ℓ²(Fin N)`. -/
noncomputable def openChainAdj (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  letI := Classical.decRel (SimpleGraph.pathGraph N).Adj
  (SimpleGraph.pathGraph N).adjMatrix ℝ

/-- The open tight-binding Hamiltonian `H = -t · A(P_N)` with hopping amplitude `t`. -/
noncomputable def openHamiltonian (t : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  (-t) • openChainAdj N

/-- Position observable `X` on `ℓ²(Fin N)` with lattice spacing `a`: `(X ψ)_i = a (i + 1) ψ_i`. -/
noncomputable def positionOp (a : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.diagonal fun i : Fin N => a * ((i : ℝ) + 1)

/-- Expectation value `⟨ψ, A ψ⟩` of an observable `A` in a state `ψ : EuclideanSpace ℝ (Fin N)`. -/
noncomputable def expectation {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ)
    (ψ : EuclideanSpace ℝ (Fin N)) : ℝ :=
  ⟪ψ, WithLp.toLp 2 (A *ᵥ ψ.ofLp)⟫_ℝ

/-- Variance `⟨ψ, A² ψ⟩ - ⟨ψ, A ψ⟩²` of an observable `A` in a state `ψ`. -/
noncomputable def variance {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ)
    (ψ : EuclideanSpace ℝ (Fin N)) : ℝ :=
  expectation (A ^ 2) ψ - (expectation A ψ) ^ 2

/-- Normalized fundamental transport mode `pathSinVec d 1` on the `d`-site open chain. -/
noncomputable def modeOneState (d : ℕ) : EuclideanSpace ℝ (Fin d) :=
  (‖WithLp.toLp 2 (pathSinVec d 1)‖⁻¹ : ℝ) • WithLp.toLp 2 (pathSinVec d 1)

/-- `README.md`, `1.1` (sanity check): `openChainAdj N` is symmetric. -/
theorem openChainAdj_isHermitian (N : ℕ) : (openChainAdj N).IsHermitian := by
  let _ := Classical.decRel (SimpleGraph.pathGraph N).Adj
  exact (SimpleGraph.pathGraph N).isHermitian_adjMatrix ℝ

/-- `README.md`, `1.1` (sanity check): the open tight-binding Hamiltonian is symmetric. -/
theorem openHamiltonian_isHermitian (t : ℝ) (N : ℕ) : (openHamiltonian t N).IsHermitian := by
  unfold openHamiltonian
  exact (openChainAdj_isHermitian N).smul (IsSelfAdjoint.all (-t))

/-- `README.md`, `1.1` (sanity check): the position observable is symmetric. -/
theorem positionOp_isHermitian (a : ℝ) (N : ℕ) : (positionOp a N).IsHermitian := by
  unfold positionOp
  exact Matrix.isHermitian_diagonal _

/-- `README.md`, `1.2`: `pathSinVec N j` is an eigenvector of `openHamiltonian t N` with
eigenvalue `-2 t cos (π j / (N + 1))`. -/
theorem openHamiltonian_mulVec_pathSinVec (t : ℝ) (N j : ℕ) :
    openHamiltonian t N *ᵥ pathSinVec N j =
      (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j := by
  sorry

/-- `README.md`, `1.3` (sanity check): `2 cos (π / 5) = φ`. -/
theorem two_mul_cos_pi_div_five_eq_goldenRatio :
    2 * Real.cos (Real.pi / 5) = Real.goldenRatio := by
  sorry

/-- `README.md`, `1.4`: for `1 ≤ N` the fundamental mode is a unit vector. -/
theorem norm_modeOneState {N : ℕ} (hN : 1 ≤ N) : ‖modeOneState N‖ = 1 := by
  sorry

/-- `README.md`, `1.4`: the fundamental mode is an eigenvector of `openHamiltonian t N` with
eigenvalue `-2 t cos (π / (N + 1))`. -/
theorem openHamiltonian_mulVec_modeOneState (t : ℝ) {N : ℕ} (hN : 1 ≤ N) :
    openHamiltonian t N *ᵥ (modeOneState N).ofLp =
      (-2 * t * Real.cos (Real.pi / ((N : ℝ) + 1))) • (modeOneState N).ofLp := by
  sorry

/-- `README.md`, `1.4`: at `N = 2` the position variance of the fundamental mode is `a² / 4`. -/
theorem variance_positionOp_modeOneState_two (a : ℝ) :
    variance (positionOp a 2) (modeOneState 2) = a ^ 2 / 4 := by
  sorry

/-! ## Layer 2: Maximal group velocity, step time, and the step-time convention -/

/-- Maximal group velocity `2 |a t| cos (π / (N + 1))` (`|a t| λ₁(P_N)`) of the open chain. -/
noncomputable def maxCurrent (t a : ℝ) (N : ℕ) : ℝ :=
  2 * |a * t| * Real.cos (Real.pi / ((N : ℝ) + 1))

/-- Step time `τ = 1 / (2 |t| cos (π / (N + 1)))` of the open chain. -/
noncomputable def tauStep (t : ℝ) (N : ℕ) : ℝ :=
  1 / (2 * |t| * Real.cos (Real.pi / ((N : ℝ) + 1)))

/-- `README.md`, `2.1`: the lattice spacing cancels in the step time. -/
theorem tauStep_cancels_lattice_spacing (t a : ℝ) (N : ℕ) (ha : 0 < a) :
    a / maxCurrent t a N = tauStep t N := by
  sorry

/-- `README.md`, `2.2`: the step time is positive for `t ≠ 0` and `2 ≤ N`. -/
theorem tauStep_pos (t : ℝ) (ht : t ≠ 0) (N : ℕ) (hN : 2 ≤ N) : 0 < tauStep t N := by
  sorry

/-- `README.md`, `2.3` (sanity check): the maximal group velocity at `N = 4` is `φ |a t|`. -/
theorem maxCurrent_four_eq (t a : ℝ) : maxCurrent t a 4 = Real.goldenRatio * |a * t| := by
  sorry

/-- Step-time energy cost `ħ / (2 τ)` of a step time `τ`. -/
noncomputable def stepTimeEnergyCost (ħ τ : ℝ) : ℝ := ħ / (2 * τ)

/-- Hopping energy scale `ħ |t| cos (π / (N + 1))` of the `N`-site open chain. -/
noncomputable def hoppingEnergyScale (ħ t : ℝ) (N : ℕ) : ℝ :=
  ħ * |t| * Real.cos (Real.pi / ((N : ℝ) + 1))

/-- `README.md`, `2.4` (sanity check): the step-time energy cost of `tauStep` is the hopping
energy scale. -/
theorem hoppingEnergyScale_eq_stepTimeEnergyCost (ħ t : ℝ) (N : ℕ) :
    stepTimeEnergyCost ħ (tauStep t N) = hoppingEnergyScale ħ t N := by
  sorry

/-- `README.md`, `2.5`: the maximal group velocity is `|a t|` times the largest eigenvalue of
the path `P_N`. -/
theorem maxCurrent_eq_abs_mul_largestEigenvalue (t a : ℝ) (N : ℕ) [Nonempty (Fin N)] :
    maxCurrent t a N = |a * t| * (SimpleGraph.pathGraph N).largestEigenvalue := by
  sorry

/-! ## Layer 3: Travel time on the lattice: the step bound -/

/-- `README.md`, `3.1`: crossing `n` sites at a speed `0 < v ≤ maxCurrent t a N` takes at least
`n` step times. -/
theorem natCast_mul_tauStep_le {t a v : ℝ} {N : ℕ} (n : ℕ) (hv : 0 < v)
    (hvc : v ≤ maxCurrent t a N) : (n : ℝ) * tauStep t N ≤ n * |a| / v := by
  sorry

/-- `README.md`, `3.2`: for `1 ≤ n` the bound of `3.1` is saturated exactly at the speed limit. -/
theorem natCast_mul_tauStep_eq_iff {t a v : ℝ} {N n : ℕ} (hn : 1 ≤ n) (hv : 0 < v)
    (hvc : v ≤ maxCurrent t a N) :
    (n : ℝ) * tauStep t N = n * |a| / v ↔ v = maxCurrent t a N := by
  sorry

end TauCetiRoadmap.OpenTightBindingChain
