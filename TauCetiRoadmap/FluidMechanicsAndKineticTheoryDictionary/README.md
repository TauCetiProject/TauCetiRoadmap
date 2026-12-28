# Roadmap: fluid mechanics and kinetic theory, a dictionary

**Summary.** This roadmap defines the objects in which recent research on vortices, steady and
stratified flows, passive scalars, geometric hydrodynamics and collisional kinetic equations states
its main theorems, each at the generality those theorems need, with the elementary facts and the
computed Checks that pin each definition to the intended one. A roadmap on one of those theorems
cites its sections for the definitions and states the theorem itself.

The objects are axisymmetric flows and vortices (the swirl, the Stokes stream function, the point-vortex
system, vortex filaments, the Kelvin–Saffman speed of a viscous ring); steady Euler flows, incompressible
ideal magnetohydrodynamics (MHD), Kelvin–Stuart vortices, locally radial flows, the Rayleigh operator and
inviscid damping; transport, mixing, anomalous dissipation and the Batchelor law on flat tori;
Rayleigh–Bénard convection and the Nusselt number; the L² distance on volume-preserving diffeomorphisms;
and Boltzmann and Landau collision kernels, operators and equations, with the linearized,
Boltzmann–Langevin and tilted Boltzmann equations. Among the facts stated with the definitions:

- For `ε ∈ [0, 1)` the Kelvin–Stuart function `ψ_ε = log((cosh y + ε cos x)/√(1 − ε²))` on the
  periodic strip solves the Liouville equation `−Δψ_ε = −e^(−2ψ_ε)`, so it is a steady Euler flow and,
  as a magnetic flux function with zero velocity, a static MHD equilibrium.
- For `s > 0` the kernel of the axisymmetric Biot–Savart law,
  `F(s) = ∫₀^(π/2) (1 − 2 sin²a)(sin²a + s/4)^(−1/2) da`, equals `(2/k − k)K(k) − (2/k)E(k)` for
  `k = 2/√(4 + s)`, in the complete elliptic integrals of the modulus `k`.
- Let B be a measurable collision kernel with `Λ(r) = ∫ B(r, cos θ) sin²(θ/2) dσ` finite at
  `r = |v − v_*| > 0`, and φ a differentiable function on ℝ^d whose gradient is M-Lipschitz. Averaging
  over the level sets `{cos θ = c}` cancels the first-order term of `φ(v′) − φ(v)`, and the pairing
  kernel `K_φ` of φ obeys `|K_φ(v, v_*)| ≤ (|∇φ(v)| |v − v_*| + ½M |v − v_*|²) Λ(|v − v_*|)`; this is
  what defines the collision operator without Grad's cutoff in weak form.
- For a weight α differentiable at `|z|` and `z ≠ 0` in ℝ^d, the Landau kernel
  `a(z) = α(|z|)(|z|² I − z ⊗ z)` has `Σ_j ∂_j a_ij(z) = −(d − 1) α(|z|) z_i`, which for `d = 3` and the
  Coulomb weight `α(r) = r⁻³` turns the Landau operator into `(a ⋆ f) : ∇²f + 8π f²`.

The roadmap rests mainly on five others. IncompressibleFluids supplies the Euler and Navier–Stokes
equations on the whole space, vorticity, the Biot–Savart law, the Lamb–Oseen vortex and Reynolds
numbers. FluidInterfacesAndBoundaryLayersDictionary supplies
periodic slabs, the no-penetration and no-slip conditions, distributional Euler solutions, the Stokes
problem on open sets, shear flows and vorticity functions. HardSphereDynamicsAndKineticLimits supplies
flat tori, elastic scattering, Maxwellians of every mass, the hard-sphere collision operator, collision
increments and mild solutions of the Boltzmann equation. DifferentialGeometry and GeometricTopology supply
time-dependent flows, the Riemannian volume and the topological group of diffeomorphisms.

Layer 1 below treats axisymmetric flows and vortices, Layer 2 steady flows, planar MHD and the
stability vocabulary of shears, Layer 3 passive scalars and Navier–Stokes on flat tori, Layer 4
Rayleigh–Bénard convection, Layer 5 the L² geometry of volume-preserving diffeomorphisms, and Layer 6
collisional kinetic equations. Each numbered section is one definition with its own *Needs* line, so
that a consumer can cite it alone.

## Conventions

- **Spaces.** ℝ^d is `EuclideanSpace ℝ (Fin d)` with Lebesgue measure; a domain is an open set. The
  dimension is stated in each section. Quantities carry no physical units: a Check that a number is
  dimensionless states its invariance under the rescalings of length and time.
- **Planar rotation and vorticity** (IncompressibleFluids §6.1, Tau Ceti
  `Orientation.rightAngleRotation`, `Orientation.scalarVorticity`). `J` is the quarter turn of the
  oriented plane, `x^⊥ = Jx = (−x₂, x₁)`, `∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`, and the scalar vorticity of a planar
  field is `ω = ∂₁u₂ − ∂₂u₁`. The Biot–Savart kernel is `K₂(x) = x^⊥/(2π|x|²)` (Tau Ceti
  `Orientation.biotSavartKernel`). In space the vorticity is `curl u`. Witness: `ψ = |x|²/2` gives
  `u = ∇^⊥ψ = x^⊥` and `ω = 2 = Δψ`.
- **Two stream-function conventions.** The time-dependent planar sections (§§1.5, 2.5, 2.6) write
  `u = ∇^⊥ψ`, `ω = Δψ`, as IncompressibleFluids does and as MZ24 (1.1) and HHM25 (1.1) do. The steady
  sections on MHD and Kelvin–Stuart vortices (§§2.2, 2.3) keep the convention of LLZ26 and of
  FluidInterfacesAndBoundaryLayersDictionary §6.1: velocity `(∂_yψ, −∂_xψ) = −∇^⊥ψ` and vorticity
  `−Δψ`. The conversion is `ψ ↦ −ψ`. Witness: `ψ = log cosh y` has velocity `(tanh y, 0)` in the
  steady convention, and `−ψ` gives the same field in the time-dependent one.
- **Poisson bracket.** `{f, g} = ∂_x f ∂_y g − ∂_y f ∂_x g`, so that `∇^⊥f · ∇g = {f, g}`. Witness:
  `{x, y} = 1`.
- **Cylindrical coordinates** about the `x₃`-axis: `x = (r cos θ, r sin θ, z)`, `e_r = (cos θ, sin θ, 0)`,
  `e_θ = e₃ × e_r = (−sin θ, cos θ, 0)`, `e_z = e₃`, and `u = u_r e_r + u_θ e_θ + u_z e_z`. In the plane,
  `e_r = x/|x|` and `e_θ = J e_r`. Witness: at `x = (1, 0, 0)`, `e_θ = (0, 1, 0)`.
- **Tori and Fourier modes.** A flat torus is `𝕋 = ℝ^d/Λ` for a lattice Λ (Mathlib `IsZLattice`): the
  flat torus `FlatTorus Λ` of HardSphereDynamicsAndKineticLimits §1.3, with its quotient norm, its Borel
  σ-algebra and its measure, the image of Lebesgue measure on a fundamental domain, of total mass `|𝕋|`
  equal to the covolume of Λ (2 for `Λ = 2ℤ × ℤ`). Its dual lattice is
  `Λ* = {ξ : ⟨ξ, λ⟩ ∈ ℤ for all λ ∈ Λ}`. Fourier coefficients are `f̂(ξ) = ∫_𝕋 f(x) e^(−2πi⟨ξ, x⟩) dx` for
  `ξ ∈ Λ*`, and `∂_j` has symbol `2πiξ_j`. On `(ℝ/2πℤ)^d` this is `k = 2πξ ∈ ℤ^d` with modes `e^(ik·x)`
  (CR26 works on `[−π, π]²`, JS24 on `ℝ²/ℤ²`). Witness: on `ℝ/2πℤ`, `ξ = 1/(2π)` is `k = 1`, and
  `−∂_x² cos x = cos x`.
- **Kinetic variables.** Velocities lie in ℝ^d. The σ-representation of a binary collision is
  `v′ = (v + v_*)/2 + |v − v_*|σ/2`, `v′_* = (v + v_*)/2 − |v − v_*|σ/2`, with `σ ∈ S^(d−1)` and
  `cos θ = ⟨k̂, σ⟩`, `k̂ = (v − v_*)/|v − v_*|` (ISV26, the formulas after (1.1)). The ω-representation of
  HardSphereDynamicsAndKineticLimits §2.1 is `σ_ω(v, w) = (v − ⟨v − w, ω⟩ω, w + ⟨v − w, ω⟩ω)`; it gives
  the same post-collisional pair as the σ-representation for `σ = k̂ − 2⟨k̂, ω⟩ω`. The sphere measure
  `dσ` is `MeasureTheory.Measure.toSphere` of Lebesgue measure, of total mass `|S^(d−1)| = d ω_d`, as in
  HardSphereDynamicsAndKineticLimits. Abbreviations: `f = f(v)`, `f_* = f(v_*)`, `f′ = f(v′)`,
  `f′_* = f(v′_*)`. Witness: `v = (1, 0)`, `v_* = (−1, 0)`, `σ = (0, 1)` give `v′ = (0, 1)`,
  `v′_* = (0, −1)`, `cos θ = 0`; the same pair is `σ_ω(v, v_*)` for `ω = (1, −1)/√2`.
- **Maxwellians.** `M_{ρ,u,T}(v) = ρ(2πT)^(−d/2) e^(−|v − u|²/(2T))` with mass `ρ ≥ 0`, mean velocity `u`
  and temperature `T > 0`; it is `ρ M_{β,u}` for HardSphereDynamicsAndKineticLimits §9.1's probability
  density with `β = 1/T`, the Maxwellian of mass ρ of HardSphereDynamicsAndKineticLimits §9.7.
  Witness: `d = 1`, `ρ = 2`, `u = 0`, `T = 1` gives `M(0) = 2/√(2π) ≈ 0.79788`.
- **Solution concepts.** Every definition names its solution concept. A classical solution has every
  derivative in its equations, continuous where the equations are posed; weak, mild and Leray–Hopf
  solutions are defined where they are used. A time-dependent field has a property at each time when
  the property is stated for fields.

## Layer 1: axisymmetric flows, point vortices and vortex rings

### 1.1 Axisymmetric fields

Let `c ∈ ℝ²` be a centre, or let `ℓ = {c + s a : s ∈ ℝ}` be an axis in ℝ³ with `|a| = 1`; the rotations
about it are the maps `x ↦ c + R(x − c)` with `R ∈ SO(2)`, respectively `R ∈ SO(3)` with `Ra = a`
(Mathlib `Orientation.rotation`, `LinearIsometryEquiv`). A scalar field `f` is axisymmetric if
`f(c + R(x − c)) = f(x)` for all those rotations; a vector field `u` is axisymmetric if it is equivariant,
`u(c + R(x − c)) = R u(x)`. A time-dependent field is axisymmetric if it is so at each time. Away from
the centre or the axis write `u = u_r e_r + u_θ e_θ (+ u_z e_z)` in the coordinates of the Conventions
centred at `c` (and, in space, with `e_z = a`). A field is radial if `u_θ = 0`. (CCSV26, Section 1.1, (1.4)–(1.5),
pp. 2–3; GS24, Section 2.1, (2.1), pp. 7–8.)

- A vector field is axisymmetric if and only if its components `u_r, u_θ` (and `u_z`) depend only on `r`
  (and `z`) away from the axis and the field is equivariant on the axis: `e_r`, `e_θ` and `e_z` are
  themselves equivariant.
- Axisymmetric fields form a linear space, closed under products with axisymmetric scalars; the
  divergence of a `C¹` axisymmetric field and the vorticity of a planar one are axisymmetric scalars, and
  in space the curl of an axisymmetric field is axisymmetric.
- Tau Ceti's circular flow `Orientation.circularFlow ρ`, the field `ρ(|x|²) Jx`, is the planar
  axisymmetric field about 0 with `u_r = 0` and `u_θ(r) = r ρ(r²)`; every planar axisymmetric field with
  `u_r = 0` is such a circular flow, with `ρ(s) = u_θ(√s)/√s` for `s > 0`.

**Checks.**

- In ℝ² about 0, `x^⊥` and `x` are axisymmetric, with `(u_r, u_θ) = (0, r)` and `(r, 0)`; a nonzero
  constant field `b` is not, since `R b ≠ b` for the half turn `R = −I`.
- In ℝ³ about the `x₃`-axis, `e₃` and `(−x₂, x₁, 0)` are axisymmetric and `e₁` is not.
- A continuous axisymmetric planar field vanishes at the centre, since `u(c) = R u(c)` for every
  rotation and only 0 is fixed by all of them; hence `u_r, u_θ → 0` as `r → 0`. In space a continuous
  axisymmetric field is parallel to `a` on the axis, so again `u_r, u_θ → 0` as `r → 0`.
- If `(ρ, v, s)` is a classical solution of the full compressible Euler system on an open subset of
  `ℝ × ℝ²` invariant under the rotations about 0 (CompressibleEulerEquations §1.3), so is
  `(ρ ∘ R⁻¹, R v ∘ R⁻¹, s ∘ R⁻¹)` for every rotation `R`: this is the case `w = 0`, `a = 0` of the
  isometry invariance proved there. The axisymmetric solutions are the fixed points of this action.
- For a planar axisymmetric `C¹` field, `div u = r⁻¹∂_r(r u_r)` and `ω = r⁻¹∂_r(r u_θ)` (CCSV26, the
  display after (1.4)). For `u = x` these give 2 and 0; for `u = x^⊥`, 0 and 2.
- Two uses of "radial" are distinct: a planar radial field here, `u = u_r(r) e_r`, is the gradient of the
  radial function `∫₀^r u_r`, while the radial stream functions (see §2.4) give fields with `u_r = 0`. In space a
  radial field `u_r(r, z) e_r + u_z(r, z) e_z` need not be a gradient: `(0, 0, x₁² + x₂²)` has curl `−2r e_θ`
  (see §1.3).

*Needs:* Mathlib `Orientation.rotation`, `LinearIsometryEquiv`; Tau Ceti `Orientation.circularFlow`;
CompressibleEulerEquations §§1.2 and 1.3 (a Check); IncompressibleFluids §6.1.

### 1.2 The swirl velocity

For an axisymmetric velocity field, the swirl is its azimuthal part `u_θ e_θ`, with scalar coefficient
`u_θ = u·e_θ`, where `e_θ = J(x − c)/|x − c|` in the plane and `e_θ = a × x_h/|x_h|` in space, `x_h` the
component of `x − c` orthogonal to the axis. A field is swirl-free if `u_θ = 0`. The swirl velocity is a
speed; the angular speed is `u_θ/r` (CCSV26 (1.4) and (1.7), pp. 2–3).

- `u_θ` is an axisymmetric scalar, and the counterclockwise circulation of `u` round the circle of
  radius `r` about the centre (in a plane orthogonal to the axis, in space) is `2πr u_θ(r)`.
- The swirl and the swirl-free part `u − u_θ e_θ` of an axisymmetric field are axisymmetric.

**Checks.**

- `x^⊥` has `u_θ = r` and angular speed 1; Tau Ceti's circular flow with profile ρ has angular speed
  `ρ(r²)`.
- `Γ K₂` (IncompressibleFluids §6.2) has `u_θ = Γ/(2πr)` and `u_r = 0`, circulation Γ round every circle;
  the Lamb–Oseen velocity of IncompressibleFluids §4.3 (Tau Ceti `Orientation.lambOseenVelocity`) has
  `u_θ = (Γ/(2πr))(1 − e^(−r²/(4νt)))`, circulation `Γ(1 − e^(−r²/(4νt)))`, which tends to Γ as `r → ∞`.
- For a planar classical solution of the barotropic Euler system with axisymmetric velocity and
  density, the swirl obeys `∂_t u_θ + u_r ∂_r u_θ + r⁻¹ u_θ u_r = 0` and the radial momentum gains the
  centripetal term `r⁻¹ u_θ²` (CCSV26 (1.7a)–(1.7b)), by the identities
  `u_θ e_θ · ∇(f e_r) = r⁻¹ u_θ f e_θ` and `u_θ e_θ · ∇(f e_θ) = −r⁻¹ u_θ f e_r` for radial `f` (CCSV26 (1.5)).
  For `u = x^⊥` (`u_θ = r`, `u_r = 0`) the centripetal term is `r`, the acceleration `−x` of rigid rotation.

*Needs:* §1.1; IncompressibleFluids §§4.3 and 6.2; CompressibleEulerEquations §1.2 (a Check); Tau Ceti
`Orientation.lambOseenVelocity`.

### 1.3 Axisymmetric flows without swirl

A vector field on ℝ³ is axisymmetric without swirl if it is axisymmetric about an axis with zero swirl,
`u = u_r(r, z) e_r + u_z(r, z) e_z`; equivalently, it is equivariant under the rotations about the axis
and under the reflections in the planes containing it. Its vorticity is azimuthal, `ω = ω_θ e_θ` with
`ω_θ = ∂_z u_r − ∂_r u_z` (GS24 (2.1), p. 8). The papers' case is the velocity of the Navier–Stokes
equations with vortex-ring data.

- The equivalence: under a reflection `S` in a plane through the axis, `e_r` and `e_z` are equivariant
  while `e_θ(Sx) = −S e_θ(x)`, so equivariance under `S` forces `u_θ = 0`, and conversely.
- The divergence is `r⁻¹∂_r(r u_r) + ∂_z u_z`.

**Checks.**

- `e₃` and the strain `(x₁, x₂, −2x₃)` are axisymmetric without swirl and divergence-free:
  `(u_r, u_z) = (r, −2z)` and `r⁻¹∂_r(r²) − 2 = 0`. The field `(−x₂, x₁, 0)` is axisymmetric with swirl
  `u_θ = r`, and the reflection `S` in `{x₂ = 0}` reverses it: `u(Sx) = −S u(x)`.
- `u = (0, 0, x₁² + x₂²)` has `curl u = (2x₂, −2x₁, 0) = −2r e_θ`, so `ω_θ = −2r = ∂_z u_r − ∂_r u_z`.
- These fields form a linear space preserved by rotations about the axis, reflections in planes through
  it and translations along it.

*Needs:* §§1.1 and 1.2; IncompressibleFluids §6.1; Mathlib `crossProduct`.

### 1.4 The Stokes stream function and the axisymmetric Biot–Savart law

Let `u = u_r e_r + u_z e_z` be divergence-free and axisymmetric without swirl on `{r > 0}`. A Stokes stream
function of `u` is a function `ψ(r, z)` on the half-plane `H = {(r, z) : r > 0}` with
`u_r = −r⁻¹∂_zψ`, `u_z = r⁻¹∂_rψ`, equivalently `u = curl(r⁻¹ψ e_θ)`; it solves
`−∂_r(r⁻¹∂_rψ) − r⁻¹∂_z²ψ = ω_θ` (GS24 (2.2) and (2.6), p. 8). The sign convention is
GS24's; the other common one is its negative. The axisymmetric Biot–Savart operator sends a bounded
measurable azimuthal vorticity `ω_θ` on `H` with `∫_H r′²(1 + r′² + z′²)^(−3/2)|ω_θ(r′, z′)| dr′ dz′ < ∞`
(for instance one with compact support in the closed half-plane, or with Gaussian decay) to

    ψ(r, z) = (2π)⁻¹ ∫_H √(r r′) F(((r − r′)² + (z − z′)²)/(r r′)) ω_θ(r′, z′) dr′ dz′,
    F(s) = ∫₀^(π/2) (1 − 2 sin²a)(sin²a + s/4)^(−1/2) da,   s > 0

(GS24 (2.4)–(2.5), p. 8). Define `axisymmetricBiotSavartKernel` as the function F, an interval integral
over `[0, π/2]`. Smoothness through the axis is the condition `ω_θ = rζ` and `ψ = r²Ψ` near
`r = 0` with ζ and Ψ smooth and even in `r` (GS24 p. 8). The papers also use these objects in the
self-similar variables `r = r₀(1 + εR)`, `z = r₀ εZ` near a ring of radius `r₀`, which are a change of
variables of `H` and need no definition of their own.

- Uniqueness up to constants: two Stokes stream functions of the same field differ by a constant on
  each connected component of their common domain.
- The elliptic form (`axisymmetricBiotSavartKernel_eq_legendre`): for `s > 0` and `k = 2/√(4 + s) ∈ (0, 1)`,
  `F(s) = (2/k − k) K(k) − (2/k) E(k)` with `K = TauCeti.Real.legendreK` and `E = TauCeti.Real.legendreEc`,
  the complete integrals in the modulus convention of EllipticIntegrals. Route: substitute `a ↦ π/2 − a`,
  so `sin²a + s/4` becomes `k⁻²(1 − k² sin²a)` and `1 − 2 sin²a` becomes
  `(2/k² − 1) − (2/k²)(1 − k² sin²a)`. In the Biot–Savart integral `k² = 4rr′/((r + r′)² + (z − z′)²)`.
- `F` is continuous, positive and decreasing on `(0, ∞)`: `F(s) = ∫₀^(π/2) cos 2a · w_s(a) da` and
  `F′(s) = −⅛ ∫₀^(π/2) cos 2a · w_s(a)³ da` with `w_s(a) = (sin²a + s/4)^(−1/2)` decreasing in `a`, and `cos 2a`
  is odd about `π/4`.
- For such ω_θ the integral converges absolutely at every point of `H`, and ψ solves the equation above in
  the sense of distributions on `H`. When moreover `ω_θ e_θ ∈ L¹ ∩ L²(ℝ³)`, that is
  `∫_H (|ω_θ| + |ω_θ|²) r′ dr′ dz′ < ∞`, and the field `u = curl(r⁻¹ψ e_θ)` lies in `H¹(ℝ³)`, u is the
  three-dimensional Biot–Savart velocity of the vorticity `ω_θ e_θ` (IncompressibleFluids §6.2): `div u` and
  `curl u` are `L²` functions equal to 0 and `ω_θ e_θ` off the axis, a null set, so u is solenoidal with
  vorticity `ω_θ e_θ`. This operator is the axisymmetric reduction of that law: integrating the kernel
  `(4π)⁻¹ ω(y) × (x − y)/|x − y|³`, `ω(y) = ω_θ e_θ(y)`, over the circles of the rotation group gives
  `u = curl(r⁻¹ψ e_θ)` with ψ as above, the solution of `curl curl(r⁻¹ψ e_θ) = ω_θ e_θ` (GS24 (2.6)).

**Checks.**

- The uniform flow `U e_z` has `ψ = Ur²/2`, and `−∂_r(r⁻¹∂_rψ) − r⁻¹∂_z²ψ = −∂_r U = 0 = ω_θ`.
- For every `C²` function ψ on `H` the field `(−r⁻¹∂_zψ) e_r + (r⁻¹∂_rψ) e_z` is divergence-free:
  `r⁻¹∂_r(r u_r) + ∂_z u_z = −r⁻¹∂_r∂_zψ + r⁻¹∂_z∂_rψ = 0`.
- The flux of `u` through the disc of radius `R` at height `z` is `∫₀^R 2πr u_z dr = 2π(ψ(R, z) − ψ(0⁺, z))`,
  and `u_r∂_rψ + u_z∂_zψ = 0`, so ψ is constant along the streamlines of the meridian half-plane.
- The elliptic form at `s = 1`: `k = 2/√5 ≈ 0.894427`, and both sides are `≈ 0.393175`, computed by
  quadrature on each side. Reading the complete integrals as functions of the parameter `m = k²` instead of
  the modulus would evaluate them at modulus `0.8` and give `≈ −0.177026`, a negative value for the positive
  function F.
- Asymptotics: `F(s) = (π/2) s^(−3/2) + O(s^(−5/2))` as `s → ∞` (GS24 (2.7)): expanding
  `(sin²a + s/4)^(−1/2) = 2s^(−1/2)(1 − 2 sin²a/s + O(s⁻²))`, the leading term integrates `cos 2a` to 0
  and the next gives `−4s^(−3/2)∫₀^(π/2) cos 2a sin²a da = (π/2) s^(−3/2)`. At `s = 100`, `F(s) ≈ 1.5251 × 10⁻³`
  against `(π/2) · 10⁻³ ≈ 1.5708 × 10⁻³`. Near 0, `F(s) = log(8/√s) − 2 + O(s log s)` (GS24 (2.7)): at
  `s = 0.01`, `F ≈ 2.38961` against `2.38203`.
- The weighted condition does not make `ω_θ e_θ` integrable on ℝ³: `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` and 0
  elsewhere has weighted integral at most `⅓ ∫₁^∞ z′^(−3) z′^1.8 dz′ = 5/3`, so ψ is defined, but
  `∫_H |ω_θ| r′ dr′ dz′ = ∫₁^∞ z′^1.2/2 dz′ = ∞`, and at `x = 0` the three-dimensional Biot–Savart integrand has
  `∫ |ω_θ|/|y|² dy ≥ (π/2) ∫₁^∞ z′^(−0.8) dz′ = ∞`; hence the extra hypotheses of the identification above.

*Needs:* §1.3; IncompressibleFluids §6.2; EllipticIntegrals §1.1; Tau Ceti `TauCeti.Real.legendreK`,
`TauCeti.Real.legendreEc`; Mathlib `intervalIntegral`.

### 1.5 The point-vortex system

For `N ≥ 1` and circulations `Γ₁, …, Γ_N ∈ ℝ`, the point-vortex system is the ordinary differential
equation `ż_j = (i/2π) Σ_{l≠j} Γ_l / conj(z_j − z_l)`, `j = 1, …, N`, on the open configuration space
`{z ∈ ℂ^N : z_j ≠ z_l for j ≠ l}`; a solution is a maximal solution, defined up to its first collision or
escape. Each vortex moves with the Biot–Savart velocity `Σ_{l≠j} Γ_l K₂(z_j − z_l)` of the others
(IncompressibleFluids §6.2). With `z_j = x_j + i y_j` and
`H(z) = −(2π)⁻¹ Σ_{j<l} Γ_jΓ_l log|z_j − z_l|`, the system reads `Γ_j ẋ_j = ∂H/∂y_j`,
`Γ_j ẏ_j = −∂H/∂x_j`, as the third Check below computes. This is the classical point-vortex system,
going back to Helmholtz (as HHM25 recall, Section 1, p. 2). The papers' case is `N = 4`,
`Γ = (π, π, −π, −π)` with `z₃ = conj z₁`, `z₄ = conj z₂`, where the system becomes HHM25 (1.2), p. 3,
and (2.1) in Section 2.

- The vector field of the system is real-analytic on the configuration space, so the system has unique
  maximal solutions (Mathlib `IsPicardLindelof`).
- Translations, rotations `z ↦ e^(iα) z` and the scaling `z ↦ λz`, `t ↦ λ²t` (λ > 0) map solutions to
  solutions; reversing all circulations reverses time.

**Checks.**

- One vortex of circulation Γ at 0 induces at `z ≠ 0` the velocity `(i/2π) Γ/conj z = (iΓ/2π) z/|z|²`,
  which under `z ↔ x` is `Γ K₂(x)`, Tau Ceti `Orientation.biotSavartKernel` scaled by Γ: counterclockwise
  for `Γ > 0`.
- Two vortices at distance `d` with `Γ₁ + Γ₂ ≠ 0`: `w = z₁ − z₂` satisfies `ẇ = (i/2π)(Γ₁ + Γ₂) w/|w|²`,
  so they rotate rigidly about the centre of vorticity `(Γ₁z₁ + Γ₂z₂)/(Γ₁ + Γ₂)` with angular velocity
  `(Γ₁ + Γ₂)/(2πd²)`. With `Γ₂ = −Γ₁`, `ẇ = 0` and both translate with velocity `−(iΓ₁/2π) w/d²`, of speed
  `|Γ₁|/(2πd)`, perpendicular to their separation.
- Differentiating H: `∂H/∂y_j = −(2π)⁻¹ Σ_{l≠j} Γ_jΓ_l (y_j − y_l)/|z_j − z_l|² = Γ_j Re ż_j`, and similarly for
  `x_j`; H and the centre of vorticity `Σ Γ_j z_j` are conserved, the latter because the double sum
  `Σ_{j≠l} Γ_jΓ_l/conj(z_j − z_l)` is antisymmetric.
- For `N = 4`, `Γ = (π, π, −π, −π)`, `z₃ = conj z₁`, `z₄ = conj z₂`, the system for `(z₁, z₂)` is
  `ż_k = (i/2)[1/conj(z_k − z_(3−k)) − 1/conj(z_k − conj z_k) − 1/conj(z_k − conj z_(3−k))]`, HHM25 (1.2),
  since `(i/2π)·π = i/2`; and the symmetry is preserved, conjugating a solution and exchanging the pairs
  giving a solution.

*Needs:* IncompressibleFluids §6.2; Tau Ceti `Orientation.biotSavartKernel`; Mathlib `IsPicardLindelof`.

### 1.6 Vortex filaments

For an oriented closed rectifiable curve `C ⊂ ℝ³`, given as a closed Lipschitz loop up to
orientation-preserving reparametrisation, and `Γ ∈ ℝ`, the vortex filament `Γδ_C` is the ℝ³-valued
measure with `⟨Γδ_C, φ⟩ = Γ ∮_C φ · dx` for continuous `φ : ℝ³ → ℝ³`: Γ times the integration current of C
(GS24 (1.3) and its footnote, p. 1; Mathlib `curveIntegral`, `MeasureTheory.VectorMeasure`). When C is a
circle it is a singular vortex ring.

- `Γδ_C` is a finite ℝ³-valued Borel measure supported on C, with total variation at most `|Γ|` times the
  length of C, and linear in Γ.
- Restricted to `C¹` gradients it vanishes, and its distributional divergence is 0.

**Checks.**

- `⟨Γδ_C, ∇f⟩ = Γ ∮_C ∇f · dx = 0` for every `C¹` function f, since C is closed: the filament is
  divergence-free in the sense of distributions.
- Reversing the orientation of C changes `Γδ_C` to `−Γδ_C`; an orientation-preserving reparametrisation
  leaves it unchanged; for a simple curve its total variation is `|Γ|` times the length of C.
- For the counterclockwise circle of radius `r₀` in `{x₃ = 0}`, `x(θ) = r₀(cos θ, sin θ, 0)`, the impulse
  `½ ∫ x × d(Γδ_C) = ½ Γ ∫₀^(2π) x × x′ dθ = Γπr₀² e₃`.
- With GS24's orientation, for this circle and `Γ > 0` the ring moves in the `+x₃` direction (GS24 p. 2),
  the direction of the impulse.

*Needs:* IncompressibleFluids §6.1; Mathlib `curveIntegral`, `MeasureTheory.VectorMeasure`, `crossProduct`.

### 1.7 The Kelvin–Saffman speed of a viscous vortex ring

For a ring of radius `r₀ > 0` and circulation Γ in a fluid of kinematic viscosity `ν > 0`, the
Kelvin–Saffman speed at time `t > 0` is

    V(t) = (Γ/(4π r₀)) (log(8 r₀/√(νt)) − (3/2) log 2 − (1 − γ_E)/2),

with `γ_E` the Euler–Mascheroni constant (Mathlib `Real.eulerMascheroniConstant`), and the translation of
the ring is `a₃(t) = ∫₀^t V(s) ds`, an improper integral that converges at 0 (GS24 (1.4)–(1.5), p. 2, and
Theorem 1.1, p. 3, whose statement defines `a(t)`). This is Kelvin's thin-ring formula
`(Γ/(4πr₀))(log(8r₀/d) − C)` (GS24 (1.4)) with `d = √(νt)` and Saffman's constant for a Gaussian core,
`C = (3/2) log 2 + (1 − γ_E)/2`.

- `V` is real-analytic on `(0, ∞)`, linear in Γ, and `|V(s)| ≤ A + B|log s|` near 0, so `V` is integrable
  on `(0, t]`.

**Checks.**

- `V(t) = (Γ/(4πr₀))(log(8r₀/√(4νt)) − ½(1 − γ_E + log 2))`, the form with core width `√(4νt)`, since
  `log √4 = log 2`; and `½(1 − γ_E + log 2) ≈ 0.557966`.
- `V(t) = A − (Γ/(8πr₀)) log t` with `A` independent of t, so `V(t) → +∞` as `t → 0⁺` when `Γ > 0`, and
  `a₃(t) = ∫₀^t V = tV(t) + Γt/(8πr₀)`, finite.
- With `τ = Γt/r₀²` and the circulation Reynolds number `Re = Γ/ν` (IncompressibleFluids §4.5),
  `log(8r₀/√(νt)) = log 8 − ½ log(τ/Re)`, so `(4πr₀/Γ) V` is a function of τ and Re alone (GS24 (1.6)).
- At `Γ = 4π`, `r₀ = 1`, `νt = 1`: `V = log 8 − (3/2) log 2 − (1 − γ_E)/2 = (3/2) log 2 − 0.2113922 ≈ 0.8283`.

*Needs:* §1.6; IncompressibleFluids §4.5; Mathlib `Real.eulerMascheroniConstant`, `intervalIntegral`.

### Examples

The rigid rotation `x^⊥` and the point vortex `ΓK₂` as axisymmetric planar fields; the strain
`(x₁, x₂, −2x₃)` and the uniform flow `e₃` with Stokes stream function `r²/2`; the translating and the
rotating vortex pair; the counterclockwise vortex ring of radius `r₀` with impulse `Γπr₀² e₃` and its
Kelvin–Saffman speed.

### Dependencies

§§1.1 and 1.3 need IncompressibleFluids §6.1; §1.1 needs CompressibleEulerEquations §§1.2–1.3 (for the
Check on the full system) and §1.2 needs CompressibleEulerEquations §1.2 (for the Check on the barotropic
system); §1.2 needs IncompressibleFluids §§4.3 and 6.2; §1.4 needs IncompressibleFluids §6.2
and EllipticIntegrals §1.1; §1.5 needs IncompressibleFluids §6.2; §1.6 needs IncompressibleFluids §6.1;
§1.7 needs IncompressibleFluids §4.5 (Reynolds numbers). Within the layer:
1.1 → 1.2 → 1.3 → 1.4, and 1.6 → 1.7.

## Layer 2: steady Euler flows, planar ideal MHD and shear-flow stability

### 2.1 Steady Euler flows

Let `n ≥ 2` and let Ω be an open subset of ℝⁿ, or of the interior of a periodic slab
`(ℝ^(n−1)/Λ) × J` (FluidInterfacesAndBoundaryLayersDictionary §1.1), whose boundary is empty or a `C¹`
hypersurface with unit normal ν. A steady Euler flow on Ω is a pair `(u, p)` of a velocity
`u : Ω → ℝⁿ`, continuously differentiable up to the boundary (u and `∇u` extend continuously to the
closure), and a pressure `p ∈ C¹(Ω)`, with

    (u·∇)u + ∇p = 0  and  div u = 0  in Ω,      u·ν = 0  on ∂Ω,

the last being the no-penetration condition of FluidInterfacesAndBoundaryLayersDictionary §1.2 in its
classical form, and the equations those of the classical Euler solutions of IncompressibleFluids §6.1 with
no time dependence. Functions on a slab are its periodic lifts, so
the pressure is periodic.

The planar stream-function form. Let Ω be a connected open subset of ℝ² with `C¹` boundary, the channel
`(ℝ/Lℤ) × (a, b)`, or the periodic strip `(ℝ/Lℤ) × ℝ` (the periodic plane of
FluidInterfacesAndBoundaryLayersDictionary §1.1), and let `ψ ∈ C³(Ω)` with `u = ∇^⊥ψ` continuously
differentiable up to the boundary and, on the periodic strip, bounded. Then `(u, p)` is a steady Euler
flow for some `p` if and only if `∇^⊥ψ · ∇Δψ = {ψ, Δψ} = 0` in Ω (Δψ is constant along streamlines) and
ψ is constant on each connected component of ∂Ω; the pressure is then `p = −|u|²/2 + P` with
`dP = Δψ dψ`. This is the form in which EHSX26 write steady flows, with `ψ = 0` on the boundary of a
simply connected bounded domain (EHSX26, Sections 1.1–1.2, (1.1)–(1.4), pp. 2–3). Route: in
the plane `(u·∇)u = ∇(|u|²/2) − Δψ ∇ψ`, so a pressure exists exactly when the closed 1-form `Δψ dψ`
(closed because `dΔψ ∧ dψ = 0`) is exact. On a domain with `C¹` boundary every cycle is homologous to a
sum of curves parallel to boundary components, on which the integral tends to 0 because ψ is constant
on each component; in the channel the walls carry the cycle. On the strip, integrating over
`(ℝ/Lℤ) × (y₁, y₂)` gives `(y₂ − y₁) ∮ Δψ ∂_xψ dx = ∮ u₁u₂(x, y₁) dx − ∮ u₁u₂(x, y₂) dx`, which is bounded
for bounded u, so the period vanishes.

- Restriction: if `Ω′ ⊆ Ω` is open, with boundary empty or a `C¹` hypersurface with unit normal ν′, and
  `u·ν′ = 0` on all of `∂Ω′`, then `(u, p)` restricted to `Ω′` is a steady Euler flow on `Ω′` (u and `∇u`
  extend continuously to the closure of `Ω′`, which lies in that of Ω). Examples: a union of connected
  components of Ω, and a region whose boundary is tangent to u, such as a disc centred at 0 for a circular
  flow. On an arbitrary open subset the equations survive but the boundary condition on `∂Ω′ ∩ Ω` need not
  (fourth Check).
- The isometries of ℝⁿ or of the slab, and the scaling `(u, p) ↦ (λu, λ²p)`, `λ ∈ ℝ`, preserve steady
  Euler flows.

**Checks.**

- Every `C¹` shear `(U(y), 0)` in the channel `{0 < y < 1}` (FluidInterfacesAndBoundaryLayersDictionary
  §2.2) with constant pressure is a steady Euler flow: `(u·∇)u = U(y)∂_x(U(y), 0) = 0`. So is every
  circular flow `v(r)e_θ` on a disc or annulus centred at 0 with `p′(r) = v(r)²/r`: for Tau Ceti's
  circular flow with a continuous profile ρ differentiable at `|x|²` and the pressure
  `TauCeti.circularPressure ρ`, `(u·∇)u + ∇p = 0` is
  `Orientation.fderiv_circularFlow_apply_self_add_gradient_circularPressure`, and the field is tangent to
  every circle about 0. These are the shear and radial classes of EHSX26 p. 2.
- A stream function with a vorticity function, `Δψ = F(ψ)` with `F ∈ C¹` (FluidInterfacesAndBoundaryLayersDictionary
  §6.1, after the conversion `ψ ↦ −ψ`), has `{ψ, Δψ} = F′(ψ){ψ, ψ} = 0` (EHSX26 p. 3), and
  `p = −|u|²/2 + G(ψ)` with `G′ = F` is a pressure on any domain, the periodic strip included: then
  `Δψ dψ = dG(ψ)` is exact.
- The flow past a disc of FluidInterfacesAndBoundaryLayersDictionary §1.2,
  `u = ∇(x₁ + x₁/|x|²)` on `{|x| > 1}` with `p = −|u|²/2`, is a steady Euler flow on the exterior domain:
  u is a gradient, so `∇u` is symmetric and Tau Ceti `TauCeti.fderiv_apply_self_add_gradient_neg_norm_sq_div_two_eq_zero`
  gives `(u·∇)u + ∇p = 0`; it is harmonic, so divergence-free; and `u·ν = (1 − 1/r²) cos θ = 0` at `r = 1`.
- The uniform flow `e₁` on the unit disc satisfies the equations inside but `u·ν = cos θ` on the circle,
  so it is not a steady Euler flow on the disc, although it is the restriction of the steady Euler flow
  `(e₁, 0)` on ℝ², whose boundary is empty: restriction needs `u·ν′ = 0` on the new boundary. The rotation
  `x^⊥` restricted from ℝ² to the unit disc has `u·ν′ = x^⊥·x = 0` on the circle and is one.
- A steady Euler flow is a stationary velocity–pressure solution of
  FluidInterfacesAndBoundaryLayersDictionary §2.1 with zero force, by integration by parts.
- A field with a stream function only locally falls outside the stream-function form. On the periodic
  strip `(ℝ/2πℤ) × ℝ` the field `u = (−2y, 1)` is locally `∇^⊥(x + y²)` but has no single-valued stream
  function (its vertical flux `∮ u₂ dx = 2π` is not zero), and it is unbounded. It has constant vorticity
  `2 = Δψ`, so `{ψ, Δψ} = 0`,
  but `(u·∇)u = (−2, 0)` is the gradient of no periodic function, and `∮ Δψ ∂_xψ dx = 4π`, in agreement with
  the strip identity of the route, `(y₂ − y₁) · 4π = ∮ u₁u₂(x, y₁) dx − ∮ u₁u₂(x, y₂) dx` for `u₁u₂ = −2y`;
  on ℝ² it is a steady Euler flow with `p = 2x₁`.

*Needs:* FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 and 6.1; IncompressibleFluids
§6.1; Tau Ceti `Orientation.circularFlow`, `TauCeti.circularPressure`,
`Orientation.fderiv_circularFlow_apply_self_add_gradient_circularPressure`,
`TauCeti.fderiv_apply_self_add_gradient_neg_norm_sq_div_two_eq_zero`.

### 2.2 The incompressible ideal MHD equations

On an open subset Ω of ℝ^d, `d ≥ 2`, or of the interior of a periodic slab, and an open time interval
I, a classical solution of the incompressible ideal magnetohydrodynamic equations is a triple
`(u, B, p)` of a velocity, a magnetic field and a total pressure, of class `C¹` on `I × Ω`, with

    ∂_t u + (u·∇)u − (B·∇)B + ∇p = 0,    ∂_t B + (u·∇)B − (B·∇)u = 0,    div u = div B = 0,

the magnetic field in Alfvén units and the magnetic pressure `|B|²/2` absorbed into p: the classical
incompressible ideal MHD system, of which LLZ26 (Section 1.1.2, p. 5) write only the planar form below. The
planar form: on a connected planar domain or periodic slab write `u = (∂_yψ, −∂_xψ)`, `B = (∂_yφ, −∂_xφ)`,
`ω = −Δψ`, `J = −Δφ` (the steady convention of the Conventions); for `C³` stream and flux functions the
equations imply

    ∂_t φ = {ψ, φ},      ∂_t ω = {ψ, ω} + {J, φ}

after adding to φ a function of t alone (LLZ26 (1.8), p. 5), the second equation being the curl of the
momentum equation. Conversely, a `C³` solution `(ψ, φ)` of the planar form comes from a solution `(u, B, p)`
exactly when the field `G = ∂_tu + (u·∇)u − (B·∇)B`, whose curl vanishes by the second equation, is a
gradient at each time; then `∇p = −G` fixes p up to a function of t. This always holds on a simply connected
domain; on the periodic strip and on a channel `(ℝ/Lℤ) × (a, b)` it means that `∮ G₁(t, x, y) dx = 0` over one,
equivalently every, circle `{y = const}`. A weak solution of the planar form on
`[0, T) × S`, S the periodic strip `(ℝ/2πℤ) × ℝ` or a planar domain, with data `(ω₀, φ₀)`, in a class X
of pairs (a parameter: LLZ26 take perturbation spaces of a steady state, Theorem 1.6, p. 7), is a pair
`(ω, φ) ∈ X` with stream and current functions ψ, J related by `ω = −Δψ`, `J = −Δφ`, such that `ω∇^⊥ψ`,
`φ∇^⊥ψ` and `J∇^⊥φ` are locally integrable and, for every test function η compactly supported in
`[0, T) × S`,

    ∫∫ φ (∂_t η − ∇^⊥ψ·∇η) + ∫ φ₀ η(0) = 0,
    ∫∫ ω (∂_t η − ∇^⊥ψ·∇η) + ∫∫ J ∇^⊥φ·∇η + ∫ ω₀ η(0) = 0,

which is the planar form written as `∂_tφ = div(φ∇^⊥ψ)`, `∂_tω = div(ω∇^⊥ψ) − div(J∇^⊥φ)`, tested against η
and integrated by parts in t and x; since the velocity is `u = −∇^⊥ψ`, the transport terms are
`∂_tη + u·∇η`, as in §3.2. A static equilibrium is a time-independent solution with `u = 0`.

- Classical planar solutions are weak solutions of the planar form; rotations, translations and the
  scaling `(u, B, p) ↦ (λu, λB, λ²p)` with `t ↦ λt` act on solutions.

**Checks.**

- `B = 0` reduces the system to the incompressible Euler equations (IncompressibleFluids §6.1), and in
  the planar form to `∂_tω = {ψ, ω}`, the vorticity equation.
- A shear magnetic field `B = (b(y), 0)` with `u = 0` and constant p is a static equilibrium:
  `(B·∇)B = b(y)∂_x(b(y), 0) = 0` and `div B = 0`.
- In the planar form the induction equation is the transport equation `∂_tφ + u·∇φ = 0`, since
  `u·∇φ = ∂_yψ ∂_xφ − ∂_xψ ∂_yφ = −{ψ, φ}`; and `curl((B·∇)B) = (B·∇)J = −{φ, J} = {J, φ}` for planar
  divergence-free B, which gives the vorticity form.
- The static solutions of the planar form (ψ = 0) are the flux functions φ with `{J, φ} = 0`, in particular
  every φ with `−Δφ = g(φ)`, since `{g(φ), φ} = g′(φ){φ, φ} = 0`. Such a φ is a static equilibrium of the system
  on every planar domain, the periodic strip included: `(B·∇)B = ∇(|B|²/2) + J∇φ = ∇(|B|²/2 + G(φ))` with
  `G′ = g`, so `p = |B|²/2 + G(φ)`.
- The converse needs the gradient condition. On the periodic strip `(ℝ/2πℤ) × ℝ` take `ψ = t y` and `φ = 0`:
  then `u = (t, 0)`, `B = 0`, `ω = J = 0`, and both equations of the planar form read `0 = 0`, but
  `G = ∂_tu = (1, 0)` has `∮ G₁ dx = 2π ≠ 0`, and `∇p = (−1, 0)` gives `p = −x + f(t, y)`, which is not
  2π-periodic, so no pressure exists on the strip; on ℝ² the same ψ is a solution with `p = −x`. On the annulus
  `{1 < |x| < 2}`, `ψ = c(t) log r` and `φ = 0` give `ω = 0` and `u = −c(t)∇θ`, while
  `G = −c′(t)∇θ + ∇(|u|²/2)` has circulation `−2πc′(t)` round the hole.
- For divergence-free u and B, `(u·∇)B − (B·∇)u = −curl(u × B)`, so the induction law is
  `∂_tB = curl(u × B)`, that of the compressible ideal MHD system of QuasilinearHyperbolicSystems §5.3
  with `div u = 0`; the momentum laws differ, the compressible one carrying the density and the
  Lorentz force `(curl B) × B = (B·∇)B − ∇(|B|²/2)`.
- The sign of the weak form: on the strip take `ψ = y` (velocity `(1, 0)`), `ω = 0` and the travelling flux
  function `φ = f(x − t)` with f smooth, 2π-periodic and nonconstant, so `J = −f″(x − t)`. It is a classical solution:
  `{ψ, φ} = −f′(x − t) = ∂_tφ` and `{J, φ} = 0`. In the first identity `∇^⊥ψ = (−1, 0)`, and integrating by
  parts gives `∫∫ f′η − ∫∫ f′η = 0`; the second holds since `J∇^⊥φ·∇η = −f″f′ ∂_yη` integrates to 0 in y.
  With `+∇^⊥ψ·∇η` in place of `−∇^⊥ψ·∇η`, the first identity would equal `2∫∫ f′(x − t) η`, not 0 for
  general η: that is the weak form of the time-reversed system.

*Needs:* §2.1; IncompressibleFluids §6.1; FluidInterfacesAndBoundaryLayersDictionary §1.1;
QuasilinearHyperbolicSystems §5.3.

### 2.3 Kelvin–Stuart vortices

For `ε ∈ [0, 1)`, the Kelvin–Stuart function on the periodic strip `(ℝ/2πℤ) × ℝ` is

    ψ_ε(x, y) = log((cosh y + ε cos x)/√(1 − ε²)).

Define `kelvinStuart ε` as this function on the plane, the periodic lift of `ψ_ε`. It solves the Liouville
equation `−Δψ_ε = g(ψ_ε)` with `g(s) = −e^(−2s)` (LLZ26, Section 1.1.1, (1.3)–(1.6), p. 3; Stuart's solution
of 1967, as LLZ26 cite it). As a stream function in the steady convention it
gives the Kelvin–Stuart vortex `u_ε = (∂_yψ_ε, −∂_xψ_ε)` with vorticity `ω_ε = −Δψ_ε = g(ψ_ε)`, a row of
cat's-eye vortices, which for `ε = 0` is the hyperbolic-tangent shear layer; as a magnetic flux function
`φ_ε = ψ_ε` with zero velocity and current `J_ε = g(φ_ε)` it is a static equilibrium of §2.2, a chain of
magnetic islands (LLZ26, Section 1.1.2, (1.9), p. 5).

- The Liouville equation (`neg_laplacian_kelvinStuart`): for `0 ≤ ε < 1` and every point of the plane,
  `−Δψ_ε = −(1 − ε²)/(cosh y + ε cos x)² = −e^(−2ψ_ε)`. Route: with `F = cosh y + ε cos x`,
  `Δ log F = (FΔF − |∇F|²)/F²` and `FΔF − |∇F|² = cosh²y − ε²cos²x − sinh²y − ε²sin²x = 1 − ε²`.
- `ψ_ε` is real-analytic on the strip, and `u_ε = (sinh y, ε sin x)/(cosh y + ε cos x)` is bounded:
  `cosh y + ε cos x ≥ cosh y − ε ≥ (1 − ε) cosh y`, so `|u_ε| ≤ (|sinh y| + ε)/((1 − ε) cosh y) ≤ (1 + ε)/(1 − ε)`.

**Checks.**

- The constant `√(1 − ε²)` is the normalisation that makes the nonlinearity `e^(−2ψ)` free of ε:
  `log(cosh y + ε cos x)` has the same Laplacian but solves `−Δψ = −(1 − ε²)e^(−2ψ)`. At `ε = 1/2` and
  `(x, y) = (0, 0)` its Laplacian is `0.75/2.25 = 1/3` while its `e^(−2ψ)` is `1/2.25 ≈ 0.444444`.
- `ε = 0`: `ψ₀ = log cosh y`, velocity `(tanh y, 0)`, the hyperbolic-tangent shear layer, with vorticity
  `−1/cosh²y`.
- `ψ_ε` is 2π-periodic and even in x and in y; `ψ_ε(x, y) − |y| → log(1/(2√(1 − ε²)))` as `|y| → ∞`, so
  the velocity tends to `(±1, 0)`.
- Its vorticity is a function of `ψ_ε`, so after the conversion `ψ ↦ −ψ` the second Check of §2.1
  (with `F(s) = −e^(2s)`) makes it a steady Euler flow on the strip; with `u = 0`, the fourth Check of
  §2.2 makes it a static MHD equilibrium.
- At `ε = 1/2`, `(x, y) = (0, 0)`: `ψ = log(1.5/√0.75) = log √3 ≈ 0.549306` and
  `−Δψ = −0.75/2.25 = −1/3 = −e^(−2 log √3)`.

*Needs:* §§2.1 and 2.2; FluidInterfacesAndBoundaryLayersDictionary §§1.1 and 6.1; Mathlib
`Laplacian.laplacian`.

### 2.4 Locally radial flows

A stationary planar velocity field v on ℝ² is locally radial if there are pairwise disjoint connected
open sets `U_k` (finitely or countably many, locally finite), centres `c_k ∈ ℝ²` and measurable radial
profiles `a_k` with `v(x) = a_k(|x − c_k|)(x − c_k)^⊥` on `U_k` and `v = 0` off `⋃_k U_k`; the support of
v is then contained in the union of the closures of the `U_k`. When each `r a_k(r)` is locally integrable on
the radii `|x − c_k|`, `x ∈ U_k`, this says equivalently that on each `U_k`, `v = ∇^⊥ψ_k` for a stream
function radial about `c_k`, `ψ_k(x) = A_k(|x − c_k|)` with `A_k′(r) = r a_k(r)`, in `W^(1,1)_loc(U_k)`; for
`a(r) = |r − 1|⁻¹` on the annulus `1/2 < |x| < 2` there is no such stream function. The papers'
case is a compactly supported stationary weak solution of the Euler equations on ℝ² in the
velocity–pressure sense of FluidInterfacesAndBoundaryLayersDictionary §2.1, there called locally radial
when it is obtained by putting radial solutions with disjoint supports side by side (EFRS25, Section 1, the
paragraph after (1.4), p. 4, and Theorem 1.3, p. 5). The notion of this section contains that one and is
strictly wider (third Check): a field that is not locally radial here is not locally radial in that sense.

- A radial field `a(|x − c|)(x − c)^⊥` with `∫₀^R |a(r)|² r³ dr < ∞` for every R is a stationary weak
  solution with the radial pressure `P(|x − c|)`, `P′(r) = r a(r)²`; a locally finite sum of such fields `w_k`
  whose sets `{w_k ≠ 0}` are pairwise disjoint, with the sum of their pressures, is again one, since `v ⊗ v`
  and the pressures add when at most one of the fields is nonzero at each point. Each pressure is fixed up to
  a constant; normalising the k-th to vanish on the largest open disc about the origin on which `w_k`
  vanishes makes the sum of the pressures locally finite.
- A continuous locally radial field is a locally finite sum of radial fields `w_k = v 1_{U_k}`, whose sets
  `{w_k ≠ 0}` are pairwise disjoint: at a point of `∂U_k` continuity forces `a_k(|x − c_k|) = 0`, so every
  circle about `c_k` on which `a_k ≠ 0` and which meets `U_k` lies in `U_k`. Their supports need not be
  disjoint (the third Check).

**Checks.**

- For `v = a(r)x^⊥`, `(v·∇)v = −a(r)²x`, a gradient, so each piece is steady with `p′(r) = a(r)² r`; this is
  Tau Ceti's circular flow with `ρ(s) = a(√s)`, and the pressure `TauCeti.circularPressure`.
- Two discs with disjoint closures carrying `(1 − |x − c_k|²)₊(x − c_k)^⊥` give a compactly supported
  locally radial flow with two centres, a stationary weak solution with pressure
  `−(1 − |x − c_k|²)³/6` on each disc and 0 outside, which vanishes on each boundary circle:
  `P′(r) = r(1 − r²)²`.
- Disjoint supports cannot replace disjoint sets `{w_k ≠ 0}` in the second fact. For the tangent unit discs
  about `c₁ = (−1, 0)` and `c₂ = (1, 0)`, `v = Σ_k (1 − |x − c_k|²)₊(x − c_k)^⊥` is continuous and locally radial,
  with `U_k` the two open discs, and a stationary weak solution by the first fact; but its support, the union
  of the two closed discs, is connected, so a decomposition into radial fields with pairwise disjoint closed
  supports would make v radial about a single centre c. A field radial about c that vanishes at a point
  `y ≠ c` vanishes on the whole circle about c through y, and v vanishes at `c₁` and `c₂` but at no other
  point near them, so c would equal both `c₁` and `c₂`.
- A shear `(U(y), 0)` is of the form `a(|x − c|)(x − c)^⊥` on no open set where `U ≠ 0`, since that form is
  orthogonal to `x − c` while `(U(y), 0)·(x − c) = U(y)(x₁ − c₁)`.
- A discontinuous locally radial field need not be divergence-free: `x^⊥` on the open square
  `(−1, 1)²` and 0 outside has normal component `±x₂` or `∓x₁` on the edges of the square, which jumps, so
  it is not a weak solution; restricted to the disc of radius 1 it is one, being radial.

*Needs:* §2.1; FluidInterfacesAndBoundaryLayersDictionary §2.1; IncompressibleFluids §6.1; Tau Ceti
`Orientation.circularFlow`, `TauCeti.circularPressure`.

### 2.5 The Rayleigh operator

For a real profile `u ∈ C²([a, b])` and a real wave number `k ≠ 0`, let `Δ_k = ∂_y² − k²` with Dirichlet
conditions at a and b, and `Δ_k⁻¹` its inverse on complex `L²(a, b)`: `ψ = Δ_k⁻¹f` is the weak solution
`ψ ∈ H¹₀(a, b)` of `∫ ψ′ϕ̄′ + k² ∫ ψ ϕ̄ = −∫ f ϕ̄` for all `ϕ ∈ H¹₀(a, b)`, obtained from PDE §4.2 for the
coercive real form `∫ψ′ϕ′ + k²ψϕ`, applied to real and imaginary parts (Tau Ceti
`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`). The Rayleigh operator is the bounded operator

    R_{u,k} f = u f − u″ Δ_k⁻¹ f   on L²(a, b; ℂ)

(MZ24 (1.1), p. 1, Theorem 1.1 hypothesis 3, p. 2, and §2, the paragraph before Proposition 2.1, p. 6).
The linearised Euler vorticity equation about the shear `(u(y), 0)` in the channel `(ℝ/Lℤ) × [a, b]`,
in the Fourier mode `e^(ikx)` with `k ∈ (2π/L)ℤ ∖ {0}`, is `∂_tω_k + ik R_{u,k} ω_k = 0`; the eigenvalue
equation `R_{u,k} f = cf`, for `ψ = Δ_k⁻¹ f`, is Rayleigh's equation `(u − c)(ψ″ − k²ψ) − u″ψ = 0`,
`ψ(a) = ψ(b) = 0`. The papers' case is `k ∈ ℤ ∖ {0}` on `[0, 1]` for a uniformly monotone profile
(FluidInterfacesAndBoundaryLayersDictionary §2.2), and MZ24's hypothesis 3 asks `R_{u,k}` to have no
eigenvalue and no embedded eigenvalue.

On the periodic strip `(ℝ/Lℤ) × ℝ` the interval is the whole line. For a profile `u` with u and `u″` bounded
and continuous on ℝ, `Δ_k⁻¹` is the bounded operator on `L²(ℝ; ℂ)` with Fourier multiplier `−(k² + η²)⁻¹`,
for `ĝ(η) = ∫ g(y) e^(−iyη) dy` (with Mathlib's Plancherel transform `MeasureTheory.Lp.fourierTransformₗᵢ`, of
kernel `e^(−2πiyξ)`, the multiplier `−(k² + 4π²ξ²)⁻¹`), the inverse of `∂_y² − k²` from `H²(ℝ)` onto
`L²(ℝ)`; `R_{u,k}` is defined by the same formula on `L²(ℝ; ℂ)`, and the mode equation
`∂_tω_k + ik R_{u,k} ω_k = 0` is the linearisation on the strip.

- `R_{u,k}` depends only on `k²` and commutes with complex conjugation. On `[a, b]` it is the sum of the
  self-adjoint multiplication by u and the compact operator `−u″Δ_k⁻¹`, and its essential spectrum is the
  range `u([a, b])`.

**Checks.**

- Couette flow `u(y) = y` has `u″ = 0`, so `R_{u,k}` is multiplication by y, independent of k, with spectrum
  `[a, b]` and no eigenvalues.
- `Δ_k⁻¹` is bounded, self-adjoint and negative, with `‖Δ_k⁻¹‖ = (k² + π²/(b − a)²)⁻¹ ≤ 1/k²`: the
  eigenfunctions of `Δ_k` are `sin(nπ(y − a)/(b − a))` with eigenvalues `−k² − n²π²/(b − a)²`, and
  `∫|ψ′|² + k²∫|ψ|² ≥ k²∫|ψ|²` gives the cruder bound directly. For `k = 1` on `[0, 1]`,
  `‖Δ_k⁻¹‖ = 1/(1 + π²) ≈ 0.0920`. On the whole line `‖Δ_k⁻¹‖ = sup_η (k² + η²)⁻¹ = 1/k²`, the limit of the
  interval values as `b − a → ∞`, and `Δ_k⁻¹` has no eigenvalue there.
- Linearising `∂_tω + v·∇ω = 0` about `(u(y), 0)`, whose vorticity is `−u′`, with the perturbation
  `v = ∇^⊥ψ`, `ω = Δψ`, and taking the mode `e^(ikx)`, gives `∂_tω_k + ik(uω_k − u″ψ_k) = 0` with
  `ψ_k = Δ_k⁻¹ω_k`; no-penetration, `∂_xψ = 0` on the walls, is `ψ_k(a) = ψ_k(b) = 0` for `k ≠ 0`.
- MZ24's operator `u Id − u″Δ⁻¹` (hypothesis 3) is `R_{u,k}` mode by mode.

*Needs:* FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2 and 2.2; PDE §4.2; Tau Ceti
`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`; Mathlib `MeasureTheory.Lp`, `AddCircle.fourierCoeff`,
`MeasureTheory.Lp.fourierTransformₗᵢ`.

### 2.6 Inviscid damping

Let `(u(y), 0)` be a shear on the channel `Ω = (ℝ/Lℤ) × (a, b)` or on the periodic strip
`Ω = (ℝ/Lℤ) × ℝ`. Write a velocity–pressure solution of FluidInterfacesAndBoundaryLayersDictionary
§2.1 on `(0, ∞) × Ω` with zero force, satisfying no-penetration on the walls, as `(u(y), 0) + U(t)`, and
for a field `g` on Ω let `⟨g⟩(y) = L⁻¹ ∫₀^L g(x, y) dx` be its horizontal mean. The solution exhibits
inviscid damping if, as `t → ∞`,

    ‖U^x(t) − ⟨U^x(t)⟩‖_{L²(Ω)} → 0,   ‖U^y(t)‖_{L²(Ω)} → 0,   ⟨U^x(t)⟩ → u_∞ in L²

for some profile `u_∞(y)`, so that the velocity tends to the shear `(u + u_∞, 0)`; it exhibits it with
rates `r₁, r₂, r₃` if the three quantities are bounded by `r₁(t)`, `r₂(t)` and `r₃(t)`. A solution of the
linearised equation of §2.5, mode by mode, exhibits linear inviscid damping in the same sense. A shear
exhibits inviscid damping on a class of perturbations (a parameter) if every solution whose perturbation
starts in the class does (MZ24 Theorem 1.1, (1.2)–(1.6), p. 2). MZ24's rates, `ε⟨t⟩⁻¹` for the
horizontal and `ε⟨t⟩⁻²` for the vertical component and `ε²⟨t⟩⁻²` for the mean, for Gevrey perturbations
of size ε of monotone shears, are an example, not part of the definition.

- For a divergence-free U satisfying no-penetration, `⟨U^y(t)⟩` is constant in y, its derivative in y
  being `−⟨∂_xU^x(t)⟩ = 0`. It is 0 on the channel, where it vanishes on the walls, and on the strip
  whenever `U^y(t) ∈ L²(Ω)`, since `‖⟨g⟩‖_{L²(ℝ)} ≤ L^(−1/2)‖g‖_{L²(Ω)}` and the only constant in `L²(ℝ)`
  is 0. So on the channel, and on the strip for solutions with `U^y(t) ∈ L²(Ω)` for large t (which the
  second condition asks), the second condition is the decay of the nonzero horizontal modes of the
  vertical component, and the first two together are the decay of all nonzero modes of U.

**Checks.**

- A shear perturbation `(u(y) + δ(y), 0)` is a steady solution whose perturbation has no nonzero modes, so
  it damps trivially, with `u_∞ = δ`.
- On the strip the hypothesis `U^y(t) ∈ L²(Ω)` of the fact above is needed: for the shear `u = tanh` and a
  constant `c ≠ 0`, the boosted shear `v(t, x, y) = (u(y − ct), c)` with `p = 0` is a velocity–pressure
  solution with zero force (`∂_tv₁ = −cu′(y − ct) = −v·∇v₁`, `div v = 0`) and no wall, its perturbation
  `U(t) = (u(y − ct) − u(y), c)` is divergence-free with `⟨U^y⟩ = c ≠ 0`, and `‖U^y(t)‖_{L²(Ω)} = ∞` for
  every t, so the solution does not exhibit inviscid damping.
- Linearised Couette flow on `(ℝ/2πℤ) × ℝ`: `ω_k(t, y) = ω_k(0, y)e^(−ikty)`. For `ω₁(0, y) = e^(−y²)`, with
  `ĝ(η) = ∫ g(y) e^(−iyη) dy`, `ψ̂₁(t, η) = −ω̂₁(0, η + t)/(1 + η²)` and `ω̂₁(0, η) = √π e^(−η²/4)`, so the
  vertical velocity `ikψ₁` in mode 1 tends to 0 in L² by dominated convergence.
- In that example `‖ω₁(t)‖_{L²} = ‖ω₁(0)‖_{L²} = (π/2)^(1/4)` for all t: the decay is of velocity, not of
  vorticity.
- For small `ε > 0` the Kelvin–Stuart vortices (§2.3, after the conversion `ψ ↦ −ψ`) are steady solutions
  near the tanh shear layer, `ψ_ε − ψ₀ = ε cos x / cosh y + O(ε²)`, with a nonzero mode-1 component; so the
  tanh layer does not exhibit inviscid damping on any class of perturbations containing them.

*Needs:* §§2.3 and 2.5; FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1 and 2.2.

### Examples

The shear and circular flows and the flow past a disc as steady Euler flows; the tanh shear layer and the
cat's-eye row; the magnetic island chain; two disjoint radial vortices; Couette flow, whose Rayleigh operator
is multiplication by y and whose linearisation damps.

### Dependencies

§2.1 needs FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 and 6.1 and IncompressibleFluids
§6.1; §2.2 needs §2.1, IncompressibleFluids §6.1, FluidInterfacesAndBoundaryLayersDictionary §1.1 and
QuasilinearHyperbolicSystems §5.3 (a Check); §2.3 needs §§2.1–2.2 and FluidInterfacesAndBoundaryLayersDictionary
§§1.1 and 6.1; §2.4 needs §2.1 and FluidInterfacesAndBoundaryLayersDictionary §2.1; §2.5 needs
FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2 and 2.2 and PDE §4.2; §2.6 needs §§2.3 and 2.5 and
FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1 and 2.2.

## Layer 3: passive scalars and Navier–Stokes on flat tori

### 3.1 Sobolev norms of every real order on a flat torus

Let `𝕋 = ℝ^d/Λ` be a flat torus (Conventions; HardSphereDynamicsAndKineticLimits §1.3). For `s ∈ ℝ` and a
coefficient sequence `c : Λ* → ℂ` put

    ‖c‖²_{H^s} = |𝕋|⁻¹ Σ_{ξ∈Λ*} (1 + 4π²|ξ|²)^s |c(ξ)|²,

and let `H^s(𝕋)` be the Hilbert space of sequences with finite norm; a function `f ∈ L²(𝕋)` is identified
with its Fourier coefficients `f̂`, so that `L²(𝕋) = H⁰(𝕋)` isometrically, `H^s(𝕋) ⊆ L²(𝕋)` for `s ≥ 0`
and `L²(𝕋) ⊆ H^s(𝕋)` for `s ≤ 0`. The mean-zero subspace `H^s₀(𝕋)` is `{c(0) = 0}`, and on it the
homogeneous norm uses the weight `(4π²|ξ|²)^s`. On `(ℝ/2πℤ)^d` the weight is `(1 + |k|²)^s` with
`k = 2πξ ∈ ℤ^d`. The Fourier coefficients of a lattice torus are computed on Mathlib's unit torus: for a
basis matrix A of Λ, `f̂(ξ) = |det A| · mFourierCoeff (f ∘ A) (Aᵀξ)` (Mathlib `UnitAddTorus.mFourierCoeff`,
`IsZLattice`). The orders used are CR26's, (1.3)–(1.4), pp. 1–2. On the unit torus `ℝ^d/ℤ^d` the space is
Tau Ceti's periodic Bessel-potential space `TauCeti.UnitAddTorus.MemSobolev s 2`, whose coefficient weight is
`(1 + |n|²)^(s/2)`: the two are the same set of sequences, and this section is the variant on every lattice
torus with a Hilbert norm normalised so that `‖f‖²_{H¹} = ‖f‖²_{L²} + ‖∇f‖²_{L²}`.

- `H^t(𝕋) ⊆ H^s(𝕋)` with `‖·‖_{H^s} ≤ ‖·‖_{H^t}` for `s ≤ t`; the trigonometric polynomials are dense in
  every `H^s`; `∂_j` is bounded from `H^(s+1)` to `H^s`; translations act isometrically.
- Duality: the pairing `⟨c, e⟩ = |𝕋|⁻¹ Σ c(ξ) conj(e(ξ))` identifies `H^(−s)` with the dual of `H^s`.

**Checks.**

- `H⁰ = L²` with equal norms (Parseval on the unit torus after the change of variables `x = Ay`), and
  `‖f‖²_{H¹} = ‖f‖²_{L²} + ‖∇f‖²_{L²}`, since `∇f` has coefficients `2πiξ f̂(ξ)`.
- Against `TauCeti.UnitAddTorus.MemSobolev s 2` on `ℝ^d/ℤ^d` (`ξ = n ∈ ℤ^d`, `|𝕋| = 1`): by Parseval, c lies
  in it exactly when `‖c‖²_lib = Σ_n (1 + |n|²)^s |c(n)|²` is finite, and `1 + |n|² ≤ 1 + 4π²|n|² ≤ 4π²(1 + |n|²)`
  gives `‖c‖_lib ≤ ‖c‖_{H^s} ≤ (2π)^s ‖c‖_lib` for `s ≥ 0` and `(2π)^s ‖c‖_lib ≤ ‖c‖_{H^s} ≤ ‖c‖_lib` for
  `s ≤ 0`: the same space, with norms equal only at `s = 0`. On `ℝ/ℤ`, `f = e^(2πix)` at `s = 1` has
  `‖f‖²_{H¹} = 1 + 4π² ≈ 40.478` against `‖f‖²_lib = 2`; a definition with the library's weight would lose the
  identity `‖f‖²_{H¹} = ‖f‖²_{L²} + ‖∇f‖²_{L²}`, which gives `1 + 4π²` here.
- Against CompressibleEulerEquations §4.1's `Hᵏ_Λ` for a full lattice Λ: the norms are equal for
  `k = 0, 1` and equivalent for `k ≥ 2`, since `Σ_{|α|≤k} |(2πξ)^α|²` and `(1 + 4π²|ξ|²)^k` are comparable
  with constants depending on d and k; for `d = 2`, `k = 2` and `2πξ = (1, 1)` the two weights are 6 and 9.
- Duality: for `f ∈ L²`, `‖f‖_{H^(−s)} = sup{|∫_𝕋 f ḡ| : ‖g‖_{H^s} ≤ 1}`, by Cauchy–Schwarz on the
  coefficients with weights `(1 + 4π²|ξ|²)^(±s/2)`.
- Log-convexity: `‖c‖_{H^(θs₀+(1−θ)s₁)} ≤ ‖c‖^θ_{H^(s₀)} ‖c‖^(1−θ)_{H^(s₁)}` for `θ ∈ [0, 1]`, by Hölder's
  inequality on the coefficients.

*Needs:* HardSphereDynamicsAndKineticLimits §1.3; Mathlib `UnitAddTorus.mFourierCoeff`, `AddCircle.fourierCoeff`,
`IsZLattice`; Tau Ceti `TauCeti.UnitAddTorus.MemSobolev`; CompressibleEulerEquations §4.1.

### 3.2 Transport and advection–diffusion on a flat torus

Let `u : [0, T] × 𝕋 → ℝ^d` be divergence-free in the sense of distributions at almost every time
(IncompressibleFluids §1.1, read on periodic lifts).

- (κ = 0) If u is continuous and Lipschitz in x uniformly in t, it has a two-time flow `X(s, t, x)`, the
  position at time s of the particle that is at x at time t, defined for all `s, t ∈ [0, T]` (Mathlib
  `IsPicardLindelof` on the periodic lift, whose field is bounded; DifferentialGeometry Layer 3, item 3.5,
  for `C¹` fields), and each `X(s, t, ·)` is a bi-Lipschitz homeomorphism of 𝕋 preserving its measure. The
  solution of the transport equation `∂_tφ + u·∇φ = 0` with datum `φ₀` is `φ_t = φ₀ ∘ X(0, t, ·)`, for every
  measurable `φ₀` (CR26 (1.2), p. 1).
- (κ > 0) If `u ∈ L²((0, T) × 𝕋)` and `θ_in ∈ L^∞(𝕋)`, a weak solution of the advection–diffusion equation
  `∂_tθ + u·∇θ = κΔθ`, `θ(0) = θ_in`, is a `θ ∈ L^∞((0, T) × 𝕋) ∩ L²(0, T; H¹(𝕋))` with
  `∫∫ θ(∂_tη + u·∇η + κΔη) + ∫ θ_in η(0) = 0` for every smooth η compactly supported in `[0, T) × 𝕋`
  (JS24 (ADV-DIFF), p. 2).

On a compact boundaryless Riemannian manifold M with volume μ (DifferentialGeometry Layer 12, item 12.4), the
κ = 0 notion is the same for a time-dependent vector field u, continuous in t and `C¹` in x, with
`div u = 0` (item 12.3 there): its two-time flow is global on the compact manifold (DifferentialGeometry
Layer 3, item 3.5; Tau Ceti `TauCeti.timeDependentFlowOf`), preserves μ, and `φ_t = φ₀ ∘ X(0, t, ·)`. A random
velocity field gives these notions pathwise.

- The volume preservation: for a `C¹` field, Liouville's formula `∂_t det D_xX(t, s, x) = (div u) det D_xX`
  gives `det = 1`; a Lipschitz field is the uniform limit of its mollifications, whose flows converge
  uniformly by Grönwall's lemma, and preservation of measure passes to the limit.
- For κ = 0 the solution map `S_t : φ₀ ↦ φ_t` is linear, preserves every `Lᵖ` norm and the mean, is
  unitary on `L²(𝕋)`, and `S_t φ₀` is a distributional solution of the transport equation.

**Checks.**

- For a shear `(U(y), 0)` on `(ℝ/Lℤ)²`, `X(0, t, (x, y)) = (x − tU(y), y)` and `φ_t(x, y) = φ₀(x − tU(y), y)`.
- The direction of the flow is that of the transport sign of HardSphereDynamicsAndKineticLimits (the item
  "Transport sign" of its Conventions and its §8.1, `W(t) = W⁰ ∘ T_{−t}`, for the free flow of its §3.4): for
  a constant field c, `X(0, t, x) = x − tc` and `φ_t = φ₀(· − tc)`; the wrong direction `φ₀ ∘ X(t, 0, ·)` gives
  `φ₀(· + tc)`, which solves `∂_tφ − c·∇φ = 0`. Tau Ceti's `TauCeti.timeDependentFlowOf u s t x` is the
  value at time t of the integral curve through x at time s, initial time first, so `X(s, t, x)` is
  `TauCeti.timeDependentFlowOf u t s x`: for the constant field c on ℝ^d,
  `TauCeti.timeDependentFlowOf c t 0 x = x − tc`.
- For `u = 0` and κ > 0, `θ̂(t, ξ) = e^(−4π²κ|ξ|²t) θ̂_in(ξ)`; for a constant field c, θ is that heat solution
  translated by `tc`.
- Weak solutions with κ > 0 satisfy the energy identity `½‖θ(t)‖² + κ∫₀^t ‖∇θ‖² = ½‖θ_in‖²` (JS24 (E),
  p. 2): the term `∫ θ u·∇θ = ½∫ u·∇(θ²)` vanishes because `θ² ∈ H¹` and u is divergence-free, and the time
  derivative is handled by the energy identity in a Gelfand triple, Tau Ceti
  `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`, applied with `H¹ ⊂ L² ⊂ H⁻¹`, since
  `uθ ∈ L²` gives `∂_tθ = κΔθ − div(uθ) ∈ L²(0, T; H⁻¹)`.

*Needs:* §3.1; IncompressibleFluids §1.1; DifferentialGeometry §§3.5, 12.3 and 12.4;
HardSphereDynamicsAndKineticLimits §§3.4 and 8.1 (a Check); Mathlib `IsPicardLindelof`; Tau Ceti
`TauCeti.timeDependentFlowOf`, `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`.

### 3.3 Leray–Hopf solutions on a flat torus

For `d ≥ 2`, `ν > 0`, a force `f ∈ L²(0, T; L²(𝕋)^d)` and a datum `u₀ ∈ L²(𝕋)^d` divergence-free in
distributions, a weak solution of the Navier–Stokes equations on `[0, T) × 𝕋` is a
`u ∈ L^∞(0, T′; L²(𝕋)^d) ∩ L²(0, T′; H¹(𝕋)^d)` for every `T′ < T`, divergence-free in distributions at
almost every time, with

    −∫₀^T ⟨u, ∂_tφ⟩ + ν∫₀^T ⟨∇u, ∇φ⟩ + ∫₀^T ⟨(u·∇)u, φ⟩ = ⟨u₀, φ(0)⟩ + ∫₀^T ⟨f, φ⟩

for every smooth divergence-free φ on `[0, T) × 𝕋` compactly supported in time: IncompressibleFluids §4.1's
identity, read on the torus. A Leray–Hopf solution is a weak solution with `‖u(t) − u₀‖_{L²} → 0` as
`t → 0⁺` and `‖u(t)‖² + 2ν∫₀^t ‖∇u‖² ≤ ‖u₀‖² + 2∫₀^t ⟨f, u⟩` for almost every t, the conditions of
IncompressibleFluids §4.1 read on the torus; the forced system on `𝕋³` is JS24 (1.2), p. 5. The
whole-space notion of IncompressibleFluids §4.1 is not periodic, and IncompressibleFluids states nothing
periodic; this section is its periodic counterpart.

- Restriction to a shorter time interval, translations of 𝕋 and the isometries of ℝ^d preserving Λ map
  Leray–Hopf solutions to Leray–Hopf solutions; for `λ > 0` the scaling `u_λ(x, t) = λu(λx, λ²t)` of the
  Conventions of IncompressibleFluids, with the force `f_λ(x, t) = λ³f(λx, λ²t)`, maps solutions on
  `[0, T) × ℝ^d/Λ` to solutions on `[0, λ⁻²T) × ℝ^d/(λ⁻¹Λ)`, each term of the momentum equation gaining
  the factor `λ³`.

**Checks.**

- For `ξ ∈ Λ*` and `a ⊥ ξ`, `u(t, x) = e^(−4π²ν|ξ|²t) cos(2π⟨ξ, x⟩) a` with `f = 0` and constant pressure is a
  classical Leray–Hopf solution with energy equality: `div u = 0` and `(u·∇)u = 0` because u is constant
  along the direction `a ⊥ ξ` in which it points, and `Δu = −4π²|ξ|²u`.
- Testing with constant fields (allowed: smooth, divergence-free, and compactly supported in time after a
  cut-off in t) shows that the mean `∫_𝕋 u(t)` changes by `∫₀^t ∫_𝕋 f`.
- (2 + ½)-dimensional fields: `v = (u₁, u₂, θ)(t, x₁, x₂)` on `𝕋³ = (ℝ/ℤ)³` solves the Navier–Stokes
  equations with a force `(F₁, F₂, 0)` independent of `x₃` exactly when `(u₁, u₂)` solves the planar ones
  with force `(F₁, F₂)` and θ solves §3.2's advection–diffusion with `κ = ν` (JS24 p. 5).
- A nonzero Leray–Hopf solution on 𝕋 lifts to a periodic field on ℝ^d outside `L²(ℝ^d)`, so it is not an
  IncompressibleFluids §4.1 solution: the two notions share their identity, not their spaces.

*Needs:* §§3.1 and 3.2; IncompressibleFluids §4.1.

### 3.4 Exponential mixing of passive scalars

A divergence-free velocity field u on a flat torus 𝕋 or on a compact boundaryless Riemannian manifold M, as
in §3.2 (κ = 0), possibly random, mixes passive scalars exponentially with exponents `s > 0`, `s′ ≥ 0` and deterministic rate `γ > 0` if for every mean-zero
`φ₀ ∈ H^(s′)(𝕋)` there is an almost surely finite random constant C, possibly depending on `φ₀`, with

    ‖φ_t‖_{H^(−s)} ≤ C e^(−γt) ‖φ₀‖_{H^(s′)}   for all t ≥ 0, almost surely,

where `φ_t` is the transported scalar of §3.2, mean zero means `∫ φ₀ dμ = 0`, and `H^s` is §3.1's space on a
torus and, on M, the Sobolev space of a square chart partition (Tau Ceti
`TauCeti.SquareChartPartition.sobolevSpace`; a square chart partition exists on every compact boundaryless
manifold, `TauCeti.exists_squareChartPartition`). The mixing is universal if one C serves every `φ₀` on one
event of full probability. Moment bounds `E C^p < ∞` are further parameters (CR26 Theorem 1.2 with (1.3),
p. 1, the remark after it, p. 2, and Corollary 1.3 with (1.4), p. 2). The papers' case is `s = 1` on
`(ℝ/2πℤ)²`, with `s′ = 0` (CR26 Theorem 1.2) and with `s′ = 1` universally (CR26 Corollary 1.3), for the
velocity of the two-dimensional Navier–Stokes equations with degenerate stochastic forcing.

- Mixing with exponents `(s, s′)` implies it with `(s, s″)` for every `s″ ≥ s′`, with the same rate.
- On M the notion does not depend on the square chart partition: the norms of two partitions are equivalent
  (Tau Ceti `TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le`), which changes only C. On a flat torus
  the square chart partition is taken for the smooth structure that Tau Ceti gives the orbit space of ℝ^d
  under translation by Λ (`TauCeti.instIsManifoldAddQuotient`, compact by
  `Submodule.instCompactSpaceOrbitRelQuotient`; with the descended Euclidean metric
  `Submodule.orbitRelQuotientMetric` it is `Submodule.FlatQuotient Λ`, and for `Λ = ℤ^d` it is
  `TauCeti.FlatTorus d`), the group quotient `FlatTorus Λ` of the Conventions being identified with it by the
  homeomorphism `Submodule.flatQuotientHomeomorph Λ`, which carries the Riemannian volume to the measure of
  the Conventions, `ZLattice.quotientHaar Λ volume` (`Submodule.map_riemannianVolume_flatQuotient`). Under
  this identification the two definitions agree, both spaces consisting of the distributions that are
  locally in Mathlib's Bessel-potential `H^s` near every point, so that the closed-graph argument behind that
  Tau Ceti theorem makes their norms equivalent.

**Checks.**

- On `(ℝ/ℤ)²` a shear `(U(y), 0)` does not mix: `φ₀ = sin(2πy)` is a stationary solution with
  `‖φ_t‖_{H^(−s)} = ‖φ₀‖_{H^(−s)} > 0`.
- `‖φ_t‖_{L²} = ‖φ₀‖_{L²}` for every divergence-free field (§3.2), so a negative norm (`s > 0`) is
  necessary.
- For a time-independent field with flow `Φ_t`, `‖φ_t‖_{H^(−s)} = sup_{‖g‖_{H^s}≤1} |∫ (φ₀ ∘ Φ_t⁻¹) ḡ|`
  (§3.1, duality), so exponential mixing is exponential decay of correlations of the flow for
  `H^(s′) × H^s` observables; ClassicalErgodicTheory §3.6's `IsExponentiallyMixing` is the counterpart for
  Hölder observables.
- Universal mixing with `s′ = 0` holds for no field: the solution map `S_t` is unitary on mean-zero `L²`,
  so for a fixed mean-zero unit mode e the datum `φ₀ = S_t⁻¹e` has `‖φ₀‖_{L²} = 1` and
  `‖φ_t‖_{H^(−s)} = ‖e‖_{H^(−s)} > 0` at that t, whatever t is (CR26 p. 2).
- Mixing with exponent `s₁` implies it with every `s > 0`: for `s > s₁` trivially, and for `s < s₁` with
  rate `γs/s₁`, by log-convexity (§3.1) between `H^(−s₁)` and L² and `‖φ₀‖_{L²} ≤ ‖φ₀‖_{H^(s′)}` (CR26 p. 2).

*Needs:* §§3.1 and 3.2; ClassicalErgodicTheory §3.6; Tau Ceti `TauCeti.UnitAddTorus.MemSobolev`,
`TauCeti.SquareChartPartition.sobolevSpace`, `TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le`,
`TauCeti.exists_squareChartPartition`, `TauCeti.instIsManifoldAddQuotient`, `Submodule.instCompactSpaceOrbitRelQuotient`,
`Submodule.FlatQuotient`, `Submodule.flatQuotientHomeomorph`, `Submodule.map_riemannianVolume_flatQuotient`.

### 3.5 Anomalous dissipation

For a divergence-free `u ∈ L²((0, T) × 𝕋)` and a datum `θ_in ∈ L^∞(𝕋)`, a family `{θ^κ}_{κ∈(0,1)}` of weak
solutions of §3.2 exhibits anomalous dissipation on `[0, T]` if

    limsup_{κ→0} κ ∫₀^T ∫_𝕋 |∇θ^κ|² dx dt > 0,

and the field u exhibits anomalous dissipation if this holds for some smooth datum (JS24 (AD), p. 2, and
Remark 1.2). For the Navier–Stokes equations on `𝕋³`, a sequence of viscosities `ν_q → 0` with Leray–Hopf
solutions `v_q` of §3.3, whose data and forces may depend on q, exhibits anomalous dissipation if
`limsup_q ν_q ∫₀^T ∫ |∇v_q|² > 0` (JS24 Theorem 1.5 (ii), p. 5). The papers' cases are passive scalars on
`𝕋²` and Navier–Stokes on `𝕋³`.

**Checks.**

- By the energy identity of §3.2, `κ∫₀^T ‖∇θ^κ‖² = ½(‖θ_in‖² − ‖θ^κ(T)‖²) ≤ ½‖θ_in‖²`: the dissipation stays
  bounded, and the condition asks that it not tend to 0.
- For `u = 0` and `θ_in ∈ H¹`, `κ∫₀^T ‖∇θ^κ‖² ≤ κT‖∇θ_in‖² → 0`: no anomalous dissipation.
- For u Lipschitz in x uniformly in t and `θ_in ∈ H¹`, `d/dt‖∇θ‖² ≤ 2‖∇u‖_∞‖∇θ‖²`, so
  `κ∫₀^T ‖∇θ^κ‖² ≤ κT e^(2‖∇u‖_∞T)‖∇θ_in‖² → 0`: anomalous dissipation needs non-Lipschitz velocities.
- For an autonomous `u = ∇^⊥H` with `H ∈ W^(1,∞)`, the datum `θ_in = H` is steady for the transport
  equation, and `‖(θ^κ − H)(T)‖² + 2κ∫‖∇θ^κ‖² = 2κ∫∫ ∇θ^κ·∇H` gives `κ∫₀^T ‖∇θ^κ‖² ≤ κT‖∇H‖² → 0` (JS24
  Remark 1.2): the field-level notion asks for some datum, not for all.
- For (2 + ½)-dimensional sequences (§3.3), `ν_q∫∫|∇v_q|² ≥ ν_q∫∫|∇θ_q|²`, so anomalous dissipation of
  the third components gives that of the velocities (JS24 p. 5).

*Needs:* §§3.2 and 3.3.

### 3.6 The Batchelor law

Let `(φ_t)_{t≥0}` be a process with values in the mean-zero part of `L²(𝕋)`, `𝕋 = ℝ^d/Λ`, with finite
second moments, and let `Π_{≤N}` be the orthogonal projection onto the Fourier modes `e_ξ` with
`2π|ξ| ≤ N`. The process satisfies the cumulative Batchelor law if there are `c, C > 0` and `N₀` such that
for every `N ≥ N₀`

    c log N ≤ liminf_{t→∞} E‖Π_{≤N} φ_t‖²_{L²} ≤ limsup_{t→∞} E‖Π_{≤N} φ_t‖²_{L²} ≤ C log N;

a probability measure μ on the mean-zero real distributions on 𝕋, with the σ-algebra generated by the Fourier
coefficients, on which every `Π_{≤N}` is defined, satisfies it if `E_μ` replaces the time limits (CR26
Corollary 1.4 with (1.5), p. 3, and the discussion on p. 2). The shell-by-shell Batchelor law asks
`Σ_{K ≤ 2π|ξ| < K+1} E|φ̂(ξ)|² ≍ K⁻¹` for large K. The papers' case is the white-in-time forced scalar: for a
random divergence-free field u as in §3.2, independent of a standard real Brownian motion `B_t`
(StochasticCalculus §1.1), a mean-zero `g ∈ L²(𝕋)` and a mean-zero datum `φ₀`, the solution of
`dφ_t + u·∇φ_t dt = g dB_t` is the process

    φ_t = φ₀ ∘ X(0, t, ·) + ∫₀^t g ∘ X(s, t, ·) dB_s,

the stochastic integral being, given u, a Wiener integral of a deterministic `L²(𝕋)`-valued integrand
(CR26 (1.5); the setting of CR26 Corollary 1.4 is `d = 2` on `(ℝ/2πℤ)²`, with u the velocity of the
stochastic Navier–Stokes equations of CR26 (1.1), which mixes exponentially in the sense of §3.4).

- By Itô's isometry, `E‖Π_{≤N} φ_t‖² = E‖Π_{≤N}(φ₀ ∘ X(0, t, ·))‖² + ∫₀^t E‖Π_{≤N}(g ∘ X(s, t, ·))‖² ds`.

**Checks.**

- A centred random distribution on `(ℝ/2πℤ)²` with `E|φ̂(k)|² = |k|⁻²` for `k ≠ 0` satisfies the cumulative
  law, since `Σ_{0<|k|≤N} |k|⁻² = 2π log N + O(1)`; in dimension d, `|k|^(−d)` gives `|S^(d−1)| log N + O(1)`.
  The Gaussian one with independent coefficients (up to `φ̂(−k) = conj φ̂(k)`) lies almost surely outside
  `L²`, since `Σ_{k≠0} |k|⁻² = ∞`; this is why the measures of the law live on distributions.
- The random distribution with variance 1 on one pair `±k` in each dyadic shell `2^j ≤ |k| < 2^(j+1)` and 0
  elsewhere (so `E‖φ‖²_{L²} = ∞`, every shell contributing the same amount) gives `E‖Π_{≤N} φ‖² ≍ log N`, but
  shell sums that vanish for most K: the cumulative law does not imply the shell-by-shell law.
- For a measure with `E|φ̂(ξ)|² < ∞` for every ξ, the shell-by-shell law implies the cumulative one, since
  `Σ_{K≤N} K⁻¹ ≍ log N` and the finitely many modes below the threshold contribute a finite constant. The
  moment hypothesis is needed: a measure whose coefficient at one low mode has infinite variance, and whose
  shell sums are `≍ K⁻¹` for large K, satisfies the shell-by-shell law and fails the upper bound `C log N`.
- The law does not depend on the shape of the frequency cut-off: with the projections onto the cubes
  `max_j |k_j| ≤ N`, the sharp cube projections of HilbertTransformAndLittlewoodPaleyTheory §3.1 (on the
  torus, HilbertTransformAndLittlewoodPaleyTheory §3.2), it holds with other constants, since the ball of radius N lies in the cube of half-side N,
  which lies in the ball of radius `√d N`, and `log(√d N) ≤ 2 log N` for `N ≥ √d`.
- A field that does not mix fails it: for `u = 0` and `g = sin y` on `(ℝ/2πℤ)²`, `φ_t = φ₀ + g B_t` has
  `E‖Π_{≤N} φ_t‖² = ‖Π_{≤N} φ₀‖² + t‖g‖²` for `N ≥ 1`, which tends to ∞. For a shear `(U(y), 0)` (§3.4)
  g is constant along the flow, so `φ_t = φ₀ ∘ X(0, t, ·) + g B_t` and, by the Itô isometry above,
  `E‖Π_{≤N} φ_t‖² = ‖Π_{≤N}(φ₀ ∘ X(0, t, ·))‖² + t‖g‖² ≥ t‖g‖²` for `N ≥ 1`, which tends to ∞ as well.
  The transported datum is not φ₀ in general: for `U(y) = sin y` and `φ₀ = sin x` it is
  `sin(x − t sin y) = Σ_n J_n(t) sin(x − ny)` (Bessel functions `J_n`), whose projection with `N = 1` has
  squared norm `J₀(t)²‖φ₀‖²`, not `‖φ₀‖²`.

*Needs:* §§3.1, 3.2 and 3.4; HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2; StochasticCalculus §1.1;
Mathlib `UnitAddTorus.mFourierCoeff`.

### Examples

Shear flows on the torus, which neither mix nor dissipate anomalously; the heat flow and its translates;
the decaying Fourier modes `e^(−4π²ν|ξ|²t) cos(2π⟨ξ, x⟩) a` as Leray–Hopf solutions; the (2 + ½)-dimensional
reduction; the random distribution with spectrum `|k|⁻²`, which satisfies both Batchelor laws, and the dyadic
field, which satisfies only the cumulative one.

### Dependencies

§3.1 needs HardSphereDynamicsAndKineticLimits §1.3 (flat tori), Mathlib's Fourier analysis on the unit torus
and CompressibleEulerEquations §4.1 (a Check);
§3.2 needs §3.1, IncompressibleFluids §1.1, DifferentialGeometry §§3.5, 12.3 and 12.4 and
HardSphereDynamicsAndKineticLimits §§3.4 and 8.1 (a Check); §3.3 needs §§3.1–3.2 and IncompressibleFluids §4.1;
§3.4 needs §§3.1–3.2 and ClassicalErgodicTheory §3.6 (a Check); §3.5 needs §§3.2–3.3; §3.6 needs §§3.1,
3.2 and 3.4, HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2 (a Check) and StochasticCalculus §1.1.

## Layer 4: Rayleigh–Bénard convection

### 4.1 The Rayleigh and Prandtl numbers

For a fluid layer of depth `d > 0` heated from below, with temperature difference `ΔT > 0`, gravitational
acceleration `g > 0`, thermal expansion coefficient `α > 0`, kinematic viscosity `ν > 0` and thermal
diffusivity `κ > 0`, the Rayleigh number is `Ra = gαΔT d³/(νκ)` and the Prandtl number is `Pr = ν/κ`. In the
unit-height nondimensionalisation of Rayleigh–Bénard convection (see §4.2) Ra is the coefficient of the
buoyancy term `Ra T e_d`; in the height-H convention the buoyancy coefficient is 1 and the height H plays
the part of `Ra^(1/3)` (OttoSeis2011, Section 1.2, the paragraph before (7); CM25 p. 2, before Corollary 1.3).

**Checks.**

- Ra is dimensionless: with lengths in m, times in s and temperatures in K,
  `(m s⁻²)(K⁻¹)(K)(m³)/((m² s⁻¹)(m² s⁻¹)) = 1`; equivalently, Ra and Pr are unchanged when lengths are
  multiplied by `a > 0`, times by `b > 0` and temperatures by `c > 0`, the parameters scaling as
  `g ↦ ag/b²`, `α ↦ α/c`, `ΔT ↦ cΔT`, `d ↦ ad`, `ν, κ ↦ a²ν/b, a²κ/b`.
- Measuring lengths in units of d, times in units of `d²/κ` and temperatures in units of ΔT turns the
  dimensional Boussinesq momentum equation `∂_tu + u·∇u + ∇p = νΔu + gαT e_d` into
  `Pr⁻¹(∂_tu + u·∇u) + ∇p − Δu = Ra T e_d` (pressure rescaled accordingly).
- Doubling the depth multiplies Ra by 8; at `Ra = H³` the height `H = 10` corresponds to `Ra = 1000`.

*Needs:* IncompressibleFluids Conventions.

### 4.2 Rayleigh–Bénard convection

Let `d ≥ 2`, `H > 0`, and let Λ be a lattice of `ℝ^(d−1)` or `Λ = 0`. The layer `Ω_H = (ℝ^(d−1)/Λ) × [0, H]`
is, for a lattice, the periodic slab of FluidInterfacesAndBoundaryLayersDictionary §1.1 with `J = [0, H]`,
and, for `Λ = 0`, the unbounded layer `ℝ^(d−1) × [0, H]`, the closure of an open set of ℝ^d; its horizontal
variable is `x′` and its vertical variable `x_d`. For `Ra > 0` and `Pr ∈ (0, ∞]`, a classical solution of
Rayleigh–Bénard convection on a time interval `[0, t₁)`, `0 < t₁ ≤ ∞`, is a triple `(u, T, p)` of a velocity, a temperature
and a pressure, continuously differentiable in time and twice in space on `(0, t₁) × Ω_H` and continuous up
to `t = 0` and to the plates, with

    Pr⁻¹(∂_t u + u·∇u) + ∇p − Δu = Ra T e_d,    div u = 0,    ∂_t T + u·∇T = ΔT,

`u = 0` on both plates (the no-slip condition of FluidInterfacesAndBoundaryLayersDictionary §1.3 in its
pointwise form), `T = 1` on `{x_d = 0}` and `T = 0` on `{x_d = H}`. At infinite Prandtl number (`Pr = ∞`)
the momentum equation is the quasi-static Stokes balance `−Δu + ∇p = Ra T e_d`, `div u = 0`. At each time
this is the equation of the Stokes resolvent problem of FluidInterfacesAndBoundaryLayersDictionary §2.4 at
`λ = 0` with force `Ra T e_d`, which that section poses with the no-slip condition on every open subset of
ℝ^d, here the interior `ℝ^(d−1) × (0, H)` of the layer read on periodic lifts; it is also the equation of the
stationary Stokes system of EllipticSystemsAndElasticity §10.1 with viscosity 1, which that section poses on
bounded Lipschitz domains with `u ∈ H¹₀`. The
unit-height convention has `H = 1`; the height-H convention has buoyancy coefficient 1 (`Ra = 1`) and H as
parameter (OttoSeis2011 (1)–(4), §1.1; CM25 (1)–(6), pp. 1–2), CM25 taking the period cell `[0, H]^(d−1)`
and OttoSeis2011 a cell of arbitrary size. The papers' case is `d = 3` at infinite Prandtl number in the
height-H convention.

- Horizontal translations, the reflections of the horizontal variables that preserve Λ and the isometries
  of `ℝ^(d−1)/Λ` map solutions to solutions; adding to p a function of t alone does too.

**Checks.**

- The conduction state `u = 0`, `T = 1 − x_d`, `p = Ra(x_d − x_d²/2)` solves the unit-height system for every
  Ra and Pr: `∇p = Ra(1 − x_d) e_d = Ra T e_d` and `ΔT = 0`.
- From height H to unit height at infinite Prandtl number: if `(u, T, p)` solves `−Δu + ∇p = T e_d` and
  `∂_tT + u·∇T = ΔT` on `Ω_H` with period cell `[0, H]^(d−1)`, then `u′(x, t) = H u(Hx, H²t)`,
  `T′(x, t) = T(Hx, H²t)` and `p′(x, t) = H² p(Hx, H²t)` solve the unit-height system with `Ra = H³` and period
  cell `[0, 1]^(d−1)`: both sides of the momentum equation gain the factor `H³`, and the transport equation
  the factor `H²`.
- At infinite Prandtl number, eliminating p gives `Δ²u_d = −Ra Δ′T` with `u_d = ∂_d u_d = 0` on the plates
  (CM25 (5)–(6), with `Ra = 1`), `Δ′` the horizontal Laplacian: take `Δ` of the d-th component and use
  `Δp = Ra ∂_dT` from the divergence; on the plates `∂_d u_d = −div′ u′ = 0`.

*Needs:* §4.1; IncompressibleFluids Conventions; FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3 and
2.4; EllipticSystemsAndElasticity §10.1.

### 4.3 Long-time horizontal averages

For a function h on `[0, ∞) × Ω_H` with a period cell C of the horizontal lattice (`|C|` its area), locally
integrable, the long-time horizontal average is

    ⟨h⟩(x_d) = limsup_{t₀→∞} t₀⁻¹ ∫₀^(t₀) |C|⁻¹ ∫_C h(t, x′, x_d) dx′ dt ∈ [−∞, ∞]

(OttoSeis2011, the definition after (7); CM25 Definition 1.1, p. 2). Variants average in `x_d` as well, or
take the limit where it exists; CM25's case is `C = [0, H]²`, OttoSeis2011's a square of arbitrary side.

- `⟨·⟩` does not depend on the choice of the period cell, and is measurable in `x_d` when h is continuous
  in t (the limsup may then be taken along rational `t₀`).

**Checks.**

- For h independent of t and x′, `⟨h⟩ = h`; in particular the average of a constant is that constant.
- `⟨·⟩` is monotone, positively homogeneous, subadditive, additive when one of the two limits exists, and
  invariant under horizontal translations and under the time change `t ↦ λt`, `λ > 0`.
- For `h(t) = sin(log(1 + t))`, `∫₀^(t₀) h = (1 + t₀)(sin s₀ − cos s₀)/2 + ½` with `s₀ = log(1 + t₀)`, so the
  means have no limit; `⟨h⟩ = √2/2` while the liminf is `−√2/2`. At `t₀ = 10⁵` the mean is `≈ −0.68186`.
  This is why the definition takes the limsup.

*Needs:* Mathlib `intervalIntegral`, `Filter.limsup`.

### 4.4 The Nusselt number

For a global solution of §4.2 (`t₁ = ∞`) on a horizontally periodic layer (Λ a lattice, so that the average
of §4.3 is defined), in the height-H convention, the Nusselt number is

    Nu = H⁻¹ ∫₀^H ⟨u_d T − ∂_d T⟩ dx_d,

the long-time, horizontally averaged vertical heat flux, convective plus conductive (OttoSeis2011 (7),
§1.2; CM25 Definition 1.1, p. 2); in the unit-height convention it is `Nu = ∫₀¹ ⟨u_d T − ∂_d T⟩ dx_d`. The
physics normalisation, relative to pure conduction, is `Nu_phys = H · Nu` in the height-H convention (CM25
p. 2, Corollary 1.3).

**Checks.**

- Unit height: the conduction state `u = 0`, `T = 1 − x_d` has `Nu = 1`.
- Height H: the conduction state `T = 1 − x_d/H` has `Nu = 1/H` and `Nu_phys = 1`, which fixes the factor
  H between the two conventions.
- Under the rescaling of the second Check of §4.2, the height-H Nusselt number of `(u, T)` is `H⁻¹` times
  the unit-height Nusselt number of `(u′, T′)`: the long-time average is invariant under `t = H²t′` and the
  horizontal average under `x′ = Hy′`, while `u′_d T′ − ∂′_d T′ = H(u_d T − ∂_d T)`. So `Nu_phys` is the
  unit-height Nusselt number.

*Needs:* §§4.2 and 4.3.

### Examples

The conduction state in both conventions, with `Nu = 1` and `Nu = 1/H`; the rescaling between them; the
oscillating mean `sin(log(1 + t))`.

### Dependencies

§4.1 needs IncompressibleFluids Conventions (the Navier–Stokes equations it nondimensionalises); §4.2 needs §4.1,
FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3 and 2.4 and EllipticSystemsAndElasticity §10.1; §4.3 needs
only Mathlib; §4.4 needs §§4.2–4.3.

## Layer 5: the L² geometry of volume-preserving diffeomorphisms

### 5.1 The L² distance on the volume-preserving diffeomorphism group

Let M be a compact Riemannian manifold, with or without boundary, with Riemannian volume μ (DifferentialGeometry
Layer 12, item 12.4; Tau Ceti `TauCeti.riemannianVolume`), and let `D_μ(M)` be the subgroup of the group
`Diff(M)` of smooth diffeomorphisms (GeometricTopology §3.1; Tau Ceti `TauCeti.Diff`) of those preserving μ.
A path in `D_μ(M)` is a family `(γ_s)_{s∈[0,1]}` of elements of `D_μ(M)`, continuous in `(s, x)` and
piecewise smooth: for a subdivision `0 = s₀ < s₁ < … < s_k = 1`, smooth in `(s, x)` on each
`[s_{i−1}, s_i] × M`, so that the concatenation of two paths is a path. Its L² length is

    ℓ(γ) = ∫₀¹ ‖∂_sγ_s‖_{L²(μ)} ds,   ‖∂_sγ_s‖²_{L²(μ)} = ∫_M |∂_sγ_s(x)|² dμ(x) = ∫_M |u_s|² dμ,

where `|·|` is the Riemannian norm and `u_s = (∂_sγ_s) ∘ γ_s⁻¹` is the Eulerian velocity. The L² distance
`d(φ₀, φ₁)` is the infimum of the lengths of the paths from `φ₀` to `φ₁`, and `+∞` if there is none
(Arnold1966, Sections 1 and 9, (66)–(67), p. 340). It is the path distance of the right-invariant Riemannian metric
on `D_μ(M)` whose inner product at the identity is Arnold's `∫_M ⟨v₁, v₂⟩ dμ` on divergence-free fields tangent
to the boundary, whose geodesics are the incompressible Euler flows on M (Arnold1966, Section 10, p. 344); it is not the L²
norm of `φ₁ − φ₀`.

- d is an extended pseudometric on `D_μ(M)`: symmetric (reverse the path), with the triangle inequality
  (concatenate) and `d(φ, φ) = 0`.

**Checks.**

- Right invariance: composing a path on the right with a fixed `ψ ∈ D_μ(M)` does not change its length,
  since `∂_s(γ_s ∘ ψ) = (∂_sγ_s) ∘ ψ` and ψ preserves μ; so `d(φ₀ ∘ ψ, φ₁ ∘ ψ) = d(φ₀, φ₁)`.
- On the flat circle `ℝ/2πℤ`, `D_μ` consists of the rotations and the reflections; the rotation path
  `θ ↦ θ + as`, `s ∈ [0, 1]`, has length `|a|√(2π)`, so `d(id, R_a) = |a|√(2π)` for `|a| ≤ π`, while the
  distance from the identity to a reflection is `+∞`, every path from the identity staying among rotations.
- The Eulerian velocity of a path is divergence-free and tangent to `∂M`: differentiate `γ_s^*μ = μ` in s and
  use DifferentialGeometry 12.4's `d(ι_X dV) = (div X) dV`; and `γ_s` preserves `∂M`.
- For a compact domain M of ℝⁿ with the Euclidean metric, `d(φ₀, φ₁) ≥ ‖φ₁ − φ₀‖_{L²(μ)}`, by Minkowski's
  inequality for `φ₁ − φ₀ = ∫₀¹ ∂_sγ_s ds`; so the distance dominates the L² norm of the difference without
  being it. On the unit disc, the rotation path from the identity to the half turn `R_π` has length
  `π(∫|x|² dx)^(1/2) = π√(π/2) ≈ 3.937`, and `‖R_π − id‖_{L²} = √(2π) ≈ 2.507`, so `d(id, R_π)` lies between them.
- An element φ of `D_μ(M)` is a μ-preserving map, and its polar factorization `φ = T ∘ u` with `u_#μ = μ`
  and T the optimal map from μ to `φ_#μ = μ` (OptimalTransport §5.9 for a bounded domain of ℝⁿ,
  OptimalTransport §7.4 for a connected compact boundaryless M with normalised volume) has `T = id` and
  `u = φ`: the identity is the optimal map from μ to itself.

*Needs:* GeometricTopology §3.1; DifferentialGeometry §§12.3 and 12.4; IncompressibleFluids §6.1;
OptimalTransport §§5.9 and 7.4; Tau Ceti `TauCeti.Diff`, `TauCeti.riemannianVolume`.

### Examples

Rotations of the flat circle; the reflections, at infinite distance from the identity; on a disc, the
rotation path `x ↦ R_{as}x`, of length `|a|(∫|x|² dx)^(1/2)`.

### Dependencies

§5.1 needs GeometricTopology §3.1, DifferentialGeometry §§12.3 and 12.4 (the Riemannian volume and divergence; the
paths are data, so no flow is used), IncompressibleFluids §6.1 (volume-preserving flows of divergence-free fields) and
OptimalTransport §§5.9 and 7.4 (a Check).

## Layer 6: collisional kinetic equations

### 6.1 Collision kernels and the Boltzmann collision operator

Let `d ≥ 2`. A collision kernel is a measurable `B : [0, ∞) × [−1, 1] → [0, ∞]`, used in the σ-representation
of the Conventions as `B(|v − v_*|, cos θ)`. For a unit vector e put

    A(r) = ∫_{S^(d−1)} B(r, ⟨e, σ⟩) dσ,      Λ(r) = ∫_{S^(d−1)} B(r, ⟨e, σ⟩) sin²(θ/2) dσ,  sin²(θ/2) = (1 − ⟨e, σ⟩)/2,

both independent of e by the rotation invariance of dσ. The kernel satisfies Grad's cutoff if `A(r) < ∞` for
every r, and the non-cutoff integrability if `Λ(r) < ∞` for every r. A product kernel is
`B(r, cos θ) = α(r/2) b(cos θ)` with `α ≥ 0` and an angular kernel `b ≥ 0` (ISV26 p. 2). The collision measure
of B at v is `dμ_v(v_*, σ) = B(|v − v_*|, cos θ) dσ dv_*`, and the collision increment of a function ψ of the
velocity is `Δψ(v, v_*, σ) = ψ(v′) + ψ(v′_*) − ψ(v) − ψ(v_*)`, the increment of HardSphereDynamicsAndKineticLimits
§10.6 read in the σ-representation. On a phase space `X × ℝ^d`, with
position space X a flat position space of HardSphereDynamicsAndKineticLimits §§1.1–1.3 (ℝ^d or a flat
torus) and its measure dx, the collision measure on pairs of
phase-space points `z_i = (x_i, v_i)` is `dμ(z₁, z₂, σ) = δ_{x₁−x₂} B(|v₁ − v₂|, cos θ) dσ dv₁ dv₂ dx₁`, the image
of `dx ⊗ dv₁ ⊗ dμ_{v₁}(v₂, σ)` under `(x, v₁, v₂, σ) ↦ ((x, v₁), (x, v₂), σ)`, and the increment of a function
ψ on phase space is `Δψ(z₁, z₂, σ) = ψ(x₁, v′₁) + ψ(x₂, v′₂) − ψ(z₁) − ψ(z₂)`, `(v′₁, v′₂)` being the
post-collisional pair of `(v₁, v₂, σ)`. For hard spheres, with the σ-kernel of the third Check below, μ and the
collision measure of HardSphereDynamicsAndKineticLimits §10.6 give the same integral to every function of
`(z₁, z₂)` and the post-collisional velocities, by the change of variables of that Check.

The bilinear collision operator is

    Q(g, f)(v) = ∫_{ℝ^d} ∫_{S^(d−1)} B(|v − v_*|, cos θ)(g′_* f′ − g_* f) dσ dv_*,

defined for almost every v, with `Q(g, f) ∈ L¹`, when B satisfies Grad's cutoff and
`∫∫ A(|v − v_*|)|g(v_*)||f(v)| dv_* dv < ∞` (the quadratic case `g = f` is ISV26 (1.1), p. 1). Under the non-cutoff integrability it is the
distribution

    ⟨Q(g, f), φ⟩ = ∫∫ g(v_*) f(v) K_φ(v, v_*) dv_* dv,   K_φ(v, v_*) = ∫_{S^(d−1)} B(|v − v_*|, cos θ)(φ(v′) − φ(v)) dσ,

on `φ ∈ W^(2,∞)(ℝ^d)`, where the pairing kernel `K_φ` is integrated first over each level set
`{cos θ = c}` and then in c. That averaging cancels the first-order term of `φ(v′) − φ(v)`, which is only
`O(θ)` pointwise: `v′ − v = (|v − v_*|/2)(σ − k̂)`, and its component `(|v − v_*|/2)(σ − ⟨σ, k̂⟩k̂)` orthogonal
to `k̂` has mean zero on each level set. Define `pairingKernel B φ v v_*` as the integral in which that
component is subtracted,

    K_φ(v, v_*) = ∫_{S^(d−1)} B(|v − v_*|, cos θ) [φ(v′) − φ(v) − (|v − v_*|/2) ∇φ(v)·(σ − ⟨σ, k̂⟩k̂)] dσ,

which for `φ ∈ W^(2,∞)` converges absolutely when `Λ(|v − v_*|) < ∞` and equals the iterated integral, and define
`halfAngleMoment B r e` as `Λ(r)` computed with the unit vector e.

- The bound on the pairing kernel (`abs_pairingKernel_le`): for a measurable kernel B, a differentiable
  function φ on ℝ^d whose gradient is M-Lipschitz (for `φ ∈ W^(2,∞)`, `M = ‖∇²φ‖_∞`), and `v ≠ v_*` with
  `Λ(|v − v_*|) < ∞`,

      |K_φ(v, v_*)| ≤ (|∇φ(v)| |v − v_*| + ½M |v − v_*|²) Λ(|v − v_*|),

  in every dimension. So the pairing converges absolutely when
  `∫∫ |g_*||f|(|v − v_*| + |v − v_*|²) Λ(|v − v_*|) < ∞` (Villani25, Section 5, (5.9)–(5.13), pp. 36–37, and
  (4.12), p. 31). For cutoff kernels it equals `∫ Q(g, f) φ`. Route: on the level set
  `{⟨k̂, σ⟩ = cos θ}`, `|v′ − v|² = |v − v_*|² sin²(θ/2)`, so Taylor's formula bounds
  `φ(v′) − φ(v) − ∇φ(v)·(v′ − v)` by `½M |v − v_*|² sin²(θ/2)`, and the rest of the bracket is
  `−|v − v_*| sin²(θ/2) ∇φ(v)·k̂`.
- The σ-representation of the pre/post-collisional change of variables: on `{v ≠ v_*} × S^(d−1)` the map
  `(v, v_*, σ) ↦ (v′, v′_*, k̂)` is an involution preserving `dv dv_* dσ`, `|v − v_*|` and `cos θ`; with the
  swap `(v, v_*, σ) ↦ (v_*, v, −σ)` it gives `∫ Q(g, f) φ = ∫∫ g_* f K_φ` for cutoff kernels and the
  symmetrised weak form `∫ Q(f, f) φ = ½ ∫∫ f f_* ∫ B Δφ dσ dv_* dv` (Villani25 (5.9), p. 36, and
  Section 23.2, p. 112).
- Bilinearity; Q commutes with translations `f ↦ f(· − u)` of the velocity and with `f ↦ f ∘ R`, `R ∈ O(d)`.
- The level-set average: over `{⟨k̂, σ⟩ = cos θ}`, `v′ − v` has mean `−sin²(θ/2)(v − v_*)`, so the
  subtracted term of `K_φ` integrates to zero on each level set.

**Checks.**

- For every Maxwellian of the Conventions, `Q(M, M) = 0`, since `log M` lies in `span{1, v₁, …, v_d, |v|²}` and
  `v + v_* = v′ + v′_*`, `|v|² + |v_*|² = |v′|² + |v′_*|²`, so `M′M′_* = MM_*`.
- Conservation: for cutoff kernels and `∫∫ |f||f_*| A(|v − v_*|)(1 + |v|² + |v_*|²) < ∞`, `∫ Q(f, f) φ = 0` for
  `φ = 1, v_i, |v|²`, because `Δφ = 0`; for non-cutoff kernels the same holds with the pairing extended to
  `C²` functions with bounded Hessian, under the integrability that the bound on `K_φ` asks.
- Hard spheres: relative to HardSphereDynamicsAndKineticLimits §10.2's kernel `⟨w − v, ω⟩₊` in the
  ω-representation, the σ-kernel is `B(r, cos θ) = r sin(θ/2)^(3−d)/2^(d−1)` (`r/4` in `d = 3`), by the change
  of variables `ω ↦ σ = k̂ − 2⟨k̂, ω⟩ω` on the hemisphere `⟨v − w, ω⟩ < 0`, whose Jacobian is
  `dσ = 2^(d−1) cos^(d−2)α dω` with `cos α = sin(θ/2)`; with it Q is HardSphereDynamicsAndKineticLimits §10.2's `Q(g, g)`. For
  `v = (0.3, −0.2, 0.5)`, `v_* = (−0.4, 0.6, 0.1)` and `φ(v′) = e^(−|v′ − (0.2, 0.1, −0.3)|²)`, the integrals of
  the two kernels against `φ(v′)`, over σ and over ω, are both `≈ 1.83743`. ISV26's `α(r) = r`, `b = sin(θ/2)^(−(d−3))` is the constant multiple `2^(d−2)` of it.
- `v = (1, 0)`, `v_* = (−1, 0)`, `σ = (cos θ, ±sin θ)` and `φ(v) = v₁v₂`: `v′ = σ` and
  `φ(v′) − φ(v) = ±cos θ sin θ`, of order θ, but the two values on the level set cancel. In the subtracted
  form the bracket is `±cos θ sin θ ∓ sin θ = ±sin θ (cos θ − 1)`, of order θ³, and with `|∇φ(v)| = 1`,
  `M = 1` and `|v − v_*| = 2` the bound on it is `4 sin²(θ/2) = 2(1 − cos θ) ≥ |sin θ|(1 − cos θ)`. Without
  the subtraction, the kernel `B(r, cos θ) = θ^(−2)` (`θ ∈ (0, π]`) in `d = 2` has
  `Λ(2) = ∫ θ^(−2) sin²(θ/2) dσ < ∞`, the integrand tending to `1/4` at `θ = 0`, while
  `∫ B |φ(v′) − φ(v)| dσ = 2∫₀^π θ^(−2) |cos θ sin θ| dθ = ∞`.
- In dimension 1 the same formula gives `Q(f, f) = 0` for every kernel, since `S⁰ = {±k̂}` and the two
  post-collisional pairs are `(v, v_*)` and `(v_*, v)`; this is why `d ≥ 2`.

*Needs:* HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2, 9.7, 10.2 and 10.6; Mathlib
`MeasureTheory.Measure.toSphere`, `fderiv`, `LipschitzWith`.

### 6.2 The space-homogeneous Boltzmann equation

Besides HardSphereDynamicsAndKineticLimits §10.3's spatially inhomogeneous hard-sphere equation
`∂_tf + v·∇_xf = Q(f, f)`, the space-homogeneous Boltzmann equation for a kernel B (§6.1, `d ≥ 2`) is
`∂_tf = Q(f, f)` for `f(t, v)` on `[0, T) × ℝ^d` (ISV26 (1.1), p. 1). In this roadmap a classical solution
is a nonnegative f, `C¹` in t, smooth and rapidly decaying in v, satisfying the equation at every `t < T` in
the sense in which §6.1 defines `Q(f(t), f(t))`: when B satisfies Grad's cutoff, with
`∫∫ A(|v − v_*|) f(t, v_*) f(t, v) dv_* dv < ∞`, `∂_tf(t, v) = Q(f(t), f(t))(v)` for almost every v; when B
satisfies the non-cutoff integrability and not Grad's cutoff, with
`∫∫ f(t, v) f(t, v_*)(|v − v_*| + |v − v_*|²) Λ(|v − v_*|) dv_* dv < ∞`, `∫ ∂_tf(t) φ dv = ⟨Q(f(t), f(t)), φ⟩`
for every `φ ∈ W^(2,∞)(ℝ^d)`, that is, the distribution `Q(f(t), f(t))` of §6.1 is the function `∂_tf(t)`.
The class is this roadmap's choice: ISV26 speaks of global classical solutions (Theorem 1.6, p. 5) and works
with smooth solutions under weighted bounds (Section 2.2, p. 8), without naming a class. A cutoff kernel
satisfies the non-cutoff integrability too (`Λ ≤ A`), and when both integrals are finite the first identity
gives the second, by the identity `⟨Q(g, f), φ⟩ = ∫ Q(g, f) φ` of §6.1. Under the
non-cutoff integrability, a weak solution with datum `f₀` is a measurable `f ≥ 0` in `L^∞([0, T); L¹₂(ℝ^d))`,
`L¹₂` the integrable functions with `∫(1 + |v|²)|f| < ∞`, such that for every `t < T`

    ∫₀^t ∫∫ f(s, v) f(s, v_*)(|v − v_*| + |v − v_*|²) Λ(|v − v_*|) dv_* dv ds < ∞   and
    ∫ φ f(t) − ∫ φ f₀ = ∫₀^t ⟨Q(f(s), f(s)), φ⟩ ds   for all φ ∈ W^(2,∞)(ℝ^d)

(Villani25, Section 23.2, pp. 111–112). This is a different notion from HardSphereDynamicsAndKineticLimits §10.3's mild solutions, which are spatially
inhomogeneous, for hard spheres and Gaussian-bounded.

- Restriction to `[0, T′)` and the Galilean shift `f(t, v − u)` preserve weak and classical solutions.

**Checks.**

- Maxwellians are stationary weak solutions when `∫∫ MM_*(|v − v_*| + |v − v_*|²) Λ(|v − v_*|) < ∞`, for
  instance when `Λ(r) ≤ C(r^(−a) + r^m)` with `a < d + 1`: then `⟨Q(M, M), φ⟩ = 0`, since it vanishes for the
  cutoff kernels `B 1_{θ≥ε}`, where `M′M′_* = MM_*`, and passes to the limit by dominated convergence with the
  bound on `K_φ` of §6.1. At `a = d + 1` the integral `∫₀ (r + r²) r^(−a) r^(d−1) dr` diverges logarithmically.
- Taking `φ ≡ 1`, for which `φ(v′) − φ(v) = 0`, gives conservation of mass: `∫ f(t) = ∫ f₀` for every `t < T`.
- A nonnegative x-independent mild solution of HardSphereDynamicsAndKineticLimits §10.3 on `[0, T]` is a
  weak solution on `[0, T)` for the σ-kernel of §6.1's hard-sphere Check: the Gaussian bound gives `L¹₂` and
  the integrability (Λ is a multiple of r), and integrating the mild identity
  `f(t, v) = f₀(v) + ∫₀^t Q(f(s), f(s))(v) ds` against φ uses HardSphereDynamicsAndKineticLimits §10.2's weak form.
  The converse fails: a weak solution need not be Gaussian-bounded. In `d = 3` the datum `f₀(v) = e^(−|v|)`
  has finite moments of every order, so it lies in `L¹₂`, while `f₀(v) e^(β|v|²/2) → ∞` as `|v| → ∞` for every
  `β > 0`; by the initial-value property of HardSphereDynamicsAndKineticLimits §10.3 it is the datum of no
  mild solution. The Cauchy theory of the homogeneous hard-sphere equation, recalled here and not stated,
  gives a solution with this datum in `C([0, ∞); L¹₂(ℝ³))` that conserves mass, momentum and energy (MW99
  Theorem 1.1, p. 470), and its moments stay bounded in time because those of `f₀` are finite (Elmroth's
  theorem, as MW99 recall in Section 1, p. 470); bounded third moments give the integrability of the
  definition, Λ being a multiple of r, and integrating the equation against φ makes it a weak solution.
- A classical solution with enough decay (`∫(1 + |v|²) f(t)` bounded on `[0, T)`, and for each `t < T`
  `∂_tf ∈ L¹([0, t] × ℝ^d)` and `∫₀^t ∫∫ f f_*(|v − v_*| + |v − v_*|²) Λ(|v − v_*|) dv_* dv ds < ∞`) is a weak
  solution with datum `f(0)`: integrating the identity of the definition over `[0, t]` gives
  `∫ φ f(t) − ∫ φ f(0) = ∫₀^t ∫ ∂_sf(s) φ dv ds = ∫₀^t ⟨Q(f(s), f(s)), φ⟩ ds` by Fubini's theorem, φ being
  bounded; for a cutoff kernel the integrand `∫ Q(f(s), f(s)) φ` is first rewritten by the identity
  `⟨Q(g, f), φ⟩ = ∫ Q(g, f) φ` of §6.1.

*Needs:* §6.1; HardSphereDynamicsAndKineticLimits §§9.7, 10.2 and 10.3.

### 6.3 The finite momentum-transfer condition

An angular collision kernel `b : [−1, 1] → [0, ∞]` on `S^(d−1)`, `d ≥ 2`, satisfies the finite momentum-transfer
condition if

    ∫_{S^(d−1)} (1 − ⟨e, σ⟩²) b(⟨e, σ⟩) dσ < ∞

for one, equivalently every, unit vector e, that is `∫₀^π b(cos θ) sin²θ sin^(d−2)θ dθ < ∞` (ISV26 (1.2),
p. 2). Unlike Grad's cutoff `∫ b dσ < ∞`, it allows non-integrable grazing singularities, for which the
collision operator is defined through cancellations (§6.1).

- For a product kernel `α(r/2) b` with `α(r₀) > 0` for some `r₀ ≥ 0`, the non-cutoff integrability of §6.1
  implies the condition, since `sin²θ = 4 sin²(θ/2) cos²(θ/2) ≤ 4 sin²(θ/2)` gives
  `α(r₀) ∫ (1 − ⟨e, σ⟩²) b dσ ≤ 4Λ(2r₀)`; for such kernels with b supported in `{c ≥ 0}` the two are
  equivalent, since `sin²θ ≥ 2 sin²(θ/2)` there and `Λ(r) = α(r/2) ∫ b sin²(θ/2) dσ`. The quadratic
  operator `Q(f, f)` is unchanged when b is replaced by its symmetrisation `(b(c) + b(−c)) 1_{c≥0}`,
  because `σ ↦ −σ` exchanges `v′` and `v′_*`, and the symmetrisation preserves the condition.

**Checks.**

- Grad's cutoff implies the condition, since `0 ≤ 1 − ⟨e, σ⟩² ≤ 1`.
- In `d = 3`, `b(cos θ) ∼ θ^(−2−2s)` near 0 with `0 < s < 1` violates the cutoff but satisfies the condition,
  the integrand behaving like `θ^(1−2s)`; ISV26's inverse power laws `b(c) ≈ (1 − c²)^(−(d−1+2s)/2)` do so in
  every dimension, the integrand being `(1 − c²)^(−s)` against `dc`.
- The Rutherford kernel `b(cos θ) ∼ θ^(−4)` of three-dimensional Coulomb interactions violates it, the
  integrand behaving like `θ^(−1)`: the borderline case the papers exclude (ISV26 p. 2).
- Independence of e follows from the rotation invariance of dσ.
- The condition is weaker than the non-cutoff integrability: in `d = 3`, `b(c) = (1 + c)⁻¹` has
  `∫(1 − c²) b(c) dc = ∫(1 − c) dc < ∞` but `∫ b(c)(1 − c)/2 dc = ∞`, the singularity sitting at `θ = π`.
- The hypothesis `α(r₀) > 0` is needed: the product kernel with `α ≡ 0` and the Rutherford angular kernel
  has `B ≡ 0`, so `Λ ≡ 0` and the non-cutoff integrability holds, while b violates the condition (previous
  Checks).

*Needs:* §6.1; HardSphereDynamicsAndKineticLimits §2.2; Mathlib `MeasureTheory.Measure.toSphere`.

### 6.4 The Landau collision kernel

For an interaction weight `α : (0, ∞) → [0, ∞)` on ℝ^d, `d ≥ 2`, the Landau kernel is the matrix function

    a(z) = α(|z|)(|z|² I − z ⊗ z),   z ≠ 0,

that is `α(|z|)|z|²` times the orthogonal projection onto `z^⊥`; its value at `z = 0` is irrelevant
(GuillenSilvestre2025 (1.1)–(1.2), p. 1). Define `landauKernel α z` by this formula, a `d × d` real matrix,
for every real function α (the formula gives 0 at `z = 0`). In dimension three, the papers' case, the power
laws `α(r) = r^γ`, `γ ∈ [−3, 1]`, give hard (`γ > 0`), Maxwell-molecule (`γ = 0`) and soft (`γ < 0`)
interactions, `γ = −3` being the Coulomb case.

- The divergence of the kernel (`sum_fderiv_landauKernel`): for `z ≠ 0` and α differentiable at `|z|`,
  `b_i(z) = Σ_j ∂_j a_ij(z) = −(d − 1) α(|z|) z_i` for every i, in every dimension d. Route: the α′ term
  `α′(|z|) z_j/|z|` is killed by `|z|²δ_ij − z_iz_j`, and `Σ_j ∂_j(|z|²δ_ij − z_iz_j) = 2z_i − z_i − d z_i`.

**Checks.**

- `a(z)z = 0` and `a(z)w = α(|z|)|z|² w` for `w ⊥ z`, so `a(z)` is positive semidefinite, of rank `d − 1` (two
  in dimension three) when `α(|z|) > 0`.
- For `α(r) = r^γ`, `a(λz) = λ^(γ+2) a(z)` for `λ > 0`.
- `tr a(z) = (d − 1) α(|z|)|z|²`, which is `2α(|z|)|z|²` in dimension three.
- `a(Rz) = R a(z) Rᵀ` for `R ∈ O(d)`.
- The divergence in dimension three with the Coulomb weight is `b(z) = −2z/|z|³`. For `α(r) = r^(−1.3)` and
  `z = (0.4, −0.7, 0.9)`, a centred difference quotient of `a` gives `b ≈ (−0.62555, 1.09471, −1.40748)`, the
  value of the formula. It tests the factor `d − 1`: with `d` in its place the first component would be
  `≈ −0.93832`.

*Needs:* Mathlib `Matrix.trace`, `Matrix.vecMulVec`, `Submodule.starProjection`, `fderiv`.

### 6.5 The linearized Boltzmann operator

Let `f_t` be a background solution: a mild solution of HardSphereDynamicsAndKineticLimits §10.3 (hard
spheres, the papers' case) or a solution of the equation with an elastic kernel B (§6.2). Let `Q(g, h)` be the
bilinear collision operator, the polarisation of HardSphereDynamicsAndKineticLimits §10.2's `Q(g, g)` (§6.1). The linearised collision operator is
`h ↦ Q(f_t, h) + Q(h, f_t)`, and the linearised kinetic generator is

    L_t h = −v·∇_x h + Q(f_t, h) + Q(h, f_t),

with no transport term in the space-homogeneous case. Its adjoint on test functions is

    L_t^* ψ = v·∇_x ψ + ∫ f_t(x, v_*) Δψ dμ_v(v_*, σ),

with Δψ the collision increment and `dμ_v` the collision measure (§6.1; for hard spheres
HardSphereDynamicsAndKineticLimits §10.6) (BGSS23 (1.2.2), p. 4, (1.3.4), p. 6, and (6.1.3), p. 58).

**Checks.**

- For a global Maxwellian background `f_t = M`, `L_t M = −v·∇M + 2Q(M, M) = 0`, and `L_t^* 1 = 0` since `Δ1 = 0`.
- For x-independent collision invariants `ψ ∈ span{1, v₁, …, v_d, |v|²}`, `Δψ = 0`, so `L_t^* ψ = 0`.
- `∫ (L_t h) ψ = ∫ h (L_t^* ψ)` for h, ψ of Gaussian decay: the transport parts are adjoint by integration by
  parts in x, and `∫ (Q(f, h) + Q(h, f)) ψ = ∫∫ h(v) f(v_*)(K_ψ(v, v_*) + K_ψ(v_*, v))` with
  `K_ψ(v, v_*) + K_ψ(v_*, v) = ∫ B Δψ dσ`, by the swap of §6.1.
- In dimension 1, for hard spheres, `Q(f, f) ≡ 0` (HardSphereDynamicsAndKineticLimits §10.3's Checks), so its polarisation
  `Q(f, h) + Q(h, f)` vanishes and `L_t = −v∂_x` is free transport.

*Needs:* §§6.1 and 6.2; HardSphereDynamicsAndKineticLimits §§3.4, 10.2, 10.3 and 10.6.

### 6.6 The Boltzmann–Langevin equation

Let `f_t`, `t ∈ [0, T]`, be a background solution with linearised generator `L_t` (§6.5), and let `U(t, s)`,
`0 ≤ s ≤ t ≤ T`, be an evolution family of it on a Banach space X of functions on phase space, given as data:
the time-reversed adjoint family `V(a, b) = U^*(T − b, T − a)`, `b ≤ a`, is an evolution family in the sense of
ExponentialIntegrators §1.1 on a space of test functions, and `∂_s U^*(t, s)ψ = −L_s^* U^*(t, s)ψ`,
`U^*(t, t) = id` (BGSS23 (6.1.2)). The Boltzmann–Langevin equation is the linear stochastic kinetic equation
`dζ_t = L_tζ_t dt + dη_t`, where η is a centred Gaussian noise, white in time, with covariance rate

    C_t(h, k) = ½ ∫ f_t(z₁) f_t(z₂) Δh Δk dμ(z₁, z₂, σ)

for binary collisions, with μ the collision measure on pairs of phase-space points and Δ the increment of
§6.1 (BGSS23 (1.3.5)–(1.3.7), p. 6, for hard spheres, where μ is that of HardSphereDynamicsAndKineticLimits
§10.6). For a centred Gaussian initial field `ζ₀` with
covariance `C₀`, independent of η, a weak solution is a centred Gaussian process `(ζ_t(h))` indexed by times
and test functions (Mathlib `ProbabilityTheory.IsGaussianProcess`; WienerChaosAndMalliavinCalculus §1.1)
with

    E[ζ_t(h) ζ_s(k)] = C₀(U^*(t, 0)h, U^*(s, 0)k) + ∫₀^(min(t,s)) C_r(U^*(t, r)h, U^*(s, r)k) dr

(BGSS23 Definition 6.1.1 with (6.1.4), p. 58). The papers' initial covariance is the grand-canonical
`C₀(h, k) = ∫ f₀ h k`, with a nonstationary hard-sphere background.

- The right side is a positive semidefinite kernel on pairs `(t, h)`: for times `t_i`, test functions `h_i`
  and reals `c_i`, the quadratic form is `C₀(Σ c_i U^*(t_i, 0)h_i) + ∫₀^∞ C_r(Σ_{t_i ≥ r} c_i U^*(t_i, r)h_i) dr ≥ 0`,
  so a weak solution exists on some probability space and its law is unique.

**Checks.**

- Without noise (`C_r = 0`) the covariance is `C₀(U^*(t, 0)h, U^*(s, 0)k)`, that of the deterministic linear flow
  `ζ_t(h) = ζ₀(U^*(t, 0)h)`.
- The covariance is symmetric and positive semidefinite, since `C_r(h, h) = ½ ∫ f f (Δh)² dμ ≥ 0` and `C₀` is.
- Collision invariants carry no noise: `C_r(h, ·) = 0` when `Δh = 0`.
- At `t = s = 0` the covariance is `C₀`.

*Needs:* §§6.1 and 6.5; HardSphereDynamicsAndKineticLimits §10.6; ExponentialIntegrators §1.1;
WienerChaosAndMalliavinCalculus §1.1; Mathlib `ProbabilityTheory.IsGaussianProcess`.

### 6.7 The tilted Boltzmann equation

Given an elastic collision kernel B (hard spheres in the papers) and a bias `p(t, x, v)`, Lipschitz, let
`Δp = p(t, x, v′) + p(t, x, v′_*) − p(t, x, v) − p(t, x, v_*)` be its collision increment at fixed `(t, x)`
(§6.1). The tilted Boltzmann equation for `φ(t, x, v)` is

    (∂_t + v·∇_x) φ(v) = ∫∫ [φ(v′) φ(v′_*) e^(−Δp) − φ(v) φ(v_*) e^(Δp)] dμ_v(v_*, σ),

all at `(t, x)`, with a prescribed initial density; its solutions are mild solutions with Gaussian decay, in
the sense of HardSphereDynamicsAndKineticLimits §10.3 with this right side in place of `Q(f, f)` (BGSS23
(1.4.6)–(1.4.7), p. 9). The papers' case is hard spheres with `φ(0) = f₀ e^(p(0))`.

**Checks.**

- At `p = 0` it is the Boltzmann equation, and its mild solutions are those of HardSphereDynamicsAndKineticLimits §10.3.
- If `p = a + b·v + c|v|²` is a collision invariant, with a, b, c depending on `(t, x)`, then `Δp = 0` and the
  equation is the Boltzmann equation for φ.
- In dimension 1 the hard-sphere collision exchanges the two velocities, so `Δp = 0`, the collision term
  vanishes, and the equation is free transport.
- The right side is the derivative in p of BGSS23's `H(φ, p) = ½ ∫ φ(z₁) φ(z₂)(e^(Δp) − 1) dμ`, formally, by the
  change of variables of §6.1 (BGSS23 (1.4.2), p. 8, and (1.4.6), p. 9).

*Needs:* §6.1; HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2, 10.3 and 10.6.

### 6.8 The Landau equation

For `f(t, x, v) ≥ 0` with velocities in ℝ^d, `d ≥ 2` (the papers: `d = 3`), the Landau equation is
`∂_tf + v·∇_xf = Q_L(f, f)` with

    Q_L(g, h)(v) = Σ_ij ∂_{v_i} ∫ a_ij(v − w)[g(w) ∂_{v_j}h(v) − h(v) ∂_{w_j}g(w)] dw,

where a is the Landau kernel of §6.4 of a radial weight `α ≥ 0` (Coulomb in `d = 3`: `α(r) = r⁻³`); the
space-homogeneous equation has `f = f(t, v)` and no transport term (GuillenSilvestre2025 (1.1)–(1.2), p. 1;
its classical solutions are smooth and rapidly decaying, Theorem 1.2, p. 2). For singular α the collision
operator is taken in weak form,

    ∫ Q_L(f, f) φ dv = ∫∫ f(v) f(w)[a(v − w) : ∇²φ(v) + 2 b(v − w)·∇φ(v)] dv dw,   b_i = Σ_j ∂_j a_ij,

for test functions φ and f with the integrability that makes it converge (Villani25 (23.5), p. 112).

**Checks.**

- Maxwellians of every mass satisfy `Q_L(M, M) = 0`: the bracket is `M(v)M(w)(∇log M(v) − ∇log M(w))` and
  `∇log M(v) − ∇log M(w) = −(v − w)/T` is killed by `a(v − w)`.
- `∫ (1, v, |v|²) Q_L(f, f) dv = 0` for smooth decaying f, by the weak form: for `φ = 1` both terms vanish; for
  `φ = v_i` only `2b_i(v − w)` remains, which is odd in `v − w`; for `φ = |v|²` the integrand
  `2 tr a(v − w) + 4 b(v − w)·v`, symmetrised in `(v, w)`, is `2 tr a(z) + 2 b(z)·z = 0` with `z = v − w`.
- Galilean invariance: `f(t, v − u)` solves the homogeneous equation when f does.
- `a(z)z = 0` and `a(z) ≥ 0` (§6.4).
- The weak form follows from the strong one by two integrations by parts, in `v_j` and in `w_j`, each producing
  one `b·∇φ` term; GuillenSilvestre2025's `(∂_{v_j} − ∂_{w_j})[f(v)f(w)]` is the same bracket.
- Coulomb normalisation: for `d = 3` and `α(r) = r⁻³`, `div b = −8π δ₀`, so
  `Q_L(f, f) = (a ⋆ f) : ∇²f + 8π f²`; since `−∂_ij(−Δ)⁻² f = (8π)⁻¹ (a ⋆ f)_ij`, this is
  GuillenSilvestre2025's form `f_t = ā_ij ∂_ij f + f²`, `ā = −∂_ij(−Δ)⁻²f`, after the time change `t ↦ 8πt`.

*Needs:* §6.4; HardSphereDynamicsAndKineticLimits §§9.1 and 9.7; Mathlib `MeasureTheory.integral`, `fderiv`.

### Examples

Maxwellians as equilibria of the Boltzmann and Landau operators; the hard-sphere kernel in both
representations; the inverse-power-law kernels with and without cutoff, and the Rutherford kernel excluded by
the momentum-transfer condition; the Coulomb Landau operator `(a ⋆ f) : ∇²f + 8πf²`; the noise-free
Boltzmann–Langevin covariance.

### Dependencies

§6.1 needs HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2, 9.7, 10.2 and 10.6 (§§1.1–1.3 on position
spaces, §9.7 on Maxwellians of every
mass and §10.6 on collision increments); §6.2 needs §6.1 and HardSphereDynamicsAndKineticLimits §§9.7, 10.2
and 10.3; §6.3 needs §6.1 and HardSphereDynamicsAndKineticLimits §2.2; §6.4 needs only Mathlib; §6.5 needs
§§6.1–6.2 and HardSphereDynamicsAndKineticLimits §§3.4, 10.2, 10.3 and 10.6; §6.6 needs §§6.1 and 6.5,
HardSphereDynamicsAndKineticLimits §10.6, ExponentialIntegrators §1.1 and WienerChaosAndMalliavinCalculus §1.1;
§6.7 needs §6.1 and HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2, 10.3 and 10.6; §6.8 needs §6.4 and
HardSphereDynamicsAndKineticLimits §§9.1 and 9.7.

## Downstream consumers

These definitions are written for roadmaps on the results of the papers cited above, each of which needs
the sections named to state its main theorem: the vanishing-viscosity limit of vortex rings (GS24
Theorem 1.1: §§1.3–1.7); leapfrogging vortex pairs (HHM25 Theorem 1.1: §1.5); vorticity blowup for planar
compressible Euler flows (CCSV26 Theorem 1.1: §§1.1–1.2); the classification of steady flows (EHSX26
Theorem 1.1: §2.1); compactly supported stationary flows that are not locally radial (EFRS25 Theorem 1.3:
§2.4); the stability of Kelvin–Stuart vortices and magnetic islands (LLZ26 Theorems 1.5–1.6: §§2.2–2.3);
nonlinear inviscid damping (MZ24 Theorem 1.1: §§2.5–2.6); exponential mixing and the Batchelor law (CR26
Theorem 1.2 and Corollaries 1.3–1.4: §§3.1, 3.2, 3.4 and 3.6); anomalous dissipation (JS24 Theorems 1.1 and
1.5: §§3.2, 3.3 and 3.5); Nusselt-number bounds (CM25 Theorem 1.2 and Corollary 1.3, OttoSeis2011: Layer 4);
Shnirelman's and Brenier's theorems on the L² distance (§5.1); monotonicity of the Fisher information and
global smooth solutions (ISV26 Theorem 1.1, GuillenSilvestre2025 Theorems 1.1–1.2: §§6.1–6.4 and 6.8); and
fluctuations and large deviations of the hard-sphere gas (BGSS23 Theorems 2–3: §§6.5–6.7), the consumer
that HardSphereDynamicsAndKineticLimits names among its own downstream consumers. The sections named are
needed, not sufficient: a consumer still defines the solution concepts and function spaces its theorem uses
beyond them, for instance the mild solutions of the axisymmetric vorticity equation with a Dirac mass as
initial vorticity (GS24 (2.3), (2.8) and Theorem 2.1, pp. 8–9), and the Gevrey norms and the embedded
eigenvalues of `R_{u,k}` of MZ24 Theorem 1.1.

## Scope and ownership

This roadmap owns, as definitions with their elementary facts and Checks: axisymmetric fields in the plane
and in space, the swirl, axisymmetric flows without swirl, the Stokes stream function with the axisymmetric
Biot–Savart operator, the point-vortex system, vortex filaments and the Kelvin–Saffman speed (Layer 1);
steady Euler flows on open sets of ℝⁿ and of periodic slabs with their planar stream-function form, the
incompressible ideal MHD equations with their planar flux-function form and its weak solutions, Kelvin–Stuart
vortices, locally radial flows, the Rayleigh operator and inviscid damping (Layer 2); Sobolev norms of every
real order on lattice tori (on the unit torus the space is already in Tau Ceti as
`TauCeti.UnitAddTorus.MemSobolev` at `p = 2`, and §3.1 differs from it by its Hilbert norm, normalised by the
derivative), transport, advection–diffusion and Leray–Hopf solutions on flat tori (transport and mixing also on
compact boundaryless Riemannian manifolds), exponential mixing,
anomalous dissipation and the Batchelor laws with the white-in-time forced scalar (Layer 3); the Rayleigh and
Prandtl numbers, Rayleigh–Bénard convection, long-time horizontal averages and the Nusselt number (Layer 4);
the L² distance on the volume-preserving diffeomorphism group (Layer 5); collision kernels in the
σ-representation with Grad's cutoff, the non-cutoff integrability and the finite momentum-transfer
condition, the bilinear collision operator for a general kernel with its weak form, the space-homogeneous
Boltzmann equation, the Landau kernel and equation, the linearized Boltzmann operator and the
Boltzmann–Langevin and tilted Boltzmann equations (Layer 6).

It states no theorem of the papers it cites: no existence, uniqueness, stability, desingularisation,
classification, damping, mixing, Nusselt-bound, Shnirelman, Brenier, Cauchy, H-theorem, fluctuation or
large-deviation result. Where a notion is meaningful only through such a theorem (the evolution family of the
linearized operator, the velocity of the stochastic Navier–Stokes equations), it is data of the definition.
That the L² metric has the Euler flows as geodesics is Arnold's theorem, recalled and not stated, and so is
the Cauchy theory of the homogeneous hard-sphere equation that a Check of §6.2 uses. The
stochastic Navier–Stokes equations that drive the velocity fields of CR26 are its setting, recalled in §§3.4
and 3.6 and not defined here.

Boundaries with other roadmaps:

- IncompressibleFluids owns, on the whole space, weak divergence (§1.1), weak and Leray–Hopf solutions (§4.1),
  the two-dimensional theory with the Lamb–Oseen vortex (§4.3), classical Euler solutions, vorticity and
  volume-preserving flow maps (§6.1) and the Biot–Savart law (§6.2), and states nothing periodic. §3.3 here is
  the periodic counterpart of its §4.1 and states its own relation to it in a Check. Its §4.5, at the end of
  IncompressibleFluids Layer 4, defines the Reynolds number and the circulation Reynolds number of a flow in
  that roadmap's generality, and §1.7 uses them.
- FluidInterfacesAndBoundaryLayersDictionary owns periodic slabs and the channel (§1.1), the no-penetration
  (§1.2) and no-slip (§1.3) conditions, distributional Euler solutions on open sets, walled domains and slabs
  (§2.1), shear flows and their monotonicity predicates (§2.2), the Stokes operator and the Stokes resolvent
  problem on open sets (§2.4), and vorticity functions in the steady convention (§6.1). The Rayleigh operator
  and inviscid damping, which it names among its consumers, are stated here on its shear flows.
- HardSphereDynamicsAndKineticLimits owns flat position spaces and flat tori (§§1.1–1.3), elastic scattering
  and the pre/post-collisional change of variables (§§2.1–2.2), free transport (§3.4), the transport sign of
  densities (§8.1), Maxwellians as probability densities (§9.1), the hard-sphere collision
  operator in the ω-representation (§10.2) and mild solutions of the inhomogeneous hard-sphere Boltzmann
  equation (§10.3), together with Maxwellians of every mass and local Maxwellians (§9.7) and the collision
  increment with the hard-sphere collision measure on pairs of phase-space points (§10.6), at the ends of its
  Layers 9 and 10, in that roadmap's generality and in its ω-representation. Layer 3 here works on its flat
  tori. §6.1 here widens §10.2 to general
  kernels, bilinear and without cutoff, and recovers it in a Check; §10.3 stays the inhomogeneous solution
  concept, and §6.2 relates it to the weak homogeneous one.
- QuasilinearHyperbolicSystems §5.3 owns the compressible ideal MHD system for `(ρ, v, B, S)`. The
  incompressible system with total pressure of §2.2 is a different system, which shares its induction law.
- CompressibleEulerEquations owns the barotropic and full Euler systems with their isometry invariance
  (§§1.2–1.3) and the integer-order spaces `Hᵏ_Λ` (§4.1); §1.1 consumes the invariance and §3.1 agrees with
  §4.1 at integer order.
- ClassicalErgodicTheory §3.6 owns correlations and exponential mixing of measure-preserving flows for
  Hölder observables; §3.4 is the Sobolev-norm notion for scalars transported by a time-dependent, possibly
  random, field.
- EllipticIntegrals owns the complete Legendre integrals in the modulus convention; §1.4 writes the
  axisymmetric Biot–Savart kernel through them.
- DifferentialGeometry owns time-dependent flows (its item 3.5), divergence (12.3) and the Riemannian volume
  (12.4); GeometricTopology §3.1 owns the topological group `Diff(M)`; OptimalTransport §§5.9 and 7.4 own the
  polar factorizations. §3.2 consumes the flows, and §5.1 the rest.
- PDE §4.2 owns the coercive weak Dirichlet problem, used for `Δ_k⁻¹`; ExponentialIntegrators §1.1 owns
  evolution families and WienerChaosAndMalliavinCalculus §1.1 isonormal Gaussian processes, used in §6.6;
  StochasticCalculus §1.1 owns Brownian motion, used in §3.6; EllipticSystemsAndElasticity §10.1 owns the
  stationary Stokes system on bounded Lipschitz domains, and FluidInterfacesAndBoundaryLayersDictionary §2.4
  the Stokes resolvent problem on open sets, whose equation is the infinite-Prandtl balance of §4.2;
  HilbertTransformAndLittlewoodPaleyTheory
  §§3.1–3.2 own sharp frequency projections onto cubes, compared with the ball projections of §3.6.

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace`, `LinearIsometryEquiv`, `Orientation.rotation`
  (`Mathlib/Geometry/Euclidean/Angle/Oriented/Rotation.lean`) and `Orientation.rightAngleRotation`
  (`Mathlib/Analysis/InnerProductSpace/TwoDim.lean`): the plane, rotations and the quarter turn of §§1.1–1.5.
- `crossProduct` (`Mathlib/LinearAlgebra/CrossProduct.lean`): §§1.3 and 1.6.
- `curveIntegral` (`Mathlib/MeasureTheory/Integral/CurveIntegral/Basic.lean`) and
  `MeasureTheory.VectorMeasure`: the vortex filament of §1.6.
- `Real.eulerMascheroniConstant` (`Mathlib/NumberTheory/Harmonic/EulerMascheroni.lean`): §1.7.
- `IsPicardLindelof` (`Mathlib/Analysis/ODE/PicardLindelof.lean`): the point-vortex system and the flows of
  §3.2.
- `AddCircle.fourierCoeff`, `UnitAddTorus.mFourierCoeff` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`) and
  `IsZLattice`: Fourier coefficients on lattice tori, §§2.5 and 3.1–3.6.
- `MeasureTheory.Lp`, `intervalIntegral`, `Filter.limsup`, `MeasureTheory.integral`, `fderiv`: §§2.5, 4.3, 6.8.
- `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`): the Plancherel transform on
  `L²(ℝ)`, for the whole-line `Δ_k⁻¹` of §2.5.
- `MeasureTheory.Measure.toSphere` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`): the sphere
  measure of Layer 6.
- `Matrix.trace`, `Matrix.vecMulVec`, `Submodule.starProjection`: the Landau kernel of §6.4.
- `Laplacian.laplacian` with the instance `InnerProductSpace.instLaplacian`
  (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`): the Laplacian of a function on `EuclideanSpace ℝ (Fin 2)`,
  for the Liouville equation of §2.3.
- `fderiv`, `LipschitzWith`, `Measurable`, `MeasureTheory.lintegral`: the pairing kernel of §6.1 and its bound.
- `ProbabilityTheory.IsGaussianProcess`: the Boltzmann–Langevin process of §6.6.
- Mathlib's Bessel-potential spaces (`TemperedDistribution.MemSobolev`) live on Euclidean spaces and carry the
  weight `(1 + |ξ|²)^s`; on the unit torus Tau Ceti has the periodic scale (below), and §3.1 defines the
  Hilbert norms on lattice tori in the normalisation of the derivative.

### From Tau Ceti

At the pinned revision, all under `TauCeti/`:

- `Orientation.biotSavartKernel` (`Analysis/PDE/Incompressible/BiotSavart/Basic.lean`) and
  `Orientation.scalarVorticity` (`Analysis/PDE/Incompressible/Vorticity/Basic.lean`): the kernel `K₂` and the
  planar vorticity.
- `Orientation.circularFlow`, `TauCeti.circularPressure` and
  `Orientation.fderiv_circularFlow_apply_self_add_gradient_circularPressure`
  (`Analysis/PDE/Incompressible/CircularFlow.lean`): circular flows with their balancing pressure, §§1.1, 2.1,
  2.4.
- `Orientation.lambOseenVelocity` (`Analysis/PDE/Incompressible/LambOseen.lean`): the Lamb–Oseen vortex, §1.2.
- `TauCeti.fderiv_apply_self_add_gradient_neg_norm_sq_div_two_eq_zero`
  (`Analysis/PDE/Incompressible/StationaryEuler.lean`): the Bernoulli pressure of irrotational flows, §2.1.
- `TauCeti.Real.legendreK` and `TauCeti.Real.legendreEc`
  (`Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean`): the complete elliptic integrals, §1.4.
- `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet` (`Analysis/PDE/DirichletProblem.lean`): the weak Dirichlet
  problem behind `Δ_k⁻¹`, §2.5.
- `TauCeti.UnitAddTorus.MemSobolev` and `TauCeti.UnitAddTorus.memSobolev_zero_iff`
  (`Analysis/Sobolev/Torus/Basic.lean`): the periodic Bessel-potential space `H^{s,p}` on the unit torus
  `UnitAddTorus d`, for every real s, with the weight `(1 + |n|²)^(s/2)` on the coefficients; at `p = 2` it is,
  as a set, §3.1's `H^s` of `ℝ^d/ℤ^d`, §3.1 being the lattice-torus variant with a Hilbert norm.
- `TauCeti.timeDependentFlowOf` (`Geometry/Manifold/Flow/TimeDependent.lean`): time-dependent flows, §3.2;
  `TauCeti.timeDependentFlowOf X s t x` is the value at time t of the integral curve through x at time s.
- `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`
  (`Analysis/Sobolev/WeakDeriv/GelfandTriple.lean`): the energy identity in a Gelfand triple, for the energy
  identity of the advection–diffusion equation in §3.2.
- `TauCeti.SquareChartPartition.sobolevSpace` and `TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le`
  (`Geometry/Manifold/VectorBundle/Sobolev/BesselPotential.lean`): Sobolev spaces of every real order on a compact
  boundaryless manifold and the equivalence of their norms for two partitions, §3.4; and
  `TauCeti.exists_squareChartPartition` (`Geometry/Manifold/VectorBundle/FiniteBundleAtlas/SquareChartPartition.lean`):
  a square chart partition of every smooth vector bundle over a compact boundaryless manifold with
  finite-dimensional model, §3.4.
- `TauCeti.instIsManifoldAddQuotient` (`Geometry/Manifold/Instances/Quotient.lean`) and
  `Submodule.instCompactSpaceOrbitRelQuotient` (`Algebra/Module/ZLattice/Quotient.lean`): the orbit space of a
  discrete submodule acting by translation is a smooth manifold, compact for a full lattice;
  `Submodule.orbitRelQuotientMetric` and `Submodule.FlatQuotient` (`Geometry/Manifold/Riemannian/FlatTorus/Lattice.lean`):
  the descended Euclidean metric and the flat quotient; `Submodule.flatQuotientHomeomorph` and
  `Submodule.map_riemannianVolume_flatQuotient` (`Geometry/Manifold/Riemannian/FlatTorus/Haar.lean`): the
  homeomorphism onto the group quotient `E ⧸ L`, carrying the Riemannian volume to
  `ZLattice.quotientHaar L volume` (`Algebra/Module/ZLattice/Quotient/Haar.lean`), the image of Lebesgue measure
  restricted to a fundamental domain; `TauCeti.FlatTorus` (`Geometry/Manifold/Riemannian/FlatTorus/Basic.lean`):
  the flat torus `ℝⁿ/ℤⁿ`. These give `FlatTorus Λ` the manifold structure of the comparison in §3.4.
- `TauCeti.Diff` (`Geometry/Diffeomorphism/Group.lean`) and `TauCeti.riemannianVolume`
  (`Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`): §5.1.

### From TauCetiRoadmap.IncompressibleFluids

Its Conventions (the Navier–Stokes and Euler equations, scaling, solution concepts), §1.1 (weak divergence),
§4.1 (weak and Leray–Hopf solutions on the whole space), §4.3 (the Lamb–Oseen vortex), §4.5 (the Reynolds
number `UL/ν` and the circulation Reynolds number `Γ/ν`, invariant under the changes of units of length and
time), §6.1 (classical Euler solutions, vorticity, volume-preserving flow maps) and §6.2 (the Biot–Savart law
and `K₂`), as stated there. §4.5 stands at the end of IncompressibleFluids Layer 4; §1.7 uses its circulation
Reynolds number.

### From TauCetiRoadmap.FluidInterfacesAndBoundaryLayersDictionary

§1.1 (periodic slabs, the channel and the periodic strip `(ℝ/Lℤ) × ℝ`, which it calls the periodic plane),
§1.2 (the no-penetration condition, with the flow past a disc and the uniform flow on the disc as Checks),
§1.3 (the no-slip condition), §2.1 (distributional Euler solutions in velocity–pressure form on open sets, walled domains and slabs, and stationary solutions),
§2.2 (shear flows and the monotonicity predicates of their profiles), §2.4 (the Stokes resolvent problem
`−Δu + ∇p + λu = F`, `div u = 0` with the no-slip condition on an open subset of ℝ^d, used at `λ = 0` for the
equation of the infinite-Prandtl balance of §4.2) and §6.1 (vorticity functions, steady convention), as
stated there.

### From TauCetiRoadmap.HardSphereDynamicsAndKineticLimits

§§1.1–1.3 (flat position spaces, and the flat torus `FlatTorus Λ` with its quotient norm, Borel σ-algebra
and measure of total mass the covolume: the tori of the Conventions and of Layer 3, and the position
spaces of §6.1), §2.1 (the scattering map `σ_ω`), §2.2 (the pre/post-collisional change of variables and
the sphere measure), §3.4 (free transport), §8.1 with the item "Transport sign" of its Conventions (a
density is transported as `W(t) = W⁰ ∘ T_{−t}`, compared with §3.2), §9.1 (Maxwellians `M_{β,u}`), §9.7
(Maxwellians `ρM_{β,u}` of every mass
`ρ ≥ 0` and local Maxwellians, with their moments and collision invariance: the Maxwellians of the
Conventions, used in §§6.1, 6.2 and 6.8), §10.2 (the hard-sphere collision operator and its weak form), §10.3
(mild solutions of the Boltzmann equation, with Gaussian bounds) and §10.6 (the collision increment Δψ of a
function on phase space or of the velocity, and the hard-sphere collision measure μ on pairs of phase-space
points in the sign of the kernel of §10.2, with its disintegration `μ_{z₁}` and the weak form of §10.2 written
with the increment; §6.1 reads them in the σ-representation for a general kernel, and §§6.5–6.7 use them), as
stated there. §§9.7 and 10.6 stand at the ends of HardSphereDynamicsAndKineticLimits Layers 9 and 10, in
that roadmap's ω-representation; for hard spheres the
σ-kernel of §6.1's third Check carries one into the other.

### From TauCetiRoadmap.CompressibleEulerEquations

§§1.2–1.3 (the barotropic and full Euler systems and their invariance under linear isometries, used with
`w = 0`, `a = 0`) and §4.1 (the spaces `Hᵏ_Λ`, compared with §3.1).

### From TauCetiRoadmap.QuasilinearHyperbolicSystems

§5.3 (the compressible ideal MHD system and its induction law `∂_tB = curl(v × B)`), compared with §2.2.

### From TauCetiRoadmap.EllipticIntegrals

Its Conventions (the modulus convention and the definitions of `legendreK`, `legendreEc`) and §1.1 (positivity
and integrability of the integrands), realised by the Tau Ceti declarations above.

### From TauCetiRoadmap.PDE

§4.2 (existence and uniqueness of weak solutions of the Dirichlet problem for bounded coercive forms), on an
interval, for `Δ_k⁻¹`.

### From TauCetiRoadmap.ClassicalErgodicTheory

§3.6 (`IsExponentiallyMixing` and correlations of measure-preserving flows), compared with §3.4.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

§10.1 (the stationary Stokes system), whose equation is the infinite-Prandtl balance of §4.2.

### From TauCetiRoadmap.DifferentialGeometry

Layer 3, item 3.5 (time-dependent flows), used by §3.2, and Layer 12, items 12.3 (divergence) and 12.4 (the
Riemannian volume and `d(ι_X dV) = (div X) dV`), used by §§3.2 and 5.1.

### From TauCetiRoadmap.GeometricTopology

§3.1 (the topological group `Diff(M)` of a compact manifold, with or without boundary), used by §5.1.

### From TauCetiRoadmap.OptimalTransport

§5.9 (Brenier's polar factorization) and §7.4 (the Riemannian polar factorization), compared with §5.1.

### From TauCetiRoadmap.ExponentialIntegrators

§1.1 (evolution families), the form of the data of §6.6.

### From TauCetiRoadmap.WienerChaosAndMalliavinCalculus

§1.1 (isonormal Gaussian processes and their existence), for the Gaussian processes of §6.6.

### From TauCetiRoadmap.StochasticCalculus

§1.1 (Brownian motion), for the forced scalar of §3.6.

### From TauCetiRoadmap.HilbertTransformAndLittlewoodPaleyTheory

§§3.1–3.2 (sharp frequency projections onto cubes, on ℝ^d and on the torus), compared with §3.6.

## References

Locators, page numbers included, are to the arXiv versions named, except in Arnold1966 and MW99, which are
cited by the pages of the journals, and OttoSeis2011, which is cited by section and equation.

- [GS24] T. Gallay, V. Šverák, *Vanishing viscosity limit for axisymmetric vortex rings*, Invent. Math. 237
  (2024); arXiv:2301.01092v3. Locators to the arXiv version.
- [CCSV26] J. Chen, G. Cialdea, S. Shkoller, V. Vicol, *Vorticity blowup in 2D compressible Euler equations*,
  Duke Math. J. 175 (2026); arXiv:2407.06455v1.
- [HHM25] Z. Hassainia, T. Hmidi, N. Masmoudi, *Rigorous derivation of the leapfrogging motion for planar Euler
  equations*, Invent. Math. 242 (2025); arXiv:2311.15765v2.
- [EHSX26] T. M. Elgindi, Y. Huang, A. R. Said, C. Xie, *A classification theorem for steady Euler flows*, Duke
  Math. J. 175 (2026); arXiv:2408.14662v2.
- [LLZ26] S. Liao, Z. Lin, H. Zhu, *On the stability and instability of Kelvin–Stuart cat's-eye flows*, Invent.
  Math. 245 (2026); arXiv:2304.00264v4.
- [EFRS25] A. Enciso, A. J. Fernández, D. Ruiz, P. Sicbaldi, *A Schiffer-type problem for annuli with
  applications to stationary planar Euler flows*, Duke Math. J. 174 (2025); arXiv:2309.07977v2.
- [MZ24] N. Masmoudi, W. Zhao, *Nonlinear inviscid damping for a class of monotone shear flows in a finite
  channel*, Ann. of Math. 199 (2024); arXiv:2001.08564v1.
- [CR26] W. Cooperman, K. Rowan, *Exponential scalar mixing for the 2D Navier–Stokes equations with degenerate
  stochastic forcing*, Invent. Math. 243 (2026); arXiv:2408.02459v1.
- [JS24] C. J. P. Johansson, M. Sorella, *Anomalous dissipation via spontaneous stochasticity with a
  two-dimensional autonomous velocity field*; arXiv:2409.03599v2.
- [OttoSeis2011] F. Otto, C. Seis, *Rayleigh–Bénard convection: improved bounds on the Nusselt number*, J. Math.
  Phys. 52 (2011).
- [CM25] S. Chanillo, A. Malchiodi, *Sharp bounds on the Nusselt number in Rayleigh–Bénard convection and a
  bilinear estimate by Coifman–Meyer*, Invent. Math. 240 (2025); arXiv:2001.01662v4.
- [Arnold1966] V. Arnold, *Sur la géométrie différentielle des groupes de Lie de dimension infinie et ses
  applications à l'hydrodynamique des fluides parfaits*, Ann. Inst. Fourier 16 (1966).
- [ISV26] C. Imbert, L. Silvestre, C. Villani, *On the monotonicity of the Fisher information for the Boltzmann
  equation*, Invent. Math. 243 (2026); arXiv:2409.01183v1.
- [Villani25] C. Villani, *Fisher information in kinetic theory*, lecture notes (2025); arXiv:2501.00925v5.
- [BGSS23] T. Bodineau, I. Gallagher, L. Saint-Raymond, S. Simonella, *Statistical dynamics of a hard sphere gas:
  fluctuating Boltzmann equation and large deviations*, Ann. of Math. 198 (2023); arXiv:2008.10403v2.
- [GuillenSilvestre2025] N. Guillen, L. Silvestre, *The Landau equation does not blow up*, Acta Math. 234
  (2025); arXiv:2311.09420v2.
- [MW99] S. Mischler, B. Wennberg, *On the spatially homogeneous Boltzmann equation*, Ann. Inst. H. Poincaré
  Anal. Non Linéaire 16 (1999), 467–501.
