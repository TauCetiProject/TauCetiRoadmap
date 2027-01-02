# Roadmap: fast phases and adiabatic invariants

**Summary.** Many systems have one angle that turns fast while everything else changes slowly: a
pendulum whose length is changed slowly, a planet with a small perturbation, a charged particle that
gyrates in a strong magnetic field. Averaging over the angle gives a simpler system for the slow
variables. This roadmap states how good the simpler system is, how it can be improved to any order
in the small parameter, and why some quantities, called adiabatic invariants, hardly change at all.

The setting is a system `x' = ε f(ε, x, θ)`, `θ' = Ω(x) + ε g(ε, x, θ)` with smooth data of period
`2π` in `θ`, and a frequency `Ω` without zeros. If a solution of the averaged system stays in a
compact set over the time `T/ε`, then the solution of the full system with the same initial `x` is
within `Cε` of it over this time. After a change of variables that is periodic in `θ` and close to
the identity, the error is `Cε^N`, for every `N`. The same estimate of the first order holds without
an angle coordinate, for a fast motion along the orbits of a circle action, and for functions that
are constant on the orbits and whose averaged rates of change depend only on their own values; the
action may have fixed points. For a Hamiltonian system with one degree of freedom and a slowly
changing parameter, written in the action–angle variables of the system with a fixed parameter, the
action changes by at most `Cε` over the time `T/ε`, and a corrected action by at most `Cε^N`, as
long as the frequency is not zero. For a motion in `ℝ³` whose velocity `v` rotates with the rate
`|B(x)|/ε` about a vector field `B` without zeros and without divergence, `|v_⊥|²/(2|B|)` changes by
at most `Cε` over a fixed time, and the position is within `Cε` of a motion along one field line, as
long as the positions stay in a compact set. This is the motion of a charged particle in a strong
magnetic field.

The roadmap builds on PeriodicAveragingForODEs, which treats equations with a given periodic
dependence on the fast time and supplies the mean and the periodic primitive.
SymplecticGeometry/IntegrableSystems constructs the action–angle variables in which the Hamiltonian
systems of this roadmap are written, and SymplecticGeometry/HamiltonianReduction treats exact
symmetries, of which an adiabatic invariant is the approximate counterpart.

Layer 1 has the averaging theorem for one fast phase, and its form for circle actions. Layer 2
constructs the changes of variables that remove the phase to every order, and derives the error
estimates of every order. Layer 3 treats Lagrangians that are linear in the velocities, the form in
which averaged equations of motion are usually derived, and proves that their equations preserve a
density that may depend on the time. Layer 4 proves the adiabatic invariance of the action, to every
order, with the harmonic oscillator as an example. Layer 5 applies the theorem on circle actions to
the fast rotation of the velocity in `ℝ³`.

## Conventions

- `E` is a finite-dimensional real normed space, the space of the slow variables. The phase `θ` is
  real, and functions of the phase have the period `2π`. The mean of `f` over
  a period is Tau Ceti's `PeriodicAveraging.mean (2π) f`.
- A `FastPhaseSystem` is the system `x' = ε f(ε, x, θ)`, `θ' = Ω(x) + ε g(ε, x, θ)` with `Ω`, `f`
  and `g` smooth for `x` in an open set `U`, and with `Ω ≠ 0` on `U`. Witness: for a pendulum `U`
  does not contain the separatrix, where the frequency tends to zero. `S.IsSolution ε T x θ` says
  that `(x, θ)` solves it on `[0, T]` with `x` in `U`, with one-sided derivatives at the ends.
- The averaged system is `y' = ε F(y)`, where `F(y)` is the mean of `f(0, y, ·)`.
- A constant `C` in an estimate does not depend on `ε` or on the solution. Its dependence on the
  compact set `K` of the slow variables and on the time `T` is not made explicit. Estimates hold for
  `0 < ε ≤ ε₀`, where `ε₀ > 0` depends on the same data as `C`, unless every `ε > 0` is stated.
- A slowly varying parameter `λ = εt` is a slow variable with `λ' = ε`.
- Smoothness is `C^∞` in §1.1, in Layer 2 and in §§4.1 and 4.2, to keep the statements short. A
  finite order suffices for each fixed order in `ε`.
- `lagrangeMatrix A z` has the entries `∂ᵢAⱼ − ∂ⱼAᵢ`.

## Layer 1: averaging over one fast phase

### 1.1 The averaging theorem

- **One fast phase** (`exists_norm_sub_averaged_le`): let `K ⊆ U` be compact. There are `C` and
  `ε₀ > 0` such that for `0 < ε ≤ ε₀`, if a solution `y` of the averaged system stays in `K` for
  `0 ≤ t ≤ T/ε`, then for every initial phase the solution with `x(0) = y(0)` exists for these `t`,
  and `|x(t) − y(t)| ≤ Cε`.

This is Arnold–Kozlov–Neishtadt, Theorem 6.1, p. 218, and the theorem of §52 in Arnold's
*Mathematical Methods* (p. 294, with the proof on pp. 294–297). See also Sanders–Verhulst–Murdock,
Theorem 7.8.4, p. 162, for `g = 0`, and Theorem 2.8.1 in §2.8 for a constant frequency.

*Proof route.* Let `u(x, θ)` be the periodic function with mean zero and `Ω ∂_θu = F − f(0, ·)`.
It is `−1/Ω(x)` times Tau Ceti's `centeredPrimitive` of `f(0, x, ·)`. Then `x + εu` satisfies the
averaged equation up to `O(ε²)`, as long as `x` is in a compact neighbourhood of `K` in `U`.
Gronwall's inequality over the time `T/ε` gives the estimate, and with it `x` cannot leave the
neighbourhood if `ε` is small. As `θ` is bounded in finite time, `(x, θ)` stays in a compact set, so
the solution exists on the whole interval.

*Needs:* Mathlib `dist_le_of_approx_trajectories_ODE_of_mem`,
`LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`; Tau Ceti
`Analysis/ODE/PeriodicAveraging/Mean`, `Analysis/ODE/PeriodicAveraging/Primitive`,
`Analysis/ODE/Maximal`, `Analysis/Calculus/IntervalIntegral/ParametricPrimitive`.

**Checks.**
- `x' = ε(−2x cos²θ + sin θ)`, `θ' = 1 + x² + ε cos θ`, `x(0) = 1`, `θ(0) = 0` and `T = 1`:
  `y = e^{−εt}`. The largest error divided by `ε` is `1.135`, `1.140` and `1.145` for `ε = 0.1`,
  `0.05` and `0.025`.
- `x' = ε cos θ`, `θ' = x` with `x(0) = θ(0) = 0`: the averaged solution is zero, but
  `x² = 2ε sin θ`, and `x` reaches `√(2ε)`. The condition `Ω ≠ 0` cannot be left out.
- `f` independent of `θ`, and `f(ε, ·) = f(0, ·)`: `x = y`, and the error is zero.
- `f = 1 + ε`: `x − y = ε²t`, which is `εT` at the end. The error is not smaller than of order `ε`.

### 1.2 Fast motion along the orbits of a circle action

Let `Φ` be an action of `ℝ/2πℤ` of class `C¹` on an open set `O` of a finite-dimensional space
(`IsCircleAction`), with the generator `R(z) = d/ds Φ_s(z)` at `s = 0`. Let `Ω` be a function of
class `C¹` without zeros on `O`, and `ψ` a map of class `C²` from `O` into an open set `P` of a
finite-dimensional space, both invariant under `Φ`, and let `F` be a vector field of class `C¹` on
`O`.

- **Averaging over orbits** (`IsCircleAction.exists_norm_sub_le`): let the mean of `Dψ · F` over the
  orbit of `z` be `G(ψ(z))`, with `G` of class `C¹` on `P`. If `z' = ε⁻¹Ω(z)R(z) + F(z)` stays in a
  compact subset of `O` for `0 ≤ t ≤ T`, and `y' = G(y)` with `y(0) = ψ(z(0))` stays in a compact
  subset of `P`, then `|ψ(z(t)) − y(t)| ≤ Cε` for these `t` and every `ε > 0`.

The time is that of the slow motion, so `T` is of the order `1/ε` in units of the period. No
coordinates for the orbits are used, and the action may have fixed points.

This is the form without coordinates of the theorem in §1.1. Near an orbit on which the action is
free one can take the phase as a coordinate, and the statement follows from Arnold–Kozlov–Neishtadt,
Theorem 6.1. Systems of this kind, with solutions that are nearly periodic, are the subject of the
theory of Kruskal (Northrop, pp. 41–42). The uniform estimate near the fixed points follows from the
route below.

*Proof route.* Since `Dψ · R = 0`, `ψ(z)' = Dψ(z) · F(z)`. The function
`h_z(s) = (Dψ · F − G ∘ ψ)(Φ_s z)` has the period `2π` and mean zero, and is of class `C¹` in
`(z, s)`. Let `m(z)` be the value at `s = 0` of the periodic primitive of `h_z` with mean zero, Tau
Ceti's `centeredPrimitive`. It is an iterated integral of `h_z`, so it is of class `C¹` in `z`.
Since `h_{Φ_t z}(s) = h_z(s + t)` and the periodic primitive with mean zero is unique, `m(Φ_t z)` is
the value of the primitive of `h_z` at `t`. Its derivative at `t = 0` is `h_z(0)`, so
`Dm · R = Dψ · F − G ∘ ψ`. As `Ω` is constant on orbits, `ψ(z) − ε m(z)/Ω(z)` satisfies the equation
of `y` up to `O(ε)`. Gronwall's inequality gives the estimate for small `ε`. For larger `ε` the
difference is bounded, since `ψ(z)` and `y` stay in compact sets, and it suffices to increase `C`.

*Needs:* Mathlib `dist_le_of_approx_trajectories_ODE_of_mem`,
`LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`, `Function.Periodic.intervalIntegral_add_eq`;
Tau Ceti `Analysis/ODE/PeriodicAveraging/Mean`, `Analysis/ODE/PeriodicAveraging/Primitive`,
`Analysis/Calculus/IntervalIntegral/ParametricPrimitive`.

**Checks.**
- Rotations of the plane, `Ω = 1`, `ψ = |z|²/2` and `F(z) = z`: the mean of `z · F` is `2ψ`, and
  `ψ(z(t)) = e^{2t}ψ(z(0))` without error, also at the fixed point `z = 0`.
- Rotations of the plane, `Ω = 1`, `ψ = |z|²/2` and `F` constant: `G = 0`, and `ψ` changes by
  `O(ε)`.
- For the same action and `ψ(z) = z₁`, which is not invariant, `z₁` oscillates with an amplitude
  that does not tend to zero. The invariance of `ψ` is needed.

## Layer 2: elimination of the phase to every order

### 2.1 Changes of variables close to the identity

- **Elimination to the order `N`** (`exists_isElimination`): there are smooth functions `u`, `v`,
  periodic in the phase, and `F`, `G`, for `x` in `U`, with `F(0, x)` the mean of `f(0, x, ·)` and
  `G(0, x) = Ω(x)`, such that `X = x + εu(ε, x, θ)` and `Θ = θ + εv(ε, x, θ)` satisfy
  `X' = εF(ε, X) + O(ε^{N+1})` and `Θ' = G(ε, X) + O(ε^{N+1})`, uniformly while `x` is in a compact
  subset of `U`. These properties are collected in `IsElimination`.

The construction is in Arnold–Kozlov–Neishtadt, §6.1.2, pp. 211–213, with formal series for the
inverse change of variables. Sanders–Verhulst–Murdock, Lemma 7.9.1, pp. 163–165, has the case of the
second order with the remainder, for `g = 0`. The estimate of the remainder is part of the target.

*Proof route.* Take `u`, `v`, `F` and `G` as polynomials in `ε`. The terms of the order `k` satisfy
`Ω ∂_θuₖ = Fₖ − Pₖ` and `Ω ∂_θvₖ = Gₖ − Qₖ`, where `Pₖ` and `Qₖ` are smooth and periodic and contain
only terms that are already known. Let `Fₖ` and `Gₖ` be the means, and take the periodic solutions
with mean zero. Taylor's theorem in `ε` on a compact set gives the remainder.

*Needs:* §1.1; Mathlib `ContDiff`; Tau Ceti `Analysis/ODE/PeriodicAveraging/Mean`,
`Analysis/ODE/PeriodicAveraging/Primitive`,
`Analysis/Calculus/IntervalIntegral/ParametricPrimitive`.

**Checks.**
- `x' = ε cos θ`, `θ' = 1`: `X = x − ε sin θ` is constant, and there is no remainder.
- `λ' = ε`, `x' = εa(λ) cos θ`, `θ' = 1`: up to the second order `X = x − εa sin θ − ε²a' cos θ`,
  and `X' = −ε³a'' cos θ`. The term of the order `k` contains the derivative of `a` of the order
  `k − 1`, so the series need not converge.
- `θ' = x`, `x' = ε cos θ`: the equation for `u₁` is `x ∂_θu₁ = −cos θ`, which has no solution at
  `x = 0`. The condition on `Ω` is used in every step.

### 2.2 Averaging to higher order

- **Error of the order `N`** (`IsElimination.exists_norm_sub_le_pow`): for all `u` and `F` with the
  properties in §2.1, let `y' = εF(ε, y)` and `y(0) = x(0) + εu(ε, x(0), θ(0))`, and let `x(0)` be
  in a compact set `K ⊆ U` and `y` stay in `K` for `0 ≤ t ≤ T/ε`. Then
  `|x + εu(ε, x, θ) − y| ≤ Cε^N` for these `t`.

The case of the second order is Sanders–Verhulst–Murdock, Theorem 7.9.3, p. 166. For every order and
a constant frequency see their Lemma 2.9.1, p. 37, and Theorem 2.9.2, p. 39. The target joins the
two cases.

*Proof route.* First `x` stays near `y`. Let `ȳ' = εF(0, ȳ)` with `ȳ(0) = x(0)`; this is the
averaged system of §1.1. The initial values of `ȳ` and `y` differ by `O(ε)`, and the velocities at
the same point of a compact neighbourhood of `K` in `U` by `O(ε²)`. Gronwall's inequality over the
time `T/ε` shows that for small `ε` the solution `ȳ` exists, stays in this neighbourhood, and
differs from `y` by `O(ε)`. Then §1.1, for the neighbourhood instead of `K`, gives `|x − ȳ| = O(ε)`.
So `|x + εu − y| = O(ε)`, which is more than the claim for `N = 0`, and `x` stays in a compact
subset of `U`. For `N ≥ 1` the remainder of §2.1 is now `O(ε^{N+1})` on the whole interval, and
Gronwall's inequality for `x + εu` and `y` gives `O(ε^N)`.

*Needs:* §§1.1, 2.1; Mathlib `dist_le_of_approx_trajectories_ODE_of_mem`,
`LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`; Tau Ceti `Analysis/ODE/Maximal`.

**Checks.**
- `x' = ε cos θ`, `θ' = 1` with `θ(0) = π/2`: `y = x(0) − ε`, and `x − ε sin θ = y` for all `t`.
- In the same example, `y(0) = x(0)` would leave the error `ε` for every `N`. The initial value must
  be transformed.
- `N = 1` and `y` compared with `x` itself: the error is `O(ε)`, as in §1.1.
- `x' = ε(sin θ + x cos θ)`, `θ' = 1`: the mean of the first order is zero, and
  `F(ε, x) = −ε/2 + O(ε²)`. If `u` were not required to be periodic, one could take the value of `x`
  at phase `0` on the same orbit as the transformed variable, with `F = 0`, and the statement would
  say nothing.
- `x' = ε`, `θ' = 1`, `u = 0`, `F(ε, x) = 1 + ε`: the remainder is `ε²`, an elimination up to the
  order `1` and not `2`. `y − x = ε²t` is `εT` at `t = T/ε`, so the bound `Cε^N` holds for `N = 0`
  and `N = 1`, and not for `N = 2`.

## Layer 3: Lagrangians that are linear in the velocities

This layer does not use Layers 1 and 2, and Layers 4 and 5 do not use it. After the elimination of a
fast phase the equations for the slow variables are Hamiltonian, but in general not in canonical
coordinates, and their one-form may depend on the time. The density of this layer replaces the
volume `dq dp`: with it a kinetic equation for the averaged motion can be written as a conservation
law.

### 3.1 Equations of motion and the invariant density

For `L = A(t, z) · z' − H(t, z)` the Euler–Lagrange equations are linear in the velocities:
`ω z' = ∇H + ∂ₜA`, where `ω` is the matrix `lagrangeMatrix A z`. `IsPhaseSpaceVelocity A H V t z`
says that the vector field `V` solves them at `(t, z)`. If `ω` is invertible, there is exactly one
such `V`.

- **Liouville's theorem** (`deriv_sqrt_det_add_div_eq_zero`): let `A` and `H` be of class `C²` near
  `(t, z)`, let `V` solve the equations there, and let `det ω ≠ 0` at `(t, z)`. Then
  `∂ₜ√(det ω) + div(√(det ω) V) = 0` at `(t, z)`.
- **Two elementary conserved quantities** (prose): if `A` and `H` do not depend on the time, `H` is
  constant along solutions. If they do not depend on the coordinate `zᵢ`, then `Aᵢ` is constant
  along solutions.

When `A` does not depend on the time and `ω` is constant, this is the preservation of the volume by
a Hamiltonian flow. The term `∂ₜA` in the equations and the derivative `∂ₜ√(det ω)` are what the
present form adds.

The equations are in Cary–Brizard, (2.23)–(2.25), p. 699; the conserved quantities and Liouville's
theorem on p. 700, with (2.39).

*Proof route.* The entries of `ω` satisfy the cyclic identity `∂ᵢω_{jk} + ∂ⱼω_{ki} + ∂ₖω_{ij} = 0`.
With the equations of motion it gives `(∂ₜ + V · ∇)ω = −(DV)ᵀω − ω DV`. Half the trace of `ω⁻¹`
times this is `(∂ₜ + V · ∇) log √(det ω) = −div V`.

The matrix `ω` is antisymmetric, so `det ω ≥ 0`, and near `(t, z)` it is positive and `V` is
determined by the equations and of class `C¹`.

*Needs:* Mathlib `ContDiffAt.isSymmSndFDerivAt`; Tau Ceti `Analysis/Calculus/FDeriv/Det/Basic`.

**Checks.**
- `z = (q, p)`, `A = (p, 0)`: the equations are `q' = ∂H/∂p` and `p' = −∂H/∂q`, and `det ω = 1`.
- `z = (θ, r)`, `A = (r²/2, 0)` and `H = r²/2`: `θ' = 1`, `r' = 0`, and `√(det ω) = r`, for `r > 0`,
  is the density in polar coordinates.
- For the same `A` and `H = θ` the divergence of `V = (0, −1/r)` is `1/r²`. The density cannot be
  left out.
- `A = (tr²/2, 0)` and `H = 0`, for `t > 0` and `r > 0`: `r' = −r/(2t)`, the density is `tr`, and
  `r − r = 0`.
- An odd number of coordinates: `det ω = 0`, and the condition is never satisfied.

### 3.2 Worked example: the one-form `𝐀 + u𝐛` on `ℝ³ × ℝ`

- **Density** (`det_lagrangeMatrix_addSMulForm`): for the one-form `𝐀(X) + u𝐛(X)` in the four
  coordinates `(X, u)`, `det ω = (𝐛 · 𝐁*)²`, where `𝐁* = curl 𝐀 + u curl 𝐛`.
- **Equations of motion** (prose): if `𝐛 · 𝐁* ≠ 0`, the solution for `H(X, u)` is
  `(𝐛 · 𝐁*) X' = (∂H/∂u) 𝐁* + 𝐛 × ∇H` and `(𝐛 · 𝐁*) u' = −𝐁* · ∇H`. By §3.1 these equations
  preserve the density `|𝐛 · 𝐁*|`.

With `𝐛 = curl 𝐀/|curl 𝐀|` this is the averaged Lagrangian of a charged particle in a magnetic
field, in units with charge and mass one (Cary–Brizard, (3.48)–(3.49), p. 706). The two targets are
direct computations.

*Proof route.* The upper left block of `ω` is the matrix of the cross product with `𝐁*`, and the
last row and column are `±𝐛`. Expand the determinant. For the equations of motion insert the
solution, with `(𝐛 · 𝐁*)w = 𝐁*(𝐛 · w) + 𝐛 × (w × 𝐁*)`.

*Needs:* §3.1; Mathlib `crossProduct`.

**Checks.**
- `𝐀 = (0, Bx, 0)` and `𝐛 = (0, 0, 1)`: `det ω = B²` for every `u`.
- `𝐛` constant with `|𝐛| = 1`, `curl 𝐀 = B𝐛` and `H = u²/2 + μB(X)`: `X' = u𝐛 + μ𝐛 × ∇B/B`.
- If `𝐛 · curl 𝐛 ≠ 0`, the determinant vanishes at one value of `u`. The condition `𝐛 · 𝐁* ≠ 0` is a
  restriction even for a field without zeros.
- With `𝐁` in place of `𝐁*` the determinant is wrong for `𝐀 = 0` and `𝐛 · curl 𝐛 ≠ 0`.

## Layer 4: adiabatic invariance of the action

### 4.1 Invariance over the time `1/ε`

A system with one degree of freedom and a slowly varying parameter `λ = εt`, written in action–angle
variables of the system with fixed `λ`, has the Hamiltonian `h(λ, I) + εk(ε, λ, I, θ)`, with `k`
periodic in `θ`. This is `SlowHamiltonian`, with smooth data and the frequency `∂h/∂I ≠ 0` for
`(λ, I)` in an open set `D`.

- **Adiabatic invariance** (`SlowHamiltonian.exists_abs_action_sub_le`): let `K` be compact with
  `[0, T] × K ⊆ D`. For `I(0) ∈ K` and `0 ≤ t ≤ T/ε`, `|I(t) − I(0)| ≤ Cε`.

This is Arnold–Kozlov–Neishtadt, Theorem 6.29, p. 315, in the variables of their Propositions 6.3
and 6.4; the theorem itself is stated for the action as a function of the original variables. See
also Arnold's *Mathematical Methods*, §52, pp. 297–300.

*Proof route.* `I' = −ε ∂k/∂θ` has mean zero, so `I` is constant for the averaged system. Apply §1.1
with the slow variables `(λ, I)`.

*Needs:* §1.1.

**Checks.**
- `k` independent of `θ`: `I` is constant.
- `h = I²/2`, `k = sin θ` and `I(0) = θ(0) = 0`: `I² = −2ε sin θ`, and `|I|` reaches `√(2ε)`. The
  frequency must not vanish.
- An oscillator whose frequency changes smoothly from `1` to `2`: the energy is doubled, and the
  ratio of the energy and the frequency returns to its first value up to small terms. The energy is
  not an adiabatic invariant.

### 4.2 Invariance to every order

- **Improved invariants** (`SlowHamiltonian.exists_invariant_to_order`): for every `N` there is a
  smooth `w(ε, λ, I, θ)`, periodic in `θ`, such that for all `T` and `K` as in §4.1 and `I(0) ∈ K`
  the function `I + εw` changes by at most `Cε^N` for `0 ≤ t ≤ T/ε`. It can be chosen with `w = 0`
  at each `λ` near which `k` vanishes for all `ε`, `I` and `θ`.
- **Total change** (prose): if `k` vanishes for `λ` near `0` and near `T`, then
  `|I(T/ε) − I(0)| ≤ Cε^N` for every `N`, for `I(0) ∈ K`.

The invariance to every order is Arnold–Kozlov–Neishtadt, Theorem 6.32 and Corollary 6.6,
pp. 332–333, with Remark 6.23, p. 334, for a slowly changing parameter. The total change is in their
§6.4.5, p. 334. They use generating functions; the route below uses Lie series, so that no canonical
map has to be inverted.

*Proof route.* Let `{F, G} = ∂_θF ∂_IG − ∂_IF ∂_θG + ∂_λF ∂_pG − ∂_pF ∂_λG` be the Poisson bracket
in the variables `(I, θ)` and `(λ, p)`, and let `H = h + εk + εp`. Along solutions the derivative of
a function `F(λ, I, θ)` is `{F, H}`. Expand `k` in powers of `ε` by Taylor's theorem, and look for
`S = εS₁ + … + ε^N S_N`, with `Sⱼ(λ, I, θ)` periodic in `θ`, such that the Lie series
`H + {S, H} + {S, {S, H}}/2 + …` does not depend on `θ` up to the order `ε^N`. In the order `j` this
is `(∂h/∂I) ∂_θSⱼ = mean(Rⱼ) − Rⱼ`, where `Rⱼ` is a polynomial in derivatives of `h`, of
`S₁, …, Sⱼ₋₁` and of the coefficients of `k`. Take for `Sⱼ` the solution with mean zero.

By the Jacobi identity the Lie series of a bracket is the bracket of the Lie series, as formal
series in `ε`. The transformed `H` has the bracket zero with `I` up to the order `ε^N`. So the Lie
series of `I` for `−S` has a bracket with `H` of the order `ε^{N+1}`. Let `I + εw` be this series
without the terms of order higher than `ε^N`. It is a polynomial in `ε` whose coefficients are
defined on all of `D` and do not contain `p`. Its derivative along solutions is `O(ε^{N+1})`,
uniformly for `(λ, I)` in a compact subset of `D`, and by §4.1 `I` stays in a compact neighbourhood
of `K`. Each `Sⱼ` at `λ` is formed from derivatives of `h` and `k` at `λ` and integrals over `θ` for
fixed `λ` and `I`. So it vanishes where `k` vanishes near `λ`.

*Needs:* §4.1; Mathlib `ContDiff`; Tau Ceti `Analysis/ODE/PeriodicAveraging/Primitive`,
`Analysis/Calculus/IntervalIntegral/ParametricPrimitive`, `Geometry/Symplectic/Hamiltonian/Bracket`,
`Geometry/Symplectic/Hamiltonian/ExtendedPhaseSpace`.

**Checks.**
- `k` independent of `θ`: `w = 0`.
- `h = I` and `k = a(λ) sin θ`: `w = a sin θ` gives `(I + εw)' = ε²a' sin θ`, while
  `I' = −εa cos θ`. The derivative is smaller by the factor `ε`.
- `I` itself: in this example it oscillates with the amplitude `εa`. The correction `w` is needed
  for `N ≥ 2`.

### 4.3 The harmonic oscillator

For a solution of `x'' = −w(t)² x` with `w > 0` let `J(t) = (x'² + w²x²)/(2w)`. This is Tau Ceti's
`oscillatorAction` for the mass `1` and the frequency `w(t)`, at the point `(x(t), x'(t))`; it is
abbreviated `instantaneousAction w x t`.

- **An explicit bound** (`abs_instantaneousAction_sub_le`): let `w` be of class `C²` and
  `a = w'/(2w²)`. For `t ≥ 0`,
  `|J(t) − J(0)| ≤ |a(t)| J(t) + |a(0)| J(0) + ∫₀ᵗ |a'| J ds`.
- **Smooth transitions** (`exists_abs_instantaneousAction_sub_le_pow`): if the frequency is `w(εt)`
  with `w > 0` smooth and constant near `0` and near `1`, then `|J(1/ε) − J(0)| ≤ Cε^N J(0)` for
  every `N`.

The oscillator is Arnold–Kozlov–Neishtadt, Example 6.25, p. 315, and Sanders–Verhulst–Murdock,
§7.8.1, p. 163. The first bound has no small parameter; it is an elementary integration by parts.
The second target is a corollary of §4.2, and a case of Arnold–Kozlov–Neishtadt, §6.4.5, p. 334.

*Proof route.* `J' = −a (xx')'` and `|xx'| ≤ J`; integrate by parts. The second target is §4.2 for
`I > 0`, with `h = w(λ)I` and `k = (w'/(2w)) I sin 2θ`, in the variables of Tau Ceti's
`oscillatorActionAngle 1 (w λ)`. To pass from a solution `x` with `J(0) > 0` to these variables,
take an initial angle for `(x(0), x'(0))`. The equation `θ' = w + ε(w'/(2w)) sin 2θ`, with `w` and
`w'` at `εt`, has a solution for `0 ≤ t ≤ 1/ε`, since its right side is bounded, and
`I = J(0) exp(−ε ∫ (w'/w) cos 2θ)` solves the equation for `I`. The point with these coordinates
solves the equations of the oscillator, so it is `(x, x')` by uniqueness, and `I = J`. Since `J` is
homogeneous of the second degree in the solution, `K = {1}` suffices, and for `J(0) = 0` the
solution is zero.

*Needs:* §4.2; Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`,
`ODE_solution_unique_of_mem_Icc_right`; Tau Ceti `Analysis/ODE/Maximal`,
`Geometry/Symplectic/Hamiltonian/Oscillator/ActionAngle`.

**Checks.**
- Let `w = 1 + e^{−1/s}/(e^{−1/s} + e^{−1/(1−s)})` with `s = (λ − 0.1)/0.8` for `0 < s < 1`, and
  `w = 1` and `w = 2` before and after. With `x(0) = 1` and `x'(0) = 0`, so `J(0) = 1/2`,
  `|J(1/ε) − J(0)|` is `2.3 · 10⁻³`, `8.5 · 10⁻⁵` and `9.3 · 10⁻⁷` for `ε = 1/20`, `1/40` and
  `1/80`.
- During the same transitions the largest change is `0.0220`, `0.0094` and `0.0047`, which is of the
  order `ε`.
- A jump of `w` from `1` to `2` at a time with `x' = 0`: `J` is doubled. The smoothness of `w` is
  needed.
- `w` constant: `a = 0`, and `J` is constant.

## Layer 5: fast rotation of the velocity about a vector field in `ℝ³`

The equations are `x' = v` and `εv' = v × B(x)`, where `B` is a vector field of class `C²` without
zeros on an open set `U ⊆ ℝ³`, with `div B = 0`. Let `b = B/|B|`. The function
`parallelComponent B x v` is `v · b(x)`, and `transverseAction B x v` is `|v_⊥|²/(2|B(x)|)`, where
`v_⊥` is the part of `v` orthogonal to `B(x)`. The length of `v` is constant. For a charged particle
`B` is the magnetic field, and the second function is called the magnetic moment.

### 5.1 The adiabatic invariant

- **Adiabatic invariance** (`exists_abs_transverseAction_sub_le`): let `K ⊆ U` be compact. While `x`
  stays in `K`, the function `|v_⊥|²/(2|B|)` changes by at most `Cε` for `0 ≤ t ≤ T`, with `C`
  uniform for initial velocities in a bounded set and `ε > 0`.

This is Arnold–Kozlov–Neishtadt, Example 6.28, pp. 318–320, and Northrop, pp. 42–44, with a proof
for fields that do not depend on the time. For the function as the first term of a series see
Northrop, p. 42, and for the Hamiltonian theory Cary–Brizard.

*Proof route.* This is §1.2 for the rotations of `v` about `b(x)` on `U × ℝ³`, whose generator is
`(0, v × b)`, with `Ω = |B|`, `F = (v, 0)` and `ψ = |v_⊥|²/(2|B|)`. The mean of `Dψ · F` over the
rotations is `−(v · b)|v_⊥|² div B/(2|B|²)`, which is zero. As `|v|` is constant, `(x, v)` stays in
the compact set `K × {|v| ≤ R}` for initial velocities with `|v(0)| ≤ R`. The vectors with `v_⊥ = 0`
are fixed points of the action and need no separate treatment.

*Needs:* §1.2; Mathlib `crossProduct`.

**Checks.**
- A constant field: the function is constant.
- `B = (−xz, −yz, 3/2 + z²)`, the initial point `(0.3, 0, 0.1)`, the velocity `(0.6, 0, 0.5)` and
  `T = 1`: the largest change divided by `ε` is `0.01268`, `0.01244` and `0.01231` for `ε = 0.04`,
  `0.02` and `0.01`.
- `B = (0, 0, 3/2 + z²)` with the same initial values: `div B ≠ 0`, and the change is `−0.0224` for
  all three values of `ε`. The condition on the divergence is needed.

### 5.2 Motion along a field line

- **The limit `ε → 0`** (`exists_norm_sub_fieldLineMotion_le`): let `μ` be the initial value of
  `|v_⊥|²/(2|B|)`, and let `y' = ub(y)`, `u' = −μ b(y) · ∇|B|(y)`, with `y(0) = x(0)` and
  `u(0) = v(0) · b(x(0))`. While `x` and `y` stay in the compact set `K`, `|x − y| ≤ Cε` and
  `|v · b(x) − u| ≤ Cε` for `0 ≤ t ≤ T`.
- **Energy and reflection** (prose): `u²/2 + μ|B(y)|` is constant, so the motion is that of a
  particle on the field line with the potential `μ|B|`. It stays where `μ|B|` is at most the energy,
  and `u = 0` exactly when they are equal. If this happens at a time when `μ b · ∇|B| ≠ 0` at `y`,
  `u` changes its sign and the motion is reversed. If `μ b · ∇|B| = 0` there, `y` is constant for
  all times, by uniqueness.

In the same Example 6.28, p. 320, the motion along the field is that of the Hamiltonian (6.73),
which is the energy `u²/2 + μ|B|` in suitable coordinates, and its accuracy is that of their Theorem
6.30, p. 316. The target states this in the variables `(x, v)`, as a corollary of §1.2.

*Proof route.* The constant `u²/2 + μ|B(y)|` bounds `u`. Apply §1.2 with
`ψ = (x, v · b, |v_⊥|²/(2|B|))`. The means of the derivatives of the first two components are
`(v · b)b` and `(|v_⊥|²/2) div b`, and `div b = −b · ∇|B|/|B|` because `div B = 0`. So the averaged
system is `y' = ub(y)`, `u' = −μ b(y) · ∇|B|(y)`, `μ' = 0`.

*Needs:* §§1.2, 5.1.

**Checks.**
- A constant field: `u` is constant, `y` moves on a straight line, and the distance is at most the
  diameter `2ε|v_⊥|/|B|` of the circles.
- The first field of §5.1 with the same initial values: the largest distance divided by `ε` is
  `0.808` for each of the three values of `ε`.
- With `u' = 0` the limit would be wrong in this field: a motion would not be reflected where the
  field is strong.
- A constant field and `v(0)` orthogonal to it: `u = 0` and `μ|B|` is equal to the energy for all
  times, and there is no reflection. Equality alone does not suffice for a reversal.

## Downstream consumers

- Plasma physics: guiding centre motion and the drift-kinetic equation (§§3.2, 5.1, 5.2), and the
  adiabatic invariants of trapped particles, which use §4.1 for the motion along the field.
- Celestial mechanics and the perturbation theory of integrable systems with one fast angle (§§1.1,
  2.1, 2.2).
- SymplecticGeometry/IntegrableSystems, whose action variables are the adiabatic invariants of §4.1.
- Numerical integration of oscillating systems, where §4.3 is a test problem.

## Scope and ownership

This roadmap owns averaging over one phase with a frequency that depends on the slow variables,
averaging over the orbits of a circle action, elimination of the phase to every order, adiabatic
invariants, the density preserved by the equations of a Lagrangian that is linear in the velocities
and may depend on the time, and the limit of a fast rotation of the velocity about a vector field in
`ℝ³`. It does not own the following.

- The mean and the periodic primitives of a function of one variable, and the averaging of
  `x' = f(t/ε, x)` with a fixed period, its correctors and constants, are PeriodicAveragingForODEs,
  which excludes higher orders. With the phase as the independent
  variable, the estimate in §1.1 can also be derived from the theorems there; the proof here is
  direct.
- Solutions of `Dm · R = q` for the flow of a constant vector on a torus, and their regularity, are
  not treated. In §1.2 the equation is solved along closed orbits only, with the periodic primitive
  of Tau Ceti.
- Action–angle variables, Legendre transforms and Noether's theorem are
  SymplecticGeometry/IntegrableSystems §§2.4, 2.5 and 3.1–3.3, and moment maps are
  SymplecticGeometry/HamiltonianReduction. Layer 4 starts from the Hamiltonian in action–angle
  variables. The change of variables that leads to it from a Hamiltonian `E(p, q, λ)`
  (Arnold–Kozlov–Neishtadt, Proposition 6.3) is not treated. The two conserved quantities of §3.1
  are direct computations, not a form of Noether's theorem.
- Hamiltonian flows, the extended phase space, the action–angle variables of the harmonic oscillator
  with a fixed frequency, and the curl on Riemannian manifolds of dimension
  three are in Tau Ceti. `curl` here is the case of `ℝ³` in coordinates.
- Small divisors, which occur with two or more phases, are not treated.

## Exact supplier contracts

### From Mathlib

- `dist_le_of_approx_trajectories_ODE_of_mem`: Gronwall's inequality for approximate solutions
  (§§1.1, 1.2, 2.2).
- `LocallyLipschitzOn.exists_lipschitzOnWith_of_compact`: a Lipschitz constant on a compact set,
  which Gronwall's inequality needs (§§1.1, 1.2, 2.2).
- `ContDiff`: Taylor expansion in `ε` (§§2.1, 4.2).
- `Function.Periodic.intervalIntegral_add_eq`: the mean of a shifted periodic function (§1.2).
- `ODE_solution_unique_of_mem_Icc_right`: uniqueness (§4.3).
- `ContDiffAt.isSymmSndFDerivAt`: the symmetry of the second derivative at a point (§3.1).
- `crossProduct` (§§3.2, 5.1).
- `intervalIntegral.integral_mul_deriv_eq_deriv_mul`: integration by parts (§4.3).

### From Tau Ceti

- `Analysis/ODE/PeriodicAveraging/Mean`: `PeriodicAveraging.mean` (§§1.1, 1.2, 2.1).
- `Analysis/ODE/PeriodicAveraging/Primitive`: `PeriodicAveraging.centeredPrimitive`, the periodic
  primitive with mean zero, and its uniqueness,
  `PeriodicAveraging.eq_centeredPrimitive_of_hasDerivAt` (§§1.1, 1.2, 2.1, 4.2).
- `Analysis/ODE/Maximal`: `mem_odeMaximalInterval_of_isCompact_of_mapsTo_Ico`, a solution that stays
  in a compact set can be continued (§§1.1, 2.2, 4.3).
- `Analysis/Calculus/IntervalIntegral/ParametricPrimitive`:
  `Convex.contDiffOn_parametric_primitive`, smooth dependence of primitives on parameters, applied
  on balls in the open set (§§1.1, 1.2, 2.1, 4.2).
- `Analysis/Calculus/FDeriv/Det/Basic`: the derivative of a determinant (§3.1).
- `Geometry/Symplectic/Hamiltonian/Bracket`: the Poisson bracket and its Jacobi identity (§4.2).
- `Geometry/Symplectic/Hamiltonian/ExtendedPhaseSpace`: a Hamiltonian that depends on time as an
  autonomous one (§4.2).
- `Geometry/Symplectic/Hamiltonian/Oscillator/ActionAngle`: `oscillatorAction` and
  `oscillatorActionAngle` (§4.3).

## Beyond this roadmap

- Exponentially small remainders for analytic systems (Arnold–Kozlov–Neishtadt, Theorem 6.2, p.
  218).
- Two or more fast phases, and passage through resonances.
- Crossing of a separatrix, where the action changes by a larger amount.
- The drifts of a guiding centre with an error estimate over the time `1/ε`.

## Prior formalization

The Lean project lean-plasma (Braams, Apache 2.0) proves the following without `sorry`.

- `Alpha/Mathematics/ForMathlib/PlaneRotationAverage`: averages over the rotations of a plane, and
  the function whose derivative along the rotation is a given function with mean zero, which is the
  step used in §§1.2 and 5.1.
- `Alpha/Plasma/KineticEquation/DriftKinetic`: the average over the gyrophase of the kinetic
  equation, without an estimate of the error.

## References

- V. I. Arnold, *Mathematical Methods of Classical Mechanics*, second edition, Springer, 1989; §52.
- V. I. Arnold, V. V. Kozlov and A. I. Neishtadt, *Mathematical Aspects of Classical and Celestial
  Mechanics*, third edition, Springer, 2006; §§6.1, 6.4.
- J. R. Cary and A. J. Brizard, Hamiltonian theory of guiding-center motion, *Reviews of Modern
  Physics* 81 (2009), 693–738; §§II, III.
- T. G. Northrop, *The Adiabatic Motion of Charged Particles*, Interscience, 1963.
- J. A. Sanders, F. Verhulst and J. Murdock, *Averaging Methods in Nonlinear Dynamical Systems*,
  second edition, Springer, 2007; §§2.8, 2.9, 7.8, 7.9.
