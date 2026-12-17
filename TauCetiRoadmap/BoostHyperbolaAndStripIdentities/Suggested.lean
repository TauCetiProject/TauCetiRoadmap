module

public import Mathlib

/-!
# Horizon thermodynamics, boundary bits, and Unruh temperature: target signatures

The roadmap is `README.md`; this file is not the roadmap.

## Headline targets not yet statable at pinned Tau Ceti

The physical headline target of Layer 1 — that for four-dimensional Minkowski space (`d = 3 + 1`)
and mass `m > 0`, the restriction of the Minkowski vacuum state of the free scalar Haag–Kastler net
(`RelativisticQuantumFieldTheory` §3.3, §4.2) to the right-wedge von Neumann algebra `M(W_R)` is a
KMS state at inverse temperature `+2π` for the boost flow `α_s` (and `-2π` for `α_{-s}`) —
requires:
- the free scalar field net on bounded open regions and Poincaré covariance
  (`RelativisticQuantumFieldTheory` §3.3, §4.2),
- the right-wedge von Neumann algebra `M(W_R)` and its boost covariance, and
- `VonNeumannAlgebras` (`V10.KMS`, strip characterization of KMS states for strongly continuous
  one-parameter groups of normal `*`-automorphisms; `TauCeti.CStarAction.IsKMSState` requires
  point-norm continuity, which boost orbits of Weyl unitaries do not satisfy).

None of those carriers is available at the pinned Tau Ceti commit (pinned Tau Ceti has a
fermionic Fock space in `TauCeti/Algebra/Lie/GeneralLinear/Fock.lean`, whereas what is missing
here is the bosonic Fock space over a one-particle Hilbert space with its Weyl operators and
Haag–Kastler net, together with the weakly continuous `V10.KMS` condition).
The wedge and de Sitter thermal-state theorems are stated by no other roadmap;
Layer `1.4` states the first, while the second is outside this roadmap. Accordingly, the
declarations below formalize the supporting kinematic, strip-sign, and algebraic consistency
checks (`Conventions` and `Checks` in `README.md`) against `Mathlib`, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.HorizonThermodynamicsAndUnruh

open Real Complex

/-! ## Layer 1 checks: Rindler worldline and Unruh inverse-temperature scale (`ħ = c = k_B = 1`) -/

/-- Minkowski time coordinate `t(τ) = sinh(a τ) / a` of a uniformly accelerated observer. -/
noncomputable def rindlerTime (a τ : ℝ) : ℝ := Real.sinh (a * τ) / a

/-- Minkowski space coordinate `x(τ) = cosh(a τ) / a` of a uniformly accelerated observer. -/
noncomputable def rindlerSpace (a τ : ℝ) : ℝ := Real.cosh (a * τ) / a

/-- `README.md`, Layer 1, `1.1`: hyperbolic Rindler hyperbola identity `x(τ)² - t(τ)² = 1 / a²`. -/
theorem rindlerSpace_sq_sub_rindlerTime_sq (a τ : ℝ) :
    rindlerSpace a τ ^ 2 - rindlerTime a τ ^ 2 = 1 / a ^ 2 := by
  sorry

/-- `README.md`, Layer 1, `1.1`: unit-speed proper-time parametrization
`(dt/dτ)² - (dx/dτ)² = 1` for `a ≠ 0`. -/
theorem rindlerVelocity_norm {a : ℝ} (ha : a ≠ 0) (τ : ℝ) :
    deriv (rindlerTime a) τ ^ 2 - deriv (rindlerSpace a) τ ^ 2 = 1 := by
  sorry

/-- `README.md`, Layer 1, `1.1`: constant proper acceleration `a`. -/
theorem rindlerAcceleration_norm (a τ : ℝ) :
    deriv (deriv (rindlerSpace a)) τ ^ 2 - deriv (deriv (rindlerTime a)) τ ^ 2 = a ^ 2 := by
  sorry

/-- Complexified Rindler time coordinate `t_ℂ(τ) = sinh(a τ) / a`. -/
noncomputable def rindlerTimeC (a : ℝ) (τ : ℂ) : ℂ := Complex.sinh (a * τ) / a

/-- Complexified Rindler space coordinate `x_ℂ(τ) = cosh(a τ) / a`. -/
noncomputable def rindlerSpaceC (a : ℝ) (τ : ℂ) : ℂ := Complex.cosh (a * τ) / a

/-- `README.md`, Layer 1, `1.2`: imaginary-time antiperiodicity of `rindlerTimeC` and
`rindlerSpaceC` at `(π / a) * I` for `a ≠ 0`. -/
theorem worldlineC_antiperiodic_pi {a : ℝ} (ha : a ≠ 0) :
    Function.Antiperiodic (rindlerTimeC a) ((Real.pi / a : ℝ) * Complex.I) ∧
      Function.Antiperiodic (rindlerSpaceC a) ((Real.pi / a : ℝ) * Complex.I) := by
  sorry

/-- `README.md`, Layer 1, `1.2`: imaginary-time periodicity at `(2π / a) * I` for `a ≠ 0`. -/
theorem worldlineC_periodic_two_pi {a : ℝ} (ha : a ≠ 0) :
    Function.Periodic (rindlerTimeC a) ((2 * Real.pi / a : ℝ) * Complex.I) ∧
      Function.Periodic (rindlerSpaceC a) ((2 * Real.pi / a : ℝ) * Complex.I) := by
  sorry

/-- `README.md`, Layer 1, `1.2`: minimality of the positive imaginary period `2π / a` of
`rindlerSpaceC a` for `0 < a`. -/
theorem rindlerSpaceC_period_ge {a : ℝ} (ha : 0 < a) {β : ℝ} (hβ : 0 < β)
    (hper : Function.Periodic (rindlerSpaceC a) (β * Complex.I)) :
    2 * Real.pi / a ≤ β := by
  sorry

/-- Unruh temperature `T_U = a / (2π)` in natural units (`ħ = c = k_B = 1`). -/
noncomputable def unruhTemperature (a : ℝ) : ℝ := a / (2 * Real.pi)

/-- `README.md`, Layer 1, `1.3`: `unruhTemperature a` is the inverse of `2π / a` for `a ≠ 0`. -/
theorem unruhTemperature_mul_period {a : ℝ} (ha : a ≠ 0) :
    unruhTemperature a * (2 * Real.pi / a) = 1 := by
  sorry

/-- `README.md`, Layer 1, `1.3`: strict positivity of the Unruh temperature for `0 < a`. -/
theorem unruhTemperature_pos {a : ℝ} (ha : 0 < a) : 0 < unruhTemperature a := by
  sorry

/-- `README.md`, Layer 1, `1.5`: reversing the boost orientation (`z ↦ -z`) negates the KMS
strip inverse temperature (`+β ↦ -β`). -/
theorem kmsStrip_reverse {β : ℝ} (hβ : 0 < β) (F : ℂ → ℂ) (g h : ℝ → ℂ)
    (hcont : ContinuousOn F {z : ℂ | 0 ≤ z.im ∧ z.im ≤ β})
    (hholo : DifferentiableOn ℂ F {z : ℂ | 0 < z.im ∧ z.im < β})
    (hbot : ∀ s : ℝ, F s = g s)
    (htop : ∀ s : ℝ, F (s + β * Complex.I) = h s) :
    ContinuousOn (fun z => F (-z)) {z : ℂ | -β ≤ z.im ∧ z.im ≤ 0} ∧
      DifferentiableOn ℂ (fun z => F (-z)) {z : ℂ | -β < z.im ∧ z.im < 0} ∧
      (∀ s : ℝ, F (-s) = g (-s)) ∧
      (∀ s : ℝ, F (-(s - β * Complex.I)) = h (-s)) := by
  sorry

/-! ## Layer 2 checks: Boundary bits and Bekenstein–Hawking area law (units `k_B = 1`) -/

/-- Area `4 ℓ² log 2` of one boundary bit in terms of characteristic length `ℓ`. -/
noncomputable def bitAreaOfLength (ℓ : ℝ) : ℝ := 4 * ℓ ^ 2 * Real.log 2

/-- Entropy `N log 2` of `N` boundary bits in units `k_B = 1`. -/
noncomputable def boundaryBitsEntropy (N : ℕ) : ℝ := N * Real.log 2

/-- Total boundary area `N * bitAreaOfLength ℓ` of `N` bits. -/
noncomputable def boundaryArea (ℓ : ℝ) (N : ℕ) : ℝ := N * bitAreaOfLength ℓ

/-- Bekenstein–Hawking area-law entropy `S = A / (4 ℓ²)` in units `k_B = 1`. -/
noncomputable def bekensteinHawkingEntropy (A ℓ : ℝ) : ℝ := A / (4 * ℓ ^ 2)

/-- `README.md`, Layer 2, `2.1`: area law on an `N`-bit boundary for `ℓ ≠ 0`. -/
theorem bekensteinHawkingEntropy_boundaryArea {ℓ : ℝ} (hℓ : ℓ ≠ 0) (N : ℕ) :
    bekensteinHawkingEntropy (boundaryArea ℓ N) ℓ = boundaryBitsEntropy N := by
  sorry

/-- `README.md`, Layer 2, `2.2`: characterization of the one-bit area `4 ℓ² log 2` for `ℓ ≠ 0`
and `1 ≤ N`. -/
theorem bekensteinHawkingEntropy_eq_iff {ℓ r : ℝ} (hℓ : ℓ ≠ 0) {N : ℕ} (hN : 1 ≤ N) :
    bekensteinHawkingEntropy (N * r ^ 2) ℓ = boundaryBitsEntropy N ↔
      r ^ 2 = bitAreaOfLength ℓ := by
  sorry

/-! ## Layer 3 checks: Horizon bit energy and Gibbons–Hawking / Clausius relation -/

/-- Squared Planck length `ℓ_P² = G ħ / c³`. -/
noncomputable def planckLengthSq (G hbar c : ℝ) : ℝ := G * hbar / c ^ 3

/-- Area `a₀ = 4 ℓ_P² log 2` of one boundary bit in physical constants `(G, ħ, c)`. -/
noncomputable def bitArea (G hbar c : ℝ) : ℝ := 4 * planckLengthSq G hbar c * Real.log 2

/-- Area-law entropy `S(A) = k_B c³ A / (4 G ħ)`. -/
noncomputable def areaEntropy (kB G hbar c A : ℝ) : ℝ := kB * c ^ 3 * A / (4 * G * hbar)

/-- Gibbons–Hawking de Sitter horizon temperature `T_GH = ħ H / (2 π k_B)`. -/
noncomputable def gibbonsHawkingTemperature (kB hbar H : ℝ) : ℝ :=
  hbar * H / (2 * Real.pi * kB)

/-- Energy `horizonBitEnergy = H c³ a₀ / (8 π G)` associated with one horizon bit. -/
noncomputable def horizonBitEnergy (G hbar c H : ℝ) : ℝ :=
  H * c ^ 3 / (8 * Real.pi * G) * bitArea G hbar c

/-- `README.md`, Layer 3, `3.1`: one bit of horizon area carries entropy `k_B log 2`
(`G, hbar, c ≠ 0`). -/
theorem areaEntropy_bitArea {kB G hbar c : ℝ} (hG : G ≠ 0) (hhb : hbar ≠ 0) (hc : c ≠ 0) :
    areaEntropy kB G hbar c (bitArea G hbar c) = kB * Real.log 2 := by
  sorry

/-- `README.md`, Layer 3, `3.2`: Clausius slope identity
`T_GH · (k_B c³ / (4 G ħ)) = H c³ / (8 π G)` (`kB, hbar ≠ 0`). -/
theorem clausius_density {kB G hbar c H : ℝ} (hkB : kB ≠ 0) (hhb : hbar ≠ 0) :
    gibbonsHawkingTemperature kB hbar H * (kB * c ^ 3 / (4 * G * hbar)) =
      H * c ^ 3 / (8 * Real.pi * G) := by
  sorry

/-- `README.md`, Layer 3, `3.2`: `k_B T_GH log 2 = horizonBitEnergy` (`kB, G, hbar, c ≠ 0`). -/
theorem kB_mul_gibbonsHawkingTemperature_mul_log_two {kB G hbar c H : ℝ}
    (hkB : kB ≠ 0) (hG : G ≠ 0) (hhb : hbar ≠ 0) (hc : c ≠ 0) :
    kB * gibbonsHawkingTemperature kB hbar H * Real.log 2 = horizonBitEnergy G hbar c H := by
  sorry

/-- `README.md`, Layer 3, `3.3`: multiplying `T_GH` by the one-bit entropy `S(a₀)` yields
`horizonBitEnergy` (`kB, G, hbar, c ≠ 0`). -/
theorem gibbonsHawkingTemperature_mul_areaEntropy_bitArea {kB G hbar c H : ℝ}
    (hkB : kB ≠ 0) (hG : G ≠ 0) (hhb : hbar ≠ 0) (hc : c ≠ 0) :
    gibbonsHawkingTemperature kB hbar H * areaEntropy kB G hbar c (bitArea G hbar c) =
      horizonBitEnergy G hbar c H := by
  sorry

/-- `README.md`, Layer 3, `3.3`: closed form `horizonBitEnergy G hbar c H = ħ H / (2 π) * log 2`
(`G, c ≠ 0`). -/
theorem horizonBitEnergy_eq {G hbar c H : ℝ} (hG : G ≠ 0) (hc : c ≠ 0) :
    horizonBitEnergy G hbar c H = hbar * H / (2 * Real.pi) * Real.log 2 := by
  sorry

/-! ## Layer 4: The Clausius relation on a light sheet and Einstein's coupling -/

/-- Area change `∫_{λ₀}^{0} (-R_kk λ) A dλ` of a stationary light sheet. -/
noncomputable def areaChange (Rkk A l₀ : ℝ) : ℝ := ∫ l in l₀..0, (-Rkk * l) * A

/-- Heat `∫_{λ₀}^{0} κ (-λ) T_kk A dλ` through the sheet for the boost field `-κ λ k`. -/
noncomputable def heat (κ Tkk A l₀ : ℝ) : ℝ := ∫ l in l₀..0, κ * (-l) * Tkk * A

/-- The Clausius relation `δQ = T δS` with the Unruh temperature and the area law
`δS = η δA`. -/
def Clausius (η κ Rkk Tkk A l₀ : ℝ) : Prop :=
  heat κ Tkk A l₀ = unruhTemperature κ * (η * areaChange Rkk A l₀)

/-- Bit area law `η_bit = log 2 / a²`: one bit per cell of area `a²`. -/
noncomputable def bitEta (a : ℝ) : ℝ := Real.log 2 / a ^ 2

/-- `README.md`, Layer 4, `4.1`. -/
theorem areaChange_eq (Rkk A l₀ : ℝ) : areaChange Rkk A l₀ = Rkk * A * l₀ ^ 2 / 2 := by
  sorry

/-- `README.md`, Layer 4, `4.1`. -/
theorem heat_eq (κ Tkk A l₀ : ℝ) : heat κ Tkk A l₀ = κ * Tkk * A * l₀ ^ 2 / 2 := by
  sorry

/-- `README.md`, Layer 4, `4.2`: the Clausius relation is `R_kk = (2π / η) T_kk`. -/
theorem clausius_iff {η κ Rkk Tkk A l₀ : ℝ} (hκ : κ ≠ 0) (hA : A ≠ 0) (hl : l₀ ≠ 0)
    (hη : η ≠ 0) : Clausius η κ Rkk Tkk A l₀ ↔ Rkk = 2 * Real.pi / η * Tkk := by
  sorry

/-- `README.md`, Layer 4, `4.2`: with `η = 1 / (4 ℓ²)` the coupling is `8π ℓ²`. -/
theorem eight_pi {ℓ κ Rkk Tkk A l₀ : ℝ} (hℓ : ℓ ≠ 0) (hκ : κ ≠ 0) (hA : A ≠ 0)
    (hl : l₀ ≠ 0) :
    Clausius (1 / (4 * ℓ ^ 2)) κ Rkk Tkk A l₀ ↔ Rkk = 8 * Real.pi * ℓ ^ 2 * Tkk := by
  sorry

/-- `README.md`, Layer 4, `4.3`: `N` cells of area `a²` with one bit each obey the area law
with `η_bit`. -/
theorem entropy_eq_bitEta_mul_area {a : ℝ} (ha : a ≠ 0) (N : ℝ) :
    N * Real.log 2 = bitEta a * (N * a ^ 2) := by
  sorry

/-- `README.md`, Layer 4, `4.3`: the bit coupling is Einstein's iff `a²` is the bit area. -/
theorem coupling_eq_eight_pi_iff (a ℓ : ℝ) :
    2 * Real.pi * a ^ 2 / Real.log 2 = 8 * Real.pi * ℓ ^ 2 ↔ a ^ 2 = bitAreaOfLength ℓ := by
  sorry

/-- `README.md`, Layer 4, `4.3`: with `a² = 4 ℓ² log 2`, Clausius with `η_bit` is
`R_kk = 8π ℓ² T_kk`. -/
theorem clausius_bitEta_eight_pi {a ℓ κ Rkk Tkk A l₀ : ℝ} (ha : a ≠ 0) (hκ : κ ≠ 0)
    (hA : A ≠ 0) (hl : l₀ ≠ 0) (hbit : a ^ 2 = bitAreaOfLength ℓ) :
    Clausius (bitEta a) κ Rkk Tkk A l₀ ↔ Rkk = 8 * Real.pi * ℓ ^ 2 * Tkk := by
  sorry

end TauCetiRoadmap.HorizonThermodynamicsAndUnruh
