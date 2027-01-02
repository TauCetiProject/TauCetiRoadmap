# Roadmap: nonpositive curvature and discrete groups, a dictionary

**Summary.** Recent work on exponential mixing of geodesic flows, temperedness of locally symmetric
spaces, infinite injectivity radius, high-dimensional expanders, rank rigidity of CAT(0) spaces,
biautomaticity of Coxeter groups and minimal surfaces in hyperbolic space states its theorems in a
vocabulary from three areas: the geometry at infinity of spaces of nonpositive curvature, asymptotic
and statistical invariants of discrete subgroups of Lie groups, and Tits buildings. This roadmap is a
dictionary of that vocabulary. It defines each notion at the generality the papers use, with the
elementary facts and examples that show that the formal definition is the intended one, and it
proves no theorem of the papers.

The headline statements are these.

- *Busemann cocycles.* In a CAT(0) space two asymptotic geodesic rays have Busemann functions that
  differ by a constant, so the Busemann cocycle β_ξ(x, y) of a point ξ of the visual boundary is well
  defined, additive and bounded by d(x, y). In the plane with the maximum norm, which is not CAT(0),
  two asymptotic rays give different cocycles.
- *Conformal measures.* If a group acts by isometries on a proper CAT(−1) space with invariant
  conformal densities μ and ν of dimensions s and s′, the measure they define on the space of
  geodesic lines is invariant and independent of the base point, and the geodesic flow at time t
  multiplies it by e^((s′ − s)t); when it is not zero, it is flow invariant exactly when s = s′, and
  the Bowen–Margulis–Sullivan measure, where s = s′, is flow invariant.
- *Confinement.* For a closed subgroup H of a locally compact Hausdorff group G, the trivial
  subgroup is a Chabauty limit of conjugates of H exactly when every compact subset of G ∖ {1}
  misses some conjugate of H; in a group without small subgroups this is Fraczyk and Gelander's
  confinement, and without that hypothesis their form is weaker.
- *Buildings.* A Coxeter complex with itself as its only apartment is a building of its type that is
  not thick, and the apartments of the Davis realization of a building of type (W, S), with S finite
  and nonempty, are copies of the Davis complex of (W, S).

CATZeroSpaces and its Part II supply CAT(0) and CAT(κ) spaces, angles and the cone topology, and
CoarseGeometryOfGroupsDictionary supplies rays, Gromov boundaries, metrically proper actions and
parabolic points. RealSemisimpleLieGroups and HigherTeichmullerTheoryDictionary supply symmetric
spaces, the Cartan and Jordan projections and flag manifolds; the Jordan decomposition, the Jordan
projection and its expression as an asymptotic displacement are stated in RealSemisimpleLieGroups
for the proximality and limit cones of this roadmap. LatticesInLieGroups supplies the Chabauty
space and finite covolume; Mathlib's Coxeter systems and simplicial complexes, with Tau Ceti's
simplicial maps and affine Weyl groups, carry the buildings. The guide to the layers follows.

## How to read the build

Layer 1 treats Busemann cocycles, asymptotic boundaries of subsets and convex hulls of sets of ideal
points; Layer 2 Poincaré series, convex cores, ranks of cusps, conformal densities, the space of
geodesic lines and the Bowen–Margulis–Sullivan measure; Layer 3 proximality, the limit cone and the
growth indicator of a discrete subgroup of a real reductive group; Layer 4 invariant and stationary
random subgroups, conjugate limits and confined subgroups; Layer 5 chamber complexes, thickness, type
functions, Coxeter complexes and Euclidean Coxeter complexes; Layer 6 buildings, residues, strongly
transitive actions and the Davis realization; Layer 7 Euclidean buildings as metric spaces and their
Weyl sectors. Layers 1–2, 3, 4 and 5–7 are independent of each other apart from the rank-one Check of
3.3, which uses 2.1. Metric statements concern CAT(0) and CAT(−1) spaces, proper where measures and
limit sets enter; group statements concern locally compact groups, real reductive groups with a
Cartan involution, and Coxeter systems.

## Conventions

- **Spaces and actions.** A space is a Mathlib `PseudoMetricSpace` unless a statement asks for a
  `MetricSpace`. Groups act on the left; an isometric action is `[MulAction Γ X] [IsIsometricSMul Γ X]`.
  A *metrically proper* action is that of CoarseGeometryOfGroupsDictionary §2.2: for every bounded
  set `B`, only finitely many group elements `g` have `g·B ∩ B` nonempty. On a proper space this is
  proper discontinuity, and a "discrete group of isometries" of a proper space means a group acting
  isometrically and metrically properly.
- **CAT(0) and CAT(κ).** CAT(0) is Tau Ceti's `TauCeti.IsCATZeroSpace`; a Hadamard space is a
  complete CAT(0) metric space. CAT(κ) for real κ is CATZeroSpacesPartII §3.1 (`IsCATSpace κ X`:
  `D_κ`-geodesic, with the comparison inequality for triangles of perimeter less than `2D_κ`,
  `D_κ = π/√κ` for κ > 0 and `∞` otherwise). Witness of the sign of κ: in the octant triangle of the
  unit sphere `S²`, with vertices `e₁, e₂, e₃` and sides `π/2`, the vertex `e₃` is at distance `π/2`
  from the midpoint of the opposite side, while the median of the Euclidean comparison triangle is
  `(√3/2)(π/2) ≈ 1.360 < π/2 ≈ 1.571`; so `S²` is not CAT(0), and it is CAT(1) (CATZeroSpacesPartII
  §3.4).
- **The visual boundary.** Geodesic rays (isometries `[0, ∞) → X`), asymptoty and the visual
  boundary `∂X` as the set of classes of asymptotic rays are CoarseGeometryOfGroupsDictionary §3.2.
  For a complete CAT(0) space, `X̄ = X ⊔ ∂X` carries the cone topology of CATZeroSpacesPartII §12.2,
  which makes `X̄` compact when `X` is proper; for a proper CAT(−1) space it agrees with the Gromov
  bordification of CoarseGeometryOfGroupsDictionary §3.2 (CATZeroSpacesPartII §§3.5 and 12.3).
  `∂²X` is the set of pairs of distinct points of `∂X`. Notation differs from that supplier:
  CoarseGeometryOfGroupsDictionary §3.2 writes `∂_∞X` for the visual boundary and `∂X` for the
  Gromov boundary, while here `∂X` is the visual boundary and `∂_∞S` is the asymptotic boundary of
  a subset `S` (1.2).
- **Busemann sign.** `β_ξ(x, y) = lim_{t→∞} (d(x, c(t)) − d(y, c(t)))` for a ray `c` in the class
  `ξ`, positive when `y` is closer to `ξ` than `x`. Tau Ceti's `TauCeti.busemann c x` is
  `lim (t − d(c(t), x))`, so `β_ξ(x, y) = busemann c y − busemann c x`. Witness: on `ℝ` with
  `c(t) = t`, `busemann c y = y` and `β_{+∞}(0, 1) = 1 = busemann c 1 − busemann c 0`.
- **Conformal densities.** The Radon–Nikodym derivative is `dν_y/dν_x (ξ) = e^(s β_ξ(x, y))`.
  Witness: on `ℝ` (CAT(κ) for every κ, CATZeroSpacesPartII §3.4) the family `ν_x = e^(sx) δ_{+∞}`
  has `ν_y{+∞}/ν_x{+∞} = e^(s(y − x)) = e^(s β_{+∞}(x, y))`.
- **Hopf coordinates.** A geodesic line `c : ℝ → X` has endpoints `c⁺ = c(+∞)` and `c⁻ = c(−∞)`,
  and its Hopf coordinates for a base point `o` are `(c⁺, c⁻, β_{c⁻}(c(0), o))`. The geodesic flow
  `g^τ c = c(· + τ)` adds `τ` to the third coordinate. Witness: on `ℝ` with `o = 0`, the line
  `t ↦ a + t` has coordinates `(+∞, −∞, a)`, and its translate by `τ` has `(+∞, −∞, a + τ)`.
- **Rank-one normalization.** A rank-one Riemannian symmetric space of noncompact type `X = G/K`
  (RealSemisimpleLieGroups §5.5) carries the `G`-invariant metric that is the multiple of the Killing
  metric of RealSemisimpleLieGroups §5.3 whose maximal sectional curvature is `−1`; its sectional
  curvatures are then `−1` (real hyperbolic space) or lie in `[−4, −1]`. Witness: on
  `SL₂(ℝ)/SO(2)` the Killing metric `2(dx² + dy²)/y²` gives `d(i, e²i) = √8`, the normalized metric
  `(dx² + dy²)/y²` gives `2`.
- **Real reductive groups.** In Layer 3, `G` is as in HigherTeichmullerTheoryDictionary's Conventions:
  a Lie group with a Cartan involution datum and an Iwasawa datum such that the group `M` meets every
  connected component. `𝔞`, the restricted roots, the simple roots `Π` and the closed chamber `𝔞̄⁺`
  are those of RealSemisimpleLieGroups' Conventions, and the opposition involution is `ι = −w₀`, with
  `w₀` the longest element of `W(Σ)` (RealSemisimpleLieGroups §2.6); the flag
  manifold `G/P_Θ` for `Θ ⊆ Π` and the indexing `P_Θ = Q_{Π∖Θ}` are those of
  HigherTeichmullerTheoryDictionary §3.1 (witness there: in `SL₃(ℝ)`, `P_{α₁}` is the stabilizer of
  the line `ℝe₁`). The Cartan projection `μ : G → 𝔞̄⁺`, `μ(g) = d_𝔞(o, g·o)`, is
  HigherTeichmullerTheoryDictionary §3.2. For `G` connected with semisimple Lie algebra, the
  Jordan decomposition `g = g_e g_h g_u` and the Jordan projection `λ : G → 𝔞̄⁺`, the element of
  `𝔞̄⁺` conjugate to the logarithm of the hyperbolic part, are RealSemisimpleLieGroups §2.6, and
  the spectral radius formula `λ(g) = lim_{n→∞} μ(gⁿ)/n` is RealSemisimpleLieGroups §5.9. Witness:
  `g = [[2, 1], [0, 1/2]] ∈ SL₂(ℝ)` has `λ(g) = diag(log 2, −log 2)` and `μ(g) = diag(log σ, −log σ)`
  with `σ² + σ⁻² = 21/4`, `σ ≈ 2.248`, so `λ(g) ≠ μ(g)`.
- **Subgroups.** For a locally compact Hausdorff group `G`, `Sub(G)` is Mathlib's `ClosedSubgroup G`
  with the Chabauty topology of LatticesInLieGroups §2.2, compact and Hausdorff. `G` acts on it by
  conjugation `c_g(H) = gHg⁻¹`, continuously. The Lean statements of Layer 4 use that topology in
  the form `chabauty`: the topology on `ClosedSubgroup G` generated by the sets of closed subgroups
  missing a given compact set and the sets of closed subgroups meeting a given open set. That
  topology, conjugate limits (4.4) and confinement (4.5) are defined in the same words for every
  topological group, which is the generality of their Lean forms; the statements about them assume
  `G` locally compact and Hausdorff. Witness: in
  the group of maps `x ↦ ax + b`, `a > 0`, the conjugate of the integer translations `ℤ` by `x ↦ 2x`
  is `2ℤ`.
- **Simplicial complexes.** Complexes are Mathlib's `AbstractSimplicialComplex` on a vertex type;
  faces are nonempty finite sets of vertices. A complex has dimension `d` when its faces have at most
  `d + 1` vertices and one has exactly `d + 1`. Simplicial maps are Tau Ceti's
  `PreAbstractSimplicialComplex.SimplicialMap` (vertex maps sending faces to faces); a simplicial
  isomorphism is a simplicial map with a simplicial inverse, that is, a bijection of vertices that
  maps faces onto faces in both directions. Mathlib's complexes have no empty face; a *panel* of a
  `d`-dimensional complex is a set of `d` vertices of a face with `d + 1` vertices, which for `d = 0`
  is the empty set (5.1). Witness: the complex with two vertices and no edge has dimension `0`, one
  panel and two chambers, the Coxeter complex of the group of order two. A *subcomplex* of a complex
  `Δ` on `ι`, such as an apartment (6.1), is a Mathlib `PreAbstractSimplicialComplex ι` whose faces
  are faces of `Δ` (its order `≤`); it need not contain every vertex of `Δ` (a line in a tree does
  not), so it is not an `AbstractSimplicialComplex ι`, and it is read as a complex on the subtype of
  its vertices, where the notions of 5.1 apply to it.
- **Coxeter systems.** `(W, S)` is Mathlib's `CoxeterSystem` for a `CoxeterMatrix` on `S`;
  standard parabolic subgroups `W_J` are Tau Ceti's `CoxeterSystem.parabolic`. The Weyl distance of
  the Coxeter complex is `δ(w, w′) = w⁻¹w′` (Dav08, §18.1, Example 18.1.3).
- **Euclidean spaces.** A Euclidean space `E` is a finite-dimensional real inner product space `V`
  acting simply transitively on an affine space (Mathlib `NormedAddTorsor`); affine isometries are
  Mathlib's `AffineIsometryEquiv`, and the rotational part of an affine isometry is its linear part.
- **Sources.** Research papers are cited by the numbering of the arXiv version named in the
  references; where that version has the published numbering, the references say so. "Proved here"
  means that the route is written out in this README; it claims no novelty. "Cited, not proved here"
  marks a remark that no target of this roadmap depends on.

## Layer 1: Busemann cocycles, asymptotic boundaries and convex hulls of ideal sets

### 1.1 The Busemann cocycle and horospheres

Let `X` be a complete CAT(0) metric space, `∂X` its visual boundary, `ξ ∈ ∂X` and `x, y ∈ X`. Define
the *Busemann cocycle*
`β_ξ(x, y) = lim_{t→∞} (d(x, c(t)) − d(y, c(t)))` for a geodesic ray `c` in the class `ξ`
(Rob03, §1A, p. 7, for proper CAT(−1) spaces; Kha26, §2.3, p. 8, for rank-one symmetric spaces;
BH99, Part II, Chapter 8, for CAT(0) spaces). In Tau Ceti's sign,
`β_ξ(x, y) = busemann c y − busemann c x` (Conventions). The *horosphere* centred at `ξ` through `x`
is `{y : β_ξ(x, y) = 0}`, the *closed horoball* is `{y : β_ξ(x, y) ≥ 0}` and the *open horoball*
`{y : β_ξ(x, y) > 0}` (Rob03, §1A, p. 7).

API, proved here:

- *Existence.* For every geodesic ray `c` of a pseudometric space the limit exists and equals
  `busemann c y − busemann c x` (`TauCeti.tendsto_busemannApprox`); `busemann c` is `1`-Lipschitz
  (`TauCeti.lipschitzWith_busemann`).
- *Independence of the ray.* If `c` and `c′` are asymptotic rays of a CAT(0) space, that is,
  `d(c(t), c′(t))` is bounded (CoarseGeometryOfGroupsDictionary §3.2), then
  `busemann c′ − busemann c` is constant; so `β_ξ` does not depend on the ray
  (`exists_forall_busemann_eq_add`). Route. Write
  `b = −busemann c` and `b′ = −busemann c′`; they are `1`-Lipschitz, and convex along geodesics,
  being limits of the convex functions `z ↦ d(z, c(t)) − t` (CATZeroSpaces §2.1). Let `D` bound
  `d(c(t), c′(t))` (CoarseGeometryOfGroupsDictionary §3.2). Since `b(c(t)) = −t`, the function
  `h(t) = b(c′(t)) + t` on `[0, ∞)` is convex and lies in `[−D, D]`, so it is nonincreasing, while the
  Lipschitz bound makes it nondecreasing: `b(c′(t)) = b(c′(0)) − t`, and likewise `b′(c(t)) = b′(c(0)) − t`. Put
  `A = b(c′(0))` and `B = b′(c(0))`. For every `y` and `t`, `b(y) ≤ b(c′(t)) + d(y, c′(t))`, so
  `b′(y) ≥ b(y) − A` after `t → ∞`, and symmetrically `b(y) ≥ b′(y) − B`. The quadrilateral
  inequality of CATZeroSpaces §1.3 for `c(0), c(t), c′(t), c′(0)` gives
  `(t + a(t))² + (t + a′(t))² ≤ 2t² + D² + d(c(0), c′(0))²` with `a(t) = d(c′(0), c(t)) − t → A` and
  `a′(t) = d(c(0), c′(t)) − t → B`, so `A + B ≤ 0`. Hence `b(y) − A ≤ b′(y) ≤ b(y) + B ≤ b(y) − A`,
  and `b′ = b − A`. Completeness is not used.
- *Cocycle.* `β_ξ(x, z) = β_ξ(x, y) + β_ξ(y, z)`, `β_ξ(x, x) = 0`, `β_ξ(y, x) = −β_ξ(x, y)` and
  `|β_ξ(x, y)| ≤ d(x, y)`.
- *Equivariance.* An isometry `g` of `X` maps rays to rays and asymptotic rays to asymptotic rays,
  so it acts on `∂X`, and `β_{gξ}(gx, gy) = β_ξ(x, y)`.
- *Rays.* If `c` is a ray in the class `ξ`, then `β_ξ(c(0), c(s)) = s` for `s ≥ 0` (the second step
  of the route).
- *Continuity in the ideal point.* For the cone topology on `∂X` (CATZeroSpacesPartII §12.2), the
  map `(ξ, x, y) ↦ β_ξ(x, y)` is continuous on `∂X × X × X`; in particular `ξ ↦ β_ξ(x, y)` is
  Borel measurable on `∂X` (Rob03, §1A, p. 7, for proper CAT(−1) spaces). Route. Fix `x₀`, let
  `c_ξ` be the ray from `x₀` in the class `ξ` (CATZeroSpacesPartII §12.1) and
  `b_ξ(y) = lim_{t→∞} (d(y, c_ξ(t)) − t)`, so that `β_ξ(x, y) = b_ξ(x) − b_ξ(y)`, `b_ξ` is
  `1`-Lipschitz, and `d(y, c_ξ(t)) − t` decreases to `b_ξ(y)`. The comparison inequality on the
  segment from `x₀` to `c_ξ(s)` at its point `c_ξ(t)` (Tau Ceti
  `TauCeti.IsGeodesicSegment.dist_sq_le`) gives, as `s → ∞`,
  `d(y, c_ξ(t))² ≤ t² + 2t·b_ξ(y) + d(x₀, y)²`, hence
  `0 ≤ d(y, c_ξ(t)) − t − b_ξ(y) ≤ d(x₀, y)²/(2t)`. So
  `|b_η(y′) − b_ξ(y)| ≤ d(y, y′) + d(x₀, y)²/(2t) + d(c_η(t), c_ξ(t))` for every `t > 0`, and the last
  term is less than any `ε > 0` for `η` in the cone neighbourhood of `ξ` given by `t` and `ε`.
  Properness is not used.
- *Horoballs.* `y ↦ β_ξ(x, y)` is concave along geodesics, so closed horoballs are closed and
  geodesically convex (CATZeroSpaces §3.1); two horospheres centred at `ξ` are equal or disjoint, and
  the horoballs centred at `ξ` are nested.

*Needs:* CoarseGeometryOfGroupsDictionary §3.2; CATZeroSpaces §§1.3, 2.1 and 3.1;
CATZeroSpacesPartII §§12.1 and 12.2; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.busemann`,
`TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`,
`TauCeti.IsGeodesicSegment.dist_sq_le`; Mathlib `UpperHalfPlane`, `UpperHalfPlane.cosh_dist` (for
the Checks).

**Checks.**

- In `ℝⁿ`, for `ξ` the class of `t ↦ tv` with `v` a unit vector, `β_ξ(x, y) = ⟨y − x, v⟩`, because
  `|x − tv| = t − ⟨x, v⟩ + O(1/t)`; the horospheres are the hyperplanes orthogonal to `v`. The
  boundary `∂ℝⁿ` is the unit sphere (CATZeroSpacesPartII §12.2), and `⟨y − x, v⟩` is continuous in
  `(v, x, y)`, as the continuity item says; with `x₀ = 0` the error term of its route is
  `|y − tv| − t + ⟨y, v⟩ ≤ |y|²/(2t)`.
- In the upper half-plane, for `ξ = ∞` (the class of `t ↦ ie^t`), `d(x, iT) = log(T/Im x) + o(1)`,
  so `β_∞(x, y) = log(Im y/Im x)` and the horospheres are the horizontal lines.
- `β_ξ(x, x) = 0`, `β_ξ(y, x) = −β_ξ(x, y)`, `|β_ξ(x, y)| ≤ d(x, y)` and
  `β_{gξ}(gx, gy) = β_ξ(x, y)` for isometries `g`. On `ℝ`, `β_{+∞}(x, y) = y − x` and
  `β_{−∞}(x, y) = x − y`; the reflection `g(x) = −x` sends `+∞` to `−∞`, and
  `β_{−∞}(−x, −y) = −x + y = β_{+∞}(x, y)`.
- In `ℝⁿ` the unit-speed rays `t ↦ p + tv` and `t ↦ q + tw` are asymptotic exactly when `v = w`:
  their distance is `|p − q + t(v − w)|`.
- In the upper half-plane the vertical rays `t ↦ x + ie^t` and `t ↦ x′ + ie^t` are asymptotic,
  since `cosh d = 1 + (x − x′)²/(2e^{2t})` tends to `1`; rays ending at two different points of the
  boundary are not, their distance tending to infinity.
- A ray `c` and its shift `t ↦ c(t + a)`, `a ≥ 0`, are asymptotic at constant distance `a`, and
  `busemann` of the shift is `busemann c − a`: the cocycle is the same.
- The CAT(0) hypothesis is needed for independence of the ray. In `ℝ²` with the maximum norm, the
  rays `c(t) = (t, t)` and `c′(t) = (t, t + 1)` are at distance `1`, with
  `busemann c y = min(y₁, y₂)` and `busemann c′ y = min(y₁, y₂ − 1)`. For `x = (0, 0)` and
  `y = (0, 10)` they give `β = 0` and `β = 1`.

### 1.2 The asymptotic boundary of a subset

A *bordification* of a topological space `X` is a topological space `X̄` with an open embedding
`ι : X → X̄` of dense range (Mathlib `Topology.IsOpenEmbedding`, `DenseRange`); its *ideal boundary* is
`∂X̄ = X̄ ∖ ι(X)`. The *asymptotic boundary* of `S ⊆ X` is `∂_∞S = closure(ι(S)) ∩ ∂X̄`, and *`S` has
asymptotic boundary `Λ`* means `∂_∞S = Λ`, which excludes ideal accumulation points outside `Λ`
(Bis25, p. 6 and Definitions 18–19, p. 28). For a current or a varifold, the asymptotic boundary is
that of its support. The bordifications used are:

- the cone topology on `X ⊔ ∂X` for a complete CAT(0) space (CATZeroSpacesPartII §12.2);
- the Gromov bordification of a Gromov hyperbolic space (CoarseGeometryOfGroupsDictionary §3.2);
- the *half-space model*: `ℍ^{n+1}` is Tau Ceti's `TauCeti.UpperHalfSpace (EuclideanSpace ℝ (Fin n))`,
  the open set `{(x, y) : y > 0}` of `ℝⁿ × ℝ` with the hyperbolic metric (GeometricTopology §7.1),
  and `X̄` is its closure `(ℝⁿ × [0, ∞)) ⊔ {∞}` in `OnePoint (ℝⁿ × ℝ)`, whose ideal boundary
  `(ℝⁿ × {0}) ⊔ {∞}` is `ℝⁿ` together with the point at infinity.

API, proved here:

- `∂_∞` is monotone, `∂_∞(S ∪ T) = ∂_∞S ∪ ∂_∞T`, and `∂_∞S = ∂_∞(closure S)`.
- If `X̄` is Hausdorff and `S` has compact closure in `X`, then `∂_∞S = ∅`; in a proper CAT(0) space
  with the cone topology, and in `ℍ^{n+1}`, bounded sets have empty asymptotic boundary, and if
  `X̄` is compact every unbounded closed set has nonempty asymptotic boundary.
- A homeomorphism of `X̄` preserving `ι(X)` carries `∂_∞S` to `∂_∞` of the image; isometries of a
  complete CAT(0) space act this way (CATZeroSpacesPartII §12.2).
- For `n = 1`, the ideal boundary of `S ⊆ ℍ²` in the half-space model is Tau Ceti's
  `TauCeti.UpperHalfPlane.idealBoundary S`, defined there through the closure in `OnePoint ℂ`.

*Needs:* CATZeroSpacesPartII §12.2; CoarseGeometryOfGroupsDictionary §3.2; GeometricTopology §7.1;
Tau Ceti `TauCeti.UpperHalfSpace`, `TauCeti.UpperHalfPlane.idealBoundary`; Mathlib `OnePoint`,
`Topology.IsOpenEmbedding`, `DenseRange`, `closure`.

**Checks.**

- In the upper half-space model of `ℍ^{n+1}`, the totally geodesic `ℍⁿ = {x_n = 0}` (the vertical
  half-hyperplane over `{x_n = 0} ⊆ ℝⁿ`) has asymptotic boundary that hyperplane of `ℝⁿ` together
  with `∞`.
- The horoball `{y ≥ 1}` has asymptotic boundary `{∞}`: its points stay at height at least `1`, so
  they accumulate at no point of `ℝⁿ × {0}`. A bounded set has empty asymptotic boundary.
- The vertical geodesic `t ↦ (x, e^t)` is a geodesic ray (`d((x, a), (x, b)) = |log(b/a)|`) that
  tends to `∞` in `X̄`, and `t ↦ (x, e^{−t})` is one that tends to `(x, 0)`: the visual description,
  by rays, and the half-space description of the boundary match on these rays.
- In `ℍ²` the geodesic with ends `−1` and `1`, the upper unit semicircle, has asymptotic boundary
  `{−1, 1}`, as `TauCeti.UpperHalfPlane.idealBoundary` gives.

### 1.3 The closed convex hull of a set of ideal points

Let `X` be a proper CAT(−1) metric space and `Λ ⊆ ∂X` closed with at least two points. By
CATZeroSpacesPartII §§3.3, 3.5 and 12.3, `X` is a proper geodesic CAT(0) space that is Gromov
hyperbolic, and its visual boundary is its Gromov boundary, so HigherTeichmullerTheoryDictionary
§5.2's `Hull(Λ)` is defined: the smallest geodesically convex set containing every geodesic line with
both ends in `Λ`. Define the *closed convex hull* `CH(Λ)` as the closure of `Hull(Λ)` (Bis25, p. 24,
in `ℍ^{n+1}`; Kha26, §2.1, p. 7, for the hull in rank-one symmetric spaces).

API, proved here:

- `CH(Λ)` is closed and geodesically convex (CATZeroSpaces §3.1): geodesic segments depend
  continuously on their ends (CATZeroSpaces §2.1), so the closure of a convex set is convex. It is
  monotone in `Λ`, and `CH(gΛ) = g·CH(Λ)` for isometries `g`.
- *Smallest closed convex set with these ideal points.* `CH(Λ)` is the smallest closed geodesically
  convex `C ⊆ X` with `Λ ⊆ ∂_∞C` (1.2, cone topology). Route. Distinct `ξ, η ∈ ∂X` are joined by a
  geodesic line (GromovHyperbolicGroups §4.1), unique up to reparametrization: two such lines are at
  finite Hausdorff distance, so by the flat strip theorem (CATZeroSpaces §5.2) they bound a flat
  strip, which has width `0` in a CAT(−1) space. So every `ξ ∈ Λ` is an end of a line in `Hull(Λ)`,
  and `Λ ⊆ ∂_∞CH(Λ)`. Conversely, if `C` is closed and convex with `ξ, η ∈ ∂_∞C`, pick `x_k → ξ` and
  `y_k → η` in `C`. The Gromov products `(x_k | y_k)_p` stay bounded, so the segments `[x_k, y_k] ⊆ C`
  meet a fixed ball (the bound `d(p, [x, y]) ≤ (x|y)_p + 2δ` of the route of
  CoarseGeometryOfGroupsDictionary §3.3); by properness a subsequence converges uniformly on compact
  sets to a line with ends `ξ, η`, the unique one, which lies in the closed set `C`. So `C` contains
  `Hull(Λ)` and its closure.
- *The union of lines.* `CH(Λ)` is the closed convex hull of the union of the geodesic lines joining
  pairs of distinct points of `Λ`, by the first item.
- *Half-spaces in `ℍ^{n+1}`.* For `X = ℍ^{n+1}` (CAT(−1) by CATZeroSpacesPartII §6.5 and
  GeometricTopology §7.1), `CH(Λ)` is the intersection of the closed half-spaces `H` (bounded by
  totally geodesic hyperplanes, vertical half-hyperplanes or hemispheres orthogonal to `ℝⁿ × {0}`)
  with `Λ ⊆ ∂_∞H`. Route. Such half-spaces are closed and convex, so they contain `CH(Λ)`. For
  `z ∉ CH(Λ)` let `p` be its nearest point in `CH(Λ)` (CATZeroSpaces §3.3). The first variation of the
  distance to `z` along segments from `p` into the convex set `CH(Λ)` shows that every such segment
  makes an angle at least `π/2` with the segment from `p` to `z`; so `CH(Λ)` lies in the closed
  half-space bounded by the totally geodesic hyperplane through `p` orthogonal to `[p, z]` away from
  `z`, whose ideal boundary contains `∂_∞CH(Λ) ⊇ Λ` and which misses `z`.
- For `n = 1` this intersection is Tau Ceti's `TauCeti.UpperHalfPlane.idealConvexHull Λ`, and for
  `Λ` the limit set of a non-elementary Fuchsian group it is the region `C_Γ` of
  FuchsianOrbifoldsPartII §0.2.

*Needs:* §1.2; HigherTeichmullerTheoryDictionary §5.2; CATZeroSpacesPartII §§3.3, 3.5, 6.5, 12.2 and
12.3; GromovHyperbolicGroups §4.1; CATZeroSpaces §§2.1, 3.1, 3.3 and 5.2;
CoarseGeometryOfGroupsDictionary §3.3; GeometricTopology §7.1; FuchsianOrbifoldsPartII §0.2; Tau Ceti
`TauCeti.UpperHalfPlane.idealConvexHull`.

**Checks.**

- For two ideal points the hull is the geodesic line joining them: the line is convex and closed,
  and it is the only line with both ends in `Λ`. In `ℍ²`, `CH({0, ∞})` is the imaginary axis.
- For a round circle `Λ` in the sphere at infinity of `ℍ³`, `CH(Λ)` is the totally geodesic plane it
  bounds, the vertical half-plane or hemisphere over it; for `Λ` the whole sphere, `CH(Λ) = ℍ³`.
- Three ideal points of `ℍ²` span the closed ideal triangle, and a larger `Λ` gives a larger hull.
- The two-point hypothesis is needed: for `Λ = {∞}` no geodesic line has both ends in `Λ`, and
  `Hull(Λ)` is empty although `∞` is an ideal point of every horoball centred at `∞`.

### Examples

The line `ℝ`, Euclidean space `ℝⁿ`, the upper half-plane and the half-space model of `ℍ^{n+1}`; the
plane with the maximum norm as a non-example; horoballs, totally geodesic planes, ideal triangles
and hulls of round circles.

### Dependencies

1.1 uses CoarseGeometryOfGroupsDictionary §3.2, CATZeroSpaces §§1.3, 2.1 and 3.1 and
CATZeroSpacesPartII §§12.1 and 12.2. 1.2 uses
CATZeroSpacesPartII §12.2, CoarseGeometryOfGroupsDictionary §3.2 and GeometricTopology §7.1.
1.3 uses 1.2. It also uses HigherTeichmullerTheoryDictionary §5.2, GromovHyperbolicGroups §4.1,
CATZeroSpacesPartII §§3.3, 3.5, 6.5, 12.2 and 12.3, CATZeroSpaces §§2.1, 3.1, 3.3 and 5.2,
CoarseGeometryOfGroupsDictionary §3.3 and FuchsianOrbifoldsPartII §0.2.

## Layer 2: growth and conformal measures of discrete groups of isometries

### 2.1 Poincaré series and the critical exponent

Let a group `Γ` act by isometries on a pseudometric space `X` and let `o ∈ X`. The *Poincaré series*
is `P_Γ(s, o) = Σ_{γ ∈ Γ} e^{−s·d(o, γo)} ∈ [0, ∞]` for real `s` (a sum in `ℝ≥0∞`), and the
*critical exponent* is `δ_Γ = inf {s ≥ 0 : P_Γ(s, o) < ∞} ∈ [0, ∞]`, with `inf ∅ = ∞` (Kha26, §2.3,
(2.1), p. 8; Rob03, §1B, p. 9; Sul79, §1, p. 175). The orbit counting function is
`N_Γ(R, o) = #{γ : d(o, γo) ≤ R} ∈ ℕ ∪ {∞}`.

API, proved here:

- *Base point.* For `s ≥ 0`, `e^{−2s·d(o, o′)} P_Γ(s, o) ≤ P_Γ(s, o′) ≤ e^{2s·d(o, o′)} P_Γ(s, o)`,
  from `d(o′, γo′) ≤ d(o, γo) + 2d(o, o′)` and the same inequality with `o` and `o′` exchanged; so
  `δ_Γ` does not depend on `o`.
- *Orbit growth.* `δ_Γ = limsup_{R→∞} R⁻¹ log N_Γ(R, o)` in `[0, ∞]`, with `log ∞ = ∞` (Rob03, §1B,
  p. 9). When the action is metrically proper (CoarseGeometryOfGroupsDictionary §2.2) every
  `N_Γ(R, o)` is finite; otherwise some `N_Γ(R, o)` is infinite, the series diverges for every `s` and
  both sides are `∞`. Route: summation by parts, `P_Γ(s, o) = s ∫₀^∞ e^{−sR} N_Γ(R, o) dR` for
  `s > 0`.
- *Subgroups and conjugates.* `δ_{Γ′} ≤ δ_Γ` for `Γ′ ≤ Γ`; `δ` is unchanged by passing to a subgroup
  of finite index (with coset representatives `γ_i`, `Γ = ⋃_i Γ′γ_i`, the bound
  `d(o, γ′γ_i o) ≥ d(o, γ′o) − d(o, γ_i o)` gives
  `P_Γ(s, o) ≤ (Σ_i e^{s·d(o, γ_i o)}) P_{Γ′}(s, o)` for `s ≥ 0`); and
  for a group `Γ` of isometries and an isometry `g`, `δ_{gΓg⁻¹} = δ_Γ`, since
  `d(o, gγg⁻¹o) = d(g⁻¹o, γg⁻¹o)`.
- *Scaling.* Multiplying the metric by `c > 0` divides `δ_Γ` by `c`.

*Needs:* CoarseGeometryOfGroupsDictionary §2.2; Mathlib `IsIsometricSMul`, `tsum`, `Filter.limsup`.

**Checks.**

- A finite group has `δ = 0`, the series being a finite sum. `ℤ` acting on `ℝ` by translations has
  `Σ e^{−s|n|} < ∞` for every `s > 0`, so `δ = 0`; so does the cyclic group generated by a
  hyperbolic isometry of `ℍ²` of translation length `ℓ > 0`, with `d(o, γⁿo) ≥ |n|ℓ`: orbits grow
  linearly.
- The free group of rank two acting on its `4`-regular Cayley tree has `4·3^{n−1}` elements at
  distance `n ≥ 1` from the identity, so `P(s) = 1 + Σ_{n≥1} 4·3^{n−1}e^{−sn}` converges exactly for
  `s > log 3`, and `δ = log 3`, which is also `limsup n⁻¹ log(2·3ⁿ − 1)`.
- Independence of the base point: the inequality `d(o, γo) ≤ d(o′, γo′) + 2d(o, o′)` gives
  `P_Γ(s, o′) ≤ e^{2s·d(o, o′)} P_Γ(s, o)` for `s ≥ 0`, and the inequality with `o` and `o′`
  exchanged gives the reverse bound.
- Scaling: with the metric of the upper half-plane multiplied by `2`, the parabolic group
  `⟨z ↦ z + 1⟩`, of critical exponent `1/2` for the metric of curvature `−1` (2.3), gets `1/4`.

### 2.2 The convex core

Let `X` be a proper CAT(−1) metric space and `Γ` a discrete group of isometries of `X` (Conventions).
Its *limit set* `Λ_Γ ⊆ ∂X` is that of HigherTeichmullerTheoryDictionary §5.1, the set of
accumulation points in `∂X` of an orbit `Γx` (in the Gromov bordification, equal to the cone
bordification by CATZeroSpacesPartII §12.3). When `Λ_Γ` has at least two points, the *convex core*
is the image `CH(Λ_Γ)/Γ` of `CH(Λ_Γ)` (1.3) in the quotient `X/Γ` by the orbit relation (Mathlib
`MulAction.orbitRel`) (Kha26, §2.1, p. 7, for rank-one symmetric spaces).

API, proved here:

- `CH(Λ_Γ)` is `Γ`-invariant, because `Λ_Γ` is (HigherTeichmullerTheoryDictionary §5.1) and the hull
  is equivariant (1.3).
- `CH(Λ_Γ)` is the smallest nonempty closed geodesically convex `Γ`-invariant subset of `X`: such a
  set `C` contains an orbit, whose accumulation points are `Λ_Γ`, so `Λ_Γ ⊆ ∂_∞C` and `C ⊇ CH(Λ_Γ)` by
  1.3.
- The convex core is closed in `X/Γ` and is the closure of the image of `Hull(Λ_Γ)`: the image of a
  closed `Γ`-invariant set under the quotient map of a metrically proper action is closed. Kha26
  (§2.1) phrases the convex core of a quotient of a rank-one symmetric space as the smallest convex
  subset containing the image of `Hull(Λ_Γ)`.
- For `X = ℍ²` and `Γ ≤ PSL₂(ℝ)` discrete and non-elementary, `CH(Λ_Γ)` is the region `C_Γ` and the
  convex core is the Nielsen core of FuchsianOrbifoldsPartII §0.2 (1.3 for `n = 1`).

*Needs:* §§1.2 and 1.3; HigherTeichmullerTheoryDictionary §5.1; CATZeroSpacesPartII §12.3;
CoarseGeometryOfGroupsDictionary §2.2; FuchsianOrbifoldsPartII §§0.1 and 0.2; Mathlib
`MulAction.orbitRel`.

**Checks.**

- For a cocompact discrete group `Γ` of isometries of `ℍⁿ`, the action is cobounded, so `Λ_Γ` is the
  whole sphere at infinity (HigherTeichmullerTheoryDictionary §5.1), `CH(Λ_Γ) = ℍⁿ`, and the convex
  core is the whole compact quotient.
- For the cyclic group generated by a hyperbolic isometry of translation length `ℓ`, `Λ_Γ` is its two
  fixed points, the hull is the axis, and the convex core is a closed geodesic of length `ℓ`.
- The limit set does not depend on the orbit point: orbits of `x` and `y` stay at distance
  `d(x, y)`, so they have the same ideal accumulation points.
- For a non-elementary Fuchsian group of the second kind the convex core is the Nielsen core of
  FuchsianOrbifoldsPartII §0.2, a proper subset of the quotient surface.
- For the parabolic group `⟨z ↦ z + 1⟩` of `ℍ²`, `Λ_Γ = {∞}` has one point and no convex core is
  defined.

### 2.3 The rank of a parabolic fixed point

Let `X = G/K` be a rank-one Riemannian symmetric space of noncompact type (real, complex or
quaternionic hyperbolic space or the Cayley plane; RealSemisimpleLieGroups §5.5), with the
normalized metric of the Conventions, so that `X` is a proper CAT(−1) space (CATZeroSpacesPartII
§6.5, RealSemisimpleLieGroups §5.3). Let `Γ ≤ G` be discrete; it acts on `X` properly
discontinuously (RealSemisimpleLieGroups §5.6) and on `∂X` by homeomorphisms. A *parabolic fixed
point* of `Γ` is a point `p ∈ ∂X` that is parabolic for the action of `Γ` on `∂X` in Bowditch's form
of CoarseGeometryOfGroupsDictionary §5.3: its stabilizer `Γ_p` is infinite and contains no
loxodromic element. The *rank* of `p` is `k_p = 2δ_{Γ_p}`, twice the critical exponent (2.1) of `Γ_p`
acting on `X` (Kha26, §3.1, p. 10). Let `k_max` and `k_min` be the supremum and the infimum of `k_p`
over the parabolic fixed points of `Γ`; when `Γ` has none, `k_max = k_min = δ_Γ` (Kha26, §3, after
(3.1), p. 10).

API, proved here unless cited:

- `k_{γp} = k_p` for `γ ∈ Γ`, since `Γ_{γp} = γΓ_pγ⁻¹` (2.1, conjugates).
- The definition `k_p = 2δ_{Γ_p}` makes sense for every discrete group of isometries of a proper
  CAT(−1) space with a parabolic fixed point; the normalization of the metric is what makes it a
  rank (fourth Check).
- Cited, not proved here: let `Γ` be non-elementary, that is, `Λ_Γ` (2.2) infinite, and
  geometrically finite: every point of `Λ_Γ` is conical or bounded parabolic for the action of `Γ`
  on `Λ_Γ` (CoarseGeometryOfGroupsDictionary §5.4, for that action on the compact set `Λ_Γ`, not
  on `∂X`; Kha26, §2.1, p. 7). Then its parabolic fixed points form finitely many `Γ`-orbits, so
  `k_max` and `k_min` are a maximum and a minimum over finitely many cusp classes (Kha26, §2.2,
  p. 7). For elementary `Γ`, with `Λ_Γ` of at most two points, there is at most one parabolic
  fixed point.

*Needs:* §2.1; CoarseGeometryOfGroupsDictionary §5.3; RealSemisimpleLieGroups §§5.3, 5.5 and 5.6;
CATZeroSpacesPartII §§6.5 and 12.2; GeometricTopology §7.1 and RealSemisimpleLieGroups §5.7 (for the
first and second Checks only); BallQuotientsAndComplexHyperbolicLattices §1.5 (for the second Check
only); §2.2 and CoarseGeometryOfGroupsDictionary §5.4 (for the cited item and the fifth Check
only).

**Checks.**

- In real hyperbolic space `ℍⁿ` (GeometricTopology §7.1), let `Γ_p`, for `p = ∞`, contain with finite
  index a group `ℤ^k` of Euclidean translations of the horosphere at height `1`. Then
  `cosh d((x, 1), (x + v, 1)) = 1 + |v|²/2`, so `d = 2 arsinh(|v|/2) = 2 log|v| + O(1)`,
  `N(R) ≍ e^{kR/2}`, `δ_{Γ_p} = k/2` and `k_p = k`, the usual rank of the cusp. For `PSL₂(ℤ)` on
  `ℍ²` the cusp `∞` has stabilizer generated by `z ↦ z + 1`, `Σ e^{−2s·arsinh(|n|/2)} ≍ Σ |n|^{−2s}`
  converges exactly for `s > 1/2`, and the rank is `1`.
- In complex hyperbolic space `H²_ℂ` (RealSemisimpleLieGroups §5.7), normalized to curvatures in
  `[−4, −1]`, a lattice `Γ_p` of the three-dimensional Heisenberg group of
  BallQuotientsAndComplexHyperbolicLattices §1.5 acts on the horospheres at `∞`. The one-parameter
  group `a_s` multiplies the Heisenberg coordinates `(a, t)` by `s` and `s²` and moves distance
  `log s`, so `d(o, γo) = 2 log‖γ‖ + O(1)` for the Cygan norm `‖(a, t)‖ = (|a|⁴ + t²)^{1/4}`
  (Kha26, §2.5), and the lattice points with `‖γ‖ ≤ r` number `≍ r⁴` (homogeneous dimension `4`).
  So `N(R) ≍ e^{2R}`, `δ_{Γ_p} = 2` and `k_p = 4`, while the Hirsch length of `Γ_p` is `3`: the rank is
  weighted.
- `k_p` depends only on the `Γ`-orbit of `p`: conjugate stabilizers have the same critical exponent.
- The normalization matters: multiplying the metric by `c` multiplies distances by `c` and divides
  every critical exponent by `c` (2.1), so with the metric scaled by `c` the cusp of `PSL₂(ℤ)` would
  get `2δ = 1/c` instead of `1`.
- Geometric finiteness is read on `Λ_Γ`, not on `∂X`. For a Schottky group `Γ ≤ PSL₂(ℝ)` of rank
  two, `Λ_Γ` is a Cantor set, and a point `p ∈ ∂ℍ² ∖ Λ_Γ` is not conical for the action on `∂ℍ²`: a
  sequence of distinct `γ_n` has a subsequence converging to one point `a` off one point `b ∈ Λ_Γ`,
  so `γ_n p` and `γ_n y`, for `y ∉ {p, b}`, have the same limit `a` (and a sequence with a constant
  subsequence fails, a homeomorphism being injective). Nor is `p` parabolic, its stabilizer being
  finite. So the action on `∂ℍ²` is not geometrically finite, while the action on `Λ_Γ` is: `Λ_Γ`
  is equivariantly homeomorphic to the boundary of the free group, every point of which is conical
  (CoarseGeometryOfGroupsDictionary §5.4, first Check). `Γ` has no parabolic fixed point, and
  `k_max = k_min = δ_Γ`.

### 2.4 Conformal densities and Patterson–Sullivan densities

Let `X` be a proper CAT(−1) metric space, so that `∂X` is a compact metrizable space (compact by
CATZeroSpacesPartII §12.2; metrizable as the Gromov boundary of a proper geodesic hyperbolic space,
GromovHyperbolicGroups §4.2, carried to the visual boundary by CATZeroSpacesPartII §12.3), and let a
group `Γ` act on `X` by isometries. For `s ≥ 0`, a
*`Γ`-invariant conformal density of dimension `s`* is a family `(ν_x)_{x ∈ X}` of nonzero finite Borel
measures on `∂X` (Mathlib `MeasureTheory.FiniteMeasure`) with `γ_*ν_x = ν_{γx}` for `γ ∈ Γ` and
`ν_y = e^{s β_ξ(x, y)} ν_x`, that is `dν_y/dν_x (ξ) = e^{s β_ξ(x, y)}` (Mathlib
`MeasureTheory.Measure.withDensity`, the density being continuous in `ξ` by 1.1), with the cocycle
of 1.1 (Rob03, §1B, p. 9, which takes nonzero densities; Kha26, §2.3, p. 8; Sul79, §1, p. 173).

Let `δ_Γ < ∞` (2.1). A *Patterson–Sullivan density* of `Γ` is a family obtained as follows (Sul79,
§1, pp. 175–176; Rob03, §1B, p. 10). Take `h = 1` if `P_Γ(δ_Γ, o) = ∞`; otherwise take a
nondecreasing continuous `h : [0, ∞) → [1, ∞)` of slow growth (for every `ε > 0`,
`h(r + u) ≤ e^{εu} h(r)` for all `u ≥ 0` and all large `r`) with
`Σ_γ h(d(o, γo)) e^{−δ_Γ d(o, γo)} = ∞`. Put `Q_s = Σ_γ h(d(o, γo)) e^{−s·d(o, γo)}` and, on the
compact space `X̄`,
`μ_{x,s} = Q_s⁻¹ Σ_γ h(d(x, γo)) e^{−s·d(x, γo)} δ_{γo}`, normalized by the series at the base point
`o` for every `x`. A Patterson–Sullivan density is a family `(ν_x)` such that, for some sequence
`s_n ↓ δ_Γ` and every `x`, `μ_{x,s_n}` converges weakly to `ν_x`, viewed on `X̄` through `∂X ⊆ X̄`.

API, proved here unless cited:

- *One point determines the density.* For a nonzero finite `ν_o` on `∂X`, the family
  `ν_x = e^{s β_ξ(o, x)} ν_o` is a conformal density of dimension `s`, by the cocycle identity (1.1),
  and every conformal density of dimension `s` has this form. It is `Γ`-invariant exactly when
  `γ_*ν_o = e^{s β_ξ(o, γo)} ν_o` for every `γ`. All `ν_x` have the same support.
- Positive multiples and sums of conformal densities of dimension `s` are conformal densities of
  dimension `s`.
- Cited, not proved here: if `Γ` is a discrete group of isometries with `Λ_Γ` infinite and
  `δ_Γ < ∞`, Patterson–Sullivan densities exist, and each is a `Γ`-invariant conformal density of
  dimension `δ_Γ` supported on `Λ_Γ` (HigherTeichmullerTheoryDictionary §5.1) (Sul79, §1, Theorem 1,
  p. 176, in `ℍ^{d+1}`; Rob03, §1B, Théorème 1.1, p. 10, in proper CAT(−1) spaces).

*Needs:* §§1.1 and 2.1; HigherTeichmullerTheoryDictionary §5.1; CATZeroSpacesPartII §§12.2 and 12.3;
GromovHyperbolicGroups §4.2; Mathlib `MeasureTheory.FiniteMeasure`, `MeasureTheory.Measure.withDensity`,
`MeasureTheory.Measure.map`; GeometricTopology §7.1 (for the first Check only).

**Checks.**

- In real hyperbolic space `ℍⁿ`, in the ball model of GeometricTopology §7.1 with base point `0`, let
  `ν_x` be the visual measure from `x`, the image of the normalized measure of the unit tangent sphere
  at `x` under the radial map to `∂ℍⁿ = S^{n−1}`. Then `dν_x = P(x, ξ) dν_0` with the Poisson kernel
  `P(x, ξ) = ((1 − |x|²)/|x − ξ|²)^{n−1} = e^{(n−1)β_ξ(0, x)}`; at `x = rξ` both sides are
  `((1 + r)/(1 − r))^{n−1}`, since `d(0, rξ) = log((1 + r)/(1 − r))`. So
  `P(y, ξ)/P(x, ξ) = e^{(n−1)β_ξ(x, y)}`, and the visual (harmonic) measures form a conformal density
  of dimension `n − 1`, invariant under every group of isometries.
- For the trivial group, a conformal density of dimension `0` is a constant family `ν_x = ν`.
- Sums need a common dimension: on `ℝ`, `e^{x}δ_{+∞}` and `e^{2x}δ_{+∞}` are conformal densities of
  dimensions `1` and `2`, and their sum `ν_x = (e^{x} + e^{2x})δ_{+∞}` is one of no dimension. The
  ratio `ν_y{+∞}/ν_0{+∞} = (e^y + e^{2y})/2` is `≈ 5.054` at `y = 1` and `≈ 30.994` at `y = 2`,
  while a dimension `t` would make them `e^t` and `e^{2t}`, the second the square `≈ 25.54` of the
  first.
- A density is determined by its value at one point: on `ℝ`, the conformal densities of dimension
  `s` for the trivial group are the families `ν_x = a e^{sx} δ_{+∞} + b e^{−sx} δ_{−∞}` with
  `a, b ≥ 0` not both `0`.
- The normalization by the series at the base point is needed: normalizing each `μ_{x,s}` by its
  own mass would give limits of mass `1` at every `x`, while the masses of a conformal density need
  not be constant (those of the visual density of the first Check are all `1`, those of the
  following density are not). For `PSL₂(ℤ)` acting on the upper half-space `ℍ³` with `o = (0, 1)`, the
  conformal density of dimension `1` with `ν_o = dξ/(π(1 + ξ²))` on `ℝ̂` (the visual density of the
  vertical plane over `ℝ`) has, at `x = (i, 1)`, `e^{β_ξ(o, x)} = (ξ² + 1)/(ξ² + 2)` for real `ξ`, so
  `ν_x(ℝ̂) = (1/π)∫ dξ/(ξ² + 2) = 1/√2`, not `1`.

### 2.5 Geodesic lines, the geodesic flow and Hopf coordinates

Let `X` be a proper CAT(−1) metric space. The *space of geodesic lines* `GX` is the set of isometries
`c : ℝ → X` with the compact-open topology (a subspace of Mathlib's `ContinuousMap ℝ X`). The
*geodesic flow* is `g^τ c = c(· + τ)`, the *flip* is `c ↦ c(−·)`, and isometries of `X` act by
composition. The ends `c⁺ = c(+∞)` and `c⁻ = c(−∞)` are the classes of the rays `t ↦ c(±t)`,
`t ≥ 0`; they are distinct (HigherTeichmullerTheoryDictionary §5.2). The *Hopf map* for a base point
`o` is `c ↦ (c⁺, c⁻, β_{c⁻}(c(0), o)) ∈ ∂²X × ℝ` (Rob03, §1C, pp. 11–12).

API, proved here unless cited:

- *Hopf coordinates.* The Hopf map is a bijection `GX → ∂²X × ℝ`, a homeomorphism (Rob03, §1C,
  p. 12). Route: distinct ideal points are joined by a geodesic line, unique up to reparametrization
  (1.3, from GromovHyperbolicGroups §4.1 and CATZeroSpaces §5.2), and the third coordinate fixes the
  parametrization, because `β_{c⁻}(c(τ), c(0)) = τ` (1.1). Continuity of the ends in the compact-open
  topology comes from the Gromov products of CoarseGeometryOfGroupsDictionary §3.2; continuity of the
  inverse from properness, by Arzelà–Ascoli and uniqueness of lines.
- *Flow and flip.* The flow acts by `(ξ, η, t) ↦ (ξ, η, t + τ)`. The flip exchanges the first two
  coordinates and acts on the third by an affine map of slope `−1`.
- *Change of base point and isometries.* The coordinates for `o′` are those for `o` with
  `β_{c⁻}(o, o′)` added to the third; an isometry `φ` acts by
  `(ξ, η, t) ↦ (φξ, φη, t + β_η(o, φ⁻¹o))`, with `η = c⁻`.
- *Riemannian case.* If `X` is a complete simply connected Riemannian manifold of sectional
  curvature at most `−1` (CAT(−1) by CATZeroSpacesPartII §6.5), then `c ↦ c′(0)` is a homeomorphism
  from `GX` onto the unit sphere bundle that carries the flow `g^τ` to the geodesic flow `φ^τ` of
  HyperbolicDynamicsAndThermodynamicFormalism §9.3: unit-speed geodesics of a Hadamard manifold are
  minimizing, and every geodesic line is one.

*Needs:* §§1.1 and 1.3; HigherTeichmullerTheoryDictionary §5.2; GromovHyperbolicGroups §4.1;
CATZeroSpaces §5.2; CoarseGeometryOfGroupsDictionary §3.2; CATZeroSpacesPartII §§6.5, 12.2 and 12.3;
HyperbolicDynamicsAndThermodynamicFormalism §9.3; Mathlib `ContinuousMap`, `Isometry`.

**Checks.**

- On `ℝ`, `GX` is two copies of `ℝ`, the lines `t ↦ a ± t`. With `o = 0` the line `t ↦ a + t` has
  coordinates `(+∞, −∞, a)`, since `β_{−∞}(a, 0) = a`, and the flow moves it to `(+∞, −∞, a + τ)`.
- In the upper half-plane with `o = i`, the line `c(t) = ie^{t + τ}` has `c⁺ = ∞`, `c⁻ = 0` and third
  coordinate `β_0(ie^τ, i) = τ`: along `z = iε`, `d(ie^τ, iε) − d(i, iε) = (τ − log ε) − (−log ε)`.
- The flip composed with itself is the identity, and it conjugates `g^τ` to `g^{−τ}`.

### 2.6 Product measures and the Bowen–Margulis–Sullivan measure

Let `X` be a proper CAT(−1) metric space, `Γ` a group acting by isometries, and `μ`, `ν` two
`Γ`-invariant conformal densities of dimensions `s` and `s′` (2.4). Define the measure `m_{μ,ν}` on
`GX` as the image under the inverse Hopf map (2.5) of
`dm_{μ,ν}(ξ, η, t) = e^{s β_ξ(o, π(c)) + s′ β_η(o, π(c))} dμ_o(ξ) dν_o(η) dt` on `∂²X × ℝ`, where `c`
is the line with coordinates `(ξ, η, t)` and `π(c) = c(0)` (Kha26, §2.3, (2.2), p. 8; Rob03, §1C,
p. 12, with the roles of the two ends exchanged); the density is continuous on `∂²X × ℝ`, by the
continuity of the cocycle (1.1) and of the inverse Hopf map (2.5). The *Bowen–Margulis–Sullivan measure* of a
discrete group `Γ` of isometries with a `Γ`-invariant conformal density `μ` of dimension `δ = δ_Γ`,
in the papers a Patterson–Sullivan density (2.4), is `m = m_{μ,μ}`, with density
`e^{δβ_{c⁺}(o, π(c)) + δβ_{c⁻}(o, π(c))}`.

For `Γ` discrete, the measure `m_Γ` on `GX/Γ` is the unique Radon measure with
`∫_{GX} f dm = ∫_{GX/Γ} (Σ_{γ ∈ Γ} f(γc)) dm_Γ([c])` for every compactly supported continuous
`f ≥ 0` on `GX` (Rob03, §1C, p. 13, through fundamental domains). Route: `Γ` acts properly
discontinuously on the locally compact second countable space `GX`; the average
`f ↦ Σ_γ f(γ·)` maps the compactly supported continuous functions on `GX` onto those on `GX/Γ`, and
two functions with the same average have the same integral by `Γ`-invariance of `m`, so Mathlib's
`RealRMK.rieszMeasure` applies. When `m_Γ` is finite and nonzero, the normalized Bowen–Margulis–Sullivan measure
is `m_Γ/m_Γ(GX/Γ)`. For a rank-one symmetric space `X` and torsion-free `Γ`, `GX/Γ` is the unit sphere
bundle of `X/Γ` (2.5).

API, proved here unless cited:

- `m_{μ,ν}` does not depend on `o`: `dμ_{o′} = e^{sβ_ξ(o, o′)} dμ_o` and the cocycle identity cancel
  the change of base point and of third coordinate.
- `m_{μ,ν}` is `Γ`-invariant and locally finite.
- *Flow.* `(g^τ)_* m_{μ,ν} = e^{(s′ − s)τ} m_{μ,ν}`: along the flow `β_{c⁺}(o, c(τ))` increases by `τ`
  and `β_{c⁻}(o, c(τ))` decreases by `τ`. So `m_{μ,ν}` is flow invariant when `s = s′`, in
  particular for the Bowen–Margulis–Sullivan measure, and, when `m_{μ,ν} ≠ 0`, only then.
- *Flip.* The flip carries `m_{μ,ν}` to `m_{ν,μ}` (Rob03, §1C, p. 12).
- Cited, not proved here: for a non-elementary geometrically finite discrete group of isometries
  of real hyperbolic space (2.3), `m_Γ` is finite, has full support on the nonwandering set, and its
  normalization is the unique measure of maximal entropy of the geodesic flow (Kha26, §2.3, p. 8,
  which states it for real hyperbolic space under its standing hypothesis, end of §2.1, that `Γ`
  is non-elementary and geometrically finite). Sullivan's construction of the invariant measure from
  an invariant conformal density is Sul79, §4, Proposition 11 and Corollary 12. For `Γ` cocompact and
  torsion-free in `Isom(ℍⁿ)`, the normalized measure `m_Γ/m_Γ(GX/Γ)`, on the unit sphere bundle of
  the compact manifold `ℍⁿ/Γ` (2.5), is the Bowen–Margulis measure of
  HyperbolicDynamicsAndThermodynamicFormalism §10.4.

*Needs:* §§1.1, 2.4 and 2.5; CoarseGeometryOfGroupsDictionary §2.2; Mathlib
`MeasureTheory.Measure.map`, `MeasureTheory.Measure.prod`, `MeasureTheory.Measure.withDensity`,
`RealRMK.rieszMeasure`; §2.3 (for the fourth Check only); HyperbolicDynamicsAndThermodynamicFormalism
§10.4 (for the cited item only).

**Checks.**

- Independence of `o`: with `dμ_{o′}(ξ) = e^{δβ_ξ(o, o′)} dμ_o(ξ)` and
  `β_ξ(o′, p) = β_ξ(o′, o) + β_ξ(o, p)`, the density for `o′` times `dμ_{o′} dμ_{o′}` equals the
  density for `o` times `dμ_o dμ_o`, since `β_ξ(o′, o) + β_ξ(o, o′) = 0`.
- The geodesic flow acts in Hopf coordinates by `t ↦ t + τ`, which preserves the
  Bowen–Margulis–Sullivan density, and the flip exchanges `c⁺` and `c⁻` and preserves `m`.
- On `ℝ` (CAT(−1)), let `μ_x = e^{s₁x}δ_{+∞}` and `ν_x = e^{−s₂x}δ_{−∞}`, of dimensions `s₁` and
  `s₂`. On the lines `t ↦ a + t` (coordinates `(+∞, −∞, a)`) the measure `m_{μ,ν}` is
  `e^{(s₁ − s₂)a} da`, and the flow by `τ` carries it to `e^{(s₂ − s₁)τ}` times itself, as the flow item
  predicts; for `s₁ ≠ s₂` it is not flow invariant.
- The non-elementary hypothesis of the cited remark is needed. For `Γ = ⟨z ↦ z + 1⟩` on `ℍ²`,
  `δ_Γ = 1/2` (2.3, first Check). Let `ν` be a `Γ`-invariant conformal density of dimension `1/2`
  and `o = i`. Since `e^{β_ξ(i, i + 1)} = (1 + ξ²)/(1 + (ξ − 1)²)` for real `ξ` (the ratio of the
  Poisson kernels `Im z/|z − ξ|²` of the upper half-plane at `i + 1` and `i`, as in the first Check
  of 2.4), `(1 + ξ²)^{1/2}` times the restriction of `ν_o` to `ℝ` is invariant under `ξ ↦ ξ + 1`;
  if it were nonzero it would give every `[n, n + 1)` the same positive mass, and `ν_o(ℝ)` would be
  infinite. So `ν_o` is carried by `{∞}`, `ν_o × ν_o` by `(∞, ∞) ∉ ∂²X`, and `m = 0`: there is
  nothing to normalize.
- The condition `m_{μ,ν} ≠ 0` of the flow item is needed. On `ℍ²` with `o = i`, let `μ_x = δ_∞` and
  `ν_x = e^{β_∞(i, x)} δ_∞ = (Im x) δ_∞` (1.1, second Check): conformal densities of dimensions `0`
  and `1`, invariant under the trivial group and under `⟨z ↦ z + 1⟩`, since `Im(x + 1) = Im x`.
  Then `μ_o × ν_o` is the Dirac mass at `(∞, ∞) ∉ ∂²X`, so `m_{μ,ν} = 0`, which is flow invariant
  although `0 ≠ 1`.

### Examples

`ℝ` as a CAT(−1) space with its two ends; the upper half-plane and its lines; the free group on its
Cayley tree; parabolic, hyperbolic and finite groups; cusps of `PSL₂(ℤ)` and Heisenberg cusps of
`H²_ℂ`; visual measures of `ℍⁿ`.

### Dependencies

2.1 uses CoarseGeometryOfGroupsDictionary §2.2. 2.2 uses 1.2 and 1.3, and also
HigherTeichmullerTheoryDictionary §5.1, CATZeroSpacesPartII §12.3, CoarseGeometryOfGroupsDictionary
§2.2 and FuchsianOrbifoldsPartII §§0.1 and 0.2. 2.3 uses 2.1, and also
CoarseGeometryOfGroupsDictionary §5.3, RealSemisimpleLieGroups §§5.3, 5.5 and 5.6 and
CATZeroSpacesPartII §§6.5 and 12.2; its cited item and its fifth Check use 2.2 and
CoarseGeometryOfGroupsDictionary §5.4, and its other Checks GeometricTopology §7.1,
RealSemisimpleLieGroups §5.7 and BallQuotientsAndComplexHyperbolicLattices §1.5. 2.4 uses 1.1 and
2.1, and also HigherTeichmullerTheoryDictionary §5.1, CATZeroSpacesPartII §§12.2 and 12.3 and
GromovHyperbolicGroups §4.2. 2.5 uses 1.1 and 1.3,
and also HigherTeichmullerTheoryDictionary §5.2, GromovHyperbolicGroups §4.1, CATZeroSpaces §5.2,
CoarseGeometryOfGroupsDictionary §3.2, CATZeroSpacesPartII §§6.5, 12.2 and 12.3 and
HyperbolicDynamicsAndThermodynamicFormalism §9.3. 2.6 uses 1.1, 2.4 and 2.5, and also
CoarseGeometryOfGroupsDictionary §2.2; its fourth Check uses 2.3, and its cited item
HyperbolicDynamicsAndThermodynamicFormalism §10.4.

## Layer 3: proximality and asymptotic cones in reductive groups

### 3.1 Proximal elements

*Matrices.* Let `K` be `ℝ` or `ℂ` with the usual absolute value, or a field complete for a
nonarchimedean absolute value (a local field in the papers), `K̄` an algebraic closure with the
unique extension of the absolute value: the modulus on `ℂ` when `K` is `ℝ` or `ℂ`, and Mathlib's
`spectralNorm` when `K` is nonarchimedean (`IsUltrametricDist K`). Mathlib's `spectralNorm` is not
the modulus over `ℝ`: it takes the value `max(2^{1/2}, 2) = 2` at `1 + i`, from the coefficients of
`X² − 2X + 2`, against `|1 + i| = √2`. Let `V = K^d`. For `g ∈ GL_d(K)`, the *eigenvalue moduli*
`|λ₁(g)| ≥ ⋯ ≥ |λ_d(g)|` are the absolute values of the roots in `K̄` of the characteristic
polynomial (Mathlib `Matrix.charpoly`, `Polynomial.roots`), with multiplicity, in non-increasing
order. For `1 ≤ i ≤ d − 1`, `g` is
*`i`-proximal* if `|λ_i(g)| > |λ_{i+1}(g)|`, *proximal* if it is `1`-proximal (for `d = 1`, where
there is no second modulus, every `g` is proximal), and *`θ`-proximal*, for
`θ ⊆ {1, …, d − 1}`, if it is `i`-proximal for every `i ∈ θ`. A subgroup of `GL_d(K)`, or a
representation through its image, is (`i`-, `θ`-)proximal if it contains a (`i`-, `θ`-)proximal
element (Tso26, §2, p. 3; Qui02, §II.1.1).

*Attracting fixed points.* A point `ξ` of a topological space `Y` is an *attracting fixed point* of
a homeomorphism `g` if `gξ = ξ` and `ξ` has a neighbourhood `U` such that for every neighbourhood
`U′` of `ξ`, `gⁿ(U) ⊆ U′` for all large `n` (uniform convergence on `U`). No compactness is asked:
`ℙ(V)` is not compact over a complete field that is not locally compact, such as `ℂ_p`. On `ℙ(V)`
over `ℝ`, the flag manifold `G/P_{α₁}` of `SL_d(ℝ)`, this notion agrees with that of
HigherTeichmullerTheoryDictionary §4.2, where the derivative at the fixed point has spectral radius
`< 1`: at an eigenline `[v]` with eigenvalue `λ_v`, the derivative acts on
`T_{[v]}ℙ(V) ≅ Hom(ℝv, V/ℝv)` with eigenvalues `λ_j/λ_v`, `λ_j` running over the other `d − 1`
eigenvalues with multiplicity, so its spectral radius is `< 1` exactly when `g` is proximal and
`[v] = V⁺_g`, which is the characterization of the fourth item below.

*Real reductive groups.* Let `G` be as in the Conventions and `Θ ⊆ Π`. An element `g ∈ G` is
*`Θ`-proximal* (`P_Θ`-proximal) if it has an attracting fixed point on the flag manifold `G/P_Θ`
(HigherTeichmullerTheoryDictionary §3.1; Qui02, §II.2.6).

API, proved here unless cited:

- Let `V⁺_g` be the subspace of `V` that becomes, over `K̄`, the sum of the generalized eigenspaces
  of `g` for the eigenvalues of modulus `|λ₁(g)|`: it is the kernel of `f(g)`, where `f` is the
  product, with multiplicities, of the irreducible factors over `K` of the characteristic polynomial
  whose roots have modulus `|λ₁(g)|` (the roots of an irreducible factor are conjugate over `K`, so
  they have one modulus, by uniqueness of the extension). Then `g` is proximal exactly when
  `dim V⁺_g = 1`, that is, when there is a unique eigenvalue of maximal modulus and it is a simple
  root; that eigenvalue lies in `K`. Route for the last point: its conjugates over `K` have the same
  absolute value (uniqueness of the extension), so it is fixed by every automorphism of `K̄` over `K`,
  and a simple root fixed by all automorphisms lies in `K`.
- `g` is `i`-proximal exactly when `Λ^i g` (Mathlib `exteriorPower.map`) is proximal: the eigenvalues
  of `Λ^i g` are the products of `i` eigenvalues of `g` over `i`-element sets of indices, and the
  largest modulus `|λ₁ ⋯ λ_i|` is attained once exactly when `|λ_i| > |λ_{i+1}|`.
- `i`-proximality is invariant under conjugation, nonzero scalars and positive powers, and `g` is
  `i`-proximal exactly when `g⁻¹` is `(d − i)`-proximal, since `|λ_j(g⁻¹)| = 1/|λ_{d+1−j}(g)|`.
- If the absolute value of `K` is nontrivial, `g` is proximal exactly when it has an attracting fixed
  point in the projective space `ℙ(V)` (Mathlib `Projectivization`), and that point is `V⁺_g`
  (Qui02, §II.1.1). Route: if `|λ₁| > |λ₂|`, write `V = V⁺_g ⊕ V^<_g`, the sum of `V⁺_g` and the
  `g`-stable complement; on the complement of a neighbourhood of `ℙ(V^<_g)`, `gⁿ` converges uniformly
  to `[V⁺_g]`, since every eigenvalue of `g` on `V^<_g` has modulus less than `|λ₁|`, so that the
  norm of `gⁿ` on `V^<_g` is `o(|λ₁|ⁿ)` (Gelfand's formula for Mathlib's `spectralRadius` over `ℂ`,
  after extending scalars from `ℝ`; when `K` is nonarchimedean, the decomposition into generalized
  eigenspaces over `K̄`, Mathlib's `Module.End.iSup_maxGenEigenspace_eq_top`, which is defined over
  the finite extension of `K` generated by the eigenvalues: on the generalized eigenspace of `λ`,
  `gⁿ = Σ_k C(n, k) λ^{n−k} Nᵏ` with `N` nilpotent and binomial coefficients of absolute value at
  most `1`, so its norm is at most a constant times `|λ|ⁿ`). Conversely, an attracting fixed point
  is an eigenline `[v]`; if `|λ_v| < |λ₁|`, points `[v + εw]` with `w` in `V⁺_g` leave every small
  neighbourhood under `gⁿ`. If
  `|λ_v| = |λ₁|` and `dim V⁺_g ≥ 2`, then `[v] ∈ ℙ(V⁺_g)`, and it suffices that no neighbourhood of
  `[v]` in `ℙ(V⁺_g)` converges uniformly. Over a nonarchimedean `K`, `gⁿ` and `g⁻ⁿ` have norms at
  most `C|λ₁|^{±n}` on `V⁺_g` (over a splitting field the unipotent part contributes binomial
  coefficients, of absolute value at most `1`), so the powers of `g` are uniformly bi-Lipschitz for
  the projective metric of `ℙ(V⁺_g)`, which has no isolated point, and shrink no neighbourhood of
  `[v]`. Over `ℝ` or `ℂ` the norms carry a factor polynomial in `n`, and a polynomial bound does not
  suffice; take instead a `g`-stable `P ⊆ V⁺_g` containing `v` with `P/Kv` of dimension `1`, or `2`
  over `ℝ` for a pair of non-real eigenvalues. When `g` is semisimple on `P`, it acts, up to a
  scalar, in the chart `[v + y]` of `ℙ(P)` with `y` in a `g`-stable complement of `Kv`, by `y ↦ ζy`
  with `|ζ| = 1` or by a rotation of the plane of `y`, keeping `|y|`, so that `gⁿ[v + y]` never
  approaches `[v]` for `y ≠ 0`; otherwise it acts on `ℙ(P)` as the unipotent of the unipotent Check
  below, where `gⁿ[−n : 1] = [0 : 1]` while `[−n : 1]` tends to `[v] = [1 : 0]`.
- Cited, not proved here: for `G` connected with semisimple Lie algebra, `g` is `Θ`-proximal exactly
  when `α(λ(g)) > 0` for every `α ∈ Θ`, where `λ` is the Jordan projection of
  RealSemisimpleLieGroups §2.6 (Qui02, §II.2.4 and §II.2.6). For `SL_d(ℝ)` with the
  standard data, `α_i(λ(g)) = log|λ_i(g)| − log|λ_{i+1}(g)|` and `G/P_{α_i}` is the Grassmannian of
  `i`-planes, so `{α_i}`-proximality is `i`-proximality.

*Needs:* RealSemisimpleLieGroups §§2.6 and 4.4; HigherTeichmullerTheoryDictionary §3.1; Mathlib
`spectralNorm` (nonarchimedean `K`) and the norm of `ℂ` (for `K = ℝ` or `ℂ`), `Matrix.charpoly`,
`Polynomial.roots`, `exteriorPower.map`, `Projectivization`, `spectralRadius`,
`Module.End.iSup_maxGenEigenspace_eq_top`;
HigherTeichmullerTheoryDictionary §4.2 (for the comparison of attracting fixed points only).

**Checks.**

- `diag(2, 1, 1/2) ∈ SL₃(ℝ)` is proximal and `2`-proximal; `diag(2, 2, 1/4)` is `2`-proximal but not
  proximal; a rotation of `ℝ²` by an angle not in `πℤ` has two eigenvalues of modulus `1` and is not
  proximal.
- The moduli over `ℝ` are those of `ℂ`: the block matrix `diag(3/2) ⊕ [[1, −1], [1, 1]] ∈ GL₃(ℝ)`
  has eigenvalues `3/2` and `1 ± i`, moduli `3/2 > √2 = √2`, and is proximal. Reading the moduli with
  Mathlib's `spectralNorm ℝ` would give `2, 2, 3/2`, and the matrix would not be proximal.
- `Λ² diag(2, 2, 1/4)` has eigenvalues `4, 1/2, 1/2`, hence is proximal, as the exterior-power item
  requires.
- For `SL_d(ℝ)`, `g` is `i`-proximal exactly when the `i`-th coordinate of its Jordan projection
  exceeds the `(i + 1)`-th. For `diag(2, 1)`, the line `ℝe₁` attracts under `gⁿ` every line other
  than `ℝe₂`: `[x : y] ↦ [2ⁿx : y]`.
- Over `ℚ_p`, `diag(p, 1)` has eigenvalue moduli `1 > 1/p`, so it is proximal with attracting line
  `ℚ_p e₂`, the eigenline of `1`: the order of the moduli is that of `|·|_p`, not that of the real
  numbers `p > 1`.
- The uniformity in the definition of attracting fixed point is needed: the unipotent
  `u = [[1, 1], [0, 1]]` is not proximal, yet `uⁿ[x : y] = [x + ny : y]` tends to `[1 : 0]` for every
  line. The convergence is not uniform near `[1 : 0]`: `uⁿ[−n : 1] = [0 : 1]`.
- The nontrivial absolute value of the attracting-fixed-point item is needed: for the trivial
  absolute value on `ℚ`, complete and nonarchimedean, `ℙ(ℚ²)` is discrete, so the fixed point `[e₁]`
  of `diag(2, 1)` is attracting with `U = {[e₁]}`, while both eigenvalue moduli are `1` and
  `diag(2, 1)` is not proximal.

### 3.2 The limit cone

Let `G` be as in the Conventions with Cartan projection `μ`. For a subset `S ⊆ G`, in particular a
discrete subgroup, the *limit cone* `L_S ⊆ 𝔞̄⁺` is the asymptotic cone of `μ(S)`: the set of limits
`lim t_i μ(γ_i)` with `t_i → 0⁺` and `γ_i ∈ S` (LWW26, §1, the display before Theorem 1.4; Qui02,
§II.2.7, the asymptotic cone).

API, proved here unless cited:

- `L_S` is a closed cone in `𝔞̄⁺` (asymptotic cones of subsets of a finite-dimensional normed space
  are closed cones), and for nonempty `S`, `L_S = {0}` exactly when `μ(S)` is bounded (`L_∅ = ∅`);
  for a discrete subgroup `Γ`, `μ` is proper on `Γ` (`‖μ(γ)‖ = d(o, γo)` and RealSemisimpleLieGroups
  §5.6), so `L_Γ = {0}` exactly when `Γ` is finite.
- For a subgroup `Γ`, `L_Γ` is invariant under `ι`, since `μ(γ⁻¹) = ι(μ(γ))`
  (HigherTeichmullerTheoryDictionary §3.2).
- Cited, not proved here: for `G` in the class of GGKW17, a finite union of connected components of
  the real points of an algebraic group whose adjoint action is by inner automorphisms (GGKW17,
  §2.2, p. 14), `L_{gΓg⁻¹} = L_Γ` for `g ∈ G`, since `‖μ(gγg⁻¹) − μ(γ)‖ ≤ 2‖μ(g)‖` by
  `‖μ(g₁g₂g₃) − μ(g₂)‖ ≤ ‖μ(g₁)‖ + ‖μ(g₃)‖` and `‖μ(g⁻¹)‖ = ‖μ(g)‖` (GGKW17, Fact 2.18 (3) and
  (1), p. 17); part (3) follows from the bound `‖μ(g₁g₂) − μ(g₁)‖ ≤ ‖μ(g₂)‖` of part (2), which
  HigherTeichmullerTheoryDictionary §3.2 cites for that class.
- For `G` connected with semisimple Lie algebra, the ray through the Jordan projection `λ(γ)` lies in
  `L_Γ` for every `γ ∈ Γ`, because `λ(γ) = lim μ(γⁿ)/n` (RealSemisimpleLieGroups §5.9, with the
  Jordan projection `λ` of RealSemisimpleLieGroups §2.6; Qui02, §II.2.5, the spectral radius
  formula, for the real points of connected reductive groups).
- Cited, not proved here: for `Γ` Zariski dense in the real points of a connected semisimple
  algebraic group, `L_Γ` is the closed cone spanned by `λ(Γ)`, Benoist's original limit cone, and it
  is convex with nonempty interior (Qui02, §II.2.7, Théorème II.2.6).

*Needs:* HigherTeichmullerTheoryDictionary §3.2; RealSemisimpleLieGroups §§2.6, 5.5, 5.6 and 5.9.

**Checks.**

- `L_Γ = {0}` for finite `Γ`, and `L_∅ = ∅`: the empty set has no asymptotic cone points, so
  nonemptiness is needed in the characterization of `L_S = {0}`. In `SL₂(ℝ)`, where `𝔞̄⁺` is a ray,
  every infinite discrete `Γ` has `μ(Γ)` unbounded, since `K exp(B_R) K` is compact, so `L_Γ` is the
  whole ray.
- For `Γ = ⟨diag(e, 1, e⁻¹)⟩ ⊂ SL₃(ℝ)`, `μ(γⁿ) = |n|(1, 0, −1)`, so `L_Γ` is the ray through
  `(1, 0, −1)`.
- `L_Γ` is `ι`-invariant: for `SL₃(ℝ)`, `ι(a₁, a₂, a₃) = (−a₃, −a₂, −a₁)` fixes `(1, 0, −1)`.

### 3.3 The growth indicator function

Let `G` be as in the Conventions, `Γ ≤ G` a discrete subgroup and `‖·‖` a norm on `𝔞`. For an open
cone `C ⊆ 𝔞`, let `τ_C = inf {s ∈ ℝ : Σ_{γ ∈ Γ, μ(γ) ∈ C} e^{−s‖μ(γ)‖} < ∞} ∈ [−∞, ∞]` be the abscissa
of convergence. Quint's *growth indicator function* is `ψ_Γ(u) = ‖u‖ · inf_{C ∋ u} τ_C`, the infimum
over open cones containing `u`, for `u ≠ 0`, and `ψ_Γ(0) = 0` (LWW26, §2.2, p. 9; Qui02, §III.1.2).
It takes values in `[−∞, ∞)`, since every `τ_C` is at most the abscissa of convergence of the series
over all of `Γ`, which is less than `∞`: `K` is compact, so `Γ` acts properly discontinuously on `G/K`; as
`‖μ(γ)‖` is at least a constant `c > 0` times `d(o, γ·o)`, the number of `γ` with `‖μ(γ)‖ ≤ R` is at
most a constant times the volume of a ball of radius `R/c + 1` in `G/K`, which grows at most
exponentially in `R` because `G/K` is a homogeneous Riemannian manifold, so its Ricci curvature is
bounded below.

API, proved here:

- `ψ_Γ(tu) = tψ_Γ(u)` for `t > 0`, because cones are invariant under positive scaling.
- `ψ_Γ = −∞` outside `L_Γ` (3.2) and `ψ_Γ ≥ 0` on `L_Γ ∖ {0}`: every open cone around a point of
  `L_Γ ∖ {0}` contains infinitely many `μ(γ)`, so its series diverges for `s < 0`. Hence
  `{ψ_Γ > −∞} = L_Γ` (LWW26, §2.2).
- `ψ_Γ` is upper semicontinuous on `𝔞 ∖ {0}`: if `u ∈ C`, then `ψ_Γ(u′) ≤ ‖u′‖τ_C` for `u′ ∈ C`.
  At `0` it is upper semicontinuous because `ψ_Γ` is bounded above on the unit sphere, by the
  abscissa of convergence of the series over all of `Γ`, and `ψ_Γ(u′) = ‖u′‖ψ_Γ(u′/‖u′‖)`; for
  semisimple `G` the cited bound `ψ_Γ ≤ 2ρ` below bounds it too.
- `ψ_Γ` does not depend on the norm: as `C` shrinks to the ray of `u`, the ratio of two norms on
  `μ(γ) ∈ C` tends to their ratio at `u`.
- Cited, not proved here: for `G` semisimple, `ψ_Γ ≤ 2ρ`, with `ρ` the half sum of the positive
  restricted roots counted with multiplicity, so `ψ_Γ` takes values in `[−∞, ∞)` (LWW26, §2.2,
  p. 9; Qui02, Théorème IV.2.2, for Zariski dense `Γ`, where Quint's `ρ` is the sum of the positive
  roots counted with multiplicity, the `2ρ` here).

*Needs:* §3.2, and §2.1 (for the third Check only); HigherTeichmullerTheoryDictionary §3.2;
RealSemisimpleLieGroups §§5.5 and 5.6.

**Checks.**

- `ψ_Γ` is positively homogeneous, and for finite `Γ` every `τ_C` is `−∞`, so `ψ_Γ = −∞` off `0`.
- `ψ_Γ = −∞` outside the limit cone: for `u ∉ L_Γ` there is an open cone `C ∋ u` whose closure
  meets `L_Γ` only at `0`, and `C` contains finitely many `μ(γ)`, since infinitely many would give a
  nonzero limit point of `μ(γ)/‖μ(γ)‖` in `C̄ ∩ L_Γ`.
- In real rank one, for infinite discrete `Γ` and the norm of RealSemisimpleLieGroups §5.5, every open
  cone containing `u ∈ 𝔞̄⁺ ∖ {0}` contains all `μ(γ) ≠ 0`, and `‖μ(γ)‖ = d(o, γo)`, so
  `ψ_Γ(u) = δ_Γ‖u‖`, with `δ_Γ` the critical exponent (2.1) of `Γ` acting on `G/K` with its Killing
  metric; on the other half of `𝔞`, `ψ_Γ = −∞`.

### Examples

`SL₂(ℝ)`, `SL₃(ℝ)` and diagonal subgroups; matrices over `ℝ` and `ℚ_p`; rotations and unipotent
matrices as non-examples.

### Dependencies

3.1 uses RealSemisimpleLieGroups §§2.6 and 4.4 and HigherTeichmullerTheoryDictionary §3.1, and
HigherTeichmullerTheoryDictionary §4.2 for the comparison of attracting fixed points. 3.2 uses
HigherTeichmullerTheoryDictionary §3.2 and RealSemisimpleLieGroups §§2.6, 5.5, 5.6 and 5.9. 3.3
uses 3.2, and 2.1 in its third Check. It also uses HigherTeichmullerTheoryDictionary §3.2 and
RealSemisimpleLieGroups §§5.5 and 5.6.

## Layer 4: random subgroups and conjugate limits

### 4.1 Invariant random subgroups

Let `G` be a locally compact Hausdorff group and `Sub(G)` its space of closed subgroups with the
Chabauty topology (Conventions). An *invariant random subgroup* of `G` is a Borel probability measure
`ν` on `Sub(G)` (Mathlib `MeasureTheory.ProbabilityMeasure`) with `(c_g)_*ν = ν` for every `g ∈ G`
(Gel18, Definition 2.1, p. 4; AGV14, Definition 2, for countable groups; FG23, §2.3). It is
*discrete* if `ν`-almost every closed subgroup is discrete.

API, proved here unless cited:

- The Dirac mass `δ_N` at a closed normal subgroup `N` is an invariant random subgroup (Gel18, §2.1
  item (1), p. 4). Invariant random subgroups form a convex set, closed for the weak-* topology.
- If `G` is first countable, with a countable basis `(U_n)` of neighbourhoods of `1`, the discrete
  subgroups form the Borel set `⋃_n {H : H ∩ U_n = {1}}`, each set closed (LatticesInLieGroups §2.2);
  for a Lie group the set is open (FG23, §2.3).
- If `G` is discrete, the Chabauty topology is that of pointwise convergence of indicator functions
  (LatticesInLieGroups §2.2).

*Needs:* LatticesInLieGroups §2.2; Mathlib `ClosedSubgroup`, `MeasureTheory.ProbabilityMeasure`,
`MeasureTheory.Measure.map`.

**Checks.**

- Dirac masses `δ_N` at closed normal subgroups are invariant random subgroups, and for abelian `G`
  every conjugation is trivial, so every Borel probability measure on `Sub(G)` is one.
- `Sub(ℝ) = {0} ∪ {aℤ : a > 0} ∪ {ℝ}`, with `aℤ → ℝ` as `a → 0` and `aℤ → {0}` as `a → ∞`, a compact
  interval homeomorphic to `[0, ∞]` (LatticesInLieGroups §2.2).
- For a finite group the Chabauty topology is discrete, and the invariant random subgroups are the
  probability measures on the set of subgroups that are constant on conjugacy classes.

### 4.2 The invariant random subgroup of a closed subgroup of finite covolume

Let `G` be a locally compact Hausdorff group, `Λ ≤ G` a closed subgroup and `m` a `G`-invariant
Borel probability measure on `G/Λ`. The *invariant random subgroup of `Λ`* is `ν_Λ = φ_*m` for
`φ(gΛ) = gΛg⁻¹ ∈ Sub(G)` (Gel18, §2.1 item (2), p. 4; FG23, Theorem 1.9 and the sentence after it).
When `G` is second countable and `Λ` has finite covolume (LatticesInLieGroups §1.1), for instance a
lattice (Tau Ceti `Subgroup.IsLattice`; ProbabilisticAndMetricNumberTheory §4.9a), `m` is unique
(LatticesInLieGroups §1.1), and so is `ν_Λ`. For a closed subgroup `H ≤ G` and `Λ` with an invariant
probability on `H/Λ`, `ν_Λ` is formed in `Sub(H)` and pushed to `Sub(G)` by the inclusion, which is
continuous: the subbasic sets of `Sub(G)` pull back to those of `Sub(H)`, since a compact set of `G`
meets `H` in a compact set.

API, proved here:

- `φ` is well defined, since `gλΛ(gλ)⁻¹ = gΛg⁻¹`, and continuous, since conjugation is continuous
  (LatticesInLieGroups §2.2) and `G → G/Λ` is open; `ν_Λ` is an invariant random subgroup (4.1),
  because `φ(gx) = c_g(φ(x))` and `m` is invariant. When `m` has full support, as it has for second
  countable `G` (LatticesInLieGroups §1.1), the support of `ν_Λ` is the closure of the conjugacy
  class of `Λ`.
- When the invariant probability is unique, `ν_{gΛg⁻¹} = ν_Λ` for `g ∈ G`: `xgΛg⁻¹ ↦ xgΛ` is a
  homeomorphism `G/gΛg⁻¹ → G/Λ` intertwining the `G`-actions, so it carries the invariant probability
  to the invariant probability, and `φ` is carried to `φ`.
- When `m` has full support, `ν_Λ = δ_Λ` exactly when `Λ` is normal in `G`.
- For `Λ ≤ H ≤ G` as above, `ν_Λ` is invariant under conjugation by `H` (the first item, in
  `Sub(H)`) and by the centralizer `Z_G(H)`, which fixes every subgroup of `H`. So it is invariant
  under `H·Z_G(H)`, and it is an invariant random subgroup of `G` when `G = H·Z_G(H)`, for instance
  when `H` is a direct factor, as for the normal semisimple factor of a connected centre-free
  semisimple Lie group in FG23, Theorem 1.9.

*Needs:* §4.1; LatticesInLieGroups §§1.1 and 2.2; ProbabilisticAndMetricNumberTheory §4.9a; Tau Ceti
`Subgroup.IsLattice`; Mathlib `MeasureTheory.Measure.map`.

**Checks.**

- For `Λ` normal in `G`, for instance `ℤⁿ` in `ℝⁿ`, `ν_Λ = δ_Λ`; for the trivial factor `H = {1}`,
  `Λ = {1}` and `ν_Λ = δ_{1}`.
- `ν_Λ` is well defined and invariant: `hΛh⁻¹` depends only on `hΛ`, and the measure on `G/Λ` is
  invariant under left translation.
- `ν_Λ` determines `Λ` only up to conjugacy: for `Λ = SL₂(ℤ)` in `G = SL₂(ℝ)` and `g = diag(2, 1/2)`,
  `gΛg⁻¹` consists of the matrices `[[a, 4b], [c/4, d]]` with `[[a, b], [c, d]] ∈ SL₂(ℤ)` and
  contains `[[1, 0], [1/4, 1]] ∉ Λ`, so `gΛg⁻¹ ≠ Λ` are two points of `Sub(G)` with the same law.
- `SL₂(ℤ)` is a lattice of `SL₂(ℝ)` that is not normal, so `ν_{SL₂(ℤ)}` is not a Dirac mass: its
  support, the closure of the conjugacy class, has more than one point.

### 4.3 Stationary random subgroups

Let `G` be a locally compact Hausdorff group and `μ` a Borel probability measure on `G`. A
*`μ`-stationary random subgroup* is a Borel probability measure `ν` on `Sub(G)` with `ν = μ ∗ ν` for
the conjugation action, that is,
`∫ f dν = ∫_G ∫_{Sub(G)} f(gHg⁻¹) dν(H) dμ(g)` for every continuous `f : Sub(G) → ℝ`; the inner
integral is continuous in `g`, because conjugation is jointly continuous and `Sub(G)` is compact
(GL23, §1, p. 2; FG23, §§1.3–1.4 and §2.3). It is *discrete* if `ν`-almost every closed subgroup is
discrete. Invariance under every conjugation is not required.

API, proved here:

- For second countable `G`, `Sub(G)` is compact metrizable (LatticesInLieGroups §2.2), and
  stationarity is the equality of measures `ν = ∫ (c_g)_*ν dμ(g)` on Borel sets.
- Every invariant random subgroup is `μ`-stationary for every `μ`.
- The `μ`-stationary measures form a convex weak-* closed set, the fixed points of `ν ↦ μ ∗ ν`,
  which is weak-* continuous; on second countable `G` the discrete ones form a convex set.
- For `μ = δ_g`, the stationary measures are those invariant under `c_g`.

*Needs:* §4.1; LatticesInLieGroups §2.2; Mathlib `MeasureTheory.ProbabilityMeasure`.

**Checks.**

- Every discrete invariant random subgroup is a discrete `μ`-stationary random subgroup for every `μ`.
- For `μ = δ_g` the stationary measures are those invariant under conjugation by `g`. In `SL₂(ℝ)`
  with `g = diag(2, 1/2)`, `δ_{⟨g⟩}` is a discrete `δ_g`-stationary random subgroup, since `g`
  normalizes `⟨g⟩`, and it is not invariant, since `⟨g⟩` is not normal.
- Closedness at work: in `SL₂(ℝ)` with `g = diag(2, 1/2)` and `μ = δ_g`, the conjugates
  `gᵏ SL₂(ℤ) g⁻ᵏ`, the matrices `[[a, 4ᵏb], [4⁻ᵏc, d]]` with `[[a, b], [c, d]] ∈ SL₂(ℤ)`, tend in
  `Sub(G)` to `U⁻ = {±[[1, 0], [t, 1]] : t ∈ ℝ}` as `k → ∞` and to `U⁺ = {±[[1, t], [0, 1]] : t ∈ ℝ}`
  as `k → −∞`. The averages `ν_N = (2N + 1)⁻¹ Σ_{|k| ≤ N} δ_{gᵏ SL₂(ℤ) g⁻ᵏ}` are not stationary, but
  `(c_g)_*ν_N − ν_N` has total variation at most `2/(2N + 1)`, and `ν_N` tends to
  `(δ_{U⁻} + δ_{U⁺})/2`, which is `δ_g`-stationary, `g` normalizing `U⁻` and `U⁺`. Neither limit
  subgroup is discrete, so a weak-* limit of discrete random subgroups need not be discrete.

### 4.4 Conjugate limits

Let `G` be a locally compact Hausdorff group and `H ≤ G` closed. A *conjugate limit* of `H` is a
member of the closure of the conjugacy class `{gHg⁻¹ : g ∈ G}` in `Sub(G)`; it is *discrete* when the
limit subgroup is discrete (FG23, §1.2). The set of conjugate limits of `H` is `conjugateLimits H`,
the closure of the conjugacy class for the topology `chabauty` (Conventions).

API, proved here:

- The set of conjugate limits of `H` is closed and invariant under conjugation, and every conjugate
  limit of a conjugate limit of `H` is a conjugate limit of `H`.
- For second countable `G`, for instance a Lie group, `Sub(G)` is metrizable (LatticesInLieGroups
  §2.2), and the conjugate limits are the limits of sequences `g_nHg_n⁻¹`.
- If `H ≤ H′`, every conjugate limit of `H` is contained in a conjugate limit of `H′`: inclusions
  pass to Chabauty limits along subnets.

*Needs:* §4.1; LatticesInLieGroups §2.2.

**Checks.**

- In the group of maps `x ↦ ax + b`, `a > 0`, the conjugates of the integer translations `ℤ` are the
  groups `tℤ` of translations by `tℤ`, `t > 0` (conjugation by `x ↦ tx`, and by translations, which
  fix `ℤ`). The conjugate limits are the `tℤ` themselves and, as new limits, the translation group
  `ℝ` (as `t → 0`) and the trivial group (as `t → ∞`).
- A closed normal subgroup is its own only conjugate limit, because its class is a point and
  `Sub(G)` is Hausdorff.
- For compact `G` every conjugate limit of `H` is conjugate to `H`, the conjugation orbit being the
  continuous image of `G`, hence compact and closed.

### 4.5 Confined subgroups

Let `G` be a locally compact Hausdorff group. A closed subgroup `H ≤ G` is *confined*
(`IsConfined H`) if the trivial subgroup is not a conjugate limit of `H` (4.4) (equivalent, for
discrete subgroups of Lie groups, to the definition of FG23, §1.2, by the second item below).

API, proved here:

- *The compact-set form.* `H` is confined exactly when some compact `C ⊆ G ∖ {1}` meets every
  conjugate of `H` (`isConfined_iff_exists_isCompact`). Route: the basic Chabauty neighbourhoods of
  `{1}` are the sets
  `{F : F ∩ C = ∅}` for compact `C ⊆ G ∖ {1}`, since a set `{F : F ∩ U ≠ ∅}` with `U` open contains
  `{1}` only when `1 ∈ U`, and then it contains every subgroup. The route does not use local
  compactness; the statement keeps it as the standing hypothesis of this layer.
- *Fraczyk–Gelander's form.* If `G` has no small subgroups, that is, some neighbourhood of `1`
  contains no subgroup other than `{1}` (for instance a Lie group), `H` is confined exactly when some
  compact `C ⊆ G` has `(gHg⁻¹ ∩ C) ∖ {1}` nonempty for every `g`
  (`isConfined_iff_exists_isCompact_of_noSmallSubgroups`; FG23, §1.2, for discrete subgroups of
  connected centre-free semisimple Lie groups). Route: one direction is the compact-set form; for
  the other, if a net `g_αHg_α⁻¹` tends to `{1}` and `h_α ∈ (g_αHg_α⁻¹ ∩ C) ∖ {1}`, then `h_α → 1`,
  because `C ∖ V` is a compact set missing `1` for every open `V ∋ 1`. Take an open symmetric
  neighbourhood `U₀` of `1` with compact closure containing no subgroup other than `{1}`, which
  local compactness provides. For large `α`, `h_α ∈ U₀`, some positive power of `h_α` leaves `U₀`,
  and the first one lies in the compact set `Ū₀·Ū₀ ∖ U₀`, which does not contain `1`; so
  `g_αHg_α⁻¹` meets that set for all large `α`, against `g_αHg_α⁻¹ → {1}`.
- Conjugates and conjugate limits of a confined subgroup are confined: the set
  `{F : F ∩ C ≠ ∅}` is closed for compact `C` (LatticesInLieGroups §2.1).

*Needs:* §4.4; LatticesInLieGroups §§2.1 and 2.2.

**Checks.**

- A nontrivial closed normal subgroup `N` is confined, with `C = {n}` for some `n ∈ N ∖ {1}`; the
  centre `{±I}` of `SL₂(ℝ)` is an example.
- The trivial subgroup is not confined, and neither is `ℤ` in the group of maps `x ↦ ax + b`, its
  conjugates `tℤ` tending to the trivial group.
- In a compact group every nontrivial closed subgroup is confined: its conjugation orbit is closed
  and does not contain `{1}`.
- The hypothesis on small subgroups is needed in Fraczyk–Gelander's form. In the group of maps
  `x ↦ ax + b` of `ℚ_p`, `a ≠ 0`, the conjugates of the group of translations by `ℤ_p` are the groups
  of translations by `p^kℤ_p`, `k ∈ ℤ`, which tend to the trivial group as `k → ∞`, so it is not
  confined; yet the compact set of translations by `ℤ_p` meets each of them in a translation other
  than the identity. Every neighbourhood of `1` contains the subgroup of translations by `p^kℤ_p` for
  large `k`.

### Examples

`ℝ`, `ℤ ⊂ ℝ` and the affine group of `ℝ`; `SL₂(ℝ)` with `SL₂(ℤ)`, its centre and diagonal subgroups;
finite and compact groups; direct products of semisimple factors.

### Dependencies

4.1 uses LatticesInLieGroups §2.2. 4.2 uses 4.1, and also LatticesInLieGroups §§1.1 and 2.2 and
ProbabilisticAndMetricNumberTheory §4.9a. 4.3 uses 4.1 and LatticesInLieGroups §2.2. 4.4 uses 4.1 and
LatticesInLieGroups §2.2. 4.5 uses 4.4 and LatticesInLieGroups §§2.1 and 2.2.

## Layer 5: chamber complexes, Coxeter complexes and Euclidean Coxeter complexes

### 5.1 Chamber complexes and galleries

Let `Δ` be an abstract simplicial complex of dimension `d` (Conventions), possibly infinite. Its
*chambers* are its faces with `d + 1` vertices, and its *panels* are the sets of `d` vertices of
chambers (for `d ≥ 1` these are faces; for `d = 0` the only panel is the empty set). Two chambers are
*adjacent* if they are distinct and share a panel, that is `#(C ∩ D) = d`. A *gallery* of length `n`
is a sequence of chambers `C₀, …, C_n` with `C_{i−1}` and `C_i` adjacent. `Δ` is a *chamber complex*
if it is pure of dimension `d` (Tau Ceti `PreAbstractSimplicialComplex.IsPure`: every face lies in a
chamber) and its *chamber graph*, on the chambers with this adjacency, is connected (Mathlib
`SimpleGraph.Connected`); the *gallery distance* is the distance in that graph (Mathlib
`SimpleGraph.dist`) (EK24, Definition 5.1, p. 21).

API, proved here:

- `Δ` is a chamber complex exactly when it is pure of dimension `d`, nonempty, and any two chambers
  are joined by a gallery.
- Simplicial isomorphisms (Conventions) preserve dimension, chambers, panels, adjacency, galleries and
  gallery distance; so does the restriction of an isomorphism to a subcomplex onto its image.

*Needs:* Mathlib `AbstractSimplicialComplex`, `SimpleGraph.Connected`, `SimpleGraph.dist`; Tau Ceti
`PreAbstractSimplicialComplex.IsPure`, `PreAbstractSimplicialComplex.SimplicialMap`.

**Checks.**

- The boundary of a triangle is a `1`-dimensional chamber complex with three chambers (the edges) and
  three panels (the vertices).
- Two triangles sharing an edge form a chamber complex with a gallery of length `1` between them,
  while two triangles sharing only a vertex, or two disjoint edges, are pure but not chamber
  complexes.
- The real line triangulated at the integers is an infinite `1`-dimensional chamber complex in which
  `[n, n + 1]` and `[m, m + 1]` are joined by a gallery of length `|n − m|`.
- With the empty panel, the `0`-dimensional complex on a set of at least two vertices is a chamber
  complex in which any two chambers are adjacent; without it, its vertices would never be adjacent.

### 5.2 Thickness

A chamber complex is *thin* if every panel lies in exactly two chambers, *thick* if every panel lies
in at least three, of *uniform thickness `q + 1`* (`q ≥ 1`) if every panel lies in exactly `q + 1`
chambers (EK24's "`q`-thick"), thin being `q = 1`, and of *finite thickness* if every panel lies in
finitely many chambers (EK24, Definition 5.1, p. 21; Dav08, §18.1, p. 333, for buildings). A `1`-dimensional chamber
complex is a connected graph with at least one edge, whose panels are its vertices; thickness is then
a condition on the degrees.

API, proved here:

- Thickness, thinness and uniform thickness are invariant under simplicial isomorphisms.
- For a connected simple graph without isolated vertices, regarded as a `1`-dimensional complex, the
  complex is thick exactly when all degrees are at least `3` (Mathlib `SimpleGraph.degree`); for the
  incidence graph of a generalized polygon this is the thickness of
  DistanceRegularGraphsCodesAndPolygons Layer 8.

*Needs:* §5.1; Mathlib `SimpleGraph.degree`; DistanceRegularGraphsCodesAndPolygons Layer 8 (for the
second API item and the third Check only).

**Checks.**

- A cycle graph `C_n`, `n ≥ 3`, as a `1`-dimensional chamber complex, is thin.
- The `(q + 1)`-regular tree has uniform thickness `q + 1` and is thick for `q ≥ 2`.
- The Heawood graph, the incidence graph of the Fano plane, has uniform thickness `3`, agreeing with
  the thickness of DistanceRegularGraphsCodesAndPolygons Layer 8.
- The boundary of a tetrahedron is a thin `2`-dimensional chamber complex: each edge lies in exactly
  two triangles.
- A tree whose vertex degrees alternate between `3` and `4` along every edge is thick but has no
  uniform thickness, so EK24's "thick" (uniformly `q`-thick for some `q > 1`) is the narrower notion.

### 5.3 Type functions

A *type function* on a pure `d`-dimensional complex `Δ` is a map `τ` from its vertices to a set `I`
with `d + 1` elements, for instance `{0, …, d}`, that is injective, hence bijective, on the vertices
of each chamber. The *type* of a simplex is the set of types of its vertices and its *cotype* the
complement in `I`; a panel has a one-element cotype. A simplicial automorphism `g` is
*type-preserving* if `τ ∘ g = τ` on vertices (EK24, Definition 5.8, p. 22).

API, proved here:

- On a chamber complex, two type functions with values in `I` differ by a permutation of `I`: across
  a panel the remaining vertex has the type missing from the panel, and the chamber graph is
  connected.
- Hence every simplicial automorphism of a chamber complex with a type function permutes the types,
  `τ ∘ g = π ∘ τ` for a permutation `π` of `I`, and the type-preserving automorphisms form a
  subgroup.

*Needs:* §5.1; ReductiveGroupsPartII §RG2.2.4 (for the third Check only).

**Checks.**

- The real line triangulated at `ℤ` has the type function `n ↦ n mod 2`; translation by `1` is not
  type-preserving and translation by `2` is.
- The boundary of a triangle admits no type function: its three pairwise adjacent vertices would need
  distinct types among two.
- On the Bruhat–Tits tree of `SL₂` (ReductiveGroupsPartII §RG2.2.4), with vertices the homothety
  classes of lattices `L ⊂ K²`, `ω(det L) mod 2` is a type function: homothety by the uniformizer
  changes it by `2`, and adjacent lattices `ϖL ⊊ L′ ⊊ L` differ by `1`. An element `g ∈ GL₂(K)` with
  `ω(det g)` odd is not type-preserving.

### 5.4 The Coxeter complex of a Coxeter system

Let `(W, S)` be a Coxeter system with `S` finite and nonempty. Its *Coxeter complex* `Σ(W, S)` has
vertex set the disjoint union over `s ∈ S` of the coset spaces `W/W_{S∖{s}}`, a vertex `wW_{S∖{s}}`
having type `s`; a finite nonempty set of vertices is a face when its vertices have distinct types and the
corresponding cosets have a common element. Equivalently, the faces are the standard cosets `wW_J`,
`J ⊊ S`, ordered by reverse inclusion (AB08, Chapter 3; Dav08, Example 5.2.7, p. 68). `W` acts by left
multiplication.

API, proved here unless cited:

- `Σ(W, S)` is a thin chamber complex of dimension `#S − 1`; its chambers are the sets
  `{wW_{S∖{s}} : s ∈ S}`, in bijection with `W`, because `⋂_s W_{S∖{s}} = W_∅ = {1}` (Dav08,
  Theorem 4.1.6 (ii), p. 45); its panels of cotype `s` are the cosets `wW_{{s}} = {w, ws}`.
- The type function `wW_{S∖{s}} ↦ s` is preserved by `W`, which acts simply transitively on chambers.
- The gallery distance between the chambers of `w` and `w′` is the length of `w⁻¹w′` (Mathlib
  `CoxeterSystem.length`), and the Weyl distance `δ(w, w′) = w⁻¹w′` (Conventions) is the product of the
  cotypes of the panels crossed by a minimal gallery.

*Needs:* §§5.1, 5.2 and 5.3; Mathlib `CoxeterSystem`, `CoxeterSystem.length`; Tau Ceti
`CoxeterSystem.parabolic`.

**Checks.**

- For `W = ℤ/2`, `Σ(W, S)` is two points, a `0`-dimensional thin chamber complex with the empty panel.
- For the infinite dihedral group, `Σ(W, S)` is the line triangulated at `ℤ`, with the two vertex
  types alternating.
- For `W = S₃` with its two simple transpositions, `Σ(W, S)` is a hexagon: six chambers, the elements
  of `S₃`, and six vertices, the cosets of the two subgroups of order two.
- `Σ(W, S)` is thin, and the type function is the one of 5.3, unique up to permuting `S`.
- Rank zero is excluded: for `S = ∅`, which Mathlib's `CoxeterSystem` allows, `W` is trivial, the
  vertex set is empty and there is no chamber, while the chambers should be in bijection with `W`.

### 5.5 Euclidean Coxeter complexes

Let `E` be a Euclidean space with translation space `V` (Conventions) and `o ∈ E` an origin. A
*Euclidean Coxeter complex* (model apartment) is a pair `(E, W_aff)` where `W_aff = T ⋊ W` is the group
of affine isometries `x ↦ o + w(x − o) + t` with `w ∈ W` and `t ∈ T`, for `W` a finite group of
linear isometries of `V` generated by orthogonal reflections and `T ≤ V` a `W`-invariant subgroup of
translations: a lattice of the subspace it spans in the discrete case, possibly all of `V`. The
complex is *discrete* when `T` is a discrete subgroup of `V`, that is, zero or a lattice of the
subspace it spans; equivalently `W_aff` is a discrete group of isometries of `E`. When `W` acts
irreducibly on `V`, `T` is zero, a lattice of `V` or dense (KL97, §4.1.1, p. 150). The *walls* are
the fixed hyperplanes of the affine reflections in `W_aff` (Mathlib `EuclideanGeometry.reflection`), the
*half-apartments* of `E` the closed half-spaces bounded by walls, and the *model Weyl chambers* the
closures `Δ` of the components of `V` minus the linear reflection hyperplanes of `W`
(ReflectionInvariantTheory §3.1), placed at `o`. Kleiner and Leeb ask instead that `W_aff` be a group
of affine isometries *generated by reflections* whose rotational part `W` is finite; such a pair is a
*reflection-generated* Euclidean Coxeter complex (KL97, §4.1.1, p. 149).

API, proved here:

- `W_aff` is a group, its rotational part is `W` and its translations are `T`; the walls form a
  `W_aff`-invariant family.
- The reflections of `W_aff` generate a reflection-generated Euclidean Coxeter complex with the same
  walls. A reflection-generated pair with a special point `o`, one where the reflections through `o`
  have rotational parts generating `W`, is a Euclidean Coxeter complex with origin `o` and `T` its
  translations.
- For a reduced irreducible crystallographic root system, `T` the coroot lattice gives Tau Ceti's
  `RootPairing.affineWeylGroup`, which is generated by reflections and is a Coxeter group on the
  reflections in the walls of an alcove (`RootPairing.Base.affineWeylCoxeterSystem`): a discrete
  complex of both kinds. Its *Coxeter system* is this one, and the Coxeter system of a discrete
  reflection-generated complex is defined the same way (KL97, §4.1.1).
- Model Weyl chambers are closed convex cones, and `W` acts simply transitively on them
  (ReflectionInvariantTheory §3.1).

*Needs:* §5.4; ReflectionInvariantTheory §3.1; Tau Ceti `RootPairing.affineWeylGroup`,
`RootPairing.Base.affineWeylCoxeterSystem`, `RootPairing.extendedAffineWeylGroup`; Mathlib
`AffineIsometryEquiv`, `EuclideanGeometry.reflection`; ReductiveGroupsPartII §RG2.1.4 (for the sixth
Check only).

**Checks.**

- `E = ℝ`, `W = {±1}`, `T = ℤ`: `W_aff = {x ↦ ±x + n}` is the infinite dihedral group generated by the
  reflections in `0` and `1/2`, with walls `(1/2)ℤ` (the fixed point of `x ↦ −x + n` is `n/2`) and
  model Weyl chambers `[0, ∞)` and `(−∞, 0]`.
- `E = ℝ`, `W = {±1}`, `T = ℝ`: every point is a wall, `x ↦ 2a − x` being in `W_aff` for every `a`; a
  non-discrete Euclidean Coxeter complex.
- Discrete does not mean that `T` is a lattice of `V`: on `ℝ²`, `W` generated by the reflections in
  the two axes and `T = ℤ × {0}` give a discrete complex whose walls are the vertical lines
  `x₁ ∈ (1/2)ℤ` and the horizontal axis (`(x₁, x₂) ↦ (x₁ + n, −x₂)` is a reflection only for
  `n = 0`); `T` is a lattice of the line it spans, not of `ℝ²`. `T = 0` gives a discrete complex
  too, with walls the two axes.
- Type `Ã₂`: `W = S₃` on `{x ∈ ℝ³ : Σxᵢ = 0}` and `T` the coroot lattice; the walls cut `E` into
  equilateral triangles, and there are `6` model Weyl chambers.
- For `T` the coweight lattice `P^∨` of type `A₂`, `P^∨ ⋊ S₃` (Tau Ceti
  `RootPairing.extendedAffineWeylGroup`) is a Euclidean Coxeter complex that is not
  reflection-generated: an element `x ↦ s_α x + t` is a reflection only for `t ∈ P^∨ ∩ ℝα^∨ = ℤα^∨`,
  so its reflections generate the affine Weyl group `Q^∨ ⋊ S₃`, of index `3`, with the same walls.
- The apartment of the Bruhat–Tits building of ReductiveGroupsPartII §RG2.1.4, with its walls, is a
  discrete reflection-generated Euclidean Coxeter complex.

### Examples

The boundary of a triangle and of a tetrahedron, triangulated lines, trees, cycle graphs and the
Heawood graph; Coxeter complexes of `ℤ/2`, of the infinite dihedral group and of `S₃`; Euclidean
Coxeter complexes on `ℝ` and of types `Ã₂` and `A₂` with the coweight lattice.

### Dependencies

5.1 uses Mathlib's simplicial complexes and graphs and Tau Ceti's pure complexes and simplicial maps.
5.2 uses 5.1, and DistanceRegularGraphsCodesAndPolygons Layer 8 in its second API item and a Check.
5.3 uses 5.1, and
ReductiveGroupsPartII §RG2.2.4 in a Check. 5.4 uses 5.1, 5.2 and 5.3. 5.5 uses 5.4, and also
ReflectionInvariantTheory §3.1; a Check uses ReductiveGroupsPartII §RG2.1.4.

## Layer 6: buildings

### 6.1 Buildings, their type and the Weyl distance

A *building* is a thick chamber complex `Δ` (5.1, 5.2) with a family `𝒜` of subcomplexes, its
*apartments*, which are thin chamber complexes of the same dimension as `Δ`, such that (B1) any two
simplices lie in a common apartment and (B2) for any two apartments `Σ, Σ′` sharing a chamber there is
a simplicial isomorphism `Σ → Σ′` fixing every vertex of `Σ ∩ Σ′` (EK24, Definition 5.2, p. 21, whose
third axiom omits the shared chamber; AB08, Chapter 4). Its *type* is a Coxeter system `(W, S)`
together with an isomorphism of an apartment onto the Coxeter complex `Σ(W, S)` (5.4); that such a
system exists is a theorem of Tits (AB08, Theorem 4.131, as EK24, §5.1, cites it), not part of the
definition, and by (B1) and (B2) all apartments are then isomorphic to `Σ(W, S)`.

More generally, for a Coxeter system `(W, S)` with `S` finite and nonempty, a *building of type
`(W, S)`*, thick or not, is a simplicial complex `Δ` with a family `𝒜` of subcomplexes, each
simplicially isomorphic to `Σ(W, S)`, satisfying (B1) and (B2), together with an isomorphism of one
apartment onto `Σ(W, S)` (AB08, Chapter 4; Dav08, §18.1, pp. 329–330, in the form of a `W`-valued
distance). The chosen isomorphism fixes the types: in the Fano-plane building of type `A₂`, the
`{s₁}`-residues (6.2) are the points or the lines according to the choice. It is *thick* if `Δ` is.
A building of type `(W, S)` is *spherical* if `W` is finite, *affine* (Euclidean) if `(W, S)` is the
Coxeter system of a discrete reflection-generated Euclidean Coxeter complex (5.5) whose translations
`T` form a lattice spanning `V`, that is, on which `W_aff` acts cocompactly, so that `W` is a
Euclidean reflection group (Dav08, §18.1, p. 330, with Definition 6.4.4, p. 84), and of *finite
thickness* if every panel lies in finitely many chambers (Dav08, §18.1, p. 333).

The *Weyl distance* `δ(C, D) ∈ W` of two chambers is read in any apartment containing both: it is the
product of the cotypes of the panels crossed by a minimal gallery from `C` to `D` there, for the type
function of 5.4 carried from `Σ(W, S)` by the chosen isomorphism and the isomorphisms of (B2) (the
item on types below).

API, proved here unless cited:

- A building of type `(W, S)` is a chamber complex of dimension `#S − 1`: every simplex lies in an
  apartment, hence in a chamber of it, and two chambers lie in a common apartment, where they are
  joined by a gallery. Its apartments are thin chamber complexes (5.4), so a thick building of type
  `(W, S)` is a building, and conversely by Tits's theorem (cited above).
- *Rigidity.* An isomorphism between two apartments that fixes a chamber pointwise is unique: across
  each panel of a thin chamber complex there is exactly one other chamber, so the image of every
  chamber is forced along galleries (5.1). Hence such an isomorphism is type-preserving (5.3).
- *Types and retractions* (AB08, Chapter 4). Fix a chamber `C` and an apartment `Σ ∋ C`. For a simplex
  `x`, choose an apartment `Σ′` containing `C` and `x` (B1) and the isomorphism `Σ′ → Σ` of (B2), and
  put `ρ_{Σ,C}(x)` its image of `x`; by rigidity it does not depend on `Σ′`. Taking for `Σ` the
  apartment of the chosen isomorphism, `Δ` has a type function with values in `S`, the type of
  `ρ_{Σ,C}(x)` carried from `Σ(W, S)`, which restricts to a type function on every apartment, and
  `ρ_{Σ,C}` is a type-preserving simplicial map that is an isomorphism on every apartment through `C`
  and maps adjacent chambers to adjacent or equal chambers.
- *The Weyl distance is well defined.* If `C` and `D` lie in apartments `Σ` and `Σ′`, the isomorphism
  `Σ → Σ′` of (B2) fixes `C` and `D` and preserves types, so it carries minimal galleries from `C` to
  `D` to minimal galleries with the same cotypes.
- `δ(D, C) = δ(C, D)⁻¹`, `δ(C, D) = 1` exactly when `C = D`, and `δ(C, D) = s` exactly when `C` and
  `D` are adjacent across a panel of cotype `s` (Dav08, §18.1, condition (ii)); in `Σ(W, S)`,
  `δ(w, w′) = w⁻¹w′`.
- A spherical building of finite thickness is a finite complex; EK24's use of "spherical", "affine"
  and "hyperbolic" for finite, locally finite and other buildings is not the classification by type
  used here.

*Needs:* §§5.1, 5.2, 5.3, 5.4 and 5.5; Mathlib `CoxeterSystem`, `PreAbstractSimplicialComplex`; Tau
Ceti `PreAbstractSimplicialComplex.SimplicialMap`; ArithmeticKTheory §3.2 and
DistanceRegularGraphsCodesAndPolygons Layer 8 (for the second and third Checks only).

**Checks.**

- The `(q + 1)`-regular tree, `q ≥ 2`, with its bi-infinite geodesic lines as apartments, is an affine
  building of type `Ã₁` (`W` the infinite dihedral group): two lines sharing an edge meet in a
  segment, ray or line containing it, and the isomorphism fixing the intersection exists.
- The Heawood graph (the incidence graph of the Fano plane) with its `6`-cycles as apartments is a
  spherical building of type `A₂` (`W = S₃`), the `6`-cycles being Coxeter complexes of `S₃` (5.4).
- For `V = 𝔽_q³`, the flag complex of nonzero proper subspaces, ArithmeticKTheory §3.2's Tits building
  read as a simplicial complex, is a spherical building whose panels lie in `q + 1` chambers.
- A single Coxeter complex `Σ(W, S)` with `𝒜 = {Σ}` satisfies both apartment axioms but is thin, so
  it is not a building in the thick sense; it is a building of type `(W, S)`.
- The lattice condition in "affine" is needed: `S₃` acting linearly on `ℝ²` with `T = 0` is a
  discrete reflection-generated Euclidean Coxeter complex whose Coxeter system, on the reflections in
  the walls of a chamber, is `(S₃, {s₁, s₂})`; without the condition the Heawood building above, and
  every spherical building, would be affine. With it, `T = 0` does not span `ℝ²`, while the
  complexes of types `Ã₁` and `Ã₂` in the Checks of 5.5 have lattices `T` spanning `V` and give
  affine buildings.

### 6.2 Residues

Let `Δ` be a building of type `(W, S)` with Weyl distance `δ`, and `J ⊆ S`. The *`J`-residues* are the
classes of the relation `C ∼_J D ⟺ δ(C, D) ∈ W_J` on chambers, `W_J` the standard parabolic subgroup
generated by `J` (Tau Ceti `CoxeterSystem.parabolic`). For `J ⊊ S` they are the sets of chambers
containing a given simplex of cotype `J`. A residue is *spherical* if `W_J` is finite, *panels* are the
residues with `#J = 1`, and the spherical residues are ordered by inclusion (Dav08, §18.1, pp. 329–330,
where the `J`-residues are the `J`-connected components; AB08, Chapter 5).

API, proved here unless cited:

- `C ∼_J D` exactly when `C` and `D` are joined by a gallery crossing only panels of cotype in `J`
  (a `J`-gallery), so `∼_J` is an equivalence relation. Route: the retraction `ρ_{Σ,C}` of 6.1, for an
  apartment `Σ ∋ C`, keeps `δ(C, ·)` and carries a `J`-gallery from `C` to `D` to a `J`-gallery in `Σ`
  (repetitions removed) from `C` to `ρ_{Σ,C}(D)`, whose cotype word has value `δ(C, D)` in `W_J`;
  conversely a minimal gallery in an apartment containing `C` and `D` has a reduced cotype word with
  value `δ(C, D)`, and a reduced word of an element of `W_J` has its letters in `J`
  (Dav08, Proposition 4.1.1 and Corollary 4.1.2, p. 44).
- For `J ⊊ S`, the `J`-residue of `C` is the set of chambers containing the face of `C` of cotype `J`:
  in an apartment containing `C` and `D`, read in `Σ(W, S)`, the chambers through the face `wW_J` of
  `w` are the `w′ ∈ wW_J` (5.4).
- For `J ⊆ J′` each `J`-residue lies in a `J′`-residue, and the `J`- and `J′`-residues of a chamber
  meet in its `(J ∩ J′)`-residue, because `W_J ∩ W_{J′} = W_{J∩J′}` (Dav08, Theorem 4.1.6 (ii),
  p. 45).
- In `Σ(W, S)` the `J`-residue of `w` is the coset `wW_J`.

*Needs:* §6.1; Tau Ceti `CoxeterSystem.parabolic`.

**Checks.**

- For `J = ∅` the residues are the single chambers, and for `J = S` the whole chamber set is one
  residue.
- In the `(q + 1)`-regular tree (type `Ã₁`, `S = {s₀, s₁}`), the `{sᵢ}`-residues are the stars of the
  vertices of one type, each of `q + 1` chambers; they are spherical, and the `S`-residue is not.
- In the Fano-plane building (type `A₂`) the residues of the two rank-one types correspond to the `7`
  points and the `7` lines, each with `3` chambers.

### 6.3 Strongly transitive actions

Let `(Δ, 𝒜)` be a building and `G` a group acting on it by type-preserving simplicial automorphisms
preserving `𝒜`. The action is *strongly transitive* if `G` acts transitively on the pairs `(Σ, C)`
with `Σ ∈ 𝒜` and `C` a chamber of `Σ` (EK24, Definition 5.13, p. 22; AB08, Chapter 6).

API, proved here unless cited:

- The action is strongly transitive exactly when `G` is transitive on `𝒜` and the stabilizer of one
  apartment is transitive on its chambers. A strongly transitive action is transitive on chambers.
- Cited, not proved here: the stabilizers of a chamber and of an apartment containing it form a Tits
  system of `G` (Tau Ceti `TauCeti.TitsSystem`) (AB08, Chapter 6).

*Needs:* §§5.3 and 6.1; Tau Ceti `TauCeti.TitsSystem` (for the cited item only).

**Checks.**

- `GL₃(𝔽_q)` acting on the flag complex of `𝔽_q³`, with the apartments given by frames, is strongly
  transitive: it is transitive on ordered bases up to scalars, and a chamber of a frame's apartment is
  an ordering of the frame (EK24, Example 5.4).
- The type-preserving automorphisms of the `(q + 1)`-regular tree act strongly transitively on pairs
  (line, edge of it): they are transitive on edges, and the stabilizer of an edge is transitive on
  the pairs of rays extending it.
- For `q ≥ 2`, the infinite cyclic group generated by one hyperbolic translation of the tree of even
  translation length preserves only its axis among the lines, so it is not transitive on apartments
  and not strongly transitive.

### 6.4 The Davis realization

Let `Δ` be a building of type `(W, S)` with `S` finite and nonempty. Its *Davis realization* is the
order complex (Tau Ceti `TauCeti.AbstractSimplicialComplex.orderComplex`) of the poset of spherical
residues of `Δ` ordered by inclusion, with its geometric realization (Tau Ceti
`AbstractSimplicialComplex.Realization`) (Dav08, §18.2, p. 336; OP25, §1, Main Corollary, p. 2).
For the Coxeter complex of `W` itself it is the *Davis complex* `Σ_D(W, S)`, the realization of the
poset of spherical cosets `wW_J`, `W_J` finite, ordered by inclusion (Dav08, §7.1, p. 125, for the
poset, and §7.2, p. 126, for its realization).

API, proved here unless cited:

- The chambers of `Δ` are the minimal vertices, and type-preserving automorphisms of `Δ` act on the
  Davis realization.
- For every apartment `Σ`, the spherical residues of `Σ` give a subcomplex isomorphic to the Davis
  complex `Σ_D(W, S)`, by 6.2 (in `Σ(W, S)` the residues are the cosets `wW_J`) (Dav08, §18.2,
  p. 336).
- Cited, not proved here: the Davis realization carries a piecewise Euclidean CAT(0) metric (Dav08,
  §18.3, Theorem 18.3.1, p. 338), and the Davis complex has the cell structure of Dav08,
  Proposition 7.3.4, used by OP25, §4.

*Needs:* §§6.1 and 6.2; Tau Ceti `TauCeti.AbstractSimplicialComplex.orderComplex`,
`AbstractSimplicialComplex.Realization`, `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`
(for the first and third Checks).

**Checks.**

- For `W` the infinite dihedral group (the `(q + 1)`-regular tree), the spherical residues are the
  chambers and the panels, and the Davis realization is the barycentric subdivision of the tree (Tau
  Ceti `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`): each edge is joined to its two
  vertices' stars.
- For `W = ℤ/2` (one panel, two chambers), the poset `{C₁, C₂, whole}` realizes to a segment of two
  edges; in general a spherical building has the whole chamber set as greatest spherical residue, so
  its Davis realization is a cone.
- For the free Coxeter group on three involutions, the spherical cosets are the elements `w` and the
  pairs `{w, ws}`, so the Davis complex is the barycentric subdivision of the `3`-regular tree, the
  Cayley graph; the simplicial Coxeter complex of 5.4 is `2`-dimensional instead.

### Examples

The `(q + 1)`-regular tree, the Fano-plane building and the flag complex of `𝔽_q³`; single Coxeter
complexes as thin buildings; Davis realizations of trees and of rank-one buildings; the free Coxeter
group on three involutions.

### Dependencies

6.1 uses 5.1, 5.2, 5.3, 5.4 and 5.5; its Checks use ArithmeticKTheory §3.2 and
DistanceRegularGraphsCodesAndPolygons Layer 8. 6.2 uses 6.1. 6.3 uses 5.3 and 6.1, and Tau Ceti's
Tits systems in its cited item. 6.4 uses 6.1 and
6.2, with Tau Ceti's order complexes, realizations and barycentric subdivisions.

## Layer 7: Euclidean buildings as metric spaces

### 7.1 Euclidean buildings, apartments and half-apartments

Let `(E, W_aff)` be a reflection-generated Euclidean Coxeter complex (5.5) with rotational part `W` on
`V`. The *anisotropy polyhedron* `Δ_mod` is the quotient of the unit sphere of `V` by `W`, with the
distance `d(Wu, Wv) = min_{w ∈ W} ∠(u, wv)` (Mathlib `InnerProductGeometry.angle`); the
`Δ_mod`-direction of a nontrivial oriented segment `ab` of `E` is the class of `(b − a)/|b − a|`; and
for `δ₁, δ₂ ∈ Δ_mod` with lifts `u, v`, `D(δ₁, δ₂) = {∠(u, wv) : w ∈ W}`, a finite set (KL97, §4.1.1,
p. 149, for the polyhedron and the directions; §4.1.2, p. 150, for `D`).

A *Euclidean building modelled on `(E, W_aff)`* is a complete CAT(0) metric space `X` with a map
`θ` assigning a `Δ_mod`-direction `θ(x, y)` to each pair `x ≠ y` (to the unique segment from `x` to
`y`) and an *atlas* `𝒜` of isometric embeddings `f : E → X` (*charts*) that preserve directions and is
closed under precomposition with `W_aff`, such that (KL97, §4.1.2, pp. 150–151):

- (EB1) `d(θ(x, y), θ(x, z)) ≤ ∠̃_x(y, z)`, the Euclidean comparison angle (CATZeroSpacesPartII §1.1);
- (EB2) the Alexandrov angle `∠_x(y, z)` (CATZeroSpacesPartII §2.1) lies in `D(θ(x, y), θ(x, z))`;
- (EB3) every geodesic segment, ray and line of `X` lies in the image of a chart;
- (EB4) for charts `f, f′`, `f′⁻¹ ∘ f` on `f⁻¹(f′(E))` is the restriction of an element of `W_aff`.

Its *apartments* are the images of the charts; its *walls* and *half-apartments* are the images of
the walls and half-apartments of `E` (5.5). `X` is *thick* if each wall bounds at least three
half-apartments with pairwise disjoint interiors.

API, proved here unless cited:

- Any two points of `X` lie in one apartment (EB3 for the segment joining them), and coordinate
  changes between overlapping charts are restrictions of elements of `W_aff` (EB4).
- Apartments are closed geodesically convex subsets isometric to `E`: geodesic segments of `X` are
  unique, and the image under a chart of a segment of `E` is one.
- Cited, not proved here: the Bruhat–Tits building `B(G, K)` of ReductiveGroupsPartII §RG2.2.1 is a
  Euclidean building modelled on its apartment `A` with the affine Weyl group `W_a` of
  ReductiveGroupsPartII §RG2.1.4, the group generated by the wall reflections, for the atlas of the
  maps `g ∘ j ∘ w`, with `j : A → B(G, K)` the embedding of the standard apartment, `w ∈ W_a` and `g`
  in the subgroup of `G(K)` generated by the root subgroups `U_a(K)`; ReductiveGroupsPartII §RG2.2.1
  proves the building axioms in its own form. Each element of a root subgroup fixes a half-apartment
  of `j(A)` pointwise, so this subgroup preserves types and the central coordinate, and by those
  axioms and the description of fixers in ReductiveGroupsPartII §RG2.2.2 it carries `j(A)` onto
  every apartment: the images of the charts are all the translates `g·j(A)`, `g ∈ G(K)`. The maps
  `g ∘ j` for all `g ∈ G(K)` do not form an atlas: for `GL₂` and `g = diag(ϖ, 1)`, which normalizes
  the diagonal torus, `j⁻¹ ∘ g ∘ j` is a translation that moves each vertex of the tree to a
  neighbour, not an element of `W_a`, against (EB4), as in the second Check.

*Needs:* §5.5; CATZeroSpacesPartII §§1.1 and 2.1; Tau Ceti `TauCeti.IsCATZeroSpace`; Mathlib
`AffineIsometryEquiv`, `Isometry`, `InnerProductGeometry.angle`; ReductiveGroupsPartII §§RG2.1.4,
RG2.2.1 and RG2.2.2 (for the cited item only).

**Checks.**

- `ℝ` with `W_aff = {x ↦ ±x + t : t ∈ ℝ}` and its atlas `W_aff` is a Euclidean building with one
  apartment, whose half-apartments are the closed half-lines; `Δ_mod` is a point, and every wall
  bounds exactly two half-apartments, so it is not thick.
- In the `(q + 1)`-regular tree with unit edges and `W_aff = {x ↦ ±x + 2n}`, generated by the
  reflections in `0` and `1` (walls `ℤ`), the charts are the isometric embeddings `ℝ → tree` sending
  each integer `n` to a vertex of type `n mod 2`. The apartments are the bi-infinite geodesic lines and
  the half-apartments the geodesic rays starting at vertices. Without the type condition the chart
  `t ↦ f(t + 1)` would give the coordinate change `t ↦ t − 1 ∉ W_aff`, against (EB4).
- For a product `X₁ × X₂` of Euclidean buildings with the product charts, modelled on `E₁ × E₂` with
  `W_aff,1 × W_aff,2`, the apartments are the products of apartments and the walls the products of a
  wall with the other factor.

### 7.2 Weyl sectors and subsectors

Let `X` be a Euclidean building modelled on `(E, W_aff)` (7.1) and `Δ` a closed model Weyl chamber
(5.5). A *Weyl sector* with tip `x` is the image `f(y + Δ)` under a chart `f` of a translate of `Δ`
with `f(y) = x`; a *subsector* of it is a sector `f(y′ + Δ) ⊆ f(y + Δ)` of the same direction, that
is, with `y′ ∈ y + Δ` (KL97, §4.1.1, p. 150).

API, proved here:

- `y′ + Δ ⊆ y + Δ` exactly when `y′ − y ∈ Δ`, because `Δ` is a convex cone containing `0`.
- Every Weyl sector contained in `f(y + Δ)` is a subsector: by (EB4) it is `f(w(y″ + Δ))` for some
  `w ∈ W_aff`, and `w(y″ + Δ) = w(y″) + ρ(w)Δ ⊆ y + Δ` forces `ρ(w)Δ = Δ`, so `ρ(w) = 1`, since `W`
  acts simply transitively on model chambers (ReflectionInvariantTheory §3.1).
- *Kleiner–Leeb's terms.* `f(y + Δ)` is a Weyl cone with tip `x` whose boundary at infinity is a
  chamber. It is a Weyl chamber in KL97's sense (a Weyl polyhedron, an intersection of
  half-apartments) exactly when the hyperplanes bounding `y + Δ` are walls, for instance when `y` is a
  special point. KL97's Weyl sectors with tip `p` are the Weyl polyhedra of the complex generated by
  the reflections in the walls through `p`; they correspond to the faces of the spherical Coxeter
  complex at `p`, the lower-dimensional faces included (KL97, §4.1.1, p. 150). When `p` is special,
  the Weyl sectors defined here with tip `p` are those of KL97's Weyl sectors with tip `p` whose
  boundary at infinity is a chamber; every point is special when `T = V`.

*Needs:* §§5.5 and 7.1; ReflectionInvariantTheory §3.1.

**Checks.**

- In a metric tree (`W = {±1}`), the Weyl sectors are the geodesic rays and the subsectors their
  subrays.
- For `E = ℝ²` and `W` generated by the reflections in the two axes, the model Weyl chambers are the
  closed quadrants, and a sector in the identity chart is a translated quadrant `x + [0, ∞)²`. At
  the special point `0`, the ray `[0, ∞) × {0}`, the intersection of the half-apartments `x ≥ 0`,
  `y ≥ 0` and `y ≤ 0`, whose walls pass through `0`, is a Weyl sector with tip `0` in KL97's sense
  (the cone over a vertex of the spherical complex at `0`) and not a Weyl sector defined here; the
  KL97 Weyl sectors with tip `0` whose boundary at infinity is a chamber are the four closed
  quadrants at `0`.
- In type `Ã₂` a model Weyl chamber is a closed cone of angle `π/3`, and `y′ + Δ ⊆ y + Δ` holds
  exactly when `y′ − y ∈ Δ`.
- In the infinite dihedral complex (walls `(1/2)ℤ`), the sector `[1/4, ∞)` of the identity chart is
  not a Weyl chamber in KL97's sense, and the KL97 Weyl sectors with tip `1/4` are all of `ℝ`, since
  no wall passes through `1/4`.

### Examples

`ℝ` with all translations and reflections; trees as Euclidean buildings of rank one; products;
quadrants of `ℝ²` and sectors of type `Ã₂`.

### Dependencies

7.1 uses 5.5, and also CATZeroSpacesPartII §§1.1 and 2.1; its cited item uses ReductiveGroupsPartII
§§RG2.1.4, RG2.2.1 and RG2.2.2. 7.2 uses 5.5 and 7.1, and also
ReflectionInvariantTheory §3.1.

## Downstream consumers

The research papers that motivate the dictionary would cite it as follows; none of them supplies
anything to this roadmap.

| Work | Locators | Sections used here |
|---|---|---|
| Kha26 | §§2.1, 2.3, 3, 3.1, Theorem 1.1 | 1.1, 2.1–2.6 |
| LWW26 | §§1, 2.2, Theorem 1.4 | 3.2, 3.3 |
| Tso26 | §2, Theorem 1.2 | 3.1 |
| FG23 | §§1.2–1.4, 2.3, Theorem 1.9 | 4.1–4.5 |
| GL23 | §1, Theorem 1.4 | 4.1, 4.3 |
| EK24 | §5.1 | 5.1–5.3, 6.1, 6.3 |
| Sta24 | §1, Main Theorem | 5.5, 7.1, 7.2 |
| OP25 | §1, Main Corollary; §4 | 6.2, 6.4 |
| Bis25 | pp. 6, 24, 28 | 1.2, 1.3 |
| JW24 | §1 | 1.1, 1.2 |
| LR24 | §1 | Conventions (CAT(κ)) |

## Scope and ownership

This roadmap owns the following:

- the Busemann cocycle of a CAT(0) space with its independence of the ray, horospheres and
  horoballs;
- the asymptotic boundary of a subset of a space with a bordification, and the half-space
  bordification of `ℍ^{n+1}`;
- the closed convex hull of a closed set of ideal points of a proper CAT(−1) space, and the convex
  core of a discrete group of isometries;
- the Poincaré series and critical exponent of an isometric action, ranks of parabolic fixed points,
  conformal and Patterson–Sullivan densities, the space of geodesic lines with Hopf coordinates, the
  product measures `m_{μ,ν}` and the Bowen–Margulis–Sullivan measure with its quotient;
- eigenvalue moduli and `i`-, `θ`- and `Θ`-proximality, the limit cone and the growth indicator
  function;
- invariant random subgroups, the invariant random subgroup of a closed subgroup of finite covolume,
  stationary random subgroups, conjugate limits and confined subgroups;
- chamber complexes, galleries, thickness, type functions, the simplicial Coxeter complex, Euclidean
  Coxeter complexes in both forms, buildings, residues, strongly transitive actions, the Davis
  realization, Euclidean buildings in Kleiner and Leeb's sense and their Weyl sectors.

It leaves the following to the roadmaps named:

- CAT(κ) spaces are CATZeroSpacesPartII §3.1, cited, not restated; CATZeroSpacesPartII §§3.1, 3.3
  and 3.4 have the comparison with CAT(0), rescaling and trees. Geodesic rays, asymptoty and the
  visual boundary as a set are CoarseGeometryOfGroupsDictionary §3.2, and the asymptotic ray from each point of a complete
  CAT(0) space is CATZeroSpacesPartII §12.1; the cone topology is CATZeroSpacesPartII §12.2.
- CAT(0) spaces, geodesic convexity and projections are CATZeroSpaces; Gromov hyperbolic spaces, the
  Gromov boundary, metrically proper actions, convergence actions, parabolic points and geometric
  finiteness are CoarseGeometryOfGroupsDictionary; lines between boundary points are
  GromovHyperbolicGroups §4.1.
- Limit sets and the hull `Hull(A)` are HigherTeichmullerTheoryDictionary §§5.1 and 5.2; the Cartan
  projection and flag manifolds are HigherTeichmullerTheoryDictionary §§3.1 and 3.2; Anosov
  representations are HigherTeichmullerTheoryDictionary Layer 4.
- Symmetric spaces and their discrete subgroups are RealSemisimpleLieGroups Layer 5; the Jordan
  decomposition and the Jordan projection are RealSemisimpleLieGroups §2.6, and the spectral radius
  formula `λ(g) = lim_{n→∞} μ(gⁿ)/n` is RealSemisimpleLieGroups §5.9. The decomposition is stated
  there for every Lie group with semisimple Lie algebra and any centre, the projection for the
  connected ones, and the formula for the connected ones that carry a `CartanInvolution` datum, whose
  centre is then finite (RealSemisimpleLieGroups §2.2).
- Lattices are Tau Ceti's `Subgroup.IsLattice` with ProbabilisticAndMetricNumberTheory §4.9a; closed
  subgroups of finite covolume and the Chabauty space are LatticesInLieGroups §§1.1 and 2.2, on the
  Fell topology of RandomClosedSetsAndBooleanModels §1.1.
- Bruhat–Tits buildings are ReductiveGroupsPartII Layer RG2.2, the Tits building of a vector space is
  ArithmeticKTheory §3.2, and generalized polygons are DistanceRegularGraphsCodesAndPolygons Layer 8;
  they are instances here, in Checks, in an item of 5.2 and in a cited remark of 7.1.
- Geodesic flows of Riemannian manifolds and Bowen–Margulis measures of basic sets are
  HyperbolicDynamicsAndThermodynamicFormalism §§9.3 and 10.4.
- Kleinian groups and their covolumes are KleinianGroups, whose discrete subgroups of `PSL₂(ℂ)` are
  instances of the discrete groups of Layer 2; `S`-arithmetic subgroups as lattices and arithmetic
  lattices in real Lie groups are AdelicAlgebraicGroups §3.4, and reduction theory is
  AdelicAlgebraicGroups Layer 3.
- GeometricallyFiniteKleinianGroups states the critical exponent, conformal densities and the convex
  core of Kleinian groups in `ℍ³` in GeometricallyFiniteKleinianGroups §§11.1, 11.2 and 3.2:
  narrower forms, for `X = ℍ³`, of 2.1, 2.4 and 2.2, which this roadmap states for general spaces.
  The sign conventions agree: its `dμ_x/dμ_y (ξ) = exp(−s β_ξ(x, y))` is the
  `dν_y/dν_x (ξ) = e^{s β_ξ(x, y)}` of 2.4, so for `X = ℍ³` the two definitions coincide. ScalarCurvatureAndHyperbolicVolume §0.5
  states the convex core of a hyperbolic three-manifold, the case `X = ℍ³` of 2.2.
- The Davis complex of a right-angled Coxeter group as a CAT(0) cube complex, whose cubes are the
  cosets `wW_T` for the cliques `T` of the defining graph, is CATZeroCubeComplexes §10.5 and
  RightAngledArtinGroupsAndSpecialCubeComplexes §0.8. Its face poset is the poset
  of spherical cosets of 6.4, so for a right-angled Coxeter system the Davis complex of 6.4 is the
  barycentric subdivision of that cube complex; 6.4 treats every Coxeter system and every building.
- Weyl groups of root systems are RepresentationTheory/RootSystems; the affine Weyl groups used here
  are Tau Ceti's. The metric complexes of simplices of PolyhedralAndCubicalComplexesDictionary §3.1
  are not needed: the Davis realization is an abstract simplicial complex with its topological
  realization.

This roadmap does not treat the theorems of Patterson and Sullivan, Benoist, Quint, Stuck and Zimmer
or Fraczyk and Gelander, the shadow lemma, the Hopf–Tsuji–Sullivan dichotomy, or the structure,
rigidity and classification theorems for buildings; existence statements that some definitions are
usually stated with (Patterson's construction, Tits's theorem on apartments, the Tits system of a
strongly transitive action, Davis's CAT(0) metric) are cited remarks.

## Exact supplier contracts

### From Mathlib

- Metric spaces and actions: `PseudoMetricSpace`, `MetricSpace`, `ProperSpace`, `IsIsometricSMul`,
  `Isometry`, `ContinuousMap` (compact-open topology), `MulAction.orbitRel`, `OnePoint`,
  `Topology.IsOpenEmbedding`, `DenseRange`, `closure`; `UpperHalfPlane` with `UpperHalfPlane.cosh_dist`.
- Sums and limits: `tsum`, `Filter.limsup`.
- Measures: `MeasureTheory.FiniteMeasure`, `MeasureTheory.ProbabilityMeasure`,
  `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.prod`,
  `RealRMK.rieszMeasure`.
- Groups: `ClosedSubgroup`, `CoxeterSystem`, `CoxeterMatrix`, `CoxeterSystem.length`.
- Linear algebra: `Matrix.charpoly`, `Polynomial.roots`, `spectralNorm` (the extension of the
  absolute value of a complete nonarchimedean `K`, under `IsUltrametricDist K`; over `ℝ` it is not
  the modulus, and the norm of `ℂ` is used there), `exteriorPower.map`, `Projectivization`,
  `spectralRadius`, `Module.End.iSup_maxGenEigenspace_eq_top`
  (`LinearAlgebra/Eigenspace/Triangularizable.lean`, over an algebraically closed field).
- Combinatorics and geometry: `AbstractSimplicialComplex`, `PreAbstractSimplicialComplex` (for
  subcomplexes), `SimpleGraph.Connected`,
  `SimpleGraph.dist`, `SimpleGraph.degree`, `AffineIsometryEquiv`, `EuclideanGeometry.reflection`,
  `InnerProductGeometry.angle`.

### From Tau Ceti

- `TauCeti.IsCATZeroSpace`; `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox`,
  `TauCeti.lipschitzWith_busemann` (`Topology/MetricSpace/Busemann/Basic.lean`), with the sign of the
  Conventions.
- `TauCeti.UpperHalfSpace`; `TauCeti.UpperHalfPlane.idealBoundary`,
  `TauCeti.UpperHalfPlane.idealConvexHull`.
- `Subgroup.IsLattice` (`MeasureTheory/Group/Lattice.lean`).
- `PreAbstractSimplicialComplex.IsPure`, `PreAbstractSimplicialComplex.SimplicialMap`,
  `TauCeti.AbstractSimplicialComplex.orderComplex`, `AbstractSimplicialComplex.Realization`,
  `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`.
- `CoxeterSystem.parabolic`, `TauCeti.TitsSystem`, `RootPairing.affineWeylGroup`,
  `RootPairing.Base.affineWeylCoxeterSystem`, `RootPairing.extendedAffineWeylGroup`.

### From TauCetiRoadmap.CATZeroSpaces

§1.3 (the quadrilateral inequality), §2.1 (Busemann convexity, continuity of segments), §3.1
(geodesically convex sets), §3.3 (nearest-point projections), §5.2 (the flat strip theorem).

### From TauCetiRoadmap.CATZeroSpacesPartII

§1.1 (the Euclidean comparison angle), §2.1 (the Alexandrov angle), §3.1 (CAT(κ)), §§3.3–3.5
(monotonicity in κ, examples, CAT(κ) with κ < 0 is Gromov hyperbolic), §6.5 (Riemannian manifolds of
curvature at most κ), §§12.1–12.3 (rays from a point, the cone topology, comparison with the Gromov
boundary).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

§2.2 (metrically proper actions), §3.2 (rays, asymptoty, the visual boundary as a set, the Gromov
bordification), §3.3 (slim triangles), §5.3 (parabolic points), §5.4 (geometrically finite
convergence actions, read on the limit set, in a cited remark and a Check of 2.3).

### From TauCetiRoadmap.GromovHyperbolicGroups

§4.1 (geodesic lines joining distinct boundary points of a proper geodesic hyperbolic space); §4.2
(visual metrics: the Gromov boundary of a proper geodesic hyperbolic space is compact metrizable).

### From TauCetiRoadmap.HigherTeichmullerTheoryDictionary

Conventions (real reductive groups, parabolic indexing); §3.1 (flag manifolds `G/P_Θ`); §3.2 (the
Cartan projection with `μ(g⁻¹) = ι(μ(g))`, and the bound on `μ(g₁g₂) − μ(g₁)` that it cites for the
class of GGKW17, used in a cited remark of 3.2); §4.2 (attracting fixed points by the derivative,
compared with those of 3.1); §5.1 (limit sets); §5.2 (`Hull(A)`).

### From TauCetiRoadmap.RealSemisimpleLieGroups

§4.4 (parabolic subgroups and `G/P`), §5.3 (the invariant metric and curvature), §5.5 (rank one, the
vector-valued distance), §5.6 (discrete subgroups acting on `G/K`), §5.7 (complex hyperbolic space).

§2.6 (the Jordan decomposition and the Jordan projection): for a Lie group `G` with
semisimple Lie algebra `𝔤₀`, a Cartan involution, a maximal abelian `𝔞 ⊆ 𝔭` and a positive system,
every `g ∈ G` is uniquely `g = g_e g_h g_u` with pairwise commuting factors, `Ad(g_e)` semisimple with
eigenvalues of modulus `1`, `g_h = lieExp X` with `X` hyperbolic and `g_u` unipotent; for connected
`G` the Jordan projection `λ(g) ∈ 𝔞̄⁺` is the element of the closed chamber conjugate to `X`.
Used: conjugation invariance, `λ(gⁿ) = nλ(g)`, `λ(g⁻¹) = ι(λ(g))`, the moduli `e^{α(λ(g))}` and
`1` of the eigenvalues of `Ad(g)`, and `λ(g) = diag(log|λ₁(g)|, …, log|λ_d(g)|)` for `SL_d(ℝ)`
with the standard data, in 3.1 and 3.2. §5.9 (the Jordan projection as asymptotic displacement):
for connected such `G` with a `CartanInvolution` datum, `λ(g) = lim_{n→∞} d_𝔞(o, gⁿ·o)/n`, with
`d_𝔞` the vector-valued distance of §5.5, that is `λ(g) = lim_{n→∞} μ(gⁿ)/n`; used in 3.2.

### From TauCetiRoadmap.LatticesInLieGroups

§1.1 (closed subgroups of finite covolume, uniqueness and full support of the invariant measure),
§2.1 (closed sets of the Fell topology), §2.2 (the Chabauty topology on `ClosedSubgroup G`,
compactness, the Hausdorff property, continuity of conjugation, the closed sets
`{H : H ∩ U = {1}}`). The Lean statements of 4.4 and 4.5 restate the topology of §2.2 as
`chabauty`, with the same generating sets, because a roadmap's Lean module is not imported.

### From other roadmaps

- GeometricTopology §7.1 (hyperbolic space `ℍⁿ` and its ball model).
- FuchsianOrbifoldsPartII §§0.1 and 0.2 (Fuchsian limit sets and the Nielsen core).
- BallQuotientsAndComplexHyperbolicLattices §1.5 (the Heisenberg group at the boundary).
- HyperbolicDynamicsAndThermodynamicFormalism §9.3 (geodesic flows) and §10.4 (in a cited remark).
- ProbabilisticAndMetricNumberTheory §4.9a (the invariant probability of a lattice quotient).
- ReflectionInvariantTheory §3.1 (chambers of finite reflection groups).
- ReductiveGroupsPartII §§RG2.1.4, RG2.2.1, RG2.2.2 and RG2.2.4, ArithmeticKTheory §3.2 and
  DistanceRegularGraphsCodesAndPolygons Layer 8 (instances in Checks, in the second API item of 5.2
  and in the cited item of 7.1).

## References

- [AB08] P. Abramenko, K. S. Brown, *Buildings*, Graduate Texts in Mathematics 248, Springer, 2008;
  cited by chapter.
- [AGV14] M. Abért, Y. Glasner, B. Virág, *Kesten's theorem for invariant random subgroups*, Duke Math.
  J. 163 (2014); arXiv:1201.3399v1.
- [BH99] M. R. Bridson, A. Haefliger, *Metric Spaces of Non-Positive Curvature*, Grundlehren 319,
  Springer, 1999; cited by chapter.
- [Bis25] C. J. Bishop, *Weil–Petersson curves, β-numbers, and minimal surfaces*, Ann. of Math. 202
  (2025), 1–78; the author's copy of the published version.
- [Dav08] M. W. Davis, *The Geometry and Topology of Coxeter Groups*, LMS Monographs 32, Princeton
  University Press, 2008; the author's manuscript, with the printed page numbers.
- [EK24] S. Evra, T. Kaufman, *Bounded degree cosystolic expanders of every dimension*, J. Amer. Math.
  Soc. 37 (2024); arXiv:1510.00839v3.
- [FG23] M. Fraczyk, T. Gelander, *Infinite volume and infinite injectivity radius*, Ann. of Math. 197
  (2023); arXiv:2101.00640v3.
- [Gel18] T. Gelander, *A lecture on invariant random subgroups*, arXiv:1503.08402v2.
- [GGKW17] F. Guéritaud, O. Guichard, F. Kassel, A. Wienhard, *Anosov representations and proper
  actions*, Geom. Topol. 21 (2017), 485–584; arXiv:1502.03811v5, whose numbering is cited.
- [GL23] I. Gekhtman, A. Levit, *Stationary random subgroups in negative curvature*,
  arXiv:2303.04237v4.
- [JW24] R. Ji, Y. Wu, *On ends of finite-volume noncompact manifolds of nonpositive curvature*,
  Invent. Math. 237 (2024); arXiv:1812.02295v3.
- [Kha26] O. Khalil, *Exponential mixing via additive combinatorics*, J. Amer. Math. Soc. 39 (2026);
  arXiv:2305.00527v3.
- [KL97] B. Kleiner, B. Leeb, *Rigidity of quasi-isometries for symmetric spaces and Euclidean
  buildings*, Publ. Math. IHÉS 86 (1997), 115–197.
- [LR24] J.-F. Lafont, L. Ruffoni, *Special cubulation of strict hyperbolization*, Invent. Math. 236
  (2024); arXiv:2206.03620v4.
- [LWW26] C. Lutsko, T. Weich, L. L. Wolf, *Polyhedral bounds on the joint spectrum and temperedness of
  locally symmetric spaces*, Duke Math. J. 175 (2026); arXiv:2402.02530v3.
- [OP25] D. Osajda, P. Przytycki, *Coxeter groups are biautomatic*, Invent. Math. 242 (2025);
  arXiv:2206.07804v2.
- [Qui02] J.-F. Quint, *Divergence exponentielle des sous-groupes discrets en rang supérieur*,
  Comment. Math. Helv. 77 (2002), 563–608; the author's copy, cited by section.
- [Rob03] T. Roblin, *Ergodicité et équidistribution en courbure négative*, Mém. Soc. Math. Fr. 95
  (2003).
- [Sta24] S. Stadler, *CAT(0) spaces of higher rank II*, Invent. Math. 235 (2024); arXiv:2212.07092v1.
- [Sul79] D. Sullivan, *The density at infinity of a discrete group of hyperbolic motions*, Publ.
  Math. IHÉS 50 (1979), 171–202.
- [Tso26] K. Tsouvalas, *Robust quasi-isometric embeddings inapproximable by Anosov representations*,
  Duke Math. J. 175 (2026); arXiv:2402.09339v4.
