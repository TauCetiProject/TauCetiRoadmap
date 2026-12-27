# Roadmap: de Haan theory and the logarithmic Tauberian theorem

**Summary.** Harmonic sums and the power series for the logarithm both grow like
`log t` at reciprocal scale. The difference tends to Euler's constant. The same
constant measures the error in replacing a cumulative mass by its Laplace transform
for an entire class of measures.

For a positive measure on the nonnegative half-line with finite Laplace transform at
every positive parameter, write `U(t)` for its mass up to and including `t` and
`H(t)` for its transform at `1/t`. Let `L` be measurable, slowly varying and eventually
positive. For any real `c`, the following law for `f = U` is equivalent to the same
law for `f = H`. For every $u>0$ require

$$
\lim_{t\to\infty}\frac{f(tu)-f(t)}{L(t)}=c\log u.
$$

Either law gives `[U(t) − H(t)] / L(t) → c γ`, with `γ` Euler's constant.
We develop this law for general measurable functions (class Π), and its
inverse form (class Γ) for increasing functions with jumps and flat stretches.

InfinitelyDivisibleLawsAndTriangularArrays provides first-order variation and
Karamata's Laplace theorem. StableLocalLimitTheorems supplies Potter bounds.
The logarithmic theorem gives access to the boundary case of tail summation
in CondensationInRandomTrees and to small differences of slowly varying
renewal functions. Layer 1 proves uniformity and bounds. Layer 2 represents
the functions by integrals. Layer 3 proves the transform theorem. Layer 4
uses the real-variable results to pass between ratios and inverse increments.

## Conventions

Functions are real on the real line. All asymptotic statements concern infinity
unless a different endpoint is named. Measurability means Borel measurability.
`L` throughout is measurable and satisfies `IsSlowlyVarying` of
InfinitelyDivisibleLawsAndTriangularArrays §6.1. Thus it is positive on some
tail. An auxiliary with negative sign can instead have its sign in `c`.
We include zero coefficients in the increment law. A limit divided by an
eventually positive function imposes no conditions at its earlier zeros.
All integrals in a real variable use Lebesgue measure unless specified.

## Layer 1: Multiplicative increments

### 1.1 Auxiliary functions

Define `IsPiVariation f L c` by measurability of `f`, the two requirements
on `L` and the displayed increment law. Prove stability under addition with
the same auxiliary (add coefficients), scalar multiplication, additive
constants (`add_const`), measurable changes on a bounded initial interval and measurable
perturbations `g − f = o(L)` (`perturb`). If `g` is another such auxiliary for
`f` with coefficient `b ≠ 0`, prove `g/L → c/b` (`compare`). Conversely
replacing `L` by a measurable eventually positive function asymptotic to it
preserves the law (`congr_aux`). These follow from slow variation and division of increments
at `u = exp 1`.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §6.1.

**Check.** The constant profile has coefficient zero for every auxiliary.
For `f(t) = (log t)²`, `L(t) = log t`, the coefficient is two.

### 1.2 Uniform convergence

Prove `uniform` on every `[a,b]` with `a > 0`. Deduce convergence along any
multiplier tending to a positive real number.

**Route.** Subtract the limiting function and use sequences. To treat `tₙ → ∞`,
`vₙ → 1`, apply Egorov on `[1,2]` separately to the increments based at `tₙ`
and at `tₙ vₙ`, discarding sets of length less than `1/8`. For large `n` the
first good set meets the second dilated by `vₙ`, by the measure scaling law.
Compare at that common argument. The two logs differ by `log vₙ` and
`L(tₙ vₙ)/L(tₙ) → 1` by the supplier. This proves the zero limit for
the moving increment. Split at a fixed multiplier to get any positive
limit, then use compactness. This proves the measurable case directly.

*Needs:* §1.1, InfinitelyDivisibleLawsAndTriangularArrays §6.1, Mathlib Egorov and Lebesgue scaling.

### 1.3 A bound when both arguments are large

Prove `bound`. For every `δ > 0` there are `C,X > 0` such that for `t,y ≥ X`,
`|f(y) − f(t)| / L(t) ≤ C max((y/t)^δ,(t/y)^δ)`. For `y ≥ t` telescope
at successive doublings with a last ratio in `[1,2]`. Bound the increment
at each step by a constant times its local auxiliary and compare that
auxiliary with `L(t)` by Potter with exponent `δ/2`. For `y < t` telescope
downwards, always using the smaller endpoint as base and comparing it to
`t`. Both geometric sums work also for a single step.
Deduce local boundedness on a tail and `|f(t)| / L(t) = O(t^δ)` (`growth`) by fixing
one endpoint and using Potter also for `1/L(t)`.

*Needs:* §1.2, StableLocalLimitTheorems §1.4.

**Check.** Extending the estimate to all positive `y` can fail after
changing `f` to `exp(1/y)` on `(0,1)`.

## Layer 2: Representation and density

### 2.1 Removing the running mean

Set `r_X(t) = f(t) − t⁻¹ ∫_X^t f` for `t ≥ X > 0` (`residual`).
Prove `residual_limit`. For all sufficiently large fixed cutoffs `X` the
integrals on compact subintervals of `[X,∞)` exist and `r_X(t)/L(t) → c`.
Indeed the expression is an integral of normalized differences over
`[X/t,1]` plus `X f(t)/(t L(t))`. Apply §1.3 with `0 < δ < 1` and integrate
`−c log u`. Moving the cutoff across a finite integral has negligible effect
since `t L(t) → ∞`, by Potter. Thus `residual_zero` gives the same limit at cutoff zero
whenever `f` is integrable on each bounded positive interval including at zero.
This is the first-power case of BGT Theorem 3.7.1.

*Needs:* §§1.1–1.3, StableLocalLimitTheorems §1.4, Mathlib dominated convergence.

### 2.2 A representation with one coefficient function

Prove `pi_iff_representation`. A measurable `f` satisfies the increment law
iff for some `X > 0` and measurable `r` with `r(t)/L(t) → c` and `r(t)/t`
integrable on every `[X,z]` with `z ≥ X`,

`f(x) = r(x) + ∫_X^x r(t) dt/t` for every `x ≥ X`.

Take `r = r_X`. For $X\le x$ Fubini gives

$$
\int_X^x\frac{r_X(t)}t\,dt
=\int_X^x\frac{f(t)}t\,dt-\int_X^x f(y)\int_y^x\frac{dt}{t^2}\,dy
=\frac1x\int_X^x f(y)\,dy.
$$

Absolute integrability follows from the positive cutoff and §2.1.
In reverse, the endpoint difference divided by `L(x)` tends to zero and
uniform convergence of the rescaled integrand on the interval between one
and the multiplier gives the result. Prove `exists_pi` for every `c` by
taking `r = cL` beyond a cutoff where Potter gives local boundedness,
extending `f` by zero below the cutoff. Compare BGT Theorems 3.6.6 and 3.7.3.

*Needs:* §2.1, InfinitelyDivisibleLawsAndTriangularArrays §6.1, StableLocalLimitTheorems §1.4, Mathlib Fubini.

### 2.3 Density at index zero

Fix a real cutoff `a`. For `g` integrable on every `(a,z]` and monotone in either direction on
some tail prove `primitive_pi_iff`. The primitive from `a` has the
increment law iff `t g(t)/L(t) → c` (BGT Theorem 3.6.8).
Integrate over a fixed ratio interval for sufficiency. For necessity
sandwich `g(t)` between adjacent averages on `[t/u,t]` and `[t,tu]`,
`u > 1`, and let `u` decrease to one. The order of the bounds reverses
with monotonicity.

*Needs:* §1.1, InfinitelyDivisibleLawsAndTriangularArrays §6.1, Mathlib interval integrals.

**Check.** The density `(1 + sin t)/t` above one has a
primitive starting at one with coefficient one for `L = 1` by integration by parts. Its
normalized density has no limit.

## Layer 3: Laplace–Stieltjes transforms

### 3.1 A positive moment criterion

Let `μ` be locally finite on `ℝ≥0`, `U` its mass function and
`Q(t) = ∫_[0,t] p μ(dp)` (`moment`). Prove `mass_pi_iff`.
The law for `U` is equivalent to `Q(t)/(t L(t)) → c`.
Tonelli gives `Q(t) = t U(t) − ∫_0^t U`. Use §2.1 in the forward
direction. In reverse use the same Fubini identity as in §2.2 with `r = Q/t`.
It differs from `r_X(t)` by `−(∫₀^X U)/t`. Thus the representation
for `U` includes the constant mean `(∫₀^X U)/X`, which disappears from
the increments by `add_const`.
Include measurability and finiteness of both functions on compact intervals.

*Needs:* §1.1, §§2.1–2.2, InfinitelyDivisibleLawsAndTriangularArrays §6.4, Mathlib Tonelli.

### 3.2 The logarithmic Tauberian equivalence

Assume the kernel `exp(−sp)` integrable against `μ` for every `s > 0`.
With `H(t) = laplaceTransform μ (1/t)` (`profile`), prove `laplace_pi_iff`,
the equivalence in the Summary (BGT Theorem 3.9.1). Prove also that
a coefficient occurring here must be nonnegative. More generally
`nonneg` follows by testing the increment at two for any function
nondecreasing on a tail. For local finiteness use the kernel at one.
On `[0,n]` the mass is at most `exp(n) laplaceTransform μ 1`. The
integer intervals also give σ-finiteness.

**Route.** Use `ν(dp) = p μ(dp)`, the existing
`TauCeti.bernsteinLevyDerivativeMeasure μ`. It is finite on compact sets
with finite transforms by absorbing the factor into half the exponential.
Its mass function is `Q`. To differentiate at `s > 0` use
`ProbabilityTheory.hasDerivAt_integral_pow_mul_exp_real` with `n = 0` and
variable `p ↦ −p`. The open positive ray lies in the exponential
integrability set. Apply `TauCeti.laplaceTransform_bernsteinLevyDerivativeMeasure`
to the derivative, using our bound above since `μ` may have infinite mass
at infinity. Thus the negative derivative of the original transform is
`D(s) = laplaceTransform ν s`, nonincreasing. Karamata at index one for
`ν` equates the moment limit with `D(1/t)/(t L(t)) → c`.
Integrate `D` between `1/(tu)` and `1/t` and use uniform slow variation for
one implication. For the other, bound `D(1/t)` between averages on
`[1/(tu),1/t]` and `[1/t,u/t]` for `u > 1`. The limiting bounds after
division by `t L(t)` are `c log(u)/(u−1)` and `c log(u)/(1−1/u)`. Let
`u ↓ 1`. Measurability of the totalized profile follows by parameter
integration, including the zero assigned to a divergent Bochner integral.

*Needs:* §3.1, InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4, Tau Ceti Laplace transform, Mathlib differentiation under the integral.

### 3.3 The Euler correction

With the integrability of §3.2 and the increment law for `U`, prove
`mass_sub_profile`, the signed remainder in the Summary (BGT Theorem 3.9.1).
State the same conclusion under the increment law for `H`
(`mass_sub_of_profile`) by §3.2. Apply
`laplaceTransform_eq_mul_integral_massFunction` at `1/t > 0` and
substitute `v = y/t` to get `H(t) = ∫_0^∞ exp(−v) U(tv) dv`.
Above `v = X/t` apply §1.3 with `δ = 1/2` and dominated convergence.
Below it use monotonicity and nonnegativity to bound the absolute normalized
contribution by `X U(t)/(t L(t)) → 0`. The remaining integral is
`−c ∫_0^∞ exp(−v) log v dv`.

*Needs:* §§1.1, 1.3, §3.2, InfinitelyDivisibleLawsAndTriangularArrays §6.4, Mathlib Real.eulerMascheroniConstant_eq_neg_integral_log.

**Check.** Unit mass at zero gives `U = H = 1` on the positive half-line
and coefficient zero. For mass `1/n` at each positive integer, harmonic
sums have coefficient one with `L = 1` by integral comparison. The
transform is `−log(1−exp(−1/t)) = log t + o(1)`. The correction is
`+γ` in the order stated.

## Layer 4: Gamma variation and generalized inverses

### 4.1 Uniform shifts

A `Profile` is nondecreasing and right continuous on `[0,∞)`, nonnegative
at zero and tending to infinity. Its values on the negative axis are
irrelevant. `IsGammaVariation F g` requires a profile, eventual positivity
of `g`, and for each real `u`,

`F(x + u g(x))/F(x) → exp u`.

Prove `shift`. For every fixed `u`, `x + u g(x) → ∞`. Convergence of
the ratios is uniform on bounded shift intervals. The
auxiliary is `SelfNeglecting`, meaning eventual positivity, `g(x)/x → 0`
and `g(x+u g(x))/g(x) → 1` uniformly there. Also `F(xu)/F(x) → ∞` for
`u > 1`. Prove uniqueness of the auxiliary up to equivalence, and that
any equivalent auxiliary works (`compare`, `congr_aux`, BGT §3.10,
Propositions 3.10.2–3 and 3.10.6). Show that relative errors tending to
zero also preserve self-neglect (`SelfNeglecting.congr`).

First use a finite grid and monotonicity for uniformity on bounded
**nonnegative** shifts. Put `y = x+u g(x)`, `0 ≤ u ≤ 1`. The value
`F(y+g(y))/F(x)` differs from `exp(u+1)` by a quantity tending uniformly
to zero. Squeeze between shifts `u+1±ε` based at `x`. This forces
`g(y)/g(x) → 1` uniformly.

Fix `ε > 0`. Starting sufficiently far out, iterate `xₙ₊₁ = xₙ + g(xₙ)`.
The profile grows by at least a factor of two at each step, so the grid
escapes every compact set. Summing
`g(xₙ₊₁)−g(xₙ) ≤ ε · (xₙ₊₁ − xₙ)` gives `limsup g(xₙ)/xₙ ≤ ε`.
The uniform comparison on each grid interval gives sublinearity
everywhere. Now all bounded shifts stay on the positive half-line and
tend uniformly to infinity. Repeat the grid and squeeze for signed
shifts and for two auxiliaries. For equivalence replace a bounded
shift by a bounded shift times the auxiliary ratio. For rapid variation
compare with every fixed positive shift.

*Needs:* Mathlib real limits, exponential and compactness.

**Check.** `F(x) = exp x − 1`, `g(x) = 1` satisfies the law, even with
`F(0) = 0` (`exp_sub_one`). The profile
`exp(floor x)` fails at shift `1/2` with that auxiliary.

### 4.2 Inversion with jumps

Use `quant F t = inf {x ≥ 0 | F(x) > t}`, denoted by `V(t)`. Prove that
it is nonnegative, nondecreasing, measurable and tends to infinity. Establish
the order rules `x < V(t) ⇒ F(x) ≤ t` for `x ≥ 0` and
`V(t) < x ⇒ t < F(x)`, and `F(V(t)) ≥ t` by right continuity.

Prove `overshoot` for Γ without measurability of `g`. Then
`F(V(t))/t → 1`. When the restriction of `g` to `[0,∞)` is measurable,
prove `inverse`. Here `V` has Π increments with auxiliary `g ∘ V` and
coefficient one. The range of `V` lies on that half-line. Conversely
for a profile `F`, if `V` has Π increments with auxiliary `L` and coefficient
one, prove `gamma_of_inverse` with auxiliary `L ∘ F` (BGT Theorem 3.10.4).
For the forward implication, compare `F(V(t))` with its value a small
negative shift earlier. Bracket `V(tu)` by shifting `V(t)` through
`log u ± ε` units. Self-neglect gives slow variation of the composite.
Conversely squeeze `x` between `V((1−ε)F(x))` and `V(F(x))` to get
`V(F(x))−x = o(L(F(x)))`, then bracket the shifted argument using
`V(exp(u±ε)F(x))`. This handles flat intervals without assigning an
arbitrary auxiliary on them. Since `F` restricted to the nonnegative
axis is monotone and `L` measurable, the new auxiliary is measurable
on the same half-line as required by `inverse`.

*Needs:* §§1.1, 4.1, Mathlib infimum and monotone measurability.

### 4.3 Canonical auxiliary and representation

Prove `meanScale_limit`. For Γ, `∫_0^x F / F(x)` is asymptotic to `g(x)`,
and `G(x) = ∫_0^x F` is in Γ with the same auxiliary.
First take a measurable auxiliary. Layer cake gives the primitive divided
by `F(x)` as `x − (∫_0^{F(x)} V)/F(x)`. Indeed, for `0 ≤ t < F(x)`, the part of
`[0,x]` on which `F > t` has length `x − V(t)`. The single endpoint
`t = F(x)` can be omitted. The shift squeeze shows
`V(F(x)) − x = o(g(x))`. Use §§2.1 and 4.2 and self-neglect. A general
auxiliary is equivalent to the measurable `V(e F(x)) − x` on the positive
half-line by the same squeeze (extend by one elsewhere). Closure under
integration follows by ratios, since the primitive diverges (BGT
Corollaries 3.10.5 and 3.10.7).

For a profile `F` prove `gamma_iff_representation`. The law with `g` is
equivalent to existence of `X > 0`, a real function `r` with finite limit,
and a self-neglecting `b` positive on `[X,∞)` with `b/g → 1` and reciprocal
integrable on every compact subinterval there, such that

`F(x) = exp(r(x) + ∫_X^x dt/b(t))` for every `x ≥ X`.

For necessity take `J = ∫_0^x G` and `a = J/G` on a tail where
`F`, `G` and `J` are all strictly positive. Then `a/g → 1`,
`J F/G² → 1` and `a' = 1 − J F/G²` almost everywhere. Write the latter
right-hand side as `d` everywhere. On a sufficiently late tail take
`b = a/(1−2d)`. It is equivalent to `g`, hence self-neglecting by uniformity.
The derivative of `log J − 2 log a` is `1/b` almost everywhere and
`log F − (log J − 2 log a) → 0`. On compact intervals in the tail,
`J` and `G` stay bounded away from zero, so their logarithms are
absolutely continuous. Integrate the derivative using
`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`. Conversely integrate the reciprocal along a bounded shift,
using uniform self-neglect, then use equivalence of auxiliaries (BGT
Theorem 3.10.8, integral form).

*Needs:* §§2.1, 4.1–4.2, Mathlib layer cake and absolute continuity.

## Scope and ownership

This roadmap owns the measurable additive increment law with slowly varying
auxiliary, its Laplace equivalence, and Γ for monotone profiles unbounded at
infinity. First-order multiplicative variation, Potter bounds and positive-index
transform theory are supplied below. No second-order ratio normalization or
statistical domain-of-attraction theorem is required.

[PaperLib at a83cc06](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Analysis/Asymptotics/DeHaanZero.lean#L873)
proves `IsDeHaanAtZero.tendsto_laplace_sub_div` for an antitone nonnegative
function at zero. Here the primitive is increasing at infinity, the converse
is a target and the sign is fixed by subtracting the transform from the mass.
[ExtremeValueTheory at 9718823](https://github.com/lambdaclass/lean-extremevaluetheory/blob/97188239f14f8c367e4bb7b7af61d78b87c14825/THEOREMS.md)
uses extended variation in its treatment of tail quantiles.

## Exact supplier contracts

### From InfinitelyDivisibleLawsAndTriangularArrays

§6.1 gives `IsSlowlyVarying` and uniform convergence on compact positive
multiplier intervals for measurable auxiliaries. §6.4 gives `massFunction`,
`laplaceTransform_eq_mul_integral_massFunction` for a positive argument
and an integrable exponential kernel, and Karamata's measure theorem at index
one, with the exponential kernel integrable at all positive parameters.

### From StableLocalLimitTheorems

§1.4 supplies the two-argument Potter bound at index zero for measurable `L`.

### From Mathlib and Tau Ceti

Tau Ceti's `laplaceTransform` uses measures on `ℝ≥0`. Mathlib supplies
Egorov's theorem, parameter integration, layer cake, absolute continuity
and `Real.eulerMascheroniConstant_eq_neg_integral_log`.

## References

N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular Variation*,
Cambridge, 1987, [Chapter 3](https://www.cambridge.org/core/books/regular-variation/de-haan-theory/5A9FB5AF3E08025D102703BA167F24A4),
especially §§3.6–3.10 (BGT).
