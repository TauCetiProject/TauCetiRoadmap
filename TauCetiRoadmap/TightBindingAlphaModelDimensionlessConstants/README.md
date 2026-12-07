# Roadmap: Dimensionless constants on the tight-binding alpha model

**Summary.** This roadmap plans the formalization of four connected layers for finite open tight-binding chains on a discrete lattice: (1) the open-chain hopping Hamiltonian `H = -t · A(P_N)` and position observable `X` on `ℓ²(Fin N)`, its standing-wave sine eigenvectors, and the fundamental transport mode `modeOneState` (`pathSinVec N 1` normalized) whose position variance `variance X ψ` ties to the dimensionless ratio `C_N(d)` (using `adjSpectrum_pathGraph` and `largestEigenvalue_pathGraph` from `GraphSpectra`); (2) the maximal group velocity `maxCurrent = |a * t| * λ₁(P_N)`, lattice-spacing cancellation in `tau_step`, and the Mandelstam–Tamm energy-time identity; (3) the closed-form dimensionless constant `C_N(d)` (`CoherenceConstantSq 4 = (99 - 42√5) / 5 > 1`), its saturation iff `d ∈ {2, 3}`, strict monotonicity on `{d | 3 ≤ d}`, and its asymptotic limit `Tendsto CoherenceConstant atTop (𝓝 √(π² / 3 - 2))`; and (4) as a linear-algebra prerequisite for correlation decay on the discrete lattice, exponential decay of connected correlations for real symmetric transfer matrices whose leading eigenvalue `μ_{i₀}` is separated from `[0, λ₁]`.

## Conventions

- **Open path chain, observables, and state.** On `ℓ²(Fin N)` (`EuclideanSpace ℝ (Fin N)`), `SimpleGraph.pathGraph N` is Mathlib's `N`-vertex path graph, `openChainAdj N = (SimpleGraph.pathGraph N).adjMatrix ℝ`, `openHamiltonian t N = (-t) • openChainAdj N`, `pathSinVec N j x = Real.sin (Real.pi * j / (N + 1) * (x + 1))`, `positionOp a N` is the diagonal multiplication operator `a (i + 1)`, `expectation A ψ = ⟪ψ, A ψ⟫`, `variance A ψ = expectation (A ^ 2) ψ - (expectation A ψ) ^ 2`, and `modeOneState N` is the normalized fundamental transport mode `pathSinVec N 1`.
- **Tight-binding kinematics and velocity threshold.** For hopping `t : ℝ`, lattice spacing `a : ℝ`, and `N : ℕ` sites, `maxCurrent t a N = 2 * |a * t| * Real.cos (Real.pi / (N + 1))` (corresponding to `maxCurrent` in `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`, line 58), `tau_step t N = 1 / (2 * |t| * Real.cos (Real.pi / (N + 1)))`, and the band velocity threshold `threshold` is defined in `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` (line 127).
- **Dimensionless constant `C_N(d)`.** This roadmap introduces `CoherenceConstant d` (`C_N(d)`) on the `d`-site open chain via `Nreal d = (d : ℝ) + 1`, `theta d = Real.pi / Nreal d`, `CoherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)`, and `CoherenceConstant d = Real.sqrt (CoherenceConstantSq d)`, together with `CoherenceConstantInf = Real.sqrt (Real.pi ^ 2 / 3 - 2)`, `geometricGap d = CoherenceConstant d - 1`, and `deltaInf = CoherenceConstantInf - 1`.

## Layer 1: Open tight-binding chain, observables, and path-graph spectrum

### 1.1 Symmetry of the chain operators (`openChainAdj_isHermitian`, `openHamiltonian_isHermitian`, `positionOp_isHermitian`)

Prove that `openChainAdj N`, `openHamiltonian t N`, and `positionOp a N` are real symmetric (`IsHermitian`) on `ℓ²(Fin N)`, building on `SimpleGraph.pathGraph` (`GraphSpectra` §2.6, §3.4).

### 1.2 Standing-wave eigenvectors check (`openHamiltonian_mulVec_pathSinVec`)

Check (supplied by `GraphSpectra` §2.6, scaling the path-graph sine eigenvector lemma by `-t`): verify that `openHamiltonian t N *ᵥ pathSinVec N j = (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j`.
*Suppliers:* `GraphSpectra` §2.6 (`adjSpectrum_pathGraph` and path-graph sine eigenvector).
*Source:* A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), §1.4.4 (*The path*, eigenvalues `2 cos(π j / (n + 1))`).

### 1.3 Golden-ratio eigenvalue check at `N = 4` (`two_mul_cos_pi_div_five_eq_goldenRatio`)

Check (supplied by `GraphSpectra` §3.4, `SimpleGraph.largestEigenvalue_pathGraph_four`): verify `2 * Real.cos (Real.pi / 5) = Real.goldenRatio`.
*Suppliers:* `GraphSpectra` §3.4 (`SimpleGraph.largestEigenvalue_pathGraph_four`).

## Layer 2: Maximal group velocity, step time, and Mandelstam–Tamm identity

### 2.1 Lattice-spacing cancellation (`tau_step_cancels_lattice_spacing`)

Prove `a / maxCurrent t a N = tau_step t N` for `0 < a`.

### 2.2 Positivity of the step time (`tau_step_pos`)

Prove `0 < tau_step t N` for `t ≠ 0` and `2 ≤ N`.

### 2.3 Golden-ratio maximal group velocity at `N = 4` (`maxCurrent_four_eq`)

Prove `maxCurrent t a 4 = Real.goldenRatio * |a * t|`.

### 2.4 Mandelstam–Tamm energy-time identity (`hopping_energy_scale_eq_mandelstam_tamm`)

Define `MandelstamTammEnergyCost ħ τ = ħ / (2 * τ)` and `hoppingEnergyScale ħ t N = ħ * |t| * Real.cos (Real.pi / (N + 1))`, and prove `MandelstamTammEnergyCost ħ (tau_step t N) = hoppingEnergyScale ħ t N`.

## Layer 3: Dimensionless constant `C_N(d)`, positivity for `d ≥ 4`, and asymptotic limit

### 3.1 Saturation at `d = 2, 3`, mode-1 variance bridge, and closed form at `d = 4` (`CoherenceConstantSq_two`, `CoherenceConstantSq_three`, `CoherenceConstantSq_four_eq`, `CoherenceConstantSq_eq_variance`, `CoherenceConstantSq_eq_one_iff`)

Verify `CoherenceConstantSq 2 = 1`, `CoherenceConstantSq 3 = 1`, `CoherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5`, the mode-1 position-variance bridge `CoherenceConstantSq d = 4 * (d - 1) * Real.sin (theta d) ^ 2 / (Nreal d * Real.cos (theta d) ^ 2) * (variance (positionOp a d) (modeOneState d) / a ^ 2)` for `2 ≤ d` and `a ≠ 0` (using `((N² + 2) / 6) sin²θ - 1 = 2 sin²θ · Var_mode1(X / a)`), and the saturation characterization `CoherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3` for `2 ≤ d`.
*Check:* Direct closed-form evaluation of `CoherenceConstantSq` on the `d`-site open chain and mode-1 position variance.

### 3.2 Strict positivity at `d = 4` and monotonicity (`geometricGap_four_pos`, `CoherenceConstantSq_strictMonoOn`)

Prove `0 < geometricGap 4` (`CoherenceConstant 4 > 1`, corresponding to `C_N(4)² = (99 - 42√5) / 5 ≈ 1.01699 > 1`) and `StrictMonoOn CoherenceConstantSq {d | 3 ≤ d}` (strict monotonicity from `d = 3`, after saturation `1` at `d = 2, 3`). Combined with `tendsto_CoherenceConstant`, `1 < C² < π²/3 − 2` for every `d ≥ 4`.

### 3.3 Asymptotic limit and positive excess (`tendsto_CoherenceConstant`, `deltaInf_pos`)

Prove `Tendsto CoherenceConstant atTop (𝓝 CoherenceConstantInf)` (`C_N(d) → √(π² / 3 - 2)`) and `0 < deltaInf` (`√(π² / 3 - 2) - 1 > 0`).
*Check:* Direct asymptotic evaluation via `Real.sinc` (`Real.continuous_sinc`, `Real.pi_gt_three`).

## Layer 4: Transfer-matrix spectral gap prerequisite for correlation decay

### 4.1 Spectral-gap bounds on connected correlations (`connected_bounds`)

For a real symmetric transfer matrix `T : Matrix (Fin n) (Fin n) ℝ` (`hT : T.IsHermitian`) with leading index `i0` and all other eigenvalues in `[0, λ₁]`, prove `0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤ λ₁ ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2)`.

### 4.2 Exponential decay from a spectral gap (`connected_le_exp`)

With `0 < λ₁ < hT.eigenvalues i0`, prove `(x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) / hT.eigenvalues i0 ^ k ≤ Real.exp (-(Real.log (hT.eigenvalues i0 / λ₁) * k)) * (x ⬝ᵥ x)`.

## Scope and ownership

- This roadmap owns the Mathlib-based open-chain Hamiltonian, position observable, fundamental transport mode `modeOneState`, tight-binding group-velocity and step-time identities, closed-form dimensionless constant `C_N(d)` and its asymptotic limit, and the transfer-matrix spectral-gap correlation-decay prerequisite on the discrete lattice.
- The path-graph adjacency spectrum and largest eigenvalue sit in `GraphSpectra` (`TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum` and `LapSpectrum`, `adjSpectrum_pathGraph`, `largestEigenvalue_pathGraph`).
- Full operator-level velocity-band threshold (`threshold`), speed-limit (`maxCurrent`), and Mandelstam–Tamm current bounds on the open chain are formalized in `leanprover-community/physlib` under `PhyslibAlpha/CondensedMatter/TightBindingChain/` (`VelocityBand/Basic.lean` line 127, `Current/SpeedLimit.lean` line 58, `MaxCurrentState/MandelstamTamm.lean`).
- Consumers: `TauCeti#54296` (Layer 3), `TauCeti#54100` (Layer 4), `TauCetiRoadmap#4632` (`TightBindingAlphaModel`).

## References

- A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), DOI `10.1007/978-1-4614-1939-6`, §1.4.4 (*The path*).
- N. W. Ashcroft and N. D. Mermin, *Solid State Physics*, Holt, Rinehart and Winston (1976), Ch. 10 (Tight-binding method and band group velocity).
- L. Mandelstam and I. Tamm, *The uncertainty relation between energy and time in nonrelativistic quantum mechanics*, J. Phys. (USSR) 9 (1945), 249–254.
- `leanprover-community/physlib`: `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` (line 127), `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean` (line 58), `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean`.
