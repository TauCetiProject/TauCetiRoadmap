module

public import Mathlib

/-!
# Dimensionless invariant constants on the tight-binding alpha discrete lattice model: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
definitions and theorems against Mathlib, with proofs left as `sorry`.

The open-box statements of `README.md` 10.4 (at most `12` neighbours per plaquette, the minimal
area `R T` of the flat rectangle, and the resulting uniform bound) are README targets only: the
plaquette complex of the open box is not defined in this file, which states only the abstract
bound `wilsonExpect_le_of_minArea`.
-/

@[expose] public section

namespace TauCetiRoadmap.TightBindingDiscreteLatticeAlphaModelDimensionlessGap

open Real Filter Matrix
open scoped Topology InnerProductSpace

/-! ## Layer 1: Open tight-binding chain, observables, and path-graph spectrum -/

/-- The real adjacency matrix `A(P_N)` of the open `N`-site chain on `ℓ²(Fin N)`. -/
noncomputable def openChainAdj (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  letI := Classical.decRel (SimpleGraph.pathGraph N).Adj
  (SimpleGraph.pathGraph N).adjMatrix ℝ

/-- The open tight-binding Hamiltonian `H = -t · A(P_N)` with hopping amplitude `t`. -/
noncomputable def openHamiltonian (t : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  (-t) • openChainAdj N

/-- The `j`-th standing-wave sine vector `x ↦ sin (π j (x + 1) / (N + 1))` on `Fin N`. -/
noncomputable def pathSinVec (N j : ℕ) (x : Fin N) : ℝ :=
  Real.sin (Real.pi * j / (N + 1) * (x + 1))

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

/-- `README.md`, Layer 1, `1.1` (sanity check of the definitions): `openChainAdj N` is symmetric
(`IsHermitian`). -/
theorem openChainAdj_isHermitian (N : ℕ) : (openChainAdj N).IsHermitian := by
  let _ := Classical.decRel (SimpleGraph.pathGraph N).Adj
  exact (SimpleGraph.pathGraph N).isHermitian_adjMatrix ℝ

/-- `README.md`, Layer 1, `1.1` (sanity check of the definitions): the open tight-binding
Hamiltonian is symmetric (`IsHermitian`). -/
theorem openHamiltonian_isHermitian (t : ℝ) (N : ℕ) : (openHamiltonian t N).IsHermitian := by
  unfold openHamiltonian
  exact (openChainAdj_isHermitian N).smul (IsSelfAdjoint.all (-t))

/-- `README.md`, Layer 1, `1.1` (sanity check of the definitions): the position observable
`positionOp a N` is symmetric (`IsHermitian`). -/
theorem positionOp_isHermitian (a : ℝ) (N : ℕ) : (positionOp a N).IsHermitian := by
  unfold positionOp
  exact Matrix.isHermitian_diagonal _

/-- `README.md`, Layer 1, `1.2`: `pathSinVec N j` is an eigenvector of `openHamiltonian t N` with
eigenvalue `-2 t cos (π j / (N + 1))`. -/
theorem openHamiltonian_mulVec_pathSinVec (t : ℝ) (N j : ℕ) :
    openHamiltonian t N *ᵥ pathSinVec N j =
      (-2 * t * Real.cos (Real.pi * j / (N + 1))) • pathSinVec N j := by
  sorry

/-- `README.md`, Layer 1, `1.3` (sanity check of the definitions; Mathlib `Real.cos_pi_div_five`):
at `N = 4`, `2 cos (π / 5) = Real.goldenRatio`. -/
theorem two_mul_cos_pi_div_five_eq_goldenRatio :
    2 * Real.cos (Real.pi / 5) = Real.goldenRatio := by
  sorry

/-! ## Layer 2: Maximal group velocity, step time, and step-time convention -/

/-- Maximal group-velocity current `2 |a * t| cos (π / (N + 1))` (`|a * t| * λ₁(P_N)`) on the
`N`-site open chain with lattice spacing `a` and hopping `t`. -/
noncomputable def maxCurrent (t a : ℝ) (N : ℕ) : ℝ :=
  2 * |a * t| * Real.cos (Real.pi / ((N : ℝ) + 1))

/-- Elementary quantum step time `τ_step = 1 / (2 |t| cos (π / (N + 1)))`. -/
noncomputable def tauStep (t : ℝ) (N : ℕ) : ℝ :=
  1 / (2 * |t| * Real.cos (Real.pi / ((N : ℝ) + 1)))

/-- `README.md`, Layer 2, `2.1` (sanity check of the definitions): lattice-spacing cancellation in
the elementary step time. -/
theorem tauStep_cancels_lattice_spacing (t a : ℝ) (N : ℕ) (ha : 0 < a) :
    a / maxCurrent t a N = tauStep t N := by
  sorry

/-- `README.md`, Layer 2, `2.2` (sanity check of the definitions): strict positivity of `tauStep`
for `t ≠ 0` and `2 ≤ N`. -/
theorem tauStep_pos (t : ℝ) (ht : t ≠ 0) (N : ℕ) (hN : 2 ≤ N) :
    0 < tauStep t N := by
  sorry

/-- `README.md`, Layer 2, `2.3` (sanity check of the definitions): golden-ratio maximal group
velocity at `N = 4`. -/
theorem maxCurrent_four_eq (t a : ℝ) :
    maxCurrent t a 4 = Real.goldenRatio * |a * t| := by
  sorry

/-- Step-time energy cost `ħ / (2 τ)` associated with step time `τ` (step-time convention). -/
noncomputable def stepTimeEnergyCost (ħ τ : ℝ) : ℝ := ħ / (2 * τ)

/-- Hopping energy scale `ħ |t| cos (π / (N + 1))` of the `N`-site open chain. -/
noncomputable def hoppingEnergyScale (ħ t : ℝ) (N : ℕ) : ℝ :=
  ħ * |t| * Real.cos (Real.pi / ((N : ℝ) + 1))

/-- `README.md`, Layer 2, `2.4` (sanity check of the definitions): `stepTimeEnergyCost` at
`tauStep` equals `hoppingEnergyScale` (step-time convention). -/
theorem hoppingEnergyScale_eq_stepTimeEnergyCost (ħ t : ℝ) (N : ℕ) :
    stepTimeEnergyCost ħ (tauStep t N) = hoppingEnergyScale ħ t N := by
  sorry

/-! ## Layer 3: Dimensionless constant `C_N(d)`, positivity for `d ≥ 4`, and asymptotic limit -/

/-- Fundamental standing-wave angle `θ_d = π / (d + 1)`. -/
noncomputable def theta (d : ℕ) : ℝ := Real.pi / ((d : ℝ) + 1)

/-- Squared dimensionless constant `C_N(d)²` in closed form. -/
noncomputable def coherenceConstantSq (d : ℕ) : ℝ :=
  2 * ((d : ℝ) - 1) / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) *
    (((((d : ℝ) + 1) ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)

/-- The dimensionless constant `C_N(d) = √(C_N(d)²)`. -/
noncomputable def coherenceConstant (d : ℕ) : ℝ := Real.sqrt (coherenceConstantSq d)

/-- The asymptotic value `C_N^∞ = √(π² / 3 - 2)`: the limit of `C_N(d)` as the finite size `d`
grows, attained by no chain (`coherenceConstantSq d < π² / 3 - 2` for `4 ≤ d`, 3.2). -/
noncomputable def coherenceConstantInf : ℝ := Real.sqrt (Real.pi ^ 2 / 3 - 2)

/-- The excess `C_N(d) - 1` of `C_N(d)` over `1`. -/
noncomputable def geometricGap (d : ℕ) : ℝ := coherenceConstant d - 1

/-- The asymptotic excess `δ_∞ = C_N^∞ - 1`, a limiting value attained by no finite chain. -/
noncomputable def deltaInf : ℝ := coherenceConstantInf - 1

/-- `README.md`, Layer 3, `3.1` (sanity check of the definitions): saturation at `d = 2`. -/
theorem coherenceConstantSq_two : coherenceConstantSq 2 = 1 := by
  sorry

/-- `README.md`, Layer 3, `3.1` (sanity check of the definitions): saturation at `d = 3`. -/
theorem coherenceConstantSq_three : coherenceConstantSq 3 = 1 := by
  sorry

/-- `README.md`, Layer 3, `3.1`: closed form of `C_N(4)² = (99 - 42 √5) / 5`. -/
theorem coherenceConstantSq_four_eq :
    coherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5 := by
  sorry

/-- `README.md`, Layer 3, `3.1`: bridge tying `coherenceConstantSq d` to the normalized
mode-1 position variance `variance (positionOp a d) (modeOneState d) / a ^ 2`. -/
theorem coherenceConstantSq_eq_variance {d : ℕ} (hd : 2 ≤ d) {a : ℝ} (ha : a ≠ 0) :
    coherenceConstantSq d =
      4 * ((d : ℝ) - 1) * Real.sin (theta d) ^ 2 / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) *
        (variance (positionOp a d) (modeOneState d) / a ^ 2) := by
  sorry

/-- `README.md`, Layer 3, `3.1`: saturation `C_N(d)² = 1` holds for `d ≥ 2` iff `d = 2` or
`d = 3`. -/
theorem coherenceConstantSq_eq_one_iff {d : ℕ} (hd : 2 ≤ d) :
    coherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3 := by
  sorry

/-- `README.md`, Layer 3, `3.2` (sanity check of the definitions): strict positivity of
`C_N(4) - 1` at `d = 4`. -/
theorem geometricGap_four_pos : 0 < geometricGap 4 := by
  sorry

/-- `README.md`, Layer 3, `3.2`: `coherenceConstantSq` is strictly increasing for `3 ≤ d`. -/
theorem coherenceConstantSq_strictMonoOn :
    StrictMonoOn coherenceConstantSq {d : ℕ | 3 ≤ d} := by
  sorry

/-- `README.md`, Layer 3, `3.2`: for every `4 ≤ d`, `1 < coherenceConstantSq d < π² / 3 - 2`. -/
theorem one_lt_coherenceConstantSq_lt {d : ℕ} (hd : 4 ≤ d) :
    1 < coherenceConstantSq d ∧ coherenceConstantSq d < Real.pi ^ 2 / 3 - 2 := by
  sorry

/-- `README.md`, Layer 3, `3.3`: asymptotic limit `C_N(d) → √(π² / 3 - 2)`. -/
theorem tendsto_coherenceConstant :
    Tendsto coherenceConstant atTop (𝓝 coherenceConstantInf) := by
  sorry

/-- `README.md`, Layer 3, `3.3` (sanity check of the definitions): positivity of the asymptotic
excess `δ_∞ = √(π² / 3 - 2) - 1`. -/
theorem deltaInf_pos : 0 < deltaInf := by
  sorry

/-- The expectation `⟨ψ|A|ψ⟩` of a complex matrix `A` in a vector `ψ`. -/
noncomputable def diracExpect {ι : Type*} [Fintype ι] (A : Matrix ι ι ℂ) (ψ : ι → ℂ) : ℂ :=
  star ψ ⬝ᵥ (A *ᵥ ψ)

/-- The variance `⟨ψ|A²|ψ⟩ - ⟨ψ|A|ψ⟩²` of a Hermitian `A` in a unit vector `ψ`. -/
noncomputable def diracVariance {ι : Type*} [Fintype ι] (A : Matrix ι ι ℂ) (ψ : ι → ℂ) : ℝ :=
  (diracExpect (A * A) ψ).re - (diracExpect A ψ).re ^ 2

/-- The discrete position `x_d = X` on `ℂ^d`. -/
noncomputable def positionOpC (a : ℝ) (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  (positionOp a d).map (↑)

/-- The open-chain Hamiltonian on `ℂ^d`. -/
noncomputable def openHamiltonianC (t : ℝ) (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  (openHamiltonian t d).map (↑)

/-- The discrete transport (current) `p_d = J = i (H X - X H)`, the velocity `dX/dt`. -/
noncomputable def currentOp (t a : ℝ) (d : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  Complex.I • (openHamiltonianC t d * positionOpC a d - positionOpC a d * openHamiltonianC t d)

/-- The fundamental transport mode `modeOneState d` as a vector of `ℂ^d`. -/
noncomputable def modeOneVec (d : ℕ) : Fin d → ℂ := fun x => (modeOneState d x : ℂ)

/-- `README.md`, Layer 3, `3.4`: position and transport close on the Hamiltonian,
`[X, J] = -i a² H`. -/
theorem positionOpC_mul_currentOp_sub (t a : ℝ) (d : ℕ) :
    positionOpC a d * currentOp t a d - currentOp t a d * positionOpC a d =
      (-(Complex.I * (a : ℂ) ^ 2)) • openHamiltonianC t d := by
  sorry

/-- `README.md`, Layer 3, `3.4`: Robertson for discrete position and transport in the fundamental
mode, `⟨(ΔX)²⟩ ⟨(ΔJ)²⟩ ≥ ¼ |⟨[X, J]⟩|² = (a · maxCurrent / 2)²`, for `2 ≤ d`. (At `d = 0` the
right side is an empty sum while `maxCurrent t a 0 = -2 |a t|`, so the bound fails there.) -/
theorem robertson_position_current_modeOne {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    (a * maxCurrent t a d / 2) ^ 2 ≤
      diracVariance (positionOpC a d) (modeOneVec d) *
        diracVariance (currentOp t a d) (modeOneVec d) := by
  sorry

/-- `README.md`, Layer 3, `3.4`: the Robertson ratio of discrete position and transport in the
fundamental mode is `C_N(d)²`. -/
theorem diracVariance_mul_diracVariance_modeOne {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    diracVariance (positionOpC a d) (modeOneVec d) *
        diracVariance (currentOp t a d) (modeOneVec d) =
      coherenceConstantSq d * (a * maxCurrent t a d / 2) ^ 2 := by
  sorry

/-- The maximal-current state `ψ_x = iˣ (modeOneVec d)_x` on `ℂ^d`. -/
noncomputable def maxCurrentVec (d : ℕ) : Fin d → ℂ :=
  fun x => Complex.I ^ (x : ℕ) * modeOneVec d x

/-- `README.md`, Layer 3, `3.5`: the maximal-current state carries the lattice speed limit. -/
theorem abs_diracExpect_currentOp_maxCurrentVec {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    |(diracExpect (currentOp t a d) (maxCurrentVec d)).re| = maxCurrent t a d := by
  sorry

/-- `README.md`, Layer 3, `3.5`: in the maximal-current state the energy–position variance
product is `C_N(d)² · (a t cos θ_d)²`; this identifies `C_N(d)` with the energy–position
uncertainty ratio of that state. -/
theorem diracVariance_mul_diracVariance_maxCurrentVec {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    diracVariance (openHamiltonianC t d) (maxCurrentVec d) *
        diracVariance (positionOpC a d) (maxCurrentVec d) =
      coherenceConstantSq d * (a * t * Real.cos (theta d)) ^ 2 := by
  sorry

/-- The fluctuation `A ψ - ⟨ψ|A|ψ⟩ ψ` of an observable `A` in a vector `ψ`. -/
noncomputable def diracFluc {ι : Type*} [Fintype ι] (A : Matrix ι ι ℂ) (ψ : ι → ℂ) : ι → ℂ :=
  A *ᵥ ψ - ((diracExpect A ψ).re : ℂ) • ψ

/-- The centered Gram defect `‖u‖² ‖w‖² - |⟨u|w⟩|²` of the energy `H` and the position `X` in a
vector `ψ`, with `u, w` their fluctuations. -/
noncomputable def uncertaintyDefect (t a : ℝ) (d : ℕ) (ψ : Fin d → ℂ) : ℝ :=
  (star (diracFluc (openHamiltonianC t d) ψ) ⬝ᵥ diracFluc (openHamiltonianC t d) ψ).re *
      (star (diracFluc (positionOpC a d) ψ) ⬝ᵥ diracFluc (positionOpC a d) ψ).re -
    ‖star (diracFluc (openHamiltonianC t d) ψ) ⬝ᵥ diracFluc (positionOpC a d) ψ‖ ^ 2

/-- The unit vectors of minimum energy–position uncertainty. -/
def minUncertainty (t a : ℝ) (d : ℕ) : Set (Fin d → ℂ) :=
  {ψ | star ψ ⬝ᵥ ψ = 1 ∧ uncertaintyDefect t a d ψ = 0}

/-- The threshold `v*`: the largest speed `|⟨ψ|J|ψ⟩|` of a vector of minimum uncertainty. -/
noncomputable def speedThreshold (t a : ℝ) (d : ℕ) : ℝ :=
  sSup ((fun ψ => |(diracExpect (currentOp t a d) ψ).re|) '' minUncertainty t a d)

/-- The velocity band `(v*, c]` below the lattice speed limit `c = maxCurrent t a d`. -/
noncomputable def velocityBand (t a : ℝ) (d : ℕ) : Set ℝ :=
  Set.Ioc (speedThreshold t a d) (maxCurrent t a d)

/-- `README.md`, Layer 3, `3.5`: entering the velocity band forces an uncertainty defect. -/
theorem uncertaintyDefect_pos_of_mem_velocityBand {t a : ℝ} {d : ℕ} {ψ : Fin d → ℂ}
    (hψ : star ψ ⬝ᵥ ψ = 1)
    (hv : |(diracExpect (currentOp t a d) ψ).re| ∈ velocityBand t a d) :
    0 < uncertaintyDefect t a d ψ := by
  sorry

/-- `README.md`, Layer 3, `3.5`: at `d = 2, 3` the velocity band is empty. -/
theorem velocityBand_eq_empty (t a : ℝ) {d : ℕ} (hd : d = 2 ∨ d = 3) :
    velocityBand t a d = ∅ := by
  sorry

/-- `README.md`, Layer 3, `3.5`: from `d = 4` on the velocity band contains the speed limit. -/
theorem maxCurrent_mem_velocityBand {t a : ℝ} (ht : t ≠ 0) (ha : a ≠ 0) {d : ℕ} (hd : 4 ≤ d) :
    maxCurrent t a d ∈ velocityBand t a d := by
  sorry

/-- `README.md`, Layer 3, `3.5`: at `d = 4` the threshold is at least `3/2 |a t|`, so the band
lies in `(3/2 |a t|, φ |a t|]`. -/
theorem three_div_two_mul_abs_le_speedThreshold (t a : ℝ) :
    3 / 2 * |a * t| ≤ speedThreshold t a 4 := by
  sorry

/-! ## Layer 4: Transfer-matrix spectral gap prerequisite for correlation decay -/

/-- `README.md`, Layer 4, `4.1`: if all non-vacuum eigenvalues of a real symmetric matrix `T`
lie in `[0, λ₁]`, the connected correlation `x ⬝ Tᵏ x - μ_{i₀}ᵏ c_{i₀}²` is bounded between
`0` and `λ₁ᵏ (x ⬝ x - c_{i₀}²)`. -/
theorem connected_bounds {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ}
    (hT : T.IsHermitian) (i0 : Fin n) {l1 : ℝ}
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ∧
      x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤
        l1 ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) := by
  sorry

/-- `README.md`, Layer 4, `4.2`: exponential decay of the connected correlation with spectral gap
`Δ = log (μ_{i₀} / λ₁)` when `0 < λ₁ < μ_{i₀}`. -/
theorem connected_le_exp {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ}
    (hT : T.IsHermitian) (i0 : Fin n) {l1 : ℝ} (hl1 : 0 < l1)
    (hgap : l1 < hT.eigenvalues i0)
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    (x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) /
        hT.eigenvalues i0 ^ k ≤
      Real.exp (-(Real.log (hT.eigenvalues i0 / l1) * k)) * (x ⬝ᵥ x) := by
  sorry

/-! ## Layer 5: Lattice spectral gap, dimensionless mass constant, and unified lattice gap -/

/-- Dimensionless spectral gap `2 cos (π / (N + 1)) - 2 cos (2π / (N + 1))` of the open chain,
in units of the hopping `|t|`. -/
noncomputable def chainSpectralGap (N : ℕ) : ℝ :=
  2 * Real.cos (Real.pi / (N + 1)) - 2 * Real.cos (2 * Real.pi / (N + 1))

/-- Dimensionless mass constant `C_N(d)² - 1`. -/
noncomputable def massConstantSq (d : ℕ) : ℝ := coherenceConstantSq d - 1

/-- Unified lattice gap: the smaller of the chain spectral gap and the mass constant. -/
noncomputable def latticeUnifiedGap (N d : ℕ) : ℝ := min (chainSpectralGap N) (massConstantSq d)

/-- `README.md`, Layer 5, `5.1`: the open-chain spectral gap is positive for `2 ≤ N`. -/
theorem chainSpectralGap_pos {N : ℕ} (hN : 2 ≤ N) : 0 < chainSpectralGap N := by
  sorry

/-- `README.md`, Layer 5, `5.1`: at `N = 4` the spectral gap is `φ - (φ - 1) = 1`. -/
theorem chainSpectralGap_four : chainSpectralGap 4 = 1 := by
  sorry

/-- `README.md`, Layer 5, `5.2` (sanity check of the definitions):
the mass constant vanishes at `d = 2`. -/
theorem massConstantSq_two : massConstantSq 2 = 0 := by
  sorry

/-- `README.md`, Layer 5, `5.2` (sanity check of the definitions):
the mass constant vanishes at `d = 3`. -/
theorem massConstantSq_three : massConstantSq 3 = 0 := by
  sorry

/-- `README.md`, Layer 5, `5.2` (sanity check of the definitions): closed form at `d = 4`. -/
theorem massConstantSq_four_eq : massConstantSq 4 = (94 - 42 * Real.sqrt 5) / 5 := by
  sorry

/-- `README.md`, Layer 5, `5.2` (sanity check of the definitions): positivity for `4 ≤ d`. -/
theorem massConstantSq_pos {d : ℕ} (hd : 4 ≤ d) : 0 < massConstantSq d := by
  sorry

/-- `README.md`, Layer 5, `5.2` (sanity check of the definitions):
for `2 ≤ d`, zero exactly at `d = 2, 3`. -/
theorem massConstantSq_eq_zero_iff {d : ℕ} (hd : 2 ≤ d) :
    massConstantSq d = 0 ↔ d = 2 ∨ d = 3 := by
  sorry

/-- `README.md`, Layer 5, `5.3` (sanity check of the definitions): the unified lattice gap is
positive. -/
theorem latticeUnifiedGap_pos {N d : ℕ} (hN : 2 ≤ N) (hd : 4 ≤ d) :
    0 < latticeUnifiedGap N d := by
  sorry

/-- `README.md`, Layer 5, `5.3`: at `N = d = 4` the mass constant is the smaller, positive gap. -/
theorem latticeUnifiedGap_four_four :
    latticeUnifiedGap 4 4 = massConstantSq 4 ∧ 0 < latticeUnifiedGap 4 4 := by
  sorry

/-- The Mandelstam–Tamm / Cramér–Rao ratio `1 / C_N(d)²` of the maximal-current state. -/
noncomputable def mandelstamTammRatio (d : ℕ) : ℝ := 1 / coherenceConstantSq d

/-- `README.md`, Layer 5, `5.4` (sanity check of the definitions): attained at `d = 2`. -/
theorem mandelstamTammRatio_two : mandelstamTammRatio 2 = 1 := by
  sorry

/-- `README.md`, Layer 5, `5.4` (sanity check of the definitions): attained at `d = 3`. -/
theorem mandelstamTammRatio_three : mandelstamTammRatio 3 = 1 := by
  sorry

/-- `README.md`, Layer 5, `5.4` (sanity check of the definitions): missed for `4 ≤ d`. -/
theorem mandelstamTammRatio_lt_one {d : ℕ} (hd : 4 ≤ d) : mandelstamTammRatio d < 1 := by
  sorry

/-- `README.md`, Layer 5, `5.4` (sanity check of the definitions): the deficit is the mass constant
over `C_N(d)²`. -/
theorem one_sub_mandelstamTammRatio {d : ℕ} (hC : coherenceConstantSq d ≠ 0) :
    1 - mandelstamTammRatio d = massConstantSq d / coherenceConstantSq d := by
  sorry

/-! ## Layer 6: Staggered mass and the Dirac gap -/

section Coloring

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The diagonal sign matrix of a proper `2`-colouring `c`, as in `GraphSpectra` 1.1. -/
def coloringSign (c : G.Coloring Bool) : Matrix V V ℝ :=
  Matrix.diagonal fun x => if c x then -1 else 1

/-- `README.md`, Layer 6, `6.1`: the sign matrix of a proper `2`-colouring anticommutes with the
adjacency matrix (from `GraphSpectra` 1.1, `signDiagonal_mul_lapMatrix_mul_signDiagonal`). -/
theorem coloringSign_mul_adjMatrix (c : G.Coloring Bool) :
    coloringSign c * G.adjMatrix ℝ = -(G.adjMatrix ℝ * coloringSign c) := by
  sorry

/-- `README.md`, Layer 6, `6.2`: `‖(m S - t A) v‖² = m² ‖v‖² + t² ‖A v‖²`. -/
theorem coloringSign_sub_adjMatrix_mulVec_dotProduct_self (c : G.Coloring Bool) (t m : ℝ)
    (v : V → ℝ) :
    ((m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v) ⬝ᵥ
        ((m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v) =
      m ^ 2 * (v ⬝ᵥ v) + t ^ 2 * ((G.adjMatrix ℝ *ᵥ v) ⬝ᵥ (G.adjMatrix ℝ *ᵥ v)) := by
  sorry

/-- `README.md`, Layer 6, `6.2`: on a properly `2`-coloured graph, every eigenvalue `E` of the
staggered Hamiltonian `m S - t A` satisfies `|m| ≤ |E|`. -/
theorem abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec (c : G.Coloring Bool) {t m E : ℝ}
    {v : V → ℝ} (hv : v ≠ 0) (hE : (m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v = E • v) :
    |m| ≤ |E| := by
  sorry

end Coloring

/-- The sublattice sign matrix `diagonal ((-1) ^ x)` of the path. -/
noncomputable def pathSublattice (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.diagonal fun x => (-1) ^ (x : ℕ)

/-- The open chain with staggered (Kogut–Susskind) mass `m`: `m S - t A(P_N)`. -/
noncomputable def staggeredPathHamiltonian (t m : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  m • pathSublattice N - t • openChainAdj N

/-- `README.md`, Layer 6, `6.1` (sanity check of the definitions): the sublattice sign squares
to the identity. -/
theorem pathSublattice_mul_self (N : ℕ) : pathSublattice N * pathSublattice N = 1 := by
  sorry

/-- `README.md`, Layer 6, `6.1`: the sublattice sign anticommutes with the path adjacency (the
instance of `coloringSign_mul_adjMatrix` at the parity colouring of `P_N`). -/
theorem pathSublattice_mul_adjMatrix (N : ℕ) :
    pathSublattice N * openChainAdj N = -(openChainAdj N * pathSublattice N) := by
  sorry

/-- `README.md`, Layer 6, `6.2`: every eigenvalue `E` of the staggered path satisfies
`|m| ≤ |E|` (the instance of `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec` at the parity
colouring of `P_N`). -/
theorem abs_le_abs_of_staggeredPathHamiltonian_mulVec {t m E : ℝ} {N : ℕ} {v : Fin N → ℝ}
    (hv : v ≠ 0) (hE : staggeredPathHamiltonian t m N *ᵥ v = E • v) : |m| ≤ |E| := by
  sorry

/-- `README.md`, Layer 6, `6.3`: for odd `N` the bound is attained (by the eigenvalue `m`;
`-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`). -/
theorem exists_staggeredPathHamiltonian_mulVec_abs_eq {N : ℕ} (hN : Odd N) (t m : ℝ) :
    ∃ (E : ℝ) (v : Fin N → ℝ), v ≠ 0 ∧ staggeredPathHamiltonian t m N *ᵥ v = E • v ∧
      |E| = |m| := by
  sorry

/-! ## Layer 7: Travel time on the lattice: the step bound -/

/-- `README.md`, Layer 7, `7.1`: crossing `n` sites at a speed `0 < v ≤ maxCurrent t a N` takes
at least `n` step times; the lattice spacing `a` drops out of the bound. -/
theorem natCast_mul_tauStep_le {t a v : ℝ} {N : ℕ} (n : ℕ) (hv : 0 < v)
    (hvc : v ≤ maxCurrent t a N) : (n : ℝ) * tauStep t N ≤ n * |a| / v := by
  sorry

/-- `README.md`, Layer 7, `7.2`: for `1 ≤ n` the bound of 7.1 is saturated exactly at the speed
limit `v = maxCurrent t a N`. -/
theorem natCast_mul_tauStep_eq_iff {t a v : ℝ} {N n : ℕ} (hn : 1 ≤ n) (hv : 0 < v)
    (hvc : v ≤ maxCurrent t a N) :
    (n : ℝ) * tauStep t N = n * |a| / v ↔ v = maxCurrent t a N := by
  sorry

/-! ## Layer 8: The open cube as a Cartesian product of paths -/

/-- The open cube `P_N □ P_N □ P_N` on `(Fin N × Fin N) × Fin N`. -/
abbrev openCubeGraph (N : ℕ) : SimpleGraph ((Fin N × Fin N) × Fin N) :=
  SimpleGraph.boxProd (SimpleGraph.boxProd (SimpleGraph.pathGraph N) (SimpleGraph.pathGraph N))
    (SimpleGraph.pathGraph N)

/-- The real adjacency matrix of the open cube. -/
noncomputable def openCubeAdj (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  letI := Classical.decRel (openCubeGraph N).Adj
  (openCubeGraph N).adjMatrix ℝ

/-- The product sine vector `x ↦ pathSinVec N i x₁ · pathSinVec N j x₂ · pathSinVec N k x₃`. -/
noncomputable def cubeSinVec (N i j k : ℕ) (x : (Fin N × Fin N) × Fin N) : ℝ :=
  pathSinVec N i x.1.1 * pathSinVec N j x.1.2 * pathSinVec N k x.2

/-- `README.md`, Layer 8, `8.1`: product sine vectors are eigenvectors of the open cube, with
eigenvalue the sum of the three path eigenvalues. -/
theorem openCubeAdj_mulVec_cubeSinVec (N i j k : ℕ) :
    openCubeAdj N *ᵥ cubeSinVec N i j k =
      (2 * Real.cos (Real.pi * i / (N + 1)) + 2 * Real.cos (Real.pi * j / (N + 1)) +
        2 * Real.cos (Real.pi * k / (N + 1))) • cubeSinVec N i j k := by
  sorry

/-- `README.md`, Layer 8, `8.2` (sanity check of the definitions): at `N = 4` the fundamental
mode of the cube has eigenvalue `3 φ`. -/
theorem openCubeAdj_four_mulVec_cubeSinVec_one :
    openCubeAdj 4 *ᵥ cubeSinVec 4 1 1 1 = (3 * Real.goldenRatio) • cubeSinVec 4 1 1 1 := by
  sorry

open scoped Kronecker in
/-- An operator of the chain acting on the `x` axis of the cube `ℂ^(N³)`. -/
noncomputable def alongX {N : ℕ} (A : Matrix (Fin N) (Fin N) ℂ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℂ :=
  (A ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℂ)) ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℂ)

open scoped Kronecker in
/-- An operator of the chain acting on the `y` axis of the cube. -/
noncomputable def alongY {N : ℕ} (A : Matrix (Fin N) (Fin N) ℂ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℂ :=
  ((1 : Matrix (Fin N) (Fin N) ℂ) ⊗ₖ A) ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℂ)

open scoped Kronecker in
/-- An operator of the chain acting on the `z` axis of the cube. -/
noncomputable def alongZ {N : ℕ} (A : Matrix (Fin N) (Fin N) ℂ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℂ :=
  ((1 : Matrix (Fin N) (Fin N) ℂ) ⊗ₖ (1 : Matrix (Fin N) (Fin N) ℂ)) ⊗ₖ A

/-- The fundamental mode of the cube, the product of the three chain modes. -/
noncomputable def cubeModeOneVec (N : ℕ) : (Fin N × Fin N) × Fin N → ℂ :=
  fun x => modeOneVec N x.1.1 * modeOneVec N x.1.2 * modeOneVec N x.2

/-- `README.md`, Layer 8, `8.3` (sanity check of the definitions): operators on different axes
of the cube commute. -/
theorem alongX_mul_alongY_comm {N : ℕ} (A B : Matrix (Fin N) (Fin N) ℂ) :
    alongX A * alongY B = alongY B * alongX A := by
  sorry

/-- `README.md`, Layer 8, `8.3`: along each axis, the fundamental mode of the cube has the
Robertson ratio `C_N(N)²` of the chain. -/
theorem diracVariance_alongX_modeOne {N : ℕ} (hN : 2 ≤ N) (t a : ℝ) :
    diracVariance (alongX (positionOpC a N)) (cubeModeOneVec N) *
        diracVariance (alongX (currentOp t a N)) (cubeModeOneVec N) =
      coherenceConstantSq N * (a * maxCurrent t a N / 2) ^ 2 := by
  sorry

/-! ## Layer 9: Crystal sublattices of the open cube and the staggered cube -/

/-- The sublattice sign `(-1) ^ (x₁ + x₂ + x₃)` of the open cube. -/
noncomputable def cubeSublattice (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  Matrix.diagonal fun x => (-1) ^ ((x.1.1 : ℕ) + x.1.2 + x.2)

/-- The open cube with staggered mass `m`: `m S - t A(P_N □ P_N □ P_N)`. -/
noncomputable def staggeredCubeHamiltonian (t m : ℝ) (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  m • cubeSublattice N - t • openCubeAdj N

/-- `README.md`, Layer 9, `9.1` (sanity check of the definitions): the cube sublattice sign
squares to the identity. -/
theorem cubeSublattice_mul_self (N : ℕ) : cubeSublattice N * cubeSublattice N = 1 := by
  sorry

/-- `README.md`, Layer 9, `9.1`: every edge of the cube changes the parity of `x₁ + x₂ + x₃`, so
the sublattice sign anticommutes with the cube adjacency (the instance of
`coloringSign_mul_adjMatrix` at the parity colouring of the cube). -/
theorem cubeSublattice_mul_openCubeAdj (N : ℕ) :
    cubeSublattice N * openCubeAdj N = -(openCubeAdj N * cubeSublattice N) := by
  sorry

/-- `README.md`, Layer 9, `9.2`: every eigenvalue `E` of the staggered cube satisfies
`|m| ≤ |E|` (the instance of `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec` at the parity
colouring of the cube). -/
theorem abs_le_abs_of_staggeredCubeHamiltonian_mulVec {t m E : ℝ} {N : ℕ}
    {v : (Fin N × Fin N) × Fin N → ℝ} (hv : v ≠ 0)
    (hE : staggeredCubeHamiltonian t m N *ᵥ v = E • v) : |m| ≤ |E| := by
  sorry

/-! ## Layer 10: The Z₂ lattice gauge field on a finite plaquette complex -/

section Z2

open Finset

variable {P L : Type*} [Fintype P] [DecidableEq P] [Fintype L] [DecidableEq L]

/-- The sign `(-1) ^ x` of `x : ZMod 2`. -/
def z2Sign (x : ZMod 2) : ℝ := if x = 0 then 1 else -1

/-- The plaquette variable `u_p(σ) = ∑_l inc p l · σ_l` of a link configuration `σ`. -/
def plaqVar (inc : P → L → ZMod 2) (σ : L → ZMod 2) (p : P) : ZMod 2 := ∑ l, inc p l * σ l

/-- The boundary `∂S` of a set `S` of plaquettes, as a link configuration. -/
def plaqBoundary (inc : P → L → ZMod 2) (S : Finset P) : L → ZMod 2 :=
  fun l => ∑ p ∈ S, inc p l

/-- The Wilson weight `∏_p exp (β · (-1) ^ u_p(σ))`. -/
noncomputable def z2Weight (inc : P → L → ZMod 2) (β : ℝ) (σ : L → ZMod 2) : ℝ :=
  ∏ p, Real.exp (β * z2Sign (plaqVar inc σ p))

/-- The partition function `Z_β = ∑_σ w_β(σ)`. -/
noncomputable def z2Partition (inc : P → L → ZMod 2) (β : ℝ) : ℝ := ∑ σ, z2Weight inc β σ

/-- The Wilson-loop expectation `⟨W(∂S)⟩_β`. -/
noncomputable def wilsonExpect (inc : P → L → ZMod 2) (β : ℝ) (S : Finset P) : ℝ :=
  (∑ σ, z2Weight inc β σ * z2Sign (∑ l, plaqBoundary inc S l * σ l)) / z2Partition inc β

/-- The string tension `σ_β = -log (tanh β)`. -/
noncomputable def stringTension (β : ℝ) : ℝ := -Real.log (Real.tanh β)

/-- `README.md`, Layer 10, `10.1`: with no 3-cells, `⟨W(∂S)⟩_β = tanh(β)^|S|`. -/
theorem wilsonExpect_eq_tanh_pow {inc : P → L → ZMod 2}
    (hs : Function.Surjective (plaqVar inc)) (β : ℝ) (S : Finset P) :
    wilsonExpect inc β S = Real.tanh β ^ S.card := by
  sorry

/-- `README.md`, Layer 10, `10.1`: the string tension is positive for `β > 0`. -/
theorem stringTension_pos {β : ℝ} (hβ : 0 < β) : 0 < stringTension β := by
  sorry

/-- `README.md`, Layer 10, `10.1`: the area law `⟨W(∂S)⟩_β = exp (-σ_β |S|)`. -/
theorem wilsonExpect_eq_exp {inc : P → L → ZMod 2}
    (hs : Function.Surjective (plaqVar inc)) {β : ℝ} (hβ : 0 < β) (S : Finset P) :
    wilsonExpect inc β S = Real.exp (-(stringTension β * S.card)) := by
  sorry

/-- The high-temperature sum `∑_{γ : ∂γ = c} t^|γ|`. -/
noncomputable def highTempSum (inc : P → L → ZMod 2) (t : ℝ) (c : L → ZMod 2) : ℝ :=
  ∑ γ ∈ (univ : Finset P).powerset with plaqBoundary inc γ = c, t ^ γ.card

/-- `README.md`, Layer 10, `10.2`: the high-temperature expansion of a Wilson loop. -/
theorem wilsonExpect_eq_highTempSum (inc : P → L → ZMod 2) (β : ℝ) (S : Finset P) :
    wilsonExpect inc β S =
      highTempSum inc (Real.tanh β) (plaqBoundary inc S) / highTempSum inc (Real.tanh β) 0 := by
  sorry

/-- Two plaquettes are adjacent when they are distinct and share a link. -/
def PlaqAdj (inc : P → L → ZMod 2) (p q : P) : Prop := p ≠ q ∧ ∃ l, inc p l ≠ 0 ∧ inc q l ≠ 0

/-- A plaquette is a seed of a link configuration `c` when it touches a link of `c`. -/
def IsSeed (inc : P → L → ZMod 2) (c : L → ZMod 2) (p : P) : Prop :=
  ∃ l, c l ≠ 0 ∧ inc p l ≠ 0

open Classical in
/-- `README.md`, Layer 10, `10.4`: uniform area law from a degree bound and a minimal area. -/
theorem wilsonExpect_le_of_minArea {inc : P → L → ZMod 2} {Δ : ℕ}
    (hdeg : ∀ p, #{q | PlaqAdj inc p q} ≤ Δ) {β t' a : ℝ} (hβ : 0 ≤ β)
    (htt' : Real.tanh β ≤ t') (ht' : 0 < t') (ha : 0 ≤ a) (hta : t' * (1 + a) ^ Δ ≤ a)
    (S : Finset P) {m : ℕ}
    (hmin : ∀ γ : Finset P, plaqBoundary inc γ = plaqBoundary inc S → m ≤ γ.card) :
    wilsonExpect inc β S ≤
      (Real.tanh β / t') ^ m * (1 + a) ^ #{p | IsSeed inc (plaqBoundary inc S) p} := by
  sorry

end Z2

/-- The transfer matrix `T_β` of a single Z₂ link on `ℓ²(ℤ/2)`. -/
noncomputable def z2Transfer (β : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![Real.exp β, Real.exp (-β); Real.exp (-β), Real.exp β]

/-- `README.md`, Layer 10, `10.3`: `T_β |+⟩ = 2 cosh β |+⟩`. -/
theorem z2Transfer_mulVec_plus (β : ℝ) :
    z2Transfer β *ᵥ ![1, 1] = (2 * Real.cosh β) • ![(1 : ℝ), 1] := by
  sorry

/-- `README.md`, Layer 10, `10.3`: `T_β |−⟩ = 2 sinh β |−⟩`. -/
theorem z2Transfer_mulVec_minus (β : ℝ) :
    z2Transfer β *ᵥ ![1, -1] = (2 * Real.sinh β) • ![(1 : ℝ), -1] := by
  sorry

/-- `README.md`, Layer 10, `10.3`: `⟨−|T_βⁿ|−⟩ / ⟨+|T_βⁿ|+⟩ = tanh(β)ⁿ`. -/
theorem z2Transfer_correlation (β : ℝ) (n : ℕ) :
    (![1, -1] ⬝ᵥ ((z2Transfer β ^ n) *ᵥ ![1, -1])) /
        (![1, 1] ⬝ᵥ ((z2Transfer β ^ n) *ᵥ ![1, 1])) = Real.tanh β ^ n := by
  sorry

/-- `README.md`, Layer 10, `10.3`: the log-ratio of the two eigenvalues is the string tension. -/
theorem log_cosh_div_sinh_eq_stringTension {β : ℝ} (hβ : 0 < β) :
    Real.log ((2 * Real.cosh β) / (2 * Real.sinh β)) = stringTension β := by
  sorry

/-- `README.md`, Layer 10, `10.3`: `T_β` is positive semidefinite for `β ≥ 0`. -/
theorem z2Transfer_posSemidef {β : ℝ} (hβ : 0 ≤ β) : (z2Transfer β).PosSemidef := by
  sorry

end TauCetiRoadmap.TightBindingDiscreteLatticeAlphaModelDimensionlessGap
