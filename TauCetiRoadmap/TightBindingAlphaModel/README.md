# Roadmap: Tight-Binding Alpha Model (boundary bit threshold, curvature, and soft-coupling transfer)

**Summary.** This roadmap formalizes the unified discrete-lattice interface of the *Tight-Binding Alpha Model* (downstream consumer of `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` and `HorizonThermodynamicsAndUnruh`, tying together the dimensional bit-gate, continuum curvature limits, boundary-bit cosmological constant, and soft-coupling transfer matrix): (1) the dimensional bit-gate `CM d = coherenceConstantSq d - 1` and available boundary-bit count `bitsAvailable`, restricted to `d ≥ 2`, which vanishes at `d = 2, 3` and opens at `d = 4` (`CM` is the supplier's `massConstantSq`, `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2); (2) the sphere-diameter normal-curvature, Gaussian-curvature, and chord-step limits (`2 / n → 0`, `4 / n² → 0`, `n sin(a / n) → a`) and the boundary-bit cosmological constant `Λ = 3 π / (ℓ² N log 2)` matching the de Sitter horizon area `12 π / Λ = N a₀`; (3) the dimensionless soft-coupling attenuation `softCoupling κ = 1 / (1 + κ)`, the positive semidefinite dark-ring transfer matrix `darkRingTransfer κ v`, and the soft coupling at the Planck scale; and (4) the closing chain on the finite discrete lattice: the uniform floor `(94 - 42√5) / 5 ≤ CM d < π² / 3 - 3` of the dimensional gap for every `d ≥ 4`, the total lattice gap `latticeTotalGap N d β = min (chainSpectralGap N) (min (CM d) (stringTension β)) > 0`, and one statement joining the bit gate, the horizon bit, the curvature limits, the boundary-bit cosmological constant, the total lattice gap, the staggered-mass bound, the step bound, Einstein's coupling from the bit (Clausius), the Planck-scale soft coupling, and the assumed common scale of the lattice spacing and the bit. Together, these layers provide a single discrete-lattice / semiclassical-horizon interface combining bit availability, large-diameter continuum convergence, and positive-semidefinite coupling.

**Scope note on novelty.** Classical sphere curvature is used as background geometry. The combined framework (*Tight-Binding Alpha Model* / *Elemental Dimensional Uncertainty*) and its definitions (`bitsAvailable`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`) are **new definitions and results proposed by this roadmap**, formalized directly over `Mathlib`.

## Conventions

- **Dimensional bit-gate.** `Nreal d = (d : ℝ) + 1` is a local abbreviation; with it, `theta d = Real.pi / Nreal d` and `coherenceConstantSq d = 2 * (d - 1) / (Nreal d * Real.cos (theta d) ^ 2) * (((Nreal d ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)` are the supplier's definitions (`TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions, where `(d : ℝ) + 1` is written in full), and `CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d` (same roadmap, Conventions and §5.2).
- **Planck bit area and boundary bits.** `planckLengthSq G hbar c = G * hbar / c ^ 3` and `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2` (from `HorizonThermodynamicsAndUnruh`, Conventions and Layer 3), and `bitsAvailable G hbar c d A = if 2 ≤ d ∧ 0 < CM d then ⌊A / bitArea G hbar c⌋₊ else 0`.
- **Curvature and cosmological constant.** `sphereNormalCurvature n = 2 / n` (principal / normal curvature of a 2-sphere of diameter `n`), `sphereGaussianCurvature n = 4 / n²`, `sphereChordStep n a = n * Real.sin (a / n)`, and `cosmologicalConstantBits N ℓ = 3 * Real.pi / (ℓ ^ 2 * (N * Real.log 2))`.
- **Soft-coupling and dark-ring transfer.** `softCoupling κ = 1 / (1 + κ)` and, on an index type `ι` and for `v : ι → ℝ`, `darkRingTransfer κ v = softCoupling κ • Matrix.vecMulVec v v`: the attenuated rank-one coupling through the single mode `v` (rank at most one; for `0 ≤ κ`, exactly one when `v ≠ 0`, while at `κ = -1` the junk value `softCoupling (-1) = 0` makes it the zero matrix). It is not the transfer matrix `(ψ (n + 1), ψ n) ↦ (ψ (n + 2), ψ (n + 1))` of a one-dimensional recursion, which is invertible; for `v ≠ 0` and at least two indices it is singular.

## Layer 1: Elemental dimensional uncertainty bit threshold (`BitThreshold`)

### 1.1 Dimensional bit-gate saturation and opening (`CM`)

`CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d`. By `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2 (`massConstantSq_two`, `massConstantSq_three`, and `massConstantSq_pos`), `CM 2 = 0`, `CM 3 = 0`, and `0 < CM d` for all `d ≥ 4`. `CM` is the first of the two gaps of §5.2, the dimensional one (saturation at `d = 2, 3`, opening at `d = 4`); the second gap is its dynamical form, the velocity band of `c` (§3.5), which, for `2 ≤ d` and `t, a ≠ 0`, is empty exactly at `d = 2, 3` and non-empty for `d ≥ 4`, where every state moving in the band has positive uncertainty defect. So, for `2 ≤ d` and `t, a ≠ 0`, the gate `0 < CM d` of `bitsAvailable` is also the condition under which lattice transport in the band of `c` cannot reach the Robertson bound (at `a = 0` the band is empty for every `d`: the speed limit is `0`).
*Needs:* `TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions, §3.5 and §5.2.

### 1.2 Boundary-bit availability (`one_le_bitsAvailable_iff`, `one_le_bitsAvailable_four_iff`)

For `0 < G, hbar, c` and `4 ≤ d`, prove `1 ≤ bitsAvailable G hbar c d A ↔ bitArea G hbar c ≤ A`, and its instance `d = 4`.
*Needs:* Layer 1.1 (`0 < CM d` for `4 ≤ d` from `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.2); `HorizonThermodynamicsAndUnruh`, Conventions and Layer 3 (`planckLengthSq`, `bitArea`).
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

### 3.2 Positive semidefiniteness of the dark-ring transfer matrix (`posSemidef_darkRingTransfer`)

For `0 ≤ κ`, an index type `ι` and `v : ι → ℝ`, prove `(darkRingTransfer κ v).PosSemidef` (sanity check). For finite `ι` this is `Matrix.posSemidef_vecMulVec_self_star` (stated under `[Finite n]` at the pin) and `Matrix.PosSemidef.smul`; for a general `ι`, `Matrix.PosSemidef` quantifies over finitely supported `x`, and the quadratic form is `softCoupling κ * (∑ i, x i * v i) ^ 2 ≥ 0`.
*Needs:* Layer 3.1 (`0 < softCoupling κ` for `0 ≤ κ`).
*Source:* New framework definition (`Tight-Binding Alpha Model`), proved directly over `Mathlib` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`).

### 3.3 The soft coupling at the Planck scale (`gravitationalCoupling_pos`, `softCoupling_gravitationalCoupling_mem_Ioo`)

The band `E(k) = E₀ - 2 t cos (k a)` of the chain has curvature `2 t a²` at `k = 0`, so its effective mass is `effMass t a = 1 / (2 * t * a ^ 2)` (`ħ = 1`). With the lattice speed limit `maxCurrent t a N` as the speed `c`, the gravitational coupling is `gravitationalCoupling G t a N = G * effMass t a ^ 2 / maxCurrent t a N`, that is `G m*² / (ħ c) = (m* / m_P)²`: the dimensionless coupling of the band mass at the Planck scale. For `0 < G`, `0 < t`, `a ≠ 0` and `2 ≤ N`, prove `0 < gravitationalCoupling G t a N` and `softCoupling (gravitationalCoupling G t a N) ∈ Set.Ioo 0 1`: the soft coupling of 3.1, fed with the Planck-scale coupling, is a strict attenuation.
*Needs:* 3.1; `TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions (`maxCurrent`).
*Source:* `naype888-cloud/Proper-Time-General-Relativity` (Apache 2.0), `Mass.lean` (`ProperTimeGR.effMass_eq`, `ProperTimeGR.gravitationalCoupling_pos`), formalized over Mathlib and Physlib `TightBindingChain`.

## Layer 4: The closing chain on the finite discrete lattice

Every object of this layer is a finite matrix or a real number attached to a finite chain of `N` sites, a finite Hilbert space `ℂ^d`, or a finite plaquette complex. No continuum limit is taken and no statement on `ℝ⁴` or Minkowski space is made; `N → ∞` means `N` finite and as large as one likes.

### 4.1 Uniform floor of the dimensional gap (`CM_mem_Ico`)

For `4 ≤ d`, prove `(94 - 42 * Real.sqrt 5) / 5 ≤ CM d ∧ CM d < Real.pi ^ 2 / 3 - 3`. The dimensional gap is algebraic and dimensionless: it vanishes at `d = 2, 3` (1.1), opens at `d = 4` with the value `CM 4 = (94 - 42√5) / 5 ≈ 0.017`, and for every larger `d` it stays at least `CM 4` and below `π² / 3 - 3 ≈ 0.290`, the value approached but never reached as `d` grows.
*Needs:* `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §3.2 (`coherenceConstantSq_strictMonoOn`, `one_lt_coherenceConstantSq_lt`) and §5.2 (`massConstantSq_four_eq`).
*Proof sketch:* `CM 4 ≤ CM d` by strict monotonicity on `{d | 3 ≤ d}`; the upper bound is `coherenceConstantSq d < π² / 3 - 2` minus `1`.

### 4.2 The total lattice gap (`latticeTotalGap_pos`)

Define `latticeTotalGap N d β = min (chainSpectralGap N) (min (CM d) (stringTension β))`: the spectral gap of the open chain (in units of `|t|`), the dimensional gap, and the string tension of the Z₂ lattice gauge field, which is the log-ratio of the two eigenvalues of its transfer matrix. By associativity of `min` it is the supplier's `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d)` of §5.3, together with the string tension: `latticeTotalGap N d β = min (latticeUnifiedGap N d) (stringTension β)`. For `2 ≤ N`, `4 ≤ d` and `0 < β`, prove `0 < latticeTotalGap N d β`.
Only the dimensional component has a floor uniform in `N` (4.1); `chainSpectralGap N` tends to `0` as `N` grows.
*Needs:* `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §5.1 (`chainSpectralGap_pos`), §5.2 (`massConstantSq_pos`), §5.3 (`latticeUnifiedGap_pos`) and §10.1, §10.3 (`stringTension_pos`, `log_cosh_div_sinh_eq_stringTension`).

### 4.3 The closing chain (`tightBindingAlphaModel_closing`)

For `0 < G, hbar, c, H`, `bitArea G hbar c ≤ A`, `2 ≤ N`, `4 ≤ d`, `0 < β`, `0 < t`, `a ≠ 0`, `0 < v ≤ maxCurrent t a N`, a lattice spacing equal to the side of one bit, `a ^ 2 = 4 * ℓ ^ 2 * Real.log 2`, and a light sheet with `κs ≠ 0`, `As ≠ 0`, `l₀ ≠ 0`, prove the conjunction of:
- the bit gate: `0 < CM d` and `1 ≤ bitsAvailable G hbar c d A`;
- the horizon bit: `areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2` and `0 < horizonBitEnergy G hbar c H`;
- the curvature limits: `sphereNormalCurvature → 0` and `sphereChordStep n a → a`, with `a` the lattice spacing;
- the boundary-bit cosmological constant: `12 * Real.pi / cosmologicalConstantBits K ℓ = K * (4 * ℓ ^ 2 * Real.log 2)`;
- the total lattice gap: `0 < latticeTotalGap N d β`;
- the staggered (Kogut–Susskind) mass `m`, an arbitrary real (the Yukawa mass of the supplier's Layer 6): every eigenvalue `E` of `staggeredPathHamiltonian t m N` has `|m| ≤ |E|`;
- the step bound (the lattice speed limit, of Lieb–Robinson type): `n * tauStep t N ≤ n * |a| / v`;
- Einstein's coupling from the bit: `Clausius (bitEta a) κs Rkk Tkk As l₀ ↔ Rkk = 8 * Real.pi * ℓ ^ 2 * Tkk`, with the same `ℓ` as in the cosmological constant;
- the Planck-scale soft coupling: `softCoupling (gravitationalCoupling G t a N) ∈ Set.Ioo 0 1`;
- the common scale, restated: `2 * Real.pi * a ^ 2 = 8 * Real.pi * ℓ ^ 2 * Real.log 2`. This conjunct is the hypothesis `a ^ 2 = 4 * ℓ ^ 2 * Real.log 2` multiplied by `2π` and asks for nothing new: that the lattice spacing `a` (the step of the chain and of the speed limit), the side of one bit and the Planck length `ℓ` of the cosmological constant are one scale is assumed. What the assumption buys is the Clausius conjunct above: with it, the coupling `2π a² / log 2` of the bit (`HorizonThermodynamicsAndUnruh` 4.3) is Einstein's `8π ℓ²` with the `ℓ` of the cosmological constant.

This is the statement that closes the model; each conjunct other than the restated hypothesis is a result of a supplier node or of Layers 1–3 and 4.2, and no conjunct is proved again here.
*Needs:* Layers 1.1, 1.2, 2.1, 2.2, 3.3 and 4.2; `HorizonThermodynamicsAndUnruh` 3.1, 3.3 and 4.3; `TightBindingDiscreteLatticeAlphaModelDimensionlessGap` §6.2 (`abs_le_abs_of_staggeredPathHamiltonian_mulVec`) and §7.1 (`natCast_mul_tauStep_le`).
*Source:* Combination proposed in this roadmap; every conjunct is cited above.

## Scope and ownership

- This roadmap owns the *Tight-Binding Alpha Model* definitions and combined chain targets (`bitsAvailable`, `sphereNormalCurvature`, `sphereGaussianCurvature`, `sphereChordStep`, `cosmologicalConstantBits`, `softCoupling`, `darkRingTransfer`, `effMass`, `gravitationalCoupling`, `latticeTotalGap`).
- `theta`, `coherenceConstantSq`, `CM` (the supplier's `massConstantSq`), `chainSpectralGap`, `stringTension`, `openChainAdj`, `pathSublattice`, `staggeredPathHamiltonian`, `maxCurrent`, `tauStep`, `planckLengthSq`, `bitArea`, `areaEntropy`, `horizonBitEnergy`, `unruhTemperature`, `areaChange`, `heat`, `Clausius`, and `bitEta` are the suppliers' definitions (`TightBindingDiscreteLatticeAlphaModelDimensionlessGap` Conventions, §5.2 and Layer 10; `HorizonThermodynamicsAndUnruh` Conventions and Layers 1, 3 and 4), repeated in `Suggested.lean` solely so the statements elaborate against `Mathlib`; `Nreal` is a local abbreviation for `(d : ℝ) + 1`.
- The identification `12 π / Λ = N (4 ℓ² log 2)` (`cosmologicalConstantBits`) is proposed in this roadmap (no external source); the bit area `4 ℓ² log 2` is supplied by `HorizonThermodynamicsAndUnruh`.

## References

- Standard `Mathlib` analysis and matrix modules (`tendsto_const_div_atTop_nhds_zero_nat`, `Real.hasDerivAt_sin`, `Matrix.posSemidef_vecMulVec_self_star`).
