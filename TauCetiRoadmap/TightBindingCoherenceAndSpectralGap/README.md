# Roadmap: Tight-binding coherence constant, velocity threshold, and spectral gap

**Summary.** This roadmap plans the formalization of four connected layers for finite open tight-binding chains and transfer-matrix spectral gaps: (1) the open-chain hopping Hamiltonian `H = -t · A(P_N)` and its standing-wave sine eigenvectors; (2) the maximal group velocity `maxCurrent`, lattice-spacing cancellation in `tau_step`, and the Mandelstam–Tamm energy-time identity; (3) the coherence constant `C_N(d)` of the `d`-site open chain, its saturation at `d = 2, 3`, strict positivity `C_N(4) > 1` at `d = 4`, and its asymptotic limit `√(π² / 3 - 2)`; and (4) exponential decay of connected correlations for real symmetric transfer matrices with a spectral gap `0 < λ₁ < μ_{i₀}`.

## Conventions

- **Open path chain.** `pathGraph N` is the `N`-vertex path graph on `Fin N`, `openChainAdj N = (pathGraph N).adjMatrix ℝ`, `openHamiltonian t N = (-t) • openChainAdj N`, and `pathSinVec N j x = Real.sin (Real.pi * j / (N + 1) * (x + 1))`.
- **Tight-binding kinematics.** For hopping `t : ℝ`, lattice spacing `a : ℝ`, and `N : ℕ` sites, `maxCurrent t a N = 2 * |a * t| * Real.cos (Real.pi / (N + 1))` and `tau_step t N = 1 / (2 * |t| * Real.cos (Real.pi / (N + 1)))`.
- **Coherence constant.** For `d : ℕ`, `Nreal d = (d : ℝ) + 1`, `theta d = Real.pi / Nreal d`, `CoherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)`, `CoherenceConstant d = Real.sqrt (CoherenceConstantSq d)`, `CoherenceConstantInf = Real.sqrt (Real.pi ^ 2 / 3 - 2)`, `geometricGap d = CoherenceConstant d - 1`, and `deltaInf = CoherenceConstantInf - 1`.

## Layer 1: Open tight-binding chain Hamiltonian and path-graph spectrum

### 1.1 Symmetry of the open-chain adjacency and Hamiltonian (`openChainAdj_isHermitian`, `openHamiltonian_isHermitian`)

Prove that `openChainAdj N` and `openHamiltonian t N` are real symmetric (`IsHermitian`), building on `SimpleGraph.pathGraph` and its adjacency spectrum in `GraphSpectra`.

### 1.2 Standing-wave eigenvectors (`openHamiltonian_mulVec_pathSinVec`)

Prove that `openHamiltonian t N *ᵥ pathSinVec N j = (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j`, using the discrete sine three-term recurrence and boundary vanishing at `-1` and `N`.

### 1.3 Golden-ratio eigenvalue at `N = 4` (`two_mul_cos_pi_div_five_eq_goldenRatio`)

Verify `2 * Real.cos (Real.pi / 5) = Real.goldenRatio`, matching the largest adjacency eigenvalue of `P₄` (`SimpleGraph.largestEigenvalue_pathGraph_four`).

## Layer 2: Maximal group velocity, step time, and Mandelstam–Tamm identity

### 2.1 Lattice-spacing cancellation (`tau_step_cancels_lattice_spacing`)

Prove `a / maxCurrent t a N = tau_step t N` for `0 < a`.

### 2.2 Positivity of the step time (`tau_step_pos`)

Prove `0 < tau_step t N` for `t ≠ 0` and `2 ≤ N`.

### 2.3 Golden-ratio maximal group velocity at `N = 4` (`maxCurrent_four_eq`)

Prove `maxCurrent t a 4 = Real.goldenRatio * |a * t|`.

### 2.4 Mandelstam–Tamm energy-time identity (`hopping_energy_gap_eq_mandelstam_tamm`)

Define `MandelstamTammEnergyCost ħ τ = ħ / (2 * τ)` and `hoppingEnergyGap ħ t N = ħ * |t| * Real.cos (Real.pi / (N + 1))`, and prove `MandelstamTammEnergyCost ħ (tau_step t N) = hoppingEnergyGap ħ t N`.

## Layer 3: Coherence constant, positivity for `d ≥ 4`, and asymptotic limit

### 3.1 Saturation at `d = 2, 3` and closed form at `d = 4` (`CoherenceConstantSq_two`, `CoherenceConstantSq_three`, `CoherenceConstantSq_four_eq`)

Verify `CoherenceConstantSq 2 = 1`, `CoherenceConstantSq 3 = 1`, and `CoherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5`.

### 3.2 Strict positivity at `d = 4` (`geometricGap_four_pos`)

Prove `0 < geometricGap 4` (`CoherenceConstant 4 > 1`, corresponding to `C_N(4)² = (99 - 42√5) / 5 ≈ 1.01699 > 1`).

### 3.3 Asymptotic limit and positive asymptotic gap (`tendsto_CoherenceConstant`, `deltaInf_pos`)

Prove `Tendsto CoherenceConstant atTop (𝓝 CoherenceConstantInf)` (`C_N(d) → √(π² / 3 - 2)`) and `0 < deltaInf` (`√(π² / 3 - 2) - 1 > 0`).

## Layer 4: Spectral gap and exponential decay of connected correlations

### 4.1 Spectral-gap bounds on connected correlations (`connected_bounds`)

For a real symmetric matrix `T : Matrix (Fin n) (Fin n) ℝ` (`hT : T.IsHermitian`) with vacuum index `i0` and all other eigenvalues in `[0, λ₁]`, prove `0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤ λ₁ ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2)`.

### 4.2 Exponential decay from a spectral gap (`connected_le_exp`)

With `0 < λ₁ < hT.eigenvalues i0`, prove `(x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) / hT.eigenvalues i0 ^ k ≤ Real.exp (-(Real.log (hT.eigenvalues i0 / λ₁) * k)) * (x ⬝ᵥ x)`.

## Scope and ownership

- This roadmap owns the Mathlib-based open-chain Hamiltonian/eigenvector formulation, tight-binding group-velocity and step-time identities, closed-form coherence constant `C_N(d)` and its asymptotic limit, and transfer-matrix spectral-gap exponential decay.
- The path-graph adjacency and Laplacian spectra sit in `GraphSpectra` (`TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum` and `LapSpectrum`).
- Full operator-level speed-limit and Mandelstam–Tamm current bounds on the open chain are formalized in `leanprover-community/physlib` under `PhyslibAlpha/CondensedMatter/TightBindingChain/` (for example `MaxCurrentState/MandelstamTamm.lean` and `Current/SpeedLimit.lean`).

## References

- N. W. Ashcroft and N. D. Mermin, *Solid State Physics*, Holt, Rinehart and Winston (1976), Ch. 10 (Tight-binding method and band group velocity).
- E. H. Lieb and D. W. Robinson, *The finite group velocity of quantum spin systems*, Commun. Math. Phys. 28 (1972), 251–257.
- L. Mandelstam and I. Tamm, *The uncertainty relation between energy and time in nonrelativistic quantum mechanics*, J. Phys. (USSR) 9 (1945), 249–254.
- `leanprover-community/physlib`: `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean`, `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`.
