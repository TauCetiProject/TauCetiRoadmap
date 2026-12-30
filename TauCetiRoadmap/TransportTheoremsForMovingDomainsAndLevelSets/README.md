# Roadmap: transport theorems for moving domains and level sets

**Summary.** How does an integral change when its domain moves? The domain may be a set that is
carried by a flow, a cube or torus with a moving parametrization, or a level set of a function,
where the level moves or the function changes in time. The main theorems are the following.

- Let `X(t, ·)` be a motion of class `C¹` with the velocity field `u` of class `C¹`, injective on a
  compact set `K`. The derivative of `∫_{X(t, K)} f dx` is `∫_{X(t, K)} (∂ₜf + div(fu)) dx`, for `f`
  of class `C¹` and without conditions on the boundary of `K`. This is Reynolds' transport theorem.
- For a torus with a moving parametrization `X(t, z)`, which need not be an embedding, the
  derivative of the integral of `X*η`, for a form `η` of class `C¹`, is the integral of
  `X*(∂ₜη + ι_V dη)`, with `V = ∂ₜX`. For a cube there are additional integrals over the faces. The
  derivatives of the flux through a moving closed hypersurface and of the circulation along a moving
  loop are special cases.
- Let `Φ` be a function of class `C¹` near a compact set `{α ≤ Φ ≤ β}` in a Euclidean space, and let
  `c`, between `α` and `β`, be a level without critical points. The derivative in `c` of the flux of
  a field `a` of class `C¹` through the level set is the integral of `div a / |∇Φ|` over it. If `Φ`
  depends on the time, the derivative of the integral of a density over `{Φ < c}` contains the flux
  relative to the moving level set.
- For a density `ρ` and a flux `Γ` with the source `S = ∂ₜρ + div Γ`, and a moving family of tori
  with periodic coordinates, the content between two of the tori changes at a rate equal to the
  integral of `S` between them minus the difference of the fluxes relative to the tori.

Layer 1 starts from Piola's identity, which says that the rows of the cofactor matrix of a
derivative have divergence zero, and derives the conservation form of a balance law in moving
coordinates. Layer 2 is the transport theorem for volumes. Layer 3 treats integrals of forms over
moving cubes and tori, fluxes and circulations, and fields that are transported by a flow. Layer 4
treats regular level sets in a Euclidean space, without coordinates on them. Layer 5 treats families
of tori with periodic coordinates, and gives the averaged balance laws for such families.

The nearest roadmaps are GeometricMeasureTheory, with the coarea formula and the divergence theorem
on domains with a boundary; FlowMatching, with Liouville's formula and the continuity equation;
DifferentialGeometry, with the Lie derivative of forms and Stokes' theorem; and
IncompressibleFluids, which has the theorems of Cauchy and Kelvin for the Euler equations.

## Conventions

- `ι` is a finite type, and points of `ℝⁿ` with coordinates are functions `ι → ℝ` or `Fin n → ℝ`.
  Layer 4 is in a finite-dimensional real inner product space `E ≠ 0`.
- `jacobian X z` is the matrix `DX(z)` with the entry `∂ⱼXᵢ` in row `i` and column `j`. Its adjugate
  is `Matrix.adjugate`, so `DX · adj(DX) = det(DX) · 1`, also where the determinant is zero. The
  cofactor matrix is the transpose of the adjugate.
- `dv a` is the divergence `∑ᵢ ∂ᵢaᵢ`, and `dvE a` is the trace of the derivative, for fields on `E`.
- For a hypersurface `X : ℝⁿ → ℝⁿ⁺¹` and a vector `v`, `fluxDensity X z v` is the determinant with
  the rows `v, ∂₁X, …, ∂ₙX`. For `n = 2` it is `v · (∂₁X × ∂₂X)`. Its integral over `z` is the flux
  of `v` through the surface. No immersion or embedding is assumed.
- `IsPeriodic X` says that `X` has the period one in every variable. The integral over `cube n` is
  then an integral over a torus.
- `levelIntegral Φ f c` is `∫ f / |∇Φ| dS` over the level set `Φ = c`, with the Hausdorff measure of
  codimension one in Mathlib's Euclidean normalization. A flux `∫ a · ∇Φ/|∇Φ| dS` is
  `levelIntegral Φ (a · ∇Φ) c`.
- The time is a real variable `t` in an open set `S`, and a dot is a derivative in the time with the
  parameter `z` fixed. Functions of time and space, such as `a(t, x)`, are defined and `C¹` on an
  open set `W` that contains all points `(t, X(t, z))` that occur.
- `IsMotion X V S` says that `X(t, z)` is of class `C¹` for `t ∈ S`, that `V = Ẋ`, and that `V` has
  a derivative in `z` that is continuous in `(t, z)`. The flow of a `C¹` field satisfies this, and
  it is in general not of class `C²`.

## Layer 1: cofactors and moving coordinates

### 1.1 Piola's identity

- **Piola's identity** (`sum_fderiv_adjugate_jacobian`, consumed): for `X : ℝⁿ → ℝⁿ` of class `C²`
  and each `i`, `∑ⱼ ∂ⱼ (adj DX)ⱼᵢ = 0`. Tau Ceti has it as
  `Matrix.sum_fderiv_adjugate_eq_zero_of_comm`, for a matrix field that satisfies the symmetry
  `∂ⱼA_kl = ∂ₖA_jl`, here `A = (DX)ᵀ`. `Suggested.lean` derives the present form from it.
- **Piola transform** (`dv_adjugate_mulVec`): if `X` is of class `C²` near `z` and `a` is
  differentiable at `X(z)`, then `div (adj(DX) · a∘X) (z) = det DX(z) · (div a)(X(z))`.

The transform is Theorem 7.1-4 of Ciarlet (p. 461) for invertible maps. Neither statement needs an
invertible derivative.

*Proof route.* The symmetry of second derivatives gives the hypothesis of Tau Ceti's identity for
the transpose of `DX`. The transform follows by Tau Ceti's formula
`Matrix.sum_fderiv_mulVec_eq_trace_of_sum_fderiv_eq_zero` for the divergence of a matrix with
divergence-free columns times a vector field, the chain rule and `DX · adj(DX) = det(DX) · 1`.

*Needs:* Mathlib `Matrix.adjugate`, `Matrix.mul_adjugate`, `ContDiffAt.isSymmSndFDerivAt`; Tau Ceti
`Analysis/Calculus/FDeriv/Adjugate`, `Analysis/Calculus/FDeriv/Matrix`.

**Checks.**
- `X = (z₁ + z₂², z₂)`: the adjugate has the rows `(1, −2z₂)` and `(0, 1)`, and both sums over `j`
  are zero.
- For the same `X`, the sum `∑ⱼ ∂ⱼ (adj DX)ᵢⱼ` over the other index is `−2` for `i = 1`. The order
  of the indices matters.
- Polar coordinates and `a(x) = x`: `adj(DX) · a∘X = (r², 0)` has the divergence `2r`, which is the
  determinant `r` times `div a = 2`.

### 1.2 Moving coordinates

- **Derivative of the determinant** (`hasDerivAt_det_jacobian`): for `X(t, z)` of class `C²` near a
  point, `∂ₜ det DX = div (adj(DX) Ẋ)`, with the divergence in `z`.
- **Conservation form** (`hasDerivAt_det_mul_comp`): with `J = det DX`, for `ρ` and `Γ`
  differentiable at `(t, X(t, z))`, `∂ₜ(J ρ∘X) = J (∂ₜρ + div Γ)∘X − div (adj(DX) (Γ − ρẊ)∘X)`.

If `∂ₜρ + div Γ = S`, the second formula is the same balance law in the coordinates `z`, with the
density `Jρ`, the source `JS`, and the flux relative to the coordinates. For the first formula with
`Ẋ` a function of the point see Chorin–Marsden, pp. 8–9, and Jardin, (6.18), p. 152. The
conservation form is used in Jardin, §6.2.2, p. 153.

*Proof route.* Jacobi's formula, in the form that includes singular matrices, gives
`∂ₜJ = tr(adj(DX) DẊ)`, and §1.1 turns the trace into a divergence. The second formula is the
product rule with §1.1 for `Γ` and the first formula for `ρẊ`.

*Needs:* §1.1; Tau Ceti `Analysis/Calculus/FDeriv/Det/Basic`.

**Checks.**
- `X = tz`: `J = tⁿ`, and `∂ₜJ = n tⁿ⁻¹`.
- `X = tz`, `ρ = t⁻ⁿ` and `Γ = ρx/t` for `t ≠ 0`: `Jρ = 1`, `Γ − ρẊ = 0` and `∂ₜρ + div Γ = 0`, so
  all terms are zero.
- In the same example with `n ≥ 1`, `∂ₜ(ρ∘X) = −n t⁻ⁿ⁻¹` is not zero. The factor `J` cannot be left
  out.

## Layer 2: moving domains

### 2.1 Reynolds' transport theorem

Let `U` be an open set of space, and let `X` be of class `C¹` on `S × U` with `Ẋ = u(t, X)`, where
`u` is of class `C¹` on an open set that contains the points `(t, X(t, z))`. Put
`J(t, z) = det DX(t, z)`.

- **Derivative of the determinant** (`hasDerivAt_det_jacobian_of_velocity`): for `t ∈ S` and
  `z ∈ U`, `∂ₜJ(t, z) = J(t, z) (div u)(t, X(t, z))`.
- **The determinant along an orbit** (`det_jacobian_eq_mul_exp`): if `S` contains the interval
  between `t₀` and `t`, then `J(t, z) = J(t₀, z) exp ∫_{t₀}^t (div u)(τ, X(τ, z)) dτ`.
- **Positive determinant** (`det_jacobian_pos`): if moreover `X(t₀, z) = z` for all `z ∈ U`, then
  `J(t, z) > 0`.
- **Transport theorem** (`hasDerivAt_integral_image`): let `K ⊆ U` be compact, and for `t ∈ S` let
  `X(t, ·)` be injective on `K`. Let `f` be of class `C¹`. Then for `t ∈ S` the derivative of
  `∫_{X(t, K)} f(t, x) dx` is `∫_{X(t, K)} (∂ₜf + div(fu)) dx`.
- **Volume** (prose): for `f = 1` the derivative of the volume is the integral of `div u`. So if
  `div u = 0`, the volume of `X(t, K)` is constant on each connected component of `S`. It may differ
  between components.

The transport theorem needs no condition on the boundary of `K`, and none on the sign of `J`, which
may vanish. The derivative of the determinant is in Chorin–Marsden, pp. 8–9. Here `X` is only of
class `C¹`, so the first target of §1.2 does not apply. The transport theorem is in Chorin–Marsden,
p. 10, and Majda–Bertozzi, Proposition 1.3, p. 5.

*Proof route.* The velocity `u(t, X(t, z))` is of class `C¹` in `(t, z)`, so `∂ₜDX = Du(t, X) DX` by
Tau Ceti's `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity`, although `X` is only of class
`C¹`. Jacobi's formula gives the first target. So the product of `J(t, z)` and
`exp(−∫_{t₀}^t (div u)(τ, X(τ, z)) dτ)` has the derivative zero, which is the second target. The
third is the case `DX(t₀, z) = 1`. For the transport theorem the change of variables gives
`∫_K |J| f(t, X) dz`. By the second target `J(·, z)` keeps its sign near a given time or is zero
there, so `∂ₜ|J| = |J| (div u)(t, X)`. Differentiate under the integral.

*Needs:* Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `intervalIntegral.integral_hasDerivAt_right`;
Tau Ceti `Analysis/Calculus/ParametricFDeriv/Velocity`, `Analysis/Calculus/FDeriv/Det/Basic`.

**Checks.**
- `X = tz` for `t > 0`, with the unit ball of volume `cₙ`: `u = x/t`, and both sides are `n cₙ tⁿ⁻¹`
  for `f = 1`. At `t = 0` and for `n ≥ 1` the map is not injective and `u` is not defined.
- A rotation of the plane: `div u = 0`, `J = 1`, and areas are constant.
- `X = e^t z`: `u = x`, `div u = n` and `J = e^{nt}`, which is `exp ∫_0^t n dτ`.
- `X = z³e^t` on `K = [−1, 1]`: `u = x`, the determinant `3z²e^t` is its own derivative and is zero
  at `z = 0` for every `t`, and the length `2e^t` of `[−e^t, e^t]` is its own derivative. For
  `X = −ze^t` the determinant is negative, and the result is the same.
- `S = (0, 1) ∪ (2, 3)`, `X(t, z) = z` for `t < 1` and `X(t, z) = 2z` for `t > 2`: all hypotheses
  hold with `u = 0`, and the volume of `X(t, K)` is `|K|` on the first interval and `2ⁿ|K|` on the
  second. So the second target needs the interval between `t₀` and `t` in `S`: here `J` is `1` and
  then `2ⁿ`, and the exponential is `1`.
- With `∂ₜf` alone the first example would give zero. The term `div(fu)` contains the motion of the
  boundary.

## Layer 3: moving hypersurfaces and curves

### 3.1 Integrals of forms over moving cubes and tori

For `X : ℝᵏ → F` and a `k`-form `η` on a Banach space `F`, with values in a Banach space `G`, the
integral of the pullback `X*η` over the unit cube is `∫ η(X)(∂₁X, …, ∂ₖX) dz`.

- **Closed parameter spaces** (`hasDerivAt_integral_pullback`): let `X(t, z)` be a motion with the
  velocity `V`, periodic in `z`, and let `η(t, x)` be a `k`-form of class `C¹`. The derivative of
  the integral of `X*η` is the integral of `X*(∂ₜη + ι_V dη)`, which is
  `∫ (∂ₜη(∂₁X, …, ∂ₖX) + dη(V, ∂₁X, …, ∂ₖX)) dz`.
- **Cubes** (`hasDerivAt_integral_pullback_cube`): without periodicity there is in addition the sum
  over `i` of the difference between the faces `zᵢ = 1` and `zᵢ = 0` of the integral of `η` with
  `∂ᵢX` replaced by `V`.

For `k = 0` this is the chain rule. For flows on manifolds Tau Ceti has the formula for the pullback
at a point, with the Lie derivative; here no flow is assumed, and the integral has no term
`d(ι_V η)`.

*Proof route.* For times `s` and `t` in an interval contained in `S`,
`X(t, z) = X(s, z) + ∫ₛᵗ V(τ, z) dτ`. The derivative of `V` in `z` is continuous in `(t, z)`, so one
may differentiate this in `z` under the integral, and `∂ₜ∂ᵢX = ∂ᵢV`. So one may differentiate the
integral of the pullback under the integral sign. At a fixed time it remains to show that the
integral of `(D_Vη)(∂₁X, …, ∂ₖX)` plus the sum over `i` of `η` with `∂ᵢX` replaced by `∂ᵢV` is the
integral of `dη(V, ∂₁X, …, ∂ₖX)` plus the faces. For `X` and `V` of class `C²` in `z` the difference
of the integrands is the sum over `i` of `∂ᵢ` of `η` with `∂ᵢX` replaced by `V`, since the terms
with `∂ᵢ∂ⱼX` cancel, and the divergence theorem gives the faces. In general approximate `X` and `V`
by convolution in `z`, which converges locally uniformly with the first derivatives. This uses that
`F` is complete. The space `G` is complete because the integrals are Bochner integrals with values
in `G`, which are zero by definition in an incomplete space.

*Needs:* Mathlib `extDeriv`, `ContDiffBump`, `intervalIntegral.integral_hasDerivAt_right`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`.

**Checks.**
- `k = 1`, `F = ℝ`, `η = dx` and `X = tz` on the unit interval: the integral is `t`, `dη = 0`, and
  the faces give `V(1) − V(0) = 1`.
- `k = 1`, circles of radius `t` in the plane and `η = x₁dx₂`: the integral is `πt²`, and
  `dη = dx₁ ∧ dx₂` gives `2πt`.
- Negative control for the faces: without periodicity the first formula would give zero in the first
  example.

### 3.2 Flux and circulation

- **Flux through closed hypersurfaces** (`hasDerivAt_integral_fluxDensity`): for a motion
  `X(t, z) ∈ ℝⁿ⁺¹`, `z ∈ ℝⁿ`, periodic in `z`, and `a(t, x)` of class `C¹`, the derivative of the
  flux of `a` is the flux of `∂ₜa + (div a) V`.
- **Circulation along a moving loop** (`hasDerivAt_circulation`): for loops `γ(t, s)` with the
  velocity `V` in an inner product space and a field `A` of class `C¹`, the derivative of
  `∮ A · ∂ₛγ ds` is `∮ (∂ₜA · ∂ₛγ + (DA V) · ∂ₛγ − (DA ∂ₛγ) · V) ds`.
- **Surfaces with a boundary** (prose): for `n = 2`, a motion on the unit square and `a` of class
  `C¹`, the derivative of the flux is the flux of `∂ₜa + (div a) V` minus `∮ (V × a) · ∂X`, the
  integral over the boundary of the square in the positive direction, with `V` the velocity at the
  points of the parametrization. This is the formula for the faces in §3.1, and it holds for every
  motion, also when the surface intersects itself. If in addition `V(t, z) = v(t, X(t, z))` with a
  field `v` that is of class `C¹` on an open set of space, Stokes' theorem turns the line integral
  into the flux of `curl(v × a)`, and the integrand becomes `∂ₜa + (div a) v − curl(v × a)`. Without
  such a field `v` the curl has no meaning.

The first two targets are §3.1 for `k = n` and `k = 1`. For `n = 2` the first is Frankel, Problem
4.3(2), p. 143, and Martinec, (2.42), p. 44. In `ℝ³` the last two terms of the second are
`(curl A × V) · ∂ₛγ`; this is Frankel, Problem 4.3(1), p. 143, and the kinematic part of Kelvin's
theorem (Chorin–Marsden, pp. 21–22).

*Proof route.* Apply §3.1 to the form `(v₁, …, vₙ) ↦ det(a, v₁, …, vₙ)`, whose exterior derivative
is `div a` times the determinant. For loops there is a direct proof, for which `E` need not be
complete: differentiate under the integral, use `∂ₜ∂ₛγ = ∂ₛV`, and subtract the derivative of
`s ↦ A(γ) · V`, whose integral over a period is zero. For complete `E` it is also §3.1 for the form
`v ↦ A · v`.

*Needs:* §3.1; Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt`.

**Checks.**
- `n = 1`, circles of radius `t` and `a(x) = x`: the flux is `2πt²`, and the flux of `2V` is `4πt`.
- `n = 0`: the flux is the value `a(t, X(t))`, and the formula is the chain rule.
- Circles of radius `t` and `A = (−x₂, x₁)`: the circulation is `2πt²`, and the two terms with `DA`
  are `2πt` each.
- `A = ∇h` with `h` of class `C²`: `DA` is symmetric, and both sides are zero.
- Negative control: with `∂ₜa` alone the first example would give zero.

### 3.3 Fields transported by a flow

- **Transported fields** (`det_smul_eq_jacobian_mulVec`): let `S` be an open interval with `0 ∈ S`,
  and let `X`, `U` and `u` be as in §2.1, with `X(0, z) = z` for `z ∈ U`. Let `a` be of class `C¹`
  on an open set that contains the points `(t, X(t, z))`. Then `det DX · a(t, X) = DX · a(0, z)` for
  all `t ∈ S` and `z ∈ U` if and only if `∂ₜa + (u · ∇)a = (a · ∇)u − (div u) a` at the points
  `(t, X(t, z))`, `t ∈ S` and `z ∈ U`.
- **Conservation of flux** (`fluxDensity_comp_eq`): if `det DY · a′ = DY · a` at a point `Z(y)` with
  `det DY ≠ 0`, then the flux density of `a′` through the hypersurface `Y ∘ Z` at `y` is that of `a`
  through `Z`. For `Y = X(t, ·)`, `a = a(0, ·)`, `a′ = a(t, ·)` and `Z(y) ∈ U`, the first hypothesis
  of the second target is the first target, and `det DX(t, z) > 0` is the third target of §2.1. So
  the flux through a hypersurface in `U` that moves with the flow is constant. The equation is
  `∂ₜa = curl(u × a)` if `n = 3` and `div a = 0`. For incompressible flow the first target is
  Majda–Bertozzi, Lemma 1.4, pp. 21–22. The present form has no condition on the divergence of `u`
  or `a`. In magnetohydrodynamics such a field is called frozen into the fluid, and the second
  target is the conservation of magnetic flux (Freidberg, §3.5, pp. 51–53).

*Proof route.* By §2.1, `∂ₜJ = J div u` and `J > 0`, and `∂ₜDX = Du · DX` as in its proof. Both
sides of the first formula, as functions of `t`, solve the linear equation `y' = Du(t, X) y` if the
differential equation holds, and are equal at `t = 0`. Conversely differentiate the formula and
divide by `J`. The second target is the multiplicativity of the determinant.

*Needs:* §2.1; Mathlib `ODE_solution_unique_of_mem_Ioo`, `Matrix.det_mul`; Tau Ceti
`Analysis/Calculus/ParametricFDeriv/Velocity`.

**Checks.**
- The linear flow `X = (z₁ + tz₂, z₂)` with `a(0) = (0, 1)`: `a = (t, 1)`, and
  `∂ₜa = (a · ∇)u = (1, 0)`.
- `u = x` and a constant `a(0)` in `ℝ³`: `a = e^{−2t} a(0)`, while areas grow with `e^{2t}`.
- Without the determinant the second example would give `e^{t} a(0)`, and the flux would not be
  conserved.

## Layer 4: level sets

In the second target of §4.1 and in §4.2, `Φ⁻¹[α, β]` is compact and contained in an open set `Ω` on
which `Φ` is of class `C¹`. In the first target of §4.1 and in §4.3, `Φ` depends on `t ∈ S`, the
sets `Φ(t, ·)⁻¹[α, β]` are contained in one compact set `K`, and the *shell*, the set of all
`(t, x)` with `Φ(t, x) ∈ [α, β]`, is contained in an open set `Ω` on which `Φ` is of class `C¹`. The
shell is closed in `S × E`; in §4.3 this follows from the continuity of `Φ` on `S × E`, and for
fixed `Φ` from the compactness of `Φ⁻¹[α, β]`. A level `c` is *regular* if `∇Φ ≠ 0` at all points
where `Φ = c`. Other levels between `α` and `β` may contain critical points.

### 4.1 Integrals over level sets and sublevel sets

- **Continuity** (`continuousAt_levelIntegral`): let `Φ(t, x)` and `f(t, x)` depend on `t`, with `f`
  continuous. If `c ∈ (α, β)` is a regular level of `Φ(t, ·)`, then
  `(t, c) ↦ levelIntegral Φ_t f_t c` is continuous at `(t, c)`.
- **Sublevel sets** (`hasDerivAt_integral_sublevel`): if `f` is continuous on `Ω` and `c ∈ (α, β)`
  is a regular level, the derivative of `∫_{α < Φ < c} f dx` at `c` is `levelIntegral Φ f c`.
- **Whole sublevel sets** (prose): if `{Φ ≤ β}` is compact and contained in `Ω`, the derivative of
  `∫_{Φ < c} f dx` at `c` is the same, since `{Φ < c}` is the disjoint union of the compact set
  `{Φ ≤ α}`, which does not depend on `c`, and `{α < Φ < c}`.

For `f = 1` this is the derivative `V'` of the enclosed volume (D'haeseleer et al., §4.9, pp.
85–90).

*Proof route.* Near a point of the level set one coordinate `x_j` has `∂_jΦ ≠ 0`, and the level sets
of `Φ_s`, for `(s, c')` near `(t, c)`, are graphs of functions that depend continuously, with their
first derivatives, on `(s, c')`. Limits of points on nearby level sets are in the shell, since it is
closed, so in `Ω`, where `Φ` is continuous, and they are on the given level set. By compactness
finitely many such neighbourhoods cover all level sets near the given one. With a partition of unity
and the area formula for graphs the integral is a finite sum of integrals over fixed sets with
continuous integrands. For the second target the coarea formula, whose Jacobian for a real function
is `|∇Φ|` by Tau Ceti's `ContinuousLinearMap.normDet_adjoint_eq_norm`, gives the integral of
`levelIntegral Φ f` over an interval near `c`. This determines the derivative only at almost every
level; the continuity in the first target gives it at the given regular level.

*Needs:* Mathlib `HasStrictFDerivAt.implicitFunction`, `SmoothPartitionOfUnity`,
`intervalIntegral.integral_hasDerivAt_right`; Tau Ceti `MeasureTheory/Function/AreaFormula/Graph`,
`MeasureTheory/Function/Coarea/Integral`, `Analysis/InnerProductSpace/NormDet/Basic`.

**Checks.**
- `Φ = |x|²` in `ℝ³`: the volume is `(4π/3) c^{3/2}`, and `4πc/(2√c) = 2π√c` is its derivative. The
  critical point `0` lies below every level `c > 0` and does no harm.
- `Φ = x²/4 + y²`: the area is `2πc`, and a quadrature of `1/|∇Φ|` over the ellipse `c = 1.7` gives
  `6.283185`.
- The plain area `4πc` of the sphere is not the derivative of the volume in the first example. The
  factor `1/|∇Φ|` is needed.
- `Φ = |x|²` in `ℝ²` at `c = 0`: the area `πc` has the right derivative `π`, but the level set is a
  point and the integral over it is zero. The level `c` must be regular.

### 4.2 Derivative of a flux

In both targets `c ∈ (α, β)` is a regular level.

- **Flux through level sets** (`hasDerivAt_levelIntegral_inner`): if `a` is of class `C¹` on `Ω`,
  the derivative of `c ↦ levelIntegral Φ (a · ∇Φ) c` is `levelIntegral Φ (div a) c`.
- **Tangential fields** (`levelIntegral_inner_gradient_eq_zero`): if `b` is of class `C¹` on `Ω`
  with `div b = 0` and `b · ∇Φ = 0` there, then `levelIntegral Φ (b · ∇h) c = 0` for every `h` of
  class `C¹` on `Ω`.

With `V' = levelIntegral Φ 1` and `⟨f⟩ = levelIntegral Φ f / V'` the first target is
`⟨div a⟩ = (1/V') d/dc (V' ⟨a · ∇Φ⟩)` (D'haeseleer et al., (4.9.24)–(4.9.26), p. 90). The second
says that the average of a derivative along the field `b` is zero ((4.9.32)–(4.9.33), p. 92, there).

*Proof route.* Let `χ` be smooth with compact support near `c`. The field `χ(Φ) a` has compact
support and is of class `C¹`, so `∫ div(χ(Φ) a) = 0`. By the coarea formula this says that near `c`
the function `levelIntegral Φ (a · ∇Φ)` has the weak derivative `levelIntegral Φ (div a)`. Both are
continuous by §4.1, and a function with a weak derivative is a primitive of it, so the derivative is
classical. For the second target take `a = hb`, whose flux is zero and whose divergence is `b · ∇h`.

*Needs:* §4.1; Tau Ceti `MeasureTheory/Function/Coarea/Integral`,
`MeasureTheory/Integral/DivergenceTheorem/CompactSupport`, `Analysis/Sobolev/WeakDeriv/Interval`.

**Checks.**
- Negative control for the range of `c`: for `E = ℝ`, `Φ(x) = x`, `α = −1`, `β = 1`, `Ω = (−2, 2)`
  and `a(x) = |x − 3|`, which is of class `C¹` on `Ω`, `levelIntegral Φ (a · ∇Φ) c = a(c)` has no
  derivative at the regular level `c = 3`.
- `Φ = |x|²` in `ℝ³` and `a(x) = x`: the flux is `4πc^{3/2}`, with the derivative `6π√c = 3 · 2π√c`.
- `a = x/|x|³` with `Ω = ℝ³ ∖ {0}` and `α > 0`: the flux is `4π` at every level, and `div a = 0`.
- In the plane, `b = (−y, x)` and `h = x`: the integral of `−y` over a circle is zero.
- `b = (1 + x)(−y, x)` is tangential, but `div b = −y`. For `h = y` the integral is `πc/2`, not
  zero. The divergence condition is needed.

### 4.3 Moving level sets

In both targets `Φ` depends on `t` and is continuous on `S × E`.

- **Sublevel sets** (`hasDerivAt_integral_moving_sublevel`): let `{Φ(t, ·) ≤ β} ⊆ K` for `t ∈ S`,
  let `Ω` contain all `(t, x)` with `t ∈ S` and `Φ(t, x) ≤ β`, and let `c < β` be a regular level at
  the time `t`. For `ρ` and `Γ` of class `C¹` the derivative of `∫_{Φ < c} ρ dx` is the integral of
  `∂ₜρ + div Γ` over the same set, minus `levelIntegral Φ (Γ · ∇Φ + ρ ∂ₜΦ) c`.
- **Balance between two moving levels** (`hasDerivAt_integral_moving_shell`): if only
  `{α ≤ Φ(t, ·) ≤ β} ⊆ K`, the derivative of `∫_{c₁ < Φ < c₂} ρ dx` is the integral of `∂ₜρ + div Γ`
  over the same set, minus the difference between `c₂` and `c₁` of
  `levelIntegral Φ (Γ · ∇Φ + ρ ∂ₜΦ)`, for two regular levels `c₁ ≤ c₂` in `(α, β)`.

The level sets move with the normal velocity `−∂ₜΦ/|∇Φ|`, so the last term is the flux relative to
them. No velocity field that carries the level sets has to be chosen.

*Proof route.* For smooth `χ` with derivative supported near the given levels differentiate
`∫ χ(Φ(t, x)) ρ dx`, where `χ(Φ)ρ`, extended by zero, is of class `C¹` because the shell is closed,
use `∂ₜ χ(Φ) = χ'(Φ) ∂ₜΦ` and `∫ div(χ(Φ) Γ) = 0`, and write the terms with `χ'(Φ)` by the coarea
formula as `∫ χ'(c) levelIntegral Φ (…) c dc`. Integrate in `t` and let `χ` tend to an indicator
function. The levels near a given one stay regular for times near `t`, and by §4.1 the integrands on
them are continuous in `(t, c)`. The integral of `∂ₜρ + div Γ` over the moving set is continuous in
the time by dominated convergence, since the regular level sets are null sets. So the limit is the
integrated form of the statement, with a continuous integrand.

*Needs:* §4.1; Tau Ceti `MeasureTheory/Function/Coarea/Integral`,
`MeasureTheory/Integral/DivergenceTheorem/CompactSupport`.

**Checks.**
- `Φ = |x|²/t²` in `ℝ²` for `t > 0`, `ρ = 1` and `Γ = 0`: the area of `{Φ < c}` is `πct²`. As
  `∂ₜΦ = −2c/t` and `levelIntegral Φ 1 = πt²`, the right side is `2πct`.
- `Φ` and `ρ` independent of `t`: the formula is the divergence theorem on the shell.
- Without `ρ ∂ₜΦ` the first example would give zero.

## Layer 5: families of tori in periodic coordinates

### 5.1 Volume and flux

- **Volume** (`hasDerivAt_volume_shell`): for `r` in an open interval `I` let `X(r, z)` be of class
  `C¹`, with `J ≥ 0` and injective on `I × [0, 1)ⁿ`. Let `r₀ < r` in `I`. The volume of the image of
  `(r₀, r] × [0, 1)ⁿ` has the derivative `∫ J dz` in `r`, which is called `V'(r)`. Here `J` is
  `shellJacobian X r z`, the determinant with the rows `∂ᵣX, ∂₁X, …, ∂ₙX`.
- **Flux** (`hasDerivAt_flux_shell`): if `X` is a motion in the variable `r` in the sense of the
  Conventions and is periodic in `z`, the derivative in `r` of the flux of `a` through the surface
  `r` is `∫ J (div a)∘X dz`, without conditions on `J`.

The second target
does not need that the surfaces are level sets, and it remains true where `J` vanishes.

- **Averages** (prose): at a point where `J ≠ 0` the map `(r, z) ↦ X(r, z)` has a local inverse of
  class `C¹`, `∇r` is the gradient of its first component, and the flux density of `a` is
  `J a · ∇r`. If `J ≠ 0` for all `z`, then `V' = ∫ J dz ≠ 0`, since `J` is continuous. Put
  `⟨f⟩ = (1/V') ∫ J f∘X dz`. Then the flux of `a` is `V' ⟨a · ∇r⟩`, and the second target is the
  formula for `⟨div a⟩` of §4.2 (Jardin, §6.2.2, p. 154).

*Proof route.* The volume is a change of variables and Fubini's theorem. The flux is §3.2 with `r`
in place of the time, since the determinant with the rows `(div a) ∂ᵣX, ∂₁X, …` is `J div a`.

*Needs:* §3.2; Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`,
`intervalIntegral.integral_hasDerivAt_right`.

**Checks.**
- Circles `r(cos 2πz, sin 2πz)`, `r > 0`: `J = 2πr`, and for `a(x) = x` the flux `2πr²` has the
  derivative `4πr`.
- Circular tori with the axis radius `3` and `0 < r < 3`: `V' = 12π²r`, and the volume is `6π²r²`.
- For the same tori with the angles in the order (poloidal, toroidal) the determinant is
  `−r(3 + r cos θ)`, up to the factor from the period one. The order of the angles must be chosen so
  that `J > 0`; the formula for the flux holds for both orders.

### 5.2 Balance laws on moving surfaces

Let `X(t, r, z)` be of class `C²` with `(t, r)` in an open set `O`, periodic in `z`, and let `ρ` and
`Γ` be of class `C¹`. Write `F(t, r)` for the flux of `Γ − ρẊ` through the surface `r`
(`relativeFlux`), the flux relative to the moving surface. The time derivative `Ẋ` is taken with `r`
and `z` fixed. No condition on `J` is needed in the first two targets.

- **Averaged balance** (`deriv_add_deriv_eq_of_moving_shell`): both derivatives in the following
  formula exist, and `∂ₜ ∫ Jρ dz + ∂ᵣF = ∫ J (∂ₜρ + div Γ) dz`.
- **Balance between two surfaces** (`hasDerivAt_content_moving_shell`): if `(t, r) ∈ O` for all `r`
  between `r₀` and `r₁`, the derivative in `t` of the content `∫_{r₀}^{r₁} ∫ Jρ dz dr` is
  `∫_{r₀}^{r₁} ∫ J (∂ₜρ + div Γ) dz dr − (F(t, r₁) − F(t, r₀))`.
- **Averages** (prose): let `∂ₜρ + div Γ = S`. If `J ≠ 0` for all `z`, the first target is
  `∂ₜ(V' ⟨ρ⟩) + ∂ᵣ(V' ⟨(Γ − ρẊ) · ∇r⟩) = V' ⟨S⟩`, with `∇r` and the averages as in §5.1. The form
  with determinants holds also where these are not defined.
- **Surfaces that enclose a fixed content** (prose): let the family be such that the content between
  `r₀` and `r₁` does not depend on the time. Then `F(t, r₁) = F(t, r₀) + ∫_{r₀}^{r₁} ∫ J S dz dr`.
  Let `F(t, r₀) = 0`, for example because the surface `r₀` is degenerate and has the flux density
  zero. Then `F(t, r₁) = 0` if and only if the integral of the source between the two surfaces is
  zero. So with a source the relative flux through a surface with fixed content need not vanish.

In plasma physics these are the transport equations of a toroidal plasma, Jardin, (6.25)–(6.28), p.
154, with the source of particles in (6.26). Jardin's choices (6.31)–(6.33), p. 155, prescribe the
relative velocity. The choice (6.33), that the averaged relative flux of the mass is zero, keeps the
enclosed mass fixed if there is no source of mass.

*Proof route.* For the first target integrate the conservation form of §1.2, with the coordinates
`(r, z)`, over the periods of `z`. For the second integrate the first over `r`. The derivative
`∂ₜ ∫ Jρ dz` is continuous in `(t, r)`, and `[r₀, r₁]` is compact, so one may differentiate under
the integral.

*Needs:* §§1.2 and 5.1; Mathlib `MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`.

**Checks.**
- Circles of radius `tr`, `t, r > 0`, `ρ = 1` and `Γ = 0`: `∫ J dz = 2πt²r`, the flux of `−Ẋ` is
  `−2πtr²`, and `4πtr − 4πtr = 0`.
- Without the velocity of the surfaces the same example leaves `4πtr`.
- `X` independent of `t`: the formula is the second target of §5.1 for `Γ`.
- Fixed circles `r(cos 2πz, sin 2πz)`, `ρ = 1`, `Γ(x) = x` and `S = 2`, with `r₀ = 0`: the content
  `πr²` is constant, `F(t, 0) = 0`, and `F(t, r) = 2πr²` is the integral of `S` over the disk. The
  relative flux is not zero.
- Circles of radius `e^{t/2}√(r/π)`, `r > 0`, with `ρ = e^{−t}` and `Γ = 0`: the content between
  `r₀` and `r₁` is `r₁ − r₀`, `S = −e^{−t}`, and `F(t, r) = −r`. The difference
  `F(t, r₁) − F(t, r₀)` and the integral of `J S` between the two circles are both `r₀ − r₁`.

## Downstream consumers

- Fluid mechanics: conservation laws in moving volumes (§2.1), and circulation along moving loops
  for fields that need not solve the Euler equations (§3.2).
- Ideal magnetohydrodynamics, whose equations are in FluidMechanicsAndKineticTheoryDictionary §2.2
  and QuasilinearHyperbolicSystems §5.3: conservation of magnetic flux through surfaces that move
  with the plasma (§§3.2, 3.3).
- Toroidal plasmas: surface averages and one-dimensional transport equations (§§4.2, 4.3, 5.1, 5.2).
- Elasticity: the Piola transform for the equations in the reference configuration (§1.1).
- Numerical methods on moving grids: the conservation form of §1.2.

## Scope and ownership

This roadmap owns the Piola transform for maps that are not affine, balance laws in moving
coordinates, the derivatives of integrals over moving domains, of forms over moving cubes and tori,
and over regular level sets, and the averaged balance laws of Layer 5. It does not own the
following.

- Piola's identity is Tau Ceti's (`Analysis/Calculus/FDeriv/Adjugate`), as are the transform for
  affine maps (`MeasureTheory/Integral/DivergenceTheorem/Affine`) and the derivative of the pullback
  of a form along a flow on a manifold (`Geometry/Manifold/DifferentialForm/Flow/TimeDependent`).
- The derivative of the measure of `{Φ > c}` at almost every level is Tau Ceti's
  (`MeasureTheory/Function/Coarea/DistributionFunction`). §4.1 is about every regular level, about
  integrals of a continuous function, and about continuity in the level and the time.
- The coarea formula, the perimeter of regular superlevel sets of `C¹` functions, and the divergence
  theorem on Lipschitz domains are GeometricMeasureTheory §§2.4, 4.3 and 6.2.
- Liouville's formula and the continuity equation for a density are FlowMatching §§1.2–1.4. Tau Ceti
  has Liouville's formula for the flow of a Lipschitz field on the whole space
  (`Dynamics/Flow/Volume`). In §2.1 the motion is given on open sets, need not be a flow, and may
  have a determinant that vanishes, and the theorem is for one integrand and one moving set.
- The Lie derivative of forms along flows and Stokes' theorem on manifolds are DifferentialGeometry,
  Layers 3 and 5. The targets here are for parametrized sets in a normed space, for motions that
  need not be flows and fields of class `C¹`.
- The vorticity equation, Cauchy's formula and Kelvin's theorem for solutions of the Euler equations
  are IncompressibleFluids §6.1, and Tau Ceti has them (`Analysis/PDE/Incompressible/Circulation`,
  `Analysis/PDE/Incompressible/CauchyFormula`). Here the fields need not solve these equations.
- The divergence as `d` in degree `n − 1` and the pullback of Sobolev forms are
  SobolevDifferentialForms §§3.6 and 4.1. The first variation of area and volume is
  RiemannianGeometry.
- Existence of coordinates in which given surfaces are nested tori is not treated.

## Exact supplier contracts

### From Mathlib

- `Matrix.adjugate`, `Matrix.mul_adjugate`, `Matrix.det_mul`, `ContDiffAt.isSymmSndFDerivAt`,
  `ODE_solution_unique_of_mem_Ioo`, `gradient`, `extDeriv`, `ContDiffBump`,
  `HasStrictFDerivAt.implicitFunction`, `SmoothPartitionOfUnity`,
  `MeasureTheory.Measure.euclideanHausdorffMeasure`.
- `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
  `MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`,
  `intervalIntegral.integral_hasDerivAt_right`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`.

### From Tau Ceti

- `Analysis/Calculus/FDeriv/Adjugate`: Piola's identity,
  `Matrix.sum_fderiv_adjugate_eq_zero_of_comm` (§1.1).
- `Analysis/Calculus/FDeriv/Matrix`: the divergence of a matrix with divergence-free columns times a
  vector field, `Matrix.sum_fderiv_mulVec_eq_trace_of_sum_fderiv_eq_zero` (§1.1).
- `Analysis/Calculus/FDeriv/Det/Basic`: Jacobi's formula, singular matrices included,
  `Matrix.fderiv_det_apply_adjugate` (§§1.2, 2.1).
- `Analysis/Calculus/ParametricFDeriv/Velocity`: the time derivative of the spatial derivative of a
  family with a velocity of class `C¹`, `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity`
  (§§2.1, 3.3).
- `Analysis/InnerProductSpace/NormDet/Basic`: the Jacobian of a real function in the coarea formula,
  `ContinuousLinearMap.normDet_adjoint_eq_norm` (§4.1).
- `MeasureTheory/Function/AreaFormula/Graph`: the area formula for graphs (§4.1).
- `MeasureTheory/Integral/DivergenceTheorem/CompactSupport`: the integral of the divergence of a
  field with compact support is zero, in coordinates of an orthonormal basis (§§4.2, 4.3).
- `Analysis/Sobolev/WeakDeriv/Interval`: a function with an integrable weak derivative is a
  primitive of it (§4.2).
- `MeasureTheory/Function/Coarea/Integral`: the coarea formula with an integrable weight on the
  regular part,
  `MeasureTheory.integral_normDet_adjoint_fderiv_smul_eq_integral_setIntegral_fiber` (§§4.1–4.3).

## Beyond this roadmap

- Level sets with nondegenerate critical points, where `V'` may be discontinuous or have a
  logarithm.
- Moving domains of low regularity, and the transport theorem for sets of finite perimeter.
- The same theorems on Riemannian manifolds, and for integrals over chains.

## Prior formalization

The Lean project lean-plasma (Braams, Apache 2.0), at commit `800389f`, proves the following without
`sorry`.

- `Alpha/Mathematics/ForMathlib/PiolaIdentity`: the derivatives of determinants and inverses along a
  path, and the Piola transform where the derivative is invertible.
- `Alpha/Mathematics/ForMathlib/FlowCarriedField`: one direction of the first target of §3.3.
- `Alpha/Plasma/MagneticSurface/SurfaceDivergence`: the conservation form of §1.2, the second target
  of §5.1 and the first target of §5.2 in dimension three, for periodic charts.
- `Alpha/Plasma/MagneticSurface/SurfaceVolume`: the first target of §5.1 in dimension three.

Piola's identity in Tau Ceti is adapted, according to its file, from the KLS formalization in Lean.

## References

- A. J. Chorin and J. E. Marsden, *A Mathematical Introduction to Fluid Mechanics*, third edition,
  Springer, 1993; §§1.1, 1.2.
- P. G. Ciarlet, *Linear and Nonlinear Functional Analysis with Applications*, SIAM, 2013; §7.1.
- W. D. D'haeseleer, W. N. G. Hitchon, J. D. Callen and J. L. Shohet, *Flux Coordinates and Magnetic
  Field Structure*, Springer, 1991; §4.9.
- T. Frankel, *The Geometry of Physics*, second edition, Cambridge University Press, 2004; §4.3.
- J. P. Freidberg, *Ideal MHD*, Cambridge University Press, 2014; §3.5.
- S. C. Jardin, *Computational Methods in Plasma Physics*, CRC Press, 2010; §6.2.
- A. J. Majda and A. L. Bertozzi, *Vorticity and Incompressible Flow*, Cambridge University Press,
  2002; §§1.3, 1.6.
- Z. Martinec, *Principles of Continuum Mechanics*, Birkhäuser, 2019; §2.3.
