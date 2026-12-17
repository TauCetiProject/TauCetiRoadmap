# Roadmap: Horizon thermodynamics, boundary bits, and Unruh temperature

**Summary.** This roadmap has two parts: (1) the right-wedge KMS thermal-state target for a uniformly accelerated observer in 3+1-dimensional Minkowski space — proving that the restriction of the vacuum state of a massive free scalar field net (`RelativisticQuantumFieldTheory` §3.3, §4.2) to the right-wedge von Neumann algebra is a KMS state (`VonNeumannAlgebras` `V10.KMS`) at inverse temperature `+2π` for the boost flow (equivalently `β = +2π / a` in proper time along the worldline of acceleration `a > 0`); and (2) `Mathlib`-based kinematic and algebraic conventions with consistency checks for the Rindler worldline, reversed-boost KMS sign convention, boundary-bit area quantization `4 ℓ² log 2`, and the definitions `bitArea`, `areaEntropy`, `gibbonsHawkingTemperature`, and `horizonBitEnergy` kept for downstream consumers (`TightBindingAlphaModel`).

The wedge and de Sitter thermal-state theorems are stated by no other roadmap; `1.4` states the first, while the second is outside this roadmap. `VonNeumannAlgebras` (`V10.KMS`) provides the general KMS strip carrier for strongly continuous normal automorphism groups.

## Conventions

- **Units.** Layers 1 and 2 use natural units (`ħ = c = k_B = 1`), so `unruhTemperature a = a / (2π)` and `bekensteinHawkingEntropy A ℓ = A / (4 ℓ²)`. Layer 3 keeps explicit physical constants `(kB, G, hbar, c, H)`.
- **Right wedge and boost matrix.** On 3+1-dimensional Minkowski space `ℝ^{1,3}` with coordinates `(x₀, x₁, x₂, x₃)` and signature `(+, -, -, -)`, the right Rindler wedge is `W_R = { (x₀, x₁, x₂, x₃) | x₁ > |x₀| }`. The Lorentz boost in the `(x₀, x₁)`-plane is
  `Λ₁(s)(x₀, x₁, x₂, x₃) = (x₀ cosh s + x₁ sinh s, x₀ sinh s + x₁ cosh s, x₂, x₃)`.
- **Rindler worldline.** For `a, τ : ℝ`, `rindlerTime a τ = Real.sinh (a * τ) / a` and `rindlerSpace a τ = Real.cosh (a * τ) / a`; their complexifications `rindlerTimeC a τ` and `rindlerSpaceC a τ` take `τ : ℂ`. Along `s = a * τ` (`a > 0`), `Λ₁(a * τ)(0, 1 / a, 0, 0) = (rindlerTime a τ, rindlerSpace a τ, 0, 0)`.
- **KMS strip convention.** A state `ω` on a von Neumann algebra `M` is `β`-KMS for a strongly continuous one-parameter group `α_s` of normal `*`-automorphisms if for all `A, B ∈ M` there exists a bounded continuous function `F` on `{ z : ℂ | 0 ≤ Im z ≤ β }` (or `β ≤ Im z ≤ 0` when `β < 0`), holomorphic on the open strip, with `F(s) = ω(A α_s(B))` and `F(s + i β) = ω(α_s(B) A)` for `s : ℝ` (with `A = y`, `B = x`, and `F₀(z) = F(-β z + i β)`, `ω` is `β`-KMS in this sense iff `t ↦ α_{-β t}` satisfies `VonNeumannAlgebras` `V10.KMS`; the modular group is the case `β = -1`).
- **Boundary bits.** For `ℓ : ℝ` (`ℓ ≠ 0`) and `N : ℕ`, `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2`, `boundaryBitsEntropy N = N * Real.log 2`, `boundaryArea ℓ N = N * bitAreaOfLength ℓ`, and `bekensteinHawkingEntropy A ℓ = A / (4 * ℓ ^ 2)`.
- **Horizon thermodynamics (consistency-check conventions).** `planckLengthSq G hbar c = G * hbar / c ^ 3`, `bitArea G hbar c = 4 * planckLengthSq G hbar c * Real.log 2`, `areaEntropy kB G hbar c A = kB * c ^ 3 * A / (4 * G * hbar)`, `gibbonsHawkingTemperature kB hbar H = hbar * H / (2 * Real.pi * kB)`, and `horizonBitEnergy G hbar c H = H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c`.

## Layer 1: Right-wedge KMS state and Rindler worldline checks

### 1.1 Rindler kinematics check (`rindlerSpace_sq_sub_rindlerTime_sq`, `rindlerVelocity_norm`, `rindlerAcceleration_norm`)

Prove `rindlerSpace a τ ^ 2 - rindlerTime a τ ^ 2 = 1 / a ^ 2` and `deriv (deriv (rindlerSpace a)) τ ^ 2 - deriv (deriv (rindlerTime a)) τ ^ 2 = a ^ 2` (for all `a : ℝ`), and `deriv (rindlerTime a) τ ^ 2 - deriv (rindlerSpace a) τ ^ 2 = 1` for `a ≠ 0`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §II, Eqs. (2.1)–(2.2), p. 878 (uniformly accelerated worldline parametrization at constant `ρ` with `a = 1 / (2 √ρ)`).

### 1.2 Imaginary-time periodicity check (`worldlineC_antiperiodic_pi`, `worldlineC_periodic_two_pi`, `rindlerSpaceC_period_ge`)

For `a ≠ 0`, prove that `rindlerTimeC a` and `rindlerSpaceC a` are antiperiodic with antiperiod `(Real.pi / a : ℝ) * Complex.I` and periodic with period `(2 * Real.pi / a : ℝ) * Complex.I`. For `0 < a` and `0 < β`, prove `2 * Real.pi / a ≤ β` for any imaginary period `β * Complex.I` of `rindlerSpaceC a`.
*Source:* Supporting `Mathlib` check (`Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic`) for the boost period `2π / a` along the accelerated worldline.

### 1.3 Unruh inverse-temperature check (`unruhTemperature_mul_period`, `unruhTemperature_pos`)

Prove `unruhTemperature a * (2 * Real.pi / a) = 1` for `a ≠ 0` and `0 < unruhTemperature a` for `0 < a`.
*Source:* Unruh (1976), Phys. Rev. D 14, 870–892, §III, Eq. (3.10) and the sentence following it, p. 885 ("thermal bath of scalar photons of temperature `a / 2π`" in natural units).

### 1.4 Right-wedge vacuum KMS state (headline target; not yet statable at pinned Tau Ceti)

Let `d = 3 + 1` (four-dimensional Minkowski space `ℝ^{1,3}`) and `m > 0`. Using the massive free scalar Haag–Kastler net `O ↦ A(O)` on bounded open regions `O ⊂ ℝ^{1,3}` (`RelativisticQuantumFieldTheory` §3.3, §4.2) and the KMS strip condition for strongly continuous one-parameter groups of normal `*`-automorphisms (`VonNeumannAlgebras` `V10.KMS`):
1. Define the right Rindler wedge `W_R = { x ∈ ℝ^{1,3} | x₁ > |x₀| }` and the wedge von Neumann algebra `M(W_R) := (⋃_{O ⊂ W_R bounded open} A(O))''`.
2. Prove boost covariance of `M(W_R)`: the Lorentz boost `Λ₁(s)` induces a strongly continuous one-parameter group `α_s` of normal `*`-automorphisms mapping `M(W_R)` onto itself (extending Poincaré covariance on bounded regions from `RelativisticQuantumFieldTheory` §4.2; note that `TauCeti.CStarAction.IsKMSState` cannot be used here because `CStarAction` requires point-norm continuity, whereas boost orbits of Weyl unitaries `exp(i φ(f))` are only strongly continuous).
3. Prove that the restriction of the Minkowski vacuum state `ω₀` to `M(W_R)` satisfies the strip condition of `Conventions` at inverse temperature `β = +2π` for `α_s` (equivalently `β = +2π / a` for `α_{a τ}` along the worldline of acceleration `a > 0`, and `β = -2π` for the reversed boost `α_{-s}`; equivalently, since `ω₀` is faithful on `M(W_R)` by Reeh–Schlieder, `RelativisticQuantumFieldTheory` §4.15, and because the algebras of the two wedges commute, the modular group of `(M(W_R), ω₀)` is `σ_t = α_{-2π t}`).

*Suppliers:* `RelativisticQuantumFieldTheory` §3.3 (free scalar field on `ℝ^{1,3}`, `m > 0`), §4.2 (Haag–Kastler net on bounded open regions and Poincaré covariance), and §4.15 (Reeh–Schlieder); `VonNeumannAlgebras` (`V10.KMS`, strongly continuous normal-automorphism KMS strip condition).
*Source:* Bisognano–Wichmann theorem for the wedge algebra of a massive scalar field (Bisognano & Wichmann 1975; theorem number not given).

### 1.5 Reversed-boost KMS sign check (`kmsStrip_reverse`)

For any `β > 0` and any complex function `F` continuous on `{ z : ℂ | 0 ≤ z.im ∧ z.im ≤ β }` and holomorphic on `{ z : ℂ | 0 < z.im ∧ z.im < β }` satisfying `F s = g s` and `F (s + β * I) = h s` for `s : ℝ`, prove that `G z := F (-z)` is continuous on `{ z : ℂ | -β ≤ z.im ∧ z.im ≤ 0 }` and holomorphic on `{ z : ℂ | -β < z.im ∧ z.im < 0 }` with `G s = g (-s)` and `G (s - β * I) = h (-s)` (confirming that reversing the boost orientation `α_s ↦ α_{-s}` negates the KMS inverse temperature `+2π ↦ -2π`).
*Source:* Own `Mathlib` check of the `V10.KMS` strip-sign reversal identity `G(z) = F(-z)`.

## Layer 2: Boundary bits and Bekenstein–Hawking area law checks

The items in Layers 2 and 3 are consistency checks of the algebraic conventions (`bitArea`, `areaEntropy`, `gibbonsHawkingTemperature`, `horizonBitEnergy`) maintained for downstream consumers (`TightBindingAlphaModel`).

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

## Layer 4: The Clausius relation on a light sheet and Einstein's coupling

Jacobson's argument in its scalar form, on one local light sheet, in natural units (`ħ = c = k_B = 1`). Take a local light sheet through a point, stationary there, with affine parameter `λ` running from `λ₀ < 0` to `0`, cross-section area `A`, and null components `R_kk` of the Ricci form and `T_kk` of the stress-energy form. The linearized Raychaudhuri expansion `θ = -R_kk λ`, the heat flux of the boost Killing field `-κ λ k` of surface gravity `κ`, and the area law `δS = η δA` are the inputs of the argument and enter as definitions: `areaChange Rkk A l₀ = ∫ λ in l₀..0, (-Rkk * λ) * A`, `heat κ Tkk A l₀ = ∫ λ in l₀..0, κ * (-λ) * Tkk * A`, and `Clausius η κ Rkk Tkk A l₀ ↔ heat κ Tkk A l₀ = unruhTemperature κ * (η * areaChange Rkk A l₀)` (with `unruhTemperature` of 1.3). The bit area law is `bitEta a = Real.log 2 / a ^ 2`: `N` cells of area `a²` carrying one bit each have entropy `N log 2 = bitEta a * (N a²)`.

### 4.1 Area change and heat on the sheet (`areaChange_eq`, `heat_eq`)

Prove `areaChange Rkk A l₀ = Rkk * A * l₀ ^ 2 / 2` and `heat κ Tkk A l₀ = κ * Tkk * A * l₀ ^ 2 / 2`.
*Proof sketch:* `intervalIntegral.integral_const_mul` and `integral_id`.

### 4.2 The Clausius relation is the null Einstein equation (`clausius_iff`)

For `κ ≠ 0`, `A ≠ 0`, `l₀ ≠ 0` and `η ≠ 0`, prove `Clausius η κ Rkk Tkk A l₀ ↔ Rkk = 2 * Real.pi / η * Tkk`. With `η = 1 / (4 ℓ²)` the coupling is `8π ℓ²`, Einstein's `8π G` in natural units (`eight_pi`).
*Needs:* 1.3 (`unruhTemperature`) and 4.1.
*Source:* T. Jacobson, *Thermodynamics of spacetime: the Einstein equation of state*, Phys. Rev. Lett. 75 (1995), 1260–1263, arXiv:gr-qc/9504004 (the local Rindler horizon argument).

### 4.3 The bit fixes Einstein's coupling (`entropy_eq_bitEta_mul_area`, `coupling_eq_eight_pi_iff`, `clausius_bitEta_eight_pi`)

Prove `N * Real.log 2 = bitEta a * (N * a ^ 2)` for `a ≠ 0`; `2 * Real.pi * a ^ 2 / Real.log 2 = 8 * Real.pi * ℓ ^ 2 ↔ a ^ 2 = bitAreaOfLength ℓ`; and, for `a ≠ 0`, `κ ≠ 0`, `A ≠ 0`, `l₀ ≠ 0` and `a ^ 2 = bitAreaOfLength ℓ`, `Clausius (bitEta a) κ Rkk Tkk A l₀ ↔ Rkk = 8 * Real.pi * ℓ ^ 2 * Tkk`. The cell of area `a²` that carries one bit is the bit area of 2.1, and with it the Clausius relation gives exactly Einstein's coupling: the entropy per unit area is no longer an input.
*Needs:* 4.2 and the Conventions (`bitAreaOfLength`).
*Source:* Jacobson (1995) as in 4.2, with the bit area `4 ℓ² log 2` of Bekenstein (1973), §III–IV. A complete formalization over Mathlib and Physlib is in `naype888-cloud/Proper-Time-General-Relativity` (Apache 2.0), `Gravity/Clausius.lean` (`LightSheet.clausius_iff`, `LightSheet.eight_pi`) and `Gravity/CubeClausius.lean` (`LightSheet.clausius_bitEta_eight_pi`); its `Gravity/EinsteinEquation.lean` derives the tensor equation `Ric - ½ R g + Λ g = κ T` from the Clausius relation on every null direction, which needs the Lorentzian vector API and is not a target here.

## Scope and ownership

- This roadmap plans the right-wedge KMS thermal-state target (Layer 1.4, on `RelativisticQuantumFieldTheory` §3.3, §4.2 and `VonNeumannAlgebras` `V10.KMS`) together with the `Mathlib`-based Rindler worldline, reversed-boost KMS sign, boundary-bit area-law, and Gibbons–Hawking / Clausius supporting conventions and consistency checks (kept for `TightBindingAlphaModel`), and the scalar light-sheet Clausius relation with the bit area law that fixes Einstein's coupling `8π ℓ²` (Layer 4: `areaChange`, `heat`, `Clausius`, `bitEta`).
- General causal-curve and singularity theory remains in `LorentzianGeometry`; the general KMS strip characterization belongs to `VonNeumannAlgebras` (`V10.KMS`) and `TauCeti.CStarAction.IsKMSState` (the norm-continuous C*-case). The wedge and de Sitter thermal-state theorems are stated by no other roadmap; `1.4` states the first, while the second is outside this roadmap.

## References

- J. J. Bisognano and E. H. Wichmann, *On the duality condition for a Hermitian scalar field*, J. Math. Phys. 16 (1975), 985–1007, DOI `10.1063/1.522605`.
- J. D. Bekenstein, *Black holes and entropy*, Phys. Rev. D 7 (1973), 2333–2346.
- S. W. Hawking, *Particle creation by black holes*, Commun. Math. Phys. 43 (1975), 199–220.
- W. G. Unruh, *Notes on black-hole evaporation*, Phys. Rev. D 14 (1976), 870–892, DOI `10.1103/PhysRevD.14.870`.
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751.
- T. Jacobson, *Thermodynamics of spacetime: the Einstein equation of state*, Phys. Rev. Lett. 75 (1995), 1260–1263, arXiv:gr-qc/9504004.
