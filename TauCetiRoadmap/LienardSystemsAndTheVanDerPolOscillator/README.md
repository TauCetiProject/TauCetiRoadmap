# Roadmap: Liénard systems and the van der Pol oscillator

**Summary.** A Liénard system is the planar equation `x' = y − f(x)`, `y' = −x`, the first-order
form of the oscillator `x'' + f'(x) x' + x = 0` in the variables `x` and `y = x' + f(x)`. It is
the model of a circuit with an inductor, a capacitor and a nonlinear resistor, and its best
known case is van der Pol's equation `x'' − μ (1 − x²) x' + x = 0`, for which
`f(x) = μ (x³/3 − x)`. This roadmap proves the classical theorems on these systems for a
continuously differentiable characteristic `f`.

The headline theorems are these.

- *Liénard's theorem.* Let `f` be continuously differentiable and odd, negative on `(0, a)`,
  positive on `(a, ∞)` and nondecreasing on `[a, ∞)`, for some `a > 0`. Then the system has a
  nonconstant periodic solution, every nonconstant periodic solution runs along the same closed
  curve, and every solution other than the origin approaches that curve as time tends to
  infinity; its ω-limit set is the curve.
- *Van der Pol's oscillator.* For every `μ > 0` the van der Pol equation has a limit cycle with
  these properties.
- *Its amplitude tends to 2.* There are constants `K` and `μ₀ > 0` such that for `0 < μ ≤ μ₀`
  every point `(x, x')` of the van der Pol cycle satisfies `|√(x² + x'²) − 2| ≤ K μ`.
- *A stable origin.* If instead `x f(x) ≥ 0` for all `x`, with strict inequality for small
  `x ≠ 0`, the origin is globally asymptotically stable.

The proof of Liénard's theorem combines a one-dimensional analysis of the half-return map from
the positive `y`-axis to the negative one with the Poincaré–Bendixson theorem. The roadmap
PoincareBendixson lists Liénard's equation and the van der Pol oscillator among the subjects it
does not treat; this roadmap takes them up and rests on its theorem for a solution confined to
a compact set (its 8.3) to produce the cycle and to identify every ω-limit set. The stability of
the origin is an application of the Barbashin–Krasovskii theorem of LyapunovStabilityOfODEs, and
the amplitude estimate applies the quantitative averaging theorem of PeriodicAveragingForODEs to
van der Pol's equation in a rotating frame.

Layer 1 sets up the Liénard field, its forward solutions and the stable case. Layer 2 defines
the half-return map and proves its properties: it is defined, half-orbits are nested, every
solution reaches the positive `y`-axis, and the change of energy over a half-turn changes sign
exactly once. Layer 3 proves Liénard's theorem. Layer 4 treats the van der Pol oscillator and
its amplitude.

## Conventions

1. **The Liénard plane.** Points are `z = (x, y) ∈ ℝ × ℝ`. For `f : ℝ → ℝ`, `lienardField f`
   is `(x, y) ↦ (y − f x, −x)`. A *forward solution* is a curve `γ : ℝ → ℝ × ℝ` with
   `IsIntegralCurveOn γ (fun _ ↦ lienardField f) (Set.Ici 0)`: the derivative within `[0, ∞)`
   at every `t ≥ 0` is the field at `γ t`; values at negative times play no role. A *complete
   solution* satisfies `IsIntegralCurve γ (fun _ ↦ lienardField f)`. The forward solutions from
   `z` form Tau Ceti's set `TauCeti.forwardSolutions F z`, and stability is Tau Ceti's
   `TauCeti.IsLyapunovStable` and `TauCeti.IsGloballyAsymptoticallyStable`
   (`TauCeti/Analysis/ODE/LyapunovStability/Basic.lean`). Distances in `ℝ × ℝ` are Mathlib's sup
   distance; ω-limit sets, and whether `infDist` to a set tends to `0`, do not depend on the
   choice of norm.
2. **Energy.** `W(x, y) = (x² + y²)/2`. Along a solution, `(W ∘ γ)' = −x f(x)`.
3. **Axes and half-planes.** `L⁺ = {(0, y) | y > 0}`, `L⁻ = {(0, y) | y < 0}`,
   `Q⁺ = {x > 0}`, `Q⁻ = {x < 0}`. The *graph* is `{(x, f x)}`; in `Q⁺` a point is *above* the
   graph when `y > f x` and *below* it when `y < f x`.
4. **Standing hypotheses of Layers 2 and 3.** `IsLienardCharacteristic f a`: `f` is
   continuously differentiable and odd, `a > 0`, `f x < 0` for `0 < x < a`, `f x > 0` for
   `x > a`, and `f` is monotone on `[a, ∞)`. Then `f 0 = 0` and `f a = 0` by continuity, and
   the origin is the only zero of the field. Oddness makes `z ↦ −z` carry solutions to
   solutions. These are Teschl's requirements (i) to (iv) of §7.2 (his (iii), a positive
   `lim inf` at infinity, follows from positivity and monotonicity on `(a, ∞)`).
5. **Half-return map.** `lienardOrbit f z` is a chosen forward solution from `z` (the constant
   curve if there is none; under the hypothesis of 1.2, in particular under Convention 4, there
   always is one, unique on `[0, ∞)`).
   `halfReturnTime f y₀` is the infimum of the positive times at which `lienardOrbit f (0, y₀)`
   has first coordinate `0`, and `halfReturn f y₀` is the second coordinate there; Teschl writes
   `P(y₀)`. For `y₀ > 0` the *half-orbit* of `y₀` is the arc of that solution over
   `[0, halfReturnTime f y₀]`. The *full return* is `Q(y₀) = −P(−P(y₀))`, the height at which the
   solution from `(0, y₀)` next meets `L⁺` (2.1 with the symmetry). The energy change over a
   half-turn is `Δ(y₀) = (P(y₀)² − y₀²)/2`.
6. **Van der Pol.** `vanDerPolField μ` on the phase plane `(x, v)`, `v = x'`, is
   `(x, v) ↦ (v, μ (1 − x²) v − x)`. The map `(x, v) ↦ (x, v + f x)` with
   `f x = μ (x³/3 − x)` is a homeomorphism of `ℝ × ℝ` that carries solutions of the van der Pol
   field to solutions of `lienardField f` and back, and fixes the `y`-axis pointwise.
7. **Junk values.** `sInf ∅ = 0`, so `halfReturnTime f y₀` means something only once 2.1 has
   shown that the solution returns. A constant curve is periodic for every period; every
   statement about periodic solutions assumes the solution is not at the origin at time `0`,
   which for a solution of these fields means that it is never at the origin.

## Layer 1: the Liénard plane

### 1.1 The Liénard field

`lienardField f z = (z.2 − f z.1, −z.1)`. For `f` continuously differentiable the field is
continuously differentiable, hence locally Lipschitz (`ContDiff.locallyLipschitz`). For a twice
differentiable `x` and `y = x' + f(x)`, the pair `(x, y)` is a solution if and only if
`x'' + f'(x) x' + x = 0` (Teschl, Problem 7.7, p. 220): `x' = y − f(x)` is the definition of
`y`, and `y' = x'' + f'(x) x'`. This is a definition with its reading; the translation is used
in 4.1.

### 1.2 Forward solutions

`forwardSolutions_lienardField`, a consequence of Tau Ceti and Mathlib and not a target; proved
in `Suggested.lean`: let `f` be continuously differentiable and `c` a constant with
`x f x ≥ −c` for all `x`. For every `z` there is a forward solution from `z`; two forward
solutions from `z` agree on `[0, ∞)`; and every forward solution from `z` satisfies
`x(t)² + y(t)² ≤ x(0)² + y(0)² + 2 c t` for `t ≥ 0`.

The proof in `Suggested.lean`, in three steps.
1. *Energy bound.* For a forward solution, `W ∘ γ` has derivative `−x f(x) ≤ c` within `[0, ∞)`
   (Convention 2, chain rule), so `W(γ t) ≤ W(γ 0) + c t`
   (`image_le_of_deriv_right_le_deriv_boundary` against `W(γ 0) + c t`). The same holds on any
   interval `[0, T)` for a solution defined there.
2. *Uniqueness.* The field is `C¹`, so two forward solutions from `z` agree on `[0, ∞)`
   (`TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt`).
3. *Existence.* Regard `ℝ × ℝ` as a manifold modelled on itself; the field is a `C¹` section of
   its tangent bundle (`contMDiff_vectorSpace_iff_contDiff`). Tau Ceti's `maximalIntegralCurve`
   from `z` solves the equation on its open interval of existence
   `maximalIntegralCurveInterval` (`ContDiff.isIntegralCurveOn_maximalIntegralCurve`), which
   contains `0` (`zero_mem_maximalIntegralCurveInterval`), with value `z` there
   (`maximalIntegralCurve_zero`). Fix `T ≥ 0`. For every `u ∈ [0, T)` in the interval, `[0, u]`
   lies in it, and step 1 on `[0, u]` puts the curve at time `u` in the compact set
   `{x² + y² ≤ x(0)² + y(0)² + 2 |c| T}`; so
   `mem_maximalIntegralCurveInterval_of_isCompact_of_mapsTo_Ico` puts `T` in the interval. Hence
   the interval contains `[0, ∞)` and the curve is a forward solution.

**Checks.**
- The hypothesis holds with `c = 0` whenever `x f x ≥ 0`, and for `f x = μ (x³/3 − x)` with
  `c = 3μ/4`, since `−x f x = μ x² (1 − x²/3)` has maximum `3μ/4` at `x² = 3/2`.
- For `f x = −x` the product `x f x = −x²` is not bounded below. The field `(y + x, −x)` is
  linear with eigenvalues `(1 ± i √3)/2`, so its nonzero solutions grow like `e^(t/2)` and the
  energy bound fails for every `c`; solutions still exist, the field being linear.

*Needs:* Mathlib `image_le_of_deriv_right_le_deriv_boundary`,
`contMDiff_vectorSpace_iff_contDiff`; Tau Ceti `TauCeti.forwardSolutions`,
`TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt`, `maximalIntegralCurve`,
`maximalIntegralCurveInterval`, `ContDiff.isIntegralCurveOn_maximalIntegralCurve`,
`zero_mem_maximalIntegralCurveInterval`, `maximalIntegralCurve_zero`,
`mem_maximalIntegralCurveInterval_of_isCompact_of_mapsTo_Ico`.

### 1.3 The stable case

Prove `isGloballyAsymptoticallyStable_lienardField`: let `f` be continuously differentiable with
`x f x ≥ 0` for all `x` and `x f x > 0` for `0 < |x| < ε`, for some `ε > 0`. Then the origin is
globally asymptotically stable for the Liénard field (Teschl, Theorem 7.5, p. 216, there for a
differentiable `f` and with the conclusion that every trajectory converges to the origin).

Route: apply LyapunovStabilityOfODEs 3.4 (the Barbashin–Krasovskii theorem) with `V = W`, which
is differentiable, zero only at the origin and tends to infinity at infinity, and whose
derivative along the field is `−x f x ≤ 0`. Its remaining hypothesis: a forward solution `γ`
along which `x f x = 0` for all `t ≥ 0` is the origin. Proof: `W ∘ γ` has derivative `0`, so it
is constant. The hypotheses give `f 0 = 0` (`f ≥ 0` on `(0, ∞)`, `f ≤ 0` on `(−∞, 0)`,
continuity), and they force `x(t) = 0` or `|x(t)| ≥ ε` for each `t`. Since `x` is continuous on
the connected set `[0, ∞)`, either `x = 0` throughout, or `|x| ≥ ε` throughout with a constant
sign. In the second case `y' = −x` gives `|y(t) − y(0)| ≥ ε t`, which contradicts the constancy
of `W`. In the first case `0 = x' = y − f 0 = y` for `t > 0`, and `y(0) = 0` by continuity.

**Checks.**
- `f x = k x` with `k > 0`: the damped oscillator `x'' + k x' + x = 0`; the origin is globally
  asymptotically stable.
- `f x = x³`: here `x f x = x⁴ > 0` for `x ≠ 0`, so the origin attracts everything and the system
  has no nonconstant periodic solution; this `f` is not negative near `0⁺`, which is the
  hypothesis of Layer 2 that produces the cycle.
- `f = 0`: the harmonic oscillator. `x f x > 0` fails near `0`; every circle about the origin is
  a periodic orbit and the origin is not asymptotically stable.

*Needs:* 1.1; LyapunovStabilityOfODEs 3.4; Tau Ceti `TauCeti.IsGloballyAsymptoticallyStable`.
(Proved here.)

### Examples

The damped oscillator, `f x = x³`, the harmonic oscillator, and the linear field `f x = −x`.

### Dependencies

1.2 uses Mathlib's comparison lemma and Tau Ceti's forward solutions, their uniqueness and
maximal integral curves; 1.3 uses LyapunovStabilityOfODEs 3.4 and Tau Ceti's global asymptotic
stability.

## Layer 2: the half-return map

Throughout this layer `IsLienardCharacteristic f a` holds (Convention 4). Then `x f x ≥ −c` for
`c = a · max_{[0, a]} |f|`, so 1.2 applies: every point has a unique forward solution, and
`lienardOrbit f z` is it. A solution through a point `p` at time `t₁` and another through `p`
at time `t₂` differ by the time shift `t₂ − t₁` on the common interval where both are defined
(`ODE_solution_unique_of_mem_Icc` in both time directions, the field being Lipschitz near the
compact pieces of the curves); this *shift uniqueness* is used throughout.

### 2.1 The half-return map is defined

Prove `halfReturn_spec`: for `y₀ > 0`, `T = halfReturnTime f y₀` is positive, the solution
`γ = lienardOrbit f (0, y₀)` satisfies `γ T = (0, P(y₀))` with `P(y₀) = halfReturn f y₀ < 0`,
and `x(t) > 0` for `0 < t < T` (Teschl, Lemmas 7.6 and 7.7, p. 217).

Route (written out here; Teschl's proof of Lemma 7.7 compares with the function
`x² + (y − C)²` instead, and the steps below argue directly with the rates of `x` and `y`).
1. *Crossing the graph* (Lemma 7.6). For `δ = y − f x` along a solution,
   `δ' = −x − f'(x) δ`, so at a point of `Q⁺` on the graph `δ' = −x < 0`: a solution meets the
   graph in `Q⁺` only by crossing it from above to below, and so at most once while it stays
   in `Q⁺`.
2. *Leaving `L⁺`.* `x'(0) = y₀ − f 0 = y₀ > 0`, so `x > 0` on some `(0, τ)`.
3. *Above the graph.* While `γ` is in `Q⁺` above the graph, `x' > 0` and `y' = −x < 0`. Let
   `m = min_{[0, a]} f`; then `f ≥ m` on `[0, ∞)`, so `y > m` there. After time `τ/2`, `x` is at
   least `x(τ/2) > 0`, so `y` decreases at rate at least `x(τ/2)`, and the solution cannot stay
   above the graph longer than `τ/2 + (y₀ − m)/x(τ/2)`. It leaves this region through the graph
   at a point `(x₁, f x₁)` with `x₁ > 0`, since `x` has increased.
4. *Below the graph.* By step 1 the solution then stays below the graph while in `Q⁺`, where
   `x' < 0` and `y' < 0`. Points of `Q⁺` near the origin below the graph have `y < f x < 0`
   (`f < 0` on `(0, a)`). If the solution stayed in `Q⁺` forever, `x` would decrease to a limit
   `x∞ ≥ 0`. If `x∞ > 0`, then `y' ≤ −x∞` drives `y` to `−∞` and then
   `x' = y − f x ≤ y − m` drives `x` below `0`, a contradiction. If `x∞ = 0`, then `y` is
   eventually negative and decreasing, `f(x(t)) → 0`, so `x' ≤ y(t₀)/2 < 0` for large `t`, and
   `x` reaches `0` in finite time, a contradiction. So `x` reaches `0` at a first time `T`.
   There `y(T) ≤ f 0 = 0`, and `y(T) ≠ 0` because the origin is an equilibrium and shift
   uniqueness would make the solution constant. Hence `γ T = (0, P(y₀))` with `P(y₀) < 0`, `x > 0`
   on `(0, T)`, and `T` is the infimum of the positive zeros of `x`.

The arc over `[0, T]` is the half-orbit of `y₀`. Along it `y` is strictly decreasing
(`y' = −x < 0` on `(0, T)`), so the half-orbit is the graph `x = X(y)` of a continuous function
on `[P(y₀), y₀]`, positive inside and zero at both ends; `x` increases up to the unique graph
crossing `(x_max, f x_max)` and then decreases. By the symmetry `z ↦ −z`, the solution from
`(0, p)` with `p < 0` stays in `Q⁻` until it reaches `L⁺` at `(0, −P(−p))`. So the solution from
`(0, y₀)` meets the `y`-axis at positive times exactly at the points
`(0, P(y₀)), (0, Q(y₀)), (0, P(Q(y₀))), (0, Q²(y₀)), …`, alternately on `L⁻` and `L⁺`, and its
successive points on `L⁺` are `(0, Qᵏ(y₀))`, `k ≥ 1`.

**Checks.**
- `f x = x³/3 − x` (van der Pol with `μ = 1`, `a = √3`): at `(1, f 1) = (1, −2/3)` the field is
  `(0, −1)`, vertical and pointing below the graph, as step 1 says.
- For `f = 0`, outside the hypotheses, the solution from `(0, y₀)` is
  `(y₀ sin t, y₀ cos t)`, the half-orbit is a half-circle, `halfReturnTime f y₀ = π` and
  `P(y₀) = −y₀`.

*Needs:* 1.2; Mathlib `ODE_solution_unique_of_mem_Icc`. (Proved here.)

### 2.2 Every solution reaches `L⁺`

Prove `exists_mem_posAxis`: a forward solution `γ` with `γ 0 ≠ 0` satisfies `x(t) = 0 < y(t)`
for some `t ≥ 0` (Teschl, Lemma 7.7, p. 217).

Route. If `γ 0 ∈ L⁺`, take `t = 0`. If `γ 0 ∈ Q⁺`, steps 3 and 4 of 2.1 apply from `γ 0`
(starting above, on or below the graph) and bring `γ` to `L⁻`; from there the symmetry
`z ↦ −z` and 2.1 bring it to `L⁺`. If `γ 0 ∈ L⁻`, use the second half of that argument. If
`γ 0 ∈ Q⁻`, the solution `−γ` starts in `Q⁺` and reaches `L⁻`, so `γ` reaches `L⁺`. The origin is
excluded by hypothesis, and these cases cover every other point.

*Needs:* 2.1. (Proved here.)

### 2.3 Half-orbits are nested

Prove `strictAntiOn_halfReturn`: `P` is strictly decreasing on `(0, ∞)`; equivalently `|P|` is
strictly increasing. Moreover, for `0 < y₀ < y₀'`, the half-orbit of `y₀` lies strictly inside
that of `y₀'`: `X(y) < X'(y)` on `(P(y₀), y₀)`. (Teschl uses this in the form "orbits cannot
intersect", p. 218. Proved here.)

Route. Two half-orbits of `y₀ ≠ y₀'` have no common point in `Q⁺`: by shift uniqueness they would
be one solution, and following it backwards to its last earlier point on the `y`-axis would give
`y₀ = y₀'`. With `X` and `X'` the functions of 2.1, `X − X'` is continuous and nonzero on
`I = (max(P(y₀), P(y₀')), y₀)`. As `y → y₀` from below, `X(y) → 0` while `X'(y₀) > 0`, because
`y₀` lies inside `(P(y₀'), y₀')`. Hence `X < X'` on `I`. If `P(y₀) < P(y₀')`, then at
`y = P(y₀')` we get `X(y) > 0 = X'(y)`, and continuity contradicts `X < X'` on `I`. If
`P(y₀) = P(y₀')`, both half-orbits pass through `(0, P(y₀))` and shift uniqueness gives
`y₀ = y₀'`. So `P(y₀') < P(y₀)`.

Consequences used below. `Q` is strictly increasing on `(0, ∞)`, being a composition of the
increasing maps `y ↦ −P(y)` twice. For `0 < y₀ < y₀'`, every height `h` of the half-orbit of
`y₀` has `X(h) < X'(h)`, and at each `x ≤ x_max(y₀)` the upper branch of the inner half-orbit
lies strictly below that of the outer one and the lower branch strictly above. (The upper branch
of a half-orbit is the graph over `x` of a strictly decreasing function on `[0, x_max]`, since
`dy/dx = −x / (y − f x) < 0` there; a point of the inner upper branch at height `h` has the outer
half-orbit at height `h` strictly to its right, on its upper branch or below the outer graph
crossing, and either way the outer upper branch is higher at the same `x`; the lower branch is
symmetric.)

*Needs:* 2.1; Mathlib `intermediate_value_Icc`. (Proved here.)

### 2.4 The energy change changes sign once

Prove `exists_sign_change_halfReturn`: there is `y₁ > 0` with `y² < P(y)²` for `0 < y < y₁` and
`P(y)² < y²` for `y > y₁` (Teschl, (7.28) to (7.31) and the paragraph before Theorem 7.8,
pp. 218–219, written out in full here).

Route. By Convention 2, `Δ(y) = ∫₀ᵀ −x f(x) dt` over the half-orbit.
1. *Inner orbits.* The solution backwards in time from the graph point `(a, 0)` stays in the
   region `0 < x ≤ a`, `y ≥ f x`, where `W` is nondecreasing forwards (`−x f x ≥ 0`), so it stays
   in `{W ≤ a²/2}` and exists by the escape argument of 1.2 applied to `−lienardField f`; there
   `y` increases backwards and is positive, and `x` decreases backwards at rate at least
   `y(−δ) > 0`, so it reaches `L⁺` at some `(0, r)`. The half-orbit of `r` crosses the graph at
   `(a, 0)`, so `x_max(r) = a`. By 2.3, `x_max(y) < a` for `y < r` and `x_max(y) > a` for `y > r`
   (the outer half-orbit is to the right of `(a, 0)` at height `0`).
2. *`Δ > 0` on `(0, r]`.* There `0 ≤ x ≤ a` along the half-orbit, so the integrand `−x f x` is
   nonnegative and positive on a nonempty open set of times.
3. *`Δ` is strictly decreasing on `(r, ∞)`.* For `y > r` the half-orbit meets `x = a` twice, at
   heights `u(y) > 0` on the upper branch and `l(y) < 0` on the lower one. Split the time
   integral there and change variables (`x` on the two pieces where `x ≤ a`, where
   `x' = y − f x` keeps a sign and does not vanish; `y` on the middle piece, where
   `y' = −x ≤ −a`):
   `Δ = ∫₀ᵃ −ξ f ξ / (Y_u(ξ) − f ξ) dξ + ∫₀ᵃ −ξ f ξ / (f ξ − Y_l(ξ)) dξ − ∫ f(X(h)) dh`,
   the last integral over `h ∈ [l(y), u(y)]`, with `Y_u`, `Y_l` the upper and lower branches over
   `[0, a]` and `X` as in 2.1. The denominators are continuous and positive on `[0, a]`, because
   the graph crossing is at `x_max > a`. For `r < y < y'`, by 2.3, `Y_u` increases, `Y_l`
   decreases and `[l(y), u(y)] ⊆ [l(y'), u(y')]`. The numerators are positive on `(0, a)`, so
   the first two integrals strictly decrease. In the third, `X ≥ a` on the whole range of
   integration, `X' > X` on `[l(y), u(y)]`, and `f` is nonnegative and nondecreasing on
   `[a, ∞)`, so `∫ f(X') dh` over `[l(y'), u(y')]` is at least `∫ f(X) dh` over `[l(y), u(y)]`.
   So `Δ(y') < Δ(y)`.
4. *`Δ < 0` for large `y`.* Let `b = a + 1`, `M = max_{[0, b]} f` and `y ≥ M + 1 + b²`. While
   the upper branch stays at least `1` above the graph over `[0, x]` with `x ≤ b`, its slope
   `−ξ / (Y_u − f ξ)` lies in `[−b, 0]`, so `Y_u ≥ y − b² ≥ M + 1`; by continuity it stays so on
   all of `[0, b]`, and `x_max(y) > b`. On the time pieces with `x ≥ b` the solution goes from
   height `u_b ≥ y − b²` to height `l_b < f b`, and `f(x) ≥ f b > 0` there, so they contribute at
   most `−f(b) (y − b² − f b)`. The pieces with `a ≤ x ≤ b` contribute at most `0`. The pieces
   with `x ≤ a` contribute the first two integrals of step 3, which for `y ≥ y_ref` are bounded
   by their values at a fixed `y_ref > r`. So `Δ(y) → −∞`.
5. Let `y₁` be the supremum of `{y > 0 | Δ(y) > 0}`, finite by step 4 and at least `r` by
   step 2. By step 3 that set is an initial segment of `(0, ∞)`, so `Δ > 0` on `(0, y₁)` and
   `Δ ≤ 0` on `(y₁, ∞)`; there `Δ < 0`, since a zero of the strictly decreasing `Δ` at
   `y > y₁ ≥ r` would leave a larger value at `(y + y₁)/2`.

Consequences used below: `Q(y) > y` for `0 < y < y₁` and `Q(y) < y` for `y > y₁`. Indeed if
`|P(y)| > y` then `Q(y) = −P(|P(y)|) > −P(y) = |P(y)| > y` by 2.3, and symmetrically. A fixed
point of `Q` is therefore `y₁`.

**Checks.**
- For `f = 0` (excluded: `f < 0` on `(0, a)` fails) `Δ = 0` identically and every circle is a
  cycle; the sign change is where the hypotheses enter.
- For van der Pol with `μ > 0`: `−x f x = μ x² (1 − x²/3)` is positive exactly for
  `0 < |x| < √3`, so `r` is the height on `L⁺` of the half-orbit through `(√3, 0)`.

*Needs:* 1.2, 2.1, 2.3; Mathlib `intervalIntegral.integral_comp_mul_deriv`,
`intervalIntegral.integral_mono_on`, `ODE_solution_unique_of_mem_Icc`. (Proved here.)

### Examples

`f x = x³/3 − x` and its multiples, and `f = 0` as the degenerate case.

### Dependencies

1.2 for the solutions; 2.1 for 2.2, 2.3 and 2.4; 2.3 for 2.4.

## Layer 3: Liénard's theorem

Throughout, `IsLienardCharacteristic f a` holds.

### 3.1 Existence and uniqueness of the cycle

Prove `exists_periodic_unique_lienardField`: there are `η` and `T > 0` such that `η` is a
complete `T`-periodic solution with `η 0 ≠ 0`, and every complete periodic solution `ζ` with
`ζ 0 ≠ 0` (any positive period) has the same range (Teschl, Theorem 7.8, p. 219). Teschl finds
the cycle as a zero of `Δ`; the route here obtains it from PoincareBendixson 8.3 instead.

Route.
1. *A confined solution.* Take `y_s < y₁ < y_l` (2.4), so `Q(y_s) > y_s` and `Q(y_l) < y_l`.
   Since `Q` is increasing (2.3), `y_s < Qᵏ(y_l) ≤ y_l` for all `k` by induction. By 2.1 the
   forward solution `γ` from `(0, y_l)` is the concatenation of the half-orbits of `Qᵏ(y_l)` in
   `Q⁺` and the mirror images of the half-orbits of `|P(Qᵏ(y_l))|` in `Q⁻`. All these heights
   lie in `[y_s, y_l]`: `|P(Qᵏ(y_l))|` lies in `(|P(y_s)|, |P(y_l)|]` by 2.3, and
   `y_s < |P(y_s)|`, `|P(y_l)| < y_l` by 2.4. Let `K⁺` be the set of `(x, y)` with `x ≥ 0`,
   `P(y_l) ≤ y ≤ y_l`, `x ≤ X_l(y)`, and `x ≥ X_s(y)` when `P(y_s) < y < y_s`, where `X_s`, `X_l`
   are the functions of 2.1 for `y_s` and `y_l`. It is closed (`X_s` and `X_l` are continuous and
   `X_s` vanishes at the ends of its interval) and bounded, hence compact, and by 2.3 it contains
   the half-orbit of every height in `[y_s, y_l]`. So `γ` stays in the compact set
   `K = K⁺ ∪ (−K⁺)`. `K` does not contain the origin: the points of `K⁺` on the `y`-axis have
   `y ≥ y_s` or `y ≤ P(y_s) < 0`, and its points with `P(y_s) < y < y_s` have `x ≥ X_s(y) > 0`.
2. *The cycle.* The field is locally Lipschitz on `ℝ × ℝ` and vanishes only at the origin, which
   is not in `K`, hence not in the ω-limit set of `γ`. PoincareBendixson 8.3
   (`exists_periodic_isIntegralCurve_range_eq`) gives a complete periodic solution `η` with
   period `T > 0` whose range is that ω-limit set; `η 0 ≠ 0`.
3. *Uniqueness.* Let `ζ` be complete, `S`-periodic and not at the origin. By 2.2 it meets `L⁺` at
   some `(0, y)`. The points of its forward orbit on `L⁺` are `(0, Qᵏ(y))` (2.1), and periodicity
   brings it back to `(0, y)`, so `Qᵏ(y) = y` for some `k ≥ 1`. As `Q` is strictly increasing,
   `Q(y) ≠ y` would make `Qᵏ(y)` strictly monotone in `k`; so `Q(y) = y` and `y = y₁` (2.4). The
   same holds for `η`. Two complete solutions through `(0, y₁)` are time shifts of each other
   (shift uniqueness), so they have the same range.

**Checks.**
- For the harmonic oscillator (`f = 0`, excluded) every circle is the range of a periodic
  solution, so uniqueness fails without the hypotheses.
- The cycle is symmetric under `z ↦ −z`: `−η` is a periodic solution, so `range (−η) = range η`.

*Needs:* 2.1, 2.2, 2.3, 2.4; PoincareBendixson 8.3; Mathlib `ODE_solution_unique_of_mem_Icc`.
(Proved here.)

### 3.2 Global attraction

Prove `tendsto_infDist_range_lienardField`: if `η` is a complete periodic solution with period
`T > 0` and `η 0 ≠ 0`, every forward solution `γ` with `γ 0 ≠ 0` satisfies
`infDist (γ t) (range η) → 0` as `t → ∞`, and its ω-limit set
`{y | MapClusterPt y atTop γ}` is `range η` (Teschl, Theorem 7.8, p. 219).

Route. By 2.2, `γ` reaches `(0, y)` at some time `t₀ ≥ 0`; the ω-limit set and the limit of the
distance do not change if `γ` is replaced by its solution from that point. If `y = y₁`, `γ` runs
along the range of `η` (3.1, step 3), and its ω-limit set is that range. If `y > y₁`, then
`y₁ < Qᵏ(y) ≤ y`, and if `y < y₁`, then `y ≤ Qᵏ(y) < y₁` (2.4 and 2.3). In both cases the forward
orbit stays in the compact set `K` of 3.1, step 1, built from the heights `min(y, y₁)` and
`max(y, y₁)` in place of `y_s` and `y_l` (the heights of the half-orbits of `γ` and of their mirror
images lie between `y` and `y₁`, by 2.3 and 2.4 as there), which avoids the origin.
PoincareBendixson 8.3 makes the ω-limit set the range of a complete periodic solution not at
the origin, which is `range η` by 3.1. Finally, if
`infDist (γ tₙ) (range η) ≥ ε` along `tₙ → ∞`, compactness gives a cluster point at distance at
least `ε` from the ω-limit set, a contradiction.

*Needs:* 2.2, 2.3, 2.4, 3.1; PoincareBendixson 8.3; Mathlib `IsCompact.exists_mapClusterPt`,
`Metric.infDist`. (Proved here.)

### Examples

Van der Pol's characteristic in Layer 4; the characteristic `f x = x³ − x` (`a = 1`, `f' > 0` on
`[1, ∞)`).

### Dependencies

Layer 2; PoincareBendixson 8.3.

## Layer 4: the van der Pol oscillator

### 4.1 The van der Pol limit cycle

Prove `exists_limitCycle_vanDerPolField`: for `μ > 0` the van der Pol field has a complete
periodic solution `η` with period `T > 0` and `η 0 ≠ 0`, every complete periodic solution not at
the origin has the range of `η`, and every forward solution `γ` with `γ 0 ≠ 0` has
`infDist (γ t) (range η) → 0` (Teschl, the paragraph after Theorem 7.8, p. 219).

Route. `f x = μ (x³/3 − x)` satisfies `IsLienardCharacteristic f √3`: it is a polynomial, odd,
`f x = μ x (x² − 3)/3` is negative on `(0, √3)` and positive on `(√3, ∞)`, and `f' = μ (x² − 1)`
is positive on `[√3, ∞)`. The map `Φ(x, v) = (x, v + f x)` of Convention 6 carries a curve
`(x, v)` to `(x, v + f x)`; by the chain rule `(x, v)` solves the van der Pol field if and only if
`Φ ∘ (x, v)` solves `lienardField f` (`y' = v' + f'(x) x' = μ (1 − x²) v − x + μ (x² − 1) v = −x`),
on `[0, ∞)` as well as on `ℝ`. `Φ` is a homeomorphism fixing the origin, so it preserves
periodicity, ranges (up to `Φ`), the condition of not being at the origin, and convergence of
`infDist` to `0` (uniform continuity of `Φ` and `Φ⁻¹` on a compact neighbourhood of the cycle).
Apply 3.1 and 3.2 and transport by `Φ⁻¹`.

**Checks.**
- `μ > 0` is needed: for `μ = 0` the field is `(v, −x)`, every circle `x² + v² = ρ²` is a
  periodic orbit, and uniqueness fails; for `μ < 0` the substitution `t ↦ −t` turns the equation
  into the case `−μ > 0` run backwards, and the cycle repels.
- Degenerate case `γ 0 = 0`: the constant solution at the origin, which does not approach the
  cycle; the hypothesis `γ 0 ≠ 0` excludes it.

*Needs:* 1.1, 3.1, 3.2. (Proved here.)

### 4.2 The amplitude of the cycle

Prove `abs_sqrt_sub_two_le_vanDerPolField`: there are `K` and `μ₀ > 0` such that for
`0 < μ ≤ μ₀`, every complete periodic solution `η` of the van der Pol field with period `T > 0`
and `η 0 ≠ 0` satisfies `|√(x² + v²) − 2| ≤ K μ` at every point `(x, v)` of `η`. Teschl
(§12.4, (12.42), p. 324) locates the cycle near radius `2` by Melnikov's method, through the
implicit function theorem for the displacement function; the route here instead uses the
averaging theorem of PeriodicAveragingForODEs together with 2.3 and 2.4.

Route (proved here).
1. *Rotating frame.* For a solution `(x, v)` put `w(t) = e^(it) (x(t) + i v(t)) ∈ ℂ`, so
   `|w| = √(x² + v²)`. Then `w' = μ g(t, w)` with
   `g(t, w) = i e^(it) (1 − x²) v`, where `x + i v = e^(−it) w`. The field `g` is `2π`-periodic in
   `t`, polynomial in `(Re w, Im w)`, and independent of `μ`. Its mean over a period is
   `ḡ(w) = (1/2)(1 − |w|²/4) w` (a trigonometric integral: with `x + iv = ρ e^(iψ)` the mean of
   `e^(−iψ) sin ψ (1 − ρ² cos² ψ)` is `−i (1/2 − ρ²/8)`).
2. *Truncation.* Fix a smooth `χ : ℂ → [0, 1]` equal to `1` on the closed disc of radius `5` and
   `0` outside the disc of radius `6` (`ContDiffBump`). The field `χ(w) g(t, w)` is continuous,
   `C¹` in `w` with continuous derivative, `2π`-periodic, and it and its `w`-derivative are
   bounded by constants `M > 0` and `L` (continuous, compactly supported in `w`, periodic in `t`;
   `HasCompactSupport.exists_bound_of_continuous` on one period). By the bound on the derivative
   it is `L`-Lipschitz in `w` for every `t` (`lipschitzWith_of_nnNorm_fderiv_le`), so its mean
   `χ(w) ḡ(w)` is `L`-Lipschitz (PeriodicAveragingForODEs PA2.1, `averagedField_lipschitz`).
   Let `C = 2 · 2π · M + 4 · 2π · L · M · H · e^(L H)` with `H = 4`, the constant
   of PeriodicAveragingForODEs PA3.3 (`averaging_bound`).
3. *Slow time.* For a solution from `(0, y₀)` with `1 ≤ y₀ ≤ 3`, put `W(s) = w(s/μ)`, so
   `W' = g(s/μ, W)` and `W(0) = i y₀`. Let `W̃` be the solution of `W̃' = χ(W̃) g(s/μ, W̃)` with
   `W̃(0) = i y₀` (PA2.2, `exists_global_timeDependent`), and `Z` the averaged trajectory of
   `χ ḡ` from `i y₀` (`averagedTrajectory`). The curve `Z(s) = i ρ(s)` with
   `ρ(s)² = 4 y₀² / (y₀² + (4 − y₀²) e^(−s))` solves `ρ' = (ρ/2)(1 − ρ²/4)` and stays in
   `[min(y₀, 2), max(y₀, 2)] ⊆ [1, 3]` for `s ≥ 0`, where `χ = 1`, so it agrees with the averaged
   trajectory on `[0, ∞)` (`TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn` on `Ici 0`; for
   `y₀ > 2` the formula blows up at a negative time, so the version for all times does not apply).
   By `averaging_bound` with `ε = μ`, `α = 0`, `|W̃(s) − Z(s)| ≤ C μ` for `s ∈ [0, H]`.
   For `μ ≤ 1/C`, `|W̃| ≤ 4 < 5` there, so `W̃` solves the untruncated equation on
   `[0, H]`, and `W = W̃` on `[0, H]`: on the largest initial interval on
   which `|W| ≤ 5`, both solve the globally Lipschitz truncated equation, so they agree, and then
   `|W| ≤ 4` shows that this interval is all of `[0, H]`.
4. *Returns to `L⁺`.* With `x = r cos β`, `v = r sin β`, `β' = −1 + μ x v (1 − x²)/r²`. Where
   `r ≤ 4` and `μ ≤ 1/17`, `|μ x v (1 − x²)/r²| ≤ μ (1 + 16)/2 ≤ 1/2`, so `β' ≤ −1/2`, and the
   solution meets `L⁺` (where `β ≡ π/2` mod `2π`) in every time interval of length `4π`. For
   `μ ≤ 1/(2π)` the fast-time window `[H/(2μ), H/μ]` has length at least `4π`, so it contains a
   time at which the solution is at some `(0, Qᵏ(y₀))` with `k ≥ 1` (2.1 through `Φ`, which
   fixes the `y`-axis), where `Qᵏ(y₀) = |W|`.
5. *Locating `y₁`.* Let `μ₀ = min(1/17, 1/(2π), 1/(4C))`, `0 < μ ≤ μ₀` (so `2Cμ ≤ 1/2`), and
   `δ ∈ (2Cμ, 1]`.
   For `y₀ = 2 + δ`: `(ρ − 2)' = −(ρ/8)(ρ + 2)(ρ − 2) ≤ −(ρ − 2)` on `[2, 3]`, so
   `ρ(s) ≤ 2 + δ e^(−2) < 2 + δ/4` for `s ≥ 2`, and at the return time of step 4,
   `Qᵏ(y₀) ≤ ρ + Cμ < 2 + δ/4 + 3δ/4 = y₀`. By 2.4 and 2.3, `y₀ < y₁` would give `Qᵏ(y₀) > y₀`, and
   `y₀ = y₁` would give `Qᵏ(y₀) = y₀` (3.1, step 3); so `y₁ < 2 + δ`. For `y₀ = 2 − δ`:
   `(2 − ρ)' ≤ −(3/8)(2 − ρ)` on `[1, 2]`, so `2 − ρ(s) ≤ δ e^(−3/4) < 0.48 δ` for `s ≥ 2` and
   `Qᵏ(y₀) ≥ ρ − Cμ > 2 − 0.48 δ − 0.5 δ > y₀`; so `y₁ > 2 − δ`. Hence `|y₁ − 2| ≤ 2Cμ ≤ 1/2`.
6. *The whole cycle.* Apply step 3 to `y₀ = y₁ ∈ [3/2, 5/2]`: `ρ` moves monotonically from `y₁`
   towards `2`, so `|ρ − 2| ≤ 2Cμ`, and `||W| − 2| ≤ 3Cμ` on `[0, H]`. By step 4 the solution
   from `(0, y₁)` returns to `L⁺` within fast time `4π ≤ H/μ`, at `(0, Q(y₁)) = (0, y₁)`, so this
   covers a whole period. By 4.1 every periodic solution in the statement runs along this cycle.
   So `K = 3C` works.

**Checks.**
- The mean of step 1, recomputed exactly: for `w = 2` it is `0`, for `w = 1` it is `3/8`, for
  `w = 2i` it is `0`, and for `w = 3` it is `(1/2)(1 − 9/4) · 3 = −15/8`.
- `ρ(s)² = 4 y₀²/(y₀² + (4 − y₀²) e^(−s))` gives `ρ(0) = y₀`, `ρ ≡ 2` for `y₀ = 2`, and the
  derivative of `ρ²` is `ρ² (1 − ρ²/4)`, the equation `ρ' = (ρ/2)(1 − ρ²/4)` multiplied by `2ρ`.
- The derivative of `(ρ/2)(1 − ρ²/4)` at `ρ = 2` is `1/2 − 3ρ²/8 = −1`, which is why `2` attracts.
- The statement is about small `μ`: it gives no information on the relaxation oscillations of
  large `μ`, where the cycle is far from the circle of radius `2`.

*Needs:* 1.2, 2.1, 2.3, 2.4, 3.1, 4.1; PeriodicAveragingForODEs PA2.1 (`averagedField_lipschitz`),
PA2.2 (`exists_global_timeDependent`), PA3.3 (`averaging_bound`) and its definitions
`averagedField`, `averagedTrajectory`; Mathlib `ContDiffBump`,
`HasCompactSupport.exists_bound_of_continuous`, `lipschitzWith_of_nnNorm_fderiv_le`,
`ODE_solution_unique_of_mem_Icc_right`; Tau Ceti `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`.
(Proved here.)

### Examples

The van der Pol equation for every `μ > 0`; the harmonic oscillator `μ = 0` as the boundary case.

### Dependencies

Layers 1 to 3; PeriodicAveragingForODEs PA2.1, PA2.2, PA3.3.

## Scope and ownership

This roadmap owns the Liénard field and its half-return map, the stable case of Teschl's
Theorem 7.5 in the form of global asymptotic stability, the nesting of half-orbits, the sign
change of the energy change over a half-turn, Liénard's theorem under Teschl's requirements (i)
to (iv), the van der Pol limit cycle, and the estimate of its amplitude for small `μ`.

It takes from other roadmaps on main:
- PoincareBendixson (8.3, the theorem for a solution confined to a compact set) the periodic
  solution that is the ω-limit set of a confined solution; PoincareBendixson lists Liénard's
  equation and the van der Pol oscillator among the subjects it does not treat, and this roadmap
  treats them. Its straight transversals and the Poincaré–Bendixson theorem for locally
  Lipschitz planar fields (8.1, 8.2) are not restated.
- LyapunovStabilityOfODEs (3.4, the Barbashin–Krasovskii theorem) for the stable case.
- PeriodicAveragingForODEs (PA2.1, PA2.2, PA3.3) for the amplitude estimate; that roadmap does
  not assert infinite-time accuracy, and the route of 4.2 uses it only on a fixed slow-time
  interval, the periodicity of the cycle doing the rest.

Already in the libraries: forward solutions, Lyapunov stability and global asymptotic stability
(`TauCeti.forwardSolutions`, `TauCeti.IsLyapunovStable`, `TauCeti.IsGloballyAsymptoticallyStable`
in `TauCeti/Analysis/ODE/LyapunovStability/Basic.lean`), the uniqueness of forward solutions of a
`C¹` field (`TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt`, same file), and the maximal
integral curve `maximalIntegralCurve` with the escape lemma
`mem_maximalIntegralCurveInterval_of_isCompact_of_mapsTo_Ico`
(`TauCeti/Geometry/Manifold/IntegralCurve/Maximal.lean`) used for existence in 1.2; with them
1.2 is a consequence of Tau Ceti and Mathlib, proved in `Suggested.lean`, and not a target.

Not treated here:
- Existence of a periodic orbit under Teschl's (i) to (iii) without the monotonicity (iv). In
  Teschl's argument one step is left to the reader ("show this", p. 219), and this roadmap has no
  written proof of it; under (iv) the existence is part of 3.1.
- The Bendixson–Dulac criterion, index theory, Floquet multipliers and the hyperbolicity of the
  cycle (Teschl §12), Hopf bifurcation, Melnikov's method in general, the `O(μ²)` correction to
  the amplitude, relaxation oscillations for large `μ`, and Liénard systems with several limit
  cycles (Hilbert's sixteenth problem for Liénard systems). PoincareBendixson also lists
  Bendixson–Dulac, Floquet multipliers and Poincaré return maps as differentiable maps as not
  treated there.

Prior formalization. The Poincaré–Bendixson theorem was formalized in Isabelle/HOL by Immler and
Tan (Archive of Formal Proofs, entry *Poincaré–Bendixson*); its examples prove limit cycles for a
radially symmetric cubic field and a glycolysis model, not for a Liénard system. The atlas-lean
project proves a Poincaré–Bendixson theorem for continuously differentiable fields on the
Euclidean plane in Lean (the theorem poincare_bendixson in
`MathlibExt/Dynamics/PoincareBendixson.lean`); the route here takes that step from
PoincareBendixson 8.3.

## Exact supplier contracts

### From Mathlib

- `IsIntegralCurve`, `IsIntegralCurveOn` (`Mathlib.Analysis.ODE.Basic`);
  `ODE_solution_unique_of_mem_Icc`, `ODE_solution_unique_of_mem_Icc_right`
  (`Mathlib.Analysis.ODE.ExistUnique`): equality of two solutions on `[a, b]` with the field
  `K`-Lipschitz on sets containing them.
- `ContDiff.locallyLipschitz`; `LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`.
- `image_le_of_deriv_right_le_deriv_boundary` (comparison with a bound whose right derivative
  dominates); `intermediate_value_Icc`; `intervalIntegral.integral_comp_mul_deriv` (change of
  variables); `intervalIntegral.integral_mono_on`; `IsCompact.exists_mapClusterPt`;
  `Metric.infDist`.
- `contMDiff_vectorSpace_iff_contDiff` (`Mathlib.Geometry.Manifold.VectorBundle.Tangent`): a
  field on a normed space is a `C¹` section of the tangent bundle exactly when it is `C¹`.
- `ContDiffBump`, `HasCompactSupport.exists_bound_of_continuous`,
  `lipschitzWith_of_nnNorm_fderiv_le` (a bound on the derivative gives a Lipschitz constant).

### From Tau Ceti

- `TauCeti.forwardSolutions`, `TauCeti.IsLyapunovStable`, `TauCeti.IsGloballyAsymptoticallyStable`,
  `TauCeti.eqOn_of_mem_forwardSolutions_of_contDiffAt`
  (`TauCeti.Analysis.ODE.LyapunovStability.Basic`): the curves `γ` with `γ 0 = z` and
  `IsIntegralCurveOn γ (fun _ ↦ F) (Set.Ici 0)`; Lyapunov stability and global asymptotic
  stability, both of which ask for a forward solution from every relevant point; two forward
  solutions from one point agree on `[0, ∞)` when `F` is `C¹` at the points the first visits.
- `maximalIntegralCurve`, `maximalIntegralCurveInterval`,
  `zero_mem_maximalIntegralCurveInterval`, `maximalIntegralCurve_zero`,
  `mem_maximalIntegralCurveInterval_of_isCompact_of_mapsTo_Ico`
  (`TauCeti.Geometry.Manifold.IntegralCurve.Maximal`): for a `C¹` field on a boundaryless
  manifold modelled on a complete space, the maximal integral curve through `x`, and the
  statement that the interval of existence contains `c ≥ 0` when the curve maps its part in
  `[0, c)` into a compact set.
- `ContDiff.isIntegralCurveOn_maximalIntegralCurve` (`TauCeti.Analysis.ODE.APrioriBound`): for a
  `C¹` field on a normed space, the maximal integral curve solves `x' = v x` on its interval of
  existence.
- `TauCeti.flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`
  (`TauCeti.Dynamics.Flow.OfLipschitz`): for `v` Lipschitz, a curve with `γ' = v(γ)` on a set
  containing the interval between `0` and `t` agrees at `t` with the flow of `v` from `γ 0`.

### From TauCetiRoadmap.PoincareBendixson

- 8.3 `exists_periodic_isIntegralCurve_range_eq`: for a plane `P`, `F` locally Lipschitz on `S`,
  `K ⊆ S` compact and a forward solution `γ` with `γ t ∈ K` for `t ≥ 0`, if `F` has no zero at
  any cluster point of `γ` at `+∞`, there are `η` and `T > 0` with `IsIntegralCurve η F`,
  `Function.Periodic η T` and `range η = {y | MapClusterPt y atTop γ}`. Used in 3.1 and 3.2
  with `P = ℝ × ℝ`, `S = P`.

### From TauCetiRoadmap.LyapunovStabilityOfODEs

- 3.4 `isGloballyAsymptoticallyStable_of_lyapunov`: `f` `C¹`, `V` differentiable, zero at `x₀`,
  positive elsewhere, tending to infinity along the cocompact filter, with
  `fderiv ℝ V x (f x) ≤ 0` everywhere, and every forward solution along which that derivative
  vanishes for `t ≥ 0` constant at `x₀`; then `x₀` is globally asymptotically stable. Used in
  1.3. That roadmap's forward solutions, Lyapunov stability and global asymptotic stability
  (its 1.1 to 1.3) are defined there by the same terms as `TauCeti.forwardSolutions`,
  `TauCeti.IsLyapunovStable` and `TauCeti.IsGloballyAsymptoticallyStable`, so its conclusion is
  the statement of 1.3.

### From TauCetiRoadmap.PeriodicAveragingForODEs

In namespace `PeriodicAveraging`:
- PA2.1 `averagedField_lipschitz`: a jointly continuous `f` that is `L`-Lipschitz in the state
  for every time has an `L`-Lipschitz mean `averagedField P f`.
- PA2.2 `exists_global_timeDependent`: for jointly continuous, uniformly `L`-Lipschitz and
  bounded `f`, a unique solution of `x' = f(t, x)` on `ℝ` through every initial value.
- PA3.3 `averaging_bound` (finite-dimensional `E`): for `f` jointly continuous, `P`-periodic in
  time, with a jointly continuous state derivative, `‖f‖ ≤ M`, `‖D f‖ ≤ L`, and an
  `L`-Lipschitz mean, every solution of `x' = f(α + t/ε, x)` with `x 0 = x₀` satisfies
  `‖x t − averagedTrajectory P f havg x₀ t‖ ≤ ε (2 P M + 4 P L M H e^(L H))` for
  `t ∈ [0, H]`. Used in 4.2 with `E = ℂ`, `P = 2π`, `α = 0`, `ε = μ`, `H = 4`.

## References

- G. Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in
  Mathematics 140, American Mathematical Society, 2012; the author's preliminary version at
  https://www.mat.univie.ac.at/~gerald/ftp/book-ode/ode.pdf, to whose pages the citations refer.
  §7.2: equation (7.26), Theorem 7.5 and its proof (p. 216), Lemmas 7.6 and 7.7 with proofs
  (p. 217), (7.28) to (7.31) and the argument after them (pp. 218–219), Theorem 7.8 and its
  proof, the van der Pol equation (7.32) (p. 219), Problem 7.7 (p. 220). §12.4, (12.42)
  (p. 324). The author's errata list, https://www.mat.univie.ac.at/~gerald/ftp/book-ode/errata.pdf,
  corrects the sentence after (7.28) to "for `y₀` sufficiently small we have `Δ(y₀) > 0`"; 2.4
  proves `Δ > 0` on `(0, r]` instead.
- O. Knill, *Lienhard systems*, handout for Math 118r, Harvard University, 2005,
  https://abel.math.harvard.edu/archive/118r_spring_05/handouts/lienard.pdf: the splitting of the
  energy change at `x = a` into three arcs and the monotonicity argument used in 2.4; the
  handout follows Perko's textbook.
- F. Immler and Y. K. Tan, *The Poincaré–Bendixson theorem in Isabelle/HOL*, Proceedings of CPP
  2020, and the Archive of Formal Proofs entry *Poincaré–Bendixson*, theory `Examples`.
