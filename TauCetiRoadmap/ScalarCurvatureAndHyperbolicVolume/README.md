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
it; doubling a compact manifold across its boundary gives one. Following Miao, such a metric
whose two mean curvatures sum to a nonnegative function is a uniform limit of smooth metrics
whose scalar curvature is bounded below by a constant, and, after a conformal correction, by `−6`
when both sides have `R ≥ −6`. Perelman's inequality for the smooth approximants then gives every
volume inequality of the roadmap. Miles Simon's Ricci–DeTurck flow from `C⁰` initial data is
used only for the equality cases: it flows the singular metric for a definite time, keeps the
lower bound, and turns a metric that is not hyperbolic into a definite loss of volume. Cusps are
closed up by warping them into flat collars and doubling, a construction of Leeb that keeps the
sectional curvature between `−1 − ε` and `0`. The headline results are these.

- **Perelman's inequality.** For every smooth metric `g` on a closed orientable three-manifold,
  `V_R(g) ≥ v₃ ‖M‖`. On a closed hyperbolic `M`, a metric with `R ≥ −6` has volume at least the
  hyperbolic volume, with equality only for the hyperbolic metric; and the Yamabe invariant of
  `M` is `−6 vol(M)^(2/3)`.
- **Agol–Storm–Thurston.** A compact orientable three-manifold `X` with a smooth metric of scalar
  curvature at least `−6` and minimal boundary satisfies `vol(X) ≥ ½ v₃ ‖DX‖`, `DX` its double,
  with equality exactly when `X` is hyperbolic with totally geodesic boundary. If `Σ` is a
  properly embedded two-sided incompressible surface, with no sphere, disc, annulus or torus
  components, in a complete orientable hyperbolic three-manifold `N` of finite volume, then
  `vol(N) ≥ ½ v₃ ‖D(N ∖∖ Σ), ∂‖ ≥ −V₈ χ(guts(N ∖∖ Σ))`, `V₈ = 3.6638…` the volume of the regular
  ideal octahedron. The convex core of a geometrically finite hyperbolic three-manifold, if it
  has nonempty interior, has volume at least half `v₃` times the simplicial volume of its
  truncated double, with equality only if its boundary is totally geodesic (Bonahon's
  conjecture).
- **Gluing along acylindrical manifolds** (Agol–Storm–Thurston for closed `S`,
  Calegari–Freedman–Walker for `S` of finite type). Let `A` and `B` be pared acylindrical
  manifolds with the same horizontal boundary `S`, every component of `S` of negative Euler
  characteristic and every component of `A` and of `B` meeting `S`. Then the manifolds `AB`,
  `AA`, `BB` obtained by gluing along `S` carry complete hyperbolic metrics of finite volume,
  and `2 vol(AB) ≥ vol(AA) + vol(BB)`, with
  equality exactly when `S` is totally geodesic in `AB`. Consequently `vol(AB) ≥
  min(vol(AA), vol(BB))`, with equality only if the three volumes agree and `S` is totally
  geodesic.
- **Drilling** (Agol–Dunfield). Let `γ` be a closed geodesic link of total length `ℓ` with an
  embedded tube of radius `R` in a closed hyperbolic three-manifold `M`. If `M ∖ γ` carries a
  complete hyperbolic metric of finite volume, that volume is at most
  `coth³(2R) (vol(M) + (π/2) ℓ tanh R tanh 2R)`.
- **Positive mass with corners** (Miao). In dimension `3 ≤ n ≤ 7`, an asymptotically flat metric
  with a corner along the boundary of a compact domain whose exterior is `ℝⁿ` minus a ball, with
  nonnegative scalar curvature on both sides and the corner condition, has nonnegative mass, and
  positive mass if the corner condition is strict somewhere.
- **Volume entropy rigidity** (Besson–Courtois–Gallot). If `f : M → N` is a map of nonzero degree
  from a closed connected oriented `n`-manifold to a closed connected oriented hyperbolic
  `n`-manifold, `n ≥ 3`, then every metric `g` on `M` has
  `h(g)ⁿ vol(M, g) ≥ |deg f| (n − 1)ⁿ vol(N)`, `h(g)` the volume entropy, with
  equality exactly when `f` is homotopic to a homothetic covering. In particular
  `Ric(g) ≥ −(n − 1) g` forces `vol(M, g) ≥ |deg f| vol(N)`.

The roadmap builds on three neighbours. SingularRicciFlows, with Poincare3D and RicciFlow,
supplies Ricci flow with surgery and its long-time behaviour, from which Perelman's inequality is
assembled here. MinimalSurfacesInThreeManifolds supplies least-area surfaces in isotopy classes,
closed and in cusped hyperbolic manifolds, along which manifolds are cut, and the modified cusp
metrics used to close cusps. GeometricTopology supplies geometrization of closed manifolds, the
simplicial volume, Mostow–Prasad rigidity and hyperbolic volume. In return the gluing inequality
is the volume term of Calegari–Freedman–Walker's hyperbolic complexity in the
PositivityOfUniversalPairings roadmap.

Layer 0 states the three-manifold topology and the theory of Kleinian groups that the volume
theorems use: pared manifolds and gluing, the characteristic submanifold, geometrization and
hyperbolization with torus boundary and with totally geodesic boundary, and convex cores of
Kleinian groups. Layers 1–3 are the analysis of singular metrics: `C⁰` metrics, corners and the closing of cusps
(Layer 1), smoothing with scalar curvature control and Miao's positive mass theorem (Layer 2),
and Simon's flow (Layer 3). Layer 4 is the simplicial volume of three-manifolds, ending with
Soma's theorem. Layer 5 proves Perelman's inequality, its hyperbolic equality case and its
extension to metrics with corners. Layer 6 draws the topological consequences for scalar
curvature on closed three-manifolds. Layer 7 proves the Agol–Storm–Thurston inequality and its
consequences for closed manifolds and compact convex cores, Layer 8 the finite-volume theorems,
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
   second fundamental form (the sum of the principal curvatures) with respect to the unit normal
   pointing **out of** `Ω`, signed so that the unit sphere bounding the unit ball has `H = 2`, a
   horosphere bounding a horoball has `H = 2`, and every convex region has `H ≥ 0`. This is the
   sign convention of Agol–Storm–Thurston (§4); they normalize by `½`, so their values are half
   the values here. It agrees with MinimalSurfacesInThreeManifolds (Conventions), where
   `H = ⟨H⃗, ν_in⟩` with the same normalization, so mean-convexity hypotheses consumed from there
   are used unchanged. A minimal surface has `H = 0` in every convention.
4. **Volumes.** `vol(M, g)` is the total mass of Tau Ceti's `TauCeti.riemannianVolume`. `vol(M)` for
   a finite-volume hyperbolic `M` is its hyperbolic volume (GeometricTopology §§7.2–7.3; Tau Ceti
   `TauCeti.hypVolume` when `M` is closed). `v₃ = 3 Л(π/3) = 1.01494…` and
   `V₈ = 8 Л(π/4) = 3.66386…`, with Lobachevsky's function `Л(θ) = −∫₀^θ log |2 sin t| dt`.
   Lean names: `totalVolume` (the total volume of a smooth metric on a compact manifold),
   `lobachevsky`, `regularIdealTetrahedronVolume`.
5. **Perelman's volume.** For a smooth metric `g` on a compact manifold, `R_min(g)` is the minimum
   of its scalar curvature and `V_R(g) = vol(M, g) · (max(0, −R_min(g)/6))^(3/2)`. In dimension
   three `V_R` is invariant under constant rescaling, vanishes when `R_min ≥ 0`, equals
   `vol(M, g)` when `R_min = −6`, and is at most `vol(M, g)` when `R_min ≥ −6`. Lean names:
   `minScalarCurvature`, `perelmanVolume`.
6. **Simplicial volume.** `‖M‖` is Tau Ceti's `TauCeti.HomologicalOrientation.simplicialVolume`,
   the `ℓ¹` seminorm of the real fundamental class of a closed oriented manifold; `‖M, ∂M‖` is the
   relative version of §4.1. For a compact manifold `X` and a union `F` of components of a
   subsurface of `∂X`, `D_F X = X ∪_F X̄` is the double along `F`, and `DX` the double along all of
   `∂X`. For a disconnected manifold the simplicial volume is the sum over components.
7. **Cutting.** For a properly embedded two-sided surface `Σ` in a three-manifold `N`, `N ∖∖ Σ` is
   `N` cut along `Σ`, a manifold whose boundary contains two copies of `Σ`. When `N` is the
   interior of a compact `N̄` with torus boundary and `Σ` is the interior of a properly embedded
   surface in `N̄`, `D(N ∖∖ Σ)` is the double of `N̄ ∖∖ Σ` along the two copies of `Σ` only, a
   compact manifold with torus boundary, and `‖D(N ∖∖ Σ), ∂‖` its relative simplicial volume; this
   is Agol–Storm–Thurston's notation.
8. **`C⁰` metrics.** A `C⁰` metric is a continuous section of the bundle of positive-definite
   symmetric bilinear forms on the tangent bundle (Simon, §1). It has a length metric, a volume
   measure computed in charts by the usual density, and is *complete* when that length metric is.
   `g_j → g` *uniformly* means `sup_x |g_j − g|_g → 0`; the identity is then
   `(1 + ε_j)`-bi-Lipschitz with `ε_j → 0`.
9. **Cusp coordinates.** A cusp of a complete hyperbolic three-manifold is written, as in
   MinimalSurfacesInThreeManifolds Layer 9, in upper half-space coordinates `(x, y, z)` as
   `{z ≥ 1/2}` modulo a lattice of horizontal translations (rank two) or modulo one horizontal
   translation (rank one), with metric `z⁻² (dx² + dy² + dz²)`; `T(z)` is the horospherical torus or
   annulus at height `z`. A *vertical* surface in a cusp is the image of a vertical plane
   `{ax + by = c}`; vertical surfaces are totally geodesic.
10. **Gluing notation** (Calegari–Freedman–Walker, §4.1). For a pared manifold `(Â, P)` (§0.1)
    put `∂_h Â = ∂Â ∖ int P`. Throughout, *pared acylindrical* is meant in Thurston's sense, as
    §0.1 defines it: `∂_h Â` is incompressible, and every `π₁`-injective map
    `(S¹ × [0, 1], S¹ × {0, 1}) → (Â, ∂_h Â)` is homotopic relative to the boundary into `∂Â`. The
    condition quantifies over maps, not over embedded annuli: `P₀ × [0, 1]`, `P₀` a pair of pants,
    contains no essential embedded annulus and is excluded (§8.5, Checks). Let `S` be an oriented
    surface of finite type. A *pared pair* `(A, S)` is a pared acylindrical manifold `(Â, P)` with an
    identification of the interior of `∂_h Â` with `S`; `A` denotes the interior of `Â` together
    with `S`. For two pared pairs `(A, S)` and `(B, S)`, `AB = A ∪_S B̄` is the manifold obtained
    by gluing along `S`
    reversing the orientation of `B`, and `AA = A ∪_S Ā`, `BB = B ∪_S B̄` are the doubles. Each is
    the interior of a compact manifold with torus boundary, a union of the tori of `P` (the *free
    cusps*) and of tori made of annuli of `P` meeting `S` (the *transverse cusps*).

## Layer 0: pared manifolds, characteristic submanifolds, hyperbolization and convex cores

This layer states the three-manifold topology and the theory of Kleinian groups that Layers 4, 7
and 8 use; each section names the roadmap and layer where it belongs. Three-manifolds here are
compact, connected and orientable unless a statement says otherwise, and surfaces in them are
properly embedded and two-sided. A connected surface other than a sphere or a disc is
*incompressible* when every embedded disc meeting it exactly in its boundary has boundary bounding
a disc in the surface (Hatcher's definition); by the loop theorem (GeometricTopology §8.1) this is
injectivity on `π₁`. A surface is incompressible when each component is, and a three-manifold is
*atoroidal* when every incompressible torus in it is `∂`-parallel.

### 0.1 Pared manifolds, gluing and boundary compression

A **pared manifold** `(M, P)` is an irreducible three-manifold `M` with a surface `P ⊂ ∂M`, a
disjoint union of incompressible annuli and tori containing every torus component of `∂M`, such
that every map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, P)` injective on `π₁` is homotopic relative to
the boundary into `P` (Thurston, *Hyperbolic structures on 3-manifolds I*, §7, conditions (a)–(d)
in the orientable three-dimensional case), and every subgroup of `π₁(M)` isomorphic to `ℤ²` is
conjugate into `π₁` of a component of `P`. Put `∂_h M = ∂M ∖ int P`. The pair is **pared
acylindrical** (Thurston, §7) when `∂_h M` is incompressible and every map
`(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂_h M)` injective on `π₁` is homotopic relative to the boundary
into `∂M`; this quantifies over maps, not over embedded annuli (§8.5, Checks). Prove:

- **gluing**: let `A` and `B` be irreducible, `F_A ⊂ ∂A` and `F_B ⊂ ∂B` compact subsurfaces whose
  components are incompressible in `A` and in `B`, and `φ : F_A → F_B` a homeomorphism. Then
  `X = A ∪_φ B` is irreducible, `π₁(A)` and `π₁(B)` inject into `π₁(X)`, and the image of `F_A` is
  incompressible in `X`. The same holds when two disjoint such subsurfaces of `∂A` are glued to
  each other;
- **cutting**: if `M` is irreducible and `S ⊂ int M` is a closed incompressible surface, every
  component `Y` of `M ∖∖ S` is irreducible, and the copies in `∂Y` of components of `S`, as well as
  every surface in `Y` that is incompressible in `M`, are incompressible in `Y`;
- **boundary compression** (Hatcher, *Notes on Basic 3-Manifold Topology*, Lemma 1.11): in an
  irreducible `M`, an incompressible surface whose boundary lies in torus components of `∂M` is
  `∂`-incompressible or a `∂`-parallel annulus;
- **homotopy and isotopy** (Waldhausen, *On irreducible 3-manifolds which are sufficiently
  large*, Ann. of Math. 87 (1968), §5): let `M` be irreducible and `F ⊂ M` a properly embedded
  incompressible surface with no sphere or disc component. If the inclusion of `F` is homotopic
  relative to `∂F` to a map into `∂M`, then each component `F₀` of `F` is *parallel into `∂M`*:
  some embedding of `F₀ × [0, 1]` in `M` is the inclusion on `F₀ × {0}` and maps
  `F₀ × {1} ∪ ∂F₀ × [0, 1]` into `∂M`.
  Let moreover `B ⊂ ∂M` be a compact subsurface such that the components of `B` and of the
  closure `B′` of `∂M ∖ B` are incompressible, and every disc in `M` whose boundary is an arc of
  `B` followed by an arc of `B′` has boundary bounding a disc in `∂M` (for `B = ∂M` this says
  that `∂M` is incompressible). Let `F` and a second such surface `G` have boundary in `B`, have
  no component parallel into `∂M`, and be `∂`-incompressible relative to `B`: no disc in `M` has
  boundary made of an arc essential in the surface and an arc of `B`. If the inclusions of `F`
  and `G` are homotopic as maps of pairs into `(M, B)` after a homeomorphism `F ≅ G`, then `F`
  and `G` are isotopic through properly embedded surfaces with boundary in `B`.

Route for the first two (the roadmap's own): an embedded sphere transverse to the gluing surface
meets it in circles; an innermost one bounds a disc on one side whose boundary, by
incompressibility, bounds a disc in the surface, and irreducibility of that side removes the
circle; a sphere missing the surface bounds a ball on its side. A sphere in `Y` bounds a ball in
`M`, which contains no component of `S`, a closed surface in a ball having trivial image in `π₁`.
Injectivity on `π₁` is van Kampen (Tau Ceti `TauCeti.isPushout_fundamentalGroup`) with the
injectivity of the factors of an amalgamated product and of the base of an HNN extension over
injective edge maps (Mathlib `Monoid.PushoutI.of_injective`, `HNNExtension.of_injective`). The
surfaces in `Y` are incompressible because their inclusions into `M` are injective on `π₁`. The
third item is Hatcher's proof, the fourth Waldhausen's. These statements belong in
CharacteristicSubmanifoldsOfThreeManifolds, Layers 1 to 3.

**Checks.**
- *Incompressibility is needed.* The double of a genus-two handlebody along its boundary is
  `(S² × S¹) # (S² × S¹)`, which is reducible: the boundary of the handlebody compresses.

*Needs:* GeometricTopology §8.1 (Dehn's lemma and the loop theorem); Tau Ceti
`TauCeti.isPushout_fundamentalGroup`; Mathlib `Monoid.PushoutI.of_injective`,
`HNNExtension.of_injective`.

### 0.2 The characteristic submanifold of a pared manifold

Let `(M, P)` be a pared manifold with `∂_h M` incompressible. A *Seifert pair* `(X, Φ)` is a
Seifert fibred three-manifold `X` with a union `Φ` of fibred annuli and tori in `∂X`; an *`I`-pair*
is an `I`-bundle `X` over a compact surface with `Φ` its `∂I`-subbundle. A map
`f : (X, Φ) → (M, ∂_h M)` of such a pair is *essential* when it is injective on `π₁` of each
component of `X`, no component is homotopic as a map of pairs into `∂M`, no component of `X` has
finite `π₁`, and every component with infinite cyclic `π₁` meets `Φ`. Prove (Jaco–Shalen,
*Seifert fibered spaces in 3-manifolds*, the characteristic pair theorem, p. 138, and the
canonical splitting of Chapter V, §4, as Aschenbrenner–Friedl–Wilton, before their Theorem 1.8,
and Neumann–Swarup, §4, cite them; Calegari–Freedman–Walker, Theorem 4.5 and the decomposition
stated before their Remark 4.21, when `P = ∅`):

- **the characteristic submanifold**: there is a compact submanifold `Σ ⊂ M`, unique up to an
  isotopy preserving `P` and `∂_h M`, whose components are Seifert pairs and `I`-pairs
  `(X, X ∩ ∂_h M)` and collars of torus components of `∂M`, whose frontier consists of annuli and
  tori, essential except for the inner boundaries of those collars, such that every essential map
  of a Seifert pair or an `I`-pair into `(M, ∂_h M)` is homotopic as a map of pairs into `Σ` (the
  *enclosing property*), and which is minimal up to isotopy with these properties;
- **the complementary pieces**: the closure of `M ∖ Σ` consists of product regions `E × [0, 1]`
  between two frontier components `E × {0}` and `E × {1}` of `Σ`, `E` an annulus or a torus, and
  of *simple pieces*. A simple piece `C`, with `∂_h C = C ∩ ∂_h M` and `P_C` the union of `C ∩ P`
  and of the frontier of `C` in `M`, is atoroidal and neither a Seifert pair nor an `I`-pair, and
  `(C, P_C)` is a pared manifold, pared acylindrical.

Route: Jaco–Shalen's construction of `Σ` along a hierarchy (GeometricTopology §8.3.1), with
Kneser–Haken finiteness (GeometricTopology §8.2) and their analysis of essential singular annuli
and tori, and uniqueness by the isotopy of homotopic essential annuli and tori (§0.1, homotopy
and isotopy, with `B = ∂_h M`, whose disc condition fails only when `M` is a solid torus, which
contains no essential annulus or torus); the essential frontier of `Σ` is, up to
isotopy and with parallel copies identified, the minimal family of essential annuli and tori that
cuts `M` into Seifert pairs, `I`-pairs and simple pieces (Neumann–Swarup, §4, for `P = ∅`). By the
minimality of `Σ`, a simple piece `C` is atoroidal, contains no essential embedded annulus with
boundary in `∂_h C`, and is neither a Seifert pair nor an `I`-pair, so its own characteristic
submanifold, for the pattern induced from `M`, consists of collars of torus components of `∂C`.
For the map-based condition, thicken a map `(S¹ × [0, 1], S¹ × {0, 1}) → (C, ∂_h C)` injective on
`π₁` to a map of the Seifert pair `(S¹ × [0, 1] × [0, 1], S¹ × {0, 1} × [0, 1])`. By the
enclosing property in `C`, an essential map of this pair would be homotopic, as a map of pairs,
into those collars, which do not meet `∂_h C`; so the map is not essential, hence homotopic as a
map of pairs into `∂C`, and since the tracks of its ends lie in `∂C` the cylinder is homotopic
relative to its boundary into `∂C`. This is where `C` not being an `I`-pair is used: `P₀ × [0, 1]`
with `P = ∂P₀ × [0, 1]`, `P₀` a pair of pants, is its own characteristic submanifold (Checks). This
section belongs in CharacteristicSubmanifoldsOfThreeManifolds, Layer 6.

**Checks.**
- *Products.* For `M = F × [0, 1]`, `F` closed of genus at least two, and `P = ∅`, `Σ = M` is a
  single `I`-pair and there is no simple piece.
- *Pair of pants.* For `M = P₀ × [0, 1]` and `P = ∂P₀ × [0, 1]`, `Σ = M` is an `I`-pair and there
  is no simple piece, although `M` contains no essential embedded annulus with boundary in
  `∂_h M = P₀ × {0, 1}`, every simple closed curve of `P₀` being peripheral.
- *Totally geodesic boundary.* For `M` hyperbolic with totally geodesic boundary of genus at least
  two and `P = ∅`, `Σ = ∅` and `M` is its own simple piece.

*Needs:* §0.1; GeometricTopology §§8.2, 8.3, 8.3.1, 8.4.

### 0.3 Geometrization and hyperbolization with torus boundary

Prove (Aschenbrenner–Friedl–Wilton, *3-manifold groups*, Theorem 1.14, the geometrization theorem
of Thurston and Perelman): let `N` be an irreducible three-manifold whose boundary is empty or a
union of tori. There is a finite family of disjoint incompressible tori in `int N` that cuts `N`
into pieces each of which is Seifert fibred or has interior carrying a complete hyperbolic metric
of finite volume, and such a family with the fewest tori is unique up to isotopy. Consequently, if `N` is
atoroidal and not Seifert fibred, `int N` carries a complete hyperbolic metric of finite volume
(`TauCeti.IsFiniteVolumeHyperbolic`), unique up to isometry, and a closed such `N` is
`TauCeti.IsHyperbolic`.

Route: for closed `N` this is GeometricTopology §8.6 (`TauCeti.GeometrizationConjecture`). For
nonempty boundary, a compressible boundary torus makes `N` a solid torus (the loop theorem and
irreducibility, GeometricTopology §8.1), which is Seifert fibred; otherwise the relative JSJ
theorem (GeometricTopology §8.5.1) cuts `N` into Seifert fibred and atoroidal pieces, and an
atoroidal piece that is not Seifert fibred, Haken since its boundary is nonempty and
incompressible, has finite-volume hyperbolic interior by Thurston's hyperbolization theorem for
Haken manifolds (Aschenbrenner–Friedl–Wilton, §1.5, before their Theorem 1.12). Uniqueness of a
least family follows from that of the JSJ tori (GeometricTopology §§8.5, 8.5.1). For the
consequence, a family with the fewest tori contains no `∂`-parallel torus, since removing one
merges a product `T² × [0, 1]` into the adjacent piece without changing that piece up to
homeomorphism; for atoroidal `N` it is therefore empty, and `N` is Seifert fibred or hyperbolic.
Uniqueness of the metric is Mostow–Prasad rigidity (GeometricTopology §7.3), and a hyperbolic
metric on a closed manifold has finite volume (Tau Ceti
`TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`). This section belongs in
GeometrizationAndItsConsequences, Layers 3 and 4.

**Checks.**
- *Seifert exceptions.* The solid torus and `T² × [0, 1]` are atoroidal and Seifert fibred, and
  neither interior is finite-volume hyperbolic: their fundamental groups `ℤ` and `ℤ²` have
  nontrivial centre, which that of a connected finite-volume hyperbolic three-manifold does not
  (GeometricTopology §7.3).

*Needs:* GeometricTopology §§7.3, 8.1, 8.5, 8.5.1, 8.6; Tau Ceti `TauCeti.GeometrizationConjecture`,
`TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.IsHyperbolic`,
`TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`.

### 0.4 Pared acylindrical manifolds: doubles and totally geodesic boundary

Let `(Â, P)` be a pared acylindrical manifold (§0.1) with `∂_h Â ≠ ∅`, and let `DÂ` be the double
of `Â` along `∂_h Â`. Prove (Thurston's hyperbolization
theorem for Haken manifolds, in the form of Calegari–Freedman–Walker, Remark 5.2, and its cusped
form, stated after their Theorem 5.5):

- every component of `∂_h Â` has negative Euler characteristic;
- `DÂ` is irreducible, `∂_h Â` is incompressible in it, its boundary is a union of tori (empty
  when `P = ∅`), and it is atoroidal and not Seifert fibred, so that its interior carries a
  complete hyperbolic metric of finite volume (§0.3);
- `Â ∖ P` carries a complete hyperbolic metric of finite volume with totally geodesic boundary
  `∂_h Â ∖ ∂P`, unique up to isometry, whose double is the metric of the previous item.

Route:

- a sphere component of `∂_h Â` would make `Â` a ball; `P` contains every torus of `∂Â`; a disc
  component would have its boundary on an annulus of `P`, which would then compress; an annulus
  component with its two boundary circles on distinct annuli of `P` is a cylinder injective on
  `π₁` with boundary in `P` that is not homotopic into `P`, and with both on one annulus `Q` of
  `P` its union with `Q` is a torus component of `∂Â` outside `P`;
- irreducibility and incompressibility are §0.1 (gluing). An incompressible torus in `DÂ` meeting
  `∂_h Â` in the fewest curves meets each copy of `Â` in incompressible annuli with boundary in
  `∂_h Â`, each homotopic relative to its boundary into `∂Â` by acylindricity, hence parallel into
  `∂Â` (§0.1, homotopy and isotopy). A parallelism into `∂_h Â`
  would lower the number of curves, so either the torus is parallel to the double of an annulus of
  `P`, a boundary torus of `DÂ`, or it misses `∂_h Â`; then it lies in one copy of `Â`, where the
  condition on `ℤ²` subgroups makes it homotopic into a torus of `P`, hence parallel to it (§0.1,
  homotopy and isotopy). If `DÂ` were
  Seifert fibred, `∂_h Â` would be horizontal (GeometricTopology §8.4) and `Â` an `I`-bundle over
  a component `F` of `∂_h Â`; the vertical cylinder over a closed curve of `F` not homotopic into
  `∂F`, which exists since `F` has negative Euler characteristic (a figure-eight curve when `F` is
  a pair of pants), would contradict acylindricity;
- Mostow–Prasad rigidity (GeometricTopology §7.3) makes the reflection of `DÂ` homotopic to an
  isometric involution `σ`. For a lift of a component of `∂_h Â`, the lift of the reflection that
  fixes it is an orientation-reversing isometric involution of `ℍ³` commuting with the infinite
  stabilizer of that lift, hence the reflection in a plane; so the fixed set of `σ` is a properly
  embedded totally geodesic surface homotopic to `∂_h Â`. Truncated at `σ`-invariant
  horospherical tori, it is isotopic to `∂_h Â` in `DÂ` (§0.1, homotopy and isotopy, with
  `B = ∂DÂ`: both surfaces are incompressible with no annulus component, so they are
  `∂`-incompressible by boundary compression, and no component is parallel into a boundary torus,
  an incompressible surface parallel into a torus being an annulus or a torus). Two such
  metrics double to hyperbolic metrics that are isometric by Mostow–Prasad
  through an isometry homotopic to the identity, which then commutes with the reflection.

This section belongs in GeometrizationAndItsConsequences, Layer 5.

**Checks.**
- *Products are excluded.* For `S` a once-punctured torus, `(S × [0, 1], ∂S × [0, 1])` is a pared
  manifold with fundamental group free of rank two, but for an essential simple closed curve `γ`
  of `S` the cylinder `γ × [0, 1]` is injective on `π₁`, has boundary in `∂_h = S × {0, 1}` and is
  not homotopic relative to the boundary into `∂(S × [0, 1])`; so the pair is not pared
  acylindrical, and its double along `∂_h` is `S × S¹`, Seifert fibred.

*Needs:* §§0.1, 0.3; GeometricTopology §§7.1, 7.3, 8.4.

### 0.5 Convex cores and geometric finiteness

Let `Γ` be a torsion-free Kleinian group, a discrete subgroup of `PSL(2, ℂ)` acting on `ℍ³` by
isometries (GeometricTopology §7.1), `Λ ⊂ Ĉ` its limit set, the set of accumulation points in `Ĉ`
of an orbit in `ℍ³`, and `N = ℍ³/Γ`. For a closed `A ⊂ Ĉ` with at least two points, `CH(A) ⊂ ℍ³` is the smallest
closed convex set containing every geodesic with both endpoints in `A`; when `Λ` has at least two
points, the **convex core** is `C_N = CH(Λ)/Γ ⊂ N`. Prove (Thurston, *The geometry and topology of
three-manifolds*, §§8.3–8.5):

- `CH(A)` is the intersection of the closed half-spaces of `ℍ³` whose closures in the closed ball
  contain `A`, and it has nonempty interior exactly when `A` does not lie in a round circle;
  through each boundary point of a closed convex subset of `ℍ³` passes a support plane;
- the nearest-point map `r : ℍ³ → K` onto a nonempty closed convex `K ⊂ ℍ³` is well defined,
  `1`-Lipschitz and commutes with the isometries preserving `K`, and moving each point along the
  geodesic to `r(x)` deforms `ℍ³` onto `K`; so `C_N` is a deformation retract of `N` (Thurston,
  §8.3, after Definition 8.3.5);
- when `Λ` does not lie in a round circle, `∂C_N` in its path metric is a complete hyperbolic
  surface (Thurston, Proposition 8.5.1), and the points of `∂C_N` that lie in the interior of no
  totally geodesic region of `∂C_N` form a geodesic lamination, the *bending lamination*
  (Thurston, §8.5), empty exactly when `∂C_N` is totally geodesic;
- every parabolic fixed point `ξ` has an open horoball `H_ξ`, with `γ H_ξ = H_{γξ}` for `γ ∈ Γ`
  and the `H_ξ` pairwise disjoint, and its stabilizer `Γ_ξ` is free abelian of rank one or two;
- `Γ` is **geometrically finite** when some `ε`-neighbourhood of `C_N` has finite volume
  (Thurston, Definition 8.4.1), equivalently when every point of `Λ` is a conical limit point or a
  bounded parabolic fixed point (Kapovich–Liu, *Geometric finiteness in negatively pinched
  Hadamard manifolds*, Theorem 1.4, after Bowditch), a parabolic fixed point `ξ` being *bounded*
  when `(Λ ∖ {ξ})/Γ_ξ` is compact (Kapovich–Liu, §1, p. 2). A parabolic fixed point is not a
  conical limit point, so every parabolic fixed point of a geometrically finite group is bounded.
  A parabolic fixed point at `∞` whose stabilizer is generated by `w ↦ w + 1` is bounded exactly
  when `Λ ∖ {∞}` lies in a strip `{a ≤ Im w ≤ b}`; at a parabolic fixed point whose stabilizer
  has rank two, `CH(Λ)` contains a horoball (Thurston, §8.4, p. 182).

Route: the half-space description from the convexity of half-spaces; the nearest-point map from
the strict convexity of the squared distance to a point and the convexity of `t ↦ d(γ(t), σ(t))`
for geodesics `γ`, `σ` (RealSemisimpleLieGroups §5.4); the horoballs from the Margulis lemma
(GeometricTopology §7.3), since parabolic elements with distinct fixed points generate a group
that is not virtually abelian and so do not both move a point by less than the Margulis constant;
the stabilizer is discrete and contains no loxodromic element, so it acts on `Ĉ ∖ {ξ} ≅ ℂ` as a
lattice of translations. A parabolic fixed point `ξ` is not conical because a geodesic ray
towards `ξ` eventually lies arbitrarily deep in `H_ξ`, which the orbit of a point outside the
horoballs never enters; the strip criterion holds because a closed subset of `ℂ` is compact modulo
`w ↦ w + 1` exactly when its imaginary parts are bounded. This section belongs in
GeometricallyFiniteKleinianGroups, Layers 3 and 4.

**Checks.**
- *Fuchsian groups.* For a cocompact Fuchsian `Γ ⊂ PSL(2, ℝ)`, `Λ` is the round circle
  `ℝ ∪ {∞}`, `CH(Λ)` is the vertical half-plane over `ℝ`, with empty interior, and the nearest-point
  map sends `(w, t)` to `(Re w, √(t² + (Im w)²))`.

*Needs:* GeometricTopology §§7.1, 7.3; RealSemisimpleLieGroups §5.4.

## Layer 1: `C⁰` metrics, corners and closing cusps

### 1.1 `C⁰` metrics and fair background metrics

Define `C⁰` metrics (Conventions 8), their length metric and volume, uniform convergence, and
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
- **Greene–Wu smoothing** (Greene–Wu, *`C^∞` approximations of convex, subharmonic, and
  plurisubharmonic functions*, Ann. Sci. ÉNS 12 (1979), §2 and Proposition 2.2, for strictly
  convex functions): on a Riemannian manifold, a continuous function `u` on an open set `U` that
  is strictly convex with a
  modulus, `∇²u ≥ c g` in the barrier sense with `c > 0` on a compact `K ⊂ U`, is, for every
  `ε > 0`, uniformly `ε`-close on `K` to a smooth function with `∇² ≥ (c/2) g` on `K`. Route:
  Riemannian convolution `u_r(x) = ∫ u(exp_x v) κ_r(|v|) dv` at scales `r` below the injectivity
  radius on a neighbourhood of `K`, whose Hessian in the barrier sense is the average of the
  Hessians of `u` along parallel-translated directions up to an error `O(r)` from the curvature
  and its derivatives; no partition of unity is needed;
- given a smooth complete `h` with `sup |Rm(h)| < ∞`, there is `h′` with `2δ`-fairness preserved
  and all covariant derivatives of `Rm(h′)` bounded (Simon, Remark 1, after Shi);
- **equivariant and local mollification** (the roadmap's own formulation): let `k` be a smooth
  complete reference metric with `|∇^m Rm(k)| ≤ c_m` and `g` a `C⁰` metric that is, at a fixed
  scale `r₀`, uniformly Lipschitz in the normal coordinates of `k` lifted to tangent spaces
  (`exp_x` restricted to the `r₀`-ball, which is a local diffeomorphism by the curvature bound,
  RiemannianGeometry R4). Then Riemannian convolution with respect to `k` at a scale `r ≤ r₀`
  gives a smooth metric `(1 + C r)`-fair to `g` whose curvature derivatives are bounded in terms of
  `r`, the `c_m` and the Lipschitz constant only, not of the injectivity radius of `k`; it commutes
  with every isometry of `k` that preserves `g`, so it descends through covering maps and is
  invariant under finite groups of such isometries.

*Needs:* Mathlib `Bundle.RiemannianMetric`, `ContMDiffRiemannianMetric`, convolution and
partitions of unity; Tau Ceti `TauCeti.riemannianVolume`; RicciFlow §3.2 (Shi's estimates on
closed manifolds); Poincare3D §2.2 (localized Shi estimates); RiemannianGeometry R4.

**Checks.**
- *Fairness is not closeness.* On a flat torus, `h = 2 g` is `2`-fair to `g` but not
  `(1 + ε)`-fair for `ε < 1`: fairness bounds the metric ratio, not the difference.
- *Volume under bi-Lipschitz maps.* For `g′ = (1 + ε)² g` on a three-manifold, volumes scale by
  exactly `(1 + ε)³`, the bound of the second item with `δ = (1 + ε)²`.
- *Thin cusps.* In a hyperbolic cusp the injectivity radius at height `z` is of order `1/z`, so
  mollification in charts of `M` has no uniform scale there; in the universal cover of the cusp
  the reference metric is `ℍ³`, and the last item applies at a fixed scale.

### 1.2 Metrics with corners along a hypersurface

Let `M` be a manifold without boundary and `Σ ⊂ M` a closed embedded two-sided hypersurface
dividing a neighbourhood of `Σ` into sides `M₊`, `M₋` (`M ∖ Σ` need not be disconnected). A
**metric with a corner along `Σ`** (Miao, Definition 1; Agol–Storm–Thurston, §4, equations (1)
and (2)) is a pair of smooth metrics `g±` on `M±`, smooth up to `Σ`, inducing the same metric on
`Σ`; it defines a Lipschitz, hence `C⁰`, metric `g` on `M`. Define its **corner condition**
`H(Σ, M₊, g₊) + H(Σ, M₋, g₋) ≥ 0` pointwise (Conventions 3). Prove:

- in the normal coordinates `Σ × (−ε, ε)` of `g₋` and `g₊` glued along `Σ`, `g` is the continuous
  concatenation of two smooth families of metrics on `Σ`;
- the corner condition is invariant under isometries, constant rescaling of both sides, and
  passage to finite covers;
- if `g` is smooth across `Σ`, the corner condition holds with equality, the two mean curvatures
  being negatives of each other;
- **conformal change**: for `g′ = e^(2f) g` on a three-dimensional side `Ω`,
  `H′(Σ, Ω) = e^(−f) (H(Σ, Ω) + 2 ∂_ν f)` with `ν` the outward unit normal, and
  `R(g′) = e^(−2f) (R(g) − 4Δf − 2|∇f|²)`.

*Needs:* §1.1; MinimalSurfacesInThreeManifolds §1.1 (boundary mean curvature); RiemannianGeometry
R5a.5 (normal graphs and normal coordinates of a hypersurface); Yamabe §0.1 (conformal change of
scalar curvature); Tau Ceti `TauCeti.boundaryMeanCurvature`.

**Checks.**
- *Distributional reading.* For a smooth metric foliated near `Σ` by parallel hypersurfaces,
  `R = R_Σ − |A|² − H² − 2 ∂_ν H`; across a corner the last term contributes the measure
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
metric is `C¹` across `∂X`, in the collar of `∂X` given by its normal geodesics, exactly when `∂X`
is totally geodesic, so a doubled metric that is smooth across `∂X` has totally geodesic
boundary; and if `∂X` is totally geodesic and `g` has constant curvature near `∂X`, the doubled
metric is smooth. The same holds for the double along a union of components of `∂X`.

Define the **drilling model** (Agol–Storm–Thurston, proof of Theorem 10.1): for a closed embedded
geodesic link `γ` of total length `ℓ` in a hyperbolic three-manifold with an embedded open tube `C`
of radius `R` about it, the metric with a corner along `∂C` that is hyperbolic on `M ∖ C` and on
the other side a horocusp `T² × [0, ∞)` of curvature `−κ²`, `κ = coth 2R`, whose boundary horotorus
is isometric to `∂C`. Prove, in the convention of Conventions 3: the tube has volume
`π ℓ sinh² R` and `∂C` has area `π ℓ sinh 2R` and mean curvature
`H(∂C, C) = coth R + tanh R = 2 coth 2R = 2κ`, so `H(∂C, M ∖ C) = −2κ`; the horocusp of
curvature `−κ²` has `H = 2κ` on its boundary as seen from the cusp, and volume `(2κ)⁻¹` times its
boundary area; the horotorus of curvature `−κ²` with a given flat structure exists for every flat
torus; the corner condition holds with equality.

*Needs:* §1.2; GeometricTopology §§7.1, 7.3.1 (cusps and horotori).

**Checks.**
- *Totally geodesic boundary.* For `X` hyperbolic with totally geodesic boundary, the doubled
  metric is the smooth hyperbolic metric of `DX`.
- *Totally geodesic is not enough for smoothness.* On `T² × [0, 1]` with
  `g = dt² + φ(t)² (dx² + dy²)`, `φ(t) = 1 + t³ (1 − t)³`, both boundary tori are totally
  geodesic (`φ′(0) = φ′(1) = 0`), but near `t = 0` the doubled metric is
  `dt² + ψ(t)² (dx² + dy²)`, `ψ(t) = φ(|t|)`, whose scalar curvature `−4ψ″/ψ − 2ψ′²/ψ²` is
  `−24 |t| + O(t²)` along the normal geodesics, not differentiable at `t = 0`, so the doubled
  metric is not smooth.
- *Arithmetic of the drilling model.* `κ³ (vol(M) − π ℓ sinh² R + (π ℓ/2) sinh 2R tanh 2R)
  = κ³ (vol(M) + (π/2) ℓ tanh R tanh 2R)`, since `sinh 2R tanh 2R / 2 − sinh² R =
  sinh² R (2 cosh² R/cosh 2R − 1) = tanh R tanh 2R /2` (Agol–Storm–Thurston, displayed computation
  in the proof of Theorem 10.1).
- *Agol–Storm–Thurston's normalization.* They write `κ = ½ (coth R + tanh R)` for the mean
  curvature of `∂C` and `1` for that of a horotorus: the averaged values, half of those here.

### 1.4 Closing cusps with flat collars

Prove (after Leeb, *3-manifolds with(out) metrics of nonpositive curvature*, Invent. Math. 122
(1995), Proposition 2.3, whose construction Agol–Storm–Thurston use in the proof of their
Theorem 8.2; the explicit warping is the roadmap's own): for every `ε ∈ (0, 1)` and `z₀ ≥ 1`
there is a smooth nondecreasing concave `Ψ = Ψ_(ε, z₀)` on `[1/2, ∞)` with `Ψ(z) = z` on
`[1/2, z₀]`, `0 ≤ Ψ′ ≤ 1`, `Ψ |Ψ″| ≤ ε`, `Ψ^(m−1) |Ψ^(m)| ≤ C_m` for `m ≥ 2`, and `Ψ′ = 0` on
`[z₁, ∞)`, `z₁ = z₀ e^(3/ε)`
(take `Ψ′ = 1 − (ε/2) log(z/z₀)` on `[z₀, z₀ e^(2/ε)]`, smoothed at the ends). Give each cusp of a
complete hyperbolic three-manifold `N` the metric `g_Ψ = Ψ(z)⁻² (dx² + dy² + dz²)`
(MinimalSurfacesInThreeManifolds §9.1). Prove:

- `g_Ψ` is hyperbolic on `{z ≤ z₀}`; its sectional curvatures, `−Ψ′²` and `ΨΨ″ − Ψ′²`
  (MinimalSurfacesInThreeManifolds §9.1), lie in `[−1 − ε, 0]`, and all covariant derivatives of
  its curvature are bounded independently of `z₀`; on `{z ≥ z₁}` it is flat, a product
  `T(z₁) × [z₁, ∞)`, and every `T(z)` there is totally geodesic;
- `g_Ψ` is invariant under every horizontal Euclidean isometry commuting with the cusp group, so
  vertical surfaces are totally geodesic for `g_Ψ` and reflections in vertical planes are local
  isometries;
- the region `{z₀ ≤ z ≤ z₁ + 1}` has `g_Ψ`-volume at most `a (z₁ + 1 − z₀)/z₀³`, `a` the Euclidean
  area of the cusp cross-section (for a rank-one cusp, of the part of it under consideration),
  which tends to `0` as `z₀ → ∞` with `ε` fixed;
- **the closed double** `D_(ε, z₀) N`: when `N` has finite volume, truncate every cusp of
  `(N, g_Ψ)` at `T(z₁ + ½)` and double along these flat totally geodesic tori. The result is a
  closed smooth manifold diffeomorphic to the double `DN̄` of the compact core along its boundary
  tori, with an isometric involution exchanging the copies, sectional curvature in
  `[−1 − ε, 0]`, hence `R ≥ −6 (1 + ε)`, and volume tending to `2 vol(N)` as `z₀ → ∞`.

The same construction applies, after rescaling, to a horocusp of curvature `−κ²`.

*Needs:* MinimalSurfacesInThreeManifolds §9.1; GeometricTopology §§7.3, 7.3.1.

**Checks.**
- *No warping.* `Ψ(z) = z` gives back the hyperbolic cusp, with curvatures `−1` and `−1`.
- *Volume of the cusp.* The hyperbolic cusp `{z ≥ z₀}` has volume `a/(2 z₀²)`, which the warped
  region exceeds by a factor at most `2 (e^(3/ε) + 1)`; both tend to `0` as `z₀ → ∞`.

## Layer 2: smoothing corners and Miao's positive mass theorem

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
With an even mollifier the construction commutes with any isometry of `g` preserving `Σ`, in
particular with the reflection of a doubled metric.

*Needs:* §1.2; RiemannianGeometry R5a.5 (normal coordinates of a hypersurface).

### 2.2 The positive mass theorem with corners

Prove (Miao, Theorem 1, for `3 ≤ n ≤ 7`): let `M` be an oriented `n`-manifold without boundary,
`Ω ⊂ M` a compact domain with smooth boundary `Σ` and `M ∖ Ω` diffeomorphic to `ℝⁿ` minus a ball,
and `G = (g₋, g₊)` a metric with a corner along `Σ`, `g₋` on `Ω` and `g₊` on `M ∖ Ω`, of class
`C^(2,α)` up to `Σ`, with `(M ∖ Ω, g₊)` asymptotically Euclidean of order `t > (n − 2)/2` and
integrable scalar curvature (PositiveMass §0.1). Suppose `R(g±) ≥ 0` and the corner condition
holds (Miao's condition `H(Σ, g₋) ≥ H(Σ, g₊)` with normals pointing to the unbounded region, which
is the corner condition in Conventions 3). Then the mass of `g₊` is nonnegative, and positive if
the corner condition is strict at some point. Route (Miao, §4): smooth by §2.1; the negative part
of `R(g_δ)` has `L^(n/2)` norm tending to `0`, so the conformal factor solving
`Δu + c_n R(g_δ)₋ u = 0` (Miao's equation (35)), `u → 1` at infinity, exists with `u → 1` uniformly
(Schoen–Yau's lemma,
Miao's Lemma 4.1, from PositiveMass §§0.4, 1.4); the conformal metrics `u^(4/(n−2)) g_δ` have
scalar curvature a positive multiple of `R(g_δ)₊ ≥ 0` and masses converging to that of `g₊`; apply
PositiveMass §8.1. For strictness, Miao's
argument in §4 shows that a strict jump of mean curvature on a set of positive measure lowers the
mass of the approximants by a definite amount.

Miao's rigidity theorem for zero mass (his Theorem 2) is not stated here.

*Needs:* §§1.2, 2.1; PositiveMass §§0.1, 0.4, 1.4, 8.1.

**Checks.**
- *Smooth metrics.* If `G` is smooth across `Σ` the corner condition holds with equality and the
  theorem is PositiveMass §8.1.
- *Fill-ins of round spheres* (Miao, Corollary 1.1). There is no metric of nonnegative scalar
  curvature on the unit ball of `ℝⁿ` inducing the round metric on the boundary with mean
  curvature `≥ n − 1` and not identically `n − 1`: glue the Euclidean exterior and apply the
  strict case, the exterior having mass `0`.

### 2.3 Conformal correction to `R ≥ −6`

Prove (Agol–Storm–Thurston, Proposition 4.2, with Lemma 4.3 and Corollaries 4.4–4.5): let `g` be
a metric with a corner along a compact `Σ` in a closed three-manifold `M`, satisfying the corner
condition, with `R(g±) ≥ −6`, and let `g_δ` be the smoothings of §2.1, with `R(g_δ) ≥ S`, equal to
`g` outside `Σ × (−δ, δ)`. Then there are smooth metrics `G_δ` converging uniformly to `g` with
`R(G_δ) ≥ −6`. Route (theirs): put `R_δ = S` on `Σ × (−δ/2, δ/2)`, smooth, supported in
`Σ × (−δ, δ)`, valued in `[S, 0]`; let `u_δ > 0` be the first eigenfunction of `−8Δ_δ + R_δ`
(RiemannianGeometry R5c), normalized by `∫ u_δ² = vol(M, g_δ)`, with eigenvalue `λ_δ < 0`;
Hölder, a uniform Sobolev constant (uniform because `g_δ → g` uniformly) and the volume of the
support give `∫ R_δ u_δ² → 0`, `∫ |∇u_δ|² → 0`, `λ_δ → 0`; the Poincaré inequality and the
De Giorgi–Nash–Moser sup bound for the divergence-form equation of `w_δ = u_δ − ū_δ` give
`u_δ → 1` uniformly (Gilbarg–Trudinger, Theorem 8.17, as cited there); then `u_δ⁴ g_δ` has
`R = u_δ⁻⁵ (−8Δ_δ + R(g_δ)) u_δ ≥ (−6 + λ_δ) u_δ⁻⁴`, and rescaling by factors tending to `1` gives
`G_δ`. The construction is invariant under any finite group of isometries of `g` preserving `Σ`,
since the `g_δ` are (§2.1) and the first eigenfunction is unique. In particular
`vol(M, G_δ) → vol(M, g)`.

*Needs:* §2.1; RiemannianGeometry R5c (principal eigenfunction of a Schrödinger operator);
Yamabe §0.1 (conformal change of scalar curvature, `R(u⁴g) = u⁻⁵ (−8Δu + R u)` in dimension three);
PDE §5.4 (De Giorgi–Nash–Moser estimates).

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
`φ_t` solving the ordinary differential equation `∂_t φ_t = −W(g(t)) ∘ φ_t`, `φ_{t₀} = id`
(DifferentialGeometry Layer 3, flows of time-dependent vector fields); on a closed manifold this
is RicciFlow §2.4's gauge. Geometric quantities invariant under diffeomorphisms (volume, `R_min`,
`V_R`, eigenvalues, the property of being Einstein) are the same for the two flows at each time.

*Needs:* RicciFlow §2.4 (DeTurck gauge); DifferentialGeometry Layer 3.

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
interior estimates (Simon, Lemma 5.1). On a compact manifold the solution is unique (the
`h`-flow is a strictly parabolic system with a fixed background, RicciFlow §2.4).

*Needs:* §§1.1, 3.1; RicciFlow §§2.1–2.4 and 3.2 (parabolic Hölder spaces, quasilinear existence
and uniqueness on compact bundles, DeTurck systems; Shi's estimates); Poincare3D §2.2 (localized
Shi estimates).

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

### 3.4 Approximation, exhaustion, equivariance and scalar lower bounds

Prove (Agol–Storm–Thurston, Theorem 6.1 and Corollaries 6.2–6.3, in the following form): let `g`
be a complete `C⁰` metric, `h` a background `(1 + ε(n)/2)`-fair to `g`, and `g_j` smooth complete
metrics converging uniformly to `g` (so that `h` is eventually `(1 + ε(n))`-fair to `g_j`). Let
`g_j(t)` be the `h`-flows from `g_j` on `[0, T]` (§3.2). Then a subsequence converges in
`C^∞_loc(M × (0, T])` to an `h`-flow `g(t)` with `g(t) → g` as in §3.3. Moreover:

- **exhaustion form** (the form needed for cusped limits): let `M_j` be manifolds with open
  subsets `U_j` and diffeomorphisms `φ_j` from an exhaustion `V_1 ⊂ V_2 ⊂ ⋯` of `M` onto `U_j`, with
  smooth metrics `g_j` and backgrounds `h_j` on `M_j`, `h_j` `(1 + ε(n))`-fair to `g_j`, with
  `|∇^m Rm(h_j)| ≤ k_m` independent of `j`, `φ_j* h_j → h` in `C^∞_loc(M)` and `φ_j* g_j → g`
  uniformly on compact sets. Then the `h_j`-flows `g_j(t)` exist on `[0, T]`, `T = T(n, k₀)`, a
  subsequence of `φ_j* g_j(t)` converges in `C^∞_loc(M × (0, T])` to an `h`-flow `g(t)`, and
  `g(t) → g` uniformly on compact sets as `t → 0`. Route: Simon's interior estimates (his
  Lemma 5.1 and the local estimates in the proof of his Theorem 5.2) depend only on the local
  geometry of `h_j` and the local modulus of continuity of `g_j`;
- if `R(g_j) ≥ −6` and the `M_j` are compact, then `R(g_j(t)) ≥ −6/(1 + 4t)` (the scalar maximum
  principle, RicciFlow §4.2, the reaction term being `(2/3) R²`), and so `R(g(t)) ≥ −6/(1 + 4t)`
  for the limit;
- if a finite group `G` acts isometrically on every `g_j` and on `h_j`, every `g_j(t)` is
  `G`-invariant for compact `M_j` (uniqueness, §3.2), and so is the limit when the actions
  converge;
- if the `g_j` and `h_j` are pulled back from metrics on a quotient by a free isometric action of
  a finite group, so are the flows.

*Needs:* §§1.1, 3.2–3.3; RicciFlow §4.2 (the scalar maximum principle on closed manifolds).

**Checks.**
- *Hyperbolic data.* For `g_j = g` hyperbolic and `h = g`, `g(t) = (1 + 4t) g` and the lower bound
  `R = −6/(1 + 4t)` is attained everywhere.

## Layer 4: simplicial volume of three-manifolds

### 4.1 Relative simplicial volume

For a compact oriented `n`-manifold `M` with boundary define the **relative simplicial volume**
`‖M, ∂M‖` as the `ℓ¹` seminorm on relative homology (GeometricTopology §7.5) of the real relative
fundamental class in `H_n(M, ∂M; ℝ)` (Gromov, *Volume and bounded cohomology*, §0.2; Frigerio,
*Bounded cohomology of discrete groups*, Chapter 7), extending Tau Ceti's
`TauCeti.HomologicalOrientation.simplicialVolume`. Prove its basic theory: invariance under
homeomorphisms of pairs and `|deg f| ‖N, ∂N‖ ≤ ‖M, ∂M‖` for a map of pairs
`f : (M, ∂M) → (N, ∂N)` (from the monotonicity of GeometricTopology §7.5); multiplicativity
`‖M̃, ∂M̃‖ = d ‖M, ∂M‖` under finite `d`-sheeted covers (the covering map, of degree `d`, for `≥`;
the transfer, lifting each simplex to its `d` lifts, for `≤`); vanishing in the presence of
self-maps of degree at least two; and the sum over components.

*Needs:* Tau Ceti `TauCeti.HomologicalOrientation.simplicialVolume`,
`TauCeti.HomologicalOrientation.abs_mul_simplicialVolume_le`,
`TauCeti.HomologicalOrientation.simplicialVolume_eq_zero_of_one_lt_abs`,
`TauCeti.HomologicalOrientation.fundamentalClassRel` (the integral fundamental class relative to a
collared boundary); GeometricTopology §7.5 (the `ℓ¹` seminorm on relative homology and its
monotonicity under maps of pairs); AlgebraicTopology Layer 2 (relative singular chains and
homology) and AlgebraicTopology §6.3 (homological orientation and fundamental classes, with the
relative class).

**Checks.**
- *Spheres and `S² × S¹`.* `S³` and `S² × S¹` admit self-maps of degree `2`, so `‖S³‖ =
  ‖S² × S¹‖ = 0`; a spherical space form `S³/Γ` has `‖S³/Γ‖ = ‖S³‖/|Γ| = 0`.

### 4.2 Amenable vanishing and Seifert fibred spaces

Prove Gromov's vanishing theorem (Gromov, §3; Frigerio, Chapters 3 and 7) on the bounded
cohomology of GeometricTopology §7.2 (bounded cohomology of a space through invariant bounded
cochains on its universal cover, and the duality principle): the bounded cohomology of an
amenable group with real coefficients vanishes in positive degrees, so `‖M‖ = 0` for a closed
manifold with amenable fundamental group; and the vanishing theorem for amenable open covers: a
closed `n`-manifold covered by open sets of multiplicity at most `n` whose fundamental groups have
amenable image in `π₁(M)` has `‖M‖ = 0`, with the relative form for a compact manifold whose
boundary components have amenable fundamental groups. Deduce: a compact orientable Seifert fibred
space has `‖M, ∂M‖ = 0`. Route: the preimages of an open cover of the base orbifold by discs, of
multiplicity three, have cyclic images generated by the fibre.

*Needs:* §4.1; GeometricTopology §§7.2 and 8.4 (bounded cohomology of spaces and the duality
principle; Seifert fibred spaces); AmenableGroups §1.4 (invariant means).

**Checks.**
- *Nil and Sol.* Closed Nil and Sol manifolds have amenable (virtually solvable) fundamental
  group, so simplicial volume `0`.
- *`Σ_g × S¹`.* Seifert fibred with hyperbolic base, simplicial volume `0`, although `Σ_g` itself
  has `‖Σ_g‖ = 4g − 4`.

### 4.3 Gluing along tori, doubles, connected sums and graph manifolds

Prove (Gromov, §3.5; Bucher, Burger, Frigerio, Iozzi, Pagliantini and Pozzetti, *Isometric
embeddings in bounded cohomology*, J. Topol. Anal. 6 (2014), Theorem 3, the additivity theorem
for gluings of manifolds all of whose boundary components have amenable fundamental group):

- if a compact orientable three-manifold `M` is obtained from compact `M₁, …, M_k`, all of whose
  boundary components are tori, by gluing some pairs of boundary tori, then
  `‖M, ∂M‖ ≤ Σ ‖M_i, ∂M_i‖`;
- equality holds when the gluing is **compatible**: for each glued pair `T ↔ T′` the kernels of
  `π₁(T) → π₁(M_i)` and `π₁(T′) → π₁(M_j)` correspond under the gluing map. Compatibility holds when
  the glued tori are incompressible on both sides, and for every double: so
  `‖DM‖ = 2 ‖M, ∂M‖` for every compact orientable `M` with torus boundary, and the same for the
  double along a union of boundary tori;
- `‖M # N‖ = ‖M‖ + ‖N‖` for closed orientable three-manifolds (Gromov, §3.5, connected sums in
  dimension at least three), and the same for compact manifolds with torus boundary;
- **graph manifolds**: a compact orientable graph manifold `G` with torus boundary has
  `‖G, ∂G‖ = 0`, by the first item and §4.2.

*Needs:* §§4.1–4.2; GraphManifolds Layer 4 (graph manifolds).

**Checks.**
- *Compressible gluing.* For a hyperbolic knot exterior `K` glued to a solid torus along a
  hyperbolic Dehn filling slope, `‖K(s)‖ < ‖K, ∂K‖` (GeometricTopologyPartII §4.5): the gluing is
  not compatible (the meridian of the solid torus dies on one side only), and equality fails.
- *Doubling a solid torus.* `D(S¹ × D²) = S¹ × S²`, of simplicial volume `0 = 2 · 0`.

### 4.4 Relative proportionality

Prove: for a complete finite-volume hyperbolic three-manifold `N` with compact core `N̄`,
`v₃ ‖N̄, ∂N̄‖ = vol(N)` in the `ℓ¹` seminorm (Thurston, *The geometry and topology of
3-manifolds*, §6.5; Francaviglia, Frigerio and Martelli, *Stable complexity and simplicial volume
of manifolds*, J. Topol. 5 (2012), Theorem 1.4, with their §1.1 for the relative simplicial
volume). Route:
GeometricTopology §7.3 proves the equality for the relative measure seminorm; prove that the
relative measure and
`ℓ¹` seminorms agree on the relative fundamental class of a pair whose boundary has amenable
fundamental group, from §4.3's amenable-boundary isometric embedding in bounded cohomology and
GeometricTopology §7.2's absolute comparison. Deduce `v₃ ‖DN̄‖ = 2 vol(N)` (§4.3).

*Needs:* §§4.1, 4.3; GeometricTopology §§7.2, 7.3.

**Checks.**
- *Figure-eight knot.* Its exterior has `‖N̄, ∂N̄‖ = 2`, from volume `2 v₃`.

### 4.5 Soma's theorem

Prove (Soma 1981, Lemma 2 (i) and its proof, p. 448, for sufficiently large `M`; Thurston,
§6.5): for a closed orientable three-manifold `M`, `v₃ ‖M‖` is the sum
of the volumes of the hyperbolic pieces of the geometric decompositions of the prime summands of
`M`; the same for compact orientable irreducible `M` with incompressible torus boundary and
`‖M, ∂M‖`. Route: §4.3's connected-sum formula and §4.1's vanishing for `S² × S¹` and spherical
space forms reduce to irreducible `M`; geometrization (§0.3) cuts `M` along incompressible tori
into Seifert fibred and finite-volume hyperbolic pieces; §4.3's compatible additivity, §4.2's
vanishing for Seifert pieces and §4.4 conclude.

*Needs:* §§0.3, 4.1–4.4; GeometricTopology §8.2 (prime decomposition).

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
  with the extra term `W · ∇R`, which vanishes where `R` is spatially constant, and on a
  noncompact manifold, the computation being pointwise.

*Needs:* §3.1; RicciFlow §§1.2, 4.1 and 4.2 (variation formulas, curvature evolution, maximum
principle).

**Checks.**
- *Hyperbolic metrics.* For `g` hyperbolic, `F(t) = vol(g)` for all `t`, and `V_R` is constant.

### 5.2 Monotonicity through surgery

Prove: for a Ricci flow with surgery from a normalized metric on a closed orientable
three-manifold (Poincare3D §7.2), `V_R` is nonincreasing in `t`, including across surgery times:
surgery does not decrease `R_min`, since it changes only regions of large positive scalar curvature
(Poincare3D §6.2), and does not increase volume (Poincare3D §7.2's volume accounting; discarded
components only lower it), so `V_R` of the post-surgery slice is at most that of the left limit
(Agol–Storm–Thurston, §3).

*Needs:* §5.1; Poincare3D §§6.2, 7.2.

### 5.3 Perelman's inequality

Prove (Perelman; stated as Agol–Storm–Thurston, Theorem 3.1, for `V_R`): for every smooth metric
`g` on a closed orientable three-manifold, `V_R(g) ≥ v₃ ‖M‖`. Lean name, for connected `M`:
`simplicialVolume_le_perelmanVolume`. Route (the assembly is the roadmap's own, from Perelman's
argument):

- by scale invariance assume `g` normalized (Poincare3D §1.3) and run the flow with surgery
  (Poincare3D §7.2); by Poincare3D §12.1's reconstruction from the finite surgery history before
  any time `t`, `M` is the connected sum of the components of the slice at `t` and of spherical
  space forms and copies of `S² × S¹` (Poincare3D §6.2: the discarded components and the surgery
  caps), so `‖M‖ = Σ ‖components‖` (§§4.1, 4.3); if the flow becomes extinct, `‖M‖ = 0`;
- otherwise, by SingularRicciFlows §7.2 items 3 and 5 (Bamler 2018, Theorems 1.1 and 1.4), there
  is no surgery after some time, every component `M₀` of the slice is aspherical, and for large
  `t`: if `M₀` is hyperbolic, `(4t)⁻¹ g_t` converges to its hyperbolic metric; if `M₀` is finitely
  covered by `T³`, a Nil or a Sol manifold, `π₁(M₀)` is virtually solvable; otherwise `M₀`
  contains, for each hyperbolic piece `H_j` of its geometric decomposition, a compact submanifold
  `M_(j,t)` with interior diffeomorphic to `H_j`, bounded by tori parallel to the incompressible
  fibres of the product regions between the pieces, on which `(4t)⁻¹ g_t` is `ε(t)`-close to the
  hyperbolic metric of `H_j` truncated along horospherical tori of area `ε(t)`, `ε(t) → 0`, and the
  closure of the complement of their union is a graph manifold, made of Seifert fibred pieces,
  copies of `T² × [0, 1]` and twisted `I`-bundles over the Klein bottle glued along tori (Bamler's
  items (e1), (e2) and (e6)). Call the hyperbolic components and the `H_j` the hyperbolic pieces
  `H_i` of the slice. Then `vol(g_t) ≥ (1 − o(1)) 8 t^(3/2) Σ vol(H_i)` (the metric `4t` times a
  hyperbolic one has `8 t^(3/2)` times its volume), and on the thick part
  `R = −(3/2) t⁻¹ (1 + o(1))`, so `−R_min/6 ≥ (4t)⁻¹ (1 − o(1))` and
  `V_R(g_t) ≥ (1 − o(1)) Σ vol(H_i)`;
- a hyperbolic component has `v₃ ‖M₀‖ = vol(M₀)` (GeometricTopology §7.2), a component with
  virtually solvable fundamental group has `‖M₀‖ = 0` (§4.2), and otherwise §4.3's subadditivity
  along the boundary tori, its vanishing for the graph-manifold part and §4.4 give
  `v₃ ‖M₀‖ ≤ Σ vol(H_j)`; so `v₃ ‖M‖ ≤ Σ vol(H_i)`, and §5.2's monotonicity concludes.

*Needs:* §§4.1–4.4, 5.1, 5.2; Poincare3D §§1.3, 6.2, 7.2, 12.1; SingularRicciFlows §7.2;
GeometricTopology §7.2.

**Checks.**
- *Nonnegative scalar curvature.* If `R_min(g) ≥ 0` then `V_R(g) = 0`, so the inequality says
  `‖M‖ = 0`. This is consistent with §6.1: such `M` is either a connected sum of spherical space
  forms and copies of `S² × S¹` (SingularRicciFlows §7.2 item 1), of simplicial volume `0` by
  §§4.1 and 4.3, or flat, like `T³` with its flat metric, with virtually abelian fundamental group
  and so simplicial volume `0` by §4.2.
- *Hyperbolic metrics.* For `g` hyperbolic, `V_R(g) = vol(M) = v₃ ‖M‖` (GeometricTopology §7.2):
  the inequality is sharp.

### 5.4 Hyperbolic manifolds: equality and rigidity

Prove, for a closed hyperbolic three-manifold `M` and a smooth metric `g` (orientable or not, by
passing to the orientation double cover, which doubles both sides):

- `V_R(g) ≥ vol(M)` (§5.3 and GeometricTopology §7.2's proportionality);
- if `R(g) ≥ −6` then `vol(M, g) ≥ vol(M)` (Conventions 5), with equality exactly when `g` has
  constant curvature `−1`. Route for equality: let `[0, T)` be the maximal interval of the Ricci
  flow from `g`; by §5.1 its profile satisfies `vol(M) ≤ V_R(g(t)) ≤ F(t) ≤ F(0) = vol(M)` on
  `[0, T)`, so `F` is constant there; rigidity of the profile makes `g(s)` hyperbolic for every
  `s ∈ (0, T)`, and smooth convergence as `s → 0` makes `g` hyperbolic;
- a closed hyperbolic three-manifold carries no metric with `R ≥ 0` (rescale: `R ≥ 0 ≥ −6 c` for
  every `c > 0` would give arbitrarily small volume with `R ≥ −6`).

Lean names, for connected `M`: `hypVolume_le_perelmanVolume`,
`hypVolume_le_totalVolume_of_scalarCurvature_ge`,
`not_forall_scalarCurvature_nonneg_of_isHyperbolic`.

*Needs:* §§5.1, 5.3; GeometricTopology §7.2; Tau Ceti `TauCeti.hypVolume`,
`TauCeti.HyperbolicMetric.scalarCurvature_metric`.

**Checks.**
- *Ricci versus scalar.* The scalar hypothesis `R ≥ −6` is weaker than `Ric ≥ −2g`, the hypothesis
  of the Ricci form of the Besson–Courtois–Gallot inequality in dimension three, and both give
  the same conclusion.

### 5.5 Metrics with corners

Prove: let `g` be a metric with a corner along a compact `Σ` in a closed orientable three-manifold
`M`, satisfying the corner condition, with `R(g±) ≥ −6`. Then `vol(M, g) ≥ v₃ ‖M‖`
(Agol–Storm–Thurston, proof of Theorem 7.1). Route, with no flow: §2.3 gives smooth `G_δ → g`
uniformly with `R ≥ −6`, so `vol(M, G_δ) ≥ V_R(G_δ) ≥ v₃ ‖M‖` (Conventions 5, §5.3), and
`vol(M, G_δ) → vol(M, g)` (§1.1).

Prove the **equality case for doubles** (the roadmap's own argument, replacing
Calegari–Freedman–Walker's Lemma 5.15, which asserts without proof that a non-hyperbolic `C⁰`
metric cannot become hyperbolic under the flow and appeals to analyticity): let `X` be compact
orientable with minimal boundary, `R ≥ −6`, `M = DX` with the doubled metric `g` and reflection
`τ`, `M` hyperbolic, and `vol(M, g) = vol(M)`. Then `∂X` is totally geodesic and `X` is hyperbolic.
Route (here the flow is needed):

- choose `τ`-invariant smoothings `G_δ` (§§2.1, 2.3) and a `τ`-invariant background `h` (§1.1),
  and let `g(t)` be the limit flow of §3.4, `τ`-invariant with `R ≥ −6/(1 + 4t)`; for the
  approximating flows `vol(M) ≤ V_R(G_δ(t)) ≤ F_δ(t)` (§§5.1, 5.4), and
  `F_δ(t) = F_δ(0) − ∫₀ᵗ (1 + 4s)^(−3/2) ∫_M (R + 6/(1 + 4s))` with `F_δ(0) → vol(M, g) = vol(M)`;
  by Fatou on `K × [t₁, t]`, `K` compact, the limit flow has `R(x, s) = −6/(1 + 4s)` everywhere,
  so by §5.1 every `g(s)` is hyperbolic of curvature `−1/(1 + 4s)`;
- the rescaled metrics `(1 + 4s)⁻¹ g(s)` are hyperbolic, converge uniformly to `g`, and by Mostow
  rigidity are all isometric to one hyperbolic metric `g_hyp` by isometries homotopic to the
  identity; Arzelà–Ascoli gives a distance-preserving homeomorphism `ψ : (M, d_g) → (M, d_{g_hyp})`;
- `ψ τ ψ⁻¹` is an isometric involution of `(M, g_hyp)`, so its fixed set `ψ(∂X)` is a totally
  geodesic surface; on the interior of `X`, where `g` is smooth, `ψ` is a smooth Riemannian
  isometry (the Myers–Steenrod theorem for distance-preserving maps between smooth Riemannian
  manifolds, PositiveScalarCurvature §2.1, in its local form, proved here); it extends smoothly
  to `∂X` (the boundary regularity of distance-preserving maps between Riemannian manifolds with
  smooth boundary, proved here from the local form applied in the double of `ψ(X)` along its
  totally geodesic boundary), so the second fundamental form of `∂X` vanishes.

*Needs:* §§1.1, 1.3, 2.1, 2.3, 3.4, 5.1, 5.3, 5.4; PositiveScalarCurvature §2.1;
GeometricTopology §7.2.

**Checks.**
- *Smooth corners.* If `g` is smooth across `Σ` the inequality is §5.3 with `V_R(g) ≤ vol(M, g)`,
  and the corner plays no role.

## Layer 6: scalar curvature and the topology of closed three-manifolds

### 6.1 Nonnegative and positive scalar curvature

Prove:

- **Bourguignon's deformation** (Bourguignon, Proposition VIII.4 and Remark VIII.6, the first
  variation of scalar curvature along `−Ric`; Kazdan–Warner): on a closed manifold, a metric with
  `R ≥ 0` that is not Ricci flat can be deformed to a metric of positive scalar curvature. Route:
  the Ricci flow for short time has `R ≥ 0`, and the strong maximum principle gives `R > 0`
  everywhere at positive times unless `Ric ≡ 0` (RicciFlow §4.2);
- **the classification**: a closed orientable three-manifold admits a metric of positive scalar
  curvature exactly when it is a connected sum of spherical space forms and copies of `S² × S¹`
  (Schoen–Yau and Gromov–Lawson for the obstruction, Perelman for the classification). The
  "only if" is SingularRicciFlows §7.2 item 1; the "if": the round metrics on spherical space
  forms, the product metric on `S² × S¹`, and Gromov–Lawson connected sums
  (PositiveScalarCurvature §3.3);
- **nonnegative scalar curvature**: a closed orientable three-manifold admits a metric of
  nonnegative scalar curvature exactly when it admits one of positive scalar curvature or is
  flat, and in the second case every metric of nonnegative scalar curvature on it is flat. Route:
  by Bourguignon's deformation a metric with `R ≥ 0` either deforms to positive scalar curvature
  or is Ricci flat, hence flat in dimension three; a flat closed manifold is aspherical, so not a
  connected sum of the classification, and Bourguignon's deformation then forces every metric of
  nonnegative scalar curvature on it to be Ricci flat;
- **consequences**: a closed aspherical three-manifold admits no metric of positive scalar
  curvature (an aspherical manifold is irreducible and has infinite fundamental group, so it is
  not in the classification); and `R_min(g) ≤ −6 (v₃ ‖M‖/vol(M, g))^(2/3)` for every metric on a
  closed orientable `M` with `‖M‖ > 0` (§5.3).

*Needs:* §5.3; SingularRicciFlows §7.2; PositiveScalarCurvature §3.3; RicciFlow §4.2;
GeometricTopology §§8.1 and 8.2 (asphericity and irreducibility; prime decomposition).

**Checks.**
- *`T³`.* Flat, so it admits `R ≥ 0` but not `R > 0` (also PositiveMass §3.1's torus
  obstruction).
- *Weeks manifold.* Hyperbolic, so no metric with `R ≥ 0` (§5.4).
- *Aspherical without `‖M‖ > 0`.* `Σ_g × S¹` is aspherical, has simplicial volume `0`, and still
  admits no metric of positive scalar curvature: the first consequence is not implied by the
  second.

### 6.2 The Yamabe invariant of a hyperbolic manifold

Prove (Anderson, §2, equation (2.6); Perelman): for a closed orientable three-manifold `M` with
`‖M‖ > 0`, every conformal class has Yamabe invariant `Y(M, [g]) ≤ −6 (v₃ ‖M‖)^(2/3)`, so
`σ(M) ≤ −6 (v₃ ‖M‖)^(2/3)`; for `M` closed hyperbolic, orientable or not, `σ(M) = −6 vol(M)^(2/3)`,
attained by the hyperbolic conformal class. Lean names, for connected `M`: `yamabeConstant` (the
Yamabe invariant `Y(M, [g])` of the class of `g`), `yamabeConstant_le_of_simplicialVolume_pos`,
`isGreatest_range_yamabeConstant_of_isHyperbolic`. Route: a class with `Y < 0` contains a Yamabe
metric (Yamabe §9.1), unique (Yamabe §9.2), with constant `R` and volume `1`, so `Y = R` and
`V_R = (−R/6)^(3/2) ≥ v₃ ‖M‖`; a class with `Y ≥ 0` contains a metric with `R ≥ 0` (Yamabe §9.1),
excluded by §6.1. For hyperbolic `M`, orientable or not, §5.4 replaces §§5.3 and 6.1 in this
argument: `V_R(g) ≥ vol(M)`, and no metric has `R ≥ 0`. For the hyperbolic metric the
unit-volume rescaling has constant `R = −6 vol(M)^(2/3)` and is the Yamabe metric of its class
(Yamabe §9.2).

*Needs:* §§5.3, 5.4, 6.1; Yamabe §§3.1, 9.1, 9.2, 10.3.

**Checks.**
- *Sign.* `σ(M) < 0` for every closed hyperbolic `M`, consistent with §6.1's exclusion of
  `R ≥ 0`.

## Layer 7: the Agol–Storm–Thurston inequality; closed manifolds and compact convex cores

### 7.1 The main inequality

Prove (Agol–Storm–Thurston, Theorem 7.1): let `X` be a compact orientable three-manifold with a
smooth metric `g` of scalar curvature at least `−6` whose boundary is a (possibly disconnected)
minimal surface. Then `vol(X, g) ≥ ½ v₃ ‖DX‖`, with equality exactly when `g` has constant
curvature `−1` and `∂X` is totally geodesic. Route: §5.5 applied to the doubled metric (§1.3)
gives the inequality. In the equality case `‖DX‖ > 0`, since `vol(X, g) > 0`; along the limit flow
of §5.5 the chain `2 vol(X, g) = F(0) ≥ F(t) ≥ v₃ ‖DX‖` is an equality, so the profile is constant
and, by the rigidity of the profile (§5.1), every `g(s)` has constant curvature `−1/(1 + 4s)`. So
`DX` is hyperbolic, and §5.5's equality case applies.

*Needs:* §§1.3, 5.1, 5.5.

**Checks.**
- *Geodesic boundary.* If `X` is hyperbolic with totally geodesic boundary, `DX` is hyperbolic of
  volume `2 vol(X) = v₃ ‖DX‖`: equality.
- *Graph-manifold doubles.* If `DX` is a graph manifold, `‖DX‖ = 0` and the inequality is empty;
  equality would force `vol(X) = 0`, impossible, consistent with the equality case.

### 7.2 Cutting along incompressible surfaces

Prove (the roadmap's own formulation of the step common to Agol–Storm–Thurston's Corollary 2.2
and Theorems 8.1, 8.2 and 9.1): let `Z` be a compact orientable irreducible three-manifold with a
smooth metric of scalar curvature at least `−6` and weakly mean-convex (possibly empty) boundary,
and `S ⊂ int Z` a closed embedded two-sided surface whose components are incompressible and not
spheres. Let `Y` be the union of the components of `Z ∖∖ S` disjoint from `∂Z`. Then there is a
compact `X ⊂ Z` whose boundary is a minimal surface, a union of components of `Z` cut along a
minimal surface `S′` (components two-sided or one-sided), with `‖DX‖ = ‖DY‖`; consequently
`vol(Z) ≥ vol(X) ≥ ½ v₃ ‖DY‖`. Route:

- treat the components `S_1, …, S_m` of `S` one at a time. Put `Z_0 = Z`. Given `Z_(j−1)`, compact
  irreducible with weakly mean-convex boundary, containing the remaining components (moved by
  the ambient isotopies of the earlier steps) as incompressible surfaces in its interior, apply
  MinimalSurfacesInThreeManifolds §7.4 to `S_j`: if `S_j` is isotopic to a least-area surface
  `S_j′`, put `Z_j = Z_(j−1) ∖∖ S_j′`; if it is isotopic to the boundary of a regular neighbourhood
  of a one-sided least-area `P_j`, put `Z_j = Z_(j−1) ∖∖ P_j`, discarding the twisted `I`-bundle
  between `S_j` and `P_j`; if it is isotopic to a component of `∂Z_(j−1)`, put `Z_j = Z_(j−1)`,
  discarding the product region between them. Each `Z_j` is irreducible with minimal new boundary
  (§0.1, cutting along incompressible surfaces).
  A later component that lies in a discarded twisted `I`-bundle or product is dropped: it is a
  closed incompressible surface there, hence horizontal, so the pieces of `Y` it cuts off are again
  products or twisted `I`-bundles;
- let `X` be the union of the components of `Z_m` disjoint from `∂Z`. Up to homeomorphism `Y` is
  `X` together with the discarded twisted `I`-bundles and products that are disjoint from `∂Z`,
  each a separate component; their doubles are circle bundles over closed surfaces, of
  simplicial volume `0` (§4.2), so `‖DY‖ = ‖DX‖`;
- apply §7.1 to `X`.

*Needs:* §§0.1, 4.2, 7.1; MinimalSurfacesInThreeManifolds §7.4.

**Checks.**
- *A fibre.* For `S` a fibre of a closed hyperbolic `M` fibring over the circle, `Y = S × [0, 1]`,
  `DY = S × S¹`, and the bound is `vol(M) ≥ 0`.
- *Parallel copies.* Two parallel copies of an incompressible surface in a closed `Z` cut off a
  product, whose double has simplicial volume `0`: the bound is the same as for one copy.

### 7.3 Guts and Miyamoto's inequality

Define, for a compact orientable irreducible `Y` with a pared structure `(Y, P)` (§0.1; `P = ∅`
allowed) and `F = ∂Y ∖ int P` incompressible, its **guts** (Agol–Storm–Thurston, Definition 2.1)
as the union of the simple pieces of `(Y, P)` (§0.2): the components of the closure of the
complement of the characteristic submanifold other than the product regions `E × [0, 1]` between
two of its frontier components, which are solid tori when `E` is an annulus and copies of
`T² × [0, 1]` when `E` is a torus. Let `∂₁` be the frontier annuli and tori of the guts together
with their intersections with `P`. Then `(guts, ∂₁)` is pared acylindrical in the sense of
Conventions 10 (§0.2); a component of the guts meeting `F` carries a hyperbolic metric with
totally geodesic boundary (§0.4), and a component disjoint from `F` has torus boundary and, being
atoroidal and not Seifert fibred, interior complete hyperbolic of finite volume (§0.3). Prove
**Miyamoto's inequality** (Miyamoto, *Volumes of hyperbolic manifolds with geodesic boundary*,
Topology 33 (1994), the main theorem, in its pared form as used by Agol–Storm–Thurston, §2): a
pared acylindrical `(Â, P)` with `∂_h Â ≠ ∅` satisfies `vol(Â ∖ P) ≥ −V₈ χ(Â)` for its hyperbolic
metric with totally geodesic boundary (§0.4), with equality exactly when it is a union of regular
ideal octahedra glued in the pattern of an ideal triangulation. Route: Miyamoto's proof.

Prove the **guts bound**: `v₃ ‖D_F Y, ∂‖ ≥ vol(D(guts)) = 2 vol(guts) ≥ −2 V₈ χ(guts)`. Route:
`D_F Y` is the union of `D(guts)` and of the doubles of the other pieces along incompressible tori
(the doubles of the frontier annuli and tori); the doubles of the components of the characteristic
submanifold (Seifert pairs, `I`-pairs and collars of tori) and of the product regions (solid tori
and copies of `T² × [0, 1]`) along their intersections with `F` are Seifert fibred, so their union
is a graph manifold; §4.3
(compatible additivity, vanishing for graph manifolds) and §4.4 give
`v₃ ‖D_F Y, ∂‖ = vol(D(guts))`, the interior of `D(guts)` being hyperbolic with the doubled metric
(§1.3); Miyamoto concludes.

Prove (Agol–Storm–Thurston, Corollary 2.2): for a closed hyperbolic `M` and a closed embedded
incompressible surface `Σ ⊂ M` without sphere components,
`vol(M) ≥ ½ v₃ ‖D(M ∖∖ Σ)‖ ≥ −V₈ χ(guts(M ∖∖ Σ))`. Route: §7.2 with `Z = M` (irreducible,
GeometricTopology §7.2) and `S = Σ`, then the guts bound.

*Needs:* §§0.1–0.4, 1.3, 4.3, 4.4, 7.2; GeometricTopology §7.2.

**Checks.**
- *Fibroids.* If `vol(M) < V₈` then `guts(M ∖∖ Σ) = ∅` for every incompressible `Σ`, since
  `χ(guts) ≤ −1` when nonempty (Agol–Storm–Thurston, after Corollary 2.2).
- *Fibres.* For `Σ` a fibre of a fibration over the circle, `M ∖∖ Σ ≅ Σ × [0, 1]`, all `I`-bundle,
  guts empty, and the bound is `vol(M) ≥ 0`.

### 7.4 Compact convex cores

Prove (Agol–Storm–Thurston, Theorem 8.1; Bonahon's conjecture): for a complete hyperbolic
three-manifold `N` whose convex core `C_N` is compact with nonempty interior,
`vol(C_N) ≥ ½ v₃ ‖D C_N‖`, with equality only if `∂C_N` is totally geodesic. Route:

- **a convex ambient**: for `r > 0` the function `cosh d(·, C_N)` is strictly convex on
  `{0 < d < 2r}`, and its Greene–Wu smoothing (§1.1) has a sublevel set `Q_r` with smooth strictly
  convex boundary, `C_N ⊂ Q_r ⊂ {d ≤ 2r}`; `Q_r` is a compact irreducible manifold homeomorphic
  to `C_N`. Route (proved here): `d(·, C_N)` is `C^(1,1)` on `{d > 0}` with gradient of norm `1`
  and no critical points (§0.5, the nearest-point map), and its gradient flow, reparametrized,
  carries `{d ≤ 2r}` onto `C_N ∪ (∂C_N × [0, 2r])` and `Q_r` onto a collar of `C_N`, transverse to
  `∂Q_r` since the smoothed function has nonzero derivative along the flow; irreducibility from
  `N` being covered by `ℍ³` (§0.5, the deformation retraction onto the convex core, for the
  homotopy type);
- compress a parallel copy of `∂Q_r` in `Q_r` (Dehn's lemma, GeometricTopology §8.1) to an
  incompressible `S` bounding the inner region `Y` obtained from `Q_r` by removing a collar and
  finitely many `1`-handles; `DQ_r ≅ DC_N` is the connected sum of `DY` and copies of `S² × S¹` and
  connected sums of components, so `‖DY‖ = ‖DC_N‖` (§4.3);
- §7.2 gives `vol(Q_r) ≥ vol(X) ≥ ½ v₃ ‖DC_N‖`; let `r → 0`;
- **containment**: `X ⊂ C_N`. Route: if `d(·, C_N)` attains a positive maximum `ρ` on `∂X` at `p`,
  with nearest point `q ∈ C_N` and support plane `P` of `C_N` at `q`, then near `p` the minimal
  surface `∂X` lies in the closed `ρ`-neighbourhood of the half-space bounded by `P`, touching its
  boundary, an equidistant surface of mean curvature `2 tanh ρ > 0`; this contradicts the
  maximum principle (MinimalSurfacesInThreeManifolds §1.2, in the universal cover). So
  `∂X ⊂ C_N`, and `X` misses the collar `Q_r ∖ C_N`, which is connected to `∂Q_r`;
- if `vol(X) = vol(C_N)`, then `X = C_N` and `∂C_N = ∂X` is a smooth minimal surface bounding the
  convex `C_N`; its second fundamental form is semidefinite with trace zero, hence zero, so
  `∂C_N` is totally geodesic. Otherwise `vol(C_N) > vol(X) ≥ ½ v₃ ‖DC_N‖`.

*Needs:* §§0.5, 1.1, 4.3, 7.2; MinimalSurfacesInThreeManifolds §1.2; GeometricTopology §8.1.

**Checks.**
- *Fuchsian groups.* For `N = ℍ³/Γ` with `Γ` cocompact Fuchsian, `C_N` is a totally geodesic
  surface of volume `0`, with empty interior, excluded by the hypothesis.
- *Totally geodesic boundary.* If `C_N` has totally geodesic boundary, `D C_N` is closed hyperbolic
  of volume `2 vol(C_N)`: equality.

### 7.5 Gluing along acylindrical manifolds: closed surfaces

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

Route:

- **topology of `AB`** (proved here; §0.4 proves it for the double): `AB` is closed, orientable
  and irreducible with `S` incompressible (§0.1, gluing); it is atoroidal and not Seifert fibred by
  the argument of §0.4's second item, which uses only that each side is pared acylindrical with
  `P = ∅`; so `AB`, and likewise `AA` and `BB`, are hyperbolic (§0.3);
- no two components of `S` are homotopic in `AB` and none bounds a twisted `I`-bundle, since
  either would make a component of `A` or `B` an `I`-bundle, which is not acylindrical; so
  MinimalSurfacesInThreeManifolds §8.2 (iii), with the trivial group, gives a least-area
  `S′` isotopic to `S`; cut `AB` along it into `A′ ≅ A` and `B′ ≅ B`;
- apply §7.1 to `A′` and `B′`, where `D A′ ≅ AA` is hyperbolic with `v₃ ‖AA‖ = vol(AA)`
  (GeometricTopology §7.2), and sum. For the equivalent form of equality, the metrics with
  totally geodesic boundary are those of §0.4, and Mostow rigidity (GeometricTopology §7.2)
  identifies the glued metric with that of `AB`.

*Needs:* §§0.1, 0.3, 0.4, 7.1; MinimalSurfacesInThreeManifolds §8.2; GeometricTopology §7.2.

**Checks.**
- *`B = A`.* Then `AB = AA`, `S` is totally geodesic by the symmetry, and equality holds.

## Layer 8: finite volume

Throughout this layer `N` is a complete orientable hyperbolic three-manifold of finite volume with
at least one cusp, the interior of a compact `N̄` with torus boundary.

### 8.1 Doubles of cusped manifolds and their surfaces

Let `Σ ⊂ N̄` be a properly embedded two-sided incompressible surface no component of which is a
sphere, disc, annulus or torus. Prove:

- `Σ` is `∂`-incompressible (§0.1, boundary compression: `N̄` is irreducible with torus boundary,
  GeometricTopology §7.3, and no component of `Σ` is an annulus);
- the double `DN̄` along `∂N̄` is irreducible with `π₁(N̄)` injecting (§0.1, gluing; the boundary
  tori of `N̄` are incompressible, GeometricTopology §7.3), and the closed surface `DΣ = Σ ∪ Σ̄` is
  incompressible in it. Route (the roadmap's own): a compressing disc for `DΣ`, transverse to
  `∂N̄`, has its inessential circles of intersection with the incompressible tori removed by
  innermost discs and irreducibility; an outermost arc then cuts off a disc in one copy of `N̄`
  with boundary an arc in `Σ` and an arc in `∂N̄`, a `∂`-compressing disc for `Σ` unless the arc in
  `Σ` is inessential, in which case the intersection is reduced;
- `DN̄ ∖∖ DΣ` is the double of `N̄ ∖∖ Σ` along its intersection with `∂N̄`, and the double of
  `DN̄ ∖∖ DΣ` along all its boundary is the double of `D(N ∖∖ Σ)` (Conventions 7) along its boundary
  tori, so `‖D(DN̄ ∖∖ DΣ)‖ = 2 ‖D(N ∖∖ Σ), ∂‖` (§4.3).

*Needs:* §§0.1, 4.3; GeometricTopology §7.3.

**Checks.**
- *Closed surfaces.* If `Σ` is closed, `DΣ` is two disjoint copies of `Σ`, and
  `D(N ∖∖ Σ)` has the boundary tori of `N̄` among its boundary components.

### 8.2 The finite-volume Agol–Storm–Thurston inequality

Prove (Agol–Storm–Thurston, Theorem 9.1): for `Σ` as in §8.1,
`vol(N) ≥ ½ v₃ ‖D(N ∖∖ Σ), ∂‖`. Route (Agol–Storm–Thurston's, with §7.2 in place of their appeal to
minimal surfaces in the doubled manifold): isotope `Σ` so that its intersection with each cusp
`{z ≥ z₀′}` is vertical (MinimalSurfacesInThreeManifolds §9.3's first step). For `z₀ ≥ z₀′` and
`ε > 0`, the closed double `Z = D_(ε, z₀) N` of §1.4 contains the closed surface `DΣ`, smooth since
the vertical annuli meet the flat collar tori orthogonally; `Z ≅ DN̄` is irreducible and `DΣ`
incompressible (§8.1). Rescale `Z` by `1 + ε` so that `R ≥ −6`; §7.2 gives
`(1 + ε)^(3/2) vol(Z) ≥ ½ v₃ ‖D(Z ∖∖ DΣ)‖ = v₃ ‖D(N ∖∖ Σ), ∂‖` (§8.1); let `z₀ → ∞` and `ε → 0`,
`vol(Z) → 2 vol(N)` (§1.4).

*Needs:* §§1.4, 7.2, 8.1; MinimalSurfacesInThreeManifolds §9.3.

**Checks.**
- *Totally geodesic `Σ`.* If `Σ` is totally geodesic, `N ∖∖ Σ` has totally geodesic boundary and
  `D(N ∖∖ Σ)` is hyperbolic of volume `2 vol(N)` (§1.3): equality, by §4.4.
- *Fibres.* For a fibre of a cusped fibred manifold, `D(N ∖∖ Σ) = Σ × S¹` relative to its tori,
  and the bound is `vol(N) ≥ 0`.

### 8.3 The finite-volume guts bound

Prove (the finite-volume form of Agol–Storm–Thurston, Corollary 2.2): for `Σ` as in §8.1,
`vol(N) ≥ ½ v₃ ‖D(N ∖∖ Σ), ∂‖ ≥ −V₈ χ(guts(N ∖∖ Σ))`, the guts taken for the pared manifold
`(N̄ ∖∖ Σ, ∂N̄ ∩ (N̄ ∖∖ Σ))` with `F` the two copies of `Σ`. Route: §8.2 and §7.3's guts bound.

*Needs:* §§7.3, 8.2.

**Checks.**
- *Link complements.* For an alternating link the checkerboard surfaces give `Σ` whose guts have
  `χ` computed from the twist number of the diagram (Lackenby, §5), the route of
  Agol–Storm–Thurston's Theorem 2.3, which this roadmap does not restate.

### 8.4 Geometrically finite convex cores with cusps

Let `N′` be a complete geometrically finite hyperbolic three-manifold whose convex core `C` is
noncompact with nonempty interior. Prove:

- **the convex core in the cusps** (the roadmap's own statement of the structure that
  Agol–Storm–Thurston cite): a rank-two cusp has a neighbourhood contained in `C` (§0.5); for a
  rank-one cusp, normalized with the parabolic fixed point at `∞` and stabilizer generated by
  `w ↦ w + 1`, the set `Λ ∖ {∞}` lies in a strip `{a ≤ Im w ≤ b}` with `a < b`, each boundary line
  meeting `Λ`, and `CH(Λ) ∩ {z ≥ z′} = {a ≤ y ≤ b, z ≥ z′}` for large `z′`, so `∂C` is vertical,
  totally geodesic, deep in the cusp. Route: the strip because every parabolic fixed point of a
  geometrically finite group is bounded, which at `∞` is the strip condition (§0.5); `⊆` from the
  vertical half-spaces over the half-planes `{Im w ≥ a}`, `{Im w ≤ b}` (§0.5, the half-space
  description of `CH(Λ)`); `⊇` from the vertical geodesics over points of `Λ` on
  the two boundary lines and their
  translates, whose convex hull contains the slab above height `L/2`, `L` the length of a period
  of the zigzag between them; `a = b` would put `Λ` in a circle, excluded by the nonempty
  interior;
- **the truncated double** `DC̄`: double `C` along `∂C` and truncate the ends at horospherical tori
  (doubled horospherical annuli in rank-one cusps), a compact manifold with torus boundary;
- **the inequality** (Agol–Storm–Thurston, Theorem 8.2): `vol(C) ≥ ½ v₃ ‖DC̄, ∂‖`. Route: as
  in §7.4, with the convex ambient made compact. Let `U_r` be the smoothed `r`-neighbourhood of §7.4
  on the compact part, joined in each rank-one cusp, where `∂C` is vertical, to the vertical slab
  `{a − ρ ≤ y ≤ b + ρ}` through surfaces `y = b + φ(z)`, `y = a − φ(z)` with `0 ≤ φ′ ≤ sinh r`,
  `φ″ ≤ 0`; their mean curvature for the hyperbolic metric (and for every `g_Ψ` of §1.4) is
  `Ψ κ_E − 2Ψ′ n_z ≥ 0` with `κ_E` the Euclidean curvature of the profile and `n_z` the vertical
  component of the outward normal, so `U_r` has locally convex boundary. Warp every cusp by §1.4
  (vertical slabs stay totally geodesic), truncate at the flat collars and double there; the
  result `Q` is compact, irreducible (the double of a compact irreducible manifold along
  incompressible tori and annuli of its boundary, §0.1, gluing),
  with weakly mean-convex boundary and `R ≥ −6(1 + ε)`, and `DQ` is the double of `DC̄` along its
  boundary tori. Compress a parallel copy of `∂Q` as in §7.4 and apply §7.2; then
  `(1 + ε)^(3/2) vol(Q) ≥ ½ v₃ ‖DQ‖ = v₃ ‖DC̄, ∂‖` (§4.3), and `vol(Q) → 2 vol(C)` as
  `r → 0`, `z₀ → ∞` (§1.4 and the slab volumes `(b − a + 2ρ)/(2 z₀²)`);
- **the equality case**: if `∂C` is not totally geodesic, the inequality is strict. Route (the
  roadmap's own; Agol–Storm–Thurston argue through a limit surface whose isotopy class they
  leave unidentified): the minimal surfaces `∂X ⊂ Q` given by §7.2 lie in the double of `C`
  (containment as in §7.4 on the compact part; in the warped cusps, the sublevel sets
  `{y − b ≤ sinh(c) Ψ(z)}` are weakly mean convex for `g_Ψ` by the formula above, and if the
  maximum `sinh(c)` of `(y − b)/Ψ(z)` on `∂X` were attained in the flat collar `{z ≥ z₁}`, where
  these barriers are totally geodesic vertical planes, the barrier principle
  (MinimalSurfacesInThreeManifolds §1.2) in that sublevel set would need the component of its
  boundary through that point to have `H ≡ 0`, while it is strictly mean convex in `{z < z₁}`;
  below the collar the barriers are strictly mean convex and the maximum principle applies
  directly). Since `∂C` is not
  totally geodesic, its bending lamination (§0.5) is nonempty; take `p` on it, so no
  neighbourhood of `p` in `∂C` is planar. The surfaces `∂X`, which are stable with curvature
  bounded near `p` by Schoen's estimate (MinimalSurfacesInThreeManifolds §8.5 item 1, applied
  locally), stay at a definite distance from `p`: a sequence approaching `p` would converge, by the
  curvature bound and Arzelà–Ascoli, to a smooth minimal disc `D` through `p` contained in `C`,
  hence on one side of a support plane `P` of `C` at `p` and tangent to it at `p`; since `P` is
  totally geodesic, the strong maximum principle (MinimalSurfacesInThreeManifolds §1.2) gives
  `D ⊂ P` near `p`, so `P ∩ C` contains a disc about `p` in `∂C`, and `∂C` is planar near `p`, a
  contradiction. So a fixed ball `B` about `p` meets no `∂X`; since `∂X` separates `p` from the
  points of `B`
  outside the double of `C`, the region `B ∩ C` (in both copies) lies outside `X`, and
  `2 vol(C) − η ≥ ½ v₃ ‖DQ‖` in the limit, `η = 2 vol(B ∩ C) > 0`.

*Needs:* §§0.1, 0.5, 1.4, 4.3, 7.2, 7.4; MinimalSurfacesInThreeManifolds §§1.2, 8.5.

**Checks.**
- *Finite volume.* If `N′` has finite volume then `C = N′`, `∂C = ∅`, and the statement is
  `vol(N′) ≥ ½ v₃ ‖DN̄′, ∂‖ = vol(N′)` (§4.4), an equality, consistent since the empty boundary is
  totally geodesic.

### 8.5 The topology of the gluing

Throughout §§8.5–8.8, `(A, S)` and `(B, S)` are pared pairs (Conventions 10) with every component
of `S` of negative Euler characteristic, every component of `Â` and `B̂` meeting `∂_h`, and
`P ≠ ∅` on at least one side, so that `AB` has a cusp; the case of closed `S` and `P = ∅` is §7.5.

Prove: `AB`, `AA` and `BB` are interiors of compact orientable irreducible atoroidal manifolds with
torus boundary, not Seifert fibred, so they carry complete hyperbolic metrics of finite volume,
unique up to isometry; `S` is incompressible in `AB`, no two of its components are parallel, and
none bounds a twisted `I`-bundle on either side. Route: irreducibility by §0.1 (gluing); for `AA`
and `BB`, atoroidality and not being Seifert fibred are §0.4; for `AB` the same argument, which
uses only that each side is pared acylindrical, is carried out here; hyperbolicity by §0.3;
uniqueness by Mostow–Prasad (GeometricTopology §7.3);
parallel components or a twisted `I`-bundle would make a component of `Â` or `B̂` an `I`-bundle,
which is not pared acylindrical. Each transverse cusp torus `T` of `AB` meets `S` in an even number
of parallel essential curves, the cores of the annuli of `P` on `T`.

*Needs:* §§0.1, 0.3, 0.4; GeometricTopology §7.3.

**Checks.**
- *Products are excluded.* For `S` a once-punctured torus, the product `S × [0, 1]` with `P` the
  annulus over `∂S` is not pared acylindrical: its double along `∂_h = S × {0, 1}` is `S × S¹`,
  Seifert fibred (§0.4, Checks).
- *Pairs of pants: maps, not embedded annuli.* For `P₀` a pair of pants, `Â = P₀ × [0, 1]` with
  `P = ∂P₀ × [0, 1]` contains no essential embedded annulus, every simple closed curve of `P₀`
  being peripheral; but the cylinder over a figure-eight curve of `P₀` is `π₁`-injective with
  boundary in `∂_h Â = P₀ × {0, 1}` and is not homotopic relative to the boundary into `∂Â`, so the
  pair is not pared acylindrical (Conventions 10). It must be excluded: for `A = B = P₀ × [0, 1]`
  and `S = P₀ ⊔ P₀`, every other hypothesis above holds, and `AB = AA = BB = P₀ × S¹` is Seifert
  fibred.
- *Annuli to free cusps.* If `Â` had an essential annulus from a torus `T` of `P` to `∂_h Â`, the
  double `AA` would contain an essential annulus joining two distinct cusps and could not be
  hyperbolic. Map-based acylindricity (Conventions 10), which Calegari–Freedman–Walker's
  "irreducible, atoroidal and acylindrical" must be read to include, excludes such annuli: the
  frontier of a regular neighbourhood of `T` and the annulus contains an annulus with boundary in
  `∂_h Â`, injective on `π₁`, that is not homotopic relative to its boundary into `∂Â`, since such a
  homotopy would carry the `ℤ²` of `T` into the fundamental group of a component of `∂_h Â`, a
  surface of negative Euler characteristic.

### 8.6 Least-area gluing surfaces and their ends

Prove:

- **existence** (the roadmap's own extension of MinimalSurfacesInThreeManifolds §9.3 to
  disconnected surfaces): `S` is properly isotopic in `AB` to a properly embedded least-area
  minimal surface, again called `S`, all components at once. Route: minimize all components at
  once through the truncations of MinimalSurfacesInThreeManifolds §9.3. Isotope the ends of `S` to
  vertical annuli and truncate `AB` at `T(4n)` with minimal tori
  (MinimalSurfacesInThreeManifolds §9.1), giving a compact `M_n` with weakly mean-convex boundary,
  in which `S(4n) = S ∩ M_n` has
  disjoint fixed boundary curves. Minimize the components one at a time rel boundary
  (MinimalSurfacesInThreeManifolds §8.3 (ii); the one-sided alternative is excluded because no
  component bounds a twisted `I`-bundle, §8.5): after the first, cut `M_n` along the minimizer;
  the remaining components lie in the cut manifold, and the next minimizer, taken there, has
  least area in `M_n` as well, since by exchange and roundoff on compact surfaces with disjoint
  fixed boundaries (MinimalSurfacesInThreeManifolds §6.1) a surface in its class meeting an earlier
  minimizer can be replaced by one of no greater area missing it, strictly smaller unless already
  disjoint. The minimizers are pairwise disjoint and their union is isotopic rel boundary to
  `S(4n)`, the isotopy being built component by component inside the successive cut
  manifolds. §9.3's estimates hold for each component, and a subsequence of the unions converges by
  MinimalSurfacesInThreeManifolds §7.5 to a properly embedded least-area surface; multiplicity two
  is excluded as in §9.3 (no twisted `I`-bundles), and two components cannot converge to a common
  limit since no two are parallel (§8.5). The limit is properly isotopic to `S`, by the isotopy
  argument of MinimalSurfacesInThreeManifolds §9.3 applied to the union;
- **bounded geometry and osculating planes**: `|A_S| ≤ C₀` (MinimalSurfacesInThreeManifolds §8.5
  item 1), and every end of `S` is asymptotic to a vertical annulus of its cusp
  (MinimalSurfacesInThreeManifolds §9.4); its lift `{y = c}` to upper half-space is the
  *osculating plane* of the corresponding end of a component `S̃` of the preimage of `S` in `ℍ³`,
  in the sense of Calegari–Freedman–Walker's Sublemma 5.12. This replaces their route through the
  limit set of `π₁ S̃`, which assumes `S` quasi-Fuchsian;
- **distinct osculating planes** (the second half of Calegari–Freedman–Walker's Sublemma 5.12):
  two components of the preimage of the embedded least-area `S` asymptotic to the same parabolic
  fixed point have distinct osculating planes. Route (theirs): if two ends were asymptotic to the
  same vertical plane, cut-and-paste along their intersections with a high horosphere and the
  roundoff trick (MinimalSurfacesInThreeManifolds §6.1) would lower the area of `S` on a compact
  set;
- **exponential convergence** (the roadmap's own): in cusp coordinates in which the osculating
  plane is `{y = c}` and the end is invariant under `x ↦ x + 1`, the end is the graph
  `y = c + u(x, z)` with `|∂^k u| ≤ C_k e^(−z)` for `z ≥ z_S`. Route: the hyperbolic normal
  displacement `v = u/z` solves the Jacobi equation `Δ_π v − 2 v = Q(v)` on the end of the
  vertical plane, `Q` quadratic in `v` and its derivatives; in the Fourier decomposition in `x`,
  the `x`-independent solutions of `z² v″ − 2v = 0` are `z⁻¹` (a translation of `c`, excluded by the
  choice of `c`) and `z²` (excluded by decay), and the modes `e^(2πikx)`, `k ≠ 0`, decay like
  `e^(−2π|k| z)`; a bootstrap for `Q` gives the bound.

*Needs:* §8.5; MinimalSurfacesInThreeManifolds §§6.1, 7.5, 8.3, 8.5, 9.1, 9.3, 9.4;
GeometricTopology §7.3.1.

**Checks.**
- *Totally geodesic `S`.* If `S` is totally geodesic, `S̃` is a plane and is its own osculating
  plane at every cusp point, `u ≡ 0`, and the doubled metric is smooth hyperbolic.
- *Thrice-punctured spheres.* A proper minimal immersion of a thrice-punctured sphere is totally
  geodesic (MinimalSurfacesInThreeManifolds §9.4), so `u ≡ 0` for such components.

### 8.7 Closed approximants of the double

Construct, for `z₀ → ∞` and `ε = ε(z₀) = 1/log log z₀` (the roadmap's own construction): closed
manifolds
`W` with a smooth metric with a corner along a closed surface, as follows.

- **straightening**: in each transverse cusp replace the ends of `S` on `{z₀ ≤ z ≤ 2 z₀}` by the
  graphs `y = c + (1 − χ(z/z₀)) u`, `χ` a cutoff from `0` to `1` on `[1, 2]`, giving `S^(z₀)`
  vertical on `{z ≥ 2 z₀}`, with `|H(S^(z₀))| ≤ η(z₀) = C e^(−z₀/2)` (§8.6, exponential
  convergence) and second fundamental form bounded independently of `z₀`; let `A^(z₀)` be the side
  of `S^(z₀)` corresponding to `A`;
- **conformal correction**: the ends of `S^(z₀)` in one cusp lie at hyperbolic distance at least
  `c/z` from one another at height `z` (§8.6, distinct osculating planes); with `f = −η(z₀) φ(d)`,
  `d` the distance to `S^(z₀)` in `A^(z₀)` and `φ` supported in `[0, c/(2z)]` with `φ′(0) = 1`,
  `|φ″| ≤ C z`, multiplied by a cutoff in `z` equal to `1` on `[z₀, 2 z₀]` and supported in
  `[z₀/2, 4 z₀]`, `f` decreases into `A^(z₀)`: the outward normal `ν` of `A^(z₀)` points towards
  decreasing `d`, so `∂_ν f ≥ 0`, with `∂_ν f = η(z₀)` on the straightening region. By §1.2,
  `H′ = e^(−f) (H + 2 ∂_ν f) ≥ e^(−f) η(z₀) > 0` there, and `H′ ≥ 0` elsewhere, where `S^(z₀)` is
  minimal; so the metric `e^(2f) g_hyp` on `A^(z₀)` has `H(S^(z₀), A^(z₀)) ≥ 0` and
  `R ≥ −6 − C z₀ η(z₀)`, and differs from `g_hyp` by a factor tending
  to `1` (§1.2's conformal formulas);
- **doubling and closing**: double `A^(z₀)` along `S^(z₀)`. On `{z ≥ 4 z₀}` the result is smooth
  hyperbolic, the doubled slabs between vertical annuli forming hyperbolic cusps, so it is a
  complete metric `g^(z₀)` on `AA` with a corner along `S^(z₀)`, equal to the doubled metric
  `g_AA` of `A` on `{z ≤ z₀/2}`. Close all its cusps by §1.4 at depth `z₀² ≥ 4 z₀`, double along
  the flat collar tori, and rescale by `1 + ε(z₀) + C z₀ η(z₀)`: the result `W` is closed,
  homeomorphic to the double of the compact core of `AA` along its boundary tori, with a metric
  with a corner along a closed surface, `R ≥ −6` on both sides and the corner condition, two
  commuting isometric reflections, and `vol(W) → 4 vol(A)`: by §1.4 the warped regions closed at
  depth `z₀²` have volume at most a constant times `e^(3/ε(z₀))/z₀⁴ = (log z₀)³/z₀⁴ → 0`;
- **simplicial volume**: `v₃ ‖W‖ = 2 vol(AA)` (§§4.3, 4.4);
- **backgrounds**: smooth metrics `h_(z₀)` on `W`, `(1 + ε(3)/2)`-fair to the corner metric,
invariant
  under both reflections, with `|∇^m Rm(h_(z₀))| ≤ k_m` independent of `z₀`, converging in
  `C^∞_loc` on `AA` to a background `h` for `g_AA`. Route: §1.1's equivariant mollification with
  reference metric `g_hyp` near the corner, in the universal covers of the cusps, at a fixed scale
  `r` with `C r ≤ ε(3)/2`,
  the Lipschitz constant of the corner metric being controlled by the bound on the second
  fundamental form of `S^(z₀)`; the metric itself elsewhere.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 4.3, 4.4, 8.6.

**Checks.**
- *Totally geodesic `S`.* Then `u ≡ 0`, no straightening or correction is needed, `g^(z₀) = g_AA`
  is smooth hyperbolic, and `W` is the closed double of `AA` of §1.4.

### 8.8 The gluing theorem with cusps

Prove (Calegari–Freedman–Walker, Theorem 5.5, with Remark 5.2, in the corrected form of §7.5): in
the setting of §8.5, `AB`, `AA`, `BB` admit unique complete hyperbolic structures of finite
volume, and `2 vol(AB) ≥ vol(AA) + vol(BB)`, with equality exactly when `S` is totally geodesic in
`AB`, equivalently when the totally geodesic boundary metrics on `S` from `A` and from `B`
(§0.4) are isometric by an isometry isotopic to the identity.
Consequently `vol(AB) ≥ min(vol(AA), vol(BB))`, with equality only if the three volumes agree and
`S` is totally geodesic: the input of Calegari–Freedman–Walker's Theorem 5.23.

Route for the inequality: §8.2 with `N = AB` and `Σ = S`, for which `D(N ∖∖ Σ)` is the union of the
compact cores of `AA` and `BB`, and §4.4.

Route for strictness (the roadmap's own; it replaces Calegari–Freedman–Walker's argument through
orbifold Dehn fillings and their Lemmas 5.7–5.20 and equation (5.3.2), whose final step applies
Perelman's monotonicity on the noncompact `AA`): cut `AB` along the least-area `S` of §8.6 into `A`
and `B`, so `vol(AB) = vol(A) + vol(B)`, and suppose `S` is not totally geodesic. Let `W` be the
approximants of §8.7 for `A`, with backgrounds `h_(z₀)`; let `G` be smoothings (§§2.1, 2.3) with
`δ = δ(z₀)` chosen diagonally so that `G` is `(1 + 1/z₀)`-bi-Lipschitz to the corner metric, has
`R ≥ −6` and volume within `1/z₀` of `vol(W)`, invariant under both reflections. The `h_(z₀)`-flows
`g_(z₀)(t)` from `G` exist on `[0, T]` with `T` independent of `z₀` and converge, by the exhaustion
form of §3.4 applied on one copy of `AA` in `W`, to an `h`-flow `g(t)` on `AA` from `g_AA`,
reflection invariant, with `R ≥ −6/(1 + 4t)`. By §§5.1 and 5.3, for `t ∈ (0, T]`,
`2 vol(AA) = v₃ ‖W‖ ≤ V_R(g_(z₀)(t)) ≤ F_(z₀)(t) = F_(z₀)(0) − ∫₀ᵗ (1 + 4s)^(−3/2) ∫_W (R + 6/(1 + 4s))`
with a nonnegative integrand and `F_(z₀)(0) → 4 vol(A)`. By Fatou on `K × [t₁, t]` in both copies of
a compact `K ⊂ AA`, `2 vol(AA) ≤ 4 vol(A) − 2η`,
`η = ∫_{t₁}^t (1 + 4s)^(−3/2) ∫_K (R(g(s)) + 6/(1 + 4s))`. If `η = 0` for every `K` and `t₁`, then
`R ≡ −6/(1 + 4s)` on `AA × (0, T]`, every `g(s)` is complete hyperbolic of finite volume and
reflection invariant (§5.1), and §5.5's equality argument, with Mostow–Prasad in place of Mostow
(GeometricTopology §7.3) and Arzelà–Ascoli on compact sets with a base point in the thick part,
makes `S` totally geodesic, a contradiction. So `2 vol(A) > vol(AA)`. For `B`, §5.5 applied to the
approximants of §8.7 for `B` gives `(1 + o(1)) vol(W_B) ≥ v₃ ‖W_B‖ = 2 vol(BB)` with
`vol(W_B) → 4 vol(B)`, so `2 vol(B) ≥ vol(BB)`; together, `2 vol(AB) > vol(AA) + vol(BB)`.

Calegari–Freedman–Walker remark that, by a hyperbolic Dehn filling argument, only strictness is
new beyond their Theorem 5.1; here the inequality comes from §8.2 instead.

*Needs:* §§0.4, 2.1, 2.3, 3.4, 4.4, 5.1, 5.3, 5.5, 8.2, 8.5–8.7; GeometricTopology §7.3.

**Checks.**
- *Thrice-punctured spheres.* If every component of `S` is a thrice-punctured sphere, `S` is
  totally geodesic (§8.6, Checks), so equality always holds: gluing along thrice-punctured spheres
  does not change the average volume, consistent with the rigidity of their hyperbolic structures
  (Adams).

### 8.9 Drilling

Prove (Agol–Storm–Thurston, Theorem 10.1, after Agol–Dunfield): let `M` be a closed hyperbolic
three-manifold, `γ ⊂ M` a closed geodesic link of total length `ℓ` with an embedded open tubular
neighbourhood `C` of radius `R`, and suppose `M ∖ γ` carries a complete hyperbolic metric of finite
volume. Then `vol(M ∖ γ) ≤ coth³(2R) (vol(M) + (π/2) ℓ tanh R tanh 2R)`. Route
(Agol–Storm–Thurston's alternative, "the doubling trick of Theorem 8.2", in place of their Dehn
fillings): the drilling model of §1.3 rescaled by `κ = coth 2R` has `R ≥ −6` on both sides, the
corner condition with equality, a cusp of curvature `−1`, and volume the right-hand side. Close the
cusp by §1.4 at depth `z₀` and double along the flat collar torus: the result `W` is closed,
homeomorphic to the double of the compact core of `M ∖ γ`, with a corner along two copies of `∂C`,
`R ≥ −6(1 + ε)` and volume tending to twice the right-hand side as `z₀ → ∞`. By §5.5 after
rescaling, `(1 + ε)^(3/2) vol(W) ≥ v₃ ‖W‖ = 2 vol(M ∖ γ)` (§§4.3, 4.4).

*Needs:* §§1.3, 1.4, 4.3, 4.4, 5.5.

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
and `Ric(g) ≥ −(n − 1) g` implies `h(g) ≤ n − 1` (Bishop–Gromov, RiemannianGeometry R4). Lean name:
`volumeEntropy`, the upper limit, on Tau Ceti's universal cover `TauCeti.UniversalCover x₀` with the
metric pulled back along its projection (`Bundle.ContMDiffRiemannianMetric.pullback`), the ball
centred at the lift of `x₀` given by the constant path; once the limit exists the upper limit is
the limit.

*Needs:* RiemannianGeometry R4; GeometricTopology §7.1 (hyperbolic space and its volume growth);
Tau Ceti `TauCeti.UniversalCover`, `Bundle.ContMDiffRiemannianMetric.pullback`,
`TauCeti.riemannianVolume`; Mathlib `Manifold.riemannianEDist`.

**Checks.**
- *Flat tori.* `h = 0`, from polynomial volume growth.

### 9.2 Barycentres on the sphere at infinity

For a finite positive Borel measure `μ` on `∂ℍⁿ` without atoms of mass at least half, define its
**barycentre** as the unique minimum of `x ↦ ∫ B_θ(x) dμ(θ)`, `B_θ` the Busemann function at `θ`
normalized at a base point (Besson–Courtois–Gallot, *Minimal entropy and Mostow's rigidity
theorems*, Ergodic Theory Dynam. Systems 16 (1996)). Prove existence, uniqueness (strict convexity
of the Busemann functions along geodesics not ending at `θ`), equivariance under `Isom(ℍⁿ)`,
and the implicit-function identity `∫ dB_θ|_x(·) dμ = 0` with its derivative, which makes the
barycentre of a family of measures depending on a parameter in a `C¹` way a `C¹` function of the
parameter.

*Needs:* GeometricTopology §7.1; Mathlib `MeasureTheory.Measure`.

### 9.3 The natural maps and the Jacobian estimate

Let `f : M → N` be continuous of nonzero degree, `f̃` a lift to universal covers, and for
`c > h(g)` define the **natural map** `F_c : M̃ → ℍⁿ`, `F_c(y)` the barycentre of
`σ_y^c = ∫_{M̃} e^(−c d(y, z)) P(f̃(z), θ) dz dθ`, `P` the Poisson kernel of `ℍⁿ`. Prove: `F_c` is
`C¹` and equivariant, descends to a map homotopic to `f`, and satisfies
`|Jac F_c| ≤ (c/(n − 1))ⁿ` pointwise, with equality forcing `dF_c` to be a homothety. Regularity:
`d(·, z)` is differentiable at `y`, with gradient of norm one, whenever `z ≠ y` lies outside the
cut locus of `y`, a null set; so dominated convergence, with `e^(−c d(y, z))` integrable over `M̃`
for `c > h(g)` (§9.1, critical exponent), makes `σ_y^c` depend on `y` in a `C¹` way, and §9.2
gives `F_c ∈ C¹`; for a general `g` the kernel is only Lipschitz in `y`, and no more than `C¹` is
claimed. The Jacobian bound (Besson–Courtois–Gallot 1996): with `H` the positive symmetric
endomorphism of trace one at `F_c(y)` given by `∫ dB_θ ⊗ dB_θ dσ_y^c` normalized by the mass of
`σ_y^c`, the barycentre identity differentiated and the Cauchy–Schwarz inequality give
`|Jac F_c| ≤ (c/√n)ⁿ det(H)^(1/2)/det(I − H)`, and the linear algebra lemma
`det(H)^(1/2)/det(I − H) ≤ (√n/(n − 1))ⁿ` for `n ≥ 3`, with equality only at `H = I/n`, concludes.

*Needs:* §§9.1, 9.2; DifferentialGeometry Layer 10 (degree).

### 9.4 The theorem and its corollaries

Prove (Besson–Courtois–Gallot, *Entropies et rigidités des espaces localement symétriques de
courbure strictement négative*, Geom. Funct. Anal. 5 (1995), for real hyperbolic targets):
`h(g)ⁿ vol(M, g) ≥ |deg f| (n − 1)ⁿ vol(N, g₀)`, with equality exactly when `f` is homotopic to a
Riemannian covering `(M, c² g) → (N, g₀)` for some constant `c > 0`. Lean name, with `N`
oriented and `f_*[M] = (deg f) [N]` on fundamental classes, the equality case for `deg f ≠ 0`:
`volumeEntropy_pow_mul_totalVolume_ge`. Route: integrate §9.3's Jacobian bound,
`|deg f| vol(N) ≤ ∫ |Jac F_c| ≤ (c/(n − 1))ⁿ vol(M, g)`, let `c → h(g)`; for
equality, the natural maps converge to a homothetic local isometry. Deduce:

- under `Ric(g) ≥ −(n − 1) g`, `vol(M, g) ≥ |deg f| vol(N, g₀)`; for `M = N` and `f = id`, the
  hyperbolic metric minimizes volume among metrics with `Ric ≥ −(n − 1) g`, uniquely. The same
  holds on a nonorientable closed hyperbolic `N`: pass to the orientation double covers of `N`,
  which doubles both sides, the lifted metric keeping its Ricci bound. Lean names:
  `abs_mul_hypVolume_le_totalVolume_of_ricci_ge` (the degree form, `N` oriented) and
  `hypVolume_le_totalVolume_of_ricci_ge` (`M = N`, orientable or not, with the equality case);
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
  uses §7.5 and §8.8 in their consequence `vol(AB) ≥ min(vol(AA), vol(BB))` with its equality case,
  together with its own Lemma 5.4, and the topology of the gluing (§8.5) for the hypotheses on
  the gluing surface and its cusps.

## Scope and ownership

This roadmap owns: `C⁰` metrics, fairness and equivariant mollification, metrics with corners
along a hypersurface, doubles, the drilling model and the closing of cusps by flat collars
(Layer 1); Miao's smoothing, Miao's positive mass theorem with corners and the conformal
correction to `R ≥ −6` (Layer 2); the `h`-flow and Simon's existence theorems for smooth and `C⁰`
initial data on complete manifolds, with the approximation, exhaustion, equivariance and scalar
lower bounds (Layer 3); the relative simplicial volume, Gromov's amenable vanishing, the gluing,
doubling and connected-sum formulas, relative proportionality in the `ℓ¹` seminorm and Soma's
theorem (Layer 4); Perelman's volume inequality, its monotonicity through surgery, the hyperbolic
equality case and the extension to corners (Layer 5); the classification of closed
three-manifolds with positive and with nonnegative scalar curvature and the Yamabe invariant of
hyperbolic three-manifolds (Layer 6); the Agol–Storm–Thurston inequality, the cutting lemma,
Miyamoto's inequality and the guts bound, Bonahon's conjecture for compact convex cores, and the
closed gluing inequality (Layer 7); the finite-volume Agol–Storm–Thurston theorem (their Theorem
9.1) and guts bound, their Theorem 8.2 for geometrically finite convex cores with cusps, the
finite-volume gluing theorem (Calegari–Freedman–Walker, Theorem 5.5, in corrected form and by the
route of §8.8), Calegari–Freedman–Walker's Sublemma 5.12, and the drilling bound (Layer 8); the
theorem of Besson, Courtois and Gallot for real hyperbolic targets (Layer 9).

Calegari–Freedman–Walker's Lemmas 5.7–5.11 and 5.14–5.20 (orbifold fillings of `AB`, least-area
orbifold surfaces, uniform plugs, uniform flows on the fillings, and the maximum-principle
argument) are not stated: §8.8 proves their Theorem 5.5 without them.

Layer 0 states, for Layers 4, 7 and 8, results whose home is in three other roadmaps, which develop
the full theories: pared manifolds, the gluing lemma, Waldhausen's isotopy of homotopic surfaces
and the characteristic submanifold belong in CharacteristicSubmanifoldsOfThreeManifolds (its
Layers 1 to 3 and 6); geometrization with torus
boundary, hyperbolization with cusps and hyperbolic metrics with totally geodesic boundary in
GeometrizationAndItsConsequences (its Layers 3 to 5); convex cores and geometric finiteness of
Kleinian groups in GeometricallyFiniteKleinianGroups (its Layers 3 and 4). Layer 0 states only what
is used here.

It does not own:

- Ricci flow on closed manifolds and its estimates (RicciFlow), Ricci flow with surgery
  (Poincare3D), and singular Ricci flows and the long-time behaviour of the flow, with the
  thick–thin decomposition of late slices (SingularRicciFlows);
- the existence and regularity of least-area surfaces, closed and cusped, the modified
  cusp metrics and the asymptotics of minimal ends in cusps (MinimalSurfacesInThreeManifolds);
- geometrization of closed manifolds, the simplicial volume of closed manifolds, the `ℓ¹`
  seminorm on relative homology, Mostow–Prasad rigidity and proportionality in the measure
  seminorm (GeometricTopology); convexity on Hadamard manifolds (RealSemisimpleLieGroups);
- the positive mass theorem for smooth metrics (PositiveMass), the Yamabe problem (Yamabe),
  Gromov–Lawson surgery and the index obstruction (PositiveScalarCurvature);
- Calegari–Freedman–Walker's Lemma 5.4 and Theorem 5.23 (PositivityOfUniversalPairings);
- Perelman's `λ`-invariant and `V_λ` (Agol–Storm–Thurston, §5), the Riemannian Penrose inequality,
  Miao's rigidity theorem for zero mass, Besson–Courtois–Gallot for complex, quaternionic and
  octonionic hyperbolic targets, volume bounds for alternating link complements and the numerical
  lower bound for the minimal volume of a closed hyperbolic three-manifold (Agol–Storm–Thurston,
  Theorem 2.3 and Corollary 10.2), and the finite-volume theorem for minimal boundaries that are
  not incompressible surfaces of a hyperbolic manifold (Agol–Storm–Thurston, Conjecture 12.3):
  these are not treated in this family.

## Exact supplier contracts

### From Mathlib

`Bundle.RiemannianMetric`, `Bundle.ContMDiffRiemannianMetric`, `IsManifold`, `ModelWithCorners`,
`𝓡`, smooth partitions of unity, convolution (`MeasureTheory.convolution`), `intervalIntegral`,
`MeasureTheory.Measure`, Arzelà–Ascoli (`BoundedContinuousFunction.arzela_ascoli`),
`IsCoveringMap`, `FundamentalGroup`, `Manifold.riemannianEDist`, `Monoid.PushoutI.of_injective`,
`HNNExtension.of_injective`.

### From Tau Ceti

`TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic`, `TauCeti.hypVolume`,
`TauCeti.HyperbolicMetric.scalarCurvature_metric`, `TauCeti.riemannianVolume`,
`TauCeti.riemannianTotalVolume`, `Bundle.ContMDiffRiemannianMetric.scalarCurvature`,
`Bundle.ContMDiffRiemannianMetric.ricciTensor`,
`Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor`,
`TauCeti.HomologicalOrientation.simplicialVolume` with `abs_mul_simplicialVolume_le`,
`simplicialVolume_eq_zero_of_one_lt_abs`, `simplicialVolume_eq_of_homotopyEquiv`,
`TauCeti.HomologicalOrientation.fundamentalClass`,
`TauCeti.HomologicalOrientation.mapFundamentalClass`,
`TauCeti.HomologicalOrientation.fundamentalClassRel`,
`TauCeti.Yamabe.yamabeQuotient`, `TauCeti.IsFiniteVolumeHyperbolic`,
`TauCeti.boundaryMeanCurvature`, `TauCeti.IsClosedConnectedThreeManifold`, `TauCeti.UniversalCover`
with its manifold structure (`TauCeti.UniversalCover.instIsManifold`,
`TauCeti.UniversalCover.isInvertible_mfderiv_proj`), `Bundle.ContMDiffRiemannianMetric.pullback`,
`TauCeti.GeometrizationConjecture`, `TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`,
`TauCeti.isPushout_fundamentalGroup`.

### From TauCetiRoadmap.RicciFlow

Uses §1.2 (variation formulas), §§2.1–2.4 (parabolic theory, DeTurck gauge and uniqueness), §3.2
(Shi's
estimates), §§4.1–4.2 (curvature evolution, scalar maximum principle).

### From TauCetiRoadmap.Poincare3D

Uses §1.3 (normalized metrics), §2.2 (localized Shi estimates), §6.2 (surgery happens where `R` is
large, and the caps), §7.2 (global surgery flow and volume accounting), §12.1 (reconstruction
from a finite surgery history).

### From TauCetiRoadmap.SingularRicciFlows

Uses §7.2 items 1, 3 and 5 (positive scalar curvature; finitely many surgeries and aspherical
late components; the long-time behaviour of the late components, with the thick–thin
decomposition of Bamler 2018, Theorem 1.4).

### From TauCetiRoadmap.RiemannianGeometry

R4 (comparison geometry, Bishop–Gromov, Cartan–Hadamard), R5a.5 (normal graphs and normal
coordinates of a hypersurface), R5c (principal eigenfunction of a Schrödinger operator on a
compact manifold).

### From TauCetiRoadmap.GeometricTopology

Uses §7.1 (hyperbolic space, its isometries and volume), §7.2 (simplicial volume, proportionality,
bounded cohomology and duality, Mostow rigidity), §7.3 (finite-volume hyperbolic manifolds,
Mostow–Prasad, relative measure proportionality), §7.3.1 (cusps), §7.5 (the `ℓ¹` seminorm on
relative homology and its monotonicity under maps of pairs), §8.1 (Dehn's lemma, the loop and
sphere theorems, asphericity), §8.2 (prime decomposition, Kneser finiteness), §8.3 (Haken
manifolds and hierarchies), §8.3.1 (compact Haken manifolds with boundary patterns), §8.4
(Seifert fibred spaces), §§8.5–8.5.1 (the JSJ theorem, closed and with torus boundary), §8.6
(geometrization, `TauCeti.GeometrizationConjecture`).

### From TauCetiRoadmap.GeometricTopologyPartII

Uses §4.5 (volumes of fillings, for a Check).

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds

Uses §1.1 (boundary mean curvature), §1.2 (the barrier principle), §6.1 (exchange and
roundoff), §7.4 (least-area surfaces in isotopy classes in mean-convex ambients), §7.5
(compactness of stable surfaces), §8.2 (disjointness and invariant least-area surfaces), §8.3 (the
Hass–Scott theorems, rel boundary), §8.5 (curvature bound for stable surfaces in hyperbolic
manifolds), §9.1 (modified cusp metrics and their curvature), §9.3 (properly embedded least-area
surfaces bounding no twisted `I`-bundle), §9.4 (ends in cusps).

### From other roadmaps on main

- Yamabe §0.1 (conformal change of scalar curvature), §3.1 (Yamabe invariant), §9.1 (the Yamabe
  theorem), §9.2 (uniqueness when `Y ≤ 0`), §10.3 (`σ(M)`).
- PositiveMass §0.1 (asymptotically Euclidean ends), §0.4 (normalizations and conformal
  changes), §1.4 (weighted solvability), §8.1 (the positive mass theorem, `3 ≤ n ≤ 7`), §3.1 (torus
  obstruction, for a Check).
- PositiveScalarCurvature §2.1 (Myers–Steenrod), §3.3 (connected sums of positive scalar
  curvature metrics).
- PDE §5.4 (De Giorgi–Nash–Moser estimates).
- AmenableGroups §1.4 (invariant means).
- RealSemisimpleLieGroups §5.4 (convexity of the distance on Hadamard manifolds).
- GraphManifolds Layer 4 (graph manifolds).
- DifferentialGeometry Layer 3 (flows of vector fields), Layer 10 (Brouwer degree).
- AlgebraicTopology Layer 2 (relative singular chains and homology) and AlgebraicTopology §6.3
  (homological orientation and fundamental classes, with the relative class).

## References

- I. Agol, P. A. Storm and W. P. Thurston, *Lower bounds on volumes of hyperbolic Haken
  3-manifolds*, J. Amer. Math. Soc. 20 (2007), 1053–1077; arXiv:math/0506338 (Definition 2.1,
  Corollary 2.2, Theorem 2.3, Theorem 3.1, Propositions 4.1–4.2, Lemma 4.3, Corollaries 4.4–4.5,
  Theorem 6.1, Corollaries 6.2–6.3, Theorems 7.1, 8.1, 8.2, 9.1, 10.1, Corollaries 10.2, 11.2,
  Conjecture 12.3).
- D. Calegari, M. H. Freedman and K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208 (§4.1, Theorem 4.5, Theorem
  5.1, Remark 5.2, Theorem 5.5, Lemmas 5.7–5.20, Sublemma 5.12, equation (5.3.2), Theorem 5.23).
- P. Miao, *Positive mass theorem on manifolds admitting corners along a hypersurface*, Adv.
  Theor. Math. Phys. 6 (2002), 1163–1182; arXiv:math-ph/0212025 (Definition 1, Theorems 1 and 2,
  Corollary 1.1, Proposition 3.1, Corollary 3.1, Lemma 4.1, §4).
- M. Simon, *Deformation of C⁰ Riemannian metrics in the direction of their Ricci curvature*,
  Comm. Anal. Geom. 10 (2002), 1033–1074 (Definition 1.1, Remarks 1, 2, 4, Theorems 1.1, 2.3, 3.1,
  4.2, 4.3, 5.2, Lemmas 2.4, 5.1).
- B. Leeb, *3-manifolds with(out) metrics of nonpositive curvature*, Invent. Math. 122 (1995),
  277–289; arXiv:dg-ga/9410002 (Proposition 2.3, numbered as in the arXiv version).
- R. E. Greene and H. Wu, *`C^∞` approximations of convex, subharmonic, and plurisubharmonic
  functions*, Ann. Sci. École Norm. Sup. 12 (1979), 47–84 (§2, Proposition 2.2).
- R. S. Hamilton, *Non-singular solutions of the Ricci flow on three-manifolds*, Comm. Anal. Geom.
  7 (1999), 695–729.
- G. Perelman, *The entropy formula for the Ricci flow and its geometric applications*,
  arXiv:math/0211159; *Ricci flow with surgery on three-manifolds*, arXiv:math/0303109.
- M. Gromov, *Volume and bounded cohomology*, Publ. Math. IHÉS 56 (1982), 5–99 (§§0.2, 3, 3.5).
- T. Soma, *The Gromov invariant of links*, Invent. Math. 64 (1981), 445–454 (Lemma 2 (i) and its
  proof).
- R. Frigerio, *Bounded cohomology of discrete groups*, Math. Surveys Monogr. 227, AMS (2017).
- M. Bucher, M. Burger, R. Frigerio, A. Iozzi, C. Pagliantini and M. B. Pozzetti, *Isometric
  embeddings in bounded cohomology*, J. Topol. Anal. 6 (2014), 1–25; arXiv:1305.2612 (Theorem 3).
- S. Francaviglia, R. Frigerio and B. Martelli, *Stable complexity and simplicial volume of
  manifolds*, J. Topol. 5 (2012), 977–1010; arXiv:1201.0660 (§1.1, Theorem 1.4, numbered as in
  the arXiv version).
- W. P. Thurston, *The geometry and topology of three-manifolds*, Princeton lecture notes (§§6.5,
  8.3–8.5, Definition 8.4.1, Proposition 8.5.1, pp. 182–183).
- Y. Miyamoto, *Volumes of hyperbolic manifolds with geodesic boundary*, Topology 33 (1994),
  613–629.
- M. T. Anderson, *Canonical metrics on 3-manifolds and 4-manifolds*, Asian J. Math. 10 (2006),
  127–163; arXiv:math/0511034 (§2, equation (2.6), numbered as in the arXiv version).
- G. Besson, G. Courtois and S. Gallot, *Entropies et rigidités des espaces localement
  symétriques de courbure strictement négative*, Geom. Funct. Anal. 5 (1995), 731–799; *Minimal
  entropy and Mostow's rigidity theorems*, Ergodic Theory Dynam. Systems 16 (1996), 623–649.
- A. Manning, *Topological entropy for geodesic flows*, Ann. of Math. 110 (1979), 567–573.
- J.-P. Bourguignon, *Une stratification de l'espace des structures riemanniennes*, Compositio
  Math. 30 (1975), 1–41 (Proposition VIII.4, Remark VIII.6).
- J. L. Kazdan and F. W. Warner, *Scalar curvature and conformal deformation of Riemannian
  structure*, J. Differential Geom. 10 (1975), 113–134.
- W.-X. Shi, *Deforming the metric on complete Riemannian manifolds*, J. Differential Geom. 30
  (1989), 223–301.
- D. Gilbarg and N. S. Trudinger, *Elliptic partial differential equations of second order*,
  second edition, Grundlehren Math. Wiss. 224, Springer (1983) (Theorem 8.17).
- M. Lackenby, *The volume of hyperbolic alternating link complements*, Proc. London Math. Soc.
  (3) 88 (2004), 204–224; arXiv:math/0012185 (§5).
- C. C. Adams, *Thrice-punctured spheres in hyperbolic 3-manifolds*, Trans. Amer. Math. Soc. 287
  (1985), 645–656.
- A. Katok, *Entropy and closed geodesics*, Ergodic Theory Dynam. Systems 2 (1982), 339–365.
- R. Schoen and S.-T. Yau, *Existence of incompressible minimal surfaces and the topology of
  three-dimensional manifolds with nonnegative scalar curvature*, Ann. of Math. 110 (1979),
  127–142.
- M. Gromov and H. B. Lawson, *Spin and scalar curvature in the presence of a fundamental group I*,
  Ann. of Math. 111 (1980), 209–230.
- W. P. Thurston, *Hyperbolic structures on 3-manifolds I: deformation of acylindrical
  manifolds*, Ann. of Math. 124 (1986), 203–246; arXiv:math/9801019 (§7, in the arXiv version).
- A. Hatcher, *Notes on Basic 3-Manifold Topology*, the author's notes (Lemma 1.11 of the revised
  version; Lemma 1.10 of the 2007 version).
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87
  (1968), 56–88 (§5).
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv:1205.0202 (§1.5, Theorems 1.8 and 1.14, numbered as in the arXiv
  version).
- W. H. Jaco and P. B. Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 21
  (1979), no. 220 (the characteristic pair theorem, p. 138; Chapter V, §4).
- W. D. Neumann and G. A. Swarup, *Canonical decompositions of 3-manifolds*, Geom. Topol. 1
  (1997), 21–40; arXiv:math/9712227 (§4).
- M. Kapovich and B. Liu, *Geometric finiteness in negatively pinched Hadamard manifolds*,
  arXiv:1801.08239 (§1, Theorem 1.4).
- R. H. Bamler, *Long-time behavior of 3-dimensional Ricci flow: introduction*, Geom. Topol. 22
  (2018), 757–774; arXiv:1411.6658 (Theorems 1.1 and 1.4).
