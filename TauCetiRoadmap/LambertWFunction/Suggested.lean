module

public import Mathlib

/-!
# The Lambert W function: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the targets of the README, together with the definitions their statements
need. The headlines are the two real branches as inverses of `w ↦ w eʷ` (`lambertW_invOn`,
`lambertWNegOne_invOn`), the real solutions of `w eʷ = x` (`mul_exp_eq_iff_lambertW`), the
Maclaurin series of the principal branch with radius `1/e` (`hasSum_lambertW_series`), the
Hoorfar–Hassani bounds (`lambertW_bounds_of_exp_one_le`), Chatzigeorgiou's bounds for the lower
branch (`lambertWNegOne_bounds`), the solution of `a x + b log x = c`
(`setOf_mul_add_mul_log_eq`) and the convergence of the infinite power tower exactly on
`[e^(-e), e^(1/e)]` (`tendsto_powerTower_iff`).

`lambertW` is the principal branch `W₀` and `lambertWNegOne` the lower branch `W₋₁`. Both are `0`
off their domains.
-/

@[expose] public section

noncomputable section

open Real Filter Set Topology

namespace TauCetiRoadmap.LambertWFunction

/-! ## Layer 1: the two real branches -/

/-- 1.1: the principal branch `W₀`: the largest `w ≥ -1` with `w eʷ ≤ x`. For `x ≥ -1/e` this is
the unique `w ≥ -1` with `w eʷ = x`; for `x < -1/e` the set is empty and the value is `0`. -/
def lambertW (x : ℝ) : ℝ :=
  sSup {w : ℝ | -1 ≤ w ∧ w * exp w ≤ x}

/-- 1.2: the lower branch `W₋₁`: the least `w ≤ -1` with `w eʷ ≤ x`. For `-1/e ≤ x < 0` this is
the unique `w ≤ -1` with `w eʷ = x`; otherwise the set is empty or unbounded below and the value
is `0`. -/
def lambertWNegOne (x : ℝ) : ℝ :=
  sInf {w : ℝ | w ≤ -1 ∧ w * exp w ≤ x}

/-- 1.1: `W₀` maps `[-1/e, ∞)` into `[-1, ∞)` and is inverse to `w ↦ w eʷ` there; it is strictly
increasing and continuous on `[-1/e, ∞)` and tends to `∞`. -/
theorem lambertW_invOn :
    MapsTo lambertW (Ici (-exp (-1))) (Ici (-1)) ∧
      InvOn lambertW (fun w ↦ w * exp w) (Ici (-1)) (Ici (-exp (-1))) ∧
      StrictMonoOn lambertW (Ici (-exp (-1))) ∧ ContinuousOn lambertW (Ici (-exp (-1))) ∧
      Tendsto lambertW atTop atTop := by
  sorry

/-- 1.2: `W₋₁` maps `[-1/e, 0)` into `(-∞, -1]` and is inverse to `w ↦ w eʷ` there; it is
strictly decreasing and continuous on `[-1/e, 0)` and tends to `-∞` at `0⁻`. -/
theorem lambertWNegOne_invOn :
    MapsTo lambertWNegOne (Ico (-exp (-1)) 0) (Iic (-1)) ∧
      InvOn lambertWNegOne (fun w ↦ w * exp w) (Iic (-1)) (Ico (-exp (-1)) 0) ∧
      StrictAntiOn lambertWNegOne (Ico (-exp (-1)) 0) ∧
      ContinuousOn lambertWNegOne (Ico (-exp (-1)) 0) ∧
      Tendsto lambertWNegOne (𝓝[<] 0) atBot := by
  sorry

/-- 1.3: the real solutions of `w eʷ = x`: none for `x < -1/e`, `W₀(x)` for `x ≥ 0`, and `W₀(x)`,
`W₋₁(x)` for `-1/e ≤ x < 0`. -/
theorem mul_exp_eq_iff_lambertW (x w : ℝ) :
    w * exp w = x ↔
      -exp (-1) ≤ x ∧ (w = lambertW x ∨ (x < 0 ∧ w = lambertWNegOne x)) := by
  sorry

/-! ## Layer 2: calculus -/

/-- 2.1: the derivative `W′ = 1/((1 + W) e^W)` of both branches inside their domains. -/
theorem hasDerivAt_lambertW_lambertWNegOne :
    (∀ x, -exp (-1) < x →
        HasDerivAt lambertW ((1 + lambertW x) * exp (lambertW x))⁻¹ x) ∧
      ∀ x ∈ Ioo (-exp (-1)) 0,
        HasDerivAt lambertWNegOne ((1 + lambertWNegOne x) * exp (lambertWNegOne x))⁻¹ x := by
  sorry

/-- 2.2: `W₀` is strictly concave on `[-1/e, ∞)`; `W₋₁` is strictly convex on `[-1/e, -2e⁻²]` and
strictly concave on `[-2e⁻², 0)`. -/
theorem strictConcaveOn_lambertW_and_lambertWNegOne :
    StrictConcaveOn ℝ (Ici (-exp (-1))) lambertW ∧
      StrictConvexOn ℝ (Icc (-exp (-1)) (-2 * exp (-2))) lambertWNegOne ∧
      StrictConcaveOn ℝ (Ico (-2 * exp (-2)) 0) lambertWNegOne := by
  sorry

/-- 2.3: the integrals of both branches, through the primitive `(W² - W + 1) e^W`. -/
theorem integral_lambertW_lambertWNegOne :
    (∀ a b, -exp (-1) ≤ a → -exp (-1) ≤ b →
        ∫ x in a..b, lambertW x =
          (lambertW b ^ 2 - lambertW b + 1) * exp (lambertW b) -
            (lambertW a ^ 2 - lambertW a + 1) * exp (lambertW a)) ∧
      ∀ a ∈ Ico (-exp (-1)) 0, ∀ b ∈ Ico (-exp (-1)) 0,
        ∫ x in a..b, lambertWNegOne x =
          (lambertWNegOne b ^ 2 - lambertWNegOne b + 1) * exp (lambertWNegOne b) -
            (lambertWNegOne a ^ 2 - lambertWNegOne a + 1) * exp (lambertWNegOne a) := by
  sorry

/-! ## Layer 3: the Maclaurin series -/

/-- 3.1: `W₀(x) = ∑_{n ≥ 1} (-n)^(n-1) xⁿ / n!` for `|x| < 1/e`, and the series diverges for
`|x| > 1/e`. The summation index is shifted: the `n`-th term is the term of `x^(n+1)`. -/
theorem hasSum_lambertW_series :
    (∀ x : ℝ, |x| < exp (-1) →
        HasSum (fun n : ℕ ↦ (-1) ^ n * (n + 1 : ℝ) ^ n / (n + 1).factorial * x ^ (n + 1))
          (lambertW x)) ∧
      ∀ x : ℝ, exp (-1) < |x| →
        ¬ Summable (fun n : ℕ ↦ (-1) ^ n * (n + 1 : ℝ) ^ n / (n + 1).factorial * x ^ (n + 1)) := by
  sorry

/-! ## Layer 4: explicit bounds -/

/-- 4.1: the Hoorfar–Hassani bounds for `x ≥ e`, and `W₀(x) - (log x - log log x) → 0`. -/
theorem lambertW_bounds_of_exp_one_le :
    (∀ x, exp 1 ≤ x →
        log x - log (log x) + log (log x) / (2 * log x) ≤ lambertW x ∧
          lambertW x ≤ log x - log (log x) / 2 ∧
          lambertW x ≤ log x - log (log x) + exp 1 / (exp 1 - 1) * (log (log x) / log x)) ∧
      Tendsto (fun x ↦ lambertW x - (log x - log (log x))) atTop (𝓝 0) := by
  sorry

/-- 4.2: `W₀(x) ≤ log ((x + y) / (1 + log y))` for `x ≥ -1/e` and `y > 1/e`, with equality exactly
when `x = y log y`. -/
theorem lambertW_le_log_div {x y : ℝ} (hx : -exp (-1) ≤ x) (hy : exp (-1) < y) :
    lambertW x ≤ log ((x + y) / (1 + log y)) ∧
      (lambertW x = log ((x + y) / (1 + log y)) ↔ x = y * log y) := by
  sorry

/-- 4.3: for `x > 1`, `W₀(x) ≥ log x (log x - log log x + 1) / (1 + log x)`, with equality exactly
at `x = e`, and `W₀(x) ≤ (log x) ^ (log x / (1 + log x))`. -/
theorem lambertW_bounds_of_one_lt {x : ℝ} (hx : 1 < x) :
    log x / (1 + log x) * (log x - log (log x) + 1) ≤ lambertW x ∧
      (lambertW x = log x / (1 + log x) * (log x - log (log x) + 1) ↔ x = exp 1) ∧
      lambertW x ≤ log x ^ (log x / (1 + log x)) := by
  sorry

/-- 4.4: Chatzigeorgiou's bounds: for `u > 0`,
`-1 - √(2u) - u < W₋₁(-e^(-u-1)) < -1 - √(2u) - 2u/3`. -/
theorem lambertWNegOne_bounds {u : ℝ} (hu : 0 < u) :
    -1 - √(2 * u) - u < lambertWNegOne (-exp (-u - 1)) ∧
      lambertWNegOne (-exp (-u - 1)) < -1 - √(2 * u) - 2 * u / 3 := by
  sorry

/-! ## Layer 5: equations and the power tower -/

/-- 5.1: the positive solutions of `a x + b log x = c`, with `z = (a/b) e^(c/b)`: one solution
`(b/a) W₀(z)` if `ab > 0`; none if `ab < 0` and `z < -1/e`; `(b/a) W₀(z)` and `(b/a) W₋₁(z)` if
`ab < 0` and `z ≥ -1/e`. -/
theorem setOf_mul_add_mul_log_eq (a b c : ℝ) :
    (0 < a * b →
        {x : ℝ | 0 < x ∧ a * x + b * log x = c} = {b / a * lambertW (a / b * exp (c / b))}) ∧
      (a * b < 0 → a / b * exp (c / b) < -exp (-1) →
        {x : ℝ | 0 < x ∧ a * x + b * log x = c} = ∅) ∧
      (a * b < 0 → -exp (-1) ≤ a / b * exp (c / b) →
        {x : ℝ | 0 < x ∧ a * x + b * log x = c} =
          {b / a * lambertW (a / b * exp (c / b)),
            b / a * lambertWNegOne (a / b * exp (c / b))}) := by
  sorry

/-- 5.2: the power tower `1, a, a^a, a^(a^a), …`: the `n`-th term is `n` applications of
`t ↦ a ^ t` to `1`. -/
def powerTower (a : ℝ) (n : ℕ) : ℝ :=
  (fun t : ℝ ↦ a ^ t)^[n] 1

/-- 5.2: for `a > 0` the power tower converges exactly when `e^(-e) ≤ a ≤ e^(1/e)`, its limit is
then `e^(-W₀(-log a))`, and it tends to `∞` for `a > e^(1/e)`. -/
theorem tendsto_powerTower_iff {a : ℝ} (ha : 0 < a) :
    ((∃ L, Tendsto (powerTower a) atTop (𝓝 L)) ↔ exp (-exp 1) ≤ a ∧ a ≤ exp (exp (-1))) ∧
      (exp (-exp 1) ≤ a → a ≤ exp (exp (-1)) →
        Tendsto (powerTower a) atTop (𝓝 (exp (-lambertW (-log a))))) ∧
      (exp (exp (-1)) < a → Tendsto (powerTower a) atTop atTop) := by
  sorry

/-- 5.3: the Hoorfar–Hassani bounds on the limit `h(a) = e^(-W₀(-log a))` of the power tower, for
`e^(-e) ≤ a ≤ e^(1/e)`, with `λ = e - 1 - log (e - 1)`. -/
theorem powerTower_limit_bounds {a : ℝ} (h₁ : exp (-exp 1) ≤ a) (h₂ : a ≤ exp (exp (-1))) :
    (1 + log (1 - log a)) / (1 - 2 * log a) ≤ exp (-lambertW (-log a)) ∧
      exp (-lambertW (-log a)) ≤
        (exp 1 - 1 - log (exp 1 - 1) + log (1 - log a)) / (1 - 2 * log a) := by
  sorry

end TauCetiRoadmap.LambertWFunction
