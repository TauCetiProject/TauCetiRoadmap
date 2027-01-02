# Roadmap: quadratic functionals with singular endpoints

**Summary.** The equation `(f u')' = g u` is the Euler equation of the quadratic functional
`∫ (f u'² + g u²) dx`. When is the functional nonnegative for all functions `u` that vanish near the
ends of the interval? For regular coefficients the answer goes back to Legendre and Jacobi: the
solution that vanishes at one end must not vanish inside the interval. This roadmap treats singular
ends, where `f` may vanish or the coefficients may be unbounded.

There the right solution to test is the principal solution, the smallest one near the singular end.
The main theorem says that for `f > 0` and `g` continuous inside the interval, the functional is
nonnegative if and only if a solution that is principal at one end has no zero inside. When `f` and
`g` behave like the powers `A x^α` and `−C x^{α−2}` with `A > 0`, the roadmap decides whether there
are negative functions concentrated at the singular point: there are if `4C > (α − 1)²A`, there are
none if `4C < (α − 1)²A`, and in the case of equality there are none if the coefficients approach
the powers at a rate `x^σ`. The case `α = 0` is the inverse-square potential, and `α = 2` is a
double zero of the leading coefficient.

A weaker singularity is a simple pole of the potential in `y'' = qy`. There the solutions are
continuous, and the one-sided derivatives have a logarithm that cancels in their difference. The
solution that is `1` at the pole and vanishes at both ends of the interval has a jump of the
derivative, and the jump with the opposite sign is the minimum of the energy among the absolutely
continuous functions with square integrable derivative and these three values, when functions that
vanish at the pole have nonnegative energy.

The nearest roadmaps are RegularSturmLiouvilleProblems, which has the eigenvalues, the Prüfer angle
and the comparison and oscillation theorems for the same equation with coefficients that are regular
up to both ends; OperatorTheory/UnboundedOperators, which builds the self-adjoint operators of
singular Sturm–Liouville expressions and compares the Friedrichs extension with the boundary
condition given by principal solutions, while the criteria for the sign of the form are here;
HardyHilbertAndCarlemanInequalities, whose power-weighted Hardy inequalities are used at a singular
point of power type; and RiemannianGeometry, whose index form along a geodesic is the regular
problem for vector fields.

Layer 1 treats coefficients that are continuous inside the interval. Layer 2 decides positivity near
a singular point of power type and describes the small and the large solution. Layer 3 proves the
criterion for the whole interval, first for principal solutions in general. Layer 4 treats a simple
pole of the potential, defines the jump of the derivative, and relates it to the energy. In plasma
physics the results of Layers 2 and 3 contain the criteria of Suydam and Newcomb, and Layer 4 occurs
in the theory of tearing modes.

## Conventions

- All functions are real. `energy f g u a b` is `∫ (f u'² + g u²) dx` from `a` to `b`.
- `IsTrial u a b` says that `u` is `C¹` with compact support in the open interval, and
  `IsNonneg f g a b` says that the energy of all such functions is nonnegative.
- `IsJacobi f g v s` says that `v` solves `(f v')' = g v` on `s`. Only `f v'` has to be
  differentiable, so `f` need not be. For `f > 0` and `g` continuous on an open interval this is the
  system `v' = p/f`, `p' = gv` for the pair of `v` and `p = fv'`, so a solution is determined by the
  values of `v` and `fv'` at one point, these can be prescribed, and a solution on a smaller
  interval extends (§1.1).
- In Layers 2 and 3 a singular endpoint of power type is `0`.
- In Layer 4 the equation is `y'' = q y`, and `IsSolution q y s` says that `y` solves it on `s`. The
  potential has the form `q(x) = c/x + r(x)`. This is the case `f = 1` of the equation above
  (`isSolution_iff_isJacobi`).
- `IsOuterSolution q y L₁ L₂ D` describes the normalized two-sided Dirichlet solution, in short the
  *outer solution*: `y` is continuous on `[−L₁, L₂]`, where `L₁, L₂ > 0`, it solves the equation
  there without the point `0`, and `y(−L₁) = y(L₂) = 0` and `y(0) = 1`. The number `D` is the limit
  of `y'(x) − y'(−x)` for `x → 0` from the right. In the theory of tearing modes it is called `Δ'`.

## Layer 1: regular coefficients

### 1.1 The identity of Legendre and Jacobi, the Wronskian and approximation

- **Completing the square** (`energy_eq_integral_sq_add`): for `f > 0` and `u`, `w` of class `C¹` on
  `[a, b]` and `f` and `g` continuous there, the energy of `u` is the integral of
  `f (u' − (w/f)u)² + (g − w' − w²/f)u²` plus the difference of `wu²` at the ends. With `w = fv'/v`
  this is Jacobi's lemma (Giaquinta–Hildebrandt, Chapter 5, §2.1, p. 279).
- **Constancy of the Wronskian** (`exists_wronskian_eq`): for two solutions `u` and `v` on an open
  interval the function `f(uv' − u'v)` is constant. No regularity of `f` or `g` is assumed.
- **Approximation by trial functions** (`exists_isTrial_approx`): let `w` be absolutely continuous
  with `w' ∈ L²`, and zero outside `[c, d]`. For `c' < c`, `d < d'` and `η > 0` there is a trial
  function `φ` on `(c', d')` with `|φ − w| < η` everywhere and `∫ (φ' − w')² < η`.
- **Solutions with given data** (prose): let `f > 0` and `g` be continuous on an open interval `I`.
  For `m ∈ I` and real numbers `y₀` and `p₀` there is exactly one solution `v` on `I` with
  `v(m) = y₀` and `(fv')(m) = p₀`. A solution on an open subinterval is the restriction of a
  solution on `I`. So `v` and `fv'` have no common zero, unless `v = 0`.
- **Consequence** (prose): let `f > 0` and `g` be continuous on `(a, b)`. If there is `w` of class
  `C¹` with `w' + w²/f ≤ g` in `(a, b)`, the functional is nonnegative.

*Proof route.* Expand the square and use `(wu²)' = w'u² + 2wuu'`. In the second target only `fu'`
and `fv'` are differentiable, so write the function as `u(fv') − (fu')v`; its derivative is
`u'fv' + ugv − guv − fu'v' = 0`. For the third target approximate `w'` in `L²` by a continuous
function with compact support, multiply it by a continuous cutoff that is `1` on `[c, d]` and has
its support in `(c', d')`, and subtract the multiple of a fixed bump function that makes the
integral zero. This multiple is small because `∫ w' = 0`. The integral of the result is `φ`, and
`|φ − w|` is at most `(d' − c')^{1/2}` times the `L²` distance of the derivatives.

For the fourth target let `p = fv'`. On a compact subinterval that contains `m` in its interior the
coefficients of the system `v' = p/f`, `p' = gv` are continuous, and Tau Ceti's theorem gives a
continuous solution of its integral form with the given values at `m`. The integrands are
continuous, so the integral equations can be differentiated inside the subinterval. Conversely,
`v' = p/f` and `p' = gv` are continuous for a solution `v`, so it satisfies the integral form, and
Tau Ceti's uniqueness theorem applies. So the solutions on an increasing sequence of compact
subintervals agree and define one on `I`.

*Needs:* Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt`,
`MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`; Tau Ceti `Analysis/ODE/Caratheodory`.

**Checks.**
- `f = 1`, `g = −1` and `w = −tan x` on an interval inside `(−π/2, π/2)`: `w' + w² = −1`, and the
  energy is the integral of `(u' + u tan x)²` plus boundary terms.
- `w = 0`: the identity is trivial, and the consequence is the case `g ≥ 0`.
- `f = 1`, `g = −1` on `[0, 4]`: `u = sin(πx/4)` vanishes at the ends and has the energy
  `2(π²/16 − 1) < 0`, so by the first target there is no `w` of class `C¹` on `[0, 4]` with
  `w' + w² ≤ −1`.
- `f(x) = 1 + |x|` and `g = 0`: `u = 1` and `v = sign(x) log(1 + |x|)` are solutions, with
  `fv' = 1`, and the constant is `1`. The function `f` has no derivative at `0`.

### 1.2 Jacobi's criterion

- **Criterion** (`isNonneg_iff_ne_zero`): let `f > 0` and `g` be continuous on `[a, b)`, and let `v`
  be the solution with `v(a) = 0` and `(fv')(a) = 1`. The functional is nonnegative on `(a, b)` if
  and only if `v` has no zero in `(a, b)`.

There is no condition at `b`. The criterion is in Giaquinta–Hildebrandt, Chapter 5, §§2.1 and 2.2:
the theorem on p. 280 and the remark on Hilbert's necessary condition on p. 281, with strict forms
in Theorems 1 and 2, pp. 283–284. See also Van Brunt, Theorem 10.4.3, p. 236, and Theorem 10.4.6,
p. 237. These books treat smooth coefficients on a closed interval.

*Proof route.* With `f` and `g` extended to the left of `a` by their values at `a`, §1.1 gives the
solution `v`. If `v > 0`, a support lies in `[a', b']` with `a' > a`, and §1.1 applies with
`w = fv'/v`. If `v(c) = 0` with `c < b`, take `v` on `(a, c)` and zero after `c`. Its energy is
zero. It has a corner at `c`: adding `εψ` with a smooth `ψ` that has its support near `c` changes
the energy by `2ε(fv')(c)ψ(c) + O(ε²)`, and `(fv')(c) ≠ 0` by uniqueness, so the energy can be made
negative. Since `f` and `g` are bounded near `a`, `v' = O(1)` and `v = O(x − a)`, a linear cutoff
between `a + ε` and `a + 2ε` changes the energy by `O(ε)`. The result has compact support in
`(a, b)` and is approximated by trial functions with §1.1.

*Needs:* §1.1.

**Checks.**
- `f = 1`, `g = −1` on `(0, b)`: `v = sin x`, so the functional is nonnegative if and only if
  `b ≤ π`.
- In this example with `b = π` the solution vanishes at `b`, and the functional is nonnegative. A
  zero at the end is allowed.
- The solution `cos x` has a zero in `(0, π)`. A solution that does not vanish at `a` does not
  decide the question.

### 1.3 Positive solutions

- **Existence of a positive solution** (`isNonneg_iff_exists_jacobi_pos`): let `f > 0` and `g` be
  continuous on the open interval. The functional is nonnegative if and only if there is a solution
  `v > 0` on `(a, b)`.
- **Riccati inequality** (`isNonneg_iff_exists_riccati`): this holds if and only if there is `w` of
  class `C¹` with `w' + w²/f ≤ g`.

There is no condition at either end.

*Proof route.* Let `a_n ↓ a`. By §1.2 the solution that vanishes at `a_n` has no zero in `(a_n, b)`;
let `v_n` be its multiple with the value `1` at a fixed point `m`. Let `χ` and `φ` be the solutions
with the values `(1, 0)` and `(0, 1)` of `(v, fv')` at `m`. Then `v_n = χ + s_nφ`. Near `m` the
function `φ` is positive on the right and negative on the left, so `v_n > 0` at one fixed point on
each side of `m` bounds `s_n` from both sides. For a limit `s` of a subsequence `v = χ + sφ ≥ 0` and
`v(m) = 1`. At an interior zero of `v` also `v'` would vanish, and then `v = 0`; so `v > 0`. Then
`w = fv'/v` satisfies the Riccati equation. The converse is §1.1.

*Needs:* §§1.1, 1.2.

**Checks.**
- `f = 1`, `g = −1` on `(0, π)`: `v = sin x` and `w = cot x`.
- `f = 1`, `g = −1/(4x²)` on `(0, b)`: `v = √x`, and the statement is Hardy's inequality on the
  interval.
- `f = 1`, `g = −1` on `(0, 4)`: every solution `sin(x + s)` has a zero in the interval, and the
  functional takes negative values.

## Layer 2: a singular point of power type

In this layer `α` is a real number, `f(x)/x^α → A > 0` and `g(x)/x^{α−2} → −C` for `x → 0` from the
right. The number that decides is `(α − 1)²A − 4C`.

### 2.1 Positivity near the singular point

- **Negative functions at every scale** (`exists_neg_near`): if `4C > (α − 1)²A`, then for each
  `δ > 0` the functional takes negative values on functions with support in `(0, δ)`.
- **Positivity** (`exists_isNonneg_near`): if `4C < (α − 1)²A`, the functional is nonnegative on
  `(0, δ)` for some `δ > 0`.

For `α = 0` this is Hardy's inequality with its sharp constant; OperatorTheory/UnboundedOperators
§4.8 has the inequality for the inverse-square potential on the half-line, and its failure for
`C > 1/4`. For `α = 2` it is Suydam's criterion in the theory of a plasma column (Freidberg,
§11.5.2, pp. 465–470; Goedbloed et al., (9.110)–(9.112), p. 350).

*Proof route.* For `f = Ax^α` and `g = −Cx^{α−2}`, the substitution `u = x^{(1−α)/2} φ(log x)` gives
`∫ (Aφ'² + ((α − 1)²A/4 − C)φ²)`, in the variable `log x`. If `4C > (α − 1)²A`, take a long and
slowly varying `φ` with support far to the left; the errors from `f` and `g` are at most
`η ∫ (φ'² + φ²)` times a constant, with `η → 0`. In the other case use `f ≥ (A − η)x^α`,
`g ≥ −(C + η)x^{α−2}` with a small `η`. If `C < 0`, as for `α = 1`, take `η ≤ −C`; then nothing more
is needed. Otherwise use the weighted Hardy inequality
`(α − 1)² ∫ x^{α−2}u² ≤ 4 ∫ x^α u'²` for `α ≠ 1`. It is Tau Ceti's
`TauCeti.hardy_rpow_weight_le` for `α < 1` and `TauCeti.hardy_tail_rpow_weight_le` for `α > 1`, both
with `p = 2`, `ε = α/2` and the function `|u'|`, since `|u(x)|` is at most the integral of `|u'|`
over `(0, x)` and over `(x, ∞)`.

*Needs:* Tau Ceti `TauCeti.hardy_rpow_weight_le`, `TauCeti.hardy_tail_rpow_weight_le`.

**Checks.**
- `f = x²`, `g = −1/2`: the solution `x^{−1/2} cos(½ log x)` has zeros with the ratio
  `e^{2π} ≈ 535.5`. The negative functions exist, but they extend over a large ratio of scales.
- `f = x²`, `g = −3/16`: the solutions are `x^{−1/4}` and `x^{−3/4}`, both positive.
- `f = 1`, `g = −C/x²`: the threshold is `C = 1/4`.
- `f = x`, `g = −C/x`: the threshold is `C = 0`, and `cos(√C log x)` solves the equation for
  `C > 0`.

### 2.2 The critical case

- **Positivity for `4C = (α − 1)²A`** (`exists_isNonneg_near_of_critical`): if `f ≥ Ax^α − Mx^{α+σ}`
  and `g ≥ −((α − 1)²A/4)x^{α−2} − Mx^{α−2+σ}` near zero, for some `σ > 0`, then the functional is
  nonnegative on `(0, δ)` for some `δ > 0`.

*Proof route.* With `u = x^{(1−α)/2}φ(x)` the main part of the energy is `A ∫ xφ'² dx`. The errors
are at most a constant times `∫ x^σ (xφ'² + φ²/x) dx`. For `φ` with support in `(0, δ)`,
`∫ x^{σ−1}φ² dx ≤ (4/σ²) ∫ x^{σ+1}φ'² dx`, so the errors are at most a multiple of `δ^σ ∫ xφ'² dx`.
This is the inequality of §2.1 with the exponent `σ + 1 > 1`, hence the tail form.

*Needs:* §2.1; Tau Ceti `TauCeti.hardy_tail_rpow_weight_le`.

**Checks.**
- `f = x²`, `g = −1/4`: `v = x^{−1/2}` is a positive solution on `(0, ∞)`.
- `f = x²`, `g = −1/4 − k/(log x)²` with `k > 1/4`: with `u = x^{−1/2}φ(log x)` the equation is
  `φ'' = −kφ/(log x)²`, whose solutions oscillate. The errors tend to zero, but not like a power of
  `x`, and the conclusion fails.
- `f = x`, `g = −k` with a constant `k`: here `α = 1`, `C = 0` and `σ = 1`, and there is no
  condition on `k` near zero. These are radial functions in the plane.

### 2.3 Small and large solutions

The exponents are the roots `p₁ > p₂` of `p² + (α − 1)p + C/A = 0`, for `4C < (α − 1)²A`. Their
difference is `ν = ((α − 1)² − 4C/A)^{1/2} > 0`, and `2p₁ + α = 1 + ν`, `2p₂ + α = 1 − ν`. A
solution is called *small* (`IsSmall`) if `x^{α−2}v²` is integrable near zero. In this section
`f > 0` on `(0, b)`.

- **Two kinds of solutions** (`isSmall_and_tendsto_or`): let `4C < (α − 1)²A`, and let `v` be a
  solution on `(0, b)` that is not zero. Either `v` is small and `x v'/v → p₁` for `x → 0`, or `v`
  is not small and `x v'/v → p₂`.
- **The small solution** (`exists_small_solution`): if `4C < (α − 1)²A`, there is a small solution
  on `(0, b)` that is not zero, and every small solution is a multiple of it.
- **Asymptotic forms** (`exists_small_and_large_solution`): if moreover `f = Ax^α + O(x^{α+σ})` and
  `g = −Cx^{α−2} + O(x^{α−2+σ})` with `σ > 0`, there are solutions `v₁ ~ x^{p₁}` and `v₂ ~ x^{p₂}`.

The first two targets assume only the limits of `f/x^α` and `g/x^{α−2}`. The third needs a rate.

*Proof route.*
1. *No zeros near the singular point.* By §2.1 the functional is nonnegative on some `(0, δ)`, and
   by §1.3 there is a solution `w > 0` there. For a solution `v` the derivative of `v/w` is
   `k/(fw²)` with a constant `k` (§1.1), so `v/w` is constant or strictly monotone, and a nonzero
   `v` has at most one zero in `(0, δ)`. Hence `v ≠ 0` on some `(0, d]`.
2. *The Riccati equation.* On `(0, d]` let `r = x^{1−α}fv'/v`. In the variable `t = log x`, which
   runs to `−∞`, `dr/dt = (1 − α)r + x^{2−α}g − (x^α/f)r²`. This is
   `−(r − Ap₁)(r − Ap₂)/A + e(t)(1 + r²)` with `e(t) → 0`.
3. *Every solution has a limit.* Let `0 < ε < Aν/2`. There are `c > 0` and `T` such that for `t < T`
   `dr/dt ≤ −c(1 + r²)` if `r ≥ Ap₁ + ε` or `r ≤ Ap₂ − ε`, and `dr/dt ≥ c(1 + r²)` if
   `Ap₂ + ε ≤ r ≤ Ap₁ − ε`. Follow `r` for decreasing `t`. If `r > Ap₁ + ε` at one point, then `r`
   increases and is infinite after a finite time, which is impossible since `r` is defined for all
   `t < T`. If `r < Ap₁ − ε` at one point, then `r` reaches `[Ap₂ − ε, Ap₂ + ε]` after a finite time
   and stays there. So for each `ε` either `|r − Ap₁| ≤ ε` for all `t < T`, or `|r − Ap₂| ≤ ε` for
   all sufficiently small `t`. The two cases exclude each other, also for different `ε`, so `r`
   tends to `Ap₁` or to `Ap₂`, and `x v'/v = (x^α/f)r` tends to `p₁` or to `p₂`.
4. *Small and not small.* Integration gives `|v| = x^{p₁+o(1)}` or `|v| = x^{p₂+o(1)}`. In the first
   case `x^{α−2}v² = x^{−1+ν+o(1)}` is integrable, in the second `x^{−1−ν+o(1)}` is not.
5. *Existence.* Let `w > 0` be as in step 1. If it belongs to `p₂`, then `1/(fw²) = x^{−1+ν+o(1)}`
   is integrable near zero, and `v(x) = w(x) ∫₀ˣ ds/(fw²)` is a solution with
   `v = x^{p₂+ν+o(1)} = x^{p₁+o(1)}`. So `v` belongs to `p₁`.
6. *Uniqueness.* If `v` and `ṽ` both belong to `p₁`, the constant `f(vṽ' − v'ṽ)` equals `x^{α−1}vṽ`
   times the difference of their functions `r`, which is `x^{ν+o(1)}`. So the constant is zero, and
   `ṽ` is a multiple of `v`.
7. *Asymptotic forms.* For the small solution let `ρ = r − Ap₁`. With a rate, step 2 becomes
   `dρ/dt = −λρ + h` with `λ = (r − Ap₂)/A → ν` and `h = O(e^{σt})`. As `ρ` is bounded for
   `t → −∞`, integration from `−∞` gives `ρ = O(e^{σt})`. So `x v'/v − p₁ = O(x^σ)` is integrable
   with respect to `dx/x`, and `x^{−p₁}v` has a limit that is not zero. This gives `v₁`. Then
   `v₂(x) = Aν v₁(x) ∫ₓ^d ds/(fv₁²)` is a solution, and it is `~ x^{p₁−ν} = x^{p₂}` because the
   integrand is `~ s^{−1−ν}/A`. Both continue to `(0, b)`.

*Needs:* §§1.1, 1.3, 2.1.

**Checks.**
- `f = x²`, `g = 0`: `v₁ = 1` and `v₂ = 1/x`.
- `f = x²`, `g = −x²`: `v₁ = sin x / x` and `v₂ = cos x / x`.
- `f = x²` and `g = 1/log x` on `(0, 1)`: here `α = 2`, `C = 0`, `p₁ = 0` and `p₂ = −1`. The small
  solution is `v = −log x`, with `x v'/v = 1/log x → 0`, but no multiple of it is `~ x⁰ = 1`. Limits
  of the coefficients do not give the asymptotic forms.
- `f = x²`, `g = −1/4`: the solutions are `x^{−1/2}` and `x^{−1/2} log x`. No solution except zero
  is small, and the critical case is excluded.

## Layer 3: singular points and the whole interval

### 3.1 Admissible functions

Let `f > 0` be continuous on `(0, b]` with `f ≤ Mx^α`. A function `u` is *admissible* if it is
locally absolutely continuous on `(0, b]`, `u(b) = 0`, and `fu'²` and `x^{α−2}u²` are integrable on
`(0, b)`.

- **Density** (`exists_isTrial_weighted_lt`): for an admissible `u` and `η > 0` there is a trial
  function `φ` on `(0, b)` such that `f(u' − φ')² + x^{α−2}(u − φ)²` is integrable with an integral
  less than `η`.
- **Energy inequality** (`energy_nonneg_of_isNonneg`): let `g` also be continuous on `(0, b]` with
  `|g| ≤ Mx^{α−2}`. If the functional is nonnegative on trial functions, then it is nonnegative on
  all admissible functions.

For `α = 2` the condition on `u`, besides the integrability of `fu'²`, is that `u²` is integrable.
So such an endpoint does not impose a boundary condition, and unbounded functions may be used.

*Proof route.* Multiply `u` by a cutoff that rises linearly from `0` to `1` between `ε` and `2ε`.
Its derivative is at most `2/x`, so the square of the distance to `u` in the weighted norm is at
most a constant times `∫ (fu'² + x^{α−2}u²) dx` over `(0, 2ε)`, which tends to zero. On `[ε, b]` the
function `f` has a positive lower bound, so there `u' ∈ L²`. Near `b` use a cutoff that falls from
`1` to `0` between `b − 2ε` and `b − ε`; since `|u(x)|² ≤ (b − x) ∫ₓ^b u'²`, the error again tends
to zero. The product has compact support in `(0, b)` and a square integrable derivative, and on a
compact subinterval `f` and `x^{α−2}` are bounded, so §1.1 gives the trial function. For the second
target the energy is a quadratic form that is bounded by `max(1, M)` times the square of the
weighted norm, so it is continuous in this norm.

*Needs:* §1.1.

**Checks.**
- `f = x²`, `u = x^{−1/4} − 1` on `(0, 1)`: `fu'² = x^{−1/2}/16` and `u²` are integrable, and `u` is
  not bounded.
- `f = x²`, `u = x^{−3/4}` near zero: `u²` is not integrable, and `fu'²` is not either.
- `f = 1`, `g = −c` and `u = cos(πx/2)` on `(0, 1)`, with `π²/4 < c < π²`: the energy of `u` is
  `π²/8 − c/2 < 0`, but the functional is nonnegative on trial functions. Here `α = 0`, and
  `x^{−2}u²` is not integrable.

### 3.2 The criterion for principal solutions

A solution `v` is *principal* at `a` (`IsPrincipal`) if it has no zero in some interval `(a, d]`
with `d < b` and `∫ dx/(fv²)` over `(a, d)` is infinite. In this section `f > 0` and `g` are
continuous on `(a, b)`.

- **Existence and uniqueness** (`exists_isPrincipal`): if the functional is nonnegative on `(a, d)`
  for some `d ∈ (a, b]`, there is a solution on `(a, b)` that is principal at `a`, and every other
  one is a multiple of it.
- **Criterion** (`isNonneg_iff_principal_ne_zero`): let the solution `v` on `(a, b)` be principal at
  `a`. The functional is nonnegative on `(a, b)` if and only if `v` has no zero in `(a, b)`.
- **Small solutions** (`isNonneg_iff_small_solution_ne_zero`): let `a = 0` and `f ≤ Mx^α` near zero,
  and let `v ≠ 0` be a solution with `x^{α−2}v²` integrable near zero. The functional is nonnegative
  on `(0, b)` if and only if `v` has no zero in `(0, b)`.

There is no condition at `b`. The criterion contains §1.2, since a solution with `v(a) = 0` at a
regular endpoint is principal, and it also applies in the critical case, where §2.3 gives no small
solution. The third target for `α = 2` is Newcomb's criterion (Freidberg, §11.5.3, pp. 470–475;
Goedbloed et al., §7.5.3, p. 289).

*Proof route.* For the existence §1.3 gives a solution `w > 0` on `(a, d)`; continue it to `(a, b)`.
If it is not principal, `I(x) = ∫ₐˣ ds/(fw²)` is finite, and `v = wI` is a solution with
`1/(fv²) = I'/I²`, whose integral over `(x, d')` is `1/I(x) − 1/I(d') → ∞`. For the uniqueness let
`v` and `ṽ` be principal and positive near `a`, and let `k = f(vṽ' − v'ṽ)`. Then
`(ṽ/v)' = k/(fv²)`, and since `ṽ/v > 0` near `a` and the integral diverges, `k ≤ 0`. By symmetry
`k = 0`.

For the criterion, if `v` has no zero, use §1.3. Conversely let the functional be nonnegative. By
§1.3 there is a solution `w > 0`, and `k = f(v'w − vw')` is constant. If `k = 0`, `v` is a multiple
of `w`. Otherwise `(v/w)' = k/(fw²)`, so `v/w` is strictly monotone, and one may take `v > 0` near
`a`. As `(w/v)' = −k/(fv²)` and `w/v > 0`, the divergence of the integral gives `k > 0`. So `v/w` is
positive near `a` and increasing, and `v` has no zero.

For small solutions, if the functional is nonnegative and `w > 0` is a solution, `v/w` is constant
or strictly monotone, so `v` has no zero near `0`. The integral is infinite because
`(∫ dx/x)² ≤ ∫ x^{α−2}v² dx · ∫ dx/(x^α v²)`, so `v` is principal.

*Needs:* §§1.1, 1.3.

**Checks.**
- `f = x²`, `g = 0` on `(0, b)`: `v = 1` is principal at `0`, since `∫ dx/x²` diverges, and
  `v = 1/x` is not, since then `fv² = 1`.
- `f = x²`, `g = −κ²x²`: `v = sin(κx)/x`, and the functional is nonnegative if and only if `κb ≤ π`.
- In this example the large solution `cos(κx)/x` vanishes at `π/(2κ)`. A solution that is not
  principal gives a wrong answer.
- The critical case `f = x²`, `g = −1/4 − x²`: `v = x^{−1/2}J₀(x)` is principal and not square
  integrable, and the functional is nonnegative if and only if `b ≤ 2.4048…`, the first zero of
  `J₀`.
- `g ≥ 0`: a principal solution has no zero, and the functional is nonnegative.
- `f = 1`, `g = −1` on `(0, π)` and `v = cos x`: the integral over `(0, π/2)` is infinite, but it
  diverges at `π/2`, where `v = 0`. So `v` is not principal at `0`, and its zero does not decide the
  question. The condition `v(d) ≠ 0` is needed.

### 3.3 Singular points inside the interval

- **Separation** (`isNonneg_iff_left_and_right`): let `f` and `g` be continuous on `(a, b)`, with
  `|f| ≤ M|x − c|` near a point `c` inside. The functional is nonnegative on `(a, b)` if and only if
  it is on `(a, c)` and on `(c, b)`.

So with finitely many zeros of `f` of this kind, the intervals between them are tested one by one
with §3.2. On an interval with two singular ends it is enough to test the principal solution of one
end.

*Proof route.* One direction holds since trial functions on a part are trial functions on the whole.
For the other let `u` be a trial function on `(a, b)`, and multiply it by the factor that is
`θ(2 − log|x − c|/log η)` for `x ≠ c` and `0` for `x = c`, where `0 < η < 1` and `θ` is a smooth
function that is `0` on `(−∞, 0]` and `1` on `[1, ∞)`. This factor is smooth, `0` for `|x − c| ≤ η²`
and `1` for `|x − c| ≥ η`, and its derivative is at most a constant divided by `|x − c| log(1/η)`.
The product is the sum of a trial function on `(a, c)` and one on `(c, b)`. Since `|f| ≤ M|x − c|`
near `c` and `u`, `u'` and `g` are bounded there, the change of the energy is `O(1/log(1/η))`. The
coefficient `f` may have other zeros here, and it need not be bounded near `a` or `b`.

*Needs:* Mathlib `Real.smoothTransition`.

**Checks.**
- `f = x²` and `g ≥ −1/4` on `(−1, 1)`: the functional is nonnegative on both halves, so on the
  interval.
- `f = 1`, `g = −c` on `(−1, 1)`: on each half the functional is nonnegative for `c ≤ π²`, but on
  the whole interval only for `c ≤ π²/4`. The zero of `f` separates the two sides.
- `f = |x|^β` with `0 ≤ β < 1`: a function with `u(0) = 1` and `u(1) = 0` has `∫₀¹ fu'² ≥ 1 − β`, so
  a cutoff near `0` costs a fixed amount of energy. The bound `M|x − c|` cannot be replaced by
  `M|x − c|^β`.

## Layer 4: a simple pole of the potential

### 4.1 Solutions near the pole

- **Limits** (`exists_tendsto_sub_log`): let `q = c/x + r` on `(0, b)` with `r` integrable. For
  every solution of `y'' = qy` the limits `y₀ = lim y` and `y₁ = lim (y' − c y₀ log x)` exist for
  `x → 0`.
- **Data at the pole** (`exists_solution_of_data`): if `r` is also continuous on `(0, b)`, there is
  exactly one solution for each pair `(y₀, y₁)`.

So `y'` has a limit if and only if `c y₀ = 0`. The logarithm is described in Biskamp, (4.17)–(4.19),
p. 86.

*Proof route.* Let `z = y' − c y log x`. Then `y' = z + c (log x) y` and
`z' = (r − c² (log x)²) y − c (log x) z`, a linear system whose coefficients are integrable on
`(0, b)`. A solution of `y'' = qy` satisfies the equation at every point, while Tau Ceti's theory is
for solutions of the integral form of the system, so the first step is to pass from one to the other
on `[ε, b']` with `0 < ε < b' < b`. There `y` is continuous, so `(y')' = qy` is integrable, and the
fundamental theorem of calculus for a function with a derivative at every point that is integrable
gives the integral equations for `y` and `z`. The system has a solution in the integral form that is
continuous on `[0, b']` and has the values of `(y, z)` at `b'`. By uniqueness on each `[ε, b']` it
is `(y, z)`, so `y` and `z` have limits at zero. Now `y' = O(|log x|)`, so `y − y₀ = O(x |log x|)`,
and the limit of `y' − c y₀ log x` is that of `z`.

For the second target solve the system on `[0, b]` with the value `(y₀, y₁)` at `0`. If `r` is
continuous, the integrands are continuous on `(0, b)`, so the integral equations can be
differentiated at every point there, and `y'' = qy`. Uniqueness is that of the system, by the first
step.

*Needs:* Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt`; Tau Ceti
`Analysis/ODE/Caratheodory`.

**Checks.**
- `y'' = y/x`: the solution `2√x K₁(2√x)` has `y₀ = 1` and `y₁ = 2γ ≈ 1.15443`. The values of
  `y' − log x` at `10⁻²`, `10⁻⁴` and `10⁻⁶` are `1.09976`, `1.15343` and `1.15442`.
- The solution `√x I₁(2√x) = x + x²/2 + …` has `y₀ = 0` and `y₁ = 1`, without a logarithm.
- `c = 0` and `r = 1/(2√x)`, which is integrable but not bounded: every solution has limits of `y`
  and `y'` at `0`.
- `y'' = 2y/x²`: the solutions are `x²` and `1/x`, and the second has no limit. A double pole is
  excluded.

### 4.2 The jump of the derivative

- **Existence of the jump** (`exists_isOuterSolution`): let `q = c/x + r` on both sides of `0`, with
  `r` continuous on `[−L₁, L₂]`. If on each side the only solution that vanishes at `0` and at the
  end is zero, there is an outer solution `y` with a number `D`.
- **Uniqueness** (prose): `y` and `D` are then unique.

The coefficient `c` is the same on both sides, so the logarithms cancel in `y'(x) − y'(−x)`, while
the one-sided derivatives do not exist if `c ≠ 0` (Biskamp, pp. 86–88).

*Proof route.* On each side combine the solutions with the data `(1, 0)` and `(0, 1)` of §4.1, so
that the result vanishes at the end. The logarithms are `c log |x|` on both sides.

*Needs:* §4.1.

**Checks.**
- `q = 0`: `y = 1 − x/L₂` for `x > 0` and `1 + x/L₁` for `x < 0`, and `D = −1/L₁ − 1/L₂`.
- `q = 1/x` and `L₁ = L₂ = 1`: `D ≈ −0.7589`.
- `q = −π²/L²` and `L₁ = L₂ = L`: `sin(πx/L)` vanishes at both ends of `(0, L)`, a solution with
  `y(0) = 1` has `y(L) = −1`, and there is no outer solution.

### 4.3 The jump and the energy

`outerEnergy q u L₁ L₂ δ` is the integral of `u'² + qu²` over the parts of `[−L₁, L₂]` with
`|x| > δ`.

- **Energy of the outer solution** (`tendsto_outerEnergy`): it tends to `−D` for `δ → 0`.
- **Minimum** (`exists_neg_jump_le_outerEnergy`): let the functional be nonnegative on `(−L₁, 0)`
  and on `(0, L₂)`. For each absolutely continuous `u` with `u' ∈ L²`, `u(0) = 1` and
  `u(−L₁) = u(L₂) = 0` the energy has a limit for `δ → 0`, and it is at least `−D`.

The function `y` belongs to this class, so `−D` is the minimum, and it is attained. So `D > 0` is
equivalent to the existence of a function with negative energy that does not vanish at the singular
point, when functions that vanish there have nonnegative energy. For a tearing mode this is the
condition for instability (Biskamp, pp. 86–87, and (4.30), p. 89).

*Proof route.* Integrate by parts outside `(−δ, δ)`. The boundary terms are
`−y'(δ)y(δ) + y'(−δ)y(−δ)`, and `y(±δ) − 1 = O(δ |log δ|)`. For the minimum note that
`u − 1 = O(√|x|)`, so that `(u² − 1)/x` is integrable, and the integral of `c/x` over `δ < |x|` is
the constant `c log(L₂/L₁)`. So the energy has a limit. By §4.1 `y'` is at most a constant plus a
multiple of `|log|x||`, so `y' ∈ L²`. Let `h = u − y`, so that `h = O(√|x|)`. Expand the energy of
`u = y + h`. The mixed terms are the boundary terms `∓2y'(±δ)h(±δ)`, which tend to zero. The energy
of `h` is nonnegative on each side by the energy inequality of §3.1 with `f = 1` and `α = 0`, after
a reflection on the left. It needs `x^{−2}h²` to be integrable, which is Hardy's inequality on
`(0, L₂]`, and on `(0, L₁]` after the reflection, since `h` vanishes at zero and `h' ∈ L²`.

*Needs:* §§3.1, 4.1, 4.2; Tau Ceti `TauCeti.hardy_integrableOn_Ioc_div_sq`.

**Checks.**
- `q = 0` and `L₁ = L₂ = 1`: `−D = 2`, and `u = 1 − x²` has the energy `8/3`.
- `q = k² − 2/cosh² x`, as a limit for `L₁, L₂ → ∞`: `y = e^{−k|x|}(1 + tanh|x|/k)` and
  `D = 2(1/k − k)`, which is `3`, `0` and `−3` for `k = 1/2`, `1` and `2` (Biskamp, (4.22) and
  (4.23), p. 87).
- `q = 1/x` and `L₁ = L₂ = 1`: `−outerEnergy` is `−0.5841`, `−0.7010` and `−0.7469` for `δ = 10⁻²`,
  `10⁻³` and `10⁻⁴`, and converges like `δ (log δ)²` to `D ≈ −0.7589`.
- The unrestricted integral of `qu²` does not converge absolutely if `c ≠ 0`. The symmetric limit is
  part of the statement.

### 4.4 Dependence on a parameter

Let `q` be as in §4.2, and let `D(l)` be the jump for the potential `q + l`.

- **Outer solutions nearby** (`eventually_exists_isOuterSolution`): if there is an outer solution
  for `q`, there is one for `q + l` for all `l` near `0`.
- **Derivative of the jump** (`hasDerivAt_jump`): if there are outer solutions `y_l` for the
  potentials `q + l` for all `l` near `κ`, then `D` has the derivative `−∫ y_κ² dx` at `κ`.
- **Monotonicity** (prose): `D` decreases strictly with `κ`, so on an interval of values `κ` for
  which there are outer solutions there is at most one with `D = 0`.

*Proof route.* Multiply the equation for `κ` by the solution for `κ'` and subtract. The integral
over `|x| > δ` leaves `D(κ') − D(κ) = −(κ' − κ) ∫ y_κ y_κ' dx`. It remains to show that `y_κ'` tends
to `y_κ` uniformly. A solution on one side that vanishes at both ends is zero: for such a `ψ` the
constant `yψ' − y'ψ`, with the outer solution `y`, is zero at the end and has the limit `ψ'(0)` at
the pole. So the outer solution is unique, and the solution with the data `(0, 1)` of §4.1 is not
zero at the end. The difference of two solutions for `κ` and `κ'` with the same data at zero solves
the system of §4.1 with a small integrable right side, so it is uniformly small. Hence the solutions
with the data `(1, 0)` and `(0, 1)` are continuous in the parameter, the second is still not zero at
the end for a parameter near `κ`, which gives the first target, and the data of the outer solution
are continuous in it.

*Needs:* §§1.1, 4.1, 4.2; Tau Ceti `Analysis/ODE/Caratheodory`.

**Checks.**
- `q = 0` for `L₁, L₂ → ∞`: `D = −2√κ`, with the derivative `−1/√κ`, and `∫ e^{−2√κ|x|} dx = 1/√κ`.
- The second example of §4.3 with `κ = k²`: `dD/dκ = −(1 + k^{−2})/k`, which is `−10`, `−2` and
  `−0.625` for `k = 1/2`, `1` and `2`. A quadrature of `y²` gives `10`, `2` and `0.625`.
- `D` can have a pole as a function of `κ`, where there is no outer solution: for `q = −c` and
  `L₁ = L₂ = 1`, `D = −2√c' cot √c'` with `c' = c − κ`, which has a pole at `c' = π²`. The formula
  for the derivative holds only between poles.

## Downstream consumers

- Stability of a cylindrical plasma: localized modes (§§2.1, 2.2) and modes in the whole column
  (§§3.2, 3.3).
- Tearing modes in a plane or cylindrical current sheet: §§4.1–4.4.
- The second variation in the calculus of variations with one variable: §§1.2, 1.3 and 3.2.
- Radial Schrödinger operators with an inverse-square or a Coulomb potential, after a change of the
  unknown function: §§2.1, 2.3 and 4.1.

## Scope and ownership

This roadmap owns criteria for nonnegativity of one-dimensional quadratic functionals with singular
endpoints, by means of principal solutions, the asymptotic forms of the small and large solutions at
a singular point of power type, and the jump of the derivative at a simple pole of the potential. It
does not own the following.

- Regular eigenvalue problems, Prüfer angles, the count of zeros, and Sturm's comparison and
  oscillation theorems are RegularSturmLiouvilleProblems §§1.1–1.4 and 2.1–2.4, on a compact
  interval with coefficients that are continuous up to both ends. Its equation `−(pu')' + qu = λru`
  is the one here for `p = f`, `q = g`, `r = 1` and `λ = 0`. It treats neither the sign of the
  quadratic form nor singular ends. Sturm's separation theorem is the case of two equal equations in
  its §1.4. Here the quotient of two solutions is used directly, because the sign of its derivative
  is needed at a singular end.
- Closed forms, form domains, self-adjoint extensions and Weyl's alternative are
  OperatorTheory/UnboundedOperators §§4.7, 4.8 and 4.10. For the exact potential `−C/x²` on the
  half-line the case `α = 0` of §2.1 is Hardy's inequality of §4.8 there, with the failure of a
  lower bound for a larger `C`. The targets here are for coefficients that have the powers only as
  limits, for every `α`, and on an interval `(0, δ)`.
- Weighted Hardy inequalities and their constants are HardyHilbertAndCarlemanInequalities §§2.2 and
  2.3. Tau Ceti has the cases used here. It also has the inequality of §2.1 for the exact powers
  `x^{m+2}` and `x^m` with a natural number `m`, with the remainder and the sharp constant, in
  `TauCeti.radialHardy_weighted_remainder` and `TauCeti.exists_radialHardy_weighted_lt`.
- Tau Ceti's `TauCeti.mul_wronskian_eq_of_sturmLiouville` is the constancy of the Wronskian for a
  differentiable leading coefficient and solutions with two derivatives. The target of §1.1 has
  only `fv'` differentiable, which is what the later sections need.
- Tau Ceti's `TauCeti.scalarIndex` is the form `∫ (u'² + Buu' + Cu²)` on `[0, c]`, with its
  polarization, and `TauCeti.hasDerivAt_jacobi_logDeriv` is the Riccati equation for operator
  solutions of `J'' = −KJ` (`Analysis/Calculus/Variational/ScalarIndex`,
  `Analysis/ODE/Jacobi/Basic`). Neither comes with a criterion for the sign of the form.
- Index forms and conjugate points of geodesics are RiemannianGeometry, and the direct method for
  the minimization of functionals is VariationalMethods.
- The derivation of the functionals from the equations of magnetohydrodynamics is not treated.

## Exact supplier contracts

### From Mathlib

- `intervalIntegral.integral_eq_sub_of_hasDerivAt`: the fundamental theorem of calculus for a
  derivative that exists at every point and is integrable (§§1.1, 4.1), in
  `Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`.
- `MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`: density of the continuous functions
  with compact support in `L²` (§1.1), in `Mathlib/MeasureTheory/Function/ContinuousMapDense.lean`.
- `Real.smoothTransition`: the function `θ` of §3.3.

### From Tau Ceti

- `Analysis/ODE/Caratheodory`: linear equations with integrable coefficients. Used are
  `TauCeti.exists_continuousOn_forall_mem_Icc_eq_picard` and
  `TauCeti.eqOn_of_forall_mem_Icc_eq_picard`, existence and uniqueness for the integral equation
  (§§1.1, 4.1), and `TauCeti.norm_le_mul_exp_of_forall_mem_Icc_eq_picard`, the bound of a solution
  by its data and the right side (§4.4).
- `MeasureTheory/Integral/Hardy`: `TauCeti.hardy_rpow_weight_le` (§2.1) and
  `TauCeti.hardy_tail_rpow_weight_le` (§§2.1, 2.2), Hardy's inequality with a power as weight.
- `Analysis/Inequalities/Hardy/Interval`: `TauCeti.hardy_integrableOn_Ioc_div_sq`, the integrability
  of `(h/x)²` on `(0, a]` for an absolutely continuous function `h` that vanishes at zero, with
  `h' ∈ L²` (§4.3).

## Beyond this roadmap

- The accumulation of eigenvalues at zero when `4C > (α − 1)²A`, and the relation of the number of
  zeros to the number of negative eigenvalues.
- Systems of equations, where the solution is replaced by a matrix.
- Boundary terms for a functional with a free end.
- The resistive layer that connects the two sides of the singular point.

## Prior formalization

The Lean project lean-plasma (Braams, Apache 2.0), at commit `800389f`, proves the following without
`sorry`. Module names are relative to `Alpha/Plasma/`.

- `Magnetohydrodynamics/SuydamCriterion`: the first target of §2.1 for `α = 2`.
- `Magnetohydrodynamics/SuydamMarginal`: the target of §2.2 for `α = 2` and `σ = 1`.
- `Reconnection/TearingIndex`: the first target of §4.1, and the limit of `y'(x) − y'(−x)` in §4.2.
- `Reconnection/HarrisTearing`: the second example of §4.3.

## References

- D. Biskamp, *Magnetic Reconnection in Plasmas*, Cambridge University Press, 2000; §4.1.
- J. P. Freidberg, *Ideal MHD*, Cambridge University Press, 2014; §11.5.
- M. Giaquinta and S. Hildebrandt, *Calculus of Variations I*, Springer, 2004; Chapter 5, §2.
- H. Goedbloed, R. Keppens and S. Poedts, *Magnetohydrodynamics of Laboratory and Astrophysical
  Plasmas*, Cambridge University Press, 2019; §§7.5.3, 9.4.
- B. van Brunt, *The Calculus of Variations*, Springer, 2004; Chapter 10.
