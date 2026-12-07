# Roadmap: Diffeomorphism groups of three-manifolds

**Summary.** The diffeomorphism group `Diff(M)` of a closed smooth manifold, with the `C^∞`
topology, is an infinite-dimensional topological group, and its homotopy type is a basic
invariant of `M`. Its path components form the mapping class group; its higher homotopy groups
measure families of diffeomorphisms, and through the classifying space `BDiff(M)` they classify
smooth bundles with fibre `M`. In dimension two the answer has been known since Smale and
Earle–Eells: `Diff(S²)` deformation retracts onto `O(3)`, and the identity component of the
diffeomorphism group of a surface of higher genus is contractible. This roadmap develops the
three-dimensional theory, where for every closed orientable prime three-manifold the homotopy type
of `Diff(M)` is known, and the answer is again a compact Lie group whenever `M` carries a metric of
constant curvature.

The first headline is the **Smale conjecture**, Hatcher's theorem: the inclusion `O(4) → Diff(S³)`
is a homotopy equivalence. Equivalently, the group `Diff(D³, ∂)` of diffeomorphisms of the closed
three-ball fixing the boundary sphere pointwise is contractible, and the space of smoothly embedded
two-spheres in `ℝ³` is contractible. Its path-component case is Cerf's theorem, every
orientation-preserving diffeomorphism of `S³` is isotopic to the identity, whose consequence `Γ₄ = 0`
makes the attachment of a four-handle unique. Hatcher's proof is topological: it cuts a family of
spheres by horizontal planes into simpler "primitive" spheres and contracts the family of
primitives, parametrizing Alexander's proof of the smooth Schoenflies theorem. In every dimension
`n` the sphere and disc forms are equivalent, `Diff(Sⁿ) ≃ O(n + 1) × Diff(Dⁿ, ∂)`; in dimension four
Watanabe's theorem shows that `Diff(D⁴, ∂)` is not contractible, so the four-dimensional analogue
fails.

The second headline is the **generalized Smale conjecture**: if a closed connected three-manifold
`M` carries a metric `g` of constant sectional curvature `κ ≠ 0`, the inclusion
`Isom(M, g) → Diff(M)` is a homotopy equivalence. For `κ < 0` this is Gabai's theorem; for `κ > 0`
it was completed by Bamler and Kleiner, using Ricci flow through singularities. Their route
replaces diffeomorphisms by metrics: `Isom(M, g) → Diff(M)` is a homotopy equivalence exactly when
the space of metrics of constant curvature `κ` on `M` is contractible, and a canonical singular
Ricci flow deforms any family of metrics towards that space. The same method shows that the space
of metrics of positive scalar curvature on a closed orientable three-manifold is empty or
contractible, gives `Diff(RP³ # RP³) ≃ O(1) × O(3)`, and settles the non-Haken manifolds with Nil
geometry; `Diff(S² × S¹) ≃ O(2) × O(3) × ΩSO(3)` is Hatcher's, by his sphere-disjunction theorem.

The third headline is the **Hatcher–Ivanov theorem** for Haken manifolds: for a compact orientable
Haken three-manifold `M`, every higher homotopy group of `Diff(M, ∂M)` vanishes, except when `M` is
closed and Seifert fibred by a circle action, where the circle of rotations along the fibres (the
three-torus of translations when `M = T³`) carries all of them. With Waldhausen's computation of
the path components and McCullough and Soma's theorem for the small Seifert fibred manifolds, the
roadmap assembles the homotopy type of `Diff(M)` for every closed orientable prime three-manifold
with a geometric structure.

The roadmap builds on [GeometricTopology](../GeometricTopology/README.md), whose Layer 3 supplies
the diffeomorphism group with its weak Whitney topology, isotopy extension, the restriction
fibration of embedding spaces and Smale's theorems for `S²` and `D²`, and whose Layer 8 supplies
incompressible surfaces, Haken hierarchies and Seifert fibrations. The CerfTheory roadmap proves
Cerf's theorem `π₀ Diff⁺(S³) = 0` by Cerf's route; this roadmap proves the higher homotopy groups.
[PositiveScalarCurvature](../PositiveScalarCurvature/README.md) supplies the topology on the space
of metrics and the compact Lie group structure of isometry groups, and
[Poincare3D](../Poincare3D/README.md) supplies Ricci flow with surgery, on which the theory of
singular Ricci flows rests. The GeometricTopologyPartII roadmap computes the path components of
`Diff(M)` for Haken `M` (Waldhausen's isotopy theorem) and supplies developing maps of geometric
structures.

Layer 1 proves, in every dimension, that diffeomorphism groups have the homotopy type of CW
complexes and that `Diff(Sⁿ) ≃ O(n + 1) × Diff(Dⁿ, ∂)`. Layer 2 treats spaces of metrics, isometry
groups and the equivalence between contractibility of the space of constant curvature metrics and
the generalized Smale conjecture, in every dimension at least two. Layer 3 is Hatcher's proof of
the Smale conjecture. Layer 4 proves the Hatcher–Ivanov theorem and Layer 5 McCullough and Soma's
theorem, with the least-area annuli it uses.
Layer 6 builds singular Ricci flows, Kleiner and Lott's limits of Ricci flow with surgery, with
Bamler and Kleiner's uniqueness and stability, the extinction and long-time behaviour of Ricci
flow with surgery that their structure theorems use, and continuous families of them.
Layer 7 proves Bamler and Kleiner's theorems on spaces of metrics and the generalized Smale
conjecture. Layer 8 treats `S² × S¹`, `RP³ # RP³` and the Nil manifolds, and assembles the
classification for prime manifolds.

## Conventions

1. **Manifolds.** Manifolds are real, finite-dimensional, Hausdorff, second countable and `C^∞`,
   as types with Mathlib's `TopologicalSpace`, `ChartedSpace H M` and `IsManifold I ∞ M`
   instances. Closed means compact and boundaryless. `Sⁿ` is
   `Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1` with the round metric induced from
   `ℝⁿ⁺¹`, and `Dⁿ` the closed unit ball with the half-space model `𝓡∂ n`, as in GeometricTopology's
   conventions. A three-manifold is closed and connected unless said otherwise; orientability is
   a hypothesis (`TauCeti.Orientable`) only where stated.
2. **Diffeomorphism groups.** `Diff(M)` is the pinned `TauCeti.Diff I M ∞` with the weak Whitney
   topology `Diffeomorph.weakWhitneyTopology` (scope `TauCeti.DiffeomorphWeakWhitney`), which on a
   compact `M` agrees with the Whitney `C^∞` topology (GeometricTopology §3.1). For `A ⊆ M`,
   `Diff(M, A)` is `TauCeti.RelativeDiff I M ∞ A`, the diffeomorphisms fixing `A` pointwise, with
   the subspace topology; `Diff(Dⁿ, ∂)` is `TauCeti.DiscDiff n`. `Diff(M, 𝓝A)` is the subgroup of
   diffeomorphisms equal to the identity on some neighbourhood of `A`, with the subspace topology
   (not the colimit topology over neighbourhoods). `Diff⁺(M)` is the orientation-preserving
   subgroup of GeometricTopology §3.1. `Diff₀(M)` is the path component of the identity.
3. **Embedding spaces.** For compact `N`, `Emb(N, M)` is the space of smooth embeddings with the
   weak `C^∞` topology, GeometricTopology §3.3's when `M` is boundaryless; `Emb(N, M, A)` the
   subspace of embeddings equal to a fixed one on `A ⊆ N`, and `Emb(N, M, 𝓝A)` those equal to it
   near `A`. When `M` has boundary, the embeddings in `Emb(N, M, A)` and `Emb(N, M, 𝓝A)` also map
   `N ∖ A` into the interior of `M`. The space of embedded spheres `𝒮(M)` is the orbit
   space `Emb(S², M) / Diff(S²)` with the quotient topology.
4. **Homotopy notions.** A continuous map `f : X → Y` is a homotopy equivalence when
   `∃ e : ContinuousMap.HomotopyEquiv X Y, e.toFun = f`: the named map, not merely some map, as in
   the pinned `TauCeti.SmaleConjecture`. A weak homotopy equivalence is Tau Ceti's
   `ContinuousMap.IsWeakHomotopyEquivalence`. A space is weakly contractible when it is nonempty,
   path connected and all its homotopy groups `π_ k X x` (Mathlib's `HomotopyGroup`) vanish at
   every base point. CW type is Tau Ceti's `TauCeti.CWType`. "`Diff(M)` has contractible
   components" means every path component, with the subspace topology, is contractible.
5. **Metrics.** A smooth metric is Mathlib's `Bundle.ContMDiffRiemannianMetric I ∞ E (TangentSpace I)`,
   PositiveScalarCurvature's `SmoothMetric I M`. `Met(M)` is the type of smooth metrics with the
   `C^∞` topology, Tau Ceti's `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology` (scope
   `TauCeti.MetricCInfty`); PositiveScalarCurvature §1.1 proves its atlas independence and the
   convexity and openness of the metric cone. For `κ ∈ ℝ`, `Met_κ(M) ⊆ Met(M)` is the subspace
   of metrics `g` with `g.IsConstantCurvatureTensor κ` (Tau Ceti), that is sectional curvature
   identically `κ` when `dim M ≥ 2` (on a one-manifold every metric satisfies it for every `κ`);
   `Met_PSC(M)` is PositiveScalarCurvature §1.2's `PositiveScalarMetrics`, the metrics `g` with
   `0 < g.scalarCurvature x` for all `x` (Tau Ceti's `Bundle.ContMDiffRiemannianMetric.scalarCurvature`);
   `Met_CC(M)` is the subspace of metrics locally isometric to the round `S³` or to the round
   cylinder `S² × ℝ` (radius one). `Diff(M)` acts on `Met(M)` on the left by pushforward,
   `φ · g = (φ⁻¹)* g`.
6. **Isometry groups.** For a metric `g`, `Isom(M, g)` is the pinned `TauCeti.Isom I M` for the
   `RiemannianBundle` instance `⟨g.toRiemannianMetric⟩`, with the subspace topology
   `RiemannianIsometry.weakWhitneyTopology` (scope `TauCeti.RiemannianIsometryWeakWhitney`), and
   the inclusion is `TauCeti.RiemannianIsometry.toDiff`. Conversely, a `RiemannianBundle` instance
   that is smooth (Mathlib's `IsContMDiffRiemannianBundle`) is the metric
   `Bundle.ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle` (Tau Ceti), which gives back
   the instance; §7.4 states its theorem in this form. A spherical space form is a closed
   connected manifold with a metric in `Met_1`; a closed hyperbolic manifold one with a metric in
   `Met_{−1}` (`TauCeti.HyperbolicMetric`).
7. **Three-manifold classes.** Haken manifolds are GeometricTopology §8.3's
   `TauCeti.IsPossiblyNonorientableHakenThreeManifold` (compact, possibly with boundary) and
   `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (closed), always together with
   `TauCeti.Orientable`. Seifert fibred is `TauCeti.IsSeifertFibered` (GeometricTopology §8.4). A
   Seifert fibration has **coherently orientable fibres** when it is the orbit decomposition of a
   smooth action of the circle `AddCircle 1` without fixed points; its **rotation circle** is the
   image of that action in `Diff(M)`. Thurston's eight geometries are `TauCeti.ModelGeometry`, and
   `TauCeti.HasGeometricStructure M G` says that `M` is a quotient of the model space by a discrete
   group of isometries acting freely (GeometricTopology §8.6). Prime manifolds and connected sums
   are GeometricTopology §§1.4 and 8.2's.
8. **Normalizations.** `O(n)` is `Matrix.orthogonalGroup (Fin n) ℝ`; the reference inclusion
   `O(n + 1) → Diff(Sⁿ)` is `TauCeti.continuousOrthogonalToDiffSphere n ∞`. `ΩSO(3)` is the space
   `Path (1 : SO(3)) 1` of continuous loops at the identity with the compact-open topology; for the
   homotopy type, smooth loops give the same answer (Layer 8.1).

## Layer 1: homotopy type of diffeomorphism groups, in every dimension

### 1.1 Metric ANRs in Fréchet spaces and CW type

AlgebraicTopology §8.11a owns metric absolute neighbourhood retracts (ANRs), Dugundji's extension
theorem for convex subsets of normed spaces, the equivalence ANR ⇔ ANE and domination of ANRs by
CW complexes, hence CW type. This section extends the extension theorem to the Fréchet setting and
applies it to diffeomorphism groups.

- **Dugundji for metrizable locally convex spaces.** Every continuous map from a closed subset of a
  metric space into a convex subset `C` of a metrizable locally convex real topological vector
  space extends to the whole space with values in the convex hull of its image (Dugundji,
  *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), Theorem 4.1, stated there for
  locally convex spaces). Route: AlgebraicTopology §8.11a's partition-of-unity construction, with
  the continuity estimate taken in each seminorm. Consequently every convex subset of such a space,
  and every open subset of a convex subset, is a metric ANR.
- **Hanner's theorem.** A metrizable space that is a union of open subsets each of which is a
  metric ANR is a metric ANR (Hanner, *Some theorems on absolute neighborhood retracts*, Ark. Mat.
  1 (1951)). Hence every metrizable topological
  manifold modelled on a metrizable locally convex space, in particular every finite-dimensional
  manifold and every compact Lie group, is a metric ANR and has CW type.
- **Mapping spaces.** For compact `M`, possibly with boundary, the space `C^∞(M, ℝᴺ)` with the
  weak Whitney topology is a metrizable locally convex topological vector space (Tau Ceti's
  `ContMDiffMap.manifoldWeakWhitneyTopology` with the seminorms of the iterated derivatives in a
  finite atlas). For closed `M`, fix a Whitney embedding `M ⊆ ℝᴺ` (Mathlib
  `exists_embedding_euclidean_of_compact`) and a tubular retraction `r : U → M` of an open
  neighbourhood (GeometricTopology §1.5); then `C^∞(M, U)` is open in `C^∞(M, ℝᴺ)` and composition
  with `r` retracts it onto `C^∞(M, M)`, so `C^∞(M, M)` is a metric ANR.
- **`Diff(M)` has CW type** (`cwType_diff`). For closed `M`, `Diff(M)` is open in `C^∞(M, M)`
  (Hirsch, *Differential Topology*, Chapter 2, Theorem 1.7), hence a metric ANR, hence of CW type.
  The same holds for each relative group `Diff(M, A)` with `A` a closed submanifold, as an open
  subset of the closed affine subspace of maps equal to the identity on `A` (in the Whitney
  embedding, maps into `U` agreeing with the inclusion on `A`, retracted by `r`).
- **`Diff(Dⁿ, ∂)` has CW type** (`cwType_discDiff`). Prove that `f ↦ f − id` maps `Diff(Dⁿ, ∂)`
  homeomorphically onto the open subset `{v : v = 0 on Sⁿ⁻¹, det D(id + v) > 0 everywhere}` of the
  closed linear subspace of `C^∞(Dⁿ, ℝⁿ)` vanishing on the boundary sphere. Route for surjectivity
  onto that set: `id + v` is a local diffeomorphism of `Dⁿ` into `ℝⁿ` equal to the identity on
  `Sⁿ⁻¹`, so over a point outside `Dⁿ` it has degree zero and no preimage, and over an interior
  point degree one and exactly one preimage (Tau Ceti `TauCeti.degreeAtRegularValue`).
- **Compact manifolds with boundary.** For compact `M` with nonempty boundary, `Diff(M)` and
  `Diff(M, ∂M)` have CW type; §1.3 uses this for `Diff(Dⁿ)` and §4.3 for `Diff(M, ∂M)`. Route:
  give the double `DM` (GeometricTopology §1.3's gluing) a metric invariant under the reflection
  exchanging the two copies of `M`, so that `∂M` is totally geodesic. For vector fields `X` along
  `M` tangent to `∂M` on `∂M` and small in `C¹`, `x ↦ exp_x X(x)` is a diffeomorphism of `M`, and
  `X ↦ exp X` is a homeomorphism from a neighbourhood of `0` in the closed linear subspace of such
  fields onto a neighbourhood of the identity in `Diff(M)` (its inverse is `f ↦ exp⁻¹ f`, tangent
  to `∂M` on `∂M` because `f` preserves `∂M`); the fields vanishing on `∂M` do the same for
  `Diff(M, ∂M)`. Translating by the group law, both groups are manifolds modelled on Fréchet
  spaces, hence metric ANRs by Hanner's theorem.
- **Whitehead upgrade.** A weak homotopy equivalence between spaces of CW type is a homotopy
  equivalence, and a weakly contractible space of CW type is contractible (Tau Ceti
  `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`). Every homotopy equivalence claimed in
  this roadmap is proved as a weak homotopy equivalence and upgraded here.

**Checks.**
- `Diff(D¹, ∂)` is the set of increasing diffeomorphisms of `[−1, 1]`, a convex subset of
  `id + C^∞_0`, and is contractible by the straight-line homotopy (GeometricTopology §3.1, Checks).
- For `n = 1` the set of `v` with `v(±1) = 0` and `1 + v′ > 0` is convex; for `n = 2` the set in the
  description of `Diff(D², ∂)` is not convex (the average of the identity and a rotation by `π`
  in the interior, cut off near the boundary, has a critical point), so contractibility of
  `Diff(D², ∂)` is Smale's theorem and not a convexity argument.
- `C^∞(S¹, S¹)` has components indexed by the degree; each is a metric ANR, consistent with the
  retraction from the open set `C^∞(S¹, ℝ² ∖ {0})`.

*Needs:* AlgebraicTopology §8.11a (metric ANRs, Dugundji, ANR ⇔ ANE, domination and CW type);
GeometricTopology §§1.3, 1.5, 3.1; RiemannianGeometry §2.2 (the exponential map, for manifolds
with boundary); Mathlib `exists_embedding_euclidean_of_compact`,
`LocallyConvexSpace`, `ContractibleSpace`; Tau Ceti `TauCeti.CWType`, `TauCeti.Diff`,
`TauCeti.DiscDiff`, `TauCeti.RelativeDiff`, `ContMDiffMap.manifoldWeakWhitneyTopology`,
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`, `TauCeti.degreeAtRegularValue`.

### 1.2 Restriction fibrations, collars and linearization

GeometricTopology §3.3 proves the Palais–Cerf restriction theorem: for compact `N ⊆ M` the
restriction `Diff_c(M) → Emb(N, M)` is a locally trivial principal bundle over its image with
fibre the diffeomorphisms fixing `N`. Prove:

- **Relative restriction.** For compact `N ⊆ M` and closed `A ⊆ M` disjoint from `N`, the
  restriction `Diff(M, A) → Emb(N, M ∖ A)` is a locally trivial bundle over its image, a union of
  path components, with fibre `Diff(M, A ∪ N)`; and the same with `𝓝A` and `𝓝N` in place of `A`
  and `N`. The same holds, for `M` possibly with boundary and a compact `N ⊆ M`, possibly with
  corners, meeting `∂M` only inside a closed `B ⊆ N`, for the restriction
  `Diff(M, 𝓝(∂M ∪ B)) → Emb(N, M, 𝓝B)` to the embeddings equal to the inclusion near `B` (fibre
  `Diff(M, 𝓝(∂M ∪ N))`), and for the restriction `Emb(N, M, 𝓝B) → Emb(N′, M, 𝓝(B ∩ N′))` to a
  compact `N′ ⊆ N` of the same kind (fibre the embeddings of `N` equal to the inclusion near
  `B ∪ N′`). Route: GeometricTopology §3.3's local sections, built in the interior of `M` away from
  a neighbourhood of `B` on which the nearby embeddings agree with the inclusion; the second map is
  trivialized by letting the local sections of the first act. With the collars below, the forms
  fixed on `B` and `∂M` rather than near them, which §§3.1 and 4.2 use, have the same homotopy
  fibre sequences. Hence the long exact sequences of homotopy groups.
- **Collars.** The inclusion `Diff(M, 𝓝∂M) → Diff(M, ∂M)` is a homotopy equivalence for compact
  `M` with boundary. Route: a family of diffeomorphisms fixing `∂M` carries a fixed collar to a
  family of collars agreeing on `∂M`; GeometricTopology §1.1's uniqueness of collars, in its
  parametrized form proved here (the straight-line interpolation of the inward normal components
  in a fixed collar chart, then the flow of the interpolating vector fields), deforms the family
  rel `∂M` to one fixing a neighbourhood of `∂M`, compatibly on the subfamily already fixing one.
  The CerfTheory roadmap's §5.2 boundary straightening is the path-component case.
- **Linearization of germs.** For a point `p` in a boundaryless `M`, the inclusion
  `Diff(M, 𝓝{p}) → Diff(M, p, 1)`, of the diffeomorphisms fixing a neighbourhood of `p` into those
  fixing `p` with derivative the identity there, is a homotopy equivalence. Route: the Alexander
  rescaling `f_t(x) = t⁻¹ f(t x)` in a chart, `t ∈ (0, 1]`, tends to the identity as `t → 0`
  uniformly with all derivatives near `p` when `Df_p = 1`, and a cut-off of this homotopy is
  continuous in families.
- **Discs.** The map `e ↦ (e(0), De_0)` from `Emb(Dⁿ, M)` to the frame bundle of `M` is a
  homotopy equivalence (shrink the disc to its centre, then linearize); for `M = ℝⁿ`,
  `Emb(Dⁿ, ℝⁿ) ≃ GL_n(ℝ) ≃ O(n)`.

**Checks.**
- In dimension one, `Emb(D¹, ℝ) ≃ GL₁(ℝ)` has two components, the increasing and decreasing
  embeddings, matching GeometricTopology §3.3's orientation Check in the disc theorem.
- `f(x) = x + x²` on `(−1/2, 1/2)` has `Df_0 = 1`, and its rescalings `t⁻¹ f(t x) = x + t x²` tend to
  the identity: the linearization step.

*Needs:* GeometricTopology §§1.1, 3.1, 3.3; §1.1.

### 1.3 Spheres and discs

Prove, for every `n ≥ 1`, that the reference inclusion `O(n + 1) → Diff(Sⁿ)` extends to a homotopy
equivalence `O(n + 1) × Diff(Dⁿ, ∂) → Diff(Sⁿ)`, `(A, f) ↦ A ∘ ι(f)`, where `ι` extends a
diffeomorphism of the southern hemisphere (identified with `Dⁿ` by vertical projection) fixing the
equator by the identity on the northern one after collar straightening (§1.2) (Hatcher 1983,
Appendix, first paragraph). Route: evaluation at
the north pole `e` with the Gram–Schmidt orthonormalization of the derivative,
`Diff(Sⁿ) → O(n + 1)`, has the reference inclusion as a section, so `Diff(Sⁿ)` is homeomorphic to
`O(n + 1)` times the subgroup of diffeomorphisms fixing `e` with orthonormalized derivative the
identity; that subgroup deformation retracts onto `Diff(Sⁿ, e, 1)` (straight-line homotopy of the
upper-triangular part of the derivative, extended by GeometricTopology §3.3's isotopy extension),
which is homotopy equivalent to `Diff(Sⁿ, 𝓝{e})` (§1.2, linearization) and so to `Diff(Dⁿ, ∂)`
(§1.2, collars). Deduce:

- `isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff`: the reference inclusion
  `O(n + 1) → Diff(Sⁿ)` is a homotopy equivalence if and only if `Diff(Dⁿ, ∂)` is contractible
  (with §1.1 for CW type); in particular
  `smaleConjecture_iff_contractibleSpace_discDiff_three`: `TauCeti.SmaleConjecture ↔
  ContractibleSpace (TauCeti.DiscDiff 3)`.
- **The ball.** The restriction `Diff(Dⁿ) → Diff(Sⁿ⁻¹)` is a locally trivial bundle over its image
  with fibre `Diff(Dⁿ, ∂)` (§1.2). Its image contains `O(n)`, so if `O(n) → Diff(Sⁿ⁻¹)` is a
  homotopy equivalence and `Diff(Dⁿ, ∂) ≃ ∗` then `O(n) → Diff(Dⁿ)` is a homotopy equivalence.
- **Dimensions one and two.** For `n = 1`, `Diff(D¹, ∂) ≃ ∗` (§1.1, Checks) gives `Diff(S¹) ≃ O(2)`,
  agreeing with GeometricTopology §3.4. For `n = 2`, GeometricTopology §3.4's Smale theorem
  `Diff(D², ∂) ≃ ∗` gives `Diff(S²) ≃ O(3)` and `Diff(D²) ≃ O(2)`, the forms consumed below.
- **Dimension four.** `not_isHomotopyEquiv_orthogonalToDiffSphere_four`: Tau Ceti's
  `TauCeti.WatanabeTheorem` implies that `O(5) → Diff(S⁴)` is not a homotopy equivalence, through
  the pinned `TauCeti.WatanabeTheorem.not_contractibleSpace_discDiff_four` and the equivalence
  above.

**Checks.**
- *Components.* For `n = 3` the splitting gives `π₀ Diff(S³) = π₀ O(4) × π₀ Diff(D³, ∂)`, so
  Cerf's theorem in the pinned form `TauCeti.CerfTheorem` is equivalent to the CerfTheory roadmap's
  `pathConnectedSpace_discDiff_three` (its §5.2), with
  `TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two`.
- *Dimension six.* `π₀ Diff(D⁶, ∂) ≅ Θ₇ ≅ ℤ/28` (GeometricTopology §3.4, Checks), so the splitting
  shows `π₀ Diff⁺(S⁶) ≅ ℤ/28`, and `O(7) → Diff(S⁶)` is not a homotopy equivalence.
- *Not a product of groups.* The homeomorphism `Diff(Sⁿ) ≅ O(n + 1) × K` is of spaces; `K` is not a
  normal subgroup for `n ≥ 2` (conjugating a diffeomorphism fixing `e` by a rotation moves the fixed
  point).

*Needs:* §§1.1–1.2; GeometricTopology §§3.1–3.4; Tau Ceti `TauCeti.continuousOrthogonalToDiffSphere`,
`TauCeti.SmaleConjecture`, `TauCeti.WatanabeTheorem`,
`TauCeti.WatanabeTheorem.not_contractibleSpace_discDiff_four`, `TauCeti.CerfTheorem`,
`TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two`; Mathlib `Matrix.orthogonalGroup`,
`ContinuousMap.HomotopyEquiv`.

### Examples

`Diff(S¹) ≃ O(2)` and `Diff(D¹, ∂) ≃ ∗`; `Diff(S²) ≃ O(3)` from Smale's disc theorem; the failure
in dimensions four and six.

### Dependencies

AlgebraicTopology §8.11a; GeometricTopology Layers 1 and 3; RiemannianGeometry §2.2; CerfTheory
§5.2 for the comparison of path components only.

## Layer 2: spaces of metrics and isometry groups, in every dimension at least two

### 2.1 Isometry groups and the action on metrics

For a closed manifold `M` prove:

- `Met(M)` is a convex open subset of the Fréchet space of smooth symmetric two-tensors, hence
  contractible and a metric ANR (PositiveScalarCurvature §1.1 for the topology and convexity, §1.1
  here for ANR); `Met_PSC(M)` is open in it (PositiveScalarCurvature §1.2), hence a metric ANR.
- The pushforward action `Diff(M) × Met(M) → Met(M)` is continuous, and the stabilizer of `g` is
  the image of `Isom(M, g)` under `TauCeti.RiemannianIsometry.toDiff`.
- **Topology of `Isom(M, g)`.** The weak Whitney topology on `Isom(M, g)` agrees with the
  compact-open topology on PositiveScalarCurvature §2.1's metric isometry group (through the
  identification of smooth Riemannian and metric isometries proved there), so `Isom(M, g)` is a
  compact Lie group (Myers–Steenrod, PositiveScalarCurvature §2.1) and `toDiff` is a closed
  embedding of topological groups (Tau Ceti `RiemannianIsometry.isEmbedding_toDiffeomorph`, with
  compactness). `Isom(M, g)` has CW type (§1.1, Hanner).
- **Orbit maps.** For `g ∈ Met_κ(M)` the orbit map `Diff(M) → Met(M)`, `φ ↦ φ · g`, lands in
  `Met_κ(M)`.

**Checks.**
- For the round `Sⁿ`, `Isom(Sⁿ)` is the image of `O(n + 1)` (Tau Ceti
  `unitSphereIsomContinuousMulEquiv`), and the reference inclusion of Layer 1 is `toDiff` composed
  with it.
- On the flat torus `ℝ³/ℤ³`, `Isom` is `T³ ⋊ (signed permutation matrices)`, of order `48` modulo
  translations, while `π₀ Diff(T³) = GL₃(ℤ)` (GeometricTopologyPartII §8.3): for `κ = 0`, `toDiff`
  is not surjective on path components.

*Needs:* PositiveScalarCurvature §§1.1, 1.2, 2.1; §1.1; Tau Ceti `TauCeti.Isom`,
`TauCeti.RiemannianIsometry.toDiff`, `TauCeti.RiemannianIsometry.isEmbedding_toDiffeomorph`,
`TauCeti.RiemannianIsometry.isTopologicalGroup`, `LinearIsometryEquiv.unitSphereIsomContinuousMulEquiv`.

### 2.2 Uniqueness of constant curvature metrics

Prove that for every closed connected `M` with `dim M ≥ 2` and every `κ ≠ 0` (with `dim M ≥ 3`
when `κ < 0`) any two metrics in `Met_κ(M)` are isometric, so `Met_κ(M)` is a single
`Diff(M)`-orbit when nonempty.

- **`κ < 0`.** Mostow rigidity, GeometricTopology §7.2's `TauCeti.MostowRigidity`, in the strong
  form proved there: the identity of `M` is homotopic to an isometry `(M, g₀) → (M, g₁)`. Scaling
  reduces `κ` to `−1`.
- **`κ > 0`: de Rham's theorem.** Two metrics of curvature `1` on `M` give developing pairs
  (GeometricTopologyPartII §1.1, items 2 and 4) with holonomies `ρ₀, ρ₁ : π₁(M) → O(n + 1)`, free
  orthogonal representations of the finite group `π₁(M)`, and the identity of `M` lifts to a
  `π₁`-equivariant diffeomorphism `Sⁿ → Sⁿ` intertwining them. Prove that `ρ₀` and `ρ₁` are
  conjugate in `O(n + 1)` (de Rham, *Complexes à automorphismes et homéomorphie différentiable*,
  Ann. Inst. Fourier 2 (1950), §8; Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72
  (1966)). Route: for even `n` the group has order at most two and the claim is direct. For odd `n`
  and each cyclic subgroup `C = ⟨γ⟩`, the covers `Sⁿ/ρ_i(C)` are lens spaces with a diffeomorphism
  inducing the identity on `C`; GeometricTopologyPartII Layer 10's torsion classification, in the
  form with the generator fixed (its step 5 with `b = 1`), gives equal rotation numbers up to signs
  and order, so `ρ₀(γ)` and `ρ₁(γ)` are conjugate in `O(n + 1)` and have equal traces. Characters
  agree on every element, so `ρ₀ ≅ ρ₁` as real representations, and equivalent orthogonal
  representations of a compact group are orthogonally equivalent (polar decomposition of an
  intertwiner). The conjugating element descends to an isometry `(M, g₀) → (M, g₁)`.

**Checks.**
- *Flat metrics.* On `T³` the flat metrics `ℝ³/ℤ³` and `ℝ³/(ℤ × ℤ × 2ℤ)` rescaled to the same volume
  are not isometric (their shortest closed geodesics have different lengths), so `Met_0(T³)` is not
  one orbit: `κ ≠ 0` is needed.
- *Dimension two.* On a closed surface of genus two, `Met_{−1}` is not one orbit (Teichmüller space
  has dimension `6`), so `dim ≥ 3` is needed for `κ < 0`.
- *Lens spaces.* `L(5, 1)` and `L(5, 2)` carry curvature-one metrics and are not diffeomorphic; the
  theorem compares metrics on one manifold only.
- *Dimension one.* On `S¹` the curvature tensor and `κ(⟨u, v⟩w − ⟨w, v⟩u)` both vanish (all
  tangent vectors are collinear), so `Met_κ(S¹)` is every metric, for every `κ`; circles of
  lengths `1` and `2` are not isometric, so `dim M ≥ 2` is needed.

*Needs:* GeometricTopology §7.2; GeometricTopologyPartII §1.1 (developing pairs) and Layer 10
(lens spaces in every odd dimension, Franz independence); RiemannianGeometry R4 item 7
(Killing–Hopf); Mathlib's character theory of finite groups (`FDRep.character`, characters determine
representations over a field of characteristic zero).

### 2.3 Local sections of the orbit map

For `g₀ ∈ Met_κ(M)`, `dim M ≥ 2`, `κ ≠ 0` (`dim M ≥ 3` when `κ < 0`), prove that the orbit map
`Diff(M) → Met_κ(M)` has continuous local sections, so that it is a locally trivial principal
`Isom(M, g₀)`-bundle and `Met_κ(M)` is homeomorphic to `Diff(M) / Isom(M, g₀)`.

- **Continuous developing maps.** For `g` near `g₀` in `Met_κ(M)`, a base point `p` and the
  `g`-orthonormalization of a fixed frame at `p`, the developing map `D_g : M̃ → X_κ` into the model
  space (`Sⁿ` scaled, or `ℍⁿ`) normalized at that frame depends continuously on `g` in the `C^∞`
  topology on compact subsets, and the holonomy `ρ_g` continuously in `Hom(π₁M, Isom(X_κ))`.
  Route: near `p`, `D_g = exp^{X_κ} ∘ ι_g ∘ (exp^g_p)⁻¹`, with `ι_g` the linear isometry carrying the
  frame to a fixed frame; the exponential maps of RiemannianGeometry §2.2, with continuous
  dependence of geodesics on the metric proved here from the parameter dependence of flows
  (DifferentialGeometry layer 3); continuation along paths as in GeometricTopologyPartII §1.1.
- **Rigidity of holonomy with continuous conjugators.** There is a continuous `c(g)` in
  `Isom(X_κ)`, near the identity, with `ρ_g = c(g) ρ₀ c(g)⁻¹`. For `κ > 0`, `π₁M` is finite and
  representations of a finite group into a compact Lie group near `ρ₀` are conjugate to `ρ₀` by an
  element depending continuously on the representation (the averaging argument: the centre of mass
  of `γ ↦ ρ(γ)ρ₀(γ)⁻¹` in a convex neighbourhood of the identity; Grove and Karcher, *How to conjugate
  C¹-close group actions*, Math. Z. 132 (1973)). For `κ < 0`, Weil's local rigidity
  of cocompact lattices of `O⁺(n, 1)`, `n ≥ 3` (`H¹(π₁M; 𝔬(n, 1)_{Ad ρ₀}) = 0`, Weil, *Remarks on the
  cohomology of groups*, Ann. of Math. 80 (1964); Raghunathan, *Discrete subgroups of Lie groups*,
  Chapter VII, §5, Weil's rigidity theorem), makes the orbit map
  `Isom(X_κ) → Hom(π₁M, Isom(X_κ))` a submersion at
  the identity onto a neighbourhood of `ρ₀`, which has a continuous local section by the implicit
  function theorem.
- **The section.** `c(g)⁻¹ ∘ D_g` is `ρ₀`-equivariant and descends to a diffeomorphism
  `φ_g : M → M` with `φ_g^* g₀ = g` (a local isometry of closed manifolds of the same volume, of
  degree one), continuous in `g`; `g ↦ φ_g⁻¹` is the section.

Deduce: `Met_κ(M)` is metrizable and a metric ANR (locally homeomorphic to an open subset of
`Diff(M)` divided by a compact group, through the local trivializations, with Hanner's theorem),
hence of CW type; and the long exact sequence of homotopy groups of
`Isom(M, g₀) → Diff(M) → Met_κ(M)`.

**Checks.**
- *Round `S³`.* `ρ₀` is trivial, `D_g` is a diffeomorphism `S³ → S³`, and `φ_g` is `D_g` itself.
- *Nonconstant holonomy conjugators.* For the hyperbolic case, the centralizer of a cocompact
  lattice in `O⁺(n, 1)` is trivial, so the local section is unique once normalized at `p`; for a
  lens space the centralizer of `ρ₀` contains a torus, and `c(g)` is unique only up to it.

*Needs:* §§2.1–2.2; GeometricTopologyPartII §§1.1, 1.3; RiemannianGeometry §2.2;
DifferentialGeometry layer 3; §1.1; Mathlib
`ContDiffAt.implicitFunction`.

### 2.4 The metric form of the generalized Smale conjecture

Prove (Bamler–Kleiner 2017, Lemma 2.2, in every dimension at least two): for `g₀ ∈ Met_κ(M)`,
`dim M ≥ 2`, `κ ≠ 0` (`dim M ≥ 3` when `κ < 0`), the following are equivalent:

1. `Met_κ(M)` is contractible;
2. `Met_κ(M)` is weakly contractible;
3. `toDiff : Isom(M, g₀) → Diff(M)` is a weak homotopy equivalence;
4. `toDiff : Isom(M, g₀) → Diff(M)` is a homotopy equivalence.

Route: (1) ⇔ (2) and (3) ⇔ (4) by §1.1 and §2.3 (CW type); (2) ⇔ (3) from the long exact sequence
of the principal bundle of §2.3, `Isom(M, g₀)` being the fibre over `g₀`.

**Checks.**
- *Dimension two.* For the round `S²`, `Met_1(S²) ≅ Diff(S²)/O(3)` is contractible by Smale's
  theorem (§1.3), and (1) holds.
- *Round `S³`.* (4) for `M = S³` is `TauCeti.SmaleConjecture` composed with the identification of
  `Isom(S³)` with `O(4)` (§2.1, Checks).

*Needs:* §§1.1, 2.1–2.3; Tau Ceti `ContinuousMap.IsWeakHomotopyEquivalence`.

### Examples

`Met_1(S²)` contractible; the flat torus as the failure of uniqueness at `κ = 0`.

### Dependencies

Layer 1; PositiveScalarCurvature Layers 1–2; GeometricTopology §7.2; GeometricTopologyPartII
§§1.1, 1.3 and Layer 10; RiemannianGeometry §2.2 and R4; DifferentialGeometry layer 3.

## Layer 3: Hatcher's theorem

Hatcher's theorem: a family of smoothly embedded two-spheres in `ℝ³` parametrized by a `k`-sphere,
for any `k ≥ 0`, bounds a family of smoothly embedded balls parametrized by the same sphere
(Hatcher 1983, Theorem). For `k = 0` this is Alexander's smooth Schoenflies theorem, and for
`k = 1` it is equivalent to Cerf's theorem. §3.1 shows that the theorem is equivalent to the
contractibility of `Diff(D³, ∂)` and to several other statements; §3.2 cuts a family of spheres
into families of simpler spheres, and §3.3 fills those.

### 3.1 Equivalent forms

Prove the equivalence of the following statements (Hatcher 1983, Appendix, where items 1, 3, 4, 5
and 6 below are its forms (1), (4), (5), (6) and (7)):

1. `Diff(D³, ∂)` is contractible;
2. the restriction `p : Emb(D³, ℝ³) → Emb(S², ℝ³)` is surjective on `π_k` at every base point for
   every `k ≥ 0` (Hatcher's theorem); equivalently, by §1.2, a homotopy equivalence;
3. the space `𝒮(ℝ³)` of smoothly embedded spheres in `ℝ³` is contractible;
4. the space `Emb(D², D³, ∂D²)` of smooth discs in `D³` with boundary the equator, fixed near it,
   is contractible;
5. the component of the unknotted arcs in `Emb(D¹, D³, ∂D¹)` (arcs from the south to the north pole
   meeting `∂D³` only at the ends, fixed near them) is contractible;
6. the space of smoothly embedded unknotted circles in `S³` deformation retracts onto the space of
   great circles.

Write `D³ = D³₊ ∪ D³₋` and `D² = D²₊ ∪ D²₋` for the splittings into half-balls and half-discs,
with `S²₊ = D³₊ ∩ S²` and `S¹₊ = D²₊ ∩ S¹`. Prove:

- **Parametrized disjunction.** The inclusion `Emb(D²₊, D³ ∖ D²₋, ∂D²₊) → Emb(D²₊, D³, ∂D²₊)`, of
  the half-discs fixed on their boundary and meeting `D²₋` only there into all such half-discs, is
  a homotopy equivalence (Hatcher 1976, as cited in Hatcher 1983, Appendix, adapted to the smooth
  category as in Laudenbach–Zambrano 1979). No other roadmap owns it.

Route for the equivalences (Hatcher 1983, Appendix): (1) ⇔ (2) since `p` is a fibration with
fibre `Diff(D³, ∂)` (§1.2) and `p` is injective on homotopy groups (both evaluate, at a point, to
`GL₃(ℝ)`-data compatibly with `Emb(D³, ℝ³) ≃ GL₃(ℝ)`, §1.2); (2) ⇔ (3) because
`Emb(S², ℝ³) → 𝒮(ℝ³)` is a principal `Diff(S²)`-bundle (GeometricTopology §3.3) and
`Diff(S²) ≃ O(3)` (§1.3); (1) ⇔ (4) because restriction to the flat disc,
`Emb(D³₊, D³, S²₊) → Emb(D², D³, ∂D²)`, is a fibration with fibre `Diff(D³₊, ∂) ≅ Diff(D³, ∂)` and
contractible total space, so `Diff(D³, ∂) ≃ Ω Emb(D², D³, ∂D²)`; (4) ⇔ (5) because restriction to
the straight edge, `Emb(D²₊, D³, S¹₊) → Emb(D¹, D³, ∂D¹)`, is a fibration with contractible total
space and fibre `Emb(D²₊, D³, ∂D²₊)`, which by parametrized disjunction is homotopy equivalent to
`Emb(D²₊, D³ ∖ D²₋, ∂D²₊) ≅ Emb(D², D³, ∂D²)`, so `Emb(D², D³, ∂D²) ≃ Ω Emb(D¹, D³, ∂D¹)`; and
(5) ⇔ (6) because `Emb(S¹, S³) ≃ Emb(D¹, D³, ∂D¹) × O(4)/O(2)`, by the argument of §1.3, and
`Diff(S¹) ≃ O(2)` (§1.3) then gives that the space of circles is homotopy equivalent to
`Emb(D¹, D³, ∂D¹) × O(4)/(O(2) × O(2))`, the second factor being the great circles.

**Checks.**
- *`k = 0`.* Statement (2) on `π₀` is Alexander's theorem that every smooth sphere in `ℝ³` bounds a
  smooth ball; on `π₁` (loops of spheres) it gives Cerf's theorem.
- *Knotted arcs.* The components of `Emb(D¹, D³, ∂D¹)` are indexed by knot types; a trefoil arc is
  not in the unknotted component, so (5) is a statement about one component.
- *Framings.* Restricting an embedded solid tube `D¹ × D²`, fixed near its ends, to its core arc
  is not a homotopy equivalence: its fibre is the space of framings of the arc rel its ends,
  `ΩSO(2) ≃ ℤ`. This is why the route passes through discs rather than tubes.

*Needs:* §§1.1–1.3; GeometricTopology §§3.3, 3.4 (Smale's theorems), 8.1 (Alexander's theorem).

### 3.2 Cutting a family of spheres

Given a family of embeddings `g_t : S² → ℝ³`, `t ∈ Sᵏ`, with images `M_t`, prove (Hatcher 1983,
§§1–4):

- **Elementary surfaces and primitive spheres** (Hatcher 1983, §1 and the Definition in §2). A
  family `S_t ⊆ ℝ³` of compact embedded surfaces with continuously chosen normal orientations,
  over a compact parameter space, is a family of **elementary surfaces** when every boundary circle
  of `S_t` lies in a horizontal plane, every vertical line meets `S_t` in a connected or empty set,
  and, with `S_t^±` the parts where the oriented normal has strictly positive or strictly negative
  vertical component and `π` the vertical projection to a horizontal plane, the sets of pairs
  `(π(x), t)` with `x ∈ S_t^+` and with `x ∈ S_t^−` have disjoint closures, and the closures of the
  sets of pairs `(x, t)` with `x ∈ S_t^±` miss the pairs with `x ∈ ∂S_t`. A family of spheres with
  corners `Σ_t` is a family of **primitive spheres** when it contains a family of elementary
  surfaces `S_t` whose complement in `Σ_t` is a finite disjoint union of horizontal discs, its
  **faces**, the corners lying along `∂S_t`.
- **Normalization** (Hatcher 1983, Propositions 1.1 and 1.2). There are a family of
  diffeomorphisms `f_t` of `ℝ³` and finitely many closed balls `B_i ⊆ Sᵏ` whose interiors cover
  `Sᵏ`, each with horizontal planes `P_{i1}, …, P_{in_i}` at increasing heights, no two of all the
  planes `P_{ij}` equal, such that for `t ∈ B_i` the sphere `f_t(M_t)` lies between `P_{i1}` and
  `P_{in_i}` and its parts between consecutive planes `P_{ij}` and `P_{i,j+1}` form families of
  elementary surfaces over `B_i`. After replacing `g_t` by `f_t ∘ g_t`, the parametrizations can
  be changed, keeping the image spheres fixed, so that the circles in which `M_t` meets the planes
  `P_{ij}` with `t ∈ B_i` pull back to round circles in `S²`. Route: level-preserving
  diffeomorphisms straightening to vertical lines the trajectories of a vector field with positive
  vertical component, equal on `M_t` to the gradient of the height plus a vertical correction near
  the horizontal points, make vertical segments shorter than a uniform `δ` meet the spheres in
  connected sets; then planes less than `δ` apart, transverse to the sphere over a ball of
  parameters, compactness of `Sᵏ`, and a deformation making the spheres vertical near the planes.
  For the round circles, the space of disjoint round circles in `S²` minus finitely many round
  discs, each bounding a disc there, is homotopy equivalent by inclusion to the space of all such
  smooth circles, by Smale's `Diff(D², ∂) ≃ ∗` (GeometricTopology §3.4), and the roundings extend
  inductively over the intersections of the balls.
- **Surgery** (Hatcher 1983, §2). Let `C_t` be the set of circles of `M_t ∩ P_{ij}` over the `i`
  with `t ∈ B_i`. Choose `Φ_t : C_t → (−1, 1)`, smooth in `t`, injective on the circles of each
  plane and larger on a circle than on any circle enclosing it in its plane, positive on the
  circles of the planes of `B_i` for `t` in a smaller closed ball `B_i′ ⊆ int B_i` (the interiors of
  the `B_i′` still covering `Sᵏ`), and negative on them for `t ∈ ∂B_i` (conditions (1)–(3)). For
  `(t, u) ∈ Sᵏ × [0, 1]`, form `Σ_{tu}` from `M_t` by surgery along the horizontal disc bounded by
  each circle `c` with `Φ_t(c) > u`, removing a thin vertical annulus around `c` and capping by two
  parallel horizontal discs. Its **factors**, the closures of the pieces of `M_t` cut along the
  surgered circles, the removed annuli excepted, each capped by the horizontal discs its boundary
  circles bound, vary only by isotopy over each stratum of the stratification of `Sᵏ × [0, 1]` cut
  out by the graphs `u = Φ_t(c)`. At `u = 0` they are families of primitive spheres over the strata
  of `Sᵏ × {0}`, and their number can change from one stratum to the next.
- **Reassembly** (Hatcher 1983, Proposition 4.1, with the spherical models of §3 as domains).
  Model the factors of `Σ_{tu}` in `S³ ⊇ S²`: the pieces of the round `S²` corresponding under `g_t`
  to the pieces of `M_t`, capped by spherical discs, bound balls in `S³`, glued along their faces
  as the factors are. A family over `Sᵏ` of maps from the model at `u = 0` to `ℝ³` that embed each
  of its balls and agree with `g_t` on the part of `S²` it contains extends over `u ∈ [0, 1]`; at
  `u = 1` the model is a ball bounded by `S²`, and the extension is a family of embeddings
  `D³ → ℝ³` extending `g_t`.

**Checks.**
- *One sphere, three planes.* For a round sphere made vertical near its equator, with planes
  below it, through its equator and above it, the parts between consecutive planes are its two
  halves, each elementary, and surgery along the equator gives two primitive spheres, the halves
  capped by the equatorial disc. Between a plane below the sphere and one above it, with none in
  between, a vertical line through the sphere meets it in two points: the sphere is not
  elementary there, so the planes through it are needed.
- *Ordering matters.* Two nested circles in one plane must be surgered innermost first, or the
  surgery disc of the outer circle meets the sphere; this is condition (1) on `Φ_t`.

*Needs:* §3.1; DifferentialGeometry layers 3 and 10 (flows, Sard's theorem);
DeRhamCohomologyAndDuality Layers 1–5 (finite-parameter relative transversality);
GeometricTopology §§1.1, 1.5, 3.3, 3.4.

### 3.3 Filling primitive spheres

Prove that the factors at `u = 0` of §3.2, families of primitive spheres over the strata of `Sᵏ`,
admit the family of maps that the reassembly of §3.2 requires: a family over all of `Sᵏ`,
continuous across the strata where faces appear and disappear, embedding the ball bounded by each
factor (Hatcher 1983, §§5–13; §13 constructs the family). Route: replace the height function by the
projection of each primitive sphere onto a horizontal plane, and organize the sphere by the images
of the fold curves of this projection; deform the family so as to simplify these curves, treating
separately the pieces where no direct deformation exists, with every choice made continuously in
`t`, first locally in the parameter and then over all of `Sᵏ`. The two-dimensional input is
Smale's `Diff(D², ∂) ≃ ∗` (GeometricTopology §3.4), applied in the horizontal slices.

**Checks.**
- *`k = 0` again.* For a single primitive sphere no continuous choices are needed, and the argument is
  Alexander's.
- *Graphs.* A sphere that is the union of the graphs of two functions over a disc, equal on its
  boundary, bounds the region between them; the straight-line homotopy of the two functions to
  constants extends to a family of balls.

*Needs:* §3.2; GeometricTopology §3.4 (Smale's disc theorem).

### 3.4 The Smale conjecture

Prove Hatcher's main theorem (Hatcher 1983, Theorem) from §§3.2–3.3, hence by §3.1:

- `contractibleSpace_discDiff_three`: `Diff(D³, ∂)` is contractible;
- `smaleConjecture`: the pinned `TauCeti.SmaleConjecture`, `O(4) → Diff(S³)` is a homotopy
  equivalence (§1.3); GeometricTopology §3.4 states it as `smale_conjecture`;
- `O(3) → Diff(D³)` is a homotopy equivalence (§1.3, the ball);
- the space of smoothly embedded spheres in `ℝ³` is contractible, and the space of unknotted
  circles in `S³` deformation retracts onto the great circles (§3.1).

Consequences: `π_k Diff(S³) ≅ π_k O(4)` for all `k` (so `π₁ ≅ ℤ/2`, `π₃ ≅ ℤ²`); Cerf's theorem
follows through the pinned `TauCeti.SmaleConjecture.cerfTheorem`, consistently with the CerfTheory
roadmap's independent proof, and with it `Γ₄ = 0` (GeometricTopology §3.4). Through the
four-handle uniqueness of the CerfTheory roadmap's Layer 6, the restriction
`Diff(D⁴) → Diff(S³)` is surjective, and since its target is homotopy equivalent to `O(4)`,
`(A, f) ↦ A ∘ f` is a homotopy equivalence `O(4) × Diff(D⁴, ∂) → Diff(D⁴)` (§1.2): the homotopy
type of `Diff(D⁴)` is that of `Diff(D⁴, ∂)`, up to the factor `O(4)`.

**Checks.**
- *Not a homeomorphism.* `Diff(S³)` is not compact (GeometricTopology §3.4, Checks), so the
  equivalence is not an isomorphism of topological groups.
- *Dimension four.* `Diff(D⁴, ∂)` is not contractible under `TauCeti.WatanabeTheorem` (§1.3): the
  argument of §§3.2–3.3 uses that level sets of a height function on a surface are curves.

*Needs:* §§1.3, 3.1–3.3; Tau Ceti `TauCeti.SmaleConjecture`, `TauCeti.SmaleConjecture.cerfTheorem`,
`TauCeti.DiscDiff`.

### Examples

The round sphere and its surgery along the equator; Alexander's theorem as the case `k = 0`.

### Dependencies

Layers 1 and 2 (only §2.1's Checks); GeometricTopology §§1.1, 1.5, 3.3, 3.4, 8.1;
DifferentialGeometry layers 3 and 10.

## Layer 4: Haken manifolds

Throughout, `M` is a compact orientable Haken three-manifold.

### 4.1 Spaces of incompressible surfaces

For a compact surface `S` properly embedded and incompressible in `M`, let `E(S, M, ∂S)` be the
space of embeddings `S → M` equal to the given one on `∂S` and isotopic to it rel `∂S`, and
`Ê(S, M)` the space of their images. Prove (Hatcher 1999, Theorem 1):

- (a) `π_i Ê(S, M) = 0` for all `i > 0` at the inclusion, unless `S` is closed and the fibre of a
  surface bundle structure on `M`; in that case the circle of fibres `S¹ → Ê(S, M)` induces
  isomorphisms on `π_i` for all `i > 0`;
- (b) `π_i E(S, M, ∂S) = 0` for all `i > 0` at the inclusion, unless `S` is closed and is a torus
  or the fibre of a surface bundle structure on `M`. In those cases `π_i E(S, M) = 0` for `i > 1`,
  and `π₁ E(S, M)` is as follows (Hatcher 1999, the paragraph before Theorem 2). If `S` is a fibre,
  the boundary map `π₁ Ê(S, M) ≅ ℤ → π₀ Diff(S)` sends the generator to the monodromy: when the
  monodromy has infinite order, `π₁ E(S, M) ≅ π₁ Diff(S)` (trivial in genus at least two, `ℤ²`
  for a torus); when it has finite order, `M` is Seifert fibred with coherently orientable fibres
  and the orbit of `S` under the rotation circle generates `π₁ E(S, M) ≅ ℤ`, except for a torus
  fibre, where `π₁ E(S, M) ≅ ℤ³`. If `S` is a torus and not a fibre, the rotations of `S` give
  `π₁ E(S, M) ≅ ℤ²`.

Route (Hatcher 1999, proof of Theorem 1, Steps 1–7): given `f_t`, `t ∈ Dⁱ`, choose finitely many
parallel slices `S_j` of a collar of `S` and an open cover `U_j` of `Dⁱ` with `f_t(S)` transverse
to `S_j` for `t ∈ U_j`; Step 1 eliminates the circles of `f_t(S) ∩ S_j` that are nullhomotopic in
`M`, ordered by an area function made injective by perturbing to `2i + 1` nearby slices, by
isotopies across the balls they bound (irreducibility), truncated outside smaller sets by bump
functions; the later steps remove the essential circles using that `S` is incompressible and the
pinched-product lemma, and conclude with the contractibility of `Diff(S × I, ∂)` for `∂S ≠ ∅`,
reduced to `Diff(D³, ∂) ≃ ∗` by cutting the handlebody `S × I` along discs.

**Checks.**
- *Spheres are excluded.* For `S = S²` in `S³` the analogue of (a) is §3.1's statement (3), proved
  by Layer 3 and not by this argument: incompressibility fails and the circles cannot all be
  removed by isotopies across balls.
- *Fibres.* In `T² × S¹` the fibre tori `T² × {θ}` form a circle of images, so (a) gives a circle,
  not a point.
- *Pseudo-Anosov monodromy.* In the mapping torus of a pseudo-Anosov diffeomorphism of a closed
  surface `S` of genus two, the monodromy has infinite order and `π₁ Diff(S) = 0`, so the component
  of `E(S, M)` is weakly contractible although the component of `Ê(S, M)` is a circle.

*Needs:* Layer 3 (`Diff(D³, ∂) ≃ ∗`); §§1.1–1.2; GeometricTopology §§8.1 (loop theorem), 8.3
(incompressible surfaces, Haken manifolds, hierarchies); DifferentialGeometry layer 10 (Sard).

### 4.2 Cutting along an incompressible surface

For an incompressible `S ⊆ M`, prove that restriction gives a fibration
`Diff(M, ∂M ∪ S) → Diff(M, ∂M) → E(S, M, ∂S)` over the image (§1.2), and identify the fibre with
`Diff(M′, ∂M′)` for `M′` the manifold obtained by splitting `M` along `S`
(GeometricTopology §1.3's gluing). With the long exact sequence and §4.1(b), deduce that the higher
homotopy groups of `Diff(M, ∂M)` vanish when those of `Diff(M′, ∂M′)` do and `E(S, M, ∂S)` has
trivial higher homotopy groups.

*Needs:* §§1.2, 4.1; GeometricTopology §§1.3, 8.3.

### 4.3 The Hatcher–Ivanov theorem

Prove (Hatcher 1999, Theorem 2; Hatcher 1976; Ivanov, *Diffeomorphism groups of Waldhausen manifolds*,
J. Soviet Math. 12 (1979)):

- `subsingleton_homotopyGroup_relativeDiff_haken`: if `∂M ≠ ∅`, every `π_i Diff(M, ∂M)`, `i ≥ 1`,
  vanishes. Route: a Haken hierarchy of incompressible surfaces with nonempty boundary
  (GeometricTopology §8.3) cuts `M` into balls; induct with §4.2, the base case being Layer 3.
- `subsingleton_homotopyGroup_diff_haken`: if `M` is closed and admits no Seifert fibration with
  coherently orientable fibres (stated as: every continuous homomorphism from the circle to
  `Diff(M)` has a fixed point; this holds when `M` is not Seifert fibred), every `π_i Diff(M)`,
  `i ≥ 1`, vanishes at the identity.
- If `M` is closed and admits a Seifert fibration with coherently orientable fibres, the rotation
  circle `S¹ → Diff(M)` of such a fibration induces isomorphisms on `π_i` for `i ≥ 1`, except for
  `M = T³`, where the translations `T³ → Diff(T³)` do.

Route for the closed cases (Hatcher 1999, proof of Theorem 2, cases (i)–(iii)): cut along a closed
incompressible surface `S`; when `π₁ E(S, M) = 0` the bounded case applies to `M′`; otherwise `S`
is a fibre of a surface bundle (case (i)), a torus (case (ii), where the boundary map sends a loop
of rotations of `S` to a Dehn twist on one side and its inverse on the other, injective unless `M`
is Seifert fibred with `S` a union of fibres), or both (case (iii), with the monodromy in
`SL₂(ℤ)`).

With §1.1 the higher-homotopy statements become: every path component of `Diff(M, ∂M)` is
contractible when `∂M ≠ ∅` or `M` is closed and admits no Seifert fibration with coherently
orientable fibres, and is homotopy equivalent to the rotation circle, or to `T³` for `M = T³`,
otherwise. `nonempty_homotopyEquiv_pathComponent_one_diff_addCircle_haken` states the circle case
for `M` not homeomorphic to `T³`, the fibration given as a continuous homomorphism from the circle
to `Diff(M)` without fixed points, whose orbits are its fibres;
`nonempty_homotopyEquiv_pathComponent_one_diff_threeTorus` states `Diff₀(M) ≃ T³` for `M`
homeomorphic to `T³`.

**Checks.**
- *`T³`.* `Diff(T³) ≃ T³ × GL₃(ℤ)` as spaces: components are translates of `Diff₀(T³) ≃ T³`, and
  `π₀ = GL₃(ℤ)` is GeometricTopologyPartII §8.3's `π₀ Diff(T³) ≅ GL₃(ℤ)`.
- *Two Seifert fibrations.* Let `M = ℝ³/Γ`, with `Γ` generated by the unit translations and
  `t(x, y, z) = (−x, −y, z + 1/2)`, the orientable flat manifold with holonomy `ℤ/2`, Haken since it
  is irreducible (being flat) and contains the incompressible torus `z = 0`. Its fibration by the
  `x`-lines has fibres reversed by `t`, while `z ↦ z + s` commutes with `Γ` and descends to a
  circle action without fixed points; it is not free, since `s = 1/2` fixes the orbits over
  `(x, y) ∈ {0, 1/2}²`, its four exceptional fibres of multiplicity two over the base orbifold
  `S²(2, 2, 2, 2)`. So `M` also has a fibration with coherently orientable fibres and
  `π₁ Diff(M) ≅ ℤ`: the hypothesis is on all Seifert fibrations of `M`, not on one.
- *Hyperbolic Haken manifolds.* For a closed hyperbolic Haken `M`, `Isom(M)` is finite and
  `Diff(M)` has contractible components with `π₀ Diff(M) = Out(π₁M) = Isom(M)` (Mostow and
  GeometricTopologyPartII §8.3), which is the generalized Smale conjecture of Layer 7 in this case,
  proved here without Ricci flow.

*Needs:* §§4.1–4.2; Layer 3; §1.1; GeometricTopology §§8.3, 8.4; GeometricTopologyPartII §8.3
(path components, for the Checks); Tau Ceti `TauCeti.IsPossiblyNonorientableHakenThreeManifold`,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`, `TauCeti.IsSeifertFibered`,
`TauCeti.RelativeDiff`, `TauCeti.Orientable`; Mathlib `AddCircle`, `pathComponent`.

### Examples

`T³`, `Σ_g × S¹`, a hyperbolic knot exterior relative to its boundary torus.

### Dependencies

Layers 1 and 3; GeometricTopology Layer 8; GeometricTopologyPartII §8.3 for path components.

## Layer 5: small Seifert fibred manifolds

Let `M` be a closed orientable Seifert fibred three-manifold with hyperbolic base orbifold, that is
with geometry `ℍ² × ℝ` or `SL₂~` (GeometricTopology §8.6). If `M` is Haken, Layer 4 applies; the
remaining manifolds have base orbifold a sphere with three cone points and finite `H₁(M)`.

### 5.1 Fibre-preserving diffeomorphisms

Prove, for a Haken Seifert fibred `M` (possibly with boundary), that the inclusion of the identity
component of the fibre-preserving diffeomorphisms `Diff_f(M)` into the identity component of
`Diff(M)` is a homotopy equivalence, and that
each path component of the space of Seifert fiberings `𝒮ℱ(M) = Diff(M)/Diff_f(M)` is
contractible (Hong–Kalliongis–McCullough–Rubinstein, *Diffeomorphisms of Elliptic 3-Manifolds*,
Lecture Notes in Math. 2055 (2012), Chapter 3: §3.1 the Palais–Cerf restriction theorem, §§3.3–3.4
its fibre-preserving forms, and §3.9, Theorems 3.9.1 and 3.9.2). Route: the restriction theorems of
GeometricTopology §3.3 in the fibre-preserving category (projection to the base orbifold and
restriction to fibres) and Layer 4.

*Needs:* Layer 4; GeometricTopology §§3.3, 8.4.

### 5.2 Least-area annuli of bounded deviation

Let `M` have base orbifold a hyperbolic triangle orbifold `O(p, q, r)`, and let `X̂ → M` be the
cover of McCullough–Soma §2: `X̂` is circle fibred over `ℍ²` by `σ̂ : X̂ → ℍ²`, equivariantly for
`π₁^orb(O)` acting on `ℍ²` by isometries and on `X̂` by deck transformations. For a geodesic line
`α ⊂ ℍ²` and `C > 0` put `A_α = σ̂⁻¹(α)` and `L_C(α) = σ̂⁻¹(N_C(α))`, with `N_C` the closed
`C`-neighbourhood. For a metric `ν` on `M`, lifted to `X̂`, a **`ν`-least-area annulus associated to
`α`, of deviation `C`,** is a properly embedded open annulus `A ⊆ L_C(α)`, properly homotopic to
`A_α` in `L_C(α)`, every compact non-contractible subannulus of which has least `ν`-area among the
immersed annuli in `X̂` with the same boundary. Prove:

- **Least-area surfaces** (Freedman, Hass and Scott, *Least area incompressible surfaces in
  3-manifolds*, Invent. Math. 71 (1983), in the two forms used in the proof of McCullough–Soma,
  Lemma 2.1): an embedded incompressible torus in a closed orientable irreducible Riemannian
  three-manifold that bounds no twisted I-bundle over a Klein bottle is homotopic to an embedded
  torus of least area among the tori homotopic to it (without that hypothesis a least-area map in
  its homotopy class may double cover a one-sided Klein bottle); and in each solid torus `V_n(α)`
  of the route below, whose boundary has nonnegative mean curvature, the given non-contractible
  simple loops `d_n^±` on the two ends of the boundary are joined by a properly embedded
  least-area annulus.
- **Bounded deviation** (McCullough–Soma, Lemma 2.1, a
  strengthening of Soma, *Scott's rigidity theorem for Seifert fibered spaces; revisited*, Trans.
  Amer. Math. Soc. 358 (2006), Lemma 2.1): for every nonempty compact `K ⊆ Met(M)` there is
  `C_K > 0` such that for every geodesic line `α` and every `ν ∈ K` there is a `ν`-least-area
  annulus associated to `α` of deviation `C_K`, and every `ν`-least-area annulus associated to `α`
  has deviation `C_K`.

Route (McCullough–Soma, proof of Lemma 2.1): by residual finiteness pass to a finite cover in
which the three geodesic segments dividing `O` into two triangles lift to simple closed geodesics;
their preimage tori in the intermediate cover, a circle bundle over a closed orientable hyperbolic
surface, bound no twisted I-bundle over a Klein bottle (each side is a product of a circle with a
compact surface of negative Euler characteristic, whose fundamental group is not virtually
abelian), so they have least-area representatives (first input),
whose lifts are least-area annuli with a deviation uniform over `K` by compactness of `K`
(Arzelà–Ascoli, with the injectivity radius bounded below on `K`). For a general `α`, the annuli
over the lifted geodesics disjoint from `α` cut out an increasing union of solid tori `V_n(α)`
with mean-convex boundary; the second input gives least-area annuli `A_n ⊆ V_n(α)`, and a
subsequence converges locally uniformly to the required annulus, contained in
`⋃_n V_n(α) ⊆ L_{C_K}(α)`. Every least-area annulus associated to `α` lies in the same union,
since its compact subannuli are least-area and so miss the cutting annuli.

**Checks.**
- *Product metric.* For geometry `ℍ² × ℝ` with the geometric metric, `X̂ = ℍ² × S¹` with the
  product metric, and `A_α = α × S¹` is a least-area annulus associated to `α` of every deviation
  `C > 0`: the nearest-point projection of `ℍ²` onto `α`, times the identity of `S¹`, does not
  increase area and fixes `A_α`.
- *Klein bottles.* Let `M` be the quotient of `T² × ℝ/4ℤ` by the free orientation-preserving
  involution `(x, y, s) ↦ (x + 1/2, −y, −s)`, with the metric `f(s)²(dx² + dy²) + ds²`,
  `f(s) = 2 − cos(πs/2)`. The image `T` of `T² × {1}` is an incompressible torus bounding twisted
  I-bundles over the Klein bottles over `s = 0` and `s = 2`. A torus homotopic to `T` lifts with
  degree one onto the `T²` factor, and projecting to that factor does not increase area
  (`f ≥ 1`), so its area is at least `1`, with equality only inside the Klein bottle over `s = 0`;
  the embedded tori over `s ∈ (0, 2)` have areas `f(s)²`, tending to `1` as `s → 0`, and the value
  `1` is attained only by the double cover of that Klein bottle. No embedded torus homotopic to `T`
  has least area, so the first input needs its hypothesis.

*Needs:* §2.1; GeometricTopology §§8.3, 8.4, 8.6; RiemannianGeometry/MinimalSurfaces MS5 and MS7
(compactness of minimal surfaces with bounded area and curvature, and the curvature estimate for
stable surfaces, for the limits).

### 5.3 McCullough and Soma's theorem

Prove (McCullough and Soma, *The Smale conjecture for Seifert fibered spaces with hyperbolic base
orbifold*, J. Differential Geom. 93 (2013), arXiv:1005.5061, Main Theorem, Theorem 9.3 and
Corollary 9.2):

- `Diff₀(M)` is contractible if the centre of `π₁M` is trivial
  (`contractibleSpace_pathComponent_one_diff_of_center_eq_bot`) and homotopy equivalent to the
  rotation circle if it is infinite cyclic
  (`nonempty_homotopyEquiv_pathComponent_one_diff_addCircle`, which records a circle);
- for `M` with base a sphere with three cone points and its standard geometric metric,
  `Isom(M) → Diff(M)` is a homotopy equivalence;
- `𝒮ℱ(M)` is contractible.

Route (McCullough–Soma, §§2–5): for any metric `ν`, the least-area annuli of bounded deviation of
§5.2 locate a canonical open solid torus around the preimage of a cone point (§3), with limiting
properties as `ν` varies; for `f : Sⁿ → Diff(M)`, push the standard metric forward, extend over
`Bⁿ⁺¹` in the contractible `Met(M)` (§2.1), and build nested canonical solid tori over a cell
decomposition (§4, Lemma 4.1, after Gabai's coarse torus isotopy theorem); a maximal-tree argument
reduces to `π₁ Diff₀ = π₁ S¹` and extends `f` (§5). Their §§6–9 deform homotopy equivalences to
diffeomorphisms, compare with isometries and fibre-preserving maps, and treat the space of Seifert
fiberings and the Smale conjecture (§9).

**Checks.**
- *Brieskorn spheres.* The Brieskorn sphere `Σ(2, 3, 7)` has geometry `SL₂~`, base orbifold a
  sphere with cone points of orders `2, 3, 7`, and the regular fibre generates an infinite cyclic
  centre of `π₁`, so `Diff₀(Σ(2, 3, 7))` is homotopy equivalent to the rotation circle.
- *Isometries.* For these `M`, `Isom₀(M)` is the rotation circle and `Isom(M)/Isom₀(M)` is finite.

*Needs:* §§5.1–5.2; Layer 4; §2.1; GeometricTopology §§8.4, 8.6.

### Dependencies

Layers 2 and 4; GeometricTopology Layer 8.

## Layer 6: singular Ricci flows and their families

### 6.1 Singular Ricci flows

Build three-dimensional Ricci flow through singularities on Ricci flow with surgery (Poincare3D
Layers 2–7). As in Kleiner–Lott, whose standing convention this is, the three-manifolds of this
section are orientable; §7.3 reaches nonorientable manifolds through their orientation double
covers.

- **Ricci flow spacetimes** (Bamler–Kleiner 2019, Definitions 3.9, 3.12 and 3.18). A Ricci flow
  spacetime is a four-dimensional spacetime `𝓜` of Poincare3D §3.2 (a time function `t` without
  critical points, a vector field `∂_t` with `dt(∂_t) = 1`, and a smooth inner product `g` on
  `ker dt` with `L_{∂_t} g = −2 Ric(g)`, where `Ric(g)` restricts on each time slice
  `𝓜_t = t⁻¹(t)` to the Ricci tensor of `g_t`) whose time function takes values in `[0, ∞)`, with
  `t⁻¹(0) = ∂𝓜`; a Ricci flow `(g_t)_{t ∈ [0, T)}` on `M` gives the product spacetime
  `M × [0, T)`. With the curvature scale `ρ = min(R₊^{−1/2}, (c₀ |Rm|)^{−1/2})`, `c₀ > 0` a fixed
  universal constant, call `𝓜` `(r₀, T)`-complete when every path in `{t ≤ T}` along which the
  infimum of `ρ` exceeds `r₀`, and which has finite length in one time slice or is an integral
  curve of `∂_t` or `−∂_t`, converges at its open end (Bamler–Kleiner 2022, Definition 5.4), and
  complete when it is `(0, T)`-complete for every `T`. These properties are not Poincare3D's
  completeness of slices and survival of worldlines.
- **Singular Ricci flows** (Bamler–Kleiner 2019, Definitions 3.13–3.15). A Riemannian
  three-manifold satisfies the `ε`-canonical neighbourhood assumption at `x` when, for some
  `κ > 0`, some `κ`-solution `(M̄, ḡ_t)_{t ≤ 0}` (Definition 3.1, Poincare3D §4.1's ancient
  `κ`-solutions), a point `x̄` with `ρ(x̄, 0) = 1` and a scale `λ > 0`, an embedding of the ball
  `B(x̄, ε⁻¹)` of `(M̄, ḡ_0)` sending `x̄` to `x` pulls `λ⁻² g` back to within `ε` of `ḡ_0` in
  `C^{[ε⁻¹]}`; a subset of a spacetime satisfies it at scales `(r₁, r₂)` when every `x` in it with
  `r₁ < ρ(x) < r₂` does, in its time slice (Bamler–Kleiner 2022, Definition 5.7). A singular
  Ricci flow is a complete Ricci flow spacetime with compact initial slice such that, for every
  `ε > 0` and `T < ∞`, there is `r > 0` with the `ε`-canonical neighbourhood assumption at every
  `x` with `t(x) ≤ T` and `ρ(x) < r`.
- **Existence** (Kleiner–Lott, *Singular Ricci flows I*, Acta Math. 219 (2017), Theorem 1.1;
  Bamler–Kleiner 2019, Theorem 3.16): every compact orientable Riemannian three-manifold is
  isometric to the initial slice of a singular Ricci flow. Route: Kleiner–Lott's compactness
  theorem for the spacetimes of Ricci flows with surgery (their Theorem 1.3), applied to the flows
  of Poincare3D Layer 7, as spacetimes of Poincare3D §3.2, as the surgery scale tends to zero.
- **Uniqueness** (Bamler–Kleiner, *Uniqueness and stability of Ricci flow through singularities*,
  Acta Math. 228 (2022), Theorem 1.3 and Corollary 1.4; Bamler–Kleiner 2019, Theorem 3.17): every
  isometry between the initial slices of two singular Ricci flows extends to a diffeomorphism of
  the spacetimes carrying `t`, `∂_t` and `g` to `t`, `∂_t` and `g`.
- **Stability** (Bamler–Kleiner 2022, Theorems 1.5 and 1.7, Corollary 1.6): for `δ > 0` and
  `T < ∞` there is `ε > 0` such that the following holds. Let `𝓜` and `𝓜′` be `(ε, T)`-complete
  Ricci flow spacetimes, each satisfying the `ε`-canonical neighbourhood assumption at scales
  `(ε, 1)`, and `φ : U → U′` a diffeomorphism between open subsets of their initial slices with
  `|Rm| ≥ ε⁻²` on `𝓜₀ ∖ U`, `|φ* g′₀ − g₀| ≤ ε` on `U`, and the `ε`-canonical neighbourhood
  assumption on `U′` at scales `(0, 1)`. Then `φ` extends to a time-preserving diffeomorphism `φ̂`
  between open subsets of `{t ≤ T}` in `𝓜` and in `𝓜′`, moving by the harmonic map heat flow,
  with `|φ̂* g′ − g| ≤ δ` and `|Rm| ≥ δ⁻²` off its domain in `𝓜`. Theorem 1.7 weights these
  bounds by powers of the curvature. The spacetimes of Ricci flows with surgery from one compact
  initial metric converge to its singular Ricci flow as the surgery scale tends to zero
  (Corollary 1.6).
- **`κ`-solutions** (Bamler–Kleiner 2019, Theorem 3.2, which assembles Brendle 2020, Theorem 1.3,
  for noncompact solutions, with Brendle 2019, Theorem 1.2, and Bamler–Kleiner, *On the rotational
  symmetry of 3-dimensional κ-solutions*, Theorem 1.3, for compact ones): every
  three-dimensional `κ`-solution is homothetic to the round shrinking cylinder or its
  `ℤ/2`-quotient, to a quotient of the round shrinking sphere, or to the Bryant soliton (the
  rotationally symmetric steady gradient soliton on `ℝ³`), or lives on `S³` or `RP³` and is
  invariant under an `O(3)`-action whose principal orbits are two-spheres. Their pointed
  compactness (Theorem 3.3) is Poincare3D §4.2's.
- **Scalar curvature, extinction and properness** (Bamler–Kleiner 2019, Theorems 3.28, 3.30 and
  3.31): if `R > 0` (or `R ≥ 0`) on the initial slice of a singular Ricci flow, the same holds on
  all of `𝓜`; if `M` is a connected sum of spherical space forms and copies of `S² × S¹` and
  `K ⊆ Met(M)` is compact, there is `T` such that every singular Ricci flow with initial slice
  isometric to some `(M, h)`, `h ∈ K`, has empty time slices from `T` on; and
  `{x ∈ 𝓜 : ρ(x) ≥ r, t(x) ≤ T}` is compact for all `r, T > 0`.
- **Extinction and long-time behaviour of Ricci flow with surgery.** Let `g₀` be a normalized
  metric (Poincare3D §1.3) on a closed orientable three-manifold `M`, and consider the Ricci flows
  with surgery of Poincare3D Layer 7 from `(M, g₀)` whose surgery parameters are small enough.
  1. *Positive scalar curvature* (Perelman 2003a, §6.1; Kleiner–Lott 2008, Lemmas 79.11, 81.1 and
     81.2): if `R ≥ a > 0` for `g₀`, the flow is extinct by time `3/(2a)`, and `M` is
     diffeomorphic to a connected sum of spherical space forms and copies of `S² × S¹`. Route: on
     each smooth epoch the maximum principle for `∂_t R = ΔR + 2|Ric|² ≥ ΔR + (2/3)R²`
     (Poincare3D §2.3's scalar lower bound, with positive initial value) gives
     `R_min(t) ≥ a/(1 − 2at/3)`; a surgery event does not change `R_min`, since it alters only
     regions of large scalar curvature; and Poincare3D §12.1's reconstruction, applied to the
     finite history ending in the empty slice, gives the connected sum.
  2. *Late components* (Bamler 2018, Theorems 1.1 and 1.4; Perelman 2003b, Theorem 1.1 and §1.5;
     Colding–Minicozzi, Theorem 1.1): the flow has finitely many surgeries, and from some time
     `T` on it is a smooth Ricci flow with `|Rm| < C/t` whose components are irreducible and
     aspherical. Route for asphericity: the finite extinction argument of Perelman and of
     Colding–Minicozzi, applied to the components left after the last surgery that changes the
     topology.
  3. *Hyperbolic and Nil limits* (Bamler 2018, Theorem 1.4(a) and (c), after Perelman 2003a,
     §§7.1–7.4): on a late component diffeomorphic to a closed hyperbolic manifold, `(4t)⁻¹ g_t`
     converges smoothly to a hyperbolic metric as `t → ∞`. On a late component with Nil geometry,
     after passing to a finite cover, either `diam(g_t) = o(√t)` and `g_t` is
     `(1 + o(1))`-bilipschitz to quotients of left-invariant metrics on Nil, or `t^{−1/2} diam(g_t)`
     is unbounded and the cover fibres over the circle with torus fibres of `g_t`-diameter
     `o(√t)`.
- **Structure and convergence** (Bamler–Kleiner 2017, Theorems 2.15 and 2.16; Bamler–Kleiner 2023,
  Theorem 2.6): every component of a time slice of a singular Ricci flow is a compact
  three-manifold with finitely many points removed, all but finitely many being punctured
  three-spheres; filling the punctures and discarding the spheres gives a compact manifold whose
  prime summands only disappear as time increases, and which is irreducible and aspherical after a
  time bounded in terms of upper bounds for the curvature and volume and a lower bound for the
  injectivity radius of the initial slice. If the initial slice is diffeomorphic to a spherical
  space form other than `S³` and `RP³`, then before some time `ω` exactly one component of each
  time slice is a punctured copy of it, unpunctured near `ω`, and its metrics converge modulo
  rescaling to curvature `1` as `t → ω`; if it is diffeomorphic to a closed hyperbolic manifold,
  the time slices converge modulo rescaling to a hyperbolic metric on it as `t → ∞`; if it is not
  Haken and has Nil geometry, then for every `ε > 0` the flow is non-singular and
  `ε`-almost-flat (`sup |Rm| · diam² ≤ ε`) from a time `T(g₀, ε)` on, continuous in the initial
  metric `g₀` in the `C²` topology. If initial metrics
  `h_j → h_∞` smoothly, their singular Ricci flows converge on every region
  `{t ≤ T, |Rm| ≤ C}` through time-preserving diffeomorphisms. Route (Bamler–Kleiner 2017, proof
  of Theorem 2.16; Bamler–Kleiner 2023, proof of Theorem 2.6): the previous bullet passes to the
  singular flow through the convergence of surgery spacetimes (Corollary 1.6 above), with
  Kleiner–Lott's survival of points (their Theorem 1.13) for the prime decompositions, Hamilton's
  convergence theorem (RicciFlow §7.1) for spherical space forms, the next bullet for hyperbolic
  manifolds, and Bamler–Kleiner 2023, Lemma 2.7, which excludes the torus-fibred alternative for
  non-Haken Nil manifolds.
- **Near hyperbolic and almost flat metrics** (Bamler–Kleiner 2017, §6, properties (i)–(iii)
  before Lemma 6.1, after Ye and Bamler; Bamler–Kleiner 2023, Theorem 2.8 and Lemma 2.9,
  Guzhvina's theorem): every hyperbolic metric on a closed three-manifold has a neighbourhood in
  `Met(M)` on whose metrics the Ricci flow exists for all time and converges modulo rescaling, in
  `C^∞`, to a hyperbolic metric depending continuously on the initial metric; and for every `n`
  and `ε > 0` there is `δ > 0` such that the Ricci flow of a closed `δ`-almost-flat `n`-manifold
  exists for all time and stays `ε`-almost-flat.

*Needs:* Poincare3D §1.3 (normalized metrics), Layers 2–7 (§2.3's scalar lower bound, §3.2's
spacetimes, Ricci flow with surgery, ancient `κ`-solutions and their compactness, canonical
neighbourhoods) and §12.1 (reconstruction from a finite surgery history); RicciFlow Layer 3
(maximal Ricci flows on closed manifolds and Shi's estimates) and §7.1 (Hamilton's convergence
theorem); GeometricTopology §§8.2, 8.3, 8.6 (prime decomposition, Haken manifolds, the eight
geometries); §2.1.

### 6.2 Continuous families

A continuous family of Ricci flow spacetimes over a space `X` (Bamler–Kleiner 2019, Definitions
4.4, 4.16 and 4.19) is a map `π : 𝓨 → X` covered by family charts `U ≅ V × π(U)`, `V` a smooth
four-manifold with boundary, whose transition maps are smooth along the fibres and continuous in
the parameter in the `C^∞_loc` topology, together with time functions, time vector fields and
metrics on the fibres that vary continuously in these charts and make each fibre a Ricci flow
spacetime. Prove (Bamler–Kleiner 2019, §4): for every continuous family of closed orientable
Riemannian three-manifolds over `X`, for instance a fibre bundle `E → K` over a finite simplicial
complex with fibre a closed three-manifold and structure group `Diff(M)` and a continuous family
of fibrewise metrics, the singular Ricci flows of the fibres form a continuous family of Ricci flow
spacetimes (Theorem 4.1), unique up to isometry of families (Theorem 4.2), with properness of
`{ρ ≥ r, t ≤ T}` over `X` (Theorem 4.3), continuity of time slices (Lemma 4.20), the compact fibre
bundle form (Corollary 4.24) and families of time-preserving charts (Definition 4.30, Lemmas
4.33–4.35).

**Checks.**
- *Round metrics.* For a family of round metrics `λ(s)² g_{S³}`, the flows are
  `(λ(s)² − 4t) g_{S³}` and the family is continuous in `s`, with extinction time `λ(s)²/4`.

*Needs:* §6.1; §§1.1, 2.1.

### Dependencies

Poincare3D §1.3, Layers 2–7 and §12.1; RicciFlow Layer 3 and §7.1; GeometricTopology §§8.2, 8.3,
8.6; Layers 1–2.

## Layer 7: Bamler and Kleiner's theorems

### 7.1 Rounding and partial homotopies

Prove the topological and geometric constructions of Bamler–Kleiner 2019, §§5–8, for `M` a
connected sum of spherical space forms and copies of `S² × S¹`:

- the rounding process (§5, Theorem 5.12). An `ℛ`-structure on a singular Ricci flow
  (Definition 5.10) is a modified spatial metric `g′` and time vector field `∂′_t`, with open sets
  `U_{S²}` and `U_{S³}` and a spherical structure on `U_{S²}` (a fibration of a dense open part by
  round two-spheres with compatible local isometric `O(3)`-actions, Definition 5.1), such that
  `g′` is compatible with the spherical structure and `∂′_t` preserves it, and `U_{S³}` is a
  forward-invariant union of compact components of time slices of constant curvature on which
  `∂′_t` flows by homotheties. A continuous family of singular Ricci flows admits a transversely
  continuous family of `ℛ`-structures supported where `ρ` is small, equal to `(g, ∂_t)` where `ρ`
  is large and close to it in a scale-invariant sense, built with Bryant soliton models;
- extension results for round and symmetric structures (§6, Propositions 6.15 and 6.18, Lemma
  6.16), with the conformal exponential map (Lemma 6.20, Definition 6.21);
- **partial homotopies** (§7, Definition 7.4). Over a simplicial complex `K` and at a time `T`, a
  partial homotopy assigns to each simplex `σ` a compact three-manifold `Z_σ` with sphere
  boundary components, embeddings `ψ^σ_s : Z_σ → 𝓜^s_T` for `s ∈ σ` whose images shrink as `σ`
  grows, and metrics `g^σ_{s,t}`, `t ∈ [0, 1]`, starting from the pullback of `g′` and ending
  conformally flat and PSC-conformal, which agree on the smaller domains and have the symmetric
  forms of the `ℛ`-structure on the differences between domains. Prove their comparison with
  honest homotopies (Proposition 7.5) and their extension (Proposition 7.9);
- the deformation theorem (§8, Theorem 8.1). Let `(K, L)` be a pair of finite simplicial
  complexes, `(M^s, g^s)_{s ∈ K}` a continuous family of Riemannian manifolds, each a connected
  sum of spherical space forms and copies of `S² × S¹`, with `g^s` homothetic to a quotient of the
  round sphere or round cylinder for `s ∈ L`, and `K_PSC ⊆ K` a closed set over which `g^s` has
  positive scalar curvature. Then there is a continuous family `(h^s_t)_{s ∈ K, t ∈ [0, 1]}` with
  (a) `h^s_0 = g^s`; (b) `h^s_1` conformally flat and PSC-conformal; (c) `h^s_t` homothetic to a
  quotient of the round sphere or round cylinder for `s ∈ L`; (d) `h^s_t` PSC-conformal for
  `s ∈ K_PSC`. Here a closed Riemannian manifold is PSC-conformal when it is conformal to a metric
  of positive scalar curvature (Definition 6.3, which also treats round boundary spheres). Route:
  an inductive construction of partial homotopies backwards in time (Lemma 8.5). §7.2's
  Theorem 9.1 strengthens (b)–(d).

*Needs:* Layer 6; §§2.1, 1.1; PositiveScalarCurvature §1.2.

### 7.2 Spaces of PSC and of round metrics

Prove (Bamler–Kleiner 2019, Theorem 9.1): for `M` as in §7.1, a pair `(K, L)` of finite simplicial
complexes, a bundle `E → K` with fibre `M` and structure group `Diff(M)`, and a continuous family of
fibrewise metrics `g^s` that are quotients of the round sphere or cylinder for `s ∈ L`, there is a
continuous family `h^s_t`, `t ∈ [0, 1]`, with `h^s_0 = g^s`, `h^s_1` conformally flat with positive
scalar curvature, `h^s_t = g^s` for `s ∈ L`, and `h^s_t` of positive scalar curvature whenever `g^s`
is. Deduce, for every closed connected orientable three-manifold `M`:

- `Met_PSC(M)` is empty or contractible
  (`isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics`; Bamler–Kleiner 2019, Theorem
  1.1); it is nonempty exactly when `M` is a connected sum of spherical space forms and copies of
  `S² × S¹` (§6.1, positive scalar curvature, for one direction; round metrics and Gromov–Lawson's
  connected sum, PositiveScalarCurvature Layer 3, for the other);
- `Met_CC(M)` is empty or contractible (Theorem 1.2).

Route: a map `Sᵏ → Met_PSC(M)` extends to `Dᵏ⁺¹ → Met(M)` (contractible, §2.1); Theorem 9.1 with
`(K, L) = (Dᵏ⁺¹, ∅)` deforms it rel nothing into conformally flat PSC metrics, and the PSC clause
keeps the boundary in `Met_PSC`; weak contractibility and CW type (§2.1) give contractibility. For
`Met_CC`, take `L = Sᵏ`, so that the deformation fixes the boundary sphere and ends in conformally
flat metrics, and then normalize conformally (Bamler–Kleiner 2019, Lemma 9.2 and the proof of
Theorem 1.2): on a quotient of the round sphere or of the round cylinder, every conformally flat
metric `g` has a conformal factor `e^{2φ}` with `e^{2φ} g` locally isometric to the round model,
unique on a quotient of the cylinder, and on a quotient of the sphere the unique one minimizing
`∫ e^{−φ} dμ_g`; this `φ` depends continuously on `g` in the `C^∞` topology and is `0` on
`Met_CC(M)`, so multiplying by `e^{2φ}` gives a null-homotopy in `Met_CC(M)`.

**Checks.**
- *`T³`.* `π₁(T³) = ℤ³` is not a free product of finite and infinite cyclic groups, so `T³` is not
  a connected sum of spherical space forms and copies of `S² × S¹`, and `Met_PSC(T³)` is empty by
  the characterization above: the theorem needs "empty or", and is not the statement that
  `Met_PSC(M)` is contractible.

*Needs:* §§6.1, 7.1; §§1.1, 2.1; PositiveScalarCurvature Layers 1–3.

### 7.3 Hyperbolic manifolds

Prove (`isEmpty_or_contractibleSpace_hyperbolicMetrics`; Bamler–Kleiner 2017, Theorem 1.2 with
`k = −1`): for a closed connected three-manifold `M`, orientable or not, `Met_{−1}(M)` is empty or
contractible. Route (Bamler–Kleiner 2017, §§3–4 and 6), first for orientable `M`: the
singular Ricci flow of a metric `g` has, for large time, a unique component diffeomorphic to `M`
minus finitely many points whose rescalings converge to the hyperbolic metric; pulling back gives
a canonical partially defined hyperbolic metric `(W_g, ǧ)`, `W_g ⊆ M` open with `M ∖ W_g` finite
up to isometry, depending continuously on `g` in the topology of partially defined metrics
(Definition 2.3, Lemmas 3.1–3.2, 6.1); extend such families over the missing balls (Proposition
4.1), by induction over skeleta with Lemma 4.3, whose input is that embeddings of a ball into the
model space extending a given germ along the boundary form a contractible space, Layer 3 through
Lemma 2.1. For nonorientable `M` (Bamler–Kleiner 2017, §6), pass to the orientation double cover
`M̂`: by uniqueness of singular Ricci flows the deck involution of `M̂` extends to an isometric
involution of the flow of the lifted metric, so the canonical partially defined hyperbolic metric
on `M̂` is invariant and descends to `M`, continuously in the metric; the involution acts freely on
the completion, since a fixed point would give a two-sided `RP²` in `M`, which a closed hyperbolic
manifold does not contain, and irreducibility identifies the completed quotient with `M`.

**Checks.**
- *Gabai.* The conclusion, through §2.4, is Gabai's theorem `Isom(M) ≃ Diff(M)` (Gabai, *The Smale
  conjecture for hyperbolic 3-manifolds: Isom(M³) ≃ Diff(M³)*, J. Differential Geom. 58 (2001)),
  proved here by Bamler and Kleiner's route; for Haken `M` it agrees with Layer 4 (§4.3, Checks).

*Needs:* Layer 6; §§2.3–2.4; Layer 3; GeometricTopology §7.2.

### 7.4 The generalized Smale conjecture

Prove `generalizedSmaleConjecture`: for a closed connected three-manifold `M` and `g ∈ Met_κ(M)`,
`κ ≠ 0`, the inclusion `Isom(M, g) → Diff(M)` is a homotopy equivalence. Route: scale to `κ = ±1`;
for `κ = 1`, `Met_1(M)` is the space of metrics locally isometric to the round `S³`, an open and
closed part of `Met_CC(M)`, contractible by §7.2 (Bamler–Kleiner 2019, Theorem 1.3); for `κ = −1`,
§7.3; then §2.4.

**Checks.**
- *`S³`.* For `M = S³` this recovers `TauCeti.SmaleConjecture` (§3.4) by an argument independent of
  Layer 3; both routes are kept, Layer 3 because Layers 4, 5 and 7.3 consume it.
- *Lens spaces.* For `L(m, q)`, `m ≥ 3`, `Isom(L(m, q))` has identity component a torus `T²`,
  `S¹ × SO(3)` (`m` even, `q = 1`), or a space homeomorphic to `S¹ × S³` (`m` odd, `q = 1`), as
  listed in Hong–Kalliongis–McCullough–Rubinstein, §1.1, Table 2, and
  `Diff(L(p, q))` has the same homotopy type (their Theorem 1.2.3, the topological proof of these
  cases).
- *`π₀` part.* The bijection `π₀ Isom(M) → π₀ Diff(M)` for elliptic `M` (Hong–Kalliongis–McCullough–
  Rubinstein, Theorem 1.2.1) is the path-component case.

*Needs:* §§7.2–7.3, 2.4.

### Examples

`S³`, `RP³`, the Poincaré homology sphere (icosahedral, a case first settled by Bamler and
Kleiner), the Weeks manifold.

### Dependencies

Layers 1–3 and 6; PositiveScalarCurvature; GeometricTopology §7.2.

## Layer 8: the remaining prime manifolds and the classification

### 8.1 Connected sums of two irreducible manifolds and `S² × S¹`

Prove (Hatcher, *On the diffeomorphism group of S¹ × S²*, Proc. Amer. Math. Soc. 83 (1981), in the
revised version of December 2003): let `M` contain a sphere `S` not bounding a ball, with a bicollar
`S² × [−1, 1]`, such that any two embedded spheres not bounding balls are isotopic; let `E` be the
space of such embeddings `S² → M` and `E₀` the subspace of those disjoint from some slice
`{x} × S²`. Then `E₀ → E` is a homotopy equivalence (Hatcher 2003, Theorem). Route: Hatcher 2003's
proof, choosing finitely many slices `N_i` and balls `B_i` with conditions (1)–(4) and an ordering
function on intersection circles with condition (5), and surgering, with Layer 3 for the resulting
families of balls. Deduce:

- `Diff(S² × S¹)` is homotopy equivalent to its subgroup taking each `{x} × S²` to some `{y} × S²`
  by an element of `O(3)` with `x ↦ y` in `O(2)`, which is homeomorphic to `O(2) × O(3) × ΩSO(3)`
  (smooth loops, homotopy equivalent to continuous loops), whence
  `nonempty_homotopyEquiv_diff_sphere_prod_circle`; the same for the nonorientable `S²`-bundle over
  `S¹`;
- for `M = P₁ # P₂` with each `P_i` irreducible and not diffeomorphic to `S³`, `Diff(M)` is
  homotopy equivalent to the stabilizer of a splitting sphere;
- `Diff(RP³ # RP³) ≃ O(1) × O(3)` (`nonempty_homotopyEquiv_diff_of_isConnectedSumOf_lensSpace_two`,
  for any `M` that `TauCeti.IsConnectedSumOf` exhibits as a connected sum of two copies of the lens
  space `TauCeti.LensSpace 2 ℓ`, which is `RP³`), from the previous item and Layer 7 for `RP³`
  (Bamler–Kleiner 2019, Theorem 1.5 and the remark after it).

**Checks.**
- *Not a Lie group.* `H₂ᵢ(ΩSO(3); ℤ) ≠ 0` for all `i`, so `Diff(S² × S¹)` is not homotopy equivalent
  to a Lie group (Hatcher 2003, introduction).
- *`π₀`.* `π₀ Diff(S² × S¹) ≅ π₀ O(2) × π₀ O(3) × π₀ ΩSO(3) ≅ (ℤ/2)³`, the last factor generated by
  the Gluck twist (CerfTheory §6.2, Checks).

*Needs:* Layers 3, 7; §§1.1–1.2; GeometricTopology §§1.4, 8.2; Tau Ceti `TauCeti.IsConnectedSumOf`,
`TauCeti.LensSpace`.

### 8.2 Nil manifolds

A Nil metric on a three-manifold is a metric locally isometric to the Heisenberg group `Nil` of
upper unitriangular real `3 × 3` matrices with a left-invariant metric; any two left-invariant
metrics on `Nil` differ by an automorphism and a constant factor (Bamler–Kleiner 2023, §2.1).

Prove (Bamler–Kleiner, *Diffeomorphism groups of prime 3-manifolds*, J. reine angew. Math. (2024),
arXiv:2108.03302, Theorem 1.1, with the hypothesis of its abstract and of its Lemmas 2.4, 2.5, 2.7
and 3.1 that `M` is not Haken): for a closed connected three-manifold `M` that is not Haken, with
`TauCeti.HasGeometricStructure M .nil` and a Nil metric `g₀`, `Isom(M, g₀) → Diff(M)` is a homotopy
equivalence. Route (Bamler–Kleiner 2023, §§2–3): the unit-volume Nil metrics on `M` are unique up
to isometry and scaling (Lemma 2.4), the metric form of §2.4 holds (Lemma 2.5), large-diameter
behaviour is excluded (Lemma 2.7), curvature and time estimates for Ricci flow from almost-flat
initial data (Lemma 2.9), a continuous projection of almost-flat metrics onto Nil metrics fixing
Ricci flows of Nil metrics (Lemma 2.13), and
extension over balls (Lemmas 3.1–3.2), following §7.3.

**Checks.**
- *A Haken Nil manifold.* The Heisenberg manifold `H(ℝ)/H(ℤ)`, `H` the upper unitriangular
  `3 × 3` matrices, has Nil geometry and is a torus bundle over the circle with monodromy
  `[[1, 1], [0, 1]]`, so it is Haken; its `π₀ Diff` is `Out(H(ℤ))` (GeometricTopologyPartII §8.3),
  which maps onto `GL₂(ℤ)` and is infinite, while `Isom(M, g₀)`, a compact Lie group, has finitely
  many components. The hypothesis "not Haken" is needed; such manifolds fall under Layer 4 (§8.3).

*Needs:* Layer 6; Layers 2, 3; §7.3; GeometricTopology §8.6; GeometricTopologyPartII §8.3 (for the
Checks).

### 8.3 Assembly

Prove, for a closed connected orientable prime three-manifold `M`:

- if `M` is spherical (`HasGeometricStructure M .spherical`) or hyperbolic, `Isom(M, g) → Diff(M)` is
  a homotopy equivalence for the geometric metric (§7.4);
- if `M` is `S² × S¹`, §8.1;
- if `M` has geometry Nil and is not Haken, §8.2; if `M` has geometry `ℍ² × ℝ` or `SL₂~` and is not
  Haken, Layer 5;
- if `M` is Haken (which covers the remaining Euclidean, Nil, `ℍ² × ℝ`, `SL₂~` and all Sol
  manifolds), Layer 4, with path components from GeometricTopologyPartII §8.3.

The final target: assume the pinned `TauCeti.GeometrizationConjecture` (GeometricTopology §8.6).
For every closed connected orientable prime three-manifold `M`, one of the following holds:

1. `M` carries a metric `g` of constant curvature `1` or `−1`, and `Isom(M, g) → Diff(M)` is a
   homotopy equivalence;
2. `M` is diffeomorphic to `S² × S¹`, and `Diff(M) ≃ O(2) × O(3) × ΩSO(3)`;
3. `M` is not Haken, has geometry Nil, and `Isom(M, g) → Diff(M)` is a homotopy equivalence for a
   Nil metric `g`;
4. `M` is not Haken, has geometry `ℍ² × ℝ` or `SL₂~`, and `Diff₀(M)` is contractible or homotopy
   equivalent to the rotation circle, as the centre of `π₁M` is trivial or infinite cyclic (§5.3);
5. `M` is Haken, and every path component of `Diff(M)` is contractible, or homotopy equivalent to
   the rotation circle of a Seifert fibration with coherently orientable fibres, or to `T³` for
   `M = T³` (§4.3).

**Checks.**
- *Euclidean manifolds.* All closed orientable flat three-manifolds are Haken (each contains an
  incompressible torus), so they fall under Layer 4 and not under §7.4, consistently with the
  failure of uniqueness at `κ = 0` (§2.2).

*Needs:* Layers 4, 5, 7; §§8.1–8.2; GeometricTopology §8.6; GeometricTopologyPartII §8.3.

### Dependencies

Layers 3–7; GeometricTopology Layer 8; GeometricTopologyPartII §8.3.

## Scope and ownership

This roadmap owns:

- the CW type of diffeomorphism groups of closed manifolds, of `Diff(Dⁿ, ∂)` and of the relative
  groups, with the Fréchet form of Dugundji's theorem and Hanner's theorem (§1.1);
- the relative restriction fibrations, the parametrized uniqueness of collars and linearization of
  germs, and the splitting `Diff(Sⁿ) ≃ O(n + 1) × Diff(Dⁿ, ∂)` with its consequences in every
  dimension (§§1.2–1.3);
- the action of `Diff(M)` on metrics, the topology of isometry groups, de Rham's theorem on
  spherical space forms, local sections of the orbit map and the equivalence of the metric and
  group forms of the generalized Smale conjecture in every dimension at least two (Layer 2);
- the proof of the Smale conjecture and its equivalent forms, with the parametrized disjunction
  theorem for half-discs in `D³` (Layer 3);
- the spaces of incompressible surfaces and the Hatcher–Ivanov theorem (Layer 4);
- fibre-preserving diffeomorphisms of Haken Seifert fibred manifolds, the space of Seifert
  fiberings, the least-area tori and annuli of Freedman–Hass–Scott in the forms McCullough and Soma
  use, least-area annuli of bounded deviation, and McCullough and Soma's theorem (Layer 5);
- three-dimensional singular Ricci flows: the completeness and canonical neighbourhood conditions
  on Poincare3D's spacetimes, Kleiner and Lott's existence theorem, Bamler and Kleiner's
  uniqueness and stability, the classification of `κ`-solutions, the extinction of Ricci flow with
  surgery under positive scalar curvature and its long-time behaviour as the structure theorems use
  it (finitely many surgeries, aspherical late components, the hyperbolic and Nil limits), the
  structure and convergence theorems, the Ricci flow near hyperbolic and almost flat metrics, and
  continuous families of singular Ricci flows (Layer 6);
- Bamler and Kleiner's rounding, partial homotopies, deformation theorem, contractibility of
  `Met_PSC`, `Met_CC` and `Met_{−1}` and the generalized Smale conjecture (Layer 7);
- Hatcher's sphere-disjunction theorem, `Diff(S² × S¹)`, `Diff(RP³ # RP³)`, the Nil case and the
  assembly for prime manifolds (Layer 8).

It does not own:

- the diffeomorphism group, its topology, isotopy extension, the Palais–Cerf restriction theorem,
  Smale's theorems for `S²` and `D²`, and the statements `TauCeti.SmaleConjecture`,
  `TauCeti.CerfTheorem` and `TauCeti.WatanabeTheorem` (GeometricTopology §§3.1–3.4); Alexander's
  theorem, prime decomposition, Haken hierarchies, Seifert fibrations, Mostow rigidity and the
  statement of geometrization (GeometricTopology Layers 7–8);
- Cerf's theorem `π₀ Diff⁺(S³) = 0` by Cerf's route, `Γ₄ = 0`, and the uniqueness of three- and
  four-handles in dimension four (the CerfTheory roadmap); Kirby calculus (FourManifolds §1.4);
- path components of diffeomorphism groups of Haken manifolds (Waldhausen), developing maps and
  the Ehresmann–Thurston principle, and the lens space classification (GeometricTopologyPartII);
- metric ANRs and CW type of mapping spaces (AlgebraicTopology §8.11a); the topology on metrics,
  `PositiveScalarMetrics`, Myers–Steenrod and Gromov–Lawson surgery (PositiveScalarCurvature);
- Ricci flow on closed manifolds and Hamilton's convergence theorem (RicciFlow); the spacetime
  carrier, Ricci flow with surgery, the pointed compactness of `κ`-solutions and the
  reconstruction of the initial manifold from a finite surgery history (Poincare3D);
- Watanabe's theorem (GeometricTopology §3.4 states it; its proof is outside this roadmap) and
  the homotopy type of `Diff(Dⁿ, ∂)` for `n ≥ 4`; Morlet's theorem `Diff(Dⁿ, ∂) ≃ Ωⁿ⁺¹(PL_n/O_n)`
  and smoothing theory; pseudo-isotopy and the stable range; diffeomorphism groups of non-prime
  three-manifolds with more than two summands; the deduction of geometrization from the long-time
  behaviour of Ricci flow with surgery, of which §6.1 owns only what Layers 6–8 use; Gabai's and
  Hong–Kalliongis–McCullough–Rubinstein's topological arguments, whose conclusions Layer 7
  reaches by Ricci flow.

Consumers of this roadmap:

- **GeometricTopology §3.4** states `TauCeti.SmaleConjecture` and assigns its proof to "Part II";
  Layer 3 here is that proof.
- **GeometricTopologyPartII** computes `π₀ Diff(M)` for Haken `M` (Waldhausen's isotopy theorem,
  its §8.3); with Layer 4 it gives the full homotopy type.
- **The CerfTheory roadmap** proves `π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` independently; Layer 3 gives
  the higher homotopy groups, and the four-handle uniqueness of its Layer 6 underlies the
  completeness of Kirby calculus in FourManifolds §1.4.
- **Smooth bundles.** `BDiff(S³) ≃ BO(4)` (Layer 3), so smooth `S³`-bundles are linear up to
  homotopy, and `BDiff(M) ≃ BIsom(M, g)` for the manifolds of Layer 7.

## Exact supplier contracts

### From Mathlib

`ContinuousMap.HomotopyEquiv`, `ContinuousMap.Homotopic`, `ContractibleSpace`, `HomotopyGroup`
(`π_ k X x`), `ZerothHomotopy`, `Joined`, `PathConnectedSpace`, `Path`, `Matrix.orthogonalGroup`,
`Matrix.specialOrthogonalGroup`, `Metric.sphere`, `Metric.closedBall`, `EuclideanSpace`,
`modelWithCornersEuclideanHalfSpace` (`𝓡∂ n`), `Diffeomorph`, `ContMDiffMap`,
`Bundle.ContMDiffRiemannianMetric`, `Bundle.RiemannianBundle`, `IsContMDiffRiemannianBundle`,
`exists_embedding_euclidean_of_compact`,
`LocallyConvexSpace`, `ContDiffAt.implicitFunction`, `FDRep.character`, `AddCircle`,
`pathComponent`.

### From Tau Ceti

`TauCeti.Diff`, `Diffeomorph.weakWhitneyTopology` (scope `TauCeti.DiffeomorphWeakWhitney`),
`TauCeti.RelativeDiff`, `TauCeti.DiscDiff`, `TauCeti.continuousOrthogonalToDiffSphere`,
`TauCeti.SmaleConjecture`, `TauCeti.SmaleConjecture.cerfTheorem`, `TauCeti.CerfTheorem`,
`TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two`, `TauCeti.WatanabeTheorem`,
`TauCeti.WatanabeTheorem.not_contractibleSpace_discDiff_four`, `TauCeti.Isom`,
`TauCeti.RiemannianIsometry.toDiff`, `TauCeti.RiemannianIsometry.isEmbedding_toDiffeomorph`,
`TauCeti.RiemannianIsometry.isTopologicalGroup`, `LinearIsometryEquiv.unitSphereIsomContinuousMulEquiv`,
`Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor`,
`Bundle.ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle`, `TauCeti.HyperbolicMetric`,
`TauCeti.MostowRigidity`, `TauCeti.CWType`, `ContinuousMap.IsWeakHomotopyEquivalence`,
`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`, `ContMDiffMap.manifoldWeakWhitneyTopology`,
`TauCeti.degreeAtRegularValue`, `TauCeti.Orientable`,
`TauCeti.IsPossiblyNonorientableHakenThreeManifold`,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`, `TauCeti.IsSeifertFibered`,
`TauCeti.ModelGeometry`, `TauCeti.HasGeometricStructure`, `TauCeti.GeometrizationConjecture`,
`TauCeti.IsConnectedSumOf`, `TauCeti.LensSpace` (the quotient of the unit sphere of `ℂᵏ⁺¹` by
the lens group, a smooth manifold modelled on `EuclideanSpace ℝ (Fin (2k + 1))`).

### From TauCetiRoadmap.GeometricTopology

§1.1 (collars and their uniqueness), §1.3 (gluing), §1.4 (connected sum), §1.5 (tubular
neighbourhoods), §3.1 (the topology of `Diff`, `Diff⁺`, the degree, agreement with the Whitney
topology), §3.2 (smooth families, the reference inclusion), §3.3 (isotopy extension, the
restriction fibration, `Emb(N, M)`), §3.4 (Smale's theorems for `S²` and `D²`, the statements of
Cerf, Smale and Watanabe), §7.2 (Mostow rigidity, strong form), §8.1 (loop theorem, sphere
theorem, Alexander's theorem), §8.2 (prime decomposition), §8.3 (incompressible surfaces, Haken
manifolds and hierarchies), §8.4 (Seifert fibred spaces), §8.6 (the eight geometries and the
statement of geometrization).

### From the GeometricTopologyPartII roadmap

§1.1 (development theorem: developing maps, holonomy, completeness), §1.3 (Ehresmann–Thurston
principle), Layer 10 (classification of lens spaces in every odd dimension, with Franz
independence, its step 5), §8.3 (Waldhausen's isotopy theorem, `π₀ Diff(T³) ≅ GL₃(ℤ)`).

### From the CerfTheory roadmap

§5.2 (`pathConnectedSpace_discDiff_three` and boundary straightening), §5.3 (`TauCeti.CerfTheorem`),
Layer 6 (uniqueness of four-handles and the Laudenbach–Poénaru theorem), all for comparison only.

### From TauCetiRoadmap.AlgebraicTopology

§8.11a: metric ANRs and ANEs, the Kuratowski–Wojdysławski embedding, Dugundji's extension theorem
for normed spaces, ANR ⇔ ANE, domination by simplicial complexes and CW type.

### From TauCetiRoadmap.PositiveScalarCurvature

§1.1 (`Sym²T*M`, `SmoothMetric`, the `C^∞` topology on metrics, convexity and openness of the metric
cone), §1.2 (`metricScalarCurvature`, `PositiveScalarMetrics`, openness), §2.1 (the isometry group
of a closed Riemannian manifold, Myers–Steenrod `compact_isometryEquiv_lieGroup`, comparison of
metric and smooth isometries), Layer 3 (Gromov–Lawson surgery and connected sums).

### From TauCetiRoadmap.Poincare3D

§1.3 (normalized metrics) and Layers 2–7 (§2.3's scalar lower bound, complete pointed limits,
§3.2's spacetime carrier, which §6.1's Ricci flow spacetimes specialize, noncollapse, ancient
`κ`-solutions and §4.2's pointed compactness of them, canonical neighbourhoods, Ricci flow with
surgery), on which §6.1 builds singular Ricci flows; §12.1 (reconstruction of the initial manifold
from a finite surgery history ending in the empty slice, as a connected sum of spherical space
forms and `S²`-bundles over the circle), which §6.1 applies to the flows of positive scalar
curvature. Poincare3D's finite extinction (its §11.2) is for simply connected data only; §6.1
states the extinction and long-time results it uses.

### From TauCetiRoadmap.RicciFlow

Layer 3 (maximal Ricci flows on closed manifolds, Shi's derivative estimates, continuation) and
§7.1 (Böhm–Wilking and Hamilton: the flow of a metric with 2-positive curvature operator, in
dimension three one of positive Ricci curvature, converges modulo rescaling to constant positive
curvature), as inputs of §6.1.

### From TauCetiRoadmap.RiemannianGeometry, DifferentialGeometry, DeRhamCohomologyAndDuality

RiemannianGeometry §2.2 (normal coordinates and the exponential map, smooth in the base point)
and R4 item 7 (Killing–Hopf); DifferentialGeometry layers 3 and 10 (flows; Sard's theorem, 10.2);
DeRhamCohomologyAndDuality Layers 1–5 (finite-parameter relative transversality).

## References

- A. Hatcher, *A proof of the Smale conjecture, Diff(S³) ≃ O(4)*, Ann. of Math. 117 (1983),
  553–607; scanned copy on the author's web page (cited as Hatcher 1983: the Theorem, §§1–13, and
  the Appendix, forms (1)–(7)).
- A. Hatcher, *Spaces of incompressible surfaces*, [arXiv:math/9906074](https://arxiv.org/abs/math/9906074)
  (1999), which restates and reproves the embedding results of Hatcher 1976 (cited as Hatcher 1999:
  Theorems 1 and 2, the paragraph before Theorem 2, Steps 1–7 of the proof of Theorem 1 and cases
  (i)–(iii) of the proof of Theorem 2).
- A. Hatcher, *Homeomorphisms of sufficiently large P²-irreducible 3-manifolds*, Topology 15
  (1976), 343–347 (cited as Hatcher 1976).
- F. Laudenbach and O. Zambrano, *Disjonction à paramètres dans une variété de dimension 3,
  P²-irréductible*, C. R. Acad. Sci. Paris 288 A (1979), 331–334 (cited as Laudenbach–Zambrano
  1979).
- A. Hatcher, *On the diffeomorphism group of S¹ × S²*, Proc. Amer. Math. Soc. 83 (1981), 427–430,
  revised version of December 2003 on the author's web page (cited as Hatcher 2003: the Theorem
  and conditions (1)–(5) of its proof).
- A. Hatcher, *A 50-year view of diffeomorphism groups*, lecture notes (2012), author's web page
  (for the low-dimensional summary).
- N. V. Ivanov, *Diffeomorphism groups of Waldhausen manifolds*, J. Soviet Math. 12 (1979),
  115–118; *Homotopy of spaces of diffeomorphisms of some three-dimensional manifolds*, J. Soviet
  Math. 26 (1984), 1646–1664.
- D. Gabai, *The Smale conjecture for hyperbolic 3-manifolds: Isom(M³) ≃ Diff(M³)*, J. Differential
  Geom. 58 (2001), 113–149.
- S. Hong, J. Kalliongis, D. McCullough and J. H. Rubinstein, *Diffeomorphisms of Elliptic
  3-Manifolds*, Lecture Notes in Math. 2055, Springer (2012);
  [arXiv:1110.4996](https://arxiv.org/abs/1110.4996) (Theorems 1.2.1–1.2.3, §1.1 Table 2,
  Chapter 3, Theorems 3.9.1–3.9.2, with the arXiv numbering).
- D. McCullough and T. Soma, *The Smale conjecture for Seifert fibered spaces with hyperbolic base
  orbifold*, J. Differential Geom. 93 (2013), 327–353;
  [arXiv:1005.5061](https://arxiv.org/abs/1005.5061) (Main Theorem, Corollary 9.2, Theorem 9.3,
  Lemmas 2.1 and 4.1, §§2–9).
- M. Freedman, J. Hass and P. Scott, *Least area incompressible surfaces in 3-manifolds*, Invent.
  Math. 71 (1983), 609–642.
- T. Soma, *Scott's rigidity theorem for Seifert fibered spaces; revisited*, Trans. Amer. Math. Soc.
  358 (2006), 4057–4070 (Lemma 2.1).
- R. H. Bamler and B. Kleiner, *Ricci flow and diffeomorphism groups of 3-manifolds*, J. Amer. Math.
  Soc. 36 (2023), 563–589; [arXiv:1712.06197](https://arxiv.org/abs/1712.06197) (cited as
  Bamler–Kleiner 2017, arXiv v1 numbering: Conjecture 1.1, Theorem 1.2, Lemmas 2.1–2.2, Definition
  2.3, Theorems 2.15–2.16, Lemmas 3.1–3.2, Proposition 4.1, Lemma 4.3, §6 with Lemma 6.1).
- R. H. Bamler and B. Kleiner, *Ricci flow and contractibility of spaces of metrics*,
  [arXiv:1909.08710](https://arxiv.org/abs/1909.08710) (2019) (cited as Bamler–Kleiner 2019, arXiv
  v1 numbering: Theorems 1.1–1.6, Definitions 3.1, 3.9, 3.12–3.15, 3.18, 4.4, 4.16, 4.19, 4.30,
  5.1, 5.10, 6.3, 7.4, Theorems 3.2, 3.3, 3.16, 3.17, 3.28, 3.30, 3.31, 4.1–4.3, 5.12, 8.1, 9.1,
  Propositions 6.15, 6.18, 7.5, 7.9, Lemmas 4.20, 4.33–4.35, 6.16, 6.20, 8.5, 9.2, Corollary 4.24).
- R. H. Bamler and B. Kleiner, *Diffeomorphism groups of prime 3-manifolds*, J. reine angew. Math.
  (published online 2023), doi:10.1515/crelle-2023-0069; [arXiv:2108.03302](https://arxiv.org/abs/2108.03302)
  (cited as Bamler–Kleiner 2023, arXiv numbering: Theorem 1.1, Lemmas 2.4, 2.5, 2.7, 2.9, 2.13,
  Theorems 2.6, 2.8, Lemmas 3.1–3.2, arXiv v2).
- R. H. Bamler and B. Kleiner, *Uniqueness and stability of Ricci flow through singularities*, Acta
  Math. 228 (2022), 1–215; [arXiv:1709.04122](https://arxiv.org/abs/1709.04122) (Theorem 1.3,
  Corollaries 1.4 and 1.6, Theorems 1.5 and 1.7, Definitions 5.4 and 5.7).
- B. Kleiner and J. Lott, *Singular Ricci flows I*, Acta Math. 219 (2017), 65–134;
  [arXiv:1408.2271](https://arxiv.org/abs/1408.2271) (Theorems 1.1, 1.3 and 1.13).
- G. Perelman, *Ricci flow with surgery on three-manifolds*,
  [arXiv:math/0303109](https://arxiv.org/abs/math/0303109) (2003) (cited as Perelman 2003a: §6.1,
  §§7.1–7.4).
- G. Perelman, *Finite extinction time for the solutions to the Ricci flow on certain
  three-manifolds*, [arXiv:math/0307245](https://arxiv.org/abs/math/0307245) (2003) (cited as
  Perelman 2003b: Theorem 1.1 and §1.5).
- T. H. Colding and W. P. Minicozzi II, *Estimates for the extinction time for the Ricci flow on
  certain 3-manifolds and a question of Perelman*, J. Amer. Math. Soc. 18 (2005), 561–569;
  [arXiv:math/0308090](https://arxiv.org/abs/math/0308090) (Theorem 1.1).
- B. Kleiner and J. Lott, *Notes on Perelman's papers*, Geom. Topol. 12 (2008), 2587–2855;
  [arXiv:math/0605667](https://arxiv.org/abs/math/0605667) (cited as Kleiner–Lott 2008, arXiv v5
  numbering: Lemmas 79.11, 81.1 and 81.2).
- R. H. Bamler, *Long-time behavior of 3-dimensional Ricci flow: Introduction*, Geom. Topol. 22
  (2018), 757–774; [arXiv:1411.6658](https://arxiv.org/abs/1411.6658) (cited as Bamler 2018, arXiv
  v2 numbering: Theorems 1.1 and 1.4), proved in its parts A–D, Geom. Topol. 22 (2018), 775–1068.
- S. Brendle, *Ancient solutions to the Ricci flow in dimension 3*, Acta Math. 225 (2020), 1–102;
  [arXiv:1811.02559](https://arxiv.org/abs/1811.02559) (cited as Brendle 2020, arXiv v3 numbering:
  Theorem 1.3).
- S. Brendle, *Rotational symmetry of ancient solutions to the Ricci flow in dimension 3 – the
  compact case*, [arXiv:1904.07835](https://arxiv.org/abs/1904.07835) (2019) (cited as Brendle
  2019: Theorem 1.2).
- R. H. Bamler and B. Kleiner, *On the rotational symmetry of 3-dimensional κ-solutions*,
  [arXiv:1904.05388](https://arxiv.org/abs/1904.05388) (2019) (Theorem 1.3).
- J. Cerf, *Sur les difféomorphismes de la sphère de dimension trois (Γ₄ = 0)*, Lecture Notes in
  Math. 53, Springer (1968).
- S. Smale, *Diffeomorphisms of the 2-sphere*, Proc. Amer. Math. Soc. 10 (1959), 621–626.
- T. Watanabe, *Some exotic nontrivial elements of the rational homotopy groups of Diff(S⁴)*,
  [arXiv:1812.02448](https://arxiv.org/abs/1812.02448).
- J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367 (Theorem 4.1).
- O. Hanner, *Some theorems on absolute neighborhood retracts*, Ark. Mat. 1 (1951), 389–408.
- R. S. Palais, *Homotopy theory of infinite dimensional manifolds*, Topology 5 (1966), 1–16
  (CW type of Fréchet manifolds).
- G. de Rham, *Complexes à automorphismes et homéomorphie différentiable*, Ann. Inst. Fourier 2
  (1950), 51–67 (§8, spherical space forms); J. Milnor, *Whitehead torsion*, Bull. Amer. Math.
  Soc. 72 (1966), 358–426.
- A. Weil, *Remarks on the cohomology of groups*, Ann. of Math. 80 (1964), 149–157; M. S.
  Raghunathan, *Discrete subgroups of Lie groups*, Springer (1972), Chapter VII, §5.
- K. Grove and H. Karcher, *How to conjugate C¹-close group actions*, Math. Z. 132 (1973), 11–20.
- M. Hirsch, *Differential Topology*, Graduate Texts in Math. 33, Springer (1976), Chapter 2,
  Theorem 1.7.
