# Roadmap: the Einstein constraint equations

**Summary.** A solution of the Einstein equations induces on each spacelike hypersurface a
Riemannian metric `g` and a second fundamental form `k`, and the Gauss and Codazzi equations force
`(g, k)` to satisfy the constraint equations. Conversely, these are the only conditions on initial
data: every solution of the constraints is the data of a spacetime, by the Cauchy problem of general
relativity, which this roadmap does not treat. It studies the constraint equations themselves. Their
linearization and its formal adjoint, whose kernel consists of the Killing initial data (KIDs), come
first. The conformal method of Lichnerowicz and York then turns the constraints into an elliptic
system for a conformal factor `φ` and a vector field `W`: the Lichnerowicz equation, semilinear with
a negative and a critical power of `φ`, coupled to the vector Laplacian. The roadmap proves Isenberg's
classification of the constant mean curvature (CMC) solutions on closed manifolds, the theory on
asymptotically Euclidean (AE) manifolds with the criterion of Yamabe positivity for maximal data and
the mass of the solutions, near-CMC data, and far-from-CMC data with small transverse-traceless part.
For time-symmetric data it gives Schwarzschild and Brill–Lindquist data with the masses of all their
ends. It ends with gluing: Corvino's local deformation of scalar curvature and gluing to Schwarzschild
data, the Corvino–Schoen deformation of the full constraint map modulo KIDs, and the conformal method
with scalar and electromagnetic fields.

It builds on [LorentzianGeometry](../LorentzianGeometry/README.md), which derives the constraint
equations from the Gauss and Codazzi equations, on [PositiveMass](../PositiveMass/README.md), which
owns AE ends, the ADM mass, the weighted spaces and the Fredholm theory of scalar operators on AE
manifolds, on [Yamabe](../Yamabe/README.md), which owns the conformal Laplacian and its analysis on
closed manifolds, and on EllipticProblemsOnNonsmoothDomains, whose Kondratiev theory at conical ends
gives the vector Laplacian at infinity. Tau Ceti supplies the
conformal Laplacian with its covariance, the first eigenvalue and the sign of the Yamabe invariant,
Schauder's and Brouwer's fixed-point theorems and Killing fields.

Layer 1 sets up initial data sets, the constraint map, its linearization and adjoint, and KIDs.
Layer 2 is the conformal method: the conformal Killing operator, the vector Laplacian, York's
decomposition and the Lichnerowicz–York system. Layer 3 gives the tools for the Lichnerowicz
equation: an abstract monotone iteration, sub- and supersolutions on closed manifolds, uniqueness by
the ratio argument and the obstructions from the first eigenvalue. Layer 4 is Isenberg's
classification of CMC data on closed manifolds. Layer 5 treats AE data: the vector Laplacian on
weighted spaces, maximal data and the mass. Layers 6 and 7 are the non-CMC theory, near and far from
CMC. Layer 8 is time-symmetric data: Schwarzschild and Brill–Lindquist. Layers 9 and 10 are the
local deformation and gluing theorems of Corvino and of Corvino–Schoen. Layer 11 adds matter.

The main sources are Bartnik and Isenberg (2004), Choquet-Bruhat (2009), Lichnerowicz (1944),
Isenberg (1995), Choquet-Bruhat, Isenberg and York (2000), Isenberg and Moncrief (1996), Holst, Nagy
and Tsogtgerel (2009), Maxwell (2009), Bartnik (1986), Brill and Lindquist (1963), Christodoulou and
Ó Murchadha (1981), Corvino (2000), Corvino and Schoen (2006), Chruściel and Delay (2003) and
Choquet-Bruhat, Isenberg and Pollack (2007). They are cited by chapter or article.

## Conventions

- **Dimension and manifolds.** `M` is a smooth connected manifold of dimension `n ≥ 3`, `g` a smooth
  Riemannian metric, and "closed" means compact without boundary. `Δ = div grad` is Tau Ceti's
  `laplaceBeltrami`, which is nonpositive, and `Δ⁺ = −Δ`. `Hess N = ∇dN`, `Ric` and `Scal` are the
  Ricci and scalar curvature of `g`, and `R = Scal_g` in the Lichnerowicz equation. On vector
  fields and tensors `Δ = tr ∇²` is the rough Laplacian. `𝓛_X` is the Lie derivative, so
  `(𝓛_X g)_{ij} = ∇_iX_j + ∇_jX_i`. `e` is the Euclidean metric of `ℝⁿ`.
- **Conformal constants.** `a_n = 4(n − 1)/(n − 2)` (Tau Ceti's `conformalCoefficient`),
  `q = 4/(n − 2)`, `N₊ = (n + 2)/(n − 2)`, `N₋ = (3n − 2)/(n − 2)` (`expPlus`, `expMinus`) and
  `b_n = (n − 1)/n`. Note
  `N₊ + N₋ = 4n/(n − 2)` and `q + 1 = N₊`. `L_g = a_nΔ⁺ + Scal_g` is the conformal Laplacian (Tau
  Ceti's `conformalLaplacian`); for `g̃ = θ^q g` with `θ > 0`, `Scal_{g̃} = θ^{−N₊}L_gθ` and
  `L_{g̃}u = θ^{−N₊}L_g(θu)` (Yamabe §0.2).
- **First eigenvalue.** On a closed manifold `λ₁ = λ₁(L_g)` is the first eigenvalue of `L_g` (Tau
  Ceti's `firstEigenvalue`) and `ψ > 0` its eigenfunction (Yamabe §1.2). The sign of `λ₁` is the
  sign of the Yamabe invariant of the conformal class, and "Yamabe positive, zero, negative" refer
  to it on closed manifolds. On AE manifolds Yamabe positivity is defined in §5.4.
- **Initial data.** An initial data set is `(M, g, k)` with `k` a symmetric 2-tensor.
  `tr k = g^{ij}k_{ij}`,
  `|k|² = k_{ij}k^{ij}` and `(div k)_j = ∇^i k_{ij}`. The sign of `k` is that of LorentzianGeometry
  §4.1: `k(X, Y) = g(∇_X ν, Y)` for the future unit normal `ν`, so that the unit hyperboloid in
  Minkowski space has `k = g`.
- **The constraint map.** `Φ(g, k) = (Φ₀, Φ₁)` with `Φ₀ = Scal_g + (tr k)² − |k|²` and
  `Φ₁ = div k − d(tr k)`. The units are those in which the Einstein equations read `G = T`; the
  energy density and momentum density of the data are `μ = Φ₀/2` and `J = Φ₁`. Vacuum means
  `Φ(g, k) = 0`.
- **Conformal Killing operator.** For a vector field `W`,
  `(LW)_{ij} = ∇_iW_j + ∇_jW_i − (2/n)(div W)g_{ij}`,
  a symmetric trace-free tensor, and `Δ_L W = div(LW)` is the vector Laplacian. On a Euclidean
  space `L` is `flatConfKilling`, with the divergence `flatDiv`, and `Δ_L` is
  `flatVectorLaplacian`. A conformal Killing
  field (CKV) is a `W` with `LW = 0`. A TT tensor is a symmetric 2-tensor that is trace-free and
  divergence-free.
- **Lichnerowicz equation.** For functions `a, b ≥ 0`, `𝒩_{g,a,b}φ = L_gφ − aφ^{−N₋} + bφ^{N₊}`
  (`lichnerowicz` in `Suggested.lean`), acting on positive `φ`. In the conformal method
  `a = |σ + LW|²` and `b = b_nτ²`.
- **Symbols.** Principal symbols use `∂_j ↦ iξ_j`, so `Δ ↦ −|ξ|²`.
- **AE manifolds and weights.** AE ends, the ADM mass `m(g)` and the weighted Sobolev spaces
  `W^{k,p}_δ` are PositiveMass's (§§0.1–0.3, §1.1), with Bartnik's convention: `r^λ ∈ W^{k,p}_δ` near
  infinity if and only if `λ < δ`. `C⁰_δ` is PositiveMass §0.3's weighted class of continuous `u`
  with `r^{−δ}u` bounded. The mass of `(1 + c r^{2−n})^q e` is `2c` (PositiveMass §0.4).
- **Regularity.** Statements are for smooth data unless a section says otherwise; `p > n` is fixed
  where Sobolev classes appear, so that `W^{1,p} ⊂ C⁰` and `W^{2,p} ⊂ C¹`.

## Layer 1: initial data sets and Killing initial data

### 1.1 Initial data sets and the constraint map

Define initial data sets, the constraint map `Φ`, the densities `μ = Φ₀/2` and `J = Φ₁`, and the
**dominant energy condition** `μ ≥ |J|_g` as in the Conventions. Data are **time-symmetric** if
`k = 0`, **maximal** if `tr k = 0` and **CMC** if `tr k` is constant. Prove:

- **Induced data.** Let `F : M → (V, h)` be a spacelike hypersurface of a time-oriented Lorentzian
  manifold of dimension `n + 1`, with induced data `(g, k)` as in LorentzianGeometry §4.1, and let
  `G(h) = T` for a symmetric tensor `T`. Then `μ = T(ν, ν)` and `J = T(ν, ·)|_{TM}`. If `T`
  satisfies the dominant energy condition (`T(u, ·)` is past causal, as a covector raised by `h`,
  for every future causal `u`), the data satisfy `μ ≥ |J|_g`.
- **Cosmological constant.** If `G(h) + Λh = 0`, the induced data satisfy `Φ(g, k) = (2Λ, 0)`.

Route: the constraint equations of LorentzianGeometry §4.1 are `2G(ν, ν) = Φ₀` and
`G(ν, ·)|_{TM} = Φ₁`. For the energy condition, `T(ν, ν + ζ) ≥ 0` for every unit `ζ` tangent to `M`,
since `ν + ζ` is future null; take `ζ = −J^♯/|J|`. For `Λ`, `T = −Λh` and `h(ν, ν) = −1`.

*Needs:* LorentzianGeometry §4.1; SemiRiemannianFoundations §2.5 (the Einstein tensor).

**Checks.**

- `{t = 0}` in Minkowski space: `(ℝⁿ, e, 0)`, vacuum.
- The unit hyperboloid `{t² − |x|² = 1, t > 0}` in Minkowski space: `(ℍⁿ, g_hyp, g_hyp)`, with
  `Φ₀ = −n(n − 1) + n² − n = 0` and `Φ₁ = div g − d(n) = 0`.
- De Sitter space of radius `1` has `Ric = nh`, so `G + Λh = 0` with `Λ = n(n − 1)/2`; its slice
  `{t = 0}` is the totally geodesic round unit sphere, and `Φ₀ = Scal = n(n − 1) = 2Λ`.

### 1.2 The linearized constraint map and its adjoint

Let `DΦ_{(g,k)}(h, ℓ)` be the derivative of `Φ` at `(g, k)` in the direction of symmetric tensors
`(h, ℓ)`, and `DΦ*_{(g,k)}` its formal adjoint for the `L²` pairings of `g`, acting on pairs `(N, X)`
of a function and a vector field. Prove:

- **Linearized scalar curvature.** `DScal_g(h) = −Δ(tr h) + div div h − ⟨Ric, h⟩`, with formal
  adjoint `L*_g N = −(ΔN)g + Hess N − N Ric`.
- **The adjoint.** `DΦ*_{(g,k)}(N, X) = (A(N, X), B(N, X))`, where `A` pairs with `h` and `B` with
  `ℓ`, and
  `B(N, X) = 2N((tr k)g − k) − ½𝓛_X g + (div X)g`,
  `A(N, X) = L*_g N + 2N(k∘k − (tr k)k) + ½(𝓛_X k − (div X)k − div(k(X))g)`,
  with `(k∘k)_{ij} = k_{il}k^l{}_j` and `k(X)` the vector field `k(X, ·)^♯`. In particular
  `A(N, X) − L*_g N` is of order `0` in `N` and of order `1` in `X`, and vanishes at `k = 0`.
- **Divergence identity.** `div L*_g N = −½ N dScal_g`.
- **Overdetermined ellipticity.** The principal symbol of `N ↦ L*_g N`,
  `N ↦ (|ξ|² g − ξ ⊗ ξ)N`, is injective for `ξ ≠ 0`, and so is that of `X ↦ −½𝓛_X g + (div X)g`.

Route: `DScal_g` is proved here, by differentiating the coordinate formula of `Scal` through the
Christoffel symbols, with RiemannianGeometry §1.1's Ricci identity; integrate by parts twice. `B`
collects the `ℓ`-derivative of `Φ₀`, `2(tr k)(tr ℓ) − 2⟨k, ℓ⟩`, and of
`Φ₁`, `div ℓ − d(tr ℓ)`, whose adjoint is `X ↦ −½𝓛_X g + (div X)g`, since
`∫X^j∇^iℓ_{ij} = −½∫⟨𝓛_X g, ℓ⟩` and `−∫X(tr ℓ) = ∫(div X)tr ℓ`. For `A`, the `h`-derivative of
`Φ₀` is `DScal_g(h) − 2(tr k)⟨h, k⟩ + 2⟨h, k∘k⟩`, and that of `Φ₁` is
`−h^{ia}∇_ak_{ij} − (div h)^mk_{mj} + ½k_j{}^m∇_m tr h + ½k^{ac}∇_jh_{ac} + h_{ac}∇_jk^{ac}`, by
`DΓ(h)^m_{ab} = ½g^{mc}(∇_ah_{bc} + ∇_bh_{ac} − ∇_ch_{ab})`. Paired with `X` and integrated by
parts, these give `½∇_Xk`, plus `½𝓛_{k(X)}g − ½(∇_ak(e_i, X) + ∇_ik(e_a, X))`, which together are
`½𝓛_X k`, and `−½(div X)k − ½div(k(X))g`. The divergence identity is the
contracted Bianchi identity `div Ric = ½dScal` (from RiemannianGeometry §1.1's second Bianchi
identity, or `div G = 0` of SemiRiemannianFoundations §2.5) with the Bochner formula
`div Hess N = dΔN + Ric(∇N)`. For the symbols, the trace of `(|ξ|²g − ξ ⊗ ξ)N` is
`(n − 1)|ξ|²N`, and the symbol of the second operator at `X` is `i` times
`−½(ξ ⊗ X + X ⊗ ξ) + ⟨ξ, X⟩g`,
whose trace is `(n − 1)⟨ξ, X⟩`; once that vanishes, its value on `ξ` is `−½|ξ|²X`.

*Needs:* RiemannianGeometry §1.1 (curvature identities); SemiRiemannianFoundations §2.5.

**Checks.**

- At the flat data `(e, 0)`, PositiveMass §2.2 checks `DScal_e(h) = div div h + Δ⁺ tr h`; this is
  the first bullet with `Ric = 0`.
- On the round unit sphere, `N = x_i|_{Sⁿ}` has `Hess N = −Ng`, `ΔN = −nN`, `Ric = (n − 1)g`, and
  `L*N = nNg − Ng − (n − 1)Ng = 0`, while `Scal` is constant, as the divergence identity requires.

### 1.3 Killing initial data

A **static potential** of `g` is a function `N` with `L*_g N = 0`. A **KID** of vacuum data
`(g, k)` on an open set `U` is a pair `(N, X)` on `U` with

`2Nk + 𝓛_X g = 0` and `Hess N − N(Ric + (tr k)k − 2k∘k) + 𝓛_X k = 0`,

where `(k∘k)_{ij} = k_{il}k^l{}_j`. Prove (Moncrief's theorem, as presented in Bartnik–Isenberg 2004):

- **KIDs and the adjoint.** For vacuum data, `(N, X)` is a KID if and only if
  `DΦ*_{(g,k)}(N, 2X) = 0`. At `k = 0` the KIDs are the pairs of a static potential and a Killing
  field.
- **Killing fields.** A Killing field of a semi-Riemannian manifold `(V, h)` is a `Y` with
  `𝓛_Y h = 0`; it satisfies `∇²_{U,Z}Y = R(U, Y)Z` for `R(U, Y) = [∇_U, ∇_Y] − ∇_{[U,Y]}`. If `Y` is
  a Killing field of a vacuum spacetime `(V, h)` and `M` a spacelike hypersurface with data `(g, k)`,
  then `Y|_M = Nν + X` with `N = −h(Y, ν)` and `X` tangent to `M`,
  and `(N, X)` is a KID of `(g, k)`.
- **Finite type.** For any data `(g, k)` on a connected open set, an element `(N, X)` of the kernel
  of `DΦ*_{(g,k)}` is determined by the values of `(N, dN, X, ∇X − (∇X)ᵀ)` at one point, and a static
  potential by `(N, dN)`. So the kernel, and with it the KIDs of vacuum data, has dimension at most
  `(n + 1)(n + 2)/2`, the static potentials at most `n + 1`, and a static potential vanishing on a
  nonempty open subset vanishes.

Route: for the first bullet, the trace of `B(N, 2X) = 0` gives `div X = −N tr k`, and then
`B(N, 2X) = 0` is `2Nk + 𝓛_X g = 0`. Given that, with `K` the left side of the second KID equation,
§1.2's formula gives `A(N, 2X) = K − (tr K)g`: use `div(k(X)) = (div k)(X) + ⟨k, ∇X⟩`, the first KID
equation `⟨k, ∇X⟩ = −N|k|²`, `div X = −N tr k`, and both vacuum constraints, `div k = d tr k` and
`Scal + (tr k)² = |k|²`, the latter with `tr 𝓛_X k = X(tr k) + 2⟨k, ∇X⟩` for
`tr K = ΔN + X(tr k) − N|k|²`. Taking traces,
`A(N, 2X) = 0` if and only if `K = 0`. For Killing fields, the identity `∇²Y = R(·, Y)·` comes from
the cyclic sum of the Killing equation differentiated twice and the first Bianchi identity, and
decompose `∇Y` along `M` with the Gauss and Weingarten
formulas of SemiRiemannianFoundations §4.1: the tangential part of the Killing equation is the first
KID equation, and the derivative of `∇Y` along `M`, through `∇²Y = R(·, Y)·`, gives the second. For
finite type, `B(N, X) = 0` gives `div X` and then the symmetric part of `∇X` in terms
of `N`, and `A(N, X) = 0`, by §1.2's formula for `A`, gives `ΔN` and then `Hess N` in terms of
`N`, `X` and `∇X`; the identity
`∇_i∇_jX_l = ⟨R(e_i, X)e_j, e_l⟩ + ∇_iS_{jl} + ∇_jS_{il} − ∇_lS_{ij}`, with `S` the symmetric part
of `∇X` and `(e_i)` an orthonormal frame, which for Killing fields is the identity of the second
bullet, closes a linear system of ordinary
differential equations along curves. For static potentials, the trace of `L*N = 0` gives
`(n − 1)ΔN = −N Scal`, so `Hess N = N Ric − (N Scal/(n − 1))g`.

*Needs:* §1.1, §1.2; LorentzianGeometry §4.1; SemiRiemannianFoundations §2.5, §4.1; RiemannianGeometry
§1.1; Tau Ceti's Killing fields (`Geometry/Manifold/Riemannian/Killing/`).

**Checks.**

- `(e, 0)` on `ℝⁿ`: `N` affine and `X` a Euclidean Killing field, `(n + 1) + n(n + 1)/2` in all.
- The hyperboloid `(ℍⁿ, g, g)`: a translation `Y` of Minkowski space gives `N = −h(Y, P)` at the
  point `P`, with `Hess N = Ng`, and `X = Y − NP` with `∇X = −N·id`, so
  `2Ng + 𝓛_X g = 2Ng − 2Ng = 0`, and, with `Ric + (tr k)k − 2k∘k = −(n − 1)g + ng − 2g = −g`,
  `Ng + Ng − 2Ng = 0`. Lorentz transformations give `N = 0` and the Killing fields of `ℍⁿ`: the
  bound is attained.
- The factor `2`: for the translation above, `B(N, cX) = (n − 1)N(2 − c)g`, which vanishes only
  for `c = 2`.

### Dependencies

LorentzianGeometry §4.1; SemiRiemannianFoundations §2.5, §4.1; RiemannianGeometry §1.1;
Tau Ceti's Killing fields.

## Layer 2: the conformal method

### 2.1 The conformal Killing operator and the vector Laplacian

Define `L` and `Δ_L` as in the Conventions. Prove:

- **Adjoint and Weitzenböck formula.** For a symmetric trace-free `A`, `∫⟨LW, A⟩ = −2∫⟨W, div A⟩`
  when one of them has compact support, and `Δ_L W = ΔW + (1 − 2/n)∇div W + Ric(W)`. On a closed
  manifold `∫⟨W, Δ_L W⟩ = −½∫|LW|²`, so `Δ_L W = 0` if and only if `W` is a CKV.
- **Conformal covariance.** For `g̃ = θ^q g`, `L_{g̃}W = θ^q L_g W` (as covariant tensors), so `g`
  and `g̃` have the same CKVs; and for symmetric trace-free `A`,
  `div_{g̃}(θ^{−2}A) = θ^{−2n/(n−2)} div_g A`, so `θ^{−2}σ` is TT for `g̃` if `σ` is TT for `g`.
- **Ellipticity.** `Δ_L` is strongly elliptic: its principal symbol is
  `−|ξ|²(I + (1 − 2/n)ξ̂ ⊗ ξ̂)` with `ξ̂ = ξ/|ξ|`.
- **Euclidean CKVs.** A smooth vector field `X` on `ℝⁿ`, `n ≥ 3`, is a CKV if and only if
  `X(x) = a + Ax + cx + 2⟨b, x⟩x − |x|²b` with `a, b ∈ ℝⁿ`, `A` skew and `c ∈ ℝ`
  (`flatConfKilling_eq_zero_iff`). They form a space of dimension `(n + 1)(n + 2)/2`, and none of
  them other than `0` tends to `0` at infinity (`flatConfKilling_eq_zero_of_tendsto_zero`).

Route: `div(∇W)ᵀ = ∇div W + Ric(W)` by commuting derivatives; `⟨∇W, LW⟩ = ½|LW|²` since `LW` is
symmetric and trace-free. For covariance, `div_{g̃}W = div_g W + (n/2)W(log θ^q)` and
`𝓛_W(θ^q g) = θ^q𝓛_W g + W(θ^q)g`. For the Euclidean case, `LX = 0` says that the symmetric part of
`DX` is `fI` with `f = div X/n`; differentiating twice and using `n ≥ 3` gives `Hess f = 0`, so `f`
is affine and `X` a polynomial of degree at most `2`, then identify the coefficients.

*Needs:* RiemannianGeometry §1.1; Tau Ceti's Killing fields and `TauCeti.Manifold.divergence`.

**Checks.**

- For `X = 2⟨b, x⟩x − |x|²b`, `∂_jX_i = 2b_jx_i + 2⟨b, x⟩δ_{ij} − 2x_jb_i`, whose symmetric part
  `2⟨b, x⟩δ_{ij}` is pure trace, so `LX = 0`.
- `n + n(n − 1)/2 + 1 + n = (n + 1)(n + 2)/2`, the KID bound of §1.3; for `n = 3`, `10`, the
  dimension of the conformal group of `S³` (`so(4, 1)`).
- In dimension `2` the statement fails: every holomorphic `X` is a CKV.

### 2.2 York's decomposition on closed manifolds

Let `M` be closed. Prove (York's decomposition; Choquet-Bruhat 2009, Chapter VII):

- **Fredholm theory.** `Δ_L : W^{k+2,p} → W^{k,p}`, `1 < p < ∞`, has kernel the CKVs and range the
  `L²`-orthogonal complement of the CKVs, with
  `‖W‖_{W^{k+2,p}} ≤ C‖Δ_L W‖_{W^{k,p}}` for `W` orthogonal to the CKVs. If `g` has no CKV,
  `Δ_L` is an isomorphism.
- **Decomposition.** Every symmetric trace-free `A ∈ W^{k+1,p}` is uniquely `A = σ + LW` with `σ`
  TT and `LW` in the range of `L`; `σ ⊥ LW` in `L²`, and `W` is unique up to a CKV.

Route: PseudodifferentialOperators §6.2 for the strongly elliptic, formally self-adjoint `Δ_L`
(§2.1); the kernel by §2.1's integration by parts. Solve `Δ_L W = div A`: the right side is
orthogonal to every CKV `Y`, since `∫⟨div A, Y⟩ = −½∫⟨A, LY⟩ = 0`. Then `σ = A − LW` is
divergence-free.

*Needs:* §2.1; PseudodifferentialOperators §6.1, §6.2, §5.2.

**Checks.**

- The flat torus: the CKVs are the parallel fields (Fourier series), and every constant symmetric
  trace-free matrix is TT.
- The round sphere `Sⁿ`: the CKVs form `so(n + 1, 1)`, of the maximal dimension of §2.1, so
  `Δ_L` has a kernel of dimension `(n + 1)(n + 2)/2` and `W` is determined only modulo it.

### 2.3 The Lichnerowicz–York system

A **seed** on `M` is `(g, σ, τ)` with `σ` TT for `g` and `τ` a function. Prove (Lichnerowicz 1944;
York, in Choquet-Bruhat 2009, Chapter VII):

- **The system.** For `φ > 0` and a vector field `W`, `g̃ = φ^q g` and
  `k̃ = φ^{−2}(σ + LW) + (τ/n)g̃` form vacuum data with `tr_{g̃}k̃ = τ` if and only if

  `a_nΔ⁺φ + Rφ − |σ + LW|²φ^{−N₋} + b_nτ²φ^{N₊} = 0` and `Δ_L W = b_n φ^{2n/(n−2)} dτ`.

- **Every data set arises.** On a closed manifold every vacuum data set `(g̃, k̃)` with
  `τ = tr k̃` arises from the seed `(g̃, σ, τ)` with `φ = 1`, where
  `k̃ − (τ/n)g̃ = σ + LW` is §2.2's decomposition.
- **Covariance of the Lichnerowicz equation.** For `θ > 0`, `φ` solves `𝒩_{g,a,b}φ = 0` if and only
  if `θ^{−1}φ` solves `𝒩_{θ^q g, θ^{−4n/(n−2)}a, b} = 0`. With `a = |σ|²_g` this is the passage from
  the seed `(g, σ, τ)` to `(θ^q g, θ^{−2}σ, τ)` in the CMC case, where `LW = 0`.

Route: `Scal_{g̃} = φ^{−N₊}L_gφ`; `|φ^{−2}(σ + LW)|²_{g̃} = φ^{−4n/(n−2)}|σ + LW|²_g`; multiply the
Hamiltonian constraint by `φ^{N₊}` and use `N₊ − 4n/(n−2) = −N₋`. The momentum constraint is
`φ^{−2n/(n−2)}div(σ + LW) − b_n dτ = 0` by §2.1. For covariance, use
`L_{θ^q g}(θ^{−1}φ) = θ^{−N₊}L_gφ` and `−4n/(n−2) + N₋ = −N₊`.

*Needs:* §2.1, §2.2; Yamabe §0.2 (Tau Ceti's `conformalLaplacian_rescale`).

**Checks.**

- The exponents for `n = 3`: `a_3 = 8`, `N₊ = 5`, `N₋ = 7`, `2n/(n − 2) = 6`, `b_3 = 2/3`, the
  familiar `8Δ⁺φ + Rφ − |σ + LW|²φ^{−7} + (2/3)τ²φ⁵ = 0`.
- The hyperboloid: `g = g_hyp`, `σ = 0`, `τ = n`, `φ = 1`: `R + b_nτ² = −n(n − 1) + (n − 1)n = 0`.
- Covariance is special to `LW = 0`: for `θ` nonconstant,
  `(θ^{−1}φ)^{−2}L_{θ^q g}W = θ^{2+q}φ^{−2}L_gW`,
  which is not `φ^{−2}L_gW`; the non-CMC system is not conformally covariant in this form.

### Dependencies

RiemannianGeometry §1.1; PseudodifferentialOperators §5.2, §6.1, §6.2; Yamabe §0.2; Tau Ceti's
Killing fields, divergence and conformal Laplacian.

## Layer 3: semilinear elliptic tools

### 3.1 Monotone iteration in ordered metric spaces

This section is owned here and is meant to be cited by parabolic roadmaps. Let `X` be a metric
space with a partial order whose graph is closed (Mathlib's `OrderClosedTopology`), `a ≤ b` in `X`,
and `T : X → X` continuous and monotone on `[a, b]`, with `a ≤ T a`, `T b ≤ b`, and
`T([a, b])` relatively compact. Prove (`monotone_iteration`):

- **Monotone iteration.** `T` maps `[a, b]` into itself; the iterates `Tᵏa` increase to the least
  fixed point of `T` in `[a, b]` and `Tᵏb` decrease to the greatest.

Route: `a ≤ Ta ≤ Tx ≤ Tb ≤ b` for `x ∈ [a, b]`. The sequence `x_k = Tᵏa` is increasing and lies in a
compact set. A cluster point `x` satisfies `x ≥ x_k` for all `k`, because the order is closed; two
cluster points are then `≥` each other, so equal, and the sequence converges to `x`, a fixed point
by continuity. Any fixed point `z ∈ [a, b]` has `z = Tᵏz ≥ Tᵏa`, so `z ≥ x`. No normality of the
order is needed.

*Needs:* Mathlib's `OrderClosedTopology`, `IsCompact.tendsto_subseq`.

**Checks.**

- `X = ℝ`, `T x = √x` on `[1/4, 4]`: the iterates from `1/4` and from `4` both tend to `1`, the
  only fixed point in the interval.
- Compactness cannot be dropped: on `X = ℚ`, `T x = x + (2 − x²)/4` is monotone on `[1, 2]`, with
  `T 1 = 5/4` and `T 2 = 3/2`, and has no fixed point, since `x² = 2` has no rational root.

### 3.2 Sub- and supersolutions on closed manifolds

Let `M` be closed and `F : M × ℝ → ℝ`. A **subsolution** of `Δ⁺φ = F(x, φ)` is `φ₋` with
`Δ⁺φ₋ ≤ F(x, φ₋)`, a **supersolution** `φ₊` with `Δ⁺φ₊ ≥ F(x, φ₊)`. Prove:

- **Smooth case.** If `F` is smooth and `φ₋ ≤ φ₊` are smooth sub- and supersolutions, there is a
  smooth solution `φ` with `φ₋ ≤ φ ≤ φ₊`, and there are a least and a greatest such solution
  (`exists_solution_between`).
- **Continuous coefficients.** If `F` is continuous, and `C¹` in `φ` with `∂_φF` continuous, the
  same holds with `φ₋, φ₊ ∈ W^{2,p}` and a solution in `W^{2,p}` for every `p < ∞`.

Route: let `K > 0` with `K ≥ max(−∂_φF)` on `{(x, s) : φ₋(x) ≤ s ≤ φ₊(x)}` and
`T(u) = (Δ⁺ + K)^{−1}(F(·, u) + Ku)`. Then `s ↦ F(x, s) + Ks` is nondecreasing on the band, and
`(Δ⁺ + K)^{−1}` preserves positivity, by the `u⁻` argument of RiemannianGeometry R5c's Dirichlet
problem with `μ₁(Δ⁺ + K) = K > 0`, so `T` is monotone on `[φ₋, φ₊]` in
`C⁰(M)` with the pointwise order, which is closed. `T` is compact by the `W^{2,p}` estimates and
Rellich's theorem, and `φ₋ ≤ Tφ₋`, `Tφ₊ ≤ φ₊` by the comparison principle. Apply §3.1; bootstrap.

*Needs:* §3.1; RiemannianGeometry R5c (the realization of `Δ⁺ + K` on closed manifolds and its
principal eigenfunction); Yamabe §1.3 (local estimates and the strong maximum principle);
PseudodifferentialOperators §5.2.

**Checks.**

- `F(x, s) = s − s³` on any closed `M`: `φ₋ = 1/2` and `φ₊ = 2` are sub- and supersolutions, and
  the solution between them is `1`.
- `F(x, s) = f(x)` with `∫f ≠ 0` has no solution, and indeed no ordered sub- and supersolutions:
  integrating `Δ⁺φ₋ ≤ f ≤ Δ⁺φ₊` gives `0 ≤ ∫f ≤ 0`.

### 3.3 Uniqueness: the ratio argument

Let `M` be closed and connected and `a, b ≥ 0` continuous. Prove:

- **Uniqueness.** If `a` and `b` are not both identically zero, `𝒩_{g,a,b}φ = 0` has at most one
  positive solution (`lichnerowicz_eq_of_ne_zero`).
- **The exceptional case.** If `a = b = 0`, any two positive solutions are proportional
  (`lichnerowicz_proportional`).

Route: let `φ₁, φ₂ > 0` be solutions and `θ = φ₂/φ₁`. By §2.3's covariance, `1` and `θ` solve the
equation for `g₁ = φ₁^q g`, `a₁ = φ₁^{−4n/(n−2)}a`, `b`, so `Scal_{g₁} = a₁ − b` and

`a_nΔ⁺_{g₁}θ = a₁(θ^{−N₋} − θ) + b(θ − θ^{N₊})`.

If `max θ > 1`, `Δ⁺_{g₁}θ ≤ 0` on `{θ > 1}`, so by the strong maximum principle `θ` is constant on
the component of `{θ > 1}` where it attains its maximum; that component is open and closed, so `θ`
is a constant `> 1`, and then the right side vanishes only if `a = b = 0`. Exchange `φ₁` and `φ₂`.
If `a = b = 0`, `θ` is `g₁`-harmonic, hence constant.

*Needs:* §2.3; Yamabe §1.3 (strong maximum principle).

**Checks.**

- A closed hyperbolic manifold, `Scal = −n(n − 1)`, with `a = 0` and `b = b_nn² = n(n − 1)`: `φ = 1`
  is the only positive solution.
- `a = 1`, `b = 0` on the round unit sphere: the only positive solution is the constant
  `φ = (n(n − 1))^{−1/(1+N₋)}`.
- `a = b = 0` on a flat torus: every positive constant solves `a_nΔ⁺φ = 0`.

### 3.4 The first eigenvalue and the obstructions

Let `M` be closed and connected, `ψ > 0` the first eigenfunction of `L_g`, `L_gψ = λ₁ψ`. Prove:

- **Normalization.** `g₁ = ψ^q g` has `Scal_{g₁} = λ₁ψ^{1−N₊}`, of the sign of `λ₁` everywhere; and
  `λ₁(L_{θ^q g})` has the sign of `λ₁(L_g)` for every `θ > 0` (Tau Ceti's
  `sign_sInf_weakYamabeQuotient_eq`). For `λ₁ > 0` the first statement is PositiveMass §3.0, cited
  here; the other signs are the same computation.
- **Obstructions.** If `φ > 0` solves `𝒩_{g,a,b}φ = 0` with `a, b ≥ 0`, then
  `λ₁∫ψφ = ∫ψ(aφ^{−N₋} − bφ^{N₊})`. So `λ₁ > 0` forces `a ≢ 0`, `λ₁ < 0` forces `b ≢ 0`, and
  `λ₁ = 0` forces `a ≡ 0 ≡ b` or `a ≢ 0 ≢ b`.

Route: the scalar law of the Conventions with `L_gψ = λ₁ψ`. For the obstructions, `L_g` is formally
self-adjoint, so `∫ψL_gφ = λ₁∫ψφ`.

*Needs:* Yamabe §1.2, §0.2; RiemannianGeometry R5c; PositiveMass §3.0; Tau Ceti's `firstEigenvalue` and
`sign_sInf_weakYamabeQuotient_eq`.

**Checks.**

- The flat torus: `λ₁ = 0`, `ψ = 1`, `g₁ = g`.
- The round unit sphere: `λ₁ = n(n − 1)`, `ψ = 1`, and the obstruction says that maximal data
  (`b = 0`) need `σ ≢ 0`, as the Hamiltonian constraint `Scal = |k|²` for maximal vacuum data
  already shows.

### Dependencies

RiemannianGeometry R5c; Yamabe §0.2, §1.2, §1.3; PositiveMass §3.0;
PseudodifferentialOperators §5.2; Mathlib's `OrderClosedTopology` and `IsCompact.tendsto_subseq`;
Tau Ceti's first eigenvalue and the sign of the Yamabe invariant.

## Layer 4: constant mean curvature on closed manifolds

### 4.1 The decoupled system

Let `M` be closed and `(g, σ, τ)` a seed with `τ` constant. Prove:

- **Decoupling.** The momentum equation `Δ_L W = 0` forces `LW = 0`, so the system of §2.3 reduces to
  the Lichnerowicz equation `𝒩_{g,a,b}φ = 0` with `a = |σ|²` and `b = b_nτ²` constant, and the data
  are `(φ^q g, φ^{−2}σ + (τ/n)φ^q g)`.

Route: §2.1's integral identity.

*Needs:* §2.1, §2.3.

**Checks.**

- The data are CMC with `tr k̃ = τ`, and `k̃ − (τ/n)g̃ = φ^{−2}σ` is TT for `g̃` by §2.1.

### 4.2 Isenberg's classification

Let `M` be closed and connected, `a ≥ 0` continuous (smooth in `Suggested.lean`) and `β ≥ 0` a
constant. Prove (Isenberg 1995; `cmc_lichnerowicz_iff`):

- **Classification.** `𝒩_{g,a,β}φ = 0` has a positive solution if and only if one of the following
  holds: `λ₁ > 0` and `a ≢ 0`; `λ₁ = 0` and either `a ≢ 0` and `β > 0`, or `a ≡ 0` and `β = 0`;
  `λ₁ < 0` and `β > 0`.
- **Uniqueness.** The solution is unique, except when `λ₁ = 0`, `a ≡ 0` and `β = 0`, where the
  solutions are the positive multiples of `ψ`.

Route: necessity is §3.4. For sufficiency, pass by §2.3's covariance to `g₁ = ψ^q g`, whose scalar
curvature `R₁` has the sign of `λ₁` (§3.4); `a` becomes `a₁ = ψ^{−4n/(n−2)}a`, still `≥ 0` and
`≢ 0` exactly when `a` is, and `β` is unchanged. Then apply §3.2 with:

- `λ₁ < 0`, `β > 0`: constants `c₋ ≤ c₊` with `c₋^{N₊−1} ≤ min(−R₁)/β` and `c₊` large.
- `λ₁ ≥ 0`, `a ≢ 0`, and `β > 0` if `λ₁ = 0`: the operator `a_nΔ⁺ + R₁ + β` is positive; let
  `(a_nΔ⁺ + R₁ + β)v = a₁`, so `v > 0`, take `φ₋ = εv` with `ε ≤ 1` and `εv ≤ 1`, and a large
  constant `φ₊`. Indeed
  `𝒩(εv) = a₁(ε − (εv)^{−N₋}) + εβv((εv)^{N₊−1} − 1) ≤ 0`.
- `λ₁ = 0`, `a ≡ 0`, `β = 0`: `φ = 1` for `g₁`, that is `φ = ψ` for `g`.

Uniqueness is §3.3.

*Needs:* §2.3, §3.2, §3.3, §3.4.

**Checks.**

- **Kasner.** The flat torus `Tⁿ`, `σ` a nonzero constant symmetric trace-free matrix and `τ ≠ 0`:
  `λ₁ = 0`, and the unique solution is the constant with `φ^{4n/(n−2)} = |σ|²/(b_nτ²)`. Then
  `|k̃ − (τ/n)g̃|²_{g̃} = φ^{−4n/(n−2)}|σ|² = b_nτ²`, and the Hamiltonian constraint
  `0 + τ² − τ²/n − b_nτ² = 0` holds.
- **Hyperbolic.** A closed hyperbolic manifold with `σ = 0` and `τ = n`: `φ = 1`, the data `(g, g)`
  of a quotient of the hyperboloid, and by uniqueness nothing else.
- **The sphere.** The round sphere with `σ = 0`: `λ₁ > 0` and `a ≡ 0`, so there is no CMC vacuum
  data set conformal to it with `k̃` pure trace: such data have `Scal_{g̃} = −b_nτ² ≤ 0`, while
  `λ₁(L_{g̃}) ≤ ⨍Scal_{g̃}` (Yamabe §1.2) would then be `≤ 0`.

### 4.3 CMC vacuum data on closed manifolds

Prove (Isenberg 1995; Choquet-Bruhat 2009, Chapter VII):

- **Parametrization.** On a closed connected `M`, the CMC vacuum data sets with `tr k̃ = τ` are
  exactly the data produced by §4.1 from the seeds `(g, σ, τ)` of §4.2's existence cases. Two seeds
  give the same data set if and only if they differ by §2.3's covariance `(θ^q g, θ^{−2}σ, τ)`.
- **Maximal data.** A conformal class with `λ₁ < 0` carries no maximal vacuum data set; with
  `λ₁ = 0` only time-symmetric ones (`σ = 0`), whose metric is scalar-flat; with `λ₁ > 0` exactly
  those with `σ ≢ 0`.

Route: §2.3 (every data set arises) and §4.2; for the second bullet read off §4.2 with `β = 0`.

*Needs:* §2.3, §4.1, §4.2.

**Checks.**

- The flat torus with `σ = 0`, `τ = 0`: the solutions are the constants, all giving flat
  time-symmetric data, which differ by scaling, as the exceptional case of §4.2 allows.

### Dependencies

Layers 2 and 3, with Tau Ceti's first eigenvalue.

## Layer 5: asymptotically Euclidean data

### 5.1 AE data and the conformal method

An **AE seed** is `(g, σ, τ)` with `(M, g)` AE of order `ϑ > 0` in the sense of PositiveMass §0.1,
with `g − e ∈ W^{2,p}_{−ϑ}` and `∂^j(g − e) = O(r^{−ϑ−j})` for `j ≤ 3` on each end,
`σ ∈ W^{1,p}_{−1−ϑ}` TT and `τ ∈ W^{1,p}_{−1−ϑ}`, with `p > n`.
Fix `δ` with `2 − n < δ < 0` and `δ ≥ −ϑ`, so that `Scal_g ∈ L^p_{−2−ϑ} ⊂ L^p_{δ−2}`. Prove:

- **Function spaces.** `W^{2,p}_δ ⊂ C⁰_δ` and `W^{1,p}_{δ−1} ⊂ C⁰_{δ−1}`, the embedding
  `W^{2,p}_δ ⊂ C⁰_{δ′}` is compact for `δ < δ′`, products
  `W^{1,p}_{δ₁} · W^{1,p}_{δ₂} ⊂ W^{1,p}_{δ₁+δ₂}`, and `u ↦ (1 + u)^s` maps
  `{u ∈ W^{2,p}_δ : 1 + u > 0}` smoothly into `1 + W^{2,p}_δ` for every real `s`.
- **AE solutions.** If `φ − 1 ∈ W^{2,p}_δ`, `φ > 0`, and `W ∈ W^{2,p}_δ` solve §2.3's system, the
  data `(φ^q g, φ^{−2}(σ + LW) + (τ/n)φ^q g)` are AE vacuum data in the weighted Sobolev sense,
  with `φ^q g − e ∈ W^{2,p}_δ` on each end.

Route: weighted Hölder and Sobolev inequalities on dyadic annuli, from PositiveMass §1.1; for
compactness, Arzelà–Ascoli on compact sets and the factor `r^{δ−δ′} → 0` at infinity.

*Needs:* PositiveMass §0.1, §0.3, §1.1; §2.3.

**Checks.**

- `n = 3`, `δ = −1/2`: `1/r ∈ W^{2,p}_{−1/2}` near infinity, since `−1 < −1/2`, and the constant
  `1` is not.

### 5.2 The flat vector Laplacian at infinity

Let `Δ_L` be the flat vector Laplacian on `ℝⁿ`, `Δ_L X = ΔX + (1 − 2/n)∇div X`
(`flatVectorLaplacian`). Prove:

- **Homogeneous solutions.** A smooth `X` on `ℝⁿ ∖ {0}`, homogeneous of degree `λ ∈ ℂ` (complex
  valued for nonreal `λ`), with
  `Δ_L X = 0` and `2 − n < Re λ < 0`, is zero (`flatVectorLaplacian_homogeneous_eq_zero`). More
  precisely, nonzero homogeneous solutions exist exactly for `λ ∈ ℤ_{≥0} ∪ ℤ_{≤2−n}`; in particular
  every such degree is real.
- **Weighted isomorphism.** For `1 < p < ∞` and `2 − n < δ < 0`,
  `Δ_L : W^{2,p}_δ(ℝⁿ) → L^p_{δ−2}(ℝⁿ)` is an isomorphism; it is Fredholm exactly when
  `δ ∉ ℤ_{≥0} ∪ ℤ_{≤2−n}`.

Route: for the first bullet, `div X` is harmonic, since `div Δ_L X = (2 − 2/n)Δ div X`, and
homogeneous of degree `λ − 1`. Harmonic functions on `ℝⁿ ∖ {0}` homogeneous of degree `μ` vanish
unless `μ ∈ ℤ_{≥0} ∪ ℤ_{≤2−n}`, by the spherical harmonics of RiemannianGeometry R8.1–R8.2: a harmonic
`r^μY` needs `−Δ_{S^{n−1}}Y = μ(μ + n − 2)Y`, and the spherical eigenvalues `l(l + n − 2)` are real,
so `μ = l` or `μ = 2 − n − l` even for complex `μ`. If `div X = 0`,
the components of `X` are harmonic of degree `λ ∉ ℤ_{≥0} ∪ ℤ_{≤2−n}`, so `X = 0`. Otherwise
`λ − 1 = 2 − n` (possible only for `n ≥ 4`), so `λ = 3 − n` and `div X = c r^{2−n}`, `c ≠ 0`. Then
`ΔX = −(1 − 2/n)c∇r^{2−n}`, and the solutions of
degree `3 − n` are `X = c′ x r^{2−n}` plus harmonic fields of degree `3 − n`, which are zero for
`n ≥ 4`. Since `Δ(x r^{2−n}) = 2(2 − n)x r^{−n}` and `∇div(x r^{2−n}) = 2(2 − n)x r^{−n}`,
`Δ_L(x r^{2−n}) ≠ 0`, a contradiction. For existence, `∇h` for `h` harmonic and homogeneous, and
the fundamental solution of `Δ_L`, homogeneous of degree `2 − n`. For the second bullet,
EllipticProblemsOnNonsmoothDomains §7.2 with `Ω = ℝⁿ`, no vertices and `G = S^{n−1}` (its §5.3
covers constant-coefficient systems), whose pencil eigenvalues are the degrees above (all real), and
whose
line `Re λ = δ` is Bartnik's weight by its §7.1. A kernel element is a tempered solution, hence a
polynomial by the Fourier transform, hence zero for `δ < 0`. The index is constant on
`(2 − n, 0)`, and duality between the weights `δ` and `2 − n − δ` makes it odd under
`δ ↦ 2 − n − δ`, so it is `0`.

*Needs:* §2.1; RiemannianGeometry R8.1, R8.2 (spherical harmonics); EllipticProblemsOnNonsmoothDomains
§5.3, §7.1, §7.2; PositiveMass §1.1.

**Checks.**

- `X = ∇r^{2−n} = (2 − n)x r^{−n}`, degree `1 − n`: `div X = 0`, `ΔX = ∇Δr^{2−n} = 0`.
- A constant field, degree `0`, and `X = x`, degree `1`, are solutions; `x` is a CKV.

### 5.3 The vector Laplacian on AE manifolds

Let `(M, g)` be AE of order `ϑ > 0` with `g − e ∈ W^{2,p}_{−ϑ}`, `p > n`, and
`∂^j(g − e) = O(r^{−ϑ−j})` for `j ≤ 3` on each end. Prove (Christodoulou–Ó
Murchadha 1981; Bartnik 1986 for the weighted framework):

- **No decaying CKVs.** A CKV in `W^{2,p}_δ` with `δ < 0` is zero.
- **Isomorphism.** For `2 − n < δ < 0`, `Δ_L : W^{2,p}_δ → L^p_{δ−2}` is an isomorphism.
- **York's decomposition.** Every symmetric trace-free `A ∈ W^{1,p}_{δ−1}` is uniquely
  `σ + LW` with `σ ∈ W^{1,p}_{δ−1}` TT and `W ∈ W^{2,p}_δ`.

Route: on each end, `Δ_L^g − Δ_L^e`, the difference of the vector Laplacians of `g` and `e`, has
coefficients of size `r^{−ϑ}` on second derivatives, so
`Δ_L^g` is Fredholm by §5.2 and parametrices on the compact part (PseudodifferentialOperators
§6.1), with index `0` by the duality argument of §5.2. A kernel element `X` satisfies
`Δ_L^e X ∈ L^p_{δ−2−ϑ}` near infinity, so by EllipticProblemsOnNonsmoothDomains §7.2's asymptotics
and the absence of degrees in `(2 − n, 0)`, `X ∈ W^{2,p}_{δ′}` for every `δ′ > 2 − n`; with
`δ′ < (2 − n)/2` the boundary terms of §2.1's integral identity vanish and `LX = 0`. For the first
bullet, the same asymptotics expand `X` at infinity in flat homogeneous solutions, each of which is
a decaying flat CKV and so zero by §2.1; `X` then decays faster than every power. The prolongation
of `LX = 0` (the conformal Killing equation is of finite type: `X` is determined by `X`, `∇X` and
`∇div X` at one point) along rays, in the variables `V = (X, r∇X, r²∇div X)` and `t = log r`, is
`dV/dt = (B + O(r^{−ϑ}))V` with `B` constant, since `r²Rm` and `r³∇Rm` are `O(r^{−ϑ})` by the
decay of `∂^j(g − e)`, and `r²∇²X` decays faster than every power by interior estimates on the
annuli `{R ≤ r ≤ 2R}` rescaled to unit size; so
`|V(r)| ≥ c r^{−‖B‖}|V(r₀)|`, and decay faster than every power forces `V(r₀) = 0`, hence `X = 0`
near infinity and everywhere by finite type.

*Needs:* §2.1, §5.1, §5.2; EllipticProblemsOnNonsmoothDomains §7.2; PseudodifferentialOperators
§6.1; PositiveMass §1.1.

**Checks.**

- The flat case is §5.2, where the CKVs are the polynomials of §2.1, none of them decaying.
- The weight matters: the translations of `ℝⁿ` are CKVs in `W^{2,p}_δ` for every `δ > 0`.

### 5.4 Maximal data and Yamabe positivity

The **Yamabe invariant** of an AE metric is `Y_g = inf Q_g(u)` over nonzero `u ∈ C_c^∞(M)`, with
`Q_g(u) = ∫(a_n|du|² + Scal_g u²)/‖u‖²_{L^{2n/(n−2)}}`, and `g` is **Yamabe positive** if `Y_g > 0`.
Let `(g, σ, 0)` be an AE seed with `Scal_g ∈ L^p_{−2−ϑ}`. Prove (Bartnik–Isenberg 2004, the AE
case; Choquet-Bruhat 2009, Chapter VII):

- **Criterion.** The Lichnerowicz equation `a_nΔ⁺φ + Rφ − |σ|²φ^{−N₋} = 0` has a solution with
  `φ > 0` and `φ − 1 ∈ W^{2,p}_δ` if and only if `g` is Yamabe positive. The solution is unique.
- **Scalar-flat factor.** If `g` is Yamabe positive, there is a unique `u > 0` with
  `u − 1 ∈ W^{2,p}_δ` and `L_g u = 0`, so `u^q g` is AE and scalar-flat.

Route: if `Y_g > 0`, `L_g : W^{2,p}_δ → L^p_{δ−2}` is injective, hence an isomorphism by PositiveMass
§1.4; solve `L_g(u − 1) = −Scal_g`; `u > 0` by testing the equation with `u⁻ = max(−u, 0)` and
`Y_g > 0`, then the strong maximum principle. In `u^q g`, scalar-flat, solve
`a_nΔ⁺φ = ãφ^{−N₋}` with `ã ≥ 0` by Schauder's theorem (Tau Ceti's
`schauderFixedPoint_closedConvex`) applied to `φ ↦ 1 + (a_nΔ⁺)^{−1}(ãφ^{−N₋})` on
`{1 ≤ φ ≤ 1 + (a_nΔ⁺)^{−1}ã}` in a weighted `C⁰` space, with compactness from §5.1's compact embedding
of `W^{2,p}_δ` into `C⁰_{δ′}`, `δ < δ′ < 0`. Uniqueness: the difference of two solutions has
`a_nΔ⁺(φ₁ − φ₂) = ã(φ₁^{−N₋} − φ₂^{−N₋})`, of the sign opposite to `φ₁ − φ₂`, and tends to `0` at
infinity. Conversely, a solution gives `φ^q g` with `Scal ≥ 0`, which is Yamabe positive by the
Sobolev inequality on AE manifolds (proved here from Mathlib's Gagliardo–Nirenberg–Sobolev
inequality on the end, PositiveMass §1.1's weighted Poincaré inequality and a cutoff), and `Y_g` is
invariant under conformal factors tending to `1`
at infinity, since `Q_{θ^q g}(u) = Q_g(θu)` (Yamabe §0.2).

*Needs:* §2.3, §5.1; PositiveMass §1.1, §1.4; Yamabe §0.2; Mathlib's Gagliardo–Nirenberg–Sobolev
inequality; Tau Ceti's `schauderFixedPoint_closedConvex`.

**Checks.**

- `g = e`: `Y_e` is the sharp Sobolev constant times `a_n`, positive, and with `σ = 0` the solution is
  `φ = 1`.
- A scalar-flat AE metric is Yamabe positive, and with `σ = 0` the solution is `φ = 1`. With
  `σ ≢ 0`, `a_nΔ⁺φ = |σ|²φ^{−N₋} ≥ 0` and `φ → 1` at infinity give `φ > 1` everywhere, by the strong
  maximum principle.

### 5.5 Near-maximal data

Let `(g, σ, 0)` be an AE seed with `g` Yamabe positive, and `φ₀` §5.4's solution. Prove
(Bartnik–Isenberg 2004; Choquet-Bruhat, Isenberg and York 2000;
Choquet-Bruhat 2009, Chapter VII):

- **Implicit function theorem.** There is `ε > 0` such that for `τ ∈ W^{1,p}_{δ−1}` with
  `‖τ‖_{W^{1,p}_{δ−1}} < ε`, §2.3's system has a solution `(φ, W)` with `φ − 1 ∈ W^{2,p}_δ`,
  `W ∈ W^{2,p}_δ`, depending smoothly on `τ`, and unique near `(φ₀, 0)`.

Route: the map `(φ − 1, W, τ) ↦` (the two equations) is smooth between the spaces of §5.1. At
`(φ₀, 0, 0)` its derivative in `(φ, W)` is triangular: the momentum equation's derivative in `φ`
contains `dτ = 0`, the diagonal entries are `Δ_L`, an isomorphism by §5.3, and
`L_g + N₋|σ|²φ₀^{−N₋−1}`. Conjugated by `φ₀` the latter becomes
`a_nΔ⁺ + (1 + N₋)ã` in `φ₀^q g`, injective on `W^{2,p}_δ` and of index `0`, so an isomorphism
(PositiveMass §1.4).

*Needs:* §2.3, §5.1, §5.3, §5.4; PositiveMass §1.4; Mathlib's implicit function theorem.

**Checks.**

- `τ ∈ W^{1,p}_{δ−1}` makes `τ²φ^{N₊} ∈ L^p_{2δ−2} ⊂ L^p_{δ−2}` since `δ < 0`, so the nonlinear term
  maps into the target space.

### 5.6 The mass of the solutions

Let `(g, σ, 0)` be an AE seed of order `ϑ > (n − 2)/2` with one end, `g` Yamabe positive with
`Scal_g ∈ L¹`, and
`φ` §5.4's solution. Prove:

- **Mass formula.** `m(φ^q g) = m(g) + (2/((n − 2)a_n|S^{n−1}|)) ∫(|σ|²φ^{−N₋} − Rφ) dV_g`.
- **Monotonicity.** If `g` is scalar-flat, `m(φ^q g) ≥ m(g)`, with equality if and only if `σ = 0`.

Route: the normalized mass fluxes of `φ^q g` and `g` at radius `r` differ by
`−(2/((n − 2)|S^{n−1}|))∮_{S_r}∂_νφ dA + o(1)`. The cross terms are
`O(r^{n−2−ϑ−ϑ′}) + O(r^{n−2−2ϑ′})` with
`φ − 1 = O₁(r^{−ϑ′})`, which holds for every `ϑ′ < min(ϑ, n − 2)` by PositiveMass §1.4 (no scalar
exceptional weight lies in `(2 − n, 0)`); since `2ϑ > n − 2`, take
`ϑ′ > max((n − 2) − ϑ, (n − 2)/2)`; no expansion
`φ = 1 + A r^{2−n} + o(r^{2−n})` is needed. Integrate
`a_nΔ⁺φ = |σ|²φ^{−N₋} − Rφ`, whose right side is in `L¹`, over `{r ≤ ρ}` and let `ρ → ∞`.

*Needs:* §5.4; PositiveMass §0.2, §0.4, §1.4.

**Checks.**

- `n = 3`: `a_3 = 8`, `|S²| = 4π`, and the coefficient is `2/(8 · 4π) = 1/(16π)`. For
  `φ = 1 + m/(2r)` on `ℝ³`, `8∫Δ⁺φ = 8 · 2πm = 16πm`, and the shift is `m`.

### Dependencies

PositiveMass §§0.1–0.4, §1.1, §1.4; EllipticProblemsOnNonsmoothDomains §5.3, §7.1, §7.2;
RiemannianGeometry R8.1, R8.2; PseudodifferentialOperators §6.1; Yamabe §0.2; Tau Ceti's Schauder
theorem;
Mathlib's implicit function theorem and Gagliardo–Nirenberg–Sobolev inequality.

## Layer 6: near constant mean curvature

### 6.1 The momentum equation

Let `M` be closed and `g` without CKVs. Prove:

- **Estimate.** For `φ ∈ C⁰`, `φ > 0`, and `τ ∈ W^{1,p}`, the equation
  `Δ_L W = b_nφ^{2n/(n−2)}dτ` has a unique solution `W(φ) ∈ W^{2,p}`, and
  `‖LW(φ)‖_{L^∞} ≤ C_g b_n ‖φ‖^{2n/(n−2)}_{L^∞}‖dτ‖_{L^p}` with `C_g` depending only on `g`, `n` and
  `p`.
- **Continuity.** `φ ↦ W(φ)` is continuous from `C⁰` to `W^{2,p}` and maps bounded sets to
  relatively compact sets in `C¹`.

Route: §2.2 and `W^{1,p} ⊂ L^∞`; Rellich's theorem.

*Needs:* §2.2; PseudodifferentialOperators §5.2.

**Checks.**

- `τ` constant gives `W = 0`, the CMC case of §4.1.

### 6.2 Perturbation of CMC solutions

Let `M` be closed and connected, `g` without CKVs, and `(g, σ₀, τ₀)` a CMC seed in an existence case of
§4.2 other than the exceptional one (`λ₁ = 0`, `σ₀ ≡ 0`, `τ₀ = 0`), with solution `φ₀`. Prove
(Bartnik–Isenberg 2004):

- **Near-CMC existence.** For `(σ, τ)` close to `(σ₀, τ₀)` in `W^{1,p}`, §2.3's system has a solution
  close to `(φ₀, 0)` in `W^{2,p}`, unique there and depending smoothly on `(σ, τ)`.

Route: implicit function theorem in `W^{2,p}`. At `(φ₀, 0)` the derivative is triangular as in
§5.5, with `Δ_L` invertible by §2.2 and scalar part conjugate by `φ₀` to
`a_nΔ⁺ + (1 + N₋)a₁ + (N₊ − 1)b_nτ₀²` in `φ₀^q g`, where `a₁ = φ₀^{−4n/(n−2)}|σ₀|²`; this is a positive
operator unless `σ₀ ≡ 0` and `τ₀ = 0`.

*Needs:* §2.2, §2.3, §4.2, §5.5, §6.1; PseudodifferentialOperators §6.2.

**Checks.**

- The exceptional case must be excluded: on a closed flat manifold with first Betti number `0`
  (which has no CKVs: by §2.1's Weitzenböck formula with `Ric = 0` a CKV is parallel, hence a
  harmonic 1-form, hence zero since `b₁ = 0`), with `σ₀ = 0`,
  `τ₀ = 0`, the linearization `a_nΔ⁺` has the constants in its kernel.

### 6.3 Near-CMC data for metrics of negative scalar curvature

Let `M` be closed and connected, `g` without CKVs and with `Scal_g < 0`, `σ` TT, and `τ ∈ W^{1,p}`
nowhere zero with `‖dτ‖_{L^p} < min|τ|/(C_g√(2b_n))`, `C_g` from §6.1. Isenberg and Moncrief (1996)
prove existence of near-CMC data for Yamabe-negative metrics; this
section states the case of negative scalar curvature, with its own constant. Prove:

- **Existence.** §2.3's system has a solution `(φ, W)` with `φ ∈ W^{2,p}` positive.

Route: for `φ` with `‖φ‖_{L^∞} ≤ c₊`, `|σ + LW(φ)|² ≤ 2|σ|² + 2C_g²b_n²c₊^{4n/(n−2)}‖dτ‖²_{L^p}`, and
`4n/(n−2) − N₋ = N₊`. So a large constant `c₊` is a supersolution of the Lichnerowicz equation with
`a = |σ + LW(φ)|²` for every such `φ`, by the hypothesis on `dτ`. A small constant `c₋` with
`c₋^{N₊−1} ≤ min(−R)/(b_n max τ²)` is a subsolution for every `a ≥ 0`. For `φ ∈ B = {c₋ ≤ φ ≤ c₊}`
let `T(φ)` be the solution of the Lichnerowicz equation with `a = |σ + LW(φ)|²`, unique by §3.3
since `b_nτ² ≢ 0`, and in `B` by §3.2. Then `T` is continuous and compact by §6.1 and the
`W^{2,p}` estimates, and Schauder's theorem gives a fixed point.

*Needs:* §3.2, §3.3, §6.1; Tau Ceti's `schauderFixedPoint_closedConvex`.

**Checks.**

- `τ` constant: the condition holds trivially and the solution is that of §4.2 with `λ₁ < 0`.
- Every Yamabe-negative conformal class contains metrics with `Scal < 0`, by §3.4's normalization;
  because the non-CMC system is not conformally covariant (§2.3), the theorem is about the seed
  metric, not the class.

### Dependencies

PseudodifferentialOperators §5.2, §6.2; Tau Ceti's Schauder theorem; Mathlib's implicit function
theorem.

## Layer 7: far from constant mean curvature

### 7.1 The fixed-point argument

Let `M` be closed and connected, `(g, σ, τ)` a seed with `τ ∈ W^{1,p}`, `g` without CKVs, and `W(φ)`
§6.1's solution. For `0 < φ₋ ≤ φ₊` continuous let `B = {φ ∈ C⁰ : φ₋ ≤ φ ≤ φ₊}`. Prove (Holst, Nagy and
Tsogtgerel 2009; Maxwell 2009):

- **Schauder's argument.** Suppose that for every `φ ∈ B` the Lichnerowicz equation with
  `a = |σ + LW(φ)|²` and `b = b_nτ²` has a unique positive solution `T(φ)`, and that `T(φ) ∈ B`. Then
  §2.3's system has a solution `(φ, W(φ))` with `φ ∈ B`.
- **Global barriers.** The hypothesis holds if `σ + LW(φ) ≢ 0` or `τ ≢ 0` for every `φ ∈ B`, and
  `φ₋`, `φ₊` are sub- and supersolutions of the Lichnerowicz equation with `a = |σ + LW(φ)|²` for
  every `φ ∈ B` (a **global** sub- and supersolution).

Route: `T : B → B` is continuous, by uniqueness and the compactness of §6.1, and `T(B)` is relatively
compact by the `W^{2,p}` estimates; `B` is closed and convex in `C⁰`. Apply Tau Ceti's
`schauderFixedPoint_closedConvex_continuousOn`. For the barriers, §3.2 and §3.3.

*Needs:* §2.3, §3.2, §3.3, §6.1; Tau Ceti's `schauderFixedPoint_closedConvex_continuousOn`.

**Checks.**

- §6.3 is the case of constant global barriers.

### 7.2 Positive scalar curvature and small transverse-traceless part

Let `M` be closed and connected, `g` without CKVs and with `Scal_g ≥ R_min > 0`, `τ ∈ W^{1,p}` with
`dτ ≢ 0`, and `σ` TT with `σ ≢ 0`. Let `K_τ = C_g b_n‖dτ‖_{L^p}` (§6.1),
`c₀ = (R_min/(4K_τ²))^{1/(N₊−1)}`, and suppose `‖σ‖²_{L^∞} ≤ R_min c₀^{1+N₋}/4`. Maxwell (2009),
with the global supersolution of Holst, Nagy and Tsogtgerel (2009), proves existence in dimension 3
for Yamabe-positive metrics with small nonzero `σ` and arbitrary `τ` (Holst, Nagy and Tsogtgerel's
own theorem assumes a nonzero energy density); this section states the case of positive scalar
curvature. Prove:

- **Positive kernel.** If `λ₁(L_g) > 0` and `V ∈ C⁰(M)` with `V ≥ Scal_g`, then `(a_nΔ⁺ + V)^{−1}`
  has a kernel `G`, continuous and positive off the diagonal, with `inf_{x≠y} G(x, y) > 0`; so
  `(a_nΔ⁺ + V)^{−1}f ≥ (inf G)∫f dV_g` for `f ≥ 0`.
- **Existence.** §2.3's system has a solution with `φ ∈ W^{2,p}`, `0 < φ ≤ c₀`.

Route: for the kernel, let `G′` be the Green kernel of `L_g` (Yamabe §1.4) and
`G(·, y) = G′(·, y) − (a_nΔ⁺ + V)^{−1}((V − Scal_g)G′(·, y))`. The correction is less singular than
`G′`, so `G` is continuous off the diagonal and tends to `+∞` at it. `G ≥ 0` by R5c's `u⁻` argument,
`G > 0` off the diagonal by the strong maximum principle (Yamabe §1.3), and `inf G > 0` by the
compactness of `M`. The constant
`c₀` is a global supersolution: for `φ ≤ c₀`,
`|σ + LW(φ)|²c₀^{−N₋} ≤ 2‖σ‖²_{L^∞}c₀^{−N₋} + 2K_τ²c₀^{N₊} ≤ R_min c₀`, using `4n/(n−2) − N₋ = N₊`
and the choice of `c₀`. For the lower bound, let `v_φ` solve
`(a_nΔ⁺ + R + b_nτ²)v_φ = a_φ = |σ + LW(φ)|²`. By the first bullet with `V = R + b_nτ²`, its kernel has
`inf G = g₀ > 0`, so
`v_φ ≥ g₀∫a_φ = g₀(‖σ‖²_{L²} + ‖LW(φ)‖²_{L²}) ≥ g₀‖σ‖²_{L²}`, since `∫⟨σ, LW⟩ = −2∫⟨div σ, W⟩ = 0`;
and `v_φ ≤ C_v` uniformly. As in §4.2, `εv_φ` is a subsolution for `ε = min(1, 1/C_v, c₀/C_v)`, so the
solution `T(φ)` lies in `[εg₀‖σ‖²_{L²}, c₀]`, a set `B` with constant bounds. Apply §7.1.

*Needs:* §2.3, §4.2, §6.1, §7.1; Yamabe §1.3, §1.4 (the Green function); RiemannianGeometry R5c.

**Checks.**

- The `L²`-orthogonality is what gives a lower bound independent of `φ`: without it, the
  subsolutions `εv_φ` could tend to zero along a sequence of `φ` in `B`. Uniqueness in §7.1 holds
  anyway, since `dτ ≢ 0` forces `τ ≢ 0`.
- As `‖dτ‖_{L^p} → 0`, `c₀ → ∞` and the smallness condition on `σ` disappears, in agreement with §4.2
  for `λ₁ > 0`, `σ ≢ 0`.

### Dependencies

Yamabe §1.3, §1.4; RiemannianGeometry R5c; Tau Ceti's Schauder theorem.

## Layer 8: time-symmetric data

### 8.1 The scalar curvature equation

Prove:

- **Time-symmetric vacuum data.** `(φ^q g, 0)` is vacuum if and only if `L_gφ = 0`. With matter,
  `(φ^q g, 0)` has energy density `μ̃` if and only if `L_gφ = 2μ̃φ^{N₊}`.
- **Conformally flat data.** For `S ⊂ ℝⁿ` finite and `φ > 0` on `ℝⁿ ∖ S`, `(φ^q e, 0)` is vacuum if
  and only if `φ` is harmonic; if `φ = 1 + Σ_{s∈S} c_s|x − s|^{2−n}` with `c_s > 0`, each point of
  `S` is an AE end of `φ^q e`, as is infinity.

Route: the scalar law of the Conventions. For the end at `s`, the inversion `ι(y) = s + y/|y|²` has
`ι*e = (|y|^{2−n})^q e`, so `ι*(φ^q e) = w^q e` with `w(y) = |y|^{2−n}φ(ι(y)) = c_s + O(|y|^{2−n})`
as `|y| → ∞`, which is AE after the rescaling `y ↦ c_s^{q/2}y`.

*Needs:* §1.1; Yamabe §0.2.

**Checks.**

- `φ` constant: `(φ^q e, 0)` is flat.

### 8.2 Schwarzschild data

Let `m > 0` and `φ_m = 1 + (m/2)r^{2−n}` on `ℝⁿ ∖ {0}`, `r = |x|`. Prove:

- **Two ends and the horizon.** `g_m = φ_m^q e` is scalar-flat. The inversion
  `ι(x) = ρ_m²x/|x|²` with `ρ_m = (m/2)^{1/(n−2)}` is an isometry of `g_m` exchanging the two ends and
  fixing the sphere `r = ρ_m`, which is totally geodesic, hence minimal.
- **Mass.** The ADM mass of each end is `m` (PositiveMass §0.2).

Route: `ι*e = (ρ_m/r)⁴e = ((ρ_m/r)^{n−2})^q e` and `φ_m(ι(x))(ρ_m/r)^{n−2} = φ_m(x)`; the fixed set
of an isometry is totally geodesic. The mass from PositiveMass §0.4 with `c = m/2`; at infinity it
is Tau Ceti's `TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow` with `c = m/2`.

*Needs:* §8.1; PositiveMass §0.2, §0.4; Tau Ceti's
`TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`.

**Checks.**

- `n = 3`: `g_m = (1 + m/(2r))⁴e`, the isotropic form of the Schwarzschild slice, with horizon at
  `r = m/2`.

### 8.3 Brill–Lindquist data

Let `m_1, …, m_N > 0`, distinct `x_1, …, x_N ∈ ℝⁿ`, and
`φ = 1 + Σ_i m_i/(2|x − x_i|^{n−2})` (`brillLindquist`). Prove (Brill–Lindquist 1963):

- **Data.** `φ` is harmonic on `ℝⁿ ∖ {x_1, …, x_N}` (`harmonicOnNhd_brillLindquist`), so `(φ^q e, 0)`
  is time-symmetric vacuum data with `N + 1` AE ends.
- **Masses.** The mass at infinity is `Σ_i m_i`, as the limit of the flux of `φ^q`
  (`tendsto_massFlux_brillLindquist`), and the mass of the end at `x_i` is
  `M_i = m_i(1 + Σ_{j≠i} m_j/(2|x_i − x_j|^{n−2}))`.

Route: harmonicity of `|x − x_i|^{2−n}`. For a conformally flat metric `w e`, PositiveMass §0.2's mass
is the limit of Tau Ceti's `TauCeti.normalizedCoordinateFlux`, whose density is `(1 − n)∂_r w`
(`TauCeti.coordinateFluxIntegrand_conformal`); so it is the limit of
`−½ r^{n−1}⨍_{S^{n−1}} ∂_r w(rω) dω`, which for `w = (1 + c r^{2−n} + O₁(r^{1−n}))^q` tends to `2c`,
the value for `w = (1 + c r^{2−n})^q` given by
`TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`. At `x_i`, invert with radius
`a`,
`a^{n−2} = m_i/2`, centred at `x_i`: the pulled-back factor is
`1 + (m_i/2)(1 + Σ_{j≠i} m_j/(2|x_i − x_j|^{n−2}))ρ^{2−n} + O(ρ^{1−n})` in the new radius `ρ`.

*Needs:* §8.1, §8.2; PositiveMass §0.2, §0.4; Tau Ceti's `TauCeti.normalizedCoordinateFlux`,
`TauCeti.coordinateFluxIntegrand_conformal` and
`TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`.

**Checks.**

- `N = 1`: Schwarzschild, with `M_1 = m_1` at both ends.
- `M_i > m_i`: the other holes add to the mass of each inner end; as `|x_i − x_j| → ∞` each `M_i`
  tends to `m_i`, while the total mass stays `Σ m_i`.
- The flux normalization: `ADM = (1/(2(n − 1)|S^{n−1}|)) lim ∮(∂_jg_{ij} − ∂_ig_{jj})ν^i` gives,
  for `g = w e`, `((1 − n)/(2(n − 1)|S^{n−1}|)) lim ∮∂_r w`, which is the flux above.

### Dependencies

PositiveMass §0.2, §0.4; Yamabe §0.2.

## Layer 9: Corvino's deformation of scalar curvature

### 9.1 Static potentials

Prove:

- **Constant scalar curvature.** If `g` has a nonzero static potential on a connected open `U`,
  then `Scal_g` is constant on `U`.
- **Euclidean static potentials.** On a connected open `U ⊆ ℝⁿ`, a `C²` function with
  `Hess N = (ΔN)⟨·, ·⟩` is affine (`exists_eq_add_inner_of_hessian_eq`); these are the static
  potentials of `e`.
- **Space forms.** On the round sphere and on hyperbolic space, the static potentials are the
  restrictions of the linear functions of `ℝ^{n+1}`, respectively of Minkowski space, a space of
  dimension `n + 1`.

Route: §1.2's divergence identity gives `N dScal = 0`, and `N ≠ 0` on a dense set by §1.3's finite
type. For `e`, the trace gives `(1 − n)ΔN = 0`, so `Hess N = 0`. For the space forms,
`Hess N = ∓Ng` for linear functions (§1.3's check) and the dimension bound of §1.3.

*Needs:* §1.2, §1.3.

**Checks.**

- On `ℍⁿ`, `L*N = −nNg + Ng + (n − 1)Ng = 0` for `Hess N = Ng`, `ΔN = nN`, `Ric = −(n − 1)g`.

### 9.2 Local deformation of scalar curvature

Let `Ω ⋐ M` be a smooth bounded domain such that `g` has no nonzero static potential on `Ω`. Prove
(Corvino 2000; Chruściel–Delay 2003 for smoothness):

- **Local surjectivity.** There are `ε > 0` and a weighted norm `‖·‖_ρ`, with weight vanishing at
  `∂Ω` (below), such that for every smooth `S` with `S − Scal_g` supported in `Ω̄` and
  `‖S − Scal_g‖_ρ < ε`,
  there is a smooth metric `g′` with `Scal_{g′} = S` and `g′ − g` supported in `Ω̄`.

Here `d` is the distance to `∂Ω`, and `ρ > 0` on `Ω` is smooth and equal to `e^{−1/d}` near `∂Ω`.
For the linear estimates of the route and of §10.1, `L²_ρ` is `L²(Ω, ρ dV_g)` and `H^k_ρ` has the
norm `Σ_{j≤k}‖∇^j u‖_{L²_ρ}` (Corvino–Schoen and Chruściel–Delay add powers of `d` on the
derivatives). The smallness is in a weighted Hölder norm: `‖·‖_ρ` is the norm of Corvino and
Schoen's weighted Hölder space `C^{0,α}_{ρ^{−1}}`, `0 < α < 1`.

Route: the basic estimate `‖N‖_{H²_ρ} ≤ C‖L*_g N‖_{L²_ρ}` on `Ω`, from the injective symbol of §1.2
and the absence of static potentials; then solve `DScal_g(ρL*_g N) = f` variationally,
`h = ρL*_g N`. Weighted Schauder estimates bound `h` in the weighted `C^{2,α}` norm by `‖f‖_ρ`, which
bounds the quadratic remainder `Scal(g + h) − Scal(g) − DScal_g(h)`, with its terms `h ∗ ∇²h` and
`∇h ∗ ∇h`, by the square of that norm; iterate for the nonlinear equation. Chruściel and Delay's
weights decay
exponentially at `∂Ω` and make `h` smooth up to the boundary with all derivatives vanishing there.

*Needs:* §1.2, §9.1; PseudodifferentialOperators §6.2; Mathlib's Lax–Milgram theorem.

**Checks.**

- The flat annulus has the affine static potentials, so on it only the `f` that are `L²`-orthogonal
  to the affine functions can be reached to first order (since `∫N DScal(h) = ∫⟨L*N, h⟩`); this is
  why §9.3 needs `n + 1` parameters.

### 9.3 Gluing to Schwarzschild

Let `(M, g)` be AE and scalar-flat with one end, **harmonically flat**: `g = u^q e` outside a compact
set with `u` harmonic and `u → 1`, and with mass `m > 0`. Then
`u = 1 + (m/2)|x|^{2−n} + ((n − 2)m/2)⟨c_g, x⟩|x|^{−n} + O(|x|^{−n})`, and `c_g ∈ ℝⁿ` is the
**centre of mass** of `g`. Prove (Corvino 2000):

- **Gluing.** For every large `R` there is a scalar-flat metric `g_R`, equal to `g` on `{|x| ≤ R}`
  and to a Schwarzschild metric `g_{m̃}(· − c)` of §8.2 on `{|x| ≥ 2R}`, with `m̃ → m` and
  `|c|/R → 0` as `R → ∞`.
- **Density.** If `(M, g)` is AE of order `ϑ > (n − 2)/2` (PositiveMass §0.1), scalar-flat, with one
  end and mass `m > 0`, then for every `δ` with `−min(ϑ, n − 2) < δ < (2 − n)/2` it is the limit in
  `W^{2,p}_δ` of scalar-flat metrics that are Schwarzschild outside a compact set, with masses
  converging to `m`. By the positive mass theorem, `m > 0` holds unless `g` is flat, for
  `3 ≤ n ≤ 7` (PositiveMass §8.1) and for spin `M` (PositiveMass §8.2).

Route: rescale the annulus `{R ≤ |x| ≤ 2R}` to `{1 ≤ |x| ≤ 2}`, where both metrics are close to `e`;
glue with a cutoff; the scalar curvature error is small. By §9.1 the flat annulus has the
`(n + 1)`-dimensional space of affine static potentials, so §9.2 corrects the error only modulo its
projection on them. To leading order the projections on the constant and on the linear potentials
are, up to a common nonzero factor depending on `n` and `R`, `m̃ − m` and `m̃c − m c_g`,
so for `m > 0` it has a zero in the parameters `(m̃, c) ∈ ℝ^{1+n}` by Brouwer's theorem (Tau Ceti).
For density, PositiveMass §2.1 approximates in `W^{2,p}_δ`, for these `δ`, by harmonically flat
metrics with `Scal ≥ 0`; a conformal factor from PositiveMass §1.4 makes them scalar-flat and keeps
them
harmonically flat (PositiveMass §0.4); their masses converge to `m > 0`, and the first bullet
applies. The glued metric differs from the harmonically flat one by `O₂(r^{2−n})` on `{|x| ≥ R}`,
uniformly in `R`, which tends to `0` in `W^{2,p}_δ` as `R → ∞` since `δ > 2 − n`.

*Needs:* §8.2, §9.1, §9.2; PositiveMass §0.1, §0.4, §1.4, §2.1, §8.1, §8.2; Tau Ceti's Brouwer theorem
(`AlgebraicTopology/Singular/BrouwerFixedPoint.lean`).

**Checks.**

- `g` itself Schwarzschild: `g_R = g` with `m̃ = m`, `c = 0`.
- `m = 0` is excluded: the leading-order zero of `(m̃, c) ↦ (m̃ − m, m̃c − m c_g)` is then at
  `m̃ = 0`, outside the Schwarzschild family and where its Jacobian `m̃ⁿ` vanishes; by the positive
  mass theorem that case is only flat `g` anyway.

### Dependencies

PositiveMass §0.4, §1.4, §2.1, §8.1, §8.2; PseudodifferentialOperators §6.2; Tau Ceti's Brouwer
theorem; Mathlib's Lax–Milgram theorem.

## Layer 10: the Corvino–Schoen deformation

### 10.1 The adjoint estimate modulo KIDs

Let `Ω ⋐ M` be a smooth bounded connected domain and `(g, k)` smooth on a neighbourhood of `Ω̄`.
Let `𝒦_Ω` be the kernel of `DΦ*_{(g,k)}` on `Ω`, of dimension at most `(n + 1)(n + 2)/2` by
§1.3. Prove (Corvino–Schoen
2006; Chruściel–Delay 2003):

- **Basic estimate.** For the weights `ρ` of §9.2 there is `C` with
  `‖N‖_{H²_ρ} + ‖X‖_{H¹_ρ} ≤ C‖DΦ*_{(g,k)}(N, X)‖_{L²_ρ}` for `(N, X)` `L²_ρ`-orthogonal to
  `𝒦_Ω`.
- **Stability.** There are a neighbourhood `𝒰` of `(g, k)` in `C^{2,α}(Ω̄) × C^{1,α}(Ω̄)` and `C`
  such that for every `(g̃, k̃) ∈ 𝒰`, `‖N‖_{H²_ρ} + ‖X‖_{H¹_ρ} ≤ C‖DΦ*_{(g̃,k̃)}(N, X)‖_{L²_ρ}` for
  `(N, X)` `L²_ρ`-orthogonal to the kernel `𝒦_Ω` of `DΦ*_{(g,k)}`.

Route: `DΦ*` is overdetermined elliptic in the Douglis–Nirenberg sense, `N` of order `2` and `X` of
order `1`, by §1.2's symbols; interior estimates with weights, then a compactness argument by
contradiction, which uses that `𝒦_Ω` is the whole kernel. For stability, take `(g_i, k_i) → (g, k)`
and normalized `(N_i, X_i) ⊥ 𝒦_Ω` with `DΦ*_i(N_i, X_i) → 0`: a limit lies in `𝒦_Ω` and is
orthogonal to it, so it is zero, against the uniform weighted estimate with a lower-order term.

*Needs:* §1.2, §1.3, §9.2; PseudodifferentialOperators §6.2.

**Checks.**

- `k = 0`: the estimate splits into §9.2's estimate for `L*` and the estimate for the conformal
  Killing-type operator `X ↦ −½𝓛_X g + (div X)g`, whose kernel is the Killing fields.

### 10.2 Local deformation of the constraints

In the setting of §10.1, prove (Corvino–Schoen 2006; Chruściel–Delay 2003):

- **Deformation modulo KIDs.** There is `ε > 0` such that for every smooth `f` with
  `f − Φ(g, k)` supported in `Ω̄` and `‖f − Φ(g, k)‖_ρ < ε`, now the norm of
  `C^{0,α}_{ρ^{−1}} × C^{1,α}_{ρ^{−1}}` (§9.2), there are smooth `(g′, k′)` with
  `(g′ − g, k′ − k)` supported in `Ω̄` and `Φ(g′, k′) − f ∈ ρ𝒦_Ω`.
- **Uniformity.** The same holds, with the same `ε`, for every `(g̃, k̃)` in the neighbourhood `𝒰`
  of §10.1 in place of `(g, k)`, with `Φ(g′, k′) − f ∈ ρ𝒦_Ω`, `𝒦_Ω` the kernel of `DΦ*_{(g,k)}`.
- **No KIDs.** If `𝒦_Ω = 0`, then `Φ(g′, k′) = f`.

Route: solve `DΦ_{(g,k)}(ρDΦ*_{(g,k)}(N, X)) = f − Φ(g, k)` modulo `ρ𝒦_Ω` by §10.1 and the
Lax–Milgram theorem; iterate for the nonlinear equation. Smoothness and vanishing to infinite order
at `∂Ω` come from Chruściel–Delay's weights.

*Needs:* §10.1; Mathlib's Lax–Milgram theorem.

**Checks.**

- `k = 0`, `f = (S, 0)`: with `k′` kept `0`, this is §9.2, and `𝒦_Ω` contains the static potentials.

### 10.3 Gluing modulo KIDs

Let `(g₀, k₀)` be vacuum data on a neighbourhood of a smooth bounded annular domain `A`, with
`𝒦₀ = ker DΦ*_{(g₀,k₀)}` on `A` (the KIDs of `(g₀, k₀)` with `X` doubled, by §1.3) of dimension `K`,
and fix a basis. Let `(g, k)` be vacuum data near `Ā` and
`Q ↦ (g_Q, k_Q)` a continuous family of vacuum data near `Ā`, `Q` in a closed ball `B ⊂ ℝ^K`. Glue
with a cutoff `χ` equal to `1` near the inner boundary and `0` near the outer one,
`(ĝ_Q, k̂_Q) = χ(g, k) + (1 − χ)(g_Q, k_Q)`, and deform by §10.2's uniform form, with `(g₀, k₀)` as
the reference data, to `(g′_Q, k′_Q)` with
`Φ(g′_Q, k′_Q) = ρκ(Q)`, `κ(Q) ∈ 𝒦₀`. Prove (Corvino–Schoen 2006):

- **Gluing.** Let `B = B̄(Q₀, r)`. If all the data are close enough to `(g₀, k₀)` and there is an
  invertible linear `P` on `ℝ^K` with `|P⁻¹κ(Q) − (Q − Q₀)| ≤ r` for all `Q ∈ B`, where `κ(Q) ∈ ℝ^K`
  in the fixed basis, then `κ(Q) = 0` for some `Q ∈ B`: the glued data are
  vacuum, equal to `(g, k)` near the inner boundary and to `(g_Q, k_Q)` near the outer one.
- **Time symmetry.** For `k = k_Q = k₀ = 0`, the construction can keep `k′ = 0` and uses only the
  static potentials; §9.3 is the case of the Schwarzschild family with `Q = (m̃, c)`.

Route: `κ` is continuous in `Q` by the uniform estimate of §10.1 modulo the fixed `𝒦₀`. Then
`Q ↦ Q − P⁻¹κ(Q)` maps `B` into itself, and a fixed point given by Brouwer's theorem (Tau Ceti) is a
zero of `κ`. For time symmetry, §10.2 with `f = (0, 0)` and the
decoupling at `k = 0` of §1.2.

*Needs:* §1.2, §1.3, §9.3, §10.1, §10.2; Tau Ceti's Brouwer theorem.

**Checks.**

- `(g₀, k₀) = (e, 0)` on an annulus: `K = (n + 1)(n + 2)/2` by §1.3, so a family gluing general
  vacuum data at infinity needs that many parameters (energy, linear momentum, centre of mass and
  angular momentum); time-symmetric gluing needs only the `n + 1` of §9.3.

### Dependencies

PseudodifferentialOperators §6.2; Mathlib's Lax–Milgram theorem; Tau Ceti's Brouwer theorem.

## Layer 11: matter fields

### 11.1 The Einstein–scalar field system

A scalar field with potential `V` contributes `μ = ½(π² + |dΨ|²) + V(Ψ)` and `J = π dΨ`, where `Ψ`
is the field on `M` and `π` its normal derivative. Prove:

- **Conformal system.** With the seed `(g, σ, τ)` and `(Ψ, π)` given, `g̃ = φ^q g`,
  `k̃ = φ^{−2}(σ + LW) + (τ/n)g̃`, `Ψ̃ = Ψ` and `π̃ = φ^{−2n/(n−2)}π` solve the constraints with these
  sources if and only if

  `a_nΔ⁺φ + (R − |dΨ|²)φ − (|σ + LW|² + π²)φ^{−N₋} + (b_nτ² − 2V(Ψ))φ^{N₊} = 0` and
  `Δ_L W = b_nφ^{2n/(n−2)}dτ + π dΨ`.

- **Energy condition.** If `V ≥ 0`, the sources satisfy `μ ≥ |J|`.
- **Covariance.** `a_nΔ⁺ + R − |dΨ|²` transforms under `g ↦ θ^q g` like `L_g`, with `|dΨ|²` computed
  in the new metric.

Route: as §2.3, with `|dΨ|²_{g̃} = φ^{−q}|dΨ|²`, `π̃² = φ^{−4n/(n−2)}π²`, `N₊ − q = 1`,
`N₊ − 4n/(n−2) = −N₋`; the momentum source `π̃ dΨ = φ^{−2n/(n−2)}π dΨ`. The energy condition is
`½(π² + |dΨ|²) ≥ |π||dΨ|`. Covariance: `|dΨ|²_{θ^q g}θ^{−1} = θ^{−N₊}|dΨ|²`.

*Needs:* §1.1, §2.3.

**Checks.**

- `Ψ` constant, `π = 0`, `V(Ψ) = Λ`: the vacuum system with a cosmological constant, `Φ₀ = 2Λ`, as
  in §1.1.

### 11.2 CMC Einstein–scalar data

Let `M` be closed and connected, `τ` constant, and `(σ, Ψ, π)` smooth with `π dΨ` `L²`-orthogonal to
the CKVs. Let `W` solve `Δ_L W = π dΨ` (§2.2), `a = |σ + LW|² + π²`, `b_Ψ = b_nτ² − 2V(Ψ)` and `λ₁′`
the first eigenvalue of `a_nΔ⁺ + R − |dΨ|²`. Prove (Choquet-Bruhat, Isenberg and Pollack 2007, by
the argument of Isenberg's
classification):

- **Classification when `b_Ψ > 0`.** If `b_Ψ > 0` everywhere, the Lichnerowicz equation of §11.1 has a
  positive solution if and only if `λ₁′ < 0` or `a ≢ 0`, and it is unique.
- **Classification when `b_Ψ ≡ 0`.** If `b_Ψ ≡ 0`, it has a positive solution if and only if
  `λ₁′ > 0` and `a ≢ 0`, or `λ₁′ = 0` and `a ≡ 0`; unique in the first case, unique up to scaling
  in the second.

Route: the momentum equation decouples since `dτ = 0`; then §3.2–§3.4 and §4.2 with `R` replaced by
`R − |dΨ|²` and `β` by the function `b_Ψ`, through §11.1's covariance. The sub- and supersolutions
of §4.2 only use `b_Ψ ≥ 0`, `b_Ψ ≥ min b_Ψ > 0` when `λ₁′ < 0`, and the positivity of
`a_nΔ⁺ + R₁′ + b_Ψ` when `λ₁′ ≥ 0`.

*Needs:* §2.2, §3.2, §3.3, §3.4, §4.2, §11.1; RiemannianGeometry R5c (the first eigenvalue and
positive eigenfunction of `a_nΔ⁺ + R − |dΨ|²`).

**Checks.**

- `Ψ` constant with `V(Ψ) = 0`, `π = 0`: §4.2 with `β = b_nτ²`.
- A potential with `2V(Ψ) > b_nτ²` somewhere and `<` elsewhere is not covered; the sign of `b_Ψ` is
  then not definite, and the comparison argument of §3.3 fails.

### 11.3 Einstein–Maxwell data in dimension three

Let `n = 3`. An electromagnetic field is a pair of vector fields `(E, B_m)` with `div E = 0` and
`div B_m = 0`, contributing `μ = ½(|E|² + |B_m|²)` and `J = (E × B_m)^♭`. Prove:

- **Conformal system.** With `Ẽ = φ^{−6}E` and `B̃_m = φ^{−6}B_m`, which are divergence-free for
  `g̃ = φ⁴g`, the constraints become
  `8Δ⁺φ + Rφ − |σ + LW|²φ^{−7} − (|E|² + |B_m|²)φ^{−3} + (2/3)τ²φ⁵ = 0` and
  `Δ_L W = (2/3)φ⁶dτ + (E × B_m)^♭`.
- **Energy condition.** The sources satisfy `μ ≥ |J|`.
- **CMC classification.** For `M` closed and connected, `τ` constant and `(E × B_m)^♭`
  `L²`-orthogonal to the CKVs, with `W` from the decoupled
  momentum equation and `η = |E|² + |B_m|²`, there is a positive solution if and only if
  `λ₁ > 0` and `|σ + LW|² + η ≢ 0`; or `λ₁ = 0` and either `|σ + LW|² + η ≢ 0` and `τ ≠ 0`, or
  `σ + LW ≡ 0`, `η ≡ 0` and `τ = 0`; or `λ₁ < 0` and `τ ≠ 0`. Uniqueness is as in §4.2.

Route: `div_{g̃}Ẽ = φ^{−6}div_g E` and `|Ẽ|²_{g̃} = φ^{−8}|E|²`; the volume form of `g̃` is `φ⁶`
times that of `g`, so `(Ẽ × B̃_m)^♭_{g̃} = φ^{−6}(E × B_m)^♭`. For the classification, the term
`−ηφ^{−3}` behaves as `−aφ^{−7}`: the sub- and supersolutions of §4.2 work with
`(8Δ⁺ + R₁ + β)v = a₁ + η₁`, and the ratio argument of §3.3 gives
`8Δ⁺θ = a₁(θ^{−7} − θ) + η₁(θ^{−3} − θ) + β(θ − θ⁵)`, of the same sign structure.

*Needs:* §2.3, §3.3, §4.2.

**Checks.**

- `|E × B_m| ≤ |E||B_m| ≤ ½(|E|² + |B_m|²)`.
- The exponent `−3`: `μ̃ = φ^{−8}μ` and the factor `φ⁵` of the Hamiltonian constraint give
  `φ^{−3}`.

### 11.4 AE maximal Einstein–Maxwell data

Let `n = 3`, `(g, σ, 0)` an AE seed of order `ϑ`, `δ` as in §5.1, and `(E, B_m)` divergence-free in
`W^{1,p}_{−1−ϑ}`. Prove:

- **Existence.** The momentum equation `Δ_L W = (E × B_m)^♭` has a unique solution
  `W ∈ W^{2,p}_δ`, and the Lichnerowicz equation of §11.3 with `τ = 0` has a solution `φ > 0` with
  `φ − 1 ∈ W^{2,p}_δ` if and only if `g` is Yamabe positive; it is unique.

Route: §5.3 for `W` (the source and `|E|² + |B_m|²` are in `L^p_{−2−2ϑ} ⊂ L^p_{δ−2}`); then §5.4's
argument in the
scalar-flat metric `u⁴g`, with the barriers `1` and `1 + (8Δ⁺)^{−1}(ã + η̃)`.

*Needs:* §5.1, §5.3, §5.4, §11.3.

**Checks.**

- `σ = 0`, `E = B_m = 0`: §5.4 with `φ = 1` in the scalar-flat metric.

### Dependencies

Layers 1–5; RiemannianGeometry R5c.

## Downstream consumers

No roadmap in this repository consumes this one. Its intended consumers are the Cauchy problem
of general relativity, which takes Layer 1's initial data sets and KIDs and the solutions of Layers
4 and 5 as its data; the stability of Minkowski space in wave coordinates, which takes AE vacuum
data from Layers 5 and 10; PositiveMass, whose examples can cite the Schwarzschild and
Brill–Lindquist data of Layer 8; and parabolic roadmaps, which can cite §3.1's monotone iteration.

## Scope and ownership

This roadmap owns:

- initial data sets, the constraint map with its sources, the dominant energy condition for data,
  the linearized constraint map and its adjoint, static potentials and KIDs with their finite type
  (Layer 1); the derivation of the constraint equations themselves is LorentzianGeometry §4.1;
- the conformal Killing operator, the vector Laplacian, the classification of Euclidean conformal
  Killing fields, York's decomposition on closed and AE manifolds and the Lichnerowicz–York system
  (Layers 2 and 5);
- the abstract monotone iteration in ordered metric spaces (§3.1), stated for parabolic roadmaps
  too, the sub- and supersolution method on closed manifolds and the ratio argument for the
  Lichnerowicz equation (Layer 3);
- Isenberg's classification and the CMC conformal method on closed manifolds (Layer 4);
- AE initial data by the conformal method: the vector Laplacian on weighted spaces, maximal and
  near-maximal data, and the mass of the solutions (Layer 5); the weighted spaces, the scalar
  Fredholm theory, the ADM mass and its conformal shift are PositiveMass's;
- near-CMC and far-from-CMC existence theorems (Layers 6 and 7);
- time-symmetric conformally flat data, Schwarzschild and Brill–Lindquist data with the masses of
  their ends (Layer 8);
- Corvino's local deformation of scalar curvature and gluing to Schwarzschild data, and the
  Corvino–Schoen deformation of the constraint map modulo KIDs with gluing to a parameter family
  (Layers 9 and 10);
- the conformal method for the Einstein–scalar field system and for Einstein–Maxwell data in
  dimension three (Layer 11).

Out of scope:

- the Cauchy problem, the evolution of data and the constraint propagation;
- the spacetime positive mass theorem, the ADM energy-momentum and Jang's equation;
- asymptotically hyperboloidal data and their gluing, data with boundary (apparent horizons) and
  the conformal thin-sandwich method;
- gluing to Kerr data, which needs the Kerr family, and the density of data with harmonic
  asymptotics;
- nonexistence and non-uniqueness results for far-from-CMC data, and the conformal method for
  fluids and other matter models beyond Layer 11;
- near- and far-from-CMC existence for seed metrics that are only Yamabe negative or Yamabe
  positive, in the generality of Isenberg–Moncrief 1996 and of Maxwell 2009 with
  Holst–Nagy–Tsogtgerel 2009 (Layers 6 and 7 state the cases of negative and positive scalar
  curvature);
- Brill waves and other time-symmetric data that are not conformally flat.

For comparison only: Yamabe §9.1 (the Yamabe theorem, which Layer 4 does not need: the first
eigenfunction already gives scalar curvature of one sign).

## Exact supplier contracts

### From Mathlib

At the revision `9a422c5` pinned by the content repository's `lake-manifest.json`:

- `OrderClosedTopology`, `IsLeast`, `IsGreatest`, `Function.iterate` and
  `IsCompact.tendsto_subseq`: the ordered metric spaces and iterates of §3.1 and `Suggested.lean`.
- `fderiv`, `ContinuousLinearMap.adjoint`, `LinearMap.trace` and `gradient`: the Euclidean
  conformal Killing operator and vector Laplacian of §2.1, §5.2 and `Suggested.lean`.
- `Laplacian.laplacian`, through the instance `InnerProductSpace.instLaplacian`: the Euclidean
  Laplacian of §5.2, §8.3, §9.1 and `Suggested.lean`.
- `ImplicitFunctionData` and `HasStrictFDerivAt.implicitFunctionOfComplemented`: the implicit
  function theorem between Banach spaces, with complemented kernel, of §5.5 and §6.2.
- `IsCoercive.continuousLinearEquivOfBilin`: the Lax–Milgram theorem in §9.2 and §10.2.
- `Real.rpow`: the powers `φ^{N₊}` and `φ^{−N₋}` in `Suggested.lean`.
- `MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq`: the Gagliardo–Nirenberg–Sobolev inequality with
  the Sobolev-conjugate exponent, for the Sobolev inequality on AE manifolds in §5.4.
- `InnerProductSpace.HarmonicOnNhd`: harmonic functions, in §8.3 and `Suggested.lean`.

### From Tau Ceti

At the revision `f98bd9c` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `TauCeti.Yamabe.conformalLaplacian` (`Analysis/PDE/Yamabe/ConformalLaplacian.lean`) and
  `TauCeti.Yamabe.conformalCoefficient` (`Analysis/PDE/Yamabe/Bubble/Basic.lean`): `L_g` and `a_n`,
  used in the Conventions, §2.3 and `Suggested.lean`.
- `TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian` and
  `TauCeti.Yamabe.conformalLaplacian_rescale` (`Analysis/PDE/Yamabe/ConformalLaplacian.lean`): the
  scalar law and the covariance of `L_g`, used in the Conventions, §2.3, §3.4, §8.1 and §11.1.
- `TauCeti.Yamabe.firstEigenvalue` and `TauCeti.Yamabe.sign_sInf_weakYamabeQuotient_eq`
  (`Analysis/PDE/Yamabe/FirstEigenvalue.lean`): `λ₁(L_g)` and the sign of the Yamabe invariant,
  used in the Conventions, §3.4, §4.2 and `Suggested.lean`.
- `TauCeti.Manifold.laplaceBeltrami` and `TauCeti.Manifold.divergence`
  (`Geometry/Manifold/Riemannian/Laplacian.lean`): `Δ` and `div`, used in the Conventions, §2.1,
  §3.2 and `Suggested.lean`.
- `TauCeti.Manifold.IsKillingField` (`Geometry/Manifold/Riemannian/Killing/Basic.lean`): Killing
  fields of Riemannian metrics, used in §1.3 (at `k = 0`) and §2.1.
- `TauCeti.schauderFixedPoint_closedConvex` and `TauCeti.schauderFixedPoint_closedConvex_continuousOn`
  (`Analysis/Convex/SchauderFixedPoint.lean`): Schauder's theorem, used in §5.4, §6.3 and §7.1.
- `TauCeti.brouwerFixedPoint_compactConvex` (`AlgebraicTopology/Singular/BrouwerFixedPoint.lean`):
  Brouwer's theorem, used in §9.3 and §10.3.
- `TauCeti.normalizedCoordinateFlux`, `TauCeti.coordinateFluxIntegrand_conformal` and
  `TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`
  (`Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.lean`): PositiveMass §0.2's mass flux
  on `ℝⁿ`, its density `(1 − n)∂_r w` for a conformally flat metric `w e`, and the mass `2c` of
  `(1 + c|x|^{2−n})^q e`, used in §8.2, §8.3 and `Suggested.lean`.

### From TauCetiRoadmap.LorentzianGeometry

`Suggested.lean` does not import it.

- §4.1: spacelike hypersurfaces, their second fundamental form and the constraint equations,
  consumed in the Conventions, §1.1 and §1.3.

### From TauCetiRoadmap.SemiRiemannianFoundations

`Suggested.lean` does not import it.

- §2.5: the Einstein tensor, `div G = 0` and the curvature convention, consumed in §1.1, §1.2 and
  §1.3.
- §4.1: the Gauss, Codazzi and Weingarten equations, consumed in §1.3.

### From TauCetiRoadmap.PositiveMass

`Suggested.lean` does not import it.

- §0.1: AE ends, consumed in the Conventions, §5.1 and §9.3.
- §0.2: the ADM mass, consumed in §5.6, §8.2 and §8.3.
- §0.3: weighted decay classes, consumed in the Conventions and §5.1.
- §0.4: the scalar law for `φ^q g`, the mass shift `m(g) + 2c` and harmonic flatness under
  conformal changes, consumed in the Conventions, §5.6, §8.2, §8.3 and §9.3.
- §1.1: the spaces `W^{k,p}_δ`, consumed in the Conventions and Layer 5.
- §1.4: the Fredholm theory of scalar operators on AE manifolds, with asymptotics, consumed in §5.4,
  §5.5, §5.6 and §9.3.
- §2.1: the harmonically flat approximation, consumed in §9.3.
- §2.2: the linearized scalar curvature at the flat metric, cited in §1.2's Checks.
- §3.0: the metric of positive scalar curvature from a positive first eigenfunction, consumed in §3.4.
- §8.1, §8.2: the positive mass theorems, consumed in §9.3.

### From TauCetiRoadmap.Yamabe

`Suggested.lean` does not import it; it uses the library declarations listed under Tau Ceti.

- §0.2: the conformal Laplacian, its covariance and the Yamabe quotient, consumed in the
  Conventions, §2.3, §3.4, §5.4 and §8.1.
- §1.2: the realization of `L_g` and its first eigenvalue with positive eigenfunction, consumed in
  the Conventions and §3.4, and cited in §4.2's Checks.
- §1.3: local estimates and the strong maximum principle, consumed in §3.2, §3.3 and §7.2.
- §1.4: the Green function, consumed in §7.2.

### From TauCetiRoadmap.RiemannianGeometry

`Suggested.lean` does not import it.

- §1.1: curvature identities (the Ricci identity and the second Bianchi identity), consumed in §1.2,
  §1.3 and §2.1.
- R5c: the realization of Schrödinger operators on closed manifolds, the principal eigenfunction and
  the `u⁻` positivity argument, consumed in §3.2, §3.4, §7.2 and §11.2.
- R8.1, R8.2: spherical harmonics and their eigenvalues, consumed in §5.2.

### From TauCetiRoadmap.PseudodifferentialOperators

`Suggested.lean` does not import it.

- §5.2: the `W^{k,p}` carriers and embeddings, consumed in §2.2, §3.2 and §6.1.
- §6.1, §6.2: parametrices, regularity and Fredholm theory on closed manifolds, consumed in §2.2,
  §5.3, §6.2, §9.2 and §10.1.

### From TauCetiRoadmap.EllipticProblemsOnNonsmoothDomains

`Suggested.lean` does not import it.

- §5.3: operator pencils, including constant-coefficient Douglis–Nirenberg systems, consumed in
  §5.2.
- §7.1: Bartnik's weights as Kondratiev's, consumed in §5.2.
- §7.2: the Fredholm property, index jumps and asymptotics at conical ends, consumed in §5.2 and
  §5.3.

## References

- R. Bartnik, The mass of an asymptotically flat manifold, *Comm. Pure Appl. Math.* 39 (1986).
- R. Bartnik and J. Isenberg, The constraint equations, in *The Einstein Equations and the Large
  Scale Behavior of Gravitational Fields*, Birkhäuser, 2004.
- D. R. Brill and R. W. Lindquist, Interaction energy in geometrostatics, *Phys. Rev.* 131 (1963).
- Y. Choquet-Bruhat, *General Relativity and the Einstein Equations*, Oxford University
  Press, 2009. Chapter VII.
- Y. Choquet-Bruhat, J. Isenberg and J. W. York, Einstein constraints on asymptotically Euclidean
  manifolds, *Phys. Rev. D* 61 (2000).
- Y. Choquet-Bruhat, J. Isenberg and D. Pollack, The constraint equations for the Einstein-scalar
  field system on compact manifolds, *Classical Quantum Gravity* 24 (2007).
- D. Christodoulou and N. Ó Murchadha, The boost problem in general relativity, *Comm. Math. Phys.*
  80 (1981).
- P. T. Chruściel and E. Delay, On mapping properties of the general relativistic constraints
  operator in weighted function spaces, with applications, *Mém. Soc. Math. Fr.* 94 (2003).
- J. Corvino, Scalar curvature deformation and a gluing construction for the Einstein constraint
  equations, *Comm. Math. Phys.* 214 (2000).
- J. Corvino and R. M. Schoen, On the asymptotics for the vacuum Einstein constraint equations,
  *J. Differential Geom.* 73 (2006).
- M. Holst, G. Nagy and G. Tsogtgerel, Rough solutions of the Einstein constraints on closed
  manifolds without near-CMC conditions, *Comm. Math. Phys.* 288 (2009).
- J. Isenberg, Constant mean curvature solutions of the Einstein constraint equations on closed
  manifolds, *Class. Quantum Grav.* 12 (1995).
- J. Isenberg and V. Moncrief, A set of nonconstant mean curvature solutions of the Einstein
  constraint equations on closed manifolds, *Class. Quantum Grav.* 13 (1996).
- A. Lichnerowicz, L'intégration des équations de la gravitation relativiste et le problème des
  n corps, *J. Math. Pures Appl.* 23 (1944).
- D. Maxwell, A class of solutions of the vacuum Einstein constraint equations with freely
  specified mean curvature, *Math. Res. Lett.* 16 (2009).
