# Roadmap: Scalar curvature and hyperbolic volume

**Summary.** On a closed hyperbolic three-manifold the hyperbolic metric has scalar curvature
`−6`, and among all Riemannian metrics with scalar curvature at least `−6` it has the least
volume. This is a consequence of Perelman's work on Ricci flow: the scale-invariant volume
`V_R(g) = vol(M, g) · (−R_min(g)/6)^(3/2)` does not increase along the flow with surgery, and in
the long run the flow sees the hyperbolic pieces of the geometric decomposition of `M`. In
general `V_R(g) ≥ v₃ ‖M‖` for every smooth metric `g` on a closed orientable three-manifold, where
`‖M‖` is Gromov's simplicial volume and `v₃ = 1.0149…` is the volume of the regular ideal
tetrahedron; by Soma's theorem `v₃ ‖M‖` is the total volume of the hyperbolic pieces.

This roadmap builds that inequality and pushes it to singular metrics. A metric with a corner
along a hypersurface is a pair of smooth metrics on the two sides inducing the same metric on
it; doubling a compact manifold across its boundary gives one. Following Miao and Bray, such a
metric whose two mean curvatures sum to a nonnegative function is a uniform limit of smooth
metrics whose scalar curvature is bounded below by a constant, and after a conformal correction
by `−6` when both sides have `R ≥ −6`. Miles Simon's Ricci–DeTurck flow from `C⁰` initial data
then flows the singular metric for a definite time, keeps the lower bound, and makes Perelman's
inequality available. The headline results are these.

- **Perelman's inequality.** For every smooth metric `g` on a closed orientable three-manifold,
  `V_R(g) ≥ v₃ ‖M‖`. On a closed hyperbolic `M`, a metric with `R ≥ −6` has volume at least the
  hyperbolic volume, with equality only for the hyperbolic metric; and the Yamabe invariant of
  `M` is `−6 vol(M)^(2/3)`.
- **Agol–Storm–Thurston.** A compact orientable three-manifold `X` with a smooth metric of scalar
  curvature at least `−6` and minimal boundary satisfies `vol(X) ≥ ½ v₃ ‖DX‖`, `DX` its double,
  with equality exactly when `X` is hyperbolic with totally geodesic boundary. So if `Σ` is a
  closed incompressible surface in a closed hyperbolic `M`, then
  `vol(M) ≥ ½ v₃ ‖D(M ∖∖ Σ)‖ ≥ −V₈ χ(guts(M ∖∖ Σ))`, `V₈ = 3.6638…` the volume of the regular
  ideal octahedron; and the convex core of a convex cocompact hyperbolic three-manifold has
  volume at least half `v₃` times the simplicial volume of its double (Bonahon's conjecture).
- **Gluing along acylindrical manifolds** (Agol–Storm–Thurston for closed `S`,
  Calegari–Freedman–Walker for `S` of finite type). Let `A` and `B` be pared acylindrical
  manifolds with the same horizontal boundary `S`, every component of `S` of negative Euler
  characteristic. Then the manifolds `AB`, `AA`, `BB` obtained by gluing along `S` carry
  complete hyperbolic metrics of finite volume, and `2 vol(AB) ≥ vol(AA) + vol(BB)`, with
  equality exactly when `S` is totally geodesic in `AB`. Consequently `vol(AB) ≥
  min(vol(AA), vol(BB))`, with equality only if the three volumes agree and `S` is totally
  geodesic.
- **Drilling** (Agol–Dunfield). Drilling a geodesic link of length `ℓ` with an embedded tube of
  radius `R` out of a hyperbolic `M` gives a manifold of volume at most
  `coth³(2R) (vol(M) + (π/2) ℓ tanh R tanh 2R)`.
- **Volume entropy rigidity** (Besson–Courtois–Gallot). If `f : M → N` is a map of nonzero degree
  from a closed `n`-manifold to a closed hyperbolic `n`-manifold, `n ≥ 3`, then every metric `g`
  on `M` has `h(g)ⁿ vol(M, g) ≥ |deg f| (n − 1)ⁿ vol(N)`, `h(g)` the volume entropy, with
  equality exactly when `f` is homotopic to a homothetic covering. In particular
  `Ric(g) ≥ −(n − 1) g` forces `vol(M, g) ≥ |deg f| vol(N)`.

The roadmap builds on four neighbours. SingularRicciFlows, with Poincare3D and RicciFlow, supplies
Ricci flow with surgery and its long-time behaviour, from which Perelman's inequality is
assembled here. MinimalSurfacesInThreeManifolds supplies the least-area surfaces, closed and
cusped, along which hyperbolic manifolds are cut, and the least-area orbifold surfaces in closed
hyperbolic orbifolds. GeometrizationAndItsConsequences supplies geometrization and hyperbolic
metrics with totally geodesic boundary, and GeometricTopology the simplicial volume, Mostow–Prasad
rigidity and hyperbolic volume. In return the gluing inequality is the volume term of
Calegari–Freedman–Walker's hyperbolic complexity in the PositivityOfUniversalPairings roadmap.

Layers 1–3 are the analysis of singular metrics: `C⁰` metrics and corners (Layer 1), smoothing
with scalar curvature control (Layer 2), and Simon's flow (Layer 3). Layer 4 is the simplicial
volume of three-manifolds, ending with Soma's theorem. Layer 5 proves Perelman's inequality, its
hyperbolic equality case and its extension to metrics with corners. Layer 6 draws the
topological consequences for scalar curvature on closed three-manifolds. Layer 7 proves the
Agol–Storm–Thurston inequality and its closed corollaries, Layer 8 the finite-volume case,
Calegari–Freedman–Walker's gluing theorem and the drilling bound, and Layer 9 the theorem of
Besson, Courtois and Gallot.

## Conventions

1. **Manifolds.** Manifolds are smooth, Hausdorff and second countable; a closed manifold is
   compact without boundary. Three-manifolds are modelled on `EuclideanSpace ℝ (Fin 3)`
   (`𝓡 3`), or on the half-space when they have boundary, as in MinimalSurfacesInThreeManifolds.
   Results stated for orientable manifolds extend to nonorientable ones through the orientation
   double cover where the statement says so.
2. **Curvature.** Curvature conventions are RicciFlow's: the unit sphere has sectional curvature
   `1`, so a hyperbolic metric (Tau Ceti `TauCeti.HyperbolicMetric`, sectional curvature `−1`) has
   `Ric = −2g` and scalar curvature `R = −6` in dimension three
   (`TauCeti.HyperbolicMetric.scalarCurvature_metric`). The scalar curvature of a smooth metric is
   Tau Ceti's `Bundle.ContMDiffRiemannianMetric.scalarCurvature`, the Ricci tensor
   `Bundle.ContMDiffRiemannianMetric.ricciTensor`. Ricci flow is `∂_t g = −2 Ric(g)`; the
   hyperbolic metric flows as `(1 + 4t) g`, with `R = −6/(1 + 4t)`.
3. **Mean curvature.** For a hypersurface `Σ` bounding a region `Ω`, `H(Σ, Ω)` is the trace of the
   second fundamental form with respect to the unit normal pointing **out of** `Ω`, the sign
   convention of Agol–Storm–Thurston (§4): the unit sphere bounding the unit ball has `H = 2`,
   and a horosphere bounding a horoball has `H = 2`. This is the negative of the inward
   convention of MinimalSurfacesInThreeManifolds (Conventions), with the same unaveraged
   normalization; statements consumed from there are translated. A minimal surface has `H = 0`
   in either convention.
4. **Volumes.** `vol(M, g)` is the total mass of Tau Ceti's `TauCeti.riemannianVolume`. `vol(M)` for
   a finite-volume hyperbolic `M` is its hyperbolic volume (GeometricTopology §§7.2–7.3; Tau Ceti
   `TauCeti.hypVolume` when `M` is closed). `v₃ = 3 Л(π/3) = 1.01494…` and
   `V₈ = 8 Л(π/4) = 3.66386…`, with Lobachevsky's function `Л(θ) = −∫₀^θ log |2 sin t| dt`.
5. **Perelman's volume.** For a smooth metric `g` on a compact manifold, `R_min(g)` is the minimum
   of its scalar curvature and `V_R(g) = vol(M, g) · (max(0, −R_min(g)/6))^(3/2)`. In dimension
   three `V_R` is invariant under constant rescaling, vanishes when `R_min ≥ 0`, and equals
   `vol(M, g)` when `R_min = −6`.
6. **Simplicial volume.** `‖M‖` is Tau Ceti's `TauCeti.HomologicalOrientation.simplicialVolume`,
   the `ℓ¹` seminorm of the real fundamental class of a closed oriented manifold; `‖M, ∂M‖` is the
   relative version of §4.1. For a compact orientable three-manifold `X` with nonempty boundary,
   `DX` is its double along `∂X`; for a disconnected closed manifold the simplicial volume is the
   sum over components.
7. **`C⁰` metrics.** A `C⁰` metric is a continuous section of the bundle of positive-definite
   symmetric bilinear forms on the tangent bundle (Simon, §1). It has a length metric, a volume
   measure computed in charts by the usual density, and is *complete* when that length metric is.
   `g_j → g` *uniformly* means `sup_x |g_j − g|_g → 0`; the identity is then
   `(1 + ε_j)`-bi-Lipschitz with `ε_j → 0`.
8. **Gluing notation** (Calegari–Freedman–Walker, §4.1). Let `S` be an oriented surface of finite
   type. A *pared pair* `(A, S)` is a pared acylindrical manifold `(Â, P)`
   (CharacteristicSubmanifoldsOfThreeManifolds §1.5) with an identification of the interior of
   `∂_h Â = ∂Â ∖ int P` with `S`; `A` denotes `Â` with the tori of `P` and the annuli of `P` removed
   and the horizontal boundary kept, the interior of `Â` together with `S`. For two pared pairs
   `(A, S)` and `(B, S)`, `AB = A ∪_S B̄` is the manifold obtained by gluing along `S` reversing the
   orientation of `B`, and `AA = A ∪_S Ā`, `BB = B ∪_S B̄` are the doubles. Each is the interior of a
   compact manifold with torus boundary, a union of the tori of `P` (the *free cusps*) and of tori
   made of annuli of `P` meeting `S` (the *transverse cusps*).

## Layer 1: `C⁰` metrics, corners and doubles

### 1.1 `C⁰` metrics and fair background metrics

Define `C⁰` metrics (Conventions 7), their length metric and volume, uniform convergence, and
**fairness** (Simon, Definition 1.1): a smooth complete metric `h` is `δ`-fair to a `C⁰` metric
`g` if `sup |Rm(h)| < ∞` and `δ⁻¹ h ≤ g ≤ δ h`. Prove:

- the length metric of a `C⁰` metric induces the manifold topology, and uniform convergence
  `g_j → g` makes the identity `(1 + ε_j)`-bi-Lipschitz between the length metrics;
- volume is continuous: if `g_j → g` uniformly on a set `U` of finite `g`-volume then
  `vol(U, g_j) → vol(U, g)`, and `vol(U, g′) ≤ δ^(n/2) vol(U, h)` when `δ⁻¹ h ≤ g′ ≤ δ h`;
- on a compact manifold every `C⁰` metric `g` has, for each `ε > 0`, a smooth metric that is
  `(1 + ε)`-fair to it (Simon, Remark 2: mollify in charts with a partition of unity); and if a
  `C⁰` metric is smooth with bounded curvature and derivatives of curvature outside a compact set,
  the same holds (Simon, Remark 4, with his Lemma 6.1);
- given a smooth complete `h` with `sup |Rm(h)| < ∞`, there is `h′` with `2δ`-fairness preserved
  and all covariant derivatives of `Rm(h′)` bounded (Simon, Remark 1, after Shi);
- **equivariance**: if a finite group `G` acts by diffeomorphisms preserving `g`, the background
  metric can be chosen `G`-invariant, by averaging over `G` and the previous item.

*Needs:* Mathlib `Bundle.RiemannianMetric`, `ContMDiffRiemannianMetric`, convolution and
partitions of unity; Tau Ceti `TauCeti.riemannianVolume`; RicciFlow §3.2 (Shi's estimates on
closed manifolds); Poincare3D §2.2 (localized Shi estimates).

**Checks.**
- *Fairness is not closeness.* On a flat torus, `h = 2 g` is `2`-fair to `g` but not
  `(1 + ε)`-fair for `ε < 1`: fairness bounds the metric ratio, not the difference.
- *Volume under bi-Lipschitz maps.* For `g′ = (1 + ε)² g` on a three-manifold, volumes scale by
  exactly `(1 + ε)³`, the bound of the second item with `δ = (1 + ε)²`.

### 1.2 Metrics with corners along a hypersurface

Let `M` be a manifold without boundary and `Σ ⊂ M` a closed embedded two-sided hypersurface
dividing a neighbourhood of `Σ` into sides `M₊`, `M₋` (`M ∖ Σ` need not be disconnected). A
**metric with a corner along `Σ`** (Miao, Definition 1; Agol–Storm–Thurston, §4, equations (1)
and (2)) is a pair of smooth metrics `g±` on `M±`, smooth up to `Σ`, inducing the same metric on
`Σ`; it defines a Lipschitz, hence `C⁰`, metric `g` on `M`. Define its **corner condition**
`H(Σ, M₊, g₊) + H(Σ, M₋, g₋) ≥ 0` pointwise (Conventions 3). Prove:

- in Gaussian normal coordinates `Σ × (−ε, ε)` for `g₋` and `g₊` glued along `Σ`, `g` is the
  continuous concatenation of two smooth families of metrics on `Σ`;
- the corner condition is invariant under isometries, constant rescaling of both sides, and
  passage to finite covers;
- if `g` is smooth across `Σ`, the corner condition holds with equality, the two mean curvatures
  being negatives of each other.

*Needs:* §1.1; MinimalSurfacesInThreeManifolds §1.1 (boundary mean curvature); Tau Ceti
`TauCeti.boundaryMeanCurvature`.

**Checks.**
- *Distributional reading* (Miao, §2). For a smooth metric, `R = 2K − (|A|² + H²) − 2 ∂_ν H` along
  a foliation by parallel hypersurfaces; across a corner, `−2 ∂_ν H` contributes the measure
  `2 (H(Σ, M₊) + H(Σ, M₋)) dA_Σ`, so the corner condition is distributional nonnegativity of the
  singular part of `R`.
- *Signs on the unit sphere.* Gluing the closed unit ball in `ℝ³` to the outside of another unit
  ball along their boundary spheres gives the smooth flat metric, and
  `H₊ + H₋ = 2 + (−2) = 0`: the outside region's outward normal points into the removed ball, so
  the sphere has mean curvature `−2` there. Gluing the outsides of two unit balls gives
  `H₊ + H₋ = −2 − 2 < 0`, and the corner condition fails; gluing two closed unit balls gives
  `2 + 2 > 0`, and it holds.

### 1.3 Doubles along minimal boundaries and the drilling model

Define the **double** `DX = X ∪_∂X X̄` of a compact manifold with boundary and its **doubled
metric**, the metric with a corner along `∂X` given by `g` on both sides, with reflection `τ` an
isometry of the length metric fixing `∂X`. Prove: the corner condition holds for the doubled
metric exactly when `H(∂X, X) ≥ 0` on `∂X`, so in particular when `∂X` is minimal; the doubled
metric is smooth across `∂X` exactly when `∂X` is totally geodesic.

Define the **drilling model** (Agol–Storm–Thurston, proof of Theorem 10.1): for a closed embedded
geodesic link `γ` in a hyperbolic three-manifold with an embedded open tube `C` of radius `R`
about it, the metric with a corner along `∂C` that is hyperbolic on `M ∖ C` and on the other
side a horocusp `T² × [0, ∞)` of curvature `−κ²`, `κ = coth 2R`, whose boundary horotorus is
isometric to `∂C`. Prove: `∂C` has mean curvature `κ = ½ (coth R + tanh R) = coth 2R` from the
tube, area `π ℓ sinh 2R`, and the tube has volume `π ℓ sinh² R`; the horocusp boundary has
mean curvature `κ` from the cusp and the cusp has volume `(2κ)⁻¹` times its boundary area; the
corner condition holds with equality.

*Needs:* §1.2; GeometricTopology §§7.1, 7.3.1 (cusps and horotori).

**Checks.**
- *Totally geodesic boundary.* For `X` hyperbolic with totally geodesic boundary, the doubled
  metric is the smooth hyperbolic metric of `DX`.
- *Arithmetic of the drilling model.* `κ³ (vol(M) − π ℓ sinh² R + (π ℓ/2) sinh 2R tanh 2R)
  = κ³ (vol(M) + (π/2) ℓ tanh R tanh 2R)`, since `sinh 2R tanh 2R / 2 − sinh² R =
  sinh² R (2 cosh² R/cosh 2R − 1) = tanh R tanh 2R /2` (Agol–Storm–Thurston, displayed computation
  in the proof of Theorem 10.1).

## Layer 2: smoothing corners with scalar curvature control

### 2.1 Miao's mollification

Prove (Miao, Proposition 3.1 and Corollary 3.1, in the generality of a compact two-sided
hypersurface `Σ` in an arbitrary manifold, which is how Agol–Storm–Thurston use it as their
Proposition 4.1): for a metric `g` with a corner along a compact `Σ`, there are `C²` metrics `g_δ`,
`0 < δ ≤ δ₀`, equal to `g` outside `Σ × (−δ/2, δ/2)`, converging uniformly to `g`, with
`R(g_δ) = O(1)` on `Σ × {δ²/100 < |t| ≤ δ/2}` and
`R(g_δ) = O(1) + (H(Σ, M₋) + H(Σ, M₊)) (100/δ²) φ(100 t/δ²)` on `Σ × [−δ²/100, δ²/100]`,
`φ ≥ 0` the mollifier and `O(1)` bounded independently of `δ` (Miao's displays (31) and (32),
written in the outward convention). Consequently, under the corner condition, `R(g_δ) ≥ S` for a
constant `S` independent of `δ`. Upgrade the `C²` metrics to smooth ones by a second
mollification that changes `R` by an arbitrarily small amount. The constants depend only on
bounds for `g±`, their derivatives up to order two near `Σ`, and the second fundamental forms.

*Needs:* §1.2; RiemannianGeometry R4 (Gaussian normal coordinates).

**Checks.**
- *Miao's application.* With `g₊` asymptotically flat and nonnegative scalar curvature on both
  sides, the smoothing plus Miao's conformal argument gives his positive mass theorem with
  corners (Miao, Theorem 1); this roadmap does not restate that theorem, which concerns
  asymptotically flat ends (PositiveMass).

### 2.2 Bray's reflection-symmetric plug

For the doubled metric of §1.3 with minimal `∂X`, construct Bray's smoothing (Bray 2001, §6, in
the form Calegari–Freedman–Walker use as display (5.3.1)): insert between `X` and `X̄` a plug
`∂X × [−δ, δ]` with metric `ḡ(t) + dt²`, where `ḡ` solves `∂_t ḡ_ij = 2 ḡ_ik h^k_j(·, t/δ)` with
`h` antisymmetric in `t`, interpolating between the second fundamental forms of the two sides, so
that the result is smooth and invariant under the reflection. Prove (Calegari–Freedman–Walker,
Lemma 5.8, which is the parallel of Agol–Storm–Thurston, Proposition 4.1): the plugged metrics
are `(1 + ε(δ))`-bi-Lipschitz to the doubled metric with `ε(δ) → 0`, have `R ≥ s` for a constant
`s` depending only on `R_min(g)` and on bounds for `|A|`, `|∇A|` and the curvature of `g` near
`∂X`, and have `|Rm| ≤ c(δ)` depending on the same bounds and `δ`. The construction commutes with
isometries of `X` and with finite covers. For a noncompact `X` of bounded geometry and with
`|A|`, `|∇A|` bounded the statement holds with the same uniformity.

*Needs:* §§1.3, 2.1; RiemannianGeometry R5a (second fundamental form and Gauss equation).

**Checks.**
- *Totally geodesic boundary.* When `A ≡ 0` the plug is the product `∂X × [−δ, δ]`, and for
  hyperbolic `X` the plugged metric has a flat-in-`t` slab, `R ≥ −6 + O(1)` uniformly; the
  bi-Lipschitz constant to the double tends to `1` while the volume grows by `2δ area(∂X)`.

### 2.3 Conformal correction to `R ≥ −6`

Prove (Agol–Storm–Thurston, Proposition 4.2, with Lemma 4.3 and Corollaries 4.4–4.5): let `g` be
a metric with a corner along a compact `Σ` in a closed three-manifold `M`, satisfying the corner
condition, with `R(g±) ≥ −6`, and let `g_δ` be smoothings as in §2.1 or §2.2 with `R(g_δ) ≥ S`
equal to `g` outside `Σ × (−δ, δ)`. Then there are smooth metrics `G_δ` converging uniformly to
`g` with `R(G_δ) ≥ −6`. Route (theirs): put `R_δ = S` on `Σ × (−δ/2, δ/2)`, smooth, supported in
`Σ × (−δ, δ)`, valued in `[S, 0]`; let `u_δ > 0` be the first eigenfunction of `−8Δ_δ + R_δ`
(RiemannianGeometry R5c), normalized by `∫ u_δ² = vol(M, g_δ)`, with eigenvalue `λ_δ < 0`;
Hölder, a uniform Sobolev constant (uniform because `g_δ → g` uniformly) and the volume of the
support give `∫ R_δ u_δ² → 0`, `∫ |∇u_δ|² → 0`, `λ_δ → 0`; the Poincaré inequality and the
De Giorgi–Nash–Moser sup bound for the divergence-form equation of `w_δ = u_δ − ū_δ` give
`u_δ → 1` uniformly (Gilbarg–Trudinger, Theorem 8.17, as cited there); then `u_δ⁴ g_δ` has
`R = u_δ⁻⁵ (−8Δ_δ + R(g_δ)) u_δ ≥ (−6 + λ_δ) u_δ⁻⁴`, and rescaling by factors tending to `1` gives
`G_δ`. The construction is invariant under any finite group of isometries of `g` preserving `Σ`
when the `g_δ` are, since the first eigenfunction is unique.

State and prove the family form used in Layer 8 (Calegari–Freedman–Walker, Lemma 5.9): if `g_k` are
corner metrics on closed manifolds `M_k` with smoothings `g_{δ,k}` whose lower bounds `S`, Sobolev
and Poincaré constants and the volume of the smoothing region tend to their limits uniformly in
`k` as `δ → 0`, then `G_{δ,k}` can be chosen with `R ≥ −6` and `G_{δ,k}` `(1 + ε(δ))`-bi-Lipschitz to
`g_k` with `ε(δ)` independent of `k`.

*Needs:* §§2.1–2.2; RiemannianGeometry R5c (principal eigenfunction of a Schrödinger operator);
Yamabe §0.1 (conformal change of scalar curvature, `R(u⁴g) = u⁻⁵ (−8Δu + R u)` in dimension
three); PDE Layer 8 (De Giorgi–Nash–Moser estimates).

**Checks.**
- *The conformal factor.* In dimension three the conformal Laplacian is `−8Δ + R`, matching
  Yamabe's `a₃ = 4 (3 − 1)/(3 − 2) = 8`.
- *No correction needed.* If `S ≥ −6` already, `G_δ = g_δ`.

## Layer 3: Ricci flow from `C⁰` initial data

### 3.1 The `h`-flow

For a smooth complete background `h` define the **`h`-flow** (Simon, (1.3) and (1.5); Hamilton's
dual Ricci–harmonic map flow): `∂_t g = −2 Ric(g) + L_{W} g`, `W^k = g^{ij} (Γ(g)^k_ij − Γ(h)^k_ij)`,
which is strictly parabolic and is the Ricci–DeTurck flow when `h = g(0)`. Prove: a smooth
solution on `[t₀, T]` with bounded curvature is pulled back from a Ricci flow by the diffeomorphisms
`φ_t` solving `∂_t φ_t = −W(g(t)) ∘ φ_t`, `φ_{t₀} = id`; on a closed manifold this is
RicciFlow §2.4's gauge. Geometric quantities invariant under diffeomorphisms (volume, `R_min`, `V_R`,
eigenvalues, the property of being Einstein) are the same for the two flows at each time.

*Needs:* RicciFlow §2.4 (DeTurck gauge); SingularRicciFlows §5.1 (harmonic map heat flow on
possibly noncompact manifolds).

**Checks.**
- *Constant multiples.* For `g(0) = c h` with `c` constant, `W = 0` and the `h`-flow is the Ricci
  flow (RicciFlow §2.4, Check on constant multiples).

### 3.2 Smooth initial data on complete manifolds

Prove Simon's estimates for smooth initial data (Simon, Theorem 2.3, Lemma 2.4, Theorems 3.1, 4.2,
4.3 and Lemma 5.1): there is `ε(n) > 0` such that if `h` is complete, `(1 + ε(n))`-fair to a
smooth complete `g₀`, with `|∇^j Rm(h)| ≤ k_j`, then the `h`-flow from `g₀` exists on `[0, T]` with
`T = T(n, k₀)`, `h` stays `(1 + 2ε)`-fair to `g(t)`, and `sup |∇^i g(t)|²_h ≤ c_i(n, k₀, …, k_i)/tⁱ`.
On a compact manifold by the Leray–Schauder fixed point (Simon, Theorem 3.1); on a noncompact
manifold by solving Dirichlet problems on an exhaustion and passing to the limit with the
interior estimates (Simon, Lemma 5.1).

*Needs:* §§1.1, 3.1; RicciFlow §§2.1–2.3 (parabolic Hölder spaces and quasilinear existence on
compact bundles), §3.2 (Shi's estimates); Poincare3D §2.2 (localized Shi estimates).

### 3.3 `C⁰` initial data

Prove (Simon, Theorem 1.1, proved as Theorem 5.2): if `g₀` is a complete `C⁰` metric and `h` is
complete and `(1 + ε(n))`-fair to `g₀`, there are `T = T(n, k₀) > 0` and a smooth solution
`g(t)`, `t ∈ (0, T]`, of the `h`-flow with `h` `(1 + 2ε)`-fair to every `g(t)`,
`sup |∇^i g(t)|² ≤ c_i/tⁱ`, and `g(t) → g₀` uniformly on every `Ω′ ⋐ Ω`, `Ω` any open set on which
`g₀` is continuous; on a compact manifold `g(t) → g₀` uniformly. The solution is a subsequential
limit of the flows from smooth `ᵃg₀ → g₀` uniformly (Simon's proof of Theorem 5.2).

*Needs:* §3.2.

**Checks.**
- *Smooth data.* If `g₀` is smooth, the flow of §3.2 is such a solution, and `g(t) → g₀` in
  `C^∞` as `t → 0` (Simon, Lemma 5.1; Agol–Storm–Thurston, Theorem 6.1 (4)).

### 3.4 Approximation, equivariance and scalar lower bounds

Prove (Agol–Storm–Thurston, Theorem 6.1 and Corollaries 6.2–6.3, in the following form, which also
gives Calegari–Freedman–Walker, Lemma 5.10): let `g` be a complete `C⁰` metric, `h` a background
`(1 + ε(n))`-fair to `g`, and `g_j` smooth complete metrics converging uniformly to `g` (so
eventually `(1 + 2ε)`-fair to `h`). Let `g_j(t)` be the `h`-flows from `g_j` on `[0, T]`. Then a
subsequence converges in `C^∞_loc(M × (0, T])` to an `h`-flow `g(t)` with `g(t) → g` as in §3.3.
Moreover:

- if `R(g_j) ≥ −6` for all `j` and the `g_j` are compact, then `R(g(t)) ≥ −6/(1 + 4t)` for
  `t ∈ (0, T]` (the scalar maximum principle on each `g_j(t)`, RicciFlow §4.2, the reaction term
  being `(2/3) R²`, and `C^∞_loc` convergence); the same holds on complete `g_j` with bounded
  curvature by the maximum principle for proper functions (SingularRicciFlows §4.1);
- if a finite group `G` acts isometrically on every `g_j` and on `h`, every `g_j(t)` and the limit
  `g(t)` are `G`-invariant (uniqueness of the flow of §3.2 for compact `M`; for the limit, by
  passing to the limit);
- if the `g_j` are pulled back from metrics on a quotient by a free isometric action of a finite
  group, so are the flows.

*Needs:* §§3.2–3.3; RicciFlow §§3.1, 4.2 (uniqueness and the scalar maximum principle on closed
manifolds); SingularRicciFlows §4.1 (maximum principle for proper functions).

**Checks.**
- *Hyperbolic data.* For `g_j = g` hyperbolic and `h = g`, `g(t) = (1 + 4t) g` and the lower bound
  `R = −6/(1 + 4t)` is attained everywhere.

## Layer 4: simplicial volume of three-manifolds

### 4.1 Relative simplicial volume

For a compact oriented `n`-manifold `M` with boundary define the **relative simplicial volume**
`‖M, ∂M‖` as the `ℓ¹` seminorm of the real relative fundamental class in `H_n(M, ∂M; ℝ)` (Gromov,
*Volume and bounded cohomology*, §0.2; Frigerio, *Bounded cohomology of discrete groups*, Chapter
7), extending Tau Ceti's `TauCeti.HomologicalOrientation.simplicialVolume`. Prove its basic
theory: invariance under homeomorphisms of pairs; `|deg f| ‖M, ∂M‖ ≤ ‖N, ∂N‖` for maps of pairs;
multiplicativity `‖M̃, ∂M̃‖ = d ‖M, ∂M‖` under finite `d`-sheeted covers (transfer for `≥`, lifting
for `≤`); vanishing in the presence of self-maps of degree at least two; and the sum over
components.

*Needs:* Tau Ceti `TauCeti.HomologicalOrientation.simplicialVolume`,
`TauCeti.HomologicalOrientation.abs_mul_simplicialVolume_le`,
`TauCeti.HomologicalOrientation.simplicialVolume_eq_zero_of_one_lt_abs`; AlgebraicTopology
(relative singular homology and fundamental classes).

**Checks.**
- *Spheres and `S² × S¹`.* `S³` and `S² × S¹` admit self-maps of degree `2`, so `‖S³‖ =
  ‖S² × S¹‖ = 0`; a spherical space form `S³/Γ` has `‖S³/Γ‖ = ‖S³‖/|Γ| = 0`.

### 4.2 Amenable vanishing; Seifert and graph manifolds

Prove Gromov's vanishing theorem through bounded cohomology (Gromov, §3; Frigerio, Chapters 3
and 7): the bounded cohomology of a group with real coefficients vanishes in positive degrees when
the group is amenable, the bounded cohomology of a space is that of its fundamental group
(Gromov's mapping theorem), and by the duality principle `‖M‖ = 0` for a closed manifold with
amenable fundamental group. Prove the relative form for three-manifolds: a compact orientable
Seifert fibred space, and more generally a graph manifold with incompressible torus boundary, has
`‖M, ∂M‖ = 0` (Gromov, §3; Soma 1981). Route for Seifert pieces: finite covers that are circle
bundles admit fibrewise self-coverings of every degree.

*Needs:* §4.1; GeometricTopology §7.2 (bounded cohomology of spaces and its duality principle);
AmenableGroups §1.4 (invariant means); GraphManifolds Layer 2 (graph manifolds and their pieces);
GeometricTopology §8.4 (Seifert fibred spaces).

**Checks.**
- *Nil and Sol.* Closed Nil and Sol manifolds have amenable (virtually solvable) fundamental
  group, so simplicial volume `0`.
- *`Σ_g × S¹`.* Seifert fibred with hyperbolic base, simplicial volume `0`, although `Σ_g` itself
  has `‖Σ_g‖ = 4g − 4`.

### 4.3 Gluing along tori and connected sums

Prove (Gromov, §3; Bucher, Burger, Frigerio, Iozzi, Pagliantini and Pozzetti, *Isometric
embeddings in bounded cohomology*, J. Topol. Anal. 6 (2014), the gluing theorems for boundary
components with amenable fundamental group; Kuessner):

- if a closed orientable three-manifold `M` is obtained from compact `M₁, …, M_k` by gluing along
  boundary tori, then `‖M‖ ≤ Σ ‖M_i, ∂M_i‖`;
- if moreover the gluing tori are incompressible in `M`, equality holds;
- the same for gluing along some boundary tori, leaving the others as boundary;
- `‖M # N‖ = ‖M‖ + ‖N‖` for closed orientable three-manifolds (Gromov, §3, connected sums in
  dimension at least three).

*Needs:* §§4.1–4.2.

**Checks.**
- *Compressible gluing.* Gluing two solid tori along their boundaries gives a lens space or
  `S² × S¹` or `S³`, all of simplicial volume `0 ≤ 0 + 0`; the equality case needs no
  incompressibility here, but for a hyperbolic knot exterior `K` glued to a solid torus along a
  hyperbolic Dehn filling slope, `‖K(s)‖ < ‖K, ∂K‖` (GeometricTopologyPartII §4.5): equality fails
  without incompressibility.

### 4.4 Relative proportionality

Prove: for a complete finite-volume hyperbolic three-manifold `N` with compact core `N̄`,
`v₃ ‖N̄, ∂N̄‖ = vol(N)` in the `ℓ¹` seminorm (Thurston, *The geometry and topology of
3-manifolds*, §6.5; Francaviglia, Frigerio and Martelli, *Stable complexity and simplicial volume
of manifolds*, J. Topol. 5 (2012), the relative proportionality theorem). Route:
GeometricTopology §7.3 proves the equality for the relative measure seminorm; prove that the relative measure and
`ℓ¹` seminorms agree on the relative fundamental class of a pair whose boundary has amenable
fundamental group, from §4.3's amenable-boundary isometric embedding in bounded cohomology and
GeometricTopology §7.2's absolute comparison.

*Needs:* §§4.1, 4.3; GeometricTopology §§7.2, 7.3.

**Checks.**
- *Figure-eight knot.* Its exterior has `‖N̄, ∂N̄‖ = 2`, from volume `2 v₃`.

### 4.5 Soma's theorem

Prove (Soma 1981; Thurston, §6.5): for a closed orientable three-manifold `M`, `v₃ ‖M‖` is the sum
of the volumes of the hyperbolic pieces of the geometric decompositions of the prime summands of
`M`. Route: §4.3's connected-sum formula and §4.1's vanishing for `S² × S¹` and spherical space
forms reduce to irreducible `M`; geometrization (GeometrizationAndItsConsequences §3.4) cuts `M`
along incompressible tori into Seifert fibred and finite-volume hyperbolic pieces; §4.3's
equality, §4.2's vanishing for Seifert pieces and §4.4 conclude. State also: for a compact
orientable three-manifold `X` with boundary, `v₃ ‖DX‖` is the sum of the volumes of the hyperbolic
pieces of the prime summands of `DX`; and for a pared acylindrical `(Â, P)` with `∂_h Â ≠ ∅`,
`v₃ ‖D_{∂_h} Â, ∂‖ = vol(AA)` in the notation of Conventions 8, `vol(AA)` twice the volume of the
hyperbolic metric with totally geodesic boundary.

*Needs:* §§4.1–4.4; GeometrizationAndItsConsequences §§3.4, 5.3; GeometricTopology §8.2 (prime
decomposition).

**Checks.**
- *Graph manifolds.* A closed graph manifold has `‖M‖ = 0`; a closed manifold with a hyperbolic
  JSJ piece has `‖M‖ > 0`.

## Layer 5: Perelman's volume inequality

### 5.1 Hamilton's monotonicity and the comparison profile

For a Ricci flow `g(t)` on a closed three-manifold prove:

- `R_min(t)` is nondecreasing whenever negative, and `R(0) ≥ −6` implies `R(t) ≥ −6/(1 + 4t)`
  (RicciFlow §4.2 with the reaction term `(2/3) R²`);
- `V_R(g(t))` is nonincreasing, and constant on an interval with `R_min < 0` only if `g(t)` is
  Einstein there (Hamilton, *Non-singular solutions of the Ricci flow on three-manifolds*, §2, as
  cited by Agol–Storm–Thurston, §§3, 7); from `d vol/dt = −∫ R`;
- **the comparison profile** (the roadmap's own formulation): if `R(g(0)) ≥ −6`, then
  `F(t) = vol(g(t)) (1 + 4t)^(−3/2)` satisfies
  `F(t₂) − F(t₁) = −∫_{t₁}^{t₂} (1 + 4s)^(−3/2) ∫_M (R + 6/(1 + 4s)) dV ds ≤ 0` with a nonnegative
  integrand, and `V_R(g(t)) ≤ F(t)`;
- **rigidity of the profile**: if `R(x, s) = −6/(1 + 4s)` for all `x` and all `s` in an interval,
  then `|Ric₀|² = 0` there (from `∂_s R = ΔR + 2|Ric₀|² + (2/3) R²`), so `g(s)` has constant
  curvature `−1/(1 + 4s)`. The same holds for an `h`-flow (§3.1), whose scalar curvature evolves
  with the extra term `W · ∇R`, which vanishes where `R` is spatially constant.

*Needs:* RicciFlow §§1.2, 4.1, 4.2 (variation formulas, curvature evolution, maximum
principle); §3.1.

**Checks.**
- *Hyperbolic metrics.* For `g` hyperbolic, `F(t) = vol(g)` for all `t`, and `V_R` is constant.

### 5.2 Monotonicity through surgery

Prove: for a Ricci flow with surgery from a normalized metric on a closed orientable
three-manifold (Poincare3D §7.2), `V_R` is nonincreasing in `t`, including across surgery times:
surgery does not decrease `R_min`, since it changes only regions of large positive scalar curvature
(Poincare3D §6.2), and does not increase volume (Poincare3D §7.2's volume accounting; discarded
components only lower it), so `V_R` of the post-surgery slice is at most that of the left limit
(Agol–Storm–Thurston, §3). The same holds for the singular Ricci flow of SingularRicciFlows §1.4 at
the times of §4.4 there.

*Needs:* §5.1; Poincare3D §§6.2, 7.2; SingularRicciFlows §§4.1, 4.2.

### 5.3 Perelman's inequality

Prove (Perelman; stated as Agol–Storm–Thurston, Theorem 3.1, for `V_R`): for every smooth metric
`g` on a closed orientable three-manifold, `V_R(g) ≥ v₃ ‖M‖`. Route (the assembly is the
roadmap's own, from Perelman's argument):

- by scale invariance assume `g` normalized (Poincare3D §1.3) and run the flow with surgery
  (Poincare3D §7.2); if it becomes extinct, `M` is a connected sum of spherical space forms and
  copies of `S² × S¹` (GeometrizationAndItsConsequences §2.1), so `‖M‖ = 0` by §§4.1, 4.3;
- otherwise, by Poincare3D §12.1's reconstruction from the finite surgery history before a late
  time (SingularRicciFlows §7.2 item 3: finitely many surgeries), `M` is the connected sum of the
  components of a late slice and of spherical space forms and copies of `S² × S¹`, so
  `‖M‖ = Σ ‖components‖` (§4.3);
- for large `t` the late slice contains the embedded hyperbolic pieces `f_t(Y_t)` of
  GeometrizationAndItsConsequences §3.2, `β(t)`-close to isometric for `t⁻¹ g_t` from truncated
  hyperbolic manifolds `H_i` of curvature `−1/4`, with incompressible boundary tori and graph
  manifold complement. Then `vol(g_t) ≥ (1 − o(1)) 8 t^(3/2) Σ vol(H_i)` (the `H_i` of curvature
  `−1/4` have eight times the hyperbolic volume), and on the thick part
  `R = −(3/2) t⁻¹ (1 + o(1))`, so `−R_min/6 ≥ (4t)⁻¹ (1 − o(1))`, and
  `V_R(g_t) ≥ (1 − o(1)) Σ vol(H_i)`, the `vol` on the right hyperbolic of curvature `−1`;
- §4.3's subadditivity, §4.2's vanishing for the graph-manifold part and §4.4 give
  `v₃ ‖component‖ ≤ Σ vol(H_i)` over the pieces in it; §5.2's monotonicity concludes.

*Needs:* §§4.1–4.4, 5.1, 5.2; Poincare3D §§1.3, 7.2, 12.1; SingularRicciFlows §7.2;
GeometrizationAndItsConsequences §§2.1, 3.2.

**Checks.**
- *Positive scalar curvature.* If `R_min(g) ≥ 0` then `V_R(g) = 0`, so the inequality says
  `‖M‖ = 0`: consistent with SingularRicciFlows §7.2 item 1 (such `M` is a connected sum of
  spherical space forms and `S² × S¹`) and §4.1.
- *Hyperbolic metrics.* For `g` hyperbolic, `V_R(g) = vol(M) = v₃ ‖M‖` (GeometricTopology §7.2):
  the inequality is sharp.

### 5.4 Hyperbolic manifolds: equality and rigidity

Prove, for a closed hyperbolic three-manifold `M` and a smooth metric `g` (orientable or not, by
passing to the orientation double cover, which doubles both sides):

- `V_R(g) ≥ vol(M)` (§5.3 and GeometricTopology §7.2's proportionality);
- if `R(g) ≥ −6` then `vol(M, g) ≥ vol(M)`, with equality exactly when `g` has constant curvature
  `−1`. Route for equality: by §5.1 the profile `F` of the flow from `g` is constant on `(0, ∞)`
  bounded below by `vol(M)` through `V_R ≤ F`; rigidity of the profile makes `g(s)` hyperbolic for
  every `s > 0`, and smooth convergence as `s → 0` makes `g` hyperbolic;
- a closed hyperbolic three-manifold carries no metric with `R ≥ 0` (rescale: `R ≥ 0 ≥ −6 c` for
  every `c > 0` would give arbitrarily small volume with `R ≥ −6`).

*Needs:* §§5.1, 5.3; GeometricTopology §7.2; Tau Ceti `TauCeti.hypVolume`,
`TauCeti.HyperbolicMetric.scalarCurvature_metric`.

**Checks.**
- *Ricci versus scalar.* The scalar hypothesis `R ≥ −6` is weaker than `Ric ≥ −2g`, the hypothesis
  of the Ricci form of the Besson–Courtois–Gallot inequality in dimension three, and both give
  the same conclusion.

### 5.5 Metrics with corners

Prove: let `g` be a metric with a corner along a compact `Σ` in a closed orientable three-manifold
`M`, satisfying the corner condition, with `R(g±) ≥ −6`. Then `vol(M, g) ≥ v₃ ‖M‖`
(Agol–Storm–Thurston, proof of Theorem 7.1). Route: §2.3 gives smooth `G_δ → g` uniformly with
`R ≥ −6`; §3.4 gives a limit flow `g(t)` with `R ≥ −6/(1 + 4t)`; for the approximating flows the
profiles satisfy `V_R(G_δ(t)) ≤ F_δ(t) ≤ vol(G_δ)`, and §§1.1, 3.4 pass this to the limit; §5.3
bounds `V_R(G_δ(t))` below.

Prove the **equality case for doubles** (the roadmap's own argument, replacing
Calegari–Freedman–Walker's Lemma 5.15, which asserts without proof that a non-hyperbolic `C⁰`
metric cannot become hyperbolic under the flow and appeals to analyticity): let `X` be compact
orientable with minimal boundary, `R ≥ −6`, `M = DX` with the doubled metric and reflection `τ`,
`M` hyperbolic, and `vol(M, g) = vol(M)`. Then `∂X` is totally geodesic and `X` is hyperbolic.
Route:

- choose `τ`-invariant smoothings and background (§§1.1, 2.2, 2.3); by Fatou on `K × [t₁, t]`,
  `K` compact, the limit profile has `R(x, s) = −6/(1 + 4s)` everywhere, so by §5.1 every `g(s)`
  is hyperbolic of curvature `−1/(1 + 4s)`, and `τ`-invariant (§3.4);
- the rescaled metrics `(1 + 4s)⁻¹ g(s)` are hyperbolic, converge uniformly to `g`, and by Mostow
  rigidity are all isometric to one hyperbolic metric `g_hyp`; Arzelà–Ascoli gives a
  distance-preserving homeomorphism `ψ : (M, d_g) → (M, d_{g_hyp})`;
- `ψ τ ψ⁻¹` is an isometric involution of `(M, g_hyp)`, so its fixed set `ψ(∂X)` is a totally
  geodesic surface; on the interior of `X`, where `g` is smooth, `ψ` is a smooth Riemannian
  isometry (the Myers–Steenrod theorem for distance-preserving maps between smooth Riemannian
  manifolds, PositiveScalarCurvature §2.1, in its local form, proved here); it extends smoothly
  to `∂X` (the boundary regularity of distance-preserving maps between Riemannian manifolds with
  smooth boundary, a target here, from the local form applied in the double of `ψ(X)` along its
  totally geodesic boundary), so the second fundamental form of `∂X` vanishes.

*Needs:* §§1.1, 1.3, 2.3, 3.4, 5.1, 5.3; PositiveScalarCurvature §2.1; GeometricTopology §7.2.

**Checks.**
- *Smooth corners.* If `g` is smooth across `Σ` the statement is §5.3 for the hyperbolic case and
  the corner plays no role.

## Layer 6: scalar curvature and the topology of closed three-manifolds

### 6.1 Nonnegative and positive scalar curvature

Prove:

- **Bourguignon's deformation** (Bourguignon; Kazdan–Warner): on a closed manifold, a metric with
  `R ≥ 0` that is not Ricci flat can be deformed to a metric of positive scalar curvature. Route:
  the Ricci flow for short time has `R > 0` somewhere and `R ≥ 0`, and the strong maximum
  principle gives `R > 0` everywhere unless `Ric ≡ 0` (RicciFlow §4.2);
- **the classification**: a closed orientable three-manifold admits a metric of positive scalar
  curvature exactly when it is a connected sum of spherical space forms and copies of `S² × S¹`
  (Schoen–Yau and Gromov–Lawson for the obstruction, Perelman for the classification). The
  "only if" is SingularRicciFlows §7.2 item 1; the "if": the round metrics on spherical space
  forms, the product metric on `S² × S¹`, and Gromov–Lawson connected sums
  (PositiveScalarCurvature §3.3);
- a closed orientable three-manifold admits a metric of nonnegative scalar curvature exactly
  when it admits one of positive scalar curvature or is flat; in the second case every metric of
  nonnegative scalar curvature on it is flat;
- **consequences**: a closed aspherical three-manifold admits no metric of positive scalar
  curvature; and `R_min(g) ≤ −6 (v₃ ‖M‖/vol(M, g))^(2/3)` for every metric on a closed orientable
  `M` with `‖M‖ > 0` (§5.3).

*Needs:* §5.3; SingularRicciFlows §7.2; PositiveScalarCurvature §3.3; RicciFlow §4.2;
GeometricTopology §8.1 (asphericity), §8.2 (prime decomposition).

**Checks.**
- *`T³`.* Flat, so it admits `R ≥ 0` but not `R > 0` (also PositiveMass §3.1's torus
  obstruction).
- *Weeks manifold.* Hyperbolic, so no metric with `R ≥ 0` (§5.4).
- *Aspherical without `‖M‖ > 0`.* `Σ_g × S¹` is aspherical, has simplicial volume `0`, and still
  admits no metric of positive scalar curvature: the third item of the consequences is not
  implied by the fourth.

### 6.2 The Yamabe invariant of a hyperbolic manifold

Prove (Anderson; Perelman): for a closed orientable three-manifold `M` with `‖M‖ > 0`, every
conformal class has Yamabe invariant `Y(M, [g]) ≤ −6 (v₃ ‖M‖)^(2/3)`, so
`σ(M) ≤ −6 (v₃ ‖M‖)^(2/3)`; for `M` closed hyperbolic, `σ(M) = −6 vol(M)^(2/3)`, attained by the
hyperbolic conformal class. Route: the Yamabe metric of a class with `Y < 0` (Yamabe §9.2,
unique) has constant `R` and volume `1`, so `Y = R` and `V_R = (−R/6)^(3/2) ≥ v₃ ‖M‖`; a class
with `Y ≥ 0` contains a metric with `R ≥ 0`, excluded by §6.1. For the hyperbolic metric the
unit-volume rescaling has constant `R = −6 vol(M)^(2/3)` and is the Yamabe metric of its class
(Yamabe §9.2).

*Needs:* §§5.3, 5.4, 6.1; Yamabe §§3.1, 9.2, 10.3.

**Checks.**
- *Sign.* `σ(M) < 0` for every closed hyperbolic `M`, consistent with §6.1's exclusion of
  `R ≥ 0`.

## Layer 7: the Agol–Storm–Thurston inequality, closed case

### 7.1 The main inequality

Prove (Agol–Storm–Thurston, Theorem 7.1): let `X` be a compact orientable three-manifold with a
smooth metric `g` of scalar curvature at least `−6` whose boundary is a (possibly disconnected)
minimal surface. Then `vol(X, g) ≥ ½ v₃ ‖DX‖`, with equality exactly when `g` has constant
curvature `−1` and `∂X` is totally geodesic. Route: §5.5 applied to the doubled metric (§1.3)
gives the inequality. In the equality case `‖DX‖ > 0`, since `vol(X, g) > 0`; the chain
`2 vol(X, g) ≥ V_R(G_δ(t)) ≥ v₃ ‖DX‖` of §5.5 is then an equality in the limit, so the profile of
the limit flow is constant and, by the rigidity of the profile (§5.1), every `g(s)` has constant
curvature `−1/(1 + 4s)`. So `DX` is hyperbolic, and §5.5's equality case applies.

*Needs:* §§1.3, 4.5, 5.5.

**Checks.**
- *Geodesic boundary.* If `X` is hyperbolic with totally geodesic boundary, `DX` is hyperbolic of
  volume `2 vol(X) = v₃ ‖DX‖`: equality.
- *Graph-manifold doubles.* If `DX` is a graph manifold, `‖DX‖ = 0` and the inequality is empty;
  equality would force `vol(X) = 0`, impossible, consistent with the equality case.

### 7.2 Guts and Miyamoto's inequality

Define, for a compact orientable irreducible `N` with incompressible boundary, its **guts**
(Agol–Storm–Thurston, Definition 2.1): the union of the components of `A_C` of
CharacteristicSubmanifoldsOfThreeManifolds §6.4's decomposition `N = A_F ∪ A_I ∪ A_C` that are
not solid tori, with `∂₁` their frontier annuli and tori; so `(guts, ∂₁)` is pared acylindrical.
Prove **Miyamoto's inequality** (Miyamoto, *Volumes of hyperbolic manifolds with geodesic
boundary*, Topology 33 (1994), the main theorem, in its pared form as used by
Agol–Storm–Thurston, §2): a pared acylindrical `(Â, P)` with `∂_h Â ≠ ∅` satisfies
`vol(Â ∖ P) ≥ −V₈ χ(Â)` for its hyperbolic metric with totally geodesic boundary
(GeometrizationAndItsConsequences §5.3), with equality exactly when it is a union of regular ideal
octahedra glued in the pattern of an ideal triangulation. Route: Miyamoto's proof.

Prove (Agol–Storm–Thurston, Corollary 2.2): for a closed hyperbolic `M` and a closed embedded
incompressible surface `Σ ⊂ M` other than a sphere, `vol(M) ≥ ½ v₃ ‖D(M ∖∖ Σ)‖ ≥ −V₈ χ(guts(M ∖∖ Σ))`.
Route: if `Σ` is isotopic to a least-area surface, cut along it and apply §7.1; otherwise
(MinimalSurfacesInThreeManifolds §8.5 item 3) `Σ` is the boundary of a regular neighbourhood of a
one-sided least-area surface `F`, and `M ∖∖ Σ` is `M ∖∖ F` together with a twisted `I`-bundle,
whose double has simplicial volume `0`, so apply §7.1 to `M ∖∖ F`. Then §4.5 and §4.3: `D(guts)`
consists of hyperbolic pieces of `D(M ∖∖ Σ)` and the rest of the double is a graph manifold, and
Miyamoto bounds `½ vol(D(guts))`.

*Needs:* §§4.3, 4.5, 7.1; CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 6.4;
GeometrizationAndItsConsequences §5.3; MinimalSurfacesInThreeManifolds §8.5.

**Checks.**
- *Fibroids.* If `vol(M) < V₈` then `guts(M ∖∖ Σ) = ∅` for every incompressible `Σ`, since
  `χ(guts) ≤ −1` when nonempty (Agol–Storm–Thurston, after Corollary 2.2).
- *Fibres.* For `Σ` a fibre of a fibration over the circle, `M ∖∖ Σ ≅ Σ × [0, 1]`, all `I`-bundle,
  guts empty, and the bound is `vol(M) ≥ 0`.

### 7.3 Compact convex cores

Prove (Agol–Storm–Thurston, Theorem 8.1; Bonahon's conjecture): for a complete hyperbolic
three-manifold `N` whose convex core `C_N` is compact, `vol(C_N) ≥ ½ v₃ ‖D C_N‖`, with equality
only if `C_N` has totally geodesic boundary. Route (theirs): compress `∂C_N` by Dehn's lemma to an
incompressible surface `S′` bounding `X′`, discard the components `C` of `X′` with `‖DC‖ = 0`
(leaving `‖DX″‖ = ‖DC_N‖` by §§4.3–4.5), realize `∂X″` by a least-area surface inside `C_N` using
the nearest-point retraction onto `C_N` as a barrier (MinimalSurfacesInThreeManifolds §8.3 in
the mean-convex ambient obtained from a neighbourhood of `C_N`), and apply §7.1; if `C_N` is not
totally geodesic its boundary is not minimal and the region is proper.

*Needs:* §§4.3–4.5, 7.1; MinimalSurfacesInThreeManifolds §§1.3, 8.3; GeometricTopology §8.3
(Dehn's lemma).

Convex cores, their boundaries and the nearest-point retraction are supplied by the
GeometricallyFiniteKleinianGroups roadmap (convex cores of geometrically finite Kleinian groups
and the Epstein–Marden retraction).

**Checks.**
- *Fuchsian groups.* For `N = ℍ³/Γ` with `Γ` cocompact Fuchsian, `C_N` is a totally geodesic
  surface of volume `0`, and `D C_N` is not a three-manifold; the theorem concerns convex cores
  with nonempty interior, which the compactness hypothesis is read to include.

### 7.4 Gluing along acylindrical manifolds: closed surfaces

Prove (Agol–Storm–Thurston, Corollary 11.2's inequality; Calegari–Freedman–Walker, Theorem 5.1 and
Remark 5.2, in corrected form): let `S` be a closed orientable surface each of whose components
has negative Euler characteristic, and `(A, S)`, `(B, S)` pared pairs with `P = ∅` (compact,
orientable, irreducible, atoroidal, acylindrical, with incompressible boundary `S`), every
component of `A` and `B` meeting `S`. Then `AB`, `AA`, `BB` are closed hyperbolic, and
`2 vol(AB) ≥ vol(AA) + vol(BB)`, with equality exactly when the least-area representative of `S`
in `AB` is totally geodesic, equivalently when the totally geodesic boundary metrics on `S` from
`A` and from `B` are isometric by an isometry isotopic to the identity. Consequently
`vol(AB) ≥ min(vol(AA), vol(BB))`, with equality only if `vol(AB) = vol(AA) = vol(BB)` and `S` is
totally geodesic.

Calegari–Freedman–Walker's Theorem 5.1 states the alternative as "`2 vol(AB) > vol(AA) + vol(BB)`
or else `vol(AB) = vol(AA) = vol(BB)` and `S` is totally geodesic". When `S` is totally geodesic,
`vol(AA) = 2 vol(A)` and `vol(BB) = 2 vol(B)` for the geodesic-boundary metrics, so equality holds
in the sum, while `vol(AA) = vol(BB)` needs `vol(A) = vol(B)`, which the hypotheses do not give.
The form above is the true statement, and its last sentence is what Calegari–Freedman–Walker's
Theorem 5.23 uses.

Route: `AB`, `AA` and `BB` are closed, irreducible
(CharacteristicSubmanifoldsOfThreeManifolds §3.1), atoroidal and not Seifert fibred (the argument of GeometrizationAndItsConsequences §5.3
for the double, which uses only that each side is acylindrical with incompressible boundary),
so hyperbolic by GeometrizationAndItsConsequences §3.5; `S` is isotopic in `AB` to a least-area
surface, not one-sided since both sides are acylindrical (MinimalSurfacesInThreeManifolds §8.5);
cut `AB` along it into `A′ ≅ A` and `B′ ≅ B`; apply §7.1 to `A′` and `B′`, where `D A′ ≅ AA` is
hyperbolic with `v₃ ‖AA‖ = vol(AA)`; sum. For the equivalent form of equality, the metrics with
totally geodesic boundary are those of GeometrizationAndItsConsequences §5.2, and Mostow rigidity
(GeometricTopology §7.2) identifies the glued metric with that of `AB`.

*Needs:* §7.1; CharacteristicSubmanifoldsOfThreeManifolds §3.1;
GeometrizationAndItsConsequences §§3.5, 5.2, 5.3; MinimalSurfacesInThreeManifolds §8.5; GeometricTopology §7.2.

**Checks.**
- *`B = A`.* Then `AB = AA`, `S` is totally geodesic by the symmetry, and equality holds.

## Layer 8: the finite-volume case

Throughout this layer `(A, S)` and `(B, S)` are pared pairs (Conventions 8) with every component of
`S` of negative Euler characteristic and every component of `Â` and `B̂` meeting `∂_h`.

### 8.1 The topology of the gluing

Prove: `AB`, `AA` and `BB` are interiors of compact orientable irreducible atoroidal manifolds with
torus boundary, not Seifert fibred, so they carry complete hyperbolic metrics of finite volume,
unique up to isometry; `S` is incompressible in `AB` and bounds no twisted `I`-bundle on either
side. Route: irreducibility by CharacteristicSubmanifoldsOfThreeManifolds §3.1; atoroidality and
not Seifert fibred by the argument of GeometrizationAndItsConsequences §5.3 for the double, which
uses only that each side is pared acylindrical and so applies to `AB`; hyperbolicity by
GeometrizationAndItsConsequences §4.2 (for `P = ∅` and closed `S`, §3.5); uniqueness by
Mostow–Prasad (GeometricTopology §7.3). Each transverse cusp torus `T` of `AB` meets `S` in an even
number of parallel essential curves, of one slope `μ_T`, the cores of the annuli of `P` on `T`.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 3.1;
GeometrizationAndItsConsequences §§3.5, 4.2, 5.3; GeometricTopology §7.3.

**Checks.**
- *Products are excluded.* For `S` a once-punctured torus and `A = B = S × [0, 1]`, `AB = S × S¹`
  is Seifert fibred; `S × [0, 1]` is not pared acylindrical
  (GeometrizationAndItsConsequences §5.3, Check on products), so it is excluded by the hypotheses.
- *Annuli to free cusps.* If `Â` had an essential annulus from a torus of `P` to `∂_h Â`, the
  double `AA` would contain an essential annulus joining two distinct cusps and could not be
  hyperbolic; such annuli are excluded by the annulus condition of a pared manifold
  (CharacteristicSubmanifoldsOfThreeManifolds §1.5), which Calegari–Freedman–Walker's
  "irreducible, atoroidal and acylindrical" must be read to include.

### 8.2 Orbifold fillings and least-area orbifold surfaces

Prove (Calegari–Freedman–Walker, the construction before Lemma 5.7, and Lemma 5.7): let `S` be
least area in `AB` (MinimalSurfacesInThreeManifolds §9.3, extension, applicable by §8.1). For
`k ≥ k₀` let `AB_k` be the hyperbolic orbifold obtained by filling each transverse cusp `T` along
`k μ_T` (cone angle `2π/k` along the core) and each free cusp along manifold slopes `s_k` leaving
every finite set, as supplied by the GeometricConvergenceOfHyperbolicManifolds roadmap (orbifold
Dehn filling and the convergence of fillings). `S` closes up to an orbifold surface `S_k` with
cone points of order `k`, separating `AB_k` into `A_k`, `B_k` (two-sided, not exchanged); its
preimage in a torsion-free finite-index normal subgroup cover (Selberg's lemma,
BallQuotientsAndComplexHyperbolicLattices §6.3) is two-sided with components bounding no twisted
`I`-bundle, so MinimalSurfacesInThreeManifolds §8.4 gives a least-area orbifold surface `S_k`
orthogonal to the cores. Then, after passing to a subsequence and possibly replacing `S` by another
least-area surface in its class, `AB_k → AB`, `S_k → S`, and the doubles `AA_k → AA`,
`BB_k → BB` in the pointed bi-Lipschitz sense on compact sets, with the volumes of the thin parts
tending to `0` uniformly. Route: GeometricConvergenceOfHyperbolicManifolds (bi-Lipschitz
convergence of fillings and their volumes); the curvature bound of
MinimalSurfacesInThreeManifolds §8.5 item 1, uniform in `k` in the manifold covers; and
MinimalSurfacesInThreeManifolds §7.5's limits.

*Needs:* §8.1; MinimalSurfacesInThreeManifolds §§7.5, 8.4, 8.5, 9.3;
BallQuotientsAndComplexHyperbolicLattices §6.3.

**Checks.**
- *Orbifold Euler characteristic.* For `k ≥ 2` the closed orbifold surface obtained from `S` by
  adding `c` cone points of order `k` has `χ = χ(S̄) − c + c/k = χ(S) + c/k < 0` for large `k`,
  `S̄` the closed surface obtained by filling the `c` punctures: it is hyperbolic, as a least-area
  orbifold surface in a hyperbolic orbifold must be.

### 8.3 Least-area surfaces in the cusps and background metrics

Prove Calegari–Freedman–Walker's **Sublemma 5.12**: for a quasi-Fuchsian least-area embedded
surface `S` in a complete cusped hyperbolic three-manifold and a component `S̃` of its preimage in
`ℍ³` asymptotic to a parabolic fixed point `p`, there is a totally geodesic plane `π` through `p`
with `B_t ∩ S̃` and `B_t ∩ π` at Hausdorff distance `o(e^(−t))` on horoballs `B_t` about `p`; and
two components of the preimage asymptotic to `p` have distinct osculating planes. Route (theirs):
the slab barrier from the limit set, Harnack for minimal graphs, periodicity under the parabolic
stabilizer for the convergence of the height, and cut-and-paste with the roundoff trick
(MinimalSurfacesInThreeManifolds §6.1) for distinctness; MinimalSurfacesInThreeManifolds §9.4
gives the asymptotics of each end, and this sublemma adds the distinctness of osculating planes.

Prove Calegari–Freedman–Walker's **Lemma 5.11**: for every `ε > 0` there are smooth metrics `h_k`
on `AA_k` and `h` on `AA`, `(1 + ε)`-fair to the doubled metrics, invariant under the reflection
and under the deck groups of the manifold covers of §8.2, with `|∇^m Rm|` bounded independently of
`k`. Route (theirs): mollify on the thick part; on the thin part of `AA` use the
`(1 + ε)`-bi-Lipschitz map, given by the sublemma, from the cusp of `AA` to the doubled hyperbolic
slab between the two osculating planes, which is smooth hyperbolic; on the thin parts of `AA_k`,
the slab between totally geodesic discs trapping the two sheets of `S_k` near the core; weld by a
convex combination. Consequently Simon's flow (§3.3) exists on `[0, T]` with `T` independent of
`k`.

*Needs:* §§1.1, 3.3, 8.2; MinimalSurfacesInThreeManifolds §§6.1, 9.4; GeometricTopology §7.3.1.

**Checks.**
- *Totally geodesic `S`.* If `S` is totally geodesic, `S̃` is a plane and is its own osculating
  plane at every cusp point, and the doubled metric is already smooth hyperbolic.

### 8.4 Uniform smoothing

Prove (Calegari–Freedman–Walker, Lemmas 5.8 and 5.9): Bray's plug (§2.2) on `AA_k` along `S_k`,
done equivariantly in the manifold covers, gives smooth orbifold metrics `AA_k^δ` that are
`(1 + ε(k, δ))`-bi-Lipschitz to `AA_k` with `R ≥ s(k)` and `|Rm| ≤ c(δ)` independent of `k`;
and §2.3's family form makes `R ≥ −6` with the bi-Lipschitz constants still uniform. The uniformity
in `k` of `|Rm|` comes from the universal curvature bound for stable minimal surfaces in
hyperbolic manifolds (MinimalSurfacesInThreeManifolds §8.5 item 1).

*Needs:* §§2.2, 2.3, 8.2; MinimalSurfacesInThreeManifolds §8.5.

### 8.5 Uniform flows, limits and volume convergence

Prove: for a diagonal sequence `δ(k) → 0`, the `h_k`-flows `g_k(t)` from `AA_k^{δ(k)}`
(computed in the manifold covers and descending) exist on `[0, T]` and converge in
`C^∞_loc(AA × (0, T])` to an `h`-flow `g(t)` on `AA` with `g(t) → g_AA` uniformly on compact sets,
`R(g(t)) ≥ −6/(1 + 4t)` and `g(t)` reflection invariant (§3.4, with the uniform constants of §8.3;
this is the content of Calegari–Freedman–Walker, Lemma 5.10). Prove **volume convergence**:
`vol(AA_k, g_k(t)) → vol(AA, g(t))` for every `t ∈ [0, T]`. Route (the roadmap's own): split into
a compact part, where the convergence is smooth, and the thin parts, whose `g_k(t)`-volume is at
most `(1 + 2ε)^(3/2)` times their `h_k`-volume by fairness (§1.1) and so is uniformly small
by §8.2.

*Needs:* §§1.1, 3.4, 8.2–8.4.

### 8.6 The finite-volume inequality

Prove the inequality part of the finite-volume Agol–Storm–Thurston theorem (Agol–Storm–Thurston,
Theorem 9.1, for the surfaces that the gluing setting provides): `2 vol(A) ≥ vol(AA)`, where
`vol(A)` is the volume of `A` cut from the hyperbolic `AB` along the least-area `S`, and so
`2 vol(AB) ≥ vol(AA) + vol(BB)`. Route: for each `k`, in a manifold cover `M_k` of degree `d_k` of
the closed hyperbolic orbifold `AA_k`, Perelman's inequality (§5.4) gives
`V_R(g_k(t)) ≥ vol_hyp(AA_k)` (both sides divided by `d_k`); `V_R(g_k(t)) ≤ F_k(t) ≤ vol(AA_k^δ)`
(§5.1); let `k → ∞` with §8.5 and the volume convergence of the hyperbolic fillings
(GeometricConvergenceOfHyperbolicManifolds).

Agol–Storm–Thurston's own route through truncated cusps with flat collars (their proof of Theorem
9.1, after their Theorem 8.2) is not used.

*Needs:* §§5.1, 5.4, 8.2, 8.5.

### 8.7 The gluing theorem with cusps

Prove (Calegari–Freedman–Walker, Theorem 5.5, with Remark 5.2, in the corrected form of §7.4): in
the setting of this layer, `AB`, `AA`, `BB` admit unique complete hyperbolic structures of finite
volume, and `2 vol(AB) ≥ vol(AA) + vol(BB)`, with equality exactly when `S` is totally geodesic in
`AB`, equivalently when the totally geodesic boundary metrics on `S` from `A` and from `B`
(GeometrizationAndItsConsequences §5.3) are isometric by an isometry isotopic to the identity.
Consequently `vol(AB) ≥ min(vol(AA), vol(BB))`, with equality only if the three volumes agree and
`S` is totally geodesic: the input of Calegari–Freedman–Walker's Theorem 5.23.

Route for strictness (the roadmap's own; it replaces Calegari–Freedman–Walker's maximum-principle
argument of Lemmas 5.14–5.20 and equation (5.3.2), whose final step applies Perelman's
monotonicity on the noncompact `AA` and leaves the passage to closed approximants unproved):
suppose `S` is not totally geodesic. For `t ∈ (0, T]`,
`F_k(t) = F_k(0) − ∫₀ᵗ (1 + 4s)^(−3/2) ∫_{AA_k} (R + 6/(1 + 4s))`, the integrand nonnegative; by
Fatou on `K × [t₁, t]`, `K ⊂ AA` compact, and §8.5,
`limsup F_k(t) ≤ vol(AA, g_AA) − η` with
`η = ∫_{t₁}^t (1 + 4s)^(−3/2) ∫_K (R + 6/(1 + 4s))`, which is positive for some `K` and `t₁`: otherwise
`R ≡ −6/(1 + 4s)` on `AA × (0, t]`, every `g(s)` is hyperbolic and reflection invariant (§5.1),
and §5.5's equality argument (Mostow–Prasad in place of Mostow, GeometricTopology §7.3) makes `S`
totally geodesic. Then §8.6's chain gives `vol(AA) ≤ vol(AA, g_AA) − η < 2 vol(A)`.

Calegari–Freedman–Walker remark that, by a hyperbolic Dehn filling argument, only strictness is
new beyond their Theorem 5.1; §8.6 is that argument.

*Needs:* §§5.1, 5.4, 5.5, 8.1, 8.5, 8.6; GeometricTopology §7.3;
GeometrizationAndItsConsequences §5.3.

**Checks.**
- *Thrice-punctured spheres.* If `S` is a thrice-punctured sphere, every proper minimal immersion
  of it is totally geodesic (MinimalSurfacesInThreeManifolds §9.4), so equality always holds:
  gluing along thrice-punctured spheres does not change the average volume, consistent with the
  rigidity of their hyperbolic structures (Adams).

### 8.8 Drilling

Prove (Agol–Storm–Thurston, Theorem 10.1, after Agol–Dunfield): let `M` be a closed hyperbolic
three-manifold, `γ ⊂ M` a closed geodesic link of total length `ℓ` with an embedded open tubular
neighbourhood of radius `R`, and suppose `M ∖ γ` carries a complete hyperbolic metric of finite
volume. Then `vol(M ∖ γ) ≤ coth³(2R) (vol(M) + (π/2) ℓ tanh R tanh 2R)`. Route: the drilling
model of §1.3 rescaled by `κ = coth 2R` has `R ≥ −6` on both sides, the corner condition with
equality, and volume the right-hand side; replace the horocusp by solid tori with hyperbolic
metrics of curvature `−κ²` filling along slopes `α_i` leaving every finite set, glued along
boundary tori isometric to `∂C` with mean curvatures summing to a nonnegative function (the
existence of these tubes, for large `i`, is the roadmap's own step, by matching the flat structure
and mean curvature of a rescaled hyperbolic tube to those of `∂C`, the defect tending to `0`);
apply §5.5 to the closed `M_{α_i}` and use the convergence of the hyperbolic fillings `M ∖ γ (α_i)`
to `M ∖ γ` with their volumes (GeometricConvergenceOfHyperbolicManifolds).

*Needs:* §§1.3, 5.5; GeometricTopology §§7.3, 7.3.1.

**Checks.**
- *Large tubes.* As `R → ∞`, `coth³(2R) → 1` and `tanh R tanh 2R → 1`, giving
  `vol(M ∖ γ) ≤ vol(M) + (π/2) ℓ (1 + o(1))`.

## Layer 9: volume entropy rigidity

Throughout this layer `n ≥ 3`, `(N, g₀)` is a closed connected hyperbolic `n`-manifold and `M` a
closed connected oriented `n`-manifold with a smooth metric `g`.

### 9.1 Volume entropy

Define the **volume entropy** `h(g) = lim_{r→∞} r⁻¹ log vol B̃(x, r)`, balls in the universal cover
with the lifted metric. Prove: the limit exists and is independent of `x` (Manning); it scales as
`h(c² g) = c⁻¹ h(g)`; it is the critical exponent of `∫_{M̃} e^(−s d(x, y)) dy`; `h(g₀) = n − 1`;
and `Ric(g) ≥ −(n − 1) g` implies `h(g) ≤ n − 1` (Bishop–Gromov, RiemannianGeometry R4).

*Needs:* RiemannianGeometry R4; GeometricTopology §7.1 (hyperbolic space and its volume growth).

**Checks.**
- *Flat tori.* `h = 0`, from polynomial volume growth.

### 9.2 Barycentres on the sphere at infinity

For a finite positive Borel measure `μ` on `∂ℍⁿ` without atoms of mass at least half, define its
**barycentre** as the unique minimum of `x ↦ ∫ B_θ(x) dμ(θ)`, `B_θ` the Busemann function at `θ`
normalized at a base point (Besson–Courtois–Gallot, *Minimal entropy and Mostow's rigidity
theorems*, Ergodic Theory Dynam. Systems 16 (1996)). Prove existence, uniqueness (strict convexity
of the Busemann functions along geodesics not ending at `θ`), equivariance under `Isom(ℍⁿ)`,
smooth dependence on smoothly varying measures, and the implicit-function identity
`∫ dB_θ|_x(·) dμ = 0` with its derivative.

*Needs:* GeometricTopology §7.1; Mathlib `MeasureTheory.Measure`.

### 9.3 The natural maps and the Jacobian estimate

Let `f : M → N` be continuous of nonzero degree, `f̃` a lift to universal covers, and for
`c > h(g)` define the **natural map** `F_c : M̃ → ℍⁿ`, `F_c(y)` the barycentre of
`σ_y^c = ∫_{M̃} e^(−c d(y, z)) P(f̃(z), θ) dz dθ`, `P` the Poisson kernel of `ℍⁿ`. Prove: `F_c` is
smooth and equivariant, descends to a map homotopic to `f`, and satisfies
`|Jac F_c| ≤ (c/(n − 1))ⁿ` pointwise, with equality forcing `dF_c` to be a homothety
(Besson–Courtois–Gallot 1996, the linear algebra lemma on `det(H)/det(K)^(1/2)` for positive
symmetric `H` of trace one and the Cauchy–Schwarz estimate of `dF_c`).

*Needs:* §§9.1, 9.2; DifferentialGeometry Layer 10 (degree).

### 9.4 The theorem and its corollaries

Prove (Besson–Courtois–Gallot, *Entropies et rigidités des espaces localement symétriques de
courbure strictement négative*, Geom. Funct. Anal. 5 (1995), for real hyperbolic targets):
`h(g)ⁿ vol(M, g) ≥ |deg f| (n − 1)ⁿ vol(N, g₀)`, with equality exactly when `f` is homotopic to a
Riemannian covering `(M, c² g) → (N, g₀)` for some constant `c > 0`. Route: integrate §9.3's
Jacobian bound, `|deg f| vol(N) ≤ ∫ |Jac F_c| ≤ (c/(n − 1))ⁿ vol(M, g)`, let `c → h(g)`; for
equality, the natural maps converge to a homothetic local isometry. Deduce:

- under `Ric(g) ≥ −(n − 1) g`, `vol(M, g) ≥ |deg f| vol(N, g₀)`; for `M = N` and `f = id`, the
  hyperbolic metric minimizes volume among metrics with `Ric ≥ −(n − 1) g`, uniquely;
- Mostow rigidity for closed hyperbolic manifolds of dimension `n ≥ 3` (a second proof, beside
  GeometricTopology §7.2's);
- the hyperbolic metric minimizes `h(g)ⁿ vol(g)` among all metrics on `N` (the minimal entropy
  theorem).

*Needs:* §§9.1–9.3; GeometricTopology §7.2.

**Checks.**
- *Dimension two.* In dimension two the inequality `h(g)² area(g) ≥ 2π |χ|` holds (Katok) but the
  equality case allows every hyperbolic metric, so rigidity fails: `n ≥ 3` is needed.

## Downstream consumers

- **PositivityOfUniversalPairings**: Calegari–Freedman–Walker's Theorem 5.23 (the `c_h` lemma)
  uses §7.4 and §8.7 in their consequence `vol(AB) ≥ min(vol(AA), vol(BB))` with its equality case,
  together with its own Lemma 5.4.

## Scope and ownership

This roadmap owns: `C⁰` metrics, fairness, metrics with corners along a hypersurface, doubles and
the drilling model (Layer 1); Miao's and Bray's smoothings and the conformal correction to
`R ≥ −6` (Layer 2); the `h`-flow and Simon's existence theorems for smooth and `C⁰` initial data
on complete manifolds, with the approximation, equivariance and scalar lower bounds (Layer 3); the
relative simplicial volume, Gromov's amenable vanishing, the gluing and connected-sum formulas,
relative proportionality in the `ℓ¹` seminorm and Soma's theorem (Layer 4); Perelman's
volume inequality, its monotonicity through surgery, the hyperbolic equality case and the
extension to corners (Layer 5); the classification of closed three-manifolds with positive and
with nonnegative scalar curvature and the Yamabe invariant of hyperbolic three-manifolds
(Layer 6); the Agol–Storm–Thurston inequality and its closed corollaries, Miyamoto's inequality,
guts and Bonahon's conjecture for compact convex cores, and the closed gluing inequality (Layer 7);
the finite-volume gluing theorem of Calegari–Freedman–Walker, all of their §5.3 (Theorem 5.5,
Theorem 5.6's use, Lemmas 5.7–5.20, Sublemma 5.12), and the drilling bound (Layer 8); the theorem of
Besson, Courtois and Gallot for real hyperbolic targets (Layer 9).

It does not own:

- Ricci flow on closed manifolds and its estimates (RicciFlow), Ricci flow with surgery
  (Poincare3D), singular Ricci flows and the long-time behaviour of the flow (SingularRicciFlows),
  and the thick–thin structure of late slices (GeometrizationAndItsConsequences §3.2);
- the existence and regularity of least-area surfaces, closed, cusped and orbifold, and the
  asymptotics of minimal ends in cusps (MinimalSurfacesInThreeManifolds); Calegari–Freedman–Walker's
  Sublemma 5.12 is owned here;
- geometrization, hyperbolization with cusps and with totally geodesic boundary
  (GeometrizationAndItsConsequences); the simplicial volume of closed manifolds, Mostow–Prasad
  rigidity and proportionality in the measure seminorm (GeometricTopology); orbifold Dehn filling
  and convergence of fillings (GeometricConvergenceOfHyperbolicManifolds); convex cores
  (GeometricallyFiniteKleinianGroups); the characteristic submanifold
  (CharacteristicSubmanifoldsOfThreeManifolds);
- the positive mass theorem and its corner version (PositiveMass), the Yamabe problem (Yamabe),
  Gromov–Lawson surgery and the index obstruction (PositiveScalarCurvature);
- Calegari–Freedman–Walker's Lemma 5.4 and Theorem 5.23 (PositivityOfUniversalPairings);
- Perelman's `λ`-invariant and `V_λ` (Agol–Storm–Thurston, §5), the Riemannian Penrose inequality,
  Besson–Courtois–Gallot for complex, quaternionic and octonionic hyperbolic targets, volume
  bounds for alternating link complements and the numerical lower bound for the minimal volume
  of a closed hyperbolic three-manifold (Agol–Storm–Thurston, Theorem 2.3 and Corollary 10.2),
  and the finite-volume theorem for minimal boundaries that are not gluing surfaces
  (Agol–Storm–Thurston, Conjecture 12.3): these are not treated in this family.

## Exact supplier contracts

### From Mathlib

`Bundle.RiemannianMetric`, `Bundle.ContMDiffRiemannianMetric`, `IsManifold`, `ModelWithCorners`,
`𝓡`, smooth partitions of unity, convolution (`MeasureTheory.convolution`), `intervalIntegral`,
`MeasureTheory.Measure`, Arzelà–Ascoli (`BoundedContinuousFunction.arzela_ascoli`),
`IsCoveringMap`, `FundamentalGroup`.

### From Tau Ceti

`TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic`, `TauCeti.hypVolume`,
`TauCeti.HyperbolicMetric.scalarCurvature_metric`, `TauCeti.riemannianVolume`,
`TauCeti.riemannianTotalVolume`, `Bundle.ContMDiffRiemannianMetric.scalarCurvature`,
`Bundle.ContMDiffRiemannianMetric.ricciTensor`,
`Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor`,
`TauCeti.HomologicalOrientation.simplicialVolume` with `abs_mul_simplicialVolume_le`,
`simplicialVolume_eq_zero_of_one_lt_abs`, `simplicialVolume_eq_of_homotopyEquiv`,
`TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.boundaryMeanCurvature`,
`TauCeti.IsClosedConnectedThreeManifold`.

### From TauCetiRoadmap.RicciFlow

Uses §1.2 (variation formulas), §§2.1–2.4 (parabolic theory and DeTurck gauge), §§3.1–3.2 (maximal
flows, uniqueness, Shi's estimates), §§4.1–4.2 (curvature evolution, scalar maximum principle).

### From TauCetiRoadmap.Poincare3D

Uses §1.3 (normalized metrics), §2.2 (localized Shi estimates), §6.2 (surgery happens where `R` is
large), §7.2 (global surgery flow and volume accounting), §12.1 (reconstruction from a finite
surgery history).

### From TauCetiRoadmap.SingularRicciFlows

Uses §1.4 (singular Ricci flows), §4.1 (maximum principle for proper functions), §4.2 (volume), §5.1
(harmonic map heat flow on noncompact manifolds), §7.2 items 1 and 3 (positive scalar curvature
and finiteness of surgeries).

### From TauCetiRoadmap.RiemannianGeometry

R4 (normal coordinates, Bishop–Gromov), R5a (second fundamental form, Gauss equation), R5c
(principal eigenfunction of a Schrödinger operator on a compact manifold).

### From TauCetiRoadmap.GeometricTopology

Uses §7.1 (hyperbolic space, its isometries and volume), §7.2 (simplicial volume, proportionality,
bounded cohomology duality, Mostow rigidity), §7.3 (finite-volume hyperbolic manifolds,
Mostow–Prasad, relative measure proportionality), §7.3.1 (cusps), §8.1 (asphericity), §8.2
(prime decomposition), §8.3 (Dehn's lemma), §8.4 (Seifert fibred spaces).

### From TauCetiRoadmap.GeometricTopologyPartII (pull request 3784)

Uses §4.5 (volumes of fillings).

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds (pull request 7158)

Uses §1.1 (boundary mean curvature), §1.3 (mean-convex confinement), §6.1 (exchange and
roundoff), §7.5 (limits of least-area surfaces), §8.3 (Hass–Scott in mean-convex ambients), §8.4 (least-area
orbifold surfaces in closed hyperbolic orbifolds, two-sided case), §8.5 (curvature bound and
least-area incompressible surfaces in closed hyperbolic manifolds), §9.3 (properly embedded
least-area surfaces bounding no twisted `I`-bundle), §9.4 (ends in cusps).

### From TauCetiRoadmap.GeometrizationAndItsConsequences (pull request 7213)

Uses §2.1 (extinction gives connected sums), §3.2 (thick–thin decomposition of late slices), §3.4
(geometrization), §3.5 (closed hyperbolization), §4.2 (hyperbolization with cusps), §5.2 (totally
geodesic boundary), §5.3 (the pared form and its atoroidality argument).

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds (pull request 7202)

Uses §1.5 (pared manifolds), §3.1 (gluing along incompressible surfaces), §6.4 (the characteristic
submanifold relative to an incompressible boundary).

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

By result: orbifold and manifold Dehn filling of several cusps at once with Kleinian holonomy for
large coefficients; pointed `(1 + ε)`-bi-Lipschitz convergence of the fillings to the cusped
manifold on balls, with the Margulis tubes about the short cores converging to the cusp tori; and
convergence of their volumes, with the volume outside large balls uniformly small.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

By result: the convex core of a geometrically finite Kleinian group, its boundary, and the
nearest-point retraction onto it.

### From other roadmaps on main

- Yamabe §0.1 (conformal change of scalar curvature), §3.1 (Yamabe invariant), §9.2 (uniqueness
  when `Y ≤ 0`), §10.3 (`σ(M)`).
- PositiveScalarCurvature §2.1 (Myers–Steenrod), §3.3 (connected sums of positive scalar
  curvature metrics).
- PositiveMass §3.1 (torus obstruction, for a Check).
- PDE Layer 8 (De Giorgi–Nash–Moser estimates).
- AmenableGroups §1.4 (invariant means).
- GraphManifolds Layer 2 (graph manifolds).
- BallQuotientsAndComplexHyperbolicLattices §6.3 (Selberg's lemma).
- DifferentialGeometry Layer 10 (Brouwer degree).
- MinimalSurfaces §7.5 (curvature estimate for stable surfaces), through
  MinimalSurfacesInThreeManifolds §8.5.

## References

- I. Agol, P. A. Storm and W. P. Thurston, *Lower bounds on volumes of hyperbolic Haken
  3-manifolds*, J. Amer. Math. Soc. 20 (2007), 1053–1077; arXiv:math/0506338 (Definition 2.1,
  Corollary 2.2, Theorem 3.1, Propositions 4.1–4.2, Lemma 4.3, Corollaries 4.4–4.5, Theorem 5.1,
  Theorem 6.1, Corollaries 6.2–6.3, Theorems 7.1, 8.1, 8.2, 9.1, 10.1, Corollary 11.2,
  Conjectures 12.1–12.3).
- D. Calegari, M. H. Freedman and K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208 (§4.1, Theorem 5.1, Remark
  5.2, Theorem 5.5, Theorem 5.6, Lemmas 5.7–5.11, Sublemma 5.12, Lemmas 5.14–5.20, equation
  (5.3.2), Theorem 5.23).
- P. Miao, *Positive mass theorem on manifolds admitting corners along a hypersurface*, Adv.
  Theor. Math. Phys. 6 (2002), 1163–1182; arXiv:math-ph/0212025 (Definition 1, Theorem 1, §2,
  Proposition 3.1, Corollary 3.1).
- M. Simon, *Deformation of C⁰ Riemannian metrics in the direction of their Ricci curvature*,
  Comm. Anal. Geom. 10 (2002), 1033–1074 (Definition 1.1, Remarks 1, 2, 4, Theorems 1.1, 2.3, 3.1,
  4.2, 4.3, 5.2, Lemmas 2.4, 5.1).
- H. L. Bray, *Proof of the Riemannian Penrose inequality using the positive mass theorem*, J.
  Differential Geom. 59 (2001), 177–267; arXiv:math/9911173 (§6, as used by
  Calegari–Freedman–Walker).
- R. S. Hamilton, *Non-singular solutions of the Ricci flow on three-manifolds*, Comm. Anal. Geom.
  7 (1999), 695–729.
- G. Perelman, *The entropy formula for the Ricci flow and its geometric applications*,
  arXiv:math/0211159; *Ricci flow with surgery on three-manifolds*, arXiv:math/0303109.
- M. Gromov, *Volume and bounded cohomology*, Publ. Math. IHÉS 56 (1982), 5–99.
- T. Soma, *The Gromov invariant of links*, Invent. Math. 64 (1981), 445–454.
- R. Frigerio, *Bounded cohomology of discrete groups*, Math. Surveys Monogr. 227, AMS (2017).
- M. Bucher, M. Burger, R. Frigerio, A. Iozzi, C. Pagliantini and M. B. Pozzetti, *Isometric
  embeddings in bounded cohomology*, J. Topol. Anal. 6 (2014), 1–25.
- S. Francaviglia, R. Frigerio and B. Martelli, *Stable complexity and simplicial volume of
  manifolds*, J. Topol. 5 (2012), 977–1010.
- W. P. Thurston, *The geometry and topology of three-manifolds*, Princeton lecture notes (§6.5).
- Y. Miyamoto, *Volumes of hyperbolic manifolds with geodesic boundary*, Topology 33 (1994),
  613–629.
- M. T. Anderson, *Canonical metrics on 3-manifolds and 4-manifolds*, Asian J. Math. 10 (2006),
  127–163.
- G. Besson, G. Courtois and S. Gallot, *Entropies et rigidités des espaces localement
  symétriques de courbure strictement négative*, Geom. Funct. Anal. 5 (1995), 731–799; *Minimal
  entropy and Mostow's rigidity theorems*, Ergodic Theory Dynam. Systems 16 (1996), 623–649.
- A. Manning, *Topological entropy for geodesic flows*, Ann. of Math. 110 (1979), 567–573.
- J.-P. Bourguignon, *Une stratification de l'espace des structures riemanniennes*, Compositio
  Math. 30 (1975), 1–41.
- R. Schoen and S.-T. Yau, *Existence of incompressible minimal surfaces and the topology of
  three-dimensional manifolds with nonnegative scalar curvature*, Ann. of Math. 110 (1979),
  127–142.
- M. Gromov and H. B. Lawson, *Spin and scalar curvature in the presence of a fundamental group I*,
  Ann. of Math. 111 (1980), 209–230.
