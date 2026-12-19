# Roadmap: minimal surfaces in three-manifolds

**Summary.** This roadmap builds the existence theory of minimal and least-area surfaces in
Riemannian three-manifolds, and its applications to three-manifold topology. Its objects are
maps of finite energy from compact Riemann surfaces into Riemannian manifolds, harmonic and
conformal maps of surfaces and the branched minimal immersions they define, least-area
representatives of homotopy classes, isotopy classes and homology-free classes of surfaces, and
compact Riemannian three-manifolds whose boundary is weakly mean convex, which play the part of
closed manifolds throughout. The local theory of a given minimal surface (stability, Schoen's
curvature estimate, compactness) is that of the minimal-surfaces sub-roadmap of
RiemannianGeometry and is consumed, not repeated.

The headline theorems are these.

- *The Plateau problem* (Douglas, Radó, Morrey; Osserman, Gulliver, Alt). In a closed Riemannian
  manifold of dimension at least three, or a compact Riemannian three-manifold with weakly
  mean-convex boundary, every rectifiable Jordan curve that bounds a disc bounds a disc of least
  area, which is a conformal branched minimal immersion in the interior; in dimension three it
  has no interior branch points.
- *Minimal spheres* (Sacks–Uhlenbeck). In a closed Riemannian manifold `N`, `π₂(N)` is
  generated as a `ℤ[π₁(N)]`-module by classes of conformal branched minimal spheres, each of
  least energy in its homotopy class.
- *Incompressible minimal surfaces* (Schoen–Yau, Sacks–Uhlenbeck). If `Σ` is a closed orientable
  surface with `χ(Σ) ≤ 0` and `f : Σ → N` is a continuous map into a closed Riemannian manifold that is
  injective on `π₁`, there is a branched minimal immersion inducing the same homomorphism on
  `π₁` (up to conjugacy) and of least area among such maps. As a consequence, a closed
  Riemannian three-manifold of positive scalar curvature has no subgroup of `π₁` isomorphic to
  the fundamental group of a closed surface of non-positive Euler characteristic.
- *Embeddedness* (Meeks–Yau). In a compact three-manifold with weakly mean-convex boundary, a
  least-area disc spanning a curve of the boundary is embedded, and two such discs with disjoint
  boundaries are disjoint; least-area spheres are embedded or double cover embedded
  projective planes. Hence the equivariant Dehn's lemma, loop theorem and sphere theorem: for a
  finite group acting smoothly on the manifold, the essential disc or sphere can be chosen with
  every translate equal to it or disjoint from it.
- *Isotopy minimization* (Meeks–Simon–Yau, Hass–Scott). In a compact three-manifold with weakly
  mean-convex boundary, minimizing area in the isotopy class of an embedded surface produces,
  after finitely many compressions, a disjoint union of embedded minimal surfaces with
  multiplicities. A closed incompressible surface other than a sphere in an irreducible such
  manifold is isotopic to an embedded least-area minimal surface, to the boundary of a regular
  neighbourhood of a one-sided least-area surface, or to a component of the boundary.
- *Least-area maps are embeddings* (Freedman–Hass–Scott). A least-area map of a closed orientable
  surface that is injective on `π₁` and homotopic to an embedding is an embedding or a double cover of
  an embedded one-sided surface. The equivariant form gives least-area two-sided surfaces in
  closed hyperbolic orbifolds, through finite manifold covers.
- *Cusped hyperbolic manifolds* (Collin–Hauswirth–Mazet–Rosenberg). In an orientable complete
  finite-volume hyperbolic three-manifold, every orientable incompressible surface of finite
  topology other than a sphere or a torus, closed or properly embedded, that is non-separating,
  or more generally that does not bound a twisted `I`-bundle, is isotopic to an embedded
  least-area minimal surface; every properly immersed minimal surface of finite topology has
  finite total curvature and ends asymptotic to totally geodesic cusp ends.
- *Min-max* (Simon–Smith). Every closed Riemannian three-manifold contains a closed embedded
  minimal surface realizing the width of any saturated family of sweep-outs, and every
  Riemannian three-sphere contains an embedded minimal two-sphere.

The roadmap builds on RiemannianGeometry's minimal-surfaces sub-roadmap, whose local theory
(branched minimal immersions, second variation, Schoen's curvature estimate, compactness under
curvature bounds) every existence proof here ends in; on Poincare3D Layer 9, whose filling
area, discs in manifolds with `π₂ = 0` and least nontrivial sphere area it generalizes; on
Varifolds and GeometricCurrents for the measure-theoretic limits of Layers 7 and 10; and on
GeometricTopology Layer 8, whose topological Dehn's lemma, loop and sphere theorems the
least-area and equivariant forms here strengthen. It is written for three planned roadmaps on
the path to Agol's virtual Haken theorem and the Calegari–Freedman–Walker positivity theorem:
TamenessAndTheCoveringTheorem (least-area surfaces with mean-convex barriers, for
shrinkwrapping), ScalarCurvatureAndHyperbolicVolume (least-area incompressible surfaces in closed
and cusped hyperbolic manifolds and orbifolds, and their limits) and PositivityOfUniversalPairings
(the equivariant Dehn's lemma, loop theorem and sphere theorem).

Layer 1 fixes the ambient: weakly mean-convex boundary, the barrier principle, the flaring
extension that reduces a manifold with strictly mean-convex boundary to a manifold without
boundary, and the approximation of a weakly mean-convex boundary by strictly mean-convex ones.
Layer 2 is the analysis of finite-energy maps of surfaces. Layer 3 solves the Plateau problem,
Layer 4 constructs minimal spheres and Layer 5 incompressible minimal surfaces of higher genus, with
the scalar curvature theorem. Layer 6 proves embeddedness and the equivariant theorems of
Meeks–Yau. Layer 7 minimizes area in isotopy classes and proves the compactness of least-area
surfaces under smooth convergence of metrics. Layer 8 proves the Freedman–Hass–Scott and
Hass–Scott theorems and specializes to hyperbolic manifolds and orbifolds. Layer 9 treats
cusped hyperbolic manifolds. Layer 10 is the Simon–Smith min-max theory.

## Conventions

- **Ambient manifolds.** A Riemannian `n`-manifold is Hausdorff, second countable, smooth,
  with a smooth positive-definite metric, as in RiemannianGeometry; it may have boundary, and
  is then modelled on Mathlib's `EuclideanHalfSpace` (`𝓡∂ n`) as in
  RiemannianManifoldsWithConvexBoundary. *Closed* means compact without boundary. Unless a
  statement says otherwise `M` is a connected Riemannian three-manifold and `N` a connected
  Riemannian manifold of dimension `n ≥ 3` without boundary.
- **Mean curvature.** For an immersed surface the mean curvature vector is the unaveraged
  trace `H⃗ = tr II`, as in MeanCurvatureFlowDictionary; it is twice
  RiemannianGeometry's averaged vector and twice `TauCeti.immersionMeanCurvatureVector` in
  dimension two. Minimality, `H⃗ = 0`, does not depend on the normalization. For the boundary of
  `M` with inward unit normal `ν_in` (`TauCeti.inwardUnitNormal`), the scalar mean curvature is
  `H = ⟨H⃗, ν_in⟩ = 2 · TauCeti.boundaryMeanCurvature`; the unit sphere bounding the unit ball
  has `H = 2`.
- **Weakly mean-convex boundary.** `∂M` is *weakly mean convex* if `H ≥ 0` at every boundary
  point, and *strictly mean convex* if `H > 0`. Strict mean convexity is
  MeanCurvatureFlowDictionary §6.1's `IsMeanConvex`, consumed; weak mean convexity is §1.1's
  `IsWeaklyMeanConvex`, which agrees with the weak mean convexity of MeanCurvatureFlowDictionary
  §6.1's prose. A closed
  manifold has weakly mean-convex boundary vacuously. The phrase *mean-convex ambient* means a
  compact Riemannian three-manifold whose boundary, possibly empty, is weakly mean convex.
- **Surfaces.** A surface `Σ` is a compact smooth two-manifold, possibly with boundary,
  possibly nonorientable, not necessarily connected unless stated. A *Riemann surface* is a
  connected oriented surface with a conformal structure (PseudoholomorphicCurveAnalysis §2.4),
  and a branched minimal immersion of a Riemann surface is MinimalSurfaces §6.3b's notion, which
  is defined for maps from a Riemann surface, not only from open subsets of `ℝ²`. The Euler
  characteristic is Tau Ceti's `TauCeti.eulerChar`, and the genus of a closed connected
  orientable surface is defined by `χ = 2 − 2γ`, as in MinimalSurfaces.
- **Maps and their size.** For a map `u : Σ → N` of class `W^{1,2}` (§2.1) the *energy* is
  `E(u) = ½ ∫_Σ |du|² dμ` for any metric in the conformal class of `Σ`, and the *area* is
  `A(u) = ∫_Σ J(u) dμ`, `J(u)` the two-dimensional Jacobian. In a chart these are Tau Ceti's
  `TauCeti.mapDirichletEnergyOn` and `TauCeti.parametricAreaOn`. For an embedded surface the
  area is its two-dimensional Riemannian area: for a smooth immersion `f` of a closed surface into
  `M`, the Riemannian volume of the source for the metric `(v, w) ↦ g(df v, df w)` pulled back by
  `f`, which is `immersionArea`.
- **Surfaces in `M`.** An *embedded surface* in `M` is the image of a smooth embedding of a
  surface; a *properly embedded* one meets `∂M` exactly in its boundary, transversally. It is
  *two-sided* if its normal bundle is trivial and *one-sided* otherwise (for closed surfaces this
  is RiemannianGeometry R7.9; for properly embedded surfaces with boundary it is the same
  definition, proved here to agree with the existence of a unit normal field). An embedded surface `S` other than a sphere is *incompressible* if the inclusion is
  injective on `π₁` of every component: Tau Ceti's `TauCeti.IsIncompressible`. A map `f : Σ → N`
  is *`π₁`-injective* if `π₁(Σ, x) → π₁(N, f(x))` is injective for every `x`. An embedded sphere
  is *essential* if it is not homotopic to a constant map.
- **Topology of `M`.** `M` is *irreducible* if every embedded two-sphere in its interior bounds
  a ball (Tau Ceti's `TauCeti.IsSphereBoundsBall`), and *`P²`-irreducible* if moreover it
  contains no embedded two-sided projective plane. Isotopies of surfaces in `M` are smooth isotopies of
  embeddings (Tau Ceti `TauCeti.SmoothIsotopy`), which extend to ambient isotopies of `M` by
  GeometricTopology §3.3; an isotopy *rel `∂M`* fixes `∂M` pointwise.
- **Least area.** A member of a class `𝒞` of maps or surfaces is *least area in `𝒞`* if its area
  is the infimum of areas over `𝒞`. The classes used are: discs spanning a given curve (Layer 3),
  maps in a homotopy class (Layers 4 and 8), maps inducing a given homomorphism of fundamental
  groups up to conjugacy (Layer 5), and surfaces in an isotopy class (Layer 7). A smooth surface
  is *least area on compact subsets* if every compact subdomain `Ω` has area at most that of every
  compact surface `Ω'` with `∂Ω' = ∂Ω` that is homotopic to `Ω` relative to the boundary.
- **Stability and branch points** are those of MinimalSurfaces §6.3b–§6.3d: a branched minimal
  immersion is a nonconstant weakly conformal harmonic map, and stability is the nonnegativity of
  its second variation on admissible normal sections.

## Layer 1: the ambient: mean-convex boundary and barriers

### 1.1 Weakly mean-convex boundary

Define `IsWeaklyMeanConvex M` by `0 ≤ TauCeti.boundaryMeanCurvature q` for every boundary point
`q`. MeanCurvatureFlowDictionary §6.1 defines strict mean convexity as
`IsMeanConvex` (`0 < TauCeti.boundaryMeanCurvature q` for every `q`) and names weak mean convexity
(`H ≥ 0`) only in prose; this roadmap owns the Lean predicate for the weak notion, states that it
agrees with that prose, and proves `IsMeanConvex M → IsWeaklyMeanConvex M`. A named predicate
rather than the one-line bound is used because weak mean convexity is a hypothesis of almost every
theorem of Layers 1–8. Prove the basic properties of both notions: both are invariant under isometries and under scaling of the metric by a
positive constant; strict mean convexity is open in the `C²` topology of metrics on compact `M`;
a compact domain with smooth boundary in a Riemannian three-manifold, read as a Riemannian
manifold with boundary (RiemannianManifoldsWithConvexBoundary §3.1), has strictly convex
boundary in the sense of RiemannianManifoldsWithConvexBoundary §2.1 only if it has strictly
mean-convex boundary. Prove the product formula: for a closed surface `F` with metric `h` and
a smooth function `φ` on `[0, 1]`, the boundary of `F × [0, 1]` with metric `dt² + e^(2φ(t)) h`
has `H = −2φ'(0)` on `F × {0}` and `H = 2φ'(1)` on `F × {1}` (for the unit ball, written as
`dt² + (1 − t)² g_(S²)` near the boundary sphere `t = 0`, this gives `H = 2`).

*Needs:* MeanCurvatureFlowDictionary §6.1 (`IsMeanConvex`); RiemannianManifoldsWithConvexBoundary §1.4, §1.5,
§2.1, §3.1; Tau Ceti `TauCeti.boundaryMeanCurvature`, `TauCeti.boundaryPrincipalCurvatures`,
`TauCeti.inwardUnitNormal`.

**Checks.**

- The closed unit ball of `ℝ³` has `H = 2`: strictly mean convex. The closed exterior
  `{|x| ≥ 1}` has `H = −2`: not weakly mean convex.
- A closed round hemisphere of `S³` and `F × [0, 1]` with a product metric (`φ` constant) have
  totally geodesic, hence weakly but not strictly mean-convex, boundary.
- The solid cylinder `D² × S¹` of radius `r` in `ℝ² × S¹` has `H = 1/r > 0` but one principal
  curvature `0`: strictly mean convex and not strictly convex.
- The complement of an open horoball cusp neighbourhood in a cusped hyperbolic manifold has
  boundary tori with `H = −2` for `ν_in`: not mean convex, which is why Layer 9 modifies the
  metric in the cusp.

### 1.2 The barrier principle

Prove the barrier principle at the boundary. Let `M` have weakly mean-convex boundary and let
`u : Σ → M` be a branched minimal immersion (MinimalSurfaces §6.3b) of a connected Riemann
surface, smooth up to `∂Σ`. If `u(p) ∈ ∂M` for an interior point `p` of `Σ`, then `u(Σ)` is
contained in a component of `∂M` on which `H ≡ 0`; in particular, if `∂M` is strictly mean
convex, `u` maps the interior of `Σ` into the interior of `M`. Prove the same for a smooth
embedded minimal surface with boundary, and the one-sided form at the boundary of the surface:
if `u(∂Σ) ⊂ int M`, then `u(Σ) ⊂ int M` unless `u(Σ)` lies in a component of `∂M`. Route, proved
here (the comparison in MinimalSurfaces §3.2 and GeometricCurrents G6.1 is between two minimal
hypersurfaces, and has no supersolution form): at a regular point of `u` write the image and `∂M`
as graphs `w` and `b` over the common tangent plane in normal coordinates, `w ≥ b` on the side of
`M`; the minimal-surface operator `Q` gives `Q(w) = 0` and `Q(b) ≤ 0` (the sign of `H ≥ 0` for the
inward normal), and the difference `w − b ≥ 0`, vanishing at the touching point, satisfies a
linear uniformly elliptic inequality `L(w − b) ≤ 0` with bounded coefficients obtained by the
mean value theorem; the strong maximum principle and the Hopf lemma of PDE §3.2 give `w ≡ b`
near the point, so the coincidence set is open and closed; at a branch point of order `k`, the factorization
`u_z = z^k ψ` of MinimalSurfaces §6.3b and the comparison on the sheets of the image near `p`
reduce to the regular case.

*Needs:* §1.1; MinimalSurfaces §6.3b; PDE §3.2.

**Checks.**

- In the unit ball every flat disc `{x₃ = t} ∩ B`, `|t| < 1`, meets `∂B` only along its boundary
  circle, as the principle requires; and the ball contains no closed minimal surface, since such a
  surface would touch the boundary of the smallest ball about the origin containing it.
- Weak case: in the round hemisphere of `S³` the boundary great sphere is itself minimal, so the
  alternative "contained in a component of `∂M`" occurs.

### 1.3 Mean-convex foliations and confinement

Let `U ⊂ M` be open and `f : U → (a, b)` a smooth proper submersion whose level sets
`L_t = f⁻¹(t)` are closed surfaces with mean curvature vector a nonnegative multiple of
`−∇f`, so that each sublevel set `{f ≤ t}` has weakly mean-convex boundary in the sense of §1.1
(it is mean convex as seen from `{f ≤ t}`). Prove the *confinement lemma*: a compact connected
branched minimal surface in `M` whose boundary, possibly empty, lies in `M ∖ {f > t₀}` does not
meet `{f > t₀}`, unless it is contained in one leaf `L_t` with `t > t₀` that is minimal. Prove
the *flaring end*: for a closed surface `F` with metric `h`, the end `F × [0, ∞)` with metric
`dt² + e^(2t) h` has every leaf `F × {t}` strictly mean convex as seen from `F × [0, t]`, with
`H = 2`, sectional curvatures bounded in terms of those of `h`, injectivity radius bounded below,
and area of `F × {t}` equal to `e^(2t)` times that of `F`; the projection `F × [s, ∞) → F × {s}`
and the maps `(x, t) ↦ (x, s + λ(t − s))`, `0 < λ ≤ 1`, on `F × [s, ∞)` are `1`-Lipschitz, so
they do not increase length, energy or area.

*Needs:* §1.2; RiemannianGeometry R5a.

**Checks.**

- The horospherical tori of a hyperbolic cusp `T² × [0, ∞)` with metric `dt² + e^(−2t) h`
  have `H = 2` as seen from the cusp side `F × [t, ∞)`; the flaring end is the same metric with
  `t` reversed, which is why its leaves are mean convex as seen from `F × [0, t]`.
- Without the sign condition the lemma fails: for `f = −|x|` on `ℝ³ ∖ {0}` the sublevel sets
  `{|x| ≥ −t}` have mean-concave boundary, and for `t₀ = −1` the flat disc
  `{x₃ = 1/2, x₁² + x₂² ≤ 4}` has boundary in `{f ≤ t₀}` and enters `{f > t₀} = {|x| < 1}`.

### 1.4 The flaring extension

Prove: every compact Riemannian three-manifold `M` with strictly mean-convex boundary is, by an
isometric embedding onto a compact domain, contained in a complete Riemannian three-manifold
`N` without boundary such that

1. `N ∖ int M` is a product collar `∂M × [0, ∞)`, with `∂M × {0} = ∂M`, whose leaves
   `∂M × {t}`, `t ≥ 0`, are strictly mean convex as seen from `M ∪ ∂M × [0, t]`;
2. on `∂M × [1, ∞)` the metric is `dt² + e^(2(t − 1)) h₁`, where `h₁` is the metric that the
   collar metric built in the route below induces on the leaf at `t = 1`, so that `N` has bounded curvature and injectivity radius bounded below;
3. for `K_s = M ∪ ∂M × [0, s]` and `s ≥ 1`, there is a `1`-Lipschitz retraction `N → K_s`
   homotopic to the identity, and for every `δ > 0` a smooth embedding `N → K_(s+δ)`, isotopic to
   the identity and equal to it on `K_s`, that is `1`-Lipschitz;
4. every compact branched minimal surface in `N` with boundary in `M`, and every closed one,
   lies in `M`, and lies in `int M` unless it is contained in a component of `∂M`.

Prove the approximation of a weakly mean-convex boundary from inside: if `∂M` is weakly mean
convex for the metric `g` of the compact `M`, there are smooth metrics `g_k`, `k ≥ 1`, on `M`,
equal to `g` outside a fixed collar of `∂M` and inducing the same metric on `∂M`, such that
`g_k → g` in `C^∞` and `∂M` has mean curvature `H + 1/k > 0` for `g_k`; they extend to smooth
metrics `g̃_k` on the collar extension `M̃` of RiemannianManifoldsWithConvexBoundary §3.3
converging in `C^∞` to an extension `g̃` of `g`. Route: in boundary normal coordinates of `g̃`
(RiemannianManifoldsWithConvexBoundary §3.4, §4.4), `g̃ = ds² + h_s` for `|s| < δ`, `s ≥ 0` in `M`;
put `g̃_k = ds² + e^(2φ_k(s)) h_s` with `φ_k(s) = −s χ(s)/(2k)`, `χ` a cutoff equal to `1`
near `0` and supported in `(−δ, δ)`; the computation of §1.1's product formula gives the mean
curvature `H − 2φ_k'(0) = H + 1/k` on `∂M`, and `φ_k → 0` in `C^∞`.

Consequently, for every variational problem of Layers 3–8 posed in `M` (a homotopy class, a
class of maps inducing a given homomorphism of `π₁`, a class of discs spanning a curve in `M`,
an isotopy class): when `∂M` is strictly mean convex, minimizing sequences in `N` may be replaced
by sequences in the compact set `K₂` of no larger area or energy, the infimum over `N` equals the
infimum over `M`, and a minimizer in `N` lies in `M`. When `∂M` is only weakly mean convex, the
problem is solved for each `g_k` and the minimizers, which lie in `M`, are passed to the limit
`k → ∞`: since `(1 + ε_k)⁻¹ g ≤ g_k ≤ (1 + ε_k) g` with `ε_k → 0`, their `g`-areas and
`g`-energies tend to the infimum for `g` over maps into `M`; the compactness argument by which the
layer extracts its minimizer applies to them with constants uniform in `k`, because its estimates
read the metric only near the image, which lies in `M`, and are taken for the `g̃_k` on `M̃`; and
the limit is a minimizer for `g` in `M`, which lies in `int M` unless it is contained in a
component of `∂M` (§1.2). This is the reduction by which every existence theorem below is
proved first for closed ambient manifolds, where the analysis of Layer 2 applies to maps into a
compact subset of `N`, and then read in mean-convex ambients.

Route for `N`: extend `g` across `∂M` (RiemannianManifoldsWithConvexBoundary §3.3, §3.4) and
write the extension as `dt² + h_t` in boundary normal coordinates (§4.4 there), `t ≥ 0` outside
`M`; since `H > 0` on the compact `∂M`, the leaves with `0 ≤ t ≤ t₀` are strictly mean convex for
some `t₀ ∈ (0, 1)` inside the range of these coordinates. On `∂M × [0, ∞)` take the metric
`dt² + e^(2ψ(t)) h_(σ(t))`, with `σ` smooth and nondecreasing, `σ(t) = t` on `[0, t₀/2]` and
`σ ≡ t₀` on `[t₀, ∞)`, and `ψ` smooth with `ψ ≡ 0` on `[0, t₀/2]`, `ψ' > 0` on `(t₀/2, ∞)` and `ψ' = 1` on `[1, ∞)`. The metric is smooth
across `∂M`, since it equals the extension for `t ≤ t₀/2`, and the leaf at `t` has mean curvature
`2ψ'(t) + σ'(t) H(σ(t))`, with `H(σ(t))` the positive mean curvature of the leaf `σ(t)` of the
extension, so every leaf is strictly mean convex; on `[1, ∞)` this is item 2. Item 3 is §1.3's
flaring-end maps; item 4 is §1.3 applied to `f = t` on the collar.

*Needs:* §1.1, §1.3; RiemannianManifoldsWithConvexBoundary §3.3, §3.4, §4.4; GeometricTopology
§1.1.

**Checks.**

- For the unit ball of `ℝ³` one choice of `N` is `ℝ³` with the metric `dr² + ρ(r)² g_(S²)`, where
  `ρ` is smooth with `ρ(r) = r` near `[0, 1]`, `ρ' > 0`, and `ρ(r) = ρ(2) e^(r−2)` for `r ≥ 2`
  (possible because `log ρ` need only pass from slope `1/r` to slope `1` with positive slope); the
  sphere `|x| = r` has `H = 2ρ'(r)/ρ(r) > 0` as seen from inside, and `H = 2` at `r = 1`. By
  contrast, `dr² + r² e^(2λ(r−1)) g_(S²)` for `r ≥ 1`, Euclidean inside, is only Lipschitz across
  the unit sphere: the `r`-derivative of its angular coefficient is `2 + 2λ` outside and `2` inside.
- Strict mean convexity is needed for `N`: the closed round hemisphere of `S³` has minimal
  boundary with Jacobi operator `Δ + 2`. The metric of a smooth `N` agrees to all orders at `∂M`
  with the round metric of `S³`, so a leaf near `∂M`, a normal graph of `tφ + O(t²)` with
  `φ > 0`, has `∫ H = −2t ∫ φ + O(t²) < 0`, and no `N` satisfies item 1; the hemisphere is
  reached through the metrics `g_k`, for which its boundary has `H = 1/k`.
- Item 4 needs mean convexity: for the shell `M = {1 ≤ |x| ≤ 3}` of `ℝ³`, whose inner boundary
  sphere has `H = −2`, the flat disc `{x₃ = 1/2, x₁² + x₂² ≤ 4}` has boundary in `M` and passes
  through the inner ball, so no extension `N` of `M` satisfies item 4.

### Dependencies

RiemannianManifoldsWithConvexBoundary Layers 1–3 and §4.4; MeanCurvatureFlowDictionary §6.1;
MinimalSurfaces §6.3b; PDE §3.2. Layers 3–10 use §1.4 to pass from closed
to mean-convex ambients.

## Layer 2: finite-energy maps of surfaces

Throughout this layer `N` is a Riemannian manifold of dimension `n ≥ 2` without boundary,
`K ⊂ N` a compact set, and `ι : U → ℝ^k` a smooth embedding of a relatively compact open
neighbourhood `U` of `K` that is retractive in the sense of SobolevMapsBetweenManifolds §9.2,
with retraction `ϖ` defined on an open neighbourhood of `ι(U)`; one is given by Whitney embedding
of a compact smooth domain containing `Ū` and the nearest-point retraction of its tubular
neighbourhood (GeometricTopology Layer 1). When `N` is closed, `K = N`.

### 2.1 Sobolev maps of a Riemann surface into a compact set

For a compact Riemann surface `Σ`, possibly with boundary, and `1 ≤ p < ∞`, define
`W^{1,p}(Σ, K)` as the set of `u ∈ W^{1,p}(Σ; ℝ^k)` with `u(x) ∈ ι(K)` almost everywhere,
normed from `ℝ^k`, and prove that it does not depend on `ι`: two embeddings give the same set
and equivalent topologies. It is the analogue, for a compact source with boundary and a compact
subset of the target, of SobolevMapsBetweenManifolds §10.1's extrinsic space, which needs a
compact boundaryless source; for `p > 2` its members are continuous (Morrey) and it is a smooth Banach manifold whose
tangent space at `u` is `W^{1,p}(Σ, u*TN)`. Prove: the energy `E(u) = ½ ∫ |du|²_g` depends only
on the conformal class of `Σ` and on the metric of `N`, not on `ι`; `A(u) ≤ E(u)`, with equality
exactly when `u` is weakly conformal, `|u_x| = |u_y|` and `⟨u_x, u_y⟩ = 0` almost everywhere in
every conformal coordinate. The energy and area on `Σ` are glued from charts: on a conformal
chart `φ : V → ℝ²` of `Σ` and the restriction of `u` to `V`, they are Tau Ceti's
`TauCeti.mapDirichletEnergyOn` and `TauCeti.parametricAreaOn` of `u ∘ φ⁻¹` on `φ(V)`, which are
invariant under conformal changes of chart; for a finite cover by conformal charts and a
subordinate measurable partition `{V_i}`, `E(u) = Σ_i E(u|_(V_i))` and likewise for `A`,
independently of the cover and partition. Prove: for every `u` and every `ε > 0` there is a smooth conformal
structure on `Σ`, in the same topological class, for which `E(u) ≤ A(u) + ε`, and for Lipschitz
`u` on the disc there is a reparametrization by a homeomorphism of the disc with this property
(the Morrey `ε`-conformality lemma). On a chart these quantities are Tau Ceti's
`TauCeti.mapDirichletEnergyOn` and `TauCeti.parametricAreaOn`, and the inequality is
`TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`.

*Needs:* SobolevMapsBetweenManifolds §4.2, §5.1, §10.1, §10.2; PDE §1.4, §1.6;
RiemannianGeometry R6; RiemannianGeometry/Surfaces §5.1; PseudoholomorphicCurveAnalysis §2.4; Tau Ceti
`TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn`,
`TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`,
`TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`.

**Checks.**

- `u(x, y) = (x, 2y)` from the unit square to `ℝ²` has `E = 5/2`, `A = 2`: not conformal, and
  `E > A`.
- Conformal invariance: for a Möbius transformation `φ` of the disc, `E(u ∘ φ) = E(u)`.

### 2.2 Traces, weak compactness and the Courant–Lebesgue lemma

Prove, for `Σ` with boundary: every `u ∈ W^{1,2}(Σ, K)` has a trace in `L²(∂Σ; ℝ^k)` (PDE §1.6)
with values in `ι(K)` almost everywhere; `W^{1,2}(Σ, K)` is weakly sequentially closed in
`W^{1,2}(Σ; ℝ^k)`, `E` is weakly lower semicontinuous, and bounded sequences have weakly
convergent subsequences converging strongly in `L²`. Prove the *Courant–Lebesgue lemma*: for
`u ∈ W^{1,2}(D, K)` on the unit disc, `p ∈ D̄` and `0 < δ < 1`, there is `ρ ∈ (δ, √δ)` with
`osc(u|_(∂B_ρ(p) ∩ D̄)) ≤ (8π E(u) / log(1/δ))^(1/2)`. Deduce the *three-point condition*: for a
Jordan curve `Γ` and maps whose traces are monotone parametrizations of `Γ` sending three fixed
points of `∂D` to three fixed points of `Γ`, a bound on the energy gives an equicontinuous family
of traces.

*Needs:* §2.1; PDE §1.6.

**Checks.**

- The bound is invariant under the Möbius group, and without the three-point normalization the
  family `u ∘ φ_j`, `φ_j` Möbius maps concentrating at a boundary point, has bounded energy and
  traces that are not equicontinuous.

### 2.3 Harmonic maps and the Hopf differential

Call `u ∈ W^{1,2}(Σ, K)` *weakly harmonic* if `d/dt E(ϖ ∘ (u + tφ))|_(t=0) = 0` for every
`φ ∈ C_c^∞(int Σ; ℝ^k)`, equivalently `Δu + A_ι(u)(du, du) = 0` weakly, `A_ι` the second
fundamental form of `ι(U)`. Prove: the definition does not depend on `ι`; a smooth weakly
harmonic map is harmonic in the sense of MinimalSurfaces §6.3b (`D_(z̄) u_z = 0`); for a
harmonic map the *Hopf differential* `Φ(u) = ⟨u_z, u_z⟩ dz²` is a holomorphic quadratic
differential on `int Σ`; a weakly harmonic map that is stationary for variations of the
domain (`d/dt E(u ∘ φ_t) = 0` for flows `φ_t` of smooth vector fields tangent to `∂Σ`) has
`Φ(u)` holomorphic in the weak sense, hence holomorphic, and real on `∂Σ` in a conformal
coordinate of a half-disc. Deduce: on the disc and on the sphere such a map is weakly conformal;
on a closed surface of genus `γ ≥ 1` it is weakly conformal if moreover it is stationary for
variations of the conformal structure. For the last, prove the first-variation formula: for a
smooth family of conformal structures with Beltrami differential `μ` at `t = 0` (TeichmullerGeometry
§0.1's carrier `A^(0,1)(X, T_X)`), `d/dt E(u)|_(t=0) = −2 Re ∫_Σ Φ(u) μ`, the integrand being the
natural pairing of a quadratic differential with a Beltrami differential; choosing
`μ = ρ⁻¹ Φ̄`, `Φ̄` the conjugate of `Φ(u)`, for a conformal metric `ρ |dz|²` gives `∫ ρ⁻¹ |Φ(u)|² = 0`, so `Φ(u) = 0`.

*Needs:* §2.1; PseudoholomorphicCurveAnalysis §2.4, §3.2; MinimalSurfaces §6.3b;
TeichmullerGeometry §0.1.

**Checks.**

- The holomorphic map `z ↦ z²` from the disc to `ℂ = ℝ²` is harmonic with `Φ = 0`; the harmonic
  map `(x, y) ↦ (x, 2y)` has `Φ = −(3/4) dz²`, constant and nonzero.
- On the torus `ℂ/(ℤ + iℤ)` the harmonic map `(x, y) ↦ (cos 2πx, sin 2πx, cos 2πy, sin 2πy)` into
  `ℝ⁴` has `Φ = 0`; for `ℂ/(ℤ + 2iℤ)` the analogous map into the product of circles of the same
  radius has `Φ ≠ 0`, and the stationary conformal structure is the one making the image flat
  square, as §2.3 predicts.

### 2.4 Regularity, removable singularities and minimal immersions

Prove: (i) *`ε`-regularity*: there is `ε₀ > 0`, depending on `K` and `ι`, such that a weakly
harmonic `u` with `E(u|_(B_r(p))) < ε₀` on a coordinate disc that is continuous there, or that is
energy minimizing among maps with its trace on `∂B_r(p)`, is smooth on `B_(r/2)(p)` with
`r ‖du‖_(C⁰(B_(r/2)(p))) ≤ C E(u|_(B_r(p)))^(1/2)`; (ii) *Morrey's regularity theorem*: an energy
minimizer among maps with given trace on `∂B` is smooth in the interior; (iii) *removable
singularities*: a smooth harmonic map of finite energy on a punctured disc extends smoothly
across the puncture; (iv) a nonconstant harmonic map of the sphere has energy at least `ε₀`;
(v) a smooth weakly conformal harmonic map is constant or a branched minimal immersion in the
sense of MinimalSurfaces §6.3b, and its area equals its energy. Route for (i) and (iii):
the Bochner inequality `Δ|du|² ≥ −C|du|⁴` and the mean value inequality for subharmonic functions
(PDE §3.1),
as in Sacks–Uhlenbeck [SU1, the section on ε-regularity]; for (ii), Morrey's lemma on Dirichlet growth with
PDE §1.7.

*Needs:* §§2.1–2.3; PDE §1.7, §3.1, §3.2, §4.1, §5.1; MinimalSurfaces §6.3b.

**Checks.**

- The bound in (iv) is attained up to constants: the identity of the round unit `S²` has energy
  `4π`, and a harmonic sphere of smaller energy than `ε₀` is constant.
- Removable singularity needs finite energy: `z ↦ e^(1/z)`, holomorphic into `ℂ ⊂ S²` on the
  punctured disc, has infinite energy near `0` and no limit there.
- Regularity of all weakly harmonic maps fails in dimension three: `x/|x|` from the ball of
  `ℝ³` to `S²` is weakly harmonic and discontinuous, so (i) uses the dimension of the domain.

### Dependencies

Layer 1 only through the choice of `K`. SobolevMapsBetweenManifolds Layers 4, 5 and 10;
PDE Layers 1, 2 and 4; PseudoholomorphicCurveAnalysis §2.4 and §3.2; MinimalSurfaces
§6.3b; Surfaces §5.1; TeichmullerGeometry §0.1 (§2.3). Poincare3D §9.2, §9.3 and §9.5 build their
own Sobolev compactness and harmonic replacement for their special cases; this layer is the
general theory of the same objects.

## Layer 3: the Plateau problem

### 3.1 Existence of least-area discs

Let `N` be closed of dimension `n ≥ 3`, or a mean-convex ambient (`n = 3`), and let `Γ ⊂ N` be
a rectifiable Jordan curve that is null-homotopic in `N` (in `M`, for a mean-convex ambient).
Let `𝒟(Γ)` be the set of `u ∈ W^{1,2}(D, K)` (§2.1, with `K = N` for closed `N` and `K = K₂` of
§1.4 for a mean-convex ambient with strictly mean-convex boundary, the weakly mean-convex case
following by the approximation of §1.4) whose `L²` trace on `∂D` (§2.2) has a continuous
representative that is a *weakly monotone parametrization* of `Γ`: a continuous surjection `∂D → Γ` that is a
uniform limit of homeomorphisms `∂D → Γ` of one fixed orientation. Prove (Douglas, Radó, Morrey
[Morrey, the existence theorem for Plateau's problem in a homogeneously regular Riemannian
manifold]): `𝒟(Γ)` is nonempty, and
there is `u ∈ 𝒟(Γ)` with `E(u) = A(u) = inf_(𝒟(Γ)) A = inf_(𝒟(Γ)) E`; `u` is continuous on
`D̄`, weakly conformal, harmonic in the interior and its trace is a homeomorphism onto `Γ`. The
infimum equals the infimum of areas of Lipschitz discs spanning `Γ`, so it is Poincare3D §9.2's
filling area `Fill_g(Γ)` when `Γ` is a `C¹` curve. Route: minimize `E` over `𝒟(Γ)` with
the three-point normalization; §2.2 gives compactness of a minimizing sequence and continuity of
the trace of the limit; minimization of `E` over all reparametrizations of the domain gives
weak conformality by §2.3; §2.1 converts least energy into least area; for a mean-convex ambient
pass through §1.4. No assumption on `π₂(N)` is needed, because the class `𝒟(Γ)` is not a
homotopy class: energy lost to bubbles in a minimizing sequence only lowers the limit.
Poincare3D §9.3's disc existence is the case of a closed `M` with `π₂(M) = 0` and a `C²` curve.

*Needs:* §2.1, §2.2, §2.3, §1.4; Poincare3D §9.2.

**Checks.**

- Comparison with GeometricCurrents G5: for a Jordan curve `Γ ⊂ ℝ³` the current `u_#[D]` of the
  least-area disc is an integral filling of `[Γ]`, so the mass of G5's minimizing integral filling
  is at most `inf_(𝒟(Γ)) A`. (The inequality can be strict, by the unknotted curves of
  Almgren–Thurston [AT], which bound no embedded surface of genus less than two in their convex
  hull; making this precise needs Hardt–Simon boundary regularity of the minimizing current, which
  no supplier provides, so the Check records only the inequality.)
- A round circle of radius `r` in `ℝ³` (or in a small convex ball of `N`): the flat disc,
  of area `πr²`.
- A great circle of the round `S³` bounds two hemispheres of a great sphere, each of area
  `2π`, and the least-area disc is not unique.
- A curve that is not null-homotopic, the core of a solid torus, has `𝒟(Γ) = ∅`.

### 3.2 Interior and boundary regularity

Prove that the minimizer of §3.1 is smooth in the interior (§2.4 (ii)) and is a branched
minimal immersion of the open disc (§2.4 (v)), or constant only if `Γ` is a point. Prove the
boundary regularity theorem (Hildebrandt [Hildebrandt]; Heinz–Hildebrandt): if `Γ` is of class
`C^(k,α)`, `k ≥ 1`, `0 < α < 1`, the minimizer is of class `C^(k,α)` on `D̄`. Prove that the
interior branch set is finite and that the area-minimizing property passes to subdiscs: for a
disc `B ⊂ D` with Jordan boundary `u(∂B)`, `u|_B` is least area among discs spanning `u(∂B)`.

*Needs:* §3.1; §2.4; PDE §1.7, §5.1, §5.2; MinimalSurfaces §6.3b.

**Checks.**

- A polygonal Jordan curve has a least-area disc that is not `C¹` at the vertices: the
  regularity statement needs `k ≥ 1`.

### 3.3 No interior branch points in dimension three

Prove (Osserman [Osserman]; Gulliver [Gulliver]; Alt [Alt]): in a Riemannian three-manifold, a
branched minimal immersion of the disc that is least area among discs spanning its boundary
curve has no interior branch points, so its interior is an immersed minimal surface. Treat
*true* branch points (near which `u` is not a composition `v ∘ q` of an immersion `v` with a
branched cover `q`) by Osserman's and Gulliver's cut-and-paste argument, which produces a disc of
strictly smaller area, and *false* branch points by Gulliver's and Alt's argument on the
local branched cover. Prove the same for the minimizers of Layers 4 and 5 that are least area in
their classes, once those layers construct them: §4.4 and §5.3 cite this section.

*Needs:* §3.2; MinimalSurfaces §6.3b, §6.3d.

**Checks.**

- The statement is false in dimension four: the holomorphic disc `z ↦ (z², z³)` of
  MinimalSurfaces §6.3b is area minimizing in `ℂ²` (calibrated, CalibratedGeometry) and has a
  branch point at `0`.

### Dependencies

Layers 1–2; Poincare3D §9.2 (comparison); MinimalSurfaces §6.3b, §6.3d; PDE Layers 1 and 4.

## Layer 4: minimal spheres

### 4.1 The `α`-energy

For `α > 1` and a closed Riemann surface `Σ`, define on `W^{1,2α}(Σ, N)`, `N` closed, the
`α`-energy `E_α(u) = ½ ∫_Σ (1 + |du|²)^α dμ` for a fixed metric of the conformal class. Prove
[SU1, the section on the α-energy]: `W^{1,2α}(Σ, N)` is a smooth Banach manifold of continuous maps whose connected
components are exactly the homotopy classes of continuous maps `Σ → N`; `E_α` is `C²` on it,
coercive and weakly lower semicontinuous; every homotopy class contains a minimizer of `E_α`, by
the direct method (a minimizing sequence is bounded in `W^{1,2α}`, a subsequence converges weakly
and, by the compact embedding into `C⁰`, uniformly, so the limit lies in the same homotopy class);
a minimizer is a smooth critical point (an `α`-harmonic map) by elliptic regularity for the
Euler–Lagrange system; and `E_α(u) → E(u) + ½ Area(Σ)` as `α ↓ 1` for each fixed smooth `u`.

*Needs:* §2.1; SobolevMapsBetweenManifolds §10.3; PDE §1.4, §5.1, §5.2.

**Checks.**

- For `Σ = S²` and `N = S²`, the class of degree `d` has `inf E = 4π|d|`, attained by
  rational maps of degree `d` (and their conjugates for `d < 0`).

### 4.2 Uniform estimates and convergence as `α ↓ 1`

Prove the uniform `ε`-regularity of `α`-harmonic maps [SU1, the main estimate for α-harmonic maps]: there are
`ε₀ > 0` and `α₀ > 1` such that for `1 < α < α₀` an `α`-harmonic map with
`E(u|_(B_r(p))) < ε₀` satisfies a `W^{1,q}` bound on `B_(r/2)(p)` for some `q > 2`, uniform in `α`,
which elliptic bootstrapping (PDE §5.1, §5.2) upgrades to
`‖du‖_(C^k(B_(r/4)(p))) ≤ C_k(r) E(u|_(B_r(p)))^(1/2)`. Deduce
[SU1, the convergence section]: if `α_j ↓ 1` and `u_j` are `α_j`-harmonic with bounded energy, a subsequence
converges in `C^∞_loc(Σ ∖ P)` to a harmonic map `u : Σ → N`, `P` finite with at most
`sup E(u_j)/ε₀` points; `u` extends smoothly to `Σ` by §2.4 (iii); and at each point of `P` a
rescaling of the `u_j` converges to a nonconstant harmonic map `S² → N` (a *bubble*). If `u_j`
minimize `E_(α_j)` in one homotopy class and `P = ∅`, `u` is in that class and minimizes `E` there.
The uniform estimate for `α`-harmonic maps is the new input; once it gives `C^∞_loc` convergence
off a finite set, the extraction of bubbles, energy quantization and removal of singularities are
Poincare3D §9.5's bubble-compactness and removable-singularity analysis, read for a target of any
dimension (its arguments use the dimension of the domain only), together with §2.4.

*Needs:* §4.1; §2.4; Poincare3D §9.5.

**Checks.**

- The rational maps `z ↦ jz` of the Riemann sphere, all of degree `1`, converge to the constant
  `∞` off `{0}` with a bubble at `0` of energy `4π`: concentration loses the degree.

### 4.3 Minimal spheres generating `π₂`

Prove [SU1, the existence section]: if the universal cover of the closed manifold `N` is not
contractible, there is a nonconstant harmonic map `S² → N`, which is a conformal branched minimal
immersion (§2.3, §2.4 (v)); and `π₂(N)` is generated, as a module over `ℤ[π₁(N)]`, by classes of
conformal branched minimal immersions `S² → N`, each of least energy, hence least area, in its
free homotopy class. Prove that the least area `a(N)` of a nonconstant conformal harmonic sphere
is positive. When `π₂(N) ≠ 0`, let `W₂(N)` be the infimum of areas of non-nullhomotopic sphere maps,
which is Poincare3D §9.5's least sphere area when `N` is three-dimensional; then `a(N) ≤ W₂(N)`, and `W₂(N)` is the least area of a
non-nullhomotopic conformal harmonic sphere. The inequality can be strict, because a
nullhomotopic harmonic sphere can have smaller area. Poincare3D §9.5 gives the single least-area
essential sphere; this section adds the minimizers in every class, the generation of `π₂` as a
`ℤ[π₁]`-module, the case `π₂(N) = 0` with noncontractible universal cover, and targets of every
dimension. Route: induction on energy levels; at each level a minimizing sequence of
`α`-harmonic maps converges with bubbles by §4.2, and the limit together with its bubbles
represents the class as a sum, in `π₂`, of classes of lower or equal energy acted on by
`π₁(N)`.

*Needs:* §4.2; §2.3, §2.4; Poincare3D §9.5.

**Checks.**

- `N = S² × S¹`: `π₂ ≅ ℤ` is generated by the totally geodesic `S² × {θ}`, of area `4π` for the
  unit round factor.
- `N = T³` with a flat metric, or a closed hyperbolic manifold: nonpositively curved, so a
  harmonic sphere lifts to the universal cover, a Hadamard manifold, where the squared distance
  from a fixed point, composed with the sphere, has Laplacian at least `2|du|²`; integrating over
  `S²` gives `du = 0`, so there are no nonconstant harmonic spheres. Asphericity alone does not
  exclude them: a metric on `T³` equal to `dρ² + φ(ρ)² g_(S²)` on a ball, with `φ(ρ) = ρ` near the
  centre and near the boundary of the ball and `φ'(ρ₀) = 0` at an interior `ρ₀`, makes the sphere
  `ρ = ρ₀` totally geodesic, a nonconstant conformal harmonic sphere, nullhomotopic since
  `π₂(T³) = 0`.
- Strict inequality `a(N) < W₂(N)` needs a nullhomotopic harmonic sphere of small area: in
  `S²(R) × S³(r)` with `r` much smaller than `R`, a totally geodesic `{p} × S²` inside the
  `S³(r)` factor has area `4πr² < 4πR²`, the area of the essential `S²(R) × {q}`, which realizes
  `W₂`.

### 4.4 Least-area spheres in three-manifolds are immersions

Prove that in a closed Riemannian three-manifold, or a mean-convex ambient, a branched minimal
sphere of least area in its homotopy class has no branch points (§3.3) and is an immersion, and
that the generating spheres of §4.3 can be taken immersed.

*Needs:* §4.3; §3.3; §1.4.

### Dependencies

Layers 1–3; Poincare3D §9.5; SobolevMapsBetweenManifolds §10.3; PDE §5.1, §5.2.

## Layer 5: incompressible minimal surfaces of higher genus

### 5.1 Energy over the moduli of conformal structures

For a closed connected orientable surface `Σ` with `χ(Σ) ≤ 0` and a continuous map
`f : Σ → N`, `N` closed, let `𝒜(f)` be the set of pairs `(c, u)` of a conformal
structure `c` on `Σ` and a continuous `u ∈ W^{1,2}(Σ, N)` such that `u_* = f_*` on `π₁` up to
conjugacy by a path. Prove: `inf_(𝒜(f)) E = inf_(𝒜(f)) A` over `C¹` maps, by §2.1; the energy is
invariant under pulling `(c, u)` back by a diffeomorphism of `Σ`, so the infimum is over the
moduli space of conformal structures; and every `c` has a unique complete constant-curvature
metric in its class, of curvature `−1` for `χ < 0` (ComplexCurveModuli §0.4) and of area one and
curvature `0` for `χ = 0` (ComplexCurveModuli §0.3). Nonorientable surfaces are treated through
their orientation double covers where they are needed (§5.4, §8.1); the equivariance under the
antiholomorphic deck involution is not an instance of MinimalSurfaces §6.3b, which treats
holomorphic deck groups, and Layer 5 does not use it.

*Needs:* §2.1; ComplexCurveModuli §0.3, §0.4.

### 5.2 Nondegeneration for `π₁`-injective maps

Prove [SY, the sections on the existence argument]: if `f` is `π₁`-injective and `(c_j, u_j)` is a minimizing sequence in `𝒜(f)`,
the systoles of the constant-curvature metrics of `c_j` are bounded below by a positive constant
depending on `inf E`, `N` and `χ(Σ)`. Route: a closed geodesic of length `ℓ` in the metric of `c_j`
has an embedded collar of modulus at least `π/ℓ − 1` (ComplexCurveModuli §6.2, and for `χ = 0`
the flat cylinder); by the Courant–Lebesgue argument of §2.2 on the collar, some core curve has
image of length at most `C (E(u_j) ℓ)^(1/2)`; if this is below the length of the shortest
non-contractible loop of `N`, the core curve is null-homotopic in `N`, against `π₁`-injectivity,
since the core of a collar is essential in `Σ`. Conclude by thick-core compactness
(ComplexCurveModuli §6.2, and the compactness of flat tori and Klein bottles with systole bounded
below) that after pulling back by diffeomorphisms of `Σ` the `c_j` converge smoothly.

*Needs:* §5.1; §2.2; ComplexCurveModuli §6.2.

**Checks.**

- Injectivity is needed: the constant map of a torus into any `N` has energy `0` for every
  conformal structure and any structure is minimizing; a map of a torus killing one generator
  minimizes along a degenerating sequence of flat tori.

### 5.3 The existence theorem

Prove (Schoen–Yau [SY, the existence theorem]; Sacks–Uhlenbeck [SU2]): for `Σ`, `f` as in §5.2 with `f`
`π₁`-injective and `N` closed, there are a conformal structure `c` and a branched
minimal immersion `h : (Σ, c) → N` with `h_* = f_*` on `π₁` up to conjugacy and
`A(h) = inf_(𝒜(f)) A`; if `π₂(N) = 0`, `h` is homotopic to `f` and is least area in the homotopy
class of `f`. For a mean-convex ambient `M` the same holds with `h` mapping into `M`, by §1.4.
Route: §5.2
gives a convergent sequence of conformal structures; for each fixed limit structure, §4.1–§4.2 on
`(Σ, c)` produce an energy minimizer among maps with the given action on `π₁`, bubbles carrying
no `π₁` data; the minimizer is stationary for variations of the conformal structure, so
conformal by §2.3, and a branched minimal immersion by §2.4 (v). In dimension three `h` is an
immersion (§3.3).

*Needs:* §5.2; §4.1, §4.2; §2.3, §2.4; §3.3; §1.4; MinimalSurfaces §6.3b; GeometricTopology
§8.1 (an irreducible orientable three-manifold with infinite `π₁` is aspherical).

**Checks.**

- The flat torus `T³ = ℝ³/ℤ³` and the inclusion of `T² × {0}`: the least-area representative
  is any flat totally geodesic `T² × {t}`, of area `1`, and the minimizers are not unique.
- A closed hyperbolic manifold containing a totally geodesic surface `S`: `S` is least area
  in its class, with area `2π|χ(S)|` (§8.5).

### 5.4 Positive scalar curvature

Prove (Schoen–Yau [SY, the section on nonnegative scalar curvature]): let `M` be a closed Riemannian three-manifold with scalar curvature
`R > 0` (`Bundle.ContMDiffRiemannianMetric.scalarCurvature`). Then no closed surface `Σ` with
`χ(Σ) ≤ 0` admits a `π₁`-injective map to `M`; equivalently, `π₁(M)` has no subgroup isomorphic
to the fundamental group of such a surface. Route: pass to the orientation double covers of `M`
and of `Σ`, which preserves `π₁`-injectivity, so that `M` and `Σ` are orientable; §5.3 gives a
least-area immersion `h`, two-sided because both are orientable; least area gives stability in
the sense of MinimalSurfaces §6.3d; test it with `φ = 1` and the Gauss equation in the form
`Ric(ν, ν) + |A|² = ½R − K_Σ + ½|A|²` to get `∫_Σ (½R + ½|A|²) dμ ≤ ∫_Σ K_Σ dμ = 2πχ(Σ) ≤ 0`
(PositiveMass §3.1), a contradiction. Deduce that the three-torus, and every closed three-manifold
containing a `π₁`-injective torus, admits no metric of positive scalar curvature.

*Needs:* §5.3; MinimalSurfaces §6.3c, §6.3d; RiemannianGeometry R5a, R5b; PositiveMass §3.1;
Tau Ceti `Bundle.ContMDiffRiemannianMetric.scalarCurvature`.

**Checks.**

- `S² × S¹` has `R > 0` for the product of a round sphere and a circle, and `π₁ = ℤ` contains no
  surface group of `χ ≤ 0`; consistent.
- `T³` with its flat metric has `R = 0` and contains `π₁`-injective tori: the strict inequality
  `R > 0` is used.

### Dependencies

Layers 1–4; ComplexCurveModuli §0.4 and §6.2; PositiveMass §3.1; GeometricTopology §8.1;
MinimalSurfaces §6.3b–§6.3d.

## Layer 6: embeddedness: Dehn's lemma, the loop theorem and the sphere theorem

Throughout this layer `M` is a mean-convex ambient.

### 6.1 Exchange and roundoff

Prove the cut-and-paste lemmas for least-area surfaces. (i) Two distinct branched minimal
immersions of connected surfaces that meet do so along a set that is locally a finite graph,
transversal away from finitely many points, near which it is the zero set of a harmonic
polynomial (Hass–Scott [HS, the section on intersections of minimal surfaces]). (ii) Call a pair
of classes `(𝒞₁, 𝒞₂)` of maps *closed under exchange* if, whenever `Σ₁ ∈ 𝒞₁` and `Σ₂ ∈ 𝒞₂` are
least area and meet, some exchange of subdomains of `Σ₁` and `Σ₂` bounded by arcs or curves of
`Σ₁ ∩ Σ₂` produces maps `Σ₁' ∈ 𝒞₁` and `Σ₂' ∈ 𝒞₂` with
`Area(Σ₁') + Area(Σ₂') ≤ Area(Σ₁) + Area(Σ₂)`. *Exchange and roundoff*: the exchanged maps are
then least area with a corner along the exchange curve, and rounding the corner off lowers the
area strictly, a contradiction; so least-area members of a pair closed under exchange are
disjoint or equal [MY1, the section on exchange and roundoff; FHS, the section on cut-and-paste]. Prove that the following
pairs are closed under exchange: (a) discs spanning two disjoint Jordan curves of `∂M` (or one
curve, for interior intersections), exchanging subdiscs cut off by an innermost intersection
curve or outermost arc; (b) `𝒞₁ = 𝒞₂` the class of sphere maps that are least area among all
non-nullhomotopic sphere maps, exchanging the discs cut off by an innermost intersection curve,
at least one of the two resulting spheres being non-nullhomotopic; (c) lifts, to the cover of
§8.1, of maps homotopic to a common embedding.

*Needs:* §1.2; §3.2; MinimalSurfaces §3.2, §6.3b.

**Checks.**

- Two great spheres of `S³` meet along a great circle, transversally; their exchange gives two
  piecewise great surfaces of the same total area `8π` with corners, which are not least area.

### 6.2 Least-area discs on mean-convex boundary are embedded

Prove (Meeks–Yau [MY3]; [MY4, the disc theorem]): let `γ ⊂ ∂M` be a Jordan curve null-homotopic in `M`. Every
least-area disc spanning `γ` (§3.1) is an embedding, properly embedded unless it lies in `∂M`;
two least-area discs spanning disjoint curves of `∂M` are disjoint; and two distinct
least-area discs spanning the same curve meet only in `γ`. Route: the tower of coverings of
regular neighbourhoods of the image (Papakyriakopoulos, as in GeometricTopology §8.1), with
least-area discs lifted at each stage, the barrier principle §1.2 at the boundary of each stage
read with the induced metric, and exchange and roundoff (§6.1) at the top of the tower.

*Needs:* §3.1, §3.2, §3.3; §6.1; §1.2, §1.4; GeometricTopology §8.1.

**Checks.**

- In the unit ball a round circle of `∂B` at height `t` bounds the flat disc, embedded; two
  parallel such circles bound disjoint discs.
- The barrier is needed: a trefoil knot in `ℝ³` bounds least-area discs (§3.1), none of them
  embedded since a knotted curve bounds no embedded disc; correspondingly it lies on the boundary
  of no mean-convex domain of `ℝ³` in which it is null-homotopic. (It does lie on the boundary of
  a thin round solid torus, which is strictly mean convex, as a curve that is not null-homotopic
  there.)

### 6.3 Least-area compressing discs and the loop theorem

Prove (Meeks–Yau [MY1, the sections on the loop theorem and Dehn lemma]): if the kernel of `π₁(∂M) → π₁(M)` is nontrivial for some
component of `∂M`, the infimum of areas of maps `(D, ∂D) → (M, ∂M)` whose boundary loop is
essential in `∂M` is attained; every minimizer is a properly embedded minimal disc meeting `∂M`
orthogonally along its boundary (a free-boundary minimal disc); and two minimizers are disjoint
or equal. Deduce Dehn's lemma and the loop theorem in their least-area form, and recover
GeometricTopology §8.1's statements. Route: minimization with free boundary on `∂M`, with the
Courant–Lebesgue lemma for the boundary trace (§2.2) and the free-boundary regularity of
minimizers; embeddedness by §6.2's tower and §6.1.

*Needs:* §6.2; §2.2; §1.4; GeometricTopology §8.1.

**Checks.**

- The solid torus `D² × S¹` with a rotationally symmetric metric of mean-convex boundary: the
  minimizers are the meridian discs, pairwise disjoint.

### 6.4 The equivariant Dehn's lemma and loop theorem

Prove (Meeks–Yau [MY2]): let a finite group `G` act smoothly on a compact three-manifold `M`
with boundary, and suppose the kernel of `π₁(∂M) → π₁(M)` is nontrivial. Then there is a properly
embedded disc `D` with `∂D` essential in `∂M` such that for every `g ∈ G`, `gD = D` or
`gD ∩ D = ∅`. Route: average any metric over `G` to get a `G`-invariant metric `g₀`; in the
boundary normal coordinates of `g₀` (RiemannianManifoldsWithConvexBoundary §4.4), which are
natural under isometries and so `G`-equivariant, `g₀ = dt² + h_t` near `∂M`; replace `h_t` by
`e^(−2λt) h_t` for `t` small, with a `G`-invariant cut-off in `t`, which keeps the metric
`G`-invariant and, for `λ` large, makes the boundary strictly mean convex by the product formula
of §1.1; `G` permutes the minimizers of §6.3, which are pairwise disjoint or equal.

*Needs:* §6.3; §1.1; RiemannianManifoldsWithConvexBoundary §4.4.

**Checks.**

- `G = ℤ/2` acting on the solid torus `D² × S¹` by `(z, θ) ↦ (−z, θ)` maps every meridian disc
  `D² × {θ}` to itself; acting by `(z, θ) ↦ (z, θ + π)` it maps every meridian disc to a disjoint
  one.

### 6.5 Least-area spheres and the sphere theorem

Prove (Meeks–Yau [MY1, the section on the sphere theorem]): a branched minimal sphere in `M` that is least area in its homotopy
class is an embedding or a double cover of an embedded projective plane (one-sided when `M` is
orientable), and two sphere maps that are least area among all non-nullhomotopic sphere maps (the
pair (b) of §6.1) have images that are disjoint, equal, or the same projective plane. Apply this to the least nontrivial sphere of Poincare3D §9.5 and to the
generating spheres of §4.3, and deduce the sphere theorem in the form: if `M` is orientable and
`π₂(M) ≠ 0`, then `π₂(M)` is generated as a `ℤ[π₁(M)]`-module by classes of embedded spheres,
each least area or the boundary of a regular neighbourhood of a least-area projective plane.
This contains GeometricTopology §8.1's `sphere_theorem`.

*Needs:* §4.3, §4.4; §6.1; Poincare3D §9.5; GeometricTopology §8.1.

**Checks.**

- `ℝP³ # ℝP³` with a metric containing a neck: the least-area sphere is the neck, embedded.
- `S¹ × ℝP²`: `π₂ ≅ ℤ` is generated by the double cover of the two-sided projective plane
  `{θ} × ℝP²`, and there is no essential embedded sphere, so orientability is used in the last
  statement.

### 6.6 The equivariant sphere theorem

Prove (Meeks–Simon–Yau [MSY, the section on the equivariant sphere theorem]; Dunwoody [Dunwoody]
for a combinatorial proof): let a finite group `G` act smoothly on a closed orientable
three-manifold `M` with `π₂(M) ≠ 0`.
Then there is an essential embedded sphere `S` such that for every `g ∈ G`, `gS = S` or
`gS ∩ S = ∅`. Route: a `G`-invariant metric; the least-area spheres of §6.5 in a class of least
area are permuted by `G` and pairwise disjoint, equal or covering a common projective plane; in the
last case replace them by the boundary of a small `G`-invariant regular neighbourhood of the
projective planes. Noncompact `M` is not treated; CFW §7.2 uses the compact case. Deduce the decomposition of
a closed orientable `G`-manifold along a `G`-invariant family of disjoint essential spheres.

*Needs:* §6.5.

**Checks.**

- `G = ℤ/2` acting on `S² × S¹` by the antipodal map on the circle factor: `S² × {θ}` and its
  image `S² × {θ + π}` are disjoint.

### Dependencies

Layers 1–5; GeometricTopology §1.1 and §8.1; Poincare3D §9.5.

## Layer 7: minimization in isotopy classes

Throughout this layer `M` is a mean-convex ambient and surfaces lie in `int M`.

### 7.1 Isotopy classes and `γ`-reductions

Let `Σ ⊂ int M` be a closed embedded surface and `γ > 0`. A closed embedded `Σ'` is a
*`γ`-reduction* of `Σ` if there are an embedded disc `D ⊂ int M` with `D ∩ Σ = ∂D` and an annulus
`A ⊂ Σ` around `∂D` with `Area(D) + Area(A) < 2γ`, such that `Σ'` is obtained by surgery along
`D` (removing `A` and adding two discs parallel to `D` and close to it), and either `∂D` does not
bound a disc in `Σ`, or every disc `D' ⊂ Σ` with `∂D' = ∂D` gives a sphere `D ∪ D'` that bounds
no ball in `M`. (This is the reduction of Meeks–Simon–Yau [MSY, the section on `γ`-reductions];
the "every disc" condition matters only for sphere components of `Σ`, where `∂D` bounds two
discs.) Prove: a `γ`-reduction of the first kind lowers the total genus; one of the second kind
keeps the genus and adds a component that is a sphere bounding no ball; an incompressible surface
other than a sphere in an irreducible `M` has no `γ`-reduction; and every sequence of
`γ`-reductions is finite, of length bounded in terms of the genus and number of components of `Σ`
and Kneser's bound for `M` on the number of disjoint pairwise non-parallel spheres bounding no
ball (GeometricTopology §8.2).

*Needs:* GeometricTopology §1.7, §8.1, §8.2, §8.3; Tau Ceti `TauCeti.IsIncompressible`,
`TauCeti.IsSphereBoundsBall`.

**Checks.**

- An unknotted torus in `S³` compresses on either side: both meridian discs give
  `γ`-reductions, to a sphere.
- The sphere `S = S² × {θ}` in `S² × S¹` has no `γ`-reduction: for a disc `D` with `D ∩ S = ∂D`,
  cut `S² × S¹` along `S` to get `W = S² × [0, 1]`, a three-sphere minus two open balls, with `D`
  properly embedded and `∂D` in the copy `S₀` of `S`. `D` cuts `W` into two pieces, and the one not
  containing the other copy `S₁` is bounded by a sphere `D ∪ D'` alone, `D'` one of the two discs
  of `S₀` bounded by `∂D`; by Alexander's theorem that piece is a ball, so the "every disc"
  condition fails. Under the weaker condition "some disc", the surgery would be a reduction, producing a
  sphere isotopic to `S` and a sphere bounding a ball.

### 7.2 Minimizing sequences, replacement and regularity

Let `Σ_j` be isotopic to `Σ` with `Area(Σ_j) → inf` over the isotopy class. Prove [MSY, the sections on the minimization]:
after finitely many `γ`-reductions and isotopies of the `Σ_j` that do not increase area by more
than `1/j`, a subsequence converges as varifolds (Varifolds §1.4; the minimizing sequence has no bound on first
variation, so Varifolds §7.6 does not apply and integrality comes from the replacement argument
below) to a varifold `V = Σ_i n_i [Γ_i]` with `Γ_i` pairwise disjoint closed embedded minimal surfaces and `n_i`
positive integers. Route: in every small ball the surfaces are, after the reductions, unions of
discs (by isotopy minimization and the coarea formula); replace them in a ball by the embedded
least-area discs of §6.2 spanning their boundary curves, which are stable; Schoen's curvature
estimate (MinimalSurfaces §7.5) and compactness (MinimalSurfaces §5.2) make the replacements
converge smoothly; the replacement limits agree with `V` on overlapping balls by the unique
continuation of minimal surfaces, so `V` is smooth; GeometricCurrents G6.1 and the constancy
theorem (Varifolds §6.4) give integer multiplicity on each `Γ_i`.

*Needs:* §7.1; §6.2; §1.4; Varifolds §1.4, §6.2, §6.4, §9.1; MinimalSurfaces §5.2, §7.5;
GeometricMeasureTheory §2.4 (coarea).

### 7.3 The Meeks–Simon–Yau theorem

Prove [MSY, the main theorem]: for a closed embedded surface `Σ` in a mean-convex ambient `M` there are
pairwise disjoint closed embedded minimal surfaces `Γ_1, …, Γ_k` and positive integers `n_i` such
that, for every `ε > 0`, `Σ` is obtained up to isotopy from the boundary of a regular
neighbourhood of `⋃ Γ_i` of width less than `ε`, with `n_i` parallel sheets over two-sided `Γ_i`
and `n_i/2` double sheets over one-sided `Γ_i`, by finitely many `γ`-reductions read backwards and
the addition of spheres bounding balls; and `Σ_i n_i Area(Γ_i) = inf` of area over the isotopy
class of `Σ` when `Σ` is incompressible and `M` irreducible. Each `Γ_i` is stable, and least area
in its own isotopy class when two-sided.

*Needs:* §7.2.

**Checks.**

- In the round `S³` the area infimum in the isotopy class of a Heegaard torus is `0`: one
  `γ`-reduction, along a meridian disc of either solid torus, turns it into a sphere, and a sphere in `S³` shrinks to a point; minimization in
  isotopy classes does not produce the Clifford torus, which is unstable.
- In the flat `T³` the class of `T² × {0}` has `k = 1`, `Γ_1 = T² × {t}`, `n_1 = 1`.

### 7.4 Incompressible surfaces in isotopy classes

Prove (Meeks–Simon–Yau [MSY, the corollaries for incompressible surfaces]; Hass–Scott [HS, Theorem 5.1]): let `M` be an irreducible
mean-convex ambient and `S ⊂ int M` a closed connected embedded incompressible surface other than
a sphere. Then at least one of the following holds: `S` is isotopic to an embedded minimal surface
that is least area in the isotopy class of `S`; `S` is two-sided and isotopic to the boundary of a
regular neighbourhood of a one-sided closed embedded minimal surface `P` that is least area in its
isotopy class, `S` then bounding a twisted `I`-bundle over `P`; or `S` is isotopic in `M` to a
component of `∂M`, which then has `H ≡ 0` and is least area in the class. Two-sidedness of the
minimizer holds when `S` is non-separating or does not bound a twisted `I`-bundle.

*Needs:* §7.3; §7.1; §1.2.

**Checks.**

- In a closed hyperbolic manifold that fibres over the circle with fibre `F`, the fibre is
  incompressible and non-separating, so the first alternative holds: the fibre is isotopic to a
  least-area minimal surface, although the fibration moves it through surfaces of every position.
- `S = ∂N(P)` for a one-sided Klein bottle `P` in a flat manifold: the minimizer is the second
  alternative, a double cover of a flat Klein bottle.

### 7.5 Limits of least-area surfaces under convergence of metrics

Let `(M_j, g_j)` be Riemannian three-manifolds, `U_1 ⊂ U_2 ⊂ ⋯` open sets exhausting a manifold
`M`, and `φ_j : U_j → M_j` smooth embeddings with `φ_j* g_j → g` in `C^∞` on compact subsets of
`M`. Let `Σ_j ⊂ M_j` be properly embedded surfaces, stable and two-sided, with area bounds
`Area(Σ_j ∩ φ_j(B)) ≤ C(B)` for compact `B ⊂ M`. Prove: after passing to a subsequence,
`φ_j⁻¹(Σ_j)` converges smoothly on compact subsets, with finite multiplicity on each component,
to a properly embedded stable minimal surface (with multiplicity) `Σ ⊂ M`, the curvature bound
coming from MinimalSurfaces §7.5 and the convergence from MinimalSurfaces §5.2 and §7.7. If the
`Σ_j` are least area on compact subsets, then so is each component of `Σ`, and a two-sided
component of multiplicity one is the limit of graphs over it. If the `Σ_j` are incompressible
closed surfaces of one genus lying in compact sets `φ_j(B)`, the convergence is of multiplicity
one or two (two exactly for a one-sided limit). This is the input of CFW, Lemma 5.7, and of
Calegari–Gabai, Lemma 1.24.

*Needs:* MinimalSurfaces §5.2, §7.1, §7.2, §7.5, §7.7, §9.3; RiemannianGeometry R5a.5; §6.1.

**Checks.**

- In flat `T³` with metrics `g_j → g`, the least-area tori in a fixed class converge to a
  least-area torus of `g`; for `g` flat the limit may be any `T² × {t}`, so the limit is not
  unique without passing to a subsequence.
- Multiplicity two: the boundaries of thinner and thinner regular neighbourhoods of a one-sided
  least-area Klein bottle converge with multiplicity two to it.

### Dependencies

Layers 1–6; Varifolds Layers 1, 6, 7 and 9; GeometricCurrents G6.1; MinimalSurfaces §5.2, §7.1,
§7.2, §7.5, §7.7, §9.3; GeometricTopology §1.7, §8.1, §8.3.

## Layer 8: least-area incompressible surfaces

### 8.1 Least-area maps homotopic to embeddings

Prove the theorem of Freedman–Hass–Scott [FHS, main theorem]: let `M` be a closed Riemannian
three-manifold or a mean-convex ambient, `Σ` a closed connected orientable surface other than the
sphere, and `f : Σ → M` a `π₁`-injective map homotopic to an embedding. Then
every map homotopic to `f` that is least area in the homotopy class of `f` is an embedding, or a
double cover of a one-sided embedded surface; least-area maps exist when `M` is irreducible and
orientable (§5.3, with `π₂(M) = 0` by GeometricTopology §8.1). Route: a least-area map is an
immersion (§3.3, §5.3); lift to the cover `M_f` of `M` corresponding to `f_*π₁(Σ)`, where the lift
is least area and the embedding lifts to an embedding; show by exchange and roundoff (§6.1) that
the lift has no self-intersections, the covering translates of the lift being disjoint or equal,
and project.

*Needs:* §5.3; §6.1; §3.3; GeometricTopology §8.1, §8.3.

**Checks.**

- DiffeomorphismGroupsOfThreeManifolds §5.2 proves the case of an
  incompressible torus bounding no twisted `I`-bundle over a Klein bottle in a closed orientable
  irreducible manifold, which is this theorem with `Σ = T²` once the double-cover alternative is
  excluded, and its Klein-bottle Check (a torus bounding twisted `I`-bundles on both sides, whose
  least-area map is the double cover of a Klein bottle) shows the double-cover alternative occurs.
- The torus `T² × {0}` in the flat `T³`: every least-area map in its class is an isometric
  embedding onto some `T² × {t}` precomposed with a diffeomorphism.

### 8.2 Disjointness and the equivariant form

Prove [FHS, the sections on disjointness and on group actions]: (i) if `f, f'` are least-area,
`π₁`-injective maps of closed surfaces, homotopic to embeddings with disjoint images, then the
images of `f` and `f'` are disjoint, equal, or one double covers the other.

(ii) Let a finite group `G` act by isometries on an irreducible `M`, and let `S ⊂ M` be a closed
embedded two-sided surface, each component incompressible and bounding no twisted `I`-bundle,
such that for each `g ∈ G` and components `S_i, S_j` of `S`, `gS_i` is equal to `S_j` or disjoint
from it. For a component `S_i` with stabilizer `H_i ⊂ G`, let `S_i'` be a least-area surface
homotopic to `S_i` (§8.1; an embedding, since `S_i` bounds no twisted `I`-bundle). Then the
surfaces `hS_i'`, `h ∈ H_i`, are least area in the class of `S_i` and pairwise disjoint or equal
by (i).

(iii) *Invariance.* Suppose moreover that `M` is a closed hyperbolic three-manifold, that no two
components of `S` are homotopic in `M`, even after reparametrization, and that no element of
`H_i` exchanges the two sides of `S_i`.
Then `S_i'` can be chosen `H_i`-invariant, and `S' = ⋃_i G S_i'`, over representatives `S_i` of
the `G`-orbits of components, is a `G`-invariant embedded surface isotopic to `S`, least area in
the homotopy class of `S` and so least area among `G`-invariant surfaces in that class. Route:
lift to the cover `M_i = ℍ³/π₁(S_i)` of `M` corresponding to `π₁(S_i)`, in which `S_i` lifts to a
closed surface `S̃_i` and each `h ∈ H_i` lifts to an isometry preserving `S̃_i`. `M_i` is
irreducible, its universal cover being `ℍ³ ≅ ℝ³` (the argument of GeometricTopology §7.3 for
hyperbolic manifolds). Prove, as part of this item, the ordering lemma: in `M_i`, two disjoint
closed embedded surfaces homotopic to `S̃_i` cobound a region homeomorphic to `S_i × [0, 1]`
(Waldhausen's product theorem for disjoint homotopic incompressible surfaces in an irreducible
manifold, [Waldhausen, the section on parallel incompressible surfaces]), and each separates `M_i` into two components, one on
each side of `S̃_i`; hence finitely many pairwise disjoint such surfaces are linearly ordered from
one side to the other. The lifts of the finitely many distinct surfaces `hS_i'` are such surfaces,
and the lifted `H_i` permutes them preserving the order, since it preserves the sides. An order-preserving permutation of a finite totally ordered set is
the identity, so every `hS_i'` equals `S_i'`. The surfaces `gS_i'` for `g` in different cosets of
`H_i`, and for different orbits, are disjoint by (i): the corresponding components of `S` are
disjoint and not homotopic, so these two-sided embedded least-area surfaces are neither equal nor
a double cover of one another. Isotopy to `S` is [FHS, the section on isotopy of least-area
surfaces] in irreducible `M`.

*Needs:* §8.1; §6.1; GeometricTopology §8.3.

**Checks.**

- `G = ℤ/2` acting on the flat `T³` by `(x, y, t) ↦ (x + ½, y, −t)`: the torus `{t = 0}` is
  `G`-invariant, and `{t = 1/4}` and its image `{t = −1/4}` are disjoint; both are least area.
  The generator exchanges the sides of `{t = 0}`, so (iii) does not apply, and indeed the
  least-area torus `{t = 1/4}` is not invariant; the invariant least-area tori `{t = 0}` and
  `{t = 1/2}` exist here for a different reason: they are the levels preserved by `t ↦ −t`. (This
  flat example illustrates (ii); (iii) is stated for hyperbolic `M`.)
- `G = ℤ/2` acting by `(x, y, t) ↦ (x + ½, y, t)` preserves the sides of every `{t = c}`, and every
  least-area torus in the class is invariant, the conclusion of (iii) in this flat case.
- The hypothesis that no two components of `S` are homotopic is needed: if `F` is a closed
  non-separating totally geodesic surface in a closed hyperbolic `M`, `G` is trivial and `S` is two
  parallel copies of `F`, each component is incompressible, two-sided and bounds no twisted
  `I`-bundle, but `F` is the only least-area surface homotopic to either, so `S' = F` has one
  component and is not isotopic to `S`.

### 8.3 The Hass–Scott theorems in mean-convex ambients

Prove (Hass–Scott [HS, Theorem 5.1 and Theorem 6.12]): let `M` be a compact `P²`-irreducible
Riemannian three-manifold with weakly mean-convex boundary. (i) A closed incompressible embedded
surface `S ⊂ int M` other than a sphere is isotopic to a least-area embedded surface, to the
boundary of a regular neighbourhood of a one-sided least-area surface, or to a component of `∂M`.
(ii) Let `S` be a compact connected properly embedded surface, not a disc, that is incompressible
and `∂`-incompressible and not `∂`-parallel, with boundary curves of class `C^(2,α)` in `∂M`, held
fixed. Then `S` is isotopic rel `∂M` to a properly embedded surface that is least area among
surfaces isotopic to `S` rel `∂M` and smooth up to the boundary (the boundary regularity of §3.2,
which is local and applies to surfaces), or to the boundary, rel `∂M`, of a regular neighbourhood
of a one-sided properly embedded least-area surface. The hypotheses exclude minimizing sequences
that collapse into `∂M`; they hold in the applications below, where `S` meets a minimal boundary
torus in essential curves. This is the form CHMR, Theorem B and Theorem 10, and
Calegari–Gabai, Lemma 1.20, use.

*Needs:* §7.4; §8.1; §3.2; §6.2.

**Checks.**

- `M = F × [0, 1]` with a product metric and `S = F × {½}`: the least-area representatives are
  all `F × {t}`, including the boundary components, so (i) has two alternatives at once.

### 8.4 Least-area surfaces in closed hyperbolic orbifolds

Let `Γ` be a discrete cocompact group of isometries of `ℍ³`, possibly with torsion, and let
`O = ℍ³/Γ` be the closed hyperbolic orbifold. An *orbifold surface* is a `Γ`-invariant properly
embedded surface `S̃ ⊂ ℍ³` whose stabilizers act cocompactly on its components; it is
*incompressible* if each component is a plane. Prove: if `Γ' ⊲ Γ` is a torsion-free normal
subgroup of finite index (one exists by Selberg's lemma, BallQuotientsAndComplexHyperbolicLattices §6.3),
`M = ℍ³/Γ'` is a closed hyperbolic manifold with an isometric action of `G = Γ/Γ'`, the image `S`
of `S̃` in `M` is a closed embedded incompressible surface whose `G`-translates are disjoint or
equal. Call `S̃` *two-sided in `O`* if no element of `Γ` maps a component of `S̃` to itself
exchanging its two sides; this holds when the image of `S̃` separates `O` into two parts that
`Γ` does not exchange, as for a gluing surface. If `S̃` is two-sided in `O`, its components bound
no twisted `I`-bundle in `M` and no two components of `S` are homotopic in `M`, §8.2 (iii) gives
a `G`-invariant least-area `S'`, and its preimage in `ℍ³` is a `Γ`-invariant surface,
`Γ'`-equivariantly isotopic to `S̃` (the lift of the isotopy of `S'` to `S` in `M`), least area in
its class among `Γ'`-quotients and among `Γ`-invariant surfaces: a *least-area orbifold surface*
in the class of `S̃`. Without the two-sidedness hypothesis the theorem gives only §8.2 (ii): a
least-area `S'` whose translates are equal or disjoint. CFW (§5.3, the paragraph before Lemma
5.7) uses the invariant form, for a separating gluing surface, which is the two-sided case. Prove
that the least area, read in `O` as the area of `S'` divided by `[Γ : Γ']`, does not depend on the
choice of `Γ'`, by comparison in a common finite-index subgroup.

*Needs:* §8.2; §8.5; GeometricTopology §7.1; BallQuotientsAndComplexHyperbolicLattices §6.3
(Selberg's lemma, `selberg_lemma`; a cocompact `Γ ⊂ Isom(ℍ³) ≅ PO(3, 1)` is finitely generated and
linear over `ℝ`).

**Checks.**

- If `Γ` contains the reflection in a totally geodesic plane `P` with `Γ_P` cocompact, the
  orbifold surface `ΓP` is totally geodesic, hence least area by §8.5, with fixed points of the
  reflection on it.

### 8.5 Least-area surfaces in hyperbolic three-manifolds

Prove, for a hyperbolic three-manifold `M` (Tau Ceti `TauCeti.IsHyperbolic`):

1. A complete two-sided stable minimal surface without boundary in `M` has `|A|² ≤ C₀` for a
   universal constant `C₀`: lift to `ℍ³`, which preserves stability by MinimalSurfaces §7.1 and
   §7.2 (a positive Jacobi function lifts), and apply MinimalSurfaces §7.5 with the constants made
   uniform by the homogeneity of `ℍ³` (CFW, Theorem 5.6 and the paragraph after it).
2. A closed embedded two-sided stable minimal surface, orientable of genus `γ ≥ 2`, in `M` has
   `2π(γ − 1) ≤ Area ≤ 4π(γ − 1)`, the upper bound an equality exactly when the surface is totally
   geodesic: by the Gauss equation `K = −1 − |A|²/2` and stability with `φ = 1`,
   `∫ |A|² ≤ 2 Area` (Uhlenbeck [Uhlenbeck]; CHMR, Remark 3).
3. In a closed hyperbolic `M`, every closed incompressible embedded surface other than a sphere
   is isotopic to a least-area minimal surface or to the boundary of a regular neighbourhood of a
   one-sided least-area surface (§7.4, `M` being irreducible by GeometricTopology §7.3); this is
   the input of Agol–Storm–Thurston and of CFW, Theorem 5.1.

*Needs:* §7.4; §8.1; MinimalSurfaces §7.1, §7.2, §7.5; GeometricTopology §7.1, §7.3;
PositiveMass §3.1; Tau Ceti `TauCeti.IsHyperbolic`.

**Checks.**

- A totally geodesic closed surface of genus `γ` has `A = 0`, `K = −1` and area `4π(γ − 1)`,
  the upper bound.
- Equality in the lower bound forces equality in the stability inequality for `φ = 1`, so `1` is
  a Jacobi function, `|A|² ≡ 2` and `K ≡ −2`; the argument does not exclude this, and the item
  claims the inequality, not its sharpness.

### Dependencies

Layers 1–7; GeometricTopology §7.1, §7.3, §8.1, §8.3; BallQuotientsAndComplexHyperbolicLattices
§6.3 (Selberg's lemma); PositiveMass §3.1; MinimalSurfaces §7.1, §7.2, §7.5.

## Layer 9: cusped hyperbolic three-manifolds

Throughout this layer `M` is an orientable complete hyperbolic three-manifold of finite volume
with at least one cusp (Tau Ceti `TauCeti.IsFiniteVolumeHyperbolic`), as Collin, Hauswirth, Mazet
and Rosenberg assume. GeometricTopology §7.3 and §7.3.1 give each cusp as a torus cusp
`F × [0, ∞)` with metric `dt² + e^(−2t) ds²` and a cusp lattice; with `z = (1/2) e^t` this is
CHMR's normalization [CHMR, §2] `C = {(x, y, z) : z ≥ 1/2}/G(v₁, v₂)` in upper half-space
coordinates, `G(v₁, v₂)` the lattice of horizontal translations generated by `v₁, v₂`, with
`Λ(C) = max(|v₁|, |v₂|)`. Replacing `C` by the deeper cusp `{z ≥ λ/2}`, `λ ≥ 1`, and rescaling
`(x, y, z) ↦ (x, y, z)/λ` gives a cusp of the same form with lattice `G(v₁/λ, v₂/λ)`, so `Λ(C)`
can be made as small as needed [CHMR, Remark 1].

### 9.1 Modified cusp metrics and maximum principles

For a smooth nondecreasing `Ψ` on `[1/2, ∞)` with `Ψ(z) = z` near `1/2` and `|Ψ'|`, `|ΨΨ''|`
bounded, give `C` the metric `g_Ψ = Ψ(z)⁻² (dx² + dy² + dz²)` and prove: the tori `T(z)` have mean
curvature `2Ψ'(z)` with respect to `Ψ(z)∂_z`, and sectional curvatures `−Ψ'²` and `ΨΨ'' − Ψ'²`;
if `Ψ'(z₁) = 0`, the torus `T(z₁)` is minimal and `{z ≤ z₁}` has weakly mean-convex boundary, so
the truncation `M(z₁)` of `M` at `T(z₁)` is a mean-convex ambient. Prove the maximum principles of
Collin–Hauswirth–Mazet–Rosenberg [CHMR, Propositions 7 and 8]: (I) given `k₀, ε₀ > 0` there is
`Λ₀ > 0` such that if `Λ(C) ≤ Λ₀`, an embedded minimal surface in `(C, g_Ψ)` with `|A| ≤ k₀` whose
height `z` attains, at a point `p` at intrinsic distance at least `ε₀` from its boundary, its
maximum over the intrinsic `ε₀`-disc about `p` is the torus `T(z(p))`, and `Ψ'(z(p)) = 0`;
(II) given `0 < t₀ < 1/2` there is `Λ₀` such that if `Λ(C) ≤ Λ₀`, a compact embedded minimal surface in `(C, g_Ψ)` with boundary in `T(1 − t₀)` lies in `{z ≤ 1}`.
Prove the transversality estimate [CHMR, Proposition 9]: for `k₀, ε₀ > 0` there are `Λ₀, θ₀ > 0`
such that a hyperbolic embedded minimal surface with `|A| ≤ k₀` meets `T(1)` at angle at least
`θ₀` at points at intrinsic distance at least `ε₀` from its boundary, when `Λ(C) ≤ Λ₀`. Every cusp
is brought to `Λ(C)` small by the rescaling in the introduction to this layer.

*Needs:* §1.1, §1.3; §8.3; MinimalSurfaces §5.2, §7.5; GeometricTopology §7.3, §7.3.1; Tau Ceti
`TauCeti.IsFiniteVolumeHyperbolic`.

**Checks.**

- For `Ψ(z) = z` (the hyperbolic metric) the tori `T(z)` have mean curvature `2` and constant
  sectional curvature `−1`.
- Without the bound on `Λ(C)` principle (I) fails: if every nonzero vector of the lattice
  `G(v₁, v₂)` has length greater than `2ρ` with `ρ > 1/2`, the totally geodesic hemisphere of Euclidean radius `ρ` about
  a point of `{z = 0}` meets `{z ≥ 1/2}` in a disc that embeds in `C`, has `A = 0` and an
  interior maximum of `z` at height `ρ`, and is not a torus.

### 9.2 Closed incompressible surfaces

Prove (Collin–Hauswirth–Mazet–Rosenberg [CHMR, Theorem B]): a closed orientable embedded
incompressible non-separating surface `S ⊂ M` other than a sphere or a torus is isotopic to an
embedded least-area minimal surface. Prove the extension: the same holds for a closed orientable
embedded incompressible surface `S` other than a sphere or a torus that bounds no twisted
`I`-bundle in `M`. The proof uses non-separation only to exclude a nonorientable minimizer, whose
regular neighbourhood would be a twisted `I`-bundle bounded by a surface isotopic to `S`; the
hypothesis of the extension excludes it in the same way. Route: truncate each cusp at `T(2n)` with a metric making `T(2n)` minimal and
unchanged on `M(n)` (§9.1); §8.3 (i) gives a least-area `Σ_n` in `M(2n)`, which is not a boundary
torus since `S` is not a torus; the mean-convex foliation by the `T(z)` and §1.3 put `Σ_n ∩ M(1) ≠ ∅`,
and principle (II) puts `Σ_n ⊂ M(1)`, where the metric is hyperbolic, so all `Σ_n` compete in `M(2)`
and `Σ_1` is least area in `M`.

*Needs:* §9.1; §8.3; §1.3.

**Checks.**

- Tori are excluded: in a cusped manifold an incompressible torus is boundary parallel, and the
  tori `T(z)` isotopic to it have area tending to `0` as `z → ∞`, so it has no least-area
  representative.

### 9.3 Properly embedded surfaces of finite type

Prove (Collin–Hauswirth–Mazet–Rosenberg [CHMR, Theorem 10]): a properly embedded, noncompact,
finite-topology, incompressible, non-separating surface `S ⊂ M` is isotopic to a properly
embedded least-area minimal surface (least area on compact subsets). Prove the extension: the
same holds for a properly embedded, noncompact, finite-topology, orientable, incompressible
surface that bounds no twisted `I`-bundle in `M`. Route: isotope the ends of `S` to totally geodesic annuli in the cusps; truncate
at `T(4n)` with a minimal torus (§9.1); §8.3 (ii) gives `Σ(4n)` least area rel boundary; Schoen's
estimate bounds `|A|` uniformly away from the boundary; §9.1's principles show that
`Σ(4n) ∩ {n ≤ z ≤ 4n}` consists of annuli crossing every torus transversally, the claims of
[CHMR, §6]; a subsequence converges by §7.5 to the least-area surface, with multiplicity one or two.
CHMR's argument uses non-separation only to exclude convergence with multiplicity two, as a
double graph over a one-sided limit whose regular neighbourhood is a twisted `I`-bundle bounded
by a surface isotopic to `S`; the hypothesis of the extension excludes this in the same way. For
CFW §5.3, `S` is the separating surface along which `AB` is glued; neither side is a twisted
`I`-bundle, since both are acylindrical, so the extension applies.

*Needs:* §9.1; §8.3; §7.5; MinimalSurfaces §7.5.

**Checks.**

- The figure-eight knot complement and the once-punctured-torus fibre of its fibration: the fibre
  is non-separating, and the theorem gives a properly embedded least-area minimal once-punctured
  torus [CHMR, §7].
- A totally geodesic thrice-punctured sphere (Adams) is least area in its class and is its own
  minimizer.

### 9.4 Ends of minimal surfaces in cusped manifolds

Prove (Collin–Hauswirth–Rosenberg [CHR]; [CHMR, Theorem 2, Theorem C, Corollary 1, Theorem D]):
a properly immersed minimal surface of finite topology in `M` has finite total curvature,
`∫_Σ K_Σ = 2πχ(Σ)`, and each of its ends is asymptotic to a totally geodesic cusp end
`{ax + by = c}` of a cusp of `M`; a properly embedded minimal surface of bounded curvature has
finite topology, so every properly embedded stable minimal surface has finite topology; a proper
minimal immersion of a thrice-punctured sphere is totally geodesic. CFW, Sublemma 5.12, on the
osculating planes of a least-area quasi-Fuchsian surface at a cusp, is an asymptotic statement of
the same kind. The Gauss–Bonnet formula for a noncompact surface
of finite topology is proved here: apply the boundary Gauss–Bonnet theorem of PositiveMass §3.1
to the truncations `Σ ∩ {z ≤ L}` of the ends, and show from the asymptotics that the total
geodesic curvature of the boundary curves `Σ ∩ T(L)` and the curvature integral over
`Σ ∩ {z ≥ L}` tend to `0` as `L → ∞`.

*Needs:* §9.1; §8.5; MinimalSurfaces §7.5; PositiveMass §3.1.

**Checks.**

- The totally geodesic annuli `{ax + by = c}` with `(a, b)` in the dual of the cusp lattice are
  the model ends. The part `{z ≥ L}` of such an end, the quotient of a vertical half-plane by the
  lattice translation `v` along it, has `K ≡ −1` and area `|v|/L`, so curvature integral
  `−|v|/L`; its boundary horocycle `z = L` has geodesic curvature `1` and length `|v|/L`, and the
  two terms cancel in Gauss–Bonnet. Both tend to `0` as `L → ∞`, so a minimal surface with `k`
  such ends and Euler characteristic `χ` has `∫K = 2πχ`, the ends contributing no boundary term
  in the limit.

### 9.5 Compact minimal surfaces in cusped manifolds

Prove [CHMR, Theorem A]: `M` contains a compact embedded minimal surface. Route: replace each cusp
`{z ≥ L}` by a solid torus with a metric whose tori `T(z)`, `L ≤ z < L + 1`, have increasing
positive mean curvature [CHMR, §5]; the min-max theorem of §10.2 applied to the sweep-out by the
level sets of a Morse function having the `T(z)` as levels gives a closed embedded minimal surface
of area at most the width `M₀`, independent of `L`; monotonicity (Varifolds §6.2) and `L > M₀/c₀`
keep it out of `{z ≥ L}`, and Maximum principle II (§9.1, [CHMR, Proposition 8]) keeps it out
of `{z ≥ 1}`.

*Needs:* §10.2; §9.1; §1.3; Varifolds §6.2.

### Dependencies

Layers 1, 7 and 8; §10.2 for §9.5; GeometricTopology §7.3, §7.3.1; Varifolds §6.2;
MinimalSurfaces §5.2, §7.5; PositiveMass §3.1.

## Layer 10: min-max

Throughout this layer `M` is a closed Riemannian three-manifold.

### 10.1 Sweep-outs and width

Define, after Colding–De Lellis [CdL, Definitions 1.1 and 1.2]: a *generalized family of surfaces*
`{Σ_t}_(t ∈ [0, 1])`, with `t ↦ H²(Σ_t)` continuous, `Σ_t → Σ_(t₀)` in the Hausdorff topology,
`Σ_t` a smooth closed embedded surface except for `t` in a finite set `T`, at which it is a surface
off a finite set `P` of points; *saturated* sets `Λ` of such families, closed under
`Σ_t ↦ ψ(t, Σ_t)` for smooth `ψ : [0, 1] × M → M` with `ψ(t, ·) ∈ Diff₀(M)`, and with a bound
`N(Λ)` on the number of points of `P` over all families of `Λ` [CdL, Remark 1.3]; the *width*
`m₀(Λ) = inf_({Σ_t} ∈ Λ) max_t H²(Σ_t)`; min-max sequences.
Prove [CdL, Proposition 1.4]: the smallest saturated set containing the level sets of a Morse
function on `M` has positive width.

*Needs:* GeometricTopology §1.3.1; TeichmullerGeometry §0.2 (the identity component `Diff₀`, for
compact manifolds); GeometricMeasureTheory §2.4; Varifolds §1.3.

**Checks.**

- For the round `S³` and the level sets of the height `x₄`, the width is `4π`, attained by the
  equatorial sphere.

### 10.2 The Simon–Smith theorem

Prove [CdL, Theorem 1.6] (Simon–Smith [Smith]; Pitts [Pitts]): for every saturated set `Λ` of
generalized families of surfaces in `M` there is a min-max sequence converging as varifolds to a
smooth closed embedded minimal surface, possibly disconnected and with integer multiplicities, of
total area `m₀(Λ)`. Route [CdL, Parts 2–4]: a minimizing sequence whose min-max limits are
stationary (pull-tight, [CdL, Proposition 4.1]); almost minimality in small annuli
[CdL, Proposition 5.1]; replacements by isotopy minimization in annuli, Layer 7's local theory;
regularity of varifolds with good replacements [CdL, Proposition 6.3], through Schoen's estimate
(MinimalSurfaces §7.5) and compactness of stable surfaces (MinimalSurfaces §7.7). Deduce: every
closed Riemannian three-manifold contains a closed embedded minimal surface (Proposition 1.4 with
Theorem 1.6).

*Needs:* §10.1; §7.2; Varifolds §1.4, §4.3, §6.2, §7.6; MinimalSurfaces §5.2, §7.5, §7.7.

### 10.3 Genus bounds and minimal spheres in three-spheres

Prove the genus bound of De Lellis–Pellandini [DLP, Theorem 0.6]: if every family of `Λ` is
smooth, that is `Σ_t` varies smoothly in `t` off `T`, converges smoothly off `P` as `t` tends to a
point of `T`, and is orientable for `t ∉ T` [DLP, Definition 0.5], then the min-max sequence
`{Σ^j_(t_j)}` of §10.2 and its limit `Σ n_i Γ_i` satisfy

    Σ_(Γ_i orientable) g(Γ_i) + ½ Σ_(Γ_i nonorientable) (g(Γ_i) − 1) ≤ liminf_j liminf_(τ → t_j) g(Σ^j_τ),

where the genus of a connected nonorientable surface is its number of cross-caps (`1` for `ℝP²`,
`2` for the Klein bottle). Ketover [Ketover, Theorem 1.2] proves the bound with the multiplicities
`n_i` on the left for sweep-outs by Heegaard surfaces; that sharper bound is outside this roadmap.
Deduce Simon–Smith's theorem: every Riemannian metric on `S³` admits an embedded minimal
two-sphere, by §10.2 applied to the saturation of the sweep-out by the level sets of `x₄`
[CdL, Example 1.5]. Its families are smooth with spheres as slices, so the right side is `0`:
every orientable `Γ_i` is a sphere, and a nonorientable one would be a projective plane, which
`S³` does not contain.

*Needs:* §10.2.

**Checks.**

- For the round `S³` the sphere produced is a great sphere, of area `4π`, the width of the
  sweep-out by `x₄`.
- The weight on nonorientable components: if tori converged with multiplicity two to a Klein
  bottle `K`, the bound would read `½(g(K) − 1) = ½ ≤ 1`, whereas counting the two cross-caps of
  `K` without the weight would give `2 ≤ 1`.

### Dependencies

Layer 7 (§7.2); GeometricTopology §1.3.1; TeichmullerGeometry §0.2; Varifolds Layers 1, 4, 6, 7;
MinimalSurfaces §5.2, §7.5, §7.7.

## Downstream consumers

- **TamenessAndTheCoveringTheorem** (planned, Layer "Γ-minimal surfaces and shrinkwrapping",
  Calegari–Gabai §1): the least-area surfaces in isotopy classes in compact manifolds with
  weakly mean-convex (totally geodesic) boundary (§7.4, §8.3, in the form of Calegari–Gabai,
  Lemma 1.20), the barrier principle (§1.2) and confinement by mean-convex foliations (§1.3),
  and the limits of least-area surfaces under changing metrics (§7.5, for Lemma 1.24).
- **ScalarCurvatureAndHyperbolicVolume** (planned): least-area incompressible surfaces in closed
  hyperbolic manifolds with their curvature and area bounds (§8.5, for Agol–Storm–Thurston and
  CFW, Theorem 5.1); in cusped manifolds (§9.3, for CFW, Theorem 5.5); in closed hyperbolic
  orbifolds through finite manifold covers, invariant under the orbifold group when the orbifold
  surface is two-sided, as for CFW's separating gluing surfaces (§8.4); limits under geometric convergence (§7.5, for
  CFW, Lemma 5.7); and the asymptotics of ends in cusps (§9.4, for CFW, Sublemma 5.12).
- **PositivityOfUniversalPairings** (planned, CFW §7.2): the equivariant Dehn's lemma and loop
  theorem (§6.4) and the equivariant sphere theorem (§6.6), for matching compressing discs and
  prime decompositions of good orbifolds presented as quotients of manifolds by finite groups.

## Scope and ownership

This roadmap owns the existence theory of minimal and least-area surfaces in Riemannian
three-manifolds, by parametric (Layers 2–6, 8) and isotopy-minimization and min-max
(Layers 7, 10) methods, and its topological applications: weakly mean-convex ambients and the
barrier and flaring-extension lemmas (Layer 1); finite-energy maps of Riemann surfaces into
Riemannian manifolds, harmonic maps of surfaces, the Hopf differential, `ε`-regularity and
removable singularities (Layer 2); the Plateau problem for discs and the absence of interior
branch points in dimension three (Layer 3); the `α`-energy and minimal spheres generating `π₂`
(Layer 4); incompressible minimal surfaces of higher genus and the positive scalar curvature
obstruction for `π₁`-injective surfaces (Layer 5); embeddedness, the least-area and equivariant
forms of Dehn's lemma, the loop theorem and the sphere theorem (Layer 6); isotopy minimization
and limits of least-area surfaces (Layer 7); the Freedman–Hass–Scott and Hass–Scott theorems,
least-area orbifold surfaces and least-area surfaces in closed hyperbolic manifolds (Layer 8);
existence and asymptotics in cusped hyperbolic manifolds (Layer 9); and Simon–Smith min-max
(Layer 10).

Boundaries:

- **MinimalSurfaces** (sub-roadmap of RiemannianGeometry) owns the local theory: branched and
  equivariant minimal immersions and their second variation (§6.3b–§6.3d), stability and
  positive Jacobi functions (MS7), Schoen's curvature estimate (§7.5), compactness (MS5, MS9),
  Frankel's theorem and Choi–Schoen (MS11, MS12). Its scope excludes existence theory, which is
  this roadmap's.
- **Poincare3D** Layer 9 owns the filling area (§9.2), Morrey discs and Douglas annuli in closed
  manifolds with `π₂ = 0` (§9.3), annuli between ramps (§9.4) and the least nontrivial sphere area
  with its variation under Ricci flow (§9.5). This roadmap consumes §9.2 and §9.5, proves the
  Plateau problem without the hypothesis `π₂ = 0` and in mean-convex ambients (§3.1, of which
  Poincare3D §9.3's disc statement is a case), and does not treat annuli. Layer 2 is the general
  analysis of the objects Poincare3D builds for its cases.
- **DiffeomorphismGroupsOfThreeManifolds** §5.2 owns the
  Freedman–Hass–Scott least-area tori and the least-area annuli in mean-convex solid tori in the
  two forms McCullough and Soma use, and least-area annuli of bounded deviation. §8.1 and §8.3 here
  are the general theorems, which contain those two forms; this roadmap does not restate them
  and does not treat bounded deviation.
- **GeometricCurrents** owns integral currents, the Plateau problem and homological minimizers
  in the class of currents (G5), interior regularity
  of codimension-one minimizers (G6.6) and barriers for minimizing currents (G7). Least-area
  representatives of integral homology classes in three-manifolds are its G5 and G6.6; this
  roadmap minimizes in homotopy and isotopy classes and does not restate them.
- **Varifolds** owns varifolds, first variation, monotonicity, constancy and compactness (it
  excludes Allard regularity); Layers 7 and 10
  consume them. Almgren–Pitts min-max in higher dimensions is in no roadmap; Layer 10 is the
  three-dimensional Simon–Smith theory.
- **CalibratedGeometry** owns calibrations and calibrated minimizers; this roadmap uses calibrated
  examples only in Checks.
- **GeometricTopology** §8.1 owns the topological proofs of Dehn's lemma, the loop theorem and the
  sphere theorem; Layer 6 proves the least-area forms, which contain them, and the equivariant
  forms, which are this roadmap's. GeometricTopology §7.3 owns the thick–thin decomposition and
  cusp structure used in Layer 9.
- **SobolevMapsBetweenManifolds** owns Sobolev maps between manifolds without boundary and
  excludes harmonic maps; this roadmap owns harmonic maps of surfaces and maps of surfaces with
  boundary into compact sets (Layer 2). Harmonic maps from domains of dimension at least three
  (Eells–Sampson, Schoen–Uhlenbeck regularity) are outside this roadmap.
- **MeanCurvatureFlowDictionary** owns strict mean convexity
  `IsMeanConvex` of Riemannian manifolds with boundary (§6.1), which §1.1 consumes; §1.1 owns the
  Lean predicate `IsWeaklyMeanConvex` for the weak notion, which MeanCurvatureFlowDictionary names
  only in prose.
  RiemannianManifoldsWithConvexBoundary owns the second fundamental form of the boundary and the
  realisation and extension theorems.
- **PositiveMass** §3.1 owns Gauss–Bonnet and the torus obstruction to positive scalar curvature
  by homological minimization; §5.4 here is the `π₁`-injective obstruction by homotopy
  minimization.
- Γ-minimal surfaces, shrinkwrapping and the modified metrics of Calegari–Gabai, and CFW,
  Theorems 5.1 and 5.5 and the rest of CFW §5.3, including Sublemma 5.12, are outside this roadmap
  and in no roadmap; they are the subject of the planned roadmaps TamenessAndTheCoveringTheorem
  and ScalarCurvatureAndHyperbolicVolume, which would consume Layers 7–9.

Outside this roadmap: free-boundary min-max and Almgren–Pitts theory in higher dimensions;
Ketover's genus bound with multiplicities; the
Willmore conjecture and Marques–Neves theory; minimal surfaces in `ℝ³` (classification, Weierstrass
representation); constant mean curvature surfaces; harmonic maps from higher-dimensional domains;
mean curvature flow (MeanCurvatureFlowDictionary).

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners`, `EuclideanHalfSpace`, `IsManifold`, `RiemannianBundle`,
  `IsContMDiffRiemannianBundle`: the ambient carriers.
- `FundamentalGroup.map`, `HomotopyGroup.Pi`, `ContinuousMap.Homotopic`: `π₁`-injectivity
  (Conventions, §5.3, §5.4) and essential spheres (§6.5, §6.6).
- `MeasureTheory.Measure.euclideanHausdorffMeasure`: the measure `H²` of Layer 10.

### From Tau Ceti

- `TauCeti/Geometry/Manifold/Riemannian/Boundary/Weingarten/Basic.lean`:
  `TauCeti.boundaryMeanCurvature`, `TauCeti.boundaryPrincipalCurvatures` (averaged mean curvature
  and principal curvatures of the boundary for the inward normal); §1.1. Imported by
  `Suggested.lean`.
- `TauCeti/Geometry/Manifold/Riemannian/InwardUnitNormal.lean`: `TauCeti.inwardUnitNormal`; §1.1.
- `TauCeti/Geometry/Manifold/Riemannian/Immersion/MeanCurvature.lean`:
  `TauCeti.immersionMeanCurvatureVector` (averaged); Conventions.
- `TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`: `TauCeti.parametricAreaOn`,
  `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`,
  `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`; §2.1.
- `TauCeti/AlgebraicTopology/FundamentalGroup/Incompressible.lean`: `TauCeti.IsIncompressible`;
  Conventions, §7.1.
- `TauCeti/Geometry/Manifold/Irreducible.lean`: `TauCeti.IsSphereBoundsBall`; Conventions, §7.1.
- `TauCeti/Geometry/Manifold/Basic.lean`: `TauCeti.IsClosedConnectedSurface`,
  `TauCeti.IsClosedConnectedThreeManifold`; `Suggested.lean`.
- `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean`:
  `Bundle.ContMDiffRiemannianMetric.scalarCurvature`; §5.4. Imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic.lean` and `.../Hyperbolic/FiniteVolume.lean`:
  `TauCeti.HyperbolicMetric`, `TauCeti.HyperbolicMetric.HasFiniteVolume`, `TauCeti.IsHyperbolic`,
  `TauCeti.IsFiniteVolumeHyperbolic`; §8.5, Layer 9. The second is imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/Riemannian/Immersion/Minimal.lean`: `TauCeti.IsMinimalImmersion`
  (a `C²` immersion, isometric for the given source metric, with vanishing mean curvature vector
  for a given Levi-Civita connection): the smooth minimal surfaces of Layers 7–10, and the
  statements of §8.5, §9.2, §9.5, §10.2 and §10.3 in `Suggested.lean`, which imports it.
- `TauCeti/Geometry/Manifold/Riemannian/Pullback/Basic.lean`:
  `Bundle.ContMDiffRiemannianMetric.pullback` (the metric pulled back along a smooth immersion),
  and `TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`: `TauCeti.riemannianVolume`;
  the area of an immersed surface (Conventions), `immersionArea` in `Suggested.lean`, which
  imports both.
- `TauCeti/Geometry/Manifold/LocallyFlat/Basic.lean`: `TauCeti.IsLocallyFlat`, and
  `TauCeti/Geometry/Manifold/Orientation/OrientedAtlas.lean`: `TauCeti.IsOrientedAtlas`, imported
  through `TauCeti/Geometry/Manifold/Orientation/Atlas.lean`; the form of the
  equivariant sphere theorem (§6.6) in `Suggested.lean`, following GeometricTopology's
  `sphere_theorem`, and the orientability hypotheses of the §9.2 and §9.5 statements there. Both
  imported by `Suggested.lean`.
- `TauCeti/Geometry/Manifold/SmoothIsotopy/Basic.lean`: `TauCeti.SmoothIsotopy`,
  `TauCeti.SmoothIsotopic`; Conventions, and the §8.5 and §9.2 statements in `Suggested.lean`,
  which imports it.
- `TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean`: `TauCeti.eulerChar`;
  Conventions.

### From TauCetiRoadmap.RiemannianGeometry (sub-roadmap MinimalSurfaces)

- §3.2 (tangency principle), §3.5 (mean value inequality): §1.2, §2.4.
- §5.2 (compactness under bounded area and curvature, with varying metrics): §7.2, §7.5, Layer 9.
- §6.3b (branched and equivariant minimal immersions), §6.3c (second variation), §6.3d
  (index and stability): Conventions, §1.2, §2.4, Layers 3–5.
- §7.1, §7.2 (stability and positive Jacobi functions), §7.5 (Schoen's curvature estimate, in its
  Riemannian form), §7.7 (limits of stable hypersurfaces), §9.3: §7.2, §7.5, §8.5, Layers 9–10.

### From TauCetiRoadmap.RiemannianGeometry

- R5a (immersion geometry, Gauss equation), R5a.5 (normal graphs over a compact limit), R5b
  (second variation), R7.9 (two-sidedness), R6 (nearest-point retraction): Conventions, §5.4,
  §7.5, Layer 2.
- RiemannianGeometry/Surfaces §5.1 (conformal invariance of the Dirichlet energy): §2.1.

### From TauCetiRoadmap.Poincare3D

- §9.2 (filling area `Fill_g`): §3.1 identifies the least area with it.
- §9.5 (least area among non-nullhomotopic sphere maps): §4.3, §6.5.

### From TauCetiRoadmap.RiemannianManifoldsWithConvexBoundary

- §1.4, §1.5 (second fundamental form, Weingarten map and averaged mean curvature of the
  boundary), §2.1 (convexity predicates), §3.1 (regular domains), §3.3, §3.4 (collar extension and
  extension of metrics), §3.5 (realisation), §4.4 (boundary normal coordinates): Layer 1, §6.4.

### From TauCetiRoadmap.MeanCurvatureFlowDictionary

- §6.1: `IsMeanConvex`, strict mean convexity of a Riemannian manifold with boundary, with
  `H = n · TauCeti.boundaryMeanCurvature`, and the prose definition of weak mean convexity that
  §1.1's `IsWeaklyMeanConvex` agrees with; §1.1.

### From TauCetiRoadmap.GeometricCurrents

- G5 (mass-minimizing integral fillings): the comparison Check of §3.1.
- G6.1 (the strong one-sided maximum principle for smooth minimal hypersurfaces): §7.2.

### From TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

- §5.2 (Freedman–Hass–Scott least-area tori in the McCullough–Soma form, and its Klein-bottle
  Check): the Checks of §8.1.

### From TauCetiRoadmap.Varifolds

- §1.3, §1.4 (varifolds and their compactness), §4.3 (stationary varifolds), §6.2 (Riemannian
  monotonicity), §6.4 (constancy), §7.6 (integral compactness), §9.1 (regular sets): Layers 7,
  9, 10.

### From TauCetiRoadmap.GeometricMeasureTheory

- §2.4 (the coarea formula for Lipschitz maps): §7.2, §10.1.

### From TauCetiRoadmap.SobolevMapsBetweenManifolds

- §4.2, §5.1 (Sobolev maps and the norm of the weak differential), §10.1–§10.3 (extrinsic space,
  Morrey's theorem, density for `p ≥ n`): §2.1, §4.1.

### From TauCetiRoadmap.PDE

- §1.4 (embeddings), §1.6 (trace and Rellich), §1.7 (Hölder and Campanato spaces), §3.2, §4.1,
  §5.1, §5.2
  (maximum principles and elliptic regularity): Layer 2, §3.2.

### From TauCetiRoadmap.PseudoholomorphicCurveAnalysis

- §2.4 (Riemann surfaces and isothermal coordinates), §3.2 (regularity of `∂̄`): Conventions,
  §2.1, §2.3.

### From TauCetiRoadmap.ComplexCurveModuli

- §0.3 (genus one: flat tori), §0.4 (uniformization), §6.2 (hyperbolic collars and thick-core
  compactness): Layer 5.

### From TauCetiRoadmap.TeichmullerGeometry

- §0.1 (Beltrami differentials and holomorphic quadratic differentials on a closed curve): §2.3.
- §0.2 (the identity component `Diff₀(M)` of a compact manifold): §10.1.

### From TauCetiRoadmap.PositiveMass

- §3.1 (Gauss–Bonnet for compact surfaces): §5.4, §8.5, §9.4.

### From TauCetiRoadmap.GeometricTopology

- §1.1 (collars), §1.3.1 (Morse functions), §1.7 (compact surfaces), §3.3 (isotopy extension):
  Conventions, Layers 6, 7, 10.
- §7.1, §7.3, §7.3.1 (hyperbolic space, thick–thin decomposition and cusps of finite-volume
  hyperbolic three-manifolds): §8.4, §8.5, Layer 9.
- §8.1 (Dehn's lemma, loop and sphere theorems; asphericity of irreducible manifolds with
  infinite `π₁`), §8.3 (incompressible surfaces): Layers 5–8.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §6.3 (Selberg's lemma, `selberg_lemma`: a finitely generated linear group over a field of
  characteristic zero has a torsion-free normal subgroup of finite index): §8.4.

## References

- [Alt] H. W. Alt, *Verzweigungspunkte von H-Flächen. I*, Math. Z. 127 (1972), 333–362; *II*,
  Math. Ann. 201 (1973), 33–55.
- [AT] F. J. Almgren, W. P. Thurston, *Examples of unknotted curves which bound only surfaces of
  high genus within their convex hulls*, Ann. of Math. 105 (1977), 527–538.
- [CFW] D. Calegari, M. H. Freedman, K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188, arXiv:0802.3208; §5.1, §5.3 (Theorem 5.6,
  Lemma 5.7, Sublemma 5.12), §7.2.
- [CG] D. Calegari, D. Gabai, *Shrinkwrapping and the taming of hyperbolic 3-manifolds*, J. Amer.
  Math. Soc. 19 (2006), 385–446; §1, Lemmas 1.20 and 1.24.
- [CdL] T. H. Colding, C. De Lellis, *The min-max construction of minimal surfaces*, Surveys in
  Differential Geometry VIII (2003), 75–107, arXiv:math/0303305; Definitions 1.1–1.2,
  Remark 1.3, Proposition 1.4, Example 1.5, Theorem 1.6, Propositions 4.1, 5.1, 6.3.
- [CHMR] P. Collin, L. Hauswirth, L. Mazet, H. Rosenberg, *Minimal surfaces in finite volume
  noncompact hyperbolic 3-manifolds*, Trans. Amer. Math. Soc. 369 (2017), 4293–4309,
  arXiv:1405.1324; Theorems A, B, C, D, 2 and 10, Propositions 7–9, Remarks 1–3.
- [CHR] P. Collin, L. Hauswirth, H. Rosenberg, *Minimal surfaces in finite volume hyperbolic
  3-manifolds N and in M × S¹, M a finite area hyperbolic surface*, arXiv:1304.1773.
- [DLP] C. De Lellis, F. Pellandini, *Genus bounds for minimal surfaces arising from min-max
  constructions*, J. reine angew. Math. 644 (2010), 47–99, arXiv:0905.4035; Definition 0.5 and
  Theorem 0.6, numbered as in the arXiv version.
- [Dunwoody] M. J. Dunwoody, *An equivariant sphere theorem*, Bull. London Math. Soc. 17 (1985),
  437–448.
- [FHS] M. Freedman, J. Hass, P. Scott, *Least area incompressible surfaces in 3-manifolds*,
  Invent. Math. 71 (1983), 609–642.
- [Gulliver] R. Gulliver, *Regularity of minimizing surfaces of prescribed mean curvature*,
  Ann. of Math. 97 (1973), 275–305.
- [HS] J. Hass, P. Scott, *The existence of least area surfaces in 3-manifolds*, Trans. Amer. Math.
  Soc. 310 (1988), 87–114; Theorems 5.1 and 6.12, as cited in [CHMR].
- [Hildebrandt] S. Hildebrandt, *Boundary behavior of minimal surfaces*, Arch. Rational Mech.
  Anal. 35 (1969), 47–82.
- [Ketover] D. Ketover, *Genus bounds for min-max minimal surfaces*, J. Differential Geom. 112
  (2019), 555–590, arXiv:1312.2666; Theorem 1.2, numbered as in the arXiv version.
- [Morrey] C. B. Morrey, *The problem of Plateau on a Riemannian manifold*, Ann. of Math. 49
  (1948), 807–851.
- [MSY] W. Meeks III, L. Simon, S.-T. Yau, *Embedded minimal surfaces, exotic spheres, and
  manifolds with positive Ricci curvature*, Ann. of Math. 116 (1982), 621–659.
- [MY1] W. H. Meeks III, S.-T. Yau, *Topology of three-dimensional manifolds and the embedding
  problems in minimal surface theory*, Ann. of Math. 112 (1980), 441–484.
- [MY2] W. H. Meeks III, S.-T. Yau, *The equivariant Dehn's lemma and loop theorem*, Comment.
  Math. Helv. 56 (1981), 225–239.
- [MY3] W. H. Meeks III, S.-T. Yau, *The classical Plateau problem and the topology of
  three-dimensional manifolds*, Topology 21 (1982), 409–442.
- [MY4] W. H. Meeks III, S.-T. Yau, *The existence of embedded minimal surfaces and the problem of
  uniqueness*, Math. Z. 179 (1982), 151–168.
- [Osserman] R. Osserman, *A proof of the regularity everywhere of the classical solution to
  Plateau's problem*, Ann. of Math. 91 (1970), 550–569.
- [Pitts] J. T. Pitts, *Existence and Regularity of Minimal Surfaces on Riemannian Manifolds*,
  Mathematical Notes 27, Princeton University Press, 1981.
- [Smith] F. Smith, *On the existence of embedded minimal 2-spheres in the 3-sphere, endowed with
  an arbitrary Riemannian metric*, PhD thesis, University of Melbourne, 1982.
- [SU1] J. Sacks, K. Uhlenbeck, *The existence of minimal immersions of 2-spheres*, Ann. of Math.
  113 (1981), 1–24.
- [SU2] J. Sacks, K. Uhlenbeck, *Minimal immersions of closed Riemann surfaces*, Trans. Amer. Math.
  Soc. 271 (1982), 639–652.
- [SY] R. Schoen, S.-T. Yau, *Existence of incompressible minimal surfaces and the topology of
  three dimensional manifolds with non-negative scalar curvature*, Ann. of Math. 110 (1979),
  127–142.
- [Uhlenbeck] K. Uhlenbeck, *Closed minimal surfaces in hyperbolic 3-manifolds*, in *Seminar on
  Minimal Submanifolds*, Ann. of Math. Stud. 103 (1983), 147–168.
- [Waldhausen] F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of
  Math. 87 (1968), 56–88.
