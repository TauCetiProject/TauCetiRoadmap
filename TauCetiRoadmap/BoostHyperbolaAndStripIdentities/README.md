# Roadmap: Boost hyperbolas, strip reversal, and a ramp-integral balance

**Summary.** This roadmap collects three elementary identities over `Mathlib`: (1) the hyperbola `(sinh(a τ) / a, cosh(a τ) / a)`, whose real form satisfies `x² - t² = 1 / a²` with unit speed and constant acceleration `a`, and whose complexification is antiperiodic with antiperiod `(π / a) i` and periodic with period `(2π / a) i`, the least positive imaginary period being `2π / a`; (2) the reversal `z ↦ -z` of the strip `0 ≤ Im z ≤ β`, which carries continuous functions holomorphic in the interior to the strip `-β ≤ Im z ≤ 0`; and (3) the ramp integral `∫_{l₀}^{0} (-c l) A dl = c A l₀² / 2` and the equivalence, for nonzero parameters, between the balance of two ramp integrals and the proportionality `R = (2π / η) T`.

**Motivation (not part of the formalisation).** These identities are the elementary steps of the Rindler-wedge and light-sheet arguments of horizon thermodynamics. The statements below use no physical constants and no field-theoretic structure, and the physical reading is not claimed here. The wedge KMS state of a free scalar field, the area law, boundary bits and Einstein's coupling are outside this roadmap.

## Conventions

- **Hyperbola.** For `a, τ : ℝ`, `hyperbolaTime a τ = Real.sinh (a * τ) / a` and `hyperbolaSpace a τ = Real.cosh (a * τ) / a`; their complexifications `hyperbolaTimeC a τ` and `hyperbolaSpaceC a τ` take `τ : ℂ`. Witness: at `a = 1`, `τ = 0` the point is `(0, 1)`, and `1² - 0² = 1 / 1²`.
- **Inverse period.** `periodInverse a = a / (2 * Real.pi)`. Witness: `periodInverse (2 * Real.pi) = 1`, and `2π / (2π) = 1`.
- **Ramp integral.** `rampIntegral c A l₀ = ∫ l in l₀..0, (-c * l) * A`. Witness: `rampIntegral 1 1 (-1) = 1 / 2`.
- **Balance.** `RampBalance η κ R T A l₀` means `rampIntegral (κ * T) A l₀ = periodInverse κ * (η * rampIntegral R A l₀)`. Witness: at `η = 1`, `κ = 2π`, `R = T = A = 1`, `l₀ = -1` both sides equal `π`.

## Layer 1: Hyperbolas, complex periods, and strip reversal

### 1.1 Real identities (`hyperbolaSpace_sq_sub_hyperbolaTime_sq`, `hyperbolaVelocity_norm`, `hyperbolaAcceleration_norm`)

Prove `hyperbolaSpace a τ ^ 2 - hyperbolaTime a τ ^ 2 = 1 / a ^ 2` and `deriv (deriv (hyperbolaSpace a)) τ ^ 2 - deriv (deriv (hyperbolaTime a)) τ ^ 2 = a ^ 2` (for all `a : ℝ`), and `deriv (hyperbolaTime a) τ ^ 2 - deriv (hyperbolaSpace a) τ ^ 2 = 1` for `a ≠ 0`.
*Source:* `Real.cosh_sq`, `Real.hasDerivAt_sinh`, `Real.hasDerivAt_cosh` in `Mathlib`.
*Needs:* Mathlib `Real.cosh_sq`, `Real.hasDerivAt_sinh`, `Real.hasDerivAt_cosh`.

### 1.2 Complex periods (`hyperbolaC_antiperiodic_pi`, `hyperbolaC_periodic_two_pi`, `hyperbolaSpaceC_period_ge`)

For `a ≠ 0`, prove that `hyperbolaTimeC a` and `hyperbolaSpaceC a` are antiperiodic with antiperiod `(Real.pi / a : ℝ) * Complex.I` and periodic with period `(2 * Real.pi / a : ℝ) * Complex.I`. For `0 < a` and `0 < β`, prove `2 * Real.pi / a ≤ β` for any imaginary period `β * Complex.I` of `hyperbolaSpaceC a`.
*Source:* `Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic` in `Mathlib`.
*Needs:* Mathlib `Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic`.

### 1.3 The inverse period (`periodInverse_mul_period`, `periodInverse_pos`)

Prove `periodInverse a * (2 * Real.pi / a) = 1` for `a ≠ 0` and `0 < periodInverse a` for `0 < a`.
*Needs:* Mathlib `Real.pi_pos`.

### 1.4 Reversal of the strip (`stripReverse`)

For any `β > 0` and any complex function `F` continuous on `{ z : ℂ | 0 ≤ z.im ∧ z.im ≤ β }` and holomorphic on `{ z : ℂ | 0 < z.im ∧ z.im < β }` satisfying `F s = g s` and `F (s + β * I) = h s` for `s : ℝ`, prove that `G z := F (-z)` is continuous on `{ z : ℂ | -β ≤ z.im ∧ z.im ≤ 0 }` and holomorphic on `{ z : ℂ | -β < z.im ∧ z.im < 0 }` with `G s = g (-s)` and `G (s - β * I) = h (-s)`.
*Source:* Composition of `F` with `Neg` in `Mathlib` (`ContinuousOn.comp`, `DifferentiableOn.comp`).
*Needs:* Mathlib `ContinuousOn.comp`, `DifferentiableOn.comp`.

## Layer 2: The ramp integral and its balance equation

### 2.1 The ramp integral (`rampIntegral_eq`)

Prove `rampIntegral c A l₀ = c * A * l₀ ^ 2 / 2`.
*Proof sketch:* `intervalIntegral.integral_const_mul` and `integral_id`.
*Needs:* Mathlib `intervalIntegral.integral_const_mul`, `integral_id`.

### 2.2 The balance equation (`rampBalance_iff`)

For `κ ≠ 0`, `A ≠ 0`, `l₀ ≠ 0` and `η ≠ 0`, prove `RampBalance η κ R T A l₀ ↔ R = 2 * Real.pi / η * T`.
*Needs:* 1.3 (`periodInverse`) and 2.1.

## Scope and ownership

- This roadmap owns `hyperbolaTime`, `hyperbolaSpace`, `hyperbolaTimeC`, `hyperbolaSpaceC`, `periodInverse`, `rampIntegral` and `RampBalance`.
- The general KMS strip characterization belongs to `VonNeumannAlgebras` (`V10.KMS`) and `TauCeti.CStarAction.IsKMSState`; 1.4 states only the elementary reversal of the strip.
- Horizon thermodynamics, boundary bits, the cosmological constant and Einstein's coupling are not part of this roadmap and are not used by it.

## References

- `Mathlib` modules `Mathlib/Analysis/SpecialFunctions/Trigonometric/` and `Mathlib/Analysis/SpecialFunctions/Exp.lean` (hyperbolic functions and their periodicity), and `Mathlib/MeasureTheory/Integral/IntervalIntegral/` (`integral_id`, `integral_const_mul`).
