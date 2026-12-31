# Roadmap: regular Sturm–Liouville problems

**Summary.** This roadmap develops the classical theory of the regular Sturm–Liouville problem
`−(p u′)′ + q u = λ r u` on a compact interval `[a, b]`, `a < b`, with real coefficients `p`, `q`,
`r` continuous on `[a, b]`, `p > 0` and `r > 0` there, and separated boundary conditions
`cos α · u(a) − sin α · p(a) u′(a) = 0` and `cos β · u(b) − sin β · p(b) u′(b) = 0`. The equation
is read as a first-order system for `u` and its quasi-derivative `w = p u′`, so `p` needs no
derivative. The main tool is the Prüfer angle `θ`, the continuous polar angle of `(u, w)`.

The headline theorems are these.

- **Sturm's oscillation theorem.** The eigenvalues are simple and form a sequence
  `E₀ < E₁ < E₂ < ⋯` tending to `∞`; every eigenfunction for `Eₙ` has exactly `n` zeros in
  `(a, b)`. With the Dirichlet condition at `b`, the number of eigenvalues below `λ` equals the
  number of zeros in `(a, b)` of the solution satisfying the condition at `a`.
- **Sturm's comparison theorem** in Picone's form for two equations with `p₁ ≤ p₀` and
  `λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁`: if at each end of `[c, d]` either `u₀` or the Wronskian of `u₀`
  and `u₁` vanishes, then `u₁` has a zero in `(c, d)` or is a constant multiple of `u₀` there.
  The zeros of consecutive eigenfunctions interlace.
- **Weyl's asymptotics.** If `p r` is continuously differentiable on `[a, b]`, then
  `Eₙ = π² n² (∫ₐᵇ √(r/p))⁻² + O(n)`.
- **The expansion theorem.** Normalised eigenfunctions form a Hilbert basis of `L²([a, b], r dx)`,
  and the expansion of every function in the domain of the operator (`u` and `p u′` continuously
  differentiable on `[a, b]`, with both boundary conditions) converges uniformly on `[a, b]`.

The operator-theoretic set-up is the one of Teschl's textbook: away from the eigenvalues the
boundary problem is inverted by an explicit Green function, which gives a compact symmetric
operator on `L²([a, b], r dx)`, and the spectral theorem for compact symmetric operators of the
pinned Tau Ceti library then yields the eigenbasis. The roadmap stands beside
OperatorTheory/UnboundedOperators, whose §4.8 treats the general (also singular) Sturm–Liouville
expression through its minimal and maximal operators, and it contains as special cases the
separated problems with `p = r = 1` that SpecialFunctionsMathieu (its 3.1) uses for Hill's and
Mathieu's equations.

Layer 1 is about one equation and pairs of equations: Prüfer variables, the zero count, and the
comparison theorems. Layer 2 is oscillation theory: counting eigenvalues by the Prüfer angle, the
oscillation theorem, interlacing and Weyl's asymptotics. It uses no Hilbert space. Layer 3 builds
the Green operator and proves the expansion theorem, using Layer 2 for the ordering of the
eigenvalues.

## Conventions

1. **Coefficients and solutions.** `SLCoeffs a b` holds `p`, `q`, `r : ℝ → ℝ` continuous on
   `[a, b]` with `p > 0` and `r > 0` there, and the field `a < b`. For `λ ∈ ℝ` and `g : ℝ → ℝ`,
   `C.IsSolution λ g u w` says that at every `x ∈ [a, b]`, with derivatives taken within
   `[a, b]` (one-sided at the ends), `u′ = w / p` and `w′ = (q − λ r) u − r g`. This is
   `−(p u′)′ + q u = λ r u + r g` with `w = p u′`, so `L u = λ u + g` for
   `L = r⁻¹(−d/dx p d/dx + q)`.
   The homogeneous equation is `g = 0`. A solution is *nontrivial* if `u(x) ≠ 0` or `w(x) ≠ 0`
   for some `x ∈ [a, b]`. Values of `p`, `q`, `r`, `u`, `w` outside `[a, b]` play no role.
2. **Prüfer angle.** `IsPruferAngle a b u w θ`: `θ` is continuous on `[a, b]` and
   `u = ρ sin θ`, `w = ρ cos θ` there, with `ρ = √(u² + w²)`. For a nontrivial solution `ρ > 0`
   (1.1), so `θ(x)` is determined modulo `2π` at each point and `u(x) = 0` iff `θ(x) ∈ π ℤ`.
3. **The problem.** `RegularSLProblem a b` extends `SLCoeffs a b` by boundary angles
   `α ∈ [0, π)` and `β ∈ (0, π]`; `P.SatisfiesBC u w` is
   `cos α · u(a) − sin α · w(a) = 0` and `cos β · u(b) − sin β · w(b) = 0`. Every pair of
   separated conditions has this form: replacing `α` by `α + π` multiplies the condition by
   `−1`. The Dirichlet condition at `a` is `α = 0`, at `b` it is `β = π`; Neumann is `π/2`.
   `P.IsEigenfunction λ u w`: `(u, w)` solves the homogeneous equation, `u(x) ≠ 0` for some
   `x ∈ [a, b]`, and `P.SatisfiesBC u w`. `P.IsEigenvalue λ`: an eigenfunction exists.
   `P.eigenvalueCount λ ∈ ℕ∞` is the cardinality (`Set.encard`) of the set of eigenvalues
   `< λ`. `nthLeast S m` is the `m`-th smallest element of `S ⊆ ℝ` counted from `0`
   (`sInf S`, then `sInf (S ∩ (nthLeast S m, ∞))`), copied verbatim from SpecialFunctionsMathieu
   (its Conventions); `P.eigenvalue n = nthLeast {eigenvalues} n`. By 2.2 this is `Eₙ`.
4. **Hilbert space.** `C.weight` is Lebesgue measure on `[a, b]` with density `r`
   (`withDensity` of `ENNReal.ofReal ∘ r` on `volume.restrict [a, b]`), and the Hilbert space is
   Mathlib's real `Lp ℝ 2 C.weight`. Since `r > 0` on `[a, b]`, this measure and Lebesgue measure
   on `[a, b]` have the same null sets, so an element of `L²` is integrable against `r dx` on
   `[a, b]` and two functions continuous on `[a, b]` that agree almost everywhere agree on
   `[a, b]`. The inner product of functions continuous on `[a, b]` is `∫ₐᵇ f g r`. Teschl works
   over `ℂ`; eigenvalues and eigenfunctions may be taken real (his Lemma 5.9 and Theorem 5.11),
   and the real space carries the whole theory here.
5. **Integer parts.** `⌈x⌉` and `⌊x⌋` are Mathlib's `Int.ceil` and `Int.floor`; counts of zeros
   are `Set.ncard` with a finiteness statement, or `Set.encard`.

## Layer 1: Prüfer variables and comparison

### 1.1 Prüfer variables

`exists_isPruferAngle`. Let `(u, w)` be a nontrivial solution of the homogeneous equation. Then
`u² + w² > 0` on `[a, b]`; for every `c ∈ [a, b]` and every `θ_c` with
`(u(c), w(c)) = ρ(c) (sin θ_c, cos θ_c)` there is a Prüfer angle with `θ(c) = θ_c`; and every
Prüfer angle `θ` satisfies, on `[a, b]` (derivative within `[a, b]`),

```text
θ′ = cos² θ / p + (λ r − q) sin² θ,
```

and the crossing property: if `θ(x) ≥ k π` for an integer `k`, then `θ(y) > k π` for all
`y ∈ (x, b]`.

Source: Teschl §5.5, (5.81)–(5.87), pp. 166–167; the differential equation is his Problem 5.24.
(Proved here.) Prior work: Prüfer angles with this equation and the crossing property are in
MathGenome (for `p` continuously differentiable, the solution with `u(a) = 0`) and in PaperLib (for
`p = 1`) (Scope, Prior formalization).

Route.
- *Positivity of `ρ`.* The system is `Y′ = M(x) Y` with `Y = (u, w)` and
  `M(x) = [[0, 1/p(x)], [q(x) − λ r(x), 0]]`, Lipschitz in `Y` with constant
  `K = max_{[a,b]} (1/p + |q − λ r|)`. If `Y(x₀) = 0` for some `x₀`, Mathlib's
  `ODE_solution_unique_of_mem_Icc_right` on `[x₀, b]`, and the same lemma applied to
  `x ↦ Y(−x)` on `[−x₀, −a]`, give `Y = 0` on `[a, b]`, against nontriviality. (A derivative
  within `[a, b]` at `t < b` restricts to one within `[t, ∞)`, which the lemma uses.)
- *Existence.* Put `z = w + i u : [a, b] → ℂ`, continuous and nonzero. The unit vector `z/|z|` is
  uniformly continuous on `[a, b]` (Mathlib's `IsCompact.uniformContinuousOn_of_continuous`), so
  there are `a = x₀ < x₁ < ⋯ < x_m = b` with `|z(x)/|z(x)| − z(x_k)/|z(x_k)|| < 1` on
  `[x_k, x_{k+1}]`. There `z(x)/z(x_k)` has positive real part, hence lies in the slit plane, and
  `arg` is continuous on it (`Complex.continuousAt_arg`). Starting from any `θ(a)` with
  `z(a) = |z(a)| e^{iθ(a)}`, set `θ(x) = θ(x_k) + arg(z(x)/z(x_k))` on `[x_k, x_{k+1}]`
  recursively. Then `θ` is continuous and `z = |z| e^{iθ}`, which is `u = ρ sin θ`,
  `w = ρ cos θ`. If `θ_c` is admissible at `c`, then `θ_c − θ(c) ∈ 2π ℤ`, and `θ + (θ_c − θ(c))`
  is the required angle.
- *Equation.* Let `θ` be any Prüfer angle and `x ∈ [a, b]`. By continuity there is a
  neighbourhood `N` of `x` in `[a, b]` on which `|θ(y) − θ(x)| < π/2` and `Re(z(y)/z(x)) > 0`.
  Both `θ(y) − θ(x)` and `arg(z(y)/z(x))` lie in `(−π, π)` and are congruent modulo `2π`, so they
  are equal on `N`. Now `arg(z(y)/z(x)) = Im log(z(y)/z(x))`, and composing
  `Complex.hasStrictDerivAt_log` with the derivative of `z` within `[a, b]` gives the derivative
  `Im(z′/z) = Im(z′ conj z)/ρ²`. With `z′ = (q − λ r) u + i w/p` and `conj z = w − i u`,
  `Im(z′ conj z) = w²/p − (q − λ r) u²`; dividing by `ρ²` gives the displayed equation.
- *Crossing.* If `θ(y) = k π` then `sin θ(y) = 0` and the equation gives `θ′(y) = 1/p(y) > 0`.
  Suppose `θ(x) ≥ k π` and `θ(y₁) ≤ k π` for some `y₁ ∈ (x, b]`. Just to the right of `x`,
  `θ > k π`: by continuity if `θ(x) > k π`, and by `θ′(x) > 0` if `θ(x) = k π`. Let `s` be the
  infimum of `{y ∈ (x, y₁] : θ(y) ≤ k π}`; then `s > x`, `θ > k π` on `(x, s)` and `θ(s) = k π`
  by continuity. The left difference quotients of `θ` at `s` are then `≤ 0`, while
  `θ′(s) = 1/p(s) > 0` (the derivative within `[a, b]` at `s > a` is a two-sided or left
  derivative): a contradiction.

**Checks.**
- `p = r = 1`, `q = 0`, `λ = 1` on `[0, 2π]`: `(u, w) = (sin x, cos x)`, `ρ = 1`, and `θ(x) = x`
  is a Prüfer angle; the equation reads `θ′ = cos² θ + sin² θ = 1`.
- The admissibility condition on `θ_c` is needed: for `(u, w) = (sin x, cos x)` at `c = 0` the
  value `θ_c = π` gives `ρ(0) sin π = 0 = u(0)` but `ρ(0) cos π = −1 ≠ 1 = w(0)`; no Prüfer angle
  of this solution takes the value `π` at `0`.

*Needs:* Mathlib `ODE_solution_unique_of_mem_Icc_right`,
`IsCompact.uniformContinuousOn_of_continuous`, `Complex.continuousAt_arg`,
`Complex.hasStrictDerivAt_log`.

### 1.2 The zero count

`zeroCount_eq_ceil_sub_floor`. For a nontrivial solution of the homogeneous equation with Prüfer
angle `θ`, the set of zeros of `u` in `(a, b)` is finite and its cardinality is

```text
#{x ∈ (a, b) : u(x) = 0} = ⌈θ(b)/π⌉ − ⌊θ(a)/π⌋ − 1.
```

Source: Teschl Lemma 5.14, p. 167. (Proved here.)

Route. `u(x) = 0` iff `θ(x) = k π` for some integer `k` (1.1, `ρ > 0`). By the crossing property
of 1.1, `θ` takes each value `k π` at most once in `(a, b)`: after a point where `θ = k π` it
stays above `k π`. It takes `k π` somewhere in `(a, b)` iff `θ(a) < k π < θ(b)`: if
`θ(a) < k π < θ(b)` the intermediate value theorem gives such a point; if `k π ≤ θ(a)` the
crossing property gives `θ > k π` on `(a, b]`; if `k π ≥ θ(b)` and `θ(y) = k π` for some
`y ∈ (a, b)`, the crossing property gives `θ(b) > k π`, a contradiction. So the zeros correspond
bijectively to the integers `k` with `θ(a)/π < k < θ(b)/π`, that is
`⌊θ(a)/π⌋ + 1 ≤ k ≤ ⌈θ(b)/π⌉ − 1`. This range is nonempty or empty exactly as
`⌈θ(b)/π⌉ − ⌊θ(a)/π⌋ − 1` is positive or zero; it is never negative, because with
`j = ⌊θ(a)/π⌋` the crossing property (applied at `a` with `k = j`) gives `θ(b) > j π`, so
`⌈θ(b)/π⌉ ≥ j + 1`.

**Checks.**
- `p = r = 1`, `q = 0`, `λ = 1`, `(u, w) = (sin x, cos x)`, `θ(x) = x`: on `[0, 2π]` the zeros in
  `(0, 2π)` are `{π}`, and `⌈2⌉ − ⌊0⌋ − 1 = 1`; on `[π/2, 5π/2]` they are `{π, 2π}`, and
  `⌈5/2⌉ − ⌊1/2⌋ − 1 = 3 − 0 − 1 = 2`; on `[0, π]` there is none, and `⌈1⌉ − 0 − 1 = 0`
  (zeros at the ends are not counted).
- The same solution with the angle `θ(x) = x + 2π` gives `⌈4⌉ − ⌊2⌋ − 1 = 1` on `[0, 2π]`: the
  formula does not depend on the choice of the angle.

*Needs:* 1.1; Mathlib `intermediate_value_Icc`.

### 1.3 Comparison of Prüfer angles

`pruferAngle_comparison`. Let `C₀`, `C₁` be coefficients on `[a, b]` with `p₁ ≤ p₀` and
`λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁` on `[a, b]`, let `(uⱼ, wⱼ)` be a nontrivial solution of the homogeneous
equation of `Cⱼ` at `λⱼ` with Prüfer angle `θⱼ`, and let `c ∈ [a, b]` with `θ₀(c) ≤ θ₁(c)`. Then:
- `θ₀ ≤ θ₁` on `[c, b]`;
- if `θ₀(x) < θ₁(x)` for some `x ∈ [c, b]`, then `θ₀ < θ₁` on `[x, b]`;
- if `θ₀(d) = θ₁(d)` for some `d ∈ (c, b]`, then on `[c, d]`: `θ₀ = θ₁`,
  `(1/p₁ − 1/p₀) cos² θ₀ = 0` and `((λ₁ r₁ − q₁) − (λ₀ r₀ − q₀)) sin² θ₀ = 0`.

Source: Teschl Lemma 5.19, p. 170, whose proof refers to his Theorem 1.3, for `c ∈ (a, b)`. There
the third part reads `p₁ = p₀` and `λ₀ r₀ − q₀ = λ₁ r₁ − q₁` on `(c, d)`; the first Check below is
a case where the angles agree and `p₁ ≠ p₀`. The third part here is what subtracting the two angle
equations gives, as in his proof. (Proved here.) Prior work: PaperLib proves the first part for
`p₀ = p₁ = 1` and `c = a` (Scope, Prior formalization).

Route. Write `Fⱼ(x, ϑ) = cos² ϑ / pⱼ(x) + (λⱼ rⱼ(x) − qⱼ(x)) sin² ϑ`, so `θⱼ′ = Fⱼ(x, θⱼ)` (1.1).
By the hypotheses `F₁(x, ϑ) ≥ F₀(x, ϑ)` for all `x ∈ [a, b]` and `ϑ ∈ ℝ`, and
`|∂_ϑ F₀| = |sin 2ϑ| · |λ₀ r₀ − q₀ − 1/p₀| ≤ K := max_{[a,b]} (|λ₀ r₀ − q₀| + 1/p₀)`. For
`δ = θ₁ − θ₀` this gives `δ′ = F₁(x, θ₁) − F₀(x, θ₀) ≥ F₀(x, θ₁) − F₀(x, θ₀) ≥ −K |δ|`.
- If `δ(c) ≥ 0` and `δ(x₁) < 0` for some `x₁ ∈ (c, b]`, let `x₀` be the supremum of
  `{x ∈ [c, x₁] : δ(x) ≥ 0}`; then `δ(x₀) = 0` and `δ < 0` on `(x₀, x₁]`, where `δ′ ≥ K δ`. So
  `e^{−K x} δ(x)` has nonnegative derivative on `(x₀, x₁)` and is nondecreasing on `[x₀, x₁]`
  (Mathlib `monotoneOn_of_hasDerivWithinAt_nonneg`), whence `δ(x₁) ≥ 0`: a contradiction.
- On `[x, b]` we now have `δ ≥ 0`, so `δ′ ≥ −K δ` and `e^{K y} δ(y)` is nondecreasing; hence
  `δ(y) ≥ e^{−K(y − x)} δ(x) > 0` for `y ∈ [x, b]`.
- If `δ(d) = 0` with `d > c`, then `δ = 0` on `[c, d]` by the first two parts. As `c < d`, the
  set `[c, d]` has unique derivatives (`uniqueDiffOn_Icc`), and the derivative of `δ` within
  `[a, b]` restricts to its derivative within `[c, d]`, which is `0`. Hence
  `0 = F₁(x, θ₀) − F₀(x, θ₀) = (1/p₁ − 1/p₀) cos² θ₀ + ((λ₁ r₁ − q₁) − (λ₀ r₀ − q₀)) sin² θ₀`
  on `[c, d]`; both terms are `≥ 0`, so both vanish.

**Checks.**
- The equality case cannot give `p₀ = p₁`: take `q₀ = q₁ = 0`, `r₀ = r₁ = 1`, `λ₀ = λ₁ = 0`,
  `p₀ = 2`, `p₁ = 1` on any `[a, b]`, and `u₀ = u₁ = 1`, `w₀ = w₁ = 0`. Then `u′ = 0 = w/p` and
  `w′ = 0 = (q − λ r) u`, `ρ = 1`, and `θ₀ = θ₁ = π/2` are Prüfer angles; all hypotheses hold
  with equality of the angles everywhere, while `p₁ ≠ p₀`. Here
  `(1/p₁ − 1/p₀) cos²(π/2) = 0`, as the statement says.
- `C₀ = C₁` with `p = r = 1`, `q = 0` on `[0, π]`, `λ₀ = 1`, `λ₁ = 4`,
  `(u₀, w₀) = (sin x, cos x)` with `θ₀(x) = x`, and `(u₁, w₁) = (sin 2x, 2 cos 2x)` with the
  Prüfer angle `θ₁` that has `θ₁(0) = 0`. At `x = π/2`, the first zero of `sin 2x` in `(0, π)`,
  `θ₁ = π` (1.2), while `θ₀ = π/2`.

*Needs:* 1.1; Mathlib `monotoneOn_of_hasDerivWithinAt_nonneg`, `uniqueDiffOn_Icc`.

### 1.4 Sturm's comparison theorem

`sturm_picone_wronskian`. With `C₀`, `C₁`, `λ₀`, `λ₁` as in 1.3 (`p₁ ≤ p₀` and
`λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁` on `[a, b]`), let `(u₀, w₀)` be a nontrivial solution and `(u₁, w₁)` a
solution of the homogeneous equations, and let `a ≤ c < d ≤ b`. Suppose that at `c`, and also at `d`, either
`u₀` vanishes or the Wronskian `u₀ w₁ − w₀ u₁` (that is `u₀ p₁ u₁′ − p₀ u₀′ u₁`) vanishes. Then
`u₁` has a zero in `(c, d)`, or `u₁ = k u₀` on `[c, d]` for some real `k`.

Source: Teschl Theorem 5.20, p. 170, and (5.96)–(5.97), p. 171, for `(c, d) ⊆ (a, b)`. His
parenthetical remark that the second alternative can only happen if `p₁ = p₀` on `(c, d)` is not
part of the statement: the first Check of 1.3 (`u₀ = u₁ = 1`, `p₀ = 2`, `p₁ = 1`) satisfies the
hypotheses with `u₁ = u₀`. (Proved here.)

Route. If `(u₁, w₁)` is trivial, `u₁` vanishes on `(c, d)`; so let it be nontrivial.
Replacing `(uⱼ, wⱼ)` by its negative replaces a Prüfer angle `θⱼ` by `θⱼ + π`; neither the
hypotheses nor the conclusion change. So we may take Prüfer angles (1.1) with
`θ₀(c), θ₁(c) ∈ [0, π)`. Expanding, `u₀ w₁ − w₀ u₁ = ρ₀ ρ₁ sin(θ₀ − θ₁)`, so the Wronskian
vanishes at `x` iff `θ₀(x) ≡ θ₁(x) mod π`, and `u₀(x) = 0` iff `θ₀(x) ∈ π ℤ`. At `c` this gives
`θ₀(c) = 0` or `θ₀(c) = θ₁(c)`; either way `θ₀(c) ≤ θ₁(c)`. By 1.3, `θ₀ ≤ θ₁` on `[c, d]`.
- If `θ₀(d) = θ₁(d)`, 1.3 gives `θ₀ = θ₁ =: θ` on `[c, d]` with `(1/p₁ − 1/p₀) cos² θ = 0` and
  `Δ sin² θ = 0` there, `Δ = (λ₁ r₁ − q₁) − (λ₀ r₀ − q₀)`. From the equations,
  `(ρⱼ²)′ = 2 uⱼ uⱼ′ + 2 wⱼ wⱼ′ = ρⱼ² (1/pⱼ + qⱼ − λⱼ rⱼ) sin 2θⱼ`, so
  `(log ρ₁ − log ρ₀)′ = ((1/p₁ − 1/p₀) − Δ) sin θ cos θ`, which vanishes on `[c, d]`:
  `(1/p₁ − 1/p₀) cos θ = 0` and `Δ sin θ = 0` follow from the identities above. So
  `ρ₁ = κ ρ₀` on `[c, d]` for a constant `κ > 0`, and `u₁ = ρ₁ sin θ = κ u₀`.
- Otherwise `θ₀(d) < θ₁(d)`. Since `θ₀(c) ≥ 0`, the crossing property of 1.1 (with `k = 0`)
  gives `θ₀ > 0` on `(c, d]`. If `u₀(d) = 0`, then `θ₀(d)` is a positive multiple of `π`, so
  `θ₁(d) > θ₀(d) ≥ π`. If the Wronskian vanishes at `d`, then `θ₁(d) − θ₀(d)` is a positive
  multiple of `π`, so `θ₁(d) ≥ θ₀(d) + π > π`. Either way `θ₁(c) < π < θ₁(d)`, and the
  intermediate value theorem gives `x ∈ (c, d)` with `θ₁(x) = π`, that is `u₁(x) = 0`.

**Checks.**
- Teschl's special case `p₀ = p₁`, `r = 1`, `u₀(c) = u₀(d) = 0`: for `q = 0`, `λ₀ = 1`,
  `λ₁ = 4` on `[0, π]`, `u₀ = sin x` vanishes at `0` and `π`, and `u₁ = cos 2x` vanishes at
  `π/4 ∈ (0, π)`.
- A Wronskian end condition: for `p = r = 1`, `q = 0` on `[0, π/2]`, `u₀ = cos x` (`λ₀ = 1`)
  and `u₁ = cos 2x` (`λ₁ = 4`) have `w₀ = w₁ = 0` at `0`, so the Wronskian vanishes there although
  `u₀(0) = 1`, and `u₀(π/2) = 0`; the theorem gives a zero of `u₁` in `(0, π/2)`, namely `π/4`.
- Without `p₁ ≤ p₀` the conclusion fails: `p₀ = 1`, `p₁ = 4`, `q = 0`, `r = 1`, `λ₀ = 1`,
  `λ₁ = 1` on `[0, π]`; `u₀ = sin x` vanishes at both ends and `λ₀ r − q = λ₁ r − q`, while
  `u₁ = sin(x/2)`, `w₁ = 4 · ½ cos(x/2) = 2 cos(x/2)` solves `w₁′ = −sin(x/2) = −u₁` and has no
  zero in `(0, π)` and is not a multiple of `sin x`.

*Needs:* 1.1, 1.3; Mathlib `intermediate_value_Icc`.

### Examples

For `p = r = 1`, `q = 0` and `λ = k² > 0`, the solution with `(u, w)(0) = (0, 1)` is
`u = sin(kx)/k`, `w = cos(kx)`. Its Prüfer angle with `θ(0) = 0` satisfies `tan θ = tan(kx)/k`;
it equals `kx` only when `k = 1`, but it passes the multiples of `π/2` at the same points as
`kx`, so 1.2 counts the zeros `j π/k` of `u` correctly.

### Dependencies

Mathlib only: ODE uniqueness, uniform continuity on compact sets, the complex argument and
logarithm, monotonicity from the derivative, the intermediate value theorem.

## Layer 2: Oscillation theory

Throughout, `P` is a `RegularSLProblem a b`. For `μ ∈ ℝ`, `(u_μ, w_μ)` denotes the solution of the
homogeneous equation at `μ` with `(u_μ(a), w_μ(a)) = (sin α, cos α)`, and `θ_μ` its Prüfer angle
with `θ_μ(a) = α`; `Θ(μ) = θ_μ(b)`. Existence of `(u_μ, w_μ)`: Tau Ceti's
`TauCeti.exists_continuousOn_forall_mem_Icc_eq_picard` solves the integral form of
`Y′ = M(x) Y` (1.1) on `[a, b]` with `t₀ = a`, `M` continuous hence integrable, and the fundamental
theorem of calculus (`intervalIntegral.integral_hasDerivWithinAt_right`) turns it into
`IsSolution`. Uniqueness of a solution with given data at `a` is the argument of 1.1, and two
Prüfer angles of one solution with the same value at `a` are equal (their difference is
continuous with values in `2π ℤ`).

### 2.1 Counting eigenvalues by the Prüfer angle

`eigenvalueCount_eq_ceil`. Let `(u, w)` solve the homogeneous equation at `λ` with
`(u(a), w(a)) = (sin α, cos α)`, and let `θ` be a Prüfer angle of it with `θ(a) = α`. Then `λ` is
an eigenvalue iff `θ(b) = β + n π` for some `n ∈ ℕ`, and the number of eigenvalues below `λ` is

```text
#{μ eigenvalue : μ < λ} = ⌈(θ(b) − β)/π⌉   (a nonnegative integer).
```

Source: Teschl Lemmas 5.15 and 5.16, pp. 168–169, and (5.92). For the limit at `−∞` the route
uses the comparison line of the author's errata list (its entry for p. 169, proof of Lemma 5.15),
which stays in `[ε, π − ε]` and carries the weight `r`, in place of the line printed in the
preliminary version, which starts at `π`. (Proved here.)

Route. By uniqueness `(u, w) = (u_λ, w_λ)` and `θ = θ_λ`.
- *Eigenvalues.* An eigenfunction `(v, ω)` for `μ` satisfies the condition at `a`, so
  `(v(a), ω(a))` is a nonzero multiple of `(sin α, cos α)` and `(v, ω) = κ (u_μ, w_μ)`, `κ ≠ 0`.
  Conversely `(u_μ, w_μ)` is nontrivial and satisfies the condition at `a`. The condition at `b`
  reads `ρ (cos β sin Θ(μ) − sin β cos Θ(μ)) = ρ sin(Θ(μ) − β) = 0`. So `μ` is an eigenvalue iff
  `Θ(μ) − β ∈ π ℤ`. By the crossing property (1.1, `k = 0`, `θ_μ(a) = α ≥ 0`), `Θ(μ) > 0`;
  with `β ≤ π`, `Θ(μ) − β > −π`, so `Θ(μ) − β ∈ π ℤ` iff `Θ(μ) = β + n π` with `n ∈ ℕ`.
- *Monotonicity.* For `μ < μ′`, 1.3 with `C₀ = C₁`, `λ₀ = μ`, `λ₁ = μ′` (`μ r − q ≤ μ′ r − q`
  as `r > 0`) and `c = a` gives `θ_μ ≤ θ_{μ′}`; if `Θ(μ) = Θ(μ′)`, its third part gives
  `(μ′ − μ) r sin² θ_μ = 0` on `[a, b]`, so `u_μ = 0` on `[a, b]`, hence `w_μ = p u_μ′ = 0` there,
  against `ρ > 0`. So `Θ` is strictly increasing.
- *Continuity.* Fix `μ` and let `Y = (u_{μ′} − u_μ, w_{μ′} − w_μ)`. Then `Y(a) = 0` and
  `‖Y′‖ ≤ K ‖Y‖ + |μ′ − μ| R U`, with `K` a bound for `1/p + |q − μ′ r|` on `[a, b]` for
  `|μ′ − μ| ≤ 1`, `R = max r`, `U = max |u_μ|`. Mathlib's
  `norm_le_gronwallBound_of_norm_deriv_right_le` gives `‖Y‖ ≤ B |μ′ − μ|` on `[a, b]`. Let
  `m = min ρ_μ > 0` and `ε ∈ (0, π/2)`. When `B |μ′ − μ| < m sin ε`, the angle between `z_{μ′}(x)`
  and `z_μ(x)` (notation of 1.1) is less than `ε` at every `x`, so `arg(z_{μ′}/z_μ) ∈ (−ε, ε)` is
  continuous on `[a, b]`. The difference `θ_{μ′} − θ_μ − arg(z_{μ′}/z_μ)` is continuous with
  values in `2π ℤ` and vanishes at `a`, so `|Θ(μ′) − Θ(μ)| < ε`.
- *Limit at `−∞`.* Let `0 < ε < min(π/2, π − α)` and put
  `v(x) = (π − ε) − (π − 2ε)(x − a)/(b − a)`, a line from `π − ε > α` at `a` to `ε` at `b`, with
  values in `[ε, π − ε]`, so `sin² v ≥ sin² ε`. Let `p_m = min p`, `r_m = min r`, `q_m = min q` on
  `[a, b]` and take `μ < 0` with `μ r_m − q_m < 0` and
  `1/p_m + (μ r_m − q_m) sin² ε < −(π − 2ε)/(b − a)`. Then `θ_μ(a) = α < v(a)`. If `θ_μ = v`
  somewhere, at the first such point `x > a` the left difference quotients of `θ_μ − v` are
  `≥ 0`, so `θ_μ′(x) ≥ v′(x) = −(π − 2ε)/(b − a)`. But by 1.1, as `μ r − q ≤ μ r_m − q_m < 0`
  and `sin² v(x) ≥ sin² ε`, `θ_μ′(x) ≤ 1/p_m + (μ r_m − q_m) sin² ε < v′(x)`. So `θ_μ < v` on
  `[a, b]` and `0 < Θ(μ) < ε`. Hence `Θ(μ) → 0` as `μ → −∞`.
- *Count.* By the first two items the eigenvalues below `λ` are the `μ < λ` with
  `Θ(μ) = β + n π`, `n ∈ ℕ`, and each `n` is attained at most once. For `n` with
  `β + n π < Θ(λ)` it is attained below `λ`: choose `μ₀ < λ` with `Θ(μ₀) < β` (limit at `−∞`,
  `β > 0`) and apply the intermediate value theorem to `Θ` on `[μ₀, λ]`. For
  `β + n π ≥ Θ(λ)` it is not attained below `λ`, by monotonicity. So the count is
  `#{n ∈ ℕ : n < t}` with `t = (Θ(λ) − β)/π > −1`, which is `⌈t⌉ ≥ 0`.

**Checks.**
- `p = r = 1`, `q = 0`, Dirichlet at both ends of `[0, π]` (`α = 0`, `β = π`), `λ = 4`:
  `(u, w) = (sin 2x / 2, cos 2x)`; its Prüfer angle from `0` reaches `2π` at `x = π` (the zeros
  `π/2` and `π` are crossings of `π` and `2π`). So `λ = 4 = E₁` is an eigenvalue (`n = 1`) and
  `⌈(2π − π)/π⌉ = 1`: one eigenvalue, `1`, lies below `4`.
- The same problem at `λ = 0`: `(u, w) = (x, 1)`, `θ(x) = arctan`-angle `∈ [0, π/2)` with
  `tan θ = x`, so `θ(π) = arctan π`, and `⌈(arctan π − π)/π⌉ = 0`.
- Neumann data: `p = r = 1`, `q = 0` on `[0, π/2]`, `α = π/2` (Neumann at `0`), `β = π/2`
  (Neumann at `π/2`). At `λ = 4`, `(u, w) = (cos 2x, −2 sin 2x)`, `θ(0) = π/2` and `θ` reaches
  `3π/2` at `x = π/2` (one zero, `π/4`). So `θ(b) = β + π`: `4` is an eigenvalue with `n = 1`, and
  `⌈(3π/2 − π/2)/π⌉ = 1` eigenvalue, `0`, lies below it.
- Robin data: `p = r = 1`, `q = 0` on `[0, π]`, `α = π/4` (the condition `u(0) = w(0)`),
  `β = π/2`. At `λ = 1`, `(u, w) = ((cos x + sin x)/√2, (cos x − sin x)/√2)`, `θ(0) = π/4`, and
  `θ(π) = 5π/4` (`(u, w)(π) = (−1/√2, −1/√2)`, one zero, `3π/4`). So `1` is not an eigenvalue
  (`θ(b) − β = 3π/4`), and `⌈3/4⌉ = 1` eigenvalue lies below it. Indeed the eigenvalues are the
  `k²` with `k > 0` and `tan(π k) = 1/k` (there is none `≤ 0`): `E₀ ≈ 0.1470` (`k ≈ 0.3834`) and
  `E₁ ≈ 1.4853` (`k ≈ 1.2187`).

*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.exists_continuousOn_forall_mem_Icc_eq_picard`; Mathlib
`intervalIntegral.integral_hasDerivWithinAt_right`, `ODE_solution_unique_of_mem_Icc_right`,
`norm_le_gronwallBound_of_norm_deriv_right_le`, `intermediate_value_Icc`.

### 2.2 Sturm's oscillation theorem

`oscillation_theorem`. For every regular problem `P`:
- `n ↦ Eₙ = P.eigenvalue n` is strictly increasing and tends to `∞`;
- `λ` is an eigenvalue iff `λ = Eₙ` for some `n`, and there are exactly `n` eigenvalues below
  `Eₙ`;
- the eigenvalues are simple: two eigenfunctions for one eigenvalue are proportional on `[a, b]`;
- every eigenfunction for `Eₙ` has exactly `n` zeros in `(a, b)`;
- if `β = π` (Dirichlet at `b`), then for every `λ` the number of eigenvalues below `λ` equals the
  number of zeros in `(a, b)` of the solution with `(u(a), w(a)) = (sin α, cos α)`.

Source: Teschl Theorems 5.17 and 5.18, p. 169, and Theorem 5.11, p. 160 (simplicity).
(Proved here.) Prior work: MathGenome proves the first four items for Dirichlet conditions at
both ends, and PaperLib the second to fourth items and strict monotonicity for `p = 1` (Scope,
Prior formalization).

Route. Notation of 2.1.
- *`Θ → ∞`.* For `μ > 0` large, `m = μ r_m − q_M > 0`. Compare with the constant coefficients
  `p₀ = p_M = max p`, `q₀ = 0`, `r₀ = 1` at `λ₀ = m`, whose solution `u₀ = sin(k(x − a))`,
  `w₀ = p_M k cos(k(x − a))`, `k = √(m/p_M)`, has a Prüfer angle `θ₀` with `θ₀(a) = 0`
  (`u₀′ = k cos = w₀/p_M`, `w₀′ = −m u₀`). Since `p ≤ p_M` and `m ≤ μ r − q`, and
  `θ₀(a) = 0 ≤ α = θ_μ(a)`, 1.3 gives `Θ(μ) ≥ θ₀(b)`. By 1.2, `θ₀(b) > π N` with `N` the number
  of zeros of `u₀` in `(a, b)`, which is at least `⌊k(b − a)/π⌋ − 1`. As `μ → ∞`, `k → ∞`.
- *Enumeration.* By 2.1, `Θ` is continuous and strictly increasing with limits `0` and `∞`, and
  the eigenvalues are the solutions of `Θ(μ) = β + n π`, `n ∈ ℕ`: exactly one, `Eₙ′` say, for
  each `n`, increasing in `n`, with `eigenvalueCount (Eₙ′) = n` by the formula of 2.1. The set of
  eigenvalues is `{E₀′ < E₁′ < ⋯}`, so `nthLeast` returns `E₀′ = sInf` and then
  `sInf ({…} ∩ (Eₙ′, ∞)) = Eₙ₊₁′`: `P.eigenvalue n = Eₙ′`. Strict monotonicity gives `Eₙ → ∞`,
  since a bounded strictly increasing sequence of eigenvalues would put infinitely many
  eigenvalues below a finite `λ`, against 2.1.
- *Simplicity.* Both eigenfunctions are multiples of `(u_λ, w_λ)` (2.1, first item).
- *Zeros.* An eigenfunction for `Eₙ` is `κ u_{Eₙ}`, `κ ≠ 0`, with the same zeros, and
  `θ_{Eₙ}(b) = β + n π`. By 1.2 the count is
  `⌈(β + n π)/π⌉ − ⌊α/π⌋ − 1 = (n + 1) − 0 − 1 = n`, since `β ∈ (0, π]` and `α ∈ [0, π)`.
- *Dirichlet at `b`.* With `β = π`, 2.1 gives `⌈Θ(λ)/π − 1⌉ = ⌈Θ(λ)/π⌉ − 1`, and 1.2 gives the
  same number of zeros of `u_λ` (`⌊α/π⌋ = 0`).

**Checks.**
- `p = r = 1`, `q = 0` on `[0, π]`, Dirichlet at both ends: `Eₙ = (n + 1)²` with eigenfunction
  `sin((n + 1) x)`, whose zeros in `(0, π)` are `j π/(n + 1)`, `1 ≤ j ≤ n`.
- The same with Neumann at both ends (`α = β = π/2`): `Eₙ = n²`, eigenfunction `cos(n x)`, zeros
  `(2j − 1) π/(2n)`, `1 ≤ j ≤ n`; in particular `E₀ = 0` with the constant eigenfunction.
- Dirichlet at `b` only (`α = π/2`, `β = π`) on `[0, π]`: eigenfunctions `cos((n + ½) x)`,
  `Eₙ = (n + ½)²`. At `λ = 4`, `u = cos 2x` has the two zeros `π/4`, `3π/4`, and exactly
  `E₀ = 1/4` and `E₁ = 9/4` lie below `4`.
- `P.eigenvalue 0` is `sInf` of the set of eigenvalues, the least one; the counting starts at
  `0`, so `P.eigenvalue 1 = 4` in the first Check.

*Needs:* 1.2, 1.3, 2.1.

### 2.3 Interlacing of zeros

`zeros_interlace`. Let `u` be an eigenfunction for `Eₙ` and `u′` one for `Eₙ₊₁`. Then `u` and `u′`
have no common zero in `(a, b)`, and if `s < t` are consecutive points of
`{a} ∪ {x ∈ (a, b) : u(x) = 0} ∪ {b}` (that is, `u ≠ 0` on `(s, t)`), then `u′` has exactly one
zero in `(s, t)`. With the zeros `x_{n,1} < ⋯ < x_{n,n}` of `u` this is
`a < x_{n+1,1} < x_{n,1} < x_{n+1,2} < ⋯ < x_{n,n} < x_{n+1,n+1} < b`.

Source: Teschl Lemma 5.21, p. 171, whose proof is his Problem 5.25. (Proved here.)

Route. Let `s < t` be consecutive as in the statement. Apply 1.4 with `C₀ = C₁ = P`,
`λ₀ = Eₙ < λ₁ = Eₙ₊₁` (2.2), `u₀ = u`, `u₁ = u′` on `[s, t]`. At an interior zero of `u` the end
condition is `u = 0`. At `a`, both `(u(a), w(a))` and `(u′(a), w′(a))` are orthogonal to the
nonzero vector `(cos α, −sin α)`, so they are parallel and `u w′ − w u′ = 0` at `a`; likewise at
`b`. So `u′` vanishes in `(s, t)`, or `u′ = k u` on `[s, t]`. In the second case `w′ = k w` on
`[s, t]` (the derivatives `u′ / p` within `[s, t]` agree, `s < t`), and differentiating `w′ = k w`
with the two equations gives `k (Eₙ₊₁ − Eₙ) r u = 0` on `[s, t]`; as `u ≠ 0` on `(s, t)`, `k = 0`,
so `u′ = w′ = 0` on `[s, t]`, against `ρ > 0` (1.1). Hence each of the `n + 1` intervals cut out
of `(a, b)` by the `n` zeros of `u` (2.2) contains a zero of `u′`. By 2.2, `u′` has exactly
`n + 1` zeros in `(a, b)`. The intervals are disjoint, so each contains exactly one, and none is
a zero of `u`.

**Checks.**
- Dirichlet problem on `[0, π]` with `p = r = 1`, `q = 0`: `sin 2x` vanishes at `π/2`, `sin 3x` at
  `π/3 < π/2 < 2π/3`; `sin 3x` at `π/3`, `2π/3` and `sin 4x` at `π/4 < π/3 < π/2 < 2π/3 < 3π/4`.
- `n = 0`: `u = sin x` has no zero in `(0, π)`, and `sin 2x` has exactly one, `π/2`, in the single
  interval `(0, π)`.

*Needs:* 1.1, 1.4, 2.2.

### 2.4 Weyl's asymptotics

`weyl_asymptotics`. Suppose `p r` has a derivative within `[a, b]` at every point of `[a, b]` that
is continuous on `[a, b]`. Then there is `K` with

```text
|Eₙ − π² n² / (∫ₐᵇ √(r/p))²| ≤ K (n + 1)   for all n ∈ ℕ.
```

Source: Teschl Lemma 5.24 and Theorem 5.25, p. 173, with the modified Prüfer variables
(5.102)–(5.106), pp. 172–173. (Proved here.)

Route. Let `I = ∫ₐᵇ √(r/p) > 0` and `g = (p r)′`. For `μ > 0` put `h = √(μ p r)`, positive and
differentiable within `[a, b]` with `h′/(2h) = g/(4 p r)`, and `ũ = √h u_μ`, `w̃ = w_μ / √h`.
Then `ũ′ = (h′/2h) ũ + (h/p) w̃` and `w̃′ = ((q − μ r)/h) ũ − (h′/2h) w̃`. As in 1.1, a
continuous angle `θ̃` of `(ũ, w̃)` (`ũ = ρ̃ sin θ̃`, `w̃ = ρ̃ cos θ̃`) has derivative
`(w̃ ũ′ − ũ w̃′)/ρ̃²`, and with `h/p = √μ √(r/p)` and `μ r/h = h/p`,

```text
θ̃′ = √μ √(r/p) − (q / √(μ p r)) sin² θ̃ + (g / (4 p r)) sin 2θ̃.
```

The points `(ũ, w̃)` and `(u_μ, w_μ)` lie in the same closed quadrant and on the same axis when
on one, so their angle is less than `π/2`; choosing `θ̃(a)` within `π/2` of `θ_μ(a) = α`, the
continuous function `θ̃ − θ_μ` stays in `(−π/2, π/2)` (it is congruent modulo `2π` to the
continuous `arg(z̃/z) ∈ (−π/2, π/2)` and agrees with it at `a`). Integrating (Mathlib
`intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`; the right side is continuous),
`|θ̃(b) − θ̃(a) − √μ I| ≤ A + B/√μ` with `A = ∫ₐᵇ |g|/(4 p r)`, `B = ∫ₐᵇ |q|/√(p r)`. Hence
`|Θ(μ) − √μ I| ≤ D := α + π + A + B` for `μ ≥ 1`. By 2.1 and 2.2, `Θ(Eₙ) = β + n π`, so for
`Eₙ ≥ 1`: `√Eₙ = n π/I + e` with `|e| ≤ (D + β)/I =: e₀`, and
`|Eₙ − π² n²/I²| = |2 n π e/I + e²| ≤ (2π e₀/I) n + e₀²`. Only finitely many `n` have `Eₙ < 1`
(2.2); enlarge `K` to cover them.

**Checks.**
- `p = 1`, `r = 4`, `q = 0` on `[0, 1]`, Dirichlet at both ends: `−u″ = 4λ u` gives
  `u = sin(2√λ x)` and `Eₙ = (n + 1)² π²/4`; here `I = 2`, so `π² n²/I² = π² n²/4` and the
  difference `π² (2n + 1)/4` is `O(n)`, not `O(1)`.
- Neumann at both ends of `[0, π]` with `p = r = 1`, `q = 0`: `Eₙ = n²` and `I = π`, so the
  difference is `0`.

*Needs:* 1.1, 2.1, 2.2; Mathlib `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`.

### Examples

The constant-coefficient problems of the Checks are the model: the Prüfer angle of
`p = r = 1`, `q = 0` at `λ = k²` with Dirichlet data at `a` crosses the multiples of `π` at the
zeros of `sin(k(x − a))`, so `Θ(λ)` is within `π/2` of `k (b − a)`: the model case of 2.4.
SpecialFunctionsMathieu 3.1 (separated problems for `−w″ + V w = a w` on `[0, L]` with the four
Dirichlet and Neumann conditions) is the case `p = r = 1`, `q = V`, `α ∈ {0, π/2}`,
`β ∈ {π/2, π}` of 2.2.

### Dependencies

Layer 1; Tau Ceti's linear ODE existence on a compact interval; Mathlib's Gronwall bound,
uniqueness and the fundamental theorem of calculus.

## Layer 3: The Green operator and the expansion theorem

### 3.1 The Green function

`exists_greenFunction`. If `λ` is not an eigenvalue of `P`, there is `G : ℝ → ℝ → ℝ`, continuous
on `[a, b]²` and symmetric there, such that:
- for every `g` continuous on `[a, b]`, `f(x) = ∫ₐᵇ G(x, t) g(t) r(t) dt` has a quasi-derivative
  `w` with `P.IsSolution λ g f w` and `P.SatisfiesBC f w`;
- conversely every `(f, w)` with `P.IsSolution λ g f w` and `P.SatisfiesBC f w`, `g` continuous,
  has `f(x) = ∫ₐᵇ G(x, t) g(t) r(t) dt` on `[a, b]`;
- there is a compact, symmetric bounded operator `R` on `L²([a, b], r dx)` with
  `R g = ∫ₐᵇ G(·, t) g(t) r(t) dt` almost everywhere for every `g ∈ L²`.

Source: Teschl (5.59)–(5.69) and Lemmas 5.9–5.10, pp. 157–160. (Proved here.) Prior work:
MathGenome has the Green kernel and a compact symmetric Green operator for Dirichlet conditions
and `λ` far below the spectrum (Scope, Prior formalization).

Route. Let `(u_a, w_a)` be the solution at `λ` with `(u_a, w_a)(a) = (sin α, cos α)` and
`(u_b, w_b)` the one with `(u_b, w_b)(b) = (sin β, cos β)` (the existence of 2.1, for `u_b` on the
reflected interval). `W = u_b w_a − w_b u_a` has derivative `0` (expand with the equations), so it
is a constant; if `W = 0` the two nonzero vectors are parallel at `a`, `u_b = κ u_a` by
uniqueness, and `u_a` satisfies both conditions: `λ` would be an eigenvalue. So `W ≠ 0`. Put
`G(x, t) = u_b(x) u_a(t)/W` for `t ≤ x` and `u_a(x) u_b(t)/W` for `x ≤ t`: continuous and
symmetric. For continuous `g`, `A(x) = ∫ₐˣ u_a g r` and `B(x) = ∫ₓᵇ u_b g r` are differentiable
within `[a, b]` (Mathlib `intervalIntegral.integral_hasDerivWithinAt_right`), and
`f = (u_b A + u_a B)/W`. In `f′` the terms from `A′` and `B′` cancel, so `w_f = (w_b A + w_a B)/W`
and `w_f′ = (q − λ r) f + (w_b u_a − w_a u_b) g r/W = (q − λ r) f − r g`. At `a`, `A = 0` and
`(f, w_f) = (B(a)/W)(u_a, w_a)` satisfies the condition at `a`; likewise at `b`. If two solutions
of the boundary problem with the same `g` differ, the difference is an eigenfunction for `λ`
(nonzero `u` somewhere) or vanishes identically; the former is excluded, which proves the second
item. For `g ∈ L²`, `g r` is integrable on `[a, b]` (Cauchy–Schwarz against `r`), so
`(R g)(x) = ∫ₐᵇ G(x, t) g(t) r(t) dt` is defined; with `M = max |G|` and `‖1‖² = ∫ₐᵇ r`,
`|R g(x)| ≤ M ‖1‖ ‖g‖`, and given `ε` the uniform continuity of `G` on `[a, b]²` gives `δ` with
`|R g(x) − R g(y)| ≤ ε ‖1‖ ‖g‖` for `|x − y| ≤ δ` (Teschl Lemma 5.10). So `R` is a bounded linear
map into continuous functions, the image of the unit ball is bounded and equicontinuous, hence
relatively compact in `C([a, b])` (Mathlib `BoundedContinuousFunction.arzela_ascoli`), and
`‖f‖ ≤ ‖1‖ sup |f|` makes it relatively compact in `L²`. Symmetry is Fubini on `[a, b]²` (the
integrand `|G| |f(t)| |g(x)| r(t) r(x)` is integrable) and `G(x, t) = G(t, x)`.

**Checks.**
- `p = r = 1`, `q = 0`, `λ = 0` on `[0, 1]`, Dirichlet at both ends: `u_a = x`, `u_b = 1 − x`,
  `W = (1 − x) · 1 − (−1) · x = 1`, and `G(x, t) = min(x, t)(1 − max(x, t))`. For `g = 1`,
  `f(x) = ∫₀¹ G(x, t) dt = x(1 − x)/2`, which satisfies `−f″ = 1`, `f(0) = f(1) = 0`.
- The hypothesis that `λ` is not an eigenvalue is needed: for the same problem at `λ = π²`, both
  `f = 0` and `f = sin(πx)` (with `w = π cos(πx)`) solve the boundary problem with `g = 0`, so no
  kernel satisfies the second item; in the construction, `u_a = sin(πx)/π` satisfies the condition
  at `1` and `W = 0`.

*Needs:* 2.1 (existence and uniqueness of solutions); Mathlib
`intervalIntegral.integral_hasDerivWithinAt_right`, `BoundedContinuousFunction.arzela_ascoli`,
`IsCompact.uniformContinuousOn_of_continuous`.

### 3.2 The expansion theorem

`exists_hilbertBasis_eigenfunctions`. There are a Hilbert basis `(Bₙ)_{n ∈ ℕ}` of
`L²([a, b], r dx)` and eigenfunctions `(uₙ, wₙ)` for `Eₙ` with `Bₙ = uₙ` almost everywhere. Every
`f ∈ L²` is the norm limit of `∑ₙ ⟨Bₙ, f⟩ Bₙ`.

Source: Teschl Theorem 5.11, p. 160. (Proved here.) Prior work: MathGenome proves this for
Dirichlet conditions, and PaperLib for `p = r = 1` (Scope, Prior formalization).

Route. `λ₀ = E₀ − 1` is not an eigenvalue (2.2); let `R` and `G` be as in 3.1 for `λ₀`.
- *`ker R = 0`.* If `R g = 0`, the continuous function `F = (u_b A + u_a B)/W` of 3.1 (with
  `A`, `B` built from `g`) vanishes on `[a, b]` (zero a.e., continuous, Conventions 4). By
  Mathlib's `IntervalIntegrable.ae_hasDerivAt_integral`, for almost every `x`, `A′ = u_a g r` and
  `B′ = −u_b g r` at `x`, so `0 = F′ = (u_b′ A + u_a′ B)/W` there, hence everywhere by continuity.
  The system `u_b A + u_a B = 0`, `w_b A + w_a B = 0` has determinant `W ≠ 0`, so `A = B = 0`;
  then `u_a g r = u_b g r = 0` almost everywhere, and `u_a`, `u_b` have no common zero (it would
  make `W = 0`), so `g = 0`.
- *Eigenbasis of `R`.* Tau Ceti's
  `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector_ne_zero` gives a Hilbert basis
  indexed by a set `s` of eigenvectors `v` with `R v = ν v`, `ν ≠ 0`.
  Then `v = R(v/ν)` has the continuous representative `f_v = ∫ G(·, t) v(t) r(t) dt / ν`, and
  `f_v = ∫ G(·, t) (f_v(t)/ν) r(t) dt` on `[a, b]`. By 3.1 there is `w` with
  `P.IsSolution λ₀ (f_v/ν) f_v w` and the boundary conditions, that is
  `w′ = (q − (λ₀ + 1/ν) r) f_v`: `f_v` is an eigenfunction for `λ₀ + 1/ν` (nonzero, as
  `‖v‖ = 1`), which is `E_{m(v)}` for a unique `m(v)` (2.2).
- *Reindexing.* `m` is injective: two basis vectors with the same eigenvalue have proportional
  representatives (2.2, simplicity), contradicting orthonormality. `m` is onto: an eigenfunction
  `φ` for `Eₙ` solves `(L − λ₀) φ = (Eₙ − λ₀) φ`, so `φ = R((Eₙ − λ₀) φ)` on `[a, b]` by 3.1, and
  its class `Φ ≠ 0` satisfies `R Φ = Φ/(Eₙ − λ₀)`; eigenvectors of the symmetric `R` for
  different eigenvalues are orthogonal, so if no basis vector had `m(v) = n`, `Φ` would be
  orthogonal to the whole basis and zero. Set `Bₙ = v` for the `v` with `m(v) = n`; the family is
  orthonormal with dense span, a Hilbert basis by Mathlib's `HilbertBasis.mkOfOrthogonalEqBot`.
  The expansion is `HilbertBasis.hasSum_repr`.

**Checks.**
- Dirichlet problem on `[0, π]`, `p = r = 1`, `q = 0`: `Bₙ = √(2/π) sin((n + 1) x)`, the Fourier
  sine basis; with Neumann conditions, `B₀ = 1/√π` and `Bₙ = √(2/π) cos(n x)` for `n ≥ 1`.
- The weight matters: for `p = 1`, `r = 4`, `q = 0` on `[0, 1]` with Dirichlet conditions,
  `∫₀¹ sin²((n + 1) π x) · 4 dx = 2`, so `Bₙ = sin((n + 1) π x)/√2`, not `√2 sin((n + 1) π x)`.

*Needs:* 2.2, 3.1; Tau Ceti `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector_ne_zero`;
Mathlib `IntervalIntegrable.ae_hasDerivAt_integral`, `HilbertBasis.mkOfOrthogonalEqBot`,
`HilbertBasis.hasSum_repr`.

### 3.3 Uniform convergence of the expansion

`tendstoUniformlyOn_eigenfunctionExpansion`. Let `(Bₙ)` and `(uₙ, wₙ)` be as in 3.2. Let `f`
have a quasi-derivative `w_f` with `P.IsSolution 0 g f w_f` for some `g` continuous on `[a, b]`
(that is, `L f = g`), and satisfy both boundary conditions. Then

```text
∑_{n < N} (∫ₐᵇ uₙ f r) uₙ(x) → f(x)   uniformly on [a, b] as N → ∞.
```

Source: Teschl Theorem 5.11, p. 160 (last statement) and its proof, pp. 160–161. Teschl's
Lemma 5.13 extends this to the form domain; its proof for general boundary angles is left there
as an exercise, and it is not a target. (Proved here.)

Route. With `λ₀`, `R`, `G` as in 3.2, `f` solves `(L − λ₀) f = h` with `h = g − λ₀ f` continuous,
so `f = ∫ G(·, t) h(t) r(t) dt` on `[a, b]` (3.1). Since `uₙ` is continuous and equals `Bₙ` a.e.,
`∫ₐᵇ uₙ f r = ⟨Bₙ, f⟩ = ⟨Bₙ, R h⟩ = ⟨R Bₙ, h⟩ = αₙ ⟨Bₙ, h⟩` with `αₙ = 1/(Eₙ − λ₀)` (3.2), and
for every `x ∈ [a, b]`, `αₙ uₙ(x) = ∫ₐᵇ G(x, t) uₙ(t) r(t) dt = ⟨G(x, ·), Bₙ⟩`
(both sides continuous in `x`). By Cauchy–Schwarz and Bessel's inequality
(`Orthonormal.sum_inner_products_le`), for `m ≤ N`,
`|∑_{m ≤ n < N} ⟨Bₙ, f⟩ uₙ(x)| ≤ (∑_{n ≥ m} ⟨Bₙ, h⟩²)^{1/2} · M ‖1‖`, with `M = max |G|`. The
first factor tends to `0` (Bessel), so the partial sums are uniformly Cauchy on `[a, b]` and
converge uniformly to a continuous function, which is also their `L²` limit, `f`, almost
everywhere (3.2); both being continuous, they agree on `[a, b]`.

**Checks.**
- Dirichlet problem on `[0, π]`, `p = r = 1`, `q = 0`, `f(x) = x(π − x)`: `f(0) = f(π) = 0` and
  `−f″ = 2` is continuous. With `uₙ = √(2/π) sin((n + 1)x)`,
  `∫₀^π uₙ f = √(2/π) · 2(1 − (−1)^{n+1})/(n + 1)³`, so the series is the sine series
  `∑ 8 sin(kx)/(π k³)` over odd `k`, which converges uniformly.
- The boundary conditions are needed: `f = 1` on `[0, π]` with the Dirichlet problem has
  `L f = 0` continuous, but every partial sum vanishes at `0`, so the convergence is not uniform
  on `[0, π]` (the `L²` expansion still converges).

*Needs:* 3.1, 3.2; Mathlib `Orthonormal.sum_inner_products_le`, `HilbertBasis.hasSum_repr`.

### Examples

The Fourier sine and cosine series on `[0, π]` are the Dirichlet and Neumann cases of 3.2 and
3.3 with `p = r = 1`, `q = 0`; Tau Ceti's `TauCeti.PDE.isDirichletEigenvalue_laplacian_intervalDomain_iff`
computes the Dirichlet spectrum `(k π/(b − a))²` of `−d²/dx²` on `(a, b)` in its own Sobolev
setting, which agrees with 2.2 for that case.

### Dependencies

Layers 1–2; Tau Ceti's spectral theorem for compact symmetric operators; Mathlib's `L²` spaces,
Hilbert bases, Arzelà–Ascoli and Lebesgue's differentiation theorem for indefinite integrals.

## Scope and ownership

**Owned here.** Prüfer variables for the quasi-derivative system, the zero count, the comparison
of Prüfer angles and Sturm's comparison theorem with Wronskian end conditions (Layer 1); the
counting formula, the oscillation theorem with simplicity and the Dirichlet count, interlacing and
Weyl's asymptotics for general `p`, `q`, `r` and Robin conditions (Layer 2); the Green function,
the compact resolvent, the eigenbasis of `L²([a, b], r dx)` and uniform convergence on the domain
(Layer 3).

**Already in the libraries or on main, and therefore not targets.**
- Sturm sequences and real-root counting of polynomials: Mathlib's `Polynomial.sturmSeq` and Tau
  Ceti's `TauCeti/Algebra/Polynomial/Sturm` files. This roadmap is about the differential
  equation only.
- Linear ODE existence and uniqueness on a compact interval (Tau Ceti `Analysis/ODE/Caratheodory`)
  and the spectral theorem for compact symmetric operators (Tau Ceti
  `Analysis/InnerProductSpace/Spectrum`) are used, not restated.
- The Dirichlet spectrum of `−d²/dx²` on an interval in the weak `H¹₀` setting is Tau Ceti's
  `Analysis/PDE/Spectrum/Interval`; the Checks above use its eigenvalues `(k π/(b − a))²`.
- Sturm's comparison theorem for one leading coefficient on an open interval is an auxiliary
  result of SpecialFunctionsBessel (its 10.1, used there with `p = 1`); SpecialFunctionsLegendre
  6.1 applies it with `p = |1 − x²|` and states Sturm's separation theorem. Target 1.4 is the
  two-coefficient form with `p₁ ≤ p₀`, a weight and Wronskian end conditions; with `p₀ = p₁`
  and zeros of `u₀` at both ends it is that comparison theorem.
- SpecialFunctionsMathieu 3.1 states the oscillation theorem for `−w″ + V w = a w` on `[0, L]`
  with the four Dirichlet and Neumann conditions, an auxiliary target there; it is the case
  `p = r = 1` of 2.2.
- OperatorTheory/UnboundedOperators §4.8 owns the Sturm–Liouville expression on an open interval
  with measurable coefficients, its minimal and maximal operators, Green's formula, Weyl's
  limit-point/limit-circle alternative and self-adjoint boundary conditions. Nothing here rests on
  it: the regular problem is inverted directly by its Green function, as in Teschl §5.4. A
  comparison of the Green operator of 3.1 with the self-adjoint realisation of §4.8 for regular
  endpoints is left to that roadmap.

**Not treated.** Singular problems (infinite intervals, non-integrable coefficients), Kneser's
oscillation criterion on the half-line (Teschl Theorem 5.26), relative oscillation theory
(Teschl Theorem 5.22 and Corollary 5.23, whose proof is only indicated there), the Rayleigh–Ritz principle
and the form domain (Teschl Lemmas 5.12–5.13), periodic boundary conditions and Floquet theory
(Teschl §5.6; Hill's equation is SpecialFunctionsMathieu's), inverse problems (Borg, Ambarzumian),
and Courant's nodal domain theorem.

**Prior formalization.** Several public Lean developments prove special cases of targets here.
Two of them, MathGenome and PaperLib, have Prüfer angles, the oscillation theorem and the
expansion theorem for weighted regular problems: MathGenome for a general leading coefficient
with Dirichlet conditions only, PaperLib for leading coefficient `1` with separated conditions
(its expansion theorem also with weight `1`). None of those read has the comparison theorem 1.4
with two leading coefficients and Wronskian end conditions, the Dirichlet count of 2.2 beyond
`p = r = 1`, interlacing (2.3), Weyl's asymptotics (2.4), the Green
function or the eigenbasis for separated conditions with general `p` and `r` (3.1–3.2), or the
uniform convergence of 3.3. These remain new here, as does the quasi-derivative setting with `p`
only continuous.

- [MathGenome](https://github.com/Xuanxuan-Zhao/MathGenome) (Apache-2.0), files
  `MathGenome/Internal/ODEDynamics/D13Unified/Ch10/` with statements in
  `MathGenome/Internal/ODEDynamics/Specs/D13Unified/Ch10/`, for `−(p y′)′ + q y = λ w y` on
  `[a, b]` with `p` continuously differentiable and positive, `q`, `w` continuous, `w > 0`, and
  classical `C²` solutions. `Prufer.lean` constructs the Prüfer angle of the solution with
  `y(a) = 0`, `(p y′)(a) = 1`, with the angle equation of 1.1 and upward crossings, and its strict
  monotonicity in `λ` at `b` (1.3 at `b`, in strict form, for one equation and `λ₀ < λ₁`). With
  Dirichlet
  conditions at both ends, `Oscillation.lean` proves that the eigenvalues form an increasing
  sequence tending to `∞` and that the eigenfunction for the `j`-th of them has `j − 1` zeros in
  `(a, b)` (`oscillation_count`), part of 2.2; `Comparison.lean` proves that a solution at
  `μ > λ` vanishes between consecutive zeros of a solution at `λ` (`comparison`), the case of 1.4
  with one equation and zeros of `u₀` at both ends; `GreenKernel.lean` and `GreenOperator.lean`
  build the Dirichlet Green kernel and a compact self-adjoint Green operator at `λ = −c` for
  shifts `c` with `q + c w ≥ 1` (3.1 for Dirichlet conditions and such `λ`); and `Spectrum.lean`
  proves that normalised eigenfunctions form a Hilbert basis of the complex space
  `L²([a, b], w dx)`, with simple eigenvalues (`spectrum`), which is 3.2 for Dirichlet conditions.
- [PaperLib](https://github.com/google-deepmind/formal-papers) (Apache-2.0). In
  `PaperLib/Analysis/ODE/SturmLiouvilleNodal/`, for `−y″ + q y = λ w y` on `[a, b]` with `q`, `w`
  integrable, `w` bounded below by a positive constant, and separated conditions
  `y(a) cos γ + y′(a) sin γ = 0`, `y(b) cos δ + y′(b) sin δ = 0`: `SeparatedBoundary.lean` has the
  Prüfer phase with any initial angle and upward crossings (1.1 for `p = 1`), and the count of
  interior zeros when the phase at `b` meets the condition at `b` (the eigenfunction case of 1.2);
  `SeparatedPruferSpectral.lean` proves the comparison of Prüfer
  phases for two equations (`weightedSLPruferPhase_le_weightedSLPruferPhase`), the first part of
  1.3 for `p₀ = p₁ = 1`, and the limits of the phase at `b` as `λ → ±∞`; `SeparatedSpectrum.lean`
  defines the `n`-th eigenvalue by the phase at `b` and proves that `λ` is the `n`-th eigenvalue
  iff some eigenfunction for `λ` has exactly `n` zeros in `(a, b)`
  (`eq_slSeparatedEigenvalue_iff_exists_separated_ncard`), that every eigenvalue is one of
  these, with strict monotonicity in `n` and one-dimensional eigenspaces: the eigenvalue criterion
  of 2.1 and 2.2 for `p = 1`, apart from the limit `Eₙ → ∞` (not stated there, though it follows
  from the limit of the phase) and the Dirichlet count. The substitution `t = ∫ₐˣ 1/p` turns the
  homogeneous equation of Conventions 1 into this one with potential `p q` and weight `p r`, and
  `du/dt` is the quasi-derivative `p u′`; so these parts of 2.2 for continuous `p` follow from
  these files by a change of variable that they do not contain.
  `PaperLib/Analysis/SturmLiouville/Basic.lean` gives, for `−u″ + q u` with `q ∈ L²(a, b)` and
  separated conditions, a Hilbert basis of `L²(a, b)` of eigenfunctions of the weak problem with
  eigenvalues tending to `∞` (`eigenBasis`, `tendsto_eigval_atTop`), which is 3.2 for
  `p = r = 1`.
- [lean-DLMF](https://github.com/bjbraams/lean-DLMF) by Bastiaan Braams (Apache-2.0; read at
  commit 621d29d). In `DLMFMathlib/Analysis/ODE/`: `SturmOscillation.lean` proves the oscillation
  theorem for `w″ = (V − h) w` on `[0, L]` with `V` continuous and bounded and Dirichlet or Neumann
  conditions at each end
  (`encard_zeros_eq_encard_separatedSpectrum_inter_Iio_of_isSturmLiouvilleSolution`), the case
  `p = r = 1` of 2.2, and, in `(0, L]`, the Dirichlet count
  (`basicSolutionZeroCount_eq_ncard_dirichlet_eigenvalues_le`); `SturmZeroCount.lean` proves, in
  private lemmas, the comparison of 1.4 with Wronskian end conditions for `p₀ = p₁ = r = 1`,
  `q₀ = q₁` and `λ₀ < λ₁` when `u₀` has no zero in between; `SturmLiouville.lean` and
  `SturmSpectrum.lean` prove simplicity,
  boundedness below and discreteness of these spectra; `SturmComparison.lean` proves Sturm's
  comparison and separation theorems for `(p y′)′ + q y = 0` with one `p`
  (`ODE.sturm_comparison`, `ODE.sturm_separation`).
- [LeanPool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit c948577d), files
  by Bibek Nagpal in `LeanPool/NanofluidFormal/Upstream/`: `Sturm.lean` proves Sturm's comparison
  and separation theorems in the same quasi-derivative form (`ODE.sturm_comparison`,
  `ODE.sturm_separation`); `SturmPicone.lean` proves the Sturm–Picone theorem
  (`ODE.sturm_picone`) for `P₁ ≥ P₂ > 0`, `Q₁ ≤ Q₂` when `u` vanishes at both ends and not in
  between, the case of 1.4 in which `u₀` vanishes at `c` and at `d` and not in `(c, d)`; `Kneser.lean` proves Kneser's criterion with
  pointwise bounds (`ODE.kneser_nonoscillation`, `ODE.kneser_oscillation`), which is why it is not
  a target.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams (read at commit a3d5c53):
  `CKMA/Analysis/ODE/PeriodicAndSturm.lean` proves Sturm's separation and a comparison theorem for
  `−(p u′)′ + q u = μ w u` at two spectral parameters (`CKMA.sturm_separation`,
  `CKMA.sturm_comparison`).
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc), in
  `MathlibExt/Analysis/ODE/`: `DirichletEigenvalues.lean` (`dirichlet_eigenvalues_eq_nat_sq`, the
  Dirichlet eigenvalues `n²` of `−y″ = λ y` on `[0, π]`); `GreensOperator.lean`
  (`greens_operator_eigendecomposition`, the Green operator of the Dirichlet Laplacian on
  `[0, 1]` diagonalised in the sine basis); `SturmLiouvilleExistence.lean` and
  `SturmLiouvilleUniqueness.lean` (`sturm_liouville_existence`, `sturm_liouville_uniqueness`,
  the Dirichlet problem `−u″ + V u = f` on `[0, 1]` with `V ≥ 0`); and
  `MathlibExt/Analysis/SturmSeparation.lean` (`sturm_separation`). These are special cases of the
  Checks of 3.1, 3.2 and 2.2.

## Exact supplier contracts

### From Mathlib

- `ODE_solution_unique_of_mem_Icc_right` (`Mathlib/Analysis/ODE/Gronwall.lean`): two continuous
  curves on `[a, b]` with right derivatives `v t (f t)` on `[a, b)`, staying in sets where
  `v t` is `K`-Lipschitz, that agree at `a`, agree on `[a, b]`.
- `norm_le_gronwallBound_of_norm_deriv_right_le` (same file): `‖f a‖ ≤ δ` and
  `‖f′‖ ≤ K ‖f‖ + ε` on `[a, b)` give `‖f x‖ ≤ gronwallBound δ K ε (x − a)`.
- `IsCompact.uniformContinuousOn_of_continuous`; `BoundedContinuousFunction.arzela_ascoli`
  (compact codomain set `s`, equicontinuous family on a compact space: compact closure).
- `Complex.continuousAt_arg` (`x ∈ slitPlane`); `Complex.hasStrictDerivAt_log`
  (`x ∈ slitPlane`, derivative `x⁻¹`).
- `monotoneOn_of_hasDerivWithinAt_nonneg` (convex `D`, continuous on `D`, nonnegative derivative
  on the interior); `uniqueDiffOn_Icc` (`a < b`); `intermediate_value_Icc`.
- `intervalIntegral.integral_hasDerivWithinAt_right` (FTC at the upper limit for an integrand
  continuous within the relevant set); `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`
  (`a ≤ b`, `f` continuous on `[a, b]`, right derivatives on `(a, b)`, integrable derivative);
  `IntervalIntegrable.ae_hasDerivAt_integral` (Lebesgue differentiation of an indefinite
  integral, almost everywhere on `[a, b]`).
- `HilbertBasis.mkOfOrthogonalEqBot` (orthonormal family whose span has trivial orthogonal
  complement); `HilbertBasis.hasSum_repr`; `Orthonormal.sum_inner_products_le` (Bessel).
- `MeasureTheory.Lp`, `Measure.withDensity`, `IsCompactOperator`, `LinearMap.IsSymmetric`,
  `Set.encard`, `Set.ncard`, `Int.ceil`, `Int.floor`, `TendstoUniformlyOn` in the statements.

### From Tau Ceti

- `TauCeti.exists_continuousOn_forall_mem_Icc_eq_picard`
  (`TauCeti/Analysis/ODE/Caratheodory.lean`): for `M : ℝ → E →L[ℝ] E` and `F : ℝ → E`
  integrable on `[a, b]`, `t₀ ∈ [a, b]` and `x₀ : E`, a curve `x` continuous on `[a, b]` with
  `x t = x₀ + ∫_{t₀}^t (M x + F)` for every `t ∈ [a, b]` (stated with `ODE.picard`).
- `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector_ne_zero`
  (`TauCeti/Analysis/InnerProductSpace/Spectrum.lean`): a compact symmetric injective operator on
  a Hilbert space has a Hilbert basis, indexed by a set of vectors, of eigenvectors with nonzero
  eigenvalues.

### From TauCetiRoadmap.SpecialFunctionsMathieu

- `nthLeast` (its Conventions), copied verbatim into `Suggested.lean`.

## References

- G. Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in
  Mathematics 140, American Mathematical Society, 2012; author's preliminary version,
  <https://www.mat.univie.ac.at/~gerald/ftp/book-ode/ode.pdf>. Used: §5.3, (5.43)–(5.51),
  pp. 153–154; §5.4, (5.52)–(5.70), Lemmas 5.8–5.10 and Theorem 5.11, pp. 155–161; §5.5,
  (5.81)–(5.106), Lemmas 5.14–5.16, 5.19, 5.21, 5.24 and Theorems 5.17, 5.18, 5.20, 5.25,
  pp. 166–173. Page numbers are those printed in that version.
