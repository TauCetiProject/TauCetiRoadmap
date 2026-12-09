# Roadmap: The dimensionless gap of the tight-binding discrete lattice alpha model

**Summary.** This roadmap plans the formalization of ten connected layers for finite open tight-binding chains on a discrete lattice: (1) the open-chain hopping Hamiltonian `H = -t · A(P_N)` and position observable `X` on `ℓ²(Fin N)`, its standing-wave sine eigenvectors, and the fundamental transport mode `modeOneState` (`pathSinVec N 1` normalized) whose position variance `variance X ψ` ties to the dimensionless ratio `C_N(d)` (connecting to `adjSpectrum_pathGraph` in `GraphSpectra` §2.6); (2) the maximal group velocity `maxCurrent = |a * t| * λ₁(P_N)`, lattice-spacing cancellation in `tauStep`, and the step-time energy-scale convention; (3) the closed-form dimensionless constant `C_N(d)` (`coherenceConstantSq 4 = (99 - 42√5) / 5 > 1`), its saturation iff `d ∈ {2, 3}`, strict monotonicity on `{d | 3 ≤ d}`, `1 < coherenceConstantSq d < π² / 3 - 2` for `d ≥ 4`, and its asymptotic limit `Tendsto coherenceConstant atTop (𝓝 √(π² / 3 - 2))`, and its identification with the Robertson ratio of discrete position `X` and transport `J = i (H X - X H)` in the fundamental mode on `ℂ^d`; (4) as a linear-algebra prerequisite for correlation decay on the discrete lattice, exponential decay of connected correlations for real symmetric transfer matrices whose leading eigenvalue `μ_{i₀}` is separated from `[0, λ₁]`; (5) the dimensionless spectral gap of the open chain `chainSpectralGap N = 2 cos(π/(N+1)) - 2 cos(2π/(N+1))` (in units of `|t|`, equal to `1` at `N = 4`), the dimensionless mass constant `massConstantSq d = coherenceConstantSq d - 1` (zero exactly at `d = 2, 3`, positive for `d ≥ 4`), the unified lattice gap `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d) > 0`, and the Mandelstam–Tamm / Cramér–Rao ratio `1 / C_N(d)²`, attained exactly at `d = 2, 3`; (6) the staggered mass `m S − t A_G` on a properly 2-coloured graph `G`, whose eigenvalues satisfy `|m| ≤ |E|`, with the open chain as an instance where equality is attained for odd `N`; (7) travel time on the lattice: crossing `n` sites at a speed `0 < v ≤ maxCurrent` takes at least `n` step times, with equality exactly at the speed limit; (8) the open cube `P_N □ P_N □ P_N`, its product sine eigenvectors, and the position–transport Robertson ratio `C_N(N)²` along each of its axes; (9) the parity sublattice of the open cube and the staggered cube, the second instance of the bound of (6); and (10) the Z₂ lattice gauge field on a finite plaquette complex: the area law `⟨W(∂S)⟩ = tanh(β)^|S| = exp(-σ_β |S|)` with dimensionless string tension `σ_β = -log tanh β > 0` when there are no 3-cells, the high-temperature expansion, the `2 × 2` transfer matrix whose eigenvalue log-ratio is `σ_β`, and the uniform area law on the open box from a minimal-area bound. Every object is a finite discrete lattice: no continuum limit and no statement on `ℝ⁴` or Minkowski space is made, and the gaps are spectral gaps of finite matrices.

## Conventions

- **Open path chain, observables, and state.** On `ℓ²(Fin N)` (`EuclideanSpace ℝ (Fin N)`), `SimpleGraph.pathGraph N` is Mathlib's `N`-vertex path graph, `openChainAdj N = (SimpleGraph.pathGraph N).adjMatrix ℝ`, `openHamiltonian t N = (-t) • openChainAdj N`, `pathSinVec N j x = Real.sin (Real.pi * j / (N + 1) * (x + 1))`, `positionOp a N` is the diagonal multiplication operator `a (i + 1)`, `expectation A ψ = ⟪ψ, A ψ⟫`, `variance A ψ = expectation (A ^ 2) ψ - (expectation A ψ) ^ 2`, and `modeOneState N` is the normalized fundamental transport mode `pathSinVec N 1`.
- **Tight-binding kinematics and velocity threshold.** For hopping `t : ℝ`, lattice spacing `a : ℝ`, and `N : ℕ` sites, `maxCurrent t a N = 2 * |a * t| * Real.cos (Real.pi / (N + 1))` (corresponding to `TightBindingChain.maxCurrent` in `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`), `tauStep t N = 1 / (2 * |t| * Real.cos (Real.pi / (N + 1)))`, and the band velocity threshold `TightBindingChain.threshold` is defined in `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean`.
- **Dimensionless constant `C_N(d)`.** `C_N(d)` is given in closed form via `theta d = Real.pi / ((d : ℝ) + 1)`, `coherenceConstantSq d = 2 * ((d : ℝ) - 1) / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) * (((((d : ℝ) + 1) ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)`, and `coherenceConstant d = Real.sqrt (coherenceConstantSq d)`, together with `coherenceConstantInf = Real.sqrt (Real.pi ^ 2 / 3 - 2)`, `geometricGap d = coherenceConstant d - 1`, and `deltaInf = coherenceConstantInf - 1`. For `2 ≤ d`, 3.5 identifies `C_N(d)²` with the energy–position uncertainty ratio of the maximal-current state `maxCurrentVec d`.
- **Lattice spectral gap, mass constant, and Mandelstam–Tamm ratio.** `mandelstamTammRatio d = 1 / coherenceConstantSq d`; `chainSpectralGap N = 2 * Real.cos (Real.pi / (N + 1)) - 2 * Real.cos (2 * Real.pi / (N + 1))`, `massConstantSq d = coherenceConstantSq d - 1`, and `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d)`.
- **Staggered mass.** `pathSublattice N = Matrix.diagonal (fun x => (-1) ^ (x : ℕ))` is the sublattice sign of the path, and `staggeredPathHamiltonian t m N = m • pathSublattice N - t • openChainAdj N` is the open chain with staggered (Kogut–Susskind) mass `m`; for a Yukawa coupling `y` to a scalar field with vacuum expectation value `v`, `m = y * v`.

## Layer 1: Open tight-binding chain, observables, and path-graph spectrum

### 1.1 Symmetry of the chain operators (`openChainAdj_isHermitian`, `openHamiltonian_isHermitian`, `positionOp_isHermitian`)

Prove that `openChainAdj N`, `openHamiltonian t N`, and `positionOp a N` are real symmetric (`IsHermitian`) on `ℓ²(Fin N)`, building on `SimpleGraph.pathGraph`.

### 1.2 Standing-wave eigenvectors (`openHamiltonian_mulVec_pathSinVec`)

Target: prove that `openHamiltonian t N *ᵥ pathSinVec N j = (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j`.
*Source:* A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), §1.4.4 (*The path*, p. 9, eigenvalues `2 cos(π j / (n + 1))`).

### 1.3 Golden-ratio eigenvalue at `N = 4` (`two_mul_cos_pi_div_five_eq_goldenRatio`)

Verify `2 * Real.cos (Real.pi / 5) = Real.goldenRatio` from Mathlib's `Real.cos_pi_div_five` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`).

## Layer 2: Maximal group velocity, step time, and step-time convention

*Needs:* Layer 1 (`two_mul_cos_pi_div_five_eq_goldenRatio` for `2.3`) and Mathlib (`Real.goldenRatio`).

### 2.1 Lattice-spacing cancellation (`tauStep_cancels_lattice_spacing`)

Prove `a / maxCurrent t a N = tauStep t N` for `0 < a`.

### 2.2 Positivity of the step time (`tauStep_pos`)

Prove `0 < tauStep t N` for `t ≠ 0` and `2 ≤ N`.

### 2.3 Golden-ratio maximal group velocity at `N = 4` (`maxCurrent_four_eq`)

Prove `maxCurrent t a 4 = Real.goldenRatio * |a * t|`.

### 2.4 Step-time convention (`hoppingEnergyScale_eq_stepTimeEnergyCost`)

Define `stepTimeEnergyCost ħ τ = ħ / (2 * τ)` and `hoppingEnergyScale ħ t N = ħ * |t| * Real.cos (Real.pi / (N + 1))`, and prove `stepTimeEnergyCost ħ (tauStep t N) = hoppingEnergyScale ħ t N`.

## Layer 3: Dimensionless constant `C_N(d)`, positivity for `d ≥ 4`, and asymptotic limit

*Needs:* Layer 1 (`positionOp`, `modeOneState`, `variance`; 1.3 for 3.5), Layer 2 (`maxCurrent` for 3.4 and 3.5; 2.3 for 3.5) and Mathlib (`Real.continuous_sinc`, `Real.pi_gt_three`).

### 3.1 Saturation at `d = 2, 3`, mode-1 variance bridge, and closed form at `d = 4` (`coherenceConstantSq_two`, `coherenceConstantSq_three`, `coherenceConstantSq_four_eq`, `coherenceConstantSq_eq_variance`, `coherenceConstantSq_eq_one_iff`)

Verify `coherenceConstantSq 2 = 1`, `coherenceConstantSq 3 = 1`, `coherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5`, the mode-1 position-variance bridge `coherenceConstantSq d = 4 * ((d : ℝ) - 1) * Real.sin (theta d) ^ 2 / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) * (variance (positionOp a d) (modeOneState d) / a ^ 2)` for `2 ≤ d` and `a ≠ 0` (where, for the maximal-current state `ψ_x = iˣ (modeOneState d)_x` and hopping `t ≠ 0`, the prefactor equals `Var_ψ H / (t * cos θ) ^ 2` and `Var_ψ X = Var_mode1 X`, so `C_N(d)² = Var_ψ H · Var_ψ X / (a * t * cos θ)²`, using `(((d + 1)² + 2) / 6) sin²θ - 1 = 2 sin²θ · Var_mode1(X / a)`), and the saturation characterization `coherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3` for `2 ≤ d`. (For `d = 0, 1`, the closed form takes junk values `2` and `0`.)
*Proof sketch:* Direct closed-form evaluation of `coherenceConstantSq` on the `d`-site open chain and mode-1 position variance.
*Source:* `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/UncertaintyRatio.lean`, `uncertaintyRatio_eq_one_iff`; `MaxCurrentState/LongChainLimit.lean`, `uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` for `N ≥ 2`).

### 3.2 Strict positivity at `d = 4`, monotonicity, and two-sided bounds (`geometricGap_four_pos`, `coherenceConstantSq_strictMonoOn`, `one_lt_coherenceConstantSq_lt`)

Prove `0 < geometricGap 4` (`coherenceConstant 4 > 1`, corresponding to `C_N(4)² = (99 - 42√5) / 5 ≈ 1.01703 > 1`), `StrictMonoOn coherenceConstantSq {d | 3 ≤ d}` (strict monotonicity from `d = 3`, after saturation `1` at `d = 2, 3`), and `1 < coherenceConstantSq d ∧ coherenceConstantSq d < Real.pi ^ 2 / 3 - 2` for every `4 ≤ d` (`one_lt_coherenceConstantSq_lt`).
*Source:* `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainMonotonicity.lean`, `uncertaintyRatioSqForm_strictMonoOn`, monotone for `d ≥ 4` there, and `uncertaintyRatio_lt_sqrt_pi_sq_div_three_sub_two`; `MaxCurrentState/UncertaintyRatio.lean`, `one_lt_uncertaintyRatio`). The step `d = 3 → 4` is by the values of 3.1.

### 3.3 Asymptotic limit and positive excess (`tendsto_coherenceConstant`, `deltaInf_pos`)

Prove `Tendsto coherenceConstant atTop (𝓝 coherenceConstantInf)` (`C_N(d) → √(π² / 3 - 2)`) and `0 < deltaInf` (`√(π² / 3 - 2) - 1 > 0`).
Here `atTop` means `d = N` finite and as large as one likes, never `d = ∞`: every chain is finite. `coherenceConstantInf` is not the constant of any chain, because by 3.2 `coherenceConstantSq d < π² / 3 - 2` strictly for every `4 ≤ d`. The chains approach the value but never reach it.
*Proof sketch:* Direct asymptotic evaluation via `Real.sinc` (`Real.continuous_sinc`, `Real.pi_gt_three`).
*Source:* `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean`, `tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`).

### 3.4 Discrete position and transport in Dirac form (`positionOpC_mul_currentOp_sub`, `robertson_position_current_modeOne`, `diracVariance_mul_diracVariance_modeOne`)

On `ℂ^d` let `x_d = X` be the position (`positionOpC a d`) and `p_d = J = i (H X − X H)` the transport, the velocity `dX/dt` (`currentOp t a d`). `J` is Hermitian with purely imaginary entries, so the Hilbert space must be complex. Write `|1⟩ = modeOneVec d` for the fundamental mode.

Prove:
- `[X, J] = −i a² H`;
- for `2 ≤ d`, the Robertson relation in Dirac form, `⟨1|(ΔX)²|1⟩ ⟨1|(ΔJ)²|1⟩ ≥ ¼ |⟨1|[X, J]|1⟩|² = (a · maxCurrent t a d / 2)²`, using `H|1⟩ = −t λ₁(P_d)|1⟩` and `maxCurrent = |a t| λ₁(P_d)`;
- for `2 ≤ d`, the ratio is the constant of 3.1–3.3: `⟨(ΔX)²⟩ ⟨(ΔJ)²⟩ = C_N(d)² · (a · maxCurrent / 2)²`.

With 3.1, for `a t ≠ 0` the Robertson bound is an equality exactly at `d = 2, 3` (at `a t = 0` both sides are `0` for every `d`). This gives `C_N(d)` its meaning as the Robertson ratio of discrete position and transport in the fundamental mode. The general inequality is `QuantumFoundations` §4.2.

*Checks.*
- `⟨1|J|1⟩ = 0`: a standing wave carries no current.
- At `a = 1.3`, `t = 0.7`, the computed ratio `⟨(ΔX)²⟩⟨(ΔJ)²⟩ / ¼|⟨[X, J]⟩|²` matches the closed form `coherenceConstantSq d` to `10⁻¹⁴` for every `d = 2, …, 12`: `1, 1, (99 − 42√5)/5 = 1.017029…, 28/27 = 1.037037…, …`.
- Sharpness: for `a t ≠ 0`, the bound is attained at `d = 2, 3` and strict for `d ≥ 4`.
- Exact values at `d = 4` in the fundamental mode of `ℂ⁴`, with `φ` the golden ratio of 1.3 (`√5 = 2φ − 1`, `φ² = φ + 1`):
  - `A(P_4)|1⟩ = φ|1⟩` and `⟨1|H|1⟩ = −φ t`;
  - `⟨1|X|1⟩ = 5a/2` and `⟨1|J|1⟩ = 0`;
  - `⟨1|[X, J]|1⟩ = i φ a² t`, so `¼|⟨1|[X, J]|1⟩|² = a⁴ t² φ² / 4 = (a · maxCurrent t a 4 / 2)²`;
  - `⟨(ΔX)²⟩ = a² (25 − 4√5)/20 = a² (29 − 8φ)/20` and `⟨(ΔJ)²⟩ = 3a² t² (5 − √5)/10 = 3a² t² (3 − φ)/5`;
  - the ratio is `(99 − 42√5)/5 = (141 − 84φ)/5 = coherenceConstantSq 4`, as in 3.1.
- Negative control: `H X − X H` is real antisymmetric, so `⟨ψ|(H X − X H)|ψ⟩ = 0` for every real `ψ`. Only the factor `i` in `J = i (H X − X H)` makes the transport Hermitian, which is why the node is stated on `ℂ^d`.
- Negative control: the bound needs `2 ≤ d`. At `d = 0` both variances are empty sums while `maxCurrent t a 0 = 2 |a t| cos π = −2 |a t|`, so at `a = t = 1` it reads `1 ≤ 0`. At `d = 1` it holds with both sides `0`.

*Source:* M. H. Al-Hashimi and U.-J. Wiese (2009), eq. (2.13) (`Δx Δv ≥ ½ |⟨∂²_p E⟩|`) and, for the lattice dispersion of eq. (3.10), eq. (3.11) (`Δx Δv ≥ (a²/2) |⟨E⟩|`): the position–velocity relation of `[X, J] = −i a² H` on the infinite lattice.

### 3.5 The velocity band of c (`abs_diracExpect_currentOp_maxCurrentVec`, `diracVariance_mul_diracVariance_maxCurrentVec`, `uncertaintyDefect_pos_of_mem_velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand`, `three_div_two_mul_abs_le_speedThreshold`)

On `ℂ^d`, write `u = H ψ − ⟨H⟩ ψ` and `w = X ψ − ⟨X⟩ ψ`. The uncertainty defect of energy and position in a unit vector `ψ` is the centered Gram defect `uncertaintyDefect t a d ψ = ‖u‖² ‖w‖² − |⟨u|w⟩|²`, which is `≥ 0` by Cauchy–Schwarz. It is zero exactly when the Robertson–Schrödinger relation of `H` and `X` is an equality.

The unit vectors with zero defect form a compact set. Among them, the largest speed `|⟨ψ|J|ψ⟩|` is the threshold `v*` (`speedThreshold t a d`). The velocity band of `c`, the lattice speed limit `maxCurrent t a d`, is `velocityBand t a d = (v*, c]`.

Write `maxCurrentVec d` for the maximal-current state `ψ_x = iˣ (modeOneVec d)_x`.

Prove:
- **The maximal-current state.** For `2 ≤ d`, `|⟨ψ|J|ψ⟩| = maxCurrent t a d` and `Var_ψ H · Var_ψ X = C_N(d)² · (a t cos θ_d)²` for `ψ = maxCurrentVec d`: this identifies `C_N(d)` with the energy–position uncertainty ratio of the maximal-current state. Also `|⟨u|w⟩| = |a t| cos θ_d`: the imaginary part of `⟨u|w⟩` is `∓⟨J⟩/2`, and its real part, the symmetrised covariance of `H` and `X`, vanishes in `ψ`. So the defect of `ψ` is `(C_N(d)² − 1)(a t cos θ_d)²`. The third and fourth bullets rest on it.
- **Entering the band forces a gap.** Every unit vector with `|⟨ψ|J|ψ⟩| ∈ velocityBand` has `0 < uncertaintyDefect`.
- **No band at `d = 2, 3`.** There the maximal-current state already has zero defect (by the first bullet and 3.1), so `velocityBand = ∅`: the speed limit is reached without a gap.
- **The band opens at `d = 4`.** For `t ≠ 0`, `a ≠ 0` and `4 ≤ d`, `maxCurrent ∈ velocityBand`, that is `v* < c` (by the first bullet and 3.2).
- **The golden-ratio window at `d = 4`.** `3/2 · |a t| ≤ v*`. With `c = φ |a t|` (1.3, 2.3), the band at `d = 4` lies in `(3/2 · |a t|, φ |a t|]`, of width at most `(φ − 3/2) |a t| ≈ 0.118 |a t|`.

The band is the dynamical form of the gap of 3.1 and 5.2: for `2 ≤ d` and `t, a ≠ 0`, it is empty exactly where `massConstantSq` vanishes (`d = 2, 3`) and non-empty from `d = 4` on.

*Checks.*
- A site vector `|n⟩` has zero defect, since its position is sharp, and carries no current, so the zero-defect set is non-empty and `0 ≤ v*`.
- Negative control: at `a = 0` the speed limit is `0`, so `maxCurrent ∉ velocityBand`. Both `t ≠ 0` and `a ≠ 0` are needed for the band to open.

*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` (`defectOf`, `minUncertainty`, `threshold`, `velocityBand`, `defectOf_pos_of_mem_velocityBand`, `velocityBand_eq_empty`) and `VelocityBand/Width.lean` (`threshold_lt_maxCurrent`, `maxCurrent_mem_velocityBand`, `three_div_two_mul_abs_le_threshold`).

## Layer 4: Transfer-matrix spectral gap prerequisite for correlation decay

*Needs:* Mathlib (`Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.eigenvectorBasis`, `Real.log`, `Real.exp`).
*Source:* Spectral theorem for real symmetric matrices (`Mathlib`, `Matrix.IsHermitian.spectral_theorem`).

### 4.1 Spectral-gap bounds on connected correlations (`connected_bounds`)

For a real symmetric transfer matrix `T : Matrix (Fin n) (Fin n) ℝ` (`hT : T.IsHermitian`) with leading index `i0` and all non-vacuum eigenvalues (eigenvalues `hT.eigenvalues j` for `j ≠ i0`) in `[0, λ₁]`, prove `0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤ λ₁ ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2)`, where the connected correlation is `x ⬝ᵥ ((T ^ k) *ᵥ x) - μ_{i₀}^k c_{i₀}^2` with `μ_{i₀} = hT.eigenvalues i0` and `c_{i₀} = ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖`.

### 4.2 Exponential decay from a spectral gap (`connected_le_exp`)

In the setting of 4.1 and with `0 < λ₁ < hT.eigenvalues i0` (every non-`i0` eigenvalue lying in `[0, λ₁]`), prove `(x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) / hT.eigenvalues i0 ^ k ≤ Real.exp (-(Real.log (hT.eigenvalues i0 / λ₁) * k)) * (x ⬝ᵥ x)`.

## Layer 5: Lattice spectral gap, dimensionless mass constant, and unified lattice gap

*Needs:* Layers 1 and 3 (`openHamiltonian_mulVec_pathSinVec`, `two_mul_cos_pi_div_five_eq_goldenRatio`, `coherenceConstantSq_four_eq`, and `1 < coherenceConstantSq d` for `4 ≤ d` from 3.2) and Mathlib (`Real.cos_lt_cos_of_nonneg_of_le_pi`, `Real.cos_pi_div_five`).

### 5.1 Spectral gap of the open chain (`chainSpectralGap_pos`, `chainSpectralGap_four`)

By 1.2, for `t > 0` the two lowest eigenvalues of `openHamiltonian t N` are `-2 t cos(π/(N+1))` and `-2 t cos(2π/(N+1))`, so their difference is `t * chainSpectralGap N`. Prove `0 < chainSpectralGap N` for `2 ≤ N`, and `chainSpectralGap 4 = 1` (from `2 cos(π/5) = φ` and `2 cos(2π/5) = φ - 1`).
*Source:* A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), §1.4.4 (*The path*, p. 9).

### 5.2 Dimensionless mass constant (`massConstantSq_two`, `massConstantSq_three`, `massConstantSq_four_eq`, `massConstantSq_pos`, `massConstantSq_eq_zero_iff`)

Prove `massConstantSq 2 = 0`, `massConstantSq 3 = 0`, `massConstantSq 4 = (94 - 42 * Real.sqrt 5) / 5`, `0 < massConstantSq d` for `4 ≤ d` (from `1 < coherenceConstantSq d`, 3.2), and, for `2 ≤ d`, `massConstantSq d = 0 ↔ d = 2 ∨ d = 3`.

*The two gaps.*
- **The first gap is dimensional.** At `d = 2, 3` the Robertson relation of 3.4 is saturated and `massConstantSq d = 0`. The gap opens in one step at `d = 4`, where the index of the path is the golden ratio, `λ₁(P_4) = φ` (1.3), and `massConstantSq 4 = (94 − 42√5)/5 = (136 − 84 φ)/5 ≈ 0.017`.
- **The second gap comes from the velocity, from `d = 4` to the limit.** By 3.4, `⟨(ΔX)²⟩⟨(ΔJ)²⟩ = coherenceConstantSq d · (a · maxCurrent t a d / 2)²`. From `d = 4` on, both factors grow:
  - the maximal velocity `maxCurrent = |a t| λ₁(P_d)` grows from `φ |a t|` towards `2 |a t|`;
  - the excess `massConstantSq d` grows strictly (3.2) towards `π² / 3 − 3 ≈ 0.290` (3.3).

  Here `d = N` is finite and as large as one likes. The limiting values are approached but never reached, because `massConstantSq d < π² / 3 - 3` strictly (3.2); there is no chain at `d = ∞`.

### 5.3 Unified lattice gap (`latticeUnifiedGap_pos`, `latticeUnifiedGap_four_four`)

For `2 ≤ N` and `4 ≤ d`, prove `0 < latticeUnifiedGap N d`; and prove `latticeUnifiedGap 4 4 = massConstantSq 4` and `0 < latticeUnifiedGap 4 4` (since `0 < massConstantSq 4 < 1 = chainSpectralGap 4`).

### 5.4 Mandelstam–Tamm / Cramér–Rao ratio (`mandelstamTammRatio_two`, `mandelstamTammRatio_three`, `mandelstamTammRatio_lt_one`, `one_sub_mandelstamTammRatio`)

With `mandelstamTammRatio d = 1 / coherenceConstantSq d`, the ratio `⟨J⟩² / (4 Var H · Var X)` of the maximal-current state, prove that it equals `1` at `d = 2, 3`, is `< 1` for `4 ≤ d`, and that `1 - mandelstamTammRatio d = massConstantSq d / coherenceConstantSq d` when `coherenceConstantSq d ≠ 0`.
*Source:* `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean`, `mandelstamTammRatio_maxCurrentState`; `Current/MandelstamTamm.lean`, `mandelstam_tamm`, `cramer_rao`).

## Layer 6: Staggered mass and the Dirac gap

*Needs:* `GraphSpectra` 1.1 (*Sign conjugation*, `signDiagonal_mul_lapMatrix_mul_signDiagonal`), 1.2 (at `j = (N + 1) / 2`, where `pathSinVec N j` is `1` at the vertex `0`), and Mathlib (`SimpleGraph.pathGraph_adj`, `SimpleGraph.transpose_adjMatrix`, `dotProduct_self_eq_zero`).

For a finite simple graph `G` with a proper colouring `c : G.Coloring Bool`, `coloringSign c = Matrix.diagonal (fun x => if c x then -1 else 1)` is the sign matrix of `GraphSpectra` 1.1. The bound is stated once, for every such `G`; the open chain (here) and the open cube (Layer 9) are its two instances, at their parity colourings.

### 6.1 Sign anticommutation (`coloringSign_mul_adjMatrix`, `pathSublattice_mul_self`, `pathSublattice_mul_adjMatrix`)

From `GraphSpectra` 1.1, `S L S = Q` with `S = coloringSign c`; since `S D S = D`, this is `S A_G S = −A_G`, that is `coloringSign c * G.adjMatrix ℝ = -(G.adjMatrix ℝ * coloringSign c)`. For the path, `pathSublattice N` is the sign matrix of the parity colouring, so `pathSublattice N * openChainAdj N = -(openChainAdj N * pathSublattice N)` is the instance; `pathSublattice N * pathSublattice N = 1` is a sanity check of the definitions.

### 6.2 Gap bound (`coloringSign_sub_adjMatrix_mulVec_dotProduct_self`, `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec`, `abs_le_abs_of_staggeredPathHamiltonian_mulVec`)

From 6.1 and `S² = 1`, `(m S − t A_G)² = m² + t² A_G²`, so `‖(m S − t A_G) v‖² = m² ‖v‖² + t² ‖A_G v‖²`. Hence every eigenvalue `E` of `m • coloringSign c - t • G.adjMatrix ℝ` satisfies `|m| ≤ |E|`: the open interval `(-|m|, |m|)` of width `2 |m|` carries no spectrum. The bound for `staggeredPathHamiltonian t m N` is the instance at the parity colouring of `P_N`.

### 6.3 The bound `|m| ≤ |E|` is attained for odd `N` (`exists_staggeredPathHamiltonian_mulVec_abs_eq`)

For odd `N`, `pathSinVec N ((N + 1) / 2)` has eigenvalue `2 cos (π / 2) = 0` under `openChainAdj N` and vanishes on the odd vertices, so it is fixed by `pathSublattice N` and is an eigenvector of `staggeredPathHamiltonian t m N` with eigenvalue `m`. Prove that some eigenvalue `E` has `|E| = |m|`. Only `m` is attained: `-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`, so the spectrum-free interval around `0` is wider than `2 |m|` (at `N = 3`, `t = m = 1` it is `(-√3, 1)`).
*Source:* J. Kogut and L. Susskind, *Hamiltonian formulation of Wilson's lattice gauge theories*, Phys. Rev. D 11 (1975), 395–408, cited for the staggered mass term only; the statement for the open chain with odd `N` is the computation of 6.1–6.2 above (a check, no external locator).

## Layer 7: Travel time on the lattice: the step bound

*Needs:* Layer 2 (`maxCurrent`, `tauStep`, 2.1).

Layer 7 is the arithmetic consequence of 2.1 applied to `|a|`: for `a ≠ 0`, `tauStep t N = |a| / maxCurrent t a N`; the travel time `n * |a| / v` over `n` sites at a speed `0 < v ≤ maxCurrent t a N` is at least `n` step times, and the lattice spacing `a` drops out. That `maxCurrent t a N` is the speed limit of the chain, `|⟨J⟩| ≤ maxCurrent` in every state, is proved in physlib (`Current/SpeedLimit.lean`, `TightBindingChain.abs_expectation_current_le`; see the Conventions). No time evolution is stated here, and no light cone of Minkowski space; the many-body Lieb–Robinson bound is not stated in this roadmap.

### 7.1 The step bound (`natCast_mul_tauStep_le`)

For `0 < v ≤ maxCurrent t a N`, prove `n * tauStep t N ≤ n * |a| / v`: crossing `n` sites at speed `v` takes at least `n` step times.

### 7.2 Saturation at the speed limit (`natCast_mul_tauStep_eq_iff`)

For `1 ≤ n` and `0 < v ≤ maxCurrent t a N`, prove `n * tauStep t N = n * |a| / v ↔ v = maxCurrent t a N`.
*Source:* the computation of 2.1 (a check, no external source). For the many-body bound see Lieb–Robinson (1972).

## Layer 8: The open cube as a Cartesian product of paths

*Needs:* 1.2, 3.4 (the operators `positionOpC`, `currentOp`, `modeOneVec` and the ratio, for 8.3) and Mathlib (`SimpleGraph.boxProd`, `SimpleGraph.boxProd_adj`).

`openCubeGraph N = (P_N □ P_N) □ P_N` on `(Fin N × Fin N) × Fin N`, `openCubeAdj N` is its real adjacency matrix, and `cubeSinVec N i j k x = pathSinVec N i x₁ · pathSinVec N j x₂ · pathSinVec N k x₃`.

### 8.1 Product eigenvectors (`openCubeAdj_mulVec_cubeSinVec`)

Prove `openCubeAdj N *ᵥ cubeSinVec N i j k = (2 cos (π i / (N + 1)) + 2 cos (π j / (N + 1)) + 2 cos (π k / (N + 1))) • cubeSinVec N i j k`, from `A_{Γ □ Δ} = A_Γ ⊗ I + I ⊗ A_Δ` and 1.2.
*Source:* Brouwer–Haemers (2012), §1.4.6 (*Cartesian products*, p. 10), for the adjacency matrix of a Cartesian product and for its eigenvectors: products of one eigenvector from each factor, the eigenvalues adding.

### 8.2 The fundamental mode of the cube at `N = 4` (`openCubeAdj_four_mulVec_cubeSinVec_one`)

Prove `openCubeAdj 4 *ᵥ cubeSinVec 4 1 1 1 = (3 φ) • cubeSinVec 4 1 1 1` (sanity check of the definitions, from 8.1 and 1.3).

### 8.3 Position and transport along the axes of the cube (`alongX_mul_alongY_comm`, `diracVariance_alongX_modeOne`)

On `ℂ^(N³)`, put each chain operator on one axis: `alongX A = (A ⊗ 1) ⊗ 1`, and likewise `alongY` and `alongZ`. The cube's fundamental mode `cubeModeOneVec N` is the product of the three chain modes. Prove:
- operators on different axes commute, so `x_d` and `p_d` of two different axes have no uncertainty relation (`alongX_mul_alongY_comm`, a sanity check of the definitions);
- along each axis, the cube's fundamental mode has the Robertson ratio `C_N(N)²` of 3.4.

*Check:* at `N = 4` (Hilbert dimension `64`), `[alongX X, alongY J] = 0` and the ratio along `x` is `1.017029…`, the same as on the chain.

## Layer 9: Crystal sublattices of the open cube and the staggered cube

*Needs:* Layer 8 and 6.1–6.2.

`cubeSublattice N = Matrix.diagonal (fun x => (-1) ^ (x₁ + x₂ + x₃))` splits the cube into its even and odd sites, and `staggeredCubeHamiltonian t m N = m • cubeSublattice N - t • openCubeAdj N`.

### 9.1 Parity anticommutation (`cubeSublattice_mul_self`, `cubeSublattice_mul_openCubeAdj`)

`cubeSublattice N` is the sign matrix of the parity colouring of the cube: every edge of the cube changes one coordinate by `1`, so it changes the parity of `x₁ + x₂ + x₃`. Then `cubeSublattice N * openCubeAdj N = -(openCubeAdj N * cubeSublattice N)` is the instance of 6.1, and `cubeSublattice N * cubeSublattice N = 1` is a sanity check of the definitions.
*Source:* Brouwer–Haemers (2012), §1.3.6 (*Bipartite graphs*): the spectrum of a bipartite graph is symmetric with respect to `0`; Proposition 3.4.1 gives the converse.

### 9.2 Bound for the staggered cube (`abs_le_abs_of_staggeredCubeHamiltonian_mulVec`)

Every eigenvalue `E` of `staggeredCubeHamiltonian t m N` satisfies `|m| ≤ |E|`: the instance of 6.2 at the parity colouring of the cube.

## Layer 10: The Z₂ lattice gauge field on a finite plaquette complex

*Needs:* nothing from Layers 1–9 except the transfer-matrix picture of Layer 4.

*Source:* Wegner (1971) introduces the Z₂ lattice gauge model and Osterwalder–Seiler (1978) the area law at strong coupling; both are cited for the model only, without a locator. The statements of 10.1–10.4 are finite computations stated here.

A finite plaquette complex is a pair of finite types `P` (plaquettes) and `L` (links) with an incidence `inc : P → L → ZMod 2`. A gauge configuration is `σ : L → ZMod 2`. Its plaquette variable is `plaqVar inc σ p = ∑ l, inc p l * σ l`. The Wilson weight is `z2Weight inc β σ = ∏ p, exp (β · (-1) ^ plaqVar inc σ p)`, with partition function `z2Partition inc β = ∑ σ, z2Weight inc β σ`. The boundary of a set of plaquettes `S` is `plaqBoundary inc S l = ∑ p ∈ S, inc p l`. The Wilson loop of `∂S` has expectation `⟨W(∂S)⟩_β = wilsonExpect inc β S`, and `stringTension β = -log (tanh β)`. Every object is a finite sum over a finite configuration space: no continuum limit is taken, and `stringTension β` is a dimensionless constant of the lattice.

### 10.1 Area law with no 3-cells (`wilsonExpect_eq_tanh_pow`, `wilsonExpect_eq_exp`, `stringTension_pos`)

If `σ ↦ plaqVar inc σ` is surjective, the plaquette variables are independent and uniform. Prove `⟨W(∂S)⟩_β = tanh(β) ^ |S|`. For `β > 0`, prove `0 < stringTension β` and the area law `⟨W(∂S)⟩_β = exp (-stringTension β · |S|)`.

*Checks.*
- Two plaquettes of a planar `2 × 1` rectangle (7 links, `plaqVar` surjective): `⟨W(∂S)⟩_β = tanh β` for one plaquette and `tanh(β)²` for both.
- Negative control: on the six faces of a single cube, the sum of the six plaquette variables is identically `0` (each link lies in two faces), so `plaqVar` is not surjective. For `S` the six faces, `∂S = 0`, so `⟨W(∂S)⟩_β = 1 ≠ tanh(β)⁶`. Surjectivity is needed.

### 10.2 High-temperature expansion (`wilsonExpect_eq_highTempSum`)

With `highTempSum inc t c = ∑_{γ ⊆ P, ∂γ = c} t ^ |γ|`, prove `⟨W(∂S)⟩_β = highTempSum inc (tanh β) (∂S) / highTempSum inc (tanh β) 0` for every finite complex, with or without 3-cells. Under the surjectivity of 10.1, the only `γ` with `∂γ = 0` is `∅`, and this recovers 10.1.

### 10.3 The transfer matrix in Dirac form (`z2Transfer_mulVec_plus`, `z2Transfer_mulVec_minus`, `z2Transfer_correlation`, `log_cosh_div_sinh_eq_stringTension`, `z2Transfer_posSemidef`)

On `ℓ²(ℤ/2)` let `T_β = !![e^β, e^{-β}; e^{-β}, e^β]`, `|+⟩ = (1, 1)` and `|−⟩ = (1, −1)`. Prove:
- `T_β |+⟩ = 2 cosh β |+⟩` and `T_β |−⟩ = 2 sinh β |−⟩`;
- `⟨−|T_βⁿ|−⟩ / ⟨+|T_βⁿ|+⟩ = tanh(β)ⁿ`;
- for `β > 0`, `log (2 cosh β / 2 sinh β) = stringTension β`, so the spectral gap of the transfer matrix, measured as a log-ratio, is the string tension of 10.1;
- for `β ≥ 0`, `T_β` is positive semidefinite.

This is the Layer 4 situation with leading eigenvalue `2 cosh β` separated from `2 sinh β`.

*Check:* at `n = 1`, `⟨−|T_β|−⟩ / ⟨+|T_β|+⟩ = 2 sinh β / 2 cosh β = tanh β`.

### 10.4 Minimal area and the uniform area law (`wilsonExpect_le_of_minArea`)

Let `PlaqAdj inc p q` say that `p ≠ q` share a link, and `IsSeed inc c p` that `p` touches a link of `c`. Suppose every plaquette has at most `Δ` neighbours, `0 ≤ β`, `tanh β ≤ t'`, `0 < t'`, `0 ≤ a` and `t' (1 + a) ^ Δ ≤ a`. Suppose also that every `γ` with `∂γ = ∂S` has `m ≤ |γ|`. Prove `⟨W(∂S)⟩_β ≤ (tanh β / t') ^ m · (1 + a) ^ #{seeds of ∂S}`.

The route is a polymer bound: the plaquettes of a `γ` attached to the seeds of `∂S` dominate the numerator of 10.2. It is followed by a tree bound on the rooted sums, `∑_{γ rooted at T} t ^ |γ| ≤ (1 + a) ^ |T|`.

On the open box `[0, A] × [0, B] × [0, C]`, prove:
- every plaquette has at most `12` neighbours;
- every `S` with the boundary of the flat `R × T` rectangle has `R T ≤ |S|`, by projecting chains to the plane, where `ZMod 2` 2-chains have no cycles.

Hence the rectangular Wilson loop obeys `⟨W⟩_β ≤ (tanh β / t') ^ (R T) · (1 + a) ^ #{seeds}`, uniformly in the volume `A B C`. These three open-box statements are README targets only: `Suggested.lean` does not define the plaquette complex of the open box and states only the abstract bound `wilsonExpect_le_of_minArea`.

## Closing the model

The *alpha model* of the title is the downstream roadmap `TightBindingAlphaModel`; this roadmap supplies its dimensionless gap.

The model is closed by `TightBindingAlphaModel`, which consumes this roadmap and `HorizonThermodynamicsAndUnruh`; their objects are owned there and are not restated here.

- **Horizon bits and boundary entropy:** `HorizonThermodynamicsAndUnruh`, Layers 2–3 (`bitArea`, `areaEntropy`, `horizonBitEnergy`, the chain to `k_B T log 2`).
- **Quantum information (bit gate):** `TightBindingAlphaModel` 1.1–1.2 (`bitsAvailable`, opened exactly from `d = 4`, where `massConstantSq` of 5.2 becomes positive) and `HorizonThermodynamicsAndUnruh` 3.1.
- **Tight-binding alpha model:** `TightBindingAlphaModel`, the downstream consumer of Layers 3 and 5.
- **Dark ring:** `TightBindingAlphaModel`, Layer 3 (`softCoupling`, `darkRingTransfer`).

## Scope and ownership

- This roadmap owns the Mathlib-based open-chain Hamiltonian, position observable, fundamental transport mode `modeOneState`, tight-binding group-velocity and step-time identities, closed-form dimensionless constant `C_N(d)` and its asymptotic limit, the transfer-matrix spectral-gap correlation-decay prerequisite on the discrete lattice, the Layer 5 objects `chainSpectralGap`, `massConstantSq`, `latticeUnifiedGap` and `mandelstamTammRatio`, the Layer 6 staggered mass (`coloringSign`, `pathSublattice`, `staggeredPathHamiltonian`), the 3.4 Dirac-form observables (`diracExpect`, `diracVariance`, `positionOpC`, `openHamiltonianC`, `currentOp`, `modeOneVec`), the 3.5 maximal-current state `maxCurrentVec` and velocity band (`diracFluc`, `uncertaintyDefect`, `minUncertainty`, `speedThreshold`, `velocityBand`), the Layer 8 open cube (`openCubeGraph`, `openCubeAdj`, `cubeSinVec`, and the 8.3 axis embeddings `alongX`, `alongY`, `alongZ` with `cubeModeOneVec`) and the Layer 9 staggered cube (`cubeSublattice`, `staggeredCubeHamiltonian`).
- 1.2 is the multiple by `-t` of the sine-eigenvector equation for the adjacency matrix of the path; `GraphSpectra` 2.6 plans those sine eigenvectors in its route to `adjSpectrum_pathGraph`.
- Full operator-level velocity-band threshold (`TightBindingChain.threshold`), speed-limit (`TightBindingChain.maxCurrent`), Mandelstam–Tamm current bounds, and the prior formalization of `C_N(d)` are in `leanprover-community/physlib` under `PhyslibAlpha/CondensedMatter/TightBindingChain/`:
  - `VelocityBand/Basic.lean` (`TightBindingChain.threshold`)
  - `Current/SpeedLimit.lean` (`TightBindingChain.maxCurrent`)
  - `MaxCurrentState/MandelstamTamm.lean`
  - `MaxCurrentState/UncertaintyRatio.lean` (`uncertaintyRatio_eq_one_iff`)
  - `MaxCurrentState/LongChainMonotonicity.lean` (`uncertaintyRatioSqForm_strictMonoOn`)
  - `MaxCurrentState/LongChainLimit.lean` (`uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` for `N ≥ 2`, the prior formalization of the identification stated here in 3.5; `tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`)
- This roadmap also owns the Layer 10 Z₂ objects (`z2Sign`, `plaqVar`, `plaqBoundary`, `z2Weight`, `z2Partition`, `wilsonExpect`, `stringTension`, `highTempSum`, `PlaqAdj`, `IsSeed`, `z2Transfer`). They are finite sums over finite configuration spaces; no continuum gauge theory is formalized.
- *Consumers:* `TightBindingAlphaModel` 1.1 (its `CM` is `massConstantSq` of 5.2).

## References

- M. H. Al-Hashimi and U.-J. Wiese, *Minimal position-velocity uncertainty wave packets in relativistic and non-relativistic quantum mechanics*, Ann. Phys. 324 (2009), no. 12, 2599–2621, DOI `10.1016/j.aop.2009.09.001`, eqs. (2.13), (3.10), (3.11) (the position–velocity relation on the lattice, 3.4).
- J. Kogut and L. Susskind, *Hamiltonian formulation of Wilson's lattice gauge theories*, Phys. Rev. D 11 (1975), 395–408, DOI `10.1103/PhysRevD.11.395`.
- F. J. Wegner, *Duality in generalized Ising models and phase transitions without local order parameters*, J. Math. Phys. 12 (1971), no. 10, 2259–2272, DOI `10.1063/1.1665530` (the Z₂ lattice gauge model of Layer 10).
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), no. 2, 440–471, DOI `10.1016/0003-4916(78)90039-8` (the area law at strong coupling, Layer 10).
- A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), DOI `10.1007/978-1-4614-1939-6`, §1.3.6 (*Bipartite graphs*), §1.4.4 (*The path*, p. 9), §1.4.6 (*Cartesian products*, p. 10), Proposition 3.4.1.
- E. H. Lieb and D. W. Robinson, *The finite group velocity of quantum spin systems*, Commun. Math. Phys. 28 (1972), no. 3, 251–257, DOI `10.1007/BF01645779`.
- `leanprover-community/physlib` (prior formalization):
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` (`TightBindingChain.threshold`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean` (`TightBindingChain.maxCurrent`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean`
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/UncertaintyRatio.lean` (`uncertaintyRatio_eq_one_iff`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainMonotonicity.lean` (`uncertaintyRatioSqForm_strictMonoOn`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean` (`tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`)
