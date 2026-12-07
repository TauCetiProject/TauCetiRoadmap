module

public import Mathlib

/-!
# Transfer-matrix spectral gap and exponential decay of connected correlations: target signatures

The roadmap is `README.md`; this file is not the roadmap.

The target declarations formalize the two-sided bound (`connected_bounds`) and exponential
decay (`connected_le_exp`) for the connected part of `x ⬝ᵥ ((T ^ k) *ᵥ x)` of a finite-dimensional
real hermitian transfer matrix `T : Matrix (Fin n) (Fin n) ℝ` separated by a spectral gap
`Δ = log (μ_{i₀} / λ₁)`. Proofs are left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.TransferMatrixSpectralGap

open Matrix Finset

/-- Squared eigen-coordinate `‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) j‖ ^ 2`. -/
noncomputable def eigenCoeffSq {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ} (hT : T.IsHermitian)
    (x : Fin n → ℝ) (j : Fin n) : ℝ :=
  ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) j‖ ^ 2

/-- Connected part `x ⬝ᵥ ((T ^ k) *ᵥ x) - μ_{i₀} ^ k * c_{i₀} ^ 2`. -/
noncomputable def connectedPart {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ} (hT : T.IsHermitian)
    (i0 : Fin n) (k : ℕ) (x : Fin n → ℝ) : ℝ :=
  x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * eigenCoeffSq hT x i0

/-- Spectral gap `Δ = log (μ_{i₀} / λ₁)`. -/
noncomputable def spectralGap {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ} (hT : T.IsHermitian)
    (i0 : Fin n) (l1 : ℝ) : ℝ :=
  Real.log (hT.eigenvalues i0 / l1)

/-- `README.md`, Layer 1, `1.1`: two-sided bound on the connected part of `x ⬝ᵥ ((T ^ k) *ᵥ x)`. -/
theorem connected_bounds {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ} (hT : T.IsHermitian)
    (i0 : Fin n) {l1 : ℝ}
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    0 ≤ connectedPart hT i0 k x ∧
      connectedPart hT i0 k x ≤ l1 ^ k * (x ⬝ᵥ x - eigenCoeffSq hT x i0) := by
  sorry

/-- `README.md`, Layer 1, `1.2`: exponential decay of the connected correlation with rate
`spectralGap hT i0 l1`. -/
theorem connected_le_exp {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ} (hT : T.IsHermitian)
    (i0 : Fin n) {l1 : ℝ} (hl1 : 0 < l1) (hgap : l1 < hT.eigenvalues i0)
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    connectedPart hT i0 k x / hT.eigenvalues i0 ^ k ≤
      Real.exp (-(spectralGap hT i0 l1 * k)) * (x ⬝ᵥ x) := by
  sorry

end TauCetiRoadmap.TransferMatrixSpectralGap
