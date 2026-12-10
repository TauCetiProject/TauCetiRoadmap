module

public import Mathlib
public import TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum

/-!
# Tight-Binding Alpha Model: boundary bit threshold, curvature, and soft-coupling transfer

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
definitions and targets against Mathlib and Tau Ceti, with proofs left as `sorry`. Every supplier
definition used here (the full list is the second bullet of the README's Scope and ownership
section: `theta`, `coherenceConstantSq`, `CM`, `chainSpectralGap`, `stringTension`, `openChainAdj`,
`pathSublattice`, `staggeredPathHamiltonian`, `maxCurrent`, `tauStep`, `planckLengthSq`,
`bitArea`, `areaEntropy`, `horizonBitEnergy`, `unruhTemperature`, `areaChange`, `heat`,
`Clausius` and `bitEta`, and for Layer 5 `openHamiltonian`, `positionOp`, `expectation`,
`variance` and `modeOneState`) is redeclared locally only so the file elaborates against Mathlib
and Tau Ceti; `Nreal` is a local abbreviation.
-/

@[expose] public section

namespace TauCetiRoadmap.TightBindingAlphaModel

open Real Filter Matrix
open scoped Topology InnerProductSpace

/-! ## Layer 1: Elemental dimensional uncertainty bit threshold (`CM` and `bitsAvailable`) -/

/-- Local abbreviation for `(d : ℝ) + 1`, which the supplier
`TightBindingCoherenceConstant` writes in full. -/
noncomputable def Nreal (d : ℕ) : ℝ := (d : ℝ) + 1

/-- Fundamental standing-wave angle `θ_d = π / (d + 1)` (supplier:
`TightBindingCoherenceConstant`). -/
noncomputable def theta (d : ℕ) : ℝ := Real.pi / Nreal d

/-- Squared dimensionless mass constant `C_N(d)²` of the `d`-site open chain (supplier:
`TightBindingCoherenceConstant`). -/
noncomputable def coherenceConstantSq (d : ℕ) : ℝ :=
  2 * ((d : ℝ) - 1) / (Nreal d * Real.cos (theta d) ^ 2) *
    (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)

/-- Dimensional bit-gate `CM d = coherenceConstantSq d - 1`: the supplier's `massConstantSq d`
(`TightBindingCoherenceConstant`, §2.2). -/
noncomputable def CM (d : ℕ) : ℝ := coherenceConstantSq d - 1

/-- Squared Planck length `ℓ_P² = G ħ / c³` (supplier: `HorizonThermodynamicsAndUnruh`). -/
noncomputable def planckLengthSq (G hbar c : ℝ) : ℝ := G * hbar / c ^ 3

/-- Area of one boundary bit `a₀ = 4 ℓ_P² log 2` (supplier: `HorizonThermodynamicsAndUnruh`). -/
noncomputable def bitArea (G hbar c : ℝ) : ℝ := 4 * planckLengthSq G hbar c * Real.log 2

/-- Number of boundary bits available on area `A` when `2 ≤ d` and the dimensional gate
`0 < CM d` is open. -/
noncomputable def bitsAvailable (G hbar c : ℝ) (d : ℕ) (A : ℝ) : ℕ :=
  if 2 ≤ d ∧ 0 < CM d then ⌊A / bitArea G hbar c⌋₊ else 0

/-- `README.md`, Layer 1, `1.2`: for `4 ≤ d`, at least one boundary bit is available iff
`bitArea G hbar c ≤ A`. -/
theorem one_le_bitsAvailable_iff {G hbar c : ℝ} (hG : 0 < G) (hhb : 0 < hbar) (hc : 0 < c)
    {d : ℕ} (hd : 4 ≤ d) (A : ℝ) :
    1 ≤ bitsAvailable G hbar c d A ↔ bitArea G hbar c ≤ A := by
  sorry

/-- `README.md`, Layer 1, `1.2` (sanity check): the instance `d = 4` of
`one_le_bitsAvailable_iff`. -/
theorem one_le_bitsAvailable_four_iff {G hbar c : ℝ} (hG : 0 < G) (hhb : 0 < hbar) (hc : 0 < c)
    (A : ℝ) :
    1 ≤ bitsAvailable G hbar c 4 A ↔ bitArea G hbar c ≤ A := by
  sorry

/-! ## Layer 2: Curvature convergence and boundary-bit cosmological constant -/

/-- Principal (normal) curvature `2 / n` of a 2-sphere of diameter `n`. -/
noncomputable def sphereNormalCurvature (n : ℕ) : ℝ := 2 / (n : ℝ)

/-- Gaussian curvature `4 / n²` of a 2-sphere of diameter `n`. -/
noncomputable def sphereGaussianCurvature (n : ℕ) : ℝ := 4 / (n : ℝ) ^ 2

/-- Chord step `n * sin (a / n)` on a 2-sphere of diameter `n`. -/
noncomputable def sphereChordStep (n : ℕ) (a : ℝ) : ℝ := (n : ℝ) * Real.sin (a / (n : ℝ))

/-- `README.md`, Layer 2, `2.1` (sanity check): normal curvature tends to `0` as `n → ∞`. -/
theorem tendsto_sphereNormalCurvature :
    Tendsto sphereNormalCurvature atTop (𝓝 0) := by
  sorry

/-- `README.md`, Layer 2, `2.1` (sanity check): Gaussian curvature tends to `0` as `n → ∞`. -/
theorem tendsto_sphereGaussianCurvature :
    Tendsto sphereGaussianCurvature atTop (𝓝 0) := by
  sorry

/-- `README.md`, Layer 2, `2.1`: chord step `n * sin (a / n)` converges to `a`. -/
theorem tendsto_sphereChordStep (a : ℝ) :
    Tendsto (fun n : ℕ => sphereChordStep n a) atTop (𝓝 a) := by
  sorry

/-- Effective cosmological constant `Λ = 3 π / (ℓ² N log 2)` fixed by `N` boundary bits. -/
noncomputable def cosmologicalConstantBits (N : ℕ) (ℓ : ℝ) : ℝ :=
  3 * Real.pi / (ℓ ^ 2 * ((N : ℝ) * Real.log 2))

/-- `README.md`, Layer 2, `2.2` (sanity check): strict positivity of `cosmologicalConstantBits`
for `1 ≤ N` and `ℓ ≠ 0`. -/
theorem cosmologicalConstantBits_pos {N : ℕ} (hN : 1 ≤ N) {ℓ : ℝ} (hℓ : ℓ ≠ 0) :
    0 < cosmologicalConstantBits N ℓ := by
  sorry

/-- `README.md`, Layer 2, `2.2` (sanity check): the de Sitter horizon area `12 π / Λ` equals
the `N`-bit boundary area `N * (4 ℓ² log 2)`. -/
theorem horizonArea_cosmologicalConstantBits (N : ℕ) (ℓ : ℝ) :
    12 * Real.pi / cosmologicalConstantBits N ℓ = (N : ℝ) * (4 * ℓ ^ 2 * Real.log 2) := by
  sorry

/-! ## Layer 3: Soft-coupling attenuation and dark-ring transfer matrix -/

/-- Soft-coupling attenuation factor `1 / (1 + κ)` for dimensionless coupling `κ ≥ 0`. -/
noncomputable def softCoupling (κ : ℝ) : ℝ := 1 / (1 + κ)

/-- `README.md`, Layer 3, `3.1` (sanity check): for `0 ≤ κ`, `0 < softCoupling κ ≤ 1`. -/
theorem softCoupling_bounds {κ : ℝ} (hκ : 0 ≤ κ) :
    0 < softCoupling κ ∧ softCoupling κ ≤ 1 := by
  sorry

/-- Maximal group velocity of the open chain (supplier:
`OpenTightBindingChain`, Conventions). -/
noncomputable def maxCurrent (t a : ℝ) (N : ℕ) : ℝ :=
  2 * |a * t| * Real.cos (Real.pi / ((N : ℝ) + 1))

/-- Effective mass `m* = 1 / (2 t a²)` of the band at `k = 0` (`ħ = 1`). -/
noncomputable def effMass (t a : ℝ) : ℝ := 1 / (2 * t * a ^ 2)

/-- Gravitational coupling `α_G = G m*² / c` with `c = maxCurrent` (`ħ = 1`), that is
`(m* / m_P)²`. -/
noncomputable def gravitationalCoupling (G t a : ℝ) (N : ℕ) : ℝ :=
  G * effMass t a ^ 2 / maxCurrent t a N

/-- `README.md`, Layer 3, `3.3`: the Planck-scale coupling is positive. -/
theorem gravitationalCoupling_pos {G t a : ℝ} {N : ℕ} (hG : 0 < G) (ht : 0 < t) (ha : a ≠ 0)
    (hN : 2 ≤ N) : 0 < gravitationalCoupling G t a N := by
  sorry

/-- `README.md`, Layer 3, `3.3`: the soft coupling of the Planck-scale coupling is a strict
attenuation. -/
theorem softCoupling_gravitationalCoupling_mem_Ioo {G t a : ℝ} {N : ℕ} (hG : 0 < G) (ht : 0 < t)
    (ha : a ≠ 0) (hN : 2 ≤ N) :
    softCoupling (gravitationalCoupling G t a N) ∈ Set.Ioo 0 1 := by
  sorry

/-- Dark-ring transfer matrix `softCoupling κ • vecMulVec v v` on an index type `ι`: the
attenuated rank-one coupling through the mode `v`, not the transfer matrix of a recursion. -/
noncomputable def darkRingTransfer {ι : Type*} (κ : ℝ) (v : ι → ℝ) : Matrix ι ι ℝ :=
  softCoupling κ • Matrix.vecMulVec v v

/-- `README.md`, Layer 3, `3.2` (sanity check): `darkRingTransfer κ v` is positive
semidefinite for `0 ≤ κ`. -/
theorem posSemidef_darkRingTransfer {ι : Type*} {κ : ℝ} (hκ : 0 ≤ κ) (v : ι → ℝ) :
    (darkRingTransfer κ v).PosSemidef := by
  sorry

/-! ## Layer 4: The closing chain on the finite discrete lattice -/

/-- Spectral gap of the open chain in units of `|t|` (supplier:
`TightBindingCoherenceConstant`, §2.1). -/
noncomputable def chainSpectralGap (N : ℕ) : ℝ :=
  2 * Real.cos (Real.pi / ((N : ℝ) + 1)) - 2 * Real.cos (2 * Real.pi / ((N : ℝ) + 1))

/-- String tension `-log (tanh β)` of the Z₂ lattice gauge field (supplier:
`LatticeTransferMatrixZ2Gauge`, §2.1). -/
noncomputable def stringTension (β : ℝ) : ℝ := -Real.log (Real.tanh β)

/-- Total lattice gap: the minimum of the chain gap, the dimensional gap `CM d` and the
string tension, that is the supplier's `latticeUnifiedGap N d`
(`TightBindingCoherenceConstant` §2.3) together with the string tension. -/
noncomputable def latticeTotalGap (N d : ℕ) (β : ℝ) : ℝ :=
  min (chainSpectralGap N) (min (CM d) (stringTension β))

/-- Adjacency matrix of the open chain (supplier:
`OpenTightBindingChain`, Conventions). -/
noncomputable def openChainAdj (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  (SimpleGraph.pathGraph N).adjMatrix ℝ

/-- Sublattice sign `diagonal ((-1) ^ x)` of the path (supplier:
`StaggeredMassBipartiteLattices`, Conventions). -/
noncomputable def pathSublattice (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.diagonal fun x => (-1) ^ (x : ℕ)

/-- Open chain with staggered (Kogut–Susskind) mass `m` (supplier:
`StaggeredMassBipartiteLattices`, Conventions). -/
noncomputable def staggeredPathHamiltonian (t m : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  m • pathSublattice N - t • openChainAdj N

/-- Step time of the open chain (supplier:
`OpenTightBindingChain`, Conventions). -/
noncomputable def tauStep (t : ℝ) (N : ℕ) : ℝ :=
  1 / (2 * |t| * Real.cos (Real.pi / ((N : ℝ) + 1)))

/-- Area-law entropy `S(A) = k_B c³ A / (4 G ħ)` (supplier: `HorizonThermodynamicsAndUnruh`). -/
noncomputable def areaEntropy (kB G hbar c A : ℝ) : ℝ := kB * c ^ 3 * A / (4 * G * hbar)

/-- Energy `H c³ a₀ / (8 π G)` of one horizon bit (supplier: `HorizonThermodynamicsAndUnruh`). -/
noncomputable def horizonBitEnergy (G hbar c H : ℝ) : ℝ :=
  H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c

/-- Unruh temperature `κ / (2π)` (supplier: `HorizonThermodynamicsAndUnruh`, 1.3). -/
noncomputable def unruhTemperature (κ : ℝ) : ℝ := κ / (2 * Real.pi)

/-- Area change of a light sheet (supplier: `HorizonThermodynamicsAndUnruh`, Layer 4). -/
noncomputable def areaChange (Rkk A l₀ : ℝ) : ℝ := ∫ l in l₀..0, (-Rkk * l) * A

/-- Heat through a light sheet (supplier: `HorizonThermodynamicsAndUnruh`, Layer 4). -/
noncomputable def heat (κ Tkk A l₀ : ℝ) : ℝ := ∫ l in l₀..0, κ * (-l) * Tkk * A

/-- Clausius relation on a light sheet (supplier: `HorizonThermodynamicsAndUnruh`, Layer 4). -/
def Clausius (η κ Rkk Tkk A l₀ : ℝ) : Prop :=
  heat κ Tkk A l₀ = unruhTemperature κ * (η * areaChange Rkk A l₀)

/-- Bit area law `log 2 / a²` (supplier: `HorizonThermodynamicsAndUnruh`, Layer 4). -/
noncomputable def bitEta (a : ℝ) : ℝ := Real.log 2 / a ^ 2

/-- `README.md`, Layer 4, `4.1`: for `4 ≤ d` the dimensional gap lies in
`[(94 - 42 √5) / 5, π² / 3 - 3)`. -/
theorem CM_mem_Ico {d : ℕ} (hd : 4 ≤ d) :
    (94 - 42 * Real.sqrt 5) / 5 ≤ CM d ∧ CM d < Real.pi ^ 2 / 3 - 3 := by
  sorry

/-- `README.md`, Layer 4, `4.2`: the total lattice gap is positive. -/
theorem latticeTotalGap_pos {N d : ℕ} (hN : 2 ≤ N) (hd : 4 ≤ d) {β : ℝ} (hβ : 0 < β) :
    0 < latticeTotalGap N d β := by
  sorry

/-- `README.md`, Layer 4, `4.3`: the closing chain of the model on the finite discrete
lattice. -/
theorem tightBindingAlphaModel_closing
    {kB G hbar c H A ℓ a t m v β κs Rkk Tkk As l₀ : ℝ} {N d K n : ℕ}
    (hG : 0 < G) (hhb : 0 < hbar) (hc : 0 < c) (hH : 0 < H)
    (hArea : bitArea G hbar c ≤ A) (hN : 2 ≤ N) (hd : 4 ≤ d) (hβ : 0 < β) (ht : 0 < t)
    (hv : 0 < v) (hvc : v ≤ maxCurrent t a N) (ha : a ≠ 0)
    (hbit : a ^ 2 = 4 * ℓ ^ 2 * Real.log 2) (hκs : κs ≠ 0) (hAs : As ≠ 0) (hl₀ : l₀ ≠ 0) :
    (0 < CM d ∧ 1 ≤ bitsAvailable G hbar c d A) ∧
    (areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2 ∧
      0 < horizonBitEnergy G hbar c H) ∧
    (Tendsto sphereNormalCurvature atTop (𝓝 0) ∧
      Tendsto (fun k : ℕ => sphereChordStep k a) atTop (𝓝 a)) ∧
    12 * Real.pi / cosmologicalConstantBits K ℓ = (K : ℝ) * (4 * ℓ ^ 2 * Real.log 2) ∧
    0 < latticeTotalGap N d β ∧
    (∀ (E : ℝ) (w : Fin N → ℝ), w ≠ 0 →
      staggeredPathHamiltonian t m N *ᵥ w = E • w → |m| ≤ |E|) ∧
    (n : ℝ) * tauStep t N ≤ n * |a| / v ∧
    (Clausius (bitEta a) κs Rkk Tkk As l₀ ↔ Rkk = 8 * Real.pi * ℓ ^ 2 * Tkk) ∧
    softCoupling (gravitationalCoupling G t a N) ∈ Set.Ioo 0 1 ∧
    2 * Real.pi * a ^ 2 = 8 * Real.pi * ℓ ^ 2 * Real.log 2 := by
  sorry

/-! ## Layer 5: The Dirac form of the open chain and the meaning of `C_N(d)` -/

/-- Open tight-binding Hamiltonian `-t · A(P_N)` (supplier: `OpenTightBindingChain`). -/
noncomputable def openHamiltonian (t : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  (-t) • openChainAdj N

/-- Position observable `a (i + 1)` on `ℓ²(Fin N)` (supplier: `OpenTightBindingChain`). -/
noncomputable def positionOp (a : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.diagonal fun i : Fin N => a * ((i : ℝ) + 1)

/-- Expectation value `⟨ψ, A ψ⟩` (supplier: `OpenTightBindingChain`). -/
noncomputable def expectation {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ)
    (ψ : EuclideanSpace ℝ (Fin N)) : ℝ :=
  ⟪ψ, WithLp.toLp 2 (A *ᵥ ψ.ofLp)⟫_ℝ

/-- Variance `⟨ψ, A² ψ⟩ - ⟨ψ, A ψ⟩²` (supplier: `OpenTightBindingChain`). -/
noncomputable def variance {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ)
    (ψ : EuclideanSpace ℝ (Fin N)) : ℝ :=
  expectation (A ^ 2) ψ - (expectation A ψ) ^ 2

/-- Normalized fundamental transport mode (supplier: `OpenTightBindingChain`). -/
noncomputable def modeOneState (d : ℕ) : EuclideanSpace ℝ (Fin d) :=
  (‖WithLp.toLp 2 (TauCeti.pathSinVec d 1)‖⁻¹ : ℝ) • WithLp.toLp 2 (TauCeti.pathSinVec d 1)

/-- `README.md`, Layer 5, `5.1`: bridge tying `coherenceConstantSq d` to the normalized
mode-1 position variance `variance (positionOp a d) (modeOneState d) / a ^ 2`. -/
theorem coherenceConstantSq_eq_variance {d : ℕ} (hd : 2 ≤ d) {a : ℝ} (ha : a ≠ 0) :
    coherenceConstantSq d =
      4 * ((d : ℝ) - 1) * Real.sin (theta d) ^ 2 / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) *
        (variance (positionOp a d) (modeOneState d) / a ^ 2) := by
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

/-- `README.md`, Layer 5, `5.2`: position and transport close on the Hamiltonian,
`[X, J] = -i a² H`. -/
theorem positionOpC_mul_currentOp_sub (t a : ℝ) (d : ℕ) :
    positionOpC a d * currentOp t a d - currentOp t a d * positionOpC a d =
      (-(Complex.I * (a : ℂ) ^ 2)) • openHamiltonianC t d := by
  sorry

/-- `README.md`, Layer 5, `5.2`: Robertson for discrete position and transport in the fundamental
mode, `⟨(ΔX)²⟩ ⟨(ΔJ)²⟩ ≥ ¼ |⟨[X, J]⟩|² = (a · maxCurrent / 2)²`, for `2 ≤ d`. (At `d = 0` the
right side is an empty sum while `maxCurrent t a 0 = -2 |a t|`, so the bound fails there.) -/
theorem robertson_position_current_modeOne {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    (a * maxCurrent t a d / 2) ^ 2 ≤
      diracVariance (positionOpC a d) (modeOneVec d) *
        diracVariance (currentOp t a d) (modeOneVec d) := by
  sorry

/-- `README.md`, Layer 5, `5.2`: the Robertson ratio of discrete position and transport in the
fundamental mode is `C_N(d)²`. -/
theorem diracVariance_mul_diracVariance_modeOne {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    diracVariance (positionOpC a d) (modeOneVec d) *
        diracVariance (currentOp t a d) (modeOneVec d) =
      coherenceConstantSq d * (a * maxCurrent t a d / 2) ^ 2 := by
  sorry

/-- The maximal-current state `ψ_x = iˣ (modeOneVec d)_x` on `ℂ^d`. -/
noncomputable def maxCurrentVec (d : ℕ) : Fin d → ℂ :=
  fun x => Complex.I ^ (x : ℕ) * modeOneVec d x

/-- `README.md`, Layer 5, `5.3`: the maximal-current state carries the lattice speed limit. -/
theorem abs_diracExpect_currentOp_maxCurrentVec {d : ℕ} (hd : 2 ≤ d) (t a : ℝ) :
    |(diracExpect (currentOp t a d) (maxCurrentVec d)).re| = maxCurrent t a d := by
  sorry

/-- `README.md`, Layer 5, `5.3`: in the maximal-current state the energy–position variance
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

/-- `README.md`, Layer 5, `5.3`: entering the velocity band forces an uncertainty defect. -/
theorem uncertaintyDefect_pos_of_mem_velocityBand {t a : ℝ} {d : ℕ} {ψ : Fin d → ℂ}
    (hψ : star ψ ⬝ᵥ ψ = 1)
    (hv : |(diracExpect (currentOp t a d) ψ).re| ∈ velocityBand t a d) :
    0 < uncertaintyDefect t a d ψ := by
  sorry

/-- `README.md`, Layer 5, `5.3`: at `d = 2, 3` the velocity band is empty. -/
theorem velocityBand_eq_empty (t a : ℝ) {d : ℕ} (hd : d = 2 ∨ d = 3) :
    velocityBand t a d = ∅ := by
  sorry

/-- `README.md`, Layer 5, `5.3`: from `d = 4` on the velocity band contains the speed limit. -/
theorem maxCurrent_mem_velocityBand {t a : ℝ} (ht : t ≠ 0) (ha : a ≠ 0) {d : ℕ} (hd : 4 ≤ d) :
    maxCurrent t a d ∈ velocityBand t a d := by
  sorry

/-- `README.md`, Layer 5, `5.3`: at `d = 4` the threshold is at least `3/2 |a t|`, so the band
lies in `(3/2 |a t|, φ |a t|]`. -/
theorem three_div_two_mul_abs_le_speedThreshold (t a : ℝ) :
    3 / 2 * |a * t| ≤ speedThreshold t a 4 := by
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

/-- `README.md`, Layer 5, `5.4` (sanity check of the definitions): operators on different axes
of the cube commute. -/
theorem alongX_mul_alongY_comm {N : ℕ} (A B : Matrix (Fin N) (Fin N) ℂ) :
    alongX A * alongY B = alongY B * alongX A := by
  sorry

/-- `README.md`, Layer 5, `5.4`: along each axis, the fundamental mode of the cube has the
Robertson ratio `C_N(N)²` of the chain. -/
theorem diracVariance_alongX_modeOne {N : ℕ} (hN : 2 ≤ N) (t a : ℝ) :
    diracVariance (alongX (positionOpC a N)) (cubeModeOneVec N) *
        diracVariance (alongX (currentOp t a N)) (cubeModeOneVec N) =
      coherenceConstantSq N * (a * maxCurrent t a N / 2) ^ 2 := by
  sorry

end TauCetiRoadmap.TightBindingAlphaModel
