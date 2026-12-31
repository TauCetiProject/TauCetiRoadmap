# Roadmap: Time-harmonic acoustic and electromagnetic scattering

**Summary.** In units where the wave speed is `1`, a wave of fixed frequency is
`Re(u(x) e^(−ikt))`. Its amplitude `u` solves the Helmholtz equation `Δu + k²u = 0` with wave
number `k > 0`. An electromagnetic field `Re(E(x) e^(−ikt))`, `Re(H(x) e^(−ikt))` solves the
time-harmonic Maxwell equations
`curl E − ikH = 0`, `curl H + ikE = 0`. Scattering theory asks what happens when such a wave meets
an obstacle or an inhomogeneous medium. The answer is a scattered field that radiates to infinity,
and the far-field pattern that records its directional profile.

The roadmap builds the theory of these problems in every dimension `d ≥ 2` for sound waves and in
`ℝ³` for electromagnetic waves. Its headline theorems are:

- **Rellich's lemma.** A solution of the Helmholtz equation outside a ball whose mean square on
  large spheres tends to zero vanishes. As a consequence, for an obstacle the exterior Dirichlet,
  Neumann and impedance problems with the Sommerfeld radiation condition have at most one
  solution, and a radiating solution is determined by its far-field pattern.
- **Expansions at infinity.** Outside a ball, a radiating solution is a convergent series of
  outgoing spherical waves `|x|^(−ν) H⁽¹⁾_(l+ν)(k|x|) p_l(x/|x|)`, where `ν = (d − 2)/2` and the
  `p_l` are spherical harmonics. In `ℝ³` it is moreover a convergent series in powers of `1/|x|`
  times `e^(ik|x|)/|x|` (Atkinson–Wilcox); in `ℝ²` it is a convergent combination of `H⁽¹⁾_0` and
  `H⁽¹⁾_1` with such series (Karp).
- **Existence at every wave number.** For an obstacle with a twice continuously differentiable
  boundary in `ℝ²` or `ℝ³`, the exterior Dirichlet problem has a solution for every continuous
  boundary value, found from the Brakhage–Werner combined potential. The exterior Neumann problem
  has a solution for every continuous normal derivative (in `ℝ²` when the boundary is connected),
  found from the Burton–Miller equation with Kussmaul's regularizer. Both hold at every `k > 0`,
  including the interior eigenvalues where the classical single- and double-layer equations fail.
  For a Lipschitz obstacle in any dimension both problems are uniquely solvable in the energy space,
  through the exact Dirichlet-to-Neumann map of a sphere.
- **Inhomogeneous media.** The Helmholtz equation `Δu + k²n u = 0` has the unique continuation
  property, also in system form. As a consequence, the Lippmann–Schwinger equation is uniquely
  solvable at every `k > 0` for a bounded refractive index `n` with `Im n ≥ 0` that equals `1`
  outside a ball.
- **The far-field operator.** For a sound-soft obstacle of class `C²` in `ℝ²` or `ℝ³`, or a
  non-absorbing medium in any dimension, the far-field operator `F` satisfies reciprocity, is
  normal, and makes `S = I + 2ik γ̄_d F` unitary. Here `γ_d` is the constant of the far-field
  formula. In `ℝ³`, `S = I + (ik/2π)F`. For such a sound-soft obstacle, the far-field patterns of
  plane waves are complete unless some Herglotz wave function is a Dirichlet eigenfunction.
- **Maxwell's equations.** The Stratton–Chu formulas and the Silver–Müller radiation condition give
  the electromagnetic far field and an electromagnetic Rellich lemma. The cavity problem is solved
  through the Helmholtz decomposition and the compact embedding of
  `H₀(curl) ∩ H(div)` in `L²` on a bounded Lipschitz domain, and the Maxwell eigenvalues form a
  discrete set. Scattering by a perfect conductor that is a bounded Lipschitz obstacle with
  connected exterior, and by an inhomogeneous medium whose index `n` is twice continuously
  differentiable, nonzero, with `Im n ≥ 0` and equal to `1` outside a ball, is uniquely solvable at
  every `k > 0`. For a perfect conductor or a non-absorbing medium, the electromagnetic far-field
  operator has the same structure as the acoustic one.

The roadmap builds on:

- BoundaryIntegralEquationsAndBoundaryElements, for the Laplace layer potentials on twice
  continuously differentiable boundaries, their jump relations, Green's representation, their
  Hölder theory with Calderón's identity, and the compactness of weakly singular kernels;
- SpecialFunctionsBessel and SpecialFunctionsHigherSpheres, for Hankel functions, their asymptotics
  and addition theorems, and spherical harmonics in every dimension;
- SobolevDifferentialForms, for traces of differential forms and Picard's compactness theorem,
  read here through vector proxies;
- IncompressibleFluids and MixedAndNonconformingFiniteElements, for the weak divergence and
  `H(div)`;
- PDE, for Lipschitz domains, traces, the maximum principle and elliptic regularity.

Layers 1–3 are the Helmholtz equation in the whole space and outside a ball: fundamental
solutions, Green's formulas, radiation, far fields, expansions and Rellich's lemma. Layers 4–5 solve
the exterior problems on smooth boundaries by integral equations. Layer 6 treats Lipschitz
obstacles variationally. Layer 7 treats inhomogeneous media. Layer 8 studies the far-field
operator. Layers 9–11 do the same for Maxwell's equations in `ℝ³`.

## Conventions

- **Space.** `Ambient E = WithLp 2 (ℝ × E)` for a finite-dimensional real inner product space `E`,
  as in BoundaryIntegralEquationsAndBoundaryElements (BIE below); `d = 1 + finrank ℝ E ≥ 2` and
  `ν = (d − 2)/2`. `x̂ = x/|x|` for `x ≠ 0`. `B_R` is the open ball of radius `R` about `0` and
  `S_R` its boundary sphere.
- **Measures.** `σ` is the surface measure on the unit sphere, Mathlib's
  `MeasureTheory.Measure.toSphere` of Lebesgue measure; its total mass is
  `|S^(d−1)| = 2π^(d/2)/Γ(d/2)`. The surface measure of a boundary is BIE's `boundaryMeasure`, the
  `(d − 1)`-dimensional Euclidean Hausdorff measure on the frontier. On a sphere `S_R` the two are
  related by 1.2: `∫_{S_R} f = R^(d−1) ∫ f(Rω) dσ(ω)`.
- **Wave number and time.** `k > 0` is real. The time factor is `e^(−ikt)`, so outgoing waves
  behave like `e^(ik|x|)`. Fields are complex-valued; `Δ` is Mathlib's Laplacian, applied to real
  and imaginary parts.
- **Normals.** For a domain `D`, `ν = outerUnitNormal D`
  (BoundaryIntegralEquationsAndBoundaryElements §2.1) points out of `D`, into the exterior region
  `(closure D)ᶜ`. `∂_ν u(y) = fderiv ℝ u y (ν y)` where `u` is differentiable, and
  `∂_r u(x) = fderiv ℝ u x x̂`. The normal `ν` is a vector field and the Bessel index `ν` of the
  Space bullet a number; the normal appears as `ν(y)`, in `∂_ν` and in products with vectors.
- **Normal derivatives on the boundary.** A function `u` on the exterior of a `C²` domain `D` has
  **boundary values and normal derivative in the sense of uniform convergence** `f` and `g` if
  `u(y + hν(y)) → f(y)` and `∂_ν u(y + hν(y)) → g(y)` uniformly in `y ∈ ∂D` as `h → 0⁺`; on the
  interior, `y − hν(y)` replaces `y + hν(y)`. This is Colton–Kress's class (2019, §3.1).
- **Fundamental solution.** `Φ_k(x) = (i/4) (k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)` for `x ≠ 0` and
  `Φ_k(0) = 0`. In `ℝ³` it is `e^(ik|x|)/(4π|x|)`, and in `ℝ²` it is `(i/4) H⁽¹⁾_0(k|x|)`.
  `Φ_0` is BIE's `laplaceKernel` for `d = 2, 3`. `H⁽¹⁾_μ = J_μ + iY_μ` is the Hankel function of
  SpecialFunctionsBessel, on the principal branch; only positive real arguments occur. `j_n`,
  `y_n`, `h⁽¹⁾_n = j_n + iy_n` and `h⁽²⁾_n = j_n − iy_n` are the spherical Bessel and Hankel
  functions of SpecialFunctionsBessel §3.1, with `j_n(z) = (π/(2z))^(1/2) J_(n+1/2)(z)`.
- **Radiation condition.** `u`, defined outside some ball, is **radiating** if
  `|x|^((d−1)/2) (∂_r u(x) − iku(x)) → 0` as `|x| → ∞`, uniformly in the direction.
- **Far field.** The far-field pattern of a radiating solution `u` is the function `u_∞` on the
  unit sphere with `u(x) = e^(ik|x|) |x|^(−(d−1)/2) (u_∞(x̂) + O(1/|x|))`. Its Lean form is the
  limit of `r^((d−1)/2) e^(−ikr) u(rω)` as `r → ∞`. The constant
  `γ_d = e^(iπ(3−d)/4) k^((d−3)/2) / (2 (2π)^((d−1)/2))` relates it to boundary data (1.4). In
  `ℝ³`, `γ_3 = 1/(4π)` and `u_∞` is Colton–Kress's far field. In `ℝ²`, `γ_2 = e^(iπ/4)/√(8πk)`
  and Colton–Kress's two-dimensional far field is `u_∞/γ_2`.
- **Layer potentials.** For a density `φ` on `∂D`:
  - `S_k φ(x) = ∫ Φ_k(x − y) φ(y) ds(y)`;
  - `D_k φ(x) = ∫ ∂_(ν(y)) Φ_k(x − y) φ(y) ds(y)`;
  - on the boundary, `K_k φ` is the direct value of `D_k φ` and
    `K'_k φ(x) = ∫ ∂_(ν(x)) Φ_k(x − y) φ(y) ds(y)`;
  - `T_k φ` is the normal derivative of `D_k φ`.

  These are BIE's normalisation, without Colton–Kress's factor `2`:
  - `D_k φ` has the limits `K_k φ − φ/2` from inside and `K_k φ + φ/2` from outside;
  - `∂_ν S_k φ` has the limits `K'_k φ + φ/2` from inside and `K'_k φ − φ/2` from outside.
- **Obstacles.** An obstacle is a bounded open set `D` whose exterior `(closure D)ᶜ` is connected.
  It is of class `C²` in BIE's sense (`IsC2Domain`, BoundaryIntegralEquationsAndBoundaryElements
  §2.1) in Layers 3–5, 8 and 9, and a Lipschitz domain in Tau Ceti's sense (`IsLipschitzDomainWith`,
  PDE §1.6) in Layers 6 and 10.
- **Energy spaces.** A complex function is in `H¹(U)` if its real and imaginary parts are in Tau
  Ceti's `W1p volume U 2`. Traces are Tau Ceti's `W1p.frontierTrace` on bounded Lipschitz domains.
- **Maxwell.**
  - `ℝ³` is `Ambient E` with `finrank ℝ E = 2`, written in the coordinates of an orthonormal basis
    `b` indexed by `Fin 3`; every statement holds for every such basis. A vector field is a map
    `Ambient E → (Fin 3 → ℂ)`, and `coords` gives the coordinates of a vector, read as a complex
    vector.
  - `a × c` is Mathlib's `crossProduct`, and `a·c = Σ_j a_j c_j` is the bilinear product `dot`.
  - `curl` and `div` are the coordinate formulas. A **Maxwell pair** on `U` (`IsMaxwellOn`)
    is a pair of `C¹` fields with `curl E − ikH = 0` and `curl H + ikE = 0` on `U`.
  - The Silver–Müller condition (`IsSilverMuller`) is `|x| (H(x) × x̂ − E(x)) → 0` uniformly as
    `|x| → ∞`.
  - The far field (`emFarField`) is the limit of `r e^(−ikr) E(rω)` as `r → ∞`, so that
    `E(x) = (e^(ik|x|)/|x|) (E_∞(x̂) + O(1/|x|))`.
- **Hilbert spaces on the sphere.** `L²(S^(d−1))` is `Lp ℂ 2 σ`. `F*` is the Hilbert adjoint, so
  `∫ (Fg) h̄ dσ = ∫ g (F*h)‾ dσ`.
- **Lean forms.** `Suggested.lean` writes:
  - `IsHelmholtzOn` for a `C²` solution of the Helmholtz equation on a set, `gradDot` for
    `∇u·∇w = Σ_i ∂_i u ∂_i w`, and `besselIndex` for `ν`;
  - `HasUniformLimit` and `HasUniformTrace` for boundary values and normal derivatives in the
    sense of uniform convergence, from the exterior side (`s = 1`) or the interior side
    (`s = −1`);
  - `sphereSurfaceMeasure` for `σ` (not normalised, unlike SpecialFunctionsHigherSpheres'
    `sphereMeasure`), `farFieldConst` for `γ_d`, and `newtonKernel` for the kernel `Φ_N` of 1.1;
  - `besselY` and `hankelH1` for copies of SpecialFunctionsBessel's `Y_ν` and `H⁽¹⁾_ν`;
    `besselY` is Tau Ceti's `Complex.besselY`;
  - `IsKernelOperator` for the copy of SecondKindIntegralEquations §1.2, and
    `IsOuterUnitNormalAt`, `surfaceMeasure`, `sphereConst`, `doubleLayerKernel`,
    `singleLayerPotential`, `doubleLayerPotential`, `adjointDoubleLayer` and `IsC1HolderOn` for
    copies of BIE's definitions; `extendBoundary` is BIE's with any codomain in place of `ℝ`.

## Layer 1: the Helmholtz equation in the whole space

### 1.1 The fundamental solution

- **Definition** (`helmholtzKernel`): `Φ_k` as in the conventions, with `besselIndex E = ν`.
- **The equation** (`helmholtzKernel_helmholtz`): for `k > 0`, `Φ_k` is smooth on `{x ≠ 0}`, and
  `ΔΦ_k + k²Φ_k = 0` there.
- **Low dimensions** (`helmholtzKernel_eq_of_finrank_two`, `helmholtzKernel_eq_of_finrank_one`):
  `Φ_k(x) = e^(ik|x|)/(4π|x|)` if `d = 3`, and `Φ_k(x) = (i/4) H⁽¹⁾_0(k|x|)` if `d = 2`, for
  `x ≠ 0`.
- **Behaviour at the origin** (`tendsto_helmholtzKernel_nhds_zero`): as `x → 0`,
  `|x|^(d−1) Φ_k(x) → 0` and `|x|^(d−1) ∂_r Φ_k(x) → −1/|S^(d−1)|`. Both `Φ_k` and `∇Φ_k` are
  locally integrable.
- **Comparison with the Newtonian kernel** (`norm_iteratedFDeriv_helmholtzKernel_sub_le`): let `Φ_N`
  (`newtonKernel`) be the Newtonian kernel of `−Δ` (PDE §3.4), `Γ(d/2 − 1)/(4π^(d/2)) |x|^(2−d)` for
  `d ≥ 3` and `−(2π)⁻¹ log |x|` for `d = 2`. There is `C` with
  `‖D^j(Φ_k − Φ_N)(x)‖ ≤ C (1 + |x|^(4−d−j)) (1 + |log |x||)` for `0 < |x| ≤ 1` and
  `j = 0, 1, 2, 3`. For `d = 2, 3`, `Φ_N` is BIE's `laplaceKernel`
  (`newtonKernel_eq_laplaceKernel`), written `Φ_0`, and for `j ≤ 2` the kernels of `D^j(Φ_k − Φ_0)`
  are weakly singular on surfaces in the sense of BoundaryIntegralEquationsAndBoundaryElements §2.3.
  In every dimension `D²(Φ_k − Φ_N)` is locally integrable.
- **The distributional equation** (`integral_helmholtzKernel_mul_helmholtz`): for every smooth
  compactly supported `φ`, `∫ Φ_k(x) (Δφ(x) + k²φ(x)) dx = −φ(0)`.

Route. Write `Φ_k(x) = f(|x|)` with `f(r) = c r^(−ν) H⁽¹⁾_ν(kr)` and `c = (i/4)(k/(2π))^ν`.

1. For a radial function, `Δ(f ∘ |·|) = f″ + ((d − 1)/r) f′` and `d − 1 = 2ν + 1`. The
   function `r^(−ν) 𝒞_ν(kr)` solves `w″ + ((2ν + 1)/r) w′ + k²w = 0` for every cylinder function
   `𝒞_ν`; this is SpecialFunctionsBessel's transformed equation.
2. The leading term `H⁽¹⁾_ν(z) ∼ −(i/π) Γ(ν) (z/2)^(−ν)` for `ν > 0`, and
   `H⁽¹⁾_0(z) ∼ (2i/π) log z`, give `Φ_k(x) ∼ Γ(d/2 − 1)/(4π^(d/2)) |x|^(2−d)` for `d ≥ 3`, and
   `Φ_k(x) ∼ −(2π)⁻¹ log |x|` in the plane. These are the Newtonian kernels with `−ΔΦ_0 = δ`, and
   they give the limits at the origin.
3. The comparison is read off the series of SpecialFunctionsBessel §§2.1–2.2. In `ℝ³`,
   `Φ_k − Φ_0 = (e^(ik|x|) − 1)/(4π|x|) = Σ_(m≥1) (ik)^m |x|^(m−1)/(4π m!)`. In `ℝ²`, the
   Frobenius expansion of `H⁽¹⁾_0` makes `Φ_k − Φ_0` a constant plus a convergent series in
   `|x|²` and `|x|² log |x|`. In general, after the leading term the series of
   `r^(−ν) Y_ν(kr)` proceeds by powers `r^(2−2ν+2m)`, times `log r` when `ν` is an integer.
4. The distributional equation is Green's second identity on `{ε < |x| < R}` with the two limits
   at the origin.

*Needs:* SpecialFunctionsBessel §§1.1, 1.7, 2.1, 2.2; BoundaryIntegralEquationsAndBoundaryElements
§§2.2, 2.3; PDE §3.4; GeometricMeasureTheory §6.2.

**Checks.**

- `d = 3`: `(i/4)(k/(2πr))^(1/2) H⁽¹⁾_(1/2)(kr)` with
  `H⁽¹⁾_(1/2)(z) = −i (2/(πz))^(1/2) e^(iz)` gives
  `(1/4) (k/(2πr) · 2/(πkr))^(1/2) e^(ikr) = e^(ikr)/(4πr)`.
- `d = 4`: `Φ_k(x) ∼ 1/(4π²|x|²)`, and `Γ(1)/(4π²) = 1/(4π²)` is the Newtonian constant
  `1/((d − 2)|S³|) = 1/(2 · 2π²)`.
- Negative control: `(i/4)(k/(2π|x|))^ν J_ν(k|x|)` solves the same equation on `{x ≠ 0}`, but
  it is smooth at `0`. The distributional equation then gives `0` in place of `−φ(0)`, so the
  `Y`-part carries the point source.

### 1.2 Green's formulas, the interior representation and analyticity

- **Spheres** (`integral_boundaryMeasure_ball`): for `R > 0` and continuous `f`,
  `∫ f d(boundaryMeasure B_R) = R^(d−1) ∫ f(Rω) dσ(ω)`.
- **Green's identities** (`green_first_interior`, `green_second_interior`): let `D` be a bounded
  `C²` domain and `u`, `w` solutions of the Helmholtz equation in `D`. Assume `u` has boundary
  values `f_u` and normal derivative `g_u` in the sense of uniform convergence, and `w` has `f_w`,
  `g_w`. Then `∇u ∈ L²(D)`, `∫_D (∇ū·∇w − k² ū w) = ∫_∂D f̄_u g_w ds`, and
  `∫_∂D (f_u g_w − f_w g_u) ds = 0`. Both identities hold for `k = 0` as well.
- **Exterior Green identities** (`green_first_exterior`): let `D` be a bounded `C²` domain with
  `closure D ⊆ B_R`, and `u` a solution in `(closure D)ᶜ` with boundary data `f`, `g` in the
  sense of uniform convergence. Then `∇u ∈ L²(B_R ∖ closure D)` and
  `∫_(B_R ∖ closure D) (|∇u|² − k²|u|²) = ∫_(S_R) ū ∂_r u ds − ∫_∂D f̄ g ds`.
- **Interior representation** (`helmholtz_representation_interior`): under the hypotheses of the
  identities, for `x ∈ D`,
  `u(x) = ∫_∂D (g(y) Φ_k(x − y) − f(y) ∂_(ν(y)) Φ_k(x − y)) ds(y)`, and the right side is `0`
  for `x ∉ closure D`.
- **Analyticity** (`analyticOnNhd_of_helmholtz`): a `C²` solution of the Helmholtz equation on an
  open set is real-analytic there.

Route.

- **Spheres.** For `R = 1` this is Tau Ceti's
  `TauCeti.toSphere_volume_eq_comap_euclideanHausdorffMeasure`: `σ` is the `(d − 1)`-dimensional
  Euclidean Hausdorff measure of the unit sphere, the frontier of `B_1`. The dilation `x ↦ Rx`
  maps `S_1` onto `S_R` and multiplies that Hausdorff measure by `R^(d−1)`.
- **Green's identities.** For small `h > 0` the parallel set `D_h = {x ∈ D : dist(x, ∂D) > h}` is a
  `C¹` domain. Its boundary is the image of `y ↦ y − hν(y)`, a `C¹` map of `∂D` whose Jacobian tends
  to `1` uniformly, and the normal of `∂D_h` at `y − hν(y)` is `ν(y)`. This follows from the normal
  estimates of BoundaryIntegralEquationsAndBoundaryElements §2.1, since `ν` is `C¹` on a `C²`
  boundary.
  - On `D_h` the field `ū ∇w` is `C¹` up to the boundary, and the divergence theorem
    (BoundaryIntegralEquationsAndBoundaryElements §1.4, GeometricMeasureTheory §6.2) gives the
    identities on `D_h`.
  - As `h → 0`, the uniform convergence of the data passes to the boundary terms.
  - The volume terms converge by monotone convergence applied to `|∇u|²`, since
    `∫_(D_h) |∇u|² = ∫_(∂D_h) ū ∂_ν u + k² ∫_(D_h) |u|²` stays bounded.
- **Representation.** The second identity on `D ∖ closure (ball x ε)` with `w = Φ_k(x − ·)`, and
  the limits of 1.1 as `ε → 0`. For `x ∉ closure D`, `Φ_k(x − ·)` is a solution on all of `D`
  and the second identity gives `0`.
- **Analyticity.** Represent `u` on a small ball `B ⋐ U` by the interior formula. The kernel
  `(x, y) ↦ Φ_k(x − y)` is real-analytic for `x ≠ y`, because `H⁽¹⁾_ν` is holomorphic on the
  slit plane and `|x − y|` is analytic off the diagonal. It extends holomorphically in `x` to a
  complex neighbourhood of `closure (ball x₀ ρ)`, uniformly in `y ∈ ∂B`, so the integral does too.

For `d = 3` and `u` of class `C²` near `closure D`, the interior representation coincides with
the Helmholtz–Kirchhoff formula of ScalarDiffractionAndFourierOptics, which assumes a divergence
theorem on the domain instead of a `C²` boundary.

*Needs:* 1.1; BoundaryIntegralEquationsAndBoundaryElements §§1.4, 2.1; GeometricMeasureTheory §6.2.

**Checks.**

- `D = B_1 ⊂ ℝ³`, `u(y) = sin(k|y|)/(k|y|)`, `x = 0`. The data are `f = sin k/k` and
  `g = cos k − sin k/k`, and `Φ_k(−y) = e^(ik)/(4π)`, `∂_ν Φ_k(−y) = (ik − 1) e^(ik)/(4π)` on `S_1`.
  The formula gives
  `e^(ik)(cos k − sin k/k) − (ik − 1)e^(ik) sin k/k = e^(ik)(cos k − i sin k) = 1`.
- Negative control: `u` must solve the equation in all of `D`. For `u = Φ_k(· − z)` with
  `z ∈ D`, a solution on `D ∖ {z}`, Green's second identity on `D` minus small balls about `x`
  and `z` gives the right side of the representation as `u(x) − Φ_k(z − x)`. Since `Φ_k` is even,
  this is `0` at every `x ∈ D ∖ {z}`, not `u(x)`.

### 1.3 Radiation and the exterior representation

- **Definition** (`IsRadiating`): the Sommerfeld condition of the conventions, as a limit along
  `cocompact`.
- **The kernel radiates** (`isRadiating_helmholtzKernel_sub`): for every compact `K`,
  `x ↦ Φ_k(x − y)` and its derivatives `x ↦ ∂^β_y Φ_k(x − y)` of order `|β| ≤ 2` are radiating,
  uniformly in `y ∈ K`.
  Moreover `|x|^((d−1)/2) |Φ_k(x − y)|` is bounded for `|x| ≥ 2 sup_K |y| + 1`, uniformly in `y`.
- **Mean square on spheres** (`integral_sphere_radiating`): let `u` be a radiating solution in
  `{|x| > R₀}`. Then `Im ∫_(S_r) ū ∂_r u ds` does not depend on `r > R₀`;
  `∫_(S_r) (|∂_r u|² + k²|u|²) ds = ∫_(S_r) |∂_r u − iku|² ds + 2k Im ∫_(S_r) ū ∂_r u ds`; and
  `∫_(S_r) |u|² ds` is bounded as `r → ∞`.
- **Exterior representation** (`helmholtz_representation_exterior`): let `D` be a bounded `C²`
  domain and `u` a radiating solution in `(closure D)ᶜ` with boundary data `f`, `g` in the sense
  of uniform convergence. Then for `x ∉ closure D`,
  `u(x) = ∫_∂D (f(y) ∂_(ν(y)) Φ_k(x − y) − g(y) Φ_k(x − y)) ds(y)`, and the right side is `0`
  for `x ∈ D`.

Route.

- **The kernel.** The kernel claims follow from Bessel's large-argument expansions with
  derivatives, applied with `|x − y| = |x| − x̂·y + O(1/|x|)` uniformly in `y ∈ K`.
- **Constancy.** The imaginary part is constant by the exterior identity of 1.2 on
  `B_r ∖ closure B_(r′)`, whose volume term is real.
- **The identity.** The pointwise identity
  `|∂_r u − iku|² = |∂_r u|² + k²|u|² − 2k Im(ū ∂_r u)`, integrated over `S_r`.
- **Boundedness.** The radiation condition makes `∫_(S_r) |∂_r u − iku|² → 0`, since `S_r` has
  area `r^(d−1) |S^(d−1)|`.
- **Representation.** Apply the interior representation to `B_r ∖ closure D`. On `S_r`, split
  `u ∂_r Φ − Φ ∂_r u = u (∂_r Φ − ikΦ) − Φ (∂_r u − iku)` and apply Cauchy–Schwarz with the
  bounded mean square. Both terms tend to `0` (Colton–Kress 2019, Theorem 2.5, in `ℝ³`).

*Needs:* 1.1, 1.2; SpecialFunctionsBessel §6.1.

**Checks.**

- `u = Φ_k`: `∂_r Φ_k − ikΦ_k = O(|x|^(−(d+1)/2))`, which is `o(|x|^(−(d−1)/2))`; in `ℝ³` it is
  exactly `−Φ_k/|x|`.
- Negative control: the incoming wave `Φ̄_k` solves the same equation off `0`, but
  `|x|^((d−1)/2) (∂_r Φ̄_k − ikΦ̄_k) = −2ik γ̄_d e^(−ik|x|) + o(1)`, which does not tend to `0`.
  It is not radiating.

### 1.4 The far-field pattern

- **Definition** (`farField`): `u_∞(ω) = lim_(r→∞) r^((d−1)/2) e^(−ikr) u(rω)` for unit `ω`, by
  `limUnder`.
- **Kernel asymptotics** (`helmholtzKernel_sub_isBigO`): uniformly in `y` in a compact set,
  `Φ_k(x − y) = γ_d e^(ik|x|) |x|^(−(d−1)/2) (e^(−ik x̂·y) + O(1/|x|))`. The same holds for every
  derivative `∂_y^β Φ_k(x − y)` with `∂_y^β e^(−ik x̂·y)`.
- **The far field of a radiating solution** (`farField_isBigO`): let `u` be a radiating solution in
  `{|x| > R₀}`. The limit defining `u_∞` exists, and
  `u(x) = e^(ik|x|) |x|^(−(d−1)/2) (u_∞(x̂) + O(1/|x|))` uniformly in `x̂`. For every `R > R₀`,
  `u_∞(x̂) = γ_d ∫_(S_R) (u(y) ∂_(r) e^(−ik x̂·y) − ∂_r u(y) e^(−ik x̂·y)) ds(y)`. Under the
  hypotheses of the exterior representation, the same formula holds with `∂D`, `f`, `g` and
  `∂_ν` in place of `S_R`, `u`, `∂_r u` and `∂_r` (`farField_eq_integral_frontier`).
- **Derivatives** (`farField_fderiv`): for such `u` and a vector `v`, the derivative `∂_v u` is a
  radiating solution with far field `ik (ω·v) u_∞(ω)`, and
  `∂_v u(x) − ik (x̂·v) u(x) = O(|x|^(−(d+1)/2))` uniformly in `x̂`.

Route. Insert the kernel asymptotics into the exterior representation of 1.3, with `B_R` as the
domain. For the derivatives, differentiate the representation under the integral: on the kernels
`∂_x = −∂_y`, and the asymptotics of the second derivatives in `y` give the far field and the
bound. `∂_v u` solves the equation by analyticity (1.2), and it is radiating because the kernels
`∂^β_y Φ_k(x − y)` with `|β| ≤ 2` are (1.3). The kernel
asymptotics are Bessel's expansion of `H⁽¹⁾_ν` at the leading order, with
`(i/4)(k/(2π))^ν (2/(πk))^(1/2) e^(−iπ(2ν+1)/4) = γ_d`.

*Needs:* 1.2, 1.3; SpecialFunctionsBessel §6.1.

**Checks.**

- `γ_3 = 1/(4π)` from `Φ_k(x − y) = e^(ik|x−y|)/(4π|x−y|)`, and `γ_2 = e^(iπ/4)/√(8πk)` from
  `H⁽¹⁾_0(z) ∼ (2/(πz))^(1/2) e^(i(z − π/4))`. The general constant agrees with both.
- The far field of `Φ_k(· − y)` is `γ_d e^(−ik x̂·y)`.
- Negative control: the plane wave `e^(ik x·θ)` solves the equation but is not radiating, and
  `r^((d−1)/2) e^(−ikr) e^(ikr ω·θ)` has no limit for `ω ≠ θ`. The far field is defined for
  radiating solutions only.

### Dependencies

SpecialFunctionsBessel §§1.1, 1.7, 2.1, 2.2, 6.1; BoundaryIntegralEquationsAndBoundaryElements
§§1.4, 2.1, 2.2, 2.3; GeometricMeasureTheory §6.2; PDE §3.4.

## Layer 2: radiating solutions outside a ball

### 2.1 Spherical wave functions

A **solid harmonic of degree `l`** (`IsSolidHarmonic`) is a smooth `p : Ambient E → ℂ` with `Δp = 0`
and `p(t x) = t^l p(x)` for all real `t`. These are the complexified spaces `H_l` of
SpecialFunctionsHigherSpheres §2.2, transported by a linear isometry onto `Ambient E`.

- **Definitions** (`sphericalWave`, `regularWave`): `v_(l,p)(x) = |x|^(−l−ν) H⁽¹⁾_(l+ν)(k|x|) p(x)`
  for `x ≠ 0`, and `0` at the origin; `w_(l,p)(x) = |x|^(−l−ν) J_(l+ν)(k|x|) p(x)` for `x ≠ 0`,
  extended to the origin through the entire form `(k/2)^μ Σ_m (−(k|x|/2)²)^m/(m! Γ(μ + m + 1))`
  of `|x|^(−μ) J_μ(k|x|)`, `μ = l + ν` (Mathlib `Complex.besselJ_def`).
- **Outgoing waves** (`sphericalWave_helmholtz`): `v_(l,p)` solves the Helmholtz equation on
  `{x ≠ 0}`, is radiating, and has far field `(2/(πk))^(1/2) e^(−iπ(2l+d−1)/4) p(ω)`.
- **Regular waves** (`regularWave_helmholtz`): `w_(l,p)` is smooth on `Ambient E` and solves the
  Helmholtz equation everywhere.

Route.

- **The equation.** For radial `f`, `Δ(f p) = p (f″ + ((d − 1 + 2l)/r) f′)` by Euler's identity
  `x·∇p = l p`. For `f = r^(−μ) 𝒞_μ(kr)` with `μ = l + ν`, `2μ + 1 = d − 1 + 2l`, which is
  SpecialFunctionsBessel's transformed equation.
- **Smoothness of `w_(l,p)`.** `z^(−μ) J_μ(z)` is an entire function of `z²`, by Mathlib's
  definition `Complex.besselJ_def`, `J_μ(z) = (z/2)^μ ₀F̃₁(μ + 1; −z²/4)`.
- **Far field.** On `|x| = r`, `v_(l,p)(rω) = r^(−ν) H⁽¹⁾_(l+ν)(kr) p(ω)`, and the leading
  term of Hankel's expansion gives the far field; the radiation condition follows from the
  expansion with derivatives.

*Needs:* Mathlib `Complex.besselJ_def`; SpecialFunctionsBessel §§1.7, 6.1;
SpecialFunctionsHigherSpheres §2.2.

**Checks.**

- `d = 3`, `p` of degree `n`: `v = (2k/π)^(1/2) h⁽¹⁾_n(k|x|) p(x̂)`. The far field
  `(2/(πk))^(1/2) i^(−n−1) p` divided by `(2k/π)^(1/2)` is `i^(−n−1) p/k`, the far field of
  `h⁽¹⁾_n(k|x|) p(x̂)` in Colton–Kress (2019), §2.4.
- `d = 2`, `p = (x₁ + i x₂)^l`: `v = H⁽¹⁾_l(kr) e^(ilθ)`, and
  `w_(l,p)(x) = J_l(k|x|) ((x₁ + i x₂)/|x|)^l`, whose equation is Tau Ceti's
  `TauCeti.laplacian_cylindricalWave` after a linear isometry onto `EuclideanSpace ℝ (Fin 2)`.
- Negative control: `|x|^(−l−ν) Y_(l+ν)(k|x|) p(x)` solves the equation off `0` but its far field
  does not exist. It is `(H⁽¹⁾ − H⁽²⁾)/(2i)` in the radial factor, a combination of an outgoing
  and an incoming wave.

### 2.2 Expansion outside a ball

- **Outside a ball** (`hasSum_sphericalWave_of_isRadiating`): let `u` be a radiating solution in
  `{|x| > R₀}`. There are solid harmonics `p_l` of degree `l` such that `u = Σ_l v_(l,p_l)`. The
  series converges absolutely and uniformly on `{|x| ≥ R}` for every `R > R₀`, and so does every
  series of derivatives. The `p_l` are unique: on `S_r` the `H_l`-component of `u(r·)` is
  `r^(−ν) H⁽¹⁾_(l+ν)(kr) p_l`. The far field is
  `u_∞ = Σ_l (2/(πk))^(1/2) e^(−iπ(2l+d−1)/4) p_l` on the unit sphere, absolutely and uniformly.
- **Inside a ball** (`hasSum_regularWave_of_helmholtz`): a solution in `B_R` is `Σ_l w_(l,q_l)`
  with solid harmonics `q_l`, converging absolutely and uniformly on compact subsets of `B_R`, with
  every series of derivatives.
- **The uniform bound** (`norm_besselJ_mul_hankelH1_le`,
  `norm_iteratedFDeriv_besselJ_mul_hankelH1_le`,
  `norm_iteratedFDeriv_regularizedHGFun_mul_hankelH1_le`). For `0 < v₀ < u₀`
  there is `C` such that `|J_(ν+m)(v) H⁽¹⁾_(ν+m)(u)| ≤ C (v₀/u₀)^m` for every `m`, `0 ≤ v ≤ v₀`
  and `u ≥ u₀`. For `0 < v₁ ≤ v₀`, every derivative of order `j` in `u` and `v` on
  `v₁ ≤ v ≤ v₀` satisfies the same bound with `C_j (1 + m)^j` in place of `C`. The function
  `v^(−ν−m) J_(ν+m)(v) = 2^(−ν−m) ₀F̃₁(ν + m + 1; −v²/4)` is an entire function of `v²`
  (Mathlib `Complex.besselJ_def`), and the derivatives of order `j` of
  `v^(−ν−m) J_(ν+m)(v) H⁽¹⁾_(ν+m)(u)` on `0 ≤ v ≤ v₀`, `u ≥ u₀` are at most
  `C_j (1 + m)^j u₀^(−m)`; Suggested.lean states this for `₀F̃₁` with the bound
  `C_j (1 + m)^j (2/u₀)^m`. The derivatives of `J_(ν+m)(v)` itself of order above `ν + m` are
  unbounded near `v = 0` when `ν` is not an integer.

Route.

- **Representation.** Represent `u` on `{R′ < |x| < R″}` by the formulas of 1.2–1.3. The sphere
  `S_(R″)` drops out as `R″ → ∞` by radiation, and `S_(R′)` remains.
- **Addition theorems.** Expand `Φ_k(x − y)` for `|y| = R′ < |x|`.
  - For `d ≥ 3` use Gegenbauer's addition theorem for `H⁽¹⁾_ν`
    (SpecialFunctionsBessel §4.3, `hasSum_hankelH1_gegenbauer`) with `u = k|x|`, `v = k|y|`,
    `cos α = x̂·ŷ`, and the Gegenbauer index `ν`.
  - For `d = 2` use Graf's addition theorem (SpecialFunctionsBessel §4.2).
  - `∇_y Φ_k(x − y)` is expanded by differentiating the series in `v`, where it is holomorphic.
- **Projection.** By SpecialFunctionsHigherSpheres, `C^(ν)_m(x̂·ŷ)` is a multiple of the zonal
  polynomial `ω_(d,m)(x̂·ŷ)` (Conventions there). The zonal polynomial is the reproducing kernel
  of `H_m` (SpecialFunctionsHigherSpheres §4.1), so integrating in `y` over `S_(R′)` produces
  `v_(m,p_m)`.
- **The uniform bound.** `|J_μ(v)| ≤ (v/2)^μ/Γ(μ + 1)` for `μ ≥ −1/2` (SpecialFunctionsBessel
  §6.5, DLMF 10.14.4). For `μ > 1/2`, `x(J_μ(x)² + Y_μ(x)²)` decreases (SpecialFunctionsBessel
  §6.5), so `|H⁽¹⁾_μ(u)| ≤ |H⁽¹⁾_μ(u₀)|` for `u ≥ u₀`, and `|H⁽¹⁾_μ(u₀)| ≤ C Γ(μ)(2/u₀)^μ` by the
  behaviour for large order at fixed argument (SpecialFunctionsBessel §9.2). The finitely many
  orders `μ ≤ 1/2` are bounded on `[u₀, ∞)` by the asymptotics of SpecialFunctionsBessel §6.1.
  The derivatives follow from the recurrences of SpecialFunctionsBessel §1.5, each `v`-derivative
  costing a factor `(1 + m)/v₁`. For `μ = ν + m` the series
  `₀F̃₁(μ + 1; z) = Σ_n z^n/(n! Γ(μ + 1 + n))` is at most `e^|z|/Γ(μ + 1)` in absolute value, and
  its `z`-derivative is `₀F̃₁(μ + 2; z)`, so on `[0, v₀]` the derivatives of order `j` of
  `v ↦ ₀F̃₁(μ + 1; −v²/4)` are at most `C_j/Γ(μ + 1)`; with
  `|H⁽¹⁾_μ(u₀)| ≤ C Γ(μ)(2/u₀)^μ` this gives the third clause.
- **Convergence.** With `v = kR′` and `u = k|x| ≥ kR` for `R′ < R`, the uniform bound, the bound
  `|ω_(d,m)| ≤ 1` (SpecialFunctionsHigherSpheres §4.1) and the derivative formula of the zonal
  polynomials (SpecialFunctionsHigherSpheres §3.2) give the absolute and uniform convergence on
  `{|x| ≥ R}`, with every series of derivatives.
- **Uniqueness.** The `p_l` are unique by the orthogonality of the `H_l`
  (SpecialFunctionsHigherSpheres §2.2), since `H⁽¹⁾_(l+ν)(kr) ≠ 0`.
- **Inside a ball.** The same with the roles of `x` and `y` exchanged. Now `v = k|x|` reaches `0`.
  The `x`-factor `v^(−ν) J_(ν+m)(v) C^(ν)_m(x̂·ŷ)` is `v^(−ν−m) J_(ν+m)(v)` times the solid
  harmonic `(k|x|)^m C^(ν)_m(x̂·ŷ)`, so it is smooth in `x`, and the third clause of the uniform
  bound with `u₀ = kR′` gives convergence like `(|x|/R′)^m` with every series of derivatives.

*Needs:* 1.2, 1.3, 1.4, 2.1; SpecialFunctionsBessel §§1.5, 4.2, 4.3, 6.1, 6.5, 9.2;
SpecialFunctionsHigherSpheres §§2.2, 3.1, 3.2, 4.1; Mathlib `Complex.besselJ_def`.

**Checks.**

- `u = Φ_k(· − y₀)` with `|y₀| < R₀`: for `d ≥ 3`, `p_l` is a multiple of the zonal harmonic of
  `ŷ₀`, with coefficient `(ν + l) J_(l+ν)(k|y₀|)` times explicit constants. For `d = 3` this is
  the classical
  `e^(ik|x−y|)/(4π|x−y|) = ik Σ_n (2n + 1)/(4π) h⁽¹⁾_n(k|x|) j_n(k|y|) P_n(x̂·ŷ)` for `|y| < |x|`.
- Negative control: the expansion of `Φ_k(x − y₀)` diverges at `|x| < |y₀|`, where `u` is not a
  solution. The radius `R₀` cannot be lowered past the singularities.

### 2.3 The Atkinson–Wilcox expansion in `ℝ³`

The expansion is due to Atkinson (1949) and to Wilcox (1956).

- **Theorem** (`hasSum_atkinsonWilcox`): let `d = 3` and `u` a radiating solution in
  `{|x| > R₀}`. There are smooth functions `F_m` on the unit sphere with
  `u(x) = (e^(ik|x|)/|x|) Σ_(m≥0) F_m(x̂) |x|^(−m)`, converging absolutely and uniformly on
  `{|x| ≥ R}` for every `R > R₀`, with every series of derivatives. Moreover `F_0 = u_∞`, and
  `2ikm F_m = m(m − 1) F_(m−1) + Δ_S F_(m−1)` for `m ≥ 1`. Here `Δ_S F` is the Laplacian of the
  degree-zero extension `x ↦ F(x̂)` on the unit sphere.

Route. Each `v_(n,p_n)` of 2.2 is a finite sum of this form, by the finite expansion
`h⁽¹⁾_n(z) = (e^(iz)/z) i^(−n−1) Σ_(m=0)^n (i/(2z))^m (n + m)!/(m! (n − m)!)` (DLMF 10.49.6;
SpecialFunctionsBessel §3.2). Rearranging the double series is legitimate because of the bounds of
2.2 (Colton–Kress 2019, Theorem 2.15). The recursion holds componentwise: on `H_n`,
`Δ_S = −n(n + 1)` and
`c_m = (i/(2k))^m (n + m)!/(m! (n − m)!)` satisfies `c_m/c_(m−1) = (i/(2k)) (n + m)(n − m + 1)/m`.
So `2ikm c_m = −(n + m)(n − m + 1) c_(m−1) = (m(m − 1) − n(n + 1)) c_(m−1)`.

*Needs:* 2.2; SpecialFunctionsBessel §3.2.

**Checks.**

- `u = h⁽¹⁾_1(k|x|) x̂₁ = (e^(ik|x|)/|x|) (−1/k) (1 + i/(k|x|)) x̂₁`: `F_0 = −x̂₁/k`,
  `F_1 = −i x̂₁/k²` and `F_m = 0` for `m ≥ 2`. The recursion at `m = 1`:
  `2ik(−i x̂₁/k²) = 2x̂₁/k = Δ_S(−x̂₁/k) = 2x̂₁/k`. At `m = 2`: `0 = 2F_1 + Δ_S F_1 = 0`.
- Negative control: the incoming `u = h⁽²⁾_0(k|x|) = i e^(−ik|x|)/(k|x|)` has no expansion of
  this form, since `|x| e^(−ik|x|) u = (i/k) e^(−2ik|x|)` is not a power series in `1/|x|`.

### 2.4 Karp's expansion in `ℝ²`

Fix a unit vector `e ∈ E` (so `finrank ℝ E = 1`) and polar coordinates
`x = (r cos θ, r sin θ e)` (`polar`).

- **Theorem** (`hasSum_karp`): let `d = 2` and `u` a radiating solution in `{|x| > R₀}`. There
  are smooth `2π`-periodic `F_l`, `G_l` with
  `u = H⁽¹⁾_0(kr) Σ_(l≥0) F_l(θ) r^(−l) + H⁽¹⁾_1(kr) Σ_(l≥0) G_l(θ) r^(−l)`. Both series converge
  absolutely and uniformly on `{r ≥ R}` for every `R > R₀`, with every series of derivatives. The
  coefficients satisfy
  - `2k(l + 1) G_(l+1) = l² F_l + F_l″`;
  - `2k(l + 1) F_(l+1) = −(l + 1)² G_l − G_l″`;
  - `F_0(θ) = (πk/2)^(1/2) e^(iπ/4) (u_∞(θ) + u_∞(θ + π))/2`;
  - `G_0(θ) = (πk/2)^(1/2) e^(iπ/4) (u_∞(θ + π) − u_∞(θ))/(2i)`.

Route (own; the expansion is Karp's (1961)).

1. By 2.2, `u = Σ_n c_n H⁽¹⁾_n(kr) e^(inθ)`. The recurrence of SpecialFunctionsBessel §1.5
   writes `H⁽¹⁾_n = R_n(1/(kr)) H⁽¹⁾_0 + S_n(1/(kr)) H⁽¹⁾_1` with Lommel polynomials `R_n`, `S_n`.
   Their constant terms are `cos(nπ/2)` and `sin(nπ/2)`. Regrouping gives the form, convergent by
   the bounds of 2.2.
2. Write `a = H⁽¹⁾_0(kr)` and `b = H⁽¹⁾_1(kr)`, with `a′ = −kb` and `b′ = ka − b/r`. The
   Helmholtz equation for `aA + bB` is `a·(I) + b·(II) = 0` with
   - (I) `A_rr + A_r/r + A_θθ/r² + 2k B_r`;
   - (II) `B_rr − B_r/r + B/r² + B_θθ/r² − 2k A_r`.

   Since `H⁽¹⁾_1/H⁽¹⁾_0` is not meromorphic at infinity, (I) = (II) = 0. Inserting the series
   gives the recursion.
3. The leading terms give
   `u_∞ = (2/(πk))^(1/2) e^(−iπ/4) (F_0 − i G_0)`. Here `F_0` is even and `G_0` odd under
   `θ ↦ θ + π`, by the parity of `cos(nπ/2)` and `sin(nπ/2)` in `n`.

*Needs:* 2.2; SpecialFunctionsBessel §1.5.

**Checks.**

- `u = H⁽¹⁾_0(kr)`: `F_0 = 1`, all other coefficients `0`. The formula gives
  `F_0 = (πk/2)^(1/2) e^(iπ/4) (2/(πk))^(1/2) e^(−iπ/4) = 1`.
- `u = H⁽¹⁾_1(kr) e^(iθ)`: `G_0 = e^(iθ)`, and `F_1 = −(G_0 + G_0″)/(2k) = 0`.
- `u = H⁽¹⁾_2(kr) e^(2iθ) = e^(2iθ) ((2/(kr)) H⁽¹⁾_1 − H⁽¹⁾_0)`: `F_0 = −e^(2iθ)` and
  `G_1 = (0 · F_0 + F_0″)/(2k) = (2/k) e^(2iθ)`, with `F_2 = −(4G_1 + G_1″)/(4k) = 0`.
- Negative control: dropping `H⁽¹⁾_1` and expanding in `H⁽¹⁾_0` alone fails already for
  `H⁽¹⁾_1(kr) e^(iθ)`, since `H⁽¹⁾_1/H⁽¹⁾_0` has no expansion in powers of `1/r`.

### Dependencies

Layer 1; SpecialFunctionsBessel §§1.5, 1.7, 3.2, 4.2, 4.3, 6.1, 6.5, 9.2;
SpecialFunctionsHigherSpheres §§2.2, 3.1, 3.2, 4.1; Mathlib `Complex.besselJ_def`.

## Layer 3: Rellich's lemma and uniqueness

### 3.1 Rellich's lemma

- **Rellich's lemma** (`eq_zero_of_tendsto_integral_sphere`): let `u` be a `C²` solution in
  `{|x| > R₀}` with `∫_(S_r) |u|² ds → 0` as `r → ∞`. Then `u = 0` on `{|x| > R₀}`. No
  radiation condition is assumed.
- **On a connected exterior** (`eq_zero_of_isPreconnected`): the same conclusion holds on every
  connected open set `U ⊇ {|x| > R₀}` on which `u` is a solution, by analyticity (1.2).
- **The far field determines the field** (`eq_zero_of_farField_eq_zero`): a radiating solution in
  `{|x| > R₀}` with `u_∞ = 0` vanishes there.

Route (own, in every dimension; the lemma is Rellich's (1943), and Colton–Kress (2019),
Chapter 2, prove it in `ℝ³`).

1. Fix a solid harmonic `p` of degree `l` and let `a(r) = ∫ u(rω) p̄(ω) dσ(ω)`. Green's second
   identity (1.2) on `{r₁ < |x| < r₂}` with `u` and the regular and singular waves
   `|x|^(−l−ν) J_(l+ν)(k|x|) p̄(x)` and `|x|^(−l−ν) Y_(l+ν)(k|x|) p̄(x)` (2.1) shows that two
   Wronskian expressions in `a` are constant. Hence
   `a(r) = r^(−ν) (α J_(l+ν)(kr) + β Y_(l+ν)(kr))` for constants `α`, `β`.
2. By Cauchy–Schwarz, `r^(d−1) |a(r)|² ≤ C ∫_(S_r) |u|² → 0`. By SpecialFunctionsBessel §6.2,
   `r^(d−1) |a(r)|² = (2/(πk)) |α cos ω_r + β sin ω_r|² + o(1)` with `ω_r = kr − (l + ν)π/2 − π/4`.
   A trigonometric polynomial in `kr` with complex coefficients tends to `0` only if `α = β = 0`.
3. So every `H_l`-component of `u(r·)` vanishes, and `u = 0` by completeness
   (SpecialFunctionsHigherSpheres §2.2).
4. For the far field, `∫_(S_r) |u|² = ∫ |u_∞|² dσ + O(1/r)` by 1.4.

*Needs:* 1.2, 1.4, 2.1; SpecialFunctionsBessel §§1.4, 6.2; SpecialFunctionsHigherSpheres §2.2.

**Checks.**

- `u = sin(k|x|)/|x|` in `ℝ³` solves the equation off `0` with `∫_(S_r) |u|² = 4π sin²(kr)`,
  which does not tend to `0`. Indeed `u` is not `0`.
- Negative control: for `k = 0` the lemma fails: `u = 1/|x|²` in `ℝ⁴` is harmonic with
  `∫_(S_r) |u|² = 2π² r³ r^(−4) → 0`. The hypothesis `k > 0` is used in step 2.

### 3.2 Uniqueness for exterior problems

- **Theorem** (`eq_zero_of_im_integral_le`): let `D` be an obstacle with a `C²` boundary and `u` a
  radiating solution in `(closure D)ᶜ` with boundary data `f`, `g` in the sense of uniform
  convergence. If `Im ∫_∂D f̄ g ds ≤ 0`, then `u = 0`.
- **Dirichlet, Neumann, impedance** (`eq_zero_of_exterior_neumann`,
  `eq_zero_of_exterior_impedance`): in particular `u = 0` if `g = 0`, or if `g + iλf = 0` with
  `λ ≥ 0` continuous. If `f = 0`, see 3.3, which removes the hypothesis on `g`.

Route. Combine 1.2 and 1.3: `Im ∫_(S_r) ū ∂_r u = Im ∫_∂D f̄ g ≤ 0`, so
`k² ∫_(S_r) |u|² ≤ ∫_(S_r) |∂_r u − iku|² → 0`. Then apply 3.1 on the connected exterior. For the
impedance condition, `Im ∫ f̄ g = −∫ λ |f|² ≤ 0`.

*Needs:* 1.2, 1.3, 3.1.

**Checks.**

- Negative control: without the radiation condition uniqueness fails. For `D = B_1 ⊂ ℝ³`,
  `u = sin(k(|x| − 1))/|x|` solves the equation, vanishes on `S_1`, has a uniform normal
  derivative `k`, and is not `0`. It is `(e^(ik(r−1)) − e^(−ik(r−1)))/(2ir)`, which is not
  radiating.
- Negative control: the impedance case needs `λ ≥ 0` for the argument. For `D = B_1 ⊂ ℝ³` the
  radiating `u = h⁽¹⁾_0(k|x|)` satisfies `∂_r u + iλu = 0` on `S_1` with `λ = −k − i`. Its real
  part `−k` is negative, so `Im ∫ f̄ g = k ∫ |f|² > 0`. The hypothesis `λ ≥ 0` excludes it.

### 3.3 Boundary regularity and the Dirichlet problem

- **Regularity** (`exists_extension_of_eq_zero_on_frontier`): let `D` be a bounded `C²` domain and
  `U` either `D` or `(closure D)ᶜ`. Let `u` be a `C²` solution in `U`, continuous on `closure U`,
  with `u = 0` on `∂D`. Then `u` and `∇u` extend continuously to `closure U` near `∂D`. In
  particular `u` has boundary values `0` and a normal derivative in the sense of uniform
  convergence.
- **Exterior Dirichlet uniqueness** (`eq_zero_of_exterior_dirichlet`): if `D` is moreover an
  obstacle, so that `(closure D)ᶜ` is connected, a radiating solution in `(closure D)ᶜ`,
  continuous on its closure and `0` on `∂D`, is `0`.

Route (own).

1. Take `B_R ⊇ closure D` and a smooth cut-off `χ` equal to `1` near `∂D` and `0` near `S_R`, and
   work with real and imaginary parts.
2. `w = χu` is continuous on the closure of `Ω = U ∩ B_R`, `0` on `∂Ω`, and
   `−Δw = k²χu − 2∇χ·∇u − uΔχ =: F` is bounded. On the support of `∇χ`, `u` is smooth.
3. `Ω` is a bounded `C^{1,1}` domain. Take `p > d`. By PDE §5.7 there is
   `v ∈ W^{2,p}(Ω) ∩ W^{1,p}_0(Ω)` with `−Δv = F`, and `v` is `C^{1,1−d/p}` up to the boundary by
   the embedding of PDE §1.4.
4. `w − v` is weakly harmonic, hence harmonic by Weyl's lemma (PDE §3.1), and continuous on
   `closure Ω`. It is `0` on `∂Ω`,
   because `v` has zero trace and a continuous function has its restriction as trace (PDE §1.6).
   The weak maximum principle (PDE §3.2) gives `w = v`.
5. Uniqueness: by the first part, 3.2 applies with `f = 0`.

*Needs:* 3.2; PDE §§1.4, 1.6, 3.1, 3.2, 5.7; BoundaryIntegralEquationsAndBoundaryElements §2.1.

**Checks.**

- `D = B_1 ⊂ ℝ³`, `u = sin(k(|x| − 1))/|x|` on `{|x| > 1}`: `u = 0` on `S_1` and
  `∂_r u(1 + h) → k` uniformly, as the first part asserts.
- Negative control: a Lipschitz boundary is not enough. In the planar sector `0 < θ < 3π/2`, the
  solution `J_(2/3)(kr) sin(2θ/3)` vanishes on both edges, and its gradient behaves like
  `r^(−1/3)` at the vertex. So the first part fails at the corner of that Lipschitz domain.

### Dependencies

Layers 1–2; SpecialFunctionsBessel §§1.4, 6.2; SpecialFunctionsHigherSpheres §2.2; PDE §§1.4,
1.6, 3.1, 3.2, 5.7; BoundaryIntegralEquationsAndBoundaryElements §2.1.

## Layer 4: Helmholtz layer potentials on twice continuously differentiable boundaries

Throughout this layer `d = 2` or `d = 3`, and `D` is a bounded domain of class `C²` in BIE's sense.
Densities are continuous complex functions on `∂D`, and integrals over `∂D` are against
`boundaryMeasure D`. Colton–Kress (1983), Chapter 2, treat these potentials in `ℝ³`.

### 4.1 The potentials, radiation and far fields

- **Definitions** (`helmholtzSingleLayer`, `helmholtzDoubleLayer`,
  `helmholtzAdjointDoubleLayer`): `S_k φ`, `D_k φ` and `K'_k φ` of the conventions, on the whole
  space.
- **Off the boundary** (`helmholtz_layerPotentials`): for a continuous density, `S_k φ` and
  `D_k φ` are smooth solutions of the Helmholtz equation on `Ambient E ∖ ∂D`, and both are
  radiating.
- **Far fields** (`farField_layerPotentials`): with `ω` a unit vector,
  - `(S_k φ)_∞(ω) = γ_d ∫_∂D e^(−ik ω·y) φ(y) ds(y)`;
  - `(D_k φ)_∞(ω) = −ik γ_d ∫_∂D (ν(y)·ω) e^(−ik ω·y) φ(y) ds(y)`.
- **The single layer is continuous** (`continuous_helmholtzSingleLayer`): `S_k φ` is continuous
  on `Ambient E`.

Route.

- **Off the boundary.** The kernel and its derivatives are smooth and bounded for `x` in a
  compact set away from `∂D`, so the potentials may be differentiated under the integral, and
  1.1 gives the equation.
- **Radiation and far fields.** The uniform statements of 1.3 and 1.4 about `Φ_k(x − y)` and
  `∇_y Φ_k(x − y)`, for `y` in the compact set `∂D`, pass under the integral.
- **Continuity.** `S_k φ − S_0 φ` has the kernel `Φ_k − Φ_0`, which is bounded on bounded sets by
  the comparison of 1.1 (`j = 0`); BoundaryIntegralEquationsAndBoundaryElements §2.2 gives the
  continuity of `S_0 φ`.

*Needs:* 1.1, 1.3, 1.4; BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.2.

**Checks.**

- Unit sphere in `ℝ³`, `φ = 1`: from the expansion of 2.2,
  `S_k 1 = ik j_0(k) h⁽¹⁾_0(k|x|) = (sin k/k) e^(ik|x|)/|x|` outside the ball, with far field
  `sin k/k`. The formula gives `(1/(4π)) ∫_(S²) e^(−ik ω·y) ds(y) = (1/(4π)) · 4π sin k/k`.
- Negative control: the double layer of a continuous density need not be continuous across `∂D`. For
  `φ = 1`, BIE's `D_0 1` is Gauss's integral of BoundaryIntegralEquationsAndBoundaryElements §2.4,
  `−1` inside and `0` outside. By 4.2, `D_k 1 − D_0 1` is continuous, so `D_k 1` jumps by `1` as
  well.

### 4.2 Uniform jump relations and compactness

- **Helmholtz jumps** (`tendstoUniformly_helmholtzDoubleLayer`,
  `tendstoUniformly_normalDerivative_helmholtzSingleLayer`,
  `tendstoUniformly_normalDerivative_helmholtzDoubleLayer_sub`): uniformly in `x ∈ ∂D`, as
  `h → 0⁺`,
  - `D_k φ(x ∓ hν(x)) → K_k φ(x) ∓ φ(x)/2`, and `D_k φ` restricted to either side extends
    continuously to its closure;
  - `∂_(ν(x)) S_k φ(x ∓ hν(x)) → K'_k φ(x) ± φ(x)/2`;
  - `∂_(ν(x)) D_k φ(x + hν(x)) − ∂_(ν(x)) D_k φ(x − hν(x)) → 0`.
- **Compactness and adjointness** (`exists_helmholtzBoundaryOperators`): `S_k`, `K_k` and `K'_k`
  restricted to `∂D` are compact integral operators on `C(∂D, ℂ)`. `K_k` and `K'_k` are adjoint,
  and `S_k` is self-adjoint, for the bilinear pairing `⟨φ, ψ⟩ = ∫_∂D φ ψ ds`.

Route.

- **Reduction to Laplace.** By the comparison of 1.1 with `j ≤ 2`, the kernels of `D_k − D_0`,
  `∇(S_k − S_0)` and `∇(D_k − D_0)` are bounded by `C |x − y|^(α − (d−1))` for some `α > 0`,
  uniformly for `x` near `∂D` and `y ∈ ∂D`. The integral of such a kernel against a continuous
  density is continuous on the whole space. Indeed it is a uniform limit of the integrals of the
  cut-off kernels, by the surface estimate of BoundaryIntegralEquationsAndBoundaryElements §2.5. So
  the differences do not jump, and the Helmholtz relations, with the continuous extensions, follow
  from the uniform Laplace relations of BoundaryIntegralEquationsAndBoundaryElements §2.5.
- **Compactness.** The kernels of `S_k`, `K_k − K_0` and `K'_k − K'_0` on `∂D × ∂D` are weakly
  singular in the sense of BoundaryIntegralEquationsAndBoundaryElements §2.3. Apply
  BoundaryIntegralEquationsAndBoundaryElements §2.3 to their real and imaginary parts, and
  BoundaryIntegralEquationsAndBoundaryElements §2.4 to `K_0` and `K'_0`.
- **Adjointness.** `Φ_k(x − y)` is symmetric in `x` and `y`, so the kernel of `K'_k` is the
  transpose of that of `K_k`.

*Needs:* 1.1, 4.1; BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.3, 2.4, 2.5;
SecondKindIntegralEquations §1.2.

**Checks.**

- Unit sphere in `ℝ³`, `ψ = Y_n` a spherical harmonic of degree `n`. By 2.2,
  `S_k Y_n = ik j_n(k) h⁽¹⁾_n(k) Y_n` on `S_1`, with extensions `ik h⁽¹⁾_n(k) j_n(kr) Y_n` inside
  and `ik j_n(k) h⁽¹⁾_n(kr) Y_n` outside.
  - The jump of the normal derivative is `ik² (h⁽¹⁾_n(k) j_n′(k) − j_n(k) h⁽¹⁾_n′(k)) Y_n`.
  - The Wronskian `j_n h⁽¹⁾_n′ − j_n′ h⁽¹⁾_n = i/z²` makes it `Y_n`, as the second relation
    requires.
- On the unit sphere, the kernels of `K_k` and `K'_k` are both `Φ_k′(r)(1 − x·y)/r` with
  `r = |x − y|`, so `K_k = K'_k` there.
- Negative control: the relations are uniform only because the normal is continuous. On the unit
  square, BoundaryIntegralEquationsAndBoundaryElements §2.1 records that there is no normal at the
  corners.

### 4.3 The Helmholtz hypersingular operator

The classes of `α`-Hölder and of `C^{1,α}` functions on `∂D` (`IsC1HolderOn`) are those of
BoundaryIntegralEquationsAndBoundaryElements §2.6, and `T_0` is the hypersingular operator of
BoundaryIntegralEquationsAndBoundaryElements §2.6. Fix `0 < α < 1`. A complex density is of class
`C^{1,α}` when its real and imaginary parts are. `Suggested.lean` states both items below for real
densities; the complex case follows by linearity.

- **The hypersingular operator**
  (`tendstoUniformly_normalDerivative_helmholtzDoubleLayer_of_isC1HolderOn`): for a density of class
  `C^{1,α}`, `∂_(ν(x)) D_k φ(x ∓ hν(x))` converges uniformly from both sides to one limit
  `T_k φ(x)`, and `T_k φ` is `α`-Hölder.
- **The difference from Laplace** (`tendstoUniformly_helmholtzHypersingular_sub`): the kernel
  `κ_k(x, y) = ∂_(ν(x)) ∂_(ν(y)) (Φ_k − Φ_0)(x − y)` (`hypersingularDifferenceKernel`) defines a
  compact integral operator on `C(∂D, ℂ)`, and for a density of class `C^{1,α}`,
  `T_k φ − T_0 φ = ∫_∂D κ_k(x, y) φ(y) ds(y)`: the difference of the normal derivatives of
  `D_k φ` and `D_0 φ` at `x − hν(x)` converges uniformly to this integral.

Route.

- **The difference.** By the comparison of 1.1 with `j ≤ 3` and the normal estimates of
  BoundaryIntegralEquationsAndBoundaryElements §2.1, `|κ_k(x, y)| ≤ C |x − y|^(β − (d − 1))` and
  `|∇_x κ_k(x, y)| ≤ C |x − y|^(β − d)` for every `β < 1`, also for `x` off `∂D` near it. As in 4.2,
  the integral against a continuous density is continuous across `∂D`, by the surface estimate of
  BoundaryIntegralEquationsAndBoundaryElements §2.5, and
  BoundaryIntegralEquationsAndBoundaryElements §2.3 gives the compactness. Splitting `∂D` at
  distance `2|x − x′|` from `x`, as in BoundaryIntegralEquationsAndBoundaryElements §2.6, shows that
  the integral is `β`-Hölder on `∂D`.
- **The hypersingular operator.** `T_k φ = T_0 φ + ∫_∂D κ_k(·, y) φ(y) ds(y)`, where `T_0 φ` is
  `α`-Hölder by BoundaryIntegralEquationsAndBoundaryElements §2.6 and the integral is `β`-Hölder
  with `β > α`.

*Needs:* 1.1, 4.2; BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.3, 2.5, 2.6.

**Checks.**

- Unit sphere in `ℝ³`, `Y_n` of degree `n`. The double layer of `Y_n` is
  `ik² h⁽¹⁾_n′(k) j_n(kr) Y_n` inside and `ik² j_n′(k) h⁽¹⁾_n(kr) Y_n` outside; it jumps by `Y_n`
  by the Wronskian `j_n h⁽¹⁾_n′ − j_n′ h⁽¹⁾_n = i/z²`, and both normal derivatives give
  `T_k Y_n = ik³ j_n′(k) h⁽¹⁾_n′(k) Y_n`. As `k → 0`, `j_n′(k) ~ n k^(n−1)/(2n + 1)!!` and
  `h⁽¹⁾_n′(k) ~ i(n + 1)(2n − 1)!!/k^(n+2)`, so `T_k Y_n → −n(n + 1) Y_n/(2n + 1)`, which is
  `T_0 Y_n` of BoundaryIntegralEquationsAndBoundaryElements §2.6.
- Negative control: `T_k` itself is not an integral operator with an integrable kernel. On a
  surface `∂_(ν(x)) ∂_(ν(y)) Φ_k(x − y)` contains `ν(x)·ν(y)/(γ|x − y|^d)` with `γ` the area of
  the unit sphere, and `|x − y|^(−d)` is not integrable over a `(d − 1)`-dimensional surface; only
  the difference `κ_k` is weakly singular.

### 4.4 Interior eigenvalues

Throughout this section the exterior `(closure D)ᶜ` is connected, as the routes use 3.2 and 3.3.

`k²` is an **interior Dirichlet eigenvalue** of `D` if a solution of the Helmholtz equation in
`D`, continuous on `closure D`, vanishes on `∂D` and not identically. It is an **interior Neumann
eigenvalue** if such a solution has boundary values and normal derivative in the sense of uniform
convergence, the normal derivative is `0`, and the solution is not identically `0`.

- **Double layer** (`ker_half_add_helmholtzK_ne_bot_iff`): `φ/2 + K_k φ = 0` has a nonzero
  continuous solution if and only if `k²` is an interior Neumann eigenvalue.
- **Single layer** (`ker_half_sub_helmholtzK'_ne_bot_iff`): `φ/2 − K'_k φ = 0` has a nonzero
  continuous solution if and only if `k²` is an interior Dirichlet eigenvalue.
- **Equal dimensions** (`finrank_ker_half_add_helmholtzK`): the nullspaces of `1/2 + K_k` and
  `1/2 + K'_k` have the same finite dimension, and so do those of `1/2 − K_k` and `1/2 − K'_k`.

So the classical equations `φ/2 + K_k φ = f` (exterior Dirichlet problem by a double layer) and
`K'_k ψ − ψ/2 = g` (exterior Neumann problem by a single layer) fail exactly at these values.

Route.

- **Double layer, "only if".** If `(1/2 + K_k) φ = 0`, then `u = D_k φ` is a radiating solution
  outside `D` with boundary values `0`, so `u = 0` there by 3.3. By the no-jump relation of 4.2,
  `u` restricted to `D` has normal derivative `0` and boundary values `−φ` in the uniform sense.
- **Double layer, "if".** Conversely, an eigenfunction `w` satisfies `0 = −D_k(w|_∂D)` outside
  `D` by the representation of 1.2. The exterior limit gives `(1/2 + K_k)(w|_∂D) = 0`. Moreover
  `w|_∂D ≠ 0`, since otherwise the representation makes `w = 0`.
- **Single layer.** The same argument with `S_k`. Uniqueness for the exterior Neumann problem is
  3.2, and the regularity of a Dirichlet eigenfunction at `∂D` is 3.3.
- **Dimensions.** The first Fredholm theorem in the dual system of 4.2
  (SecondKindIntegralEquations §2.1).

*Needs:* 1.2, 3.2, 3.3, 4.2; SecondKindIntegralEquations §2.1.

**Checks.**

- Unit ball in `ℝ³`, `Y_n` of degree `n`, by the formulas of 4.2:
  - `(K'_k − 1/2) Y_n = ik² j_n(k) h⁽¹⁾_n′(k) Y_n`, which is `0` exactly when `j_n(k) = 0`, a
    Dirichlet eigenvalue;
  - `(1/2 + K_k) Y_n = ik² h⁽¹⁾_n(k) j_n′(k) Y_n`, which is `0` exactly when `j_n′(k) = 0`, a
    Neumann eigenvalue.

  For `n = 0` the first is `k = π` and the second `k ≈ 4.4934`, the first positive root of
  `tan k = k`.
- Negative control: `h⁽¹⁾_n(k)` and `h⁽¹⁾_n′(k)` have no positive zeros, since their real and
  imaginary parts `j_n`, `y_n` (or `j_n′`, `y_n′`) would vanish together, against the Wronskian.
  So only `j_n` and `j_n′` decide.

### Dependencies

Layers 1 and 3; BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.2, 2.3, 2.4, 2.5, 2.6;
SecondKindIntegralEquations §§1.2, 2.1.

## Layer 5: the exterior problems at every wave number

Throughout this layer `d = 2` or `d = 3`, `D` is an obstacle of class `C²`, and `η ≠ 0` is real.
Colton–Kress (1983), Chapter 3, treat both problems in `ℝ³`.

### 5.1 The Dirichlet problem: Brakhage and Werner

- **The combined equation** (`existsUnique_brakhageWerner`): for every `f ∈ C(∂D, ℂ)` the equation
  `φ/2 + K_k φ − iη S_k φ = f` has exactly one solution `φ ∈ C(∂D, ℂ)`, and `φ` depends
  continuously on `f`.
- **The exterior Dirichlet problem** (`existsUnique_exterior_dirichlet`): for every
  `f ∈ C(∂D, ℂ)` there is exactly one radiating solution `u` in `(closure D)ᶜ` that extends
  continuously to the closure of the exterior with `u = f` on `∂D`. It is
  `u = D_k φ − iη S_k φ` (`exterior_dirichlet_eq_combinedPotential`).

Route (Brakhage and Werner (1965)).

1. By 4.2 the operator is `1/2 + A′` with `A′` compact on `C(∂D, ℂ)`. By the Fredholm
   alternative for compact operators (Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`
   at `−1/2`), injectivity gives bijectivity and a bounded inverse.
2. If `φ/2 + K_k φ − iη S_k φ = 0`, then `u = D_k φ − iη S_k φ` is a radiating solution outside
   `D`, continuous up to `∂D` with boundary values `0` (4.2), so `u = 0` there by 3.3.
3. The jump relations of 4.2 give, from inside, boundary values `−φ` and normal derivative
   `−iηφ`, both in the uniform sense.
4. Green's first identity in `D` (1.2) gives
   `∫_D (|∇u|² − k²|u|²) = ∫_∂D (−φ̄)(−iηφ) ds = iη ∫_∂D |φ|² ds`. The left side is real, so
   `φ = 0`.
5. The exterior problem: existence by the jump relations, uniqueness by 3.3.

*Needs:* 1.2, 3.3, 4.1, 4.2; Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- Unit sphere in `ℝ³`, `f = Y_n`. With the formulas of 4.2 and 4.4 the operator multiplies `Y_n`
  by `ik h⁽¹⁾_n(k) (k j_n′(k) − iη j_n(k))`. This never vanishes: `j_n` and `j_n′` are real and
  have no common positive zero.
- Negative control: for `η = 0` the multiplier is `ik² h⁽¹⁾_n(k) j_n′(k)`. It vanishes for
  `n = 0` at `k ≈ 4.4934`, an interior Neumann eigenvalue (4.4). So the pure double layer fails
  there, and the single-layer term is what removes the failure.

### 5.2 The Neumann problem: Burton, Miller and Kussmaul

Let `P ψ = (∫_∂D ψ ds) · 1`, let `a ∈ ℝ`, and let `R_a = S_0 + aP`. When `∂D` is connected, write
`c_D` for the constant value on `∂D` of `S_0 ψ₀`, where `ψ₀` is the natural charge of
BoundaryIntegralEquationsAndBoundaryElements §3.2.

- **The regularizer** (`injective_regularizer`):
  - in `ℝ³`, `S_0 = R_0`, Kussmaul's regularizer, is injective on `C(∂D, ℂ)`;
  - in `ℝ²`, if `∂D` is connected, `R_a` is injective on `C(∂D, ℂ)` if and only if
    `a + c_D ≠ 0`.
- **The combined equation** (`existsUnique_burtonMiller`): let `R = S_0` in `ℝ³`, and in `ℝ²`
  let `∂D` be connected and `R = R_a` with `a + c_D ≠ 0`. For every
  `g ∈ C(∂D, ℂ)` the equation `K'_k ψ − ψ/2 + iη T_k R² ψ = g` has exactly one solution
  `ψ ∈ C(∂D, ℂ)`. Here `R ψ` is Hölder and `R² ψ` is of class `C^{1,α}` by
  BoundaryIntegralEquationsAndBoundaryElements §2.6, so `T_k R² ψ` is defined (4.3). The ℝ³ and
  ℝ² cases are `existsUnique_burtonMiller` and `existsUnique_burtonMiller_plane`.
- **The exterior Neumann problem** (`existsUnique_exterior_neumann`): in `ℝ³`, and in `ℝ²` when
  `∂D` is connected, for every `g ∈ C(∂D, ℂ)` there is exactly one radiating solution `u` in
  `(closure D)ᶜ` with boundary values and normal derivative `g` in the sense of uniform
  convergence. With `R` and `ψ` as above, `u = S_k ψ + iη D_k R² ψ`
  (`exterior_neumann_eq_combinedPotential`).

Route (Burton and Miller (1971), with the regularizer of Kussmaul (1969); Colton–Kress (2019),
Chapter 3, treat `ℝ³`).

- **The energy of a single layer.** Let `w = S_0 χ` for a real continuous `χ`, with `∫χ = 0` in
  `ℝ²`. Green's first identity (1.2 with `k = 0`) in `D` and in `B_r ∖ closure D`, the uniform
  jump of BoundaryIntegralEquationsAndBoundaryElements §2.5 and the decay of `w` at infinity give
  `∫_(Ambient E) |∇w|² = ∫_∂D χ w ds`.
- **The regularizer in `ℝ³`.** If `S_0 ψ = 0`, the energy is `0`, so `w` is constant, hence `0`
  by its decay, and its jump `ψ` is `0`.
- **The regularizer in `ℝ²`.** If `R_a ψ = 0`, write `ψ = cψ₀ + ψ₁` with `c = ∫ψ` and
  `∫ψ₁ = 0`. Then `S_0 ψ₁ = −c(a + c_D)` is constant on `∂D`, so the energy of `S_0 ψ₁` is
  `−c(a + c_D) ∫ψ₁ = 0`. As before `ψ₁ = 0`, so `c(a + c_D) = 0` and `c = 0`. Conversely
  `R_a ψ₀ = (a + c_D) · 1`.
- **Compactness.** `T_k R² = (T_k − T_0) R² + T_0 R²`, and `T_k − T_0` is compact by 4.3. In
  `ℝ²`, `R_a² ψ = S_0(R_a ψ) + a P R_a ψ`, and `T_0` vanishes on constants because `D_0 1` is
  constant on each side of `∂D` (BoundaryIntegralEquationsAndBoundaryElements §2.4). So in both
  dimensions Calderón's identity (BoundaryIntegralEquationsAndBoundaryElements §2.6) for the Hölder
  density `R ψ` gives `T_0 R² ψ = (K'_0 K'_0 − 1/4) R ψ`, a compact operator. So the operator is
  `−1/2` plus a compact operator, and injectivity suffices by the Fredholm alternative, as in
  5.1.
- **Injectivity.** Let `u = S_k ψ + iη D_k R² ψ` with normal derivative `0` outside.
  - Then `u = 0` outside by 3.2.
  - By the jumps of 4.2 and the limit of 4.3, `u` restricted to `D` has boundary values
    `−iη R² ψ` and normal derivative `ψ`.
  - Green's first identity in `D` gives `iη ∫ (R² ψ)‾ ψ = iη ‖R ψ‖²_(L²)`, since `R` has a
    real symmetric kernel. This number is real, so `R ψ = 0` and `ψ = 0`.

*Needs:* 1.2, 3.2, 4.2, 4.3; BoundaryIntegralEquationsAndBoundaryElements §§2.4, 2.5, 2.6, 3.2;
Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- Unit sphere in `ℝ³`, `a = 0`, `ψ = Y_n`. By the formulas of 4.2 and 4.3,
  `T_k Y_n = ik³ j_n′(k) h⁽¹⁾_n′(k) Y_n` and `S_0 Y_n = Y_n/(2n + 1)`. The operator multiplies `Y_n`
  by `ik² h⁽¹⁾_n′(k) (j_n(k) + iηk j_n′(k)/(2n + 1)²)`, which never vanishes.
- Negative control: for `η = 0` the multiplier `ik² j_n(k) h⁽¹⁾_n′(k)` vanishes for `n = 0` at
  `k = π`, an interior Dirichlet eigenvalue.
- Negative control for the regularizer: on the unit circle, `S_0 1 = 0` because
  `∫ log |x − y| dθ(y) = 0` for `|x| ≤ 1`. So `c_D = 0`, and `R_0 = S_0` is not injective, while
  `R_a 1 = 2πa ≠ 0` for `a ≠ 0`. This agrees with BoundaryIntegralEquationsAndBoundaryElements
  §3.2's check on the ellipse with semi-axes `2` and `1`, where `c_D = −(2π)⁻¹ log 1.5 ≈ −0.0645`.

### Dependencies

Layers 1, 3–4; BoundaryIntegralEquationsAndBoundaryElements §§2.4, 2.5, 2.6, 3.2; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

## Layer 6: Lipschitz obstacles

Throughout this layer `d ≥ 2`, `D` is a bounded Lipschitz domain in Tau Ceti's sense whose
exterior is connected, and `R` is so large that `closure D ⊆ B_R`. Write `U_R = B_R ∖ closure D`,
`exteriorOpens D R` of BoundaryIntegralEquationsAndBoundaryElements §4.1.

### 6.1 The exact Dirichlet-to-Neumann map of a sphere

For a function `f` on `S_R` write `f_l` for its component in `H_l`, so that
`f(Rω) = Σ_l f_l(ω)` in `L²(σ)` (SpecialFunctionsHigherSpheres §2.2).

- **Definition** (`dtnMultiplier`):
  `z_l(R) = −ν/R + k H⁽¹⁾_(l+ν)′(kR)/H⁽¹⁾_(l+ν)(kR)`.
- **The map** (`hasSum_radialDeriv_dtn`): for a radiating solution `u` in `{|x| > R₀}` and
  `R > R₀`, the `H_l`-component of `∂_r u` on `S_R` is `z_l(R)` times that of `u`.
- **Imaginary part** (`im_dtnMultiplier`): `Im z_l(R) = 2/(πR |H⁽¹⁾_(l+ν)(kR)|²) > 0`.
- **Large degree** (`dtnMultiplier_add_isBigO`): `z_l(R) + (l + d − 2)/R = O(1/l)` as `l → ∞`.
  The multipliers `−(l + d − 2)/R` are those of the Laplace equation, for which the exterior
  solutions are `|x|^(−(l+d−2)) p_l(x̂)`.
- **Traces by modes** (`sum_mul_norm_sq_component_le`): for `R′ < R` there is `C` such that
  `Σ_l (l + 1) ‖f_l‖²_(L²(σ)) ≤ C ∫_(R′<|x|<R) (|∇u|² + |u|²)` for every `C¹` function `u` on
  the closed annulus, where `f_l` are the components of `u` on `S_R`.

Route.

- **The map.** Differentiate the expansion of 2.2 term by term.
- **Imaginary part.** `Im(H′ H̄) = J_μ Y′_μ − J′_μ Y_μ = 2/(πx)` (SpecialFunctionsBessel §1.4).
- **Large degree.** By the recurrence `H′_μ = H_(μ−1) − (μ/x) H_μ` (SpecialFunctionsBessel §1.5),
  `z_l = −(l + 2ν)/R + k H_(μ−1)(kR)/H_μ(kR)` with `μ = l + ν`. The large-order asymptotics of
  SpecialFunctionsBessel §9.2 give `H_(μ−1)(x)/H_μ(x) = O(1/μ)`.
- **Traces.** Expand `u` in each sphere into its components `u_l(r, ·)`. The Dirichlet integral
  splits as `Σ_l ∫ (|∂_r u_l|² + l(l + d − 2) r^(−2) |u_l|²) r^(d−1) dr dσ`. The
  one-dimensional estimate `|g(R)|² ≤ ε ∫ |g′|² + C ε⁻¹ ∫ |g|²` with `ε = 1/(l + 1)` gives the
  weight `l + 1`.

*Needs:* 2.2; SpecialFunctionsBessel §§1.4, 1.5, 9.2; SpecialFunctionsHigherSpheres §2.2.

**Checks.**

- `d = 3`, `l = 0`: `H⁽¹⁾_(1/2)(x) = −i (2/(πx))^(1/2) e^(ix)` gives
  `z_0(R) = −1/(2R) + k(−1/(2kR) + i) = ik − 1/R`, the logarithmic derivative of `e^(ikr)/r` at
  `R`. The formula for the imaginary part gives `2/(πR · 2/(πkR)) = k`.
- Negative control: with `J_(l+ν)` in place of `H⁽¹⁾_(l+ν)` the multiplier is real, and it has a
  pole at every zero of `J_(l+ν)(kR)`. Standing waves have no Dirichlet-to-Neumann map when `k²`
  is a Dirichlet eigenvalue of `B_R`, and the imaginary part that carries uniqueness in 6.2 is
  absent.

### 6.2 The Dirichlet and Neumann problems

- **The annular region** (`isLipschitzDomainWith_exteriorOpens`): `U_R` is a bounded Lipschitz
  domain, and its frontier is `∂D ∪ S_R`.
- **The Neumann problem** (`existsUnique_weak_exterior_neumann`): for every `g ∈ L²(∂D)` there is
  exactly one radiating solution `u` in `(closure D)ᶜ` with `u`, `∇u ∈ L²(U_R)` and
  `∫_((closure D)ᶜ) (∇u·∇φ − k² u φ) = −∫_∂D g φ ds` for every smooth compactly supported real
  `φ`.
- **The Dirichlet problem** (`existsUnique_weak_exterior_dirichlet`): for every `w ∈ H¹(U_R)`
  there is exactly one radiating solution `u` in `(closure D)ᶜ` with `u ∈ H¹(U_R)` such that
  `u − w` has trace `0` on `∂D`.

In both problems `u` is smooth in `(closure D)ᶜ`, and its far field is given by the sphere
formula of 1.4.

Route.

1. **Reduction.** On `U_R` consider the sesquilinear form
   `a(u, v) = ∫_(U_R) (∇u·∇v̄ − k² u v̄) − R^(d−1) Σ_l z_l(R) ⟨u_l, v_l⟩_(L²(σ))`, where `u_l`,
   `v_l` are the components of the traces on `S_R`. By 6.1 the series converges on `H¹(U_R)`.
   A radiating solution satisfies the weak equation of the problem on `U_R` with this form, by
   6.1 and Green's identity on `B_r ∖ closure B_R`. Conversely, a weak solution on `U_R` extends
   to `{|x| > R}` by the series `Σ_l (R/|x|)^ν H⁽¹⁾_(l+ν)(k|x|)/H⁽¹⁾_(l+ν)(kR) u_l(x̂)`, and the
   glued function is a weak solution across `S_R`, hence smooth there (PDE §5.1).
2. **Gårding.** Split `z_l = −(l + d − 2)/R + (z_l + (l + d − 2)/R)`. The first part gives a
   nonnegative contribution to `Re a(u, u)`. By the trace bound of 6.1 and the decay of the second
   part, the second part is a compact form on `H¹(U_R)`. With Rellich's theorem on `U_R` (PDE §1.6),
   `a` is a compact perturbation of a coercive form. Lax–Milgram for the coercive part (Mathlib
   `IsCoercive.continuousLinearEquivOfBilin`, applied to the real part of the form on the
   underlying real Hilbert space) and the Fredholm alternative for compact operators (Mathlib
   `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`) then reduce existence to uniqueness, as in
   the real case of PDE §§4.1, 4.3.
3. **Uniqueness.** For zero data, `a(u, u) = 0`, so
   `0 = Im a(u, u) = −R^(d−1) Σ_l Im z_l(R) ‖u_l‖²`, and every `u_l = 0`. Then `u` and `∂_r u`
   vanish on `S_R`, `u = 0` outside `B_R` by 2.2, and `u = 0` on the connected exterior by
   analyticity (1.2).
4. **The Dirichlet condition.** The trace of `u − w` on `∂D` is Tau Ceti's `frontierTrace` on
   `U_R`, restricted to `∂D`. The functions whose trace vanishes on the part `∂D` of the frontier
   form the space `W^{1,2}_Γ(U_R)` with `Γ = ∂D` (PDE §1.8), which is the space of the weak
   problem.

*Needs:* 1.2, 1.4, 2.2, 6.1; PDE §§1.6, 1.8, 4.1, 4.3, 5.1;
BoundaryIntegralEquationsAndBoundaryElements §4.1; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`, `IsCoercive.continuousLinearEquivOfBilin`.

**Checks.**

- `D = B_1 ⊂ ℝ³`, `g = 1`: `u = h⁽¹⁾_0(k|x|)/(k h⁽¹⁾_0′(k))` satisfies `∂_r u = 1` on `S_1`.
  It is smooth up to `S_1`, so the weak identity is Green's identity.
- Negative control: the exterior must be connected. For the shell `D = {1 < |x| < 2}` in `ℝ³`,
  the function equal to `sin(π|x|)/(π|x|)` in `B_1` and `0` for `|x| > 2` solves the
  homogeneous Dirichlet problem with `k = π`. It is radiating and not `0`.

### Dependencies

Layers 1–2; PDE §§1.6, 1.8, 4.1, 4.3, 5.1; SpecialFunctionsBessel §§1.4, 1.5, 9.2;
SpecialFunctionsHigherSpheres §2.2; BoundaryIntegralEquationsAndBoundaryElements §4.1; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`, `IsCoercive.continuousLinearEquivOfBilin`.

## Layer 7: inhomogeneous media

Throughout this layer `d ≥ 2`. A **refractive index** is a bounded measurable `n : Ambient E → ℂ`
with `Im n ≥ 0` and `n = 1` outside a closed ball `closure B_ρ`. Write `m = 1 − n`.

### 7.1 Unique continuation

- **Systems** (`eqOn_zero_of_abs_laplacian_le`): let `G` be a connected open set and
  `u = (u_1, …, u_N)` real functions of class `C¹` on `G` whose distributional Laplacians are
  locally bounded functions on `G`. Assume that for some `c`,
  `|Δu_j| ≤ c Σ_i (|u_i| + |∇u_i|)` almost everywhere on `G`, for every `j`. If every `u_j`
  vanishes on a nonempty open subset of `G`, then every `u_j` vanishes on `G`.
- **Media** (`eqOn_zero_of_helmholtz_medium`): let `u` be of class `C¹` on `G` with
  `Δu + k² n u = 0` in the sense of distributions. If `u` vanishes on a nonempty open subset of
  `G`, then `u = 0` on `G`.

Route.

1. **Carleman estimate.** For a radial weight `w(x) = e^(t ψ(|x − x₀|))`, with `ψ` decreasing and
   convex, integration by parts (the divergence theorem on balls) gives
   `t³ ∫ w² |v|² + t ∫ w² |∇v|² ≤ C ∫ w² |Δv|²` for large `t` and every `v ∈ C²` with support in
   a fixed annulus about `x₀`. By mollification it holds for `C¹` functions with bounded
   distributional Laplacian. Colton–Kress (2019), Chapter 8, prove the estimate and the theorem in
   `ℝ³`; the computation uses only the radial weight and is the same in every dimension. The
   estimate is proved here and not taken from CriticalDispersiveScattering §8.7, whose Carleman
   estimate for `Δ` uses Le Rousseau and Lebeau's weights.
2. **Propagation.** Apply the estimate to `χu_j` with a cut-off `χ` and sum over `j`. For large
   `t` the right side absorbs the coupling terms, so `u` vanishes on a larger ball. The set where
   `u` vanishes near each point is open and closed in `G`.
3. **Media.** Apply the first part to `(Re u, Im u)`, with `|Δ Re u|, |Δ Im u| ≤ k² ‖n‖_∞ |u|`.

*Needs:* GeometricMeasureTheory §6.2.

**Checks.**

- `u = sin(k|x|)/|x|` in `ℝ³` satisfies `|Δu| = k²|u|`. Its zero set is a union of spheres and
  has empty interior, as the theorem requires.
- Negative control: the bound must control `Δu` by `u` and `∇u` at the same point. The smooth
  function equal to `e^(−1/x₁)` for `x₁ > 0` and `0` for `x₁ ≤ 0` vanishes on a half-space and
  is not `0`. Its Laplacian is bounded, but not by `c(|u| + |∇u|)` near `x₁ = 0`, where `Δu/u`
  is unbounded.

### 7.2 The Lippmann–Schwinger equation

An **incident field** is a solution `u^i` of the Helmholtz equation on all of `Ambient E`, for
example a plane wave `e^(ik x·θ)`. A **total field** for the index `n` (`IsTotalField`) is a `C¹`
function `u` with `Δu + k² n u = 0` in the sense of distributions such that `u^s = u − u^i` is
radiating. The volume potential `V f` is `volumePotential`.

- **The volume potential** (`volumePotential_helmholtz`): for bounded measurable `f` vanishing
  outside `closure B_ρ`, `V f(x) = ∫ Φ_k(x − y) f(y) dy` lies in `W^{2,p}_loc` for every
  `p < ∞` and is of class `C¹`. It satisfies `ΔVf + k² Vf = −f` in the sense of distributions, is
  radiating, and has far field `γ_d ∫ e^(−ik x̂·y) f(y) dy`.
- **Equivalence** (`isTotalField_iff_lippmannSchwinger`): `u` is a total field for `n` if and
  only if `u = u^i − k² V(m u)` on `Ambient E`.
- **Unique solvability** (`existsUnique_lippmannSchwinger`): for every incident field there is
  exactly one total field. The operator `I + k² V(m ·)` is bijective on `L²(B_ρ)`, and the far
  field of the scattered field is `u^s_∞(x̂) = −k² γ_d ∫ e^(−ik x̂·y) m(y) u(y) dy`.

Route.

- **The volume potential.** Write `V = V_N + (V − V_N)`, where `V_N` is the Newtonian potential.
  PDE §3.4 puts `V_N f` in `W^{2,p}_loc`. The comparison of 1.1 (`j ≤ 2`) makes the kernel of
  `D²(V − V_N)` locally integrable. Morrey's embedding (PDE §1.4) gives `C¹`. The equation
  follows from the distributional equation of 1.1; radiation and the far field follow from
  1.3–1.4 under the integral.
- **Equivalence.** If `u` is a total field, let `w = u^s + k² V(m u)`. Then `Δw + k²w = 0` in the
  sense of distributions on all of `Ambient E`, so `w` is smooth (PDE §5.1) and solves the
  Helmholtz equation everywhere. It is radiating, because `u^s` and `V(m u)` are. The argument of
  3.2 on balls, with no obstacle, gives `∫_(S_r) |w|² → 0`, so `w = 0` by 3.1 and analyticity
  (1.2). Conversely the volume potential gives a total field.
- **Green's identity for `W^{2,p}`.** For smooth `v`, `w` the divergence theorem on `B_R`
  (GeometricMeasureTheory §6.2) gives `∫_(B_R) (∇v̄·∇w + v̄ Δw) = ∫_(S_R) v̄ ∂_r w ds`. For
  `v, w ∈ C¹ ∩ W^{2,p}_loc` the mollified functions converge in `C¹` on `closure B_R` and in
  `W^{2,p}(B_R)`, so the identity passes to the limit, and `Δu = −k² n u` is inserted afterwards.
- **Compactness.** `V` maps `L²(B_ρ)` into `H²(B_ρ)`, which embeds compactly into `L²(B_ρ)` (PDE
  §1.6). So `I + k² V(m ·)` is the identity plus a compact operator, and injectivity suffices by the
  Fredholm alternative (Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`).
- **Injectivity.** Let `u` solve the homogeneous equation, so `u` is a total field with
  `u^i = 0`.
  - A bootstrap with PDE §§1.4, 3.4 makes `u` bounded on compact sets, of class `C¹`, with a
    locally bounded Laplacian.
  - Green's identity on `B_R`, in the `W^{2,p}` form above, gives
    `Im ∫_(S_R) ū ∂_r u = −k² ∫_(B_R) Im n |u|² ≤ 0`.
  - As in 3.2, `u = 0` outside `B_ρ` by 1.3 and 3.1.
  - Then `u = 0` everywhere by 7.1.

*Needs:* 1.1, 1.2, 1.3, 1.4, 3.1, 3.2, 7.1; PDE §§1.4, 1.6, 3.4, 5.1; GeometricMeasureTheory §6.2;
Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- `n = 1`: `m = 0`, the operator is the identity, and `u = u^i`.
- `d = 3`, `n = n₀` constant in `B_1`, `u^i = 0`, `κ = k√n₀`. A total field is
  `a j_0(κ|x|)` inside and `b h⁽¹⁾_0(k|x|)` outside, and `C¹` matching across `S_1` needs
  `j_0(κ) k h⁽¹⁾_0′(k) = κ j_0′(κ) h⁽¹⁾_0(k)` for `(a, b) ≠ 0`.
  - For real `n₀ > 0` the real and imaginary parts of this condition are a linear system for
    `(j_0(κ), κ j_0′(κ))` with determinant `k (j_0 y_0′ − j_0′ y_0)(k) = 1/k ≠ 0`.
  - So `j_0(κ) = j_0′(κ) = 0`, which is impossible: only `0` solves the equation, as the theorem
    says.
- Negative control: without `Im n ≥ 0` uniqueness fails. The condition reads `κ cot κ = ik`. For
  `k = 1` it has the root `κ ≈ 1.77927 − 0.54554i` (Newton's method), so
  `n₀ = κ² ≈ 2.8682 − 1.9413i` carries a nonzero total field with `u^i = 0`. Every root has
  `Im n₀ < 0`, as the theorem forces.

### Dependencies

Layers 1 and 3; PDE §§1.4, 1.6, 3.4, 5.1; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`; GeometricMeasureTheory §6.2.

## Layer 8: the far-field operator

Throughout this layer `d ≥ 2`. A **scatterer** is either a sound-soft obstacle, that is an
obstacle `D` of class `C²` in `ℝ²` or `ℝ³` with the Dirichlet condition of 5.1, or a refractive
index `n` as in Layer 7 in any dimension. For the plane wave `e^(ik x·θ)` with `θ` a unit vector,
let `u^s(·, θ)` be the scattered field (5.1 with boundary values `−e^(ik x·θ)`, or 7.2) and
`u_∞(·, θ)` its far field. `farField_reciprocity` is stated for a sound-soft obstacle in every
dimension, given its scattered fields.

### 8.1 Herglotz wave functions

- **Definition** (`herglotz`): for `g ∈ L²(σ)`, `v_g(x) = ∫ e^(ik x·θ) g(θ) dσ(θ)`.
- **Solutions** (`herglotz_helmholtz`): `v_g` is a smooth solution of the Helmholtz equation on
  `Ambient E`.
- **Expansion** (`herglotz_solidHarmonic`): if `g` is the restriction of a solid harmonic `p` of
  degree `l`, then `v_g = (2π)^(d/2) k^(−ν) i^l w_(l,p)` with the regular wave of 2.1.
- **Injectivity** (`herglotz_injective`): `v_g = 0` only for `g = 0`.
- **Denseness on balls** (`exists_herglotz_tendstoUniformly`): every solution on a neighbourhood
  of `closure B_R` is a uniform limit on `closure B_R` of Herglotz wave functions.

Route.

- **Expansion.** Expand the plane wave: for `d ≥ 3` by Gegenbauer's expansion of `e^(iz cos α)`
  (SpecialFunctionsBessel §4.3, `hasSum_cexp_gegenbauer`), for `d = 2` by the Jacobi–Anger expansion
  (SpecialFunctionsBessel §4.1). Integrate against `p` with the reproducing property of the zonal
  harmonics (SpecialFunctionsHigherSpheres §4.1). With `C^(ν)_l = ν/(l + ν) · Z_l` for the zonal
  kernel `Z_l` of `H_l` and `|S^(d−1)| = 2π^(ν+1)/Γ(ν + 1)`, the constant is
  `Γ(ν)(2/k)^ν (l + ν) · ν/(l + ν) · |S^(d−1)| = (2π)^(ν+1) k^(−ν)`.
- **Injectivity.** By the expansion, the `H_l`-component of `v_g` on `S_r` is a nonzero multiple
  of `r^(−ν) J_(l+ν)(kr) g_l`. For each `l` choose `r` with `J_(l+ν)(kr) ≠ 0`.
- **Denseness.** Truncate the expansion of 2.2 inside a slightly larger ball. Each term is a
  Herglotz wave function by the expansion formula.

*Needs:* 2.1, 2.2; SpecialFunctionsBessel §§4.1, 4.3; SpecialFunctionsHigherSpheres §§2.2, 4.1.

**Checks.**

- `d = 3`, `g = Y_l`: `v_g = 4π i^l j_l(k|x|) Y_l(x̂)`, the classical formula. The constant
  `(2π)^(3/2) k^(−1/2) (2k/π)^(1/2)` is `4π`.
- `d = 2`, `g = e^(ilθ)`: `v_g = 2π i^l J_l(kr) e^(ilφ)`, the Jacobi–Anger integral.
- Negative control: the incoming spherical wave `|x|^(−ν) H⁽²⁾_(l+ν)(k|x|) p(x̂)` is not a
  Herglotz wave function, since it is singular at `0`. Denseness is on balls, where the solution
  extends across the centre.

### 8.2 Reciprocity, normality and unitarity

The scatterer is a sound-soft obstacle `D` of class `C²` in `ℝ²` or `ℝ³` (`IsSoundSoftScattering`)
or a medium of 7.2 (`IsMediumScattering`). `u^s(·, θ)` is the scattered field for the incident plane
wave `e^(ik x·θ)`, and `u_∞(x̂, θ)` is its far field. `IsUnitaryScatterer` collects the cases of the
identity below. `Suggested.lean` states the properties of `F` for any bounded operator on `L²(σ)`
that agrees with `farFieldOperator`, and the existence of one.

- **The operator** (`farFieldOperator`, `exists_farFieldOperator`):
  `(Fg)(x̂) = ∫ u_∞(x̂, θ) g(θ) dσ(θ)` is a compact operator on `L²(σ)`. `Fg` is the far field of
  the scattered field `∫ u^s(·, θ) g(θ) dσ(θ)` for the incident field `v_g`.
- **Reciprocity** (`farField_reciprocity`): `u_∞(x̂, θ) = u_∞(−θ, −x̂)`, for every scatterer,
  absorbing media included.
- **The identity** (`farFieldOperator_identity`): for a sound-soft obstacle, or a refractive
  index with `Im n = 0`, `F/γ_d − F*/γ̄_d = 2ik F*F`.
- **Normality and unitarity** (`farFieldOperator_normal`, `unitary_scatteringOperator`): in the
  same cases `F F* = F*F`, and `S = I + 2ik γ̄_d F` is unitary. In `ℝ³`, `S = I + (ik/(2π)) F`.
- **Completeness** (`denseRange_farFieldOperator_iff`): for a sound-soft obstacle, `F` is
  injective if and only if it has dense range, if and only if no Herglotz wave function `v_g` with
  `g ≠ 0` has zero trace on `∂D`.

Route.

- **The pairing.** For total fields `u_1`, `u_2` let
  `{u_1, u_2} = ∫_(S_R) (u_1 ∂_r ū_2 − ū_2 ∂_r u_1) ds`.
  - It vanishes for both scatterer types: on `∂D` by Green's second identity on `B_R ∖ closure D`,
    since the total fields vanish on `∂D` and have normal derivatives in the uniform sense by
    3.3; for media by `Im n = 0` in Green's identity on `B_R`, in the `W^{2,p}` form of 7.2.
  - Split `u_j = v_j + w_j` into incident and scattered parts:
    - `{v_1, v_2} = 0`;
    - `{w_1, w_2} = −2ik ⟨Fg, Fh⟩` by the asymptotics of 1.4;
    - `{v_g, w_2} = −⟨g, Fh⟩/γ̄_d` and `{w_1, v_h} = ⟨Fg, h⟩/γ_d` by the far-field formula of
      1.4.
  - Their sum is the identity.
- **Reciprocity.** Use the bilinear pairing `[u_1, u_2] = ∫_(S_R) (u_1 ∂_r u_2 − u_2 ∂_r u_1) ds`
  of two plane-wave total fields. It vanishes for every scatterer, since
  `∫ (u_1 Δu_2 − u_2 Δu_1) = 0` for any complex `n`.
  - `[w_1, w_2] → 0` as `R → ∞`, because both fields are outgoing.
  - By 1.4, `[e^(ik x·θ₁), u^s(·, θ₂)] = −u_∞(−θ₁, θ₂)/γ_d`.
  - So `u_∞(−θ₁, θ₂) = u_∞(−θ₂, θ₁)` (Colton–Kress (2019), Chapter 3, in `ℝ³`).
- **Normality.** Reciprocity gives `F* = QC F C Q`, where `Q g(θ) = g(−θ)` and `C` is complex
  conjugation. Conjugating the identity by `QC` gives `F/γ_d − F*/γ̄_d = 2ik F F*`.
- **Unitarity.** Expand `S*S` and use the identity; normality gives `SS* = I`.
- **Completeness.**
  - If `Fg = 0`, the scattered field for `v_g` has zero far field, so it vanishes outside `D` by
    3.1.
  - Then `v_g` vanishes on `∂D`. Conversely, if `v_g` vanishes on `∂D`, the scattered field for
    `v_g` is `0` by 3.3, and `Fg = 0`.
  - By normality, `ker F* = ker F`, so injectivity and dense range are equivalent.
- **Compactness.** `u_∞(x̂, θ)` is continuous in `(x̂, θ)`, by the bounded inverses of 5.1 and
  7.2, so `F` is a Hilbert–Schmidt operator.
- **Superposition.** The scattered fields depend linearly and continuously on the incident field
  (5.1, 7.2), so the scattered field for `v_g` is `∫ u^s(·, θ) g(θ) dσ(θ)`, and its far field is
  `Fg` by 1.4 under the integral.

*Needs:* 1.2, 1.4, 3.1, 3.3, 5.1, 7.2, 8.1.

**Checks.**

- In `ℝ³`, `γ_3 = 1/(4π)`, and the identity multiplied by `1/(4π)` is
  `F − F* = (ik/(2π)) F*F`, Colton–Kress's form (2019, Chapter 3).
- Unit ball in `ℝ³`, sound-soft.
  - The plane wave is `Σ_l i^l (2l + 1) j_l(k|x|) P_l(x̂·θ)`, so
    `u_∞(x̂, θ) = (i/k) Σ_l (2l + 1) (j_l(k)/h⁽¹⁾_l(k)) P_l(x̂·θ)`.
  - `F` multiplies `Y_l` by `λ_l = (4πi/k) j_l(k)/h⁽¹⁾_l(k)`, and `S` multiplies it by
    `1 − 2 j_l(k)/h⁽¹⁾_l(k) = −h⁽²⁾_l(k)/h⁽¹⁾_l(k)`, of modulus `1`.
  - The identity: `λ_l − λ̄_l = (8πi/k) j_l(k)²/|h⁽¹⁾_l(k)|² = (ik/(2π)) |λ_l|²`.
- Negative control: for an absorbing index the sesquilinear pairing is
  `{u_1, u_2} = 2ik² ∫ Im n · u_1 ū_2`. The same computation gives
  `‖Sg‖² = ‖g‖² − 4k³ |γ_d|² ∫ Im n |u_g|²`, where `u_g` is the total field for `v_g`. So `S` is
  a contraction and not unitary when absorption is present.

### Dependencies

Layers 1–3, 5 and 7; SpecialFunctionsBessel §§4.1, 4.3; SpecialFunctionsHigherSpheres §§2.2,
4.1.

## Layer 9: Maxwell's equations

Throughout Layers 9–11, `ℝ³` and its fields are written in the coordinates of an orthonormal basis
`b` of `Ambient E`, with `finrank ℝ E = 2`, as in the conventions.

### 9.1 Vector proxies

For a field `F` on an open set `Ω`, its **weak curl** (`HasWeakCurl`) is a locally integrable `G`
with `∫_Ω F·curl φ = ∫_Ω G·φ` for every smooth field `φ` with compact support in `Ω`. Its **weak
divergence** is that of IncompressibleFluids §1.1 (Tau Ceti's `TauCeti.HasWeakDivergenceOn`), a
locally integrable `g` with `∫_Ω F·∇φ = −∫_Ω g φ` for every smooth `φ` with compact support in
`Ω`, applied to the real and imaginary parts of `F` and `g`; `HasWeakDiv` is its form in the
coordinates of `b`. `HasWeakCurl0` and `HasWeakDiv0` ask the same identities for every smooth `φ`
on `ℝ³`.

- **Spaces** (`IsHcurl`, `IsHcurl0`, `IsHdiv0`): `H(curl, Ω)` is the space of square-integrable
  fields with square-integrable weak curl. `H(div, Ω)` is the space of
  MixedAndNonconformingFiniteElements §6.1, applied to real and imaginary parts, and `IsHdiv` is
  its form in the coordinates of `b`.
  - `F ∈ H₀(curl, Ω)` means `F ∈ H(curl, Ω)` and `∫_Ω (curl F·φ − F·curl φ) = 0` for every smooth
    field `φ` on `ℝ³`, not only the compactly supported ones.
  - `F ∈ H₀(div, Ω)` means `F ∈ H(div, Ω)` and `∫_Ω (div F · φ + F·∇φ) = 0` for every smooth `φ`.
- **The dictionary** (`isHcurl_iff_memHLambda`): `F ∈ H(curl, Ω)` if and only if the `1`-form
  `F♭` lies in SobolevDifferentialForms' `HΛ¹(Ω)`. Then `d(F♭)` is the `2`-form `⋆(curl F)♭`. In
  degree `2` the dictionary is MixedAndNonconformingFiniteElements §6.1: `F ∈ H(div, Ω)` if and
  only if `⋆F♭ ∈ HΛ²(Ω)`, and then `d⋆F♭ = (div F) vol`. Complex fields are read through their
  real and imaginary parts.
- **Zero traces** (`isHcurl0_iff_memHLambda0`): on a bounded Lipschitz domain, `F ∈ H₀(curl, Ω)`
  if and only if `F♭ ∈ HΛ¹₀(Ω)`, and `F ∈ H₀(div, Ω)` if and only if `⋆F♭ ∈ HΛ²₀(Ω)`.
- **Green's formula** (`integral_curl_dot_sub`): for fields Lipschitz on the closure of a bounded
  Lipschitz domain, `∫_Ω (curl F·G − F·curl G) = ∫_∂Ω (ν × F)·G ds`.

Route.

- **The dictionary.** In degree `1` it is the definition of `HΛ¹` (SobolevDifferentialForms
  §3.1) with the coordinate formula `d(F♭) = ⋆(curl F)♭` for smooth fields, checked on test forms.
  In degree `2` it is MixedAndNonconformingFiniteElements §6.1, through the weak `d` in degree
  `n − 1` of SobolevDifferentialForms §3.6; in the notation of SobolevDifferentialForms §3.4,
  `F ∈ H(div, Ω)` if and only if `F♭ ∈ H*Λ¹(Ω)`.
- **Zero traces.** `HΛᵏ₀` is the space of SobolevDifferentialForms §3.2, and
  SobolevDifferentialForms §5.3 characterizes it by the integral identity with forms smooth on a
  neighbourhood of `closure Ω`. In degree `1` the identity reads
  `∫ (curl F·φ − F·curl φ) = 0` through the dictionary.
- **Green's formula.** SobolevDifferentialForms §5.2 with `k = 1`, `u = F♭` and the `1`-form
  `G♭`. Here `F♭ ∧ G♭ = ⋆(F × G)♭` and `(F × G)·ν = (ν × F)·G`.

*Needs:* SobolevDifferentialForms §§3.1, 3.2, 3.4, 3.6, 5.1, 5.2, 5.3; IncompressibleFluids §1.1;
MixedAndNonconformingFiniteElements §6.1.

**Checks.**

- `Ω = (0, 1)³`, `F = (0, 0, x₁)`, `G = (0, 1, 0)`: `curl F = (0, −1, 0)` and `curl G = 0`, so the
  left side of Green's formula is `−1`. On the face `x₁ = 1`, `(ν × F)·G = ν₃F₁ − ν₁F₃ = −1`. On
  the face `x₁ = 0` it is `0`, and on the other faces `ν₁ = 0` and `F₁ = 0`. The right side is
  `−1`.
- `Ω = (0, 1)³`, `F = (x₂(1 − x₂) x₃(1 − x₃), 0, 0)` has `ν × F = 0` on every face, so
  `F ∈ H₀(curl, Ω)`, although `F·ν ≠ 0` on the faces `x₁ = 0, 1`.
- Negative control: `F = (1, 0, 0)` has `ν × F = ±e₃` on the faces `x₂ = 0, 1`. It is not in
  `H₀(curl, Ω)`, and the identity fails for `φ = (0, 0, x₂)`.

### 9.2 Maxwell's equations, Silver–Müller and Stratton–Chu

The representation formulas are those of Stratton and Chu (1939).

A **Maxwell pair** on an open set `U` is a pair of `C¹` fields with `curl E − ikH = 0` and
`curl H + ikE = 0` on `U`. It is **radiating** if it satisfies the Silver–Müller condition of the
conventions.

- **Maxwell and Helmholtz** (`maxwell_iff_helmholtz`): the fields of a Maxwell pair are smooth,
  every Cartesian component solves the Helmholtz equation, and `div E = div H = 0`. Conversely, if
  `E` is of class `C²` with `ΔE + k²E = 0` and `div E = 0`, then `(E, curl E/(ik))` is a Maxwell
  pair.
- **Silver–Müller** (`isSilverMuller_iff`): a Maxwell pair outside a ball is radiating if and only
  if every Cartesian component of `E` and `H` is radiating in the sense of 1.3 (`d = 3`).
- **Stratton–Chu** (`strattonChu_exterior`): let `D` be a bounded `C²` domain and `(E, H)` a
  radiating Maxwell pair in `(closure D)ᶜ` with boundary values in the sense of uniform
  convergence. For `x ∉ closure D`, with `ν` the outer normal of `D`,
  `E(x) = curl ∫_∂D ν × E Φ_k(x − ·) ds − ∇ ∫_∂D ν·E Φ_k(x − ·) ds + ik ∫_∂D ν × H Φ_k(x − ·) ds`,
  and `H` is given by the same formula with `(H, −E)` in place of `(E, H)`. Inside `D`
  (`strattonChu_interior`), the formulas hold with the opposite signs for a Maxwell pair in `D`
  with boundary values from inside, and without a radiation condition.
- **Far fields** (`maxwell_farField`): for a radiating Maxwell pair outside a ball,
  `E(x) = (e^(ik|x|)/|x|)(E_∞(x̂) + O(1/|x|))` and the same for `H`, with `H_∞ = x̂ × E_∞` and
  `x̂·E_∞ = 0`. Under the hypotheses of Stratton–Chu,
  `E_∞(x̂) = (ik/(4π)) x̂ × ∫_∂D (ν × E + (ν × H) × x̂) e^(−ik x̂·y) ds(y)`.

Route.

- **Helmholtz.** `curl curl E = ∇ div E − ΔE` and `curl curl E = k² E`. Analyticity of the
  components follows from 1.2.
- **Stratton–Chu.** For a constant vector `a` apply
  `∫ (E·curl curl F − F·curl curl E) = ∫_∂ ν·(F × curl E − E × curl F)` to `F = a Φ_k(x − ·)` on
  `B_R ∖ (closure D ∪ closure (ball x ε))`.
  - Since `div E = 0`, the volume integrand is the divergence of `(a·∇Φ) E`.
  - Rearranging gives `a·∫_∂ ((ν·E) ∇Φ + Φ ν × curl E + (ν × E) × ∇Φ) = 0`.
  - The small sphere contributes `E(x)/3 + 2E(x)/3`.
  - The sphere `S_R` drops out by the Silver–Müller condition (Colton–Kress (2019), Chapter 6).
  - The boundary data enter in the uniform sense through parallel surfaces, as in 1.2.
- **Silver–Müller.** If the components radiate, each derivative `∂_j` of a component is
  `ik x̂_j` times the component up to `O(1/|x|²)` (1.4, derivatives). So the far fields satisfy
  `H_∞ = x̂ × E_∞` by the equations at leading order, and `x̂·E_∞ = 0` by `div E = 0`. Hence
  `H × x̂ − E = O(1/|x|²)`.
  Conversely Stratton–Chu on `S_R` represents the fields, and the kernels radiate by 1.3.
- **Far fields.** Insert the asymptotics of 1.4 into Stratton–Chu. The radial parts of the three
  terms cancel because `E_∞` is tangential.

*Needs:* 1.2, 1.3, 1.4; BoundaryIntegralEquationsAndBoundaryElements §§1.4, 2.1; PDE §5.1.

**Checks.**

- The magnetic dipole `E = curl(a Φ_k)`, `H = curl E/(ik)`: `E ≈ ik x̂ × a Φ_k`, so
  `E_∞ = (ik/(4π)) x̂ × a`, which is tangential. Also `H ≈ x̂ × E` and
  `H × x̂ − E ≈ −(x̂·E) x̂ = 0` at leading order.
- The plane wave `E = p e^(ik x·d)`, `H = (d × p) e^(ik x·d)` with `p·d = 0`: `curl E = ik H` and
  `curl H = −ik E`.
- Negative control: the incoming dipole, with `Φ̄_k` in place of `Φ_k`, has `H ≈ −x̂ × E`. Then
  `|x| (H × x̂ − E) ≈ −2|x| E`, which does not tend to `0`.

### 9.3 Vector spherical waves, Rellich's lemma and uniqueness

Write `Y_n^m` for the spherical harmonics of SpecialFunctionsLegendre. For a function `f` and a
tangential field `a` on the unit sphere `S²`, let `f̃(x) = f(x̂)` and `ã(x) = a(x̂)` be their
extensions of degree `0`, as 2.3 does for `Δ_S`. On `S²`, the **surface gradient** is
`Grad f = ∇f̃`, the **surface divergence** is `Div a = div ã`, and the **surface curl** is
`Curl a = x̂·curl ã`.

- **Integration by parts** (`integral_sphere_grad_dot`): for `f` and a tangential field `a` of
  class `C¹`, `∫_(S²) Grad f·a dσ = −∫_(S²) f Div a dσ`.
- **Fields without divergence and curl**
  (`eq_zero_of_div_eq_zero_of_radial_curl_eq_zero`): a tangential field `a` of class `C¹` on `S²`
  with `Div a = 0` and `Curl a = 0` is `0`.
- **Vector spherical harmonics** (`hasSum_vectorSphericalHarmonic`): for `n ≥ 1` and `|m| ≤ n`,
  `U_n^m = Grad Y_n^m/√(n(n + 1))` and `V_n^m = x̂ × U_n^m` form an orthonormal basis of the
  tangential fields in `L²(S²)`.
- **Vector wave functions** (`maxwell_vectorWave`): with `u = h⁽¹⁾_n(k|x|) Y_n^m(x̂)`,
  `M_n^m = curl(x u) = −√(n(n + 1)) h⁽¹⁾_n(k|x|) V_n^m(x̂)`. Both `(M_n^m, curl M_n^m/(ik))` and
  `(curl M_n^m/(ik), −M_n^m)` are radiating Maxwell pairs on `{x ≠ 0}`. With `j_n` in place of
  `h⁽¹⁾_n` they are Maxwell pairs on `ℝ³`. `vectorWave` is `curl(x v_(n,p))` for a solid harmonic
  `p` of degree `n` in place of `Y_n^m`, and the expansion below is stated with it.
- **Expansion** (`hasSum_maxwell_vectorWave`): a radiating Maxwell pair outside `B_(R₀)` is
  `E = Σ (a_n^m M_n^m + b_n^m curl M_n^m/(ik))`, absolutely and uniformly convergent on
  `{|x| ≥ R}` for every `R > R₀`, with every series of derivatives.
- **Electromagnetic Rellich lemma** (`eq_zero_of_maxwell_farField_eq_zero`): a radiating Maxwell
  pair outside a ball with `E_∞ = 0`, or with `∫_(S_R) |E|² ds → 0`, vanishes. On a connected
  open set containing the outside of a ball, it vanishes on that set.
- **Uniqueness for the perfect conductor** (`eq_zero_of_perfectConductor`): let `D` be a bounded
  `C²` domain with connected exterior, and `(E, H)` a radiating Maxwell pair in `(closure D)ᶜ`
  with boundary values in the uniform sense and `ν × E = 0` on `∂D`. Then `E = H = 0`.

Route.

- **Integration by parts.** On `{x ≠ 0}`, `f̃ ã` is tangential to the spheres about `0`, and
  `div(f̃ ã)(rω) = r⁻¹ (Grad f·a + f Div a)(ω)`. The divergence theorem on the shell
  `{1 < |x| < 2}` (GeometricMeasureTheory §6.2) has no flux through the two spheres, and the volume
  integral is `(3/2) ∫_(S²) (Grad f·a + f Div a) dσ`.
- **Fields without divergence and curl.** For a tangential `ã` of degree `0`,
  `curl ã = x̂ × ã/|x| + (Curl a)(x̂) x̂/|x|`, so `â = ã/|x|` is curl-free on `{x ≠ 0}` when
  `Curl a = 0`. Integrating along segments, `â` is a gradient on each of the star-shaped sets
  `ℝ³ ∖ {t b₃ : t ≤ 0}` (about `b₃`) and `ℝ³ ∖ {t b₃ : t ≥ 0}` (about `−b₃`). Their intersection,
  the complement of a line, is connected, so the two potentials differ by a constant and `â = ∇F`
  on `{x ≠ 0}`. Since `x̂·â = 0`, `F` has degree `0`, so `a = Grad f` with `f = F` on `S²`. Then
  `Div Grad f = 0`, and integration by parts with `Grad f̄ = ā` gives `∫ |a|² dσ = 0`.
- **Vector harmonics.** `Div Grad Y_n^m = −n(n + 1) Y_n^m`, because `|x|^n Y_n^m(x̂)` is a solid
  harmonic. Integration by parts then gives `∫ Grad Y·Grad Ȳ′ = n(n + 1) δ` from the Legendre
  orthonormality. Completeness:
  - For a tangential `a` of class `C¹`, integration by parts gives
    `⟨a, U_n^m⟩ = −⟨Div a, Y_n^m⟩/√(n(n + 1))` and, since `Div(x̂ × a) = −Curl a`,
    `⟨a, V_n^m⟩ = −⟨Curl a, Y_n^m⟩/√(n(n + 1))`. Both `Div a` and `Curl a` have mean `0`. If `a`
    is orthogonal to every `U_n^m` and `V_n^m`, then `Div a = Curl a = 0` by the completeness of
    the `Y_n^m` (SpecialFunctionsLegendre §3.3), and `a = 0` by the lemma above.
  - For a tangential `a` in `L²`, average `g ↦ g a(g⁻¹ ·)` over rotations `g` against a smooth
    bump on the rotation group concentrated at the identity. Rotations commute with `Grad` and
    `x̂ ×` and preserve the span of `{Y_n^m}_m` for each `n`, so the averages are of class `C¹`,
    stay orthogonal to every `U_n^m` and `V_n^m`, and tend to `a` in `L²`.
- **Vector waves.** For radial `f` and a solid harmonic, `curl(x φ) = ∇φ × x`, which is
  tangential. The pair equations follow from `curl curl(xu) = ∇ ∂_r(r u) + k² x u` for a solution
  `u` of the Helmholtz equation.
- **Expansion.** Expand the radial component `x·E`, which solves the Helmholtz equation, by 2.2.
  Expand the tangential components on each sphere in the basis above (Colton–Kress (2019),
  Chapter 6).
- **Rellich.** The Cartesian components of `E` are radiating with far fields the components of
  `E_∞`, by 9.2; apply 3.1 to each.
- **Uniqueness.** `div(E × H̄) = ik(|H|² − |E|²)` is imaginary. So
  `Re ∫_(S_R) x̂·(E × H̄) ds = Re ∫_∂D (ν × E)·H̄ ds = 0`. Then
  `∫_(S_R) (|H × x̂|² + |E|²) ds = ∫_(S_R) |H × x̂ − E|² ds → 0` by Silver–Müller, and the
  electromagnetic Rellich lemma applies.

*Needs:* 2.2, 3.1, 9.2; SpecialFunctionsBessel §3.1; SpecialFunctionsLegendre §§3.1, 3.2, 3.3;
GeometricMeasureTheory §6.2.

**Checks.**

- `n = 1`, `m = 0`: `Y_1^0 = (3/(4π))^(1/2) cos θ`, `Grad Y_1^0 = −(3/(4π))^(1/2) sin θ e_θ`,
  and `∫ |Grad Y_1^0|² dσ = (3/(4π)) · (8π/3) = 2 = n(n + 1)`.
- The unit ball, perfect conductor, incident field of degree `n`: the scattered coefficients are
  `−j_n(k)/h⁽¹⁾_n(k)` on the `M`-modes and `−(z j_n(z))′/(z h⁽¹⁾_n(z))′` at `z = k` on the
  `curl M`-modes, so that `ν × E = 0` on `S_1`.
- Negative control: without the radiation condition uniqueness fails. For the unit ball,
  `curl(x (j_1(k|x|) y_1(k) − y_1(k|x|) j_1(k)) Y_1^0(x̂))` is a Maxwell field outside the ball
  with `ν × E = 0` on `S_1`, and it is not `0`.

### Dependencies

Layers 1–3; SobolevDifferentialForms §§3.1, 3.2, 3.4, 3.6, 5.1, 5.2, 5.3; SpecialFunctionsBessel
§3.1; SpecialFunctionsLegendre §§3.1, 3.2, 3.3; BoundaryIntegralEquationsAndBoundaryElements §§1.4,
2.1; PDE §5.1; GeometricMeasureTheory §6.2; IncompressibleFluids §1.1;
MixedAndNonconformingFiniteElements §6.1.

## Layer 10: the cavity problem and perfect conductors

In this layer `Ω` is a bounded Lipschitz domain in `ℝ³`, and `ε` is a bounded measurable function
with values in the real symmetric `3 × 3` matrices and `ε ≥ c > 0` (`IsPermittivity`); `εF` is
`epsMul`.

### 10.1 The Helmholtz decomposition and compactness

- **Compactness** (`isCompact_hcurl0_inter_hdiv`): bounded sets of
  `{F ∈ H₀(curl, Ω) : εF ∈ H(div, Ω)}` with the graph norm are relatively compact in `L²(Ω)`. The
  same holds for `{F ∈ H(curl, Ω) : εF ∈ H₀(div, Ω)}`.
- **Decomposition** (`hcurl0_eq_grad_add`): `H₀(curl, Ω) = ∇H¹₀(Ω) ⊕ X_ε` with
  `X_ε = {u ∈ H₀(curl, Ω) : ∫_Ω εu·∇p̄ = 0 for every p ∈ H¹₀(Ω)}`. The sum is orthogonal for
  `(εu, v) = ∫ εu·v̄`.
- **Friedrichs' inequality** (`norm_le_norm_curl`): the Dirichlet fields
  `{u ∈ X_ε : curl u = 0}` form a finite-dimensional space, and `‖u‖ ≤ C ‖curl u‖` on its
  orthogonal complement in `X_ε`.

Route.

- **Compactness.** Through 9.1 this is SobolevDifferentialForms §7.3 in degree `1` and §7.4 for
  the weighted version and the dual boundary condition. It is the compactness theorem of Weber
  (1980) and Picard (1984).
- **Decomposition.** `∇H¹₀(Ω)` is closed in `L²(Ω)` by Poincaré's inequality (PDE §1.5), and lies
  in `H₀(curl, Ω)`. `X_ε` is its `ε`-orthogonal complement in `H₀(curl, Ω)`.
- **Friedrichs.** SobolevDifferentialForms §7.4: closed range and finite-dimensional harmonic
  spaces. The Dirichlet fields of `X_ε` are the harmonic `1`-forms of the weighted complex with
  zero boundary values.

*Needs:* 9.1; SobolevDifferentialForms §§6.1, 6.2, 7.3, 7.4; PDE §1.5.

**Checks.**

- `Ω = (0, π)³`, `ε = 1`: `u = (0, 0, sin x₁ sin x₂)` has `div u = 0`, so `u ∈ X_1`, and
  `curl u = (sin x₁ cos x₂, −cos x₁ sin x₂, 0)`, with `‖u‖² = π³/4` and `‖curl u‖² = π³/2`.
- Negative control: `H₀(curl, Ω)` itself does not embed compactly. The gradients `∇p_j` of an
  `H¹₀`-orthonormal sequence `p_j` are bounded in `H₀(curl, Ω)`, have curl `0`, and have no
  convergent subsequence in `L²`.

### 10.2 The cavity problem and the Maxwell eigenvalues

The **cavity problem** (`IsCavitySolution`) with data `f ∈ L²(Ω)` asks for `E ∈ H₀(curl, Ω)` with
`∫_Ω (curl E·curl v̄ − k² εE·v̄) = ∫_Ω f·v̄` for every `v ∈ H₀(curl, Ω)`. A number `λ > 0` is a
**Maxwell eigenvalue** of `(Ω, ε)` (`IsMaxwellEigenvalue`) if the problem with `k² = λ` and `f = 0`
has a nonzero solution.

- **Eigenvalues** (`maxwellEigenvalues_discrete`, `finiteDimensional_maxwellEigenspace`,
  `integral_epsMul_dot_star_eq_zero`): the Maxwell eigenvalues form an infinite discrete subset of
  `(0, ∞)` without finite accumulation point, and every eigenspace is finite dimensional. The
  eigenfunctions are orthogonal for `(ε·, ·)` and span a dense subspace of the
  `ε`-orthogonal complement in `X_ε` of the Dirichlet fields of 10.1, which is all of `X_ε` when
  `∂Ω` is connected.
- **The Fredholm alternative** (`existsUnique_cavity`): if `k²` is not a Maxwell eigenvalue, the
  cavity problem has exactly one solution for every `f`. Otherwise it is solvable if and only if
  `∫ f·Ē = 0` for every eigenfunction `E` for `k²`.

Route.

1. Test with `v = ∇p`, `p ∈ H¹₀(Ω)`: the gradient part of `E` solves
   `−k² (εE, ∇p) = (f, ∇p)`, a coercive problem for `p` by PDE §4.2.
2. On `X_ε` the form `(curl u, curl v) + (εu, v)` is coercive by Friedrichs' inequality (10.1).
3. `X_ε` is a Hilbert space for the form `a(u, v) = (curl u, curl v) + (εu, v)` of step 2, and the
   solution operator `T` of step 2 (`a(T f, v) = (εf, v)`) is injective, compact by the compactness
   of 10.1, and self-adjoint for `a`. `λ` is a Maxwell eigenvalue exactly when `1/(1 + λ)` is an
   eigenvalue of `T`, and on eigenfunctions `a = (1 + λ)(ε·, ·)`, so orthogonality for `a` and for
   `(ε·, ·)` agree. The spectral theorem for compact self-adjoint operators (Mathlib
   `ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot` and
   `ContinuousLinearMap.finite_dimensional_eigenspace`) gives the density and the finite
   multiplicities. There are infinitely many eigenvalues because `X_ε` has infinite dimension, and
   finitely many below every bound because `T` maps an orthonormal sequence of eigenfunctions to a
   sequence tending to `0`. The Fredholm alternative (Mathlib
   `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`) gives the rest (Monk (2003), Chapter 4).
4. **Orthogonality.** Test the equation for `E₁` with `E₂` and the conjugate of the equation for
   `E₂` with `E₁`; as `ε` is real and symmetric, the difference is `(λ₂ − λ₁) (εE₁, E₂) = 0`.

*Needs:* 10.1; PDE §4.2; Mathlib `ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot`,
`ContinuousLinearMap.finite_dimensional_eigenspace`,
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- `Ω = (0, π)³`, `ε = 1`. The fields
  `(a cos l x₁ sin m x₂ sin n x₃, b sin l x₁ cos m x₂ sin n x₃, c sin l x₁ sin m x₂ cos n x₃)`
  with `la + mb + nc = 0` have zero tangential components on the faces. They are eigenfunctions
  with `λ = l² + m² + n²`, where at least two of `l, m, n` are positive. The smallest eigenvalue
  is `2`, of multiplicity `3`; for example `(0, 0, sin x₁ sin x₂)`.
- Negative control: the vector Dirichlet Laplacian of the cube has smallest eigenvalue `3`. The
  Maxwell eigenvalues are not those of `−Δ` componentwise, because the boundary condition
  constrains only the tangential components.

### 10.3 Scattering by a perfect conductor

Let `D` be a bounded Lipschitz domain in `ℝ³` with connected exterior. An **incident field** is a
Maxwell pair `(E^i, H^i)` on `ℝ³`, for example a plane wave.

- **The problem** (`IsPerfectConductorScattering`): find a radiating Maxwell pair `(E^s, H^s)` on
  `(closure D)ᶜ` such that `E = E^i + E^s` is in `H(curl)` near `∂D` and `ν × E = 0` on `∂D`. In
  weak form: `∫_((closure D)ᶜ) (curl E·φ − E·curl φ) = 0` for every smooth compactly supported
  field `φ` on `ℝ³`.
- **Existence and uniqueness** (`existsUnique_perfectConductor`): for every incident field the
  problem has exactly one solution. Its far field is given by the sphere formula of 9.2.
- **Smooth boundaries** (`perfectConductor_eq_classical`): if `D` is of class `C²` and the
  solution has boundary values in the uniform sense, then `ν × E = 0` holds pointwise on `∂D`, so
  the solution is the classical one, unique by 9.3.
- **Compactness on the truncated region**: let `X` be the space of `u ∈ H(curl, U_R)`, with
  `U_R = B_R ∖ closure D`, such that `ν × u = 0` on `∂D` in the weak sense above, `div u = 0` in
  `U_R`, and `x̂·u` on `S_R` is the normal component of the radiating Maxwell pair outside `B_R`
  whose tangential component is `x̂ × u`. Bounded subsets of `X` in the norm of `H(curl, U_R)`
  are relatively compact in `L²(U_R)`.

Route.

1. **The exact Calderón operator.** On `S_R` with `closure D ⊆ B_R`, the map
   `x̂ × E|_(S_R) ↦ x̂ × H|_(S_R)` for radiating Maxwell pairs outside `B_R` is diagonal in the
   basis of 9.3. Its multipliers are explicit in `h⁽¹⁾_n(kR)` and `(z h⁽¹⁾_n(z))′` at `z = kR`.
   Their imaginary parts have a fixed sign by the Wronskian of `j_n`, `y_n`, as in 6.1.
2. **Truncation.** The problem is equivalent to a variational problem in `H(curl)` of the
   Lipschitz region `B_R ∖ closure D` (6.2's annular region), with `ν × E = 0` on
   `∂D` and the Calderón operator on `S_R`.
3. **Fredholm.** Split `E = ∇p + u` with `p ∈ H¹(U_R)` vanishing on `∂D` and `u ∈ X`. Testing with
   gradients, the `S_R` term becomes the normal component of the exterior field, whose multipliers
   have a fixed sign as in 6.1, so the gradient part solves a coercive problem. On `X` the curl-curl
   form plus the part of the Calderón operator with a fixed sign is coercive, and the rest is
   compact by the compactness on `X` and the decay of the multipliers. The Fredholm alternative
   (Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`) reduces existence to uniqueness.
   Monk (2003), Chapter 10, Kirsch–Hettlich (2015) and Nédélec (2001), Chapter 5, give this
   argument.
4. **Compactness on `X`.** Choose `R′ < R` with `closure D ⊆ B_(R′)`, and a cut-off `χ` equal to
   `1` on `B_(R′)` and `0` near `S_R`.
   - `χu` lies in `H₀(curl, U_R)` with `div(χu) = ∇χ·u ∈ L²`, so 10.1 applies to it.
   - Extend `u` outside `B_R` by the radiating Maxwell pair `E` with `x̂ × E = x̂ × u` on `S_R`.
     By the definition of `X` the normal components agree, so the glued field lies in
     `H(curl) ∩ H(div)` of the shell `{R′ < |x| < 2R}`. Its norm there is bounded by that of `u`,
     through the multipliers of 9.3, which are bounded on `[R, 2R]` uniformly in the degree, and
     the bound of the tangential trace by vector modes: if `α_n^m`, `β_n^m` are the coefficients of
     `x̂ × u` on `S_R` in the basis `U_n^m`, `V_n^m` of 9.3, then
     `Σ ((n + 1)|α_n^m|² + |β_n^m|²/(n + 1)) ≤ C ‖u‖²_(H(curl))` (Monk (2003), Chapter 3). It
     follows mode by mode from the one-dimensional trace estimate.
   - A cut-off vanishing near `S_(2R)` puts `(1 − χ)` times the glued field in
     `H₀(curl) ∩ H(div)` of the shell, and 10.1 applies again.
5. **Uniqueness.** For zero data the imaginary part of the form makes the `S_R` coefficients
   vanish, and then 9.3 and analyticity give `E = 0`.

*Needs:* 6.1, 6.2, 9.1, 9.2, 9.3, 10.1; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- The unit ball and the plane wave `e_1 e^(ik x₃)`: the solution is the Mie series with the
  coefficients of the check in 9.3.
- Negative control: the exterior must be connected. For the shell `D = {1 < |x| < 2}`, let `k`
  be a positive zero of `j_1`. The field `curl(x j_1(k|x|) Y_1^0(x̂))` in `B_1`, extended by `0`
  for `|x| > 2`, solves the problem with zero incident field, since its tangential part vanishes
  on `S_1`. It is radiating and not `0`.

### Dependencies

Layers 6 and 9; SobolevDifferentialForms §§6.1, 6.2, 7.3, 7.4; PDE §§1.5, 4.2; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`,
`ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot`,
`ContinuousLinearMap.finite_dimensional_eigenspace`.

## Layer 11: electromagnetic scattering by media and the far-field operator

### 11.1 Inhomogeneous media

An **electromagnetic index** (`IsEMIndex`) is a function `n ∈ C²(ℝ³, ℂ)` with `n ≠ 0`, `Im n ≥ 0`,
and `n = 1` outside `B_ρ`. Write `m = 1 − n`. A **total field** for an incident pair `(E^i, H^i)`
(`IsEMTotalField`) is a pair of `C¹` fields with `curl E − ikH = 0` and `curl H + ik n E = 0` on
`ℝ³`, such that `(E − E^i, H − H^i)` is radiating.

- **The vector Lippmann–Schwinger equation** (`isEMTotalField_iff`): `E` is the electric part of
  a total field if and only if
  `E(x) = E^i(x) − k² ∫ Φ_k(x − y) m(y) E(y) dy + ∇ ∫ Φ_k(x − y) (∇n(y)·E(y))/n(y) dy`.
- **Unique solvability** (`existsUnique_emTotalField`): for every incident pair there is exactly
  one total field. The integral operator is bijective on `C(closure B_ρ, ℂ³)`.
- **Far field** (`emFarField_medium`):
  `E_∞(x̂) = (k²/(4π)) x̂ × (x̂ × ∫ m(y) E(y) e^(−ik x̂·y) dy)`.

Route.

- **The equation.** From `div(nE) = 0`, `div E = −(∇n·E)/n`. Then
  `ΔE + k²E = k² m E − ∇((∇n·E)/n)`. Apply the volume potential of 7.2 and move `∇` outside the
  integral, which is allowed since `(∇n·E)/n` vanishes outside `closure B_ρ`.
- **Compactness.** On `closure B_ρ` the kernels `Φ_k(x − y) m(y)` and `∇_x Φ_k(x − y)·∇n(y)/n(y)`
  are bounded by `C |x − y|^(−2)`. They are weakly singular in the sense of
  SecondKindIntegralEquations §1.3, so the operator is compact on the continuous fields, and
  injectivity gives bijectivity by the Fredholm alternative (Mathlib
  `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`).
- **Regularity.** A continuous solution is in `W^{1,p}`, then in `W^{2,p}_loc` for every `p`, by
  PDE §3.4 applied to `(∇n·E)/n` and its first derivatives, so it is `C¹` (PDE §1.4).
- **The converse.** Let `E` be a continuous solution and `q = (∇n·E)/n`. By the regularity step
  and 7.2, `ΔE + k²nE = −∇q` in the sense of distributions.
  - Let `ψ = div E + q`, so that `div(nE) = nψ`. Taking the divergence of the system gives
    `Δψ + k²nψ = 0`. Since `ψ ∈ W^{1,p}_loc`, interior regularity (PDE §§3.4, 5.1) and PDE §1.4
    make `ψ` of class `C¹`.
  - Outside `B_ρ`, `ψ = div E^s` with `E^s = E − E^i`, which is radiating by 1.4 (derivatives).
    So `ψ` is a total field of 7.2 with zero incident field, and `ψ = 0`.
  - Hence `div(nE) = 0`, `curl curl E = k²nE`, and `H = curl E/(ik)` satisfies
    `curl H + iknE = 0`.
  - `H ∈ W^{1,p}_loc` solves `ΔH + k²nH = ik ∇n × E`, whose right side is in `W^{1,p}_loc` since
    `n ∈ C²`. So `H ∈ W^{2,p}_loc`, of class `C¹` (PDE §§1.4, 3.4), and `(E − E^i, H − H^i)` is
    radiating by 9.2.
- **Uniqueness.** For a total field with zero incident pair,
  `div(E × H̄) = ik|H|² − ik n̄ |E|²`, so `Re ∫_(S_R) x̂·(E × H̄) = −k ∫ Im n |E|² ≤ 0`. As in 9.3,
  `∫_(S_R) |E|² → 0`, and `E = 0` outside `B_ρ`.
  - The components of `E` satisfy `ΔE = −k² nE − ∇((∇n·E)/n)`, a system with first-order
    coupling and bounded coefficients, since `n ∈ C²`.
  - The unique continuation of 7.1 gives `E = 0` on `ℝ³`.
- **Far field.** The far field of `−k² V(mE)` is `−(k²/(4π)) ∫ m E e^(−ik x̂·y) dy` by 1.4, and the
  gradient term is radial at leading order. `E_∞` is the tangential part, by 9.2.

*Needs:* 1.4, 7.1, 7.2, 9.2, 9.3; PDE §§1.4, 3.4, 5.1; SecondKindIntegralEquations §1.3;
Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

**Checks.**

- `n = 1`: the equation is `E = E^i`, and the far field is `0`.
- The sign in the uniqueness step: for `n = 1 + iβ` with `β > 0` on `B_ρ`, the identity gives
  `Re ∫_(S_R) x̂·(E × H̄) = −kβ ∫_(B_ρ) |E|²`, the power absorbed by the medium.
- Negative control: the hypothesis `n ∈ C²` is used. For a piecewise constant index, `∇n` is a
  surface measure on `∂B_ρ`, the gradient term is a surface integral, and the operator is not of
  the weakly singular volume type above.

### 11.2 The electromagnetic far-field operator

For a perfect conductor (10.3) or an index with `Im n = 0` (11.1), and the plane wave
`E^i = p e^(ik x·d)`, `H^i = (d × p) e^(ik x·d)` with `p·d = 0`, let `E_∞(x̂; d, p)` be the far
field. It is linear in `p`.

- **The operator** (`emFarFieldOperator`): on the tangential fields in `L²(S²)`,
  `(Fg)(x̂) = ∫ E_∞(x̂; d, g(d)) dσ(d)` is compact, and `Fg` is the far field for the incident
  field `∫ g(d) e^(ik x·d) dσ(d)`.
- **Reciprocity** (`emFarField_reciprocity`, `emFarField_reciprocity_perfectConductor`):
  `q·E_∞(x̂; d, p) = p·E_∞(−d; −x̂, q)`, for perfect conductors and for every index of 11.1.
- **Unitarity** (`unitary_emScatteringOperator`): `F − F* = (ik/(2π)) F*F`, `F` is normal, and
  `S = I + (ik/(2π)) F` is unitary.
- **Completeness** (`denseRange_emFarFieldOperator_iff`): for a perfect conductor, `F` is
  injective if and only if it has dense range, if and only if no nonzero electric Herglotz field
  `∫ g(d) e^(ik x·d) dσ(d)` has `ν × E = 0` on `∂D`.

Route.

- **The pairing.** `[u_1, u_2] = ∫_(S_R) ((x̂ × E_1)·H_2 − (x̂ × E_2)·H_1) ds` vanishes for two
  total fields. Its divergence is `ik(H_2·H_1 + nE_1·E_2 − H_1·H_2 − nE_2·E_1) = 0`, and the
  boundary term on `∂D` vanishes by `ν × E_j = 0`. Reciprocity follows as in 8.2 from the far
  field formula of 9.2.
- **Unitarity.** The sesquilinear pairing
  `{u_1, u_2} = ∫_(S_R) x̂·(E_1 × H̄_2 + Ē_2 × H_1) ds` has divergence
  `ik(n − n̄) E_1·Ē_2`, which is `0` for real `n`.
  - The scattered parts give `{w_1, w_2} = 2⟨Fg, Fh⟩`.
  - The asymptotics `∫ e^(ikR x̂·d) g(d) dσ(d) ≈ (2π/(ikR))(e^(ikR) g(x̂) − e^(−ikR) g(−x̂))`
    of the incident fields give the cross terms `−(4πi/k)⟨g, Fh⟩` and `(4πi/k)⟨Fg, h⟩`.
  - So `F − F* = (ik/(2π)) F*F`.
  - Normality follows from reciprocity as in 8.2.
- **Completeness.** As in 8.2, with 9.3 in place of 3.1.

*Needs:* 8.2, 9.2, 9.3, 10.3, 11.1.

**Checks.**

- The asymptotics of the incident field for `g = 1`:
  `∫ e^(ikR cos θ) dσ = 4π sin(kR)/(kR) = (2π/(ikR))(e^(ikR) − e^(−ikR))`.
- The unit ball, perfect conductor: `S` multiplies the modes of degree `n` by
  `−h⁽²⁾_n(k)/h⁽¹⁾_n(k)` on the `M`-modes and `−(z h⁽²⁾_n(z))′/(z h⁽¹⁾_n(z))′` at `z = k` on the
  `curl M`-modes. Both have modulus `1`, because `h⁽²⁾_n = conj h⁽¹⁾_n` for real arguments.
- Negative control: for an absorbing index the divergence `ik(n − n̄)|E|² = −2k Im n |E|²` makes
  `S` a strict contraction on the fields that meet the absorbing set, as in 8.2.

### Dependencies

Layers 1, 7–10; PDE §§1.4, 3.4, 5.1; SecondKindIntegralEquations §1.3; Mathlib
`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

## Downstream consumers

No other roadmap consumes this one. Its natural consumers are:

- inverse scattering, whose uniqueness theorems and sampling and factorization methods consume
  the far-field operators of 8.2 and 11.2, the Herglotz wave functions of 8.1 and Rellich's lemma
  (3.1, 9.3);
- boundary element methods for the Helmholtz equation, which consume the integral equations of
  Layers 4 and 5;
- scattering resonances, which continue the outgoing solutions of 2.2 and the multipliers of 6.1
  in the wave number;
- time-domain wave and Maxwell equations, whose Fourier–Laplace transforms are the problems of
  Layers 5–7 and 10–11.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Owned here:

- the Helmholtz fundamental solution in every dimension `d ≥ 2`, its comparison with the
  Newtonian kernel, Green's formulas for the uniform-convergence class, radiation, far fields and
  the expansions of radiating solutions (Layers 1–2);
- Rellich's lemma in every dimension and uniqueness for the exterior Dirichlet, Neumann and
  impedance problems (Layer 3);
- the Helmholtz layer potentials on twice continuously differentiable boundaries in the plane and
  in space, the uniform form of their jump relations, the Helmholtz hypersingular operator and the
  interior eigenvalues (Layer 4);
- existence for the exterior Dirichlet and Neumann problems at every wave number (Layer 5), and
  their variational form on Lipschitz obstacles in every dimension (Layer 6);
- unique continuation for systems with first-order coupling, the Lippmann–Schwinger equation, the
  far-field operator and the Herglotz wave functions (Layers 7–8);
- the vector proxies `H(curl)`, `H₀(curl)` and `H₀(div)` of SobolevDifferentialForms' spaces,
  Maxwell's equations with the Silver–Müller condition, the Stratton–Chu formulas, vector
  spherical waves, the cavity problem with its eigenvalues, the perfect conductor, inhomogeneous
  media and the electromagnetic far-field operator (Layers 9–11).

The targets belong in `TauCeti/Analysis/PDE/Helmholtz/` for Layers 1–8 and in
`TauCeti/Analysis/PDE/Maxwell/` for Layers 9–11.

Other roadmaps:

- **BoundaryIntegralEquationsAndBoundaryElements** owns the Laplace layer potentials on twice
  continuously differentiable boundaries, their jump relations as pointwise limits, the
  compactness of weakly singular surface kernels and the Laplace integral equations (its Layers
  2–3). Its §§2.5–2.6 state Green's representation for harmonic functions, the uniform form of
  the jump relations, the surface estimate, the Hölder mapping properties of the single layer, the
  hypersingular operator and Calderón's identity; Layer 4 reduces the Helmholtz potentials to
  them. Its section "Beyond this roadmap" lists the Helmholtz and Maxwell equations and the
  exterior existence theorems as not done there.
- **SpecialFunctionsBessel** owns the Bessel and Hankel functions, their expansions and addition
  theorems; **SpecialFunctionsHigherSpheres** owns spherical harmonics in every dimension, and
  **SpecialFunctionsLegendre** owns those on `S²`. Nothing of these is restated here.
- **SobolevDifferentialForms** owns the spaces of differential forms, their traces, Hilbert
  complexes and Picard's compactness theorem. Its scope excludes the vector proxies; 9.1 is that
  dictionary for `H(curl)` and the zero traces.
- **IncompressibleFluids** §1.1 owns the weak divergence, and
  **MixedAndNonconformingFiniteElements** §6.1 owns `H(div)` with its identification with
  `HΛ^{d−1}`; 9.1 applies them to real and imaginary parts.
- **CriticalDispersiveScattering** §8.7 proves unique continuation for a real `z ∈ H²(Ω)` with
  `−Δz = g(z)` and `|g(s)| ≤ C|s|`. 7.1 treats `C¹` systems with first-order coupling and
  coefficients depending on the point, which that statement does not cover; neither contains the
  other, and each proves its own Carleman estimate for `Δ`.
- **PDE** owns Lipschitz domains with their trace and Rellich's compactness theorem, the
  Newtonian potential, the maximum principle, elliptic regularity and the real Fredholm theory of
  elliptic forms. Layer 6 and 10.2 follow its routes for complex forms and do not restate them.
- **SecondKindIntegralEquations** owns kernel operators, the compactness of weakly singular
  kernels on subsets of Euclidean space and the Fredholm alternative in dual systems. The Fredholm
  alternative for a single compact operator is Mathlib's
  `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.
- **ScalarDiffractionAndFourierOptics** states, in its §1.1, the outgoing
  kernel `e^(ik|x|)/(4π|x|)` on `EuclideanSpace ℝ (Fin 3)` for complex `k`. In its §1.2 it states
  the Helmholtz–Kirchhoff formula on bounded domains in `ℝ³` that satisfy a divergence theorem.
  - For `d = 3` and real `k > 0`, the kernel of 1.1 and its equation off the origin are its §1.1
    on another carrier, after a linear isometry. The comparison, the behaviour at the origin and
    the distributional equation of 1.1 are not there.
  - For `d = 3`, twice continuously differentiable domains and `u` of class `C²` near
    `closure D`, the interior representation of 1.2 is its §1.2.
  - Each roadmap proves its own form and consumes nothing from the other. The link between the
    two kernels is `helmholtzKernel_eq_of_finrank_two`: through it and a linear isometry onto
    `EuclideanSpace ℝ (Fin 3)`, the kernel of 1.1 for `d = 3` is that roadmap's kernel at real
    `k > 0`.
  - Its half-space radiation, Rayleigh–Sommerfeld diffraction, angular spectrum and Fresnel and
    Fraunhofer approximations are not here. Its list of what it does not treat names exterior
    uniqueness and Rellich's lemma, two-dimensional problems with Hankel functions and vector
    diffraction, which Layers 2–3 and 9–11 own.

Out of scope:

- **Maxwell integral equations on Lipschitz boundaries.** They need the tangential trace spaces
  of order `−1/2`, which are fractional trace spaces that SobolevDifferentialForms leaves out.
  10.3 treats the perfect conductor variationally instead.
- **Boundary element methods for the Helmholtz equation.** They are discretizations with their own
  approximation theory; this roadmap treats the continuous problems.
- **Inverse scattering**, including uniqueness from far-field data, the linear sampling and
  factorization methods and the interior transmission eigenvalues. It is built on top of 8.2 and
  11.2 with its own tools, namely range tests for factorizations of `F`.
- **Time-domain Maxwell equations.** They need evolution theory; this roadmap is time harmonic.
- **Resonances and complex scaling.** They need the continuation of the outgoing resolvent to
  complex wave numbers; here `k > 0`.
- **Periodic structures.** They need quasi-periodic Green's functions and lattice sums, which are
  not radiating in the sense of 1.3.
- **The classical Neumann problem in the plane for obstacles with several boundary components.**
  The regularizer of 5.2 then needs one free constant per component; Layer 6 solves the problem
  in the energy space.
- **Exterior existence for the Laplace equation.** No section here uses it: Layer 5 needs only
  the injectivity of the Laplace single layer and its regularized form, proved in 5.2.
- **Herglotz denseness in `L²(∂D)` on general domains.** It needs layer potentials with
  square-integrable densities; 8.1 proves denseness on balls, which is what 8.2 uses.

Prior formalization:

- **Earlier work.**
  - PaperLib in google-deepmind/formal-papers (Apache-2.0, read at commit `91adefe64`) proves in
    `PaperLib/Analysis/RetardedLayerPotential/` Rellich's lemma in `ℝ³` for solutions outside a
    ball (`eq_zero_of_ball_compl_helmholtz_of_tendsto_sphere_l2`), the vanishing of the radiation
    flux, exterior uniqueness in `ℝ³` under the Sommerfeld condition
    (`TauCeti.eq_zero_of_exteriorHelmholtz_sommerfeld`), and the radiation of the outgoing kernel
    and of single layers in `ℝ³`.
  - In `PaperLib/Analysis/SpecialFunctions/HankelHelmholtz/` it proves the fundamental solutions
    in dimensions one and two as tempered distributions and the far field of the planar outgoing
    Hankel function.
  - The files read contain no `sorry`.
  - Nothing here is taken from them: they cover parts of 1.1, 1.3 and 3.1 in `ℝ³` and the plane,
    and nothing of Layers 4–11.
  - PDEAtlas (lean-dojo/PDEAtlas, Apache-2.0, read at commit `69b65dd04`) contains a symbolic
    check of a one-dimensional Helmholtz eigenmode and a variational problem for the modified
    Helmholtz operator `−Δ + κ²`; a code search found no Sommerfeld condition and no Maxwell
    equations there.
  - facebookresearch/atlas-lean (read at commit `b0456edc8`) states without proof
    (`theorem_wanted`, in `WantedExt/Physics/HelmholtzOutgoingGreensWanted.lean`) that
    `e^(ik|x−y|)/(4π|x−y|)` is the fundamental solution in `ℝ³` that satisfies the Sommerfeld
    condition, and the only one. A code search found no Rellich lemma for the Helmholtz equation,
    no far fields and no time-harmonic Maxwell scattering there.
  - Mathlib (at this repository's pin) has no Helmholtz kernel and no radiation condition.

Boundary in one sentence: time-harmonic acoustic and electromagnetic scattering by bounded
obstacles and media at real wave numbers is here, from fundamental solutions to the far-field
operator; special functions, function spaces, Laplace potential theory and abstract Fredholm theory
are consumed.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.toSphere` and `MeasureTheory.Measure.toSphere_apply_univ` (the
  conventions, 1.2).
- The Laplacian `Laplacian.laplacian` of `InnerProductSpace.instLaplacian`,
  `InnerProductSpace.HarmonicOnNhd`, `gradient`, `fderiv` and `iteratedFDeriv`.
- `Complex.besselJ`, `Complex.besselJ_def` and `Complex.regularizedHGFun` (1.1, 2.1, 2.2).
- `crossProduct` on `Fin 3 → ℂ` and `Matrix.mulVec` (Layers 9–11); `limUnder` (1.4, 9.2);
  `TendstoUniformly` and `TendstoUniformlyOn` (the conventions, 4.2, 4.3).
- Lax–Milgram `IsCoercive.continuousLinearEquivOfBilin` (6.2).
- `IsCompactOperator`, `HolderWith`, `HolderOnWith`, `MeasureTheory.Lp`,
  `ContinuousLinearMap.adjoint` and `unitary` (Layers 4 and 8), and the identity theorem
  `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (1.2, 3.1).
- The Fredholm alternative `IsCompactOperator.hasEigenvalue_or_mem_resolventSet` (5.1, 5.2, 6.2,
  7.2, 10.2, 10.3, 11.1).
- The spectral theorem for compact self-adjoint operators,
  `ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot` and
  `ContinuousLinearMap.finite_dimensional_eigenspace` (10.2).

### From Tau Ceti

- **Lipschitz domains and the trace** (`TauCeti/Analysis/Sobolev/LipschitzDomain/`):
  `Set.IsLipschitzDomainWith`, `TauCeti.normalCylinder`, `TauCeti.W1p`, `TauCeti.W1p.value`,
  `TauCeti.W1p.frontierTrace`, `TauCeti.W1p.mem_w1p0Submodule_iff_frontierTrace_eq_zero`
  (the conventions, 6.2).
- **Fundamental solutions** (`TauCeti/Analysis/PDE/FundamentalSolution/`):
  `TauCeti.newtonianKernel` and `TauCeti.planarNewtonianKernel`, the kernel `Φ_N` of 1.1 after a
  linear isometry (1.1, 7.2).
- **Bessel functions.** `Complex.besselY` (`TauCeti/Analysis/SpecialFunctions/Bessel/Y.lean`),
  copied as `besselY` (the conventions), and `TauCeti.laplacian_cylindricalWave`
  (`TauCeti/Analysis/SpecialFunctions/Bessel/CylindricalWave.lean`), the planar regular waves
  (2.1). `H⁽¹⁾_ν` (SpecialFunctionsBessel §1.1) is `Complex.hankelH1`
  (`TauCeti/Analysis/SpecialFunctions/Bessel/Hankel.lean`); `Suggested.lean` uses a local copy.
- **Spheres.** `TauCeti.toSphere_volume_eq_comap_euclideanHausdorffMeasure`
  (`TauCeti/Geometry/Euclidean/Volume/Sphere.lean`), `σ` as Hausdorff measure (1.2).
- **Weak divergence.** `TauCeti.HasWeakDivergenceOn`
  (`TauCeti/Analysis/Sobolev/WeakDeriv/Divergence/Basic.lean`), the predicate of
  IncompressibleFluids §1.1 (9.1).

### From [BoundaryIntegralEquationsAndBoundaryElements](../BoundaryIntegralEquationsAndBoundaryElements/README.md)

- Definitions of its Conventions, copied: `Ambient`, `boundaryMeasure`, `surfaceMeasure`, and
  `extendBoundary` with any codomain in place of `ℝ`.
- §1.4: the divergence theorem against `boundaryMeasure` with `outerUnitNormal` (1.2, 9.2).
- §2.1: `IsOuterUnitNormalAt`, `outerUnitNormal` and `IsC2Domain`, copied, and Kress's normal
  estimates (1.2, 3.3, 4.1, 4.2, 4.3, 9.2).
- §2.2: `sphereConst`, `laplaceKernel`, `doubleLayerKernel`, `singleLayerPotential`,
  `doubleLayerPotential` and `adjointDoubleLayer`, copied (1.1, 4.1).
- §2.3: weakly singular surface kernels and their compactness (1.1, 4.2, 4.3).
- §2.4: the jump relations, Gauss's integral and the compact operators `K`, `K′` (4.2, 5.2).
- §2.5: Green's representation for harmonic functions, the uniform jump relations and the surface
  estimate (4.2, 4.3, 5.2).
- §2.6: `IsC1HolderOn`, copied; the Hölder mapping properties of the single layer, the
  hypersingular operator and Calderón's identity (4.3, 5.2).
- §3.2: the natural charge `ψ₀` (5.2).
- §4.1: `ballOpens` and `exteriorOpens`, copied (6.2).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §1.1: `J_ν`, `Y_ν` and `H⁽¹⁾_ν` (the conventions, 1.1).
- §§1.4, 1.5, 1.7: the Wronskians (3.1, 6.1), the recurrences (2.2, 2.4, 6.1) and the transformed
  equations (1.1, 2.1).
- §§2.1–2.2: the expansions at the origin and the leading behaviour (1.1).
- §§3.1–3.2: the spherical Bessel and Hankel functions (the conventions, 9.3) and their finite
  forms (2.3).
- §§4.1–4.3: the Jacobi–Anger expansions (8.1) and the addition theorems of Graf (2.2) and
  Gegenbauer (2.2, 8.1).
- §§6.1–6.2: Hankel's expansions and their consequences for `J_ν`, `Y_ν` (1.3, 1.4, 2.1, 2.2,
  3.1).
- §6.5: the bounds and monotonicity in the argument and the order (2.2).
- §9.2: the behaviour for large order at fixed argument (2.2, 6.1).

### From [SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md)

- §2.2: the spaces `H_l` and the completeness of their orthogonal sum (2.1, 2.2, 3.1, 6.1, 8.1).
- §3.1: the zonal polynomial and its Gegenbauer form (2.2).
- §3.2: the derivative of the zonal polynomial (2.2).
- §4.1: the reproducing kernel of `H_l` (2.2, 8.1).

### From [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md)

- §§3.1–3.3: the spherical harmonics `Y_n^m` on `S²`, their orthonormality and completeness (9.3).

### From [SobolevDifferentialForms](../SobolevDifferentialForms/README.md)

- §§3.1–3.2: the spaces `HΛᵏ` and `HΛᵏ₀` (9.1).
- §3.4: `d` as an unbounded operator, its adjoints and the spaces `H*Λᵏ` (9.1).
- §3.6: the weak `d` in degree `n − 1` and the divergence (9.1).
- §§5.1–5.3: the tangential trace, Green's formula and the weak characterization of zero trace
  (9.1).
- §§6.1–6.2: Hilbert complexes and the `L²` de Rham complex (10.1).
- §§7.3–7.4: Picard's compactness theorem, its weighted and dual forms, closed ranges and
  finite-dimensional harmonic spaces (10.1).

### From [IncompressibleFluids](../IncompressibleFluids/README.md)

- §1.1: the weak divergence of a locally integrable field (9.1).

### From [MixedAndNonconformingFiniteElements](../MixedAndNonconformingFiniteElements/README.md)

- §6.1: `H(div)` and its identification with `HΛ^{d−1}` (9.1).

### From [PDE](../PDE/README.md)

- §1.4: Morrey's embedding (3.3, 7.2, 11.1).
- §1.5: Poincaré's inequality (10.1).
- §1.6: Lipschitz domains, the trace, its kernel and Rellich's compactness theorem (3.3, 6.2,
  7.2).
- §1.8: functions vanishing on a part of the boundary (6.2).
- §3.1: harmonic functions and Weyl's lemma (3.3).
- §3.2: the weak maximum principle (3.3).
- §3.4: the Newtonian kernel and `Φ * f ∈ W^{2,p}_loc` for compactly supported `f ∈ Lᵖ` (1.1,
  7.2, 11.1).
- §§4.1, 4.3: Gårding's inequality and the Fredholm alternative for elliptic forms (6.2).
- §4.2: the coercive problem (10.2).
- §5.1: interior regularity (6.2, 7.2, 9.2, 11.1).
- §5.7: the global `W^{2,p}` Dirichlet problem on bounded `C^{1,1}` domains (3.3).

### From [GeometricMeasureTheory](../GeometricMeasureTheory/README.md)

- §6.2: the divergence theorem on Lipschitz domains (1.1, 1.2, 7.1, 7.2, 9.3).

### From [SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md)

- §1.2: `IsKernelOperator`, copied (4.2).
- §1.3: the compactness of weakly singular kernels on compact subsets of Euclidean space (11.1).
- §2.1: the Fredholm theorems in dual systems (4.4).

## References

- D. Colton and R. Kress, *Inverse Acoustic and Electromagnetic Scattering Theory*, 4th ed.,
  Applied Mathematical Sciences 93, Springer, 2019. Cited as Colton–Kress (2019).
- D. Colton and R. Kress, *Integral Equation Methods in Scattering Theory*, Wiley, 1983; reprinted
  as SIAM Classics in Applied Mathematics 72, 2013. Cited as Colton–Kress (1983).
- P. Monk, *Finite Element Methods for Maxwell's Equations*, Oxford University Press, 2003. Cited
  as Monk (2003).
- A. Kirsch and F. Hettlich, *The Mathematical Theory of Time-Harmonic Maxwell's Equations*,
  Applied Mathematical Sciences 190, Springer, 2015. Cited as Kirsch–Hettlich (2015).
- J.-C. Nédélec, *Acoustic and Electromagnetic Equations*, Applied Mathematical Sciences 144,
  Springer, 2001. Cited as Nédélec (2001).
- H. Brakhage and P. Werner, Über das Dirichletsche Außenraumproblem für die Helmholtzsche
  Schwingungsgleichung, *Arch. Math.* 16 (1965), 325–329.
- A. J. Burton and G. F. Miller, The application of integral equation methods to the numerical
  solution of some exterior boundary-value problems, *Proc. Roy. Soc. London A* 323 (1971),
  201–210.
- R. Kussmaul, Ein numerisches Verfahren zur Lösung des Neumannschen Außenraumproblems für die
  Helmholtzsche Schwingungsgleichung, *Computing* 4 (1969), 246–273.
- S. N. Karp, A convergent "farfield" expansion for two-dimensional radiation functions,
  *Comm. Pure Appl. Math.* 14 (1961), 427–434.
- F. V. Atkinson, On Sommerfeld's "radiation condition", *Philos. Mag.* (7) 40 (1949), 645–651.
  Cited as Atkinson (1949).
- C. H. Wilcox, A generalization of theorems of Rellich and Atkinson, *Proc. Amer. Math. Soc.* 7
  (1956), 271–276.
- F. Rellich, Über das asymptotische Verhalten der Lösungen von Δu + λu = 0 in unendlichen
  Gebieten, *Jahresber. Deutsch. Math.-Verein.* 53 (1943), 57–65.
- C. Weber, A local compactness theorem for Maxwell's equations, *Math. Methods Appl. Sci.* 2
  (1980), 12–25.
- R. Picard, An elementary proof for a compact imbedding result in generalized electromagnetic
  theory, *Math. Z.* 187 (1984), 151–164.
- J. A. Stratton and L. J. Chu, Diffraction theory of electromagnetic waves, *Phys. Rev.* 56
  (1939), 99–107.
- *NIST Digital Library of Mathematical Functions*, https://dlmf.nist.gov/, Chapter 10. Cited as
  DLMF.
