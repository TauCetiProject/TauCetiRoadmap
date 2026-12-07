# Roadmap: Tight-Binding Alpha Model (boundary bit threshold, curvature, and soft-coupling transfer)

**Summary.** This roadmap formalizes the core mathematical layer of the *Tight-Binding Alpha Model* (originating from the *Elemental Dimensional Uncertainty* principle): (1) the dimensional bit-gate `CM d = CoherenceConstantSq d - 1` and available boundary-bit count `bitsAvailable`, which vanishes at `d = 2, 3` and opens strictly at `d ≥ 4`; (2) the sphere-diameter curvature limits (`2 / n → 0`, `4 / n² → 0`, `n sin(a / n) → a`) and the boundary-bit cosmological constant `Λ = 3 π / (ℓ² N log 2)` matching the de Sitter horizon area `12 π / Λ = N a₀`; and (3) the dimensionless soft-coupling attenuation `softCoupling κ = 1 / (1 + κ)` and positive semidefinite dark-ring transfer matrix `darkRingTransfer N κ v`.

**Scope note on novelty.** Standard physical ingredients (Bekenstein–Hawking bit area `4 ℓ² log 2`, de Sitter area relation `12 π / Λ`, and classical sphere curvature) are used as background conventions up to where standard literature reaches. The combined framework (*Tight-Binding Alpha Model* / *Elemental Dimensional Uncertainty*) and its definitions (`CM`, `bitsAvailable`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`) are **new definitions and results introduced by this roadmap**, formalized directly over `Mathlib`.

## Conventions

- **Dimensional bit-gate.** `Nreal d = (d : ℝ) + 1`, `theta d = Real.pi / Nreal d`, `CoherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)`, `CM d = CoherenceConstantSq d - 1`.
- **Planck bit area and boundary bits.** `planckLenSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c = 4 * planckLenSq G hbar c * Real.log 2`, and `bitsAvailable G hbar c d A = if 0 < CM d then ⌊A / bitArea G hbar c⌋₊ else 0`.
- **Curvature and cosmological constant.** `sphereGeodesicCurvature n = 2 / n`, `sphereGaussianCurvature n = 4 / n²`, `sphereChordStep n a = n * Real.sin (a / n)`, and `cosmologicalConstantBits N ℓ = 3 * Real.pi / (ℓ ^ 2 * (N * Real.log 2))`.
- **Soft-coupling and dark-ring transfer.** `softCoupling κ = 1 / (1 + κ)` and `darkRingTransfer N κ v = Matrix.of fun i j => softCoupling κ * (v i * v j)`.

## Layer 1: Elemental dimensional uncertainty bit threshold (`BitThreshold`)

### 1.1 Saturation at `d = 2, 3` and gate opening at `d = 4` (`CM_two`, `CM_three`, `CM_four_pos`)

Prove `CM 2 = 0`, `CM 3 = 0`, and `0 < CM 4` directly from `CoherenceConstantSq`.
*Source:* New framework definition building on `TightBindingMassConstantAndVelocityThreshold` (`CoherenceConstantSq`).

### 1.2 Boundary-bit availability (`one_le_bitsAvailable_four_iff`)

For `0 < G, hbar, c`, prove `1 ≤ bitsAvailable G hbar c 4 A ↔ bitArea G hbar c ≤ A`.
*Source:* New framework definition combining Layer 1.1 with `HorizonThermodynamicsAndUnruh` (`bitArea`).

## Layer 2: Curvature convergence and boundary-bit cosmological constant

### 2.1 Sphere-diameter curvature limits (`tendsto_sphereGeodesicCurvature`, `tendsto_sphereGaussianCurvature`, `tendsto_sphereChordStep`)

Prove `Tendsto sphereGeodesicCurvature atTop (𝓝 0)`, `Tendsto sphereGaussianCurvature atTop (𝓝 0)`, and `Tendsto (fun n => sphereChordStep n a) atTop (𝓝 a)`.
*Source:* Elementary differential/Euclidean geometry over `Mathlib` (`Real.hasDerivAt_sin`).

### 2.2 Boundary-bit cosmological constant (`cosmologicalConstantBits_pos`, `horizonArea_cosmologicalConstantBits`)

For `1 ≤ N` and `ℓ ≠ 0`, prove `0 < cosmologicalConstantBits N ℓ` and `12 * Real.pi / cosmologicalConstantBits N ℓ = (N : ℝ) * (4 * ℓ ^ 2 * Real.log 2)`.
*Source:* New framework identity matching Bekenstein–Hawking bit area (`HorizonThermodynamicsAndUnruh`) with de Sitter horizon area `12 π / Λ`.

## Layer 3: Soft-coupling attenuation and dark-ring transfer matrix

### 3.1 Soft-coupling bounds (`softCoupling_bounds`)

For `0 ≤ κ`, prove `0 < softCoupling κ ∧ softCoupling κ ≤ 1`.
*Source:* New framework definition (`Tight-Binding Alpha Model`).

### 3.2 Symmetry and positive semidefiniteness of the dark-ring transfer matrix (`darkRingTransfer_posSemidef`)

For `0 ≤ κ` and `v, x : Fin N → ℝ`, prove `(darkRingTransfer N κ v).IsHermitian ∧ 0 ≤ x ⬝ᵥ ((darkRingTransfer N κ v) *ᵥ x)`.
*Source:* New framework definition (`Tight-Binding Alpha Model`), proved directly over `Mathlib` (`Matrix.IsHermitian`).

## Scope and ownership

- This roadmap owns the *Tight-Binding Alpha Model* definitions and theorems (`CM`, `bitsAvailable`, `sphereGeodesicCurvature`, `sphereGaussianCurvature`, `sphereChordStep`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`) formalized over `Mathlib`.
- It explicitly distinguishes standard background ingredients (Bekenstein–Hawking bit area, de Sitter horizon area `12 π / Λ`) from the framework-specific definitions and results introduced here.
- Upstream suppliers: `TightBindingMassConstantAndVelocityThreshold` (dimensionless mass constant `CoherenceConstantSq`), `HorizonThermodynamicsAndUnruh` (`planckLengthSq`, `bitArea`, boundary-bit area law).

## References

- J. D. Bekenstein, *Black holes and entropy*, Phys. Rev. D 7 (1973), 2333–2346 (background bit-area quantization).
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751 (de Sitter horizon area `12 π / Λ`).
- Standard `Mathlib` analysis and matrix modules (`Real.hasDerivAt_sin`, `Matrix.IsHermitian`).
