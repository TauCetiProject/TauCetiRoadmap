# Roadmap: Horizon thermodynamics, boundary bits, and Unruh temperature

**Summary.** This roadmap plans the Mathlib-based kinematic and algebraic layer supporting semiclassical horizon thermodynamics and accelerated-observer worldlines: (1) the Rindler worldline in 1+1 Minkowski space, its imaginary-time antiperiodicity at `(π / a) * I` and minimal imaginary period `2π / a`, and the Unruh temperature formula `T = a / (2π)`; (2) boundary-bit area quantization `4 ℓ² log 2` and the Bekenstein–Hawking area-law identity `S = A / (4 ℓ²)`; and (3) the Gibbons–Hawking de Sitter temperature `T_GH = ħ H / (2 π k_B)`, the Clausius density identity `T_GH dS/dA = H c³ / (8 π G)`, and the horizon bit energy identity `T_GH · S(a₀) = horizonBitEnergy = ħ H log 2 / (2π)`.

Full operator-algebraic KMS and thermal-state theorems (`TauCeti.CStarAction.IsKMSState`, `VonNeumannAlgebras` V10.KMS, and Bisognano–Wichmann / de Sitter wedge thermal states) belong to `VonNeumannAlgebras` and `RelativisticQuantumFieldTheory` and are outside this Mathlib-only layer.

## Conventions

- **Units.** Layers 1 and 2 use natural units (`ħ = c = k_B = 1`), so `unruhTemperature a = a / (2π)` and `bekensteinHawkingEntropy A ℓ = A / (4 ℓ²)`. Layer 3 keeps explicit physical constants `(kB, G, hbar, c, H)`.
- **Rindler worldline.** For `a τ : ℝ`, `rindlerTime a τ = Real.sinh (a * τ) / a` and `rindlerSpace a τ = Real.cosh (a * τ) / a`; their complexifications `rindlerTimeC a τ` and `rindlerSpaceC a τ` take `τ : ℂ`.
- **Boundary bits.** For `ℓ : ℝ` (`ℓ ≠ 0`) and `N : ℕ`, `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2`, `boundaryBitsEntropy N = N * Real.log 2`, `boundaryArea ℓ N = N * bitAreaOfLength ℓ`, and `bekensteinHawkingEntropy A ℓ = A / (4 * ℓ ^ 2)`.
- **Horizon thermodynamics.** For `kB G hbar c H : ℝ` (non-vanishing as specified in each target), `planckLengthSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2`, `areaEntropy kB G hbar c A = kB * c ^ 3 * A / (4 * G * hbar)`, `gibbonsHawkingTemperature kB hbar H = hbar * H / (2 * Real.pi * kB)`, and `horizonBitEnergy G hbar c H = H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c`.

## Layer 1: Rindler worldline and Unruh temperature

### 1.1 Rindler kinematics (`rindlerSpace_sq_sub_rindlerTime_sq`, `rindlerVelocity_norm`, `rindlerAcceleration_norm`)

For `a ≠ 0`, prove `rindlerSpace a τ ^ 2 - rindlerTime a τ ^ 2 = 1 / a ^ 2`, `deriv (rindlerTime a) τ ^ 2 - deriv (rindlerSpace a) τ ^ 2 = 1`, and `deriv (deriv (rindlerSpace a)) τ ^ 2 - deriv (deriv (rindlerTime a)) τ ^ 2 = a ^ 2`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II (uniformly accelerated worldline in Minkowski coordinates).

### 1.2 Imaginary-time periodicity of the complexified Rindler worldline (`worldlineC_antiperiodic_pi`, `worldlineC_periodic_two_pi`, `rindlerSpaceC_period_ge`)

For `a ≠ 0`, prove that `rindlerTimeC a` and `rindlerSpaceC a` are antiperiodic with antiperiod `(Real.pi / a : ℝ) * Complex.I` and periodic with period `(2 * Real.pi / a : ℝ) * Complex.I`. For `0 < a` and `0 < β`, prove that any imaginary period `β * Complex.I` of `rindlerSpaceC a` satisfies `2 * Real.pi / a ≤ β`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II (Euclidean/imaginary-time periodicity `2π / a`).

### 1.3 Unruh temperature (`unruhTemperature_mul_period`, `unruhTemperature_pos`)

Prove `unruhTemperature a * (2 * Real.pi / a) = 1` for `a ≠ 0` and `0 < unruhTemperature a` for `0 < a`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II (`T = a / (2π)` in natural units).

## Layer 2: Boundary bits and Bekenstein–Hawking area law

### 2.1 Area law on bit boundaries (`bekensteinHawkingEntropy_boundaryArea`)

For `ℓ ≠ 0`, prove `bekensteinHawkingEntropy (boundaryArea ℓ N) ℓ = boundaryBitsEntropy N`.
*Source:* Own roadmap convention combining `bekensteinHawkingEntropy` (Hawking 1975, Commun. Math. Phys. 43, 199–220, §4, coefficient `1 / 4`) with `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2` (Bekenstein 1973, Phys. Rev. D 7, 2333–2346, §III–IV, `log 2` bit quantization).

### 2.2 Characterization of the bit area (`bekensteinHawkingEntropy_eq_iff`)

For `ℓ ≠ 0` and `1 ≤ N`, prove `bekensteinHawkingEntropy (N * r ^ 2) ℓ = boundaryBitsEntropy N ↔ r ^ 2 = bitAreaOfLength ℓ`.
*Source:* Direct algebraic inversion of Layer 2.1.

## Layer 3: Horizon bit energy and Gibbons–Hawking / Clausius relation

### 3.1 One-bit entropy (`areaEntropy_bitArea`)

For `G ≠ 0`, `hbar ≠ 0`, `c ≠ 0`, prove `areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2`.
*Source:* Own roadmap identity matching `areaEntropy` (`S = k_B c³ A / (4 G ħ)`) with `bitArea`.

### 3.2 Clausius density and chain identity (`clausius_density`, `kB_mul_gibbonsHawkingTemperature_mul_log_two`)

For `kB ≠ 0`, `G ≠ 0`, `hbar ≠ 0`, prove `gibbonsHawkingTemperature kB hbar H * (kB * c ^ 3 / (4 * G * hbar)) = H * c ^ 3 / (8 * Real.pi * G)`. With `c ≠ 0`, prove `kB * gibbonsHawkingTemperature kB hbar H * Real.log 2 = horizonBitEnergy G hbar c H`.
*Source:* Gibbons and Hawking (1977), Phys. Rev. D 15, 2738–2751, §II (`T_GH = ħ H / (2 π k_B)`); `horizonBitEnergy` is this roadmap's own definition.

### 3.3 Horizon bit energy identity (`gibbonsHawkingTemperature_mul_areaEntropy_bitArea`, `horizonBitEnergy_eq`)

For `kB ≠ 0`, `G ≠ 0`, `hbar ≠ 0`, `c ≠ 0`, prove `gibbonsHawkingTemperature kB hbar H * areaEntropy kB G hbar c (bitArea G hbar c) = horizonBitEnergy G hbar c H`, and for `G ≠ 0`, `c ≠ 0`, prove `horizonBitEnergy G hbar c H = hbar * H / (2 * Real.pi) * Real.log 2`.
*Source:* Own roadmap identity combining Layers 3.1 and 3.2.

## Scope and ownership

- This roadmap owns the Mathlib-based Rindler worldline kinematics, imaginary-time periodicity of the complexified worldline, boundary-bit area-law identities, and Gibbons–Hawking / Clausius algebraic identities.
- General causal-curve and singularity theory remains in `LorentzianGeometry`; operator-algebraic KMS states (`TauCeti.CStarAction.IsKMSState`, `VonNeumannAlgebras` V10.KMS) and wedge/de Sitter thermal state theorems belong to `VonNeumannAlgebras` and `RelativisticQuantumFieldTheory`.

## References

- J. D. Bekenstein, *Black holes and entropy*, Phys. Rev. D 7 (1973), 2333–2346.
- S. W. Hawking, *Particle creation by black holes*, Commun. Math. Phys. 43 (1975), 199–220.
- W. G. Unruh, *Notes on black-hole evaporation*, Phys. Rev. D 14 (1976), 870–892.
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751.
