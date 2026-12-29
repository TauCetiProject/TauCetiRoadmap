# Roadmap: linearized collision operators and linear transport

**Summary.** The Boltzmann and Landau collision operators of a gas, linearized at a Gaussian
density, are symmetric and nonpositive operators in the Gaussian `L²` of `ℝ^d`. Their kernel is
spanned by `1`, the coordinates and `|v|²`, the collision invariants. This roadmap proves coercivity
on the orthogonal complement of the kernel, with sharp constants where they are known, and defines
the transport coefficients of these operators, the heat conductivities and viscosities of a gas,
also in a magnetic field. It determines how many there are and computes them for Maxwell molecules.
It treats the Boltzmann operator for general kernels and the Landau operator for general weights
together, for `d ≥ 2`. Its main theorems are the following.

- For kernels `b(cos θ)` that depend on the angle only, called Maxwell molecules, the linearized
  Boltzmann operator has the spectral gap `½ ∫ (1 − cos²θ) b(cos θ) dσ`, if this number is finite
  and positive, and the linearized Landau operator with weight one has the gap `4(d − 1)`; both
  constants are attained.
- Kernels that are bounded below for large relative velocities, called hard potentials, have a
  spectral gap as well. For the Landau operator of the Coulomb interaction there is no gap, and a
  weighted inequality takes its place.
- If the radial factor of a Boltzmann kernel is at most the weight of a Landau operator, the
  quadratic form of the first operator is at most a constant times that of the second. The constant
  depends on the dimension and the angular factor, and its dependence on the dimension is sharp.
- For kernels with a spectral gap and finite energy on polynomials, the response of a gas in `ℝ³` to
  a temperature gradient and to a shear, with a rotation of the velocities about an axis, has eight
  coefficients: three heat conductivities and five viscosities. For Maxwell molecules they are
  computed in closed form.

The roadmap builds most directly on five others. CollisionInvariantsAndHTheorem defines the
quadratic forms and the space of functions of finite energy, and determines the kernel.
[FluidMechanicsAndKineticTheoryDictionary](../FluidMechanicsAndKineticTheoryDictionary/README.md)
defines the operators for one species, with their kernels. HermiteExpansionsInPolarCoordinates
supplies the basis of the Gaussian `L²` in which the operators for Maxwell molecules are diagonal,
and [SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md) the Funk–Hecke
formula, with which they are diagonalized. LinearResponseOfCoerciveForms has the general theory of
the response of a coercive form with a skew part, and of its coefficients under rotations.
[KineticHypocoercivity](../KineticHypocoercivity/README.md), which proves relaxation of spatially
inhomogeneous linear equations, has a microscopic spectral gap, of the kind proved here, among its
hypotheses.

Layer 1 treats the linearized operators: the diagonalization and the sharp gaps for Maxwell
molecules, hard and soft potentials, and the self-adjoint operators with their harmonic components.
Layer 2 treats the transport coefficients.

## Conventions

- **Space and measure.** `E = ℝ^d` is `EuclideanSpace ℝ (Fin d)` with Lebesgue measure, `d ≥ 2`
  unless stated otherwise. `dσ` is the sphere measure of Lebesgue measure,
  `MeasureTheory.Measure.toSphere`, of total mass `|S^(d−1)|`.
- **Species.** `ι` is a finite index type with numbers `m_i > 0`, called masses. Its elements are
  called species, as they are species of particles in applications. Several species occur in §1.5
  only; the other sections of Layer 1, and Layer 2, have one species of unit mass.
- **Collisions.** `z = v − w` is the relative velocity, and `σ ∈ S^(d−1)` is its direction after the
  collision. With `c = (m_i v + m_j w)/(m_i + m_j)`, `v′ = c + (m_j/(m_i + m_j))|z|σ` and
  `w′ = c − (m_i/(m_i + m_j))|z|σ`. For equal masses this is the σ-representation of
  FluidMechanicsAndKineticTheoryDictionary. The deflection angle is given by `cos θ = ⟨z/|z|, σ⟩`.
  Witness: masses `1` and `3`, `v = (1, 0)`, `w = 0`, `σ = (0, 1)` give `v′ = (1/4, 3/4)`,
  `w′ = (1/4, −1/4)`.
- **Maxwellians.** The Maxwellian of particle mass `m`, number density `ρ`, inverse temperature `β`
  and mean velocity `u` is `ρ(mβ/2π)^(d/2) e^(−mβ|v − u|²/2)`. For comparison, it is `ρ` times the
  probability density `M_{mβ,u}` of HardSphereDynamicsAndKineticLimits §9.1, and for `m = 1` the
  Maxwellian of mass `ρ` of §9.7 there. Densities `f_i` are *common Maxwellians* if `f_i` is almost
  everywhere such a Maxwellian of mass `m_i` and some density `ρ_i > 0`, with `β` and `u`
  independent of `i`.
- **Kernels.** The Boltzmann kernels are measurable functions `B_ij(r, cos θ) ∈ [0, ∞]`. The Landau
  kernels are `a_ij(z) = α_ij(|z|)(|z|²I − z ⊗ z)` with measurable weights `α_ij ≥ 0`, as in
  FluidMechanicsAndKineticTheoryDictionary §6.4. Coupling constants are part of `B_ij` and `α_ij`.
  In integrands `0 · ∞ = 0`. Sums over pairs run over ordered pairs `(i, j)`. In `d = 3` the Coulomb
  interaction is `α(r) = r^(−3)`.
- **Forms.** The quadratic forms `𝓔` of the linearized operators are those of
  CollisionInvariantsAndHTheorem §4.1. For one species of unit mass with Maxwellian `M` they are,
  for the Boltzmann and the Landau operator,
  `¼ ∫∫∫ B M(v)M(w)(h(v′) + h(w′) − h(v) − h(w))² dσ dw dv` and `½ ∫∫ M(v)M(w)⟨η, a(v − w)η⟩ dw dv`
  with `η = ∇h(v) − ∇h(w)`; the second is defined for weakly differentiable `h`. They have values in
  `[0, ∞]`. `𝓔(h, k)` is the symmetric bilinear form on functions of finite energy. The linearized
  operator itself is nonpositive.
- **Invariants.** The collision invariants of one species are the functions in the span of `1`,
  `v_1`, …, `v_d` and `|v|²`. For several species they are the families of
  CollisionInvariantsAndHTheorem §2.2, and `N` is their space, the kernel of `𝓔` in `⊕_i L²(M_i dv)`
  under the conditions of §4.2 there.

## Layer 1: the linearized collision operators

### 1.1 Maxwell molecules: diagonalization

One species, `m = 1`, `ρ = 1`, `β = 1`, `u = 0`, `M` the Maxwellian. For `n, l ≥ 0` let `𝓗_{n,l}` be
the space of functions `L_n^{(l + d/2 − 1)}(|v|²/2)Y(v)`, with `Y` a homogeneous harmonic polynomial
of degree `l` and `L_n^{(a)}` the Laguerre polynomial, and let `P_l` be the zonal polynomial of
degree `l` on `S^(d−1)`, normalized by `P_l(1) = 1`.

- **The basis** (consumed). `L²(M)` is the orthogonal Hilbert sum of the `𝓗_{n,l}`, and the sum over
  `2n + l = k` is the space of Hermite polynomials of degree `k`
  (HermiteExpansionsInPolarCoordinates §2.2). The Fourier transform `∫ h(v)M(v)e^{−i⟨ξ,v⟩} dv` of
  `h ∈ 𝓗_{n,l}` (§3.2 there) is `e^{−|ξ|²/2}|ξ|^{2n}Y₁(ξ)` with `Y₁` a multiple of `Y`.
- **The Boltzmann operator.** Let `B(r, cos θ) = b(cos θ)` with `∫ b dσ < ∞`. Then the bounded
  operator `L` with `⟨h, Lh⟩ = −𝓔(h, h)` acts on `𝓗_{n,l}` as the number `−λ_{n,l}`,

      λ_{n,l} = ∫ b(cos θ) E_{n,l}(θ) dσ,   k = 2n + l,
      E_{n,l}(θ) = 1 + δ_{n0}δ_{l0} − cos^k(θ/2) P_l(cos(θ/2)) − sin^k(θ/2) P_l(sin(θ/2)).

  Route: with `ξ^± = (ξ ± |ξ|σ)/2`, the Fourier transform of `M_*M`-weighted gain terms is
  `∫ b(⟨ξ/|ξ|, σ⟩) ĝ(ξ^−)f̂(ξ^+) dσ`; since `|ξ^+|² + |ξ^−|² = |ξ|²` the Gaussian factors cancel,
  and the operator becomes `p ↦ ∫ b (p(ξ^+) + p(ξ^−) − p(ξ) − p(0)) dσ` on homogeneous polynomials
  `p = |ξ|^{2n}Y₁`. The vectors `ξ^±` have length `|ξ|cos(θ/2)` and `|ξ|sin(θ/2)` and make the
  angles `θ/2` and `(π − θ)/2` with `ξ`, so the average over the level sets of `cos θ` gives the
  zonal polynomials, by the mean value property of zonal averages, which is the Funk–Hecke formula.
  For `d = 3` this is Bobylev, Theorem 3.6.1, pp. 58–59, by the same method, see (3.5.19), p. 55,
  and (3.6.5), p. 56, and Lerner–Morimoto–Pravda-Starov–Xu, (2.8)–(2.9), p. 6; the route above has
  the same steps in every dimension.
- **Without cutoff, and other Maxwellians.** Let only `∫ b(cos θ) sin²θ dσ < ∞`. Then `E_{n,l}(θ)`
  is at most a multiple of `sin²θ`, so `λ_{n,l}` is finite, and `𝓔(h, k) = λ_{n,l}⟨h, k⟩` for
  `h ∈ 𝓗_{n,l}` and every `k ∈ L²(M)` of finite energy. Route: let
  `δ(h) = h(v′) + h(w′) − h(v) − h(w)`. For a `C¹` function `h`, `δ(h)² ≤ 2S²|z|² sin²θ` with `S`
  the supremum of `|∇h|` on the ball of radius `(|v|² + |w|²)^{1/2}` (§1.5), so `h ∈ 𝓗_{n,l}` has
  finite energy, and `|δ(h)δ(k)|` is integrable for the weight `bM(v)M(w)` by the Cauchy–Schwarz
  inequality; so the statement for `min(b, j)` passes to the limit `j → ∞`. For the Maxwellian with
  parameters `ρ`, `β` and `u` the eigenvalues are `ρλ_{n,l}`, on the functions `g(√β(v − u))` with
  `g ∈ 𝓗_{n,l}`. For `d = 3` the limit is in Lerner–Morimoto–Pravda-Starov–Xu, p. 7.
- **The Landau operator.** For `α = 1` the Landau form is diagonal on the `𝓗_{n,l}` with the
  eigenvalues `λ^L_{n,l} = (d − 1)k + l(l + d − 2)` for `k = 2n + l ≥ 3`, `λ^L_{0,2} = 4d`, and `0`
  for `(n, l) = (0, 0), (0, 1), (1, 0)`. Route: on polynomials, the operator is
  `Lh = div(ā∇h) − ⟨v, ā∇h⟩ −` (the term of `∇h(w)`), with `ā(v) = (|v|² + d − 1)I − v ⊗ v`; the
  first part is `(d − 1)(Δ − v·∇) + Δ_S`, with `Δ_S` the Laplacian of the sphere acting on angles,
  which is diagonal with the numbers `−((d − 1)k + l(l + d − 2))`; the second part is a polynomial
  of degree at most two in `v`, so it changes only the eigenvalues with `k ≤ 2`. This is
  Lerner–Morimoto–Pravda-Starov–Xu, Proposition 2.1, p. 5, in every dimension, and (2.6), p. 6, for
  `d = 3`. For the Maxwellian with parameters `ρ`, `β` and `u` the eigenvalues are `ρλ^L_{n,l}`, on
  the same functions as before.

*Needs:* CollisionInvariantsAndHTheorem §4.1; FluidMechanicsAndKineticTheoryDictionary §§6.1 and
6.4; HermiteExpansionsInPolarCoordinates §§2.2 and 3.2; LaguerreJacobi §1.1;
SpecialFunctionsHigherSpheres §§2.2, 3.1, 3.3 and 4.3; Mathlib
`fourier_gaussian_innerProductSpace'`.

**Checks.**

- Invariants: `λ_{0,0} = λ_{0,1} = λ_{1,0} = 0`, since `cos² + sin² = 1`.
- `λ_{0,2} = (d/(2(d − 1))) ∫ b sin²θ dσ` and `λ_{1,1} = λ_{2,0} = ½ ∫ b sin²θ dσ`. For `d = 3` and
  `∫ b dσ = 1`, `b` constant, these are `1/2`, `1/3` and `1/3`, and `λ_{0,3} = 3/4`.
- The ratio `λ_{1,1}/λ_{0,2} = (d − 1)/d` is `2/3` for `d = 3` for both operators, `8/12` for
  Landau: this is the Prandtl number `2/3` of a monatomic gas of Maxwell molecules.
- Landau, `d = 3`: `λ^L_{0,2} = 12`, `λ^L_{1,1} = λ^L_{2,0} = 8`, `λ^L_{0,3} = 18`,
  `λ^L_{1,2} = 14`. The general formula would give `10` at `(0, 2)`: the term of `∇h(w)` adds `2`.

### 1.2 Maxwell molecules: the spectral gap

One species of unit mass and density, any `β > 0` and `u`; `h ∈ L²(M)` orthogonal to `1`,
`v_1, …, v_d` and `|v|²` (`IsOrthogonalPerturbation`).

- **Boltzmann** (`boltzmannForm_gap_maxwellMolecules`). For every measurable `b ≥ 0`, with or
  without cutoff, `½ ∫ (1 − ⟨e, σ⟩²)b(⟨e, σ⟩) dσ · ‖h‖² ≤ 𝓔(h, h)`, with `e` any unit vector. Route,
  with cutoff: with `C = cos(θ/2)`, `S = sin(θ/2)`, `1 − C⁴ − S⁴ = ½ sin²θ`, and
  `C^kP_l(C) + S^kP_l(S) ≤ C⁴ + S⁴` for `k ≥ 4` by `P_l ≤ 1`, for `(k, l) = (3, 1)` with equality,
  for `(3, 3)` because `P_3(x) = ((d + 2)x³ − 3x)/(d − 1) ≤ x` on `[0, 1]`, and for `(2, 2)` by the
  value of §1.1. In general truncate `b` and use monotone convergence.
- **Landau** (`landauForm_gap_maxwellMolecules`). For `α = 1`, `4(d − 1)‖h‖² ≤ 𝓔(h, h)` for weakly
  differentiable `h`. Route, for `β = 1` and `u = 0`: `𝓔(h, h) = ½ Σ_{a<b} ‖Λ_ab H‖²` in
  `L²(M ⊗ M)`, with `H(v, w) = h(v) + h(w)` and `Λ_ab = z_a D_b − z_b D_a`, `D = ∇_v − ∇_w`. Each
  `Λ_ab` is skew and maps Hermite polynomials of degree `k` on `E × E` to such polynomials, so the
  form is the sum of its values on the components of `h` of each degree, whether or not it is
  finite; the integration by parts against a polynomial uses cutoffs that are functions of
  `|v|² + |w|²`, which `Λ_ab` annihilates. §1.1 gives the values.
- **The constants.** The Boltzmann constant is finite exactly under the finite momentum-transfer
  condition of FluidMechanicsAndKineticTheoryDictionary §6.3, and it is positive unless
  `b(⟨e, σ⟩) = 0` for almost every `σ`. If it is infinite, only `h = 0` has finite energy. If it is
  finite, it is attained, and so is the Landau constant, by `h(v) = g(√β(v − u))` with `g ∈ 𝓗_{1,1}`
  or `g ∈ 𝓗_{2,0}`, by §1.1.

*Needs:* §1.1; CollisionInvariantsAndHTheorem §4.1; FluidMechanicsAndKineticTheoryDictionary §6.3;
SpecialFunctionsHigherSpheres §4.1.

**Checks.**

- `d = 3`, `b = 1/(4π)`: the gap is `1/3`. For Landau in `d = 2` and `d = 3` it is `4` and `8`.
- The gap does not depend on `β`: `α = 1` makes `a` quadratic in the velocity, which compensates two
  derivatives.
- For a density `ρ` both constants are multiplied by `ρ`.
- The orthogonality is needed: `h = |v|²` has `𝓔(h, h) = 0`.

### 1.3 Hard potentials

One species, as in §1.2.

- **Boltzmann** (`boltzmannForm_gap_hardPotentials`). Let `B(r, cos θ) = Φ(r)b(cos θ)`, with
  `Φ(r) ≥ c₀ > 0` for `r ≥ R` and `inf_{σ₁,σ₂} ∫ min(b(⟨σ₁, σ⟩), b(⟨σ₂, σ⟩)) dσ ≥ κ > 0`. Then there
  is `c > 0`, depending on `d, β, R, c₀` and `κ` only, with `c‖h‖² ≤ 𝓔(h, h)` for `h` orthogonal to
  the invariants (Baranger–Mouhot, Theorem 1.1, p. 6, with (1.1)–(1.3), p. 3, for `β = 2`; a
  dilation of the velocity gives every `β`). The proof there first replaces `b` by a constant by
  passing through an intermediate direction, where `κ` enters, and then compares with the form for
  `B = 1` by passing through an intermediate collision of large relative velocity; the gap of the
  latter is §1.2.
- **Comparison of the two forms** (`boltzmannForm_le_landauForm`). Let `Φ ≥ 0` and `b ≥ 0` be
  measurable and `Φ ≤ α`. For every weakly differentiable `h`, with `e` any unit vector and
  `θ = arccos ⟨e, σ⟩`, `𝓔_{Φb}(h, h) ≤ (1/(8(d − 1))) ∫ θ² b(cos θ) dσ · 𝓔_α(h, h)`, where `𝓔_{Φb}`
  is the Boltzmann form with the kernel `Φ(r)b(cos θ)` and `𝓔_α` the Landau form with the weight
  `α`. Route: fix the centre of mass `c` and `r = |v − w|`, on which `M(v)M(w)` depends only. Then
  `H(σ) = h(v) + h(w)`, with `v, w = c ± rσ/2`, is a function on the sphere, and
  `|∇H|² = (r²/4)|Π(∇h(v) − ∇h(w))|²`, with `Π` the projection orthogonal to `σ`. For smooth `H`
  integrate along the great circle from `k` to `σ` and average over the unit tangent directions, for
  which the mean of `⟨∇H, τ⟩²` is `|∇H|²/(d − 1)`:
  `∫∫ b(⟨k, σ⟩)(H(σ) − H(k))² dσ dk ≤ (∫ θ²b dσ/(d − 1)) ∫ |∇H|² dk`. The factor `1/8` is `¼` of the
  Boltzmann form, over `½` of the Landau form, times the `¼` in `|∇H|²`. For a weakly differentiable
  `h`, `H` is weakly differentiable on the sphere for almost every `(c, r)`, by Fubini's theorem in
  the coordinates `(c, r, σ)`; if `∇H` is square integrable, the averages of `H ∘ R` over rotations
  `R` near the identity are smooth, their gradients have no larger norm than `∇H`, and Fatou's lemma
  gives the inequality for `H`.
- **Landau** (`landauForm_gap_hardPotentials`). Let `α(r) ≥ c₀ > 0` for `r ≥ R`. Then there is
  `c > 0`, depending on `d, β, R` and `c₀` only, with `c‖h‖² ≤ 𝓔(h, h)` for weakly differentiable
  `h` orthogonal to the invariants (Baranger–Mouhot, Theorem 1.2, p. 7). Route, different from the
  one there: the comparison with `b = 1` and `Φ = c₀1_{r ≥ R}`, and the Boltzmann case.
- These are lower bounds for forms with values in `[0, ∞]`. They do not say that any `h ≠ 0`
  orthogonal to the invariants has finite energy; for that see §1.5.

*Needs:* §1.2; CollisionInvariantsAndHTheorem §4.1; FluidMechanicsAndKineticTheoryDictionary §§6.1
and 6.4; Tau Ceti `TauCeti.HasWeakFDerivOn`.

**Checks.**

- Hard spheres in `d = 3`, `B = r/4` in FluidMechanicsAndKineticTheoryDictionary §6.1, satisfy the
  hypotheses with `b` constant.
- `Φ` may vanish near `r = 0`, but a bound from below only near `r = 0` does not suffice: for the
  Landau form in `d ≥ 3` this is §1.4, and for the Boltzmann form see Baranger–Mouhot, p. 5.
- The infimum condition excludes angular kernels supported near `θ = 0`.
- The inequality between the two forms for `d = 3`, `R = 0` and `c₀ = 1`:
  `∫ θ² dσ = 2π(π² − 4) ≈ 36.88`. On `𝓗_{2,0}` the forms are `4π/3 ≈ 4.19` and `8` times `‖h‖²`, by
  §1.2, and `4.19 ≤ (36.88/16) · 8 ≈ 18.4`.
- The constant `1/(8(d − 1))` cannot be lowered. For `Φ = α = 1` the two sides on `𝓗_{0,2}` are, by
  §1.1, `(d/(2(d − 1))) ∫ b sin²θ dσ` and `(d/(2(d − 1))) ∫ bθ² dσ` times `‖h‖²`, and their ratio
  tends to `1` when `b` concentrates at `θ = 0`.

### 1.4 Soft potentials and Coulomb interactions

One species, as in §1.2; `⟨v⟩ = (1 + |v|²)^(1/2)`, and `h ∈ L²(M)` is orthogonal to the invariants.
Since `𝓔(h, h)` does not change when an invariant is added to `h`, the inequalities apply to
`h − Πh` for every `h ∈ L²(M)`, `Π` the orthogonal projection onto the invariants. They hold for all
such `h`, with values in `[0, ∞]`, and no operator domain occurs in them.

- **Weighted coercivity, Boltzmann** (`boltzmannForm_ge_weighted`). Let `B = Φb` with `Φ(r) ≥ C r^γ`
  for `r > 0`, `C > 0`, `γ ∈ (−d, 1]`, and `b` as in §1.3. Then there is `c > 0`, depending on
  `d, β, u, γ, C` and `κ` only, with `c‖⟨v⟩^{γ/2}h‖² ≤ 𝓔(h, h)`. This is Mouhot, Theorem 1.1, p. 8,
  with (1.1)–(1.3), p. 5, for `β = 2`, `u = 0` and `h` in the domain of the linearized operator; an
  upper bound for `Φ` is assumed there and is not used, as `𝓔` increases with `B`. A dilation and a
  translation of the velocity give every `β` and `u`, as `r^γ` is homogeneous and the weights `⟨v⟩`
  and `⟨v − u⟩` are comparable. Route from the source to all `h`: as in the proofs there, §2.1, p.
  12, and §2.2, p. 13, replace `b` by a constant, and `Φ` by a multiple of `r^γ` if `γ > 0` and of
  `min(r^γ, 1)` if `γ < 0`; the case `γ = 0` is §1.3. For `γ < 0` the form is then bounded on
  `L²(M)`, so that every `h` is in the domain, and the proof there applies. For `γ > 0` let `𝓔` be
  the form for `r^γ` and a constant `b`, let `δ = h(v′) + h(w′) − h(v) − h(w)`, and integrate
  `h(v)² ≤ 4(δ² + h(v′)² + h(w′)² + h(w)²)` over `|w| ≤ 1` with the weight `r^γM(v)M(w)`. The left
  side is at least a multiple of `‖⟨v⟩^{γ/2}h‖²`, and the first term on the right is at most a
  multiple of `𝓔(h, h)`. The second and the third are at most a multiple of `‖h‖²`: exchange the
  velocities before and after the collision; for given `v` and `w` the set of the `σ` with
  `|w′| ≤ 1` has measure at most `C min(1, r^{1−d})`, and `r^γ min(1, r^{1−d}) ≤ 1` since
  `γ ≤ 1 ≤ d − 1`. The last term is at most a multiple of `‖h‖²` as well, and `‖h‖²` is at most a
  multiple of `𝓔(h, h)` by §1.3.
- **Weighted coercivity, Landau** (`landauForm_ge_weighted`). Let `α(r) ≥ C r^γ` for `r > 0`,
  `C > 0` and `γ ∈ [−d, 1]`. Then there is `c > 0`, depending on `d, β, u, γ` and `C` only, with
  `c(‖⟨v⟩^{γ/2}∇h‖² + ‖⟨v⟩^{1+γ/2}h‖²) ≤ 𝓔(h, h)` for weakly differentiable `h`. This is Mouhot,
  Theorem 1.3, p. 10, for `β = 2`, `u = 0` and `h` in the domain of the linearized operator; other
  `β` and `u` follow as before, and the form core below extends it to all `h`. It holds for the
  Coulomb interaction, `d = 3`, `γ = −3`, with the weight `⟨v⟩^{−1/2}` in the last term.
- **A form core** (`exists_landauForm_sub_lt`). Let `α(r) = r^γ`, `γ ∈ [−d, 1]`. Every weakly
  differentiable `h ∈ L²(M)` with `𝓔(h, h) < ∞` is a limit of smooth compactly supported functions
  in the norm of CollisionInvariantsAndHTheorem §4.1. Route: let `ā(v) = ∫ a(v − w)M(w) dw`. By the
  completeness argument there, `∇h` is locally square integrable. Insert `χ(v)²χ(w)²`, `χ = χ_R` a
  smooth cutoff at `|v| = R`, into the integral of `𝓔` and expand the square. Integrate the mixed
  term by parts in `v` and `w`. The derivatives of `a` that occur are bounded by `|z|^{γ+2}`,
  `|z|^{γ+1}` and `(d + γ)|z|^γ`, with a multiple of the delta function in place of the last for
  `γ = −d`; so the mixed term is at most `C‖h‖²`, uniformly in `R`, and
  `∫ M⟨∇h, ā∇h⟩ ≤ 𝓔(h, h) + C‖h‖²`. Conversely `𝓔(h, h) ≤ 2 ∫ M⟨∇h, ā∇h⟩`. The gradient of `χ_R` is
  radial and the radial eigenvalue of `ā` is at most `C⟨v⟩^γ`, so `χ_R h → h` with an error
  `O(R^{γ−2})‖h‖²` from `∇χ_R`; then mollify.
- **No spectral gap** (`landauForm_no_gap`). That the linearized Landau operator with `α(r) = r^γ`
  has a spectral gap if and only if `γ ≥ −2` is stated in Mouhot–Strain, p. 8. For the Landau form
  with `α(r) = r^γ`, `−d ≤ γ < −2`, there is no `c > 0` with `c‖h‖² ≤ 𝓔(h, h)` for all smooth `h` of
  finite energy orthogonal to the invariants. Route, for `u = 0`: for a smooth compactly supported
  `χ ≠ 0` let `h_R(v) = M(v)^{−1/2}χ(v − Re₁)`. Then `‖h_R‖² = ∫ χ²`, the projection of `h_R` on the
  invariants tends to zero, and it does not change the energy. As above,
  `𝓔(h_R, h_R) ≤ 2 ∫ M⟨∇h_R, ā∇h_R⟩`, and `∇h_R = M^{−1/2}(∇χ + (β/2)χv)`. For the matrix `ā(v)` at
  `|v| ≥ 1` split the integral at `|w| = |v|/2`. The far part is exponentially small, since
  `|z|^{γ+2}` is locally integrable. In the near part `|v − w| ≥ |v|/2`, so that
  `|a(v − w)| ≤ C|v|^{γ+2}`, and, with `e = v/|v|`,
  `⟨e, a(v − w)e⟩ = |v − w|^γ(|w|² − ⟨w, e⟩²) ≤ C|v|^γ|w|²`. So the term of `∇χ` contributes
  `O(R^{γ+2})`, and that of `χv` contributes `O(R² · R^γ)`.

*Needs:* §§1.2 and 1.3; CollisionInvariantsAndHTheorem §§4.1 and 4.2;
FluidMechanicsAndKineticTheoryDictionary §§6.1 and 6.4; Tau Ceti `TauCeti.HasWeakFDerivOn`.

**Checks.**

- `d = 3`, Coulomb, `β = 1`: at `|v| = 12` the transverse and radial eigenvalues of
  `∫ a(v − w)M(w) dw` are close to `1/|v|` and `2/|v|³`; so `𝓔(h_R, h_R)` is of order `1/R`.
- For `γ = 0` the weights in the Landau estimate are `1` and `⟨v⟩`, stronger than §1.2 but without
  the sharp constant.
- The range `−d ≤ γ < −2` is empty for `d = 2`; there the least exponent admitted is `γ = −2`, and
  the Landau form has a spectral gap by the next Check.
- For `γ ≥ −2` the weight `⟨v⟩^{1+γ/2}` is at least `1`, and the estimate contains a spectral gap.

### 1.5 Finite energy, the operators and harmonic components

The operators are defined by the standard construction from a closed form; the statements of this
section are elementary or corollaries, with the routes given, and are not quoted from a source.

Let the `M_i` be common Maxwellians, `H = ⊕_i L²(M_i dv)`, and `𝓓` the finite-energy space of
CollisionInvariantsAndHTheorem §4.1, and let the weights of a Landau form satisfy the condition
stated there for completeness.

- **Polynomials have finite energy.** For a unit vector `e` let
  `Λ_ij(r) = ∫ B_ij(r, ⟨e, σ⟩) sin²(θ/2) dσ`, `cos θ = ⟨e, σ⟩`, the half-angle moment of
  FluidMechanicsAndKineticTheoryDictionary §6.1. The *finite-energy condition* is
  `Λ_ij(r) ≤ C(r^(−a) + r^k)` for some `C`, some `k` and some `a < d + 2`, for all `i, j`; for one
  species `∫ B(r, ⟨e, σ⟩)(1 − ⟨e, σ⟩²) dσ` may take the place of `Λ`. For the Landau form it is the
  condition on the weights in CollisionInvariantsAndHTheorem §3.1. Under it every family of `C¹`
  functions whose gradients have polynomial growth has finite energy; so `𝓓` is dense in `H`. Route:
  `|v′ − v|` and `|w′ − w|` are at most `2|z| sin(θ/2)`. For one species also
  `|v′ − w| = |w′ − v| = |z| cos(θ/2)`, so that `|h(v′) + h(w′) − h(v) − h(w)|²` is at most
  `4S²|z|² min(sin²(θ/2), cos²(θ/2)) ≤ 2S²|z|² sin²θ`, `S` the supremum of `|∇h|` on the ball of
  radius `(|v|² + |w|²)^{1/2}`.
- **The operators.** Let `𝓓` be dense. The form `𝓔` on the Hilbert space `𝓓` with its inclusion into
  `H` defines a self-adjoint nonnegative operator `𝓛` (Tau Ceti
  `ContinuousLinearMap.closedFormOperator` and
  `ContinuousLinearMap.isSelfAdjoint_closedFormOperator`; the hypothesis of the latter holds for the
  shift `1`, as `𝓔(h, h) + ‖h‖²` is the square of the norm of `𝓓`): `h` is in its domain, with
  `𝓛h = g`, if and only if `h ∈ 𝓓`, `g ∈ H` and `𝓔(h, k) = ⟨g, k⟩` for every `k ∈ 𝓓`. The linearized
  collision operator is `−𝓛`. An inequality `c‖h‖² ≤ 𝓔(h, h)` on `N^⊥` gives `c‖h‖² ≤ ⟨𝓛h, h⟩` for
  `h` in the domain of `𝓛` orthogonal to `N`.
- **Agreement with the collision operator.** For one species, `m = 1`, and a kernel with
  `∫ B(r, ⟨e, σ⟩) dσ ≤ C(r^(−a) + r^k)`, `a < d`, every bounded measurable `h` is in the domain of
  `𝓛`, and `𝓛h = −M^{−1}(Q(M, Mh) + Q(Mh, M))` with the bilinear operator `Q` of
  FluidMechanicsAndKineticTheoryDictionary §6.1.
- **Harmonic components.** Let all `M_i` have mean velocity `0`, and let `P_l h` be the function
  whose restriction to the sphere of radius `r`, for each species and almost every `r`, is the
  component of `h` of degree `l` in the decomposition of `L²(S^(d−1))` into spherical harmonics.
  Then `P_l` maps `𝓓` into `𝓓`, and for `h, k ∈ 𝓓`, `𝓔(P_l h, k) = 𝓔(h, P_l k)`,
  `𝓔(P_l h, P_{l′} k) = 0` for `l ≠ l′`, and `𝓔(h, h) = Σ_l 𝓔(P_l h, P_l h)`. Density of `𝓓` is not
  assumed. Route: let `G : H → 𝓓` be given by `⟨Gf, k⟩ + 𝓔(Gf, k) = ⟨f, k⟩` for `k ∈ 𝓓` (Tau Ceti
  `InnerProductSpace.formSolutionMap`). By the symmetry of `𝓔` (CollisionInvariantsAndHTheorem
  §4.1), `G` commutes with `SO(d)`. If `l ≠ l′` and `g` is a family of functions of `|v|`, one for
  each species, `Y ↦ P_{l′}G(gY)` maps the harmonics of degree `l` equivariantly into a sum of
  copies of those of degree `l′`, which are irreducible over `ℝ` and not equivalent to them, so it
  is zero; hence `P_l G = GP_l`. In the norm of `𝓓`,
  `‖P_l Gf‖² = ⟨P_l f, GP_l f⟩ ≤ Σ_{l′} ⟨P_{l′}f, GP_{l′}f⟩ = ‖Gf‖²`. The range of `G` is dense in
  `𝓓`, so `P_l` extends to a contraction of `𝓓`; it is symmetric and idempotent there, and the
  ranges of the `P_l` span a dense subspace.

*Needs:* CollisionInvariantsAndHTheorem §§3.1, 4.1 and 4.2; FluidMechanicsAndKineticTheoryDictionary
§6.1; SpecialFunctionsHigherSpheres §2.2; Tau Ceti `ContinuousLinearMap.closedFormOperator`,
`ContinuousLinearMap.isSelfAdjoint_closedFormOperator`, `InnerProductSpace.formSolutionMap`.

**Checks.**

- The bound `a < d + 2` is where `∫_{|z| ≤ 1} |z|^{2−a} dz` converges. The Coulomb weight in `d = 3`
  has `a = 3`.
- For Maxwell molecules the finite-energy condition for one species is the finite momentum-transfer
  condition of FluidMechanicsAndKineticTheoryDictionary §6.3, with `a = k = 0`.
- A lower bound for the kernel does not give finite energy: `Φ = 1` and `b = ∞` satisfy the
  hypotheses of §1.3, and by §1.2 no `h ≠ 0` orthogonal to the invariants has finite energy.
- For different masses the moment with `sin²θ` does not suffice: at `θ = π`, `v` and `w` are
  exchanged only if the masses are equal.

## Layer 2: transport coefficients

### 2.1 The rotation term and the angular subspaces

One species in `d = 3`, `m = 1`, with Maxwellian `M_β` of density `ρ` and `u = 0`, `T = 1/β`, and a
collision form `𝓔` of one of the following kinds:

- Maxwell molecules: `B = b(cos θ)` with `0 < ∫ (1 − ⟨e, σ⟩²)b(⟨e, σ⟩) dσ < ∞`, or a constant Landau
  weight `α > 0`;
- hard potentials: the kernels of §1.3, Boltzmann or Landau, that satisfy the finite-energy
  condition of §1.5, the Landau weights being bounded below by positive constants on compact subsets
  of `(0, ∞)`.

By §§1.2 and 1.3 there is `c > 0` with `c‖h‖² ≤ 𝓔(h, h)` on the orthogonal complement `U` of the
invariants in `L²(M_β)`, and by §1.5 polynomials have finite energy. Let `𝒱 = U ∩ 𝓓`, with `𝓔` as
inner product; by the gap and CollisionInvariantsAndHTheorem §4.1 it is a Hilbert space.

- **Sources.** For `p ∈ ℝ³` let `s(p)(v) = (|v|²/(2T) − 5/2)⟨p, v⟩`, and for a symmetric trace-free
  `W` let `s(W)(v) = ⟨v, Wv⟩`. They are in `𝒱`, equivariant under `O(3)`, with
  `‖s(p)‖² = (5/2)ρT|p|²` and `‖s(W)‖² = 2ρT² tr W²` in `L²(M_β)`.
- **The angular subspaces.** For `l = 1, 2` let `Y_1, …, Y_{2l+1}` be a basis of the harmonic
  polynomials of degree `l`, and let `𝒱_l` be the space of the sums `Σ_i g_i(|v|)Y_i(v)` in `𝒱`,
  with arbitrary radial functions `g_i`. It is `P_l𝒱`, for the projection `P_l` of §1.5, which
  preserves the invariants and hence `U`. So `𝒱_l` is closed in `𝒱` and orthogonal, for `𝓔` and in
  `L²(M_β)`, to the kernel of `P_l`. It contains `s(p)` for `l = 1` and `s(W)` for `l = 2`.
- **The rotation term.** For a unit vector `e` and a harmonic polynomial `Y` of degree `l` let
  `Y_e(v) = ⟨v × e, ∇Y(v)⟩`, which is again harmonic of degree `l`. For a real `Ω` define `𝓜` on the
  sums `Σ_i g_i(|v|)Y_i(v)` in `L²(M_β)` by `𝓜(Σ_i g_iY_i) = Ω Σ_i g_i(Y_i)_e`. It involves no
  derivative of the `g_i`, does not depend on the basis, and is `Ω⟨v × e, ∇h(v)⟩` for differentiable
  `h`. It is skew and bounded by `l|Ω|` in `L²(M_β)`, commutes with rotations about `e`, vanishes on
  functions of `|v|` and `⟨e, v⟩`, and takes `g(|v|)⟨p, v⟩` to `Ωg(|v|)⟨e × p, v⟩` and
  `g(|v|)⟨v, Wv⟩` to `Ωg(|v|)⟨v, (KW − WK)v⟩`.
- **The response.** On `𝒱_l` the form `⟨𝓜h, k⟩` is skew and bounded, by `l|Ω|/c`, and `k ↦ ⟨s, k⟩`
  is bounded for the sources `s`. So Layer 1 and §2.3 of LinearResponseOfCoerciveForms apply to the
  Hilbert space `𝒱_l`, the form `A = 𝓔`, the skew form `⟨𝓜h, k⟩` and the vectors of `𝒱_l` that
  represent the functionals `⟨s, ·⟩` in the inner product `𝓔`. The response `x ∈ 𝒱_l` solves
  `𝓔(x, k) + ⟨𝓜x, k⟩ = ⟨s, k⟩` for every `k ∈ 𝒱`, and the coefficients are the numbers `⟨s′, x⟩` in
  `L²(M_β)`, `s′` another source.

*Needs:* §§1.1–1.3 and 1.5; CollisionInvariantsAndHTheorem §§4.1 and 4.2;
LinearResponseOfCoerciveForms §§1.1 and 2.3; SpecialFunctionsHigherSpheres §2.2; Mathlib
`crossProduct`.

**Checks.**

- `s(p)` is orthogonal to `⟨p, v⟩`: `E[(|v|²/(2T) − 5/2)v₁²] = 0`, since `E[|v|²v₁²] = 5T²`. With
  `3/2` in place of `5/2` it is not.
- The products `g(|v|)Y(v)` with one `Y` do not form a subspace: for linearly independent `Y₁`, `Y₂`
  of degree `2`, `Y₁ + |v|²Y₂` has angular parts at `|v| = r` with coefficients in the ratio
  `1 : r²`, so it is not such a product. It is in `𝒱₂`.
- Finite energy is needed: for `Φ = 1` and `b = ∞` the inequality of §1.3 holds and `𝒱 = 0`. A
  positive angular moment is needed: for `b = 0` the form is zero on `U`.
- The sign of the rotation term: for `e = e₃` and `h = v₁`, `⟨v × e, ∇h⟩ = v₂ = ⟨e₃ × e₁, v⟩`.

### 2.2 The eight coefficients

The setting is that of §2.1.

- **The coefficients.** The response to the sources `s(p)` has three coefficients: for sources
  `s(p)` and `s(q)` the number `⟨s(p), x⟩`, with `x` the response to `s(q)`, is `⟨p, κq⟩` with
  `κq = κ_∥⟨e, q⟩e + κ_⊥(q − ⟨e, q⟩e) + κ_∧ e × q`. The response to the sources `s(W)` has the five
  coefficients `η₀, …, η₄` of LinearResponseOfCoerciveForms §2.2, for the parts of `W` of weight
  `0`, `1` and `2` about the axis. The coefficients `κ_∥`, `κ_⊥`, `η₀`, `η₁`, `η₂` are even in `Ω`,
  `κ_∧`, `η₃`, `η₄` are odd, `κ_∥` and `η₀` do not depend on `Ω`, and `κ_⊥`, `η₁` and `η₂` are at
  most their values at `Ω = 0`, all by §2.3 there. The coefficients `κ_∥`, `κ_⊥`, `η₀`, `η₁` and
  `η₂` are positive, by the lower bound of §1.1 there, as the sources are not zero. For `Ω = 0`
  there is one coefficient of each kind.
- **Lower bounds.** For `Ω = 0` and every `h ∈ 𝒱` with `h ≠ 0`, `⟨s(p), x⟩ ≥ ⟨s(p), h⟩²/𝓔(h, h)` for
  the response `x` to `s(p)`; the choice `h = s(p)`, for `p ≠ 0`, is the first Sonine approximation,
  and nested trial spaces give increasing bounds, by LinearResponseOfCoerciveForms §§1.3 and 1.4.
  The same holds for the sources `s(W)`.
- **Maxwell molecules.** `s(p) ∈ 𝓗_{1,1}` and `s(W) ∈ 𝓗_{0,2}` for `ρ = β = 1`, so with
  `λ_κ = ρλ_{1,1}` and `λ_η = ρλ_{0,2}` from §1.1, which has them without cutoff and for all `ρ` and
  `β`, where for a constant Landau weight `α` the numbers `αλ^L_{1,1}` and `αλ^L_{0,2}` take the
  place of `λ_{1,1}` and `λ_{0,2}`,

      κ_∥ = (5/2)ρT/λ_κ,  κ_⊥ = (5/2)ρT λ_κ/(λ_κ² + Ω²),  κ_∧ = −(5/2)ρT Ω/(λ_κ² + Ω²),
      η₀ = 2ρT²/λ_η,  η₁ = 2ρT² λ_η/(λ_η² + Ω²),  η₂ = 2ρT² λ_η/(λ_η² + 4Ω²),
      η₃ = −2ρT² Ω/(λ_η² + Ω²),  η₄ = −4ρT² Ω/(λ_η² + 4Ω²).

  They follow by inserting `𝓛s = λs` and the action of `𝓜` in the equation.

For a gas of charged particles in a magnetic field along `e`, `Ω` is the gyrofrequency; the field
term is that of Lifshitz–Pitaevskii (59.29), p. 252. The heat conductivities and viscosities are
fixed multiples of these coefficients, given by the moments of the heat flux and the stress, as in
§9, p. 28, (9.5)–(9.6), there. The tensors (13.10), p. 44, and (13.17)–(13.18), p. 46, there have
the same symmetry, for a gas of molecules with a magnetic moment.

*Needs:* §§1.1–1.3 and 2.1; LinearResponseOfCoerciveForms §§1.1–1.4, 2.1–2.3.

**Checks.**

- Landau with `α = 1`, `ρ = T = 1`: `κ_⊥ = (5/2) · 8/(64 + Ω²)`, `η₁ = 2 · 12/(144 + Ω²)`,
  `η₂ = 2 · 12/(144 + 4Ω²)`.
- As `Ω → ∞` for Maxwell molecules, `κ_∧ ~ −(5/2)ρT/Ω` does not depend on the collisions, and `κ_⊥`
  decays as `Ω^{−2}`.
- For the Coulomb interaction `𝓔` has no spectral gap (§1.4), and this layer does not apply to it on
  all of `𝒱`; on a finite-dimensional space of polynomials orthogonal to the invariants
  LinearResponseOfCoerciveForms, Layer 1, applies, by CollisionInvariantsAndHTheorem §4.2 and by
  §1.5.

## Worked examples

1. **Hard spheres in `d = 3`.** The kernel `r/4`: the spectral gap (§1.3), and one conductivity and
   one viscosity with their first Sonine bounds (§2.2).
2. **Maxwell molecules with a rotation term.** The eight coefficients of §2.2 in closed form.

## Downstream consumers

- KineticHypocoercivity's abstract theorem has a microscopic spectral gap among its hypotheses,
  which §§1.2 and 1.3 supply for linearized Boltzmann and Landau operators. Another of its
  hypotheses, `PAP = 0`, fails for the transport term `v · ∇_x` if `P` projects on all the collision
  invariants, so an application needs an extension of that theorem.
- A roadmap on the Landau equation uses §1.4.
- A roadmap on the hydrodynamic limits of kinetic equations uses both layers for the transport
  coefficients.

## Scope and ownership

Owned here: the diagonalization of the linearized operators for Maxwell molecules, their coercivity
for all kernels, the comparison of the Boltzmann and Landau forms, the density of the finite-energy
spaces, the self-adjoint operators and their harmonic components; the transport coefficients of the
linearized operators with a rotation term.

Boundaries with other roadmaps:

- CollisionInvariantsAndHTheorem owns the collision invariants, the entropy production, the
  definition of the forms `𝓔` and of their finite-energy space with its completeness, and the kernel
  of `𝓔`.
- LinearResponseOfCoerciveForms owns the response of a coercive form with a skew part, reciprocity,
  the variational principle, and the linear maps that commute with rotations. Layer 2 constructs the
  spaces and forms to which that theory applies.
- FluidMechanicsAndKineticTheoryDictionary owns the one-species operators for general kernels:
  collision kernels and the bilinear Boltzmann operator (§6.1), the finite momentum-transfer
  condition (§6.3), the Landau kernel (§6.4) and the linearized Boltzmann operator about a general
  background (§6.5). It states no property of the linearized operator beyond its adjoint. The
  operator of §1.5 is its linearization at `M`, conjugated with multiplication by `M`.
- KineticHypocoercivity owns the passage from microscopic coercivity to exponential decay for
  spatially inhomogeneous equations. No spatial variable occurs here.
- HermiteExpansionsInPolarCoordinates owns the polar basis of the Gaussian `L²` (§2.2) and its
  Fourier transform (§3.2). The diagonalization of the collision operators in it is §1.1 here.
- SpecialFunctionsHigherSpheres owns spherical harmonics, zonal polynomials and the Funk–Hecke
  formula in every dimension.

Not treated: spectral gaps for several species, the Cauchy problem for the Boltzmann and Landau
equations, convergence to equilibrium for the nonlinear equations, hydrodynamic limits, spatial
inhomogeneity and boundary conditions, inelastic and quantum collisions, and internal degrees of
freedom.

## Exact supplier contracts

### From Mathlib

- `fourier_gaussian_innerProductSpace'`, with the Fourier transform of integrable functions and its
  inversion (§1.1); `crossProduct` (§2.1).

### From Tau Ceti

- `ContinuousLinearMap.closedFormOperator`: the operator of a closed form, with
  `ContinuousLinearMap.isSelfAdjoint_closedFormOperator`; `InnerProductSpace.formSolutionMap`: the
  solution of the equation of a form on a space that is mapped into a Hilbert space (§1.5).
- `TauCeti.HasWeakFDerivOn`: weak derivatives on open sets (§§1.3 and 1.4).

### From TauCetiRoadmap.CollisionInvariantsAndHTheorem

- §3.1: the condition on the Landau weights (§1.5); §4.1: the forms `𝓔`, their symmetry, and the
  finite-energy space with its completeness (Layer 1 and §2.1); §4.2: the kernel (§§1.4, 1.5 and
  2.1). `Suggested.lean` has copies of the definitions that its statements use.

### From TauCetiRoadmap.LinearResponseOfCoerciveForms

- §1.1: the response operator (Layer 2); §§1.2–1.4: reciprocity, the effect of the skew part, and
  lower bounds from trial spaces (§2.2); §§2.1 and 2.2: the maps that commute with the rotations
  about an axis (§2.2); §2.3: the transport tensors (Layer 2).

### From TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary

- §6.1: collision kernels and the bilinear operator (§§1.1 and 1.3–1.5); §6.3: the finite
  momentum-transfer condition (§1.2); §6.4: the Landau kernel (§§1.1, 1.3 and 1.4).

### From TauCetiRoadmap.SpecialFunctionsHigherSpheres

- §2.2: the decomposition of `L²` of the sphere into harmonics, irreducible under rotations and
  pairwise inequivalent (§§1.1, 1.5 and 2.1); §3.1: zonal polynomials, §3.3: the zonal harmonic, and
  §4.3: the Funk–Hecke formula (§1.1); §4.1: the bound `|P_l| ≤ 1` (§1.2).

### From TauCetiRoadmap.HermiteExpansionsInPolarCoordinates

- §2.2: the basis of the functions `L_n^{(l + d/2 − 1)}(|v|²/2)Y(v)`; §3.2: their Fourier transform
  with the Gaussian weight (§1.1).

### From TauCetiRoadmap.LaguerreJacobi

- §1.1 of [LaguerreJacobi](../LaguerreJacobi/README.md): Laguerre polynomials (§1.1).

## Beyond this roadmap

- Spectral gaps for several species.
- The response for the Coulomb weight with a rotation term, where there is no spectral gap.

## Prior formalization

[lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0) has no result on the
coercivity of these operators. Its modules on the response of finite-dimensional systems concern
LinearResponseOfCoerciveForms.

## References

- C. Baranger and C. Mouhot, *Explicit spectral gap estimates for the linearized Boltzmann and
  Landau operators with hard potentials*, arXiv:math/0607532v1. Page numbers are those of the arXiv
  version.
- A. V. Bobylev, *Kinetic Equations. Volume 1: Boltzmann Equation, Maxwell Models, and Hydrodynamics
  beyond Navier–Stokes*, De Gruyter, 2020.
- N. Lerner, Y. Morimoto, K. Pravda-Starov and C.-J. Xu, *Phase space analysis and functional
  calculus for the linearized Landau and Boltzmann operators*, arXiv:1205.3688v3. Page numbers are
  those of the arXiv version.
- E. M. Lifshitz and L. P. Pitaevskii, *Physical Kinetics*, Course of Theoretical Physics 10,
  Pergamon, 1981.
- C. Mouhot, *Explicit coercivity estimates for the linearized Boltzmann and Landau operators*,
  arXiv:math/0607538v1. Page numbers are those of the arXiv version.
- C. Mouhot and R. M. Strain, *Spectral gap and coercivity estimates for linearized Boltzmann
  collision operators without angular cutoff*, arXiv:math/0607495. Page numbers are those of the
  arXiv version.
