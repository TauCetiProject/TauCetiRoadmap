# Roadmap: plane potential flow and the theory of lift

**Summary.** A steady, incompressible, irrotational plane flow is described by a complex
potential: a function `w = φ + iψ` holomorphic on an open set of the plane, whose derivative is
the complex velocity `W = w′ = u₁ − iu₂`. This roadmap develops the classical theory of such flows
as complex analysis: every physical quantity is a defined object (velocity `conj W`, Bernoulli
pressure `C − ρ‖W‖²/2`, the pressure force and moment on a closed curve as integrals along a
parametrization), and every model assumption is a hypothesis.

The headline theorems are these.

- *Blasius and Kutta–Joukowski.* If `γ` is a closed piecewise-`C¹` curve along which the flow is
  tangent, and `W` is continuous on it, the pressure force satisfies
  `X − iY = (iρ/2) ∮_γ W² dz`, and the moment is `Re(−(ρ/2) ∮_γ z W² dz)`. If moreover `W` is
  holomorphic on an open set `Ω` containing the exterior of a disc, tends to `A` at infinity, and
  `γ` lies in `Ω` and winds once round every point outside it, the force is `−iρΓ conj A`, where
  `Γ` is the circulation round `γ`: a lift of size `ρ|Γ|‖A‖` perpendicular to the stream, and no
  drag (d'Alembert's paradox).
- *The circle theorem.* If `f` is holomorphic on an open set containing the closed disc
  `‖z‖ ≤ a`, then `f(z) + conj f(a²/conj z)` is real on the circle `‖z‖ = a`, its velocity is
  tangent there, and the added term is holomorphic outside the open disc and changes nothing at
  infinity.
- *Joukowski aerofoils.* The map `ζ ↦ ζ + c²/ζ` (`c > 0`) is injective on `‖ζ‖ > c` with image
  the plane slit along `[−2c, 2c]`. For the circle of radius `a` through `c`, centred at
  `c − a e^{−iβ}` and enclosing `−c`, the map is injective on the closed exterior of the circle,
  which may reach inside `‖ζ‖ < c`; so the aerofoil, the image of the circle, is a simple closed
  curve. The complex velocity of the flow past the circle with velocity `U e^{iα}` at infinity,
  divided by `J′`, is bounded at the trailing edge exactly when the circulation is
  `−4πaU sin(α + β)`, and the pressure force on the aerofoil is then `4πiρaU² sin(α + β) e^{iα}`.

Layer 1 sets up complex potentials: gradients of the velocity potential and the stream function,
the steady Euler equations with Bernoulli's pressure, weak solenoidality in the sense of the
roadmap IncompressibleFluids, and the existence of a complex potential. Layer 2 treats the circle
theorem and the flow past a circular cylinder with circulation, with its stagnation points.
Layer 3 proves Blasius's theorems and the Kutta–Joukowski theorem. Layer 4 treats the Joukowski
map, its injectivity outside an aerofoil circle, the Kutta condition and the lift on a Joukowski
aerofoil.

The roadmap builds on Mathlib's complex analysis (Cauchy's theorem on annuli, removable
singularities, circle integrals) and on Tau Ceti's contour integration (piecewise-`C¹` curves,
winding numbers, the homology form of Cauchy's theorem for cycles, primitives). From the roadmap
IncompressibleFluids it takes the weak divergence and solenoidal fields of its §1.1.

## Conventions

- The plane is `ℂ`, a point `z = x + iy`. A plane vector field is a map `u : ℂ → ℂ`, read as
  `(Re u, Im u)`. With `∂ₓu = fderiv ℝ u z 1` and `∂ᵧu = fderiv ℝ u z I`, its divergence is
  `planarDiv u z = Re ∂ₓu + Im ∂ᵧu`. Its scalar curl `∂ₓu₂ − ∂ᵧu₁` is Tau Ceti's
  `TauCeti.Green.curl (fun x => (u x).re) (fun x => (u x).im) z`, written `curl u` below; where
  `u` is real differentiable it equals `Im ∂ₓu − Re ∂ᵧu` (the chain rule with `Complex.reCLM` and
  `Complex.imCLM`).
- A complex potential is a function `w : ℂ → ℂ`; `velocity w z = conj (deriv w z)`. The complex
  velocity is `W = w′ = u₁ − iu₂`, as in the Dunkel and Solà-Morales notes. Many flows (with
  circulation) have no single-valued potential near a body; Layers 2–4 therefore work with the
  complex velocity `W` directly.
- Circulation is counterclockwise: for a closed curve `γ`, `∮_γ W dz = Γ + iQ` with `Γ` the
  circulation `∮ u·dl` and `Q` the outward flux. Texts that count circulation clockwise use
  `κ = −Γ`; the Kutta circulation `−4πaU sin(α + β)` below is then `κ = 4πaU sin(α + β)`.
- Density `ρ` and Bernoulli constant `C` are real parameters; `bernoulliPressure ρ C W` is
  `C − ρ‖W‖²/2`. No sign condition on `ρ` is needed by any statement.
- Curves are maps `γ : ℝ → ℂ` on a parameter interval `[a, b]` (either order), piecewise `C¹` in
  Tau Ceti's sense (`TauCeti.IsPiecewiseC1On`), and closed when `γ a = γ b`; contour integrals are
  `∫ t in a..b, deriv γ t * f (γ t)`, the form of Tau Ceti's contour library. The curve is a
  streamline when `Im (W (γ t) · γ′(t)) = 0` for all `t` in the interval (at a corner the value of
  `deriv` is `0` and the condition is empty there).
- `pressureForce p γ a b = ∫ t in a..b, i p(t) γ′(t)` and
  `pressureMoment p γ a b = ∫ t in a..b, p(t) Re(conj(γ t) γ′(t))`. For a counterclockwise `γ`,
  `iγ′` is the inward normal times the speed, so these are the force `X + iY` and the
  counterclockwise moment about the origin exerted on the region inside `γ` by a pressure `p`
  along it.
- `milneThomsonImage a f z = conj (f (a²/conj z))`.
- `cylinderVelocity ζ₀ a U α Γ z = U (e^{−iα} − a² e^{iα}/(z − ζ₀)²) + Γ/(2πi (z − ζ₀))`: the
  flow past the circle `‖z − ζ₀‖ = a` with velocity `U e^{iα}` at infinity and circulation `Γ`.
- `joukowski c ζ = ζ + c²/ζ` (at `ζ = 0` Lean's `x/0 = 0` gives `0`; no statement uses that
  value), and `aerofoilCentre c a β = c − a e^{−iβ}`, the centre of the circle of radius `a`
  through `c` whose radius to `c` makes the angle `−β` with the real axis.

## Layer 1: complex potentials

### 1.1 Velocity potential, stream function and trajectories

If `w` is complex differentiable at `z`, prove that the gradient of the velocity potential
`Re w` at `z` is the velocity `u = conj (w′ z)`, that the gradient of the stream function `Im w`
is `iu`, and that along any `C¹` trajectory `x(t)` of the velocity field passing through `z` at
time `t` (that is, `x(t) = z` and `x′(t) = u`) the stream function has derivative `0` and the
velocity potential has derivative `‖u‖²` (`potential_kinematics`). In particular, on an open set
where `w` is holomorphic, `ψ` is constant along every trajectory that stays in it, so
trajectories lie on level sets of `ψ`, and the velocity is orthogonal to `∇ψ` (Solà-Morales,
the opening slide "Plane-parallel motion of a fluid" and the Theorem stated with Problem 8.1).

Route (proved here). The real derivative of `Re ∘ w` at `z` is `h ↦ Re(w′ h)`, and
`Re(w′ h) = ⟪conj w′, h⟫_ℝ`, so the gradient is `conj w′`. Likewise `Im(w′ h) = Re(−i w′ h)` and
`conj(−i w′) = i conj w′`. Along the trajectory, the chain rule gives
`(w ∘ x)′(t) = w′(z) x′(t) = w′ conj w′ = ‖w′‖²`, real, so the imaginary part of the derivative is
`0` and the real part is `‖u‖²`.

*Needs:* Mathlib `gradient`, `HasFDerivAt.restrictScalars`, `HasDerivAt.comp_ofReal` and the chain
rule.

### 1.2 Steady Euler equations and Bernoulli's pressure

If `w` is holomorphic on an open set `Ω` and `z ∈ Ω`, prove that the velocity field `u = conj w′`
has `div u = 0` and `curl u = 0` at `z`, and that with the Bernoulli pressure
`p = C − ρ‖w′‖²/2` it satisfies the steady Euler equation `ρ (u·∇)u + ∇p = 0` at `z`, for every
real `ρ` and `C` (`steady_euler_of_potential`). Here `(u·∇)u` is `fderiv ℝ u z (u z)`.
(Solà-Morales, the opening slide "Plane-parallel motion of a fluid", for div and curl; Tong,
§2.1.4, eq. (2.9), for the steady Euler equation of an irrotational flow.)

Route (proved here). On `Ω`, `w′` is holomorphic with derivative `w″`, so `u = conj ∘ w′` has
real derivative `h ↦ conj(w″ h)`; thus `∂ₓu = conj w″`, `∂ᵧu = −i conj w″`, and (Conventions)
`div u = Re w″ − Re w″ = 0`, `curl u = −Im w″ + Im w″ = 0`. Further
`(u·∇)u = conj(w″ conj w′) = w′ conj w″`, while the real derivative of `‖w′‖²` is
`h ↦ 2 Re(conj w′ · w″ h)`, whose gradient is `2 w′ conj w″`; so
`∇p = −ρ w′ conj w″` and the sum vanishes.

**Checks.**
- `w = z²/2` (the stagnation-point flow `u = (x, −y)`): `div u = 1 − 1 = 0`, `curl u = 0`,
  `(u·∇)u = (x, y)` and `p = C − ρ(x² + y²)/2`, so `ρ(u·∇)u = ρ(x, y) = −∇p`.
- The rigid rotation `u = (−y, x)` has `div u = 0` but `curl u = 2`; it is not the velocity of any
  complex potential, and its pressure `ρ(x² + y²)/2` has the opposite sign to Bernoulli's.

*Needs:* Mathlib `DifferentiableOn.deriv` (holomorphy of `w′` on an open set),
`HasFDerivAt.restrictScalars`, `gradient`, `fderiv_comp`; Tau Ceti `TauCeti.Green.curl`; the
computation of 1.1.

### 1.3 Weak solenoidality

For `Ω` open and `w` holomorphic on `Ω`, prove that the velocity field `conj w′` is solenoidal on
`Ω` in the weak sense of IncompressibleFluids §1.1: it is locally integrable on `Ω` and
`∫ ⟪u, ∇φ⟫ = 0` for every test function `φ` on `Ω` (`isSolenoidalOn_velocity`). The definitions
`HasWeakDivergenceOn` and `IsSolenoidalOn` are copied verbatim from IncompressibleFluids §1.1.

Route (proved here). `u` is continuous on `Ω` (1.2), hence locally integrable there. Given `φ`,
choose a smooth cut-off `χ` with compact support in `Ω` equal to `1` near the support of `φ`;
then `χu` is `C¹` with compact support on `ℂ` and `⟪u, ∇φ⟫ = ⟪χu, ∇φ⟫`. Integrating by parts in
the directions `1` and `i` (Mathlib `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`)
gives `∫ ⟪χu, ∇φ⟫ = −∫ φ div(χu)`, and `div(χu) = div u = 0` on the support of `φ` by 1.2.

*Needs:* 1.2; IncompressibleFluids §1.1 (`HasWeakDivergenceOn`, `IsSolenoidalOn`); Mathlib
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable` and smooth bump functions.

### 1.4 Existence of a complex potential

Let `u` be real differentiable on an open set `Ω`, with `div u = 0` and `curl u = 0` at every
point of `Ω`. Prove that `u` is the velocity field of a complex potential holomorphic on `Ω`
if and only if `∫ t in a..b, γ′(t) conj u(γ t) = 0` for every closed piecewise-`C¹` curve `γ`
in `Ω`, that is, the circulation and the flux of `u` vanish round every closed curve in `Ω`
(`exists_complexPotential_iff`). (Solà-Morales, the opening slides "Plane-parallel motion of a
fluid", and Problem 8.5 for `∮ w′ dz = Γ + iQ`.)

Route (proved here). Write `F = conj ∘ u`. Its real derivative at `z ∈ Ω` has `∂ₓF = conj ∂ₓu`,
`∂ᵧF = conj ∂ᵧu`, and (Conventions) the two conditions `div u = 0`, `curl u = 0` say exactly
`∂ᵧu = −i ∂ₓu`, so `∂ᵧF = i ∂ₓF`: the real derivative is complex linear, and `F` is holomorphic on
`Ω` (Mathlib `hasFDerivAt_of_restrictScalars`). If `w` is a complex potential with `conj w′ = u`,
then `w′ = F` on `Ω` and the contour integral of `F` along a closed curve is `w(γ b) − w(γ a) = 0`
(the fundamental theorem of calculus off the finitely many corners). If the integrals vanish, Tau
Ceti's converse of Cauchy's theorem `TauCeti.Contour.isExactOn_of_forall_closed_integral_eq_zero`
gives a primitive `w` of the continuous function `F` on `Ω`; it is holomorphic and
`velocity w = conj F = u` on `Ω`.

**Checks.**
- `u(z) = conj(1/z) = z/‖z‖²` on `Ω = ℂ ∖ {0}` (a unit source): `div u = curl u = 0`, and round
  the unit circle the integral is `2πi` (circulation `0`, flux `2π`); there is no complex
  potential on `Ω`. On the slit plane the integrals vanish and `Complex.log` is a potential.
- On a star-shaped `Ω` every closed integral of the holomorphic `F` vanishes
  by Cauchy's theorem, so a potential always exists.

*Needs:* Mathlib `hasFDerivAt_of_restrictScalars`,
`intervalIntegral.integral_eq_sub_of_hasDeriv_right`;
Tau Ceti `TauCeti.Green.curl`, `TauCeti.Contour.isExactOn_of_forall_closed_integral_eq_zero`,
`TauCeti.IsPiecewiseC1On.exists_countable_differentiableAt`,
`TauCeti.IsPiecewiseC1On.intervalIntegrable_deriv`.

### Examples

- `w = U e^{−iα} z` is the uniform stream `u = U e^{iα}`; `w = (Γ/(2πi)) log z` on the slit plane
  is the point vortex of circulation `Γ`, whose velocity `conj(Γ/(2πi z))` has circulation `Γ`
  round every circle about `0` and so has no potential on `ℂ ∖ {0}` when `Γ ≠ 0` (1.4).

### Dependencies

1.1 uses Mathlib calculus only; 1.2 uses 1.1's computation; 1.3 uses 1.2 and IncompressibleFluids
§1.1; 1.4 uses Mathlib and Tau Ceti's contour library.

## Layer 2: flows past a circular cylinder

### 2.1 The circle theorem

Let `a > 0` and `f` be holomorphic on an open set `U` containing the closed disc `‖z‖ ≤ a`. Put
`g = milneThomsonImage a f`, `g(z) = conj f(a²/conj z)`, and
`V = {z ≠ 0 : a²/conj z ∈ U}`. Prove: `V` is open and contains `‖z‖ ≥ a`; `g` is holomorphic on
`V`; for `‖z‖ = a` the potential `f + g` is real at `z` and `Re(z (f + g)′(z)) = 0`, so the
circle is a streamline and the velocity has no normal component on it; and at infinity `g`
tends to `conj (f 0)` and `g′` to `0` (`circle_theorem`). Thus inserting the cylinder `‖z‖ ≤ a`
into the flow `f` adds no singularity in `‖z‖ > a` and does not change the flow at infinity
(Milne-Thomson 1940; Solà-Morales, Problem 8.4).

Route (proved here). Since `a` is real, `a²/conj z = conj(a²/z)`, so `g = F ∘ (z ↦ a²/z)` with
`F = conj ∘ f ∘ conj`, which is holomorphic on `conj U` by Mathlib `HasDerivAt.conj_conj`;
hence `g` is holomorphic on `V`, with
`g′(z) = −(a²/z²) conj f′(a²/conj z)`. `V` is the preimage of the open set `U` under the
continuous map `z ↦ a²/conj z` on the open set `z ≠ 0`. If `‖z‖ ≥ a` then
`‖a²/conj z‖ = a²/‖z‖ ≤ a`, so `z ∈ V`. On `‖z‖ = a`, `z conj z = a²` gives `a²/conj z = z`,
so `g(z) = conj f(z)` and `f(z) + g(z) = 2 Re f(z)`. The stream function `Im(f + g)` is then `0`
along `t ↦ a e^{it}`; differentiating, `Im((f + g)′(z) · iz) = Re(z (f + g)′(z)) = 0`. At
infinity `a²/conj z → 0` and `f`, `f′` are continuous at `0 ∈ U`, which gives both limits.

**Checks.**
- `f(z) = U e^{−iα} z` gives `f + g = U(e^{−iα} z + a² e^{iα}/z)`, the flow past the cylinder,
  whose complex velocity `(f + g)′` is `cylinderVelocity 0 a U α 0`.
- The hypothesis that `f` be holomorphic on the whole closed disc matters: for the point vortex
  `f(z) = (Γ/(2πi)) log z` on the slit plane (singular at `0`), the image term is
  `g(z) = −(Γ/(2πi)) log(a²/z)` off the negative real axis, with `g′(z) = (Γ/(2πi))/z`, so the
  velocity of `f + g` has circulation `2Γ`, not `Γ`, round the cylinder.

*Needs:* Mathlib `HasDerivAt.conj_conj`, `DifferentiableOn.comp`; continuity at `0`.

### 2.2 The cylinder with circulation and its stagnation points

For `a > 0`, `ζ₀ ∈ ℂ` and real `U, α, Γ`, prove that `W = cylinderVelocity ζ₀ a U α Γ` is
holomorphic off `ζ₀`; that `Re((z − ζ₀) W(z)) = 0` on the circle `‖z − ζ₀‖ = a` (no normal
velocity); that `∮_{‖z − ζ₀‖ = a} W dz = Γ` (circulation `Γ`, flux `0`); and that `W → U e^{−iα}`
at infinity. For `U > 0`, prove that the stagnation points `W = 0` in `‖z − ζ₀‖ ≥ a` are:

- if `|Γ| ≤ 4πaU`: the two points `ζ₀ + a e^{i(α + θ)}` and `ζ₀ + a e^{i(α + π − θ)}`, with
  `θ = arcsin(Γ/(4πaU))`, both on the circle (one point when `|Γ| = 4πaU`);
- if `|Γ| > 4πaU`: the single point
  `ζ₀ + i e^{iα} (Γ + sign Γ · √(Γ² − 16π²a²U²))/(4πU)`, off the circle on the line through
  `ζ₀` perpendicular to the stream

(`cylinder_flow`). (Tong, §2.4.1, for `ζ₀ = 0` and `α = 0`; Solà-Morales, the slide "The
rotating cylinder flow".)

Route (proved here). `W` is a polynomial in `1/(z − ζ₀)`. On `z − ζ₀ = a e^{iθ}`,
`(z − ζ₀)W = U(a e^{i(θ−α)} − a e^{−i(θ−α)}) + Γ/(2πi)`, whose real part is `0`. The circle
integral of `(z − ζ₀)^{−2}` is `0` and of `(z − ζ₀)^{−1}` is `2πi` (Mathlib
`circleIntegral.integral_sub_zpow_of_ne`, `circleIntegral.integral_sub_inv_of_mem_ball`). For the
stagnation points substitute `z = ζ₀ + e^{iα} s`: then `W = e^{−iα}(U(1 − a²/s²) + Γ/(2πi s))`, and
`W = 0` with `s ≠ 0` iff `U s² − (iΓ/(2π)) s − U a² = 0`, whose roots `s₁, s₂` have
`s₁ s₂ = −a²`. If `|Γ| ≤ 4πaU` the roots are `a(±cos θ + i sin θ)` with `sin θ = Γ/(4πaU)`,
`cos θ = √(1 − sin²θ) ≥ 0`, both of modulus `a`: they are `a e^{iθ}` and `a e^{i(π − θ)}`. If
`|Γ| > 4πaU` the roots are `i(Γ ± √(Γ² − 16π²a²U²))/(4πU)`, purely imaginary with product of
moduli `a²` and distinct moduli, so exactly one has modulus `> a`: the one where the square root
is added with the sign of `Γ`.

**Checks.**
- `Γ = 0`: stagnation points `ζ₀ ± a e^{iα}`, the front and rear of the cylinder along the
  stream.
- `ζ₀ = 0`, `α = 0`, `U = a = 1`, `Γ = 20 > 4π`: the stagnation point is
  `i(20 + √(400 − 16π²))/(4π) ≈ 2.830i`; the other root of the quadratic, `≈ 0.353i`, lies inside
  the circle, and the product of the two moduli is `1 = a²`.
- `|Γ| = 4πaU`: `θ = ±π/2` with the sign of `Γ`, and the two points coincide at
  `ζ₀ + i a e^{iα}` (for `Γ > 0`) or `ζ₀ − i a e^{iα}` (for `Γ < 0`).

*Needs:* Mathlib circle-integral API, `Real.arcsin`, `Real.sqrt`; 2.1 only for orientation (the
case `Γ = 0` is the circle-theorem flow of the uniform stream).

### Examples

- `cylinderVelocity 0 a U 0 Γ = U(1 − a²/z²) + Γ/(2πi z)` (Solà-Morales, "The rotating cylinder
  flow") satisfies `W(−conj z) = conj W(z)`, so the speed and the Bernoulli pressure are even
  under `x ↦ −x`: the elementary form of the zero-drag statement 3.4 for this flow.

### Dependencies

2.1 uses Mathlib only; 2.2 uses Mathlib's circle integrals.

## Layer 3: forces on a body

### 3.1 The theorem of Blasius: force

Let `γ` be a closed piecewise-`C¹` curve on `[a, b]`, `W` continuous on its image, and suppose
`γ` is a streamline of `W`. Prove that for all real `ρ, C` the Bernoulli pressure force
`F = pressureForce (bernoulliPressure ρ C ∘ W ∘ γ) γ a b` satisfies
`conj F = (iρ/2) ∫ t in a..b, γ′(t) W(γ t)²` (`blasius_force`). (Blasius; Dunkel, notes
ch. 20, eqs. (499)–(507); Solà-Morales, "Theorem (of Blasius)".)

Route (proved here, following Dunkel and Solà-Morales). The integrand of `F` is
`iCγ′ − (iρ/2)‖W‖²γ′`; both terms are integrable since `γ′` is (Tau Ceti
`TauCeti.IsPiecewiseC1On.intervalIntegrable_deriv`) and `W ∘ γ` is continuous on the
parameter interval. The constant term contributes `iC conj(γ b − γ a) = 0` after conjugation, by the
fundamental theorem of calculus applied off the finitely many corners. For the other term, put
`r = W γ′`, real by the streamline hypothesis; then `W²γ′ = W r = W conj r = ‖W‖² conj γ′`, so
`conj(−(iρ/2)‖W‖²γ′) = (iρ/2)‖W‖² conj γ′ = (iρ/2)W²γ′` pointwise.

**Checks.**
- The cylinder `‖z‖ = a`, `γ(t) = a e^{it}` on `[0, 2π]`, `W = cylinderVelocity 0 a U 0 Γ`: the
  surface speed is `‖W‖ = |2U sin t − Γ/(2πa)|`, and integrating the pressure gives
  `F = −iρUΓ`, that is `X = 0`, `Y = −ρUΓ`; the contour side is
  `(iρ/2) · 2πi · 2UΓ/(2πi) = iρUΓ = conj F`.
- The streamline hypothesis is needed: on the unit circle `γ(t) = e^{it}`, `t ∈ [0, 2π]`, the
  field `W(z) = 1 + z` is not tangent (`Im(W γ′) = cos t + cos 2t`). Its Bernoulli force is
  `F = −∫ (C − ρ(1 + cos t)) e^{it} dt = ρπ`, while `(iρ/2) ∮ (1 + z)² dz = 0`, since a
  polynomial has zero integral round a closed curve.

*Needs:* Tau Ceti `TauCeti.IsPiecewiseC1On`, `TauCeti.IsPiecewiseC1On.intervalIntegrable_deriv`,
`TauCeti.IsPiecewiseC1On.exists_countable_differentiableAt`; Mathlib
`intervalIntegral.integral_eq_sub_of_hasDeriv_right`.

### 3.2 The theorem of Blasius: moment

Under the hypotheses of 3.1, prove that the moment about the origin of the Bernoulli pressure
thrusts, `pressureMoment (bernoulliPressure ρ C ∘ W ∘ γ) γ a b`, equals
`Re(−(ρ/2) ∫ t in a..b, γ′(t) γ(t) W(γ t)²)` (`blasius_moment`). (The formula is stated, without
proof and without a sign convention for the moment, in the Wikipedia article "Blasius theorem";
the route below is the proof, and the Check fixes the counterclockwise sign.)

Route (proved here). `Re(conj γ · γ′)` is the derivative of `‖γ‖²/2` off the corners, so the
constant pressure `C` contributes `C(‖γ b‖² − ‖γ a‖²)/2 = 0`. For the rest, with `r = Wγ′` real as
in 3.1, `γ W² γ′ = ‖W‖² γ conj γ′`, whose real part is `‖W‖² Re(conj γ · γ′)`; integrate the real
parts.

**Checks.**
- The cylinder centred at `ζ₀ = 1`, `γ(t) = 1 + a e^{it}` on `[0, 2π]`, with `a = 1.3`,
  `U = 0.9`, `α = 0`, `Γ = 2.2`, `ρ = 1.2`, `C = 3.3`, `W = cylinderVelocity 1 a U 0 Γ`. Every
  pressure thrust acts along a radius, through `ζ₀`, so the moment about the origin is that of the
  resultant `F = −iρΓU` (Check of 3.4) applied at `ζ₀`: `Im(conj ζ₀ · F) = −ρΓU = −2.376`. On the
  contour side, with `A = U e^{−iα}` and `s = z − ζ₀`, the coefficient of `1/s` in `z W²` is
  `2ζ₀AΓ/(2πi) − 2U²a² − Γ²/(4π²)`, so `∮ z W² dz = 2ζ₀AΓ + 2πi(−2U²a² − Γ²/(4π²))` and
  `Re(−(ρ/2) ∮ z W² dz) = −ρΓU Re(ζ₀ e^{−iα}) = −2.376`. Quadrature of both integrals gives
  `−2.376`. The opposite sign gives `+2.376`; the imaginary part instead of the real part gives
  `10.7834`.

*Needs:* as 3.1.

### 3.3 The circle identity behind Kutta–Joukowski

Let `W` be holomorphic on `‖z‖ > R₀` and tend to `A` at infinity. Prove that for every `R > R₀`,
`∮_{‖z‖ = R} W² dz = 2A ∮_{‖z‖ = R} W dz` (`circleIntegral_sq_eq_two_mul_circleIntegral`).
(Dunkel, notes ch. 20, eqs. (508)–(514); Solà-Morales, proof of "Corollary (Kutta-Joukowski
Theorem)". Both assume the expansion `W = A + B/z + O(1/z²)`; it is derived here.)

Route (proved here). If `R₀ < 0`, `W` is entire and bounded near infinity, hence bounded, hence
constant equal to `A` (Liouville), and both sides are `0`. Otherwise `R > 0`. The function
`G(ζ) = W(1/ζ)` is holomorphic on `0 < ‖ζ‖ < 1/R₀` and tends to `A` at `0`; by Mathlib's removable
singularity theorem (`Complex.differentiableOn_update_limUnder_of_bddAbove`) it extends
holomorphically with `G(0) = A`, so `G(ζ) = A + Bζ + ζ² H(ζ)` with `H` holomorphic near `0`.
Hence for `‖z‖ ≥ R₁` (some `R₁ > R₀`), `W(z) = A + B/z + E(z)` and
`W(z)² = A² + 2AB/z + E₂(z)` with `‖E(z)‖, ‖E₂(z)‖ ≤ K/‖z‖²`. The integrals of `W` and `W²` over
`‖z‖ = R` do not depend on `R > R₀` (Mathlib
`Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable`), so compute them at a
large radius `R'`: the constant integrates to `0`, `1/z` to `2πi`, and the error terms are at most
`2πR' · K/R'² → 0` (Mathlib `circleIntegral.norm_integral_le_of_norm_le_const`). Thus
`∮ W = 2πiB` and `∮ W² = 2πi · 2AB`.

**Checks.**
- `W(z) = A + B/z + 1/z² + D/(z − z₁) + e^{1/z} − 1` with `‖z₁‖ < R₀`: both sides equal
  `2A · 2πi(B + D + 1)` for every `R > R₀`. With `A = 0.7 − 1.1i`, `B = 0.3 + 0.5i`,
  `D = −0.4 + 0.9i`, `z₁ = 0.2 + 0.6i` and `R₀ = 0.7`, this is `0.1257 + 27.2690i` (to four
  places) at `R = 0.9` and at `R = 3`. The essential singularity of `e^{1/z}` at `0` does not
  matter.

*Needs:* Mathlib `Complex.differentiableOn_update_limUnder_of_bddAbove`,
`Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable`,
`circleIntegral.integral_sub_inv_of_mem_ball`, `circleIntegral.norm_integral_le_of_norm_le_const`,
`Differentiable.apply_eq_apply_of_bounded` (Liouville).

### 3.4 The Kutta–Joukowski theorem and d'Alembert's paradox

Let `Ω` be open and contain `‖z‖ > R₀`, `W` holomorphic on `Ω` with limit `A` at infinity, and
`γ` a closed piecewise-`C¹` curve in `Ω` that is a streamline of `W` and has the same winding
number `n ∈ ℤ` round every point outside `Ω` (Tau Ceti's winding number; `n = 1` for a curve
round a body). Let `Γ` be real with
`∫ t in a..b, γ′(t) W(γ t) = Γ` (the integral is real because `γ` is a streamline: the flux
through `γ` vanishes). Prove that for all real `ρ, C` the Bernoulli pressure force on `γ` is
`F = −iρΓ conj A` (`kutta_joukowski`). Since the velocity at infinity is `conj A` and
`F A = −iρΓ‖A‖²` is purely imaginary, `F` is the velocity at infinity turned by a right angle and
multiplied by `ρΓ`: a lift of size `ρ|Γ|‖A‖` and no drag. In particular a body with no
circulation feels no force (d'Alembert's paradox in the plane). (Kutta 1902, Joukowski 1906;
Solà-Morales, "Corollary (Kutta-Joukowski Theorem)" and the slide on d'Alembert's paradox that
follows it; Dunkel, notes ch. 20, eq. (514).)

Route (proved here). By 3.1, `conj F = (iρ/2) ∫_γ W² dz`. Take `R > max(R₀, 0)`. The cycle
`γ − n · (circle of radius R)` lies in `Ω` and is null-homologous there: a point `z ∉ Ω` has
`‖z‖ ≤ R₀ < R`, so the circle winds once round it (Tau Ceti
`TauCeti.Contour.Cycle.windingNumber_circleCycle_eq_one_of_dist_lt`) and the cycle winds
`n − n = 0` times. Tau Ceti's homology form of Cauchy's theorem for cycles
(`TauCeti.Contour.Cycle.homologyCauchyTheorem`; the cycle integral is additive in the cycle)
applied to `W²` and to `W` gives `∫_γ W² dz = n ∮_{‖z‖ = R} W² dz` and
`Γ = n ∮_{‖z‖ = R} W dz`. By 3.3 the first is `n · 2A ∮_{‖z‖ = R} W dz = 2AΓ`, so
`conj F = iρAΓ` and `F = −iρΓ conj A`.

**Checks.**
- The off-centre cylinder `ζ₀ = 0.4 − 0.2i`, `a = 1.3`, `U = 0.9`, `α = 0.35`, `Γ = 2.2`,
  `ρ = 1.2`, `C = 3.3`, `γ(t) = ζ₀ + a e^{it}`: the pressure integral gives
  `F = −iρΓ U e^{iα}`, about `0.8147 − 2.2319i`, of modulus `ρΓU = 2.376`.
- The same circle run twice (`n = 2`, `t ∈ [0, 4π]`) has circulation `4.4` and force
  `1.6294 − 4.4639i`; run backwards (`n = −1`) it has circulation `−2.2` and force
  `−0.8147 + 2.2319i`; both are `−iρΓ conj A` with that curve's `Γ`.

*Needs:* 3.1, 3.3; Tau Ceti `TauCeti.Contour.windingNumber`, `TauCeti.Contour.circleCycle`,
`TauCeti.Contour.Cycle.homologyCauchyTheorem`, `TauCeti.Contour.Cycle.integral_of_raw`,
`TauCeti.Contour.Cycle.integral_circleCycle`, `TauCeti.Contour.Cycle.windingNumber_of_raw`,
`TauCeti.Contour.Cycle.windingNumber_circleCycle_eq_one_of_dist_lt`.

### Examples

- The cylinder with circulation (2.2) with `ζ₀ = 0`, `Ω = ℂ ∖ {0}` and `R₀ = 0`: every point
  outside `Ω` is `0`, round which the circle `‖z‖ = a` winds once, and 3.4 gives the lift
  `−iρΓU e^{iα}`: the Magnus effect.

### Dependencies

3.1 and 3.2 use Tau Ceti's piecewise-`C¹` curves; 3.3 uses Mathlib; 3.4 uses 3.1, 3.3 and Tau
Ceti's homology Cauchy theorem.

## Layer 4: Joukowski aerofoils

### 4.1 The Joukowski map

For `c > 0` and `J = joukowski c`, prove: for nonzero `ζ₁, ζ₂`, `J ζ₁ = J ζ₂` if and only if
`ζ₁ = ζ₂` or `ζ₁ ζ₂ = c²`; `J` is injective on `‖ζ‖ > c` and maps it onto the complement of the
real segment `[−2c, 2c]`; for `ζ ≠ 0`, `J′(ζ) = 1 − c²/ζ²`, which vanishes exactly at `ζ = ±c`;
`J` maps the circle `‖ζ‖ = c` onto `[−2c, 2c]`, and for `R > c` the circle `‖ζ‖ = R` onto the
ellipse `(x/(R + c²/R))² + (y/(R − c²/R))² = 1`, with foci `±2c` (`joukowski_mapping`).
(Solà-Morales, the slide "The Joukowski Transformation"; Dunkel, notes ch. 20, eq. (487).)

Route (proved here). `J ζ₁ − J ζ₂ = (ζ₁ − ζ₂)(1 − c²/(ζ₁ζ₂))`. If `‖ζ₁‖, ‖ζ₂‖ > c` then
`‖ζ₁ζ₂‖ > c²`, so injectivity follows. For `z ∈ ℂ` the preimages are the roots of
`ζ² − zζ + c² = 0`, with product `c²`. If both roots have modulus `c`, they are `c e^{±iθ}` (a
root `ζ` and `c²/ζ = conj ζ`), and `z = 2c cos θ ∈ [−2c, 2c]`; conversely for
`z = 2c cos θ` the roots are `c e^{±iθ}`. Otherwise one root has modulus `> c`. On `‖ζ‖ = R`,
`J(R e^{it}) = (R + c²/R) cos t + i(R − c²/R) sin t`, which traces the ellipse exactly once; on
`‖ζ‖ = c` it is `2c cos t`. The derivative is that of `ζ + c² ζ⁻¹`.

**Checks.**
- `J(i c) = 0`, `J(c) = 2c`, `J(−c) = −2c`; `z = 0` has the preimages `±ic`, both on the circle,
  so `0` is not in the image of `‖ζ‖ > c`, as the slit predicts.
- `c = 1.1`, `R = 1.7`: `J(R e^{it})` satisfies the ellipse equation with semi-axes `2.4118` and
  `0.9882` (to four places), foci at `±√(2.4118² − 0.9882²) = ±2.2`.

*Needs:* Mathlib `IsAlgClosed.exists_pow_nat_eq` and `quadratic_eq_zero_iff` (roots of the
quadratic), `HasDerivAt.inv`; nothing from Layers 1–3.

### 4.2 Injectivity outside an aerofoil circle

Let `c, a, β` be real and `ζ₀ = aerofoilCentre c a β = c − a e^{−iβ}`, so that the circle
`‖ζ − ζ₀‖ = a` passes through `c`, and suppose it encloses `−c`: `‖−c − ζ₀‖ < a`. Prove that every
`ζ` with `‖ζ − ζ₀‖ ≥ a` and `ζ ≠ c` is nonzero, that its partner `c²/ζ` lies in the open disc
`‖ζ − ζ₀‖ < a`, and that `J′(ζ) = 1 − c²/ζ² ≠ 0`; and that `J = joukowski c` is injective on the
closed exterior `E = {ζ : ‖ζ − ζ₀‖ ≥ a}` (`joukowski_injOn_aerofoil_exterior`). For `c, a > 0` and
`e^{iβ} ≠ 1` the circle reaches inside `‖ζ‖ < c`, where 4.1 gives no injectivity. Consequently, for
`γ(t) = ζ₀ + a e^{it}`, the aerofoil `J ∘ γ` is a simple closed curve (`γ` is injective on
`[0, 2π)`, Mathlib `injOn_circleMap_of_abs_sub_le`), and every function `V` on `E`, such as
`W/J′` in 4.3 and 4.4, defines a function `z ↦ V(ζ)`, `z = J ζ`, on `J(E)`.

Route (proved here). Write `x₀ = Re ζ₀`. Since `‖c − ζ₀‖ = a`,
`‖−c − ζ₀‖² − a² = ‖−c − ζ₀‖² − ‖c − ζ₀‖² = 4c x₀`, so the hypothesis says `c x₀ < 0`. Expanding
both sides, with `a² = (c − x₀)² + (Im ζ₀)²`, gives for every `ζ ∈ ℂ` the identity

  `a²‖ζ‖² − ‖c² − ζ₀ζ‖² = c²(‖ζ − ζ₀‖² − a²) − 2c x₀ ‖ζ − c‖²`.

At `ζ = 0` it reads `‖ζ₀‖² − a² = 2c x₀ − c² < 0`, so `0 ∉ E`. For `ζ ∈ E` with `ζ ≠ c` both
terms on the right are `≥ 0` and the second is `> 0`, so `‖c² − ζ₀ζ‖ < a‖ζ‖`; dividing by
`‖ζ‖ > 0` gives `‖c²/ζ − ζ₀‖ < a`. Next, `1 − c²/ζ² = 0` means `ζ = ±c`; `ζ ≠ c` and `−c ∉ E`.
Finally, for nonzero `ζ₁, ζ₂`, `J ζ₁ − J ζ₂ = (ζ₁ − ζ₂)(1 − c²/(ζ₁ζ₂))` (the identity of 4.1,
which holds for every real `c`). If `ζ₁, ζ₂ ∈ E` and `J ζ₁ = J ζ₂` with `ζ₁ ≠ ζ₂`, then
`ζ₂ = c²/ζ₁`; this lies in the open disc unless `ζ₁ = c`, and then `ζ₂ = c = ζ₁`, a
contradiction.

**Checks.**
- `c = 1.1`, `a = 1.3`, `β = 0.25` (the circle of the Checks of 4.3 and 4.4):
  `ζ₀ ≈ −0.1596 + 0.3216i`, so `c x₀ < 0`; the least modulus on the circle is `a − ‖ζ₀‖ ≈ 0.9410`,
  below `c`; and the largest value of `‖c²/ζ − ζ₀‖` on the circle is `a = 1.3`, attained only at
  `ζ = c`. The symmetric case `β = 0`, `a > c` has `x₀ = c − a < 0` and is covered.
- `−c` on the circle (`x₀ = 0`, that is `a cos β = c`; for instance `c = 1`, `β = 0.7`,
  `a = 1/cos 0.7 ≈ 1.3075`, `ζ₀ ≈ 0.8423i`, or the circle `‖ζ‖ = c` itself): the identity gives
  `‖c²/ζ − ζ₀‖ = a` on the circle, so `ζ ↦ c²/ζ` maps the circle onto itself and `J` is two-to-one
  on it; `J` is not injective on `E`, and the hypothesis is strict for that reason.
- `−c` outside the circle (`c x₀ > 0`): for `c = 1`, `a = 0.8`, `β = 0` (`ζ₀ = 0.2`), the point
  `ζ = 0.2 + 0.8i` of the circle and its partner `1/ζ = (5 − 20i)/17`, at distance `≈ 1.1802`
  from `ζ₀`, both lie in `E` and have the same image.

*Needs:* the identity of 4.1; Mathlib `injOn_circleMap_of_abs_sub_le` for the consequence.

### 4.3 The Kutta condition

Let `c, a > 0`, `β, U, α, Γ` real, `ζ₀ = aerofoilCentre c a β = c − a e^{−iβ}` (so the circle
`‖ζ − ζ₀‖ = a` passes through the trailing-edge point `c`), and
`W = cylinderVelocity ζ₀ a U α Γ`. Prove that the velocity `W(ζ)/J′(ζ)`, as a function of `ζ`
(of `z = J ζ` when the circle encloses `−c`, by 4.2), is bounded on
`{ζ : ‖ζ − ζ₀‖ > a, ‖ζ − c‖ < δ}` for some `δ > 0` if and only if
`Γ = −4πaU sin(α + β)` (`kutta_condition`). (Joukowski's hypothesis; Dunkel, notes
ch. 20, eqs. (489)–(498), the cases `β = 0`.)

Route (proved here). `J′(ζ) = (ζ − c)(ζ + c)/ζ²` has a simple zero at `c` and no other zero
near `c`, and `W` is holomorphic near `c` since `‖c − ζ₀‖ = a > 0`. If `W(c) = 0`, then
`W(ζ) = (ζ − c) h(ζ)` with `h` holomorphic near `c`, and `W/J′ = h(ζ) ζ²/(ζ + c)` is bounded near
`c`. If `W(c) ≠ 0`, then near `c` we have `‖W(ζ)‖ ≥ ‖W(c)‖/2` and `‖ζ²/(ζ + c)‖ ≥ c/4`, so
`‖W/J′‖ ≥ c ‖W(c)‖/(8 ‖ζ − c‖)`; points of the exterior come arbitrarily close to `c`, so the
quotient is unbounded. Finally, with
`c − ζ₀ = a e^{−iβ}`,
`e^{−iβ} W(c) = U(e^{−i(α+β)} − e^{i(α+β)}) + Γ/(2πia) = −i(2U sin(α + β) + Γ/(2πa))`, which
vanishes exactly when `Γ = −4πaU sin(α + β)`.

**Checks.**
- `c = 1.1`, `a = 1.3`, `β = 0.25`, `U = 0.8`, `α = 0.15`: the Kutta value is
  `Γ = −4π · 1.3 · 0.8 sin 0.4 = −5.0893`; approaching `c` along the outward normal at distances
  `10⁻⁴, 10⁻⁸, 10⁻¹²` the speed `‖W/J′‖` is `0.6235` each time, while for `Γ + 0.01` it is
  `6.76`, `6.7 · 10⁴`, `6.7 · 10⁸`.
- The flat plate (`a = c`, `β = 0`, centre `0`): `Γ = −4πcU sin α` (Dunkel, eq. (494)).

*Needs:* 4.1 (`J′`); Mathlib `dslope` or the factorisation
`AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`.

### 4.4 Lift on a Joukowski aerofoil

In the setting of 4.3, assume moreover that the circle encloses `−c`:
`‖−c − ζ₀‖ < a`. Let `γ(t) = ζ₀ + a e^{it}` on `[0, 2π]` (`circleMap`), take the Kutta circulation
`Γ = −4πaU sin(α + β)`, and let the pressure along the aerofoil `J ∘ γ` be Bernoulli's pressure of
the velocity `v(t) = W(γ t)/J′(γ t)` (by 4.2, `J ∘ γ` is a simple closed curve and `v(t)` is the
value at `J(γ t)` of a function on `J(E)`). Prove that for all real `ρ, C` the pressure force on the
aerofoil is `4πiρaU² sin(α + β) e^{iα}` (`joukowski_aerofoil_force`): a lift of size
`4πρaU² |sin(α + β)|`, perpendicular to the stream `U e^{iα}`, and no drag. (Dunkel, notes ch. 20,
§§20.2–20.4, for `β = 0`.)

Route (proved here). The disc `‖ζ − ζ₀‖ ≤ a` contains `−c` in its interior and `c` on its
boundary, hence `0` in its interior; so `γ` avoids `0` and `−c`, and `J ∘ γ` is `C¹` with
`(J ∘ γ)′ = J′(γ) γ′`. Put `v = W(γ)/J′(γ)`; off the single parameter `t_K` with `γ(t_K) = c`,
`v (J ∘ γ)′ = W(γ) γ′`, whose imaginary part is `0` by 2.2 (impermeability). The pointwise
computation of 3.1 then gives, off `t_K`,
`conj(i p (J ∘ γ)′) = −iC conj((J ∘ γ)′) + (iρ/2) W(γ)² γ′ / J′(γ)`, and the constant term
integrates to `0`. By 4.3's factorisation (`W(c) = 0`), `Q = W²/J′` tends to `0` at `c`, the
value Lean's `x/0 = 0` gives it there, so `Q` is continuous on `‖ζ − ζ₀‖ ≥ a` and holomorphic
on `‖ζ − ζ₀‖ > a′` except at `c`, where `a′ < a` is the larger of `‖−c − ζ₀‖` and `‖ζ₀‖`.
Hence its integral over `γ` equals its integral over `‖ζ − ζ₀‖ = R` for every `R > a` (Mathlib
`Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable`, exceptional set `{c}`),
and the same holds for `W²`. On large circles `‖Q − W²‖ = ‖W² c²/(ζ² − c²)‖ ≤ K/R²`, so the two
radius-independent integrals agree. By 3.3 applied to `ζ ↦ W(ζ₀ + ζ)`, with `A = U e^{−iα}` and
the circulation `Γ` of 2.2, the integral of `W²` is `2AΓ`. Hence `conj F = iρAΓ`,
`F = −iρΓ U e^{iα}`, and substituting `Γ` gives the formula.

**Checks.**
- `c = 1.1`, `a = 1.3`, `β = 0.25`, `U = 0.8`, `α = 0.15`, `ρ = 1.25`, `C = −0.4`: the pressure
  integral gives `F ≈ −0.7605 + 5.0322i`, of modulus `4πρaU² sin 0.4 ≈ 5.0893`.
- The flat plate (`a = c`, `β = 0`, centre `0`) is excluded: `−c` lies on the circle, the
  velocity is infinite at the leading edge (for `U sin α ≠ 0`) and the integrand of the pressure
  force is of order `1/|t − π|` there, not integrable.
- The enclosure of `−c` is needed: if the circle through `c` leaves `−c` outside (for instance
  `a < c`, `β = 0`), `W²/J′` has a pole at `−c` between the circle and a large circle, and the
  integral over `γ` differs from `2AΓ` by `2πi` times the residue `−c W(−c)²/2` of `W²/J′` at
  `−c`, which is not `0` in general.

*Needs:* 2.2, 3.3, 4.1, 4.3 (4.2 only for the reading as a flow past the aerofoil); Mathlib
`Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable`, `circleMap`.

### Examples

- Symmetric Joukowski aerofoil (`β = 0`, centre `c − a` with `a > c`): lift `4πρaU² sin α`, as in
  Dunkel's eq. (498) after converting the circulation.

### Dependencies

4.1 uses Mathlib; 4.2 uses the identity of 4.1; 4.3 uses 4.1; 4.4 uses 2.2, 3.3, 4.1 and 4.3, and
4.2 for its reading as a flow past the aerofoil.

## Scope and ownership

Owned here: the definitions in Conventions except the scalar curl, which is Tau Ceti's
`TauCeti.Green.curl` with the same orientation (it is also the scalar vorticity `ω = ∂₁u₂ − ∂₂u₁` of
the `d = 2` identification in IncompressibleFluids §6.1, with the same sign: rigid rotation has
`ω = 2` there and `curl u = 2` in the Check of 1.2), and every target above. Kelvin's circulation
theorem for Euler flows is planned in IncompressibleFluids §6.1 and is not restated; the
time-dependent Euler equations, vortex dynamics and the Biot–Savart law are that roadmap's. Kelvin's
minimum energy theorem is not treated (its proof needs the divergence theorem on a general bounded
domain). Aerofoil moments about the centre of the profile, Kármán–Trefftz profiles, unsteady Blasius
formulas, free streamlines and cavity flows are not treated. Viscous flows past swimmers at zero
Reynolds number are a different subject. That the velocity of 4.3 and 4.4, read as a function of
`z = J ζ`, is holomorphic on the image of the open exterior (by the holomorphic inverse function
theorem) is not stated; 4.4 computes in the parameter `ζ` and does not use it.

The normalized Joukowski map `(w + 1/w)/2` appears in Bernstein-ellipse results: membership in
the open Bernstein ellipse `‖z − 1‖ + ‖z + 1‖ < ρ + 1/ρ` for `‖w‖ ≥ 1` and surjectivity of the
map from `‖w‖ ≥ 1`. 4.1 differs: injectivity on the open exterior, the exact image (the slit
plane) and the exact images of circles, at any `c > 0`; and 4.2 gives injectivity outside
circles that cross `‖ζ‖ = c`.

Prior formalization. facebookresearch/atlas-lean, file
`PhyslibExt/FluidDynamics/IdealAirfoilModels.lean` (commit `9b10bd3`), proves special cases:
`JoukowskiBranch.joukowski_circle` (the circle `‖ζ‖ = a` maps to `2a cos θ`, part of 4.1),
`JoukowskiBranch.joukowski_farFieldZeta` (a right inverse of `ζ + a²/ζ` on `‖z‖ > 2a`, part of
4.1), `JoukowskiBranch.kutta_cancellation` (the flat-plate Kutta circulation, the case `a = c`,
`β = 0` of the circulation value in 4.3), `BlasiusForce.blasiusForce_eq` (the Blasius contour
integral at radius `R` of a velocity assumed to have the expansion
`U e^{−iα} + Γ/(2πi z) + O(‖z‖^{−2})` equals `iρUΓe^{−iα}`, a form of 3.3 with the expansion as
hypothesis), `KuttaJoukowski.blasiusForce_physicalVelocity` (that Blasius integral, on circles
of radius `R > 2a`, for the mapped flat-plate flow with any circulation),
`KuttaJoukowski.signedLift_liftCoefficient_kutta` (the flat-plate lift coefficient
`2π sin α`), and `CylinderPressure.blasiusForce_eq_surfaceForce` (Blasius's theorem 3.1 for the
centred circular cylinder at zero incidence). wappy-x/Mathematics,
`checks/lift_drag_and_boundary_layers_check.lean` (commit `4c772a8`),
`lift_eq_density_mul_speed_mul_circulation`: lift `ρUΓ` and zero drag from the surface pressure
on the circular cylinder. bally65/ckn-lean, `ContactGeometryLean/C954_T3dAlembertKutta.lean`
(commit `3647ac7`), `kutta_joukowski_lift` and `dalembert_zero_drag`, and
`C1092_T3PotentialFlowCirculation.lean`: algebraic consequences of the relation `L = ρUΓ`, which
they take as a hypothesis. For the normalized Joukowski map `(w + 1/w)/2`,
Xuanxuan-Zhao/MathGenome, `MathGenome/Internal/ComplexAnalysis/D12Complex/Ch10/Joukowski.lean`
(commit `8fb83f1`), proves `D12Complex.Joukowski.injOn`, `mapsTo` and `surjOn`: a bijection
from `‖w‖ > 1` onto the plane slit along `[−1, 1]` (4.1 after the scaling `ζ = cw`);
google-deepmind/formal-papers,
`PaperLib/NumericalAnalysis/Approximation/VectorBernsteinEllipse.lean` (commit `91adefe`),
`Complex.image_joukowsky_sphere_eq_frontier_bernsteinEllipse` (circles to ellipses), and
kirill-kondrashov/mlc, `Mlc/Foundations/FKoebeArea.lean` (commit `f089815`),
`MLC.Foundations.Koebe.isInjOn_joukowski` (injectivity of `ζ + 1/ζ` on `‖ζ‖ > 1`). The formula of
`cylinderVelocity` is the standard one; at `ζ₀ = 0` it is atlas-lean's
`JoukowskiBranch.circleVelocity`. None of these is a dependency of Tau Ceti; the theorems here are
stated in their own shape.

## Exact supplier contracts

### From Mathlib

- `gradient` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean`), on `ℂ` as a real inner product
  space.
- `HasFDerivAt.restrictScalars`, `hasFDerivAt_of_restrictScalars`
  (`Mathlib/Analysis/Calculus/FDeriv/RestrictScalars.lean`): complex versus real derivatives.
- `HasDerivAt.comp_ofReal` (`Mathlib/Analysis/Complex/RealDeriv.lean`), `HasDerivAt.conj_conj`.
- `intervalIntegral.integral_eq_sub_of_hasDeriv_right`: the fundamental theorem of calculus from
  right derivatives at interior points (a piecewise-`C¹` curve has them at its corners too).
- `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`: integration by parts on a
  finite-dimensional space.
- `circleIntegral.integral_sub_inv_of_mem_ball`, `circleIntegral.integral_sub_zpow_of_ne`,
  `circleIntegral.norm_integral_le_of_norm_le_const`,
  `Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable`,
  `Complex.differentiableOn_update_limUnder_of_bddAbove`,
  `Differentiable.apply_eq_apply_of_bounded`,
  `circleMap`, `injOn_circleMap_of_abs_sub_le`.
- `fderiv_comp`, `Complex.reCLM`, `Complex.imCLM`: the curl of the components.
- `Complex.IsExactOn` (`Mathlib/Analysis/Complex/HasPrimitives.lean`): a primitive on a set.

### From Tau Ceti

- `TauCeti.Green.curl` (`TauCeti/Analysis/Green/Basic.lean`): the scalar curl `∂ₓQ − ∂ᵧP` of a
  field with real components `P, Q`, used for `curl u` in 1.2 and 1.4.
- `TauCeti.IsPiecewiseC1On` (`TauCeti/Analysis/Calculus/ContDiff/PiecewiseC1On.lean`), with
  `TauCeti.IsPiecewiseC1On.intervalIntegrable_deriv` and
  `TauCeti.IsPiecewiseC1On.exists_countable_differentiableAt`.
- `TauCeti.Contour.windingNumber` (`TauCeti/Analysis/Contour/Winding/Number/Basic.lean`): the
  winding number of a raw curve.
- `TauCeti.Contour.Cycle.homologyCauchyTheorem`, `TauCeti.Contour.Cycle.integral_of_raw`,
  `TauCeti.Contour.Cycle.windingNumber_of_raw`
  (`TauCeti/Analysis/Contour/Cycle/HomologyCauchy.lean`, `.../Cycle/Basic.lean`): a cycle in an
  open set, null-homologous there, has zero integral of every function holomorphic on the set.
- `TauCeti.Contour.circleCycle`, `TauCeti.Contour.Cycle.integral_circleCycle`,
  `TauCeti.Contour.Cycle.windingNumber_circleCycle_eq_one_of_dist_lt`
  (`TauCeti/Analysis/Contour/Cycle/Circle.lean`).
- `TauCeti.Contour.isExactOn_of_forall_closed_integral_eq_zero`
  (`TauCeti/Analysis/Contour/Primitive.lean`): a continuous function on an open set whose integral
  over every closed piecewise-`C¹` curve vanishes has a primitive there.

### From TauCetiRoadmap.IncompressibleFluids

- §1.1 `HasWeakDivergenceOn` and `IsSolenoidalOn`, copied verbatim (with the `variable` line of
  that section) into `Suggested.lean`; used by 1.3.

## References

- J. Dunkel, *Nonlinear Dynamics II: Continuum Systems*, MIT OpenCourseWare 18.354J (Spring
  2015), lecture notes ch. 20 "Classical aerofoil theory", pp. 94–98,
  https://ocw.mit.edu/courses/18-354j-nonlinear-dynamics-ii-continuum-systems-spring-2015/
  (file `MIT18_354JS15_Ch20.pdf`).
- J. Solà-Morales, *Complex Analysis methods for plane potential flows*, course slides 08,
  Universitat Politècnica de Catalunya,
  https://mat.upc.edu/en/people/jc.sola-morales/08complexmethods.pdf.
- D. Tong, *Fluid Mechanics*, lecture notes, University of Cambridge,
  http://www.damtp.cam.ac.uk/user/tong/fluids.html: §2.1.4, §§2.4.1–2.4.2.
- Wikipedia, "Blasius theorem", https://en.wikipedia.org/wiki/Blasius_theorem (read 2026-12-08):
  the statement of the moment formula of 3.2.
- L. M. Milne-Thomson, Hydrodynamical images, Math. Proc. Cambridge Philos. Soc. 36 (1940),
  246–247, doi:10.1017/S0305004100017242 (the circle theorem).
