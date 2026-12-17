# Roadmap: Open lattice operators (dimensional gap, curvature limits, attenuated rank-one matrices, and the Dirac form of the open chain)

**Summary.** This roadmap collects the finite-lattice operator statements built on the adjacency matrix `A(P_d)` of the path graph and its open Hamiltonian `-t · A(P_d)`, over `Mathlib` and `TauCeti` alone. (1) The dimensional gap `CM d = coherenceConstantSq d - 1` (the supplier's `massConstantSq`, `TightBindingCoherenceConstant` §2.2), which vanishes at `d = 2, 3` and is positive for every `d ≥ 4`. (2) The large-diameter limits of the sphere `2 / n → 0`, `4 / n² → 0` and `n sin(a / n) → a`. (3) The attenuation `attenuation κ = 1 / (1 + κ)` and the attenuated rank-one matrix `attenuatedRankOne κ v = attenuation κ • v vᵀ`, positive semidefinite for `0 ≤ κ`. (4) The uniform floor `(94 - 42√5) / 5 ≤ CM d < π² / 3 - 3` for every `d ≥ 4`, the positive minimum `minLatticeGap N d β = min (chainSpectralGap N) (min (CM d) (stringTension β)) > 0`, and one statement joining these with the staggered-mass bound and the step bound of the open chain. (5) The Dirac form of the open chain on `ℂ^d`, which identifies `C_N(d)²` with the Robertson ratio of position and transport in the fundamental mode and with the energy–position uncertainty ratio of the maximal-current state, gives the velocity band that opens exactly from `d = 4`, and carries the ratio to each axis of the open cube.

**Motivation (not part of the formalisation).** These objects arise in a tight-binding model of a lattice with a speed limit. The statements below do not use physical constants, and the physical reading is not claimed here; the pieces of that model that need `G`, `ħ`, `c`, horizons or a cosmological constant are outside this roadmap.

## Conventions

- **Dimensional gap.** `Nreal d = (d : ℝ) + 1` is a local abbreviation; with it, `theta d = Real.pi / Nreal d` and `coherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)` are the supplier's definitions (`TightBindingCoherenceConstant`, Conventions, where `(d : ℝ) + 1` is written in full), and `CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d` (same roadmap, Conventions and §2.2).
- **Curvature.** `sphereNormalCurvature n = 2 / n` (principal / normal curvature of a 2-sphere of diameter `n`), `sphereGaussianCurvature n = 4 / n²` and `sphereChordStep n a = n * Real.sin (a / n)`.
- **The chain on `ℂ^d`.** `openChainAdj`, `positionOp`, `expectation`, `variance`, `modeOneState` and `maxCurrent` are the definitions of `OpenTightBindingChain` (Conventions). On `ℂ^d`, `diracExpect A ψ = star ψ ⬝ᵥ (A *ᵥ ψ)`, `diracVariance A ψ = (diracExpect (A * A) ψ).re - (diracExpect A ψ).re ^ 2`, `positionOpC a d` and `openHamiltonianC t d` are the complexifications of `positionOp a d` and `-t • openChainAdj d`, `currentOp t a d = Complex.I • (H X - X H)` with `H = openHamiltonianC t d` and `X = positionOpC a d`, `modeOneVec d` is `modeOneState d` as a vector of `ℂ^d`, and `maxCurrentVec d x = Complex.I ^ x * modeOneVec d x`. On the cube `ℂ^(N³)`, `alongX A = (A ⊗ₖ 1) ⊗ₖ 1`, `alongY A = (1 ⊗ₖ A) ⊗ₖ 1`, `alongZ A = (1 ⊗ₖ 1) ⊗ₖ A`, and `cubeModeOneVec N` is the product of the three chain modes.
- **Attenuation and attenuated rank-one matrix.** `attenuation κ = 1 / (1 + κ)` and, on an index type `ι` and for `v : ι → ℝ`, `attenuatedRankOne κ v = attenuation κ • Matrix.vecMulVec v v`: the attenuated rank-one matrix of the vector `v` (rank at most one; for `0 ≤ κ`, exactly one when `v ≠ 0`, while at `κ = -1` the junk value `attenuation (-1) = 0` makes it the zero matrix). It is not the transfer matrix `(ψ (n + 1), ψ n) ↦ (ψ (n + 2), ψ (n + 1))` of a one-dimensional recursion, which is invertible; for `v ≠ 0` and at least two indices it is singular.

## Layer 1: The dimensional gap (`CM`)

### 1.1 Saturation and opening of the dimensional gap (`CM`)

`CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d`. By `TightBindingCoherenceConstant` §2.2 (`massConstantSq_two`, `massConstantSq_three`, and `massConstantSq_pos`), `CM 2 = 0`, `CM 3 = 0`, and `0 < CM d` for all `d ≥ 4`. `CM` is the dimensional gap (saturation at `d = 2, 3`, opening at `d = 4`); its dynamical form is the velocity band of `c` (§5.3), which, for `2 ≤ d` and `t, a ≠ 0`, is empty exactly at `d = 2, 3` and non-empty for `d ≥ 4`, where every state moving in the band has positive uncertainty defect. So, for `2 ≤ d` and `t, a ≠ 0`, the condition `0 < CM d` is also the condition under which transport in the velocity band cannot reach the Robertson bound (at `a = 0` the band is empty for every `d`: the speed limit is `0`).
*Needs:* `TightBindingCoherenceConstant` §2.2.

## Layer 2: Large-diameter curvature limits

### 2.1 Sphere-diameter curvature limits (`tendsto_sphereNormalCurvature`, `tendsto_sphereGaussianCurvature`, `tendsto_sphereChordStep`)

Sanity checks on the large-diameter spherical geometry definitions: prove `Tendsto sphereNormalCurvature atTop (𝓝 0)`, `Tendsto sphereGaussianCurvature atTop (𝓝 0)`, and `Tendsto (fun n => sphereChordStep n a) atTop (𝓝 a)`.
*Source:* Elementary differential/Euclidean geometry over `Mathlib` (`tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`).
*Needs:* Mathlib `tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`.

## Layer 3: Attenuation and attenuated rank-one matrices

### 3.1 Attenuation bounds (`attenuation_bounds`)

Sanity check: for `0 ≤ κ`, prove `0 < attenuation κ ∧ attenuation κ ≤ 1`.
*Source:* Elementary real analysis over `Mathlib`.
*Needs:* Mathlib `one_div_pos`, `div_le_one`.

### 3.2 Positive semidefiniteness of the attenuated rank-one matrix (`posSemidef_attenuatedRankOne`)

For `0 ≤ κ`, an index type `ι` and `v : ι → ℝ`, prove `(attenuatedRankOne κ v).PosSemidef` (sanity check). For finite `ι` this is `Matrix.posSemidef_vecMulVec_self_star` (stated under `[Finite n]` at the pin) and `Matrix.PosSemidef.smul`; for a general `ι`, `Matrix.PosSemidef` quantifies over finitely supported `x`, and the quadratic form is `attenuation κ * (∑ i, x i * v i) ^ 2 ≥ 0`.
*Needs:* Layer 3.1 (`0 < attenuation κ` for `0 ≤ κ`).
*Source:* Proved directly over `Mathlib` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`).

## Layer 4: Gap bounds and the closing statement on the finite lattice

Every object of this layer is a finite matrix or a real number attached to a finite chain of `N` sites, a finite Hilbert space `ℂ^d`, or a finite plaquette complex. No continuum limit is taken and no statement on `ℝ⁴` or Minkowski space is made; `N → ∞` means `N` finite and as large as one likes.

### 4.1 Uniform floor of the dimensional gap (`CM_mem_Ico`)

For `4 ≤ d`, prove `(94 - 42 * Real.sqrt 5) / 5 ≤ CM d ∧ CM d < Real.pi ^ 2 / 3 - 3`. The dimensional gap is algebraic and dimensionless: it vanishes at `d = 2, 3` (1.1), opens at `d = 4` with the value `CM 4 = (94 - 42√5) / 5 ≈ 0.017`, and for every larger `d` it stays at least `CM 4` and below `π² / 3 - 3 ≈ 0.290`, the value approached but never reached as `d` grows.
*Needs:* `TightBindingCoherenceConstant` §1.2, §2.2.
*Proof sketch:* `CM 4 ≤ CM d` by strict monotonicity on `{d | 3 ≤ d}`; the upper bound is `coherenceConstantSq d < π² / 3 - 2` minus `1`.

### 4.2 The total lattice gap (`minLatticeGap_pos`)

Define `minLatticeGap N d β = min (chainSpectralGap N) (min (CM d) (stringTension β))`: the spectral gap of the open chain (in units of `|t|`), the dimensional gap, and the string tension of the Z₂ lattice gauge field, which is the log-ratio of the two eigenvalues of its transfer matrix. By associativity of `min` it is the supplier's `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d)` (`TightBindingCoherenceConstant` §2.3), together with the string tension: `minLatticeGap N d β = min (latticeUnifiedGap N d) (stringTension β)`. For `2 ≤ N`, `4 ≤ d` and `0 < β`, prove `0 < minLatticeGap N d β`.
Only the dimensional component has a floor uniform in `N` (4.1); `chainSpectralGap N` tends to `0` as `N` grows.
*Needs:* `TightBindingCoherenceConstant` §§2.1–2.3; `LatticeTransferMatrixZ2Gauge` §2.1, §2.3.

### 4.3 The closing statement (`openLatticeGaps_closing`)

For `2 ≤ N`, `4 ≤ d`, `0 < β`, `0 < t`, `a ≠ 0`, `0 < v ≤ maxCurrent t a N`, `0 ≤ κ`, `m : ℝ` and `n : ℕ`, prove the conjunction of:
- the dimensional gap: `0 < CM d`;
- the curvature limits: `sphereNormalCurvature → 0` and `sphereChordStep n a → a`;
- the total gap: `0 < minLatticeGap N d β`;
- the staggered (Kogut–Susskind) mass `m`, an arbitrary real (the Yukawa mass of `StaggeredMassBipartiteLattices` Layer 1): every eigenvalue `E` of `staggeredPathHamiltonian t m N` has `|m| ≤ |E|`;
- the step bound (the lattice speed limit, of Lieb–Robinson type): `n * tauStep t N ≤ n * |a| / v`;
- the attenuation bounds: `0 < attenuation κ ∧ attenuation κ ≤ 1`.

Each conjunct is a result of a supplier node or of Layers 1–3 and 4.2, and no conjunct is proved again here.
*Needs:* §§1.1, 2.1, 3.1, 4.2; `StaggeredMassBipartiteLattices` §1.2; `OpenTightBindingChain` §3.1.
*Source:* Combination proposed in this roadmap; every conjunct is cited above.

## Layer 5: The Dirac form of the open chain and the ratio `C_N(d)²`

This layer joins the open chain of `OpenTightBindingChain` with the closed form of `TightBindingCoherenceConstant`: it proves that `C_N(d)²` is an uncertainty ratio of the chain. The Hilbert space is `ℂ^d`, because the transport `J = i (H X − X H)` has purely imaginary entries.

### 5.1 The mode-1 variance bridge (`coherenceConstantSq_eq_variance`)

For `2 ≤ d` and `a ≠ 0`, prove `coherenceConstantSq d = 4 * ((d : ℝ) - 1) * Real.sin (theta d) ^ 2 / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) * (variance (positionOp a d) (modeOneState d) / a ^ 2)`, using `(((d + 1)² + 2) / 6) sin²θ − 1 = 2 sin²θ · Var_mode1(X / a)`. For the maximal-current state `ψ_x = iˣ (modeOneState d)_x` and hopping `t ≠ 0`, the prefactor is `Var_ψ H / (t cos θ)²` and `Var_ψ X = Var_mode1 X`, so `C_N(d)² = Var_ψ H · Var_ψ X / (a t cos θ)²`.
*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean` (`uncertaintyRatio_sq_eq_uncertaintyRatioSqForm` for `N ≥ 2`).

*Needs:* `OpenTightBindingChain` Layer 1; `TightBindingCoherenceConstant` §1.1.

### 5.2 Discrete position and transport in Dirac form (`positionOpC_mul_currentOp_sub`, `robertson_position_current_modeOne`, `diracVariance_mul_diracVariance_modeOne`)

On `ℂ^d` let `x_d = X` be the position (`positionOpC a d`) and `p_d = J = i (H X − X H)` the transport, the velocity `dX/dt` (`currentOp t a d`). `J` is Hermitian with purely imaginary entries, so the Hilbert space must be complex. Write `|1⟩ = modeOneVec d` for the fundamental mode.

Prove:
- `[X, J] = −i a² H`;
- for `2 ≤ d`, the Robertson relation in Dirac form, `⟨1|(ΔX)²|1⟩ ⟨1|(ΔJ)²|1⟩ ≥ ¼ |⟨1|[X, J]|1⟩|² = (a · maxCurrent t a d / 2)²`, using `H|1⟩ = −t λ₁(P_d)|1⟩` and `maxCurrent = |a t| λ₁(P_d)`;
- for `2 ≤ d`, the ratio is the constant of `TightBindingCoherenceConstant` Layer 1: `⟨(ΔX)²⟩ ⟨(ΔJ)²⟩ = C_N(d)² · (a · maxCurrent / 2)²`.

With `TightBindingCoherenceConstant` §1.1, for `a t ≠ 0` the Robertson bound is an equality exactly at `d = 2, 3` (at `a t = 0` both sides are `0` for every `d`). This gives `C_N(d)` its meaning as the Robertson ratio of discrete position and transport in the fundamental mode. The general inequality is `QuantumFoundations` §4.2.

*Checks.*
- `⟨1|J|1⟩ = 0`: a standing wave carries no current.
- At `a = 1.3`, `t = 0.7`, the computed ratio `⟨(ΔX)²⟩⟨(ΔJ)²⟩ / ¼|⟨[X, J]⟩|²` matches the closed form `coherenceConstantSq d` to `10⁻¹⁴` for every `d = 2, …, 12`: `1, 1, (99 − 42√5)/5 = 1.017029…, 28/27 = 1.037037…, …`.
- Sharpness: for `a t ≠ 0`, the bound is attained at `d = 2, 3` and strict for `d ≥ 4`.
- Exact values at `d = 4` in the fundamental mode of `ℂ⁴`, with `φ` the golden ratio (`OpenTightBindingChain` §1.3) (`√5 = 2φ − 1`, `φ² = φ + 1`):
  - `A(P_4)|1⟩ = φ|1⟩` and `⟨1|H|1⟩ = −φ t`;
  - `⟨1|X|1⟩ = 5a/2` and `⟨1|J|1⟩ = 0`;
  - `⟨1|[X, J]|1⟩ = i φ a² t`, so `¼|⟨1|[X, J]|1⟩|² = a⁴ t² φ² / 4 = (a · maxCurrent t a 4 / 2)²`;
  - `⟨(ΔX)²⟩ = a² (25 − 4√5)/20 = a² (29 − 8φ)/20` and `⟨(ΔJ)²⟩ = 3a² t² (5 − √5)/10 = 3a² t² (3 − φ)/5`;
  - the ratio is `(99 − 42√5)/5 = (141 − 84φ)/5 = coherenceConstantSq 4`, as in `TightBindingCoherenceConstant` §1.1.
- Negative control: `H X − X H` is real antisymmetric, so `⟨ψ|(H X − X H)|ψ⟩ = 0` for every real `ψ`. Only the factor `i` in `J = i (H X − X H)` makes the transport Hermitian, which is why the node is stated on `ℂ^d`.
- Negative control: the bound needs `2 ≤ d`. At `d = 0` both variances are empty sums while `maxCurrent t a 0 = 2 |a t| cos π = −2 |a t|`, so at `a = t = 1` it reads `1 ≤ 0`. At `d = 1` it holds with both sides `0`.


*Needs:* `OpenTightBindingChain` Layers 1–2; `TightBindingCoherenceConstant` §1.1; `QuantumFoundations` §4.2 (the general Robertson inequality); Mathlib `Matrix.map`, `Complex.I`.

*Source:* [AW09] M. H. Al-Hashimi and U.-J. Wiese (2009), eq. (2.13) (`Δx Δv ≥ ½ |⟨∂²_p E⟩|`) and, for the lattice dispersion of eq. (3.10), eq. (3.11) (`Δx Δv ≥ (a²/2) |⟨E⟩|`): the position–velocity relation of `[X, J] = −i a² H` on the infinite lattice. Eq. (3.11) is printed with `≤`; the bound is `≥`, as eq. (2.13) with `∂²_p E = −a² E` gives.

### 5.3 The velocity band of c (`abs_diracExpect_currentOp_maxCurrentVec`, `diracVariance_mul_diracVariance_maxCurrentVec`, `uncertaintyDefect_pos_of_mem_velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand`, `three_div_two_mul_abs_le_speedThreshold`)

On `ℂ^d`, write `u = H ψ − ⟨H⟩ ψ` and `w = X ψ − ⟨X⟩ ψ`. The uncertainty defect of energy and position in a unit vector `ψ` is the centered Gram defect `uncertaintyDefect t a d ψ = ‖u‖² ‖w‖² − |⟨u|w⟩|²`, which is `≥ 0` by Cauchy–Schwarz. It is zero exactly when the Robertson–Schrödinger relation of `H` and `X` is an equality.

The unit vectors with zero defect form a compact set. Among them, the largest speed `|⟨ψ|J|ψ⟩|` is the threshold `v*` (`speedThreshold t a d`). The velocity band of `c`, the lattice speed limit `maxCurrent t a d`, is `velocityBand t a d = (v*, c]`.

Write `maxCurrentVec d` for the maximal-current state `ψ_x = iˣ (modeOneVec d)_x`.

Prove:
- **The maximal-current state.** For `2 ≤ d`, `|⟨ψ|J|ψ⟩| = maxCurrent t a d` and `Var_ψ H · Var_ψ X = C_N(d)² · (a t cos θ_d)²` for `ψ = maxCurrentVec d`: this identifies `C_N(d)` with the energy–position uncertainty ratio of the maximal-current state. Also `|⟨u|w⟩| = |a t| cos θ_d`: the imaginary part of `⟨u|w⟩` is `∓⟨J⟩/2`, and its real part, the symmetrised covariance of `H` and `X`, vanishes in `ψ`. So the defect of `ψ` is `(C_N(d)² − 1)(a t cos θ_d)²`. The third and fourth bullets rest on it.
- **Entering the band forces a gap.** Every unit vector with `|⟨ψ|J|ψ⟩| ∈ velocityBand` has `0 < uncertaintyDefect`.
- **No band at `d = 2, 3`.** There the maximal-current state already has zero defect (by the first bullet and `TightBindingCoherenceConstant` §1.1), so `velocityBand = ∅`: the speed limit is reached without a gap.
- **The band opens at `d = 4`.** For `t ≠ 0`, `a ≠ 0` and `4 ≤ d`, `maxCurrent ∈ velocityBand`, that is `v* < c` (by the first bullet and `TightBindingCoherenceConstant` §1.2).
- **The golden-ratio window at `d = 4`.** `3/2 · |a t| ≤ v*`. With `c = φ |a t|` (`OpenTightBindingChain` §2.3), the band at `d = 4` lies in `(3/2 · |a t|, φ |a t|]`, of width at most `(φ − 3/2) |a t| ≈ 0.118 |a t|`.

The band is the dynamical form of the dimensional gap `CM` of §1.1 (`TightBindingCoherenceConstant` §2.2): for `2 ≤ d` and `t, a ≠ 0`, it is empty exactly where `massConstantSq` vanishes (`d = 2, 3`) and non-empty from `d = 4` on.

*Checks.*
- A site vector `|n⟩` has zero defect, since its position is sharp, and carries no current, so the zero-defect set is non-empty and `0 ≤ v*`.
- Negative control: at `a = 0` the speed limit is `0`, so `maxCurrent ∉ velocityBand`. Both `t ≠ 0` and `a ≠ 0` are needed for the band to open.


*Needs:* §§5.1–5.2; `OpenTightBindingChain` §2.3; `TightBindingCoherenceConstant` §§1.1–1.2; Mathlib `IsCompact.exists_isMaxOn`.

*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` (`defectOf`, `minUncertainty`, `threshold`, `velocityBand`, `defectOf_pos_of_mem_velocityBand`, `velocityBand_eq_empty`) and `VelocityBand/Width.lean` (`threshold_lt_maxCurrent`, `maxCurrent_mem_velocityBand`, `three_div_two_mul_abs_le_threshold`).

### 5.4 Position and transport along the axes of the cube (`alongX_mul_alongY_comm`, `diracVariance_alongX_modeOne`)

On `ℂ^(N³)`, put each chain operator on one axis with `alongX`, `alongY` and `alongZ`, and let `cubeModeOneVec N` be the product of the three chain modes. Prove:
- operators on different axes commute, so position and transport of two different axes have no uncertainty relation (`alongX_mul_alongY_comm`, a sanity check of the definitions);
- along the `x` axis, the cube's fundamental mode has the Robertson ratio `C_N(N)²` of §5.2 (`diracVariance_alongX_modeOne`); the `y` and `z` cases follow by permuting the three factors of `cubeModeOneVec N`, and are not stated separately.

*Needs:* §5.2; Mathlib `Matrix.kroneckerMap`, `Matrix.mul_kronecker_mul`.

*Check:* at `N = 4` (Hilbert dimension `64`), `[alongX X, alongY J] = 0` and the ratio along `x` is `1.017029…`, the same as on the chain.

## Scope and ownership

- This roadmap owns `attenuation`, `attenuatedRankOne`, `minLatticeGap`, the curvature definitions of Layer 2, and the Dirac form of the open chain of Layer 5: `diracExpect`, `diracVariance`, `positionOpC`, `openHamiltonianC`, `currentOp`, `modeOneVec`, `maxCurrentVec`, `diracFluc`, `uncertaintyDefect`, `minUncertainty`, `speedThreshold`, `velocityBand`, `alongX`, `alongY`, `alongZ` and `cubeModeOneVec`.
- `theta`, `coherenceConstantSq`, `CM` (the supplier's `massConstantSq`), `chainSpectralGap`, `stringTension`, `openChainAdj`, `pathSublattice`, `staggeredPathHamiltonian`, `maxCurrent` and `tauStep`, together with `positionOp`, `expectation`, `variance` and `modeOneState`, are the suppliers' definitions (`OpenTightBindingChain` and `TightBindingCoherenceConstant` Conventions, `StaggeredMassBipartiteLattices` Conventions, `LatticeTransferMatrixZ2Gauge` Conventions), repeated in `Suggested.lean` solely so the statements elaborate against `Mathlib`; `Nreal` is a local abbreviation for `(d : ℝ) + 1`.
- Horizon thermodynamics, boundary bits, the cosmological constant and the Planck-scale coupling are not part of this roadmap and are not used by it.

## References

- [AW09] M. H. Al-Hashimi and U.-J. Wiese, *Minimal Position-Velocity Uncertainty Wave Packets in Relativistic and Non-relativistic Quantum Mechanics*, Ann. Physics 324 (2009), 2599–2621, doi:10.1016/j.aop.2009.09.001, arXiv:0907.5178. Eqs. (2.13), (3.10), (3.11) (numbering of arXiv v1), used in 5.2.
- `leanprover-community/physlib` (Apache 2.0): `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean` (5.1) and `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean`, `VelocityBand/Width.lean` (5.3).
- Standard `Mathlib` analysis and matrix modules (`tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`, `Matrix.posSemidef_vecMulVec_self_star`).
