# Roadmap: Gromov hyperbolic groups

**Summary.** A geodesic metric space is Gromov hyperbolic when its geodesic triangles are uniformly
slim, and a finitely generated group is hyperbolic when its word metric is. This roadmap builds the
theory of hyperbolic spaces and hyperbolic groups as it is taught from Gromov's essay, Ghys–de la
Harpe, Bridson–Haefliger Part III.H and III.Γ, and Druţu–Kapovich Chapter 11, and then the theory of
quasiconvex subgroups that geometric group theory and 3-manifold topology use. The definitions it
works with (quasi-isometries, word metrics, geometric actions, Gromov's inequality, the Gromov
boundary, hyperbolic groups, quasiconvex subgroups, convergence actions and limit sets) are those of
CoarseGeometryOfGroupsDictionary, which defines them and proves only their elementary properties;
this roadmap proves the theorems.

The headline theorems are these.

- *Švarc–Milnor.* A group acting geometrically on a nonempty coarsely geodesic space, for example a
  geodesic space, is finitely generated, and each orbit map is a quasi-isometry from the group with
  any finite word metric. The Cayley graph of a finite generating family is a proper geodesic space
  on which the group acts geometrically, and every group-level statement below passes through it.
- *Stability.* In a `δ`-hyperbolic geodesic space every `(L, C)`-quasi-geodesic segment is within
  Hausdorff distance `D(δ, L, C)` of every geodesic with the same endpoints (the Morse lemma), and
  `k`-local `(L, C)`-quasi-geodesics are global quasi-geodesics once `k` is large in terms of `δ, L,
  C`. A geodesic space quasi-isometric to a hyperbolic geodesic space is hyperbolic.
- *The boundary.* For a proper geodesic hyperbolic space the Gromov bordification is compact, the
  boundary is the space of asymptote classes of geodesic rays, it carries visual metrics, and a
  quasi-isometry between two such spaces extends to a homeomorphism of boundaries, functorially. The
  boundary of a free group of rank at least two is a Cantor set, that of `ℍⁿ` is `Sⁿ⁻¹`, and that of
  the fundamental group of a closed orientable surface of genus at least two is a circle.
- *Hyperbolic groups.* A hyperbolic group is finitely presented, has a Dehn presentation (so a
  linear isoperimetric inequality), has solvable word and conjugacy problems, has finitely many
  conjugacy classes of finite subgroups, and acts properly and cocompactly on a contractible Rips
  complex, so it is of type `FP_∞`; a torsion-free one is of type `FL`.
- *Elements.* An element of infinite order generates an undistorted infinite cyclic subgroup, acts
  on the boundary with north–south dynamics and lies in a unique maximal virtually cyclic subgroup
  `E(g)`, which is almost malnormal; centralizers of infinite-order elements are virtually cyclic
  and no subgroup is isomorphic to `ℤ²`.
- *Convergence.* A non-elementary hyperbolic group acts on its boundary as a uniform convergence
  group (Freden, Tukia). Every infinite subgroup contains an element of infinite order, and every
  subgroup is finite, virtually infinite cyclic, or contains a free group of rank two (the Tits
  alternative). Conversely (Bowditch), a group acting faithfully as a uniform convergence group on a
  perfect compact metrizable space with more than one point is hyperbolic, the space being
  equivariantly its boundary.
- *Quasiconvexity.* For a subgroup of a hyperbolic group, quasiconvexity, being finitely generated
  and undistorted, and having quasi-isometrically embedded inclusion are equivalent and do not
  depend on the generators. Intersections of quasiconvex subgroups are quasiconvex, with `Λ(H ∩ K) =
  ΛH ∩ ΛK`; an infinite quasiconvex subgroup has finite index in its commensurator; one of infinite
  index has nowhere dense limit set. Quasiconvex subgroups have finite height and width
  (Gitik–Mitra–Rips–Sageev), which yields the malnormal core and the induced peripheral structure.
- *Combination.* In a non-elementary hyperbolic group, torsion-free quasiconvex subgroups of
  infinite index combine by ping-pong into quasiconvex free products, after conjugating them far
  apart. The fundamental group of a finite graph of hyperbolic groups with quasi-isometrically
  embedded edge groups whose hallways flare is hyperbolic (Bestvina–Feighn), as is in particular an
  amalgam along a subgroup quasiconvex in both factors and almost malnormal in one; in a hyperbolic
  one-edge splitting with hyperbolic vertex and edge groups and quasi-isometrically embedded edge
  group, the edge group is quasiconvex exactly when it has finite height (Mitra), and
  quasi-isometrically embedded edge groups make the vertex groups quasi-isometrically embedded.

The roadmap rests on CoarseGeometryOfGroupsDictionary for every definition named above, on Mathlib's
Gromov product, generating families, word length and presentations, and on Tau Ceti's geodesic
segments, Rips complexes, Whitehead's theorem, ping-pong lemmas and amenability.
FreeGroupsAndLimitGroups supplies graphs of groups and Bass–Serre trees for the combination
theorems; FinitenessAndDualityOfGroups supplies the finiteness types that the Rips complex realizes.
It feeds RelativelyHyperbolicGroupsAndDehnFilling (convergence groups, quasiconvexity, height, the induced
peripheral structure), GeometricallyFiniteKleinianGroups (boundaries and limit sets), and
CATZeroCubeComplexes and the cubulation roadmaps (quasiconvex subgroups, ping-pong, combination
theorems).

Layer 1 treats coarsely geodesic spaces, proves the Švarc–Milnor lemma, builds the Cayley graph as a
geodesic space, and treats commensurable groups and undistorted subgroups. Layer 2 develops the
geometry of triangles, polygons, quasiconvex sets and projections in hyperbolic spaces, with the
basic examples. Layer 3 is the stability of quasi-geodesics and the local-to-global principle. Layer
4 is the Gromov boundary. Layer 5 is the algebra of hyperbolic groups: Dehn presentations,
algorithms, the Rips complex and finite subgroups. Layer 6 treats elements, centralizers, elementary
subgroups and free subgroups. Layer 7 is convergence dynamics: the uniform convergence action,
infinite subgroups and the Tits alternative, limit sets, and Bowditch's characterization. Layer 8 is
quasiconvex subgroups, Layer 9 height and width, Layer 10 ping-pong, and Layer 11 the combination
theorems.

## Conventions

- **Vocabulary.** Every notion below is CoarseGeometryOfGroupsDictionary's, in its normalization,
  and is not redefined here: close maps (its §1.1); `(L, C)`-coarse Lipschitz maps, `(L,
  C)`-quasi-isometric embeddings and `(L, C)`-quasi-isometries, with `L ≥ 1`, `C ≥ 0` (§1.2);
  quasi-geodesic segments, rays and lines, continuous or discrete (§1.3); the word metric `d_P(g, h)
  = |g⁻¹h|_P` of a generating family `P : Group.Generators G ι` and quasi-isometry of finitely
  generated groups (§1.4); ends (§1.5); cocompact, cobounded, metrically proper and geometric
  actions, `IsGeometricAction G X` meaning nonempty, isometric, metrically proper and cobounded
  (§§2.1–2.2); `IsHyperbolicWith X δ` (Gromov's inequality `(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ`
  with Mathlib's `Metric.gromovProduct`, base point first) and `IsRipsHyperbolicWith X δ` (`δ`-slim
  geodesic triangles, sides from Tau Ceti's `TauCeti.IsGeodesicSegment`) (§§3.1, 3.3); the
  sequential Gromov boundary `∂X`, the extended Gromov product, the bordification `X̄ = X ⊔ ∂X` with
  its topology, geodesic rays and the visual boundary as a set (§3.2); hyperbolic groups (§4.1);
  `IsQuasiconvex P H K` (§4.2); the boundary `∂_S G` of a hyperbolic group (§4.3);
  `distinctTriples`, `IsConvergenceAction`, `HasConvergenceProperty`, `limitSet`, `IsLoxodromic`,
  conical points (§§5.1–5.2).
- **Coarse geodesicity and the Cayley graph.** Rips graphs and coarsely connected and coarsely
  geodesic spaces are defined in 1.1, and the Cayley realization `X_P` of a generating family `P` in
  1.3. Layers 2–4 are stated for geodesic spaces. A statement about a hyperbolic group `G` with
  finite generating family `P` applies them to `X_P`, on which `G` acts geometrically and which
  contains `(G, d_P)` isometrically as a `½`-dense subset (1.3); the Gromov boundary of `G` is that
  of `X_P`, the sequential boundaries of `(G, d_P)` and of `X_P` being identified by the vertex map.
- **Hyperbolic spaces and groups in Lean.** The names follow those proposed for Mathlib, which the
  pinned Mathlib does not have: `Metric.IsHyperbolicWith` and `Metric.IsHyperbolic` for spaces, and
  `Group.Generators.IsHyperbolicWith P δ` (`Metric.IsHyperbolicWith` for the word metric of `P`)
  and the class `Group.IsHyperbolic G` (some `P : Group.Generators G (Fin n)` and `δ` with
  `P.IsHyperbolicWith δ`) for groups. Their bodies are those of the Dictionary's §§3.1 and 4.1.
  `Group.Generators.normedGroup` is a definition, not an instance, so, as in the Dictionary's
  conventions, the word metric of `P` lives on a type synonym of `G` (`WordMetric P` in
  `Suggested.lean`) and is never an instance on `G` itself; statements about one family write
  `P.wordLength (g⁻¹ * h)` or use that synonym. "A `δ`-hyperbolic group" means a group with a finite
  generating family `P` and `P.IsHyperbolicWith δ`, the family being part of the data.
- **Word metrics are left invariant.** `G` acts on `(G, d_P)` by left multiplication, isometrically;
  Cayley graph edges are right multiplication by a generator (Dictionary §1.4). Witness: in the free
  group on `a, b`, `d(a, ab) = 1` while `d(a, ba) = 3`.
- **Constants.** A statement "there is `D` depending only on `δ, L, C`" is quantified in that order:
  `∀ δ L C, ∃ D, ∀ X ...`. Where a statement fixes a finite generating family it says so; the
  constants then depend on the family.
- **Elementary.** A group is *elementary* when it is virtually cyclic (Mathlib
  `Group.IsVirtuallyCyclic`), finite groups included. A hyperbolic group is elementary exactly when
  its boundary has at most two points (4.4, 6.1).
- **The boundary of a hyperbolic group.** For a hyperbolic group `G`, `∂G` denotes `∂(G, d_P)` for a
  finite generating family `P`, with the action of `G` induced by left multiplication; 4.3 makes the
  identification between two families canonical and equivariant, and statements about `∂G` do not
  depend on the family. The limit set `ΛH` of a subgroup `H ≤ G` is the Dictionary's `limitSet H
  (∂G)` for the restricted action; 7.3 proves it is the set of limits in `Ḡ` of sequences of
  elements of `H`.
- **Height and width** are valued in `ℕ∞`, with value `⊤` when unbounded, and are `0` for a finite
  subgroup (9.1).
- **Conjugates and cosets.** Conjugates are written `gHg⁻¹`, the image of `H` under Mathlib's
  `MulAut.conj g`; no exponent notation `H^g` is used. Height and width use left cosets `gH` (9.1).
- **Commensurator.** Mathlib's `Subgroup.Commensurable.commensurator H`. Malnormal is Tau Ceti's
  `TauCeti.IsTISubgroup` (`g ∉ H`, `x ∈ H`, `gxg⁻¹ ∈ H` imply `x = 1`); almost malnormal is defined
  in 9.1.
- "Proved here" means that the route is written out in this README; it claims no novelty. A
  statement given with a citation and no route is to be proved following the cited proof.

## Layer 1: quasi-isometries of groups

### 1.1 Coarsely connected and coarsely geodesic spaces

For a pseudometric space `X` and `r > 0` define the *Rips graph* `ripsGraph X r`, the Mathlib
`SimpleGraph` on `X` in which `x` and `x'` are adjacent iff `x ≠ x'` and `d(x, x') ≤ r`; a walk in
it is an *`r`-chain*. `X` is *`r`-coarsely connected* if `ripsGraph X r` is connected (so `X` is
nonempty), and *`(r, L, C)`-coarsely geodesic*, for `L ≥ 1` and `C ≥ 0`, if any `x, x'` are joined
by an `r`-chain of length at most `L·d(x, x') + C`. Prove:

- monotonicity in each constant; a nonempty coarsely geodesic space is coarsely connected; a
  sequence `x₀, …, xₙ` with `d(xᵢ, xᵢ₊₁) ≤ r` gives an `r`-chain of length at most `n` (consecutive
  points may coincide), and an `r`-chain of length `n` from `x` to `x'` has `d(x, x') ≤ r·n`;
- *the coarse Lipschitz criterion*: if `X` is `(r, L, C)`-coarsely geodesic and `f : X → Y` has `d(f
  x, f x') ≤ K` whenever `d(x, x') ≤ r`, then `f` is `(max(1, KL), KC)`-coarse Lipschitz (Dictionary
  §1.2);
- *invariance*: if `f : X → Y` is a quasi-isometry (Dictionary §1.2) and `X` is coarsely geodesic,
  so is `Y`;
- a geodesic space (`TauCeti.IsGeodesicSpace`) is `(1, 1, 1)`-coarsely geodesic, by cutting a
  geodesic into pieces of length at most `1`; for every generating family `P`, `(G, d_P)` is `(1, 1,
  0)`-coarsely geodesic, through the prefixes of a geodesic word (Mathlib
  `Group.Generators.exists_isGeodesic`).

The definitions follow the chains and coarsely geodesic spaces of QuasiIsometries, restated with
the Dictionary's real constants `L ≥ 1`, `C ≥ 0`.

**Checks.**

- `ℤ ⊂ ℝ` is `(1, 1, 0)`-coarsely geodesic; it is not `(r, L, C)`-coarsely geodesic for any `r < 1`,
  having no `r`-chain between distinct points.
- The set of powers of `2` in `ℝ` is not coarsely connected at any scale.
- `ℝ` with the metric `√|x − y|` is coarsely connected at every scale `r > 0` and is not coarsely
  geodesic: an `r`-chain from `0` to `t` has at least `t/r²` steps, while `d(0, t) = √t`.
- The criterion needs its hypothesis: the identity from `ℝ` with the metric `√|x − y|` to `ℝ` moves
  `r`-close points by at most `r²` and is not coarse Lipschitz.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 1.4; Mathlib `SimpleGraph.Walk`,
`SimpleGraph.Connected`, `Group.Generators.exists_isGeodesic`; Tau Ceti `TauCeti.IsGeodesicSpace`.

### 1.2 The Švarc–Milnor lemma

Prove `isQuasiIsometry_orbit_of_isGeometricAction`: let `X` be a nonempty `(r, L, C)`-coarsely
geodesic pseudometric space (1.1) and let `G` act on `X` geometrically (Dictionary §2.2). Fix `x₀ ∈
X` and `R ≥ 0` with `X = G · B̄(x₀, R)` (coboundedness), put `B = B̄(x₀, 2R + r)` and `S = {g ∈ G :
gB ∩ B ≠ ∅}`. Then

- `S` is finite (metric properness) and generates `G`, so `Group.FG G`;
- for the generating family `P_S = Group.Generators.ofSet S`, `|g|_{P_S} ≤ L·d(x₀, g x₀) + C` and
  `d(x₀, g x₀) ≤ 2(2R + r)·|g|_{P_S}` for all `g`;
- for every finite generating family `P` and every `x ∈ X`, the orbit map `g ↦ g • x` is a
  quasi-isometry (Dictionary §1.2) from `(G, d_P)` to `X`.

In particular this holds for geodesic `X` (1.1). The section is self-contained: it uses the
Dictionary, 1.1 and Tau Ceti only. (DK18, Theorem 8.37, for proper geodesic spaces and properly
discontinuous actions; BH I.8.19, for length spaces; the coarsely geodesic form is that of
QuasiIsometries.) Proved here.

Route. Given `g`, take an `r`-chain `x₀ = y₀, …, yₙ = g x₀` with `n ≤ L·d(x₀, g x₀) + C` and `gᵢ`
with `d(gᵢ x₀, yᵢ) ≤ R`, `g₀ = 1`, `gₙ = g`. Then `d(x₀, gᵢ₋₁⁻¹gᵢ x₀) ≤ 2R + r`, so `gᵢ₋₁⁻¹gᵢ x₀ ∈ B
∩ gᵢ₋₁⁻¹gᵢ B` and `gᵢ₋₁⁻¹gᵢ ∈ S`; this gives generation and the first bound. A generator `s ∈ S`
moves `x₀` by at most `2(2R + r)`, since `x₀ ∈ B` and `sB` meets `B`; the triangle inequality and
left invariance give the second bound. Coboundedness gives the coarse inverse `y ↦ g_y` with `d(g_y
x₀, y) ≤ R`. Change of base point is a `d(x, x₀)`-close map, and change of finite family is
bi-Lipschitz (Dictionary §1.4).

**Checks.**

- `ℤⁿ` acting on `ℝⁿ` by translations: the orbit map from the word metric of the standard basis (the
  `ℓ¹` metric) to the Euclidean metric is `√n`-bi-Lipschitz, since `‖v‖₂ ≤ ‖v‖₁ ≤ √n ‖v‖₂`.
- Metric properness is needed: an infinite group acting trivially on a point is isometric and
  cobounded, the orbit map is constant, and it is a quasi-isometry only if the group is finite.
- The bound on the number of steps is needed: `ℤ` acts by translations on `ℝ` with the metric `√|x −
  y|`, isometrically, metrically properly and coboundedly, that space is coarsely connected, and the
  orbit map from `ℤ` with the family `(1)` is not a quasi-isometric embedding. The same happens on
  `ℤ` with the metric `log(1 + |m − n|)`, which is not coarsely geodesic.
- Coarse connectedness is needed for generation: `ℤ × ℤ/2` acts on `ℝ × {0, 4}` (Euclidean metric)
  by translation and swap, coboundedly with `R = 1`; the space is not `1`-coarsely connected, and
  for `r = 1` the ball `B = B̄((0, 0), 3)` misses `ℝ × {4}`, so `S = {(n, 0) : |n| ≤ 6}`, which does
  not generate.
- Nonemptiness is needed: every group, finitely generated or not, satisfies the other hypotheses on
  the empty space.

*Needs:* §1.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2; Mathlib `Group.FG`,
`Group.Generators.ofSet`.

### 1.3 The Cayley graph as a geodesic space

For a generating family `P : Group.Generators G ι` let its *Cayley Serre graph* be the Tau Ceti
`TauCeti.SerreGraph` with vertices `G` and darts `G × ι × Bool`, the dart `(g, i, b)` going from `g`
to `g·(P i)^{±1}` (the sign `+` for `b = true`), with reverse `(g·(P i)^{±1}, i, !b)`. Its
realization with unit edges is the *Cayley realization* `X_P`. Its points are the vertices and, for
each dart `e` and `0 < s < 1`, a point `(e, s)`, with `(e, s) = (ē, 1 − s)` for the reverse `ē` of
`e`; a vertex `u` is also the point `(e, 0)` of every dart `e` leaving it. The distance between
vertices `a, b` is `|a⁻¹b|_P`. Between `p = (e, s)`, with `e` from `u` to `u'`, and `q = (f, t)`,
with `f` from `v` to `v'`, it is the least of the numbers `σ + |a⁻¹b|_P + τ` over
`(a, σ) ∈ {(u, s), (u', 1 − s)}` and `(b, τ) ∈ {(v, t), (v', 1 − t)}`, together with `|s − t|`
when `f = e` and `|s + t − 1|` when `f = ē`. Prove:

- `X_P` is a metric space and a geodesic space (`TauCeti.IsGeodesicSpace`): the distance does not
  depend on how `p` and `q` are written and satisfies the triangle inequality, and a geodesic is an
  edge path between the minimizing ends with the two partial edges, vertices `a, b` being joined by
  an edge path of length `|a⁻¹b|_P` by Dictionary §1.4 (`dist_cayleySimpleGraph`; loops, from
  `P i = 1`, and parallel edges change no distance);
- the vertex map `G → X_P` is an isometric embedding of `(G, d_P)`, by the definition of the
  distance, and its image is `½`-dense;
- `X_P` is proper when `ι` is finite (the graph is locally finite), and not proper when infinitely
  many `P i` are distinct;
- `G` acts on `X_P` by left multiplication on vertices and darts, isometrically; for finite `ι` the
  action is geometric (Dictionary §2.2), and the vertex map is the orbit map of `1`, a `(1,
  1)`-quasi-isometry;
- *transfer.* If `X_P` satisfies Gromov's inequality with constant `δ`, so does `(G, d_P)`
  (restriction to a subset); if `(G, d_P)` does, `X_P` does with constant `δ + 3` (moving each of
  four points by at most `½` changes each Gromov product by at most `3/2`). Rips and Gromov forms
  are related by Dictionary §3.3, `X_P` being geodesic;
- the vertex map induces a `G`-equivariant bijection between the sequential boundaries `∂(G, d_P) →
  ∂X_P` (sequences at bounded distance are equivalent, Dictionary §3.2), a homeomorphism of
  bordifications restricted to the boundary.

(BH I.1.9, for graphs with unit edges.) HyperbolicGroups builds the same space for simple graphs
directly, as prior art. Proved here.

**Checks.**

- For `ℤ` with the family `(1)`, `X_P` is isometric to `ℝ`; with `(1, 1)` it has two parallel edges
  between consecutive integers, which change no distance between vertices and make `X_P` a chain of
  circles of length `2`.
- For `ℤ/3` with the family `(1)`, `X_P` is a circle of length `3`; the midpoint of an edge is at
  distance `3/2` from the opposite vertex, along two geodesics.
- For `ℤ` with the family `(n)_{n ∈ ℕ}`, the closed unit ball about `0` contains infinitely many
  edges and is not compact.

*Needs:* §1.2; CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 3.3; Tau Ceti
`TauCeti.SerreGraph`, `TauCeti.IsGeodesicSpace`; Mathlib `ProperSpace`.

### 1.4 Commensurable groups and examples

Prove, for groups with finite generating families:

- *Finite index.* If `H ≤ G` has finite index and `G` is finitely generated, then `H` is finitely
  generated and the inclusion `(H, d_T) → (G, d_P)` is a quasi-isometry for all finite generating
  families `T` of `H` and `P` of `G` (DK18, §8.2). Route: `H` acts geometrically on the coarsely
  geodesic space `(G, d_P)` by left multiplication, and 1.2 applies with the inclusion as orbit map.
- *Finite kernels.* If `φ : G →* Q` is surjective with finite kernel, then `φ` is a quasi-isometry
  for any finite generating families (DK18, §8.2).
- *Two geometric actions.* If `G` acts geometrically on coarsely geodesic spaces `X` and `Y`, then
  `X` and `Y` are quasi-isometric, through `g x ↦ g y` (composition of 1.2 with a coarse inverse).
- *Commensurability.* Groups with isomorphic finite-index subgroups, modulo finite normal subgroups,
  are quasi-isometric.
- *Free abelian groups.* For every finite generating family of `Fin n → ℤ`, the inclusion into
  `EuclideanSpace ℝ (Fin n)` is a quasi-isometry (1.2, translations).
- *Free groups.* `FreeGroup (Fin m)` and `FreeGroup (Fin n)` are quasi-isometric for `m, n ≥ 2`.
  Route: for `k ≥ 1` the kernel of `FreeGroup (Fin 2) → Multiplicative (ZMod k)` sending both
  generators to the generator has index `k`, is free by Mathlib's Nielsen–Schreier theorem, and has
  rank `k + 1` by Schreier's index formula (Tau Ceti
  `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`); apply the first item.

The last two items follow QuasiIsometries.

**Checks.**

- The infinite dihedral group and `ℤ` are quasi-isometric (index two).
- The projection `ℤ × ℤ/2 → ℤ` is a quasi-isometry; the projection `ℤ × ℤ → ℤ` is not, its fibres
  being unbounded.
- The kernel of `FreeGroup (Fin 2) → ZMod 2` has index `2` and rank `3`.

*Needs:* §1.2; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2; Mathlib `Subgroup.FiniteIndex`,
`EuclideanSpace`, `IsFreeGroup` (Nielsen–Schreier, `GroupTheory/FreeGroup/NielsenSchreier.lean`);
Tau Ceti `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`.

### 1.5 Undistorted subgroups

Define `IsUndistorted H` for a subgroup `H` of a finitely generated group `G`: `H` is
finitely generated and, for some (equivalently every, by Dictionary §1.4) finite generating families
`T` of `H` and `P` of `G`, the inclusion `(H, d_T) → (G, d_P)` is a quasi-isometric embedding; by
Dictionary §1.4 the upper bound is automatic, so the condition is `|h|_T ≤ L |h|_P + C` for `h ∈ H`.
Prove:

- independence of the families; finite subgroups and finite-index subgroups are undistorted (1.4);
  undistorted in undistorted is undistorted; `H` is undistorted in `G` iff `H ∩ G₀` is undistorted
  in `G₀` for a finite-index `G₀ ≤ G`;
- a retract of a finitely generated group is undistorted (a retraction `r : G →* H` is Lipschitz);
  in particular factors of free products and direct products are undistorted.

**Checks.**

- In `BS(1, 2) = ⟨a, t | t a t⁻¹ = a²⟩`, `⟨a⟩` is distorted: `|a^(2^k)| ≤ 2k + 1` (Dictionary §1.4
  Check).
- The centre of the integral Heisenberg group `⟨x, y⟩` is distorted: `[xⁿ, yⁿ] = zⁿ²` has length at
  most `4n`.
- The diagonal of `ℤ²` is undistorted though not quasiconvex for the generators `{x, y}` (Dictionary
  §4.2 Check): undistortedness does not depend on generators, quasiconvexity in a non-hyperbolic
  group does.

*Needs:* §1.4; CoarseGeometryOfGroupsDictionary §§1.2, 1.4.

### Examples

Lattices `ℤⁿ ⊂ ℝⁿ`; free groups of different ranks; Cayley graphs of `ℤ` and `ℤ/3`; the infinite
dihedral group; `BS(1, 2)`; the Heisenberg group; retracts of free products.

### Dependencies

CoarseGeometryOfGroupsDictionary Layers 1–3; Tau Ceti geodesic spaces and Serre graphs. 1.2 needs
1.1; 1.3 and 1.4 need 1.2; 1.5 needs 1.4.

## Layer 2: geometry of hyperbolic spaces

Throughout, `X` is a geodesic pseudometric space. Geodesics are Tau Ceti's geodesic segments read on
`[0, 1]`, or their unit-speed reparametrizations of Dictionary §1.3; a geodesic triangle is as in
Dictionary §3.1. Rips constants are nonnegative, `δ ≥ 0`: for `δ < 0` the set
`Metric.cthickening δ Y` is the closure of `Y`, so `ℝ`, whose triangles are degenerate, would be
Rips `δ`-hyperbolic for every `δ`.

### 2.1 Thin triangles, insize and tripods

For a geodesic triangle with vertices `x, y, z` the *internal points* are the points `o_z ∈ [x, y]`,
`o_x ∈ [y, z]`, `o_y ∈ [z, x]` with `d(x, o_z) = d(x, o_y) = (y|z)_x` and similarly at `y` and `z`;
the *insize* is the diameter of `{o_x, o_y, o_z}`; the triangle is *`δ`-thin* if the tripod map to
the comparison tripod (the metric tree with legs `(y|z)_x, (x|z)_y, (x|y)_z`) has fibres of diameter
at most `δ`. Call `X` *thin-hyperbolic* with constant `δ` when all its geodesic triangles are
`δ`-thin, and *insize-hyperbolic* with constant `δ` when all their insizes are at most `δ`. Prove,
for a geodesic space and `δ ≥ 0`, that the four conditions are equivalent, with these constants
(BH III.H.1.17 for the equivalence):

- `δ`-thin triangles are `δ`-slim and have insize at most `δ`, directly from the definitions;
- if all geodesic triangles have insize at most `δ`, all are `2δ`-thin. Route: for `a ∈ [x, y]` with
  `d(x, a) ≤ (y|z)_x`, the triangle with sides `[x, a] ⊆ [x, y]`, `[x, z]` and any `[a, z]` has
  `(a|z)_x ≥ d(x, a) − δ/2`, since `d(a, z) ≤ d(a, o_z) + δ + d(o_y, z)`; its insize then puts `a`
  within `2δ` of the point of `[x, z]` at distance `d(x, a)` from `x`;
- if all geodesic triangles are `δ`-slim, all have insize at most `6δ` and are `14δ`-thin (DK18,
  Lemma 11.57 and Proposition 11.58);
- slim triangles and Gromov's inequality are related by Dictionary §§3.1 and 3.3, with the factor
  `3` in each direction.

Prove also, for a Rips `δ`-hyperbolic geodesic space: `(x|y)_p ≤ d(p, [x, y]) ≤ (x|y)_p + 2δ` for
every geodesic `[x, y]` (`infDist_geodesic_le`; DK18, Lemma 11.22; the first inequality holds in
every geodesic space).

**Checks.**

- In `ℝ` every triangle is `0`-thin with insize `0`.
- In a metric tree the internal points coincide (the centre of the tripod), so insize is `0`; in a
  Euclidean equilateral triangle of side `s` the insize is `s/2`, unbounded in `s`.
- The upper bound on `d(p, [x, y])` needs a geodesic space: in `ℝ²`, the set
  `{(1, 1)} ∪ [(0, 0), (2, 0)]` with the induced metric has no geodesic leaving the isolated point,
  so it is Rips `0`-hyperbolic, while `p = (1, 1)`, `x = (0, 0)`, `y = (2, 0)` give
  `d(p, [x, y]) = 1 > √2 − 1 = (x|y)_p`.
- It needs `δ ≥ 0`: with `Metric.cthickening`, `ℝ` is Rips `(−1)`-hyperbolic, and there
  `d(p, [x, y]) = (x|y)_p`, which exceeds `(x|y)_p − 2`.

*Needs:* CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Tau Ceti `TauCeti.IsGeodesicSegment`,
`TauCeti.IsGeodesicSpace`.

### 2.2 Polygons, bigons and finite configurations

For a Rips `δ`-hyperbolic geodesic space prove:

- *Thin polygons.* For `n ≥ 2`, each side of a geodesic `(n + 1)`-gon lies in the `δ⌈log₂
  n⌉`-neighbourhood of the union of the others (DK18, Lemma 11.6).
- *Bigons and fellow travelling.* Two geodesics with the same endpoints are at Hausdorff distance at
  most `δ` (DK18, Lemma 11.3); unit-speed geodesics `α, β` with `α(0) = β(0)` and `d(α(t₀), β(t₀)) ≤
  D` satisfy `d(α(t), β(t)) ≤ 2(D + δ)` for `t ∈ [0, t₀]` (DK18, Lemma 11.4).
- *Approximation by trees.* For every finite set `F ⊆ X` of `n` points with base point `p`, there is
  a metric tree `T` and a map `ψ : F ∪ {p} → T` with `d(x, y) − 2δ' ⌈log₂ n⌉ ≤ d_T(ψ x, ψ y) ≤ d(x,
  y)` for the Gromov-form constant `δ'` (Ghys–de la Harpe, Chapitre 2). The tree is the metric tree
  of the ultrametric-type function obtained from Gromov products by the min–max construction; the
  tree is built here as a finite weighted simplicial tree with Mathlib's `SimpleGraph.IsTree` on its
  vertices.

**Checks.**

- In a metric tree every geodesic polygon is `0`-thin, matching `δ = 0`.
- For `n = 2` (three points `F ∪ {p}`) the tree approximation is the tripod of 2.1.

*Needs:* §2.1; CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `SimpleGraph.IsTree`.

### 2.3 Quasiconvex subsets and nearest-point projections

A subset `Y ⊆ X` is *`R`-quasiconvex* if every geodesic with endpoints in `Y` lies in
`Metric.cthickening R Y` (DK18, Definition 11.47). This is the set-level notion; the Dictionary's
`IsQuasiconvex P H K` is the subgroup notion through the vertices of geodesic words, and 8.1
compares them. Prove, for a Rips `δ`-hyperbolic geodesic space:

- balls are `δ`-quasiconvex; the union of an `R₁`- and an `R₂`-quasiconvex set that meet is
  `(R₁ + R₂ + δ)`-quasiconvex; the union of the geodesics with endpoints in `Y` is `2δ`-quasiconvex
  (DK18, §11.6 and Exercise 11.48); geodesics are `δ`-quasiconvex, by the bigon bound of 2.2;
- *coarse nearest-point projections.* For nonempty `R`-quasiconvex `Y` and `ε > 0`, any map
  `π : X → Y` with `d(x, π x) ≤ d(x, Y) + ε` is coarse Lipschitz with constants depending only on
  `δ, R, ε` (DK18, Lemma 11.53), and for `x, x'` with `d(π x, π x') > C(δ, R, ε)` every geodesic
  `[x, x']` passes within `C(δ, R, ε)` of `π x` and `π x'`;
- a subset at finite Hausdorff distance (`Metric.hausdorffEDist ≠ ⊤`) from a quasiconvex set is
  quasiconvex.

**Checks.**

- A horosphere in `ℍ²` (Mathlib's `UpperHalfPlane`, the line `Im z = 1`) is not quasiconvex: the
  geodesic between `−t + i` and `t + i` rises to height `√(t² + 1)`.
- In `ℝ²`, which is not hyperbolic, the boundary of a square is not uniformly quasiconvex as the
  square grows, while in a tree every connected subtree is `0`-quasiconvex.
- Geodesics need not be `0`-quasiconvex: on the circle of length `4` with its arc metric, Rips
  `1`-hyperbolic (3.4 Check), the two half circles between antipodal points are geodesics with the
  same endpoints, and the midpoint of one is at distance `1` from the other.

*Needs:* §§2.1, 2.2; CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `Metric.cthickening`,
`Metric.infDist`, `Metric.hausdorffEDist`.

### 2.4 Examples of hyperbolic spaces

Prove:

- *Trees.* For a tree `T` (Mathlib `SimpleGraph.IsTree`) the vertex set with `SimpleGraph.dist`
  satisfies Gromov's inequality with `δ = 0`, and so does every metric tree of 2.2.
- *Ultrametric spaces.* A pseudometric space with `IsUltrametricDist` (Mathlib) satisfies Gromov's
  inequality with `δ = 0`, every triangle being isosceles with its two longest sides equal
  (Clay–Margalit, Office Hour 9, Exercise 1).
- *Free groups.* For `u, v : FreeGroup α`, `(FreeGroup.norm u + FreeGroup.norm v − FreeGroup.norm
  (u⁻¹ * v)) / 2` is the length of the longest common prefix of the reduced words of `u` and `v`;
  hence the word metric of the basis family is `0`-hyperbolic, and `X_P` (1.3) is a tree.
- *The hyperbolic plane.* Mathlib's `UpperHalfPlane` is a geodesic space and `IsHyperbolicWith ℍ
  (Real.log 24)`. Route: for `p, q : ℍ` put `M p q = max(p.im, q.im, |p.re − q.re|)` and `D p q =
  log(M p q² / (p.im · q.im))`. By `UpperHalfPlane.cosh_dist`, `cosh(dist p q)` lies between `M² /
  (2 p.im q.im)` and `3M² / (2 p.im q.im)`, and `exp d / 2 ≤ cosh d ≤ exp d` gives `D − log 2 ≤ dist
  ≤ D + log 3`. `M` satisfies `M p r ≤ 2 max(M p q, M q r)`, and every such function satisfies `M x
  w · M y z ≤ 4 max(M x y · M z w, M x z · M y w)`; after taking logarithms the terms `log p.im`
  cancel and the four-point form of Dictionary §3.1 holds with `2δ = 2 log 4 + 2 log 3 + 2 log 2`.
  Geodesics are vertical lines and semicircles orthogonal to `ℝ`.
- *Hyperbolic space.* For a finite-dimensional real inner product space `E ≠ 0`, Tau Ceti's
  `TauCeti.UpperHalfSpace E` is a geodesic space
  (`TauCeti.Manifold.isGeodesicSpace_of_completeSpace` with its `CompleteSpace` instance) and is
  Rips `3 log 24`-hyperbolic. Route: by `TauCeti.UpperHalfSpace.dist_eq` each vertical half-plane
  `{(a + u e, r)}` with `‖e‖ = 1` is an isometric copy of `ℍ`, and the inversion `z ↦ z / ‖z‖²` in a
  sphere centred on the boundary is an isometry, since it preserves `‖p − q‖² / (s t)` in
  `TauCeti.UpperHalfSpace.cosh_dist`. Geodesics are unique (on a vertical line by `dist_of_fst_eq`
  and strict inequality off it, in general after an inversion); an inversion centred at an endpoint
  of the geodesic line through two vertices of a triangle makes them vertically aligned, so the
  triangle lies in a vertical half-plane, where the previous item and Dictionary §3.3 apply.

This section takes the elementary proof for `ℍ`, and the tree, ultrametric and free group items,
from HyperbolicGroups, as prior art.

**Checks.**

- In `ℝ²` with `w = 0`, `x = (t, 0)`, `y = (t, t)`, `z = (0, t)`: `(x|y)_w = (y|z)_w = t/√2` and
  `(x|z)_w = (1 − 1/√2) t`, so no `δ` works for all `t`.
- The cycle graph on `4n` vertices forces `δ ≥ n`: with base point `0` and `x, y, z = n, 2n, 3n`,
  `(x|y)_0 = (y|z)_0 = n` and `(x|z)_0 = 0`.
- In `ℍ`, for `p = I` and `q = tI` with `t ≥ 1`, `dist p q = log t = D p q`.

*Needs:* §§1.3, 2.1, 2.2; CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `SimpleGraph.IsTree`,
`IsUltrametricDist`, `FreeGroup.norm`, `UpperHalfPlane.cosh_dist`; Tau Ceti
`TauCeti.UpperHalfSpace`, `TauCeti.UpperHalfSpace.dist_eq`, `TauCeti.UpperHalfSpace.cosh_dist`,
`TauCeti.Manifold.isGeodesicSpace_of_completeSpace`.

### Examples

Trees and ultrametric spaces; free groups; `ℍ` and `ℍⁿ`; Euclidean space and long cycles as
non-examples.

### Dependencies

CoarseGeometryOfGroupsDictionary Layer 3 and Tau Ceti geodesic segments. 2.2 needs 2.1; 2.3 needs
2.1 and 2.2; 2.4 needs 1.3, 2.1 and 2.2.

## Layer 3: quasi-geodesics

`X` is a geodesic pseudometric space that is Rips `δ`-hyperbolic, with `δ ≥ 0` (Layer 2).
Quasi-geodesics are the Dictionary's (§1.3), not assumed continuous.

### 3.1 Taming quasi-geodesics

Prove: for every `(L, C)`-quasi-geodesic `c : [a, b] → X` there is a continuous `(L,
C')`-quasi-geodesic `c'` with the same endpoints, at uniform distance at most `C'` from `c`, and
with `length(c'|[t, t']) ≤ k₁ d(c' t, c' t') + k₂`, where `C', k₁, k₂` depend only on `L, C` (BH
III.H.1.11). Route: restrict `c` to `Σ = {a, b} ∪ (ℤ ∩ (a, b))` and join consecutive points by
geodesics. No hyperbolicity is used.

**Checks.**

- The piecewise constant quasi-geodesic `t ↦ ⌊t⌋` in `ℝ` tames to the identity.

*Needs:* CoarseGeometryOfGroupsDictionary §1.3; Tau Ceti `TauCeti.IsGeodesicSpace`; Mathlib
`eVariationOn`.

### 3.2 The Morse lemma

This section and 3.3 are self-contained: they use Layer 2, 3.1 and the Dictionary only.

Prove `morse_lemma`: there is `D = D(δ, L, C)` such that, in every Rips `δ`-hyperbolic geodesic
space, for every `(L, C)`-quasi-geodesic `c : [a, b] → X` and every geodesic segment `γ` from `c a`
to `c b`, the Hausdorff distance between the image of `c` and the side of `γ` is at most `D` (DK18,
Theorem 11.40; BH III.H.1.7). The same holds for quasi-geodesic rays and lines with geodesic rays
and lines having the same endpoints in `∂X`, when `X` is proper (DK18, Lemma 11.105, the extended
Morse lemma; the endpoints are those of 4.1).

Route. BH III.H.1.7: tame by 3.1; the exponential divergence of geodesics (BH III.H.1.6, or DK18,
Lemma 11.66) bounds the distance from `γ` to the tamed path, and a connectedness argument bounds the
other direction.

**Checks.**

- In `ℝ²`, which is not hyperbolic, the `(√2, 0)`-quasi-geodesics `t ↦ (t, 0)` then `(n, t − n)`
  from `(0, 0)` to `(n, n)` stay at distance `n/√2` from the diagonal, unbounded.
- `t ↦ t + sin t` in `ℝ` (Dictionary §1.3 Check) is within `1` of the geodesic.

*Needs:* §§2.1, 2.2, 3.1; CoarseGeometryOfGroupsDictionary §§1.3, 3.3; Mathlib
`Metric.hausdorffEDist`.

### 3.3 Quasi-isometry invariance of hyperbolicity

Prove:

- if `X` and `Y` are geodesic, `Y` is Gromov hyperbolic and `f : X → Y` is a quasi-isometric
  embedding, then `X` is Gromov hyperbolic, with constant depending only on the hyperbolicity
  constant of `Y` and the constants of `f` (DK18, Corollary 11.43 and Theorem 11.49); in particular
  hyperbolicity of geodesic spaces is a quasi-isometry invariant;
- the image of a quasi-isometric embedding of a geodesic space into a hyperbolic geodesic space is
  quasiconvex (DK18, Theorem 11.49);
- conversely a nonempty `R`-quasiconvex subset `Y` (2.3), with the graph metric of its Rips graph
  (1.1) at scale `C > 2R + 1`, which is then connected, is quasi-isometrically embedded (DK18,
  Theorem 11.50, with `c` the quasiconvexity constant, as its proof takes it).

**Checks.**

- The geodesic hypothesis on `X` is needed: the graph of `x ↦ |x|` in `ℝ²` with the restricted
  metric is bi-Lipschitz to `ℝ` but not Gromov hyperbolic. For the points `(±t, t)` and `(±t/2,
  t/2)` the three pair sums are `3t`, `√2 t` and `√10 t`, and the two largest differ by `(√10 − 3)
  t`, unbounded.
- The scale of the converse is set by the quasiconvexity constant, not by a constant of coarse
  connectedness. Let `X` be the ladder, two copies of `ℝ` joined at each integer by a segment of
  length `3` (quasi-isometric to `ℝ`), and `Y` the two half-lines over `[0, ∞)` with the segment at
  `0`. `Y` is path connected, so its Rips graph is connected at every scale, and it is
  `3/2`-quasiconvex. At scale `2`, a chain in `Y` between the two points over `n` must pass through
  the segment at `0`, so it has at least `n` steps, while the two points are at distance `3`.

*Needs:* §§1.1, 2.3, 3.2; CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.3.

### 3.4 Local geodesics and the local-to-global principle

A *`k`-local geodesic* is a map `c : [a, b] → X` with `d(c s, c t) = |s − t|` whenever `|s − t| ≤
k`; a *`k`-local `(L, C)`-quasi-geodesic* satisfies the quasi-geodesic inequalities for `|s − t| ≤
k`. Prove:

- *Local geodesics* (`IsLocalGeodesic.isQuasiIsometricEmbedding`): if `k > 8δ` then every `k`-local
  geodesic is a `((k + 4δ)/(k − 4δ), 2δ)`-quasi-geodesic and lies in the `2δ`-neighbourhood of every
  geodesic with the same endpoints (BH III.H.1.13); for `δ > 0` and `k = 6δ`, a
  `(3, 4δ)`-quasi-geodesic (DK18, Theorem 11.45).
- *Local quasi-geodesics* (`exists_isQuasiIsometricEmbedding_of_local`): for all `δ`, `L ≥ 1` and
  `C ≥ 0` there are `k` and `(L', C')` such that every `k`-local `(L, C)`-quasi-geodesic in a Rips
  `δ`-hyperbolic geodesic space is a global `(L', C')`-quasi-geodesic (Gromov 7.2.B;
  Coornaert–Delzant–Papadopoulos, Chapitre 3, Théorème 1.4). The scale `k` and the constants
  `(L', C')` are functions of `(δ, L, C)` alone, independent of the space and of the path, and the
  conclusion holds with the same `(L', C')` at every scale `k' ≥ k`, since a `k'`-local
  quasi-geodesic is `k`-local. Route: apply the Morse lemma at scale
  `k` and the local geodesic statement to a piecewise geodesic through points of `c` spaced at scale
  `k/2`.
- *Closed local geodesics are short*: a `k`-local geodesic with `c a = c b` and `k > 8δ` has `b − a
  ≤ k` (immediate from the first item).

**Checks.**

- On the circle of length `ℓ` with its arc metric, a geodesic space with `(ℓ/4)`-slim triangles, the
  loop going once around is an `(ℓ/2)`-local geodesic that is closed; so `k > 8δ` cannot be replaced
  by `k ≥ 2δ`.
- In `ℝ²` no `k` works: the unit-speed circle of radius `r` is a `k`-local `(1 + ε,
  0)`-quasi-geodesic for `r` large in terms of `k, ε`, and is closed.

*Needs:* §§2.1, 3.2; CoarseGeometryOfGroupsDictionary §1.3.

### Examples

Circles; the Euclidean plane; `t + sin t`; the graph of `|x|`.

### Dependencies

Layer 2. 3.1 uses CoarseGeometryOfGroupsDictionary §1.3 only; 3.2 needs 3.1 and Layer 2; 3.3 and
3.4 need 3.2.

## Layer 4: the Gromov boundary

`X` is a Gromov hyperbolic pseudometric space with the Dictionary's sequential boundary `∂X`,
extended Gromov product and bordification topology (§3.2). From 4.1 on, `X` is also proper and
geodesic.

### 4.1 Compactness and the ray model

For proper geodesic `X` that is Rips `δ`-hyperbolic prove the following; the constants are for the
Rips constant, and a Gromov constant `δ'` gives the Rips constant `3δ'` (Dictionary §3.3).

- *Rays reach every boundary point* (`exists_geodesicRay_mk`). Every `ξ ∈ ∂X` is the class of
  `n ↦ ρ(n)` for a geodesic ray `ρ` from any given base point; the Dictionary's map from asymptote
  classes of rays to `∂X` is a bijection (DK18, Lemma 11.103), and asymptotic geodesic rays `ρ₁, ρ₂`
  from a common point satisfy `d(ρ₁(t), ρ₂(t)) ≤ 2δ` for every `t` (DK18, Lemma 11.75). Route:
  Arzelà–Ascoli for geodesics from `p` to `xₙ` (properness), with Mathlib's `ProperSpace`.
- *Compactness.* `X̄` is compact and `∂X` is closed in it; `X̄` is sequentially compact through the
  ray model; `X` is dense in `X̄` (DK18, Theorem 11.104 for the topology; Lemma 11.76 and Corollary
  11.79 for the neighbourhood bases).
- *Bi-infinite geodesics.* Any two distinct points of `∂X` are joined by a geodesic line (DK18,
  Lemma 11.83), and any point of `X` and point of `∂X` by a geodesic ray (DK18, Lemma 11.74);
  geodesic lines with the same endpoints are at Hausdorff distance at most `2δ` (DK18, Exercise
  11.85); ideal triangles are `5δ`-slim (DK18, Exercise 11.86, where slim is called thin), and the
  centroids of an ideal triangle form a set of diameter at most `60δ` (DK18, Corollary 11.89).
- The topology of the visual boundary through rays, with neighbourhood bases
  `{ρ' : d(ρ(t), ρ'(t)) ≤ k for t ≤ R}` (DK18, the topology `T_{x,k}` of §11.11), agrees with the
  Dictionary's Gromov topology through the bijection (DK18, Theorem 11.104).

**Checks.**

- Properness is needed for compactness: the tree obtained by joining a centre `0` to each `n ≥ 1` by
  a segment of length `n` is geodesic and `0`-hyperbolic but not proper; the tips `xₙ` satisfy
  `(x_m|x_n)_0 = 0` for `m ≠ n`, so no subsequence converges in `X̄`, which is not compact.
- `∂ℝ` has two points, and `ℝ̄` is the two-point compactification (Dictionary §3.2 Check).

*Needs:* §§2.1, 2.2, 3.2; CoarseGeometryOfGroupsDictionary §3.2; Mathlib `ProperSpace`,
`CompactSpace`, `Metric.hausdorffEDist`; Tau Ceti `TauCeti.IsGeodesicSegment`.

### 4.2 Visual metrics

For `X` proper geodesic `δ`-hyperbolic with base point `p`, prove: there is `ε₀ > 0` depending only
on `δ` such that for every `0 < ε ≤ ε₀` there is a metric `ρ_ε` on `∂X` with
`(3 − 2e^{2εδ'}) e^{−ε(ξ|η)_p} ≤ ρ_ε(ξ, η) ≤ e^{−ε(ξ|η)_p}`, where `δ'` is the Gromov-form constant
(`exists_isVisualMetric`; BH III.H.3.21; Ghys–de la Harpe, Chapitre 7, §3). Its topology is the
Dictionary's; in particular `∂X` is compact metrizable (`TopologicalSpace.MetrizableSpace`,
`CompactSpace`; `compactSpace_gromovBoundary`). Changing `p` changes `ρ_ε` by a bi-Lipschitz map.
Route: the chain construction `ρ_ε(ξ, η) = inf Σ e^{−ε(ξᵢ|ξᵢ₊₁)_p}` and the lower bound by induction
on chain length.

**Checks.**

- For the Cayley tree of the free group on `a, b` and `p = 1`, `e^{−(ξ|η)_1}` is already an
  ultrametric (`ε = 1` works, `δ = 0`), the cylinder sets being its balls.

*Needs:* §4.1; CoarseGeometryOfGroupsDictionary §3.2; Mathlib `MetricSpace`,
`TopologicalSpace.MetrizableSpace`.

### 4.3 Boundary extension of quasi-isometries

Prove `exists_boundaryEquiv_of_isQuasiIsometry`: a quasi-isometry `f : X → Y` between proper
geodesic hyperbolic spaces induces a homeomorphism `f_∞ : ∂X → ∂Y`, sending the class of `(xₙ)` to
the class of `(f xₙ)`, such that `f ∪ f_∞ : X̄ → Ȳ` is continuous at every boundary point;
`(g ∘ f)_∞ = g_∞ ∘ f_∞`, close maps have equal extensions, and `id_∞ = id` (DK18, Theorem 11.108).
The same construction extends a quasi-isometric embedding `f : X → Y` to a continuous injection
`f_∞ : ∂X → ∂Y`, a topological embedding as `∂X` is compact (BH III.H.3.9). Consequences:

- the boundary `∂G` of a hyperbolic group does not depend on the finite generating family: for
  finite `P, Q` the identity on vertices is a `G`-equivariant quasi-isometry `X_P → X_Q` (1.3,
  Dictionary §1.4), whose extension is a `G`-equivariant homeomorphism (DK18, §11.15; the statement
  the Dictionary §4.3 cites);
- for a geometric action of `G` on a proper geodesic hyperbolic space `X`, the extension of an orbit
  map (1.2) from `X_P` is a `G`-equivariant homeomorphism `∂G ≃ₜ ∂X`;
- an isometry of `X` acts on `∂X` by the extension, agreeing with the Dictionary's action.

Route. The extended Gromov product satisfies `(f x | f y)_{f p} ≥ L⁻¹(x|y)_p − A` for constants
depending on `δ, L, C`, by the Morse lemma applied to geodesic triangles (DK18, proof of Theorem
11.108).

TeichmullerGeometry §5.2 (cocompact surface groups acting on `ℍ`) and GeometricTopology §7.2
(Mostow rigidity, through its own Morse lemma in `ℍⁿ`) extend equivariant quasi-isometries to the
boundary circle and sphere by their own arguments; their extensions are special cases of the one
here, with the equivariance given by the functoriality.

**Checks.**

- `n ↦ n` is a quasi-isometry `ℤ → ℝ` and its extension is the identity of the two-point boundary;
  `x ↦ −x` on `ℝ` swaps the two points.

*Needs:* §§1.2, 1.3, 3.2, 4.1; CoarseGeometryOfGroupsDictionary §§1.2, 3.2, 4.3.

### 4.4 The boundary of a hyperbolic group

For a hyperbolic group `G` with finite generating family `P`, applying 4.1 and 4.3 to `X_P` (1.3),
prove:

- `∂G` is empty iff `G` is finite; otherwise `∂G` has at least two points, the ends of a bi-infinite
  geodesic in `X_P` obtained by Arzelà–Ascoli from translates of geodesics of length `2n` centred at
  `1` (DK18, Lemma 11.130).
- *Infinite order.* Every infinite hyperbolic group contains an element of infinite order (Ghys–de
  la Harpe, Chapitre 8, §3). Route (Cannon's cone types, BH III.Γ §2): the *cone type* of `g` is the
  set of words `w` over `P^{±1}` with `|g · w̄|_P = |g|_P + length(w)`, `w̄` the element `w`
  represents; it is determined by the function `x ↦ |g x|_P − |g|_P` on a ball about `1` of radius
  depending only on `δ`, so there are finitely many cone types (Cannon). The cone type of `g·s`, for
  a generator `s` with `|gs|_P = |g|_P + 1`, depends only on the cone type of `g` and on `s`. An
  infinite group has a geodesic ray `ρ` in `(G, d_P)` from `1` (Kőnig's lemma on geodesic words);
  choose `m < n` with `ρ(m)` and `ρ(n)` of the same cone type and put `u = ρ(m)⁻¹ ρ(n)`. If `v` is
  the word read along `ρ` from `ρ(m)` to `ρ(n)`, induction on `k` shows that `vᵏ` lies in the cone
  type of `ρ(m)`, so `|ρ(m) uᵏ|_P = m + k(n − m)` and `u` has infinite order.
- if `|∂G| ≥ 3`, `∂G` is infinite, perfect (Mathlib `PerfectSpace`) and of the cardinality of the
  continuum, and the kernel of the action of `G` on `∂G` is the largest finite normal subgroup of
  `G` (DK18, Lemma 11.130).

That `|∂G| = 2` exactly for virtually infinite cyclic `G` is in 6.1.

**Checks.**

- `∂ℤ` and `∂(ℤ × ℤ/2)` have two points. The infinite dihedral group acts on its two boundary points
  with kernel its infinite cyclic subgroup of translations, which is not finite: the hypothesis
  `|∂G| ≥ 3` in the kernel statement is needed.
- For `ℤ` with the family `(1)` there are two cone types besides that of `1`, those of positive and
  of negative integers; `ρ(n) = n`, `m = 1`, `n = 2` gives the generator `u = 1`, of infinite order.
- The finitely generated infinite torsion groups of Golod and Shafarevich are not hyperbolic, by
  this item.

*Needs:* §§1.3, 2.1, 3.4, 4.1, 4.3; CoarseGeometryOfGroupsDictionary §§1.4, 1.5, 4.3; Mathlib
`PerfectSpace`, `Cardinal.continuum`, `orderOf`.

### 4.5 Examples of boundaries

Prove:

- *Trees.* For a locally finite simplicial tree with unit edges, viewed through its vertex set with
  the graph metric (Mathlib `SimpleGraph.dist`), `∂T` is the set of ends (Dictionary §1.5, Mathlib
  `SimpleGraph.end`), homeomorphically for the end topology.
- *Free groups* (`nonempty_homeomorph_wordBoundary_freeGroup`). For `n ≥ 2`, `∂(FreeGroup (Fin n))`
  is homeomorphic to the Cantor set (`Cardinal`-free form: a nonempty compact metrizable perfect
  totally disconnected space, by Brouwer's characterization, which is stated here as a target for
  compact metrizable spaces).
- *Hyperbolic space* (`nonempty_homeomorph_gromovBoundary_upperHalfSpace`). For every `n`, the
  boundary of Tau Ceti's upper half-space `TauCeti.UpperHalfSpace (EuclideanSpace ℝ (Fin n))`, the
  model of `ℍⁿ⁺¹` (2.4), is homeomorphic to `OnePoint (EuclideanSpace ℝ (Fin n))` for every visual
  metric, a geodesic ray from `(0, 1)` ending at the boundary point `(x, 0)` or, for the vertical
  ray, at `∞`; with Mathlib's `onePointEquivSphereOfFinrankEq` this is `∂ℍⁿ⁺¹ ≃ₜ Sⁿ`. For `n = 0`
  the space is isometric to `ℝ` and both sides have two points. The plane is also stated for
  Mathlib's `UpperHalfPlane` (`nonempty_homeomorph_gromovBoundary_upperHalfPlane`), as
  `∂ℍ ≃ₜ OnePoint ℝ`.
- *Cocompact groups.* A group acting by isometries, properly discontinuously and cocompactly on `ℍⁿ`
  is hyperbolic with boundary `Sⁿ⁻¹` (1.2, 4.3, 5.1); in particular the fundamental group of a
  closed hyperbolic manifold, whose deck group action GeometricTopology §7.1 supplies.
- *Surface groups.* For `g ≥ 2`, Tau Ceti's `TauCeti.SurfaceGroup.Orientable g 0` is hyperbolic with
  boundary a circle, through the side pairing of the regular hyperbolic `4g`-gon with angles
  `2π/4g`, to which FuchsianOrbifolds §2.3 (Poincaré's polygon theorem) applies.

**Checks.**

- `∂ℤ²` is not defined: `ℤ²` is not hyperbolic (Dictionary §4.1 Check).
- `∂(ℤ/2 ∗ ℤ/3)` is a Cantor set: `PSL(2, ℤ)` is virtually free of rank two.

*Needs:* §§1.2, 2.4, 4.1–4.4, 5.1; CoarseGeometryOfGroupsDictionary §§1.5, 3.2, 4.3;
GeometricTopology §7.1; FuchsianOrbifolds §2.3; Mathlib `UpperHalfPlane`, `SimpleGraph.end`,
`OnePoint`, `onePointEquivSphereOfFinrankEq`; Tau Ceti `TauCeti.UpperHalfSpace`,
`TauCeti.SurfaceGroup.Orientable`.

### Examples

`ℝ`, trees and free groups, `ℍⁿ`, closed hyperbolic manifolds, surface groups, `PSL(2, ℤ)`.

### Dependencies

Layer 3 and CoarseGeometryOfGroupsDictionary §3.2. 4.2 needs 4.1; 4.3 needs 4.1 and Layer 1; 4.4
needs 4.3; 4.5 needs 2.4, 4.1–4.4, 5.1, GeometricTopology §7.1 and FuchsianOrbifolds §2.3.

## Layer 5: hyperbolic groups

### 5.1 Hyperbolicity of groups

Prove:

- `isHyperbolicGroup_iff`: for every finite generating family `P` of `G`, `Group.IsHyperbolic G`
  iff `P.IsHyperbolicWith δ` for some `δ`; the Dictionary's §4.1 form (some finite generating set)
  is equivalent. Route: `(G, d_P)` and `X_P` are hyperbolic together (1.3, transfer); for finite `P,
  Q` the spaces `X_P` and `X_Q` are quasi-isometric geodesic spaces (1.3, Dictionary §1.4), so 3.3
  applies.
- hyperbolicity of groups is a quasi-isometry invariant; hence it passes to and from finite-index
  subgroups and across finite kernels (1.4);
- a group acting geometrically on a geodesic Gromov hyperbolic space `X` is hyperbolic, and a
  hyperbolic group acts geometrically on no geodesic space that is not hyperbolic: `X_P` and `X` are
  quasi-isometric (1.2, 1.3), and 3.3 applies (DK18, Observation 11.125).

**Checks.**

- `ℤ` and `ℤ²` are not quasi-isometric: `ℤ` is hyperbolic and `ℤ²` is not (Dictionary §4.1 Check).
- `ℤ` with the family `(1)` is `0`-hyperbolic, while for the family `(1, 2)` the base point `0` and
  the points `1, 3, 2` give `(1|3)_0 = (3|2)_0 = 1` and `(1|2)_0 = 1/2`, forcing `δ ≥ 1/2`: the
  constant depends on the family, its existence does not.

*Needs:* §§1.2, 1.3, 1.4, 3.3; CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1.

### 5.2 Dehn presentations and the linear isoperimetric inequality

For a presentation `P : Group.Presentation G ι` (Mathlib) define `IsDehnPresentation P`: every
nontrivial reduced word `w ∈ P.lift.ker` contains a subword `u` such that `u v⁻¹` is a cyclic
conjugate of a relator or its inverse for some word `v` with `|v| < |u|`. Define the *area* of
`w ∈ P.lift.ker` as the least `n` such that `w` is a product of `n` conjugates of relators and their
inverses. Prove:

- *Dehn presentations exist* (`exists_isDehnPresentation`; DK18, Lemma 11.150; BH III.Γ.2.6): for a
  `δ`-hyperbolic group with finite generating family `P` and Rips constant `δ`, the relators "all
  words of length at most `12δ` that represent `1`" (with `δ` replaced by `max δ 1`) form a finite
  Dehn presentation, which is DK18's constant;
- *linear isoperimetric inequality*: for a Dehn presentation, `area w ≤ |w|`; hence every hyperbolic
  group is finitely presented (`IsHyperbolicGroup.isFinitelyPresented`, Mathlib's
  `Group.IsFinitelyPresented`; DK18, Corollary 11.148) and satisfies a linear isoperimetric
  inequality for every finite presentation (DK18, Theorem 11.146, Corollary 11.149: changing the
  finite presentation changes area by a linear amount);
- for an integer `k > 8δ`, a nonempty word all of whose subwords of length at most `k + 1` are
  geodesic represents a nontrivial element: its edge path in `X_P` (1.3) is a `k`-local geodesic,
  each subpath of length at most `k` lying in the path of such a subword, and 3.4 applies (`δ` is a
  Rips constant of `X_P`). For the least such `k` this gives a Dehn presentation whose relators are
  the words of length at most `2k + 1 ≤ 16δ + 3` representing `1`; the constant `12δ` of the first
  item is DK18's, from the `k = 6δ` form of 3.4;
- *the converse: linear isoperimetry gives hyperbolicity* (BH III.H.2.9; DK18, Theorem 11.181, for
  coarsely simply connected geodesic spaces with subquadratic isoperimetric function): for all
  `K ≥ 0` and `M ≥ 1` there is `δ` such that, for every connected graph `Γ` in which each closed
  edge path of length `ℓ` is, up to inserting and deleting backtracking pairs of edges, a product of
  at most `K ℓ` paths `p r p⁻¹` with `r` a closed edge path of length at most `M`, the vertex set of
  `Γ` with its graph metric satisfies Gromov's inequality with constant `δ`. In particular
  (`exists_isHyperbolicWithGenerators_of_area_le`), for natural numbers `K` and `M`, a group with a
  presentation on finitely many generators whose relators have length at most `M` and whose area
  satisfies `area w ≤ K |w|` is hyperbolic, the word metric of its generators satisfying Gromov's
  inequality with a constant depending only on `K` and `M`.

**Checks.**

- The free group on its basis with no relators is Dehn, vacuously; `⟨a | a²⟩` is a Dehn presentation
  of `ℤ/2`.
- `⟨a, b | aba⁻¹b⁻¹⟩` is not Dehn: `aⁿbⁿa⁻ⁿb⁻ⁿ` has area `n²`.

*Needs:* §§1.3, 3.4, 5.1; CoarseGeometryOfGroupsDictionary §3.1; Mathlib `Group.Presentation`,
`Group.IsFinitelyPresented`, `FreeGroup.reduce`, `FreeGroup.norm`, `SimpleGraph.Walk`,
`SimpleGraph.dist`.

### 5.3 The word and conjugacy problems

For a finite generating family `P : Group.Generators G (Fin n)` of a hyperbolic group prove:

- *word problem* (`computablePred_wordProd_eq_one`): the predicate `w ↦ P.wordProd w = 1` on
  `List (Fin n × Bool)` is `ComputablePred`; route: Dehn's algorithm for a Dehn presentation from
  5.2, which terminates since each step shortens the word;
- *conjugacy problem* (`computablePred_isConj`): the predicate `(u, v) ↦ IsConj (P.wordProd u)
  (P.wordProd v)` is `ComputablePred`; route: if `u, v` are conjugate, some conjugator has length
  bounded by a computable function of `|u| + |v|` and `δ` (BH III.Γ.2.11 for cyclically geodesic
  words; DK18, Theorem 11.213).

Computability is Mathlib's (`ComputablePred` with `Primcodable (List (Fin n × Bool))`); the
algorithms take `δ` and the finite Dehn presentation as data, which exist by 5.2.

**Checks.**

- In the free group the conjugacy algorithm is cyclic reduction followed by comparison of cyclic
  permutations (FreeGroupsAndLimitGroups §1.1).

*Needs:* §5.2; FreeGroupsAndLimitGroups §1.1; Mathlib `ComputablePred`, `Primcodable`, `IsConj`.

### 5.4 The Rips complex and finiteness properties

For a finite generating family `P` and `d ≥ 0`, the *Rips complex* of `G` at scale `d` is Tau Ceti's
`TauCeti.ripsComplex (fun g : WordMetric P => g) (d / 2)`, taken on the word-metric synonym
`WordMetric P` of `G` (Conventions): its faces are the nonempty finite sets of diameter at most `d`
for `d_P`. It contains every singleton, so `PreAbstractSimplicialComplex.toAbstractSimplicialComplex`
makes it an abstract
simplicial complex `R_d`, with geometric realization `AbstractSimplicialComplex.Realization R_d` and
the CW structure `AbstractSimplicialComplex.realizationCWComplex` (for a linear order on `G`, used
only to enumerate vertices of cells). `G` acts on `R_d` by left multiplication, simplicially. Prove:

- faces of `R_d` have at most `|B(1, d)|` elements; the stabilizer of a face `σ` is finite (it is
  contained in `σ σ⁻¹`, translating any vertex of `σ` to `1`) and acts on `σ` by permutations; there
  are finitely many orbits of faces;
- *the cone lemma* (BH III.Γ.3.23; DK18, Theorem 11.211): if `X_P` (1.3) is Rips `δ`-hyperbolic and
  `d ≥ 4δ + 2`, the realization of every finite subcomplex `K` of `R_d` is null-homotopic in the
  realization of a finite subcomplex. Route: if a vertex `x` of `K` farthest from `1` has `|x|_P >
  d/2`, the vertex `x'` at distance `⌊d/2⌋` from `x` on a geodesic to `1` is within `d` of `x` and
  of every vertex of `K` adjacent to `x`, so the cone from `x'` on the closed star of `x` in `K`
  deforms `K` onto a subcomplex with fewer vertices at that distance; by induction `K` deforms into
  the full simplex on `B(1, d/2)`, a cone;
- *contractibility*: the realization of `R_d` is contractible (`ContractibleSpace`) for such `d`.
  Every compact subset of the realization lies in a finite subcomplex, so by the cone lemma the
  realization is weakly contractible; the map to a point is a weak homotopy equivalence between
  spaces of CW type (`TauCeti.CWType`, from `realizationCWComplex`), and Tau Ceti's Whitehead
  theorem `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv` makes it a homotopy equivalence;
- *finiteness.* The cellular chain complex of the realization is a resolution of `ℤ` of length at
  most `|B(1, d)| − 1` whose terms are finite sums of modules `ℤ[G] ⊗_{ℤ[G_σ]} ℤ_χ`, induced from
  the finite stabilizer `G_σ` of a face with the orientation character `χ` of its action on `σ`.
  Over `ℚ` these induced modules are projective, `|G_σ|` being invertible, so `G` is of type `FP`
  over `ℚ`. Over `ℤ`, a group with a finite-dimensional contractible `G`-CW complex with finite
  stabilizers and finitely many cells in each dimension is of type `FP_∞`
  (`isOfTypeFPn_top_of_isHyperbolicGroup`: FinitenessAndDualityOfGroups §1.2, Tau Ceti
  `TauCeti.IsOfTypeFPn ℤ G ⊤`; Brown, *Finiteness properties of groups*, Proposition 1.1, for the
  cellular chains; DK18, Theorem 11.211 gives type `F_∞`). A torsion-free hyperbolic group acts
  freely, so it is of type `FL` over every commutative ring (`isOfTypeFL_of_isMulTorsionFree`, Tau
  Ceti `TauCeti.IsOfTypeFL`), with `cd_ℤ G ≤ |B(1, d)| − 1`; a virtually torsion-free hyperbolic
  group has finite virtual cohomological dimension (FinitenessAndDualityOfGroups §§1.6, 4.1);
- *Euler characteristics.* A virtually torsion-free hyperbolic group has finite homological type
  (FinitenessAndDualityOfGroups §4.4: its torsion-free subgroups of finite index are of type `FL`),
  so its Euler characteristic `χ(G)` of FinitenessAndDualityOfGroups §8.4 is `χ_ℚ(H)/[G : H]` for
  every torsion-free subgroup `H` of finite index; for a closed orientable surface group of genus
  `g` it is `2 − 2g`.

**Checks.**

- For `ℤ` with the family `(1)` and `d = 1`, `R_1` is the line with vertices `ℤ`, contractible.
- For `ℤ²` with the standard basis and `d = 1` (`ℤ²` is not hyperbolic), `R_1` is the square grid
  with no `2`-simplices, and its realization has nontrivial `H₁`.
- For a finite group and `d ≥ diam G`, `R_d` is the full simplex on `G`.
- In `ℤ/2 = ⟨s⟩`, the face `{1, s}` is stabilized by `s`, which swaps its two vertices: the
  orientation character is nontrivial, and the chain module is `ℤ[G] ⊗_{ℤ[G_σ]} ℤ_χ`, not a
  permutation module.

*Needs:* §§1.3, 5.1; FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4, 8.4; Tau Ceti
`TauCeti.ripsComplex`, `TauCeti.IsOfTypeFPn`, `TauCeti.IsOfTypeFL`,
`AbstractSimplicialComplex.Realization`, `AbstractSimplicialComplex.realizationCWComplex`,
`TauCeti.CWType`, `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`; Mathlib
`PreAbstractSimplicialComplex.toAbstractSimplicialComplex`, `ContractibleSpace`.

### 5.5 Finite subgroups

Prove for a hyperbolic group `G` (DK18, Theorem 11.212; BH III.Γ.3.2):

- every finite subgroup `F` is conjugate into the ball `B(1, 4δ + 2)` (Rips constant, finite family
  `P`): route through quasi-centres, the set of points minimizing the radius of the orbit `F · 1`,
  which has diameter at most `4δ + 2` (BH III.Γ.3.3) and is `F`-invariant;
- hence `G` has finitely many conjugacy classes of finite subgroups, and the orders of finite
  subgroups are bounded (`∃ N, ∀ F finite, Nat.card F ≤ N`); in particular every torsion subgroup is
  of bounded exponent.

**Checks.**

- In `ℤ/2 ∗ ℤ/2` there are two conjugacy classes of nontrivial finite subgroups.
- An infinite direct sum of copies of `ℤ/2` has infinitely many conjugacy classes of finite
  subgroups and is not hyperbolic (not finitely generated).

*Needs:* §§2.1, 5.1; CoarseGeometryOfGroupsDictionary §1.4; Mathlib `Subgroup`, `IsConj`.

### Examples

Free groups, `ℤ/2 ∗ ℤ/2`, `ℤ × ℤ/2`, surface groups, `ℤ²` as a non-example.

### Dependencies

Layers 1–4. 5.2 needs 1.3, 3.4 and 5.1; 5.3 needs 5.2; 5.4 needs 1.3, 5.1 and
FinitenessAndDualityOfGroups Layers 1, 4 and 8; 5.5 needs 5.1.

## Layer 6: elements and elementary subgroups

`G` is a hyperbolic group with a finite generating family `P`; geometric statements are applied to
`X_P` (1.3).

### 6.1 Elements of infinite order

Define the stable translation length `τ(g) = lim |gⁿ|_P / n` (the limit exists by subadditivity,
Mathlib `Subadditive.lim`). Prove:

- `τ(g) > 0` iff `g` has infinite order; the map `n ↦ gⁿ` is then a quasi-isometric embedding `ℤ →
  (G, d_P)`, so `⟨g⟩` is undistorted and quasiconvex (BH III.Γ.3.10, 3.15, as cited in DK18, Remark
  11.128);
- `τ` takes rational values with bounded denominator (Gromov, 8.5.S; BH III.Γ.3.17) and is
  conjugation invariant;
- an element of infinite order is loxodromic for the action on `∂G` (Dictionary `IsLoxodromic`): it
  fixes exactly the two points `g^{±∞} = lim g^{±n}`, and `gⁿ ξ → g^{+∞}` uniformly on compact
  subsets of `∂G ∖ {g^{−∞}}` (north–south dynamics); an element of finite order is not loxodromic;
- `Λ⟨g⟩ = {g^{+∞}, g^{−∞}}`, and two elements of infinite order have equal or disjoint fixed-point
  pairs;
- *two-point boundaries.* `|∂G| = 2` iff `G` is virtually infinite cyclic. Route: if `|∂G| = 2`,
  `X_P` lies within finite Hausdorff distance of a geodesic line joining the two boundary points
  (DK18, proof of Lemma 11.130); `G` is infinite, so has an element `g` of infinite order (4.4), and
  `τ(g) > 0` makes the orbit `⟨g⟩ · 1` coarsely dense in that line, so `⟨g⟩` has finite index.
  Conversely, a virtually infinite cyclic group is quasi-isometric to `ℤ` (1.4), whose boundary has
  two points (4.3).

**Checks.**

- In the free group on `a, b`, `τ(ab) = 2` and `τ(aba⁻¹) = 1`, agreeing with the translation length
  on the Cayley tree (FreeGroupsAndLimitGroups §4.6 Check).
- In `BS(1, 2)` the element `a` has infinite order and `τ(a) = 0`, so `BS(1, 2)` is not hyperbolic.
- The infinite dihedral group has two boundary points and is virtually `ℤ`.

*Needs:* §§1.3, 1.4, 3.2, 4.1, 4.3, 4.4, 5.1; CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2;
FreeGroupsAndLimitGroups §4.6; Mathlib `Subadditive`, `orderOf`, `Group.IsVirtuallyCyclic`.

### 6.2 Centralizers and abelian subgroups

Prove (BH III.Γ §3):

- for `g` of infinite order, `⟨g⟩` has finite index in `Subgroup.centralizer {g}`, which is
  virtually infinite cyclic;
- `G` has no subgroup isomorphic to `Multiplicative (ℤ × ℤ)` (DK18, item 2 of the list after Problem
  11.127, citing BH).

Route for the first item: a commuting `h` moves the quasi-geodesic line `n ↦ gⁿ` to one at bounded
distance, so by the Morse lemma `h` lies within `R(δ, g)` of `⟨g⟩`; there are finitely many cosets
meeting a ball. The second follows: in `ℤ² = ⟨g, h⟩` the centralizer of `g` would contain `ℤ²`,
which is not virtually cyclic.

**Checks.**

- In a free group the centralizer of `g ≠ 1` is the infinite cyclic group of its maximal root
  (FreeGroupsAndLimitGroups §1.6), and `⟨g⟩` has index the exponent of `g` over its root.
- The integral Heisenberg group contains `ℤ²` and is not hyperbolic.

*Needs:* §§3.2, 6.1; FreeGroupsAndLimitGroups §1.6; Mathlib `Subgroup.centralizer`,
`Group.IsVirtuallyCyclic`.

### 6.3 Maximal elementary subgroups

For `g` of infinite order define `E(g)` as the stabilizer of the pair `{g^{+∞}, g^{−∞}} ⊆ ∂G`.
Prove:

- `E(g) = {h : ∃ n ≠ 0, h gⁿ h⁻¹ = g^{±n}}` (Ol'shanskii, Lemma 1.16); `E(g)` is virtually infinite
  cyclic, contains every virtually cyclic subgroup containing `g`, and is the commensurator of `⟨g⟩`
  in `G`;
- *almost malnormality*: for `h ∉ E(g)`, `E(g) ∩ h E(g) h⁻¹` is finite;
- `E(g)` is quasiconvex; its finite subgroups are bounded by 5.5;
- *conjugate powers*: if `x gᵐ x⁻¹ = gⁿ` with `m, n ≠ 0`, then `|m| = |n|` and `x ∈ E(g)`; route:
  `x` maps the fixed pair of `gᵐ` to that of `gⁿ`, which are both `{g^{±∞}}` (6.1), and conjugation
  preserves `τ`, so `|m| τ(g) = |n| τ(g)`;
- an infinite cyclic normal subgroup `⟨g⟩` has finite index: `G` normalizes `⟨g⟩`, so `G = E(g)`.

**Checks.**

- In `FreeGroup (Fin 2)`, `E(a²) = ⟨a⟩`, malnormal.
- In `ℤ × ℤ/2`, `E((1, 0))` is the whole group.
- In `BS(1, 2)`, `t a t⁻¹ = a²` with `|1| ≠ |2|`, another witness that `BS(1, 2)` is not hyperbolic.
- In the infinite dihedral group `⟨r, s | s² = 1, s r s⁻¹ = r⁻¹⟩`, `s rᵐ s⁻¹ = r⁻ᵐ`: the conjugate
  power may be inverted, so `m = n` cannot replace `|m| = |n|`.

*Needs:* §§4.4, 5.5, 6.1, 6.2; Mathlib `MulAction.stabilizer`,
`Subgroup.Commensurable.commensurator`, `Group.IsVirtuallyCyclic`.

### 6.4 Ping-pong of loxodromics

Prove:

- *independent loxodromics.* If `g, h` have infinite order and disjoint fixed-point pairs, there is
  `N` with `⟨g^N, h^N⟩` free of rank two and quasiconvex; route: north–south dynamics (6.1) and Tau
  Ceti's ping-pong lemma `FreeGroup.injective_lift_of_ping_pong_pair` on `∂G`,
  quasiconvexity by 3.4 applied to the reduced words in `X_P`;
- a non-elementary hyperbolic group contains independent loxodromics: for `g` of infinite order
  (4.4) and `h ∉ E(g)` (which exists as `E(g)` is virtually cyclic and `G` is not), `g` and `h g
  h⁻¹` have disjoint fixed-point pairs (6.1, 6.3); the pairs of fixed points of loxodromics are
  dense in `∂G × ∂G`;
- a non-elementary hyperbolic group, as a discrete group, is not amenable (Tau Ceti
  `TauCeti.not_amenable_of_injective_freeGroup`).

**Checks.**

- `ℤ × ℤ/2` is elementary: every pair of infinite-order elements has the same fixed points.
- In `FreeGroup (Fin 2)`, `a` and `b` are independent with `N = 1`; `a` and `a²` are not
  independent.

*Needs:* §§3.4, 4.4, 6.1, 6.3; Tau Ceti `FreeGroup.injective_lift_of_ping_pong_pair`,
`TauCeti.not_amenable_of_injective_freeGroup`; Mathlib `FreeGroup`, `Group.IsVirtuallyCyclic`.

### Examples

Free groups, `ℤ × ℤ/2`, the infinite dihedral group, `BS(1, 2)` and the Heisenberg group as
non-examples.

### Dependencies

Layers 1–5. 6.2 needs 6.1; 6.3 needs 4.4, 5.5, 6.1 and 6.2; 6.4 needs 6.1 and 6.3.

## Layer 7: convergence dynamics, the Tits alternative and Bowditch's characterization

### 7.1 The action on the boundary is a uniform convergence action

Define `IsUniformConvergenceAction G Y`: `IsConvergenceAction G Y` (Dictionary §5.1) and the action
on `distinctTriples G Y` is cocompact (Dictionary §2.1, `IsCocompactAction`) (DK18, Definition
11.131). Prove:

- *Freden, Tukia* (DK18, Theorem 11.132): for a proper geodesic hyperbolic space `X` with `|∂X| ≥ 3`
  and a geometric action of `G` on `X`, the induced action on `∂X` is a uniform convergence action.
  Route: the coarse centre map from distinct triples to `X` (DK18, Corollary 11.89: the centroids
  of an ideal triangle form a set of diameter at most `60δ`, for a Rips constant `δ`) is equivariant
  and proper with bounded fibres.
- *The converse, under a centroid hypothesis* (DK18, second half of the proof of Theorem 11.132,
  whose statement omits the hypothesis that the second Check below shows is needed; DK18, Theorem
  11.135, is the forward direction for quasi-actions under it): if the isometric action of `G` on
  `X` induces a uniform convergence action on `∂X`, and every point of `X` lies within a fixed
  distance `D` of a centroid of some ideal triangle, then the action on `X` is geometric.
- Hence a non-elementary hyperbolic group acts on `∂G` as a uniform convergence group, with finite
  kernel (DK18, Corollary 11.133; 4.4, applied to `X_P`), and every point of `∂G` is conical
  (Dictionary §5.2) for this action.
- The convergence property (Dictionary `HasConvergenceProperty`) holds for the action of every
  hyperbolic group on `∂G`, with collapsing pairs `(lim gₙ⁻¹, lim gₙ)` (Freden). More generally, a
  properly discontinuous isometric action on a proper geodesic hyperbolic space whose boundary has
  at least three points induces a convergence action on the boundary (Tukia, Freden); that is
  RelativelyHyperbolicGroupsAndDehnFilling §4.1 (proper actions induce convergence actions), and is
  not restated here.

**Checks.**

- The free group acting on its boundary: Dictionary §5.4 Check shows every point conical by hand;
  here it follows from the theorem.
- The centroid hypothesis is needed for the converse: let `X` be three copies of `[0, ∞)` glued at
  `0`, with `|∂X| = 3`, and let the trivial group act. Its action on `∂X` is a convergence action
  (there are no sequences of distinct elements) and is cocompact on the six distinct triples, but
  `X` is unbounded, so the action on `X` is not cobounded; points far out on a ray are far from the
  single centroid `0`.

*Needs:* §§1.3, 4.1, 4.3, 4.4; CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2.

### 7.2 Infinite subgroups and the Tits alternative

For a hyperbolic group `G` and `H ≤ G`, prove:

- *Tukia's trichotomy* for the convergence action of `H` on `∂G` (Tukia 1994, §2; Bowditch 1999,
  §2): an infinite `H` either contains a loxodromic element, or fixes a unique point of `∂G` and
  contains no loxodromic (`H` is *parabolic*);
- *no parabolics.* An infinite subgroup of `G` is not parabolic: its fixed point `ξ` would be
  conical for the action of `G` (7.1), and a conical point is not the fixed point of a parabolic
  subgroup (Bowditch 2012, Proposition 6.1, whose proof uses only the convergence property). Hence
  every infinite subgroup of `G` contains an element of infinite order, and every torsion subgroup
  is finite (Ghys–de la Harpe, Chapitre 8, Corollaire 36);
- *the Tits alternative.* Every subgroup `H ≤ G` is finite, or virtually infinite cyclic, or
  contains `FreeGroup (Fin 2)` (Gromov 8.2.F; DK18, item 4 of the list after Problem 11.127, citing
  BH). Route: if `H` is infinite it contains `g` of infinite order; if `H ≤ E(g)` it is virtually
  infinite cyclic (6.3), and otherwise some `h ∈ H ∖ E(g)` makes `g, h g h⁻¹` independent
  loxodromics in `H` (6.3, 6.4);
- abelian, solvable and amenable subgroups of `G` are finite or virtually infinite cyclic (Tau Ceti
  `TauCeti.not_amenable_of_injective_freeGroup`; DK18, items 3 and 4 of the list after Problem
  11.127);
- a product `A × B` of two infinite finitely generated groups is not hyperbolic: `A` contains an
  element `a` of infinite order and `B` an element `b` of infinite order, and `⟨a, b⟩ ≅ ℤ²`
  contradicts 6.2.

**Checks.**

- In `PSL(2, ℤ) ≅ ℤ/2 ∗ ℤ/3` the squares of the images of `[[1, 2], [0, 1]]` and `[[1, 0], [2, 1]]`
  generate a free group (Mathlib's `Matrix.SpecialLinearGroup` and the classical ping-pong).
- `ℤ × ℤ/2` is hyperbolic: the hypothesis that both factors are infinite is needed.
- `PSL(2, ℤ)` acting on `ℝ ∪ {∞}` has the parabolic subgroup generated by `z ↦ z + 1`, fixing `∞`;
  this action is not that of a hyperbolic group on its boundary (7.6 Check).

*Needs:* §§4.4, 6.1–6.4, 7.1; CoarseGeometryOfGroupsDictionary §§5.1, 5.2; Tau Ceti
`TauCeti.not_amenable_of_injective_freeGroup`; Mathlib `FreeGroup`, `IsSolvable`,
`Group.IsVirtuallyCyclic`.

### 7.3 Limit sets of subgroups

For `H ≤ G` hyperbolic, prove:

- `ΛH` (Dictionary `limitSet H (∂G)`) is the set of limits in `Ḡ` of sequences of pairwise distinct
  elements of `H`; `ΛH₀ = ΛH` for `H₀ ≤ H` of finite index, and `Λ(gHg⁻¹) = g ΛH`;
- `ΛH` is empty iff `H` is finite, has two points iff `H` is virtually infinite cyclic, and
  otherwise is perfect and infinite (7.2, 6.1, 6.4);
- *minimality.* If `|ΛH| ≥ 3`, `ΛH` is the unique minimal nonempty closed `H`-invariant subset of
  `∂G` (Coornaert, Theorem 5.1, as stated in Halder–Sardar, Lemma 3.10); route: `H` contains
  independent loxodromics (7.2), and the attracting fixed points of loxodromics of `H` are dense in
  `ΛH` by north–south dynamics;
- a point `ξ ∈ ∂G` is a *conical limit point* of `H` if some (equivalently every) geodesic ray in
  `X_P` to `ξ` has points within a bounded distance of infinitely many elements of `H`; this agrees
  with the Dictionary's dynamical conical points of §5.2 for the action of `H` on `∂G`.

**Checks.**

- `Λ⟨g⟩ = {g^{±∞}}` (6.1), and `{g^{+∞}}` is a closed `⟨g⟩`-invariant proper subset: minimality
  fails for virtually cyclic `H`, so `|ΛH| ≥ 3` is needed.
- For the normal closure `N` of `a` in `FreeGroup (Fin 2)`, `ΛN = ∂G` although `N` has infinite
  index; `N` is not finitely generated, hence not quasiconvex (8.1).

*Needs:* §§1.3, 4.1, 6.1, 6.4, 7.1, 7.2; CoarseGeometryOfGroupsDictionary §§5.1, 5.2.

### 7.4 Bowditch's characterization I: annulus systems

In 7.4–7.6, `Y` is a perfect compact metrizable space with more than one point and `G` acts
faithfully on `Y` as a uniform convergence group (Bowditch 1998). Prove:

- an *annulus* is an ordered pair `A = (A⁻, A⁺)` of disjoint closed subsets of `Y` whose union is
  not `Y`, with `−A = (A⁺, A⁻)`; `G` acts on annuli. Write `A < B` when `Y = int A⁺ ∪ int B⁻`, and,
  for a set `𝒜` of annuli and closed `K, L ⊆ Y`, let `(K | L) ∈ ℕ ∪ {∞}` be the largest `n` with
  `A₁ < ⋯ < Aₙ` in `𝒜`, `K ⊆ int A₁⁻` and `L ⊆ int Aₙ⁺`, and `(x y | z w) = ({x, y} | {z, w})`.
  Using cocompactness on `distinctTriples`, construct a symmetric `G`-invariant *annulus system* `𝒜`
  with finitely many `G`-orbits such that for every closed `K ⊆ Y` and `x ∉ K` some `A ∈ 𝒜` has
  `K ⊆ int A⁻` and `x ∈ int A⁺` (Bowditch 1998, §7, Lemma 7.6);
- for this system, `(x y | z w)` is finite when `x ≠ y` and `z ≠ w`; there is `k` such that no four
  points have both `(x z | y w) > k` and `(x w | y z) > k`; and `(x | y z) = ∞` for distinct
  `x, y, z` (Bowditch 1998, §6, axioms (A1)–(A3), which §7, Lemmas 7.3, 7.4 and 7.6, prove for
  convergence actions).

**Checks.**

- For the free group of rank two acting on its Cantor set of ends, the annuli `(U, V)`, with `U` and
  `V` the sets of ends beyond two distinct edges at a common vertex of the Cayley tree, form a
  symmetric invariant system with twelve `G`-orbits, one for each ordered pair of edges at `1`.
  There `(x y | z w)` is one less than the distance between the geodesics `(x, y)` and `(z, w)` when
  they are disjoint and `0` when they meet, and `(x | y z) = ∞` through the vertices of the ray
  towards `x`.
- A cylinder set of reduced words and its complement do not form an annulus: their union is all of
  `Y`.

*Needs:* §7.1; CoarseGeometryOfGroupsDictionary §§2.1, 5.1; Mathlib
`TopologicalSpace.MetrizableSpace`, `PerfectSpace`.

### 7.5 Bowditch's characterization II: a hyperbolic quasimetric

With 7.4's setting, prove (Bowditch 1998, §§3–6):

- the crossratio `(x y | z w)` of 7.4 is a *hyperbolic crossratio*: it satisfies Bowditch's axioms
  (symmetry, a coarse triangle inequality, and the four-point condition up to a constant);
- for distinct triples `s = (s₁, s₂, s₃)` and `t = (t₁, t₂, t₃)` let `ρ(s, t)` be the largest
  crossratio `(sᵢsⱼ | t_k t_l)` with `i ≠ j` and `k ≠ l`; `ρ` is a hyperbolic path quasimetric on
  `distinctTriples G Y` (Bowditch 1998, Proposition 4.2, Lemma 4.3 and Proposition 6.5). For `r`
  large in terms of its quasimetric constant, the graph `Γ` with vertex set `distinctTriples G Y`,
  two triples adjacent when `ρ(s, t) ≤ r` (Bowditch's graph `G_r(Q)` of §3), is connected, the
  identity is a quasi-isometry from `ρ` to the path metric of `Γ`, and that path metric is Gromov
  hyperbolic.

**Checks.**

- For the free group acting on its ends, `Γ` is quasi-isometric to the Cayley tree, a triple going
  to its centre.

*Needs:* §§2.4, 7.4; CoarseGeometryOfGroupsDictionary §§3.1, 3.3.

### 7.6 Bowditch's characterization III: the group is hyperbolic

Prove `isHyperbolicGroup_of_isUniformConvergenceAction` (Bowditch 1998, Theorem 0.1; DK18, Theorem
11.134): with 7.4's setting, `G` is hyperbolic and there is a `G`-equivariant homeomorphism
`Y ≃ₜ ∂G`. Route: `G` acts on the graph `Γ` of 7.5 by graph automorphisms, properly (convergence)
and cocompactly (uniformity), so `G` is finitely generated and quasi-isometric to `Γ` (1.2, `Γ`
being geodesic) and hyperbolic (3.3, 5.1); the map sending a triple to its points identifies `∂Γ`
with `Y`, and 4.3 gives `Y ≃ₜ ∂G`. With 7.1 this gives the characterization: a group is
non-elementary hyperbolic iff it acts on some perfect compact metrizable space with more than one
point as a uniform convergence group with finite kernel.

**Checks.**

- `PSL(2, ℤ)` acting on `ℝ ∪ {∞}` is a convergence action that is not uniform: `ℝ ∪ {∞}` is a
  circle, while `∂PSL(2, ℤ)` is a Cantor set (4.5), so the conclusion fails.

*Needs:* §§1.2, 3.3, 4.3, 5.1, 7.1, 7.5; CoarseGeometryOfGroupsDictionary §§2.1, 5.1.

### Examples

Free groups and surface groups acting on their boundaries; `PSL(2, ℤ)` on the circle; products as
non-examples.

### Dependencies

Layers 4 and 6. 7.1 needs 4.1–4.4; 7.2 needs 6.1–6.4 and 7.1; 7.3 needs 7.2; 7.4 needs 7.1; 7.5
needs 7.4; 7.6 needs 7.5.

## Layer 8: quasiconvex subgroups

`G` is a hyperbolic group with finite generating family `P`; quasiconvex subgroups are the
Dictionary's `IsQuasiconvex P H K`.

### 8.1 Quasiconvexity, undistortedness and independence of generators

Prove (DK18, Theorems 11.49, 11.50 and Remark 11.128; BH III.Γ §3; Halder–Sardar, Proposition 4.1):

- for `H ≤ G` the following are equivalent: `H` is quasiconvex for `P`; `H` is quasiconvex for every
  finite generating family; `H` is a quasiconvex subset (2.3) of `X_P` (1.3); `H` is finitely
  generated and undistorted (1.5). Route: 3.3 applied to the inclusion of `X_T` into `X_P` for a
  finite generating family `T` of `H`, extended over edges by geodesics of `X_P`;
- quasiconvex subgroups are hyperbolic and finitely presented;
- finite subgroups, finite-index subgroups and cyclic subgroups are quasiconvex; a quasiconvex
  subgroup of a quasiconvex subgroup is quasiconvex; `H` is quasiconvex iff a finite-index subgroup
  of `H` is.

**Checks.**

- The normal closure `N` of `a` in `FreeGroup (Fin 2)` is the free group on the `bⁿ a b⁻ⁿ`, `n ∈ ℤ`,
  so is not finitely generated, hence not quasiconvex.

*Needs:* §§1.3, 1.5, 2.3, 3.3, 5.1, 6.1; CoarseGeometryOfGroupsDictionary §4.2.

### 8.2 Intersections and limit sets

Prove:

- intersections of finitely many quasiconvex subgroups are quasiconvex (GMRS, Lemma 2.7), and `Λ(H₁
  ∩ ⋯ ∩ Hₙ) = ΛH₁ ∩ ⋯ ∩ ΛHₙ` (GMRS, Lemma 2.6);
- for `H` quasiconvex, every geodesic line in `X_P` with both ends in `ΛH` lies within `D(δ, K)` of
  `H` (Halder–Sardar, Proposition 4.1(9), from BH III.H.1.7), every point of `ΛH` is a conical limit
  point of `H`, and `H ∪ ΛH` is closed in `Ḡ`;
- *quasiconvex subgroups act cocompactly on their limit sets*: for quasiconvex `H` with `|ΛH| ≥ 3`,
  `H` acts on `ΛH` as a uniform convergence group. Route: `H` acts geometrically on `X_T` for a
  finite generating family `T` of `H` (1.3); 7.1 applies to it, and the topological embedding `∂X_T
  → ∂X_P` extending the inclusion (4.3, 8.1) is `H`-equivariant with image `ΛH`;
- conversely (Swenson, main theorem), a finitely generated subgroup `H` such that every point of
  `ΛH` is a conical limit point of `H` is quasiconvex;
- `ΛH = ∂G` for quasiconvex `H` iff `H` has finite index (GMRS, Lemma 2.9 with `L = G`).

**Checks.**

- In `FreeGroup (Fin 2)`, `⟨a⟩ ∩ ⟨b⟩ = 1` and `Λ⟨a⟩ ∩ Λ⟨b⟩ = ∅`.
- The intersection statement for limit sets fails without quasiconvexity: for the normal closure `N`
  of `a` (8.1), `N ∩ ⟨b⟩ = 1` while `ΛN = ∂G` (7.3), so `ΛN ∩ Λ⟨b⟩ = Λ⟨b⟩ ≠ ∅ = Λ(N ∩ ⟨b⟩)`.

*Needs:* §§1.3, 4.3, 7.1, 7.3, 8.1; Mathlib `Subgroup.inf`.

### 8.3 Commensurators and limit-set stabilizers

Prove for an infinite quasiconvex `H`:

- if `H ≤ L ≤ G` and `ΛL = ΛH`, then `[L : H] < ∞` (GMRS, Lemma 2.9); in particular `H` has finite
  index in `Stab_G(ΛH)` and in its commensurator `Subgroup.Commensurable.commensurator H`, which
  equals `Stab_G(ΛH)` (Kapovich–Short; GMRS, Lemma 2.9 and the remark after it);
- `H` has finite index in its normalizer; an infinite normal quasiconvex subgroup has finite index;
- if `H` is *maximal in its limit set*, that is `H = Stab_G(ΛH)`, then `g ΛH ⊄ ΛH` for `g ∉ H`
  (GMRS, Lemma 2.10).

**Checks.**

- `⟨a²⟩` in `FreeGroup (Fin 2)` has commensurator `⟨a⟩`, of index `2` over it.

*Needs:* §§7.3, 8.2; Mathlib `Subgroup.Commensurable.commensurator`, `Subgroup.normalizer`,
`MulAction.stabilizer`; Tau Ceti `TauCeti/GroupTheory/Commensurable.lean`.

### 8.4 Nowhere density of limit sets

Prove (Halder–Sardar, Lemma 4.2 and Corollary 4.3): if `G` is non-elementary and `H` is quasiconvex
of infinite index, then `ΛH` is nowhere dense in `∂G`; for finitely many quasiconvex subgroups
`H₁, …, Hₘ` of infinite index and a finite `S ⊆ G`, `⋃_{g ∈ S, i} g ΛHᵢ` is nowhere dense, in
particular a proper subset of `∂G`. Route: if `H` is finite, `ΛH = ∅`; if `H` is virtually infinite
cyclic, `ΛH` has two points and `∂G` is perfect (4.4), so `ΛH` is nowhere dense. Otherwise
`|ΛH| ≥ 3`, and Halder–Sardar's argument applies, by minimality (7.3), north–south dynamics of a
loxodromic of `H` (6.1) and 8.2's last item; finite unions follow by Baire (Mathlib `BaireSpace`,
compact Hausdorff).

**Checks.**

- `⟨a⟩ ≤ FreeGroup (Fin 2)`: `Λ⟨a⟩` is two points of the Cantor set.

*Needs:* §§4.4, 6.1, 7.3, 8.2; Mathlib `BaireSpace`, `IsNowhereDense`.

### Examples

Cyclic and free-factor subgroups of free groups; the normal closure of a generator as a non-example.

### Dependencies

Layers 1–7. 8.2 needs 8.1; 8.3 and 8.4 need 8.2.

## Layer 9: height, width and malnormal cores

### 9.1 Height, width and almost malnormal collections

For `H ≤ G` (any group), elements `g₁, …, gₙ` are *essentially distinct* if the cosets `gᵢH` are
pairwise distinct. Define (GMRS, Definitions 0.1–0.3; AGM16, Definition 3.23, whose left-coset
convention is used):

- `height H : ℕ∞`: `0` if `H` is finite, otherwise the supremum of the `n` for which there
  are essentially distinct `g₁, …, gₙ` with `⋂ gᵢ H gᵢ⁻¹` infinite;
- `width H : ℕ∞`: `0` if `H` is finite, otherwise the supremum of the `n` for which there
  are essentially distinct `g₁, …, gₙ` with `gᵢ H gᵢ⁻¹ ∩ gⱼ H gⱼ⁻¹` infinite for all `i, j`;
- `IsAlmostMalnormal H`: `H ∩ gHg⁻¹` is finite for every `g ∉ H`; a finite family `(H₁, …, Hₘ)` is
  an *almost malnormal collection* if `Hᵢ ∩ g Hⱼ g⁻¹` is finite unless `i = j` and `g ∈ Hᵢ`.

Prove: height `≤` width; an infinite almost malnormal subgroup has height and width `1`; malnormal
(`TauCeti.IsTISubgroup`) implies almost malnormal; finite-index subgroups of `G` have finite height
and width; an infinite normal subgroup of infinite index has infinite height; for `G₀ ≤ G` of finite
index and `H₀ = H ∩ G₀`, the height of `H₀` in `G₀` is at most that of `H` in `G`, and if `H` is
malnormal, respectively almost malnormal, in `G`, then `H₀` is malnormal, respectively almost
malnormal, in `G₀` (AGM16, Lemma 3.24).

**Checks.**

- The essential-distinctness clause matters: without it the single conjugate `H` repeated `n` times
  would give every infinite subgroup infinite height.
- In `BS(1, 2)`, `⟨a⟩` has infinite height: any finitely many conjugates meet in an infinite group
  (GMRS, introduction).
- The normal closure `N` of `a` in `FreeGroup (Fin 2)` is infinite, normal and of infinite index, so
  it has infinite height: `N = bⁱ N b⁻ⁱ` for the essentially distinct `1, b, …, bⁿ⁻¹`.

*Needs:* Tau Ceti `TauCeti.IsTISubgroup`; Mathlib `Subgroup`, `ENat`.

### 9.2 Quasiconvex subgroups have finite width

Prove (GMRS):

- *double coset bound* (GMRS, Lemma 1.2): if `H` is `K`-quasiconvex in a `δ`-hyperbolic group and a
  shortest element of `HgH` has length `> 2K + 2δ`, then `H ∩ g⁻¹Hg` consists of elements of length
  `< 2K + 8δ + 2`, so is finite;
- *finite height* (GMRS, Theorem 2.2; Agol, Corollary A.33) and *finite width* (GMRS, Main Theorem)
  of quasiconvex subgroups of hyperbolic groups.

**Checks.**

- The normal closure of `a` in `FreeGroup (Fin 2)`, not quasiconvex (8.1), has infinite height (9.1
  Check): the quasiconvexity hypothesis is needed.

*Needs:* §§8.1, 8.2, 9.1.

### 9.3 Infinite intersections of conjugates

For `H` quasiconvex in hyperbolic `G` of height `n`, prove (AGM09, Lemma 3.4 and Corollary 3.5):
there are finitely many `H`-conjugacy classes of infinite subgroups `H ∩ g₂Hg₂⁻¹ ∩ ⋯ ∩ gⱼHgⱼ⁻¹` with
`j ≤ n` and `1, g₂, …, gⱼ` essentially distinct; each such intersection is quasiconvex (8.2) and,
being infinite, has finite index in its commensurator in `H` and in `G` (8.3).

**Checks.**

- For `H` almost malnormal and infinite, the only infinite such intersection up to `H`-conjugacy is
  `H` itself.
- The infiniteness hypothesis matters for the commensurator: the trivial intersection `H ∩ gHg⁻¹ =
  1` in `FreeGroup (Fin 2)` with `H = ⟨a⟩`, `g = b`, has commensurator `G`, of infinite index over
  it.

*Needs:* §§8.2, 8.3, 9.2.

### 9.4 The malnormal core and the induced peripheral structure

Define, for `H` quasiconvex in hyperbolic `G` (Agol, Definition A.5): the *malnormal core* `D` of
`H`, obtained by choosing one subgroup per `H`-conjugacy class of minimal infinite intersections of
9.3, replacing it by its commensurator in `H`, and discarding `H`-conjugate repetitions; and the
*induced peripheral structure* `P`, obtained by replacing each `D ∈ D` by its commensurator in `G`
and discarding `G`-conjugate repetitions. Prove:

- `D` and `P` are finite collections of quasiconvex subgroups of `H` and of `G`, and each element of
  `D` or `P` contains some infinite `H ∩ g₂Hg₂⁻¹ ∩ ⋯ ∩ gⱼHgⱼ⁻¹` with finite index (Agol, Remark A.6;
  9.3, 8.3);
- for torsion-free `G`, `D` is an almost malnormal collection in `H` and `P` an almost malnormal
  collection in `G` (9.1). Route: AGM09, proof of Proposition 3.12, through the minimality of the
  intersections chosen in the definition, 9.3 and 8.3;
- if `H` is almost malnormal and infinite, `D = (H)` and `P = (Comm_G H)`.

That `G` is hyperbolic relative to `P` and `H` relative to `D` is
RelativelyHyperbolicGroupsAndDehnFilling's (its relatively quasiconvex and induced peripheral
structure statements, AGM09 Proposition 3.12).

**Checks.**

- For `H = ⟨a⟩ ≤ FreeGroup (Fin 2)`, malnormal: `D = (⟨a⟩)`, `P = (⟨a⟩)`.
- For `H = ⟨a, b a b⁻¹⟩ ≤ FreeGroup (Fin 2)`, not almost malnormal (`H ∩ bHb⁻¹ ⊇ ⟨bab⁻¹⟩` is
  infinite): `D` consists of `⟨a⟩` and `⟨bab⁻¹⟩` up to `H`-conjugacy, and `P = (⟨a⟩)`.

*Needs:* §§8.3, 9.1, 9.3.

### Examples

Malnormal cyclic subgroups of free groups; `⟨a⟩ ≤ BS(1, 2)` as a non-example.

### Dependencies

Layer 8. 9.1 needs only Tau Ceti and Mathlib; 9.2 needs 9.1 and Layer 8; 9.3 needs 9.2; 9.4 needs
9.1 and 9.3.

## Layer 10: ping-pong and quasiconvex free products

`G` is hyperbolic with a finite generating family `P`, `δ` a Gromov-form constant.

### 10.1 Ping-pong for quasiconvex subgroups

Prove `gitik_ping_pong` (Gitik's ping-pong): for every `K` there is `C`, depending on `P`, `δ` and
`K`, with the following property. Let `A, B` be `K`-quasiconvex subgroups, `L = A ∩ B`, and let
`A₁ ≤ A`, `B₁ ≤ B` be subgroups with `A₁ ∩ B₁ = L` such that every element of `A₁` or of `B₁` of
length `|·|_P` at most `C` lies in `L`. Then the natural map `A₁ ∗_L B₁ → G` is injective: no
product of a nonempty sequence of elements taken alternately from `A₁ ∖ L` and `B₁ ∖ L` lies in
`L`. If moreover `A₁` and `B₁` are quasiconvex, so is the image `⟨A₁, B₁⟩` (Gitik, *Ping-pong on
negatively curved groups*, Theorem 1). Only `A` and `B` are assumed `K`-quasiconvex, and `C` is
chosen before `A₁` and `B₁`. Route: a reduced word in `A₁ ∗_L B₁`, written with shortest coset
representatives, traces in `X_P` (1.3) a broken geodesic whose pieces are longer than `C`; the
`K`-quasiconvexity of `A` and `B` bounds how long consecutive pieces fellow-travel, so the path is a
`k`-local quasi-geodesic with `k` growing with `C`; apply 3.4.

**Checks.**

- In `FreeGroup (Fin 2)`, `A = ⟨a⟩` and `B = ⟨b⟩` are `0`-quasiconvex with `L = 1`. For `n > C`,
  `A₁ = ⟨aⁿ⟩` and `B₁ = ⟨bⁿ⟩` have no nontrivial element of length at most `C`, and
  `⟨aⁿ, bⁿ⟩ ≅ A₁ ∗ B₁` is quasiconvex.
- Taking `A₁ = A` and `B₁ = B` gives nothing: a `K`-quasiconvex subgroup is generated by its
  elements of length at most `2K + 1` (CoarseGeometryOfGroupsDictionary §4.2), so for `C ≥ 2K + 1`
  the hypothesis then forces `A = B = L`.
- The length hypothesis is needed: in `ℤ` with the family `(1)`, `A = A₁ = 2ℤ` and `B = B₁ = 3ℤ` are
  `1`-quasiconvex with `L = 6ℤ`, and their only element of length at most `1` is `0`; but
  `A ∗_L B = ⟨x, y | x³ = y²⟩` is nonabelian and does not inject into `ℤ`. So `C ≥ 2` for this
  family whenever `K ≥ 1`.

*Needs:* §§3.4, 8.1, 8.2; Mathlib `Monoid.PushoutI`; FreeGroupsAndLimitGroups §4.5.

### 10.2 Free products of conjugates

Prove `exists_conj_free_product` (the ping-pong step in the proof of Agol's Lemma 4.1, for
torsion-free subgroups): let `G` be non-elementary hyperbolic, `H₀, H₁, …, Hₘ` torsion-free
quasiconvex subgroups of infinite index, and `F ⊆ G ∖ H₀` finite. Then there are `g₁, …, gₘ ∈ G`
such that `H = ⟨H₀, g₁H₁g₁⁻¹, …, gₘHₘgₘ⁻¹⟩` is quasiconvex, `F ∩ H = ∅`, and `H` is the free product
`H₀ ∗ g₁H₁g₁⁻¹ ∗ ⋯ ∗ gₘHₘgₘ⁻¹` (Mathlib `Monoid.CoprodI`). Proved here. `G` itself may have torsion.
Subgroups with torsion are not treated: the last two Checks show that the conclusion can then fail
whatever the conjugators.

Route. By 8.4 and 6.4 (density of fixed pairs) choose loxodromics `k₁, …, kₘ` one after another, the
fixed points of `kᵢ` outside `⋃ ΛHⱼ` and outside the orbit `H₀ · {kⱼ^{±∞} : j < i}`. The closure of
that orbit lies in the orbit together with `ΛH₀` (7.1, 7.3), so the closed set to be avoided is a
countable set together with the nowhere dense `⋃ ΛHⱼ`; it is nowhere dense, since a nonempty open
subset of the perfect compact metrizable space `∂G` (4.4) is uncountable. Each `E(kᵢ) ∩ Hⱼ` has
empty limit set (8.2, 6.3), so is finite (7.3), hence trivial as `Hⱼ` is torsion-free. Put
`gᵢ = kᵢⁿ`. A reduced word `h₀ (gᵢ x gᵢ⁻¹) h₁ ⋯` of the free product traces in `X_P` (1.3) a broken
geodesic in which translates of geodesics for `gᵢ` and `gᵢ⁻¹`, of length growing with `n` (6.1),
alternate with geodesics between elements of the `Hⱼ`. The Gromov products at its breaks are bounded
independently of `n`: nearest-point projections (2.3) to the quasiconvex `Hⱼ` of geodesics towards
`kᵢ^{±∞}` are bounded; the points `x kᵢ^{±∞}`, `x ∈ Hᵢ ∖ {1}`, stay uniformly away from `kᵢ^{±∞}`;
and at a break `kᵢ⁻ⁿ h kⱼⁿ` with `h ∈ H₀` (`h = 1` allowed when `i ≠ j`), the points `kᵢ^{±∞}` and
`h kⱼ^{±∞}` stay uniformly apart as `h` ranges over `H₀`, by the choice of the `kᵢ` when `i ≠ j` and
because `E(kᵢ) ∩ H₀ = 1` when `i = j`. For large `n`, 3.4 makes the path a uniform quasi-geodesic:
the word is not `1`, `H` is quasiconvex, and every element of `H ∖ H₀` is longer than every element
of `F`.

**Checks.**

- With `G = FreeGroup (Fin 2)`, `H₀ = ⟨a⟩`, `H₁ = ⟨a⟩`, `F = {b}`: `g₁ = b⁻³` gives `⟨a, b⁻³ a b³⟩ ≅
  ℤ ∗ ℤ`, quasiconvex, not containing `b`.
- Infinite index is needed: with `H₁ = G`, `H ⊇ g₁H₁g₁⁻¹ = G` meets every nonempty `F`.
- Torsion-freeness of the `Hᵢ` is needed: in `FreeGroup (Fin 2) × ℤ/2` with central involution `z`,
  `H₀ = 1`, `H₁ = ⟨a⟩ × ⟨z⟩` and `F = {z}` satisfy the other hypotheses, and `z = gzg⁻¹` lies in
  every conjugate `gH₁g⁻¹`.
- It is needed even when the conjugates meet trivially: in `FreeGroup (Fin 2) × (ℤ/2)²`, with
  `H₀ = ⟨a⟩ × ⟨z₁⟩` and `H₁ = ⟨b⟩ × ⟨z₂⟩`, `H₀ ∩ gH₁g⁻¹ = 1` for every `g`, while `z₁z₂` has order
  `2` in `G` and infinite order in `H₀ ∗ gH₁g⁻¹`.

*Needs:* §§1.3, 2.3, 3.4, 4.4, 6.1, 6.3, 6.4, 7.1, 7.3, 8.2, 8.4; Mathlib `Monoid.CoprodI`,
`IsMulTorsionFree`.

### Examples

Powers of generators in free groups; `ℤ/2 ∗ ℤ/3`.

### Dependencies

Layers 1–4 and 6–8. 10.1 and 10.2 do not use each other.

## Layer 11: combination theorems

Graphs of groups, their fundamental groups and Bass–Serre trees are FreeGroupsAndLimitGroups'
(§§4.1–4.10); amalgams and HNN extensions are Mathlib's `Monoid.PushoutI` and `HNNExtension`
(FreeGroupsAndLimitGroups §4.5).

### 11.1 Quasi-isometrically embedded vertex groups

Prove `isUndistorted_range_of_of_isUndistorted_edge` (AGM16, Lemma 3.20): if a finitely generated
group `G` is the fundamental group of a finite graph of groups whose edge groups are
quasi-isometrically embedded in `G` (in particular finitely generated), then the vertex groups are
finitely generated and quasi-isometrically embedded in `G`. Route: a geodesic word in `G` between
two points of a vertex group `A_v` follows a path in the Bass–Serre tree (FreeGroupsAndLimitGroups
§4.7) that leaves and returns to the vertex `v` through edge cosets; replace each excursion by a
quasi-geodesic in the edge group, of comparable length by the edge hypothesis. No hyperbolicity is
used.

**Checks.**

- In `BS(1, 2)` the edge group `⟨a⟩` is distorted, and the vertex group `⟨a⟩` is distorted too: the
  hypothesis on edge groups is needed.

*Needs:* §1.5; FreeGroupsAndLimitGroups §§4.1, 4.2, 4.7.

### 11.2 The tree of spaces of a graph of groups

Let `G` be the fundamental group of a finite graph of groups `𝔾` with finitely generated vertex
groups `A_v` and edge groups `C_e`, with finite generating families `P_v`, `P_e` and a maximal tree.
Let `P` be the generating family of `G` consisting of the `P_v` and the stable letters of the edges
outside the maximal tree. Prove, inside `X_P` (1.3):

- for each vertex `ṽ = gA_v` of the Bass–Serre tree `T` (FreeGroupsAndLimitGroups §4.7), the *vertex
  space* `X_ṽ`, the union of the edges of `X_P` with both ends in `gA_v` labelled by `P_v`, is a
  translate of `X_{P_v}` and is isometric to it for its path metric; for each edge `ẽ`, the *edge
  space* is the corresponding translate of the image of `C_e` in the two adjacent vertex spaces,
  joined across by the edges labelled by stable letters (or by nothing, for edges of the maximal
  tree, the two images being equal);
- the projection to `T` is defined on edges, a vertex `g` of `X_P` lying in the vertex spaces of
  several `gA_v`: an edge labelled by `P_v` with ends in `gA_v` goes to the vertex `ṽ`, and an edge
  labelled by a stable letter to the edge of `T` it crosses. It is `G`-equivariant, and the edges
  over `ṽ` are those of `X_ṽ`;
- *normal forms.* An edge path in `X_P` projects to a path in `T` (at a vertex `g` of `X_P` the
  images of consecutive edges are joined in the translate by `g` of the lift of the maximal tree),
  whose image contains the geodesic of `T` between the images of its first and last edges; a word in
  `P` is reduced in the sense of Britton (Mathlib `HNNExtension.NormalWord.ReducedWord`,
  Monoid.PushoutI normal forms; FreeGroupsAndLimitGroups §4.5) iff its projection has no
  backtracking.

This is the space on which Bestvina–Feighn's argument runs, built here from `X_P` and the Bass–Serre
tree; the general theory of graphs of spaces is CubicalHierarchiesAndCombination's and is not used.

**Checks.**

- For `ℤ = ℤ ∗_ℤ ℤ` with both inclusions the identity, `T` is a single edge with its two ends (the
  inclusions are onto), and `X_P` is `X_{(1)} ∪ X_{(1)}` glued along all vertices.
- For `ℤ² = ⟨a⟩ ∗_{⟨a⟩}` (HNN with trivial twisting), vertex spaces are the horizontal lines of the
  grid, and `T` is the line.

*Needs:* §1.3; FreeGroupsAndLimitGroups §§4.1, 4.2, 4.5, 4.7; Mathlib `Monoid.PushoutI`,
`HNNExtension`.

### 11.3 Hallways and the flaring condition

In 11.2's setting, a *hallway* of length `2m` is a sequence `σ_{−m}, …, σ_m` of geodesics of `X_P`,
each lying in an edge space `X_{ẽᵢ}` and a geodesic for the path metric of that edge space (a
translate of `X_{P_{eᵢ}}`), with the edges `ẽ_{−m}, …, ẽ_m` forming a path without backtracking in
`T` (the Britton-reduced condition), together with paths of length at most `ρ` joining corresponding
endpoints of `σᵢ` and `σᵢ₊₁` through the vertex space between them; the hallway is *`ρ`-thin*, and
the `σᵢ` are its *rungs*. Write `|σ|` for the length of `σ` in the path metric of its edge space.
Hallways are *`λ`-hyperbolic* if `λ |σ₀| ≤ max(|σ_{−m}|, |σ_m|)`. *Hallways flare* if there are
`λ > 1` and `m ≥ 1` such that for every `ρ` there is `H(ρ)` with every `ρ`-thin hallway of length
`2m` with `|σ₀| ≥ H(ρ)` `λ`-hyperbolic (Bestvina–Feighn 1992, §1, the annuli flare condition in
this form). Prove:

- the condition does not depend on the finite generating families, up to changing `λ, m, H`
  (Dictionary §1.4);
- *bounded rungs.* Let `e, e'` be oriented edges of `𝔾` with origin `v` (for an HNN extension, the
  edge and its reverse), whose edge groups have quasiconvex images `C, C'` in a hyperbolic `A_v`.
  Suppose that `C` is almost malnormal in `A_v` (9.1) if `e = e'`, and that `C ∩ aC'a⁻¹` is finite
  for every `a ∈ A_v` if `e ≠ e'`. Then consecutive rungs of a `ρ`-thin hallway lying over `e` and
  `e'` at a vertex space have length bounded in terms of `ρ`. Route: translate so that the first
  rung lies in `C`; the second lies in a coset `xC'`, with `x ∉ C` when `e = e'` (no backtracking),
  and the two fellow travel (3.2, 8.1). Points `c₁ ≠ c₂` of the first rung with `c₁y, c₂y ∈ xC'` for
  one short `y` give `c₁⁻¹c₂ ∈ c₁⁻¹(C ∩ xC'x⁻¹)c₁`, a finite subgroup of order bounded by 5.5, so a
  long rung has more points than the short `y` and these subgroups allow.

**Checks.**

- In `ℤ² = ⟨a⟩ ∗_{⟨a⟩}`, the hallway with rungs `σᵢ = [tⁱ, tⁱaⁿ]`, consecutive rungs joined at their
  endpoints by edges labelled `t`, is `1`-thin with `|σᵢ| = n` for every `i`: hallways do not flare.
- For an amalgam `A ∗ B` over the trivial group, every edge space is a point, so `|σ| = 0` and
  hallways flare vacuously.

*Needs:* §§3.2, 5.5, 8.1, 9.1, 11.2; CoarseGeometryOfGroupsDictionary §1.4.

### 11.4 The Bestvina–Feighn combination theorem

Prove the Bestvina–Feighn combination theorem (Bestvina–Feighn 1992, the main theorem, with the
1996 addendum): in 11.2's setting, if the vertex groups are hyperbolic, the edge groups are
quasi-isometrically embedded in the adjacent vertex groups, and hallways flare (11.3), then `G` is
hyperbolic. The proof is split into the following targets.

- *Quasiconvex edge spaces.* Each edge space is quasiconvex in each adjacent vertex space, with
  constants uniform over the finitely many orbits (8.1, 2.3).
- *Projections.* The nearest-point projection of one edge space to another within a vertex space is
  coarse Lipschitz, and two edge spaces at distance `≥ C` in a vertex space have bounded projections
  onto each other (2.3).
- *Quasi-geodesic piecewise paths.* For points `x, y ∈ X_P`, a path that is geodesic in each vertex
  space it crosses, crosses the edge spaces over the geodesic of `T` from a vertex space containing
  `x` to one containing `y` (11.2), and minimizes the time spent in edge spaces of length at least
  `H(ρ)`, is a uniform quasi-geodesic. Route: a long stretch near an edge space would give a thin
  hallway of length `2m` with long middle rung, which by flaring has a longer end, contradicting
  minimality.
- *Slim triangles.* Triangles of such quasi-geodesics are uniformly slim, by the tree-like
  decomposition along `T`, slimness in vertex spaces, and the previous item; so `X_P` is hyperbolic
  (3.3) and `G` is hyperbolic (5.1).

**Checks.**

- `ℤ² = ⟨a⟩ ∗_{⟨a⟩}` satisfies every hypothesis but flaring (11.3 Check), and is not hyperbolic.
- The free product `A ∗ B` of hyperbolic groups is hyperbolic: its hallways flare vacuously (11.3
  Check).

*Needs:* §§2.3, 3.3, 5.1, 8.1, 11.2, 11.3.

### 11.5 Corollaries of the combination theorem

Prove:

- *malnormal amalgams* (Bestvina–Feighn 1992, Corollary 7): if `A, B` are hyperbolic and `C` is
  quasiconvex in `A` and in `B` and malnormal in `A` or in `B`, hallways flare, so `A ∗_C B` is
  hyperbolic; with "almost malnormal" in place of "malnormal" the same holds (Kapovich 2001);
- *HNN*: if `C` and `tCt⁻¹` are quasiconvex in hyperbolic `A` and the pair is conjugately separated
  (`C ∩ a tCt⁻¹ a⁻¹` is finite for every `a ∈ A`, and `C ∩ aCa⁻¹` and `tCt⁻¹ ∩ a tCt⁻¹ a⁻¹` are
  finite for `a ∉ C`, respectively `a ∉ tCt⁻¹`), `A ∗_C` is hyperbolic;
- *acylindrical graphs of groups*: a finite graph of hyperbolic groups with quasiconvex edge groups
  whose action on the Bass–Serre tree is `k`-acylindrical (segments of length `> k` have finite
  stabilizer) has hyperbolic fundamental group (Kapovich 2001, from Bestvina–Feighn).

Route for each: thin hallways of length `2m`, `m > k`, have rungs lying near the stabilizer of a
segment of length `2m` of `T`, which is finite; so their middle rungs are bounded, and flaring holds
vacuously for `H(ρ)` large.

**Checks.**

- The double of the fundamental group of a closed orientable surface of genus `g ≥ 2` along a
  maximal cyclic subgroup (malnormal and quasiconvex, 6.3) is hyperbolic.
- The almost malnormality hypothesis cannot be dropped: in `ℤ ∗_{2ℤ} ℤ = ⟨a, b | a² = b²⟩`, the
  fundamental group of the Klein bottle, the edge group `⟨a²⟩` has finite index in each factor,
  hence is quasiconvex in both, and is almost malnormal in neither (`a` normalizes it); the group
  contains `ℤ² = ⟨a², ab⁻¹⟩` and is not hyperbolic (6.2).

*Needs:* §§6.3, 8.1, 9.1, 11.4; FreeGroupsAndLimitGroups §§4.7, 4.9.

### 11.6 Quasiconvexity of vertex and edge groups

Prove:

- (`exists_isQuasiconvex_base_iff_height_lt_top` for amalgams and
  `exists_isQuasiconvex_hnn_iff_height_lt_top` for HNN extensions; Mitra, *Height in splittings of
  hyperbolic groups*, Theorem 4.6) if `G` is hyperbolic and splits as `A ∗_C B` or `A ∗_C` with
  `A, B, C` hyperbolic and the inclusions of `C` quasi-isometric embeddings, then `C` is quasiconvex
  in `G` iff `C` has finite height in `G`;
- (Kapovich 2001; AGM16, Lemma 3.20 with 8.1) in the situations of 11.5, the edge groups have finite
  height (they are almost malnormal or acylindrically embedded), hence are quasiconvex in `G`, and
  the vertex groups are quasiconvex in `G` by 11.1 and 8.1.

**Checks.**

- The double of `FreeGroup (Fin 2) = ⟨a, b⟩` along `⟨a⟩` is free of rank three, and the edge group
  `⟨a⟩`, malnormal in each factor, has height `1` and is quasiconvex.
- `BS(1, 2) = ⟨a⟩ ∗_{⟨a⟩}` (the two inclusions `a ↦ a`, `a ↦ a²`) is not hyperbolic, and its edge
  group has infinite height (9.1 Check): the equivalence is stated only for hyperbolic `G`.

*Needs:* §§8.1, 9.1, 9.2, 11.1, 11.5.

### Examples

Free products of hyperbolic groups; doubles of surface groups along cyclic subgroups; `BS(1, 2)` and
`ℤ²` as non-examples.

### Dependencies

Layers 1, 2, 3, 5, 6, 8 and 9; FreeGroupsAndLimitGroups Layer 4. 11.2 needs 1.3; 11.3 needs 11.2;
11.4 needs 11.3; 11.5 needs 11.4; 11.6 needs 11.1 and 11.5.

## Downstream consumers

- **RelativelyHyperbolicGroupsAndDehnFilling**: convergence actions on boundaries (7.1), infinite
  subgroups and parabolics (7.2), limit sets and conical points (7.3), Bowditch's characterization
  (7.4–7.6) as the absolute case of Yaman's theorem, quasiconvex subgroups (Layer 8), height and the
  induced peripheral structure (9.2–9.4), local-to-global quasi-geodesics (3.4).
- **GeometricallyFiniteKleinianGroups**: the boundary and its examples (4.1–4.5), the hyperbolicity
  of `ℍⁿ` (2.4), the local-to-global principle with its dependence on constants (3.4) for the
  stability of convex cocompact representations and the quasi-Fuchsian criteria, limit sets of
  subgroups (7.3), quasiconvexity and its equivalences (8.1–8.4).
- **CubulatedHyperbolicGroupsAreVirtuallySpecial**: the Cayley graph and coarse geometry (1.2, 1.3,
  Layers 2–3), finite subgroups, centralizers and infinite subgroups (5.5, 6.2, 7.2), quasiconvex
  subgroups, height and the induced peripheral structure (Layers 8–9), free products of conjugates
  (10.2), and the corollaries of the combination theorem with the quasiconvexity of vertex and edge
  groups (11.5, 11.6).
- **CATZeroSpacesPartII**: the geometry of hyperbolic spaces (Layer 2), which its §11.3 (the flat
  plane theorem) uses, and the ray model of the boundary (4.1), to which its §12.3 adds the
  comparison of the cone topology with the Gromov topology.
- **CATZeroCubeComplexes**: quasiconvex subgroups (Layer 8) and the boundary (Layer 4) for Sageev's
  construction and the Bergeron–Wise criterion.
- **RightAngledArtinGroupsAndSpecialCubeComplexes**: quasiconvexity and height (Layers 8–9).
- **CubicalHierarchiesAndCombination**: combination theorems and quasiconvexity of vertex groups
  (Layer 11).
- **SurfaceSubgroupsOfHyperbolicThreeManifolds**: hyperbolic groups, quasiconvexity and boundaries
  as vocabulary with theorems (Layers 4–8).

## Scope and ownership

This roadmap owns the theorems about absolute Gromov hyperbolicity of spaces and groups: coarsely
geodesic spaces, the Švarc–Milnor lemma, the Cayley graph as a geodesic space, commensurable groups
and undistorted subgroups (Layer 1); thin triangles, polygons, tree approximation, quasiconvex sets,
projections and the basic examples, `ℍ` and `ℍⁿ` among them (Layer 2); taming, the Morse lemma,
quasi-isometry invariance and the local-to-global principle (Layer 3); compactness of the
bordification, the ray model, visual metrics, boundary extension of quasi-isometries, elements of
infinite order and examples of boundaries (Layer 4); independence of generators, Dehn presentations,
the word and conjugacy problems, the Rips complex and finite subgroups (Layer 5); translation
length, two-point boundaries, centralizers, `E(g)` and ping-pong of loxodromics (Layer 6); uniform
convergence on the boundary, infinite subgroups and the Tits alternative, limit sets of subgroups
and Bowditch's characterization (Layer 7); quasiconvex subgroups (Layer 8); height, width, malnormal
cores and induced peripheral structures (Layer 9); ping-pong of quasiconvex subgroups (Layer 10);
and the tree of spaces of a graph of groups, hallways, and the combination theorems of
Bestvina–Feighn, Kapovich and Mitra with AGM16 Lemma 3.20 (Layer 11).

Not restated, used from CoarseGeometryOfGroupsDictionary: every definition listed in the
Conventions, and the facts the Dictionary proves (one base point suffices; the four-point condition,
Gromov's inequality and slim triangles are equivalent, with `3δ`; quasiconvex subgroups are finitely
generated; the convergence property implies convergence; limit sets are closed). The statements the
Dictionary cites without proof are proved here: the Švarc–Milnor lemma in 1.2, the Morse lemma in
3.2, quasi-isometry invariance of hyperbolicity in 3.3, boundary extension in 4.3, the ray model in
4.1, Tukia's theorem in 7.1, and quasiconvexity versus undistortedness in 8.1. The Dictionary's "not
treated" list routes the first three to QuasiIsometries and HyperbolicGroups (below); in this family
of roadmaps they are the statements of 1.2, 3.2 and 3.3.

Left to other roadmaps:

- RelativelyHyperbolicGroupsAndDehnFilling: everything relative to peripheral subgroups, including
  geometrically finite convergence actions, Yaman's theorem, relative quasiconvexity, that `G` is
  hyperbolic relative to the induced peripheral structure of 9.4, Dehn filling, and Agol's Theorem
  A.31 (height equals multiplicity, its §7.4).
- CATZeroSpacesPartII: that `CAT(κ)` spaces with `κ < 0` are Gromov hyperbolic (its §3.5, BH
  III.H.1.2), the flat plane theorem (its §11.3, BH III.H.1.5), and the cone topology on the visual
  boundary of a CAT(0) space with its comparison with the Gromov topology (its §12.3, which uses
  4.1).
- GeometricallyFiniteKleinianGroups: the Kleinian side (`∂Γ ≅ Ĉ` for cocompact Kleinian groups,
  geometrically finite ⇔ quasiconvex, quasi-Fuchsian limit sets, fibre subgroups of fibred
  hyperbolic 3-manifold groups).
- CubicalHierarchiesAndCombination: graphs of spaces and hierarchies.
- FreeGroupsAndLimitGroups: graphs of groups, Bass–Serre theory, free-group centralizers, and the
  `ℝ`-tree and Rips machine material used for limit groups.
- PolyhedralAndCubicalComplexesDictionary: the realization of a graph with unit edges in general, as
  a cube complex of dimension at most `1` with the string metric (its §§2.2, 4.1 and 7.3). 1.3
  builds only the Cayley realization, by its explicit distance, and uses nothing from it.

Prior art and overlap. HyperbolicGroups and QuasiIsometries, from a series of roadmaps following
*Office Hours with a Geometric Group Theorist* [CM17], also state parts of Layers 1–6. The objects
below are owned here, in the conventions of CoarseGeometryOfGroupsDictionary, and neither roadmap
supplies anything to this one. Object by object:

- HyperbolicGroups: its Morse lemma and quasi-isometry invariance are 3.2 and 3.3; its four-point
  and slim-triangle equivalence is Dictionary §3.1, with 2.1 adding thin triangles and insize; its
  independence of generators and invariance under geometric actions are 5.1; its local geodesics
  are 3.4; its Dehn presentations, finite presentability, linear area bound and word problem are
  5.2 and 5.3; its quasi-isometrically embedded cyclic subgroups, virtually cyclic centralizers and
  absence of `ℤ²` are 6.1 and 6.2. Its elementary proof that `ℍ` is `log 24`-hyperbolic and its
  tree, ultrametric and common-prefix examples are taken into 2.4, and its geodesic realization of a
  graph is prior art for 1.3.
- QuasiIsometries fixes its own quasi-isometry conventions where this roadmap uses the Dictionary's.
  Its coarsely geodesic spaces and Rips-graph coarse connectedness are 1.1, its Švarc–Milnor lemma
  for coarsely geodesic spaces is 1.2, its finite-index and finite-kernel consequences and its
  examples `F_m ~ F_n` and `ℤⁿ ~ ℝⁿ` are 1.4, and its counterexamples, such as the metric
  `√|x − y|`, are taken into the Checks of 1.1 and 1.2.

In the same series DehnFunctions touches 5.2, EndsOfGroups touches 4.5, and AsymptoticDimension
proves that hyperbolic groups have finite asymptotic dimension, which is not treated here.
InjectiveMetricSpacesAndTightSpans proves Lang's theorem [Lan13] that the tight span of a
`δ`-hyperbolic space is `δ`-hyperbolic and within `δ` of the space; it gives another contractible
proper cocompact model for a hyperbolic group, which 5.4 does not use.

Not treated here: Stallings' theorem and accessibility; quasi-isometric rigidity (Tukia's theorem on
uniformly quasiconformal groups, Sullivan, Schwartz); asymptotic cones, and the gap theorem that a
subquadratic isoperimetric function is linear; small cancellation theory and random groups;
automatic and biautomatic structures; residual finiteness and separability of hyperbolic groups
(ResidualFinitenessAndSubgroupSeparability and the cubulation roadmaps); virtual specialness of
cubulated hyperbolic groups, with Agol's Lemma 4.1 and Theorem 3.1 themselves; free products of
conjugates of quasiconvex subgroups with torsion, which the conjugates can fail to form whatever the
conjugators (10.2, last Check), so that a roadmap that needs 10.2 for such subgroups applies it to
torsion-free subgroups of finite index in them, which it has to supply; acylindrical hyperbolicity;
Gromov's and Sela's results on the isomorphism problem and Hopficity; boundaries of specific groups
beyond 4.5 (Kapovich–Kleiner, Bowditch's cut-point theory).

## Exact supplier contracts

### From Mathlib

- `Topology/MetricSpace/GromovProduct.lean`: `Metric.gromovProduct` (base point first),
  `Metric.gromovProduct_comm`, `Metric.gromovProduct_nonneg`, `Metric.gromovProduct_le_dist_left`.
- `GroupTheory/Generators.lean`: `Group.Generators`, `Group.Generators.ofSet`,
  `Group.Generators.lift`; `Geometry/Group/WordProd.lean`: `Group.Generators.wordProd`;
  `Geometry/Group/WordMetric.lean`: `Group.Generators.wordLength`, `Group.Generators.IsGeodesic`,
  `Group.Generators.normedGroup` (a definition); `dist_eq_norm_inv_mul`,
  `NormedGroup.to_isIsometricSMul`.
- `GroupTheory/Presentation.lean`: `Group.Presentation`, `Group.Presentation.isFinitelyPresented`;
  `GroupTheory/FinitelyPresentedGroup.lean`: `Group.IsFinitelyPresented`; `FreeGroup.norm`,
  `FreeGroup.reduce`, `FreeGroup.toWord`.
- `GroupTheory/SpecificGroups/VirtuallyCyclic.lean`: `Group.IsVirtuallyCyclic`;
  `GroupTheory/FreeGroup/NielsenSchreier.lean`: `IsFreeGroup` of subgroups of free groups;
  `GroupTheory/Commensurable.lean`: `Subgroup.Commensurable.commensurator`; `Subgroup.centralizer`,
  `Subgroup.normalizer`, `Subgroup.FiniteIndex`, `Subgroup.index`, `IsSolvable`, `orderOf`,
  `MulAction.stabilizer`.
- `GroupTheory/CoprodI.lean`: `Monoid.CoprodI.lift_injective_of_ping_pong`,
  `FreeGroup.injective_lift_of_ping_pong`; `GroupTheory/PushoutI.lean`: `Monoid.PushoutI`;
  `GroupTheory/HNNExtension.lean`: `HNNExtension`, `HNNExtension.of`,
  `HNNExtension.NormalWord.ReducedWord`; `Algebra/Group/Monoid.lean`: `IsMulTorsionFree`.
- `Computability/Partrec.lean` and `Computability/Primrec.lean`: `ComputablePred`, `Primcodable`.
- `AlgebraicTopology/SimplicialComplex/Basic.lean`: `PreAbstractSimplicialComplex`,
  `PreAbstractSimplicialComplex.toAbstractSimplicialComplex`; `Topology/Homotopy/Contractible.lean`:
  `ContractibleSpace`.
- `Topology/MetricSpace/Ultra/Basic.lean`: `IsUltrametricDist`;
  `Topology/Compactification/OnePoint/Sphere.lean`: `onePointEquivSphereOfFinrankEq`; `OnePoint`,
  `EuclideanSpace`.
- `Topology/MetricSpace/HausdorffDistance.lean`: `Metric.hausdorffEDist`, `Metric.infDist`;
  `Topology/MetricSpace/Thickening.lean`: `Metric.cthickening`; `ProperSpace`, `CompactSpace`,
  `TopologicalSpace.MetrizableSpace`, `PerfectSpace`, `BaireSpace`, `IsNowhereDense`,
  `ProperlyDiscontinuousSMul`, `IsIsometricSMul`.
- `Analysis/Complex/UpperHalfPlane/Metric.lean`: `UpperHalfPlane`, `UpperHalfPlane.cosh_dist`;
  `Combinatorics/SimpleGraph/*`: `SimpleGraph.mulCayley`, `SimpleGraph.dist`, `SimpleGraph.IsTree`,
  `SimpleGraph.end`; `Analysis/Subadditive.lean`: `Subadditive`.
- Names proposed for Mathlib and absent at the pin, followed in shape: `Metric.IsHyperbolicWith`,
  `Metric.IsHyperbolic` (proposed file `Topology/MetricSpace/Hyperbolic.lean`) and
  `Group.Generators.IsHyperbolicWith`, `Group.IsHyperbolic` (proposed file
  `Geometry/Group/Hyperbolic.lean`).

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsGeodesicSegment`,
  `TauCeti.IsGeodesicSpace`, `TauCeti.IsLengthSpace`.
- `TauCeti/Combinatorics/Graph/Serre/Basic.lean`: `TauCeti.SerreGraph`; used in 1.3.
- `TauCeti/GroupTheory/FreeGroup/Schreier.lean`: `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`;
  used in 1.4.
- `TauCeti/AlgebraicTopology/SimplicialComplex/CechRips/Basic.lean`: `TauCeti.ripsComplex`;
  `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`:
  `AbstractSimplicialComplex.Realization`;
  `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Basic.lean`:
  `AbstractSimplicialComplex.realizationCWComplex`;
  `TauCeti/Topology/CWComplex/Classical/CWType.lean`: `TauCeti.CWType`;
  `TauCeti/AlgebraicTopology/Homotopy/Whitehead.lean`:
  `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`; used in 5.4.
- `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/UpperHalfSpace/Distance.lean`:
  `TauCeti.UpperHalfSpace` with its `MetricSpace`, `CompleteSpace` and `ProperSpace` instances,
  `TauCeti.UpperHalfSpace.dist_eq`, `TauCeti.UpperHalfSpace.cosh_dist`,
  `TauCeti.UpperHalfSpace.dist_of_fst_eq`;
  `TauCeti/Geometry/Manifold/Riemannian/Geodesic/MetricSegment.lean`:
  `TauCeti.Manifold.isGeodesicSpace_of_completeSpace`; used in 2.4 and 4.5.
- `TauCeti/GroupTheory/FreeGroup/PingPong.lean`: `FreeGroup.injective_lift_of_ping_pong_pair`,
  `FreeGroup.injective_lift_of_ping_pong_zpow`; used in 6.4.
- `TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.lean`:
  `TauCeti.IsOfTypeFPn`, `TauCeti.IsOfTypeFL`; used in 5.4.
- `TauCeti/GroupTheory/GraphOfGroups/Presentation.lean`: `TauCeti.GraphOfGroups.π₁Tree` and its
  vertex homomorphisms `TauCeti.GraphOfGroups.π₁Tree.of`;
  `TauCeti/Combinatorics/Graph/Serre/SpanningTree.lean`: `TauCeti.SerreGraph.SpanningTree`; used in
  the statement of 11.1.
- `TauCeti/GroupTheory/Amenable/FreeGroup.lean`: `TauCeti.not_amenable_of_injective_freeGroup`; used
  in 6.4 and 7.2.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup` (malnormal); used in 9.1.
- `TauCeti/GroupTheory/Commensurable.lean`: commensurators under injective maps; used in 8.3.
- `TauCeti/GroupTheory/SurfaceGroup/Basic.lean`: `TauCeti.SurfaceGroup.Orientable`; used in 4.5.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.1 close maps; §1.2 coarse Lipschitz maps, quasi-isometric embeddings and quasi-isometries; §1.3
  quasi-geodesics; §1.4 word metrics,
  `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.dist_cayleySimpleGraph`,
  `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.wordLength_le_iSup_mul_wordLength`; §1.5 ends.
- §2.1 `IsCocompactAction`, `IsCoboundedAction`; §2.2 `IsMetricallyProperAction`,
  `IsGeometricAction`, `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.isGeometricAction_iff`.
- §3.1 `IsHyperbolicWith`, `IsRipsHyperbolicWith`,
  `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.isHyperbolicWith_two_mul_of_basepoint`; §3.2 the
  sequential boundary, extended Gromov product, bordification topology, geodesic rays and the map
  from rays to the boundary; §3.3
  `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.isHyperbolicWith_three_mul`,
  `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.isRipsHyperbolicWith_three_mul`.
- §4.1 hyperbolic groups; §4.2 `IsQuasiconvex` and the finite generation of quasiconvex subgroups
  (every element `h` of a `K`-quasiconvex subgroup `H` is a product of at most `|h|_P` elements of
  `H` of `P`-length at most `2K + 1`); §4.3 the boundary of a hyperbolic group.
- §5.1 `distinctTriples`, `IsConvergenceAction`, `HasConvergenceProperty`, `limitSet`; §5.2
  `IsLoxodromic`, conical points.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §1.1 conjugacy in free groups (5.3); §1.6 centralizers in free groups (6.2 Check); §4.1
  `GraphOfGroups`; §4.2 `GraphOfGroups.π₁`; §4.5 comparison with `Monoid.PushoutI` and
  `HNNExtension`, and normal forms; §4.6 `GTree` and translation length; §4.7
  `GraphOfGroups.bassSerreTree`; §4.9 the elliptic–hyperbolic dichotomy. Used in Layers 5, 6, 10 and
  11.

### From TauCetiRoadmap.FinitenessAndDualityOfGroups

- §1.2 `IsOfTypeFPn`, type `FL`; §1.6 finite-index subgroups; §4.1 virtual cohomological dimension;
  §4.4 virtual finiteness types and finite homological type; §8.4 the Euler characteristic `χ(G)`.
  Used in 5.4.

### From TauCetiRoadmap.GeometricTopology

- §7.1 closed hyperbolic manifolds as quotients of `ℍⁿ` by cocompact discrete groups. Used in 4.5.

### From TauCetiRoadmap.FuchsianOrbifolds

- §2.3 Poincaré's polygon theorem (Tau Ceti
  `TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isFundamentalDomain_carrier_of_isParabolic` and
  its companions). Used in 4.5 for surface groups.

## References

- [DK18] C. Druţu and M. Kapovich, *Geometric Group Theory*, AMS Colloquium Publications 63 (2018);
  the authors' file, whose numbering is used.
- [BH] M. R. Bridson and A. Haefliger, *Metric Spaces of Non-Positive Curvature*, Grundlehren 319,
  Springer (1999); Parts I.8, III.H and III.Γ.
- [GdlH] É. Ghys and P. de la Harpe (eds.), *Sur les groupes hyperboliques d'après Mikhael Gromov*,
  Progress in Mathematics 83, Birkhäuser (1990); Chapitres 2, 7, 8.
- [Gro87] M. Gromov, *Hyperbolic groups*, in *Essays in Group Theory*, MSRI Publ. 8, Springer
  (1987), 75–263.
- [CDP] M. Coornaert, T. Delzant and A. Papadopoulos, *Géométrie et théorie des groupes*, Lecture
  Notes in Mathematics 1441, Springer (1990); Chapitre 3.
- [Coo93] M. Coornaert, *Mesures de Patterson–Sullivan sur le bord d'un espace hyperbolique au sens
  de Gromov*, Pacific J. Math. 159 (1993), 241–270; Theorem 5.1 (minimality of limit sets).
- [Bow98] B. H. Bowditch, *A topological characterisation of hyperbolic groups*, J. Amer. Math. Soc.
  11 (1998), 643–667; the preprint on the author's page, whose numbering is used: §§3–7,
  Proposition 4.2, Lemma 4.3, Proposition 6.5, Lemmas 7.3, 7.4, 7.6, Theorem 0.1.
- [Bow99] B. H. Bowditch, *Convergence groups and configuration spaces*, in *Geometric Group Theory
  Down Under*, de Gruyter (1999), 23–54.
- [Bow12] B. H. Bowditch, *Relatively hyperbolic groups*, Internat. J. Algebra Comput. 22 (2012),
  1250016; Proposition 6.1.
- [Can84] J. W. Cannon, *The combinatorial structure of cocompact discrete hyperbolic groups*, Geom.
  Dedicata 16 (1984), 123–148.
- [Bro87] K. S. Brown, *Finiteness properties of groups*, J. Pure Appl. Algebra 44 (1987), 45–75;
  Proposition 1.1.
- [CM17] M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group Theorist*, Princeton
  University Press (2017); Office Hour 9.
- [Tuk94] P. Tukia, *Convergence groups and Gromov's metric hyperbolic spaces*, New Zealand J. Math.
  23 (1994), 157–187.
- [Fre95] E. M. Freden, *Negatively curved groups have the convergence property I*, Ann. Acad. Sci.
  Fenn. Ser. A I Math. 20 (1995), 333–348.
- [Swe01] E. L. Swenson, *Quasi-convex groups of isometries of negatively curved spaces*, Topology
  Appl. 110 (2001), 119–129.
- [GMRS] R. Gitik, M. Mitra, E. Rips and M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc.
  350 (1998), 321–329; the preprint on M. Mitra's web page, whose numbering is used.
- [KS96] I. Kapovich and H. Short, *Greenberg's theorem for quasiconvex subgroups of word hyperbolic
  groups*, Canad. J. Math. 48 (1996), 1224–1244.
- [HS25] R. Halder and P. Sardar, *On the existence of weakly malnormal quasiconvex subgroups of
  hyperbolic groups*, arXiv:2506.20161v1 (2025); Lemma 3.10, Proposition 4.1, Lemma 4.2, Corollary
  4.3.
- [Ols93] A. Yu. Ol'shanskii, *On residualing homomorphisms and G-subgroups of hyperbolic groups*,
  Internat. J. Algebra Comput. 3 (1993), 365–409; Lemma 1.16.
- [Git99] R. Gitik, *Ping-pong on negatively curved groups*, J. Algebra 217 (1999), 65–72;
  arXiv:math/9612211v1, whose numbering is used: Theorem 1.
- [BF92] M. Bestvina and M. Feighn, *A combination theorem for negatively curved groups*, J.
  Differential Geom. 35 (1992), 85–101; Corollary 7; *Addendum and correction*, J. Differential
  Geom. 43 (1996), 783–788.
- [Kap01] I. Kapovich, *The combination theorem and quasiconvexity*, Internat. J. Algebra Comput. 11
  (2001), 185–216.
- [Mit04] M. Mitra, *Height in splittings of hyperbolic groups*, Proc. Indian Acad. Sci. Math. Sci.
  114 (2004), 39–54; arXiv:math/0403125; Theorem 4.6.
- [AGM09] I. Agol, D. Groves and J. F. Manning, *Residual finiteness, QCERF, and fillings of
  hyperbolic groups*, Geom. Topol. 13 (2009), 1043–1073; arXiv:0802.0709v2; Lemma 3.4, Corollary
  3.5, Proposition 3.12.
- [AGM16] I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special
  quotient theorem*, Forum Math. Pi 4 (2016); arXiv:1405.0726; Definition 3.23, Lemmas 3.20, 3.24.
- [Agol] I. Agol, *The virtual Haken conjecture* (with an appendix by I. Agol, D. Groves and J.
  Manning), Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810; Theorem 3.1, Lemma 4.1, Definition
  A.5, Remark A.6, Corollary A.33.
- [Lan13] U. Lang, *Injective hulls of certain discrete metric spaces and groups*, J. Topol. Anal. 5
  (2013), 297–331.
