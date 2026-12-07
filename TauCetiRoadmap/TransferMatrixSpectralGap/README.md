# Roadmap: Spectral gap and exponential decay of connected correlations for hermitian transfer matrices

**Summary.** This roadmap formalizes the spectral-gap bound and exponential decay of connected two-point correlations for finite-dimensional real symmetric (hermitian) transfer matrices `T : Matrix (Fin n) (Fin n) ℝ`. Separating a distinguished leading eigenvalue `μ_{i₀}` from the remaining spectrum `0 ≤ μ_j ≤ λ₁ < μ_{i₀}` (`j ≠ i₀`) yields a two-sided bound on the connected part `x ⬝ᵥ ((T ^ k) *ᵥ x) - μ_{i₀} ^ k * c_{i₀} ^ 2` (`1.1`) and exponential decay at rate `Δ = log (μ_{i₀} / λ₁)` (`1.2`), using the vector spectral-measure representation from `TauCeti.Analysis.Matrix.SpectralMeasure.Vector`.

No other roadmap on `main` states the transfer-matrix connected-correlation bounds (`connected_bounds`, `connected_le_exp`).

## Conventions

- **Transfer matrix and eigen-coordinates.** Let `T : Matrix (Fin n) (Fin n) ℝ` be hermitian (`hT : T.IsHermitian`), with eigenvalues `μ j := hT.eigenvalues j` and eigenvector orthonormal basis `hT.eigenvectorBasis`. For `x : Fin n → ℝ` and `j : Fin n`, write `eigenCoeffSq hT x j := ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) j‖ ^ 2`.
- **Connected correlation and spectral gap.** For step `k : ℕ` and distinguished index `i₀ : Fin n`, the connected part is `connectedPart hT i₀ k x := x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i₀ ^ k * eigenCoeffSq hT x i₀`. When `0 < λ₁ < hT.eigenvalues i₀`, the spectral gap is `spectralGap hT i₀ λ₁ := Real.log (hT.eigenvalues i₀ / λ₁)`.

## Layer 1: Connected-correlation bounds and exponential decay

### 1.1 Two-sided bound on the connected part (`connected_bounds`)

For a real hermitian matrix `T` (`hT : T.IsHermitian`), distinguished index `i₀ : Fin n`, and upper bound `λ₁ : ℝ` such that `0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ λ₁` for all `j ≠ i₀`, prove for every `k : ℕ` and `x : Fin n → ℝ`:
`0 ≤ connectedPart hT i₀ k x` and
`connectedPart hT i₀ k x ≤ λ₁ ^ k * (x ⬝ᵥ x - eigenCoeffSq hT x i₀)`.

*Suppliers:* `TauCeti.Analysis.Matrix.SpectralMeasure.Vector` (`Matrix.IsHermitian.integral_pow_vectorSpectralMeasure`, `Matrix.IsHermitian.integral_vectorSpectralMeasure`); `Mathlib` (`Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.eigenvectorBasis`, `Finset.add_sum_erase`).

### 1.2 Exponential decay of connected correlations (`connected_le_exp`)

Under the hypotheses of `1.1` together with `0 < λ₁` and `λ₁ < hT.eigenvalues i₀`, prove for every `k : ℕ` and `x : Fin n → ℝ`:
`connectedPart hT i₀ k x / hT.eigenvalues i₀ ^ k ≤ Real.exp (-(spectralGap hT i₀ λ₁ * k)) * (x ⬝ᵥ x)`.

*Source:* Direct consequence of `1.1` using `Real.log_div` and `Real.exp_natCast_mul`.

## Scope and ownership

- This roadmap owns the transfer-matrix connected-correlation bounds (`connected_bounds`, `connected_le_exp`) on `TauCeti.Analysis.Matrix.SpectralMeasure.Vector` and `Mathlib` (`Matrix.IsHermitian`).
- General spectral-measure construction for hermitian matrices remains in `TauCeti.Analysis.Matrix.SpectralMeasure.Vector`.
