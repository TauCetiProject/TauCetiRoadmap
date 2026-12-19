# Roadmap: Bertrand's theorem and the Kepler problem

**Summary.** A particle of mass `m > 0` moves in a central potential `U`. Tau Ceti has the
reduction to the radial motion in the effective potential `U_ℓ(r) = ℓ²/(2mr²) + U(r)` at angular
momentum `ℓ`, the circular orbits as the critical points of `U_ℓ`, the apsidal angle (the polar
angle swept from one turning radius to the next), and for the Kepler potential `−κ/r` the
Runge–Lenz vector, the conic orbit and the apsidal angles `π` (Kepler) and `π/2` (isotropic
oscillator). This roadmap adds the classical theorems that compare central forces, and four
classical results on the Kepler problem.

The headline is **Bertrand's theorem**: let `U` be `C²` on `(0, ∞)`, attractive (`U′ > 0`), and let
every circular orbit sit at a strict minimum of the effective potential, that is
`3U′(r) + rU″(r) > 0` for all `r > 0`. If every bounded noncircular radial motion has an apsidal
angle that is a rational multiple of `π`, then up to an additive constant `U` is `ar²` with `a > 0`
or `−k/r` with `k > 0`. Classically this reads "only these two laws have all bounded orbits
closed", since an orbit closes exactly when its apsidal angle is a rational multiple of `π`; that
closed-orbit form needs the periodicity of the radial motion and is not a target (see Scope).
The theorem rests on the **apsidal angle of near-circular orbits**: at a circular radius `r₀`
with `3U′(r₀) + r₀U″(r₀) > 0`, the apsidal angle of orbits close to the circle tends to
`π sign ℓ / √(3 + r₀U″(r₀)/U′(r₀))`. When `3U′(r₀) + r₀U″(r₀) < 0` the circular orbit is
**unstable**: the equilibrium `(r₀, 0)` of the radial motion at angular momentum `ℓ` is not
Lyapunov stable.

For the Kepler problem (`m, κ > 0`, motions defined for all time and avoiding the centre) the
roadmap proves **Hamilton's hodograph theorem**: the momentum runs over exactly the points `p` of a
circle of radius `mκ/|L|` with `‖p‖² > 2mH`, the whole circle when the energy `H` is negative. It
also proves **Euler's parabolic time formula**
`6√(κ/m) Δt = (r₁ + r₂ + c)^(3/2) ∓ (r₁ + r₂ − c)^(3/2)`, **Lambert's theorem** (along a family of
Kepler arcs with continuously varying duration, the duration cannot change while the chord, the
sum of the end radii and the energy stay fixed), and
**Bessel's series** `E − M = Σ (2/n) J_n(ne) sin nM` for the solution of Kepler's equation
`E − e sin E = M`, `|e| < 1`. Newton's theorem of revolving orbits (an added inverse-cube force
multiplies the polar angle and keeps the radial motion) completes Layer 1.

The roadmap builds on Tau Ceti's central-force files, on LyapunovStabilityOfODEs (Chetaev's
theorem) and on SpecialFunctionsBessel (Bessel's integral). Layer 1 studies orbits near a
circular one, Layer 2 proves Bertrand's theorem from Layer 1, and Layer 3 treats the Kepler
problem.

## Conventions

- `m` is the mass and `U : ℝ → ℝ` the potential; only its values on `(0, ∞)` matter. `U′`, `U″`
  are `deriv U`, `deriv (deriv U)`. The effective potential is Tau Ceti's
  `TauCeti.effectivePotential m ℓ U r = ℓ ^ 2 / (2 * m * r ^ 2) + U r`.
- The phase space is `V × V` for a finite-dimensional real inner product space `V`; a motion is a
  curve `γ = (q, p)` whose derivative is the Hamiltonian vector field of
  `TauCeti.centralForceHamiltonian m U` for `TauCeti.stdSymplecticForm`. "Avoiding the collision
  set" means `q(t) ≠ 0` at every time considered. The radial motion at angular momentum `ℓ` is the
  one-dimensional system `TauCeti.centralForceHamiltonian m (TauCeti.effectivePotential m ℓ U)` on
  `ℝ × ℝ`, with equilibria `(r₀, 0)` at the critical points `r₀ > 0` of `U_ℓ`.
- A **circular radius** for `ℓ` is an `r₀ > 0` with `U′(r₀) = ℓ²/(mr₀³)`, a critical point of
  `U_ℓ`. There `U_ℓ″(r₀) = (3U′(r₀) + r₀U″(r₀))/r₀`, so the sign of `3U′(r₀) + r₀U″(r₀)` decides
  between a strict minimum and a strict maximum. When `U′(r₀) > 0` this is the sign of the
  classical quantity `3 + r₀U″(r₀)/U′(r₀)`; for `U = c r^α/α` (`α ≠ 0`, `c > 0`) the quantity is
  `α + 2` at every radius.
- The **apsidal angle** is Tau Ceti's `TauCeti.apsidalAngle m U ℓ E r₁ r₂`, the integral of
  `ℓ/(r² √(2m(E − U(r)) − ℓ²/r²))` from `r₁` to `r₂`. It carries the sign of `ℓ`. A pair
  `0 < r₁ < r₂` with `U_ℓ(r₁) = U_ℓ(r₂) = E` and `U_ℓ < E` on `(r₁, r₂)` describes a bounded
  noncircular radial motion of energy `E`; its turning points are simple when `U_ℓ′(rᵢ) ≠ 0`.
- In a plane with orthonormal basis `b`, the angular momentum is
  `L = TauCeti.angularMomentum (b 0) (b 1)`, equal to `q₀p₁ − q₁p₀` with `qᵢ = ⟪q, b i⟫` and
  `pᵢ = ⟪p, b i⟫`, and `Aᵢ = ⟪A, b i⟫` are the components of the Runge–Lenz vector
  `A = TauCeti.rungeLenz m κ`. The quarter turn is `J x = ⟪x, b 0⟫ b 1 − ⟪x, b 1⟫ b 0`.
- A **Kepler motion** is a motion for `U(r) = −κ/r` with `m, κ > 0`, defined at all times and
  avoiding the collision set. Its energy is `H`, and for `H < 0` its semi-major axis is
  `a = κ/(−2H)` and its mean motion `n = √(κ/(m a³))`.
- `J_n(x)` is `Real.besselJ n x`, the real part of Mathlib's `Complex.besselJ`, copied verbatim from
  SpecialFunctionsBessel's Conventions. Lyapunov stability is `IsLyapunovStable`, with its forward
  solutions `forwardSolutions`, copied verbatim from LyapunovStabilityOfODEs 1.1–1.2.
- `x ^ (3 / 2 : ℝ)` is `Real.rpow`; it is applied only to nonnegative numbers (`r₁ + r₂ ≥ c` by the
  triangle inequality).

## Layer 1: orbits near a circular orbit

### 1.1 The apsidal angle of near-circular orbits

Let `m > 0`, let `U` be `C²` on a neighbourhood of `r₀ > 0` (`ContDiffAt ℝ 2 U r₀`), let `r₀` be a
circular radius for `ℓ`, and let `3U′(r₀) + r₀U″(r₀) > 0`. Then for every `ε > 0` there is
`δ > 0` such that for all `E` and `r₀ − δ < r₁ < r₂ < r₀ + δ` with `U_ℓ(r₁) = U_ℓ(r₂) = E`,

```text
|apsidalAngle m U ℓ E r₁ r₂ − π sign ℓ / √(3 + r₀U″(r₀)/U′(r₀))| < ε.
```

`abs_apsidalAngle_sub_lt_of_near_circular`. For `ℓ = 0` both terms are `0`.

**Checks.**
- Kepler, `U = −κ/r`: `3 + rU″/U′ = 3 − 2 = 1`, limit `π sign ℓ`, the value of Tau Ceti's
  `TauCeti.kepler_apsidalAngle` at every energy. Oscillator, `U = ar²`: `3 + 1 = 4`, limit
  `(π/2) sign ℓ`, the value of `TauCeti.isotropicOscillator_apsidalAngle`.
- `U = r⁴`: `3U′ + rU″ = 24r³` and `3 + rU″/U′ = 6`, limit `π/√6` for `ℓ > 0`.
- `m > 0` cannot be replaced by `m = 0`: with `m = 0`, `ℓ = 1`, `r₀ = 1` and `U = (r − 1)²`, the
  hypotheses hold (`ℓ²/(m r₀³) = 1/0 = 0 = U′(1)`, `3U′(1) + U″(1) = 2`), the radicand of the
  apsidal angle is `−1/r²`, so the apsidal angle is `0` for every well, while the claimed limit is
  `π/√(3 + 2/0) = π/√3`.

*Needs:* Tau Ceti `TauCeti.apsidalAngle`, `TauCeti.effectivePotential`,
`TauCeti.hasDerivAt_effectivePotential`; Mathlib `ContDiffAt.contDiffOn`,
`intervalIntegral.integral_comp_mul_deriv'`,
`intervalIntegral.continuous_parametric_intervalIntegral_of_continuous`.

Source: S. A. Chin, arXiv:1411.7057v1, §II, eqs. (15)–(19), where the value `π/Ω` with
`Ω² = (3V′(r₀) + r₀V″(r₀))/V′(r₀)` is obtained from the small oscillations of `u = 1/r`; Bertrand's
own equal-radii limit is the same computation (Santos–Soares–Tort, arXiv:0704.2396v1, eq. (4) and
the lines after it). Route (proved here):

1. If `ℓ = 0` then `U′(r₀) = 0`, `sign ℓ = 0` and the integrand vanishes, so both terms are `0`.
   Let `ℓ ≠ 0`; then `U′(r₀) = ℓ²/(mr₀³) > 0`. Put `f = U_ℓ`, `f₀ = f(r₀)`; by
   `TauCeti.hasDerivAt_effectivePotential`, `f′(r₀) = 0` and
   `K := f″(r₀) = 3ℓ²/(mr₀⁴) + U″(r₀) = (3U′(r₀) + r₀U″(r₀))/r₀ > 0`.
2. `f` is `C²` near `r₀`. Choose `δ₀ < r₀` with `f″ > K/2` on `(r₀ − δ₀, r₀ + δ₀)`. There `f` is
   strictly convex with minimum at `r₀`, so `U_ℓ(r₁) = U_ℓ(r₂) = E` with `r₁ < r₂` in that interval
   forces `r₁ < r₀ < r₂`, `f < E` on `(r₁, r₂)` and `f′(r₁) < 0 < f′(r₂)`.
3. The Morse coordinate `σ(r) = sign(r − r₀) √(f(r) − f₀)` is `C¹` near `r₀` with
   `σ′(r₀) = √(K/2)`: for `r ≠ r₀`, `σ′(r) = f′(r)/(2σ(r))`, and the Taylor expansions
   `f′(r) = K(r − r₀) + o(r − r₀)`, `f(r) − f₀ = K(r − r₀)²/2 + o((r − r₀)²)` give the value at
   `r₀` and continuity there. Let `ρ` be its `C¹` inverse on `(−η, η)`, `ρ′(0) = √(2/K)`.
4. For `E = f₀ + ε²`, `0 < ε < η`: `r₁ = ρ(−ε)`, `r₂ = ρ(ε)`. Substituting `r = ρ(ε sin φ)`,
   `φ ∈ [−π/2, π/2]`, gives `2m(E − U(r)) − ℓ²/r² = 2mε² cos² φ` and `dr = ε cos φ ρ′(ε sin φ) dφ`,
   so `apsidalAngle m U ℓ E r₁ r₂ = ∫ ℓ ρ′(ε sin φ) / (√(2m) ρ(ε sin φ)²) dφ` over
   `[−π/2, π/2]`. The integrand is continuous in `(ε, φ)` on `[0, η) × [−π/2, π/2]`, so the
   integral is continuous at `ε = 0`, with value `π ℓ √(2/K) / (√(2m) r₀²) = π ℓ / (r₀² √(mK))`.
5. `m r₀⁴ K = m r₀³ (3U′(r₀) + r₀U″(r₀)) = ℓ² (3 + r₀U″(r₀)/U′(r₀))` by `mr₀³ = ℓ²/U′(r₀)`, so the
   value is `π sign ℓ / √(3 + r₀U″(r₀)/U′(r₀))`.
6. Given `ε′`, step 4 gives `η′` such that `E − f₀ < η′²` implies the bound; by continuity of `f`
   at `r₀` choose `δ ≤ δ₀` with `f − f₀ < η′²` on `(r₀ − δ, r₀ + δ)`.

### 1.2 Instability of circular orbits at a maximum of the effective potential

Let `m > 0`, let `U` be `C²` near `r₀ > 0`, let `U′(r₀) = ℓ²/(mr₀³)` and
`3U′(r₀) + r₀U″(r₀) < 0`. Then the equilibrium `(r₀, 0)` of the radial motion at angular momentum
`ℓ` is not Lyapunov stable (`IsLyapunovStable` of LyapunovStabilityOfODEs 1.2, for the Hamiltonian
vector field of `centralForceHamiltonian m (effectivePotential m ℓ U)` on `ℝ × ℝ`).
`not_isLyapunovStable_of_circular`.

The minimum case, `3U′(r₀) + r₀U″(r₀) > 0`, is a target of SymplecticGeometry IntegrableSystems
§4.2 (a nondegenerate minimum of `U_ℓ` gives a Lyapunov-stable elliptic equilibrium), which also
plans the hyperbolic linearization at a maximum; 1.2 is the nonlinear instability.

**Checks.**
- `U = −1/r³`: `3U′ + rU″ = 9/r⁴ − 12/r⁴ = −3/r⁴ < 0`, so every circular orbit is unstable.
- `m > 0` is needed: for `m < 0` both `p²/(2m)` and `U_ℓ(r)` have a strict local maximum at
  `(r₀, 0)`, so the conserved energy has a strict local maximum there and the equilibrium is stable.

*Needs:* LyapunovStabilityOfODEs 4.1 (`not_isLyapunovStable_of_chetaev`); Tau Ceti
`TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian_effectivePotential`,
`TauCeti.hasDerivAt_effectivePotential`; Mathlib `ContDiffBump`, `ContDiffBump.contDiff`,
`ContDiffBump.one_of_mem_closedBall`, `ContDiffBump.support_eq`,
`Convex.lipschitzOnWith_of_nnnorm_fderiv_le`, `ODE_solution_unique_of_mem_Icc_right`.

(Proved here.) Write `x₀ = (r₀, 0)` and `X` for the vector field.

1. By the Tau Ceti formula, `X(r, p) = (p/m, ℓ²/(mr³) − U′(r)) = (p/m, −U_ℓ′(r))` for `r > 0`, and
   `K := U_ℓ″(r₀) = (3U′(r₀) + r₀U″(r₀))/r₀ < 0`. Choose `ρ > 0` with `2ρ < r₀` such that `U` is
   `C²` on `(r₀ − 2ρ, r₀ + 2ρ)`; then `X` is `C¹` on the ball of radius `2ρ` about `x₀` (sup
   distance on `ℝ × ℝ`).
2. Localization. Let `χ` be a bump function about `x₀`, equal to `1` on the closed ball of radius
   `ρ` and supported in the ball of radius `2ρ`, and `g = χ • X`. Then `g` is `C¹` on `ℝ × ℝ` and
   `g = X` on the ball of radius `ρ`.
3. If `X` were Lyapunov stable at `x₀`, so would be `g`: given `ε`, we may take `ε ≤ ρ`; let `δ`
   serve `X`. From `x` within `δ` there is a forward solution `γ` of `X`, and it stays in the
   `ε`-ball, where `g = X`, so it is a forward solution of `g`. Any forward solution `η` of `g`
   from `x` agrees with `γ` on every `[0, T]` by `ODE_solution_unique_of_mem_Icc_right`, since `g`
   is Lipschitz on every closed ball (it is `C¹`, so its derivative is bounded on the ball, and
   `Convex.lipschitzOnWith_of_nnnorm_fderiv_le` applies), in particular on one containing
   `γ([0, T]) ∪ η([0, T])`. So `η` stays in the `ε`-ball.
4. Chetaev function `W(r, p) = p (r − r₀)`. Its Lie derivative along `g = X` on the `ρ`-ball is
   `p²/m − (r − r₀) U_ℓ′(r)`. As `U_ℓ′(r) = K(r − r₀) + o(r − r₀)`, there is `ρ′ ≤ ρ` with
   `−(r − r₀) U_ℓ′(r) ≥ |K| (r − r₀)²/2` for `|r − r₀| < ρ′`, so the Lie derivative is positive at
   every point of the `ρ′`-ball other than `x₀`, in particular where `W > 0`. The points
   `(r₀ + t, t)`, `t > 0`, have `W = t² > 0` and tend to `x₀`. LyapunovStabilityOfODEs 4.1 gives
   that `g` is not Lyapunov stable at `x₀`, and step 3 gives the claim. (Alternatively,
   LyapunovStabilityOfODEs 5.3 applies to `g` transported to `Fin 2 → ℝ`: its linearization at
   `x₀` has the eigenvalues `±√(−K/m)`.)

### 1.3 Newton's theorem of revolving orbits

Let `m ≠ 0`, let `u, w ∈ V` be orthonormal, `s ⊆ ℝ` open and preconnected, and `γ = (q, p)` a
motion in the potential `U` on `s`, avoiding the collision set, with `U` differentiable at
`‖q(t)‖` for `t ∈ s`. Let `θ` be continuous on `s` with `q = ‖q‖ (cos θ u + sin θ w)` on `s`,
and let `ℓ` be the angular momentum `TauCeti.angularMomentum u w (γ t₀)` at some `t₀ ∈ s`. Write
`e_r(φ) = cos φ u + sin φ w`, `e_θ(φ) = −sin φ u + cos φ w`. For every real `k`, the curve

```text
t ↦ ( ‖q(t)‖ e_r(kθ(t)),  p_r(t) e_r(kθ(t)) + (kℓ/‖q(t)‖) e_θ(kθ(t)) ),
```

with `p_r = TauCeti.radialMomentum γ`, is a motion on `s` in the potential
`U(r) + (1 − k²) ℓ²/(2mr²)`. `hasDerivAt_revolvingOrbit`.

The new motion has the same radius and radial momentum at every time, angle `kθ` and angular
momentum `kℓ`.

**Checks.**
- Kepler plus an inverse-square potential, `U = −κ/r + c/r²` with `m, c > 0`, at angular momentum
  `ℓ̃`: with `k = ℓ̃/√(ℓ̃² + 2mc)` and `ℓ = ℓ̃/k`, `(1 − k²) ℓ²/(2m) = c`, so its orbits are
  Kepler orbits with the angle multiplied by `k`, and its apsidal angle is `kπ`, irrational in
  general.
- `k = 0` gives the rectilinear motion of the potential `U_ℓ` on a ray.
- `m ≠ 0` is the hypothesis of the route: for `m = 0` the kinetic term `‖p‖²/(2m)` is `0` by
  Lean's division convention, the Hamiltonian is `U(‖q‖)`, `q` is constant, and the statement
  reduces to a degenerate identity that the route does not cover.

*Needs:* Tau Ceti `TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian`,
`TauCeti.stdSymplecticForm_poissonBracket_centralForceHamiltonian_angularMomentum`,
`TauCeti.hasDerivAt_radialProjection_comp`, `TauCeti.SymplecticForm.poissonBracket_eq_fderiv`;
Mathlib `IsOpen.is_const_of_deriv_eq_zero`.

Source: N. Samboy and J. Gallant, arXiv:2401.10944v1, §II.C, eqs. (15)–(16) (Principia, Book I,
Propositions 43–44). Route (proved here):

1. The angular momentum `L(t) = TauCeti.angularMomentum u w (γ t)` has derivative the Poisson
   bracket of `L` and `H` (`TauCeti.SymplecticForm.poissonBracket_eq_fderiv`), which vanishes by
   `TauCeti.stdSymplecticForm_poissonBracket_centralForceHamiltonian_angularMomentum`; so `L = ℓ`
   on `s` (`IsOpen.is_const_of_deriv_eq_zero`, as in the proof of
   `TauCeti.sq_sub_inner_sq_eq_of_hasDerivAt`).
2. With `r = ‖q‖`:
   `q′ = p/m` (`TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian`)
   lies in the plane of `u, w`, since `q` does; hence `p = p_r e_r(θ) + (ℓ/r) e_θ(θ)`
   (its `e_r`-component is `⟪q, p⟫/r` and `r ⟪p, e_θ⟫ = L`). The unit vector `q/r = e_r(θ)` is
   differentiable; near each `t₁ ∈ s` the continuous `θ` equals `θ(t₁)` plus a smooth branch of the
   argument of `q/r` in the frame rotated by `θ(t₁)`, so `θ` is differentiable with
   `θ′ = ⟪(q/r)′, e_θ(θ)⟫ = ⟪p, e_θ(θ)⟫/(mr) = ℓ/(mr²)`.
3. `‖q‖²‖p‖² − ⟪q, p⟫² = ℓ²`, so `TauCeti.hasDerivAt_radialProjection_comp` gives `r′ = p_r/m`
   and `p_r′ = ℓ²/(mr³) − U′(r)`.
4. Differentiate the new curve `(q̃, p̃)`: `q̃′ = r′ e_r + r kθ′ e_θ = p̃/m`, and
   `p̃′ = (p_r′ − k²ℓ²/(mr³)) e_r + (p_r kℓ/(mr²) − kℓ r′/r²) e_θ = −Ũ′(r) e_r` with
   `Ũ(r) = U(r) + (1 − k²)ℓ²/(2mr²)`, all vectors at the angle `kθ`. By the Tau Ceti formula for
   `Ũ` at `q̃` (`‖q̃‖ = r ≠ 0`), this is the Hamiltonian vector field of `Ũ`.

### Examples

- The Kepler potential at angular momentum `ℓ = 1` with `m = κ = 1` has circular radius `r₀ = 1`;
  1.1 gives the limit `π`, the apsidal angle of every Kepler ellipse.
- `U = r⁷` has `3 + rU″/U′ = 9`, so near-circular orbits have apsidal angle close to `π/3`, a
  rational multiple of `π`; by step 4 of the route of 2.1, orbits of large energy have apsidal
  angle close to `π/2`.

### Dependencies

Tau Ceti's central-force files (`TauCeti.Geometry.Symplectic.Hamiltonian.CentralForce`, `.Radial`,
`.RadialAction`); LyapunovStabilityOfODEs 1.1, 1.2 and 4.1; Mathlib's bump functions, ODE
uniqueness, interval integrals and calculus.

## Layer 2: Bertrand's theorem

### 2.1 Bertrand's theorem

Let `m > 0` and let `U` be `C²` on `(0, ∞)` with `U′(r) > 0` and `3U′(r) + rU″(r) > 0` for all
`r > 0`. Suppose that for all `ℓ`, `E` and `0 < r₁ < r₂` with `U_ℓ(r₁) = U_ℓ(r₂) = E` and
`U_ℓ < E` on `(r₁, r₂)`, the apsidal angle `apsidalAngle m U ℓ E r₁ r₂` is a rational multiple of
`π`. Then either `U(r) = ar² + c` on `(0, ∞)` for some `a > 0` and `c`, or `U(r) = −k/r + c` for
some `k > 0` and `c`. `bertrand`.

The converse is Tau Ceti's: the apsidal angles of the two potentials are `π sign ℓ` and
`(π/2) sign ℓ` at every energy (`TauCeti.kepler_apsidalAngle`,
`TauCeti.isotropicOscillator_apsidalAngle`). The hypotheses on `U` say that every `r > 0` is the
radius of a circular orbit of an attractive force at a strict minimum of the effective potential;
these are the hypotheses of the sources (Bertrand's laws of attraction; Chin's `c > 0` at every
radius), and the first two Checks show that neither can be dropped. Classically the apsidal-angle
hypothesis expresses that every bounded noncircular orbit closes; that reading uses the
periodicity of the radial motion and the identification of the swept polar angle with
`TauCeti.apsidalAngle`, which are targets of SymplecticGeometry IntegrableSystems §4.2 without a
Lean statement, and it is not a target here.

**Checks.**
- The hypothesis `3U′ + rU″ > 0` cannot be dropped: `U = −1/r³` has `U′ = 3/r⁴ > 0` and
  `3U′ + rU″ = −3/r⁴`; its effective potential has derivative `(3m − ℓ²r)/(mr⁴)`, positive and then
  negative, so `U_ℓ` has no well, the rationality hypothesis holds vacuously, and `U` is neither
  form.
- The hypothesis `U′ > 0` cannot be dropped: `U = 1/(3r³)` has `U′ = −1/r⁴` and
  `3U′ + rU″ = 1/r⁴ > 0`; `U_ℓ` is strictly decreasing, so again there is no well.
- Power laws `U = r^α` with `α > 0`, `α ≠ 2`, fail the hypothesis: by 1.1 the near-circular
  apsidal angle is `π/√(α + 2)`, and step 4 of the route shows that the apsidal angle tends to
  `π/2` at large energy, so the continuous apsidal angle takes irrational values in between. For
  `α = 7` the near-circular value `π/3` is rational, so the large-energy end is what excludes it.

*Needs:* 1.1; Tau Ceti `TauCeti.apsidalAngle`, `TauCeti.effectivePotential`,
`TauCeti.hasDerivAt_effectivePotential`; Mathlib `IsPreconnected.image`, `Cardinal.mk_Icc_real`,
`HasStrictDerivAt.to_localInverse`,
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

Sources: J. Bertrand's theorem in the translation of Santos–Soares–Tort, arXiv:0704.2396v1 (the
statement for laws of attraction and the reduction to a constant apsidal angle, eqs. (3), (4) and
(6));
S. A. Chin, arXiv:1411.7057v1, §§II–III (the three steps below, with `c = 3 + rV″/V′ > 0` assumed
in eq. (20)). Route (proved here; steps 4 and 5 make Chin's limits precise):

1. Wells. Let `g(r) = r³U′(r) > 0`; `g′ = r²(3U′ + rU″) > 0`, so `g` is strictly increasing, and
   `U_ℓ′(r) = (g(r) − ℓ²/m)/r³`. For `ℓ = 0`, `U_ℓ = U` is strictly increasing and has no well. For
   `ℓ ≠ 0`, `U_ℓ` has at most one critical point `r₀(ℓ)`, where it decreases before and increases
   after; every `r₀ > 0` is `r₀(ℓ)` for `ℓ = √(m g(r₀))`. So the data of the hypothesis are exactly
   `ℓ ≠ 0` with a critical point, `E` in the open interval `(U_ℓ(r₀(ℓ)), E*(ℓ))` with `E*(ℓ)` the
   smaller of the limits of `U_ℓ` at `0` and at `∞`, and `r₁ < r₀(ℓ) < r₂` the two solutions of
   `U_ℓ = E`, both simple. By symmetry in `ℓ ↦ −ℓ` it suffices to take `ℓ > 0`.
2. Constancy. For fixed `ℓ > 0` the turning radii are continuous strictly monotone functions of `E`
   (inverses of `U_ℓ` on each side of `r₀(ℓ)`), and the apsidal angle is continuous in `E`: after
   `r = (r₁ + r₂)/2 + ((r₂ − r₁)/2) sin φ` it is an integral over `[−π/2, π/2]` whose integrand is
   continuous in `(E, φ)`, since at simple turning points `cos φ/√(E − U_ℓ(r))` extends
   continuously to `φ = ±π/2`. A continuous function with values in the countable set `πℚ` on an
   interval is constant (its image is an interval, and an interval with two points contains an
   uncountable `Icc`). By 1.1 its value is the near-circular limit `π/√c(r₀(ℓ))`, where
   `c(r) = 3 + rU″(r)/U′(r) > 0`. Hence `c(r₀)` lies in the countable set `{1/q² : q ∈ ℚ}` for
   every `r₀ > 0`; `c` is continuous, so `c ≡ β²` with `β > 0` and `π/β ∈ πℚ`, so `β ∈ ℚ`; and
   every apsidal angle with `ℓ > 0` equals `π/β`.
3. Power law. `(log U′)′ = U″/U′ = (β² − 3)/r`, so `U′(r) = k r^(β² − 3)` with `k = U′(1) > 0`,
   and with `α = β² − 2 > −2`: `U = k r^α/α + C` if `α ≠ 0`, `U = k log r + C` if `α = 0`. The
   case `α = 0` has `β = √2 ∉ ℚ` and is excluded.
4. `α > 0`. Then `U_ℓ → ∞` at `0` and at `∞`, so all `E > U_ℓ(r₀)` are allowed. In `u = 1/r`
   the apsidal angle is `∫ du / √((2m/ℓ²)(E − U(1/u)) − u²)` from `u₂ = 1/r₂` to `u₁ = 1/r₁`.
   Put `u = u₁x`; the turning-point equation at `u₁` turns the radicand into `u₁² R_E(x)` with
   `R_E(x) = 1 − x² − λ_E(x^(−α) − 1)` and `λ_E = (2mk/(αℓ²)) u₁^(−2−α)`, and the apsidal angle into
   `∫ dx/√(R_E(x))` from `x₂ = u₂/u₁` to `1`. As `E → ∞`, `u₁ → ∞` and `λ_E → 0`. `R_E` is concave
   (a sum of concave functions) with zeros at `x₂` and `1`, so for `0 < δ < 1` and `x₂ < δ`,
   `R_E(x) ≥ R_E(δ)(x − x₂)/(δ − x₂)` on `[x₂, δ]` and `R_E(x) ≥ R_E(δ)(1 − x)/(1 − δ)` on
   `[δ, 1]`, with `R_E(δ) → 1 − δ²`. Hence the part of the integral over `[x₂, δ]` is at most
   `2δ/√(R_E(δ))`, and the part over `[δ, 1]` tends to `∫_δ^1 dx/√(1 − x²)` by dominated
   convergence (dominated by a multiple of `(1 − x)^(−1/2)`). Letting `δ → 0`, the apsidal angle
   tends to `∫₀¹ dx/√(1 − x²) = π/2`. With step 2, `π/β = π/2`: `β = 2`, `α = 2` and
   `U = (k/2) r² + C`.
5. `−2 < α < 0`, `s = −α`. Then `U = −(k/s) r^(−s) + C`, `U_ℓ → ∞` at `0` and `U_ℓ → C` at `∞`,
   so `E*(ℓ) = C`, and in `u = 1/r` the radicand is `ε_E + K u^s − u²` with
   `ε_E = (2m/ℓ²)(E − C) < 0` and `K = 2mk/(sℓ²)`. The substitution `v = u^((2−s)/2)` turns the
   apsidal angle into `(2/(2 − s)) ∫ dv/√(Q_E(v))` between the zeros of
   `Q_E(v) = K − v² + ε_E v^(−2s/(2−s))`, which is concave. As `E ↑ C`, `ε_E → 0`, the zeros tend
   to `0` and `√K`, and the concavity argument of step 4 gives the limit
   `(2/(2 − s)) ∫₀^√K dv/√(K − v²) = π/(2 − s)`. With step 2, `π/β = π/β²` since `β² = 2 − s`:
   `β = 1`, `s = 1` and `U = −k/r + C`.

### Examples

- `U = log r` (`α = 0`): the near-circular limit of 1.1 is `π/√2`, an irrational multiple of `π`.
- `U = −2r^(−1/2)` (`α = −1/2`): the near-circular value is `π/√(3/2)` and the limit of step 5 is
  `π/(3/2)`; they differ, so the apsidal angle is not constant.

### Dependencies

1.1; Tau Ceti's radial quadratures; Mathlib's interval integrals, convergence theorems and the
cardinality of real intervals.

## Layer 3: the Kepler problem

### 3.1 Hamilton's hodograph

Let `m, κ > 0`, let `b` be an orthonormal basis of a plane `V`, and let `γ = (q, p)` be a Kepler
motion in `V`, with `L`, `A` and `H` its angular momentum, Runge–Lenz vector and energy at time
`0`. These hypotheses force `L ≠ 0` (route, step 2), and the set of momenta `{p(t) : t ∈ ℝ}`
equals

```text
{ p : ‖p − L⁻¹ (A₀ b₁ − A₁ b₀)‖ = mκ/|L|  and  ‖p‖² > 2mH }.
```

`range_snd_eq_hodograph`. For `H < 0` the second condition always holds and the momentum runs over
the whole circle; for `H ≥ 0` it runs over the open arc outside the circle `‖p‖² = 2mH`.

**Checks.**
- `m = κ = L = 1`, pericentre `q = (3/4, 0)`, `p = (0, 4/3)`: `A = (1/3, 0)`, `H = −4/9`, centre
  `(0, 1/3)`, and `‖p − (0, 1/3)‖ = 1`; at the apocentre `q = (−3/2, 0)`, `p = (0, −2/3)`, again at
  distance `1`.
- `m = κ = L = 1`, `q = (1/3, 0)`, `p = (0, 3)`: `A = (2, 0)`, `H = 3/2`, centre `(0, 2)`. The
  circle point `(sin φ, 2 + cos φ)` has `‖p‖² = 5 + 4 cos φ`, above `2mH = 3` exactly when
  `cos φ > −1/2`: an arc of `240°`, whose ends correspond to the asymptotic directions, where
  `1 + 2 cos φ = 0`.
- `hq` is needed: the constant curve `(0, p₀)` has derivative `0`, which is the Hamiltonian vector
  field at `(0, p₀)` because the Hamiltonian is not differentiable there, so it satisfies `hγ`; its
  `L` is `0`, the set on the right is empty and the range is `{p₀}`.

*Needs:* Tau Ceti `TauCeti.inner_rungeLenz_orthonormalBasis_zero`,
`TauCeti.inner_rungeLenz_orthonormalBasis_one`, `TauCeti.norm_rungeLenz_sq_of_orthonormalBasis`,
`TauCeti.stdSymplecticForm_poissonBracket_inner_rungeLenz`,
`TauCeti.stdSymplecticForm_poissonBracket_centralForceHamiltonian_angularMomentum`,
`TauCeti.norm_fst_mul_add_norm_rungeLenz_mul_cos_angle`,
`TauCeti.norm_fst_le_div_neg_centralForceHamiltonian`,
`TauCeti.hasDerivAt_radialProjection_comp`; Mathlib `IsOpen.is_const_of_deriv_eq_zero`,
`intervalIntegral.integral_hasDerivAt_right`.

Source: J. F. Cariñena, M. F. Rañada and M. Santander, arXiv:1605.01204v1, Theorem 3 and the
paragraph after it (with `m = 1`: centre `∗A/L`, radius `k/L`, and for `E > 0` the arc
`p² > 2E`). Route (proved here):

1. `L`, `A` and `H` are constant along `γ` (Poisson brackets with `H` vanish, then
   `IsOpen.is_const_of_deriv_eq_zero` on `ℝ`).
2. `L ≠ 0`. Otherwise `‖q‖²‖p‖² = ⟪q, p⟫²` for all `t` and the radial motion of
   `TauCeti.hasDerivAt_radialProjection_comp` with `ℓ = 0` has `r″ = −κ/(mr²) < 0`; a positive
   concave function on all of `ℝ` is constant, contradicting `r″ < 0`.
3. Inclusion. By the two component formulas, with `c = L⁻¹(A₀ b₁ − A₁ b₀)`,
   `p − c = (mκ/L) J(q/‖q‖)`, so `‖p − c‖ = mκ/|L|`; and `‖p‖² = 2m(H + κ/‖q‖) > 2mH`.
4. The identity `‖c + (mκ/L) J v‖² = 2mH + 2mκ(mκ + ⟪A, v⟫)/L²` for unit `v` (expand, and use
   `‖A‖² = (mκ)² + 2mHL²`) shows that a point `c + (mκ/L) J v` of the circle lies in the set
   exactly when `mκ + ⟪A, v⟫ > 0`. It remains to find `t` with `q(t)/‖q(t)‖ = v`.
5. Put `θ(t) = θ₀ + ∫₀ᵗ L/(m‖q‖²)` with `q(0)/‖q(0)‖ = cos θ₀ b₀ + sin θ₀ b₁`. By
   `TauCeti.hasDerivAt_radialProjection_comp`, `(q/‖q‖)′ = (L/(m‖q‖²)) J(q/‖q‖)`, and
   `e(θ) = cos θ b₀ + sin θ b₁` satisfies the same equation, so `‖q/‖q‖ − e(θ)‖²` has derivative
   `0` (`J` is skew) and `q/‖q‖ = e(θ)`; `θ` is strictly monotone. The orbit equation gives
   `‖q‖ (mκ + ⟪A, q/‖q‖⟫) = L² > 0`.
   For `H < 0`, `‖q‖ ≤ κ/(−H)` (`TauCeti.norm_fst_le_div_neg_centralForceHamiltonian`), so
   `|θ′| ≥ |L|H²/(mκ²)` and `θ` takes all real values. For `H ≥ 0`, Hamilton's equations give
   `(‖q‖²)″ = 4H/m + 2κ/(m‖q‖) > 0`, so `‖q‖²` is convex; a convex function that does not tend to
   `∞` at `+∞` (or `−∞`) is bounded on a half-line, and a bound `‖q‖ ≤ R` there would make
   `(‖q‖²)″ ≥ 2κ/(mR)`, so `‖q‖² → ∞` as `t → ±∞`. Then `mκ + ⟪A, q/‖q‖⟫ = L²/‖q‖ → 0`, so `q/‖q‖`
   tends to the two endpoints of the open arc `{v : mκ + ⟪A, v⟫ > 0}` (here `‖A‖ ≥ mκ`), and by
   monotonicity and the intermediate value theorem it takes every value in that arc.

### 3.2 Euler's parabolic time formula

Let `m, κ > 0` and let `γ` be a Kepler motion of energy `0`. For `t₁ ≤ t₂` put `r₁ = ‖q(t₁)‖`,
`r₂ = ‖q(t₂)‖` and `c = ‖q(t₂) − q(t₁)‖`. If the origin is not in the convex hull of the arc
`q([t₁, t₂])`, then

```text
6 √(κ/m) (t₂ − t₁) = (r₁ + r₂ + c)^(3/2) − (r₁ + r₂ − c)^(3/2),
```

and if it is, the same holds with `+` in place of the middle `−`. `euler_parabolic`.

**Checks.**
- `m = κ = 1`, semi-latus rectum `2`, from the vertex `(1, 0)` to `(0, 2)` (true anomaly `0` to
  `π/2`): Barker's formula gives `t₂ − t₁ = √2 (1 + 1/3) = 4√2/3`; `r₁ + r₂ = 3`, `c = √5`, and
  `(3 + √5)^(3/2) − (3 − √5)^(3/2) = ((√5 + 1)³ − (√5 − 1)³)/(2√2) = 8√2 = 6 · 4√2/3`. The origin
  satisfies `2x + y < 2`, the arc `2x + y ≥ 2`, so the origin is outside the hull.
- `t₂ < t₁` is excluded: the hull of `q(∅)` is empty, the right side is nonnegative and the left
  side negative.

*Needs:* 3.1 step 2 (the same concavity argument), Tau Ceti
`TauCeti.norm_fst_mul_add_norm_rungeLenz_mul_cos_angle`, `TauCeti.norm_rungeLenz_sq`,
`TauCeti.stdSymplecticForm_poissonBracket_inner_rungeLenz`,
`TauCeti.stdSymplecticForm_poissonBracket_centralForceHamiltonian_angularMomentum`; Mathlib
`intervalIntegral.integral_comp_mul_deriv'`, `convexHull_min`.

Source: A. Albouy, arXiv:1711.03049v3, §9, the entry for 1743 (formula (23), Euler's choice of
sign corresponding to a direct arc, and the sign rule credited to Laplace, 1798); the direct and
indirect arcs are Definition 5. Route (proved here):

1. `L ≠ 0` by the argument of 3.1 step 2, `H = 0` gives `‖A‖ = mκ`, and the motion lies in the
   plane of `q(0)` and `p(0)`. With `P = L²/(mκ)`, the orbit equation reads `r (1 + cos φ) = P`,
   `φ` the angle from `A`. Let `D = tan(φ/2)`; then `r = (P/2)(1 + D²)`, and with `â = A/‖A‖`,
   `ĵ` the unit vector orthogonal to `â` in the plane with `⟪q, ĵ⟫` increasing along the motion,
   `q = (P/2)(1 − D²) â + P D ĵ`. From `φ′ = |L|/(mr²)`: `D` increases and
   `t₂ − t₁ = (|L|³/(2mκ²)) [(D₂ + D₂³/3) − (D₁ + D₁³/3)]` (Barker), with
   `|L|³/(mκ²) = P^(3/2) √(m/κ)`.
2. With `u = D₂ − D₁ ≥ 0` and `v = (D₁ + D₂)/2`: `r₁ + r₂ = P(1 + v² + u²/4)`,
   `c = P u √(1 + v²)`, so `r₁ + r₂ ± c = P(a ± b)²` with `a = √(1 + v²)`, `b = u/2`, and
   `3[(D₂ + D₂³/3) − (D₁ + D₁³/3)] = (a + b)³ − (a − b)³`.
3. The arc is a piece of the boundary of the convex set `{x : ‖x‖ ≤ P − ⟪x, â⟫}`, so its convex
   hull is the part of that set on the arc's side of the chord line. Its signed position gives
   `side(0) · side(arc midpoint) = P⁴u⁴(u² − 4v² − 4)/64`, so the origin is in the hull exactly when
   `b ≥ a` (for `b = a`, `r₁ + r₂ = c` and the origin is on the chord). Hence
   `(r₁ + r₂ − c)^(3/2) = P^(3/2)(a − b)³` when the origin is outside and `P^(3/2)(b − a)³` when it
   is inside, and steps 1–2 give the two formulas.

### 3.3 Lambert's theorem

Let `m, κ > 0`, let `I ⊆ ℝ` be preconnected, and for `s ∈ I` let `γ_s` be a Kepler motion and
`τ_s ∈ ℝ`, with `τ` continuous on `I`. If the chord `‖q_s(τ_s) − q_s(0)‖`, the sum of radii
`‖q_s(0)‖ + ‖q_s(τ_s)‖` and the energy of `γ_s` do not depend on `s ∈ I`, then neither does
`τ_s`. `lambert`.

Albouy's Theorem 1 deforms the arc continuously; only the continuity of the duration is assumed
here, since the durations compatible with fixed chord, sum of radii and energy form a countable
set (route, step 1).

**Checks.**
- `m = κ = 1`, `a = 1`: on the ellipse of eccentricity `e` with eccentric anomalies
  `π/2 ∓ x`, `r₁ + r₂ = 2`, the chord is `2 sin x` and the elapsed time is `2x`, the same for every
  `e ∈ [0, 1)`, which is the circular arc of angle `2x`.
- `hq` is needed: the constant curves `(0, p₀)` satisfy `hγ` (see 3.1), have chord `0`, sum of
  radii `0` and a common energy, and `τ` is arbitrary.

*Needs:* 3.2; 3.1 steps 1–2; Tau Ceti `TauCeti.norm_rungeLenz_sq`,
`TauCeti.stdSymplecticForm_poissonBracket_inner_rungeLenz`,
`TauCeti.hasDerivAt_radialProjection_comp`; Mathlib `IsPreconnected.image`,
`Cardinal.mk_Icc_real`.

Sources: A. Albouy, arXiv:1711.03049v3, Theorem 1 (continuous change of arcs keeping the chord, the
sum of radii and the energy) and Remark 2; the eccentric-anomaly form below is Lagrange's proof
(§9, the entry for 1780, proof P4). Route (proved here):

1. The values `τ_s` lie in a countable set `S` depending on `m, κ`, the chord `c`, the sum `ρ` and
   the energy `h`. Then `τ(I)` is a preconnected countable subset of `ℝ`, hence a point
   (`IsPreconnected.image`; an interval with two points contains an `Icc` of cardinality
   continuum, `Cardinal.mk_Icc_real`).
2. `h = 0`: by 3.2, applied to `[0, τ_s]` or, when `τ_s < 0`, to `[τ_s, 0]`, `S` has at most
   four elements.
3. `h < 0`, `a = κ/(−2h)`, `n = √(κ/(ma³))`. Along a Kepler motion of energy `h` put `r = ‖q‖`,
   `σ = ⟪q, p⟫`, `C = √(mκa)`; Hamilton's equations and `H = h` give, for
   `z = (a − r) + i aσ/C`, `z′ = i (C/(mar)) z`, so `z = ae e^(iψ)` with `ψ′ = C/(mar) > 0`, `e`
   the eccentricity `‖A‖/(mκ) < 1`, `r = a(1 − e cos ψ)` and `ψ − e sin ψ = nt + const`. The
   vectors `(a/r) cos ψ q − sin ψ p/(mn)` and `(a/r) sin ψ q + (cos ψ − e) p/(mn)` are constant
   (differentiate) and give `q = a(cos ψ − e) P̂ + a√(1 − e²) sin ψ Q̂` with `P̂, Q̂` orthonormal.
   If `e = 0`, then `z = 0`, the motion is uniform circular of radius `a` and angular speed `n`, and
   the same formulas hold with `ψ` its polar angle.
   For `ψ₁ = ψ(0)`, `ψ₂ = ψ(τ)`, `g = (ψ₂ − ψ₁)/2` and `η ∈ [0, π]` with
   `cos η = e cos((ψ₁ + ψ₂)/2)`: `ρ = 2a(1 − cos η cos g)`, `c² = 4a² sin² g sin² η`,
   `nτ = 2g − 2 sin g cos η`. With `ε = ±1` the sign of `sin g` (either if `0`),
   `α = η + εg`, `β = η − εg`: `ρ + c = 2a(1 − cos α)`, `ρ − c = 2a(1 − cos β)` and
   `nτ = ε[(α − sin α) − (β − sin β)]`. So `S` is the set of `±[(α − sin α) − (β − sin β)]/n`
   over the countably many `α, β` with those cosines.
4. `h > 0`, `a = κ/(2h)`, `C = √(mκa)`, `n = √(κ/(ma³))`: now `(a + r)′ = σ/(mr)` and
   `(aσ/C)′ = κ(a + r)/(Cr)`, so `(a + r)² − (aσ/C)²` is a constant `(ae)²` with `e > 1`, and
   `a + r = ae cosh F`, `aσ/C = ae sinh F` with `F′ = C/(mar)`. Then `r = a(e cosh F − 1)`,
   `e sinh F − F = nt + const`, `q = a(e − cosh F) P̂ + a√(e² − 1) sinh F Q̂`;
   with `G = (F₂ − F₁)/2`, `cosh η = e cosh((F₁ + F₂)/2)`, `ρ = 2a(cosh η cosh G − 1)`,
   `c² = 4a² sinh² G sinh² η`, `nτ = 2 cosh η sinh G − 2G`; with `ε` the sign of `G`,
   `α = η + εG` and `β = η − εG`, `ρ + c = 2a(cosh α − 1)`, `ρ − c = 2a(cosh β − 1)` and
   `nτ = ε[(sinh α − α) − (sinh β − β)]`, a countable set again.

### 3.4 Bessel's series for the eccentric anomaly

For `|e| < 1` and real `M`, `E` with `E − e sin E = M`:

```text
E − M = Σ_{n ≥ 1} (2/n) J_n(ne) sin(nM),
```

as a `HasSum` over `n ≥ 1`. `hasSum_besselJ_eccentricAnomaly`.

**Checks.**
- Expanding both sides in powers of `e`: `E − M = e sin M + (e²/2) sin 2M + e³(3/8 sin 3M − 1/8
  sin M) + O(e⁴)`, and `2J₁(e) = e − e³/8 + …`, `J₂(2e) = e²/2 + …`, `(2/3)J₃(3e) = (3/8)e³ + …`
  give the same coefficients through `e³`.
- At `M = π`, `E = π` for every `e` and every term vanishes.

*Needs:* SpecialFunctionsBessel 5.1 (`Complex.besselJ_int_eq_integral`, Bessel's integral
`J_n(z) = π⁻¹ ∫₀^π cos(z sin θ − nθ) dθ`); Mathlib `StrictMono.orderIsoOfSurjective`,
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`, `intervalIntegral.integral_comp_mul_deriv'`,
`fourierCoeffOn_of_hasDerivAt`, `tsum_sq_fourierCoeff`, `hasSum_fourier_series_of_summable`.

Source: R. Borghi, arXiv:2312.01437v2, §II, eqs. (1)–(3) (stated there for `0 ≤ e < 1`; the
route uses no sign of `e`). Route (proved here):

1. `x ↦ x − e sin x` has derivative `1 − e cos x > 0`, is a strictly increasing bijection of `ℝ`
   commuting with `x ↦ x + 2π`; its inverse `ε` is `C¹` with `ε′ = 1/(1 − e cos ε)`, and
   `f(M) = ε(M) − M` is `2π`-periodic, odd and `C¹`, with `f(M) = E − M` at the given `M`.
2. For `n ≥ 1`, `b_n = (2/π) ∫₀^π f(M) sin nM dM`. Integrating by parts (`f(0) = f(π) = 0`) gives
   `(2/(nπ)) ∫₀^π cos(nM) (ε′(M) − 1) dM`; the `−1` term vanishes, and the substitution
   `M = x − e sin x` gives `(2/(nπ)) ∫₀^π cos(n(x − e sin x)) dx = (2/n) J_n(ne)` by Bessel's
   integral at `z = ne` (real, so `J_n(ne)` is the real part).
3. `f` is `C¹` and periodic, so its Fourier coefficients are `O(1/n)` times those of `f′`, which
   are square summable (`tsum_sq_fourierCoeff`); by Cauchy–Schwarz the coefficients of `f` are
   summable, and `hasSum_fourier_series_of_summable` gives pointwise convergence. Pairing the
   indices `±n` of the odd function gives the sine series.

### Examples

- The hodograph of a circular Kepler orbit (`A = 0`) is the circle of radius `mκ/|L|` about `0`.
- For `e = 0`, every coefficient `J_n(0)`, `n ≥ 1`, vanishes and `E = M`.

### Dependencies

Layer 1 is not used. Tau Ceti's central-force and Runge–Lenz files; SpecialFunctionsBessel 5.1
and its real Bessel function; Mathlib's Fourier series on the circle, interval integrals and
convex hulls.

## Scope and ownership

Owned here: the near-circular apsidal angle (1.1), the instability of circular orbits at a maximum
of the effective potential (1.2), Newton's revolving orbits (1.3), Bertrand's theorem (2.1),
Hamilton's hodograph (3.1), Euler's parabolic formula (3.2), Lambert's theorem (3.3) and Bessel's
series for Kepler's equation (3.4).

Already in the libraries or on main, and therefore not targets:

- Tau Ceti: the central-force Hamiltonian, the angular momentum and its conservation, the
  Runge–Lenz vector, its conservation and length, the conic orbit, the radial reduction, the
  effective potential, the circular orbits as its critical points, the apsidal angle and radial
  period, and the closed forms of both for the Kepler potential and the isotropic oscillator.
- SymplecticGeometry, part IntegrableSystems, plans in its README (§4.2, without Lean statements):
  polar canonical coordinates, the stability of the circular orbit at a nondegenerate minimum of
  `U_ℓ` and the hyperbolic linearization at a maximum, the convergence of the radial quadratures
  at simple turning points, the polar angle swept between turning radii as the apsidal angle, and
  the periodicity of the radial motion; and in §4.3 the Kepler tori, action variables, frequencies
  and superintegrability, and the closed orbits of the oscillator. It states that a classification
  of central potentials with closed orbits is not part of it. No route here uses these items.
- LyapunovStabilityOfODEs: the stability notions (copied in `Suggested.lean`) and Chetaev's
  theorem. SpecialFunctionsBessel: the real Bessel function (copied) and Bessel's integral.
- Mathlib: `Complex.besselJ`, bump functions, ODE uniqueness, Fourier series on the circle.

Bertrand's theorem is stated with the apsidal-angle hypothesis, the form used by Bertrand and by
Chin. The closed-orbit form (every bounded orbit is a closed curve) is not a target: passing
between the two needs the periodicity of the radial motion between simple turning points and the
identification of the swept polar angle with the apsidal angle, which are IntegrableSystems §4.2
targets. 1.2 is the nonlinear instability of the reduced equilibrium at fixed angular momentum;
the hyperbolic linearization at a maximum is IntegrableSystems §4.2.

Not treated here: the virial theorem, Sundman's inequality and the `n`-body problem; rigid bodies;
the Bohlin and Levi-Civita transformations and the `so(4)` symmetry of the Kepler problem; the
Lagrange series in `e` and the Laplace limit; relativistic precession.

**Prior formalization.** Five public Lean developments touch the Kepler problem; none proves a
target of this roadmap.

- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit c948577d), file
  `LeanPool/PoincareThreeBody/KeplerOrbit.lean` by Gershon Bialer: the eccentric anomaly as the
  inverse of `ψ ↦ ψ − e sin ψ` for `0 ≤ e < 1` (`eccentricAnomaly`,
  `eccentricMeanAnomaly_eccentricAnomaly`, `eccentricAnomaly_add_two_pi`,
  `analyticAt_eccentricAnomaly`), which is step 1 of 3.4 for nonnegative `e`; it has no Fourier or
  Bessel expansion.
- [physlib](https://github.com/leanprover-community/physlib) (Apache-2.0; read at commit 32583ed):
  `PhyslibAlpha/ClassicalMechanics/CentralForce/` has the angular momentum, the conserved
  quantities of a central force and Liouville integrability in `ℝ³`;
  `Physlib/ClassicalMechanics/OrbitalMechanics/VisViva.lean` has circular and escape speeds and the
  circular two-body period; `PhyslibAlpha/ClassicalMechanics/OrbitalMechanics/Hohmann/` treats the
  Hohmann transfer ellipse, with the eccentric anomaly as the inverse of the Kepler clock
  `u ↦ (u − e sin u)/n` for its eccentricity `0 < e < 1` (`Dynamics/KeplerClock.lean`,
  `ClassicalMechanics.HohmannTransfer.clock`). Nothing on apsidal angles, closed orbits,
  hodographs, Lambert's theorem or Bessel series.
- [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit eb705e14d): files under
  `Lemma/Real/` on the Binet equation for the reciprocal radius, the conic
  `1/r = A cos θ + Cm/J²` as its solution, the eccentricity from the energy, and the area swept
  over one turn of an ellipse (`Def/Geometry/Euclidean/Kinematics.lean` for the definitions).
- [KeplersLawsLean](https://github.com/BhorisDhanjal/KeplersLawsLean) by Bhoris Dhanjal (MIT; read
  at commit 2a61faa): Kepler's three laws in `ℝ³` from the angular momentum and Laplace–Runge–Lenz
  vectors, and their `so(4)` brackets; `momentum_from_position_angularMomentum_laplaceLenz`
  writes the momentum as `|L|⁻² L × (A + (mμ/r) q)`, the pointwise identity behind the inclusion
  in 3.1 (step 3), without the description of the set of momenta.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc):
  `PhyslibExt/Mechanics/OrbitalPorts.lean` (vis-viva, impulses, the eccentricity vector and its
  norm, `OrbitalPorts.eccentricity_sq`) and `PhyslibExt/EarthScience/KeplerThirdLaw.lean`
  (`kepler_third_law`, for circular orbits).

## Exact supplier contracts

### From Mathlib

- `ContDiffAt.contDiffOn`; `Convex.lipschitzOnWith_of_nnnorm_fderiv_le`
  (`Mathlib/Analysis/Calculus/MeanValue.lean`): a function differentiable on a convex set with
  derivative of norm at most `C` there is `C`-Lipschitz on it.
- `ContDiffBump`, `ContDiffBump.contDiff`, `ContDiffBump.one_of_mem_closedBall`,
  `ContDiffBump.support_eq` (`Mathlib/Analysis/Calculus/BumpFunction/Basic.lean`).
- `ODE_solution_unique_of_mem_Icc_right` (`Mathlib/Analysis/ODE/ExistUnique.lean`): two curves with
  the same initial value whose right derivatives on `[a, b)` are given by a field Lipschitz on the
  sets they stay in agree on `[a, b]`.
- `IsOpen.is_const_of_deriv_eq_zero`, `HasStrictDerivAt.to_localInverse`,
  `StrictMono.orderIsoOfSurjective`.
- `intervalIntegral.integral_comp_mul_deriv'`, `intervalIntegral.integral_mul_deriv_eq_deriv_mul`,
  `intervalIntegral.continuous_parametric_intervalIntegral_of_continuous`,
  `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.
- `fourierCoeffOn_of_hasDerivAt`, `tsum_sq_fourierCoeff`, `hasSum_fourier_series_of_summable`
  (`Mathlib/Analysis/Fourier/AddCircle.lean`).
- `IsPreconnected.image`, `Cardinal.mk_Icc_real`, `convexHull_min`.
- `Complex.besselJ` (`Mathlib/Analysis/SpecialFunctions/Bessel.lean`).

### From Tau Ceti

From `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce.lean`:

- `TauCeti.centralForceHamiltonian`, `TauCeti.angularMomentum`, `TauCeti.rungeLenz`.
- `TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian` (for `U` with
  derivative `U′` at `‖q‖`, `q ≠ 0`: the field is `(m⁻¹ p, −(U′/‖q‖) q)`).
- `TauCeti.stdSymplecticForm_poissonBracket_centralForceHamiltonian_angularMomentum`,
  `TauCeti.stdSymplecticForm_poissonBracket_inner_rungeLenz` (`m ≠ 0`, `q ≠ 0`),
  `TauCeti.sq_sub_inner_sq_eq_of_hasDerivAt`.
- `TauCeti.SymplecticForm.poissonBracket_eq_fderiv`
  (`TauCeti/Geometry/Symplectic/Hamiltonian/Basic.lean`): the Poisson bracket `{F, G}` at `x` is
  the derivative of `F` at `x` applied to the Hamiltonian vector field of `G`.
- `TauCeti.norm_rungeLenz_sq`, `TauCeti.norm_rungeLenz_sq_of_orthonormalBasis` (`m ≠ 0`,
  `q ≠ 0`), `TauCeti.inner_rungeLenz_orthonormalBasis_zero`,
  `TauCeti.inner_rungeLenz_orthonormalBasis_one`,
  `TauCeti.norm_fst_mul_add_norm_rungeLenz_mul_cos_angle` (the orbit equation),
  `TauCeti.norm_fst_le_div_neg_centralForceHamiltonian` (`0 ≤ m`, `H < 0`).

From `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce/Radial.lean`:

- `TauCeti.effectivePotential`, `TauCeti.radialMomentum`,
  `TauCeti.hasDerivAt_effectivePotential` (`r ≠ 0`),
  `TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian_effectivePotential`
  (`r > 0`), `TauCeti.hasDerivAt_radialProjection_comp` (open preconnected time set, `q ≠ 0`, `U`
  differentiable along the motion).

From `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce/RadialAction.lean`:

- `TauCeti.apsidalAngle`, `TauCeti.kepler_apsidalAngle`, `TauCeti.isotropicOscillator_apsidalAngle`
  (`m > 0`, `0 < r₁ < r₂` turning points; `ℓ ≠ 0` for Kepler, `ν > 0` for the oscillator).

### From TauCetiRoadmap.LyapunovStabilityOfODEs

- 1.1–1.2 `forwardSolutions`, `IsLyapunovStable` (copied verbatim).
- 4.1 `not_isLyapunovStable_of_chetaev`: `f` continuously differentiable on a finite-dimensional
  space, `W` continuously differentiable on a ball about `x₀`, `x₀` in the closure of `{W > 0}`, and
  a positive Lie derivative of `W` along `f` at every point of the ball where `W > 0`; then `x₀` is
  not Lyapunov stable.

### From TauCetiRoadmap.SpecialFunctionsBessel

- Conventions: `Real.besselJ ν x = (Complex.besselJ ν x).re` (copied verbatim).
- 5.1 `Complex.besselJ_int_eq_integral`: for `n : ℤ`, `z : ℂ`,
  `besselJ n z = π⁻¹ ∫₀^π cos(z sin θ − nθ) dθ`.

## References

- A. Albouy, *Lambert's theorem: geometry or dynamics?*, Celest. Mech. Dyn. Astron. 131 (2019),
  40; arXiv:1711.03049v3.
- J. Bertrand, *Théorème relatif au mouvement d'un point attiré vers un centre fixe*, C. R. Acad.
  Sci. Paris 77 (1873), 849–853; English translation: F. C. Santos, V. Soares, A. C. Tort,
  *An English translation of Bertrand's theorem*, arXiv:0704.2396v1.
- R. Borghi, *On the Bessel solution of Kepler's equation*, arXiv:2312.01437v2.
- J. F. Cariñena, M. F. Rañada, M. Santander, *A new look at the Feynman 'hodograph' approach to
  the Kepler first law*, arXiv:1605.01204v1.
- S. A. Chin, *A truly elementary proof of Bertrand's theorem*, arXiv:1411.7057v1.
- N. Samboy, J. Gallant, *A modern interpretation of Newton's theorem of revolving orbits*,
  arXiv:2401.10944v1.
