# Roadmap: flat level sets in phase transitions

**Summary.** A local minimizer `u` of the Allen–Cahn energy `∫ (|∇u|²/2 + W(u))` for a
double-well potential `W` has level sets that, seen from far away, look like a boundary of least
perimeter. This roadmap proves Savin's theorem that such level sets inherit the rigidity of
minimal boundaries: if the zero set of a minimizer is trapped in a flat cylinder, then in a
smaller cylinder it is trapped in a proportionally flatter one. The proof rests on a Harnack
inequality for flat level sets, obtained by sliding a family of rotationally symmetric
comparison surfaces against the graph of `u` and measuring the set of contact points, and on a
compactness argument in which the rescaled zero sets converge to the graph of a harmonic
function. The same method, applied to sets, gives the Harnack inequality and the
`C^{1,α}` regularity of flat boundaries of least perimeter without the excess-decay argument.

The headline theorems are these.

- *The Harnack inequality.* If the zero set of a minimizer in a cylinder of radius `l` lies in
  the slab `{|x_n| < θ}` and passes through the origin, with `θ/l` small and `θ` not small, then
  in the cylinder of radius `η₀ l` it lies in `{|x_n| < (1 − η₀)θ}`.
- *Improvement of flatness.* Under the same hypotheses, in a cylinder of radius `η₂ l` about some
  direction the zero set lies in a slab of half-width `η₁ θ`, with `η₁ < η₂` depending on the
  dimension only.
- *Flat at infinity implies one-dimensional.* An entire minimizer one of whose blow-down sets is a
  half-space is `w₀(⟨a, x⟩ − c)`, with `w₀` the heteroclinic solution.
- *Minimizers in low dimension.* An entire minimizer in `ℝⁿ`, `n ≤ 7`, with values in `[−1, 1]` is
  constant or one-dimensional.
- *Savin's theorem on De Giorgi's conjecture.* For `n ≤ 8`, a solution `u` of `Δu = u³ − u` on
  `ℝⁿ` with `|u| ≤ 1`, `∂u/∂x_n > 0` and `u(x', x_n) → ±1` as `x_n → ±∞` is
  `tanh((⟨a, x⟩ − c)/√2)` for a unit vector `a` and a real `c`.

The roadmap builds on [AllenCahnPhaseTransitions](../AllenCahnPhaseTransitions/README.md), which
supplies the potential, the heteroclinic solution, local minimizers, their convergence to locally
perimeter-minimizing sets, the density estimates, and the minimality of monotone solutions with
limits; on [MinimalConesAndBernsteinProblem](../MinimalConesAndBernsteinProblem/README.md), which
supplies locally perimeter-minimizing sets, the theorem that entire minimizers in dimension at
most seven are half-spaces, and De Giorgi's theorem that monotone entire minimizers in dimension
at most eight are half-spaces; and on [PDE](../PDE/README.md) for harmonic functions and maximum
principles. The regularity theory of [GeometricCurrents](../GeometricCurrents/README.md) is not
used in Layers 1 to 3, whose statements for sets give a second proof of the regularity of flat
minimal boundaries.

Layer 1 sets up comparison in the viscosity sense: harmonic functions, minimal boundaries, the
radial comparison functions for the Allen–Cahn equation and the equation satisfied in the limit
by flat level sets. Layer 2 proves the Harnack inequality. Layer 3 proves the improvement of
flatness. Layer 4 proves the symmetry theorems.

## Conventions

- **Spaces and potentials.** `E` is a finite-dimensional real inner product space, `n = finrank ℝ E`
  and `n ≥ 2` unless a statement says otherwise. `W` is a double-well potential
  (AllenCahnPhaseTransitions §1.1), `w₀` its heteroclinic solution, the solution of
  `w₀' = √(2W(w₀))` with `w₀(0) = 0` (AllenCahnPhaseTransitions §1.2), written
  `IsHeteroclinic W w₀`, with inverse `H₀ : (−1, 1) → ℝ`, and `c_W` its surface tension. A
  *minimizer* in an open `Ω ⊆ E` is a local minimizer of `J` in `Ω` in the sense of
  AllenCahnPhaseTransitions §2.2 with values in `[−1, 1]`; it is a `C²` solution of `Δu = W'(u)`
  and satisfies `|u| < 1` unless it is constant. An *entire* minimizer is one in `E`.
- **Universal constants.** A constant is *universal* when it depends only on `n` and `W`.
- **Cylinders.** For a unit vector `ξ`, `π_ξ x = x − ⟪x, ξ⟫ ξ`, and
  `Cyl_ξ(l, h) = {x | ‖π_ξ x‖ < l, |⟪x, ξ⟫| < h}`, written `cyl ξ l h`. With `ξ` fixed, a point
  is written `x = (x', x_n)` with `x' = π_ξ x` and `x_n = ⟪x, ξ⟫`.
- **Sets.** Locally perimeter-minimizing sets, their boundary `∂F`, and the open sets `F₁`, `F₀`
  are those of MinimalConesAndBernsteinProblem §1.1 and §1.2.
- **Touching.** For functions `P, w` on an open subset of a Euclidean space, `P` *touches `w`
  from below at `y₀`* when `P(y₀) = w(y₀)` and `P ≤ w` on a neighbourhood of `y₀`; *from above*
  with the inequality reversed.
- **Graphs.** Surfaces in `E × ℝ` are compared with the graph `{(x, u x)}` of `u`; the last
  coordinate is written `x_{n+1}`.

## Layer 1: comparison in the viscosity sense

### 1.1 Viscosity harmonic functions

Let `A` be an open subset of a finite-dimensional real inner product space and `w : A → ℝ`
continuous. Prove (`harmonicOnNhd_of_viscosity`): if no quadratic polynomial `P` with `ΔP < 0`
touches `w` from above at a point of `A`, and none with `ΔP > 0` touches `w` from below, then
`w` is harmonic on `A`. Route: on a closed ball in `A` let `h` be the harmonic function with
boundary values `w` (the Poisson integral); if `w − h` has a positive maximum, then for small
`ε > 0` the function `w − h + ε‖x − x₀‖²`, `x₀` the centre, has an interior maximum at some `x₁`,
and the second-order Taylor polynomial of `h − ε‖x − x₀‖²` at `x₁`, increased by `ε'‖x − x₁‖²`
with `0 < ε' < ε` and by a constant, touches `w` from above at `x₁` with negative Laplacian; a
negative minimum of `w − h` is excluded in the same way. Prove the converse: a harmonic function
has the two properties.

Prove the interior estimate used in §3.3 and §3.4: there are `0 < η₁ < η₂ < 1` depending only on
the dimension `m` such that every harmonic `w` on the ball of radius `1/2` in `ℝᵐ` with `|w| ≤ 1`
and `w(0) = 0` satisfies `|w(y) − ⟪∇w(0), y⟫| < η₁/2` for `‖y‖ < 2η₂`.

*Needs:* PDE §3.1, §3.4; Mathlib `InnerProductSpace.HarmonicOnNhd`.

**Checks.**
- `w(y) = |y₁|` is not harmonic. It has the first property: where `y₁ ≠ 0` it is linear, and at
  a point with `y₁ = 0` no differentiable `P` touches it from above. It fails the second:
  `P = y₁²/2` touches it from below at `0` with `ΔP = 1 > 0`.
- For the interior estimate, `|D²w| ≤ C(m)` on the ball of radius `1/4` gives
  `|w(y) − ⟪∇w(0), y⟫| ≤ C(m)‖y‖²/2`, so `η₂` is chosen first and `η₁ = 8 C(m) η₂² < η₂` for `η₂`
  small.

### 1.2 Minimal boundaries in the viscosity sense

Let `F` be locally perimeter minimizing in an open `Ω ⊆ E`, `ξ` a unit vector, `x₀ ∈ ∂F ∩ Ω`, and
`ψ` a `C²` function on a neighbourhood of `π_ξ x₀` in `ξᗮ` with `ψ(π_ξ x₀) = ⟪x₀, ξ⟫`. Prove
(Caffarelli–Córdoba 1993; Savin survey, Lemma 5.4):

- if, for some neighbourhood `U` of `x₀`, the set `{x ∈ U | ⟪x, ξ⟫ < ψ(π_ξ x)}` is contained in
  `F₁`, then `div(∇ψ/√(1 + ‖∇ψ‖²))(π_ξ x₀) ≤ 0`;
- if `{x ∈ U | ⟪x, ξ⟫ > ψ(π_ξ x)}` is contained in `F₁`, then
  `div(∇ψ/√(1 + ‖∇ψ‖²))(π_ξ x₀) ≥ 0`;

and the same two statements with `F₀` in place of `F₁`. Route for the first: if the divergence
is positive at `π_ξ x₀`, it is positive near it; the graphs of `ψ + t − δ‖x' − π_ξ x₀‖²` for small
`t > 0` bound, together with `∂F`, a small region `D_t ⊆ F₀ ∪ ∂F` near `x₀`; the unit normal field
`X` of the family of translated graphs has positive divergence, and the divergence theorem on
`D_t` (GeometricMeasureTheory §6.1) gives `P(F ∪ D_t; U) < P(F; U)`, against minimality.

*Needs:* MinimalConesAndBernsteinProblem §1.1, §1.2; GeometricMeasureTheory §6.1.

**Checks.**
- The half-space `F = {x_n < 0}`: a subgraph `{x_n < ψ}` inside `F` touching at `0` has `ψ ≤ 0`,
  `ψ(0) = 0`, so `∇ψ(0) = 0` and `Δψ(0) ≤ 0`.
- The unit ball `B`, at its north pole with `ξ` the vertical direction: a subgraph inside
  `F₁ = B` touching at the pole has `ψ` below the hemisphere, so its divergence there is at most
  `−(n − 1)`, and the first statement holds. With `ψ` the hemisphere itself the supergraph is in
  `F₀` and the divergence is `−(n − 1) < 0`, against the second statement for `F₀`: the ball is not
  locally perimeter minimizing near the pole.

### 1.3 Radial comparison functions

Prove (Savin 2009, Lemma 5.3): there are universal constants `c̄₁ > 0` small and `C̄₁` large such
that for every large `l` there is a nondecreasing continuous `g_l : ℝ → ℝ` with `g_l(0) = 0`,
constant on `(−∞, −l/2]`, equal to `1` on `[s_l, ∞)` for some `s_l ∈ (0, l/2)`, and strictly
increasing on the interval where its values lie in `(−1 + e^{−c̄₁ l}, 1)`, with these properties.

- For every `y ∈ E`, the function `Ψ_{y,l}(x) = g_l(‖x − y‖ − l)` is a strict supersolution of
  `Δu = W'(u)` in the viscosity sense away from the sphere `{‖x − y‖ = l}`: no `C²` function `φ`
  with `Δφ(x₁) ≥ W'(φ(x₁))` touches `Ψ_{y,l}` from below at a point `x₁` with `‖x₁ − y‖ ≠ l` and
  `Ψ_{y,l}(x₁) < 1`.
- The inverse `H_l` of `g_l` on its interval of strict monotonicity is defined on
  `(−1 + e^{−c̄₁ l}, 1)` and satisfies `H₀(s) ≤ H_l(s) − (C̄₁/l) log(1 − |s|)` for
  `|s| < 1 − e^{−c̄₁ l/2}`.

Prove the reflected statement: with `g̃_l` the function of the first statement for the double-well
potential `t ↦ W(−t)`, the function `x ↦ −g̃_l(‖x − y‖ − l)` is a strict subsolution of
`Δu = W'(u)` away from the sphere, in the corresponding sense. Prove the comparison consequence
(Savin 2009, proof of Lemma 5.2): there is a universal `C₂` such that for `l` large, a minimizer
`u` in an open set containing the closed ball of radius `3l/2 + C₂` about `y`, with `u < 0` on
that ball, satisfies `u ≤ Ψ_{y,l}` on `B_{3l/2}(y)`. Route: by AllenCahnPhaseTransitions §4.1 there
are a universal `α ∈ (−1, 0)`, with `W'` increasing on `[−1, α]`, and `C₂` such that a point with
`u ≥ α` has a point with `u > 0` within `C₂`; so `u < α` on `B_{3l/2}(y)`; on `B_l(y)` the
maximum principle applies to `u` and the supersolution `Ψ_{y,l}`, which is `0 > α` on the sphere;
and `Ψ_{y,l} ≥ 0 > u` between the radii `l` and `3l/2`.

Route (Savin 2009, §4 and the proof of Lemma 5.3): a strictly increasing profile `g` is encoded
by `h(s) = g'(g⁻¹(s))²/2`, for which `g'' = h'(g)`, and `g⁻¹(s) − g⁻¹(0) = ∫_0^s dζ/√(2h(ζ))`; the
profile `g_l` is defined by (15) of that paper, a perturbation of `W` of size `l⁻¹` with a jump
of the derivative at `s = 0`, and the supersolution inequality for the radial function reads
`h' + (n − 1) √(2h)/r < W'` with `r ≥ l/2`.

*Needs:* AllenCahnPhaseTransitions §1.1, §1.2, §2.1, §4.1.

**Checks.**
- As `l → ∞` the perturbation vanishes and `H_l → H₀` locally uniformly on `(−1, 1)`, consistent
  with the second property: planes are the limits of large spheres, and `w₀(x_n)` is a solution.
- The exact solution `w₀(‖x − y‖ − l)` is not a supersolution outside the sphere: its Laplacian is
  `w₀'' + (n − 1) w₀'/r > W'(w₀)`. The correction of size `l⁻¹` in `g_l` absorbs the curvature
  term `(n − 1)/r`.

### 1.4 The limiting equation

Prove (Savin 2009, Lemma 5.2): for every `δ > 0` there is `σ(δ) > 0`, depending on `δ`, `n` and
`W`, such that the following holds. Let `u` be a minimizer in `Cyl_ξ(l, l)` with `u(0) = 0`, and
let `M₁` be a symmetric bilinear form on `ξᗮ` and `ζ ∈ ξᗮ` with `‖M₁‖ < δ⁻¹`, `‖ζ‖ < δ⁻¹`, such that
`u < 0` at the points of the cylinder below the surface

`Γ₁ = {x_n = (θ/l²) M₁(x', x')/2 + (θ/l) ⟪ζ, x'⟫}`.

If `θ/l ≤ σ(δ)` and `θ ≥ δ`, then `tr M₁ ≤ δ`.

Prove the equivalent form for the rescaled functions `u_ε(x) = u(x/ε)` (Savin 2009,
Proposition 5.1): for every `δ₀ > 0` there is `σ₀(δ₀) > 0` such that for a minimizer `u` in `E`
with `u(0) = 0`, a symmetric `M` on `ξᗮ` with `tr M > δ₀‖M‖` and `‖M‖ ≤ δ₀⁻¹`, and `ε ≤ σ₀(δ₀)`,
the set `{u_ε = 0} ∩ {x_n < M(x', x')/2} ∩ {‖x‖ < δ₀ (tr M)^{−1/2} ε^{1/2}}` is not empty.

Route for the first (Savin 2009, §5): if `tr M₁ > δ`, Lemma 5.4 of that paper builds from `Γ₁` a
function of the form `g(d_Γ)`, with `d_Γ` the signed distance to a surface `Γ` near `Γ₁` and `g` a
profile as in §1.3, that is a strict supersolution, lies above `u` on the boundary of a
neighbourhood of the origin by the comparison consequence of §1.3, and touches the graph of `u`
at an interior point, against the comparison of solutions.

*Needs:* §1.3; AllenCahnPhaseTransitions §2.1, §2.2.

**Checks.**
- `u = w₀(x_n)`: `u < 0` exactly below `{x_n = 0}`; a surface `Γ₁` with `u < 0` below it and
  through `0` has `M₁(x', x') θ/(2l²) + (θ/l)⟪ζ, x'⟫ ≤ 0`, so `ζ = 0` and `M₁ ≤ 0`, and
  `tr M₁ ≤ 0 ≤ δ`.
- The hypothesis `θ ≥ δ` is used: at scales below the width of the transition layer the zero set
  of a solution is an arbitrary smooth hypersurface to second order.
- The two forms correspond under `l = (δ₀/2)(tr M)^{−1/2} ε^{−1/2}`, `δ = θ = δ₀²/4`,
  `M₁ = M/tr M`, `ζ = 0`, for which `Γ₁ = {x_n = ε M(x', x')/2}` and `tr M₁ = 1 > δ`.

## Layer 2: the Harnack inequality

### 2.1 Sliding surfaces and the measure of contact points

Construct the family of rotation surfaces of Savin (2009, §7, (25) to (35)): for `R` large and a
centre `Y = (y, y_{n+1})` with `|y_{n+1}| ≤ 1/4`,

`S(Y, R) = {x_{n+1} = g_{y_{n+1}, R}(H₀(y_{n+1}) + ‖x − y‖ − R)}`,

with profiles `g_{s₀, R}` that are perturbations of `w₀` of size `R⁻¹` as in §1.3, chosen so that
`S(Y, R)` is a strict supersolution at its points with `|x_{n+1}| ≥ 1/2`, so that the graph of a
subsolution touched from above by `S(Y, R)` is touched at a point with `|x_{n+1}| < 1/2`, and the
centre `Y` is a
Lipschitz function of the contact point and of the normal to the graph there. Prove the measure
estimate (Savin 2009, Proposition 7.1): there is a universal `μ̄₀ > 0` such that, for a `C²`
function `u` with `Δu ≥ W'(u)` and `|u| ≤ 1`, a unit vector `ζ ∈ E`, and a closed set `A` of
centres in `ζᗮ × [−1/4, 1/4]` such that for each `Y ∈ A` the surface `S(Y + tζ, R)` lies above the
graph of `u` for `t` near `−∞` and first touches it at some `t`, the set `B` of projections of the
contact points to `ζᗮ × ℝ` satisfies

`μ̄₀ volume(A) ≤ volume(B)`,

with the `n`-dimensional Lebesgue measure on `ζᗮ × ℝ`. Route: the map from contact points to
centres is Lipschitz on the contact set with a universal constant, by the equation at the contact
point and the bound of `D²u` from below by the second fundamental form of `S`; apply the area
formula.

*Needs:* §1.3; AllenCahnPhaseTransitions §1.2, §2.1; GeometricMeasureTheory §2.3.

**Checks.**
- For `u = w₀(x_n)` and `ζ = ξ`, a surface `S(Y + tζ, R)` first touches the graph at the point
  above its centre, `B` is the projection of `A`, and the inequality holds with constant `1`.
- The estimate is for subsolutions and contact from above; for supersolutions the surfaces are
  reflected, as in §1.3.

### 2.2 Propagation of the contact set

Prove (Savin 2009, Lemma 9.2, Lemmas 8.1 to 8.3 and Lemma 9.1): there are universal constants
`C̄_*`, `μ̄ ∈ (0, 1)`, `c̄₃`, `c̄₄ > 0` such that for every `θ₀ > 0` there is `ε₀(θ₀) > 0` with the
following properties. Let `u` be a minimizer in `Cyl_ξ(32l, 32l)` with `u(0) = 0` and `u < 0` on
`{x_n < −θ}`, `θ ≥ θ₀` and `θ/l = ε ≤ ε₀(θ₀)`.

- *First contact.* The points `(x, u x)` of the graph with `‖x'‖ < l`, `|u x| < 1/2` and
  `x_n ≤ θ/4 + H₀(u x)` at which some `S(Y, R₀)`, `R₀ = l²/(32θ)`, touches the graph from above
  while lying above it over `Cyl_ξ(16l, 16l)`, project along `ξ` to a set of Lebesgue measure
  greater than `c̄₃ l^{n−1}` in `ξᗮ × ℝ`.
- *Propagation.* For every `k ≥ 1` with `C̄_*^k ε ≤ c̄₄`, the points `(x, u x)` with `‖x'‖ ≤ l`,
  `|u x| ≤ 1/2` and `x_n ≤ C̄_*^k θ + H₀(u x)` project along `ξ` to a set of measure greater than
  `(1 − (1 − μ̄)^k)` times the measure of `{‖x'‖ ≤ l} × [−1/2, 1/2]`.

Route: the first statement slides the functions `Ψ_{y, l}` of §1.3 from below and then the
surfaces `S(Y, R₀)` along `ξ`, with §2.1; the second iterates a small-scale extension of the
contact set (Lemma 8.1), a large-scale extension obtained by sliding surfaces of smaller radius
from the contact points already found (Lemma 8.2), and a covering lemma of Calderón–Zygmund type
on the strip `{‖x'‖ ≤ l} × [−1/2, 1/2]` (Lemma 8.3).

*Needs:* §1.3, §2.1; AllenCahnPhaseTransitions §2.1, §4.1.

**Checks.**
- `u = w₀(x_n)`: every point of the graph satisfies `x_n = H₀(u x)`, so the set of the second
  statement projects onto the whole strip. The first does not: the `s`-level set of `S(Y, R)` is a
  sphere about `y` of radius at most `R + H₀(s) − H₀(y_{n+1})`, with equality only at
  `s = y_{n+1}` (Savin 2009, (29) and (34)), so a surface `S(Y, R₀)` above the graph touches it
  only at the level `y_{n+1}`, and the first set projects onto `{‖x'‖ < l} × [−1/4, 1/4]`, half of
  the strip.
- The measure in the second statement tends to the full measure as `k` grows, at the price of
  the height `C̄_*^k θ`, which must stay below `c̄₄ l`: the propagation uses `θ/l` small.

### 2.3 The Harnack inequality for flat level sets

Prove Savin's Harnack inequality (`zeroSet_subset_of_flat`; Savin 2009, Theorem 2.2): there is a
universal `η₀ ∈ (0, 1)` such that for every `θ₀ > 0` there is `ε₀(θ₀) > 0`, depending on `n`, `W`
and `θ₀`, with the following property. Let `ξ` be a unit vector and `u` a minimizer in
`Cyl_ξ(l, l)` with `u(0) = 0` and `{u = 0} ∩ Cyl_ξ(l, l) ⊆ {|x_n| < θ}`. If `θ/l ≤ ε₀(θ₀)` and
`θ ≥ θ₀`, then

`{u = 0} ∩ {‖x'‖ < η₀ l} ∩ Cyl_ξ(l, l) ⊆ {|x_n| < (1 − η₀) θ}`.

Route (Savin 2009, §10): after replacing `u` by `−u` and `W` by `t ↦ W(−t)` if necessary, `u < 0`
below the slab and `u > 0` above it: the sign is constant on each side, and equal signs would
leave one of the sets `{u > 1/2}`, `{u < −1/2}` inside the slab, whose measure in a ball of radius
`l` is of order `θ l^{n−1}`, against AllenCahnPhaseTransitions §4.1. If the zero set came
within `η₀ θ` of the bottom of the slab at a point with `‖x'‖` small, §2.2 applied from below
would give that the points of the graph with `x_n ≤ −θ/2 + H₀(u x)` project to all but a small
fraction of the strip, while the first statement of §2.2 applied from above, using `u(0) = 0`,
gives a set of definite measure of points with `x_n ≥ −θ/4 + H₀(u x)`. The two sets of graph
points are disjoint, while, once the number `k` of propagation steps of §2.2 is a large universal
constant, their projections along `ξ` overlap in a set of measure at least `c l^{n−1}`, `c`
universal, at levels `|s| ≤ 1/2`: over each point `(x', s)` of the overlap the graph passes at
least twice. Since `‖∇u‖²/2 + W(u) ≥ √(2W(u)) |∂_ξ u|`, the area formula for `x ↦ (x', u x)`
(GeometricMeasureTheory §2.3) bounds `J(u; Cyl_ξ(r, r))`, `r` a fixed fraction of `l`, below by the
integral over `{‖x'‖ < r} × (−1, 1)` of `√(2W(s))` times the number of points of the graph over
`(x', s)`. The comparison functions of §1.3 and their reflections, slid as in the route of §2.2,
give `u < −1 + c₂` near the bottom of the cylinder and `u > 1 − c₂` near its top, so that number is
at least one for `|s| ≤ 1 − c₂`, and `J(u; Cyl_ξ(r, r)) ≥ (c_W ω_{n−1} + c₃) r^{n−1}` with universal
`c₂, c₃ > 0`, `ω_{n−1}` the volume of the unit ball of `ξᗮ`. For counterexamples `u_k` with
`θ_k ≥ θ₀` and `θ_k/l_k → 0`, the rescalings `u_k(r_k ·)` converge in `L¹_loc` to `χ_F − χ_{Fᶜ}`
with `F = {x_n > 0}`, since their zero sets lie in slabs of width `θ_k/r_k → 0`, and
`J_{1/r_k}(u_k(r_k ·); Cyl_ξ(1, 1)) = r_k^{1−n} J(u_k; Cyl_ξ(r_k, r_k))` tends to
`c_W P(F; Cyl_ξ(1, 1)) = c_W ω_{n−1}` (AllenCahnPhaseTransitions §3.4), against the lower bound.

*Needs:* §1.3, §2.2; AllenCahnPhaseTransitions §3.4, §4.1, §4.2; GeometricMeasureTheory §2.3.

**Checks.**
- `u = w₀(x_n)`: the zero set is `{x_n = 0}`, inside every slab.
- The condition `θ ≥ θ₀` cannot be dropped with `ε₀` independent of `θ₀`: at heights comparable
  to the width of the layer the level sets of a minimizer are not controlled by a geometric
  equation, and `ε₀(θ₀) → 0` as `θ₀ → 0`.
- A tilted solution `u = w₀(⟪a, x⟫)` with `⟪a, ξ⟫` close to `1` has zero set `aᗮ`, which leaves the
  slab `{|x_n| < θ}` at distance about `θ/‖π_ξ a‖` from the axis: the hypothesis forces
  a slope at most `θ/l`; at the extreme slope the zero set over `{‖x'‖ < η₀ l}` reaches heights up
  to `η₀ θ`, so the theorem can hold only with `η₀ ≤ 1/2`.

### 2.4 The Harnack inequality for minimal boundaries

Prove (Savin survey, Theorem 5.3 and its proof in §6; Caffarelli–Córdoba 1993): there are
`ε₀ > 0` and `η₀ ∈ (0, 1)` depending only on `n` such that, for a unit vector `ξ` and `F` locally
perimeter minimizing in the unit ball `B_1(0)` with `0 ∈ ∂F`, `∂F ∩ B_1(0) ⊆ {|x_n| ≤ ε}` and
`ε ≤ ε₀`,

`∂F ∩ B_{1/10}(0) ⊆ {|x_n| ≤ (1 − η₀) ε}`.

Route (Savin survey, proof of Theorem 5.3): by the density estimates of
MinimalConesAndBernsteinProblem §1.2 at `0`, `F` and its complement cannot both lie, up to null
sets, outside the slab on one side, nor can either lie inside the slab; so, replacing `F` by its
complement and `ξ` by `−ξ` if necessary, `F` contains `{x_n < −ε}` and is contained in
`{x_n ≤ ε}` in the ball, up to null sets, and it suffices to show
`∂F ∩ B_{1/10}(0) ⊆ {x_n ≥ −(1 − η₀)ε}`. If a point `z` of `∂F ∩ B_{1/10}(0)` has
`z_n < −(1 − η₀)ε`, sliding paraboloids `x_n = −(a/2)‖x' − y'‖² + const` of small opening from
below, with the viscosity property of §1.2 at the contact points and the measure estimate of
Krylov–Safonov type for contact sets (Savin survey, Proposition 6.1, proved from the estimate of
Aleksandrov–Bakelman–Pucci type of Lemmas 6.2 and 6.3 and the covering lemma 6.4), gives contact
points below `{x_n = −ε/2}` whose projections to `ξᗮ` cover all but a fraction `μ` of the disc of
radius `3/10` about `z'`; sliding paraboloids of opening `10³ε` and centres `‖y'‖ ≤ 10⁻²` from
above, which touch `∂F` in `{‖x'‖ < 1/10, x_n ≥ −ε/2}` because `0 ∈ ∂F`, gives a second set of
contact points whose projection has measure at least `c₀(n)`. For `μ` small the two projections
overlap in measure `c₀/2`, so
`P(F; B_{1/2}(0)) ≥ Hⁿ⁻¹(disc of radius 1/2) + c₀/3`, while comparison with `{x_n ≤ −ε}` gives
`P(F; B_{1/2}(0)) ≤ Hⁿ⁻¹(disc of radius 1/2) + Cε`, which is impossible for small `ε`.

*Needs:* §1.2; MinimalConesAndBernsteinProblem §1.1, §1.2; GeometricMeasureTheory §2.3.

**Checks.**
- A half-space `{x_n < 0}`: the boundary is `{x_n = 0}`, inside every slab. Without the hypothesis
  `0 ∈ ∂F` the conclusion fails: `{x_n < ε}` has boundary in `{|x_n| ≤ ε}` and not in
  `{|x_n| ≤ (1 − η₀)ε}`.
- The Simons region of `ℝ⁸` is not contained in a slab `{|x_n| ≤ ε}` in `B_1(0)` for small
  `ε`, for any `ξ`: its boundary contains lines through `0` in a spanning set of directions. The
  theorem says nothing at its vertex.

## Layer 3: improvement of flatness

### 3.1 Compactness of rescaled zero sets

Prove (Savin 2009, §6, Claim 1): let `u_k` be minimizers in `Cyl_ξ(l_k, l_k)` with `u_k(0) = 0`
and `{u_k = 0} ∩ Cyl_ξ(l_k, l_k) ⊆ {|x_n| < θ_k}`, where `θ_k ≥ θ₀ > 0` and `θ_k/l_k → 0`. Let
`A_k = {(x'/l_k, x_n/θ_k) | u_k(x) = 0}`. Then a subsequence of `A_k` converges, in the Hausdorff
distance on `{‖y'‖ ≤ 1/2}`, to the graph `{(y', w(y'))}` of a Hölder continuous function
`w : {‖y'‖ ≤ 1/2} → [−1, 1]` with `w(0) = 0`. Route: §2.3 applied in the cylinders
`{‖x' − l_k y₀'‖ < l_k/2} × {|x_n − θ_k y_k| < 2θ_k}` and iterated `m` times, which is possible for
all large `k` since `θ_k/l_k → 0`, gives
`A_k ∩ {‖y' − y₀'‖ ≤ η₀^m/2} ⊆ {|y_n − y_k| ≤ 2(1 − η₀)^m}`, a Hölder modulus up to an error
tending to `0`, and the Arzelà–Ascoli theorem applies to the upper and lower envelopes.

*Needs:* §2.3; Mathlib's Arzelà–Ascoli theorem.

**Checks.**
- `u_k = w₀(⟪a_k, x⟫)` with `π_ξ a_k = (θ_k/l_k) b`, `‖b‖ ≤ 1/2`: `A_k` is the graph of a linear
  function with slope tending to `−b`, and `w(y') = −⟪b, y'⟫`.
- The Hölder exponent is `log(1 − η₀)/log η₀`, universal.

### 3.2 The limit is harmonic

Prove (Savin 2009, §6, Claim 2): the function `w` of §3.1 is harmonic on `{‖y'‖ < 1/2}`. Route:
by §1.1 it suffices to exclude a quadratic polynomial `P` with `ΔP > 0` touching `w` from below,
and the symmetric case; such a `P`, after subtracting a small multiple of `‖y'‖²` and a constant,
touches `A_k` from below for large `k` at a nearby point, which after rescaling and a translation
is a surface `Γ₁` as in §1.4 with `tr M₁` bounded below, below which `u_k < 0`; this contradicts
§1.4 because `θ_k ≥ θ₀` and `θ_k/l_k → 0`.

*Needs:* §1.1, §1.4, §3.1.

**Checks.**
- In the example of §3.1 the limit is linear, hence harmonic.
- The vertical scaling by `θ_k` and the horizontal one by `l_k` turn the mean curvature operator
  into the Laplacian because `θ_k/l_k → 0`: the slope of the rescaled surface tends to `0`.

### 3.3 Improvement of flatness

Prove Savin's theorem (`exists_flatter_cylinder`; Savin 2009, Theorem 2.1): there are constants
`0 < η₁ < η₂ < 1` depending only on `n` such that for every `θ₀ > 0` there is `ε₁(θ₀) > 0`,
depending on `n`, `W` and `θ₀`, with the following property. Let `ν` be a unit vector and `u` a
minimizer in `Cyl_ν(l, l)` with `u(0) = 0` and `{u = 0} ∩ Cyl_ν(l, l) ⊆ {|⟪x, ν⟫| < θ}`. If
`θ/l ≤ ε₁(θ₀)` and `θ ≥ θ₀`, then there is a unit vector `ξ` with

`{u = 0} ∩ Cyl_ξ(η₂ l, η₂ l) ⊆ {|⟪x, ξ⟫| < η₁ θ}`.

Route: by contradiction and §3.1, §3.2; the limit `w` is harmonic with `|w| ≤ 1` and `w(0) = 0`,
so `|w − ⟪b, y'⟫| < η₁/2` on `{‖y'‖ < 2η₂}` with `b = ∇w(0)` (§1.1); for large `k` the zero set of
`u_k` in `{‖x'‖ < 3η₂ l_k/2}` lies within `3η₁θ_k/4` of the hyperplane
`{x_n = (θ_k/l_k)⟪b, x'⟫}`, whose unit normal is the vector `ξ`.

*Needs:* §1.1, §3.1, §3.2.

**Checks.**
- The ratio of height to radius improves from `θ/l` to `(η₁/η₂) θ/l`, with `η₁/η₂ < 1`.
- `u = w₀(⟪a, x⟫)`: the conclusion holds with `ξ = a` and any `η₁ > 0`.
- The theorem can be iterated only while the height `η₁^j θ` stays above `θ₀`; this is the form
  used in §4.2.

### 3.4 Flat minimal boundaries

Prove (Savin survey, Theorem 5.2 and its proof from Theorem 5.3; Caffarelli–Córdoba 1993): there
are `ε₁ > 0` and `r₀ ∈ (0, 1)` depending only on `n` such that for a unit vector `ν` and `F`
locally perimeter minimizing in `B_1(0)` with `0 ∈ ∂F` and `∂F ∩ B_1(0) ⊆ {|⟪x, ν⟫| ≤ ε}`,
`ε ≤ ε₁`, there is a unit vector `ν₁` with `∂F ∩ B_{r₀}(0) ⊆ {|⟪x, ν₁⟫| ≤ r₀ ε/2}`. Route
(Savin survey, §5, "Theorem 5.3 implies Theorem 5.2"): by contradiction with `ε_k → 0`; §2.4
applied at every point of `∂F_k ∩ B_{1/2}(0)` and iterated as long as its hypothesis holds gives,
for the sets `A_k = {(x', x_n/ε_k) | x ∈ ∂F_k ∩ B_1(0)}`, a Hölder modulus valid at horizontal
distances above a threshold tending to `0` with `ε_k`, so a subsequence converges in the
Hausdorff distance to the graph of a Hölder continuous `w` on `{‖x'‖ ≤ 1/2}` with `|w| ≤ 1` and
`w(0) = 0` (Mathlib's Arzelà–Ascoli theorem); `w` is harmonic by §1.1, because a quadratic
polynomial `P` touching `w` from below gives graphs of `ε_k P + c` touching `∂F_k`, where §1.2
gives `ε_k ΔP + O(ε_k³) ≤ 0`; and the interior estimate of §1.1 gives the flatter slab about the
hyperplane `{x_n = ε_k ⟪∇w(0), x'⟫}` for large `k`.

Prove the consequence (Savin survey, discussion after Theorem 5.2): there are `ε₂ > 0`,
`α ∈ (0, 1)` and `C` depending only on `n` such that under the same hypotheses with `ε ≤ ε₂`,
`∂F ∩ B_{1/2}(0)` is the graph over `νᗮ` of a `C^{1,α}` function `ψ` with `‖∇ψ‖ ≤ C ε` and
`[∇ψ]_α ≤ C ε`. Route: apply the first statement inductively at every point of `∂F ∩ B_{1/2}(0)`,
rescaled to the balls of radius `r₀^k`; the unit vectors satisfy `‖ν_{k+1} − ν_k‖ ≤ C ε 2^{−k}`,
converge to the normal at the point with rate `C ε 2^{−k}`, and `∂F ∩ B_{r₀^k}` lies in a slab of
half-width `C ε r₀^{k(1+α)}` about the tangent hyperplane, `r₀^α = 1/2`.

This is the conclusion of the acceptance theorem of GeometricCurrents G6.3 for boundaries of
sets, under a hypothesis of flatness in the Hausdorff sense in place of small excess; the two
proofs are independent, and MinimalConesAndBernsteinProblem §2.2 uses G6.3.

*Needs:* §1.1, §1.2, §2.4; MinimalConesAndBernsteinProblem §1.2; Mathlib's Arzelà–Ascoli theorem.

**Checks.**
- A half-space through `0` with normal `ν'` close to `ν`: the first statement holds with `ν₁ = ν'`,
  and `ψ` is linear with slope of order `‖ν' − ν‖ ≤ ε`.
- The Simons region of `ℝ⁸` at its vertex is not flat in any direction, and the theorem does not
  apply; at every other boundary point it applies at small scales, the boundary being smooth
  there.
- The hypothesis `0 ∈ ∂F` excludes a trivial `F`, for which the conclusion about a graph would
  fail.

## Layer 4: one-dimensional symmetry

### 4.1 Symmetry of solutions with uniform limits

Prove (Berestycki–Hamel–Monneau 2000; Barlow–Bass–Gui 2000; Farina 1999; stated in this form,
with these attributions, in Alberti–Ambrosio–Cabré 2001, §1): for every `n ≥ 1`, let `u` be an
entire solution of `Δu = W'(u)` with `|u| ≤ 1` and `a` a unit vector such that `u(x) → 1` as
`⟪x, a⟫ → +∞` and `u(x) → −1` as `⟪x, a⟫ → −∞`, uniformly in `π_a x`. Then there is `c` with
`u x = w₀(⟪a, x⟫ − c)` for all `x`. Route, by the sliding method of Berestycki–Hamel–Monneau,
as reproduced for fully nonlinear operators in Birindelli–Demengel 2010, proof of Theorem 4.1
(Claims 1 and 2): write `u^{t,b}(x) = u(x + t b)`.

1. Fix `δ` with `W'` increasing on `[−1, −1 + δ]` and on `[1 − δ, 1]` (AllenCahnPhaseTransitions
   §1.1), and `A` with `u ≥ 1 − δ` on `{⟪x, a⟫ ≥ A}` and `u ≤ −1 + δ` on `{⟪x, a⟫ ≤ −A}`. Let `b`
   be a unit vector with `⟪a, b⟫ > 0` and `t > 0`. At a point `x` with `u(x) > u^{t,b}(x)` and
   `⟪x, a⟫ ≥ A`, both values lie in `[1 − δ, 1]`; at one with `⟪x, a⟫ ≤ −A`, both lie in
   `[−1, −1 + δ]`. So on either side of the slab `{|⟪x, a⟫| < A}`, `u − u^{t,b}` satisfies
   `Δ(u − u^{t,b}) ≥ 0` where it is positive, and a positive supremum of `u − u^{t,b}` over the
   side, with `u ≤ u^{t,b}` on its boundary hyperplane, is impossible: it is not approached as
   `|⟪x, a⟫| → ∞`, by the uniform limits, so it is attained at an interior point by a limit of
   translates in directions orthogonal to `a` (AllenCahnPhaseTransitions §2.1), which keeps the
   uniform limits, and the strong maximum principle makes the difference constant on the
   component of the set where it is positive within the side, against its boundary values and
   the uniform limits. If `t ⟪a, b⟫ ≥ 2A`, the same holds with the slab replaced by the
   hyperplane `{⟪x, a⟫ = −A}`, since `u^{t,b} ≥ 1 − δ` on `{⟪x, a⟫ ≥ −A}`; so `u^{t,b} ≥ u` on
   `E` for all large `t`.
2. The infimum `t_*` of the `t > 0` such that `u^{s,b} ≥ u` for all `s ≥ t` is `0`. Otherwise
   `u^{t_*,b} ≥ u` by continuity, and either `inf (u^{t_*,b} − u) > 0` on the slab
   `{|⟪x, a⟫| ≤ A}`, so `u^{t,b} > u` on the slab for `t` slightly below `t_*` by the gradient
   bound (AllenCahnPhaseTransitions §2.1), and on its two sides by the comparison of step 1,
   against the choice of `t_*`; or the infimum is `0`, approached at points `x_k` of the slab, and
   the limit `u_∞` of the translates `u(· + x_k)` satisfies `u_∞^{t_*,b} ≥ u_∞` with equality at
   `0`, hence everywhere (comparison of solutions, AllenCahnPhaseTransitions §2.1), so `u_∞` is
   periodic in the direction `b`, against `u_∞ ≥ 1 − δ` on `{⟪x, a⟫ ≥ 2A}` and `u_∞ ≤ −1 + δ` on
   `{⟪x, a⟫ ≤ −2A}`.
3. So `∂_b u ≥ 0` for every `b` with `⟪a, b⟫ > 0`, by continuity for every `b` with
   `⟪a, b⟫ ≥ 0`, and `∂_b u = 0` for `b` orthogonal to `a`. Then `u = g(⟪a, x⟫)` with
   `g'' = W'(g)` and limits `±1`, and AllenCahnPhaseTransitions §1.2 identifies `g`.

*Needs:* AllenCahnPhaseTransitions §1.1, §1.2, §2.1; PDE §3.2.

**Checks.**
- `u = w₀(⟪a, x⟫ − c)` has the uniform limits.
- Uniformity is used: for `n = 9` there are solutions of `Δu = u³ − u` with `|u| < 1` that are
  monotone in `x₉` and not one-dimensional (del Pino–Kowalczyk–Wei 2011); by this theorem their
  limits as `x₉ → ±∞`, if they are `±1`, are not uniform.
- For `W₀` the conclusion is `tanh((⟪a, x⟫ − c)/√2)`.

### 4.2 Asymptotically flat zero sets

Prove (Savin 2009, Lemma 3.3; Savin survey, Corollary 7.2): let `u` be an entire minimizer with
`u(0) = 0`, and suppose there are `θ_k > 0`, `l_k → ∞` and unit vectors `ξ_k` with
`θ_k/l_k → 0` and

`{u = 0} ∩ Cyl_{ξ_k}(l_k, l_k) ⊆ {|⟪x, ξ_k⟫| < θ_k}` for all `k`.

Then `{u = 0}` is a hyperplane through `0`. Route: fix `θ₀ > 0` and `ε ≤ ε₁(θ₀)`; for `k` with
`θ_k/l_k ≤ ε`, apply §3.3 repeatedly while the height is at least `θ₀`; this gives a unit vector
`ξ`, a height `θ' ∈ [η₁θ₀, θ₀]` and a radius `l' ≥ ε⁻¹ η₁ θ₀` with
`{u = 0} ∩ Cyl_ξ(l', l') ⊆ {|⟪x, ξ⟫| ≤ θ'}`; letting `ε → 0`, a limit direction `ξ` has
`{u = 0} ⊆ {|⟪x, ξ⟫| ≤ θ₀}`; and `θ₀` is arbitrary, the directions for different `θ₀` coinciding
because two slabs of finite width containing the same nonempty set that separates the space are
parallel. The zero set is then contained in `ξᗮ`, and equals it because `u` has opposite signs on
the two sides (AllenCahnPhaseTransitions §4.2).

*Needs:* §3.3; AllenCahnPhaseTransitions §4.2.

**Checks.**
- `u = w₀(⟪a, x⟫)`: the hypothesis holds with `ξ_k = a` and any `θ_k`.
- The hypothesis is about a sequence of scales only, and the directions `ξ_k` may vary with `k`.

### 4.3 Minimizers with a flat blow-down

Prove (`eq_heteroclinic_of_blowDown_halfSpace`): let `u` be an entire minimizer that is not
constant. If some blow-down set of `u` (AllenCahnPhaseTransitions §3.4) is a half-space, then
there are a unit vector `a` and a real `c` with `u x = w₀(⟪a, x⟫ − c)` for all `x`. Route, the
chain of Savin 2009, proofs of Theorems 2.3 and 2.4 (Savin survey, §4.3 and §10):

1. Translate so that `u(0) = 0` (AllenCahnPhaseTransitions §4.2); this does not change the
   blow-down sets. Let `u(R_k ·) → χ_F − χ_{Fᶜ}` in `L¹_loc` with `F` a half-space with unit
   normal `ν`; its boundary passes through `0` (AllenCahnPhaseTransitions §4.2).
2. The zero sets `R_k⁻¹ {u = 0}` converge to `νᗮ` uniformly on compact sets (the Claim in the
   proof of Theorem 2.3 of Savin 2009: AllenCahnPhaseTransitions §4.2, from the density estimate
   AllenCahnPhaseTransitions §4.1), so `{u = 0} ∩ Cyl_ν(R_k, R_k) ⊆ {|⟪x, ν⟫| < δ_k R_k}` with
   `δ_k → 0`.
3. By §4.2 (Savin 2009, Lemma 3.3), `{u = 0}` is a hyperplane `aᗮ`.
4. Savin's theorems conclude here that the level sets are hyperplanes. The passage to the form of
   `u` goes through uniform limits: by AllenCahnPhaseTransitions §4.2 (flat zero sets give uniform
   limits), after replacing `a` by `−a`, `u(x) → ±1` as `⟪x, a⟫ → ±∞` uniformly in `π_a x`, and
   §4.1 gives `u x = w₀(⟪a, x⟫ − c)`.

Conversely every `w₀(⟪a, x⟫ − c)` is an entire minimizer whose only blow-down set is the
half-space `{⟪x, a⟫ > 0}` (AllenCahnPhaseTransitions §5.4).

*Needs:* §4.1, §4.2; AllenCahnPhaseTransitions §3.4, §4.2, §5.4.

**Checks.**
- The constants `±1` are entire minimizers with trivial blow-down sets; they are excluded by
  hypothesis.
- In `ℝ⁸` the Simons region is locally perimeter minimizing and is not a half-space; a minimizer
  with that blow-down set is outside the hypothesis, and the theorem says nothing about it.

### 4.4 Minimizers in dimension at most seven

Prove (`eq_heteroclinic_of_isLocalMinimizer_of_finrank_le_seven`; Savin 2009, Theorem 2.3; Savin
survey, Theorem 10.1): for `1 ≤ n ≤ 7`, every entire minimizer is identically `1`, identically
`−1`, or `x ↦ w₀(⟪a, x⟫ − c)` for a unit vector `a` and a real `c`. Route for `n ≥ 2`: a
blow-down set of a nonconstant minimizer is locally perimeter minimizing in `E` and not trivial
(AllenCahnPhaseTransitions §3.4, §4.2), hence a half-space by
MinimalConesAndBernsteinProblem §2.5, and §4.3 applies. For `n = 1`: a minimizer other than `±1` takes
every value in `(−1, 1)` (AllenCahnPhaseTransitions §4.1); at a critical point `t₀` it would be
constant or have a strict local extremum with value `m ∈ (−1, 1)`, and by the first integral it
could not cross the level `m`; so it is strictly monotone with limits `±1`, and
AllenCahnPhaseTransitions §1.2 applies to it or to its reflection.

*Needs:* §4.3; AllenCahnPhaseTransitions §1.2, §3.4, §4.1, §4.2;
MinimalConesAndBernsteinProblem §2.5.

**Checks.**
- For `W₀` in dimension one, the periodic solutions are not minimizers: they do not take values
  near `±1`.
- The dimension bound enters only through MinimalConesAndBernsteinProblem §2.5, which fails in
  dimension eight for the Simons region.

### 4.5 Monotone solutions with limits in dimension at most eight

Prove (`eq_heteroclinic_of_monotone_of_finrank_le_eight`; Savin 2009, Theorem 2.4 (a); Savin
survey, Theorem 10.2): for `1 ≤ n ≤ 8`, let `e` be a unit vector and `u` an entire solution of
`Δu = W'(u)` with `|u| ≤ 1`, `∂_e u > 0`, and `u(x + te) → ±1` as `t → ±∞` for every `x`. Then there
are a unit vector `a` with `⟪a, e⟫ > 0` and a real `c` with `u x = w₀(⟪a, x⟫ − c)` for all `x`.
Route, following Savin 2009, proof of Theorem 2.4:

1. *Minimality.* `u` is an entire minimizer: this is the statement on limits `±1` of
   AllenCahnPhaseTransitions §5.4 (Savin 2009, first paragraph of the proof of Theorem 2.4;
   Savin survey, Lemma 10.3). It is not constant, since `∂_e u > 0`.
2. *A monotone blow-down set.* For `n ≥ 2`, let `F` be a blow-down set, with
   `u(R_k ·) → χ_F − χ_{Fᶜ}` in `L¹_loc` (AllenCahnPhaseTransitions §3.4). Since each `u(R_k ·)` is
   increasing in the direction `e`, so is `χ_F − χ_{Fᶜ}`, that is, `F + te ⊆ F` up to a null set for
   `t > 0`: `F` is monotone in the direction `e` in the sense of
   MinimalConesAndBernsteinProblem §4.1, and its complement is the subgraph of a function on
   `eᗮ` in the direction `e`, which is Savin's formulation. `F` is locally perimeter minimizing and
   not trivial (AllenCahnPhaseTransitions §4.2).
3. *The blow-down set is a half-space.* By MinimalConesAndBernsteinProblem §4.3, where `n ≤ 8`
   enters, `F` is a half-space (Savin cites Giusti, Chapters 16 and 17, for this step).
4. *Conclusion.* §4.3, which is Savin's Lemma 3.3 followed by §4.1, gives the form of `u`, and
   `∂_e u = w₀'(⟪a, x⟫ − c) ⟪a, e⟫ > 0` gives `⟪a, e⟫ > 0`.

For `n = 1` the statement is AllenCahnPhaseTransitions §1.2.

*Needs:* §4.3; AllenCahnPhaseTransitions §1.2, §3.4, §4.2, §5.4;
MinimalConesAndBernsteinProblem §4.1, §4.3.

**Checks.**
- `n = 9`: MinimalConesAndBernsteinProblem §4.3 fails, the subgraph of the
  Bombieri–De Giorgi–Giusti function being a monotone entire minimizer that is not a half-space,
  and for `W₀` there are bounded solutions monotone in `x₉` that are not one-dimensional
  (del Pino–Kowalczyk–Wei 2011).
- For `n ≤ 7` step 3 can use MinimalConesAndBernsteinProblem §2.5 instead, and monotonicity is
  used only in step 1; for `n = 8` the monotonicity of `F` is used, the Simons region being a
  minimizer that is not monotone in any direction.
- For `n ≤ 3` and `W₀` the hypothesis on the limits is not needed
  (AllenCahnPhaseTransitions §5.6).

### 4.6 The model equation

Prove (`eq_tanh_of_monotone_of_tendsto_of_le_eight`): for `1 ≤ n ≤ 8`, let
`u : EuclideanSpace ℝ (Fin n) → ℝ` be of class `C²` (`ContDiff ℝ 2 u`) with

- `Δ u x = u x ^ 3 − u x` for all `x`, with Mathlib's Laplacian;
- `|u x| ≤ 1` for all `x`;
- `0 < fderiv ℝ u x e` for all `x`, for a vector `e`;
- for every `x`, `u (x + t • e) → 1` as `t → +∞` and `u (x + t • e) → −1` as `t → −∞`.

Then there are `a : EuclideanSpace ℝ (Fin n)` with `‖a‖ = 1` and `0 < ⟪a, e⟫`, and `c : ℝ`, such
that

`u x = Real.tanh ((⟪a, x⟫ − c)/√2)` for all `x`.

With `e` the last vector of the standard basis this is the statement for a solution with
`∂u/∂x_n > 0` and `lim_{x_n → ±∞} u(x', x_n) = ±1`. It is §4.5 for `W₀`, a double-well potential
with `w₀(t) = tanh(t/√2)` (AllenCahnPhaseTransitions §1.1, §1.2), after normalizing `e`.

*Needs:* §4.5; AllenCahnPhaseTransitions §1.1, §1.2.

**Checks.**
- `u = tanh((⟪a, x⟫ − c)/√2)` satisfies the hypotheses for every `e` with `⟪a, e⟫ > 0`:
  `Δu = g''(⟪a, x⟫ − c)` with `g = tanh(·/√2)` and `g'' = g³ − g`.
- The vector `e` is not assumed to be a unit vector; the hypotheses are invariant under positive
  rescaling of `e`, and `e = 0` is excluded by the strict inequality.
- The conclusion determines `a` and `c` uniquely.

## Scope and ownership

This roadmap owns: the characterization of harmonic functions by touching polynomials; the
viscosity mean-curvature property of locally perimeter-minimizing sets; the radial comparison
functions for the Allen–Cahn equation and the limiting equation of flat level sets; the sliding
surfaces and the measure estimate for contact points; the Harnack inequality and the improvement
of flatness for level sets of minimizers, and their analogues for boundaries of locally
perimeter-minimizing sets with the resulting `C^{1,α}` regularity of flat boundaries; the symmetry
of entire solutions with uniform limits; the theorem that minimizers with asymptotically flat
zero sets are one-dimensional; the classification of entire minimizers in dimension at most
seven; and the one-dimensional symmetry of monotone solutions with limits in dimension at most
eight.

Owned elsewhere:

- AllenCahnPhaseTransitions owns the potential, the heteroclinic solution, local minimizers,
  stability, Modica's inequality, the convergence to perimeter minimizers, the density estimates,
  and the symmetry theorems in dimensions two and three.
- MinimalConesAndBernsteinProblem owns locally perimeter-minimizing sets, minimizing cones, and
  the theorems on entire and monotone entire minimizers used in §4.4 and §4.5.
- GeometricCurrents owns the regularity theory by excess decay (G6.3) and Simons' theorem.
- PDE owns harmonic functions, the Poisson integral and maximum principles; viscosity solutions
  are outside it. This roadmap proves the touching statements it uses: for the Laplacian (§1.1),
  for the mean curvature operator (§1.2 and the measure estimate in the route of §2.4) and for
  `Δu = W'(u)` (§1.3 and §1.4).

Outside this roadmap: solutions that are monotone with limits and whose zero set has at most
linear growth at infinity in arbitrary dimension (Savin 2009, Theorem 2.4 (b)), which needs the
theory of generalized solutions of the minimal surface equation; stable solutions in dimension
at least four; the fractional and the quasilinear analogues; and the construction of
counterexamples in dimension nine.

## Exact supplier contracts

### From Mathlib

- `InnerProductSpace.HarmonicOnNhd`, `Laplacian.laplacian`, `ContDiff`, `fderiv`, `Real.tanh`.
- The Arzelà–Ascoli theorem (`BoundedContinuousFunction.arzela_ascoli`), the Hausdorff distance
  (`Metric.hausdorffDist`).

### From TauCetiRoadmap.AllenCahnPhaseTransitions

- §1.1: `IsDoubleWell`, monotonicity of `W'` near `±1`, the model potential. §1.2: `w₀`, the
  classification of solutions with limits `±1`, `w₀ = tanh(·/√2)` for the model potential.
- §2.1: regularity, compactness under translation, comparison of solutions. §2.2: local
  minimizers (`IsLocalMinimizer`).
- §3.4: convergence of local minimizers and of their energies, and blow-down sets.
- §4.1: the density estimates. §4.2: uniform convergence of level sets, values of entire
  minimizers, uniform limits when the zero set lies in a slab.
- §5.4: monotone solutions with limits `±1` are local minimizers. §5.6: the case `n ≤ 3`, with which
  §4.6 agrees.
- `Suggested.lean` imports no other roadmap's module, so it restates `IsDoubleWell` and
  `IsLocalMinimizer` with the definitions of AllenCahnPhaseTransitions' own `Suggested.lean`.

### From TauCetiRoadmap.MinimalConesAndBernsteinProblem

- §1.1: `IsLocalPerimeterMinimizer`. §1.2: density estimates and the sets `F₁`, `F₀`. §2.5: entire minimizers in dimension at most seven are half-spaces. §4.1: monotone
  sets. §4.3: monotone entire minimizers in dimension at most eight are half-spaces.

### From TauCetiRoadmap.GeometricMeasureTheory

- §2.3: the area formula. §6.1: the Gauss–Green formula on the reduced boundary.

### From TauCetiRoadmap.PDE

- §3.1: derivative estimates for harmonic functions. §3.2: the strong maximum principle. §3.4: the
  Poisson integral on balls.

## References

- O. Savin, *Regularity of flat level sets in phase transitions*, Ann. of Math. 169 (2009),
  41–78. Theorems 2.1 to 2.4, Lemma 3.3 and the proofs of Theorems 2.3 and 2.4, §4, §5
  (Proposition 5.1, Lemmas 5.2 to 5.4), §6 (Claims 1 and 2), §7 (Proposition 7.1), §8 (Lemmas
  8.1 to 8.3), §9 (Lemmas 9.1 and 9.2), §10.
- O. Savin, *Phase transitions, minimal surfaces and a conjecture of De Giorgi* (cited as
  "Savin survey"), in Current Developments in Mathematics 2009, International Press, 2010,
  59–113. §4.3, Theorems 5.2 and 5.3, Lemma 5.4, §6 (Proposition 6.1, Lemmas 6.2 to 6.4),
  Corollary 7.2, §10 (Theorems 10.1 and 10.2, Lemma 10.3).
- G. Alberti, L. Ambrosio, X. Cabré, *On a long-standing conjecture of E. De Giorgi: symmetry in
  3D for general nonlinearities and a local minimality property*, Acta Appl. Math. 65 (2001),
  9–33. §1.
- L. Caffarelli, A. Córdoba, *An elementary regularity theory of minimal surfaces*, Differential
  Integral Equations 6 (1993), 1–13.
- L. Caffarelli, A. Córdoba, *Uniform convergence of a singular perturbation problem*, Comm. Pure
  Appl. Math. 48 (1995), 1–12.
- H. Berestycki, F. Hamel, R. Monneau, *One-dimensional symmetry of bounded entire solutions of
  some elliptic equations*, Duke Math. J. 103 (2000), 375–396.
- M. T. Barlow, R. F. Bass, C. Gui, *The Liouville property and a conjecture of De Giorgi*, Comm.
  Pure Appl. Math. 53 (2000), 1007–1038.
- I. Birindelli, F. Demengel, *One-dimensional symmetry for solutions of Allen Cahn fully
  nonlinear equations*, arXiv:1002.2137, 2010. Proof of Theorem 4.1, Claims 1 and 2.
- A. Farina, *Symmetry for solutions of semilinear elliptic equations in ℝᴺ and related
  conjectures*, Ricerche Mat. 48 (1999), suppl., 129–154.
- M. del Pino, M. Kowalczyk, J. Wei, *On De Giorgi's conjecture in dimension N ≥ 9*, Ann. of
  Math. 174 (2011), 1485–1569.
