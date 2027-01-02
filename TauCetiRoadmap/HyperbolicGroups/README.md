# Roadmap: hyperbolic spaces and hyperbolic groups

**Summary.** A metric space is hyperbolic, in Gromov's sense, when every four of its points are
arranged as four points of a tree would be, up to a fixed error `δ`. In a geodesic space this
says that every geodesic triangle is slim: each side lies within a fixed distance of the union of
the other two. A finitely generated group is hyperbolic when its word metric is. These notions and
the agreement of the two forms belong to CoarseGeometryOfGroupsDictionary. On them this roadmap
builds the geometric realization of a graph, the stability of quasi-geodesics, the invariance of
hyperbolic groups under quasi-isometry and their examples, Dehn's algorithm, and the structure of
centralizers. Its main source is Office Hour 9 of *Office Hours with a Geometric Group Theorist*.

The headline theorems are these.

- *Stability of quasi-geodesics.* In a geodesic space with `δ`-slim triangles, a
  `(c, b)`-quasi-geodesic and a geodesic with the same endpoints are at Hausdorff distance at most
  `R`, where `R` depends only on `δ`, `c` and `b`. Hence if `X` and `Y` are geodesic spaces, `Y`
  is hyperbolic and `X` embeds quasi-isometrically in `Y`, then `X` is hyperbolic.
- *Hyperbolic groups.* Whether the word metric of a finite generating family satisfies the
  four-point condition does not depend on the family, and is invariant under quasi-isometry of
  groups. A group acting by isometries, metrically properly and coboundedly on a nonempty geodesic
  space is hyperbolic if and only if the space is. The group `ℤ` and free groups of finite rank
  are hyperbolic; so is every group acting properly discontinuously with compact quotient on the
  hyperbolic plane. The group `ℤ²` is not hyperbolic.
- *Dehn's algorithm.* For a hyperbolic group and a finite generating family there is `k` such
  that every nonempty word representing the identity contains a subword of length at most `k`
  that is not geodesic. Hence the group is finitely presented, with a Dehn presentation, a word
  of length `n` representing the identity has area at most `n`, and the word problem is
  decidable.
- *Centralizers.* In a hyperbolic group, an element `g` of infinite order generates a
  quasi-isometrically embedded copy of `ℤ`, its centralizer contains `⟨g⟩` with finite index, and
  no subgroup is isomorphic to `ℤ²`.

Neighbours:
- **CoarseGeometryOfGroupsDictionary** supplies the four-point condition, slim triangles and
  their comparison, the notion of a hyperbolic group, quasi-isometries, quasi-geodesics, word
  metrics with their Cayley-graph distance, and metrically proper and cobounded actions;
  **QuasiIsometries** supplies the Milnor–Schwarz lemma.
- **HopfRinow**, a completed roadmap, owns in its Layer 4 the geodesic segments and geodesic
  spaces that Tau Ceti has; slim triangles are stated with them.
- **PolyhedralAndCubicalComplexesDictionary** owns cube complexes, those of dimension at most one
  being the metric realisations of graphs with unit edges; *Scope and ownership* says how the
  realization of §2.1 relates to them.
- **DehnFunctions** supplies area, the Dehn function, presentations by short relators and the
  equivalence between a recursive Dehn function and a decidable word problem.
- **FuchsianOrbifolds** owns discrete groups acting on the upper half-plane and Poincaré's polygon
  theorem; §4.4 makes its cocompact groups hyperbolic.

How to read the build: Layer 1 is the passage from a quasi-dense subspace to the whole space, and
the first examples. Layer 2 is geodesic spaces: the realization of a graph, slim polygons and the
hyperbolic plane. Layer 3 is the stability of quasi-geodesics. Layer 4 is hyperbolic groups. Layer
5 is local geodesics and Dehn's algorithm. Layer 6 is cyclic subgroups and centralizers.

## Conventions

- **Gromov product.** `Metric.gromovProduct w x y = (dist w x + dist w y - dist x y) / 2`, from
  Mathlib, written `(x | y)_w`.
- **Hyperbolic** always means the four-point condition: `Metric.IsHyperbolicWith X δ` says
  `min (x | y)_w (y | z)_w - δ ≤ (x | z)_w` for all `w, x, y, z`. The constant `δ` is a real
  number. This is the predicate of CoarseGeometryOfGroupsDictionary §3.1, Gromov's definition
  (gromov87), and `(δ)`-hyperbolicity in the sense of Bridson–Haefliger, Definition III.H.1.20.
- **Slim triangles** are a separate predicate, `Metric.HasSlimTrianglesWith X δ`, stated for
  geodesic triangles. Several textbooks, the Office Hours among them, call a geodesic space with
  `δ`-slim triangles `δ`-hyperbolic; here the two constants are kept apart, and are related by
  CoarseGeometryOfGroupsDictionary §3.3. For `δ ≥ 0` the predicate is equivalent to the
  `IsRipsHyperbolicWith X δ` of CoarseGeometryOfGroupsDictionary §3.1 (§2.2).
- **Geodesics** are Tau Ceti's: `TauCeti.IsGeodesicSegment γ x y` for `γ : ℝ → X` read on
  `[0, 1]`, with `dist (γ s) (γ t) = |s - t| * dist x y`; a geodesic space is
  `TauCeti.IsGeodesicSpace`. The *side* of a geodesic segment is the set `γ '' Set.Icc 0 1`.
- **Quasi-isometry constants.** CoarseGeometryOfGroupsDictionary §1.2 writes an
  `(L, C)`-quasi-isometric embedding with `L ≥ 1`, `C ≥ 0` and the lower bound
  `L⁻¹ * dist x x' - C ≤ dist (f x) (f x')`. The statements here take `c b : ℝ≥0` and write the
  lower bound as `dist x x' ≤ c * dist (f x) (f x') + c * b`: for `c ≥ 1` this is the same
  condition with `L = c` and `C = b`, and for `c < 1` it implies the one with `L = 1` and `C = b`.
- **Quasi-geodesics** are those of CoarseGeometryOfGroupsDictionary §1.3, with the constants
  written as above: functions on a closed interval, not assumed continuous.
- **Groups.** A hyperbolic group is finitely generated by definition. The four-point condition is
  imposed on the word metric itself, not on a Cayley graph: on the type synonym of `G` carrying
  the metric `dist g h = P.wordLength (g⁻¹ * h)` of CoarseGeometryOfGroupsDictionary §1.4. This
  text writes `P.WithWordMetric` for that synonym, a proposed name.
- **Names.** `Metric.IsHyperbolicWith` and `Metric.IsHyperbolic` are the names of a Mathlib pull
  request adding the file `Mathlib/Topology/MetricSpace/Hyperbolic.lean`, and
  `Group.Generators.IsHyperbolicWith` and `Group.IsHyperbolic` those of a second one, for groups
  (References). A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a name of another roadmap, cited with its section, or a proposed name for a
  target of this roadmap, said to be one where it occurs. The dot form of this text
  (`P.IsHyperbolicWith δ`) is the intended one; `Suggested.lean` declares its names inside the
  roadmap namespace, without the prefix `Metric`, where a name whose first explicit argument has a
  Mathlib or Tau Ceti type is applied as a function (`Group.Generators.IsHyperbolicWith P δ`).

## Layer 1: the four-point condition

### 1.1 Hyperbolic pseudometric spaces

The four-point condition is CoarseGeometryOfGroupsDictionary §3.1. For a pseudometric space `X` and
`δ : ℝ`, `Metric.IsHyperbolicWith X δ` is its predicate:
`min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z` for all `w x y z`. The
class `Metric.IsHyperbolic X` says that this holds for some `δ`; it is the "Gromov hyperbolic" of
that section. From the same section come:
- the distance form: `IsHyperbolicWith X δ` iff
  `dist x z + dist w y ≤ max (dist x y + dist w z) (dist y z + dist w x) + 2 * δ` for all
  `w x y z`;
- monotonicity in `δ`, and `0 ≤ δ` for nonempty `X`;
- invariance under isometries and passage to subspaces, hence to every space with an isometry
  into `X`, with the same constant;
- the passage from one base point, with constant `δ`, to all, with constant `2 * δ`;
- the hyperbolicity of bounded spaces, with the diameter as constant.

Prove, from a quasi-dense subspace to the whole space
(`IsHyperbolicWith.of_isometry_of_quasiDenseRange`): if `f : X → Y` is an isometry, every point of
`Y` is within `C` of its range and `X` is `δ`-hyperbolic, then `Y` is `(δ + 6 * C)`-hyperbolic.
CoarseGeometryOfGroupsDictionary §4.1 has the case of a group in the realization of its Cayley
graph, with `C = 1/2`, as a remark.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 3.1; Mathlib `Metric.gromovProduct`, `Isometry`.

**Checks.**

- The empty space is `δ`-hyperbolic for every real `δ`, negative ones included.
- The graph of `x ↦ |x|` in the Euclidean plane, with the restricted metric, is not hyperbolic,
  although `x ↦ (x, |x|)` is a surjective bilipschitz map from `ℝ`. The four-point condition is
  not invariant under quasi-isometry of arbitrary metric spaces, which is why Layer 3 assumes
  geodesic spaces.

### 1.2 First examples

Prove:
- **Trees.** For a tree `T` (Mathlib `SimpleGraph.IsTree`) and vertices `w x y z`,
  `T.dist x z + T.dist w y ≤ max (T.dist x y + T.dist w z) (T.dist y z + T.dist w x)`.
- **Ultrametric spaces.** A pseudometric space with `IsUltrametricDist` is `0`-hyperbolic
  (clayMargalit17, Office Hour 9, Exercise 1).
- **Free groups.** The word metric of the family `FreeGroup.of` is `0`-hyperbolic. Tau Ceti has
  the inequality at the base point `1`. Its `FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength`
  says that `FreeGroup.norm u + FreeGroup.norm v - FreeGroup.norm (u⁻¹ * v)` is twice the length
  of the longest common prefix of the reduced words of `u` and `v`, and
  `TauCeti.LyndonLength.min_map_add_map_sub_map_le`, applied to
  `TauCeti.LyndonLength.freeGroupNorm`, is the four-point inequality for these numbers. Left to
  prove: the word length of this family is `FreeGroup.norm`, and left invariance carries the
  inequality to every base point.
- **Euclidean spaces.** `EuclideanSpace ℝ (Fin n)` is hyperbolic iff `n ≤ 1`.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.4, 3.1; Mathlib `SimpleGraph.IsTree`,
`SimpleGraph.dist`, `IsUltrametricDist`, `FreeGroup.norm`; Tau Ceti
`FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength`, `TauCeti.LyndonLength.freeGroupNorm`,
`TauCeti.LyndonLength.min_map_add_map_sub_map_le`.

**Checks.**

- In the Euclidean plane with `w = 0`, `x = (t, 0)`, `y = (t, t)`, `z = (0, t)` and `t ≥ 0`:
  `(x | y)_w = (y | z)_w = t / √2` and `(x | z)_w = (1 - 1/√2) t`, so no `δ` works for all `t`.
- For the cycle graph on `4 n` vertices and four equally spaced vertices `w, x, y, z` in cyclic
  order, `dist x z + dist w y = 4 n` and the other two sums are `2 n`. The inequality for trees
  fails for cycles, and cycle graphs are not `δ`-hyperbolic with `δ` independent of `n`.

### Dependencies

CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 3.1; Mathlib `Metric.gromovProduct`; Tau Ceti
`FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength`,
`TauCeti.LyndonLength.min_map_add_map_sub_map_le`.

## Layer 2: geodesic hyperbolic spaces

### 2.1 The geometric realization of a graph

For a connected simple graph `Γ` on `V` define the pseudometric space `SimpleGraph.Realization Γ`
(a proposed name, like `SimpleGraph.Realization.vertex` below):
- its points are the vertices and the pairs of an edge and a parameter in the open interval
  `(0, 1)`, an edge being given with one of its two orientations, with `(e, s)` for one
  orientation identified with `(e, 1 - s)` for the other; a vertex is the point at parameter `0`
  of every edge leaving it;
- a point at parameter `s` on an edge from `u` to `u'` is at distance `s` from `u` and `1 - s`
  from `u'`;
- the distance between a point `p` on an edge with endpoints `u, u'` and a point `q` on an edge
  with endpoints `v, v'` is the least of the four numbers `d(p, a) + Γ.dist a b + d(b, q)`, for
  `a ∈ {u, u'}` and `b ∈ {v, v'}`, and, when `p` and `q` are on the same edge, of `|s - s'|`, with
  `s` and `s'` their parameters for one common orientation of that edge.

Define the vertex map `SimpleGraph.Realization.vertex : V → Γ.Realization`. Prove:
- this is a metric space, and `dist (vertex u) (vertex v) = Γ.dist u v`;
- every point is within `1/2` of a vertex, so the vertex map has quasi-dense range;
- the realization is a geodesic space (`TauCeti.IsGeodesicSpace`);
- it is a proper space iff `Γ` is locally finite;
- a graph automorphism induces an isometry of the realization commuting with the vertex map,
  functorially.

(bridsonHaefliger99, I.1.9, for edges of length one.)

*Needs:* CoarseGeometryOfGroupsDictionary §1.2; Mathlib `SimpleGraph.dist`,
`SimpleGraph.Connected`, `SimpleGraph.LocallyFinite`; Tau Ceti `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment`.

**Checks.**

- For the graph on `ℤ` with `m` adjacent to `m + 1`, the realization is isometric to `ℝ`.
- For the graph with one edge, the realization is isometric to `[0, 1]`.
- For the triangle graph `K₃`, the midpoints of two edges are at distance `1`, and the midpoint
  of an edge is at distance `3/2` from the opposite vertex, along two geodesics.
- The star with countably many edges at one vertex is connected and not locally finite, and its
  realization is not proper: the closed ball of radius `1` about the centre is not compact.

### 2.2 Slim triangles

Define `Metric.HasSlimTrianglesWith X δ`: for all `x y z` and all geodesic segments `γ₁` from `x`
to `y`, `γ₂` from `y` to `z` and `γ₃` from `x` to `z`, every point of the side of `γ₃` is within
`δ` of a point of the side of `γ₁` or of `γ₂`. The predicate `IsRipsHyperbolicWith X δ` of
CoarseGeometryOfGroupsDictionary §3.1 asks instead that the side lie in the closed thickening
`Metric.cthickening δ` of the union of the other two. Prove, for every pseudometric space `X`:
- for `δ ≥ 0`, `HasSlimTrianglesWith X δ` iff `IsRipsHyperbolicWith X δ`. A point of the closed
  thickening is one whose distance to the set, an infimum, is at most `δ`. The sides are compact,
  being images of `[0, 1]` under Lipschitz maps, so the infimum is attained, also when it equals
  `δ`;
- for `δ < 0`, `HasSlimTrianglesWith X δ` holds only for empty `X`, by the constant triangles,
  whereas `IsRipsHyperbolicWith X δ` is `IsRipsHyperbolicWith X 0`, the thickening being the
  closure;
- **polygons**: with `δ`-slim triangles in a geodesic space, every point of one side of a geodesic
  `n`-gon, `n ≥ 3`, is within `(n - 2) * δ` of the union of the other sides.

By the first two, the results of CoarseGeometryOfGroupsDictionary §3.3 hold for
`HasSlimTrianglesWith`, for every real `δ`:
- in a geodesic space, `δ`-slim triangles imply `IsHyperbolicWith X (3 * δ)`;
- in every pseudometric space, `IsHyperbolicWith X δ` implies `(3 * δ)`-slim triangles;
- hence a geodesic space is hyperbolic iff its triangles are `δ`-slim for some `δ`;
- for a geodesic segment from `x` to `y` with side `s`, and every `p`,
  `gromovProduct p x y ≤ Metric.infDist p s` in every pseudometric space, and
  `Metric.infDist p s ≤ gromovProduct p x y + 2 * δ` in a geodesic space with `δ`-slim triangles
  (the route of that section).

(bridsonHaefliger99, Definition III.H.1.1 and Proposition III.H.1.22.)

*Needs:* CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `Metric.infDist`,
`Metric.cthickening`, `IsCompact.cthickening_eq_biUnion_closedBall`,
`Metric.cthickening_of_nonpos`; Tau Ceti `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`.

**Checks.**

- On a one-point space `IsRipsHyperbolicWith X (-1)` holds and `HasSlimTrianglesWith X (-1)` does
  not.
- Slim triangles give hyperbolicity only in a geodesic space. The points of the Euclidean plane
  with rational coordinates, with the restricted metric, have no geodesic segment between two
  distinct points, so all their geodesic triangles are `0`-slim; the space is not hyperbolic,
  being dense in the plane (§1.1).

### 2.3 The hyperbolic plane

Prove that Mathlib's upper half-plane `ℍ`, with its metric, is a geodesic space in Tau Ceti's
sense (`isGeodesicSpace_upperHalfPlane`) and is hyperbolic (`isHyperbolicWith_upperHalfPlane`):
`Metric.IsHyperbolicWith ℍ (Real.log 24)`.

*Proof sketch.* For `p, q : ℍ` put `M p q = max (max p.im q.im) |p.re - q.re|` and
`D p q = Real.log (M p q ^ 2 / (p.im * q.im))`. By Mathlib's `UpperHalfPlane.cosh_dist`,
`cosh (dist p q) = (|p.re - q.re| ^ 2 + p.im ^ 2 + q.im ^ 2) / (2 * p.im * q.im)`, which lies
between `M p q ^ 2 / (2 * p.im * q.im)` and `3 * M p q ^ 2 / (2 * p.im * q.im)`; with
`exp d / 2 ≤ cosh d ≤ exp d` this gives `D p q - log 2 ≤ dist p q ≤ D p q + log 3`. The function
`M` is symmetric and positive, and `M p r ≤ 2 * max (M p q) (M q r)`. Any such function satisfies
`M x w * M y z ≤ 4 * max (M x y * M z w) (M x z * M y w)`: exchanging `x` with `w` and `y` with `z`
where necessary, let `M x y` be the least of the four factors on the right; then
`M x w ≤ 2 * M y w` and `M y z ≤ 2 * M x z`. Taking logarithms, the terms `log p.im` cancel between
the two sides, and the distance form of CoarseGeometryOfGroupsDictionary §3.1 holds with
`2 * δ = 2 * log 4 + 2 * log 3 + 2 * log 2`. The constant is not optimal.

*Needs:* CoarseGeometryOfGroupsDictionary §3.1; Mathlib `UpperHalfPlane.cosh_dist`, the metric on
`UpperHalfPlane`; Tau Ceti `TauCeti.IsGeodesicSpace`.

**Checks.**

- For `p = I` and `q = t * I` with `t ≥ 1`: `dist p q = log t = D p q`.
- For `p = I` and `q = t + I`: `cosh (dist p q) = 1 + t² / 2`, and `D p q = 2 * log (max 1 |t|)`.
- The sets `{z | z.im = c}` are not geodesic: for large `t` the points `I` and `t + I` are at
  distance about `2 log t`, far less than `t`.

### Dependencies

CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.3; Mathlib `SimpleGraph.dist`,
`Metric.cthickening`, `UpperHalfPlane.cosh_dist`; Tau Ceti `TauCeti.IsGeodesicSpace`.

## Layer 3: stability of quasi-geodesics

### 3.1 The Morse lemma

Prove (`HasSlimTrianglesWith.exists_hausdorffDist_le`): for `δ : ℝ` and `c b : ℝ≥0` there is `R`
such that in every geodesic space `X` with `δ`-slim triangles, for every `(c, b)`-quasi-geodesic
`γ` on `[t, t']` and every geodesic segment `σ` from `γ t` to `γ t'`,
`Metric.hausdorffDist (γ '' Set.Icc t t') (σ '' Set.Icc 0 1) ≤ R`.

`Suggested.lean` restates the quasi-geodesics of CoarseGeometryOfGroupsDictionary §1.3 as
`IsQuasiGeodesicWith`, with the constants written as in Conventions.

*Proof sketch.* Replace `γ` by the chain of its values at the points `t + k` and at `t'`, with
steps of length at most `c + b`. By the lower quasi-geodesic bound, two members of the chain at
distance `d` are at most `c * d + c * b + 1` steps apart. If two members are at most `n` steps
apart, `n ≥ 1`, then halving the chain between them at most `log₂ n + 1` times and using slimness
each time puts every point of a geodesic between them within `δ * (log₂ n + 1) + (c + b)` of the
chain. Let `D` be the greatest distance from a point of `σ` to the chain, attained at `p`, and
suppose `D > 2 * δ`. On each side of `p` take the point of `σ` at distance `2 * D` from `p`, or the
endpoint of `σ` if that is nearer, and join it by a geodesic to a nearest member of the chain. These
two geodesics stay at distance at least `D` from `p`, and the two members are at distance at most
`6 * D`, so at most `n = 6 * c * D + c * b + 1` steps apart. By §2.2 for quadrilaterals, `p` is
within `2 * δ` of a geodesic between the two members. Hence `D ≤ δ * (log₂ n + 3) + (c + b)`, which
bounds `D`. The reverse inclusion follows by a connectedness argument along the geodesic.
(clayMargalit17, Office Hour 9, §9.4; bridsonHaefliger99, Theorem III.H.1.7.)

*Needs:* §2.2; CoarseGeometryOfGroupsDictionary §1.3; Mathlib `Metric.hausdorffDist`.

**Checks.**

- For `c = 1`, `b = 0` and `γ` itself a geodesic from `x` to `y`, parametrized by arc length, the
  statement is that two geodesics with the same endpoints are within `δ` of each other, with
  `R = δ`.
- In the Euclidean plane the statement fails: the logarithmic spiral of QuasiIsometries §2.3 is a
  `(√2, 0)`-quasi-geodesic on `[0, T]` leaving every neighbourhood of the segment joining its
  endpoints.

### 3.2 Invariance under quasi-isometric embeddings

Prove:
- `IsQuasiIsometricEmbedding.exists_hasSlimTrianglesWith`: if `X`, `Y` are geodesic spaces,
  `f : X → Y` is a quasi-isometric embedding and `Y` has `δ`-slim triangles, then `X` has
  `δ'`-slim triangles for some `δ'`;
- hence, for geodesic spaces, `Metric.IsHyperbolic` passes from `Y` to `X` along a
  quasi-isometric embedding, and is invariant under quasi-isometry;
- **Cayley graphs.** For a generating family `P` of a group, `P.WithWordMetric` is hyperbolic iff
  the realization of its Cayley graph `SimpleGraph.mulCayley (Set.range P.val)` is: by the
  Cayley-graph distance of CoarseGeometryOfGroupsDictionary §1.4 the vertex map is an isometry,
  and it has quasi-dense range (§§1.1, 2.1).

`Suggested.lean` states the first of these with the two inequalities of a `(c, b)`-quasi-isometric
embedding (CoarseGeometryOfGroupsDictionary §1.2, in the form of Conventions) as its hypothesis.

*Needs:* §§1.1, 2.1, 2.2, 3.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 3.1, 3.3.

**Checks.**

- The inclusion of `ℝ` in the Euclidean plane is an isometry; `ℝ` is hyperbolic and the plane is
  not, so hyperbolicity passes backwards along embeddings and not forwards.
- For non-geodesic spaces the statement fails: §1.1, the graph of `|x|`.

### Dependencies

Layers 1–2; CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 3.1, 3.3.

## Layer 4: hyperbolic groups

### 4.1 The definition

Hyperbolic groups are those of CoarseGeometryOfGroupsDictionary §4.1: for some finite set
generating `G`, the word metric is Gromov hyperbolic. The definition includes finite generation,
and that section shows that finite groups are hyperbolic. The statements here use generating
families in place of sets. For `P : Group.Generators G ι` define `P.IsHyperbolicWith δ` as
`Metric.IsHyperbolicWith P.WithWordMetric δ`, and the class `Group.IsHyperbolic G`: there are `n`,
a generating family `P : Group.Generators G (Fin n)` and `δ` with `P.IsHyperbolicWith δ`. Prove:
- **agreement**: `Group.IsHyperbolic G` iff `G` is hyperbolic in the sense of
  CoarseGeometryOfGroupsDictionary §4.1, since the word length of a family is that of the set of
  its values;
- **independence of the generating family** (`Group.isHyperbolic_iff`): for a generating family
  `P` with finite index type, `Group.IsHyperbolic G` iff `P.IsHyperbolicWith δ` for some `δ`.
  CoarseGeometryOfGroupsDictionary §4.1 cites this (druțuKapovich18, Corollary 11.43) and does not
  prove it.

`Suggested.lean` takes as its definition of `P.IsHyperbolicWith δ` the distance form of
CoarseGeometryOfGroupsDictionary §3.1, written for the distances `P.wordLength (g⁻¹ * h)`.

*Proof sketch of independence.* By §3.2 the question is whether the realization of the Cayley
graph is hyperbolic; the realizations for two finite families are geodesic spaces, quasi-isometric
by the change of generators of CoarseGeometryOfGroupsDictionary §1.4 and by §2.1 here.

*Needs:* §§2.1, 3.2; CoarseGeometryOfGroupsDictionary §§1.4, 3.1, 4.1; Mathlib
`Group.Generators`, `Group.Generators.ofSet`.

**Checks.**

- `ℤ` with the family `(1)` is `0`-hyperbolic (CoarseGeometryOfGroupsDictionary §4.1). With the
  family `(2, 3)` the points `0, 1, 2, 3` have word distances `d(0,1) = d(1,2) = d(2,3) = 2` and
  `d(0,2) = d(1,3) = d(0,3) = 1`. The three sums of opposite pairs are `4`, `3` and `2`, so
  `IsHyperbolicWith δ` forces `δ ≥ 1/2`. The constant changes with the generators; that some
  constant exists does not.
- The trivial group is hyperbolic with `n = 0`.

### 4.2 Invariance

Prove:
- `Group.IsHyperbolic.of_quasiIsometric`: if `G` and `H` are finitely generated groups that are
  quasi-isometric in the sense of CoarseGeometryOfGroupsDictionary §1.4 and `G` is hyperbolic, so
  is `H`;
- a subgroup of finite index of a finitely generated group `G` is hyperbolic iff `G` is; the
  quotient of `G` by a finite normal subgroup is hyperbolic iff `G` is;
- **geometric actions** (`Group.isHyperbolic_iff_of_isCoboundedSMul`): if `G` acts by isometries,
  metrically properly and coboundedly on a nonempty geodesic space `X`, then `G` is hyperbolic iff
  `X` is.

`Suggested.lean` states the first of these for generating families `P` of `G` and `Q` of `H` with
finite index types and a map `f : G → H` that is a `(c, b)`-quasi-isometric embedding of the word
metric of `P` into that of `Q`, in the form of Conventions, with every element of `H` within `C`
of its range; by the two forms of CoarseGeometryOfGroupsDictionary §1.2 such a map exists
exactly when the two word metrics are quasi-isometric. It states the third with the two
conditions on the action written out as hypotheses, in the words of the cobounded and metrically
proper actions of CoarseGeometryOfGroupsDictionary §§2.1 and 2.2.

*Needs:* §§3.2, 4.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2;
QuasiIsometries §§2.2, 4.3, 5.2.

**Checks.**

- The infinite dihedral group `DihedralGroup 0` is hyperbolic: it acts geometrically on `ℝ`
  (QuasiIsometries §4.3).

### 4.3 Examples and non-examples

Prove:
- `Multiplicative ℤ` is hyperbolic (`Group.isHyperbolic_multiplicative_int`); `FreeGroup α` is
  hyperbolic for finite `α` (`Group.isHyperbolic_freeGroup`); a finitely generated group with a
  free subgroup of finite index is hyperbolic;
- `Multiplicative (Fin n → ℤ)` is hyperbolic iff `n ≤ 1`
  (`Group.isHyperbolic_multiplicative_pi_int_iff`); in particular `ℤ²` is not hyperbolic;
- the product `G × H` of two infinite finitely generated groups is not hyperbolic.

*Proof sketch of the last.* Otherwise, for word metrics with the product family,
`dist (g, 1) (1, h) = |g| + |h|`, and the four points `(1, 1)`, `(g, 1)`, `(g, h)`, `(1, h)` with
`|g| = |h| = m` violate the distance form of CoarseGeometryOfGroupsDictionary §3.1 for large `m`;
infinite finitely generated groups have elements of every word length.

*Needs:* §§1.2, 4.1, 4.2; CoarseGeometryOfGroupsDictionary §§1.4, 3.1; QuasiIsometries §5.3.

**Checks.**

- `ℤ × ℤ/2` is hyperbolic: the hypothesis that both factors are infinite is needed.
- `FreeGroup (Fin 2) × Multiplicative ℤ` is not hyperbolic.

### 4.4 Groups acting on the hyperbolic plane

Prove that a subgroup `Γ` of `SL(2, ℝ)` whose action on `ℍ` is properly discontinuous, with
compact orbit space `MulAction.orbitRel.Quotient Γ ℍ`, is a hyperbolic group
(`Group.isHyperbolic_of_properlyDiscontinuousSMul_upperHalfPlane`). This is §4.2 for `X = ℍ`, with
§2.3 and Mathlib's `ProperSpace ℍ`.

The surface group of genus `g ≥ 2` is hyperbolic as soon as it is realized as such a subgroup
(clayMargalit17, §9.3); that realization is an application of Poincaré's polygon theorem,
FuchsianOrbifolds §2.3, and is not a target here.

*Needs:* §§2.3, 4.2; CoarseGeometryOfGroupsDictionary §§2.1, 2.2; Mathlib the action of
`SL(2, ℝ)` on `UpperHalfPlane`, `ProperlyDiscontinuousSMul`, `MulAction.orbitRel.Quotient`.

**Checks.**

- `SL(2, ℤ)` acts properly discontinuously on `ℍ` and its orbit space is not compact; the
  statement does not apply to it.

### Dependencies

Layers 1–3; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 4.1;
QuasiIsometries §§2.2, 4.3, 5.2, 5.3.

## Layer 5: local geodesics and Dehn's algorithm

### 5.1 Local geodesics

For `k : ℝ` and `c : ℝ → X` define `Metric.IsLocalGeodesic k c a b`: for all `s, t` in
`Set.Icc a b` with `|s - t| ≤ k`, `dist (c s) (c t) = |s - t|`. Prove, in a geodesic space with
`δ`-slim triangles and for `k > 8 * δ`:
- the image of a `k`-local geodesic on `[a, b]` lies in the `2 * δ`-neighbourhood of the side of
  every geodesic segment from `c a` to `c b` (`IsLocalGeodesic.exists_dist_le`);
- a `k`-local geodesic on `[a, b]` with `a ≤ b` and `c a = c b` has `a = b`
  (`IsLocalGeodesic.eq_of_apply_eq`).

(bridsonHaefliger99, Theorem III.H.1.13.)

*Needs:* §2.2.

**Checks.**

- On the circle of length `L`, a geodesic space, the closed curve going once around at unit speed
  is a `k`-local geodesic exactly for `k ≤ L / 2`, and is closed. The circle has
  `(L / 4)`-slim triangles and not better, so the hypothesis cannot be weakened to
  `k ≥ 2 * δ`.

### 5.2 Words that are locally geodesic

Let `G` be a hyperbolic group and `P` a generating family with finite index type. Prove
(`exists_forall_wordProd_ne_one`) that there is `k : ℕ` such that every nonempty word
`l : List (ι × Bool)`, all of whose subwords (`List.IsInfix`) of length at most `k` are geodesic
(Mathlib's `P.IsGeodesic`), has `P.wordProd l ≠ 1`.

Equivalently: every nonempty word with product `1` has a subword of length at most `k` that is
not geodesic.

*Proof sketch.* A word all of whose subwords of length at most `k` are geodesic traces a
`(k - 1)`-local geodesic in the realization of the Cayley graph (§2.1): two parameters at distance
at most `k - 1` lie on a subpath of at most `k` edges. When `P.IsHyperbolicWith δ`, the
realization is `(δ + 3)`-hyperbolic by §§1.1 and 3.2, so its triangles are `3 * (δ + 3)`-slim by
§2.2; apply §5.1 with `k - 1` in place of `k`, for `k` with `k - 1 > 8 * (3 * (δ + 3))`.

*Needs:* §§1.1, 2.1, 2.2, 3.2, 4.1, 5.1; CoarseGeometryOfGroupsDictionary §1.4; Mathlib
`Group.Generators.IsGeodesic`, `List.IsInfix`.

**Checks.**

- For a free group and its basis, `k = 2` works: the words all of whose subwords of length `2`
  are geodesic are the reduced words.
- For `ℤ²` with its standard family no `k` works: with `m = max 1 k`, the word `aᵐ bᵐ a⁻ᵐ b⁻ᵐ` is
  nonempty, has product `1`, and all its subwords of length at most `k` are geodesic.

### 5.3 Dehn presentations

For `P : Group.Presentation G α` define `P.IsDehn`: for every `w ∈ P.lift.ker`
with `w ≠ 1` there are `x u v y : FreeGroup α` with `w = x * u * y`,
`FreeGroup.norm w = FreeGroup.norm x + FreeGroup.norm u + FreeGroup.norm y`,
`FreeGroup.norm v < FreeGroup.norm u` and `u * v⁻¹ ∈ Group.conjugatesOfSet P.symmRel`. Here
`P.symmRel = P.rel ∪ P.rel⁻¹` and `P.area` are those of DehnFunctions §1.1, and `P.dehn` is that
of DehnFunctions §1.2. Prove:
- for a Dehn presentation, `P.area w ≤ FreeGroup.norm w` for `w ∈ P.lift.ker`, and
  `P.dehn n ≤ n` when `α` is finite;
- **Dehn presentations exist** (clayMargalit17, Theorem 9.2): for a hyperbolic group `G`, a
  generating family `P` with finite index type and `k` as in §5.2, the kernel of `P.lift` is the
  normal closure of its elements of norm at most `2 * k`, and the presentation
  `P.presentationOfNormLE (2 * k)` of DehnFunctions §3.2 is a Dehn presentation. Hence `G` has,
  for some `n`, a Dehn presentation over `Fin n` with finitely many relators
  (`Group.IsHyperbolic.exists_isDehn`);
- **the linear bound on area** (`Group.IsHyperbolic.exists_presentation_area_le`): hence a
  hyperbolic group `G` has, for some `n`, a presentation `P : Group.Presentation G (Fin n)` with
  `P.rel` finite and `P.area w ≤ FreeGroup.norm w` for all `w ∈ P.lift.ker`;
- hence a hyperbolic group is finitely presented (`Group.IsHyperbolic.isFinitelyPresented`),
  `Group.IsDehnFunction G 0` in the sense of DehnFunctions §3.1, and for every finite presentation
  `P` of `G` the word problem is decidable, by DehnFunctions §6.2
  (`Group.IsHyperbolic.computablePred_wordProd_eq_one`, in the form
  `ComputablePred fun l ↦ P.wordProd l = 1` of that section).

`Suggested.lean` declares `IsDehn` with `P.rel ∪ P.rel⁻¹` for `P.symmRel`, and states the linear
bound with the area written out: every `w ∈ P.lift.ker` is the product of a list of at most
`FreeGroup.norm w` elements of `Group.conjugatesOfSet (P.rel ∪ P.rel⁻¹)`.

*Proof sketch.* A reduced word `w ≠ 1` in the kernel has a subword `u` of length at most `k` that
is not geodesic; with `v` a geodesic word for the same element, `u * v⁻¹` is in the kernel and has
norm at most `2 * k`. Replacing `u` by `v` shortens `w` and changes it by one conjugate of a
relator.

*Needs:* §5.2; DehnFunctions §§1.1, 1.2, 3.1, 3.2, 6.2; Mathlib `Group.Presentation`,
`Group.IsFinitelyPresented`, `Group.conjugatesOfSet`, `FreeGroup.norm`, `ComputablePred`.

**Checks.**

- A presentation without relators is a Dehn presentation, vacuously.
- `⟨a | a²⟩` is a Dehn presentation of `ℤ/2`: a nontrivial reduced word in the kernel is `a^{2m}`
  with `m ≠ 0`, and contains `u = a^{±2}` with `v = 1`.
- `⟨a, b | a b a⁻¹ b⁻¹⟩` is not a Dehn presentation: its Dehn function is quadratic
  (DehnFunctions §5.3).

### Dependencies

Layers 1–4; CoarseGeometryOfGroupsDictionary §1.4; DehnFunctions Layers 1, 3 and 6.

## Layer 6: cyclic subgroups and centralizers

### 6.1 Elements of infinite order

Let `G` be a hyperbolic group, `P` a generating family with finite index type and `g : G` of
infinite order. Prove (`exists_mul_abs_le_wordLength_zpow`) that `n ↦ g ^ n` is a quasi-isometric
embedding of `ℤ` into `P.WithWordMetric`: there is `ε > 0` with
`ε * |n| ≤ P.wordLength (g ^ n)` for all `n : ℤ`.

§§3.1 and 5.1 are applied in the realization of the Cayley graph of `P` (§2.1), which is
hyperbolic by §§1.1 and 3.2 and so has slim triangles by §2.2.

(clayMargalit17, Office Hour 9, §9.2; bridsonHaefliger99, Chapter III.Γ, Section 3.)

*Needs:* §§1.1, 2.1, 2.2, 3.1, 3.2, 4.1, 5.1; CoarseGeometryOfGroupsDictionary §1.2.

**Checks.**

- The upper bound `P.wordLength (g ^ n) ≤ P.wordLength g * |n|` holds in every group; the lower
  bound is the content.
- In `BaumslagSolitar 1 2` of DehnFunctions §5.4, `a ^ (2 ^ k) = s⁻ᵏ a sᵏ` has word length at most
  `2 k + 1`, so `n ↦ a ^ n` is not a quasi-isometric embedding and the group is not hyperbolic.

### 6.2 Centralizers and abelian subgroups

Let `G` be a hyperbolic group and `g : G` of infinite order. Prove:
- the subgroup `Subgroup.zpowers g` has finite index in `Subgroup.centralizer {g}`
  (`finiteIndex_zpowers_subgroupOf_centralizer`);
- `G` has no subgroup isomorphic to `Multiplicative (ℤ × ℤ)` (`not_injective_of_int_prod_int`,
  stated as: no homomorphism `Multiplicative (ℤ × ℤ) →* G` is injective);
- an abelian subgroup of `G` containing an element of infinite order has an infinite cyclic
  subgroup of finite index (Mathlib `Group.IsVirtuallyCyclic`).

*Proof sketch.* Work in the realization of the Cayley graph (§2.1), which has `δ`-slim triangles
for some `δ` by §§1.1, 3.2 and 2.2; let `|x|` be the word length of `x`. By §6.1 and
CoarseGeometryOfGroupsDictionary §1.3, `γ s = g ^ ⌊s⌋` is a quasi-geodesic on every `[-N, N]`, with
constants independent of `N`. By §3.1 there is `R`, independent of `N`, such that `γ` and a geodesic
`σ` between its endpoints are each within `R` of the other. If `h` commutes with `g`, the same holds
for `h • γ` and `h • σ`, and the endpoints of `h • γ` are at distance `|h|` from those of `γ`. By
§6.1 choose `N : ℕ` with `|g ^ N| > |h| + R + 2 * δ`. A point `q` of `h • σ` within `R` of `h` is
then farther than `2 * δ` from the geodesics joining corresponding endpoints. So `q` is within
`2 * δ` of `σ`, by §2.2 for quadrilaterals, and `h` is within `2 * R + 2 * δ` of `⟨g⟩`. This bound
does not depend on `h` and balls in `G` are finite, so `⟨g⟩` has finite index in the centralizer. A
subgroup `ℤ²` would lie in the centralizer of each of its nontrivial elements.

*Needs:* §§1.1, 2.1, 2.2, 3.1, 3.2, 6.1; CoarseGeometryOfGroupsDictionary §§1.3, 1.4; Mathlib
`Subgroup.centralizer`, `Subgroup.zpowers`, `Group.IsVirtuallyCyclic`.

**Checks.**

- In a free group of finite rank the centralizer of `g ≠ 1` is infinite cyclic; `⟨g⟩` has finite
  index in it, equal to the exponent of `g` as a power of its root.
- The integral Heisenberg group contains `ℤ²`, generated by a non-central generator and the
  centre, so it is not hyperbolic (clayMargalit17, Office Hour 9, §9.2).

### Dependencies

Layers 1–5; CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4.

## Downstream consumers

- **GrowthOfGroups**: that hyperbolicity of a group does not depend on the generating family
  (§4.1), for rational growth series.
- **AsymptoticDimension**: slim triangles (§2.2) and hyperbolic groups (§4.1), for finite
  asymptotic dimension.
- **RightAngledArtinGroups** and **ThompsonGroupF**: the criterion of §6.2 for a group not to be
  hyperbolic; RightAngledArtinGroups also uses the free groups of §4.3. **LamplighterGroups**:
  finite presentability (§5.3).

## Scope and ownership

- **Owned here.** Hyperbolicity from a quasi-dense subspace, and the first examples of hyperbolic
  spaces (Layer 1); the geometric realization of a connected graph, the form of slim triangles
  with an attained distance and its agreement with the thickening form, slim polygons, the
  hyperbolicity of the upper half-plane (Layer 2); stability of quasi-geodesics and invariance of
  hyperbolicity for geodesic spaces (Layer 3); independence of hyperbolicity of a group from the
  generating family, its invariance under quasi-isometry and geometric actions, and examples
  (Layer 4); local geodesics, Dehn presentations, the linear bound on area and the word problem
  (Layer 5); quasi-isometrically embedded cyclic subgroups, centralizers and the absence of `ℤ²`
  (Layer 6).
- **Supplied by Mathlib at the pin.** The Gromov product, graph distance and trees, ultrametric
  distances, the upper half-plane with its metric and its `SL(2, ℝ)`-action, Hausdorff distance,
  virtually cyclic groups.
- **Supplied by Tau Ceti.** Geodesic segments and geodesic spaces.
- **Left to CoarseGeometryOfGroupsDictionary.** The four-point condition with its distance form
  and the change of base point, slim triangles and their comparison with the four-point
  condition, the bounds between Gromov products and distances to geodesics, the definition of a
  hyperbolic group and the hyperbolicity of finite groups (its §§3.1, 3.3, 4.1). Quasi-isometric
  embeddings and quasi-isometries, quasi-geodesics, word metrics with their Cayley-graph distance
  and change of generators, quasi-isometry of finitely generated groups, metrically proper and
  cobounded actions. The Gromov boundary and the action of a hyperbolic group on it (its §§3.2,
  4.3), quasiconvex subgroups (its §4.2) and relatively hyperbolic groups (its §6.2), none of
  which is used here.
- **Left to PolyhedralAndCubicalComplexesDictionary.** The cube complex of dimension at most one
  given by a Serre graph (its §4.1), with the string pseudometric (its §2.2) and its values on
  vertices (its §7.3). For a connected simple graph the realization of §2.1 is isometric to it.
  §2.1 gives the metric by an explicit formula and proves what those sections do not prove: that
  it is a metric, geodesicity in the sense of Tau Ceti, the distance `1/2` to the vertices,
  properness exactly for locally finite graphs, and the action of graph automorphisms. The later
  layers use the realization of §2.1.
- **Left to QuasiIsometries.** The Milnor–Schwarz lemma, the quasi-isometries given by subgroups
  of finite index and by finite kernels, and the quasi-isometry of `ℤⁿ` with Euclidean space.
- **Left to DehnFunctions.** Area, Dehn functions, their invariance, and the equivalence between
  recursive Dehn functions and decidable word problems.
- **Left to FuchsianOrbifolds.** Discrete subgroups of `PSL(2, ℝ)`, fundamental polygons and
  Poincaré's theorem, hence the realization of surface groups.
- **Left to CATZeroSpaces.** Comparison geometry; no comparison with `CAT(-1)` spaces is made
  here.
- **Not in scope.** The converse to §5.3, that a finitely presented group with a linear, or
  subquadratic, Dehn function is hyperbolic; thin triangles, insize and the divergence of
  geodesics; quasi-hyperbolicity of coarsely geodesic spaces as a separate notion; finiteness of
  the number of conjugacy classes of elements of finite order, and the Rips complex; the conjugacy
  problem; small cancellation theory; hyperbolicity of random groups.

## Exact supplier contracts

### From Mathlib

- `Metric.gromovProduct` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`).
- `Metric.cthickening`, `Metric.cthickening_of_nonpos`,
  `IsCompact.cthickening_eq_biUnion_closedBall` (`Mathlib/Topology/MetricSpace/Thickening.lean`).
- `Metric.infDist`, `Metric.hausdorffDist`
  (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`); `IsUltrametricDist`
  (`Mathlib/Topology/MetricSpace/Ultra/Basic.lean`); `Isometry`, `ProperSpace`.
- `SimpleGraph.dist` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`), `SimpleGraph.IsTree`
  (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`), `SimpleGraph.Connected`,
  `SimpleGraph.LocallyFinite`.
- `UpperHalfPlane`, `UpperHalfPlane.cosh_dist`, its metric, properness and the isometric action
  of `SL(2, ℝ)` (`Mathlib/Analysis/Complex/UpperHalfPlane/Metric.lean`).
- `Group.Generators`, `Group.Generators.ofSet` (`Mathlib/GroupTheory/Generators.lean`);
  `Group.Generators.IsGeodesic`, `Group.Generators.wordLength`
  (`Mathlib/Geometry/Group/WordMetric.lean`); `FreeGroup.norm`.
- `Group.Presentation` (`Mathlib/GroupTheory/Presentation.lean`), `Group.IsFinitelyPresented`
  (`Mathlib/GroupTheory/FinitelyPresentedGroup.lean`), `Group.conjugatesOfSet`; `ComputablePred`
  (`Mathlib/Computability/RE.lean`).
- `Subgroup.centralizer`, `Subgroup.zpowers`; `Group.IsVirtuallyCyclic`
  (`Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`); `DihedralGroup`.
- `ProperlyDiscontinuousSMul` (`Mathlib/Topology/Algebra/ConstMulAction.lean`);
  `MulAction.orbitRel.Quotient` (`Mathlib/GroupTheory/GroupAction/Defs.lean`).

### From Tau Ceti

- `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`
  (`TauCeti/Topology/MetricSpace/Length.lean`).
- `FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength`
  (`TauCeti/GroupTheory/FreeGroup/Reduce.lean`): the norm of `u⁻¹ * v` in terms of the longest
  common prefix of the reduced words. Consumed in §1.2.
- `TauCeti.LyndonLength.freeGroupNorm` (`TauCeti/GroupTheory/LyndonLength/FreeGroup.lean`) and
  `TauCeti.LyndonLength.min_map_add_map_sub_map_le`
  (`TauCeti/GroupTheory/LyndonLength/Basic.lean`): the four-point inequality for a Lyndon length
  function at the base point `1`, and the norm of a free group as such a function. Consumed in
  §1.2.

### From CoarseGeometryOfGroupsDictionary

- §1.2: `(L, C)`-quasi-isometric embeddings and quasi-isometries, dense image, and the
  translation between the two forms of a quasi-isometry.
- §1.3: quasi-geodesics, and the piecewise constant extension of a discrete one.
- §1.4: the word metric on a type synonym of the group; the Cayley-graph distance
  (`dist_cayleySimpleGraph` there); the change of generators; quasi-isometry of finitely
  generated groups, which does not depend on the finite families.
- §2.1: cobounded actions, and the passage from a compact orbit space to a cobounded action on a
  proper space.
- §2.2: metrically proper actions, and their agreement with properly discontinuous actions on a
  proper space.
- §3.1: `IsHyperbolicWith` and Gromov hyperbolic spaces; the four-point form in distances; one base
  point (`isHyperbolicWith_two_mul_of_basepoint` there); monotonicity in `δ`, `0 ≤ δ` for nonempty
  spaces, subspaces and isometries, bounded spaces; `IsRipsHyperbolicWith`, slim triangles with
  the closed thickening.
- §3.3: `isHyperbolicWith_three_mul`, for `δ ≥ 0`, and `isRipsHyperbolicWith_three_mul`, the
  comparison of the two with the constant `3δ` in each direction; the bounds between the Gromov
  product and the distance to a geodesic, in its route. §2.2 here carries them to
  `HasSlimTrianglesWith`.
- §4.1: hyperbolic groups, through a finite generating set; finite groups are hyperbolic.

### From other roadmaps

- **QuasiIsometries**: §2.2 (a geodesic space is coarsely geodesic, as §4.3 asks), §4.3 (the
  Milnor–Schwarz lemma), §5.2 (finite index and finite kernels), §5.3 (`ℤⁿ` and Euclidean
  space). The logarithmic spiral of §2.3 is cited in a Check.
- **DehnFunctions**: §1.1 (`area`, `symmRel`), §1.2 (`dehn`), §3.1 (`Group.IsDehnFunction`), §3.2
  (`presentationOfNormLE`), §6.2 (the word problem). §5.3 and §5.4 are cited in Checks.

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 9 (M. Duchin, *Hyperbolic groups*):
  §§9.1–9.5, Theorem 9.2, Exercise 1.
- **bridsonHaefliger99.** M. Bridson and A. Haefliger, *Metric Spaces of Non-Positive Curvature*,
  Springer (1999). Chapter I.1, 1.9 (metric graphs). Chapter III.H: Definition 1.1, Theorem 1.7
  (stability of quasi-geodesics), Theorem 1.13 (local geodesics), Definition 1.20, Proposition
  1.22. Chapter III.Γ, Sections 2 (Dehn presentations) and 3 (cyclic subgroups and centralizers).
- **druțuKapovich18.** C. Druțu and M. Kapovich, *Geometric Group Theory*, AMS Colloquium
  Publications 63 (2018), Chapter 11.
- **gromov87.** M. Gromov, *Hyperbolic groups*, in *Essays in Group Theory*, MSRI Publ. 8,
  Springer (1987), 75–263.
- **Existing formalizations.** Mathlib pull requests
  [#43723](https://github.com/leanprover-community/mathlib4/pull/43723) and
  [#44339](https://github.com/leanprover-community/mathlib4/pull/44339) (H. L. Su, K. Hristova):
  the forms of the definitions used in §1.1 and §4.1. D. Kaysin, `lean-coarse-geometry`
  (<https://github.com/dkaysin/lean-coarse-geometry>): slim triangles and the four-point
  condition with the constants of §2.2, and the stability of quasi-geodesics of §3.1.
  S. Gouëzel, *Gromov hyperbolicity*, Archive of Formal Proofs (2018), in Isabelle/HOL, and
  S. Gouëzel and V. Shchur, *A corrected quantitative version of the Morse lemma*, J. Funct. Anal.
  277 (2019), 1258–1268.
