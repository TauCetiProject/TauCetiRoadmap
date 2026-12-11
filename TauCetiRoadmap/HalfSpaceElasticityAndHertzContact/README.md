# Roadmap: half-space elasticity and Hertz contact

**Summary.** This roadmap proves the classical explicit solutions of isotropic linear elasticity
in all of space and in a half-space, and Hertz's theory of elastic contact built on them. The
material has Lamé constants `λ`, `μ`; the body is the open half-space `x₂ > 0` of `ℝ³` (the
half-plane `x₁ > 0` in the plane problem). A displacement `u` is in equilibrium when
`μ Δu + (λ + μ) ∇(div u) = 0`; its stress is `λ (div u) I + μ (∇u + ∇uᵀ)`. The theorems of
Layers 1–3 assume only that the constants they divide by are nonzero (`μ ≠ 0`, and `λ + μ ≠ 0` or
`λ + 2μ ≠ 0`), true for every physical material (`μ > 0`, `3λ + 2μ > 0`).

Headline theorems:

- **Kelvin's point force.** The displacement
  `((λ + 3μ) F/‖x‖ + (λ + μ) ⟪F, x⟫ x/‖x‖³)/(8πμ(λ + 2μ))` solves
  `μ Δu + (λ + μ) ∇(div u) + F δ₀ = 0` in the sense of distributions on `ℝ³`.
- **Point loads.** Boussinesq's displacement for a normal load `P` and Cerruti's for a
  tangential load `Q` at the origin of the boundary solve the Navier equations in the open
  half-space, are `O(1/‖x‖)`, leave the boundary free of traction off the origin, and transmit the
  load across every plane `x₂ = c > 0`. Flamant's plane line load gives the radial stress
  `−(2P/π) x₁ xᵢxⱼ/‖x‖⁴`.
- **Distributed pressure.** For a bounded measurable pressure `p` of compact support, the
  superposition of Boussinesq's solutions solves the Navier equations, has boundary traction
  `−p e₂` where `p` is continuous, and boundary normal displacement `θ ∫ p(y)/‖x − y‖ dy`, with
  `θ = (λ + 2μ)/(4πμ(λ + μ)) = (1 − ν²)/(πE)`.
- **Hertz.** On a closed ellipse with semi-axes `a₀, a₁ > 0`, the potential
  `∫ √(1 − y₀²/a₀² − y₁²/a₁²)/‖x − y‖ dy` is a quadratic in `x` with Carlson-integral
  coefficients, `(π²/(4a))(2a² − ‖x‖²)` on a disc of radius `a`. Hence, for `R ≠ 0`, the
  elliptical pressure on a disc of radius `a > 0` carries a load `F` and closes a gap `‖x‖²/(2R)`
  by an approach `δ`
  under compliance `θ` exactly when `a³ = 3πθFR/4`, `δ = a²/R` and the peak pressure is
  `3F/(2πa²)`. A flat punch has constant potential `π²`, and Hertz's law of impact gives the
  duration of a collision.

The roadmap builds on EllipticSystemsAndElasticity, whose Lamé operator it uses and whose
fundamental solution of the Lamé system gives the distributional identity of Kelvin's solution;
on Tau Ceti's Newtonian kernel and Carlson integrals; and on EllipsoidalFiguresOfEquilibrium,
whose interior potential of a homogeneous ellipsoid becomes Hertz's identity when the ellipsoid is
flattened. Korn's inequalities, the Lamé system on bounded domains and Betti's reciprocity belong
to EllipticSystemsAndElasticity and are not used here.

Layer 1 defines the stress, takes the Navier (Lamé) operator from EllipticSystemsAndElasticity and
proves Kelvin's solution. Layer 2 treats the point loads of Boussinesq, Cerruti and Flamant.
Layer 3 superposes Boussinesq's solution over a distributed pressure. Layer 4 is Hertz's theory:
the elliptical pressure, the contact law, the flat punch and impact.

## Conventions

- `Eⁿ = EuclideanSpace ℝ (Fin n)`, coordinates `x 0, x 1, …` written `x₀, x₁, …`, `eᵢ` the
  coordinate vectors. The body is `{x ∈ E³ | x₂ > 0}` (and `{x ∈ E² | x₁ > 0}` in 2.3); its
  boundary plane is identified with `E²` through `liftPoint y c = (y₀, y₁, c)`, and in the plane
  problem `liftPoint₂ t c = (t, c)`.
- `partialDeriv f j x` is `fderiv ℝ f x (eⱼ)`, written `∂ⱼf(x)`; `divergence u = ∑ᵢ ∂ᵢuᵢ`;
  `stress λ μ u x i j` is `σᵢⱼ = λ (div u) δᵢⱼ + μ (∂ⱼuᵢ + ∂ᵢuⱼ)`. In Lean `λ` is written `lam`.
- The Navier operator is EllipticSystemsAndElasticity's Lamé operator `lameOperator` (§4.4 there):
  `lameOperator λ μ u x i = μ ∑ₐ D²u(x)[eₐ, eₐ]ᵢ + (λ + μ) ∑_b D²u(x)[eᵢ, e_b]_b`, read from
  the second derivative `iteratedFDeriv ℝ 2 u x`. Where `u` is `C²` near `x` this is
  `μ Δuᵢ(x) + (λ + μ) ∂ᵢ(div u)(x)`, with `Δ` Mathlib's Laplacian (`Laplacian.laplacian`, the
  instance `InnerProductSpace.instLaplacian`) (§1.1). Every statement below evaluates it only at
  points where the same statement asserts, or assumes, that the field is smooth.
- `σ(x) e₂`, the vector with components `σᵢ₂`, is the force per unit area that the material on
  the side `x₂ > c` exerts across the plane `x₂ = c` on the material on the side `x₂ < c`. A
  normal pressure `p ≥ 0` on the boundary pushes into the body, along `+e₂`, and the boundary
  condition is `σ e₂ = −p e₂`. Equilibrium of the slab `0 < x₂ < c` under a load `P e₂` at the
  origin therefore requires `∫ σ(y, c) e₂ dy = −P e₂`.
- `θ = contactCompliance λ μ = (λ + 2μ)/(4πμ(λ + μ))`. In terms of Young's modulus
  `E = μ(3λ + 2μ)/(λ + μ)` and Poisson's ratio `ν = λ/(2(λ + μ))`, `θ = (1 − ν²)/(πE)`; for two
  bodies the effective modulus `E*` of the engineering literature is `1/(π(θ₁ + θ₂))`.
- `surfacePotential p x = ∫ p(y)/‖x − y‖ dy` over `E²` (Lebesgue measure); the integrand is `0` at
  `y = x`, a null set.
- `hertzProfile a₀ a₁ y = √(1 − y₀²/a₀² − y₁²/a₁²)`. `Real.sqrt` is `0` on negative numbers, so
  this is the elliptical profile on the closed ellipse and `0` outside it.
  `flatPunchProfile a y` is `(a² − ‖y‖²)^(−1/2)` on the open disc `‖y‖ < a` and `0` outside.
- `R_F` and `R_D` are Tau Ceti's `Complex.carlsonRF` and `Complex.carlsonRD`, used at real
  nonnegative arguments with at most one zero, where they are the convergent integrals
  `R_F(x, y, z) = (1/2) ∫₀^∞ ((t + x)(t + y)(t + z))^(−1/2) dt` and
  `R_D(x, y, z) = (3/2) ∫₀^∞ ((t + x)(t + y))^(−1/2) (t + z)^(−3/2) dt` with positive real
  integrands; the statements take real parts.
- `∞` in `ContDiffOn ℝ ∞` is smoothness of every finite order. Integrals are Bochner integrals;
  every integral identity whose integrand is not obviously integrable states integrability.

## Layer 1: isotropic elasticity and Kelvin's solution

### 1.1 The Navier operator and the stress

Definitions: `partialDeriv`, `divergence`, `stress` (Conventions). They are stated on `Eⁿ` for
every `n`, so that the plane problem of 2.3 uses the same stress, and EllipticSystemsAndElasticity's
`lameOperator`, on `EuclideanSpace ℝ ι` for every finite `ι`, is the Navier operator for `ι = Fin 3`
and `ι = Fin 2` alike.

Prove: if `u : Eⁿ → Eⁿ` is `C²` near `x` (`ContDiffAt ℝ 2 u x`), then
`lameOperator λ μ u x i = μ Δ(fun y ↦ u y i)(x) + (λ + μ) partialDeriv (divergence u) i x`. Route:
the Laplacian is `∑ₐ D²f(x)[eₐ, eₐ]`
(`InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis` with `EuclideanSpace.basisFun`),
and the `i`-th coordinate commutes with the second derivative
(`ContinuousLinearMap.iteratedFDeriv_comp_left`); near `x`, `divergence u y = ∑_b Du(y)[e_b]_b`, and
the derivative of this at `x` along `eᵢ` is `∑_b D²u(x)[eᵢ, e_b]_b` (`iteratedFDeriv_two_apply`).
The Laplacian is the one of `TauCeti.integral_laplacian_mul_newtonianKernel`, and the computations
below use these coordinate forms, with second derivatives commuting
(`ContDiffAt.isSymmSndFDerivAt`). `divergence u x` is the trace of `fderiv ℝ u x` written in
coordinates; pinned Tau Ceti has that trace for test vector fields (`TestFunction.divergenceCLM`),
as the trace of the velocity gradient `TauCeti.Stokes.velocityGradient` of a field on `ι → ℝ`, and
as the Riemannian divergence of a manifold (`TauCeti.Manifold.divergence`).

*Needs:* EllipticSystemsAndElasticity §4.4; Mathlib
`InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`, `EuclideanSpace.basisFun`,
`ContinuousLinearMap.iteratedFDeriv_comp_left`, `iteratedFDeriv_two_apply`.

### 1.2 Kelvin's solution

For `μ ≠ 0`, `λ + 2μ ≠ 0` and `F ∈ E³`, the displacement
`kelvin λ μ F x = (1/(8πμ(λ + 2μ))) ((λ + 3μ) F/‖x‖ + (λ + μ) ⟪F, x⟫ x/‖x‖³)` satisfies:

- it is smooth on `E³ ∖ {0}` and `lameOperator λ μ (kelvin λ μ F) x i = 0` for `x ≠ 0`;
- `‖x‖ ‖kelvin λ μ F x‖ ≤ C` for some `C` and all `x`;
- for every smooth compactly supported `φ : E³ → E³`,

```text
∫ ∑ᵢ kelvinᵢ(x) (μ Δφᵢ + (λ + μ) ∂ᵢ div φ)(x) dx = −⟪F, φ(0)⟫        (kelvin_solution)
```

that is, `μ Δu + (λ + μ) ∇(div u) + F δ₀ = 0` in the sense of distributions (the Navier operator
is formally self-adjoint). (Love, Art. 130, equation (12), for the formula.) The distributional
identity is the case `d = 3` of EllipticSystemsAndElasticity §4.4, summed against `F`; the
smoothness, the Navier equations off the origin and the decay are proved here.

Route. Write `r = ‖x‖`, `N = 1/(4πr)` (`TauCeti.newtonianKernel_three`),
`ψ = ⟪F, x⟫/r` and `c = (λ + μ)/(8πμ(λ + 2μ))`. Differentiating, `∇ψ = F/r − ⟪F, x⟫ x/r³`, so
`kelvin = F N/μ − c ∇ψ` off the origin (the coefficients of `F/r` agree because
`1/(4πμ) − c = (λ + 3μ)/(8πμ(λ + 2μ))`, those of `⟪F, x⟫ x/r³` because both are `c`). Smoothness off
the origin and the bound with `C = (|λ + 3μ| + |λ + μ|) ‖F‖/(8π|μ||λ + 2μ|)` are immediate. Off the
origin `ΔN = 0` and `Δψ = ∂_F Δr = ∂_F(2/r) = 8π ∂_F N`, where `∂_F` is the derivative along `F`.
For a gradient, `μ Δ∇h + (λ + μ) ∇Δh = (λ + 2μ) ∇Δh`; for `F N`,
`μ Δ(F N) + (λ + μ) ∇ div(F N) = (λ + μ) ∇∂_F N`. So the Navier operator of `kelvin` is
`((λ + μ)/μ − 8πc(λ + 2μ)) ∇∂_F N = 0`.

For the distributional identity, let `Γ` be EllipticSystemsAndElasticity's `kelvinMatrix λ μ` at
`ι = Fin 3`. Its normalization is `sphereArea (Fin 3) = 3 vol(B₁) = 4π`
(`EuclideanSpace.volume_ball_fin_three`), and `‖x‖^(2 − 3) = 1/‖x‖`, so
`kelvin λ μ F x = Γ(x) F` at every `x`, the origin included, where both sides are `0`. The
integrand is therefore `∑ⱼ Fⱼ ∑ᵢ Γᵢⱼ(x) (Lφ)ᵢ(x)` with `L` the Lamé operator. Each `Γᵢⱼ` is
measurable with `|Γᵢⱼ(x)| ≤ (|λ + 3μ| + |λ + μ|)/(8π|μ||λ + 2μ| ‖x‖)`, a constant times
`newtonianKernel 3`, hence locally integrable (`TauCeti.locallyIntegrable_newtonianKernel`,
`MeasureTheory.LocallyIntegrable.mono`), and `(Lφ)ᵢ` is continuous with compact support, so every
product is integrable
(`MeasureTheory.LocallyIntegrable.integrable_smul_right_of_hasCompactSupport`).
`MeasureTheory.integral_finsetSum` and
`TauCetiRoadmap.EllipticSystemsAndElasticity.kelvin_fundamentalSolution` (for `2 ≤ card ι`,
`μ ≠ 0`, `λ + 2μ ≠ 0` and smooth compactly supported `φ`, `∫ ∑ᵢ Γᵢⱼ (Lφ)ᵢ = −φⱼ(0)`) give
`∑ⱼ Fⱼ (−φⱼ(0)) = −⟪F, φ(0)⟫`.

*Needs:* §1.1; EllipticSystemsAndElasticity §4.4; Tau Ceti `TauCeti.newtonianKernel_three`,
`TauCeti.locallyIntegrable_newtonianKernel`; Mathlib `EuclideanSpace.volume_ball_fin_three`,
`MeasureTheory.LocallyIntegrable.mono`,
`MeasureTheory.LocallyIntegrable.integrable_smul_right_of_hasCompactSupport`,
`MeasureTheory.integral_finsetSum`.

**Checks.**

- The hypotheses are needed: for `μ = 0` (or `λ + 2μ = 0`) the factor `(8πμ(λ + 2μ))⁻¹` is `0` in
  Lean, `kelvin` is `0`, and the left side is `0 ≠ −⟪F, φ(0)⟫` whenever `⟪F, φ(0)⟫ ≠ 0`.
- For `λ + μ = 0` the displacement is `F/(4πμ r)`, the Lamé operator of `φ` is `μ Δφ`, and the
  identity is `TauCeti.integral_laplacian_mul_newtonianKernel` (`n = 3`) for `⟪F, φ⟫`.

### Examples

- For `F = e₂` and `x = t e₂`, `t > 0`, the displacement is
  `((λ + 3μ) + (λ + μ))/(8πμ(λ + 2μ)t) e₂ = e₂/(4πμt)`, independent of `λ`.

### Dependencies

§1.1 and §1.2 use EllipticSystemsAndElasticity §4.4; §1.2 uses Tau Ceti's Newtonian kernel. Mathlib.

## Layer 2: point loads on the half-space

### 2.1 Boussinesq's problem

For `μ ≠ 0`, `λ + μ ≠ 0` and `P ∈ ℝ`, Boussinesq's displacement `boussinesq λ μ P`

```text
u = (P/(4πμ)) ( x₀x₂/r³ − (μ/(λ + μ)) x₀/(r(r + x₂)),
                x₁x₂/r³ − (μ/(λ + μ)) x₁/(r(r + x₂)),
                x₂²/r³ + (λ + 2μ)/((λ + μ) r) ),       r = ‖x‖,
```

satisfies (`boussinesq_solution`):

- it is smooth on `{x | ‖x‖ + x₂ > 0}`, the complement of the closed negative `x₂`-axis, which
  contains the closed half-space minus the origin;
- it solves the Navier equations at every `x` with `x₂ > 0`;
- at every `x ≠ 0` with `x₂ ≥ 0`, `σ(x) e₂ = −(3P/(2π)) x₂² x/‖x‖⁵`; in particular the boundary
  plane is free of traction away from the origin;
- for every `c > 0` each component of `y ↦ σ(liftPoint y c) e₂` is integrable on `E²` and
  `∫ σ(liftPoint y c) e₂ dy = −P e₂`;
- `‖x‖ ‖u(x)‖ ≤ C` on the closed half-space for some `C`.

(Love, Art. 135, equations (35), and the discussion following them: the tractions across
horizontal planes are independent of the elastic constants.)

Route (proved here). Off the closed negative axis put `χ = log(r + x₂)`, harmonic there, with
`∂ᵢχ = xᵢ/(r(r + x₂))` for `i = 0, 1` and `∂₂χ = 1/r`. Then
`u = (P/(4πμ)) (−x₂ ∇(1/r) + ((λ + 3μ)/(λ + μ)) e₂/r − (μ/(λ + μ)) ∇χ)`. For a harmonic `f`,
`Δ(x₂ ∇f) = 2∇∂₂f` and `div(x₂ ∇f) = ∂₂f`, so the Navier operator sends `x₂ ∇(1/r)` to
`(λ + 3μ) ∇∂₂(1/r)`, sends `e₂/r` to `(λ + μ) ∇∂₂(1/r)`, and kills `∇χ`; the sum vanishes.
Differentiating the components gives the stated `σ e₂` (a rational identity in `x` and `r` with
`r² = ∑ xᵢ²`). Each component is at most a constant times `1/r` on the closed half-space, since
`|x₀x₂|/r³, x₂²/r³ ≤ 1/r` and `r + x₂ ≥ r` there; this gives the bound. For the resultant, the
components `i = 0, 1` are odd under `y ↦ −y` and bounded by `(3|P|/(2π)) c²/(‖y‖² + c²)²`,
integrable on `E²`, so their integrals vanish (`MeasureTheory.integral_neg_eq_self`); the component
`i = 2` is radial, and `MeasureTheory.integral_fun_norm_addHaar` gives
`−(3P/(2π)) 2π ∫₀^∞ c³ ρ (ρ² + c²)^(−5/2) dρ = −P`, the antiderivative being
`−c³ (ρ² + c²)^(−3/2)/3`.

*Needs:* §1.1; Mathlib `MeasureTheory.integral_neg_eq_self`,
`MeasureTheory.integral_fun_norm_addHaar`, `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`.

**Checks.**

- `μ ≠ 0` is needed: for `μ = 0` the factor `P/(4πμ)` is `0` in Lean, `u = 0`, and the resultant
  is `0 ≠ −P` for `P ≠ 0`.
- `λ + μ ≠ 0` is needed: for `λ = −μ = −2`, `P = 1` the Lean formula drops the terms divided by
  `λ + μ`, and the first Navier component at `x = (1, 2, 2)` is `−1/(81π) ≠ 0`.
- On the boundary `u₂(y, 0) = θ P/‖y‖` with `θ` of Conventions: the `x₂²/r³` term vanishes there.

### 2.2 Cerruti's problem

For `μ ≠ 0`, `λ + μ ≠ 0` and `Q ∈ ℝ`, Cerruti's displacement `cerruti λ μ Q` for the tangential load
`Q e₀`,

```text
u = (Q/(4πμ)) ( 1/r + x₀²/r³ + (μ/(λ + μ)) (1/(r + x₂) − x₀²/(r(r + x₂)²)),
                x₀x₁/r³ − (μ/(λ + μ)) x₀x₁/(r(r + x₂)²),
                x₀x₂/r³ + (μ/(λ + μ)) x₀/(r(r + x₂)) ),
```

satisfies the statements of 2.1 with `σ(x) e₂ = −(3Q/(2π)) x₀x₂ x/‖x‖⁵` and transmitted force
`−Q e₀` (`cerruti_solution`). (Love, Art. 166, solves the half-space under given surface tractions
and Art. 167 credits Cerruti; the explicit field for a concentrated tangential load is verified
here.)

Route (proved here). Smoothness and the bound as in 2.1, with `r + x₂ ≥ r` and
`x₀²/(r(r + x₂)²) ≤ 1/r` on the closed half-space. The Navier equations and the formula for
`σ e₂` are verified by differentiating the components (rational identities in `x` and `r`). For
the resultant, the components `i = 1, 2` are integrable and odd under the reflection
`y₀ ↦ −y₀`, which preserves Lebesgue measure (`LinearIsometryEquiv.measurePreserving`), so they
integrate to `0`; for `i = 0`,
`∫ y₀² c/(‖y‖² + c²)^(5/2) dy = (1/2) ∫ ‖y‖² c/(‖y‖² + c²)^(5/2) dy` by the symmetry
`y₀ ↔ y₁`, and `MeasureTheory.integral_fun_norm_addHaar` gives
`π c ∫₀^∞ ρ³ (ρ² + c²)^(−5/2) dρ = 2π/3`, so the integral is `−(3Q/(2π))(2π/3) = −Q`.

*Needs:* §1.1; Mathlib `LinearIsometryEquiv.measurePreserving`,
`MeasureTheory.integral_fun_norm_addHaar`.

**Checks.**

- `λ + μ ≠ 0` is needed: for `λ = −μ = −2`, `Q = 1`, the Lean formula gives at the boundary point
  `(3, 4, 0)` the traction `σ e₂ = (0, 0, 3/(250π)) ≠ 0`.

### 2.3 Flamant's problem

In the plane `E²` with depth `x₁`, for `μ ≠ 0`, `λ + μ ≠ 0` and `P ∈ ℝ`, Flamant's plane-strain
displacement `flamant λ μ P`

```text
u = (P/(2πμ)) ( x₀x₁/r² − (μ/(λ + μ)) θ, x₁²/r² − ((λ + 2μ)/(λ + μ)) log r ),
θ = 2 arctan (x₀/(r + x₁)),
```

(`θ` is the angle from the depth axis) satisfies (`flamant_solution`):

- it is smooth on `{x | ‖x‖ + x₁ > 0}` and solves the plane Navier equations where `x₁ > 0`;
- at every `x ≠ 0` with `x₁ ≥ 0` its stress is Flamant's radial distribution
  `σᵢⱼ = −(2P/π) x₁ xᵢxⱼ/‖x‖⁴`, so the boundary line is free of traction away from the origin;
- for every `c > 0`, `t ↦ σ(t, c) e₁` is integrable on `ℝ` and `∫ σ(t, c) e₁ dt = −P e₁`.

(Love, Art. 149, equations (31), the simple radial distribution of Michell, and Art. 150,
equations (33)–(34), Flamant's solution, there for generalized plane stress with `λ′` in place of
`λ`.) The displacement does not tend to `0` at infinity (the `log r` term), as Love notes in
Art. 150; no decay is claimed.

Route (proved here). `θ` is smooth where `r + x₁ > 0` and equals the polar angle measured from
`e₁`; `∂₀θ = x₁/r²`, `∂₁θ = −x₀/r²`. Differentiating the components gives the stress formula,
and the plane Navier equations follow from it: `∑ⱼ ∂ⱼσᵢⱼ = 0` for the radial distribution
(`div σ = μ Δu + (λ + μ) ∇ div u` for a `C²` displacement). For the resultant, `σ₀₁(t, c)` is
odd in `t` and `σ₁₁(t, c) = −(2P/π) c³/(t² + c²)²`, and `∫ c³/(t² + c²)² dt = π/2`
(antiderivative `(1/2)(arctan(t/c) + ct/(t² + c²))`).

*Needs:* §1.1; Mathlib `MeasureTheory.integral_of_hasDerivAt_of_tendsto`,
`MeasureTheory.integral_neg_eq_self`.

**Checks.**

- `λ + μ ≠ 0` is needed: for `λ = −μ = −2`, `P = 1`, the Lean formula gives `σ₁₁(3, 4) = 22/(625π)`
  while the radial distribution gives `−128/(625π)`.

### Examples

- In 2.1 the vertical traction on the axis is `σ₂₂(0, 0, c) = −3P/(2πc²)`.
- In 2.2, at `x = (1, 2, 2)`: `‖x‖ = 3`, `x₀x₂ = 2` and `σ e₂ = −(Q/(81π)) (1, 2, 2)`, for every
  admissible `λ, μ`.

### Dependencies

§1.1 (the Navier operator and the stress). Mathlib.

## Layer 3: distributed pressure

### 3.1 The half-space under a normal pressure

Let `μ ≠ 0`, `λ + μ ≠ 0`, and let `p : E² → ℝ` be measurable, bounded and of compact support. Put
`u_p(x) = ∫ p(y) u_B(x − liftPoint y 0) dy`, with `u_B` Boussinesq's displacement of 2.1 for
`P = 1` (`pressureDisplacement`). Then (`pressureDisplacement_solution`):

- `u_p` is smooth on the open half-space `x₂ > 0` and solves the Navier equations there;
- at every `x′ ∈ E²` where `p` is continuous, `σ(u_p)(x) e₂ → −p(x′) e₂` as `x → (x′, 0)` within
  the open half-space;
- at every `x′ ∈ E²`, `u_p(x)₂ → θ ∫ p(y)/‖x′ − y‖ dy` as `x → (x′, 0)` within the open
  half-space;
- `‖x‖ ‖u_p(x)‖ ≤ C` for `‖x‖ ≥ ρ` in the half-space, for some `C` and `ρ`.

(Love, Art. 136, equations (36)–(39) and the sentence after (39): the normal displacement on the
surface is `(λ + 2μ)/(4πμ(λ + μ))` times the potential of the pressure.)

Route (proved here). Let `K` be the support of `p` and `M` a bound for `|p|`. For `x` with
`x₂ ≥ h > 0`, the kernel `y ↦ u_B(x − liftPoint y 0)` and its derivatives of every order are
bounded uniformly on `K`, so `hasFDerivAt_integral_of_dominated_of_fderiv_le`, applied
repeatedly, shows that `u_p` is smooth there and that its derivatives, hence its Navier operator
and its stress, are the integrals of those of `u_B`; 2.1 gives the Navier equations and
`σ(u_p)(x) e₂ = ∫ p(y) k_{x₂}(x̄ − y) dy`, where `x̄ = (x₀, x₁)` and
`k_z(w) = −(3/(2π)) z² (w₀, w₁, z)/(‖w‖² + z²)^(5/2)`.
Traction: `k_z(w) = z⁻² k_1(w/z)`; its third component has integral `−1` on `E²` (2.1, with
`c = z`) and its first two components are odd with `∫ |(k_z)ᵢ| = 2/π`, independent of `z`
(`MeasureTheory.integral_fun_norm_addHaar`). Given `ε > 0`, choose `δ` with `|p(y) − p(x′)| ≤ ε` for
`‖y − x′‖ ≤ δ`. For `‖x̄ − x′‖ ≤ δ/2`, write
`∫ p k_z(x̄ − ·) = p(x′) ∫ k_z + ∫ (p − p(x′)) k_z(x̄ − ·)`; the near part is at most `ε (1 + 2/π)`,
and the far part at most `2M ∫_{‖w‖ ≥ δ/2} ‖k_z(w)‖ dw`, which tends to `0` as `z → 0` by the
scaling. Normal displacement: by the definition of `u_B`,
`u_p(x)₂ = (1/(4πμ)) ∫ p(y) (z²/s³ + ((λ + 2μ)/(λ + μ))/s) dy` with `s = (‖x̄ − y‖² + z²)^(1/2)`.
The first part is at most `M z² ∫ (‖w‖² + z²)^(−3/2) dw = 2πM z → 0`. In the second,
`1/s ≤ 1/‖x̄ − y‖`. Given `η > 0` and `‖x̄ − x′‖ < η`, split `E²` at the disc `D` of radius `2η`
about `x′`. On `D` both `∫_D |p|/s` and `∫_D |p(y)|/‖x′ − y‖ dy` are at most
`M ∫_{‖w‖ ≤ 3η} dw/‖w‖ = 6πMη`. Off `D`, `1/s ≤ 1/η` and `1/s → 1/‖x′ − y‖` as `(x̄, z) → (x′, 0)`,
so dominated convergence (`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, with
the bound `M/η` on `K`) gives the limit of that part; letting `η → 0`, the limit is
`θ ∫ p(y)/‖x′ − y‖ dy`. Decay: with `K` in the disc of radius `ρ₀`, for
`‖x‖ ≥ 2ρ₀` every `x − liftPoint y 0` with `y ∈ K` has norm at least `‖x‖/2`, and 2.1's bound gives
`‖u_p(x)‖ ≤ 2C M |K|/‖x‖`.

*Needs:* §1.1, §2.1; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
`MeasureTheory.integral_fun_norm_addHaar`,
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**

- `p = 1` on the unit disc: at the centre of the boundary the normal displacement is
  `θ ∫_{‖y‖ ≤ 1} dy/‖y‖ = 2πθ`.
- The traction limit needs continuity: for `p` the indicator of the unit disc, at `x′ = (1, 0)`
  the vertical traction tends along the normal to `−1/2`, the mean of the two one-sided values,
  not to `−p(x′) = −1`.

### Examples

- For Hertz's pressure of 4.2 the normal displacement of each body on the contact disc is `θᵢ`
  times the potential computed in 4.1; this is how 4.2 is read.

### Dependencies

§1.1, §2.1. Mathlib.

## Layer 4: Hertz contact

### 4.1 Hertz's identity

For `a₀, a₁ > 0` and every `x ∈ E²` with `x₀²/a₀² + x₁²/a₁² ≤ 1`,

```text
∫ √(1 − y₀²/a₀² − y₁²/a₁²)/‖x − y‖ dy
  = π a₀ a₁ (R_F(a₀², a₁², 0) − (R_D(0, a₁², a₀²) x₀² + R_D(0, a₀², a₁²) x₁²)/3)
                                                     (surfacePotential_hertzProfile)
```

(real parts of Tau Ceti's Carlson integrals). For `a₀ = a₁ = a` the right side is
`(π²/(4a))(2a² − ‖x‖²)`. (Love, Art. 138, the limit (i)–(iii) of a flattened homogeneous ellipsoid
and equations (51)–(53).)

Route (proved here, from EllipsoidalFiguresOfEquilibrium 1.2). Fix `x` in the closed ellipse and,
for `c > 0`, the semi-axes `a_c = (a₀, a₁, c)`. The point `x̂ = liftPoint x 0` lies in
`solidEllipsoid a_c`, so EllipsoidalFiguresOfEquilibrium 1.2 (the interior potential of a
homogeneous ellipsoid) gives
`ellipsoidPotential a_c x̂ = (potentialConstant a_c − A₀ x₀² − A₁ x₁²)/4`, `Aᵢ = indexSymbol a_c i`.

Left side. Split `E³ = E² × ℝ` measure-preservingly
(`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
`MeasureTheory.measurePreserving_piFinSuccAbove`). With `h = hertzProfile a₀ a₁` and
`ρ = ‖x − y‖`, the solid ellipsoid is `{(y, s) | |s| ≤ c h(y)}` up to the null set `{s = 0}` and,
by Tonelli and
`∫_{−b}^{b} ds/√(ρ² + s²) = 2 arsinh(b/ρ)` (`Real.hasDerivAt_arsinh`),
`(2π/c) ellipsoidPotential a_c x̂ = ∫ arsinh(c h(y)/ρ)/c dy`. For `t ≥ 0`, `c ↦ arsinh(ct)/c`
decreases on `c > 0` (the derivative of `arsinh` decreases on `[0, ∞)`) and tends to `t` as
`c → 0`. Along `c = 1/n`, monotone convergence
(`MeasureTheory.integral_tendsto_of_tendsto_of_monotone`; the limit `h/ρ` is integrable, being
bounded by `1/ρ` on a bounded set, `MeasureTheory.integral_fun_norm_addHaar`) gives the limit
`surfacePotential h x`.

Right side. With `cᵢ = aᵢ²`, `potentialConstant a_c / c = 2a₀a₁ Re R_F(c₀, c₁, c²)` and, by the
definition of the index symbols, `A₀/c = (2/3) a₀a₁ Re R_D(c₁, c², c₀)` and
`A₁/c = (2/3) a₀a₁ Re R_D(c², c₀, c₁)`. In the integral forms (`Complex.carlsonRF_def`,
`Complex.carlsonRD_eq_integral`, real-valued integrands by `integral_re`) the integrands
increase as `c ↓ 0` and are dominated by the integrands at `c = 0`, which are integrable
(`Complex.integrableOn_carlsonRF_integrand`; for `R_D` the factor `t^(−1/2)(t + c₁)^(−1/2)`
`(t + c₀)^(−3/2)` is integrable on `(0, ∞)`). Dominated convergence gives the limits
`2a₀a₁ R_F(c₀, c₁, 0)`, `(2/3)a₀a₁ R_D(c₁, 0, c₀)` and `(2/3)a₀a₁ R_D(0, c₀, c₁)`, and
`Complex.carlsonRD_comm` turns `R_D(c₁, 0, c₀)` into `R_D(0, c₁, c₀)`. So
`(2π/c)(potentialConstant − A₀x₀² − A₁x₁²)/4` tends to the right side of the identity.

Disc case: `R_F(a², a², 0) = R_C(0, a²) = π/(2a)` (`Complex.carlsonRF_comm_left`,
`Complex.carlsonRF_comm_right`, `Complex.carlsonRC_def`, `Complex.carlsonRC_ofReal_eq_arccos`), and
`R_D(0, a², a²) = (3/2) ∫₀^∞ t^(−1/2)(t + a²)^(−2) dt = 3π/(4a³)`, the antiderivative being
`√t/(a²(t + a²)) + arctan(√t/a)/a³`.

*Needs:* EllipsoidalFiguresOfEquilibrium §1.1 (`solidEllipsoid`, `ellipsoidPotential`,
`indexSymbol`, `potentialConstant`) and §1.2 (`ellipsoidPotential_eq`); Tau Ceti
`Complex.carlsonRF_def`, `Complex.carlsonRD_eq_integral`, `Complex.carlsonRD_comm`,
`Complex.carlsonRF_comm_left`, `Complex.carlsonRF_comm_right`, `Complex.carlsonRC_def`,
`Complex.carlsonRC_ofReal_eq_arccos`, `Complex.integrableOn_carlsonRF_integrand`; Mathlib
`EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
`MeasureTheory.measurePreserving_piFinSuccAbove`, `Real.hasDerivAt_arsinh`,
`MeasureTheory.integral_tendsto_of_tendsto_of_monotone`, `MeasureTheory.integral_fun_norm_addHaar`,
`integral_re`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**

- The unit disc at its centre: `π (π/2) = π²/2`, and directly `∫_{‖y‖ ≤ 1} √(1 − ‖y‖²)/‖y‖ dy =`
  `2π ∫₀¹ √(1 − ρ²) dρ = π²/2`.
- The hypothesis on `x` is needed: for the unit disc at `‖x‖ = 2` the left side is positive
  (the integrand is nonnegative and not a.e. zero), while the formula gives `−π²/2`.

### 4.2 Hertz's contact law

For real `θ`, `R ≠ 0`, `F`, `p₀`, `δ` and `a > 0`, the two conditions

- `∫ p₀ √(1 − ‖y‖²/a²) dy = F` (the pressure carries the load), and
- `θ ∫ p₀ √(1 − ‖y‖²/a²)/‖x − y‖ dy = δ − ‖x‖²/(2R)` for every `‖x‖ ≤ a` (the contact condition)

hold exactly when `a³ = 3πθFR/4`, `p₀ = 3F/(2πa²)` and `δ = a²/R` (`hertz_contact_iff`). For
`θ > 0` and `R > 0` this is the force–approach law `F = (4/(3πθ)) R^(1/2) δ^(3/2)`.

For two bodies with compliances `θ₁, θ₂` (Conventions) whose gap before loading is `‖x‖²/(2R)`,
the sum of their normal surface displacements under the common pressure is `θ = θ₁ + θ₂` times
its surface potential (3.1), and the contact condition says that the gap closes on the disc by
the approach `δ`; for spheres of radii `r₁, r₂`, `1/R = 1/r₁ + 1/r₂`. (Love, Art. 137, equation
(47), and Art. 138, equations (52)–(54); Art. 140, equations (69)–(70), for spheres.) The
condition that the surfaces stay apart outside the disc (Love's (48)) is not part of this
statement (Scope).

Route (proved here). By 4.1 with `a₀ = a₁ = a`, the contact condition reads
`θ p₀ (π²/(4a))(2a² − ‖x‖²) = δ − ‖x‖²/(2R)` for `‖x‖ ≤ a`. By
`MeasureTheory.integral_fun_norm_addHaar`,
`∫ √(1 − ‖y‖²/a²) dy = 2π ∫₀^a ρ √(1 − ρ²/a²) dρ = 2πa²/3`. If the conditions hold, the contact
condition at `x = 0` and at a point with `‖x‖ = a` gives `δ = θ p₀ π² a/2` and
`θ p₀ π²/(4a) = 1/(2R)`, and the load gives `p₀ = 3F/(2πa²)`; substituting, `a³ = 3πθFR/4` and
`δ = a²/R`. Conversely these values make both sides agree as polynomials in `‖x‖²` and give the load
`F`. The last formula is `F = 4a³/(3πθR)` with `a = (Rδ)^(1/2)`; it needs `R, δ ≥ 0` and `θ ≠ 0`,
which hold for physical data (`θ, R > 0`).

*Needs:* §4.1; Mathlib `MeasureTheory.integral_fun_norm_addHaar`.

**Checks.**

- `θ = 0.3`, `R = 2`, `F = 5`: `a³ = 2.25π`, and the two sides of the contact condition agree at
  `‖x‖ = 0, a/3, a` (`1.84158…`, `1.73927…`, `0.92079…`).
- `R ≠ 0` is needed: for `R = 0`, `θ = 1`, `p₀ = F = δ = 0` the left side holds (`‖x‖²/0 = 0` in
  Lean) and `a³ = 0` fails.
- `a > 0` is needed: for `a = −1` the contact condition is vacuous, the load condition holds with
  `p₀ = 3F/(2π)`, and `a³ = −1` differs from `3πθFR/4` whenever `θFR ≥ 0`.

### 4.3 The flat punch

For `a > 0`, `∫ flatPunchProfile a = 2πa`, and for every `‖x‖ < a`,

```text
∫_{‖y‖ < a} (a² − ‖y‖²)^(−1/2)/‖x − y‖ dy = π²          (flatPunch_surfacePotential)
```

So the pressure `F/(2πa) (a² − ‖y‖²)^(−1/2)` carries the load `F` and gives the uniform normal
displacement `θπF/(2a)` on the disc: a rigid circular punch has stiffness `2a/(πθ)`.

Route (proved here, from 4.1). For `b > 0` and `‖x‖ ≤ b`, 4.1 with `a₀ = a₁ = b` and
`√(b² − ‖y‖²) = b √(1 − ‖y‖²/b²)` give `H(b) = ∫ √(b² − ‖y‖²)/‖x − y‖ dy = (π²/4)(2b² − ‖x‖²)`
(`Real.sqrt` vanishing for `‖y‖ > b`). Fix `‖x‖ < a` and let `b ↓ a` along a sequence. Then
`(H(b) − H(a))/(b − a) = (π²/2)(a + b) → π²a`. Split the integrand of the quotient. On
`‖y‖ < a`, `b ↦ √(b² − ‖y‖²)` is concave on `b ≥ ‖y‖`, so its difference quotient at `a` increases
as `b ↓ a`, to `a (a² − ‖y‖²)^(−1/2)`; monotone convergence (`MeasureTheory.lintegral_iSup`) sends
this part to `∫_{‖y‖ < a} a (a² − ‖y‖²)^(−1/2)/‖x − y‖ dy`. On `a ≤ ‖y‖ < b` the integrand is at
most `√(b² − a²)/((b − a)(a − ‖x‖))`, on a set of area `π(b² − a²)`, so that part is at most
`π (a + b)^(3/2) (b − a)^(1/2)/(a − ‖x‖) → 0`. Hence the integral equals `π²a`; divide by `a`. The
load: `2π ∫₀^a ρ (a² − ρ²)^(−1/2) dρ = 2πa` (antiderivative `−√(a² − ρ²)`,
`MeasureTheory.integral_fun_norm_addHaar`).

*Needs:* §4.1; Mathlib `MeasureTheory.lintegral_iSup`, `MeasureTheory.integral_fun_norm_addHaar`.

**Checks.**

- At `x = 0`: `2π ∫₀^a (a² − ρ²)^(−1/2) dρ = 2π · π/2 = π²`.
- `a > 0` is needed: for `a = −1` the profile is `0` and its integral is `0 ≠ −2π`.

### 4.4 Hertz's theory of impact

Let `k, v > 0` and let `α, α′ : ℝ → ℝ` satisfy `α′ = dα/dt` and
`dα′/dt = −k max(α, 0)^(3/2)` everywhere, with `α(0) = 0` and `α′(0) = v`. Put
`α₁ = (5v²/(4k))^(2/5)`. Then there is `T > 0` with `α(T) = 0`, `α′(T) = −v`, `α > 0` on `(0, T)`,
`α ≤ α₁` on `[0, T]`, `α(T/2) = α₁`, and

```text
T = (2α₁/v) ∫₀¹ (1 − s^(5/2))^(−1/2) ds                  (hertz_impact)
```

Here `α` is the approach of the centres of two bodies, `k = K(m₁ + m₂)/(m₁m₂)` and `K` the constant
of the force law `F = K δ^(3/2)` of 4.2. (Love, Art. 139, equations (60)–(66), and Art. 140,
equation (71), where the constant `2 ∫₀¹ (1 − s^(5/2))^(−1/2) ds` is given as `2.9432…`.)

Route (proved here). `g(s) = max(s, 0)^(5/2)` is `C¹` with `g′(s) = (5/2) max(s, 0)^(3/2)`, so
`E = α′²/2 + (2k/5) g(α)` has derivative `0`, and `α′² = v² − (4k/5) g(α)` for all `t`; in
particular `α ≤ α₁` wherever `α ≥ 0`. `α′` is nonincreasing. If `α′ > 0` on `[0, ∞)`, `α` increases
to a limit in `(0, α₁]`, and `α′′ ≤ −k α(1)^(3/2) < 0` on `[1, ∞)` forces `α′ → −∞`, a
contradiction; so `α′` has a first zero `t₁ > 0`, `α > 0` on `(0, t₁]`, and the energy gives
`α(t₁) = α₁`. By the energy identity `|α′| ≤ v`, so `|α(t)| ≤ v|t|`. On the box
`B = {(a, b) | |a| ≤ 2vt₁, |b| ≤ v}` the field `(a, b) ↦ (b, −k max(a, 0)^(3/2))` has bounded
derivative, hence is Lipschitz (`Convex.lipschitzOnWith_of_nnNorm_hasDerivWithin_le`). Both
`t ↦ (α(t), α′(t))` and `t ↦ (α(2t₁ − t), −α′(2t₁ − t))` solve the system, stay in `B` on
`[0, 2t₁]` and agree at `t₁`, so `α(t) = α(2t₁ − t)` there (`ODE_solution_unique_of_mem_Icc`). Hence `T = 2t₁` has the stated properties. On
`[0, t₁)`, `α′ = (v² − (4k/5) α^(5/2))^(1/2) > 0`, so for `τ < t₁` the substitution `α = α(t)`
(`intervalIntegral.integral_comp_mul_deriv`) gives `τ = ∫₀^{α(τ)} (v² − (4k/5) a^(5/2))^(−1/2) da`;
letting `τ → t₁` (monotone convergence, the integrand being at most `v⁻¹ (1 − a/α₁)^(−1/2)`) and
substituting `a = α₁ s` gives `t₁ = (α₁/v) ∫₀¹ (1 − s^(5/2))^(−1/2) ds`.

*Needs:* Mathlib `ODE_solution_unique_of_mem_Icc`,
`Convex.lipschitzOnWith_of_nnNorm_hasDerivWithin_le`, `intervalIntegral.integral_comp_mul_deriv`,
`MeasureTheory.integral_tendsto_of_tendsto_of_monotone`.

**Checks.**

- `2 ∫₀¹ (1 − s^(5/2))^(−1/2) ds = (4/5) B(2/5, 1/2) = 2.94327518…` (substitute `u = s^(5/2)`),
  Love's `2.9432`.
- `v > 0` is needed: for `v = 0` the solution is `α = 0` and no `T > 0` has `α > 0` on `(0, T)`.

### Examples

- For `θ = 1/(2π)`, `R = 1`, `F = 1`: `a³ = 3/8`, `p₀ = 3/(2πa²)`, `δ = a²`, and the
  force–approach law of 4.2 reads `F = (8/3) δ^(3/2)`; indeed `(8/3) a³ = 1`.

### Dependencies

§4.1 uses EllipsoidalFiguresOfEquilibrium §1.1, §1.2 and Tau Ceti's Carlson integrals; §4.2 and
§4.3 use §4.1; §4.4 uses Mathlib only.

The reading of 4.2 for two bodies in contact uses 3.1; its proof does not.

## Scope and ownership

**Owned here.** The definitions of the partial derivative, the divergence and the elastic stress
on `Eⁿ` (1.1), the fields of Kelvin, Boussinesq, Cerruti and Flamant, the superposition of 3.1,
the surface potential, Hertz's profile and the flat-punch profile; the coordinate form of the
Navier operator (1.1); and the nine theorems above. The Laplacian is Mathlib's, and the Navier
operator is EllipticSystemsAndElasticity's (below). Pinned Tau Ceti has a divergence for test
vector fields, as a trace for fields on `ι → ℝ`, and on Riemannian manifolds (1.1). Its
`TauCeti.Stokes.stress μ u p x = −p(x) I + μ(Du(x) + Du(x)ᵀ)`, with the row divergence
`TauCeti.Stokes.stressDivergence` (`TauCeti/Analysis/PDE/Stokes/LocalIdentities.lean`), is the
Newtonian stress of a fluid velocity `u` and a pressure `p` on `ι → ℝ`, the constitutive law of
Stokes flow; the stress here is the elastic one, `λ (div u) I + μ(Du + Duᵀ)` of a displacement,
on `Eⁿ`. Formally it is that Newtonian stress with the pressure `−λ div u`, but the carriers differ,
and neither pinned library has an elastic stress. StokesReciprocity likewise defines a divergence
and a Newtonian stress on the carriers `Fin d → ℝ` and `WithLp 2 (ℝ × E)` for reciprocity
identities of Stokes flow.

**Builds on.** EllipticSystemsAndElasticity owns the Lamé operator `lameOperator` and Kelvin's
fundamental solution of the Lamé system in every dimension `d ≥ 2`, in matrix form (§4.4). Its
operator is the Navier operator here (1.1, copied verbatim in `Suggested.lean`), and the
distributional identity of 1.2 is its
`TauCetiRoadmap.EllipticSystemsAndElasticity.kelvin_fundamentalSolution` at `d = 3`, summed
against the force; the smoothness, the Navier equations off the origin and the decay of Kelvin's
displacement are proved here, and the point loads, the distributed pressure and Hertz's theory are
outside that roadmap. EllipsoidalFiguresOfEquilibrium 1.2 (the interior potential of a
homogeneous ellipsoid) is the input of 4.1; Hertz's identity is its limit for a flattened
ellipsoid, which is how Love obtains it. Tau Ceti's Newtonian kernel enters 1.2 (its formula and
its local integrability), and Tau Ceti's Carlson integrals state 4.1.

**Not treated.**

- Existence, uniqueness and regularity for the Lamé system on bounded domains, Korn's
  inequalities, Betti's reciprocity and Clapeyron's theorem. These are
  EllipticSystemsAndElasticity's: Korn's inequalities in §3.2 and §3.3, the displacement, traction
  and mixed problems in §4.2, Betti's and Clapeyron's theorems in §4.3, and interior and boundary
  regularity in Layers 6 and 7. Its plane strain and plane stress (§5.2) and the
  Kolosov–Muskhelishvili representation (§5.3, with Kirsch's hole as a Check) are not used either:
  Flamant's displacement (2.3) is a plane strain field in the sense of §5.2, and it is verified
  directly on `E²` with the Lamé operator, not through complex potentials, whose operator
  `planeLameOperator` acts on `ℂ → ℂ`.
- Uniqueness of the half-space solutions (for instance among displacements that are `O(1/‖x‖)`),
  which would need a Liouville theorem for the Navier equations; EllipticSystemsAndElasticity's
  uniqueness theorems are for bounded domains.
- The separation condition of Hertz's problem: that outside the contact disc the gap stays
  positive (Love, Art. 138, (48) and (58)–(59)). Love's proof uses the potential of a homogeneous
  ellipsoid at exterior points, which no supplier states; the uniqueness of the Hertz pressure
  among all nonnegative pressures needs Signorini's variational inequality.
- The contact of general curved bodies (an elliptical contact area): 4.1 is stated for every
  ellipse, but the equation for the eccentricity in terms of the principal curvatures (Love,
  Art. 138, (55)–(57)) is not.
- Frictional (Mindlin) contact, plane Hertz contact of cylinders, adhesion, layered and graded
  half-spaces, and the dynamic theory of impact.

**Prior formalization.** No public Lean development proves Kelvin's, Boussinesq's, Cerruti's or
Flamant's solutions, Hertz's identity or contact law, the flat punch or Hertz's impact law.
Related work:

- facebookresearch/atlas-lean (commit `9b10bd32`),
  `PhyslibExt/EarthScience/Geotechnical/BoussinesqResultant.lean`: the vertical stress
  `3Pz³/(2πR⁵)` of Boussinesq's solution taken as a definition, with its resultant `P` as a
  one-dimensional radial integral (`EarthScience.integral_boussinesq_resultant`); this is the
  vertical component of the resultant in 2.1, without the displacement or the Navier equations.
- google-deepmind/formal-papers (commit `91adefe6`, PaperLib, `TauCeti.PDE` namespace): Korn's
  inequalities (`korn_second_inequality_proof`, `korn_first_inequality_H10`,
  `korn_first_inequality_halfSpace`), the weak Lamé problem (`IsWeakMixedLameSolution`), Betti and
  Clapeyron (`betti_reciprocity_boundary`, `integral_hookeStoredEnergy_eq_half_boundary_work`),
  the Fourier symbol of the isotropic Green tensor (`Analysis/Elasticity/GreenSymbol.lean`),
  Signorini–Coulomb complementarity (`Analysis/Elasticity/FrictionalContact.lean`), and a planar
  Lamé–Navier operator, Cauchy stress and divergence for complex-valued displacements on
  `EuclideanSpace ℝ (Fin 2)` (`Elasticity.lameNavierOp`, `Elasticity.cauchyStress`,
  `Elasticity.planarDiv` in `Analysis/PlanarElasticScattering/LameOperator/Differential.lean`),
  used for time-harmonic scattering. The operator and stress here are real-valued on `Eⁿ` for
  every `n` and are not taken from there.
- google-deepmind/formal-papers-2023 (commit `b3424c5c`), arXiv 2303.04569, `Application.lean`:
  the force law `K δ^α` as a definition (`hertzContactForce`); google-deepmind/formal-papers-2026
  (commit `b24c2267`), arXiv 2605.04037, `HertzElliptic.lean`: one-dimensional Hertz pressure
  profiles as elements of `L²(ℝ)`.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`).
- `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`, `MeasureTheory.lintegral_iSup`
  (monotone convergence).
- `hasFDerivAt_integral_of_dominated_of_fderiv_le`
  (`Mathlib/Analysis/Calculus/ParametricIntegral.lean`): differentiation under the integral.
- `MeasureTheory.integral_fun_norm_addHaar`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`): integrals of radial functions.
- `MeasureTheory.integral_neg_eq_self`, `integral_re`,
  `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`,
  `MeasureTheory.integral_of_hasDerivAt_of_tendsto`.
- `EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp`,
  `MeasureTheory.measurePreserving_piFinSuccAbove`: Lebesgue measure on `E³` as a product.
- `Real.hasDerivAt_arsinh`; `ODE_solution_unique_of_mem_Icc`,
  `Convex.lipschitzOnWith_of_nnNorm_hasDerivWithin_le`; `intervalIntegral.integral_comp_mul_deriv`;
  `LinearIsometryEquiv.measurePreserving`.
- Mathlib's Laplacian `Laplacian.laplacian` (instance `InnerProductSpace.instLaplacian`),
  `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`, `EuclideanSpace.basisFun`,
  `iteratedFDeriv_two_apply`, `ContinuousLinearMap.iteratedFDeriv_comp_left`,
  `ContDiffAt.isSymmSndFDerivAt`.
- `EuclideanSpace.volume_ball_fin_three`: the ball of radius `r` in `E³` has volume `(4π/3) r³`.
- `MeasureTheory.LocallyIntegrable.mono`,
  `MeasureTheory.LocallyIntegrable.integrable_smul_right_of_hasCompactSupport` (a locally
  integrable function times a continuous compactly supported one is integrable),
  `MeasureTheory.integral_finsetSum`.

### From Tau Ceti

- `TauCeti.newtonianKernel_three`: `newtonianKernel 3 x = (4π‖x‖)⁻¹`.
- `TauCeti.integral_laplacian_mul_newtonianKernel`: for `n ≠ 0`, `n ≠ 2` and `f` of class `C²` with
  compact support, `∫ Δf · newtonianKernel n = −f 0` (a Check of 1.2).
- `TauCeti.locallyIntegrable_newtonianKernel`: `newtonianKernel n` is locally integrable, for
  every `n`.
- `Complex.carlsonRF`, `Complex.carlsonRF_def`, `Complex.carlsonRF_comm_left`,
  `Complex.carlsonRF_comm_right`, `Complex.carlsonRC_def`, `Complex.carlsonRC_ofReal_eq_arccos`
  (`0 ≤ x < y`), `Complex.integrableOn_carlsonRF_integrand`
  (`TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/Basic.lean`).
- `Complex.carlsonRD`, `Complex.carlsonRD_eq_integral`, `Complex.carlsonRD_comm`
  (`TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Carlson/RJ.lean`).

### From TauCetiRoadmap.EllipticSystemsAndElasticity

- `lameOperator λ μ φ x i = μ ∑ₐ D²φ(x)[eₐ, eₐ]ᵢ + (λ + μ) ∑_b D²φ(x)[eᵢ, e_b]_b` on
  `EuclideanSpace ℝ ι`, `ι` a finite type with decidable equality (§4.4); copied verbatim in
  `Suggested.lean`, and used at `ι = Fin 3` and `ι = Fin 2`.
- `kelvinMatrix λ μ x`, `sphereArea ι` (§4.4): for `card ι ≠ 2`,
  `Γᵢⱼ(x) = ((λ + 3μ) δᵢⱼ ‖x‖^(2 − d)/(d − 2) + (λ + μ) xᵢxⱼ/‖x‖^d)/(2μ(λ + 2μ) ω_d)` with
  `d = card ι` and `ω_d = sphereArea ι = d vol(B₁)`.
- `TauCetiRoadmap.EllipticSystemsAndElasticity.kelvin_fundamentalSolution` (§4.4): for
  `2 ≤ card ι`, `μ ≠ 0`, `λ + 2μ ≠ 0`, `φ` smooth with compact support and every `j`,
  `∫ ∑ᵢ Γᵢⱼ(x) lameOperator λ μ φ x i dx = −φⱼ(0)`.

### From TauCetiRoadmap.EllipsoidalFiguresOfEquilibrium

- `solidEllipsoid a`, `ellipsoidPotential a x = ∫_{solidEllipsoid a} newtonianKernel 3 (x − y) dy`,
  `indexSymbol a i = (2/3) a₀a₁a₂ Re R_D(a²ᵢ₊₁, a²ᵢ₊₂, aᵢ²)`,
  `potentialConstant a = 2 a₀a₁a₂ Re R_F(a₀², a₁², a₂²)` (1.1).
- `ellipsoidPotential_eq` (1.2): for `0 < aᵢ` and `x ∈ solidEllipsoid a`,
  `ellipsoidPotential a x = (potentialConstant a − ∑ᵢ indexSymbol a i · xᵢ²)/4`.

## References

- A. E. H. Love, *A Treatise on the Mathematical Theory of Elasticity*, 2nd ed., Cambridge
  University Press, 1906: Art. 130 (force at a point), Art. 135 (pressure at a point of a plane
  boundary), Art. 136 (distributed pressure), Arts. 137–138 (pressure between two bodies in
  contact), Arts. 139–140 (Hertz's theory of impact; impact of spheres), Arts. 149–150 (force at
  a point of a boundary in two dimensions; Flamant), Arts. 166–167 (half-space with given surface
  tractions; historical note).
- H. Hertz, Über die Berührung fester elastischer Körper, J. reine angew. Math. 92 (1881), as
  cited by Love, Arts. 136–139.
