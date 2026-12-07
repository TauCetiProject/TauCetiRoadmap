# Roadmap: Horizon thermodynamics, boundary bits, and Unruh temperature

**Summary.** This roadmap plans two connected components: (1) the wedge thermal-state target for an accelerated observer — proving that the restriction of the vacuum state of a free scalar field net (`RelativisticQuantumFieldTheory`) to the right-wedge algebra is a KMS state (`TauCeti.CStarAction.IsKMSState`, `VonNeumannAlgebras` `V10.KMS`) at inverse temperature `2π` for the boost flow (`β = 2π / a` in proper time along the worldline of acceleration `a`); and (2) the supporting `Mathlib`-based kinematic and algebraic conventions and checks for the Rindler worldline, boundary-bit area quantization `4 ℓ² log 2`, and the Gibbons–Hawking / Clausius slope and bit-energy identities.

Currently no roadmap on `main` (`VonNeumannAlgebras` or `RelativisticQuantumFieldTheory`) states the wedge thermal-state theorem or the de Sitter thermal-state theorem; `VonNeumannAlgebras` (`V10.KMS`) and `TauCeti.CStarAction.IsKMSState` provide the general KMS-state carrier.

## Conventions

- **Units.** Layers 1 and 2 use natural units (`ħ = c = k_B = 1`), so `unruhTemperature a = a / (2π)` and `bekensteinHawkingEntropy A ℓ = A / (4 ℓ²)`. Layer 3 keeps explicit physical constants `(kB, G, hbar, c, H)`.
- **Rindler worldline.** For `a τ : ℝ`, `rindlerTime a τ = Real.sinh (a * τ) / a` and `rindlerSpace a τ = Real.cosh (a * τ) / a`; their complexifications `rindlerTimeC a τ` and `rindlerSpaceC a τ` take `τ : ℂ`.
- **Boundary bits.** For `ℓ : ℝ` (`ℓ ≠ 0`) and `N : ℕ`, `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2`, `boundaryBitsEntropy N = N * Real.log 2`, `boundaryArea ℓ N = N * bitAreaOfLength ℓ`, and `bekensteinHawkingEntropy A ℓ = A / (4 * ℓ ^ 2)`.
- **Horizon thermodynamics.** `planckLengthSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2`, `areaEntropy kB G hbar c A = kB * c ^ 3 * A / (4 * G * hbar)`, `gibbonsHawkingTemperature kB hbar H = hbar * H / (2 * Real.pi * kB)`, and `horizonBitEnergy G hbar c H = H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c`.

## Layer 1: Right-wedge KMS state and Rindler worldline checks

### 1.1 Rindler kinematics check (`rindlerSpace_sq_sub_rindlerTime_sq`, `rindlerVelocity_norm`, `rindlerAcceleration_norm`)

Prove `rindlerSpace a τ ^ 2 - rindlerTime a τ ^ 2 = 1 / a ^ 2` and `deriv (deriv (rindlerSpace a)) τ ^ 2 - deriv (deriv (rindlerTime a)) τ ^ 2 = a ^ 2` (for all `a : ℝ`), and `deriv (rindlerTime a) τ ^ 2 - deriv (rindlerSpace a) τ ^ 2 = 1` for `a ≠ 0`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II (uniformly accelerated worldline parametrization).

### 1.2 Imaginary-time periodicity check (`worldlineC_antiperiodic_pi`, `worldlineC_periodic_two_pi`, `rindlerSpaceC_period_ge`)

For `a ≠ 0`, prove that `rindlerTimeC a` and `rindlerSpaceC a` are antiperiodic with antiperiod `(Real.pi / a : ℝ) * Complex.I` and periodic with period `(2 * Real.pi / a : ℝ) * Complex.I`. For `0 < a` and `0 < β`, prove `2 * Real.pi / a ≤ β` for any imaginary period `β * Complex.I` of `rindlerSpaceC a`.
*Source:* Supporting `Mathlib` check (`Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic`) for the boost period `2π / a` along the accelerated worldline.

### 1.3 Unruh inverse-temperature check (`unruhTemperature_mul_period`, `unruhTemperature_pos`)

Prove `unruhTemperature a * (2 * Real.pi / a) = 1` for `a ≠ 0` and `0 < unruhTemperature a` for `0 < a`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II (`T = a / (2π)` in natural units).

### 1.4 Right-wedge vacuum KMS state (headline target; not statable from `Mathlib` alone)

Using the free scalar net from `RelativisticQuantumFieldTheory` and the KMS-state carrier `TauCeti.CStarAction.IsKMSState` (`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`) / `VonNeumannAlgebras` (`V10.KMS`), prove that the restriction of the Minkowski vacuum state to the right-wedge observable algebra satisfies `IsKMSState` at inverse temperature `2π` for the Lorentz boost flow (equivalently `β = 2π / a` in proper time along the worldline of acceleration `a`).
*Suppliers:* `VonNeumannAlgebras` (`V10.KMS`), `RelativisticQuantumFieldTheory` (free scalar net), `TauCeti.CStarAction.IsKMSState`.

## Layer 2: Boundary bits and Bekenstein–Hawking area law checks

### 2.1 Area law check on bit boundaries (`bekensteinHawkingEntropy_boundaryArea`)

For `ℓ ≠ 0`, prove `bekensteinHawkingEntropy (boundaryArea ℓ N) ℓ = boundaryBitsEntropy N`.
*Source:* Own roadmap check combining `bekensteinHawkingEntropy` (Hawking 1975, Commun. Math. Phys. 43, 199–220, §4, coefficient `1 / 4`) with `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2` (Bekenstein 1973, Phys. Rev. D 7, 2333–2346, §III–IV, `log 2` bit quantization).

### 2.2 Characterization of the bit area (`bekensteinHawkingEntropy_eq_iff`)

For `ℓ ≠ 0` and `1 ≤ N`, prove `bekensteinHawkingEntropy (N * r ^ 2) ℓ = boundaryBitsEntropy N ↔ r ^ 2 = bitAreaOfLength ℓ`.
*Source:* Direct algebraic inversion of Layer 2.1.

## Layer 3: Horizon bit energy and Gibbons–Hawking / Clausius checks

### 3.1 One-bit entropy check (`areaEntropy_bitArea`)

For `G ≠ 0`, `hbar ≠ 0`, `c ≠ 0`, prove `areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2`.
*Source:* Own roadmap check matching `areaEntropy` (`S = k_B c³ A / (4 G ħ)`) with `bitArea`.

### 3.2 Clausius slope and chain check (`clausius_density`, `kB_mul_gibbonsHawkingTemperature_mul_log_two`)

For `kB ≠ 0`, `hbar ≠ 0`, prove `gibbonsHawkingTemperature kB hbar H * (kB * c ^ 3 / (4 * G * hbar)) = H * c ^ 3 / (8 * Real.pi * G)` (the slope of `areaEntropy` in `A` multiplied by `T_GH`). With `G ≠ 0`, `c ≠ 0`, prove `kB * gibbonsHawkingTemperature kB hbar H * Real.log 2 = horizonBitEnergy G hbar c H`.
*Source:* Gibbons and Hawking (1977), Phys. Rev. D 15, 2738–2751, §II (`T_GH = ħ H / (2 π k_B)`); `horizonBitEnergy` is this roadmap's own definition.

### 3.3 Horizon bit energy check (`gibbonsHawkingTemperature_mul_areaEntropy_bitArea`, `horizonBitEnergy_eq`)

For `kB ≠ 0`, `G ≠ 0`, `hbar ≠ 0`, `c ≠ 0`, prove `gibbonsHawkingTemperature kB hbar H * areaEntropy kB G hbar c (bitArea G hbar c) = horizonBitEnergy G hbar c H`, and for `G ≠ 0`, `c ≠ 0`, prove `horizonBitEnergy G hbar c H = hbar * H / (2 * Real.pi) * Real.log 2`.
*Source:* Own roadmap check combining Layers 3.1 and 3.2.

## Scope and ownership

- This roadmap plans the right-wedge KMS thermal-state target (Layer 1.4, on `TauCeti.CStarAction.IsKMSState`, `VonNeumannAlgebras` `V10.KMS`, and `RelativisticQuantumFieldTheory`) together with the `Mathlib`-based Rindler worldline, boundary-bit area-law, and Gibbons–Hawking / Clausius supporting conventions and checks.
- General causal-curve and singularity theory remains in `LorentzianGeometry`; the general KMS strip characterization belongs to `VonNeumannAlgebras` (`V10.KMS`) and `TauCeti.CStarAction.IsKMSState`; currently no other roadmap on `main` states the right-wedge or de Sitter thermal-state theorems.

## References

- J. D. Bekenstein, *Black holes and entropy*, Phys. Rev. D 7 (1973), 2333–2346.
- S. W. Hawking, *Particle creation by black holes*, Commun. Math. Phys. 43 (1975), 199–220.
- W. G. Unruh, *Notes on black-hole evaporation*, Phys. Rev. D 14 (1976), 870–892.
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751.
