# Roadmap: Peeling and the type I uniform infinite planar triangulation

**Summary.** A planar map is a finite connected graph drawn on the sphere up to
orientation-preserving homeomorphism; combinatorially, a set of darts with a rotation `σ` around
vertices and a fixed-point-free involution `α` pairing the darts of each edge. Large random planar
maps have local limits: infinite maps seen from the root, in the topology in which two maps are
close when their balls of a large radius around the root agree. This roadmap builds that local
topology, the critical Boltzmann law of type I triangulations with a simple boundary (loops and
multiple edges allowed), the peeling exploration, which reveals a triangulation one triangle at a
time, and with them the uniform infinite planar triangulation (UIPT) of type I and the infinite
triangulations of the `p`-gon.

Headline theorems:

- **The local space.** Coherent sequences of balls of finite rooted maps form a Polish space.
  Convergence is eventual agreement of every ball, and convergence in law of probability measures
  is convergence of every ball probability. A local map with at least one edge is realized by a
  connected map with finite vertex degrees on a countable set of darts, unique up to
  root-preserving isomorphism.
- **Critical type I disks.** The number `a(n, p)` of rooted triangulations of the `p`-gon with `n`
  inner vertices (Krikun's formula) satisfies `a(n, p) ~ C(p) (12√3)ⁿ n^(-5/2)` as `n → ∞`. At the
  critical weight `r_c = 1/(12√3)` per inner vertex the partition function is
  `Z(1) = (2 − √3)/4` and `Z(p) = 6^p (2p − 5)!!/(8√3 p!)` for `p ≥ 2`.
- **Gluing and the peeling step.** A triangulation with a simple boundary of perimeter `p` glues
  into a simple hole of perimeter `p`, uniquely, and the filling is recovered by cutting. In a
  one-ended infinite triangulation, the triangle on a hole edge either has a new third vertex or
  splits the hole into a finite pocket of perimeter `k + 1` and a hole of perimeter `p − k`, for
  some `0 ≤ k ≤ p − 1`, on one of the two sides.
- **The perimeter kernel.** `ν(1) = 1/√3` and `ν(−k) = 2 · 12^(−k) Z(k + 1)` (`k ≥ 0`) define a
  centred probability law on `ℤ`. The function `h(p) = 2p · 4^(−p) · C(2p, p)` is harmonic for the
  `ν`-walk killed on `ℤ_{≤0}`, and `K(p, q) = ν(q − p) h(q)/h(p)` is the transition kernel of the
  hole perimeter. In particular `K(1, 1) = 1 − √3/2` and `K(1, 2) = √3/2`.
- **Infinite triangulations of the `p`-gon.** For each `p₀ ≥ 1`, peeling along a metric rule
  constructs a random one-ended infinite triangulation of the `p₀`-gon such that for every finite
  triangulation `t` with root face of perimeter `p₀`, one simple hole of perimeter `p` and `m`
  vertices, `t` lies in the map with probability `(C_p/C_{p₀}) r_c^(m − p₀)`, where
  `C_p = 2√3 · 3^p · p · C(2p, p)`. This property, for hulls alone, characterizes the law. Under
  every peeling rule, given the explored part, the unexplored part is an infinite triangulation of
  the hole perimeter whose law depends only on that perimeter, and the hole perimeter is the
  `K`-chain.
- **Local limits.** For each `p₀ ≥ 1`, the uniform triangulation of the `p₀`-gon with `n` inner
  vertices converges in law, for the local topology, to the infinite triangulation of the
  `p₀`-gon as `n → ∞`. The uniform rooted type I triangulation of the sphere with `N` vertices
  converges to a unique limit, the type I UIPT. The UIPT is a.s. a one-ended infinite planar
  triangulation, and the root surgery that turns a rooted triangulation of the sphere into a
  triangulation of the `1`-gon carries it to the infinite triangulation of the `1`-gon.

The roadmap builds on PlanarMaps, whose finite maps on darts, rooted classes and their rigidity,
graph distance, triangulations with a simple boundary and Krikun's formula are used unchanged for
every finite map here. BienaymeGaltonWatsonTrees supplies the pattern of the local topology
(truncations of locally finite plane trees), not a statement. From Mathlib it uses the trajectory
measure of a sequence of Markov kernels for the laws of explorations and perimeters, the ends of a
graph for one-endedness, and Polish spaces with measurable embeddings for the local space.

Layer 1 builds maps on arbitrary dart types, finite rooted maps with their balls, the space of
local maps and its realization theorem. Layer 2 counts type I triangulations with a simple boundary,
defines the critical Boltzmann disk and the root surgery between triangulations of the sphere and
of the `1`-gon. Layer 3 glues a filling into a hole and cuts it out again, defines explored maps
and containment, and classifies one peeling step. Layer 4 is the perimeter kernel. Layer 5
constructs the infinite triangulations of the `p`-gon by peeling, identifies the stopped
exploration with the hull, and deduces in turn uniqueness, the local limit theorem, the Markov and
spatial Markov properties and the UIPT.

## How to read the build

Each numbered section names its targets and ends with a `*Needs:*` paragraph. Route steps carry a
source locator in parentheses or say that they are proved here. `Budzinski` is Budzinski's article
on the hyperbolic Brownian plane, `BCK` Bertoin–Curien–Kortchemski, `CLG` Curien–Le Gall on
first-passage percolation, `Curien` Curien's Saint-Flour book, `Krikun` Krikun's enumeration and
`AS` Angel–Schramm. Page and equation numbers are those of the versions listed under References.
`Suggested.lean` declares every Lean name the README gives as this roadmap's own; its header lists
the targets stated there and those stated only here. No definition, structure or instance there
depends on `sorryAx` (checked with `#print axioms`); its 46 theorem targets are `sorry`.

## Conventions

- **Maps.** A finite map is PlanarMaps' `CombinatorialMap D` (1.1): rotation `σ`, fixed-point-free
  involution `α`, face permutation `φ = σ * α`, faces the cycles of `φ`, the face of a dart on its
  left. A map on an arbitrary dart type is a `LocallyFiniteMap D` (1.1): the same fields, with
  every cycle of `σ` finite. Its faces may be infinite; `faceDegree` is then Mathlib's junk value
  `0` of `Function.minimalPeriod`, and no statement reads it there.
- **Boundaries on the left.** The boundary of a triangulation of the `p`-gon is the face of its
  root dart, and the hole of an explored map is the face of its mark: the face on the left, as in
  PlanarMaps 1.5. Budzinski, BCK and CLG put the external face on the right of the root edge, which
  is the face of `α ρ`. The mirror image at the same root dart `ρ` (PlanarMaps 1.4, `mirror_spec`:
  the face of `d` in the mirror has the degree of the face of `α d`) moves that face to the left of
  `ρ` and keeps the root vertex, the vertices and the distances (`dist_mirror`, PlanarMaps 1.6). It
  preserves simple boundaries (PlanarMaps 1.5, last item, a README clause, applied at `α ρ`) and
  every count here. Marks are carried by the identity on darts, and a source's left event becomes a
  right event here and conversely. Mirroring and also reversing the root, as in PlanarMaps 4.4,
  keeps the old left face and does not convert; reversing the root alone converts but moves the
  root vertex to the other end of the root edge.
- **Type I.** Loops and multiple edges are allowed. A triangle is a face of degree `3`; it may visit
  a vertex twice (a loop and an edge) or cross an edge twice (a pendant edge inside a loop). A
  simple face of degree `p ≥ 1` visits `p` distinct vertices (`IsSimpleFace`). The single edge is
  the triangulation of the `2`-gon with no inner vertex: `a(0, 2) = 1`, and gluing it into a hole
  of perimeter `2` identifies the two sides of the hole. No triangulation of the `1`-gon has no
  inner vertex: `a(0, 1) = 0`.
- **Variables.** `n` is a number of inner vertices (not on the root face) and `p` a perimeter, as
  in Budzinski, BCK and CLG. PlanarMaps 3.4 writes `m` for the perimeter and `p` for the inner
  vertices; `triangulationCount_eq` translates.
- **Weights.** `r_c = 1/(12√3)` per vertex off the root face. `Z(p)` weights inner vertices. The
  Markov property is stated with `(C_p/C_{p₀}) r_c^(m − p₀)`. Budzinski's Definition 3 weights all
  vertices, `C_p λ^|t|`, with `C_1 = 1/λ_c`; for `p₀ = 1` the two agree. Weighting all vertices of a
  disk would multiply `Z(p)` by `r_c^p`.
- **Balls and hulls.** The ball `[m]_r` (Curien, §2.1.2, pp. 31–32) keeps both darts of every edge
  with an endpoint at distance `< r` from the root vertex, with the induced rotations; `[m]_0` is
  the vertex map. It can omit an edge joining two vertices at distance `r`. The face-layer ball
  `B_r` of CLG (§2.3, p. 11) keeps every face with a vertex at distance `≤ r − 1` from the
  boundary, and the hull adds the finite components of the complement; Budzinski's `B_r` (p. 10)
  is centred at the root vertex, and BCK's ball (§2.1, p. 8) further splits some edges. Only
  `[m]_r` defines the topology; hulls enter through 5.2, where the ball is read on the hull.
- **Rooted classes and marks.** Finite rooted maps are PlanarMaps' rooted classes, rigid by
  PlanarMaps 1.3. A mark (the hole of an explored map) is a dart of the class's chosen
  representative `RootedClassOf.rep`; by rigidity every rule computed on that representative is
  canonical. A gluing matches the mark of the explored map with the root of the filling.
- **Two roots.** A rooted triangulation of the sphere is rooted at an edge, possibly a loop. The
  root surgery of 2.3 replaces it by a root loop bounding the `1`-gon; the exploration of Layer 5
  starts from that loop. The marks of explored maps are never roots.
- **Junk values.** `SimpleGraph.edist` is `⊤` between vertices of different components.
  `Measure.map f μ` is defined through a.e. measurability of `f`: at the pinned Mathlib
  (`Measure.map_def`) it is otherwise `0` if `μ = 0` and an arbitrary Dirac mass if `μ ≠ 0`
  (`Measure.map_of_not_aemeasurable_of_ne_zero`), still a probability measure, so
  `IsProbabilityMeasure` does not detect it. `Measure.comap f μ` is `0` unless `f` is
  injective and sends measurable sets to null-measurable sets (`Measure.comap_undef`); a measurable
  embedding is a sufficient condition (`MeasurableEmbedding.comap_apply`), and the pullback is a
  probability measure when the range has full mass
  (`MeasurableEmbedding.isProbabilityMeasure_comap`). The targets `measurable_fillingOf` (3.2),
  `measurable_limitMap` (5.1) and `LocalMap.continuous_loopInsert` (2.3) supply these hypotheses.
  The uniform law on an empty set is `0`. Natural subtraction is truncated;
  `Nat.doubleFactorial 0 = 1` realizes the convention `(−1)!! = 1` in `(2p − 5)!!` at `p = 2`.
- **Bienaymé–Galton–Watson.** BGW abbreviates Bienaymé–Galton–Watson.

## Layer 1: the local topology

### 1.1 Locally finite maps and submaps

Define `LocallyFiniteMap D` for a type `D`: fields `σ`, `α : Equiv.Perm D`, `α_involutive`,
`α_free` and `σ_periodic` (every dart returns to itself under some positive power of `σ`). Define
`facePerm`, `Vertex` (Mathlib's `Equiv.Perm.SameCycle.setoid` quotient), `vertexOf`, `faceDegree`,
`graph` (PlanarMaps' `graph`: `SimpleGraph.fromRel` of the edge relation), `IsConnected` (the graph
is connected), `rootDist ρ d` (Mathlib's `SimpleGraph.edist` from the vertex of `ρ` to the vertex
of `d`), `boundaryDist ρ d` (the least `rootDist` from a dart `x` with `φ.SameCycle ρ x`: integer
iterates, since forward iterates of `φ` miss half of an infinite face), `ballDarts ρ r`
(the darts of the edges with an endpoint at `rootDist < r`) and `IsSimpleFace d p`. Define
`firstReturn f S d`, the first `f^(k+1) d` in `S`, `IsSubmapOn S N e` (`e` is a bijection from the
darts of `N` onto `S` commuting with `α` and carrying the rotation of `N` to the first return of `σ`
to `S`), and `ofCombinatorialMap M`, a finite map of PlanarMaps as a locally finite map. Prove:

- **comparison with PlanarMaps**: `ofCombinatorialMap M` has the vertices, faces, face degrees and
  graph of `M`, it is connected iff `M` is (PlanarMaps 1.6, `isConnected_iff_graph_connected`), its
  `rootDist` is PlanarMaps' `dist` when `M` is connected, and `IsSimpleFace r m` with the face
  degrees of the other faces is the boundary part of `IsSimpleBoundaryTriangulation r m`
  (PlanarMaps 1.5);
- **submaps**: for a set `S` of darts closed under `α`, the first return of `σ` to `S` permutes `S`
  with finite cycles, so `S` carries a locally finite map; it is unique up to isomorphism fixing
  `S`, and it is presented by some `IsSubmapOn S N e`;
- **balls are finite**: `ballDarts ρ r` is finite and closed under `α`, increases with `r`, is empty
  for `r = 0`, contains `ρ` for `r ≥ 1`, and its union over `r` is the set of darts at finite
  distance from `ρ`. Route: by induction on `r`, finitely many vertices lie at distance `< r`,
  each with finitely many darts.

(Proved here.)

**Checks.**

- The loop on `Fin 2` (`σ = α` the swap): one vertex, two faces of degree `1`, each simple; with
  `ρ = 0`, `ballDarts ρ 0 = ∅` and `ballDarts ρ 1` is both darts.
- The line `ℤ` as a map (one dart in each direction on each edge, `σ` exchanging the two darts at a
  vertex) has two faces, both infinite: the rightward darts form one cycle of `φ` and the leftward
  darts the other (Curien, p. 33). There `faceDegree = 0` and no face is simple. Reading `0` as a
  degree would make each a simple face of degree `0`; `IsSimpleFace` asks `0 < p`. With `ρ` the
  rightward dart from `0`, the vertex `−1` lies on the face of `ρ` and has `boundaryDist ρ = 0`; a
  definition by forward iterates `φⁱ ρ`, `i ≥ 0`, would give `1`.
- On the triangle map of the sphere (three vertices, three edges, two faces) and `S` the darts of
  the two edges at the root vertex, the first return at a neighbour of the root fixes its unique
  dart in `S`: the submap is the path of two edges.

*Needs:* PlanarMaps 1.1 (`CombinatorialMap`, `CombinatorialMap.facePerm`,
`CombinatorialMap.faceDegree`), 1.5 (`CombinatorialMap.IsSimpleBoundaryTriangulation`), 1.6
(`CombinatorialMap.graph`, `CombinatorialMap.dist`,
`CombinatorialMap.isConnected_iff_graph_connected`); Mathlib `Equiv.Perm.SameCycle.setoid`,
`Function.minimalPeriod`, `SimpleGraph.fromRel`, `SimpleGraph.edist`, `SimpleGraph.Connected`,
`orderOf_pos`, `pow_orderOf_eq_one`, `Nat.find`.

### 1.2 Finite rooted maps and balls

Define `RootedClassOf n` (PlanarMaps' `RootedClass` of connected maps on `Fin (2 (n + 1))` rooted
at `rootDart n = 0`), its chosen representative `RootedClassOf.rep`, and `RootedMap`, the type
`Option (Σ n, RootedClassOf n)` whose `none` is the vertex map. It is countable
(`finite_combinatorialMap` and finiteness of each class type), with the discrete topology and every
set measurable. Define `RootedMap.IsPlanar`, `RootedMap.vertexCount`, `IsRootedSubmap S ρ b`
(`none` for `S = ∅`, otherwise a presentation `IsSubmapOn S` of the representative of `b` sending
its root to `ρ`), `IsBall ρ r b` (the rooted submap on `ballDarts ρ r`) and `RootedMap.ball r`, the
ball of a finite rooted map. Prove:

- `existsUnique_isBall`: every locally finite map, root and radius have exactly one ball. Route:
  existence from 1.1 (the ball darts are finite, the first-return map is connected since every
  retained vertex is reached along a geodesic whose edges are retained); uniqueness from the
  rigidity of rooted connected maps (PlanarMaps 1.3, "rooted maps have no symmetry");
- `RootedMap.ball_ball`: `[[m]_R]_r = [m]_r`
  for `r ≤ R` (Curien, §2.1.2, p. 32). Route: distances to vertices at distance `< R` are the same
  in `[m]_R` and in `m`, since a geodesic to such a vertex uses only edges with an endpoint at
  distance `< R`; the first return to a subset of a subset is the first return to the subset;
- `[m]_r = m` for every `r` larger than the largest distance from the root, plus one;
- the ball of a planar map is planar. Route: a connected submap on an `α`-closed set is reached by
  deleting edges one at a time, each deletion of a non-bridge merging two faces and each bridge
  splitting off a component that the ball drops; in a planar map an edge is a bridge iff its two
  darts lie on one face (PlanarMaps 1.6, `CombinatorialMap.isEdgeCut_singleton_iff_dual_isLoopAt`).
  Curien (§2.1.2, p. 32) states that `[m]_r` inherits the planar orientation.

**Checks.**

- The triangle map of the sphere at `r = 1`: the edges with an endpoint at distance `0` are the
  two edges at the root vertex; the edge joining the two neighbours is dropped, and `[m]_1` is the
  path of two edges, with one face of degree `4`. The face-layer ball `B_1` contains both
  triangles: the two notions differ.
- The loop and the single edge are their own balls of every radius `r ≥ 1`.
- `RootedMap.ball 0 b = none` for every `b`, including the single edge, although its root edge has
  an endpoint at distance `0`: the strict inequality `< 0` keeps no edge. This is
  `RootedMap.ball_zero`, proved in `Suggested.lean` (with
  `LocallyFiniteMap.eq_none_of_isBall_zero`: the only ball of radius `0` is `none`).

*Needs:* 1.1; PlanarMaps 1.1 (`CombinatorialMap.vertexCount`), 1.2
(`CombinatorialMap.IsConnected`, `CombinatorialMap.IsPlanar`), 1.3 (`RootedClass`,
`CombinatorialMap.relabel`, the rigidity of rooted maps), 1.6
(`CombinatorialMap.isEdgeCut_singleton_iff_dual_isLoopAt`); Mathlib `Quot.out`, `Countable`,
`DiscreteTopology`, `DiscreteMeasurableSpace`.

### 1.3 The local space

Define `LocalMap`, the sequences `b : ℕ → RootedMap` with `RootedMap.ball r (b (r + 1)) = b r` for
every `r`, with the subspace topology and σ-algebra of the product of discrete spaces;
`LocalMap.ball T r`; `LocalMap.vertexMap`; `LocalMap.ofRootedMap b = ([b]_r)_r`, defined as the
vertex map should this sequence not be coherent, so that the definition uses no target; the check
`LocalMap.ball_ofRootedMap` (`[ofRootedMap b]_r = [b]_r`) is proved from `ball_ball`;
`LocalMap.IsPlanar` (every ball planar). The instance `LocalMap.borelSpace` is a check,
proved by instance search. Prove:

- `LocalMap.polishSpace`: the local space is Polish (Curien, Prop. 2.3). Route: the product of
  countably many countable discrete spaces is Polish, coherence is a countable intersection of
  closed conditions, Mathlib's `IsClosed.polishSpace`, as in BienaymeGaltonWatsonTrees 1.4;
- `LocalMap.tendsto_nhds_iff`: `Tₙ → T` iff every ball of `Tₙ` is eventually that of `T`; the sets
  `{T | T.ball r = b}` are open and closed and form a countable base; `LocalMap.ball r` is
  continuous;
- `LocalMap.tendsto_probabilityMeasure_iff`: probability measures converge iff every ball
  probability converges (Curien, p. 33). Route: the ball cylinders are open and closed; for fixed
  `r` the ball law of the limit has total mass one on the countable set of balls, so pointwise
  convergence of the masses is convergence in total variation (Scheffé's lemma for series);
- `LocalMap.tendsto_of_le_liminf`: if every ball probability of the limit is at most the `liminf`
  of those of `μₙ`, they converge (Curien, Rem. 2.5). Route: Fatou's lemma for series on the
  complement of each ball;
- `LocalMap.ext_of_ball`: two finite measures on `LocalMap` with the same mass on every ball
  cylinder are equal. Route: the cylinders `{T | T.ball r = b}` with the empty set form a π-system
  generating the σ-algebra (Mathlib's `MeasureTheory.ext_of_generate_finite`);
- `LocalMap.ofRootedMap` is injective on `RootedMap`, with range the eventually constant sequences
  (proved here); the planar local maps form a closed set.

**Checks.**

- The paths `Pₙ` with `n` edges rooted at an end converge to the one-sided line: their balls of
  radius `r` agree once `n ≥ r`. The stars `Sₙ` (a root vertex with `n` pendant edges) do not
  converge, since `[Sₙ]_1 = Sₙ`: the local space is not compact (Curien, Prop. 2.3, the
  compactness criterion).
- The Dirac masses at `Pₙ` and at `Sₙ` show why the criterion assumes a probability limit: for the
  paths every ball probability converges to `0` or `1` and the limit is the Dirac mass at the line;
  for the stars every ball probability of radius `r ≥ 1` tends to `0`, and no probability measure
  is the limit (AS, p. 10, the remark on tightness after Thm. 1.8).

*Needs:* 1.2; Mathlib `PolishSpace`, `IsClosed.polishSpace`, `BorelSpace`, `Pi.borelSpace`,
`MeasureTheory.ProbabilityMeasure`, `Filter.liminf`, `MeasureTheory.ext_of_generate_finite`.

### 1.4 Realization and ends

Define `IsRealization M ρ T` (`M` is connected and `M.IsBall ρ r (T.ball r)` for every `r`),
`LocallyFiniteMap.IsRootedIso` (a bijection of darts commuting with `σ` and `α` and sending root to
root) and `LocalMap.IsOneEnded`: some realization has exactly one end, Mathlib's `SimpleGraph.end`
of its graph being nonempty and a subsingleton. Prove:

- `LocalMap.exists_isRealization`: every local map with at least one edge is realized on a
  countable dart type. Route: for `r ≥ 1` (radius `0` has no dart), `[T]_r` is the ball of radius
  `r` of `[T]_{r+1}` (coherence), so the representative of `[T]_r` embeds **onto the ball dart set
  `ballDarts` of radius `r`** of that of `[T]_{r+1}`, by the unique root-preserving map commuting
  with `α` and with the first return (rigidity, PlanarMaps 1.3). The direct limit of these
  embeddings carries `α`. The rotation of a dart, and its inverse, are read
  once the whole star of its vertex is retained, at radius one more than its distance, and are
  then unchanged;
- `IsRealization.isRootedIso`: two realizations of one local map are root-preservingly isomorphic.
  Route: the isomorphisms of the balls are unique by rigidity, hence compatible;
- `LocallyFiniteMap.existsUnique_isRealization`: a connected locally finite rooted map realizes
  exactly one local map (its balls are coherent, as in `ball_ball`); the representative of a finite
  rooted map realizes `LocalMap.ofRootedMap` of it;
- **one-endedness, elementarily**: a connected locally finite map is one-ended iff it is infinite
  and, for every finite set `K` of vertices, the graph minus `K` has exactly one infinite component
  (AS, Def. 1.9, p. 11). Route: the graph is locally finite (finite vertex cycles). An end chooses
  an infinite component for each `K` (Mathlib's `SimpleGraph.end_componentCompl_infinite`), and two
  ends differ at some `K`. Conversely **every** infinite component `C` of the graph minus `K`
  carries an end: restrict Mathlib's inverse system of components (finite,
  `SimpleGraph.componentCompl_finite`) to the infinite components inside `C`, nonempty for every
  finite `L ⊇ K` since `C` minus `L` is infinite with finitely many components, and take a section
  (`nonempty_sections_of_finite_inverse_system`, as in Mathlib's proof of
  `SimpleGraph.nonempty_ends_of_infinite`). Hence two infinite components give two ends, and an
  infinite graph has an end. Whether a local map is one-ended does not depend on the realization.

Curien states the extension of vertices, edges and faces to infinite maps without proof ("with a
little care", Curien, §2.1.2, p. 33); the realization is proved here. A presentation of infinite
maps by countable darts alone would need planarity as a condition and a quotient by relabelling;
`LocalMap` is the canonical object, and realizations are used for intrinsic notions (faces,
containment, ends).

**Checks.**

- The one-sided line has one end and the two-sided line two: removing a vertex leaves two infinite
  components.
- The vertex map has no realization with a root dart, which is why `exists_isRealization` assumes
  an edge.

*Needs:* 1.2, 1.3; PlanarMaps 1.3 (the rigidity of rooted maps); Mathlib `SimpleGraph.end`,
`SimpleGraph.nonempty_ends_of_infinite`, `SimpleGraph.end_componentCompl_infinite`,
`SimpleGraph.componentCompl_finite`, `nonempty_sections_of_finite_inverse_system`,
`SimpleGraph.ConnectedComponent`, `Set.Subsingleton`.

### Dependencies

Layer 1 uses PlanarMaps 1.1–1.3, 1.5 and 1.6. Inside the layer each section uses the previous ones.

## Layer 2: type I triangulations and the critical law

### 2.1 Counts and asymptotics

Define `LocallyFiniteMap.IsTriangulationOfPolygon ρ p` (the face of `ρ` is simple of degree `p`,
every other face has degree `3`), `triangulationCount n p`, the number `a(n, p)` of PlanarMaps'
rooted classes on `Fin (2 (2p + 3n − 3))` of planar maps with
`IsSimpleBoundaryTriangulation 0 p` (zero when `2p + 3n < 4`, so `a(0, 1) = 0`), the set
`diskSet n p` of these triangulations as finite rooted maps (vertex count `n + p`),
`krikunConstant p = 3^(p−2) p (2p)!/(4 √(2π) (p!)²)` (Budzinski, (5), p. 6), and
`markovConstant p = 2√3 · 3^p · p · C(2p, p)`, Budzinski's `C_p(λ_c)` (Budzinski, (15), p. 8),
written `C_p`. Prove:

- `ncard_diskSet`: `diskSet n p` is finite with `a(n, p)` elements (the two classes of rooted maps
  have the same relabellings; PlanarMaps 1.3);
- `triangulationCount_eq`, **Krikun's formula** in these variables:
  `4 · n! · (2p + n − 1)!! · a(n, p) = 4ⁿ · (2p + 3n − 5)!! · p · C(2p, p)` for `p ≥ 1`,
  `(n, p) ≠ (0, 1)`. This is PlanarMaps 3.4 (`krikun`) with its `m := p` and `p := n`, after
  unfolding `triangulationCount` (a check, proved from `krikun` in `Suggested.lean`); the edge
  count `2p + 3n − 3` is PlanarMaps 1.5. Budzinski's (4) and BCK's (4) state it with the external
  face on the right; the mirror image of the Conventions carries one count to the other;
- `isEquivalent_triangulationCount`: `a(n, p) ~ C(p) (12√3)ⁿ n^(−5/2)` as `n → ∞` (Budzinski, (4)
  and (5), p. 6; CLG, (6) and (7), pp. 6–7). Route: write the two double factorials, of equal
  parity, with the Gamma function; Stirling's formula (Mathlib's
  `Stirling.factorial_isEquivalent_stirling`, with `Real.Gamma` at half-integers) gives `C(p)`;
- `tendsto_countRatio`: for `p₀ ≥ 1` and `m ≥ p₀`,
  `(n + p₀ − m) a(n + p₀ − m, p) / (n a(n, p₀)) → (C_p/C_{p₀}) r_c^(m − p₀)` as `n → ∞`. Route: the
  previous item, since `C(p)/C(p₀) = C_p/C_{p₀}` (both are `3^p p C(2p, p)` up to a factor
  independent of `p`) and `(n − (m − p₀))/n → 1`. This is the limit in Budzinski's proof of
  Prop. 12 (p. 11) and CLG's (12)–(13) (p. 12). The hypothesis `p₀ ≥ 1` excludes `p₀ = 0`, where
  both sides are `x/0 = 0`; without `m ≥ p₀` the exponent `m − p₀` would be truncated to `0`.

**Checks.**

- `a(0, 1) = 0`, `a(1, 1) = 1` (a loop enclosing a pendant edge), `a(0, 2) = 1` (the single edge),
  `a(0, 3) = 1`, `a(1, 2) = 3` (PlanarMaps 3.4, Checks), `a(2, 2) = 24`, and `a(N − 1, 1)` for
  `N = 3, 4, 5, 6` is `4, 32, 336, 4096`, the numbers of rooted type I triangulations of the sphere
  with `N` vertices by 2.3 (Krikun, §1.3, pp. 2–3, relates these counts to sequence A002005). For
  `N = 3` they are the triangle, rooted once, and the loop at a vertex separating two pendant
  edges, rooted three ways.
- `krikunConstant p = markovConstant p / (72 √(6π))` for every `p`; at `p = 1`,
  `C(1) r_c = 1/(72 √(6π))` is the constant of Budzinski's (6), p. 6, for triangulations of the
  sphere.
- The source form `4^(n−1) p (2p)! (2p + 3n − 5)!!/((p!)² n! (2p + n − 1)!!)` read in `ℕ` gives `4`
  at `(n, p) = (0, 2)`, since `4^(0−1)` truncates to `1`; the cleared form gives `1`.
- `tendsto_countRatio` at `(p₀, p, m) = (1, 2, 2)` has limit `(C_2/C_1) r_c = √3/2`, which is
  `K(1, 2)` of 4.3. The exact values of `a(n − 1, 2)/a(n, 1)` for `n = 2, …, 6` are `0.75`, `0.75`,
  `0.762`, `0.773`, `0.783`, increasing towards `0.866`.

*Needs:* 1.1, 1.2; PlanarMaps 1.3 (`RootedClass`), 1.4 (`CombinatorialMap.mirror`, `mirror_spec`,
for the sources' convention), 1.5 (`CombinatorialMap.IsSimpleBoundaryTriangulation`; its edge
count is a README clause), 3.4 (`krikun`); Mathlib
`Nat.doubleFactorial`, `Nat.choose`, `Asymptotics.IsEquivalent`,
`Stirling.factorial_isEquivalent_stirling`, `Real.Gamma`.

### 2.2 The critical partition function and the Boltzmann disk

Define `rc = 1/(12√3)`, `criticalDiskPartition p = Σₙ a(n, p) r_cⁿ` in `ℝ≥0∞`, and
`boltzmannDisk p`, the measure on `RootedMap` with mass `r_cⁿ/Z(p)` on each triangulation of the
`p`-gon with `n` inner vertices. Prove:

- `criticalDiskPartition_one`: `Z(1) = (2 − √3)/4`, and `criticalDiskPartition_of_two_le`:
  `Z(p) = 6^p (2p − 5)!!/(8√3 p!)` for `p ≥ 2` (BCK, (6), p. 9; CLG, (8), p. 7). Route: Krikun's
  generating function (Krikun, (4)–(6), p. 5, with Budzinski's parametrization (7)–(10), p. 6).
  Krikun derives (4) from his recursion (2), which is 3.4 here; this route does not. It starts from
  the counts of 2.1, which are the coefficients of (4) by Krikun's coefficient extraction (§3.1,
  (19)–(20), p. 8, an identity of power series), and reaches `λ = λ_c` (`h = 1/4`) by monotone
  convergence in `ℝ≥0∞`;
- `Σ_{p≥0} Z(p + 1) xᵖ = 1/2 + ((1 − 12x)^(3/2) − 1)/(24√3 x)` on `(0, 1/12]` (BCK, p. 10; CLG,
  (9), p. 7), hence `Σ_p Z(p + 1) 12^(−p) = (3 − √3)/6` and `Σ_p p Z(p + 1) 12^(−p) = √3/6`
  (BCK, (8)–(9), p. 10);
- `boltzmannDisk p` is a probability measure for `p ≥ 1` (by `ncard_diskSet` and
  `0 < Z(p) < ∞`: finiteness alone is not enough, since `Z(p) = 0` would give the zero measure;
  `a(1, 1) = 1` and `a(0, p) ≥ 1` for `p ≥ 2`).

**Checks.**

- `Z(2) = 9/(4√3) ≈ 1.299`; its first terms are `1 + 3r_c + 24r_c² + 256r_c³ + 3168r_c⁴ ≈ 1.245`.
- `Z(1) ≈ 0.0670`; its first terms `r_c + 4r_c² + 32r_c³ + 336r_c⁴ + 4096r_c⁵ ≈ 0.0638`.
- At `p = 2` the convention `(−1)!! = 1` is
  `Nat.doubleFactorial (2 · 2 − 5) = Nat.doubleFactorial 0 = 1`.

*Needs:* 2.1; Mathlib `tsum`, `ENNReal.ofReal`, `MeasureTheory.Measure.count`,
`MeasureTheory.Measure.sum`, `Real.sqrt`.

### 2.3 Sphere triangulations and the root surgery

Define `sphereSet N`, the rooted planar maps all of whose faces have degree `3` with `N` vertices,
and `IsLoopInsertion M ρ M' ρ' j`: `M'` is `M` with its root edge doubled and a loop `ρ'` inserted
between the two copies, `ρ'` bounding a face of degree `1` on its left; `j` embeds the darts of
`M`, keeps faces and all edges but the root edge, and the four darts outside its range are the loop
and the new triangle. Define `RootedMap.loopInsert`, `LocalMap.loopInsertBall` and
`LocalMap.loopInsert` (radius `0` to the vertex map, radius `r ≥ 1` to the surgery of `[T]_r`; the
vertex map should this sequence not be coherent, so that the definition uses no target). The check
`LocalMap.ball_loopInsert` (the balls of `LocalMap.loopInsert T` are `LocalMap.loopInsertBall T`) is
proved from `RootedMap.ball_zero` and `RootedMap.ball_loopInsert`. Prove:

- every rooted map with an edge has a loop insertion, unique up to isomorphism; it adds two edges,
  two faces and no vertex;
- `bijOn_loopInsert`: for `N ≥ 3`, the surgery is a bijection from `sphereSet N` onto
  `diskSet (N − 1) 1` (Krikun, §1.3, pp. 2–3; BCK, §2.2, pp. 9–10, Fig. 5; CLG, p. 7, Fig. 2). It
  works when the root edge is a loop: the doubled loop encloses the new loop. Route: the inverse
  deletes the root loop and merges the two other sides of its triangle, which are distinct edges
  unless the map is the loop with a pendant edge;
- `RootedMap.ball_loopInsert`: for `r ≥ 1`, `[S(m)]_r = S([m]_r)` (the new edges have an endpoint
  at the root vertex, and the surgery changes no distance); `RootedMap.loopInsert` is injective on
  maps with an edge;
- `LocalMap.continuous_loopInsert`: the surgery of local maps is continuous and injective, so it is
  a measurable embedding (Mathlib's `Continuous.measurableEmbedding`, with 1.3), and
  `LocalMap.loopInsert (ofRootedMap b) = ofRootedMap (RootedMap.loopInsert b)` for `b` with an
  edge.

**Checks.**

- `N = 3`: the four rooted triangulations of the sphere with three vertices go to the four
  triangulations of the `1`-gon with two inner vertices (`a(2, 1) = 4`). One of them has a loop as
  root edge.
- `N = 2`: no triangulation of the sphere has two vertices, while `a(1, 1) = 1`. The loop enclosing
  a pendant edge has no preimage: the sides of its triangle are the two darts of one edge. The
  hypothesis `N ≥ 3` is needed.

*Needs:* 1.2, 1.3, 2.1; PlanarMaps 1.2 (`CombinatorialMap.IsPlanar`); Mathlib
`Continuous.measurableEmbedding`, `List.Nodup`.

### Dependencies

Layer 2 uses Layer 1 and PlanarMaps 1.2–1.5 and 3.4. Section 2.2 uses 2.1; 2.3 uses 2.1 and
Layer 1.

## Layer 3: gluing and peeling

### 3.1 Gluing along a hole

Define `LocallyFiniteMap.offFace η`, the darts off the face of `η` (those a gluing keeps), and
`IsGluing M η F r' G iM iF`: `G` is obtained by gluing `F`, whose boundary is the face of its root
`r'`, into the face of `η` in `M` (the hole). Its domain: the hole and the boundary are simple faces
of one degree `p ≥ 1`, and the hole is **genuine**, the opposite dart of each hole dart lying off
the hole; the filling may be the single edge. The maps `iM` and `iF` are defined on the surviving
darts only (`M.offFace η` and `F.offFace r'`) and are jointly bijective onto the darts of `G`.
Faces of both pieces are kept, edges inside each piece are kept, and the edge of `M` across `φ⁻ʲ η`
is glued to the edge of `F` across `φʲ r'`, so that orientations reverse and the root of `F` meets
`η`. When `F` is the single edge, the two edges of a hole of perimeter `2` are identified (the last
clause). Prove:

- `exists_isGluing`: a gluing exists, and `IsGluing.exists_equiv`: two gluings of the same pieces
  are isomorphic by the isomorphism fixing the images of the surviving darts (`φ` and `α` of `G`
  are prescribed on every dart, and `σ = φ α`). Without a genuine hole a *rooted* gluing fails: two copies
  of the single edge pass the simple-face test of degree `2`, but no dart survives on either side, so the
  result (an empty dart type, which the unrooted `LocallyFiniteMap` admits) cannot carry a root.
  Equality of `faceDegree` alone would also accept two infinite faces (`0 = 0`);
- the glued map is connected if `M` and `F` are; it has `V_M + V_F − p` vertices; its faces are
  those of `M` but the hole and those of `F` but the boundary; for finite planar `M` and `F` it is
  planar (`V − E + F = χ_M + χ_F − 2`); for finite planar `M` and infinite `F` with planar balls its
  balls are planar, since each lies in the gluing of `M` with a large ball of `F`, whose boundary is
  a face of that ball (1.2). The host must be planar: glued into a monogon of a finite torus map,
  every large ball contains the handle;
- **cutting**, the inverse of gluing (proved here). Let `M` and `F` be connected (as realizations
  are in 3.2), `M` with a root `ρ` off the hole. For a filling made of the single edge and a
  separate loop the seam folds, yet the filling is not the single edge. In a gluing `G`, the map
  `iM` is determined by `G` and `ρ_G = iM ρ`: trace the fixed, known host `M` from `ρ` and `G`
  from `ρ_G` together, along `φ` and `φ⁻¹`, and along `α` at the darts whose opposite dart
  survives; these moves commute with `iM`. The tracing reaches every surviving dart: the hole is
  simple, so each vertex has at most one hole corner, and its other corners form one fan,
  consecutive ones lying in faces that share an edge not on the hole. No rigidity of an unknown
  image is used.
  The darts of `G` off the image of `iM`, with `p` boundary darts restored in reversed order along
  the seam, form the filling; when `α_G` pairs two seam darts of `M` (`p = 2`), the filling is the
  single edge. Hence cutting a gluing returns the filling up to rooted isomorphism, gluing the cut
  of `G` returns `G`, and two fillings with rooted isomorphic gluings are rooted isomorphic.
  Gluings compose: gluing `F'` into a hole of `F` and the result into `M` is gluing `F'` into the
  corresponding hole of the gluing of `F` into `M`.

Sources: BCK describe gluing as matching roots along a cycle (§2.1, p. 8) and gluing the single
edge as identifying the two edges of a `2`-gon (§2.2, pp. 10–11). Their rigidity (same pages) is a
property of explored states, invoked for the states their exploration reaches; it is not the
absence of automorphisms, and the cutting above does not use it. The dart-level statements are
proved here.

**Checks.**

- Gluing a triangle (the triangulation of the `3`-gon with no inner vertex) into the hole of the
  `3`-cycle gives the triangle map of the sphere: `V = 3`, `E = 3`, `F = 2`. Matching `φʲ η` with
  `φʲ r'` instead of `φ⁻ʲ η` identifies the three vertices and gives `V = 1`, `E = 3`, `F = 2`, the
  torus: the orientation reversal is needed.
- Gluing the single edge into the hole of the `2`-cycle (two parallel edges, root face and hole of
  degree `2`) identifies the two edges: the result is the single edge. Cutting it from the root
  dart of the cycle finds the two seam darts of the root face paired by `α_G`.

*Needs:* 1.1, 1.2; PlanarMaps 1.2 (`CombinatorialMap.eulerChar`).

### 3.2 Explored maps and containment

Define `LocallyFiniteMap.IsTriangulationWithHole ρ η p₀ p` (the faces of `ρ` and `η` are distinct,
simple, of degrees `p₀` and `p`; every other face has degree `3`), `MarkedMap` (a finite rooted map
with a marked dart of its representative), with `map`, `root`, `mark`, `toRootedMap`,
`vertexCount` and `perimeter` (the degree of the face of the mark), `IsExplored p₀` (planar and
`IsTriangulationWithHole` at root and mark), `ExploredMap p₀`, countable and discrete, and
`IsInitial` (the `p₀`-cycle, `p₀` vertices, marked at `α` of the root). The hole of an explored map
is genuine: an edge with both darts on a simple face forces degree `2` and a component equal to
the single edge, which has one face. Define `LocalMap.IsInfiniteTriangulation p₀` (planar,
realized by an infinite locally finite triangulation of the `p₀`-gon), `IsFilling t T F` (some
realization of `T` is the gluing into the hole of `t` of a realization of `F`, rooted at its
boundary dart, root to root), `Contains t T` (`T` has a filling in the hole of `t`) and
`fillingOf t T` (the filling, the vertex map if there is none).
Prove:

- `existsUnique_isInitial`: for `p₀ ≥ 1` exactly one explored map is initial;
- `existsUnique_isFilling`: the filling is unique (3.1, cutting, and 1.4);
- `measurableSet_contains`: `{T | Contains t T}` is measurable. Route: let `R` exceed by two the
  largest distance from the root in `t`. Distances in a map containing `t` are at most those in
  `t`, so the vertices of the image of `t` are at distance `≤ R − 2`, where `[T]_R` keeps whole
  stars (1.2); the surviving faces of `t` and the darts across the seam have the same rotation and
  faces in `[T]_R` as in `T`. Face tracing from the root in `[T]_R` (3.1, cutting) recognizes the
  surviving faces of `t`, the seam and a possible folded digon (two seam darts paired): it checks
  that the traced map is injective, its face and `α` incidences, the seam fans in whole stars, and
  that the hole vertices are distinct. Conversely, if the test passes, restoring the reversed
  boundary on the unmatched side of the seam cuts out a filling, connected since `T` is and every
  path into it crosses the seam. `Contains` asks nothing about the rest being infinite or planar,
  and neither does the test. So the test on `[T]_R` holds iff `Contains t T`, and the set is
  the union, over the balls `b` of radius `R` passing the test, of the cylinders
  `{T | T.ball R = b}`: a countable union. It need not be finite: the loop is contained in disks of
  unbounded root degree (subdivide a triangle at the root vertex again and again), whose balls of
  radius `1` take infinitely many values;
- `measurable_fillingOf`: on `{T | Contains t T}` the ball `[fillingOf t T]_r` is read in
  `[T]_{r + R}` (a path of the filling is a path of `T`, and the root of the filling is at distance
  `< R`), so each coordinate is a countable union of cylinders; elsewhere the value is constant;
- `Contains t T` does not depend on the mark within the hole, nor on the realization. Moving the
  mark from `η` to `φⁱ η` reroots `fillingOf t T` from `r'` at `φ⁻ⁱ r'`, the dart that 3.1 matches
  with `φⁱ η` (not `φⁱ r'`);
- **glued explored maps**: for an explored map `e` and an explored map `t'` whose root face has
  the perimeter of the hole of `e`, the gluing of `t'` into the hole of `e`, rooted at the root of
  `e` and marked at the image of the mark of `t'`, is an explored map `e ⊕ t'` (3.1, existence;
  PlanarMaps 1.3 for its class and the mark on the representative), and
  `Contains (e ⊕ t') T ↔ Contains e T ∧ Contains t' (fillingOf e T)` (3.1, composition);
- **fillings of one-ended maps**, `Contains.isInfiniteTriangulation_and_isOneEnded_iff`: if
  `Contains e T`, then `T` is a one-ended infinite triangulation of the `p₀`-gon iff
  `fillingOf e T` is a one-ended infinite triangulation of the perimeter of `e`. Route: faces,
  infinitude and, towards `T`, planar balls transfer by 3.1. For ends, given a finite vertex set
  `K`, delete also the vertices of `e`, seam included: outside this finite set
  the two graphs agree, and in a locally finite graph every infinite component of the complement
  of a finite set contains an infinite component after a further finite deletion; 1.4 (elementary
  form) then transfers both ways. Deleting `K` alone does not: paths can leave the filling at one
  seam vertex and return at another. Towards the filling, a ball of it is the submap, with
  first-return rotations (1.1), of a large planar ball of `T` on the darts of the filling, its
  boundary edges represented by the seam, hence planar (route of 1.2: a connected submap of a
  finite planar map is planar); the boundary face need not be a face of `T`;
- `ncard_contains`: for `p₀ ≥ 1`, an explored map `t` with `m` vertices and hole perimeter `p`, and
  `n ≥ 0`, the triangulations of the `p₀`-gon with `n + m − p₀` inner vertices that contain `t` are
  `a(n, p)` (3.1, existence and cutting).

**Checks.**

- For `p₀ = 1` the initial explored map is the loop, marked at the dart on its other side; every
  triangulation of the `1`-gon contains it. For `p₀ = 2` it is the `2`-cycle.
- `ncard_contains` for the loop with one triangle with a new vertex (`m = 2`, `p = 2`): the
  triangulations of the `1`-gon with `1` and `2` inner vertices containing it are `a(0, 2) = 1`
  (the loop enclosing a pendant edge: the single edge closes the hole) and `a(1, 2) = 3` among
  `a(2, 1) = 4`; the fourth has two loops at the root vertex.

*Needs:* 1.2, 1.3, 1.4, 2.1, 3.1; PlanarMaps 1.2 (`CombinatorialMap.IsPlanar`), 1.3
(`RootedClass`).

### 3.3 The peeling step

Define `IsElementary τ`: the face `T₀` across the root edge is a triangle, distinct from the root
face and from the hole; one of its two other sides (`a = φ (α r)`, `b = φ a`) borders the hole;
and every edge of the hole is an edge of the root face or of `T₀`. Without the first clauses the
initial cycle would pass, its face across the root being the hole. Define `IsCanonicalStepMark τ`
(the mark is `α a` if this dart lies in the hole and `α b` otherwise) and `IsPeelingStep e i e'`:
`e'` is the gluing into the hole of `e`, at the hole dart `φⁱ η`, of an elementary explored map `τ`
with root face of perimeter `p` (the perimeter of `e`), and carries the image of the canonical
mark of `τ`. Define `exploredCode`, a fixed injective enumeration of explored maps;
`exploreStep A T e`, among the peeling steps of `e` at `A e` contained in `T` the one of least
code (`e` if there is none); and `exploration A e₀ T n`, its iterates from `e₀`. Prove:

- **separation** (proved here). Let `F` be a connected locally finite map with planar balls and a
  simple boundary, the face of `r'`, of degree `p`, whose vertices `xᵢ` start `φⁱ r'` (`x_p = x₀`).
  Let the face `T₀` of `α r'` be a triangle distinct from the boundary (this excludes the single
  edge, where `α r'` lies on the boundary), with darts `α r'`, `a = φ (α r')` from `x₀` to the
  third vertex `v`, and `b = φ a` from `v` to `x₁`. Other faces may have any degree, so that the
  hole of an explored map is allowed. If `v` is not on the boundary, deleting the root edge leaves
  the simple boundary `φ r', …, φ^(p−1) r', a, b` of degree `p + 1`. If `v = x_j`, `1 ≤ j ≤ p`,
  the other faces split into the part beyond `b`, bounded by `b` and the arc `x₁ … x_j` (perimeter
  `j`), and the part beyond `a`, bounded by `a` and the arc `x_j … x_p` (perimeter `p + 1 − j`):
  no edge has faces of both parts on its sides, every other face lies in exactly one part, and
  each part, cut out (3.1), has that simple boundary. The two boundary walks meet at `v` (and at
  `x₀` or `x₁` when `T₀` has a loop): the parts are separated as sets of faces, not by vertices.
  Route: a side that is the arc edge itself (`b = α (φ r')` at `j = 2`, `a = α (φ^(p−1) r')` at
  `j = p − 1`) bounds the single edge, returned directly; traversing an edge out and back is not
  a cycle. Otherwise the side and the arc form a simple cycle `C` of length `ℓ` (a loop when
  `ℓ = 1`). Duplicate its edges, split the rotation at each vertex of `C` into its two sectors and
  cap each copy with a face: the numbers of vertices, edges and faces grow by `ℓ`, `ℓ` and `2`.
  Every component of the result meets a copy of `C`, so there are at most two, and a single one
  would have `χ = 4 > 2` (PlanarMaps 1.2, `IsConnected.eulerChar_le_two`). For infinite `F`, run
  this in a ball of `F`, planar, containing the whole stars of the vertices of `C` and a purported
  connecting path of the cut map. Krikun (§2.1, (A) and (B), p. 3) decomposes finite disks; BCK
  (§2.3, pp. 11–12) define the peeling step on finite or infinite triangulations but do not prove
  this dart lemma;
- **the shapes of a step**: an explored elementary `τ` (`IsExplored p τ ∧ IsElementary τ`, as in
  `IsPeelingStep`) is either the root face with one triangle whose third vertex is new (hole
  `p + 1`, `p + 1` vertices), or the root face with one triangle whose third vertex is a root-face
  vertex, a pocket of perimeter `k + 1` (`0 ≤ k ≤ p − 1`) filled by a finite triangulation, and the
  hole of perimeter `p − k`; the pocket lies on one of the two sides of `T₀`. For a pocket of
  perimeter `2` filled by the single edge, the side of `T₀` is an old edge of the root face.
  `IsElementary` alone does not suffice: in a hexagon with the triangle `x₀x₁x₃` on the root edge,
  the triangle `x₁x₂x₃` marked as hole passes it beside a quadrangle. Route: separation in `τ`,
  the hole being the face of arbitrary degree. It lies in the residual part or in one part; being
  simple, with every edge on the root face or on `T₀`, it is that part's whole boundary cycle, and
  the other part, the pocket, is a triangulation since `τ` is explored (BCK, §2.3, events `C` and
  `G_k`, p. 11, mirrored as in the Conventions);
- `existsUnique_peelingStep`: if `T` is a one-ended infinite triangulation of the `p₀`-gon and
  `Contains e T`, then for every `i` exactly one `e'` with `IsPeelingStep e i e'` is contained in
  `T`. Route: remark `e` at the peeled dart `φⁱ η` (3.2), so that the filling is rooted at
  `φ⁻ⁱ r'`, the dart glued to `φⁱ η`; the filling is a one-ended infinite triangulation (3.2,
  fillings of one-ended maps), so `T₀`, its face across this root, is a triangle distinct from its
  boundary. Apply separation at this root. If `v` is new, the residual filling is the only part
  and there is no pocket (in the triangular lattice it is one infinite map with a quadrangular
  boundary). If `v = x_j`, the parts are not both infinite: after deleting the finite set of
  boundary vertices and `v`, through which alone they meet, each would keep an infinite
  component, against one-endedness (1.4); nor both finite, the filling being infinite. The finite
  part is the pocket. In either branch cutting (3.1) and the canonical mark make the step unique.
  So `exploreStep A T e` is this step, whatever the enumeration;
- **Exploration API: reachability up to the mark.** An interface for consumers, not a prerequisite
  of any later route step (5.2 uses the stopped exploration of a given metric rule instead). If `T`
  is a one-ended infinite triangulation of the `p₀`-gon containing `t`, there are a rule `A` and `n`
  such that `exploration A e₀ T n`, from the initial `e₀`, is `t` with its mark moved to another
  dart of the same hole; by 3.2 both contain the same maps. Route: in an explored map `e` inside
  `t` (read by cutting), `A` peels a hole edge of `e` that is not a hole edge of `t`. The triangle
  behind it is a face of `t`, and so is the pocket, if any, since the filling of `t` is infinite and
  connected; the number of faces of `t` outside `e` decreases. The final mark is the canonical
  mark of the last step, not a prescribed one: the initial `2`-cycle marked at its other hole dart
  is never reached.

The first half of a step, deleting the root edge of the filling, is the merge case of PlanarMaps'
root-edge deletion (3.5, `exists_rootEdgeDeletion_equiv`), whose output is a disk with general
boundary; this roadmap classifies the steps of triangulations with a simple boundary directly, and
3.5 is not used. In BCK's branching exploration both sides of a swallowing step stay holes; here,
in a one-ended map, the finite side is filled at once.

**Checks.**

- Perimeter `1`: three elementary shapes up to pocket fillings, the new vertex (hole `2`) and two
  loops at the root vertex with the pocket inside either loop (hole `1`).
- Perimeter `2`: five shapes. Besides the new vertex, the third vertex is one of the two hole
  vertices, so `T₀` has a loop there, and the pocket is either inside the loop (`k = 0`, hole `2`)
  or the digon outside it (`k = 1`, the hole of perimeter `1` inside the loop).
- The initial cycle is not elementary: the face across its root is its hole.
- Separation in the triangle (`p = 3`): `v = x₂`, and both parts are single edges, of perimeters
  `j = 2` and `p + 1 − j = 2`. Indexing `v` by `φᵏ r'` with perimeters `k + 1` and `p − k` would
  give `3` and `1`.

*Needs:* 1.2, 1.4, 3.1, 3.2; PlanarMaps 1.2 (`CombinatorialMap.IsConnected.eulerChar_le_two`), 1.4
(`mirror_spec`); Mathlib `Countable.exists_injective_nat`, `Nat.find`.

### 3.4 One peeling step of a finite disk

For `p ≥ 1` and `(n, p) ≠ (0, 2)`, the triangle `T₀` on the root edge of a triangulation of the
`p`-gon with `n` inner vertices either has a new third vertex (only if `n ≥ 1`), and removing it
leaves a triangulation of the `(p + 1)`-gon with `n − 1` inner vertices, or its third vertex is the
boundary vertex `x_j`, `1 ≤ j ≤ p`, and the two sides of `T₀` bound triangulations of the `j`-gon
and of the `(p + 1 − j)`-gon with `n₁ + n₂ = n` inner vertices (Krikun, §2.1, (A) and (B), and
Lemma 2.1, (2), p. 4; 3.3, separation, with its notation `xᵢ`, `a`, `b`). Prove this as a bijection
of rooted classes, `diskSet n p` onto the disjoint union of the products
`diskSet n₁ j × diskSet n₂ (p + 1 − j)` and, **for `n = n' + 1` only**, of `diskSet n' (p + 1)`.
The roots are fixed: the triangulation of the `(p + 1)`-gon is rooted at `a`; the `j`-gon is the
part beyond `b`, rooted at `b`, and the `(p + 1 − j)`-gon the part beyond `a`, rooted at `a`, the
single edge included; reinsertion glues `T₀` back at these darts. Rerooting a piece would change
its class without changing any count. With natural subtraction the term
`diskSet (0 − 1) (p + 1)` would be `diskSet 0 (p + 1)`: at `(n, p) = (0, 3)` it adds the two
triangulations of the square to the one triangle, which the split `j = 2` (two single edges)
already gives. Each piece is glued by 3.1 into the root face and the triangle `T₀`; the single
edge is the only element of `diskSet 0 2` and has no `T₀`. Consequently, under `boltzmannDisk p`:
at `p = 2` the disk is the single edge with probability `1/Z(2)`; `T₀` has a new vertex with
probability `r_c Z(p + 1)/Z(p)`; its third vertex is `x_j` with probability
`Z(j) Z(p + 1 − j)/Z(p)`; given the
case, the pieces are independent Boltzmann disks (BCK, §2.4, one-step transitions, pp. 14–15).
Summing the cases gives `Z(p) = [p = 2] + r_c Z(p + 1) + Σ_{j=1}^{p} Z(j) Z(p + 1 − j)`.

**Checks.**

- `p = 1`: `Z(1) = r_c Z(2) + Z(1)²`, numerically `0.0670 ≈ 0.0625 + 0.0045`.
- `(n, p) = (0, 3)`: `a(0, 3) = 1`, from `j = 2` alone (`a(0, 2)² = 1`; `j = 1, 3` give
  `a(0, 1) a(0, 3) = 0`), with no new-vertex term.
- In edges this is the recursion of PlanarMaps 3.4's route, `C(n, m) = [n = 1, m = 2] + C(n − 1,
  m + 1) + Σ C(n₁, m₁) C(n₂, m₂)`.

*Needs:* 2.1, 2.2, 3.1, 3.3.

### Dependencies

Layer 3 uses Layers 1 and 2 and PlanarMaps 1.2–1.4. Inside the layer: 3.2 uses 3.1; 3.3 uses 3.1
and 3.2; 3.4 uses 3.1 and 3.3.

## Layer 4: the perimeter kernel

### 4.1 The step law

Define `perimeterStepLaw`, the measure `ν` on `ℤ` with `ν(1) = 1/√3` and
`ν(−k) = 2 · 12^(−k) Z(k + 1)` for `k ≥ 0`. The factor `2` counts the two sides of a swallowing
step. Prove `perimeterStepLaw_spec`: `ν` is a probability measure, `j ↦ j` is integrable, and its
mean is `0` (BCK, (12)–(13), p. 15). Route: 2.2's sums, `1/√3 + 2 (3 − √3)/6 = 1` and
`1/√3 − 2 √3/6 = 0`.

**Checks.**

- `ν(0) = 2 Z(1) = 1 − √3/2 ≈ 0.134`, `ν(1) ≈ 0.577`, `ν(−1) = Z(2)/6 = √3/8 ≈ 0.217`,
  `ν(−2) ≈ 0.036`, `ν(−3) ≈ 0.014`.
- Without the factor `2`, the mass would be `1/√3 + (1 − 1/√3)/2 ≈ 0.789`.

*Needs:* 2.2; Mathlib `MeasureTheory.Measure.dirac`, `MeasureTheory.Integrable`.

### 4.2 The harmonic function and Budzinski's constants

Define `harmonicFunction p = 2p · 4^(−p) · C(2p, p)` (`h(0) = 0`). With Budzinski's constants
`C_p = markovConstant p` of 2.1, prove:

- `markovConstant_eq`: `C_p = √3 · 12^p · h(p)`, and `h(p) = Σ_{q<p} 4^(−q) C(2q, q)`, so that
  `C_p = r_c^(−1) 12^(p−1) Σ_{q<p} 4^(−q) C(2q, q)` (Budzinski, (15), p. 8);
- `harmonicFunction_harmonic`: `Σ_q ν(q − p) h(q) = h(p)` for `p ≥ 1`, equivalently
  `C_p = r_c C_{p+1} + 2 Σ_{i=0}^{p−1} C_{p−i} Z(i + 1)` (Budzinski, (12), p. 7, at `λ = λ_c`).
  Route: Budzinski, (13)–(14), p. 7, with the generating function of 2.2, at `h = 1/4`. The sum in
  (12) starts at `i = 0` because of loops (Budzinski, p. 7).

The function `h(k) = 4^(−k) C(2k, k)` of CLG (proof of Lemma 3, p. 14) is a stationary measure of
their skeleton process, a different object.

**Checks.**

- `h(1) = 1`, `h(2) = 3/2`, `h(3) = 15/8`; `C_1 = 12√3 = 1/r_c` (Budzinski's `C_1(λ) = 1/λ`),
  `C_2 = 216√3`, `C_3 = 3240√3`.
- Harmonicity at `p = 1`: `(1/√3)(3/2) + (1 − √3/2) · 1 = 1`; at `p = 2`:
  `(1/√3)(15/8) + (1 − √3/2)(3/2) + (√3/8) · 1 = 3/2`.
- Using `h` itself in place of `C_p` breaks the Markov identity of 5.4: the factor `12^p` turns the
  ratio `C_{p+1} r_c/C_p` into `ν(1) h(p + 1)/h(p)`.

*Needs:* 2.1, 2.2, 4.1.

### 4.3 The perimeter kernel and its chain

Define `perimeterKernel`, the kernel on `ℕ` with `K(p, q) = ν(q − p) h(q)/h(p)` for `p ≥ 1` and
`K(0, ·) = δ₀` (Mathlib's `Kernel.ofFunOfCountable`), and `perimeterPathLaw p₀`, the law of the
chain started at `p₀`, by Mathlib's `ProbabilityTheory.Kernel.trajMeasure` (which needs a Markov
kernel; the zero measure if `K` is not Markov, so that the definition uses no target). Prove:

- `perimeterKernel_isMarkovKernel` (4.2), which makes `perimeterPathLaw p₀` the trajectory measure;
- the chain started at `p₀ ≥ 1` stays in `ℕ_{≥1}`, and for `p₀, …, pₙ ≥ 1` the path has probability
  `Π ν(p_{i+1} − p_i) · h(pₙ)/h(p₀)`: it is Doob's `h`-transform of the `ν`-walk killed on
  `ℤ_{≤0}` (Budzinski, proof of Prop. 5, p. 7; Curien, Rem. 7.5, p. 100, for bipartite maps);
- `perimeterKernel_one`, a Check: `K(1, 1) = 1 − √3/2`, `K(1, 2) = √3/2`.

**Checks.**

- `K(1, q) = 0` for `q ≥ 3`. `K(2, 1) = √3/12 ≈ 0.144`, `K(2, 2) = 1 − √3/2 ≈ 0.134`,
  `K(2, 3) = 5/(4√3) ≈ 0.722`, summing to `1`.
- The holding step `K(1, 1) > 0` is genuine: two loops at the root vertex, the pocket inside one.

*Needs:* 4.1, 4.2; Mathlib `ProbabilityTheory.Kernel.ofFunOfCountable`,
`ProbabilityTheory.Kernel.comap`, `ProbabilityTheory.IsMarkovKernel`,
`ProbabilityTheory.Kernel.trajMeasure`.

### Dependencies

Layer 4 uses 2.1 and 2.2. Inside the layer each section uses the previous ones.

## Layer 5: the infinite triangulations and the UIPT

### 5.1 The exploration chain and its limit

Define `markovWeight t = (C_p/C_{p₀}) r_c^(m − p₀)` (`m` vertices, hole perimeter `p`),
`stepWeight e e' = (C_{p'}/C_p) r_c^(m' − m)`, `peelingKernel p₀ A` for a rule
`A : ExploredMap p₀ → ℕ` (peel the hole dart `φ^(A e) η`): mass `stepWeight e e'` on each `e'` with
`IsPeelingStep e (A e) e'`; `explorationLaw p₀ A`, the trajectory measure from the initial explored
map (the zero measure if the kernel is not Markov, so that the definition uses no target); `IsReached A n e` (`e` ends a path of `n` peeling steps along `A` from the initial explored
map); `IsMetricRule A` (the peeled dart starts at a hole vertex closest to the boundary of `e`, in
`e`); `metricRule`, the least such index; `limitBall E r`, the eventual ball of radius `r` of the
explored maps `E n` (`none` if there is none); `limitMap E`, the local map of these eventual balls
(the vertex map if they are not coherent); `infiniteTriangulationLaw p₀`, the image of
`explorationLaw p₀ metricRule` by `limitMap`. Prove:

- `peelingKernel_isMarkovKernel`, which makes `explorationLaw p₀ A` the trajectory measure
  (for every `p₀`; there is no explored map when `p₀ = 0`). Route: the steps from `e` at a hole
  dart are the elementary maps of 3.3, glued injectively (3.1); their weights sum to
  `r_c C_{p+1}/C_p + 2 Σ_{k<p} Z(k + 1) C_{p−k}/C_p = 1` by 4.2, a pocket of perimeter `k + 1`
  contributing `Z(k + 1)` over its fillings;
- **replay** (proved here): a reached explored map determines its history. By induction,
  `e_{j+1}` is the peeling step of `e_j` at `A e_j` whose triangle is the face of `e` across the
  peeled seam edge and whose pocket is the part not containing the hole of `e`, none if `v` is new
  (3.3, separation, in the cut of `e` along the hole of `e_j` remarked at the peeled dart, hence
  rooted at the dart glued to it (3.2), with the hole of `e` as the face of arbitrary degree);
  `e_{j+1}` carries its canonical mark before `A` is evaluated again. Each step adds a face other
  than the hole, so `e` is reached at one time only. The history, and so `n`, depends
  only on the rooted map `e` and its hole, not on the position of the mark in it: two explored
  maps differing only by the position of their mark on the same hole are not both reached;
- `explorationLaw_eval`: `P(Eₙ = e)` is `markovWeight e` if `IsReached A n e` and `0` otherwise.
  Route: the trajectory measure gives a path the product of its step weights, which telescopes to
  `markovWeight e`; by replay exactly one path ends at a reached `e` (telescoping alone weighs one
  history, not an endpoint). **Stopping-time form**: for a stopping time `τ` of `(Eₙ)`,
  `P(E_τ = e, τ < ∞)` is `markovWeight e` if `e` is reached at a time `n` with `τ = n` on its
  history, and `0` otherwise, since `{τ = n}` is a set of histories. Compare Curien, (6.6), p. 90,
  and BCK, Prop. 3, (11), p. 13, and Cor. 4, p. 14, which are restricted to reached states in the
  same way;
- `measurable_limitMap`. Route: the eventual value is unique when it exists, so for `b ≠ none`,
  `{limitBall E r = b} = ⋃_N ⋂_{n ≥ N} {[E_n]_r = b}`, and `{limitBall E r = none}` adds the set
  where no eventual value exists, the complement of the countable union of these sets over all
  `b`, `none` included. Each `{[E_n]_r = b}` is a countable union of cylinders `{E_n = e}`.
  Coherence is a countable intersection of such sets, and `LocalMap` carries the subspace
  σ-algebra of the product;
- `infiniteTriangulationLaw_spec`: for `p₀ ≥ 1` it is a probability measure carried by one-ended
  infinite triangulations of the `p₀`-gon. Route (compare Budzinski, proof of Prop. 5, p. 7, and
  Curien, Prop. 6.5, pp. 91–92, for the half-plane):
  - *Progress.* Let `σₙ` be the least distance from the boundary of a hole vertex of `Eₙ`,
    computed in `Eₙ`. It is the same in every map containing `Eₙ`, since a path from the boundary
    first meets the hole inside `Eₙ`, and the ball of radius `σₙ` of such a map is that of `Eₙ`
    (compare Curien, p. 91). While `σₙ = σ`, the hole vertices at distance `σ` do not become more
    numerous: a new vertex is at distance `σ + 1`, and new paths cross the old hole at vertices at
    distance `≥ σ`. A metric rule peels at such a vertex `x`. At perimeter `p ≥ 2`, `x` is
    swallowed by the digon pocket on its side with conditional probability
    `Z(2) C_{p−1}/C_p = Z(2) h(p − 1)/(12 h(p)) ≥ Z(2)/18`, since
    `h(p − 1)/h(p) = (2p − 2)/(2p − 1) ≥ 2/3`. At perimeter `1` a swallowing step keeps `x` on the
    hole, while a new vertex (probability `√3/2`) leaves `x` the unique closest vertex, swallowed at
    the next step with probability `≥ Z(2)/18`. In blocks of at most two steps, the number of hole
    vertices at distance `σ` thus decreases with conditional probability bounded below, and
    `σₙ → ∞` a.s. The conditional law of the steps after time `n` given the first `n` is the
    trajectory measure from `Eₙ` (Mathlib's `ProbabilityTheory.Kernel.traj_comp_partialTraj` and
    `ProbabilityTheory.Kernel.condExp_traj`);
  - *Pathwise lemma* (proved here), for every path `(eₙ)` of peeling steps from the initial
    explored map with `σₙ → ∞`. For `m ≥ n` and `r ≤ σₙ`, `[e_m]_r = [e_n]_r`, so the limit balls
    exist and are coherent. The limit `T` contains every `eₙ`: `[T]_R = [e_m]_R` for large `m`, and
    `e_m` passes the ball test of `eₙ` (3.2). `T` is infinite (distances are unbounded). A face at a
    vertex at distance `< r` from the boundary is a face of `eₙ` once `σₙ > r`, and not its hole:
    a triangle or the root face; balls are planar. For a finite vertex set `K`, eventually `K`
    lies at distance `< σₙ`; the filling of `eₙ` with its seam is then connected, infinite and
    disjoint from `K`,
    and the rest of `T` minus `K` lies in the finite `eₙ`. So at most one component of `T` minus
    `K` is infinite, and at least one since `T` is infinite, connected and locally finite: `T` is
    one-ended (1.4);
  - *Good domain.* The one-ended infinite triangulations of the `p₀`-gon form a Borel set: face
    degrees are read in balls, infinitude is unboundedness of distances, and "for each `r`, exactly
    one component of the complement of the ball of radius `r` reaches every larger radius" is a
    countable combination of ball cylinders, connectivity in an annulus being read in a larger
    ball (1.4, elementary form). The pathwise lemma puts `limitMap E` in this set on `{σₙ → ∞}`,
    which transfers the statement to the image measure; adaptedness of events of the chain would
    not suffice.

**Checks.**

- From the loop (`p₀ = 1`) the first step has a new vertex with probability `stepWeight = √3/2 =
  K(1, 2)` and is a swallowing step with probability `1 − √3/2`, split equally between the two
  sides.
- `metricRule` satisfies `IsMetricRule` (proved here: the hole is finite and nonempty).
- `markovWeight` of the initial explored map is `1`, and `explorationLaw_eval` at `n = 0` is the
  Dirac mass at it.
- Replay needs the same hole: from the pentagon (`p₀ = 5`), a first step whose third vertex is
  `x₃` leaves two triangular regions; filling either with the triangle and keeping the other as
  hole gives two explored maps with the same rooted map, marks on different holes, both reached
  at time `1`.

*Needs:* 1.1, 1.3, 1.4, 2.2, 3.1–3.3, 4.2; Mathlib `ProbabilityTheory.Kernel.trajMeasure`,
`ProbabilityTheory.Kernel.traj_comp_partialTraj`, `ProbabilityTheory.Kernel.condExp_traj`,
`MeasureTheory.Measure.map`, `MeasureTheory.Measure.count`, `Set.indicator`.

### 5.2 Hulls and uniqueness

Define `IsHull r t` for `r ≥ 1` (CLG, Def. 1, p. 8, with the bottom face on the left): the root
face and the hole of `t` are vertex-disjoint, every hole vertex is at distance `r` from the
boundary, every hole edge lies in a triangle with a vertex at distance `r − 1`, and the mark is the
least dart of the hole in the representative's numbering. Write `B_r` for the faces with a vertex
at distance `≤ r − 1` from the boundary (the layer). Prove:

- **the stopped exploration** (proved here). Let `A` be a metric rule, `r ≥ 1`, and either `T` a
  one-ended infinite triangulation of the `p₀`-gon, explored from the initial map with each step
  contained in `T` (3.3), or `T` a finite triangulation of the `p₀`-gon with an inner vertex `y` at
  distance `> r` from the boundary, each step keeping the faces at `y` beyond the hole (3.3,
  separation: `y` is not on the hole, and the third vertex, next to the peeled vertex, is at
  distance `≤ r`); write `Eₙ` for the explored maps. There is a first `n` at which every hole
  vertex of `Eₙ` is at distance `≥ r`: each earlier step reveals a new face at the peeled vertex,
  at distance `< r`, and there are finitely many such faces (1.1). `Eₙ` is `B_r` together with the
  components of its complement not containing the end (resp. `y`). These are components of faces
  outside `B_r`, adjacent across edges of no face of `B_r`, not components joined through vertices
  of `B_r`:
  - `B_r ⊆ Eₙ`: a geodesic to a vertex at distance `≤ r − 1` cannot cross the hole, so that vertex
    is inner in `Eₙ`, with all its faces;
  - every face of `Eₙ` is in `B_r` or in such a component, by induction: a revealed triangle
    touches the peeled vertex, and a pocket is enclosed by faces already placed;
  - the interior of the filling of `Eₙ` (its faces, not its seam) avoids `B_r` and is joined
    across edges off the seam, so it lies in the component of the end (resp. of `y`).

  With its mark normalized, `Eₙ` is a hull of radius `r`. Its hole is simple (3.3, shapes). Each
  hole edge is inherited from the initial map or is a side of the triangle exposed at some step,
  at a peeled vertex at distance `< r`, hence a triangle of `B_r`; it is never an edge inside a
  swallowed pocket, and at the stopping time it is not an edge of the root face, its ends being at
  distance `≥ r ≥ 1`. So each hole edge borders a triangle of `B_r`, the hole vertices are at
  distance exactly `r`, and the root face, at distance `0`, is vertex-disjoint from the hole;
- `existsUnique_hull`: a one-ended infinite triangulation `T` of the `p₀`-gon (`p₀ ≥ 1`) contains
  exactly one hull of each radius `r ≥ 1`. Existence: the stopped exploration. Uniqueness, by the
  cut characterization: a hull `t` of radius `r` contained in `T` is `B_r` with the finite
  components of its complement. Vertices at distance `≤ r − 1` are inner in `t`, so `B_r ⊆ t`; a
  face of `t` outside `B_r` joined to the filling through faces outside `B_r` would cross a hole
  edge, whose triangle in `t` lies in `B_r`. So `t` is determined as a patch of `T`, and then its
  mark by the normalization. CLG (Def. 1, p. 8; §2.3, p. 11) state that pointed hulls are such
  cylinders ("easy to see"); the stopped exploration proves it on darts, simple top cycle
  included. Budzinski's Def. 9 (p. 9) is a hull of metric spaces and is not used;
- `ball_eq_of_contains`: if `t` is a hull of radius `r` contained in `T`, finite or not, then
  `[T]_r = [t]_r`. Route: vertices at distance `< r` from the root are at distance `< r` from the
  boundary, so all their faces lie in `t`; a geodesic to such a vertex stays among them; at
  vertices at distance `r` the first return keeps the cyclic order of the retained darts;
- **the pointed hull of a finite triangulation**: for `T` a triangulation of the `p₀`-gon and `y`
  an inner vertex at distance `≥ r + 1` from the boundary (strictly more than `r`), exactly one
  hull `t` of radius `r` is contained in `T` with `y` an inner vertex of the filling; conversely,
  for every hull `t`, filling `F` and inner vertex `y` of `F`, the gluing has hull `t` at `y`.
  Route: the stopped exploration towards `y` and the cut characterization (CLG, §2.3, p. 11, and
  proof of Lemma 2, p. 12). Hence the pairs `(T, y)` with `T ∈ diskSet n p₀` and hull `t` (with `m`
  vertices and perimeter `p`) number `(n + p₀ − m) a(n + p₀ − m, p)` (CLG, (12), p. 12);
- **the Markov weights of hulls**: for every metric rule `A` and every hull `t`,
  `(explorationLaw p₀ A).map limitMap {T | Contains t T} = markovWeight t`. Route: on the event
  `σₙ → ∞` of 5.1 each `E_{n+1}` is the step of `Eₙ` contained in the limit `T`, so the chain is
  the exploration of `T` (3.3). Let `τ` be the first time all hole vertices are at distance `≥ r`,
  a stopping time. By the stopped exploration and `existsUnique_hull`, `Contains t T` iff `E_τ` is
  `t` up to its mark. By replay (5.1) at most one remarking of `t` is reached as `E_τ`, and one
  is: the stopped exploration of `t` glued with a one-ended filling (5.1 at the perimeter of `t`;
  3.1; one-ended by 3.2, fillings of one-ended maps) ends at it. The stopping-time form of
  `explorationLaw_eval` gives `markovWeight t`, which does not depend on the mark. The stopped
  patches of different rules are thus compared through the intrinsic hull, marks normalized; BCK's
  Cor. 4 (p. 14) and Curien's comparison of two rules (pp. 91–92) are not used;
- `eq_infiniteTriangulationLaw`: a probability measure carried by one-ended infinite triangulations
  of the `p₀`-gon with the Markov weights on hulls is `infiniteTriangulationLaw p₀` (Curien, Props.
  6.2 and 7.3, pp. 88 and 99; Budzinski, Prop. 5, uniqueness, p. 7). Route: for `r ≥ 1`, by
  `existsUnique_hull` and `ball_eq_of_contains`, `P([T]_r = b) = Σ P(t ⊂ T)` over the countably
  many hulls `t` of radius `r` with `[t]_r = b`, and 1.3, `ext_of_ball`;
- `map_limitMap_explorationLaw`: every metric rule gives the law `infiniteTriangulationLaw p₀` (5.1
  for that rule, the Markov weights of hulls, and uniqueness).

Budzinski's proof of Prop. 12 (p. 11) points the sphere at a vertex chosen among all `N` vertices,
so that his denominator is `N a(N − 1, 1)`; here `y` is chosen among the `n` inner vertices, as in
CLG. The limits are the same.

**Checks.**

- The loop with one triangle with a new vertex is not a hull of radius `1`: its hole contains the
  root vertex, at distance `0`.
- Without the normalization of the mark, each hull of perimeter `p` would be counted `p` times.
- From the loop, no explored map after one step is stopped at radius `1`: in both shapes the hole
  still contains the root vertex, at distance `0`.

*Needs:* 1.1, 1.3, 1.4, 2.1, 3.1–3.3, 5.1; PlanarMaps 1.4 (`mirror_spec`, for CLG's convention).

### 5.3 Local limit of uniform triangulations of the `p`-gon

Define `uniformDisk n p`, the uniform law on `diskSet n p` carried to `LocalMap` by
`LocalMap.ofRootedMap` (the zero measure when `diskSet n p` is empty, as at `(0, 1)`). Prove
`tendsto_uniformDisk`: for `p₀ ≥ 1`, every radius `r` and every ball `b`,
`P([Tₙ]_r = b) → P([T]_r = b)` as `n → ∞` under `infiniteTriangulationLaw p₀` (BCK, (10), p. 10,
states it; CLG, (21), p. 15, proves the convergence of the laws of the pointed hulls, and the ball
is then read on the hull). Route: work with `n ≥ 1`, where `uniformDisk n p₀` is a probability
measure (`a(n, p₀) ≥ 1`); at `(0, 1)` it is `0`, and even its radius-`0` mass is not `1`. For
`r ≥ 1`, point `Tₙ` at a uniform inner vertex (the marginal is uniform). By 5.2 the events
`{hull of (Tₙ, y) is t}`, over the hulls `t` with `[t]_r = b`, are disjoint subsets of
`{[Tₙ]_r = b}` (`ball_eq_of_contains`) of probabilities
`(n + p₀ − m) a(n + p₀ − m, p)/(n a(n, p₀))`, which tend to `markovWeight t` (2.1,
`tendsto_countRatio`), that is `P(t ⊂ T)` by the Markov weights of hulls (5.2). Fatou's lemma for
series and the decomposition of `P([T]_r = b)` over hulls (5.2) give
`liminf P([Tₙ]_r = b) ≥ Σ_t P(t ⊂ T) = P([T]_r = b)`; 1.3, `tendsto_of_le_liminf`, applied to
`(uniformDisk (n + 1) p₀)ₙ`, concludes. At `r = 0` both sides are `[b = none]` for `n ≥ 1`.
By 1.3, `tendsto_probabilityMeasure_iff`, this is the weak convergence of the probability measures
`uniformDisk (n + 1) p₀` to `infiniteTriangulationLaw p₀` (5.1): the convergence in law of the
headline. The shift matters, since `uniformDisk 0 1 = 0`.

*Needs:* 1.3, 2.1, 5.2; Mathlib `ProbabilityTheory.uniformOn`.

### 5.4 The Markov property

Prove `infiniteTriangulationLaw_contains`: for `p₀ ≥ 1` and every explored map `t` with `m`
vertices and hole perimeter `p`,

`P(t ⊂ T) = markovWeight t = (C_p/C_{p₀}) r_c^(m − p₀)`

(Budzinski, Def. 3 and Prop. 5, p. 7; Curien, (7.2), p. 99). Route, by finite fillings: for
`n ≥ m − p₀`, `uniformDisk n p₀ {T | Contains t T} = a(n + p₀ − m, p)/a(n, p₀)` (3.2,
`ncard_contains`), which tends to `(C_p/C_{p₀}) r_c^(m − p₀)` (2.1: `tendsto_countRatio` without
its factor `(n + p₀ − m)/n → 1`). By 3.2, `{T | Contains t T}` is a union of cylinders of one
radius `R`; the ball laws of radius `R` converge in total variation (5.3, and Scheffé's lemma for
series as in 1.3), so its probability converges to `P(t ⊂ T)`.

**Checks.**

- `t` initial: probability `1`. `t` the loop with one triangle with a new vertex: `√3/2`. `t` the
  loop with two loops, the pocket filled by the triangulation with one inner vertex: `r_c`, which is
  `K(1, 1)/2 · r_c/Z(1)` (one side, one filling).
- For `p₀ = 1`, `C_p r_c^m` is Budzinski's `C_p(λ_c) λ_c^|t|`, since `C_1 = 1/r_c`.
- `t` the loop with one triangle with a new vertex: `a(n − 1, 2)/a(n, 1)` is `0.75, 0.75, 0.762,
  0.773, 0.783` for `n = 2, …, 6`, increasing towards `√3/2 ≈ 0.866` (2.1, Checks).

*Needs:* 1.3, 2.1, 3.2, 5.3.

### 5.5 The spatial Markov property and the perimeter

Prove, for every rule `A` and the initial explored map `e₀`, writing `Eₙ = exploration A e₀ T n`:

- **measurability**: `{T | Eₙ = e}` is measurable, a countable Boolean combination of sets
  `{T | Contains e' T}` (3.2), by induction on `n`: a union over the countably many previous
  states, and `exploreStep` takes the first candidate in a fixed enumeration, its default `e`
  being the complement of a countable union; a choice among several candidates would give no such
  description. On one-ended infinite triangulations of the `p₀`-gon it is `{T | Contains e T}` if
  `IsReached A n e`, and empty otherwise (3.3, `existsUnique_peelingStep`; 3.2, glued explored
  maps). This uses that `e₀` is initial, hence contained in every such `T`:
  `exploration A e₀ T 0 = e₀` for every `T`;
- `infiniteTriangulationLaw_markov`, **the spatial Markov property**: the image of `P` restricted
  to `{Eₙ = e}` by `fillingOf e` is `P(Eₙ = e) · infiniteTriangulationLaw p`, `p` the perimeter of
  `e` (Curien, Prop. 7.4, p. 99; BCK, Prop. 3, p. 13). Given `Eₙ = e`, the filling is an infinite
  triangulation of the `p`-gon whose law depends on `e` only through `p`: the filling and the
  history are conditionally independent given the perimeter, not independent (from the loop the
  perimeter of `E₁` is random, and it is the perimeter of the filling). Route: for reached `e` and
  an explored map `t'` with root perimeter `p`, on the good domain of 5.1
  `{Eₙ = e} ∩ {Contains t' (fillingOf e T)} = {Contains (e ⊕ t') T}` (3.2, glued explored maps), of
  probability `markovWeight (e ⊕ t') = markovWeight e · markovWeight t'` (5.4;
  `m' = m + m_{t'} − p`). So the image measure divided by `P(Eₙ = e) = markovWeight e > 0` has the
  Markov weights on hulls; it is carried by one-ended infinite triangulations of the `p`-gon (3.2,
  fillings of one-ended maps), and 5.2, `eq_infiniteTriangulationLaw`, identifies it;
  `measurable_fillingOf` (3.2) makes the image measure genuine. For unreached `e` both sides are
  `0`;
- `map_perimeter_exploration`: under `infiniteTriangulationLaw p₀` and for every rule, the hole
  perimeter `(perimeter Eₙ)ₙ` has law `perimeterPathLaw p₀`. Route: by the measurability item and
  replay (5.1), `{Eₙ = e}` fixes the whole history, so conditioning on it is conditioning on the
  past; `P(E_{n+1} = e' | Eₙ = e) = markovWeight e'/markovWeight e = stepWeight e e'` for the steps
  `e'` of `e` (5.4); the steps with the same perimeter change have total weight `K(p, p')` (3.1,
  3.3, 4.2). So the perimeters have the finite-dimensional laws of the `K`-chain, which determine
  `perimeterPathLaw p₀` (4.3).

**Checks.**

- The probability that the second step from the loop has a new vertex, given that the first had
  one, is `K(2, 3) = 5/(4√3)`.
- The rule that always peels the mark itself (`A = 0`) is not metric; its explored maps still have
  the transitions `stepWeight`, since the spatial Markov property does not use exhaustion.

*Needs:* 1.3, 1.4, 3.1–3.3, 4.2, 4.3, 5.1, 5.2, 5.4.

### 5.6 The UIPT

Define `uniformSphere N` (the uniform law on `sphereSet N` on `LocalMap`), `IsUIPT μ` (`μ` is a
probability measure and `P([T_N]_r = b) → μ([T]_r = b)` for every `r` and `b`), and
`uipt = (infiniteTriangulationLaw 1).comap LocalMap.loopInsert`. Prove:

- every infinite triangulation of the `1`-gon is in the range of `LocalMap.loopInsert`. Route: on a
  realization, delete the root loop and merge the two other sides of its triangle, which are
  distinct edges (they are the two darts of one edge only in the finite loop enclosing a pendant
  edge); the result realizes a local map whose surgery has the given balls (2.3,
  `RootedMap.ball_loopInsert`). `bijOn_loopInsert` concerns finite maps and does not give this;
- `existsUnique_isUIPT`: `IsUIPT uipt`, every `μ` with `IsUIPT μ` is `uipt`, and
  `uipt.map LocalMap.loopInsert = infiniteTriangulationLaw 1`. Route: `LocalMap.loopInsert` is a
  measurable embedding (2.3) whose range carries `infiniteTriangulationLaw 1` (previous item and
  5.1), so `comap` along it is given by images (`MeasurableEmbedding.comap_apply`), is a
  probability measure (`MeasurableEmbedding.isProbabilityMeasure_comap`), and `map` inverts it.
  For `r ≥ 1`, by 2.3, `P([T_N]_r = b) = P([S(T_N)]_r = S(b))`, and `S(T_N)` is uniform on
  `diskSet (N − 1) 1` (`bijOn_loopInsert`, `N ≥ 3`); 5.3 with `p₀ = 1` gives the limit
  `P_1([T]_r = S(b)) = uipt([T]_r = b)`. Uniqueness: if `IsUIPT μ`, the cylinder masses of `μ` and
  `uipt` are limits of the same sequences, hence equal, and 1.3, `ext_of_ball`, concludes; no
  convergence in total variation on whole maps is claimed or needed. By 1.3,
  `tendsto_probabilityMeasure_iff`, `IsUIPT uipt` is the weak convergence of the probability
  measures `uniformSphere (N + 3)` to `uipt` (`sphereSet N` is empty for `N ≤ 2`);
- `uipt_ae`: `uipt` is a probability measure carried by one-ended infinite planar triangulations,
  every face of degree `3` (5.1 through the surgery, which keeps ends).

Curien–Kortchemski's characterization of the type I UIPT (CK, (1), p. 304) uses the ball
`B_r(m)` of the edges and vertices at distance `≤ r`. Since `[m]_r ⊆ B_r(m) ⊆ [m]_{r+1}` and each
is a function of the next, the two families of ball laws converge together. AS construct the UIPT
for types II and III (AS, Thm. 1.8, p. 10) and prove one-endedness (Thm. 1.10, p. 11); Angel works
with type II (Angel, §1.1, p. 5). CLG construct the type I UIPT through the skeleton decomposition
of hulls (CLG, §2.4, (21), p. 15), an alternative to 5.1–5.4 that this roadmap does not follow.

**Checks.**

- The root edge of the UIPT is a loop with probability `K(1, 1) = 1 − √3/2`: it is a loop iff the
  first step from the root loop of the surgery swallows.
- `uipt_ae` states `IsProbabilityMeasure uipt`: an almost-sure statement alone would hold for the
  zero measure that `Measure.comap` returns when its injectivity and image conditions fail.

*Needs:* 1.3, 2.3, 5.1, 5.3; Mathlib `MeasureTheory.Measure.comap`,
`MeasurableEmbedding.comap_apply`, `MeasurableEmbedding.isProbabilityMeasure_comap`,
`Continuous.measurableEmbedding`.

### Dependencies

Layer 5 uses Layers 1–4 and PlanarMaps 1.4. Inside the layer: 5.2 uses 5.1; 5.3 uses 5.2; 5.4 uses
5.3; 5.5 uses 5.1, 5.2 and 5.4; 5.6 uses 5.1 and 5.3.

## Downstream consumers

- **Percolation and looptrees on the UIPT.** Site percolation on the type I UIPT and the
  looptree limits of percolation hulls (Curien–Kortchemski) start from `IsUIPT`, the Markov
  property of 5.4 and the spatial Markov property of 5.5; the critical Boltzmann disks with a
  general boundary they use are not built here.
- **Scaling limits of peeling.** The perimeter chain of 4.3 and the volumes of pockets are the
  inputs of the scaling limits of the peeling process and of hull perimeters (Budzinski, §§2.3 and
  3.3); the branching exploration of finite Boltzmann disks (BCK, §2.3) extends 3.4.

## Scope and ownership

This roadmap owns maps on arbitrary dart types (`LocallyFiniteMap`), finite rooted maps as a
countable discrete type with their balls, the local space of rooted maps with its Polish topology,
convergence criteria and realization theorem, one-endedness of local maps (1.1–1.4); the type I
asymptotic count, the critical partition function and Boltzmann disk, and the root surgery between
triangulations of the sphere and of the `1`-gon (2.1–2.3); gluing along a hole, explored maps,
containment and the peeling step (3.1–3.4); the perimeter step law, harmonic function and kernel
(4.1–4.3); and the infinite triangulations of the `p`-gon, their hulls, Markov and spatial Markov
properties, the local limit of uniform triangulations of the `p`-gon and the type I UIPT (5.1–5.6).
The bijection of 3.4 is the root-edge decomposition behind the route of PlanarMaps 3.4 (Krikun's
(A) and (B)), stated here as a bijection of rooted classes; PlanarMaps states the count only.

Stated elsewhere and used here:

- **PlanarMaps** owns finite maps on darts (`CombinatorialMap`), connectedness, planarity, rooted
  classes and the rigidity of rooted maps, the mirror image, triangulations with a simple boundary,
  graph distance and Krikun's formula (1.1–1.6, 3.4). Every finite map here is one of its maps,
  every count of triangulations is its `krikun`, and `LocallyFiniteMap` extends `CombinatorialMap`
  to arbitrary dart types through `ofCombinatorialMap` (1.1), with the same vertices, faces and
  graph. PlanarMaps' root-edge deletion for disks with general boundary (3.5) is compared in 3.3
  and not used; its Downstream consumers section anticipates this roadmap.
- **Mathlib** owns permutations and their cycles, simple graphs, their extended distance and ends,
  Polish spaces, measurable embeddings, kernels and trajectory measures, and Stirling's formula.

Related roadmaps, compared here and not used:

- **BienaymeGaltonWatsonTrees 1.3–1.4** owns the local topology on locally finite plane trees
  (`LocallyFiniteTree`, truncations, `LocallyFiniteTree.polishSpace`). Layer 1 follows its design for
  maps: coherent truncations, a closed subset of a countable product of countable discrete spaces.
  A plane tree drawn as a map (PlanarMaps 1.7) is a map, but no statement here compares the two
  spaces.
- **RandomWalkFluctuationTheory** owns fluctuation laws of random walks; the perimeter chain of 4.3
  is one explicit `h`-transform and conditioned walks in general are not treated here.

Not treated here: the hyperbolic triangulations with weight `λ < λ_c` (Budzinski, Prop. 5 for
`λ ≤ λ_c`); types II and III; bipartite maps and the uniform infinite planar quadrangulation;
branching peeling explorations and Boltzmann disks with a general boundary; the skeleton
decomposition of hulls; scaling limits of peeling, perimeters and volumes; percolation, random walks
and looptrees on these maps; unimodularity and local limits of general graphs; maps of positive
genus.

## Exact supplier contracts

### From Mathlib

- `Equiv.Perm`, `Equiv.Perm.SameCycle.setoid`, `Function.minimalPeriod`, `orderOf_pos`,
  `pow_orderOf_eq_one`, `Nat.find`, `Quot.out`, `List.Nodup`, `Countable.exists_injective_nat`, for
  darts, first returns and enumerations (1.1, 1.2, 2.3, 3.3).
- `SimpleGraph.fromRel`, `SimpleGraph.edist`, `SimpleGraph.Connected`, `SimpleGraph.end`,
  `SimpleGraph.nonempty_ends_of_infinite`, `SimpleGraph.end_componentCompl_infinite`,
  `SimpleGraph.componentCompl_finite` (`Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean` and
  `Properties.lean`), `nonempty_sections_of_finite_inverse_system`, for distances and ends (1.1,
  1.4).
- `PolishSpace`, `IsClosed.polishSpace`, `BorelSpace`, `Pi.borelSpace`,
  `DiscreteMeasurableSpace`, `MeasureTheory.ProbabilityMeasure`, `MeasureTheory.ext_of_generate_finite`,
  `Continuous.measurableEmbedding` (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`), for the
  local space (1.3, 2.3).
- `ProbabilityTheory.Kernel.ofFunOfCountable`, `ProbabilityTheory.Kernel.comap`,
  `ProbabilityTheory.IsMarkovKernel`, `ProbabilityTheory.Kernel.trajMeasure`,
  `ProbabilityTheory.Kernel.traj_comp_partialTraj`, `ProbabilityTheory.Kernel.condExp_traj`
  (`Mathlib/Probability/Kernel/IonescuTulcea/Traj.lean`), for the perimeter and exploration chains
  (4.3, 5.1).
- `MeasureTheory.Measure.count`, `.sum`, `.dirac`, `.restrict`, `.map`, `.comap`,
  `Measure.map_def`, `Measure.map_of_not_aemeasurable_of_ne_zero`, `Measure.comap_undef`,
  `MeasurableEmbedding.comap_apply`, `MeasurableEmbedding.isProbabilityMeasure_comap`,
  `ProbabilityTheory.uniformOn`, `MeasureTheory.Integrable`, `ENNReal.ofReal`, `Filter.liminf`,
  `Set.indicator` (Conventions, 2.2, 3.2, 4.1, 5.1–5.6).
- `Nat.doubleFactorial`, `Nat.choose`, `Nat.factorial`, `Asymptotics.IsEquivalent`,
  `Stirling.factorial_isEquivalent_stirling`, `Real.Gamma`, `Real.sqrt` (2.1, 2.2).

### From TauCetiRoadmap.PlanarMaps

Imported from its `Suggested.lean` (namespace `TauCetiRoadmap.PlanarMaps`); the module docstring of
this roadmap's `Suggested.lean` says why. Lean declarations of that file are in code font; the
items marked *README clause* are stated in PlanarMaps' README only, with no Lean name.

- 1.1: `CombinatorialMap` (fields `σ`, `α`, `α_involutive`, `α_free`), `CombinatorialMap.facePerm`
  (`σ * α`, the face of a dart on its left), `CombinatorialMap.Vertex`,
  `CombinatorialMap.vertexOf`, `CombinatorialMap.faceDegree`, `CombinatorialMap.vertexCount`.
- 1.2: `CombinatorialMap.IsConnected`, `CombinatorialMap.eulerChar`, `CombinatorialMap.IsPlanar`
  (connected with `χ = 2`), `CombinatorialMap.IsConnected.eulerChar_le_two`.
- 1.3: `CombinatorialMap.relabel`, `RootedClass P r` (classes of maps satisfying `P` up to
  relabellings fixing `r`), and the rigidity of connected rooted maps (a relabelling fixing the map
  and the root is the identity), stated there through `toPermutationTriple_spec` and Tau Ceti's
  `eq_one_of_mem_automorphismGroup_of_apply_eq`.
- 1.4: `CombinatorialMap.mirror` and `mirror_spec`: the face of `d` in the mirror has the degree of
  the face of `α d`, and the vertices are those of `M`. At the same root dart the mirror moves the
  face on the right of the root to its left (the conversion of the Conventions); rooted at `α ρ` it
  keeps the root face of `M` (PlanarMaps 4.4's use).
- 1.5: `CombinatorialMap.IsSimpleBoundaryTriangulation r m` (face of `r` of degree `m` with `m`
  distinct vertices, every other face of degree `3`). *README clauses*: a planar one of the `m`-gon
  with `p` inner vertices has `2m + 3p − 3` edges, for `(m, p) ≠ (1, 0)`; the mirror preserves
  simple boundaries.
- 1.6: `CombinatorialMap.graph`, `CombinatorialMap.dist`,
  `CombinatorialMap.isConnected_iff_graph_connected`, `CombinatorialMap.dist_mirror`,
  `CombinatorialMap.isEdgeCut_singleton_iff_dual_isLoopAt` (in a planar map, an edge is a bridge iff
  its dual edge is a loop).
- 3.4: `krikun` (`m ≥ 1`, `(m, p) ≠ (1, 0)`: `4 · p! · (2m + p − 1)!! · C = 4^p · (2m + 3p − 5)!! ·
  m · C(2m, m)` for the rooted classes on `Fin (2 (2m + 3p − 3))` rooted at `0`).
- 3.5: `exists_rootEdgeDeletion_equiv` (finite disks with a general boundary), compared in 3.3 and
  not used: it supplies neither an infinite deletion nor the simple-boundary peeling step.

## Prior work

This section is secondary: it records existing formalizations as cited sources and does not specify
the targets above.

- **random-trees-lean** (github.com/igor-kortchemski/random-trees-lean), tag `v1.0.1`, commit
  `3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0, `BGW/RandomMaps`, maps as rotation systems
  on `Fin (2m)` with the external face on the right of the root.
  - 2.1: `BGW.RandomMaps.SimpleBoundaryTriangulation`, `BGW.RandomMaps.simpleBoundaryTriangulationCount`,
    `BGW.RandomMaps.krikunSimpleBoundaryCoefficient`,
    `BGW.RandomMaps.simpleBoundaryTriangulationCount_eq_krikunSimpleBoundaryCoefficient`,
    `BGW.RandomMaps.singleEdgeTriangulation` (module
    `BGW.RandomMaps.SimpleBoundaryTriangulationEnumeration`): Krikun's count with the single edge
    as the triangulation of the `2`-gon.
  - 2.2: `BGW.RandomMaps.criticalExposureRadius` (`1/√432 = r_c`),
    `BGW.RandomMaps.criticalFillingPartition` and `BGW.RandomMaps.criticalFillingPartition_ne_top`
    (same module): the critical partition function of simple fillings, in `ℝ≥0∞`.
  - `BGW.RandomMaps.ExposureBoundaryMap` and `BGW.RandomMaps.criticalExposureMeasure` (module
    `BGW.RandomMaps.ScoopBoltzmannTriangulation`): critical Boltzmann triangulations with a general
    boundary, outside this roadmap.
- **A formalization of Curien–Kortchemski in progress** (percolation and looptrees,
  arXiv:1307.6818), `PercolationLooptrees`. It has no public revision, so a reader cannot check
  the names below:
  - `Defs/LocalMaps.lean`: `PercolationLooptrees.DartMap` (darts as a set, rotations by first
    return), `PercolationLooptrees.firstReturn`, `PercolationLooptrees.DartMap.ball`,
    `PercolationLooptrees.BallType`, `PercolationLooptrees.LocalMap`,
    `PercolationLooptrees.DartMap.IsRealization` and `PercolationLooptrees.LocalMap.realize`,
    the same coherent-ball design as 1.2–1.4 on its own carrier;
  - `Defs/UIPT.lean`: `PercolationLooptrees.sphereTriangulations`,
    `PercolationLooptrees.uniformTriangulation` and `PercolationLooptrees.IsUIPT`, with the UIPT as a
    limit of ball laws, as in 5.6;
  - `Defs/Exposure.lean`: `PercolationLooptrees.rc`, `PercolationLooptrees.w` (the counts
    `a(n, p)`) and `PercolationLooptrees.Cp` (Krikun's constant `C(p)` of 2.1, not Budzinski's
    `C_p`; their ratios agree);
  - `Statements/Section4.lean`: `PercolationLooptrees.exists_uipt` and
    `PercolationLooptrees.IsUIPT.unique`, stated there: some `μ` with `IsUIPT μ` exists, and it is
    unique (5.6);
  - `Proofs/Shared/PeelingGeometry.lean`: `PercolationLooptrees.Peeling.peelRule`, a round-robin
    rule peeling at an oldest hole vertex (not a metric rule; compare 5.1);
  - `Proofs/Shared/PeelingTree.lean`: `PercolationLooptrees.Peeling.peelWeight`, the weight
    `r_c^cost C(perim)/C(1)` of a peeling history following a rule (compare `markovWeight`, 5.1).

The library and the formalization are by the author of this roadmap. The library contains no
peeling construction. The formalization constructs the type I UIPT by peeling, on its own carrier
of histories of steps and with a different rule; its statements concern the UIPT and percolation
on it, and none of them is the Markov property of explored maps, the spatial Markov property or a
local limit of triangulations of the `p`-gon. This roadmap builds on PlanarMaps' carrier and states
the gluing, peeling and limit theorems relationally.

## References

Page numbers are those printed in the listed versions; for arXiv preprints, the preprint's pages.

- T. Budzinski, *The hyperbolic Brownian plane*, Probab. Theory Related Fields 171 (2018), 503–541;
  read in arXiv:1604.06622v2, §1.1, (4)–(10), Def. 3, Prop. 5, (11)–(15), Def. 9, Prop. 12
  (Budzinski). [Paper](https://arxiv.org/abs/1604.06622v2).
- J. Bertoin, N. Curien and I. Kortchemski, *Random planar maps & growth-fragmentations*, Ann.
  Probab. 46 (2018), 207–260; read in arXiv:1507.02265v2, §§2.1–2.4, (4)–(13), Prop. 3, Cor. 4
  (BCK). [Paper](https://arxiv.org/abs/1507.02265v2).
- M. Krikun, *Explicit enumeration of triangulations with multiple boundaries*, Electron. J.
  Combin. 14 (2007), R61; read in arXiv:0706.0681v2, Thm. 1, §§1.3, 2.1–2.2, 3.1, Lemma 2.1,
  (4)–(6), (19)–(20) (Krikun). [Paper](https://arxiv.org/abs/0706.0681v2).
- N. Curien, *Peeling Random Planar Maps: École d'Été de Probabilités de Saint-Flour XLIX — 2019*,
  Lecture Notes in Mathematics 2335, Springer, Cham, 2023; §2.1.2, Prop. 2.3, Rem. 2.5, Props. 6.2,
  6.5, 7.3, 7.4, (6.6), (7.2), Rem. 7.5 (Curien). Page numbers refer to the author's version; the
  published numbering differs (chapter 4 starts at p. 59 published, p. 61 in the author's
  version). [Book](https://doi.org/10.1007/978-3-031-36854-7).
- N. Curien and J.-F. Le Gall, *First-passage percolation and local modifications of distances in
  random triangulations*, Ann. Sci. Éc. Norm. Supér. (4) 52 (2019), 631–701; read in
  arXiv:1511.04264v1, §§2.1–2.4, (6)–(9), Def. 1, Lemmas 2–3, (12)–(13), (21) (CLG).
  [Paper](https://arxiv.org/abs/1511.04264v1).
- O. Angel and O. Schramm, *Uniform infinite planar triangulations*, Comm. Math. Phys. 241 (2003),
  191–213; read in arXiv:math/0207153v3, Def. 1.9, Thms. 1.8, 1.10 (AS).
  [Paper](https://arxiv.org/abs/math/0207153v3).
- O. Angel, *Growth and percolation on the uniform infinite planar triangulation*, Geom. Funct.
  Anal. 13 (2003), 935–974; read in arXiv:math/0208123v1, §1.1 (Angel).
  [Paper](https://arxiv.org/abs/math/0208123v1).
- N. Curien and I. Kortchemski, *Percolation on random triangulations and stable looptrees*,
  Probab. Theory Related Fields 163 (2015), 303–337, (1), p. 304 (CK).
  [Author's copy](https://igor-kortchemski.perso.math.cnrs.fr/articles/looptreeperco.pdf).
