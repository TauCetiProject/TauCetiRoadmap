# Roadmap: Tight-Binding Alpha Model (boundary bit threshold, curvature, and soft-coupling transfer)

**Summary.** This roadmap formalizes the unified discrete-lattice interface of the *Tight-Binding Alpha Model* (downstream consumer of `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` and `HorizonThermodynamicsAndUnruh`, tying together the dimensional bit-gate, continuum curvature limits, boundary-bit cosmological constant, and soft-coupling transfer matrix): (1) the dimensional bit-gate `CM d = coherenceConstantSq d - 1` and available boundary-bit count `bitsAvailable`, restricted to `d ≥ 2`, which vanishes at `d = 2, 3` and opens at `d = 4` (`CM` is the supplier's `massConstantSq`, `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2); (2) the sphere-diameter normal-curvature, Gaussian-curvature, and chord-step limits (`2 / n → 0`, `4 / n² → 0`, `n sin(a / n) → a`) and the boundary-bit cosmological constant `Λ = 3 π / (ℓ² N log 2)` matching the de Sitter horizon area `12 π / Λ = N a₀`; and (3) the dimensionless soft-coupling attenuation `softCoupling κ = 1 / (1 + κ)` and positive semidefinite dark-ring transfer matrix `darkRingTransfer N κ v`. Together, these layers provide a single discrete-lattice / semiclassical-horizon interface combining bit availability, large-diameter continuum convergence, and positive-semidefinite coupling.

**Scope note on novelty.** Classical sphere curvature is used as background geometry. The combined framework (*Tight-Binding Alpha Model* / *Elemental Dimensional Uncertainty*) and its definitions (`bitsAvailable`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`) are **new definitions and results proposed by this roadmap**, formalized directly over `Mathlib`.

## Conventions

- **Dimensional bit-gate.** `Nreal d = (d : ℝ) + 1` is a local abbreviation; with it, `theta d = Real.pi / Nreal d` and `coherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)` are the supplier's definitions (`TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions, where `(d : ℝ) + 1` is written in full), and `CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d` (same roadmap, Conventions and §5.2).
- **Planck bit area and boundary bits.** `planckLengthSq G hbar c = G * hbar / c ^ 3` and `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2` (from `HorizonThermodynamicsAndUnruh`, Conventions and Layer 3), and `bitsAvailable G hbar c d A = if 2 ≤ d ∧ 0 < CM d then ⌊A / bitArea G hbar c⌋₊ else 0`.
- **Curvature and cosmological constant.** `sphereNormalCurvature n = 2 / n` (principal / normal curvature of a 2-sphere of diameter `n`), `sphereGaussianCurvature n = 4 / n²`, `sphereChordStep n a = n * Real.sin (a / n)`, and `cosmologicalConstantBits N ℓ = 3 * Real.pi / (ℓ ^ 2 * (N * Real.log 2))`.
- **Soft-coupling and dark-ring transfer.** `softCoupling κ = 1 / (1 + κ)` and `darkRingTransfer N κ v = softCoupling κ • Matrix.vecMulVec v v`.

## Layer 1: Elemental dimensional uncertainty bit threshold (`BitThreshold`)

### 1.1 Dimensional bit-gate saturation and opening (`CM`)

`CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d`. By `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2 (`massConstantSq_two`, `massConstantSq_three`, and `massConstantSq_pos`), `CM 2 = 0`, `CM 3 = 0`, and `0 < CM d` for all `d ≥ 4`. `CM` is the first of the two gaps of §5.2, the dimensional one (saturation at `d = 2, 3`, opening at `d = 4`); the second gap is its dynamical form, the velocity band of `c` (§3.4–§3.5), which is empty exactly at `d = 2, 3` and non-empty for `d ≥ 4`, where every state moving in the band has positive uncertainty defect. So the gate `0 < CM d` of `bitsAvailable` is also the condition under which lattice transport in the band of `c` cannot reach the Robertson bound.
*Needs:* `TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions and §5.2.

### 1.2 Boundary-bit availability (`one_le_bitsAvailable_four_iff`)

For `0 < G, hbar, c`, prove `1 ≤ bitsAvailable G hbar c 4 A ↔ bitArea G hbar c ≤ A`.
*Needs:* Layer 1.1 (`0 < CM 4` from `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2); `HorizonThermodynamicsAndUnruh`, Conventions and Layer 3 (`planckLengthSq`, `bitArea`).
*Source:* New framework definition combining Layer 1.1 with `HorizonThermodynamicsAndUnruh`.

## Layer 2: Curvature convergence and boundary-bit cosmological constant

### 2.1 Sphere-diameter curvature limits (`tendsto_sphereNormalCurvature`, `tendsto_sphereGaussianCurvature`, `tendsto_sphereChordStep`)

Sanity checks on the large-diameter spherical geometry definitions: prove `Tendsto sphereNormalCurvature atTop (𝓝 0)`, `Tendsto sphereGaussianCurvature atTop (𝓝 0)`, and `Tendsto (fun n => sphereChordStep n a) atTop (𝓝 a)`.
*Source:* Elementary differential/Euclidean geometry over `Mathlib` (`tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`).

### 2.2 Boundary-bit cosmological constant (`cosmologicalConstantBits_pos`, `horizonArea_cosmologicalConstantBits`)

For `1 ≤ N` and `ℓ ≠ 0`, prove `0 < cosmologicalConstantBits N ℓ` (sanity check), and for all `N : ℕ` and `ℓ : ℝ` (with `1 ≤ N` and `ℓ ≠ 0` in the physical reading), prove `12 * Real.pi / cosmologicalConstantBits N ℓ = (N : ℝ) * (4 * ℓ ^ 2 * Real.log 2)` (sanity check).
*Needs:* `HorizonThermodynamicsAndUnruh`, Conventions (`bitAreaOfLength`).
*Source:* *Definition proposed in this roadmap* (no external source; the statements are checks of the stated definitions).

## Layer 3: Soft-coupling attenuation and dark-ring transfer matrix

### 3.1 Soft-coupling bounds (`softCoupling_bounds`)

Sanity check: for `0 ≤ κ`, prove `0 < softCoupling κ ∧ softCoupling κ ≤ 1`.
*Source:* New framework definition (`Tight-Binding Alpha Model`).

### 3.2 Positive semidefiniteness of the dark-ring transfer matrix (`darkRingTransfer_posSemidef`)

For `0 ≤ κ` and `v : Fin N → ℝ`, prove `(darkRingTransfer N κ v).PosSemidef` (sanity check using `Matrix.posSemidef_vecMulVec_self_star` and `Matrix.PosSemidef.smul`).
*Needs:* Layer 3.1 (`0 < softCoupling κ` for `0 ≤ κ`).
*Source:* New framework definition (`Tight-Binding Alpha Model`), proved directly over `Mathlib` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`).

## Scope and ownership

- This roadmap owns the *Tight-Binding Alpha Model* definitions and combined chain targets (`bitsAvailable`, `sphereNormalCurvature`, `sphereGaussianCurvature`, `sphereChordStep`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`).
- `theta`, `coherenceConstantSq`, `CM` (the supplier's `massConstantSq`), `planckLengthSq`, and `bitArea` are the suppliers' definitions (`TightBindingDiscreteLatticeAlphaModelDimensionlessGap` Conventions and §5.2; `HorizonThermodynamicsAndUnruh` Conventions and Layer 3), repeated in `Suggested.lean` solely so the statements elaborate against `Mathlib`; `Nreal` is a local abbreviation for `(d : ℝ) + 1`.
- The identification `12 π / Λ = N (4 ℓ² log 2)` (`cosmologicalConstantBits`) is proposed in this roadmap (no external source); the bit area `4 ℓ² log 2` is supplied by `HorizonThermodynamicsAndUnruh`.

## References

- Standard `Mathlib` analysis and matrix modules (`tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`, `Matrix.posSemidef_vecMulVec_self_star`).
