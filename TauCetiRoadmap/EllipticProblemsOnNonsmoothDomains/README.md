# Roadmap: elliptic problems on nonsmooth domains

**Summary.** The Dirichlet problem `−Δu = f` with `f ∈ L²` has a solution in `H²` on a bounded
domain with a `C^{1,1}` boundary. On a domain with corners, edges or conical points, or when the
boundary condition changes from Dirichlet to Neumann along part of the boundary, this fails: near a
corner of opening angle `ω > π` the solution behaves like `r^{π/ω} sin(πθ/ω)`, which is not in `H²`.
This roadmap builds the theory that replaces it. On convex domains the solution is in `H²` after
all, with the sharp bound `‖∇²u‖ ≤ ‖Δu‖` (Kadlec, Miranda–Talenti), and Cordes' condition carries
this to equations `a : ∇²u = f` with measurable coefficients. On polygons the solution is a regular
part in `H²` plus explicit singular functions at the corners, with coefficients given by integrals
of `f` against dual singular functions; the solution is in `H²` for every `f` exactly when the
polygon is convex, and in `W^{2,p}` up to a Fredholm index that depends on the angles and on `p`.
Kondratiev's theory explains all of this: in weighted spaces near a conical point, the problem is
Fredholm exactly when no eigenvalue of an operator pencil on the cross-section lies on a line fixed
by the weight, the index jumps by the multiplicities of the eigenvalues crossed, and the solution
expands in powers `r^λ`. The same theory at infinity describes exterior problems and domains with
conical ends. On polyhedra the Dirichlet problem has solutions in `H^{3/2+ε}`; a mixed problem on a
smooth domain in three dimensions whose Dirichlet and Neumann parts meet along a smooth curve has
solutions in `H^{3/2−ε}` for every `ε > 0`, and some not in `H^{3/2}`; and the Lamé and Stokes
systems have explicit corner exponents, among them Moffatt's complex exponents in narrow corners.

It builds on [PDE](../PDE/README.md), whose weak Dirichlet, Neumann and mixed problems and `W^{2,p}`
theory on `C^{1,1}` domains are its starting point, and on
[GeneralEllipticBoundaryProblems](../GeneralEllipticBoundaryProblems/README.md), whose estimates on
smooth domains are used away from the singular points and give the parameter-dependent estimates of
the operator pencils.
[FunctionSpacesOnDomainsAndBoundaries](../FunctionSpacesOnDomainsAndBoundaries/README.md) supplies
the fractional Sobolev spaces on domains and the traces,
[EllipticSystemsAndElasticity](../EllipticSystemsAndElasticity/README.md) the weak Lamé and Stokes
problems, and [PositiveMass](../PositiveMass/README.md) the weighted theory of second-order
operators on asymptotically Euclidean ends in dimension at least three, which Layer 7 extends. Layer
1 discharges the `H²`-regularity hypothesis of the finite element roadmaps for Lipschitz
coefficients on convex polygons and polyhedra.

Layer 1 proves Kadlec's theorem on convex domains through smooth convex approximation and a boundary
identity with the mean curvature. Layer 2 proves the Miranda–Talenti estimate and Cordes' theorem,
with the field `I + b x̂ ⊗ x̂` showing that Cordes' threshold is sharp. Layers 3 and 4 treat
polygons: the singular functions, the decomposition of the solution and `H²` regularity, for
Dirichlet, Neumann and mixed conditions. Layer 5 sets up Kondratiev's weighted spaces, the Mellin
transform and the operator pencils, and solves the model problem in a cone; Layer 6 proves the
Fredholm theory on domains with conical points, computes the exponents of the Laplacian from the
eigenvalues of the cross-section, and gives `W^{2,p}` regularity and the index on polygons. Layer 7
is the same theory at infinity. Layer 8 treats wedges and polyhedra, Layer 9 mixed problems in
dimension `d ≥ 3`, and Layer 10 the corner singularities of the Lamé and Stokes systems.

The main sources are Grisvard (1985), Kozlov, Maz'ya and Rossmann (1997, 2001), Maz'ya and Rossmann
(2010), Dauge (1988, 1989), Kondratiev (1967), Kadlec (1964), Talenti (1965), Maugeri, Palagachev
and Softova (2000), Nirenberg and Walker (1973), McOwen (1979), Lockhart and McOwen (1985), Savaré
(1998), Kellogg and Osborn (1976), Williams (1952), Moffatt (1964) and, for `p ≠ 2` in Layers 5
and 6, Maz'ya and Plamenevskiĭ (1978). The routes cite Kadlec, Kondratiev and Lockhart–McOwen by
theorem and page, and the others by chapter, section or topic.

## Conventions

- **Space.** `d ≥ 2` is the dimension, and `ℝ^d` carries the Euclidean inner product. A point is
  written `x = rϑ` with `r = |x|` and `ϑ ∈ S^{d−1}`. In the plane `ℝ² = ℂ`, `z = x + iy = re^{iθ}`,
  and `z^a = r^a e^{iaθ}` for `|θ| < π` is Mathlib's principal power `Complex.cpow`.
  `Suggested.lean` works on `EuclideanSpace ℝ (Fin d)`, and on `ℂ` for the plane.
- **Operators.** `Δ = Σ ∂_i²` is Mathlib's Laplacian (`InnerProductSpace.instLaplacian`, notation
  `Δ`), so the equations are written `−Δu = f`. `∇²u` is the Hessian, `|∇²u|² = Σ_{i,j} (∂_i∂_j u)²`
  its squared Frobenius norm (`hessianSq` in `Suggested.lean`) and `‖∇²u‖` the `L²` norm of `|∇²u|`.
  For a matrix field `a`, `a : ∇²u = Σ_{i,j} a_{ij}∂_i∂_j u`. Tau Ceti's `Wkp.iteratedGradient 1 u`
  takes values in `E →L[ℝ] E`; `hessEntry` in `Suggested.lean` reads off its entries `∂_i∂_j u`.
- **Function spaces.** `W^{k,p}(Ω)` is Tau Ceti's `Wkp volume Ω p k`, `H^k = W^{k,2}`, and `H¹₀(Ω)`
  is Tau Ceti's `W1p0 volume Ω 2`. For real `s ≥ 0`, `H^s(Ω)` is
  FunctionSpacesOnDomainsAndBoundaries' restriction space, which is its `W^{s,2}(Ω)` on bounded
  Lipschitz domains (its Conventions, §1.2 and §7.3). For a relatively open `Γ ⊆ ∂Ω` admissible in
  the sense of PDE §1.8, `H¹_Γ(Ω)` is PDE §1.8's space of functions vanishing on `Γ`.
- **Domains.** A bounded Lipschitz domain is PDE §1.6's (Tau Ceti's `Set.IsLipschitzDomainWith` on
  `ℝ × E`), with trace `T`, surface measure `σ` and outer unit normal `ν`. `C^{1,1}` domains are PDE
  §9.1's and `C^{k,1}` domains FunctionSpacesOnDomainsAndBoundaries §5.1's; a domain is smooth when
  it is `C^{k,1}` for every `k`. `C^k(Ω̄)` holds the functions on `Ω` whose derivatives of order at
  most `k` extend continuously to `Ω̄`.
- **Weak solutions.** The weak solution of the Dirichlet problem `−Δu = f`, `u ∈ H¹₀(Ω)`, is PDE
  §4.2's; weak Neumann and mixed solutions, with Dirichlet part `Γ_D` and Neumann part
  `Γ_N = ∂Ω ∖ Γ̄_D`, are PDE §4.5's, where `Γ_D` is the admissible boundary part. A Neumann problem
  has `Γ_D = ∅` and needs `∫_Ω f = 0`. `Suggested.lean` writes the weak Dirichlet problem for `−Δ`
  as `IsWeakLaplaceDirichlet`, and the weak Neumann problem inline in `kadlec_neumann`.
- **Polygons.** A bounded polygon is a bounded connected Lipschitz domain `Ω ⊂ ℝ²` whose boundary is
  a finite union of closed segments. Its corners `S_1, …, S_J` are the points of `∂Ω` near which
  `∂Ω` is not a single segment, together with, for a mixed problem, the points of a segment where
  the boundary condition changes. The interior angle at `S_j` is `ω_j ∈ (0, 2π)`, with `ω_j = π`
  only at a change of boundary condition. `(r_j, θ_j)` are polar coordinates at `S_j` with `Ω` given
  near `S_j` by `0 < θ_j < ω_j`, and `η_j` is a smooth cutoff equal to `1` near `S_j` whose support
  meets only the two segments through `S_j`.
- **Cones.** For an open connected `G ⊊ S^{d−1}` with smooth boundary, or `G = S^{d−1}`, the cone is
  `K_G = {rϑ : r > 0, ϑ ∈ G}`. In the plane the sector of opening `ω ∈ (0, 2π]` is
  `K_ω = {re^{iθ} : r > 0, 0 < θ < ω}`; `Suggested.lean` uses the rotated sector
  `{re^{iθ} : r > 0, |θ| < ω/2}` (`rotatedSector`) for `ω < 2π`, where the singular functions are
  real and imaginary parts of `z^{π/ω}`.
- **Kondratiev spaces** (§5.1). For `l ∈ ℕ`, `1 < p < ∞` and `β ∈ ℝ`, `V^l_{p,β}` has the norm
  `‖u‖^p = Σ_{|α| ≤ l} ∫ r^{p(β−l+|α|)} |∂^α u|^p dx`, with `r` the distance to the vertex, edge or
  interface in question. At a vertex in `ℝ^d` the line of `V^l_{p,β}` is `Re λ = l − β − d/p`; along
  an edge or interface of codimension `k` it is `Re λ = l − β − k/p`, for the exponents of the
  transversal problem.
- **Mellin transform.** `ũ(λ) = ∫_0^∞ r^{−λ−1} u(r) dr`, Mathlib's `mellin u (−λ)`; it turns `r∂_r`
  into multiplication by `λ`.
- **Fredholm operators.** Fredholm is Mathlib's `ContinuousLinearMap.IsFredholm` and the index is
  Tau Ceti's `ContinuousLinearMap.index`, `dim ker − codim range`.
- **Elasticity.** In Layer 10 the material is isotropic and in plane strain, with shear modulus
  `μ > 0` and Poisson's ratio `−1 < ν < 1/2`, and `κ = 3 − 4ν ∈ (1, 7)`. The Lamé operator of
  EllipticSystemsAndElasticity is `μΔu + (μ/(1 − 2ν))∇ div u`, its Lamé constant `λ` being
  `2μν/(1 − 2ν)`; the letter `λ` is kept for exponents. The Stokes system is `−Δu + ∇p = f`,
  `div u = 0`.
- **Reused letters.** `λ` is an exponent or an eigenvalue of a pencil and, in §1.3 and §2.2, an
  ellipticity constant; `μ` is an eigenvalue of the cross-section and, in Layer 10, the shear
  modulus. `ν` is the outer normal and, in Layer 10, Poisson's ratio. `θ` is an angle and `ϑ` a
  point of the sphere. `ω` is an opening angle; `G` a cross-section; `K` a cone or a compact
  operator; `S` a singular function and `S_j` a corner; `z_j` a dual singular function; `η` and `χ`
  cutoffs; `c` a coefficient or a constant; `γ` a function in §2.2 and a weight exponent in §5.1;
  `δ` a distance in §1.1 and a weight in Layer 7; `p` an exponent and, in Layer 10, the pressure;
  `𝓗` is the sum of the principal curvatures and `II` the second fundamental form.
- **Constants** depend only on the data listed with them.

## Layer 1: convex domains, Kadlec's theorem

On a convex domain the Dirichlet and Neumann problems are `H²`-regular although the boundary may
have corners and edges. The route approximates the domain from inside by smooth convex domains,
where an integration by parts produces a boundary term with the sign of the curvature.

### 1.1 Smooth convex approximation

Let `Ω ⊂ ℝ^d` be a nonempty bounded convex open set. Prove:

- **Approximation** (`exists_contDiff_convex_inner_approx`). For every `δ > 0` there is a smooth
  convex `g : ℝ^d → ℝ` with `∇g ≠ 0` on `{g = 1}` such that `Ω_δ = {g < 1}` satisfies
  `{x ∈ Ω : dist(x, ℝ^d ∖ Ω) > δ} ⊆ Ω_δ ⊆ Ω`. So `Ω_δ` is a bounded convex domain with smooth
  boundary, and the `Ω_δ` exhaust `Ω` as `δ → 0`.
- **Uniform geometry.** If `B(x_0, ρ) ⊆ Ω ⊆ B(x_0, R)`, then for `δ < ρ/2` the domains `Ω_δ` contain
  `B(x_0, ρ/2)` and are Lipschitz with a constant depending only on `R/ρ`, so that the extension
  operators and Rellich's theorem of PDE §1.6 hold on them with constants depending only on `d`, `ρ`
  and `R`.

Route: let `g_0` be the gauge of `Ω − x_0`, `g_0(x) = inf{t > 0 : x_0 + (x − x_0)/t ∈ Ω}` (Mathlib's
`gauge`). It is convex, Lipschitz with constant `1/ρ`, and `Ω = {g_0 < 1}`
(`setOfPred_gauge_lt_one_eq_self_of_isOpen`). If `dist(x, ℝ^d ∖ Ω) > δ`, the point
`x + δ(x − x_0)/|x − x_0|` lies in `Ω̄`, so `g_0(x) ≤ |x − x_0|/(|x − x_0| + δ) ≤ R/(R + δ)`. With a
smooth even mollifier `φ_ε` supported in `B(0, ε)`, `g = g_0 ∗ φ_ε + ε/ρ` is smooth and convex with
`g_0 ≤ g ≤ g_0 + 2ε/ρ`; for `2ε/ρ < δ/(R + δ)` the two inclusions follow. Since
`min g ≤ g(x_0) ≤ 2ε/ρ < 1`, convexity gives `⟨∇g(x), x_0 − x⟩ ≤ g(x_0) − g(x) < 0` where
`g(x) = 1`, so `∇g ≠ 0` there and `{g < 1}` has smooth boundary by the implicit function theorem.
The Lipschitz constant of the boundary charts of a convex set between `B(x_0, ρ/2)` and `B(x_0, R)`
is bounded by `2R/ρ`, since the boundary is a radial graph over `S^{d−1}` about `x_0` (Grisvard,
Chapter 1).

*Needs:* PDE §1.6 (Lipschitz domains, extension and Rellich's theorem); Mathlib `gauge`,
`setOfPred_gauge_lt_one_eq_self_of_isOpen`, `ContDiffBump`, `MeasureTheory.convolution` and
`HasStrictFDerivAt.implicitFunction`.

**Checks.**

- For the unit square `(−1, 1)²` and `x_0 = 0` the gauge is `max(|x|, |y|)`; it is not
  differentiable on the diagonals, and its mollification `g` is smooth with level sets that round
  the corners.
- `∇g ≠ 0` needs `min g < 1`: the function `g = g_0 ∗ φ_ε + 1` has `{g < 1} = ∅`.

### 1.2 The boundary identity

Let `Ω ⊂ ℝ^d` be a bounded domain with smooth boundary, `ν` its outer unit normal, `II` its second
fundamental form `II(X, Y) = ⟨∇_X ν, Y⟩` on tangent vectors, and `𝓗 = tr II` the sum of the
principal curvatures. Prove (Grisvard, Chapter 3):

- **Dirichlet identity.** For `u ∈ C³(Ω̄)` with `u = 0` on `∂Ω`,
  `∫_Ω (Δu)² − ∫_Ω |∇²u|² = ∫_{∂Ω} 𝓗 (∂_ν u)² dσ`.
- **Neumann identity.** For `u ∈ C³(Ω̄)` with `∂_ν u = 0` on `∂Ω`, and `∇_T u` the tangential
  gradient, `∫_Ω (Δu)² − ∫_Ω |∇²u|² = ∫_{∂Ω} II(∇_T u, ∇_T u) dσ`.
- **Convex domains.** If `Ω` is convex, `II ≥ 0` and `𝓗 ≥ 0`, so in both cases
  `∫_Ω |∇²u|² ≤ ∫_Ω (Δu)²`.

Route: the field `V = Δu ∇u − ∇²u ∇u` lies in `C¹(Ω̄)` and `div V = (Δu)² − |∇²u|²`, the third
derivatives cancelling. The divergence theorem of GeometricMeasureTheory §6.2 extends to `W^{1,1}`
fields through the density of restrictions of test functions and the continuity of the trace at
`p = 1`, and for `V` continuous up to the boundary the trace is the restriction. On `∂Ω`, if `u = 0`
then `∇u = (∂_ν u)ν`, so `V · ν = ∂_ν u (Δu − ∇²u(ν, ν))`. Differentiating `u = 0` twice along a
curve `γ` in `∂Ω` with unit speed gives `∇²u(γ′, γ′) = II(γ′, γ′)∂_ν u`, because `γ″` has normal
component `−II(γ′, γ′)`, and summing over an orthonormal tangent frame gives
`Δu = ∇²u(ν, ν) + 𝓗∂_ν u`. If `∂_ν u = 0` then `V · ν = −∇²u(∇_T u, ν)`, and differentiating
`⟨∇u, ν⟩ = 0` along `∇_T u` gives `∇²u(∇_T u, ν) = −II(∇_T u, ∇_T u)`. A convex domain with smooth
boundary has `ν` monotone, so `II ≥ 0`.

*Needs:* GeometricMeasureTheory §6.2 (the divergence theorem); Tau Ceti
`Wkp.denseRange_restrictL_ofTestFunctionₗ_top_of_isLipschitzDomainWith` and `W1p.frontierTrace`.

**Checks.**

- Unit disc, `u = 1 − r²`: `∇²u = −2I`, so `∫|∇²u|² = 8π`, `∫(Δu)² = 16π`, and the boundary term is
  `∫_0^{2π} 1 · 2² dθ = 8π`.
- Unit disc, Neumann, `u = 3x − x³ − xy² = (3r − r³) cos θ`: `∂_r u = 0` at `r = 1`, `Δu = −8x`,
  `∫(Δu)² = 16π`, `∫|∇²u|² = 12π`, and the boundary term is `∫_0^{2π} (2 sin θ)² dθ = 4π`.
- The sign matters: for radial `u` in the plane, `(Δu)² − |∇²u|² = r^{−1}(u′²)′`. On the annulus
  `1 < r < 2`, `u = (r − 1)(2 − r)²` vanishes on both circles, with `u′(1) = 1` and `u′(2) = 0`, so
  `∫(Δu)² − ∫|∇²u|² = 2π(u′(2)² − u′(1)²) = −2π`: the inner circle has `𝓗 = −1` and length `2π`, and
  the bound `∫|∇²u|² ≤ ∫(Δu)²` fails on this nonconvex domain.

### 1.3 Kadlec's theorem

Let `Ω ⊂ ℝ^d` be a nonempty bounded convex open set. Prove (Kadlec 1964, the theorem on p. 386,
for the Dirichlet problem with Lipschitz coefficients and some constant; Grisvard, Chapter 3, for
the constant `1` and the Neumann bullet):

- **Dirichlet** (`kadlec_dirichlet`). For `f ∈ L²(Ω)` the weak solution `u ∈ H¹₀(Ω)` of `−Δu = f`
  lies in `H²(Ω)` and `‖∇²u‖ ≤ ‖f‖_{L²(Ω)}`.
- **Neumann.** For `f ∈ L²(Ω)` with `∫_Ω f = 0`, every weak solution `u ∈ H¹(Ω)` of the Neumann
  problem `−Δu = f` lies in `H²(Ω)` and `‖∇²u‖ ≤ ‖f‖_{L²(Ω)}` (`kadlec_neumann`).
- **Variable coefficients.** Let `A : Ω̄ → ℝ^{d×d}` be Lipschitz with `A(x)ξ · ξ ≥ λ|ξ|²` and
  `|A(x)| ≤ Λ`, `λ > 0`, and `c ∈ L^∞(Ω)` with `c ≥ 0`. For `f ∈ L²(Ω)` the weak solution
  `u ∈ H¹₀(Ω)` of `−div(A∇u) + cu = f` lies in `H²(Ω)` and `‖u‖_{H²(Ω)} ≤ C‖f‖_{L²(Ω)}` with `C`
  depending on `d`, `λ`, `Λ`, the Lipschitz constant of `A`, `‖c‖_∞` and the diameter of `Ω`. `A`
  need not be symmetric.

Route (Dirichlet): for `f ∈ C_c^∞(Ω)` let `u_δ ∈ H¹₀(Ω_δ)` solve `−Δu_δ = f` on the domains of §1.1
(for `δ` small, `supp f ⊂ Ω_δ`). By PDE §5.6 and the Schauder regularity of
GeneralEllipticBoundaryProblems §3.2, `u_δ ∈ C³(Ω̄_δ)`, so §1.2 gives `‖∇²u_δ‖_{L²(Ω_δ)} ≤ ‖f‖`, and
`‖∇u_δ‖ ≤ C‖f‖` by Poincaré's inequality with a constant depending on the diameter. Extended by
zero, `u_δ` is bounded in `H¹₀(Ω)`; a weak limit `u` is the weak solution on `Ω`, since every test
function is supported in `Ω_δ` for small `δ`, and on each compact subset of `Ω` the Hessians
converge weakly, so `‖∇²u‖ ≤ ‖f‖` by lower semicontinuity. Uniqueness of the weak solution (PDE
§4.2) and the density of `C_c^∞(Ω)` in `L²(Ω)` give every `f`. Route (Neumann): first solve
`−Δw + w = g` with `g ∈ C_c^∞(Ω)` on `Ω_δ` (GeneralEllipticBoundaryProblems §§8.1–8.2 for existence
and regularity), with `‖∇²w_δ‖ ≤ ‖Δw_δ‖` by §1.2; §1.1's uniform extension and Rellich's theorem
give a limit `w` that is the weak solution on `Ω` with `‖∇²w‖ ≤ ‖w − g‖`, and density extends this
to `g ∈ L²(Ω)`. A weak Neumann solution `u` of `−Δu = f` is the solution `w` for `g = f + u`, so
`‖∇²u‖ ≤ ‖Δu‖ = ‖f‖`. Route (variable coefficients): on the convex sets `Ω_δ ∩ B(x_0, ρ)` freeze `A`
at `x_0`; the substitution `y = A_s(x_0)^{−1/2}x`, with `A_s` the symmetric part, maps convex sets
to convex sets and turns the frozen operator into `−Δ`, so the Dirichlet bound gives
`‖∇²v‖ ≤ C(λ, Λ)‖A_s(x_0) : ∇²v‖` for `v ∈ H²(Ω_δ ∩ B) ∩ H¹₀(Ω_δ ∩ B)`. Apply it to `χu_δ` with a
cutoff `χ` supported in `B(x_0, ρ)`, absorb `(A − A(x_0)) : ∇²(χu_δ)` for `ρ` small, and sum over a
cover of `Ω̄` by `C(d)(diam Ω/ρ)^d` balls; GeneralEllipticBoundaryProblems §5.2 (the Dirichlet
problem in `W^{2,p}` with index `0`) gives the `u_δ ∈ H²(Ω_δ)`, and the limit is taken as before.

*Needs:* §1.1, §1.2; PDE §1.5 (Poincaré's inequality), §1.6 (extension and Rellich's theorem), §4.2
(the weak Dirichlet problem), §4.5 (the weak Neumann problem) and §5.6 (the Dirichlet problem in
`C^{2,α}`); GeneralEllipticBoundaryProblems §3.2 (Schauder regularity), §5.2 (the Dirichlet problem
for variable coefficients in `W^{2,p}`), §8.1 and §8.2 (the Neumann problem); Tau Ceti `Wkp`,
`Wkp.firstOrder`, `Wkp.iteratedGradient` and `W1p0`.

**Checks.**

- Unit disc, `f = 1`: `u = (1 − r²)/4`, `∇²u = −I/2`, so `‖∇²u‖² = π/2 ≤ ‖f‖² = π`.
- On a polygon, convex or not, `∫(Δu)² = ∫|∇²u|²` for `u ∈ H²(Ω) ∩ H¹₀(Ω)` (Grisvard, Chapter 4):
  the sides are straight, so `𝓗 = 0` on them, and the corners contribute nothing. So the bound is an
  equality on convex polygons: on `(0, π)²`, `u = sin x sin y` has `∫(Δu)² = 4∫u² = π²` and
  `∫|∇²u|² = 2∫sin²x sin²y + 2∫cos²x cos²y = π²`.
- Convexity cannot be dropped: on the L-shaped domain `(−1, 1)² ∖ ([0, 1) × (−1, 0])`, with polar
  angle `θ ∈ (0, 3π/2)` at `0` and a cutoff `η` near `0`, `η r^{2/3} sin(2θ/3)` lies in `H¹₀` with
  `Δ` of it in `L²`, and is not in `H²`.

### Dependencies

PDE §1.5, §1.6, §4.2, §4.5 and §5.6; GeneralEllipticBoundaryProblems §3.2, §5.2, §8.1 and §8.2;
GeometricMeasureTheory §6.2; Tau Ceti's Sobolev spaces, their traces and the density of test
functions; Mathlib's gauge, convolution and implicit function theorem.

## Layer 2: convex domains, Miranda–Talenti and Cordes

### 2.1 The Miranda–Talenti estimate

Let `Ω ⊂ ℝ^d` be a nonempty bounded convex open set. Prove (Talenti 1965; Grisvard, Chapter 3;
Maugeri–Palagachev–Softova, on the Miranda–Talenti estimate):

- **Estimate** (`miranda_talenti`). For every `u ∈ H²(Ω) ∩ H¹₀(Ω)`, `‖∇²u‖ ≤ ‖Δu‖_{L²(Ω)}`
  (`integral_hessian_sq_le_integral_laplacian_sq` for `u ∈ C²` near `Ω̄` vanishing on `∂Ω`).
- **Sharpness.** For `u ∈ C_c^∞(ℝ^d)`, `∫|∇²u|² = ∫(Δu)²`
  (`integral_hessian_sq_eq_of_hasCompactSupport`, for `u ∈ C²` with compact support), so the
  constant `1` is the least possible on every `Ω`.

Route: `u` is the weak solution of `−Δu = f` with `f = −Δu`, since `∫∇u · ∇v = −∫Δu v` for
`v ∈ C_c^∞(Ω)`; §1.3 and the uniqueness of PDE §4.2 give the estimate. For compact support, two
integrations by parts give `∫∂_i∂_j u ∂_i∂_j u = ∫∂_i²u ∂_j²u`.

*Needs:* §1.3; PDE §4.2 (uniqueness of the weak solution); Mathlib's integration by parts on the
whole space.

**Checks.**

- On `(0, π)²`, `u = sin x sin y` gives equality, as in §1.3's Checks.
- Convexity is needed: on the annulus `1 < r < 2`, `u = (r − 1)(2 − r)²` vanishes on both circles,
  lies in `H² ∩ H¹₀`, and has `∫|∇²u|² = ∫(Δu)² + 2π` by §1.2's Checks.

### 2.2 Cordes' condition

A matrix `a ∈ ℝ^{d×d}` with `a ≠ 0` satisfies **Cordes' condition** with `ε ∈ (0, 1]` (`IsCordes`)
when `(tr a)² ≥ (d − 1 + ε)|a|²`, `|a|` the Frobenius norm (`frobSq` for `|a|²`). Prove (Talenti
1965; Maugeri–Palagachev–Softova, on Cordes' condition):

- **Algebra** (`frobSq_smul_sub_one` and `frobenius_smul_sub_one_le`). If `a` satisfies Cordes'
  condition with `ε` and `γ = tr a/|a|²`, then `|γa − I|² = d − (tr a)²/|a|² ≤ 1 − ε`.
- **The plane** (`isCordes_of_two`). Every symmetric `a ∈ ℝ^{2×2}` with `λ|ξ|² ≤ aξ · ξ ≤ Λ|ξ|²`,
  `0 < λ`, satisfies Cordes' condition with `ε = 2λΛ/(λ² + Λ²)`.
- **Strong solutions.** Let `Ω` be a nonempty bounded convex open set and `a : Ω → ℝ^{d×d}`
  measurable, bounded and symmetric with `a(x)ξ · ξ ≥ λ|ξ|²`, `λ > 0`, satisfying Cordes' condition
  with `ε` almost everywhere. For every `f ∈ L²(Ω)` there is exactly one `u ∈ H²(Ω) ∩ H¹₀(Ω)` with
  `a : ∇²u = f` almost everywhere, and `‖∇²u‖ ≤ ‖f‖/(λ(1 − √(1 − ε)))`. In the plane this holds for
  every such `a`. `cordes_strong_solution` states the existence and uniqueness.
- **Sharpness** (`isCordes_one_add_proj_iff` at one unit vector, `laplacian_add_proj_rpow`, and
  `integrableOn_hessian_sq_norm_rpow_iff` for the Hessian of `|x|^α`). Let `d ≥ 3`, `b > −1` and
  `a(x) = I + b x̂ ⊗ x̂`, `x̂ = x/|x|`. Then `a` satisfies Cordes' condition with some `ε ∈ (0, 1]`
  at every `x ≠ 0` if and only if `b < d/(d − 2)`. For `b > d/(d − 2)` with `b ≠ d − 2` and
  `α = (2 + b − d)/(1 + b)`, `u = |x|^α − 1` is a nonzero element of `H²(B_1) ∩ H¹₀(B_1)` with
  `a : ∇²u = 0` almost everywhere, and for `b = d − 2`, which exceeds `d/(d − 2)` when `d ≥ 5`,
  `u = log|x|` plays this role, so uniqueness fails for every `b > d/(d − 2)`. For `x ≠ 0`,
  `Δ|x|^α + b|x|^{−2}∇²(|x|^α)(x, x) = α|x|^{α−2}((d + α − 2) + b(α − 1))`.

Route: `|γa − I|² = γ²|a|² − 2γ tr a + d`. In the plane the eigenvalues `a_1, a_2 ∈ [λ, Λ]` give
`(tr a)² − (1 + ε)|a|² = 2a_1a_2 − ε(a_1² + a_2²)`, and `2t/(1 + t²)` with `t = a_1/a_2` is least at
`t = Λ/λ`. For the strong solutions, `γ ≤ √d/|a| ≤ 1/λ`, and `a : ∇²u = f` is equivalent to
`Δu = γf − (γa − I) : ∇²u`. The map sending `w ∈ H² ∩ H¹₀` to the solution `v` of
`Δv = γf − (γa − I) : ∇²w` given by §1.3 is a contraction for the norm `‖∇²·‖`, which is equivalent
to the `H²` norm on `H² ∩ H¹₀` by §2.1 and Poincaré's inequality: §2.1 and the pointwise
Cauchy–Schwarz inequality give `‖∇²(v_1 − v_2)‖ ≤ √(1 − ε)‖∇²(w_1 − w_2)‖`. For the field `a`,
`tr a = d + b` and `|a|² = d + 2b + b²`, and `(d − 1)(d + 2b + b²) < (d + b)²` is
`(d − 2)b² − 2b − d < 0`, that is `−1 < b < d/(d − 2)`. The identity follows from
`∇²|x|^α = α|x|^{α−2}(I + (α − 2)x̂ ⊗ x̂)`, and `u ∈ H²(B_1)` because `α > 2 − d/2`, which is
`b > d/(d − 2)`.

*Needs:* §1.3, §2.1; PDE §1.5 (Poincaré's inequality); Mathlib `Matrix.trace`, `Matrix.vecMulVec`,
`Matrix.IsHermitian.eigenvalues` and the Banach fixed-point theorem (`ContractingWith.fixedPoint`).

**Checks.**

- `d = 3`, `b = 4`: `a` is uniformly elliptic with `λ = 1`, `Λ = 5`, the threshold is `3`, and
  `α = 3/5 > 1/2`, so `|x|^{3/5} − 1 ∈ H²(B_1) ∩ H¹₀(B_1)` is a nonzero solution of `a : ∇²u = 0`.
  The same field and function are PDE §5.7's example that `W^{2,p}` theory needs coefficients in
  VMO.
- `a = cI` with `c > 0` satisfies Cordes' condition with `ε = 1`; then `γa − I = 0` and the bound is
  `‖∇²u‖ ≤ ‖f‖/λ`, which is §1.3's bound for `Δu = f/c`.
- `d = 2`, `a = diag(1, 4)`: `ε = 8/17`, and directly `(tr a)²/|a|² = 25/17 = 1 + 8/17`.

### Dependencies

Layer 1; PDE §1.5 and §4.2; Mathlib's matrices, eigenvalues of symmetric matrices, integration by
parts and the Banach fixed-point theorem.

## Layer 3: polygons, the Dirichlet problem

### 3.1 Singular functions in a sector

Let `0 < ω < 2π`, `a = π/ω` and, in the sector `K_ω`, `S_ω = r^a sin(aθ)`; in the rotated sector
`|θ| < ω/2` the same function is `Re z^{π/ω}` (`sectorDirichletSingular`). Prove (Grisvard, Chapters
4 and 5):

- **Harmonic, zero on the sides** (`harmonicOnNhd_sectorDirichletSingular`,
  `sectorDirichletSingular_eq_zero_of_arg`, `continuousOn_sectorDirichletSingular`). `S_ω` is
  harmonic in `K_ω` and continuous on its closure, and vanishes on both sides.
- **Integrability.** `S_ω ∈ H¹(K_ω ∩ B_1)` for every `ω`
  (`integrableOn_fderiv_sq_sectorDirichletSingular`, for `|∇S_ω|²`). `S_ω ∈ W^{2,p}(K_ω ∩ B_1)`,
  `1 ≤ p < ∞`, if and only if `a = 1` or `a > 2 − 2/p`
  (`integrableOn_hessian_rpow_sectorDirichletSingular_iff`, for the `p`-th power of the operator
  norm of the Hessian); in particular `|∇²S_ω|² ∈ L¹(K_ω ∩ B_1)` if and only if `ω ≤ π`
  (`integrableOn_hessian_sectorDirichletSingular_iff`, with the operator norm). For `a ∉ ℕ`,
  `S_ω ∈ H^s(K_ω ∩ B_1)` if and only if `s < 1 + a`; for `a ∈ ℕ`, `S_ω` is the harmonic polynomial
  `Im z^a` in the coordinates of `K_ω`.
- **Homogeneous functions in `H^s`.** Let `d ≥ 2`, `G ⊆ S^{d−1}` open, `s ≥ 0`, `k ∈ ℕ` and `λ ∈ ℂ`
  with `Re λ > s − d/2`, and let `φ` be a function on `G` whose extension `φ(x/|x|)` lies in `H^s`
  on `K_G ∩ {1/2 < |x| < 2}`. Then `r^λ (log r)^k φ(x/|x|) ∈ H^s(K_G ∩ B_1)`.
- **Dual singular function** (`harmonicOnNhd_sectorDirichletDual`,
  `sectorDirichletDual_eq_zero_of_arg`, `integrableOn_sq_sectorDirichletDual_iff`).
  `S_ω^− = r^{−a} sin(aθ)`, in the rotated sector `Re z^{−π/ω}` (`sectorDirichletDual`), is harmonic
  in `K_ω`, vanishes on the sides, and lies in `L²(K_ω ∩ B_1)` if and only if `ω > π`.
- **Expansion.** If `u ∈ H¹(K_ω ∩ B_ρ)` is harmonic in `K_ω ∩ B_ρ` with trace `0` on the two sides,
  then `u = Σ_{k≥1} c_k r^{ka} sin(kaθ)`, converging in `H¹(K_ω ∩ B_{ρ′})` for every `ρ′ < ρ`.

Route: in the plane `|∇²(Re F)|² = 2|F″|²` for holomorphic `F`, and `|F″| = a|a − 1| r^{a−2}` for
`F = z^a`, so `∫_{K_ω ∩ B_1} |∇²S_ω|^p` is a multiple of `∫_0^1 r^{p(a−2)+1} dr`. The fractional
statement for `s < 1 + a` is the bullet on homogeneous functions with `d = 2`, `k = 0` and `λ = a`.
For `s = 1 + a` and `m = ⌊s⌋`, the derivatives of order `m` of `S_ω` are homogeneous of degree
`s − m − 1` and not all zero, so by scaling each dyadic annulus contributes the same positive amount
to their Gagliardo seminorm of order `s − m`, and `S_ω ∉ H^{1+a}`. For homogeneous functions, split
`K_G ∩ B_1` by a dyadic partition of unity `η(2^j|x|)`, `j ≥ 0`, supported in
`2^{−j−1} < |x| < 2^{−j+1}`: rescaled by `x ↦ 2^{−j}x`, the `j`-th piece is `2^{−jλ}` times a
function with `H^s` norm `O((1 + j)^k)` near the unit annulus, and the dilation multiplies
`H^s(ℝ^d)` norms by at most `2^{j(s − d/2)}`, so the pieces have norms
`O((1 + j)^k 2^{−j(Re λ − s + d/2)})`, which sum. The expansion is the sine series in `θ` on
`(0, ω)`: each coefficient solves `(r∂_r)²c = (ka)²c`, so it is a combination of `r^{ka}` and
`r^{−ka}`, and the second is excluded by `u ∈ H¹`.

*Needs:* FunctionSpacesOnDomainsAndBoundaries §1.1 and §1.2 (the spaces `H^s` on domains); Mathlib
`Complex.cpow`, `AnalyticAt.harmonicAt_re`, `InnerProductSpace.HarmonicOnNhd` and
`AddCircle.fourierCoeffOn`.

**Checks.**

- `ω = 3π/2` (the L-shape): `a = 2/3`, so `S_ω ∉ H²`, `S_ω ∈ W^{2,p}` exactly for `p < 3/2`, and
  `S_ω ∈ H^s` exactly for `s < 5/3`.
- `ω = 2π/3` (the regular hexagon): `a = 3/2`, so `S_ω ∈ H²` and `S_ω ∈ W^{2,p}` exactly for
  `p < 4`.
- `ω = π/2`: `a = 2` and `S_ω = r² sin 2θ = 2xy`.
- `ω = 2π` (the slit, which is not a Lipschitz domain): `S_ω = r^{1/2} sin(θ/2)` has
  `|∇S_ω| = r^{−1/2}/2`, so `∇S_ω ∈ L^p` exactly for `p < 4`, as in PDE §5.2's Checks.

### 3.2 The decomposition for `f ∈ L²`

Let `Ω` be a bounded polygon with corners `S_j`, angles `ω_j` and `a_j = π/ω_j`, let
`J = {j : ω_j > π}`, and let `u ∈ H¹₀(Ω)` be the weak solution of `−Δu = f`, `f ∈ L²(Ω)`. For
`j ∈ J` let `z_j` be the **dual singular function**: `z_j ∈ L²(Ω)`, harmonic in `Ω`, with
`z_j − η_j r_j^{−a_j} sin(a_jθ_j) ∈ H¹₀(Ω)`. Prove (Grisvard, Chapters 4 and 5):

- **Existence of `z_j`.** `z_j` exists and is unique: `ζ = z_j − η_j r_j^{−a_j} sin(a_jθ_j)` solves
  `−Δζ = Δ(η_j r_j^{−a_j} sin(a_jθ_j))`, whose right side is smooth with support away from `S_j`.
- **Decomposition.** There are a unique `u_R ∈ H²(Ω) ∩ H¹₀(Ω)` and unique numbers `c_j`, `j ∈ J`,
  with `u = u_R + Σ_{j∈J} c_j η_j r_j^{a_j} sin(a_jθ_j)`, and
  `‖u_R‖_{H²(Ω)} + Σ_j |c_j| ≤ C‖f‖_{L²(Ω)}`.
- **Coefficients.** `c_j = (1/π)∫_Ω f z_j`.
- **`H²` regularity.** `−Δ : H²(Ω) ∩ H¹₀(Ω) → L²(Ω)` is injective with closed range
  `{f : ∫_Ω f z_j = 0 for j ∈ J}` of codimension `|J|`. It is onto if and only if `Ω` is convex.
- **Fractional regularity.** `u ∈ H^s(Ω)` for every `s < min(2, 1 + min_{j∈J} a_j)`, and if some
  `c_j ≠ 0` then `u ∉ H^{1+a_j}(Ω)`.

Route: localize with the `η_j`; away from the corners the solution is `H²` by PDE §5.7 on a smoothed
domain that agrees with `Ω` there. Near a corner, expand the localized solution in the sine series
`Σ_k v_k(r) sin(ka_jθ)` of §3.1 and, in each mode, take the Fourier transform in `t = log r` of
`e^{−t}v_k` (Mathlib's Plancherel theorem). The mode equation has the symbol `(1 + iξ)² − (ka_j)²`,
which vanishes for real `ξ` only if `ka_j = 1` and is bounded below by `c(1 + ξ² + k²)` uniformly in
the other `k`, and the weighted `L²` norms of `e^{−t}v_k` and of its first two derivatives in `t`
give the `H²` norm. So the localized solution is a function in `H²` plus, for each mode with
`0 < ka_j < 1`, a multiple of `r^{ka_j} sin(ka_jθ)`; the only such mode is `k = 1` with `ω_j > π`.
For the coefficients, apply Green's formula on `Ω ∖ B(S_j, ε)` to `u` and `z_j`: only the circle
`r_j = ε` contributes as `ε → 0`, and there
`−∫(−∂_r u z_j + u∂_r z_j)ε dθ → 2c_j a_j ∫_0^{ω_j} sin²(a_jθ) dθ = c_j a_jω_j = πc_j`, the
contributions of `u_R` vanishing because `u_R(S_j) = 0` and `∇u_R ∈ L^q` for every `q < ∞`. The
range statement follows, the `z_j` being linearly independent; a bounded polygon is convex exactly
when every `ω_j < π`, since a hole forces an angle above `π`.

*Needs:* §3.1; PDE §1.6 (traces), §4.2 (the weak Dirichlet problem) and §5.7 (the Dirichlet problem
in `W^{2,p}` on `C^{1,1}` domains); FunctionSpacesOnDomainsAndBoundaries §1.2 (the spaces `H^s` on
domains); GeometricMeasureTheory §6.2 (the divergence theorem); Mathlib `AddCircle.fourierCoeffOn`
and `MeasureTheory.Lp.fourierTransformₗᵢ`.

**Checks.**

- The L-shaped domain `(−1, 1)² ∖ ([0, 1) × (−1, 0])` has one reentrant corner, at `0`, with
  `ω = 3π/2`; `θ` runs from the positive `x`-axis to the negative `y`-axis.
  `u = η r^{2/3} sin(2θ/3)` lies in `H¹₀`, `Δu` is smooth with support away from `0`, and `u ∉ H²`;
  the range of `−Δ` on `H² ∩ H¹₀` has codimension `1`, and every solution with `f ∈ L²` lies in
  `H^s` for `s < 5/3`.
- On a convex polygon `J = ∅` and the decomposition is §1.3's `H²` regularity.
- The normalization of `c_j`: for `f = −Δ(η_j r_j^{a_j} sin(a_jθ_j))` the solution is
  `u = η_j r_j^{a_j} sin(a_jθ_j)` with `c_j = 1`, and Green's formula gives `∫ f z_j = π`.

### Dependencies

PDE §1.6, §4.2 and §5.7; FunctionSpacesOnDomainsAndBoundaries §1.1 and §1.2; GeometricMeasureTheory
§6.2; Mathlib's complex powers, harmonic functions, Fourier coefficients and Fourier transform.

## Layer 4: polygons, Neumann and mixed conditions

### 4.1 Singular functions for Neumann and mixed conditions

In the sector `K_ω`, `0 < ω < 2π`, a homogeneous harmonic function `r^λ φ(θ)` satisfies
`φ″ + λ²φ = 0`. Prove (Grisvard, Chapter 4):

- **Neumann on both sides.** The exponents are `kπ/ω`, `k ≥ 0`, with `S = r^{kπ/ω} cos(kπθ/ω)`;
  `k = 0` gives the constants. In the rotated sector the first nonconstant one is `Im z^{π/ω}` up to
  sign (`sectorNeumannSingular`), harmonic for `ω < 2π` (`harmonicOnNhd_sectorNeumannSingular`),
  with vanishing derivative in the angle on the sides (`fderiv_sectorNeumannSingular_I_mul`).
- **Dirichlet at `θ = 0`, Neumann at `θ = ω`.** The exponents are `(k + 1/2)π/ω`, `k ≥ 0`, with
  `S = r^{(k+1/2)π/ω} sin((k + 1/2)πθ/ω)`; in the rotated sector the first is `sectorMixedSingular`
  (`harmonicOnNhd_sectorMixedSingular`, `sectorMixedSingular_eq_zero_of_arg` and
  `fderiv_sectorMixedSingular_I_mul`). At a change of condition on a segment (`ω = π`) the first is
  `r^{1/2} sin(θ/2) = Im √z` (`mixedSingular`), harmonic in the upper half-plane
  (`harmonicOnNhd_mixedSingular`), zero on the positive axis (`mixedSingular_ofReal`), with
  vanishing normal derivative on the negative axis (`hasDerivWithinAt_mixedSingular`, as the
  one-sided derivative in `y` at `y = 0`).
- **`H²` near a corner** (`integrableOn_hessian_sectorNeumannSingular_iff` and
  `integrableOn_hessian_sectorMixedSingular_iff` for the first ones, with the operator norm). The
  singular functions at a corner all lie in `H²` near it if and only if no exponent lies in
  `(0, 1)`: with Dirichlet or Neumann conditions on both sides if and only if `ω ≤ π`, and with a
  change of condition if and only if `ω ≤ π/2`. At `ω = π` the exponent `1` belongs to the
  polynomial `y` or `x`, and at `ω = π/2` with a change of condition to `y`.

Route: the boundary conditions `φ(0) = 0` or `φ′(0) = 0` and `φ(ω) = 0` or `φ′(ω) = 0` on
`A cos λθ + B sin λθ`, and §3.1's computation of `|∇²S|²`. For a change of condition at `ω = π/2`,
the even reflection across the Neumann side turns the corner into a straight Dirichlet boundary,
which keeps `H²`.

*Needs:* §3.1; Mathlib `Complex.cpow` and `AnalyticAt.harmonicAt_im`.

**Checks.**

- Change of condition at `ω = 3π/2`: exponents `1/3, 1, 5/3`, and the exponent `1` belongs to
  `r sin θ = y`, which vanishes on `θ = 0` and has `∂_θ(r sin θ) = r cos θ = 0` at `θ = 3π/2`.
- Neumann on both sides of the L-shape: exponents `0, 2/3, 4/3`, so the solution is not in `H²` in
  general, through `r^{2/3} cos(2θ/3)`.
- `Im √(x + it) = √|x| + O(t²)` for `x < 0` and `t → 0⁺`, which is the vanishing normal derivative
  on the Neumann side.

### 4.2 The decomposition

Let `Ω` be a bounded polygon with Dirichlet part `Γ_D` and Neumann part `Γ_N`, both unions of
segments, `Γ_D` possibly empty, and assume that `1` is not a singular exponent at any corner. Let
`Λ_j` be the singular exponents at `S_j` in `(0, 1)` and, for `λ ∈ Λ_j`,
`S_{j,λ} = r_j^λ φ_{j,λ}(θ_j)` the singular function of §4.1, normalized so that
`∫_0^{ω_j} φ_{j,λ}² = ω_j/2`. Let `u` be the weak solution of the mixed problem of PDE §4.5 with
`f ∈ L²(Ω)`, and `∫_Ω f = 0` if `Γ_D = ∅`. Prove (Grisvard, Chapters 4 and 5):

- **Decomposition.** `u = u_R + Σ_j Σ_{λ∈Λ_j} c_{j,λ} η_j S_{j,λ}` with `u_R ∈ H²(Ω)` satisfying the
  boundary conditions, and `‖u_R‖_{H²} + Σ|c_{j,λ}| ≤ C(‖f‖ + ‖u‖_{L²})`.
- **Coefficients.** `c_{j,λ} = (λω_j)^{−1} ∫_Ω f z_{j,λ}`, where the dual singular function
  `z_{j,λ}` is harmonic, satisfies the homogeneous boundary conditions and
  `z_{j,λ} − η_j r_j^{−λ} φ_{j,λ}(θ_j) ∈ H¹_{Γ_D}(Ω)`; for a Neumann problem it is fixed by
  `∫_Ω z_{j,λ} = 0`.
- **`H²` regularity.** The solution lies in `H²` for every `f` if and only if every corner with
  Dirichlet or Neumann conditions on both sides has `ω_j < π` and every corner with a change of
  condition has `ω_j < π/2`. So a mixed problem whose condition changes inside a segment is not
  `H²`-regular.

Route: §3.2's, with the eigenfunctions `φ_{j,λ}` of §4.1 in place of the sine series, and Green's
formula on `Ω ∖ B(S_j, ε)`, where the Neumann sides contribute nothing because `∂_ν u = ∂_ν z = 0`
there, and `2λ ∫_0^{ω_j} φ² = λω_j`. At a corner with the Neumann condition on both sides the mode
`φ = 1` is treated by its equation `(r v_0′)′ = −r f_0` instead, where `u ∈ H¹` excludes `log r`;
this gives `v_0 − v_0(0) ∈ H²` near the corner. A corner with a change of condition at `ω_j < π/2`
has least exponent `π/(2ω_j) > 1`.

*Needs:* §3.2, §4.1; PDE §1.8 (the space `H¹_Γ`), §4.5 (the weak mixed and Neumann problems) and
§5.7 (`W^{2,p}` regularity on `C^{1,1}` domains); GeneralEllipticBoundaryProblems §8.1 (regularity
of the Neumann problem); GeometricMeasureTheory §6.2 (the divergence theorem); Mathlib
`MeasureTheory.Lp.fourierTransformₗᵢ`.

**Checks.**

- With Dirichlet conditions on both sides, `λ = π/ω_j` and `(λω_j)^{−1} = 1/π`, which is §3.2's
  coefficient.
- At a change of condition on a segment, `λ = 1/2`, `ω = π` and the coefficient is `(2/π)∫ f z`; the
  singular function `r^{1/2} sin(θ/2)` lies in `H^s` exactly for `s < 3/2`.

### Dependencies

Layer 3; PDE §1.8, §4.5 and §5.7; GeneralEllipticBoundaryProblems §8.1; GeometricMeasureTheory §6.2;
Mathlib's complex powers, harmonic functions and Fourier transform.

## Layer 5: Kondratiev's theory in a cone

Layers 3 and 4 compute the corner singularities of the Laplacian in the plane by separation of
variables. Kondratiev's theory gives them for every elliptic boundary problem in a cone of any
dimension: the Mellin transform in `r` turns the problem into a family of problems on the
cross-section `G`, an operator pencil in the spectral parameter `λ`, and the weighted spaces of §5.1
are those in which the transform is an isometry onto a space on a line `Re λ = const`.

### 5.1 Weighted spaces and Hardy's inequality

Let `K = K_G`, `l ∈ ℕ`, `1 < p < ∞` and `β ∈ ℝ`, and let `V^l_{p,β}(K)` be the closure of
`C_c^∞(K̄ ∖ {0})` for the norm of the Conventions. Prove (Kozlov–Maz'ya–Rossmann 1997, on weighted
spaces in a cone, for `p = 2`; Maz'ya–Plamenevskiĭ 1978 for `p ≠ 2`):

- **Description.** `V^l_{p,β}(K)` is the space of `u ∈ W^{l,p}_loc(K̄ ∖ {0})` with finite norm.
- **Dilations.** For `t > 0` and `u_t(x) = u(tx)`, `‖u_t‖_{V^l_{p,β}} = t^{l−β−d/p}‖u‖_{V^l_{p,β}}`.
- **Powers.** For `φ ∈ C^∞(Ḡ)` with `φ ≠ 0`, a cutoff `χ` equal to `1` near `0` with compact
  support, and `λ ∈ ℂ`: `χ r^λ φ ∈ V^l_{p,β}(K)` if and only if `Re λ > l − β − d/p`, and
  `(1 − χ) r^λ φ ∈ V^l_{p,β}(K)` if and only if `Re λ < l − β − d/p`; the same holds with a factor
  `(log r)^k`.
- **Hardy's inequality** (`kondratiev_hardy` for `p = 2` on `ℝ^d ∖ {0}`). For `u ∈ C_c^∞(K̄ ∖ {0})`,
  `γ ∈ ℝ` and `p(γ − 1) + d ≠ 0`,
  `∫_K r^{p(γ−1)}|u|^p dx ≤ (p/|p(γ − 1) + d|)^p ∫_K r^{pγ}|∂_r u|^p dx`. Consequently, if
  `l − β − d/p ∉ {0, 1, …, l − 1}`, the norm of `V^l_{p,β}(K)` is equivalent to
  `(Σ_{|α|=l} ∫_K r^{pβ}|∂^α u|^p)^{1/p}`.
- **Unweighted spaces.** If `l − d/p ∉ ℤ` and `u ∈ W^{l,p}(K ∩ B_1)`, then
  `u − P ∈ V^l_{p,0}(K ∩ B_1)` near `0` for the Taylor polynomial `P` of `u` at `0` of degree less
  than `l − d/p`; in particular `V^l_{p,0} = W^{l,p}` near the vertex when `l < d/p`.

Route: the dilation by substitution; the powers by integrating `r^{p(β−l+Re λ)+d−1}` near `0` or
near `∞`. Hardy's inequality is HardyHilbertAndCarlemanInequalities §2.2 on each ray: with
`F(r) = u(rϑ)` and `s = pγ + d − 1`, `∫_0^∞ r^{s−p}|F|^p dr ≤ (p/|s − p + 1|)^p ∫_0^∞ r^s|F′|^p dr`,
from `hardy_rpow_weight_le` applied to `|F′|` (`s < p − 1`, with `|F(r)| ≤ ∫_0^r |F′|`) and
`hardy_tail_rpow_weight_le` (`s > p − 1`, with `|F(r)| ≤ ∫_r^∞ |F′|`), and polar coordinates.
Iterating it from order `l` down needs `p(β − l + j − 1) + d ≠ 0` for `1 ≤ j ≤ l`. The Taylor
statement is Hardy's inequality applied to the derivatives of `u − P`, all of which vanish at `0` to
the right order because `∂^α u` is continuous for `|α| < l − d/p` (PDE §1.4).

*Needs:* HardyHilbertAndCarlemanInequalities §2.2 (`hardy_rpow_weight_le`,
`hardy_tail_rpow_weight_le`); PDE §1.4 (Sobolev embeddings); Mathlib's polar coordinates
(`MeasureTheory.integral_fun_norm_addHaar` and `homeomorphUnitSphereProd`).

**Checks.**

- `d = 3`, `p = 2`, `γ = 0`: the constant is `(2/|−2 + 3|)² = 4`, Hardy's classical
  `∫|u|²/|x|² ≤ 4∫|∇u|²`.
- `d = 2`, `p = 2`, `γ = 0`: `p(γ − 1) + d = 0` and the inequality fails, as `u = χ(r) − χ(r/R)`,
  with `χ` a cutoff equal to `1` near `0`, shows for `R → ∞`: the right side is
  `4π∫_0^∞ |χ′(r)|² r dr` for every large `R` and the left side grows like `2π log R`.
- The unweighted statement needs `l − d/p ∉ ℤ`: for `d = 2`, `l = 2`, `p = 2`, `χx ∈ H²` has Taylor
  polynomial `0` of degree `0`, but `∫_{B_1} r^{−4}x² dx = π∫_0^1 r^{−1} dr = ∞`, so
  `χx ∉ V^2_{2,0}`, and an `H²` function in the plane need not be differentiable at `0`.

### 5.2 The Mellin transform

For `u ∈ C_c^∞((0, ∞))` its Mellin transform `ũ(λ) = ∫_0^∞ r^{−λ−1}u(r) dr` is entire, and
SpecialFunctionsAffineHeisenbergGroups §1.1's `mellin_mul_deriv` gives `(r u′)~(λ) = λũ(λ)`. Prove:

- **Plancherel.** For `γ ∈ ℝ`, `∫_0^∞ r^{−2γ−1}|u(r)|² dr = (2π)^{−1} ∫_ℝ |ũ(γ + iτ)|² dτ`, and
  `u(r) = (2πi)^{−1} ∫_{Re λ = γ} r^λ ũ(λ) dλ`. Both extend to `u` with values in a separable
  Hilbert space `X` and to the closure of `C_c^∞((0, ∞); X)` for the weighted norm.
- **Weighted norms.** For `u ∈ C_c^∞(K̄ ∖ {0})` with Mellin transform `ũ(λ, ϑ)` in `r`,
  `‖u‖²_{V^l_{2,β}(K)}` is equivalent to
  `∫_{Re λ = l−β−d/2} Σ_{j ≤ l} |λ|^{2(l−j)}‖ũ(λ, ·)‖²_{H^j(G)} |dλ|`, with constants depending on
  `d`, `l`, `β` and `G`.

Route: with `r = e^t`, `ũ(γ + iτ)` is the Fourier transform at `τ` of `t ↦ e^{−γt}u(e^t)`, and
SpecialFunctionsAffineHeisenbergGroups §1.1's Mellin–Plancherel theorem (`mellin_plancherel`) on
`L²((0, ∞), dr/r)` applied to `r^{−γ}u` gives the identity; the `X`-valued form follows
coordinatewise in an orthonormal basis. For the weighted norms write
`∂^α = r^{−|α|} Σ_{k ≤ |α|} P_{α,k}(ϑ, ∂_ϑ)(r∂_r)^k` in polar coordinates, with `P_{α,k}` of order
at most `|α| − k` on `S^{d−1}`, and apply Plancherel with `γ = l − β − d/2` to each term.

*Needs:* §5.1; SpecialFunctionsAffineHeisenbergGroups §1.1 (`mellin_mul_deriv`,
`mellin_plancherel`); Mathlib `mellin`, `mellin_comp_mul_left` and
`MeasureTheory.Lp.fourierTransformₗᵢ`.

**Checks.**

- `u(r) = r^a e^{−r}` is not compactly supported but has `ũ(λ) = Γ(a − λ)` for `Re λ < a`, and
  `(r u′)~(λ) = aΓ(a − λ) − Γ(a + 1 − λ) = λΓ(a − λ)`.
- The line depends on the weight: for `d = 2`, `l = 1`, `β = 0` it is `Re λ = 0`, where
  `‖u‖²_{V^1_{2,0}} = ∫(|∇u|² + r^{−2}|u|²)` is dilation invariant.

### 5.3 Operator pencils

Let `L` be a properly elliptic operator of order `2m` on `ℝ^d` with constant coefficients and only
terms of order `2m`, and `B_1, …, B_m` boundary operators on `∂K ∖ {0}` of orders `m_h < 2m`, with
coefficients homogeneous of degree `0` and only terms of order `m_h`, such that `(L, B)` satisfies
GeneralEllipticBoundaryProblems §1.2's Lopatinskii–Shapiro condition at every point of `∂K ∖ {0}`.
Writing `L(r^λ φ) = r^{λ−2m}𝔏(λ)φ` and `B_h(r^λ φ) = r^{λ−m_h}𝔅_h(λ)φ` defines the **pencil**
`𝔄(λ) = (𝔏(λ), 𝔅(λ))` from `H^{2m}(G)` to `L²(G) × Π_h H^{2m−m_h−1/2}(∂G)`, polynomial in `λ`. The
same definitions apply to Douglis–Nirenberg systems of GeneralEllipticBoundaryProblems §1.1 with
constant coefficients, such as the Lamé and Stokes systems, with the orders replaced by the weights,
and this layer's statements hold for them, with the Sobolev index of each component shifted by its
weight. Prove (Kozlov–Maz'ya–Rossmann 1997, on operator pencils):

- **Spectrum.** `𝔄(λ)` is Fredholm of index `0` for every `λ ∈ ℂ`; the set of `λ` where it is not
  invertible, its eigenvalues, is discrete, every strip `a < Re λ < b` contains finitely many of
  them, and `𝔄(λ)^{−1}` is meromorphic with poles of finite rank.
- **Parameter-dependent estimate.** For every `c ∈ ℝ` and `l ≥ 2m` there are `τ_0` and `C` such that
  `𝔄(c + iτ)` is invertible for `|τ| ≥ τ_0`, and
  `Σ_{j ≤ l} |τ|^{l−j}‖φ‖_{H^j(G)} ≤ C Σ_{j ≤ l−2m} |τ|^{l−2m−j}‖𝔏(c + iτ)φ‖_{H^j(G)}` for
  `φ ∈ H^l(G)` with `𝔅(c + iτ)φ = 0`.
- **Power–logarithmic solutions.** For an eigenvalue `λ_0`, the solutions of `Lu = 0` in `K`,
  `Bu = 0` on `∂K ∖ {0}` of the form `u = r^{λ_0} Σ_{k=0}^{s} (log r)^k φ_k(ϑ)`, `φ_k ∈ C^∞(Ḡ)`,
  form a finite-dimensional space; its dimension `m(λ_0)` is the **multiplicity** of `λ_0`, and
  `m(λ) > 0` exactly at the eigenvalues. They correspond to Jordan chains of `𝔄` at `λ_0`.
- **The Laplacian.** For `L = −Δ`, `𝔏(λ) = −(Δ_G + λ(λ + d − 2))`, with `Δ_G` the Laplace–Beltrami
  operator of `G ⊂ S^{d−1}`. With the Dirichlet condition, `λ` is an eigenvalue if and only if
  `λ(λ + d − 2) = μ` for a Dirichlet eigenvalue `μ` of `−Δ_G`, with multiplicity that of `μ`; since
  `μ > 0`, the two roots are distinct.
- **The sector** (`sector_dirichlet_pencil_iff`, `sector_neumann_pencil_iff` and
  `sector_mixed_pencil_iff`, without the multiplicities). For `d = 2` and `G = (0, ω)`,
  `0 < ω ≤ 2π`, the Dirichlet eigenvalues are `kπ/ω`, `k ∈ ℤ ∖ {0}`, the Neumann eigenvalues `kπ/ω`,
  `k ∈ ℤ`, with `0` of multiplicity `2` (the functions `1` and `log r`), and the eigenvalues with
  Dirichlet condition on one side and Neumann condition on the other `(k + 1/2)π/ω`, `k ∈ ℤ`, all
  for complex `λ`.

Route: `𝔄(λ) − 𝔄(λ_0)` has order less than `2m` on `G`, so `𝔄(λ)𝔄(λ_0)^{−1} = 1 − K(λ)` with `K(λ)`
compact and holomorphic, once `𝔄(λ_0)` is invertible, and the parameter-dependent estimate gives
such a `λ_0`. That estimate is Agmon and Nirenberg's argument (Kozlov–Maz'ya–Rossmann 1997, on
parameter-dependent estimates): apply the local estimates of GeneralEllipticBoundaryProblems §4.2 on
the annuli `2^k < r < 2^{k+1}` of `K`, rescaled to `1 < r < 2` by §5.1's dilations, to
`u = χ(log r/N) r^{c+iτ}φ(ϑ)` with a cutoff `χ`, and let `N → ∞`. The derivatives of `r^{iτ}` bring
the powers of `|τ|`, the lower-order terms are absorbed for `|τ|` large, and the same estimate for
the formal adjoint pencil gives surjectivity. The spaces on `Ḡ` are those of
GeneralEllipticBoundaryProblems §11.1 with `M = S^{d−1}` and `D = G`. AutomorphicSpectralTheory
§0.16's analytic Fredholm theorem (`analytic_fredholm`) gives the meromorphic inverse, and Tau
Ceti's stability of the index under compact perturbations gives index `0`. The power–logarithmic
solutions are the residues of `r^λ𝔄(λ)^{−1}`. For the Laplacian
`Δ(r^λφ) = r^{λ−2}(λ(λ + d − 2)φ + Δ_Gφ)`, and the sector case is `φ″ + λ²φ = 0` with the two
boundary conditions, `λ = 0` giving `A + Bθ`.

*Needs:* §5.1, §5.2; GeneralEllipticBoundaryProblems §1.1 (Douglis–Nirenberg systems), §1.2 (the
Lopatinskii–Shapiro condition), §4.2 (`L^p` estimates up to the boundary) and §11.1 (Sobolev spaces
on `Ḡ`); AutomorphicSpectralTheory §0.16 (`analytic_fredholm`); RiemannianGeometry R5c (the
Dirichlet problem on `G ⊂ S^{d−1}`); Tau Ceti `ContinuousLinearMap.index_add_of_isCompactOperator`;
Mathlib `Complex.sin_eq_zero_iff` and `Complex.cos_eq_zero_iff`.

**Checks.**

- `G = S^{d−1}`, `d ≥ 3`: `μ = j(j + d − 2)` gives `λ = j` and `λ = 2 − d − j`, `j ≥ 0`, the
  harmonic polynomials and their Kelvin transforms; these are PositiveMass §1.2's exceptional
  weights.
- `G = S¹`: every integer is an eigenvalue of multiplicity `2` (`cos kθ`, `sin kθ`, and `1`, `log r`
  at `0`).
- A double root `λ = −(d − 2)/2` of `λ(λ + d − 2) = μ` needs `μ = −((d − 2)/2)²`, so for `μ ≥ 0` it
  occurs only for `μ = 0` and `d = 2`: in a sector with the Neumann condition and for `G = S¹`. For
  `d ≥ 3` the eigenvalue `μ = 0` gives the two simple eigenvalues `0` and `2 − d` (`1` and
  `r^{2−d}`).

### 5.4 The model problem in a cone

Let `(L, B)` be as in §5.3, `l ≥ 2m` and `1 < p < ∞`, and let
`𝒜_β : {u ∈ V^l_{p,β}(K) : Bu = 0} → V^{l−2m}_{p,β}(K)`, `u ↦ Lu`. Prove (Kondratiev 1967,
Theorem 1.1, pp. 215–216, for `p = 2` when the line carries no eigenvalue; Kozlov–Maz'ya–Rossmann
1997 for the converse and the asymptotics when `p = 2`; Maz'ya–Plamenevskiĭ 1978 for `p ≠ 2`):

- **Isomorphism.** `𝒜_β` is an isomorphism if and only if no eigenvalue of `𝔄` lies on the line
  `Re λ = l − β − d/p`.
- **Asymptotics.** Let the lines `Re λ = h_1` and `Re λ = h_2`, `h_i = l − β_i − d/p`, `h_1 < h_2`,
  carry no eigenvalue. If `u ∈ V^l_{p,β_1}(K)`, `Bu = 0` and
  `Lu ∈ V^{l−2m}_{p,β_1} ∩ V^{l−2m}_{p,β_2}`, then `u = 𝒜_{β_2}^{−1}Lu + Σ` of power–logarithmic
  solutions of §5.3 with `h_1 < Re λ_0 < h_2`.

Route for `p = 2`: by §5.2, `(r^{2m}Lu)~(λ) = 𝔄(λ)ũ(λ)`, and the weighted norms of `u` and of
`r^{2m}Lu` are equivalent to integrals of parameter-dependent norms on the same line. The
parameter-dependent estimate `Σ_j |λ|^{l−j}‖𝔄(λ)^{−1}g‖_{H^j(G)} ≤ C Σ_j |λ|^{l−2m−j}‖g‖_{H^j(G)}`
holds uniformly on a line without eigenvalues (§5.3's parameter-dependent estimate for `|Im λ|`
large, and §5.3's meromorphy elsewhere), so `ũ = 𝔄^{−1}(r^{2m}Lu)~` inverts `𝒜_β`. An eigenvalue
`λ_0` on the line gives approximate solutions `χ_n(log r)r^{λ_0}φ` with dilated cutoffs `χ_n`, so
the range is not closed. The asymptotics move the contour of the inverse Mellin transform from `h_1`
to `h_2`, picking up the residues. For `p ≠ 2`, decompose `K` into the dyadic annuli
`2^k < r < 2^{k+1}`, rescale each to `1 < r < 2` (§5.1's dilations), and combine the local `L^p`
estimates of GeneralEllipticBoundaryProblems §4.2 with the `L²` inverse, which has a kernel decaying
exponentially in `|k − k′|` (Kozlov–Maz'ya–Rossmann 1997, on the model problem in `L^p`).

*Needs:* §§5.1–5.3; GeneralEllipticBoundaryProblems §4.2 (`L^p` estimates up to the boundary).

**Checks.**

- The Dirichlet Laplacian in `K_ω` on `V^2_{2,β}`: the line is `Re λ = 1 − β`, so `𝒜_β` is an
  isomorphism exactly when `1 − β ∉ {kπ/ω : k ≠ 0}`; for `β = 1` the line is `Re λ = 0`, the energy
  line, which never carries an eigenvalue.
- The half-plane (`ω = π`) with `β = 0`: the line `Re λ = 1` carries the eigenvalue `1`, of the
  function `y`, and `𝒜_0` is not an isomorphism.

### Dependencies

PDE §1.4; HardyHilbertAndCarlemanInequalities §2.2; SpecialFunctionsAffineHeisenbergGroups §1.1;
GeneralEllipticBoundaryProblems §1.1, §1.2, §4.2 and §11.1; AutomorphicSpectralTheory §0.16;
RiemannianGeometry R5c; Tau Ceti's index; Mathlib's Mellin and Fourier transforms and polar
coordinates.

## Layer 6: domains with conical points, and polygons in `W^{2,p}`

### 6.1 The Fredholm property

Let `Ω ⊂ ℝ^d` be a bounded domain and `S_1, …, S_J ∈ ∂Ω` such that `∂Ω ∖ {S_j}` is smooth and, for
some `ρ > 0`, `Ω ∩ B(S_j, ρ) = (S_j + K_{G_j}) ∩ B(S_j, ρ)` with `G_j` as in the Conventions; in the
plane, bounded polygons are such domains. Let `(L, B)` be an elliptic boundary problem with smooth
coefficients on `Ω̄`, satisfying the Lopatinskii–Shapiro condition on `∂Ω ∖ {S_j}`, whose principal
parts at each `S_j` define a problem of §5.3 in `K_{G_j}` with pencil `𝔄_j`; Douglis–Nirenberg
systems are included, with the Sobolev index of each component shifted by its weight. For
`β⃗ = (β_1, …, β_J)` let `V^l_{p,β⃗}(Ω)` carry the weight `r_j^{p(β_j−l+|α|)}` near `S_j`. Prove
(Kondratiev 1967, Theorem 3.1, p. 233, for the Fredholm property when `p = 2` and the lines carry
no eigenvalue; Kozlov–Maz'ya–Rossmann 1997 for the rest when `p = 2`; Maz'ya–Plamenevskiĭ 1978
for `p ≠ 2`):

- **Fredholm property.** `𝒜_{β⃗} : {u ∈ V^l_{p,β⃗}(Ω) : Bu = 0} → V^{l−2m}_{p,β⃗}(Ω)` is Fredholm if
  and only if, for every `j`, no eigenvalue of `𝔄_j` lies on the line `Re λ = l − β_j − d/p`.
- **Stability.** Its index is constant while each `β_j` moves in an interval whose lines carry no
  eigenvalue.

Route: a parametrix from §5.4's inverses near the `S_j`, after freezing the coefficients there, and
from GeneralEllipticBoundaryProblems §5.1's Fredholm theory away from them, glued with a partition
of unity. The commutators with the cutoffs have lower order and support away from the vertices, and
the frozen remainders are small near `S_j`, so the errors are small plus compact, by Rellich's
theorem, which keeps the Fredholm property; a non-closed range on a line with an eigenvalue
transfers from §5.4 by localization.

*Needs:* §5.3, §5.4; GeneralEllipticBoundaryProblems §5.1 (the Fredholm property on smooth domains);
PDE §1.6 (Rellich's theorem); Mathlib `ContinuousLinearMap.IsFredholm`.

**Checks.**

- For the Dirichlet Laplacian on a polygon, `β_j = 0` gives the lines `Re λ = 1`, which carry no
  eigenvalue because `kπ/ω_j = 1` forces `ω_j = π`; so `V^2_{2,0} → V^0_{2,0} = L²` is Fredholm.

### 6.2 Index jumps and asymptotics

In the setting of §6.1, prove (Kondratiev 1967, Theorem 3.2, p. 234, for the asymptotics when
`p = 2`; Kozlov–Maz'ya–Rossmann 1997 for the index jumps when `p = 2`; Maz'ya–Plamenevskiĭ 1978
for `p ≠ 2`; Dauge 1988 for the `H²` line):

- **Index jumps.** If `β⃗` and `β⃗′` differ only in `β_j < β′_j`, and the lines `h = l − β_j − d/p`
  and `h′ = l − β′_j − d/p` carry no eigenvalue of `𝔄_j`, then
  `ind 𝒜_{β⃗′} − ind 𝒜_{β⃗} = Σ_{h′ < Re λ < h} m_j(λ)`.
- **Asymptotics.** Under the same hypotheses, and with `h − h′ ≤ 1` unless `L` and `B` coincide near
  `S_j` with the problem of §5.3 given by their principal parts at `S_j`, if `u ∈ V^l_{p,β⃗′}(Ω)`,
  `Bu = 0` and `Lu ∈ V^{l−2m}_{p,β⃗}(Ω)`, then `u − Σ_λ η_j U_λ ∈ V^l_{p,β⃗}(Ω)`, where `U_λ` runs
  over power–logarithmic solutions of §5.3 at `S_j` with `h′ < Re λ < h`, whose coefficients are
  bounded by `C(‖Lu‖_{V^{l−2m}_{p,β⃗}(Ω)} + ‖u‖_{V^l_{p,β⃗′}(Ω)})`.
- **The `H²` line.** Let `p = 2` and `L` of order `2`, and let `u ∈ H¹` near `S_j` with `Bu = 0` and
  `Lu ∈ L²` there. If every eigenvalue of `𝔄_j` with `1 − d/2 < Re λ ≤ 2 − d/2` is an integer all of
  whose power–logarithmic solutions are polynomials, then `u ∈ H²` near `S_j`. For the systems of
  §5.3 the same holds with each component in the space shifted by its weight; for the Stokes system,
  `u ∈ H¹` and `p ∈ L²` give `u ∈ H²` and `p ∈ H¹`.

Route: §5.4's asymptotics near `S_j`, with the operator in `V_{β⃗}` a restriction of the one in
`V_{β⃗′}` whose domain has codimension `Σ m_j(λ)` modulo the kernel, by the asymptotics. A function
in the kernel of the operator in `V_{β⃗′}` with a nonzero singular part shows that the coefficients
need the term `‖u‖`. With variable coefficients, `L` minus its principal part frozen at `S_j` maps
`V^l_{p,β⃗′}` into the space of the line `h′ + 1`, which is why the strip has width at most `1`;
wider strips need correction terms from the Taylor expansion of the coefficients
(Kozlov–Maz'ya–Rossmann 1997), which this roadmap does not state. For the `H²` line, localize and
freeze the coefficients as in §6.1. The Mellin transform of `η_j u` exists on the line
`Re λ = 1 − d/2 − ε`, and the asymptotics are applied in two steps, across the energy line
`Re λ = 1 − d/2` and then up to `Re λ = 2 − d/2`. On the energy line a power–logarithmic solution
`U` with `∇U ≠ 0` is not in `H¹` near `S_j`, since `|∇U|² r^{d−1}` behaves like
`r^{−1}|log r|^{2k}`; as `u` and the remainder are in `H¹`, only constants remain there. Second
derivatives send `r^λφ` to `r^{λ−2}D(λ)φ` with `D` polynomial in `λ` (for systems, the derivatives
of top order of each component), and `D(λ_0)` vanishes on the eigenvectors of an eigenvalue `λ_0`
whose solutions are polynomials, these having degree `λ_0 < 2`. Without logarithmic solutions the
poles of `𝔄_j(λ)^{−1}` at these eigenvalues are simple, with residues whose ranges lie in the
kernels, so `D(λ)𝔄_j(λ)^{−1}` is holomorphic in the strip. It is bounded on the line
`Re λ = 2 − d/2` by §5.3's parameter-dependent estimate for `|Im λ|` large, and §5.2's Plancherel
theorem on that line bounds the second derivatives of `η_j u` in `L²` (Dauge 1988, on regularity in
Sobolev spaces at corners).

*Needs:* §5.2, §5.3, §5.4, §6.1.

**Checks.**

- For the Dirichlet Laplacian on the L-shape with `β = 1` at the reentrant corner the operator is an
  isomorphism (the energy line), and moving to `β = 0` crosses the eigenvalue `2/3` (`h` from `0` to
  `1`), so the index drops to `−1`, which is §3.2's codimension `1`. The dual function `z` of §3.2
  lies in `V^2_{2,2}` with `−Δz = 0`, and `z − ηr^{−2/3} sin(2θ/3) ∈ V^2_{2,1}`: its coefficient is
  `1` while `Lz = 0`.
- The half-plane in `d = 2` with the Dirichlet condition: `λ = 1` lies on the `H²` line with the
  solution `y`, and the solutions are `H²`.

### 6.3 The Laplacian: exponents from the cross-section

Let `Ω` be as in §6.1, `L = −Δ` with the Dirichlet condition, and `μ_{j,1} < μ_{j,2} ≤ …` the
Dirichlet eigenvalues of `−Δ_{G_j}` (RiemannianGeometry R5c on the domain `G_j` of `S^{d−1}`). Let
`λ^±(μ) = −(d − 2)/2 ± √(((d − 2)/2)² + μ)` (`vertexExponent` for `λ^+`). Prove
(Kozlov–Maz'ya–Rossmann 1997):

- **Exponents.** The eigenvalues of `𝔄_j` are the `λ^±(μ_{j,k})`, and `λ^+` is increasing in `μ`
  (`vertexExponent_mul_add` and `vertexExponent_strictMono`, the algebra of `λ^+` only).
- **Energy line.** No eigenvalue lies on `Re λ = 1 − d/2`, and
  `−Δ : {u ∈ V^2_{2,1}(Ω) : u = 0 on ∂Ω} → V^0_{2,1}(Ω)` is an isomorphism. For `h > 1 − d/2` such
  that the line `Re λ = h` carries no eigenvalue, the operator with all `β_j = 2 − h − d/2` is
  injective with index `−Σ_j Σ_{1−d/2 < λ < h} m_j(λ)`.
- **`H²` at a vertex.** The weak solution with `f ∈ L²(Ω)` lies in `H²` near `S_j` for every `f` if
  and only if `λ^+(μ_{j,1}) > 2 − d/2`, or `d = 2` and `ω_j = π`. For `d = 3` this is
  `μ_{j,1} > 3/4` (`half_lt_vertexExponent_three_iff`, the algebra), and for `d ≥ 4` it always
  holds.
- **Convex cones.** If `K_{G_j}` is convex, `μ_{j,1} ≥ d − 1`, so `λ^+(μ_{j,1}) ≥ 1`
  (`one_le_vertexExponent_iff`, the algebra), in accordance with Layer 1.

Route: §5.3's Laplacian case. On the energy line `λ^+` and `λ^−` are symmetric about `1 − d/2` and
`μ > 0`; the operator there is the weak Dirichlet problem (PDE §4.2). The Poincaré inequality
`∫_{G_j} φ² ≤ μ_{j,1}^{−1}∫_{G_j} |∇_G φ|²` on the cross-section gives `∫ r^{−2}u² ≤ C∫|∇u|²` near
`S_j` for `u ∈ H¹₀(Ω)`, so `f ∈ V^0_{2,1}` is a functional on `H¹₀(Ω)`, the solution lies in
`V^1_{2,0}`, and the local estimates of §5.4 on dyadic annuli put it in `V^2_{2,1}`. Index by §6.2.
For `H²`, `L²` near the vertex is `V^0_{2,0}`, and `V^2_{2,0} ⊂ H²` near the vertex, so by §6.2 the
solution is `H²` if no eigenvalue lies in `(1 − d/2, 2 − d/2]`, while `r^λφ ∉ H²` for `λ ≤ 2 − d/2`
non-integer. At `ω_j = π` in the plane the eigenvalue `1` belongs to `y`, and §6.2's `H²` line
applies. A convex cone other than a half-space lies in a half-space `{x_d > 0}`, so `G_j` lies in
the hemisphere `S⁺ = S^{d−1} ∩ {x_d > 0}`. On `S⁺` the function `x_d` is positive with
`−Δ_S x_d = (d − 1)x_d`, so `d − 1` is the first Dirichlet eigenvalue of `S⁺` (R5c's positivity of
the first eigenfunction), and R5c's min–max characterization with `H¹₀(G_j) ⊂ H¹₀(S⁺)` gives
`μ_{j,1} ≥ d − 1`.

*Needs:* §5.1, §5.3, §5.4, §6.1, §6.2; RiemannianGeometry R5c (the Dirichlet eigenvalues on
`G ⊂ S^{d−1}`, their min–max characterization and the positive first eigenfunction); PDE §4.2 (the
weak Dirichlet problem).

**Checks.**

- `d = 2`: `μ = (kπ/ω)²` and `λ^± = ±kπ/ω`, Layer 3's exponents; the `H²` condition is `π/ω > 1`.
- The circular cone `{x : angle(x, e_3) < α}` in `ℝ³`: the first Dirichlet eigenfunction of its cap
  is `P_ν(cos θ)` with `P_ν(x) = ₂F₁(−ν, ν + 1; 1; (1 − x)/2)`, and `λ^+ = ν` where
  `P_ν(cos α) = 0`. For `α = π/2`, `P_1(0) = 0` and `λ^+ = 1`. Summing the series,
  `P_{1/2}(cos α) = 0` at `α* ≈ 2.2813` (about `130.71°`), so the solution is `H²` at the vertex for
  every `f` exactly when `α < α*`.
- `d = 3`, `μ = 3/4`: `λ^+ = −1/2 + √(1/4 + 3/4) = 1/2 = 2 − d/2`.
- The Dirichlet Laplacian on a polygon: the energy line `Re λ = 0` (`β_j = 1`) gives index `0`, and
  moving to the lines `Re λ = 1` (`β_j = 0`) crosses the eigenvalues `π/ω_j` with `ω_j > π`, each
  simple, so the index of `V^2_{2,0} → L²` is minus the number of corners with `ω_j > π`, as in
  §3.2.

### 6.4 Neumann and mixed conditions on the cross-section

Let `G ⊊ S^{d−1}` be as in the Conventions and `Γ` a union of connected components of `∂G`. Prove:

- **The cross-section operator.** The form `∫_G ⟨∇_G φ, ∇_G ψ⟩` on `{φ ∈ H¹(G) : φ = 0 on Γ}`
  defines a self-adjoint operator `−Δ_{G,Γ}` with compact resolvent and eigenvalues
  `0 ≤ μ_{Γ,1} ≤ μ_{Γ,2} ≤ …`, with `μ_{Γ,1} = 0` if and only if `Γ = ∅`, the eigenspace then being
  the constants; its eigenfunctions are smooth on `Ḡ`.
- **Exponents.** For `−Δ` in `K_G` with the Dirichlet condition on the faces over `Γ` and the
  Neumann condition on the others, the eigenvalues of the pencil are the `λ^±(μ_{Γ,k})`. For `Γ = ∅`
  they include `0` and `2 − d` (the constants and `r^{2−d}`), and `0` with multiplicity `2` if
  `d = 2` (`1` and `log r`).
- **Consequences.** §6.1 and §6.2 hold for the Neumann and mixed problems on domains with conical
  points whose Dirichlet and Neumann parts meet only at the vertices. Let `λ_*` be the least
  exponent above `0` at `S_j`: `λ^+(μ_{Γ,1})` if `Γ ≠ ∅` and `λ^+(μ_{∅,2})` if `Γ = ∅`. The weak
  solution, with `∫_Ω f = 0` for the Neumann problem, is `H²` near `S_j` for every `f ∈ L²(Ω)` if
  and only if `λ_* > 2 − d/2`, or `d = 2` and `λ_* = 1`. §6.3's convex-cone bound does not carry
  over to mixed conditions, `∅ ≠ Γ ≠ ∂G`.

Route: by the Lax–Milgram theorem `−Δ_{G,Γ} + 1` has a bounded inverse from the dual of the form
domain, and its restriction to `L²(G)` is self-adjoint, positive and compact, because
`H¹(G) ⊂ L²(G)` is compact by Rellich's theorem in charts; the spectral theorem for compact
self-adjoint operators gives the eigenvalues. Regularity of the eigenfunctions is
GeneralEllipticBoundaryProblems §11.2 for the Dirichlet and Neumann conditions on the components of
`∂G`. The `H²` criterion is §6.3's argument with §6.2's `H²` line: the eigenvalue `0` for `Γ = ∅`
belongs to the constants, its solution `log r` in `d = 2` lying on the energy line and being
excluded by `u ∈ H¹` as in §6.2's route, and in the plane an exponent `1` belongs to the polynomial
`r cos(θ − θ_0)`.

*Needs:* §5.3, §§6.1–6.3; RiemannianGeometry R5c (the spaces `W^{k,2}(D)` on domains of a manifold);
GeneralEllipticBoundaryProblems §11.2 (regularity on manifolds with boundary); PDE §1.6 (Rellich's
theorem); Tau Ceti `IsCoercive.solutionOfFunctional` and
`ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`.

**Checks.**

- `d = 2`, `G = (0, ω)`, `Γ = ∅`: `μ_{∅,k+1} = (kπ/ω)²`, exponents `±kπ/ω`, and `0` doubled;
  `Γ = {0}`: `μ_{Γ,k+1} = ((k + 1/2)π/ω)²`, Layer 4's exponents; `λ^+(μ_{∅,2}) = π/ω ≥ 1` is §4.1's
  condition `ω ≤ π`.
- `d = 2`, `ω = 3π/4`, `Γ = {0}`: the sector is convex, yet `μ_{Γ,1} = (π/(2ω))² = 4/9 < d − 1` and
  `λ_* = 2/3`, so the solution is not `H²` in general.
- `G = S^{d−1} ∩ {x_d > 0}` with `Γ = ∅`: the Neumann eigenfunctions are the spherical harmonics
  even in `x_d`, with eigenvalues `j(j + d − 2)`, and the exponents are `j` and `2 − d − j`.

### 6.5 Polygons: `W^{2,p}` regularity and the index

Let `Ω` be a bounded polygon and `1 < p < ∞`. The singular exponents at `S_j` are `ka_j`, `k ≥ 1`.
Prove (Grisvard, Chapter 4):

- **Fredholm property.** `−Δ : W^{2,p}(Ω) ∩ W^{1,p}_0(Ω) → L^p(Ω)` is Fredholm if and only if
  `2 − 2/p` is not a singular exponent at any corner.
- **Index.** It is then injective, with index `−Σ_j #{k ≥ 1 : ka_j < 2 − 2/p}`.
- **Regularity.** If no singular exponent lies in `(0, 2 − 2/p]`, the weak solution of `−Δu = f`
  with `f ∈ L^p(Ω)` lies in `W^{2,p}(Ω)`.

Route: injectivity from the uniqueness of the weak solution, since `W^{2,p}(Ω) ⊂ H¹(Ω)` in the
plane. A singular function with exponent `λ` lies in `W^{2,p}` near its corner if and only if
`λ > 2 − 2/p` or it is a polynomial (§3.1), and the exponents in `(0, 2)` are never integers at a
corner, because `ka_j = 1` forces `ω_j = kπ`. For `p = 2` the statements are §3.2's. For `p ≠ 2`,
`2 − 2/p` is not an integer, and the local theory at each corner is §5.4 in `V^2_{p,0}`, whose line
`Re λ = 2 − 2/p` is that of `W^{2,p}` by §5.1's comparison, the Taylor polynomial of degree below
`2 − 2/p` vanishing at a corner with the Dirichlet condition on both sides. The decomposition of
§3.2 with `2 − 2/p` in place of `1` gives the index; §6.1 gives the Fredholm property and §6.2 its
failure on the line.

*Needs:* §3.1, §3.2, §5.1, §5.4, §6.1, §6.2; PDE §4.2 (uniqueness) and §5.7 (the Dirichlet problem
in `W^{2,p}` on `C^{1,1}` domains).

**Checks.**

- The square: `a_j = 2`, no singular exponent lies below `2`, so `−Δ` is an isomorphism for every
  `1 < p < ∞`. The solution need not be `C²`: for `f = 1` it contains, at each corner,
  `−π^{−1} r²(log r sin 2θ + θ cos 2θ) = −π^{−1} Im(z² log z)`, which with `−r²/4 + r² cos(2θ)/4`
  solves `−Δw = 1` with `w = 0` on both sides, and whose second derivatives grow like `log r`.
- The regular hexagon (convex, `a_j = 3/2`): the solution is in `W^{2,p}` for every `f ∈ L^p` when
  `p < 4`; at `p = 4` the operator is not Fredholm; for `p > 4` its index is `−6`.
- The L-shape: the index is `0` for `p < 3/2`, `−1` for `3/2 < p < 3` (exponent `2/3`), and `−2` for
  `p > 3` (exponents `2/3` and `4/3`).

### 6.6 Polygons: the index for Neumann and mixed conditions

Let `Ω`, `Γ_D` and `Γ_N` be as in §4.2, without its assumption on the exponent `1`, and `1 < p < ∞`,
and let `A_p` be `−Δ` from `{u ∈ W^{2,p}(Ω) : u = 0 on Γ_D, ∂_ν u = 0 on Γ_N}` to `L^p(Ω)`. Prove
(Grisvard, Chapter 4):

- **Fredholm property.** `A_p` is Fredholm if and only if no corner has `2 − 2/p` as a singular
  exponent that is not an integer.
- **Index.** If it is Fredholm, its index is minus the number, over all corners, of the singular
  exponents in `(0, 2 − 2/p)` that are not integers. Its kernel is `0` if `Γ_D ≠ ∅` and the
  constants if `Γ_D = ∅`.

Route: as in §6.5, with the exponents of §4.1 and, for `p ≠ 2`, the Taylor polynomial of degree
below `2 − 2/p` subtracted at each corner with a Neumann side. For `Γ_D = ∅` the kernel and the
cokernel both contain the constants, and for `p` near `1` no exponent lies in `(0, 2 − 2/p)`, so the
index is `0` there. Integer exponents belong to polynomial singular functions, which lie in
`W^{2,p}`; at `p = 2` the exponent `1`, at a corner with a change of condition and
`ω_j ∈ {π/2, 3π/2}`, lies on the line, and §6.2's `H²` line keeps the Fredholm property.

*Needs:* §4.1, §4.2, §6.1, §6.2, §6.5; PDE §4.5 (the weak mixed and Neumann problems).

**Checks.**

- The unit square with `Γ_N` the right half of the top side and the upper half of the right side,
  and `Γ_D` the rest: the corners `(0, 0)`, `(1, 0)`, `(0, 1)` carry Dirichlet conditions and
  `(1, 1)` Neumann conditions, all with integer exponents, and the two changes of condition at
  `(1/2, 1)` and `(1, 1/2)` have exponents `1/2, 3/2, 5/2, …`. The index is `0` for `p < 4/3`, `−2`
  for `4/3 < p < 4` and `−4` for `p > 4`, and the operator is not Fredholm at `p = 4/3` and `p = 4`.
- The Neumann problem on the L-shape: index `0` for `p < 3/2`, `−1` for `3/2 < p < 3`, `−2` for
  `p > 3`, the kernel being the constants throughout.

### Dependencies

Layers 3, 4 and 5; PDE §1.6, §4.2, §4.5 and §5.7; GeneralEllipticBoundaryProblems §5.1 and §11.2;
RiemannianGeometry R5c; Tau Ceti's Lax–Milgram theorem and index; Mathlib's Fredholm operators.

## Layer 7: conical ends and exterior problems

Kondratiev's theory at infinity treats unbounded domains that are cones outside a ball. For the
whole space, and for exterior domains with a Dirichlet condition, the weighted spaces are the spaces
of asymptotically Euclidean ends, and PositiveMass §§1.1–1.4 owns the Fredholm theory of scalar
second-order operators there for `d ≥ 3`. This layer gives the general theory and the cases that
PositiveMass does not treat: the plane, Neumann and mixed exterior problems, ends with a lateral
boundary, and operators of higher order.

### 7.1 Weighted spaces at infinity

Let `Ω ⊂ ℝ^d` be a domain with `Ω ∖ B_R = K_G ∖ B_R` for some `R`, `G ⊆ S^{d−1}` as in the
Conventions (`G = S^{d−1}` for an exterior domain), with finitely many conical points in `B_R` as in
§6.1. `V^l_{p,β⃗}(Ω)`, `β⃗ = (β_1, …, β_J, β_∞)`, carries the weights of §6.1 near the vertices and
`r^{p(β_∞−l+|α|)}` for `r > R`. Prove:

- **Bartnik's spaces.** For `G = S^{d−1}`, `V^l_{p,β_∞}` on `{r > R}` is the space `W^{l,p}_δ` given
  by PositiveMass §1.1's weights with `n = d`, `δ = l − β_∞ − d/p`, with equivalent norms; for
  `d ≥ 3` it is PositiveMass §1.1's space. So Bartnik's weight `δ` is the line of the Kondratiev
  space, and `r^λφ ∈ W^{l,p}_δ` near infinity if and only if `Re λ < δ`.
- **Compactness.** `V^l_{p,β⃗}(Ω) ⊂ V^{l−1}_{p,β⃗′}(Ω)` is compact if `β′_j > β_j − 1` at the
  vertices and `β′_∞ < β_∞ − 1` at infinity.

Route: compare the weights, `ρ^{−(δ−j)p−d} = r^{p(β_∞−l+j)}` for `|α| = j`; the compactness from
§5.1's powers and Rellich's theorem on the bounded part.

*Needs:* §5.1, §6.1; PositiveMass §1.1 (the spaces `W^{k,p}_δ`); PDE §1.6 (Rellich's theorem).

**Checks.**

- `d = 3`, `l = 2`, `p = 2`, `β_∞ = 1`: `δ = 2 − 1 − 3/2 = −1/2`, and `1/r` is in `W^{2,2}_{−1/2}`
  near infinity because `−1 < −1/2`, while `1` is not.

### 7.2 Fredholm theory at conical ends

Let `Ω` be as in §7.1 with `∂Ω` smooth outside the vertices, and `(L, B)` as in §6.1, coinciding
outside `B_R` with a problem of §5.3 in `K_G`, whose pencil `𝔄_∞` is the pencil at infinity. Prove
(Lockhart–McOwen 1985, Theorems 6.2 and 6.3, p. 434, and Theorem 9.1 with the paragraph after it,
pp. 441–442, for the first two bullets when `G = S^{d−1}`; Nirenberg–Walker 1973 for operators
with constant coefficients on `ℝ^d`; for a cross-section with boundary, and for the asymptotics,
the route below, from §5.4, where Kozlov–Maz'ya–Rossmann 1997 treat the whole cone):

- **Fredholm property.** `𝒜_{β⃗} : {u ∈ V^l_{p,β⃗}(Ω) : Bu = 0} → V^{l−2m}_{p,β⃗}(Ω)` is Fredholm if
  and only if the vertex lines of §6.1 and the line `Re λ = l − β_∞ − d/p` carry no eigenvalue of
  the respective pencils.
- **Index jumps at infinity.** If `β⃗` and `β⃗′` differ only in `β_∞ < β′_∞`, with lines
  `h = l − β_∞ − d/p` and `h′ = l − β′_∞ − d/p` free of eigenvalues of `𝔄_∞`, then
  `ind 𝒜_{β⃗′} − ind 𝒜_{β⃗} = −Σ_{h′ < Re λ < h} m_∞(λ)`.
- **Asymptotics at infinity.** If `u ∈ V^l_{p,β⃗}(Ω)`, `Bu = 0` and `Lu ∈ V^{l−2m}_{p,β⃗′}(Ω)` with
  `β⃗′` as in the previous bullet, then `u − Σ_λ (1 − χ)U_λ ∈ V^l_{p,β⃗′}(Ω)` with `U_λ`
  power–logarithmic solutions of `𝔄_∞` and `h′ < Re λ < h`.

For `L = −Δ`, `G = S^{d−1}`, `d ≥ 3` and the Dirichlet condition on the compact boundary, these
statements are PositiveMass §1.4's, through the dictionary of §7.1, and that case is cited from it,
not proved again.

Route: §5.4's model inverse in `K_G ∖ B_R`, where the end is the part `r > R` of the whole cone,
glued with the parametrices of §6.1; near infinity a larger `β_∞` means more decay, so the domain
shrinks as `β_∞` grows and the index falls.

*Needs:* §5.3, §5.4, §6.1, §6.2, §7.1; PositiveMass §1.4 (the scalar theory on asymptotically
Euclidean ends).

**Checks.**

- The half-space `ℝ^d_+` with the Dirichlet condition is the cone over a hemisphere; the pencil has
  the eigenvalues `k` and `2 − d − k`, `k ≥ 1` (the spherical harmonics odd in `x_d`), and the model
  problem in `V^2_{2,β}` is an isomorphism exactly when `2 − β − d/2` is none of them; at `β = 1`
  the line is the energy line `1 − d/2`.

### 7.3 The plane and exterior Neumann problems

Prove (McOwen 1979; Lockhart–McOwen 1985):

- **The whole plane.** For `1 < p < ∞`, `Δ : W^{2,p}_δ(ℝ²) → L^p_{δ−2}(ℝ²)`, with PositiveMass
  §1.1's weights for the radius `⟨x⟩ = (1 + |x|²)^{1/2}` and `n = 2`, is Fredholm if and only if
  `δ ∉ ℤ`. For `k < δ < k + 1`, `k ≥ 0`, it is onto with kernel the harmonic polynomials of degree
  at most `k`, of dimension `2k + 1`; for `−k − 1 < δ < −k` it is injective with cokernel of
  dimension `2k + 1`.
- **Exterior Dirichlet problem in the plane.** Let `Ω = ℝ² ∖ D` for a compact `D` with smooth
  boundary and connected complement, and let `w` be the harmonic function on `Ω` with `w = 0` on
  `∂Ω` and `w − log r` bounded. For `0 < β_∞ < 1`, the operator
  `−Δ : {u ∈ V^2_{2,β_∞}(Ω) : u = 0 on ∂Ω} → V^0_{2,β_∞}(Ω)` is onto with kernel spanned by `w`; for
  `1 < β_∞ < 2` it is injective with range `{f : ∫_Ω f w = 0}`.
- **Exterior Neumann problem in the plane.** With the Neumann condition, for `0 < β_∞ < 1` the
  operator is onto with kernel the constants; for `1 < β_∞ < 2` it is injective with range
  `{f : ∫_Ω f = 0}`.
- **Exterior Neumann problem in `d ≥ 3`.** For `Ω = ℝ^d ∖ D` with `D` as above and the Neumann
  condition, `−Δ` is an isomorphism on `V^2_{2,β_∞}` when `2 − d < 2 − β_∞ − d/2 < 0`.

Route: §7.2 with the pencil of `G = S¹`, every integer of multiplicity `2` (§5.3's Checks); the
double eigenvalue `0` makes the index jump by `2` across `β_∞ = 1`. The adjoint of the operator on
the line `h = 1 − β_∞` is the same problem on the line `−h`, by the `L²` pairing, so the indices on
the lines `h` and `−h` are opposite, and with the jump they are `1` and `−1`. The kernels are
harmonic functions with the growth allowed by the line, and Green's formula against `w` or `1` gives
the ranges. For `d ≥ 3`, a decaying harmonic function with vanishing normal derivative on `∂Ω` has
`∫_Ω |∇u|² = 0`, so the kernel and, by symmetry of the lines about `1 − d/2`, the cokernel vanish.
On `ℝ²`, a harmonic function with polynomial growth below `r^{k+1}` is a polynomial of degree `≤ k`.

*Needs:* §5.3, §7.1, §7.2; PositiveMass §1.1 (the spaces `W^{k,p}_δ`); PDE §4.5 (the weak Neumann
problem).

**Checks.**

- Unit disc exterior, Dirichlet: `w = log r`. Neumann:
  `∂_r(a + b log r + Σ(c_k r^k + d_k r^{−k})e^{ikθ}) = 0` at `r = 1` and growth below `r^{1−β_∞}`
  leave only `a` for `0 < β_∞ < 1`.
- On `ℝ²` the index jumps by `2` at `δ = 0`, from `−1` to `1`, through the double eigenvalue `0`; in
  `d ≥ 3` the index of PositiveMass §1.4's flat Laplacian jumps by `1` at `δ = 0`, the constants
  alone.

### Dependencies

Layers 5 and 6; PositiveMass §1.1 and §1.4; PDE §1.6 and §4.5.

## Layer 8: edges and polyhedra

### 8.1 The dihedral angle

Let `d ≥ 3`, `0 < ω < 2π`, and `D_ω = K_ω × ℝ^{d−2}` with points `x = (x′, y)`, `x′ ∈ K_ω`,
`y ∈ ℝ^{d−2}`, and `r = |x′|` the distance to the edge `{0} × ℝ^{d−2}`. Let `u ∈ H¹(D_ω ∩ B_2)`
vanish on `∂D_ω ∩ B_2` and solve `−Δu = f` weakly in `D_ω ∩ B_2`, `f ∈ L²`. Prove (Maz'ya–Rossmann
2010, on dihedral angles; Dauge 1988):

- **Regularity along the edge.** `χu ∈ H^s(D_ω)` for every `s < min(2, 1 + π/ω)`, with `χ` a cutoff
  equal to `1` on `B_1` and supported in `B_2`, and `∂_y(χu) ∈ H¹(D_ω)`.
- **Sharpness.** For `ω > π` and `χ` as above, `χr^{π/ω} sin(πθ/ω)` is such a solution for some
  `f ∈ L²`, and it is not in `H^{1+π/ω}`; for `ω < π` the solution is in `H²` near the edge.
- **The model along the edge.** For `ξ ∈ ℝ^{d−2} ∖ {0}` and `δ ∈ ℝ` let
  `‖v‖²_{E_δ(ξ)} = Σ_{|α|≤2} ∫_{K_ω} r^{2δ}(|ξ|² + r^{−2})^{2−|α|}|D^αv|²`. Then `−Δ_{x′} + |ξ|²`
  with the Dirichlet condition on the sides of `K_ω` is an isomorphism from the `v` with
  `‖v‖_{E_δ(ξ)} < ∞` onto the `g` with `r^δ g ∈ L²(K_ω)`, with the norm of the inverse bounded
  independently of `ξ`, if and only if `|1 − δ| < π/ω`.

Route: translations in `y` preserve `D_ω` and the boundary condition, so difference quotients in `y`
give `∂_y(χu) ∈ H¹` from the `H¹` estimate. Then for almost every `y` the function `u(·, y)` solves
`−Δ_{x′}u = f + Δ_y u` with right side in `L²(K_ω ∩ B_1)`, and the two-dimensional theory of §3.2
and §5.4 in `x′` gives the fractional regularity in `x′`, uniformly in `y`; together with
`∂_y∇u ∈ L²` this is the `H^s` regularity in all variables (FunctionSpacesOnDomainsAndBoundaries
§7.2's interpolation). The model along the edge is the Fourier transform in `y` of the problem in
`D_ω`. The norms scale alike under `x′ ↦ |ξ|x′`, so it suffices to take `|ξ| = 1`. Near the vertex
the problem is §5.3's sector pencil, whose eigenvalues `±kπ/ω` avoid the line `Re λ = 1 − δ` when
`|1 − δ| < π/ω`, and away from it `−Δ + 1` is invertible, so the operator is Fredholm (§5.4). In the
sine series on `(0, ω)` each mode solves `v″ + v′/r − ((kπ/ω)²r^{−2} + 1)v = g_k`; a solution of the
homogeneous equation that decays at infinity and is `O(r^{kπ/ω})` at `0` vanishes, by multiplying by
`rv̄` and integrating, so the decaying one behaves like `r^{−kπ/ω}` at `0`. It has finite norm
exactly when `−kπ/ω > 1 − δ`, and the adjoint problem has a kernel exactly when `kπ/ω < 1 − δ`
(Maz'ya–Rossmann 2010, on the parameter-dependent problem in an angle).

*Needs:* §3.1, §3.2, §5.1, §5.3, §5.4; PDE §4.2 (the weak Dirichlet problem) and §5.1 (difference
quotients); FunctionSpacesOnDomainsAndBoundaries §1.2 and §7.2 (the spaces `H^s` on domains and
their interpolation).

**Checks.**

- `ω = 3π/2`: `s < 5/3`; `ω → 2π`: `s < 1 + π/ω → 3/2`.
- `ω = π/2`: `π/ω = 2`, and the solution is in `H²` near the edge.

### 8.2 Polyhedra

Let `Ω ⊂ ℝ³` be a bounded polyhedral Lipschitz domain, with edges `e` of dihedral angles
`ω_e ∈ (0, 2π)` and vertices `v` whose tangent cones have cross-sections `G_v`, spherical polygons.
Prove (Dauge 1988; Maz'ya–Rossmann 2010):

- **`H^{3/2+ε}` regularity.** There is `ε > 0` depending on `Ω` such that for every `f ∈ L²(Ω)` the
  weak solution of the Dirichlet problem `−Δu = f`, `u ∈ H¹₀(Ω)`, lies in `H^{3/2+ε}(Ω)` with
  `‖u‖_{H^{3/2+ε}} ≤ C‖f‖`. The same holds for the Neumann problem with `∫_Ω f = 0`.
- **Edges decide `H²`.** If some `ω_e > π`, there is `f ∈ L²(Ω)` whose Dirichlet solution is not in
  `H²(Ω)`. Otherwise `Ω` is convex, being a connected polyhedral domain that is locally convex at
  every boundary point, and every solution is in `H²(Ω)` (§1.3).
- **No uniform `ε`.** `ε < π/ω_e − 1/2` for every edge with `ω_e > π`, so `ε` cannot be chosen
  uniformly for polyhedra with an edge angle tending to `2π`.
- **Polyhedral cones.** Let `K` be the cone over a spherical polygon `G_v ⊂ S²`, `ρ_e` the distance
  to its edge `e`, and `V^l_{β,δ}(K)` the space with norm
  `Σ_{|α| ≤ l} ∫_K r^{2(β−l+|α|)} Π_e (ρ_e/r)^{2(δ_e−l+|α|)} |∂^α u|² dx`. If `|1 − δ_e| < π/ω_e`
  for every edge and no `λ^±(μ)`, `μ` a Dirichlet eigenvalue of `−Δ_{G_v}`, lies on
  `Re λ = 1/2 − β`, then `−Δ : {u ∈ V^2_{β,δ}(K) : u = 0 on ∂K} → V^0_{β,δ}(K)` is an isomorphism
  (Maz'ya–Rossmann 2010, on polyhedral cones).

Route: §8.1 along each edge away from the vertices. For the polyhedral cone, the Mellin transform of
§5.4 is taken with values in the spaces of `G_v` with weights `(ρ_e/r)^{δ_e}` at the corners of
`G_v`, where the edges meet the sphere. Near such a corner a gnomonic chart, which maps great
circles to lines, makes `G_v` a plane angle of opening `ω_e`, and for `|Im λ|` large, after freezing
at the corner, `−(Δ_{G_v} + λ(λ + 1))` is §8.1's model along the edge with `|ξ| = |Im λ|`. With
§5.3's parameter-dependent estimate away from the corners, this makes the pencil Fredholm between
these spaces, with a parameter-dependent estimate, when `|1 − δ_e| < π/ω_e`, the strip around the
line of the edge that carries no exponent `kπ/ω_e`. Its eigenvalues are the `λ^±(μ)`, by the
eigenfunction expansion of `−Δ_{G_v}` on `H¹₀(G_v)`, and the residues give the vertex exponents,
with `λ^+_v > 0` because the first eigenvalue is positive. The solution is in `H^{3/2+ε}` near the
vertex for `ε < λ^+_v` and `ε < π/ω_e − 1/2` on the edges through `v`, the vertex condition being
`λ^+_v > s − 3/2` for `H^s`, by §3.1's homogeneous functions.

*Needs:* §1.3, §3.2, §5.3, §5.4, §6.2, §6.3, §6.4, §8.1; PDE §4.2 and §4.5 (the weak Dirichlet and
Neumann problems); FunctionSpacesOnDomainsAndBoundaries §1.2 (the spaces `H^s` on domains).

**Checks.**

- The cube: `ω_e = π/2`, edge exponents `2, 4, …`, and the solution is in `H²` by §1.3.
- The cube `(−1, 1)³` minus the closed octant `[0, 1)³`: the three edges along the positive
  coordinate axes are reentrant, with `ω_e = 3π/2`, so `ε < 2/3 − 1/2 = 1/6` there, and the solution
  is in general not in `H^{5/3}`.
- `π/ω_e > 1/2` for every `ω_e < 2π`, which is why `3/2` is reached on every polyhedron and not
  beyond it uniformly.

### Dependencies

Layers 1, 3, 5 and 6; PDE §4.2, §4.5 and §5.1; FunctionSpacesOnDomainsAndBoundaries §1.2 and §7.2.

## Layer 9: mixed problems in dimension `d ≥ 3`

On a smooth domain whose boundary condition changes from Dirichlet to Neumann along a smooth
interface `Σ`, the normal plane to `Σ` sees the flat change of condition of Layer 4, with exponent
`1/2`. So the solution is in `H^s` for `s < 3/2` and not in general in `H^{3/2}`, and global `H²`
regularity fails. These are the up-to-the-boundary regularity statements for PDE §4.5's mixed
problems.

### 9.1 The interface as an edge

Let `d ≥ 3`, `ℝ^d_+ = {x_d > 0}`, and in the normal plane `x_1 + ix_d = re^{iθ}`, `0 < θ < π`; let
`Σ = {x_1 = x_d = 0}`, the Dirichlet part `{x_d = 0, x_1 > 0}` and the Neumann part
`{x_d = 0, x_1 < 0}`. Prove (Dauge 1988; Maz'ya–Rossmann 2010, on mixed problems in dihedral
angles):

- **Exponents.** The exponents of the edge `Σ` are `k + 1/2`, `k ≥ 0`, with
  `r^{k+1/2} sin((k + 1/2)θ)`; the first is `Im √(x_1 + ix_d)` (§4.1).
- **Regularity along `Σ`.** A weak solution of the mixed problem near `Σ` with `f ∈ L²` lies in
  `H^s` for every `s < 3/2`, and in `V^2_{2,β}` near `Σ`, with `r` the distance to `Σ`, for every
  `β > 1/2`.
- **Sharpness.** With `χ` a cutoff in `|x|`, `χ Im √(x_1 + ix_d)` is such a solution for some
  `f ∈ L²`, and it is not in `H^{3/2}` nor in `V^2_{2,1/2}`.

Route: §8.1's, with translations parallel to `Σ`, which preserve the two boundary parts, and the
two-dimensional mixed problem of Layer 4 in the normal plane. In the normal plane, `r^{1/2}` lies in
`V^2_{2,β}` near `0` if and only if `1/2 > 2 − β − 1`, that is `β > 1/2` (§5.1).

*Needs:* §4.1, §4.2, §5.1, §5.4, §8.1; PDE §4.5 (the weak mixed problem) and §5.1 (difference
quotients); FunctionSpacesOnDomainsAndBoundaries §1.2 and §7.2 (the spaces `H^s` on domains and
their interpolation).

**Checks.**

- `Im √(x_1 + ix_d) = r^{1/2} sin(θ/2)` is in `H^s` of a neighbourhood of `Σ` exactly for `s < 3/2`,
  because it does not depend on the variables along `Σ`.

### 9.2 Smooth domains with a smooth interface

Let `Ω ⊂ ℝ^d`, `d ≥ 3`, be a bounded domain with smooth boundary and `Γ_D ⊂ ∂Ω` relatively open,
whose boundary in `∂Ω` is a smooth compact `(d − 2)`-dimensional submanifold `Σ`, with
`Γ_N = ∂Ω ∖ Γ̄_D` and both nonempty. Prove (Savaré 1998; Dauge 1988):

- **`H^{3/2−ε}` regularity.** For `f ∈ L²(Ω)` the weak solution `u` of the mixed problem of PDE §4.5
  lies in `H^s(Ω)` for every `s < 3/2`, with `‖u‖_{H^s} ≤ C_s‖f‖`, and in `H²` on every set at
  positive distance from `Σ`.
- **Not `H^{3/2}`.** There is `f ∈ L²(Ω)` whose solution is not in `H^{3/2}(Ω)`, so the mixed
  problem is not `H²`-regular on any smooth domain.
- **Mixed eigenfunctions.** The eigenfunctions of PDE §4.6 lie in `H^s(Ω)` for every `s < 3/2`.

Route: away from `Σ`, PDE §5.7 near `Γ_D` and GeneralEllipticBoundaryProblems §8.1 near `Γ_N`. Near
`Σ`, a smooth change of variables (FunctionSpacesOnDomainsAndBoundaries §5.3) maps the boundary to
`{x_d = 0}` and `Σ` to `{x_1 = x_d = 0}`, the operator becoming one with smooth coefficients equal
to `−Δ` at a point of `Σ`; §9.1's argument with frozen coefficients, absorbing the oscillation of
the coefficients on small balls, gives the `H^s` estimate. For the counterexample take coordinates
near a point of `Σ` in which `x_d` is the distance to `∂Ω` and `x_1` the signed distance within `∂Ω`
to `Σ`, positive on `Γ_D`. There the Neumann condition is `∂_d u = 0`, and `−Δ = −∂_d² − ∂_1² + R`,
where `R` has first-order terms, second-order terms with a derivative along `Σ`, and
`(1 − g^{11})∂_1²` with `|1 − g^{11}| ≤ Cx_d`. So `R` maps `Im √(x_1 + ix_d)` to a function bounded
by `Cr^{−1/2}`, and its product with a cutoff `χ(x″)ψ(x_1² + x_d²)`, `x″` the coordinates along `Σ`,
keeps `∂_d = 0` at `x_d = 0` and solves the mixed problem with some `f ∈ L²` without being in
`H^{3/2}`. Eigenfunctions solve the mixed problem with `f = λu`.

*Needs:* §9.1; PDE §4.5 (the weak mixed problem), §4.6 (its eigenfunctions) and §5.7 (`W^{2,p}`
regularity of the Dirichlet problem); GeneralEllipticBoundaryProblems §8.1 (regularity of the
Neumann problem); FunctionSpacesOnDomainsAndBoundaries §1.2 (the spaces `H^s` on domains) and §5.3
(changes of variables).

**Checks.**

- The unit ball in `ℝ³` with `Γ_D` the open lower hemisphere: `Σ` is the equator; the counterexample
  is localized at a point of the equator.
- In `d = 2` the same statement is Layer 4's flat change of condition, with `H^s` for `s < 3/2`.

### 9.3 Interfaces along edges

Let `Ω ⊂ ℝ³` be a bounded polyhedral Lipschitz domain whose faces are each Dirichlet or Neumann, and
`e` an edge with dihedral angle `ω_e` between a Dirichlet face and a Neumann face. Prove (Dauge
1988; Maz'ya–Rossmann 2010):

- **Exponents.** The exponents of `e` are `(k + 1/2)π/ω_e`, `k ≥ 0`.
- **Regularity.** Near the interior of `e`, the weak mixed solution with `f ∈ L²` lies in `H^s` for
  every `s < min(2, 1 + π/(2ω_e))`, and it lies in `H²` near `e` for every `f` if and only if
  `ω_e ≤ π/2`.

Route: §8.1 with the mixed sector problem of §4.1. For `ω_e = π/2`, the even reflection across the
Neumann face turns the edge into a flat Dirichlet boundary.

*Needs:* §4.1, §8.1; PDE §4.5 (the weak mixed problem).

**Checks.**

- The unit cube with the bottom face Dirichlet and the others Neumann: the four bottom edges have
  `ω_e = π/2` and the solution is in `H²` near them.
- A Dirichlet face and a Neumann face meeting at `ω_e = π` is §9.1's flat interface, `s < 3/2`.

### Dependencies

Layers 4, 5 and 8; PDE §4.5, §4.6, §5.1 and §5.7; GeneralEllipticBoundaryProblems §8.1;
FunctionSpacesOnDomainsAndBoundaries §1.2, §5.3 and §7.2.

## Layer 10: corners of the Lamé and Stokes systems

The Lamé and Stokes systems are Douglis–Nirenberg systems to which Layers 5 and 6 apply. In an angle
their pencils reduce to explicit transcendental equations.

### 10.1 The Lamé system in an angle

In `K_ω`, `0 < ω ≤ 2π`, consider the plane-strain Lamé system `μΔu + (μ/(1 − 2ν))∇ div u = 0` with
either the displacement condition `u = 0` (clamped) or the traction condition `σ(u)n = 0` (free) on
both sides, `σ(u)` the stress tensor of EllipticSystemsAndElasticity §4.1 and plane strain that of
its §5.2. Its pencil eigenvalues are the exponents `λ` of displacements `r^λΦ(θ)`. Prove
(Kozlov–Maz'ya–Rossmann 2001, on the Lamé system in an angle; Williams 1952 for the free case):

- **Biharmonic functions in an angle** (`stokes_streamFunction_iff` for `λ ∉ {0, ±1}`,
  `stokes_streamFunction_one_iff` for `λ = 1` and `stokes_streamFunction_zero_eq_zero` for `λ = 0`,
  as the solvability of the four conditions on the coefficients of `F`). Let `λ ∈ ℂ ∖ {−1}`. The
  biharmonic functions `r^{λ+1}F(θ)` in `K_ω` are those with `F` in the span of `cos((λ + 1)θ)`,
  `sin((λ + 1)θ)`, `cos((λ − 1)θ)` and `sin((λ − 1)θ)` if `λ ∉ {0, 1}`, of `cos 2θ`, `sin 2θ`, `1`
  and `θ` if `λ = 1`, and of `cos θ`, `sin θ`, `θ cos θ` and `θ sin θ` if `λ = 0`. One with `F ≠ 0`
  and `F = F′ = 0` at `θ = 0` and `θ = ω` exists if and only if `sin²(λω) = λ² sin²ω` for
  `λ ∉ {0, 1}`, if and only if `sin ω (sin ω − ω cos ω) = 0` for `λ = 1`, and never for `λ = 0`. For
  `λ = 1` the coefficient of `θ` in such an `F` is nonzero exactly when `tan ω = ω`.
- **Clamped.** `λ ∈ ℂ ∖ {0}` is an eigenvalue if and only if `κ² sin²(λω) = λ² sin²ω`, and `0` is
  not an eigenvalue.
- **Free.** `λ ∈ ℂ ∖ {0}` is an eigenvalue if and only if `sin²(λω) = λ² sin²ω`, independently of
  `ν`; `0` (translations) and `1` (the rotation `(−y, x)`) are eigenvalues for every `ω`.
- **Polygons.** On a bounded polygon, the weak displacement and traction problems of
  EllipticSystemsAndElasticity §4.2 with `f ∈ L²`, compatible with the rigid motions for the
  traction problem, have solutions in `H²` near a corner for every such `f` if and only if the
  pencil has no eigenvalue with `0 < Re λ < 1` and its solutions at `λ = 1`, if any, are
  polynomials. The clamped pencil has the eigenvalue `1` only for `ω ∈ {π, 2π}`, and the free one
  for every `ω`, with the rotation. For `0 < ω < π` both conditions hold, so both problems are
  `H²`-regular on convex polygons.

Route: for the biharmonic functions,
`Δ²(r^{λ+1}F) = r^{λ−3}(F^{(4)} + ((λ + 1)² + (λ − 1)²)F″ + (λ + 1)²(λ − 1)²F)`, whose
characteristic roots `±i(λ + 1)` and `±i(λ − 1)` give the spans, with double roots at `λ = 0` and
`λ = 1`; the four conditions give a `4 × 4` determinant, a nonzero multiple of `sin²(λω) − λ² sin²ω`
for `λ ∉ {0, ±1}`. At `λ = 1` the conditions at `0` leave `F = a(cos 2θ − 1) + b(sin 2θ − 2θ)`,
those at `ω` have determinant `8 sin ω (sin ω − ω cos ω)`, and `b = 0` forces `−2a sin²ω = 0`; at
`λ = 0` the determinant is `sin²ω − ω² < 0`. For the Lamé system and `λ ∉ {0, ±1}`, displacements
`r^λΦ(θ)` solving the system form a space of dimension `4` spanned by trigonometric functions of
`(λ ± 1)θ`, and the four boundary conditions give a `4 × 4` determinant, entire in `λ`, equal to a
nonzero multiple of `κ² sin²(λω) − λ² sin²ω` (clamped) or `sin²(λω) − λ² sin²ω` (free)
(Kozlov–Maz'ya–Rossmann 2001, on the Lamé system in an angle). For the free condition the Airy
stress function of such a displacement is a biharmonic `r^{λ+1}F(θ)`, and its traction vanishes on a
side exactly when `F` and `F′` vanish there, so the first bullet gives the equation. For real `λ`
the clamped equation also follows from the Kolosov–Muskhelishvili representation of
EllipticSystemsAndElasticity §5.3, `2μu = κφ(z) − z conj(φ′(z)) − conj(ψ(z))` with `φ = Az^λ` and
`ψ = Bz^λ`: the side `θ = 0` gives `conj(B) = κA − λ conj(A)`, and the side `θ = ω` then gives
`κA sin(λω) = λ conj(A) e^{i(1−λ)ω} sin ω`, which has a solution `A ≠ 0` if and only if
`κ sin(λω) = ±λ sin ω`. For `λ = 0` the representation with `φ = A log z` leads to `κω = |sin ω|`,
impossible since `|sin ω| < ω`. The regularity is §6.2's `H²` line for the system, from the energy
line `Re λ = 0`. For `0 < ω < π` the clamped equation has no root with `0 < Re λ ≤ 1`, and the free
one only `λ = 1` (Kozlov–Maz'ya–Rossmann 2001, on the Lamé system in an angle; the Checks count the
roots numerically). At `λ = 1` the free pencil has the rotation, whose stress is zero; any other
solution, and a logarithmic one above the rotation, has stress homogeneous of degree `0`, so its
Airy function is `r²F(θ)` with `F` as in the first bullet at `λ = 1`, the term `θ` bringing a
multiple of `r log r` into the angular component of the displacement, and its traction vanishes on
the sides exactly when `F = F′ = 0` there. For `0 < ω < π`, `sin ω (sin ω − ω cos ω) > 0`, so
`F = 0`: the rotation is the only solution at `1`, without logarithmic ones. A non-polynomial
solution `r^λΦ` with `0 < Re λ ≤ 1`, cut off near the corner and corrected by a smooth field
supported where the cutoff varies, which restores the boundary condition there, is a solution with
`f ∈ L²` that is not in `H²`.

*Needs:* §5.3, §6.1, §6.2; EllipticSystemsAndElasticity §4.1 (the elasticity tensor and the stress),
§4.2 (the weak displacement and traction problems), §5.2 (plane strain) and §5.3 (the
Kolosov–Muskhelishvili representation); GeneralEllipticBoundaryProblems §9.1 (the
Lopatinskii–Shapiro condition for these problems); Mathlib `Real.sin` and `Real.cos`.

**Checks.**

- The crack `ω = 2π`: both equations become `sin(2πλ) = 0`, with least positive root `1/2`, the
  crack-tip displacement `r^{1/2}` and stress `r^{−1/2}`.
- The L-shape `ω = 3π/2`, where `sin ω = −1`: the free equation has the roots `0.5444837368` (from
  `sin(λω) = λ`) and `0.9085291898` (from `sin(λω) = −λ`) in `(0, 1)`; the clamped one with
  `ν = 0.3` (`κ = 1.8`) has `0.5951563938` and `0.7590419588`. These are found by bisection, and
  `1.8 sin(0.5951563938 · 3π/2) = 0.5952`.
- For `ω < π`: with `κ ∈ {1.2, 1.8, 3, 5, 6.9}` and `ω = 2°, 4°, …, 178°`, the argument principle
  counts no zero of `κ sin(λω) = ±λ sin ω` with `0.02 ≤ Re λ ≤ 1`, `|Im λ| ≤ 40`; for the free
  equation and `ω ≤ 176°` it counts only `λ = 1` with `0.02 ≤ Re λ ≤ 1.03`, `|Im λ| ≤ 40`.
- At `ω = π` the free equation is `sin(λπ) = 0`: the integers, the polynomial solutions of the
  half-plane.
- `tan ω = ω` at `ω ≈ 4.4934 ≈ 257.45°`: the free eigenvalue `1` carries a logarithmic solution,
  from the `F` of the first bullet with a nonzero term `θ`.

### 10.2 The Stokes system in an angle

Consider `−Δu + ∇p = 0`, `div u = 0` in `K_ω`, `0 < ω ≤ 2π`, with `u = 0` on both sides, and the
pencil eigenvalues `λ` of velocities `r^λΦ(θ)`, pressures `r^{λ−1}π(θ)`. Prove
(Kozlov–Maz'ya–Rossmann 2001, on the Stokes system in an angle; Dauge 1989; Kellogg–Osborn 1976;
Moffatt 1964):

- **Eigenvalues.** `λ ∈ ℂ ∖ {0, 1}` is an eigenvalue if and only if `sin²(λω) = λ² sin²ω`, and `0`
  is not an eigenvalue. `1` is an eigenvalue for every `ω`, with zero velocity and constant
  pressure; a solution with velocity `rΦ(θ)`, `Φ ≠ 0`, and pressure `c log r + π(θ)` exists if and
  only if `sin ω (sin ω − ω cos ω) = 0`, that is `ω ∈ {π, 2π}` or `tan ω = ω`, with `c = 0` exactly
  when `ω ∈ {π, 2π}`.
- **Kellogg and Osborn.** On a bounded convex polygon, for `f ∈ L²(Ω)²` the weak solution of
  EllipticSystemsAndElasticity §10.1 has `u ∈ H²(Ω)²` and `p ∈ H¹(Ω)`.
- **Polygons.** On a bounded polygon, `u ∈ H²` and `p ∈ H¹` near a corner for every `f` if and only
  if no eigenvalue at it has `0 < Re λ < 1` and its solutions at `λ = 1` are polynomials, as in
  §10.1; at a reentrant corner this fails, the least exponent lying in `(1/2, 1)`.
- **Moffatt's eddies** (`exists_moffatt_angle`, through the equation of the first bullet). There is
  `ω_M ∈ (146.30°, 146.31°)` such that for `0 < ω < ω_M` every eigenvalue with `Re λ > 0` other than
  `1` is not real, while for `ω_M < ω < π` some real `λ > 1` is an eigenvalue. The leading term of
  the velocity then oscillates, its stream function changing sign infinitely often on the bisector
  as `r → 0`.

Route: the stream function `ψ` with `u = (∂_yψ, −∂_xψ)` is biharmonic and `u = 0` means
`ψ = ∂_θψ = 0` on the sides; for `λ ≠ −1` the velocity `r^λΦ(θ)` has `ψ = r^{λ+1}F(θ)`, and §10.1's
first bullet gives the eigenvalues other than `−1`. For `λ = −1`, `ψ = F(θ)` with
`F ∈ span{1, θ, cos 2θ, sin 2θ}` and only `F′(0) = F′(ω) = 0` are needed, two conditions on the
three coefficients of `θ`, `cos 2θ` and `sin 2θ`, so `−1` is an eigenvalue for every `ω`. At `λ = 1`
the term `θ` in `F` is the pressure `c log r`, the harmonic conjugate of the vorticity `−Δψ`, and
the constant pressure is the eigenvector with zero velocity. With `x = λω`, the real roots of
`sin(λω) = −λ sin ω` solve `sin x/x = −sin ω/ω`; since `sin x/x ≥ cos x*`, with `x* ≈ 4.4934` the
least positive root of `tan x = x`, they exist if and only if `sin ω/ω ≤ −cos x* ≈ 0.2172`, which
defines `ω_M`. The real roots of `sin(λω) = λ sin ω` other than `1` solve `sin x/x = sin ω/ω` with
`x ≠ ω`, and for `ω < ω_M` there are none, since `sin x/x` is decreasing on `(0, π)`, negative on
`(π, 2π)`, and at most `0.1284` on `[2π, ∞)`. The regularity statements are §6.2's `H²` line for the
Stokes system, with EllipticSystemsAndElasticity §10.1's pressure. Cutting off the stream function,
`ηψ` with a radial cutoff `η`, keeps `div u = 0` and `u = 0` on the sides, which gives the solutions
with `f ∈ L²` that are not in `H²`. Kellogg and Osborn's theorem is the case where every angle is
below `π`: there `sin ω (sin ω − ω cos ω) > 0`, so the solutions at `1` are the constant pressures,
without logarithmic ones, and no other eigenvalue has `0 < Re λ ≤ 1`, the equation being §10.1's
free one.

*Needs:* §5.3, §6.1, §6.2, §10.1; EllipticSystemsAndElasticity §10.1 (the weak Stokes problem and
its pressure) and §10.3 (interior regularity); GeneralEllipticBoundaryProblems §9.2 (the Stokes
system on smooth domains); Mathlib `Real.sin` and `Real.cos`.

**Checks.**

- `ω = 3π/2`: the roots in `(0, 1)` are `0.5444837368` and `0.9085291898`, as for the free Lamé
  problem, and at `λ = 1` there is no velocity `rΦ(θ)`, since
  `sin ω(sin ω − ω cos ω) = −1 · (−1 − 0) = 1 ≠ 0`.
- `tan ω = ω` at `ω ≈ 4.4934 ≈ 257.45°`, where a velocity `rΦ(θ)` appears at `λ = 1`, its pressure
  `c log r + π(θ)` having `c ≠ 0`.
- `ω = π`: `F = a(cos 2θ − 1)`, `ψ = −2ay²`, the shear flow `u = (−4ay, 0)`.
- `ω = π/2`: Newton's method gives the eigenvalue `2.7396 + 1.1190i` of `sin(λω) = −λ sin ω`, the
  stream-function exponent `3.7396 + 1.1190i`; successive sign changes on the bisector are in the
  ratio `e^{π/1.1190} ≈ 16.6`. The least root of `sin(λω) = λ sin ω` other than `1` is
  `4.8083 + 1.4639i`.
- `sin ω/ω = 0.2172` gives `ω_M ≈ 2.55357 ≈ 146.3085°`, where `x*/ω_M ≈ 1.7597` is a double root; at
  `146.4°` the real roots are `1.7283` and `1.7892`, and at `146.2°` there are none other than `1`.

### Dependencies

Layers 5 and 6; EllipticSystemsAndElasticity §4.1, §4.2, §5.2, §5.3, §10.1 and §10.3;
GeneralEllipticBoundaryProblems §9.1 and §9.2; Mathlib's trigonometric functions.

## Downstream consumers

- [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)
  §6.3 takes `HasAdjointH2Regularity Ω A Creg` as a hypothesis: for `g ∈ L²(Ω)` the weak solution
  `z ∈ H¹₀(Ω)` of `−div(Aᵀ∇z) = g` is the first-order part of some `w ∈ H²(Ω)` with
  `|w|_{2,2} ≤ Creg‖g‖`. Its section on what lies beyond it names `H²` regularity on convex
  polyhedra and the `H^{1+s}` regularity of polygonal domains. §1.3 gives the hypothesis on every
  bounded convex domain for uniformly elliptic Lipschitz `A`, with `Creg` depending on `d`, the
  ellipticity constants, the Lipschitz constant of `A` and the diameter, and §3.2 gives the
  `H^{1+s}` regularity on polygons for `−Δ`.
- [MixedAndNonconformingFiniteElements](../MixedAndNonconformingFiniteElements/README.md),
  [ParabolicAndSpectralGalerkinMethods](../ParabolicAndSpectralGalerkinMethods/README.md) and
  [MultilevelAndDomainDecompositionMethods](../MultilevelAndDomainDecompositionMethods/README.md),
  whose multigrid model problem is posed on a convex polygon, use the same hypothesis.

## Scope and ownership

- **This roadmap** owns regularity up to the boundary for the Dirichlet, Neumann and mixed problems
  on convex domains, polygons, domains with conical points and conical ends, edges and polyhedra
  (Layers 1–4 and 6–9), Kondratiev's weighted spaces and operator pencils in cones (Layer 5), and
  the corner exponents of the Lamé and Stokes systems (Layer 10).
- **PDE** owns the weak Dirichlet, Neumann and mixed problems (PDE §4.2, §4.5), their spectra (PDE
  §4.6), Lipschitz domains with traces and Rellich's theorem (PDE §1.6), boundary parts (PDE §1.8),
  and the `W^{2,p}` theory on `C^{1,1}` domains (PDE §5.7). Its Scope leaves regularity up to the
  boundary for the mixed and Neumann problems outside, including the corner behaviour on polygons.
  GeneralEllipticBoundaryProblems Layer 8 owns it for the Neumann problem on `C^{1,1}` domains, and
  Layer 4, §6.4, §6.6, §8.2 and Layer 9 here own it on polygons, at conical points and for the mixed
  problems, whose solutions are in `H^s` for `s < 3/2` and not in `H²`, as
  EllipticSystemsAndElasticity §7.2's half-disc example already shows. §2.2's sharpness example is
  the field `I + b x̂ ⊗ x̂` of PDE §5.7's discussion of discontinuous coefficients.
- **GeneralEllipticBoundaryProblems** owns the Agmon–Douglis–Nirenberg theory on `C^{1,1}` and
  smoother domains, its Fredholm theory, parameter ellipticity, the Lamé and Stokes systems on such
  domains (its Layer 9) and the theory on manifolds with boundary (its Layer 11). Its Scope leaves
  domains with corners, mixed problems and exterior domains outside, as they need weighted spaces;
  Layers 3–10 are those topics, and §5.3 applies its §4.2 on the cone and its §11.1 on the
  cross-section. Transmission problems across smooth interior interfaces are its Layer 10.
- **EllipticSystemsAndElasticity** owns linear elasticity, the Kolosov–Muskhelishvili
  representation, `H²` regularity of the displacement and traction problems on smooth domains, and
  the weak Stokes system with its pressure. Its Scope leaves the regularity of mixed problems and of
  problems on domains with corners outside; Layer 10 gives the corner exponents of the Lamé and
  Stokes systems.
- **FunctionSpacesOnDomainsAndBoundaries** owns `H^s(Ω)` on Lipschitz domains, its interpolation,
  `H^{1/2}_{00}` and the traces vanishing on a boundary part, and changes of variables of higher
  order. Its Scope leaves weighted Sobolev spaces outside; the Kondratiev spaces are §5.1 here.
- **PositiveMass** §§1.1–1.4 owns Bartnik's weighted spaces `W^{k,p}_δ` on asymptotically Euclidean
  ends, the exceptional weights `{j} ∪ {2 − d − j}` and the Fredholm theory, with its index jumps,
  of scalar second-order operators and Dirac operators there in dimension at least `3`, including
  Dirichlet problems on domains with compact boundary. Layer 7 cites it for that case, states the
  dictionary with the Kondratiev spaces (§7.1) and adds the plane, where `0` is a double exponent,
  the Neumann and mixed exterior problems, ends with a lateral boundary, and operators of higher
  order and systems. Tau Ceti's `TauCeti.MemWeightedLp` and `TauCeti.MemWeightedSobolev`
  (`Analysis/Sobolev/Weighted.lean`) carry Bartnik's weights at infinity; Kondratiev's weights near
  a vertex are different and are §5.1's.
- **RiemannianGeometry** R5c owns the Dirichlet problem and the Dirichlet eigenvalues of Schrödinger
  operators on relatively compact smooth domains of a manifold, with their min–max characterization
  and positive first eigenfunction; §6.3 applies it to `G ⊂ S^{d−1}`. It has no Neumann condition;
  §6.4's Neumann and mixed cross-section operators are defined here by their forms.
- **HardyHilbertAndCarlemanInequalities** owns the weighted Hardy inequalities on the half-line;
  §5.1's Hardy inequality in a cone is their consequence in polar coordinates.
- **SpecialFunctionsAffineHeisenbergGroups** §1.1 owns the Mellin transform's rule for `x d/dx` and
  the Mellin–Plancherel theorem; §5.2 adds the weighted and Hilbert-valued forms.
  **AsymptoticExpansions** Layer 8 uses Mellin transforms for asymptotics of integrals; its §8.2
  shifts lines of integration for scalar integrable functions, while §5.4 shifts them for
  `L²`-valued transforms that are square-integrable on lines, so nothing from it is used here.
- **AutomorphicSpectralTheory** §0.16 owns the analytic Fredholm theorem, which §5.3 applies to the
  pencils.
- **CapacityAndFinePotentialTheory** Layer 12 and **NewtonianPotentialAndKelvinTransform** §3.2 own
  the classical exterior Dirichlet problem by potential theory and Phragmén–Lindelöf theorems; Layer
  7 here is the Fredholm theory in weighted Sobolev spaces.
- **Prior formalization.** Google DeepMind's
  [formal-papers](https://github.com/google-deepmind/formal-papers) (Apache-2.0), a library built on
  Tau Ceti, has in `PaperLib/Analysis/EllipticBoundarySystems/` the `H^{k+2}` regularity of the
  mixed Lamé problem on domains whose Dirichlet and traction parts are separated (`MixedLame.lean`,
  as EllipticSystemsAndElasticity's Scope reports at commit `91adefe6`), and files named
  `DirichletNeumann.lean` and `StokesMixedReg.lean` (GeneralEllipticBoundaryProblems' Scope, at
  commit `92f7e90c`). Separated parts avoid the interface singularity of Layer 9. This roadmap
  consumes nothing from it.
- **Not part of this roadmap**, each for the reason given:
  - general Lipschitz domains (layer potentials and the Dirichlet, Neumann and regularity problems
    with boundary data in `L^p`): a different method, by harmonic analysis on the boundary;
  - regularity of plate problems in corners: Layer 10's biharmonic functions in an angle are the
    only fourth-order objects here;
  - gradient estimates for equations whose coefficients are smooth on each side of interfaces inside
    the domain: they concern interior interfaces, not the boundary;
  - weighted Hölder spaces and pointwise estimates of Green functions near corners: Layers 5–9 work
    in `L^p`-based spaces;
  - cracks and slit domains as domains: they are not Lipschitz; the sector of opening `2π` enters
    only as a model cone, in §5.3 and Layer 10;
  - polyhedral domains in dimension `d ≥ 4`, whose vertices and edges have cross-sections that are
    not smooth: Layer 6's conical points, §8.1's dihedral angles and Layer 9's interfaces are
    treated in every dimension, and polyhedral vertices only in `ℝ³`;
  - transmission problems whose interface meets the boundary or has corners;
  - finite element methods on graded meshes, which consume Layers 3 and 8;
  - evolution problems and nonlinear problems on nonsmooth domains.

## Exact supplier contracts

### From Mathlib

At the revision `9a422c5` pinned by the content repository's `lake-manifest.json`:

- `InnerProductSpace.instLaplacian` (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`), with the
  notation `Δ`, and `InnerProductSpace.HarmonicOnNhd`, `AnalyticAt.harmonicAt_re` and
  `AnalyticAt.harmonicAt_im` (`Mathlib/Analysis/InnerProductSpace/Harmonic/`): the Laplacian and
  harmonic functions, used in the Conventions, Layers 3 and 4 and `Suggested.lean`.
- `Complex.cpow`, `Complex.arg`, `Complex.sin_eq_zero_iff` and `Complex.cos_eq_zero_iff`: the
  singular functions of Layers 3 and 4 and the sector pencils of §5.3.
- `gauge` and `setOfPred_gauge_lt_one_eq_self_of_isOpen`, `ContDiffBump`,
  `MeasureTheory.convolution` and `HasStrictFDerivAt.implicitFunction`: the smooth convex
  approximation of §1.1.
- `Matrix.trace`, `Matrix.vecMulVec`, `Matrix.IsHermitian.eigenvalues` and
  `ContractingWith.fixedPoint`: Cordes' condition and the fixed point of §2.2.
- `AddCircle.fourierCoeffOn`: the expansion in the angle of §3.1 and §3.2.
- `mellin` and `mellin_comp_mul_left` (`Mathlib/Analysis/MellinTransform.lean`), and
  `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`): §3.2, §4.2 and
  §5.2.
- `MeasureTheory.integral_fun_norm_addHaar`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`) and `homeomorphUnitSphereProd`: polar
  coordinates in §5.1.
- `ContinuousLinearMap.IsFredholm` (`Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean`): the
  Fredholm property, used in the Conventions and Layers 5–7.
- `Real.sin` and `Real.cos`: the equations of Layer 10.

### From Tau Ceti

At the revision `f98bd9c` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `TauCeti.W1p0` (`Analysis/Sobolev/W1p/Zero.lean`) and `TauCeti.W1p` with `TauCeti.W1p.value` and
  `TauCeti.W1p.gradient` (`Analysis/Sobolev/W1p/Basic.lean`): `H¹₀` and `H¹`, used in the
  Conventions and §1.3.
- `TauCeti.Wkp`, `TauCeti.Wkp.firstOrder` and `TauCeti.Wkp.iteratedGradient`
  (`Analysis/Sobolev/Wkp/Basic.lean`), with `TauCeti.IteratedGradient`
  (`Analysis/Calculus/IteratedGradient/Basic.lean`): the spaces `W^{k,p}` and the Hessian, used in
  the Conventions and §1.3.
- `Set.IsLipschitzDomainWith` (`Analysis/Sobolev/LipschitzDomain/Basic.lean`) and
  `TauCeti.W1p.frontierTrace` (`Analysis/Sobolev/LipschitzDomain/Trace/Frontier.lean`): bounded
  Lipschitz domains and the trace, used in the Conventions and §1.2.
- `TauCeti.Wkp.denseRange_restrictL_ofTestFunctionₗ_top_of_isLipschitzDomainWith`
  (`Analysis/Sobolev/LipschitzDomain/Wkp/Density.lean`): density of functions smooth up to the
  boundary on bounded Lipschitz domains, used in §1.2. `Suggested.lean` does not import this file.
- `ContinuousLinearMap.index` (`Topology/Algebra/Module/ContinuousLinearMap/Index.lean`): the index,
  used in the Conventions and Layers 5–7. `Suggested.lean` does not import this file.
- `ContinuousLinearMap.index_add_of_isCompactOperator`
  (`Analysis/Fredholm/CompactPerturbation.lean`): stability of the index under compact
  perturbations, used in §5.3. `Suggested.lean` does not import this file.
- `IsCoercive.solutionOfFunctional` (`Analysis/InnerProductSpace/LaxMilgram.lean`): the Lax–Milgram
  solution map, used in §6.4.
- `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`
  (`Analysis/InnerProductSpace/Spectrum.lean`): eigenbases of compact self-adjoint operators, used
  in §6.4.
- `TauCeti.MemWeightedLp` and `TauCeti.MemWeightedSobolev` (`Analysis/Sobolev/Weighted.lean`):
  Bartnik's weighted classes at infinity, cited in Scope. `Suggested.lean` does not import this
  file.

### From TauCetiRoadmap.PDE

`Suggested.lean` does not import it.

- §1.4 (A4): Sobolev embeddings, consumed in §5.1.
- §1.5 (A5): Poincaré's inequality on `H¹₀`, consumed in §1.3 and §2.2.
- §1.6 (A6): Lipschitz domains, the trace, the extension operator and Rellich's theorem, consumed in
  the Conventions, §1.1, §1.3, §3.2, §6.1, §6.4 and §7.1.
- §1.8 (A8): admissible boundary parts and the functions vanishing on them, consumed in the
  Conventions and §4.2.
- §4.2 (D17): the coercive weak Dirichlet problem, consumed in §1.3, §2.1, §3.2, §6.3, §6.5, §8.1
  and §8.2.
- §4.5 (D20): the weak mixed and Neumann problems, consumed in the Conventions, §1.3, §4.2, §6.6,
  §7.3, §8.2 and Layer 9.
- §4.6 (D21): the mixed and Neumann eigenfunctions, consumed in §9.2.
- §5.1 (E20): interior regularity by difference quotients, consumed in §8.1 and §9.1.
- §5.2 (E21): the gradient estimates and their Checks on the slit disc, cited in §3.1.
- §5.6 (E25): the classical Dirichlet problem, consumed in §1.3.
- §5.7 (E26): the Dirichlet problem in `W^{2,p}` on `C^{1,1}` domains and its discontinuous
  coefficients, consumed in §3.2, §4.2, §6.5 and §9.2, and its example cited in §2.2.
- §9.1 (X2.1): `C^{1,1}` domains, consumed in the Conventions.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

`Suggested.lean` does not import it.

- §4.1: elasticity tensors and the stress, consumed in §10.1.
- §4.2: the weak displacement and traction problems, consumed in §10.1.
- §5.2: plane strain, consumed in §10.1.
- §5.3: the Kolosov–Muskhelishvili representation, consumed in §10.1.
- §7.2: the half-disc example of a mixed problem, cited in Scope.
- §10.1: the weak Stokes problem and its pressure, consumed in §10.2.
- §10.3: interior regularity of weak Stokes solutions, consumed in §10.2.

### From TauCetiRoadmap.FunctionSpacesOnDomainsAndBoundaries

`Suggested.lean` does not import it.

- §1.1 and §1.2: the spaces `W^{s,p}(Ω)` and the restriction spaces, consumed in the Conventions,
  Layer 3, Layer 8, §9.1 and §9.2.
- §5.1: `C^{k,1}` domains, consumed in the Conventions.
- §5.3: changes of variables of higher order, consumed in §9.2.
- §7.2: interpolation of `W^{k,p}(Ω)`, consumed in §8.1 and §9.1.
- §7.3: intrinsic norms, `H^s(Ω) = W^{s,2}(Ω)` on bounded Lipschitz domains for every `s ≥ 0`,
  consumed in the Conventions.

### From TauCetiRoadmap.GeneralEllipticBoundaryProblems

`Suggested.lean` does not import it.

- §1.1 and §1.2: Douglis–Nirenberg systems, proper ellipticity and the Lopatinskii–Shapiro
  condition, consumed in §5.3.
- §3.2: Schauder estimates on domains, consumed in §1.3.
- §4.2: `Lᵖ` estimates and regularity on domains, consumed in §5.3 and §5.4.
- §5.1 and §5.2: the Fredholm property and the index on smooth domains, consumed in §1.3 and §6.1.
- §8.1 and §8.2: regularity and solvability of the Neumann problem, consumed in §1.3, §4.2 and §9.2.
- §9.1 and §9.2: the Lamé and Stokes systems on smooth domains, consumed in Layer 10.
- Layer 10: transmission problems, cited in Scope.
- §11.1: Sobolev spaces on manifolds with boundary, consumed in §5.3.
- §11.2: the theory on manifolds with boundary, consumed in §6.4.

### From TauCetiRoadmap.GeometricMeasureTheory

`Suggested.lean` does not import it.

- §6.2: the divergence theorem for compactly supported `C¹` fields on bounded Lipschitz domains,
  consumed in §1.2, §3.2 and §4.2.

### From TauCetiRoadmap.RiemannianGeometry

`Suggested.lean` does not import it.

- R5c: the Dirichlet problem and the Dirichlet eigenvalues on relatively compact smooth domains of a
  manifold, with the min–max characterization, the positive first eigenfunction and the spaces
  `W^{k,2}(D)`, consumed in §5.3, §6.3 and §6.4.

### From TauCetiRoadmap.PositiveMass

`Suggested.lean` does not import it.

- §1.1: the spaces `W^{k,p}_δ` on asymptotically Euclidean ends, consumed in §7.1 and §7.3.
- §1.2: the scalar exceptional weights, cited in §5.3's Checks.
- §1.4: the Fredholm theory with index jumps for scalar operators, including Dirichlet problems on
  domains with compact boundary, consumed in §7.2 and cited in §7.3's Checks.

### From TauCetiRoadmap.SpecialFunctionsAffineHeisenbergGroups

`Suggested.lean` does not import it.

- §1.1: `mellin_mul_deriv` and `mellin_plancherel`, consumed in §5.2.

### From TauCetiRoadmap.AutomorphicSpectralTheory

`Suggested.lean` does not import it.

- §0.16: `analytic_fredholm`, consumed in §5.3.

### From TauCetiRoadmap.HardyHilbertAndCarlemanInequalities

`Suggested.lean` does not import it.

- §2.2: `hardy_rpow_weight_le` and `hardy_tail_rpow_weight_le`, consumed in §5.1.

## References

- M. Dauge, *Elliptic Boundary Value Problems on Corner Domains: Smoothness and Asymptotics of
  Solutions*, Lecture Notes in Mathematics 1341, Springer, 1988 (Layers 6, 8 and 9).
- M. Dauge, *Stationary Stokes and Navier–Stokes systems on two- or three-dimensional domains with
  corners. Part I: Linearized equations*, SIAM J. Math. Anal. 20 (1989), 74–97 (§10.2).
- P. Grisvard, *Elliptic Problems in Nonsmooth Domains*, Monographs and Studies in Mathematics 24,
  Pitman, 1985: Chapters 1, 3, 4 and 5 (Layers 1–4 and 6).
- J. Kadlec, *The regularity of the solution of the Poisson problem in a domain whose boundary is
  similar to that of a convex domain*, Czechoslovak Math. J. 14 (1964), 386–393, in Russian (§1.3).
- R. B. Kellogg, J. E. Osborn, *A regularity result for the Stokes problem in a convex polygon*, J.
  Funct. Anal. 21 (1976), 397–431 (§10.2).
- V. A. Kondrat'ev (Kondratiev), *Boundary value problems for elliptic equations in domains with
  conical or angular points*, Trudy Moskov. Mat. Obshch. 16 (1967), 209–292; English translation in
  Trans. Moscow Math. Soc. 16 (1967) (Layers 5 and 6).
- V. A. Kozlov, V. G. Maz'ya, J. Rossmann, *Elliptic Boundary Value Problems in Domains with Point
  Singularities*, Mathematical Surveys and Monographs 52, American Mathematical Society, 1997
  (Layers 5–7).
- V. A. Kozlov, V. G. Maz'ya, J. Rossmann, *Spectral Problems Associated with Corner Singularities
  of Solutions to Elliptic Equations*, Mathematical Surveys and Monographs 85, American Mathematical
  Society, 2001 (Layer 10).
- R. B. Lockhart, R. C. McOwen, *Elliptic differential operators on noncompact manifolds*, Ann.
  Scuola Norm. Sup. Pisa Cl. Sci. (4) 12 (1985), 409–447 (Layer 7).
- A. Maugeri, D. K. Palagachev, L. G. Softova, *Elliptic and Parabolic Equations with Discontinuous
  Coefficients*, Mathematical Research 109, Wiley-VCH, 2000 (§§2.1–2.2).
- V. G. Maz'ya, B. A. Plamenevskiĭ, *Estimates in L_p and in Hölder classes and the Miranda–Agmon
  maximum principle for solutions of elliptic boundary value problems in domains with singular
  points on the boundary*, Math. Nachr. 81 (1978), 25–82 (`p ≠ 2` in Layers 5 and 6).
- V. Maz'ya, J. Rossmann, *Elliptic Equations in Polyhedral Domains*, Mathematical Surveys and
  Monographs 162, American Mathematical Society, 2010 (Layers 8 and 9).
- R. C. McOwen, *The behavior of the Laplacian on weighted Sobolev spaces*, Comm. Pure Appl. Math.
  32 (1979), 783–795 (§7.3).
- H. K. Moffatt, *Viscous and resistive eddies near a sharp corner*, J. Fluid Mech. 18 (1964), 1–18
  (§10.2).
- L. Nirenberg, H. F. Walker, *The null spaces of elliptic partial differential operators in `ℝⁿ`*,
  J. Math. Anal. Appl. 42 (1973), 271–301 (Layer 7).
- G. Savaré, *Regularity results for elliptic equations in Lipschitz domains*, J. Funct. Anal. 152
  (1998), 176–201 (§9.2).
- G. Talenti, *Sopra una classe di equazioni ellittiche a coefficienti misurabili*, Ann. Mat. Pura
  Appl. (4) 69 (1965), 285–304 (Layer 2).
- M. L. Williams, *Stress singularities resulting from various boundary conditions in angular
  corners of plates in extension*, J. Appl. Mech. 19 (1952), 526–528 (§10.1).
