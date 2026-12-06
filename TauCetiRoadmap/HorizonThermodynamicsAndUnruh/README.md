# Roadmap: Horizon thermodynamics, boundary bits, and Unruh temperature

**Summary.** This roadmap plans the formalization of three foundational results in semiclassical horizon thermodynamics and accelerated-observer quantum kinematics: (1) the Rindler worldline, its imaginary-time KMS periodicity, and the Unruh temperature `T = a / (2π)`; (2) boundary-bit area quantization and the Bekenstein–Hawking area law `S = A / (4 ℓ²)`; and (3) the Gibbons–Hawking horizon temperature `T_GH = ħ H / (2 π k_B)`, the Clausius density relation `T dS/dA = H c³ / (8 π G)`, and the energy cost of erasing one horizon bit.

Layer 1 develops the Rindler worldline `(t(τ), x(τ)) = (sinh(a τ) / a, cosh(a τ) / a)` in 1+1 Minkowski space, proves unit-speed proper-time parametrization and constant proper acceleration `a`, establishes imaginary-time antiperiodicity at `i π / a` and minimal positive period `2 π / a`, and defines `unruhTemperature a = a / (2 * π)`.

Layer 2 defines the area of one bit `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2`, `N`-bit entropy `boundaryBitsEntropy N = N * Real.log 2`, `boundaryArea ℓ N = N * bitAreaOfLength ℓ`, and the Bekenstein–Hawking entropy `bekensteinHawkingEntropy A ℓ = A / (4 * ℓ ^ 2)`, proving the area-law identity `bekensteinHawkingEntropy (boundaryArea ℓ N) ℓ = boundaryBitsEntropy N` and its uniqueness characterization.

Layer 3 introduces physical constants `(k_B, G, ħ, c, H)`, the Planck length squared `planckLengthSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c`, `areaEntropy kB G hbar c A`, `gibbonsHawkingTemperature kB hbar H`, and `horizonBitEnergy G hbar c H`, proving the one-bit entropy identity, the Clausius density relation, and the Landauer-type erasure lower bound.

## Conventions

- **Rindler worldline.** For `a τ : ℝ`, `time a τ = Real.sinh (a * τ) / a` and `space a τ = Real.cosh (a * τ) / a`; their complexifications `timeC a τ` and `spaceC a τ` take `τ : ℂ`.
- **Boundary bits.** For `ℓ : ℝ` (`ℓ ≠ 0`) and `N : ℕ`, `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2`, `boundaryBitsEntropy N = N * Real.log 2`, `boundaryArea ℓ N = N * bitAreaOfLength ℓ`, and `bekensteinHawkingEntropy A ℓ = A / (4 * ℓ ^ 2)`.
- **Horizon thermodynamics.** For `kB G hbar c H : ℝ` (`> 0`), `planckLengthSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2`, `areaEntropy kB G hbar c A = kB * c ^ 3 * A / (4 * G * hbar)`, `gibbonsHawkingTemperature kB hbar H = hbar * H / (2 * Real.pi * kB)`, and `horizonBitEnergy G hbar c H = H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c`.

## Layer 1: Rindler worldline and Unruh temperature

1. **Rindler kinematics (`sq_sub_sq`, `velocity_norm`, `acceleration_norm`).** Prove `space a τ ^ 2 - time a τ ^ 2 = 1 / a ^ 2`, `deriv (time a) τ ^ 2 - deriv (space a) τ ^ 2 = 1`, and `deriv (deriv (space a)) τ ^ 2 - deriv (deriv (time a)) τ ^ 2 = a ^ 2` for `a ≠ 0`.
2. **Imaginary-time KMS periodicity (`worldlineC_periodic_two_pi`, `period_ge`).** Prove that `timeC a` and `spaceC a` are periodic with period `(2 * Real.pi / a) * Complex.I`, and that no positive imaginary period `β * Complex.I` of `spaceC a` is shorter than `2 * Real.pi / a` for `a > 0`.
3. **Unruh temperature (`unruhTemperature_mul_period`, `unruhTemperature_pos`).** Prove `unruhTemperature a * (2 * Real.pi / a) = 1` for `a ≠ 0` and `0 < unruhTemperature a` for `0 < a`.

## Layer 2: Boundary bits and Bekenstein–Hawking area law

1. **Area law on bit boundaries (`bekensteinHawkingEntropy_boundaryArea`).** Prove `bekensteinHawkingEntropy (boundaryArea ℓ N) ℓ = boundaryBitsEntropy N` for `ℓ ≠ 0`.
2. **Characterization of the bit area (`bekensteinHawkingEntropy_eq_iff`).** Prove that for `ℓ ≠ 0` and `1 ≤ N`, `bekensteinHawkingEntropy (N * a ^ 2) ℓ = boundaryBitsEntropy N ↔ a ^ 2 = bitAreaOfLength ℓ`.

## Layer 3: Horizon bit energy and Gibbons–Hawking / Clausius relation

1. **One-bit entropy (`areaEntropy_bitArea`).** Prove `areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2`.
2. **Clausius density and chain identity (`clausius_density`, `chain_eq`).** Prove `gibbonsHawkingTemperature kB hbar H * (kB * c ^ 3 / (4 * G * hbar)) = H * c ^ 3 / (8 * Real.pi * G)` and `kB * gibbonsHawkingTemperature kB hbar H * Real.log 2 = horizonBitEnergy G hbar c H`.
3. **Bit-erasure energy lower bound (`erase_bit_costs_horizonBitEnergy`).** Prove that if `gibbonsHawkingTemperature kB hbar H * areaEntropy kB G hbar c (bitArea G hbar c) ≤ Q`, then `horizonBitEnergy G hbar c H ≤ Q`.

## Scope and ownership

- This roadmap owns the Mathlib-based kinematic, imaginary-time KMS periodicity, boundary-bit area-law, and Gibbons–Hawking / Clausius thermodynamic identities for horizons.
- General causal-curve and singularity theory remains in `LorentzianGeometry`; general quantum statistical mechanics and KMS operator states remain in `QuantumFoundations`.

## References

- J. D. Bekenstein, *Black holes and entropy*, Phys. Rev. D 7 (1973), 2333–2346.
- S. W. Hawking, *Particle creation by black holes*, Commun. Math. Phys. 43 (1975), 199–220.
- W. G. Unruh, *Notes on black-hole evaporation*, Phys. Rev. D 14 (1976), 870–892.
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751.
- R. Landauer, *Irreversibility and heat generation in the computing process*, IBM J. Res. Dev. 5 (1961), 183–191.
- T. Jacobson, *Thermodynamics of spacetime: the Einstein equation of state*, Phys. Rev. Lett. 75 (1995), 1260–1263.
