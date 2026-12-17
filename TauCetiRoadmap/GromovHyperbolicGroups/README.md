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

- *Švarc–Milnor.* A group acting geometrically on a nonempty geodesic space is finitely generated,
  and each orbit map is a quasi-isometry from the group with any finite word metric.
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
  conjugacy classes of finite subgroups, and acts on a contractible Rips complex with finite
  stabilizers and finitely many orbits of simplices; a torsion-free one is of type `FL`.
- *Elements.* An element of infinite order generates an undistorted infinite cyclic subgroup, acts
  on the boundary with north–south dynamics and lies in a unique maximal virtually cyclic subgroup
  `E(g)`, which is almost malnormal; centralizers of infinite-order elements are virtually cyclic
  and no subgroup is isomorphic to `ℤ²`. Every subgroup is finite, virtually infinite cyclic, or
  contains a free group of rank two (the Tits alternative).
- *Convergence.* A hyperbolic group with at least three boundary points acts on its boundary as a
  uniform convergence group (Freden, Tukia), and conversely (Bowditch) a group acting as a uniform
  convergence group on a perfect compact metrizable space is hyperbolic, the space being
  equivariantly its boundary.
- *Quasiconvexity.* For a subgroup of a hyperbolic group, quasiconvexity, being finitely generated
  and undistorted, and having quasi-isometrically embedded inclusion are equivalent and do not
  depend on the generators. Intersections of quasiconvex subgroups are quasiconvex, with `Λ(H ∩ K) =
  ΛH ∩ ΛK`; an infinite quasiconvex subgroup has finite index in its commensurator; one of infinite
  index has nowhere dense limit set. Quasiconvex subgroups have finite height and width
  (Gitik–Mitra–Rips–Sageev), which yields the malnormal core and the induced peripheral structure.
- *Combination.* Quasiconvex subgroups combine by ping-pong into quasiconvex amalgams over finite
  subgroups, after conjugating them far apart. An amalgam or HNN extension of hyperbolic groups
  along quasi-isometrically embedded edge groups whose annuli flare is hyperbolic (Bestvina–Feighn),
  as is in particular an amalgam along a subgroup quasiconvex in both factors and almost malnormal
  in one; in a hyperbolic one-edge splitting with quasi-isometrically embedded edge group, the edge
  group is quasiconvex exactly when it has finite height (Mitra), and quasi-isometrically embedded
  edge groups make the vertex groups quasi-isometrically embedded.

The roadmap rests on CoarseGeometryOfGroupsDictionary for every definition named above, on Mathlib's
Gromov product, generating families, word length and presentations, and on Tau Ceti's geodesic
segments, ping-pong lemmas and amenability. FreeGroupsAndLimitGroups supplies graphs of groups and
Bass–Serre trees for the combination theorems; FinitenessAndDualityOfGroups supplies the finiteness
types that the Rips complex realizes. It feeds RelativelyHyperbolicGroupsAndDehnFilling (convergence
groups, quasiconvexity, height, the induced peripheral structure), GeometricallyFiniteKleinianGroups
(boundaries and limit sets), CATZeroCubeComplexes and the cubulation roadmaps (quasiconvex
subgroups, ping-pong, combination theorems), and CubulatedHyperbolicGroupsAreVirtuallySpecial
(malnormal cores, Agol's Lemma 4.1 and Theorem 3.1).

Layer 1 proves the Švarc–Milnor lemma and treats undistorted subgroups. Layer 2 develops the
geometry of triangles, polygons, quasiconvex sets and projections in hyperbolic spaces. Layer 3 is
the stability of quasi-geodesics and the local-to-global principle. Layer 4 is the Gromov boundary.
Layer 5 is the algebra of hyperbolic groups: Dehn presentations, algorithms, the Rips complex and
finite subgroups. Layer 6 treats elements, centralizers, elementary subgroups and the Tits
alternative. Layer 7 is convergence dynamics, limit sets and Bowditch's characterization. Layer 8 is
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
- **Hyperbolic spaces and groups in Lean.** The names follow the open Mathlib pull requests
  mathlib4#43723 (`Metric.IsHyperbolicWith`, `Metric.IsHyperbolic`) and mathlib4#44339
  (`Group.Generators.IsHyperbolicWith P δ`, which is `Metric.IsHyperbolicWith` for the word metric
  of `P` installed by `letI := P.normedGroup`, and the class `Group.IsHyperbolic G`: some `P :
  Group.Generators G (Fin n)` and `δ` with `P.IsHyperbolicWith δ`). Their bodies are those of the
  Dictionary's §§3.1 and 4.1. `Group.Generators.normedGroup` is a definition, not an instance, so no
  word metric is ever a global instance on `G`; statements about one family write `P.wordLength (g⁻¹
  * h)` or install the metric locally. "A `δ`-hyperbolic group" means a group with a finite
  generating family `P` and `P.IsHyperbolicWith δ`, the family being part of the data.
- **Word metrics are left invariant.** `G` acts on `(G, d_P)` by left multiplication, isometrically;
  Cayley graph edges are right multiplication by a generator (Dictionary §1.4). Witness: in the free
  group on `a, b`, `d(a, ab) = 1` while `d(a, ba) = 3`.
- **Constants.** A statement "there is `D` depending only on `δ, L, C`" is quantified in that order:
  `∀ δ L C, ∃ D, ∀ X ...`. Where a statement fixes a finite generating family it says so; the
  constants then depend on the family.
- **Elementary.** A group is *elementary* when it is virtually cyclic (Mathlib `IsVirtuallyCyclic`),
  finite groups included. A hyperbolic group is elementary exactly when its boundary has at most two
  points (4.4).
- **The boundary of a hyperbolic group.** For a hyperbolic group `G`, `∂G` denotes `∂(G, d_P)` for a
  finite generating family `P`, with the action of `G` induced by left multiplication; 4.3 makes the
  identification between two families canonical and equivariant, and statements about `∂G` do not
  depend on the family. The limit set `ΛH` of a subgroup `H ≤ G` is the Dictionary's `limitSet H
  (∂G)` for the restricted action; 7.2 proves it is the set of limits in `Ḡ` of sequences of
  elements of `H`.
- **Height and width** are valued in `ℕ∞`, with value `⊤` when unbounded, and are `0` for a finite
  subgroup (9.1).
- **Commensurator.** Mathlib's `Subgroup.Commensurable.commensurator H`. Malnormal is Tau Ceti's
  `TauCeti.IsTISubgroup` (`g ∉ H`, `x ∈ H`, `gxg⁻¹ ∈ H` imply `x = 1`); almost malnormal is defined
  in 9.1.
- "Proved here" means that the route is written out in this README; it claims no novelty. A
  statement given with a citation and no route is to be proved following the cited proof.

## Layer 1: quasi-isometries of groups

### 1.1 The Švarc–Milnor lemma

Prove `isQuasiIsometry_orbit_of_isGeometricAction`: let `X` be a geodesic pseudometric space
(`TauCeti.IsGeodesicSpace`) and let `G` act on `X` geometrically (Dictionary §2.2). Then

- `G` is finitely generated (`Group.FG G`); more precisely, for every `x₀ ∈ X` and every `R` with `G
  · B(x₀, R) = X`, the finite set `S = {g : g B(x₀, R + 1) ∩ B(x₀, R + 1) ≠ ∅}` generates `G`;
- for every finite generating family `P` and every `x ∈ X`, the orbit map `g ↦ g • x` is a
  quasi-isometry (Dictionary §1.2) from `(G, d_P)` to `X`.

This section is self-contained: it uses only the Dictionary and Tau Ceti, and nothing later in this
roadmap uses its proof, so it can be replaced by a citation without touching other sections. (DK18,
Theorem 8.37, for proper geodesic spaces and properly discontinuous actions; the route below uses
only metric properness and coboundedness, as the Dictionary's geometric actions provide. BH I.8.19
is the length-space form.) Proved here.

Route. Put `B = B(x₀, R + 1)`. Generation: for `g ∈ G` take a geodesic from `x₀` to `g x₀`, cut it
into `n ≤ d(x₀, g x₀) + 1` pieces of length at most `1`, and pick `gᵢ` with `gᵢ x₀` within `R` of
the `i`-th division point (`g₀ = 1`, `g_n = g`); each `gᵢ₋₁⁻¹ gᵢ` moves `x₀` by at most `2R + 1`, so
lies in `S`. This gives `|g|_S ≤ d(x₀, g x₀) + 1`. Conversely `d(x₀, g x₀) ≤ M |g|_S` with `M =
max_{s ∈ S} d(x₀, s x₀)`, by the triangle inequality and left invariance. Coboundedness gives the
coarse inverse `y ↦ g_y` with `d(g_y x₀, y) ≤ R`. Change of base point is a `d(x, x₀)`-close map,
and change of finite family is bi-Lipschitz (Dictionary §1.4).

**Checks.**

- `ℤⁿ` acting on `ℝⁿ` by translations: the orbit map from the word metric of the standard basis (the
  `ℓ¹` metric) to the Euclidean metric is `√n`-bi-Lipschitz, since `‖v‖₂ ≤ ‖v‖₁ ≤ √n ‖v‖₂`.
- Metric properness is needed: an infinite group acting trivially on a point is isometric and
  cobounded, the orbit map is constant, and it is a quasi-isometry only if the group is finite.
- The geodesic hypothesis is needed for the quasi-isometry conclusion: `ℤ` acting by translations on
  `X = ℤ` with the metric `d(m, n) = log(1 + |m − n|)` (a metric, `log(1 + t)` being concave and
  vanishing at `0`) acts isometrically, metrically properly and coboundedly, `X` is not geodesic,
  and the orbit map is not a quasi-isometric embedding.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2; Tau Ceti `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment`; Mathlib `Group.FG`, `Group.Generators.ofSet`.

### 1.2 Commensurable groups and geometric actions

Prove, for groups with finite generating families:

- *Finite index.* If `H ≤ G` has finite index and `G` is finitely generated, then `H` is finitely
  generated and the inclusion `(H, d_T) → (G, d_P)` is a quasi-isometry for all finite generating
  families `T` of `H` and `P` of `G` (DK18, §8.2). Route: `H` acts geometrically on `(G, d_P)` by
  left multiplication, and 1.1 applies with the inclusion as orbit map.
- *Finite kernels.* If `φ : G →* Q` is surjective with finite kernel, then `φ` is a quasi-isometry
  for any finite generating families (DK18, §8.2).
- *Two geometric actions.* If `G` acts geometrically on geodesic spaces `X` and `Y`, then `X` and
  `Y` are quasi-isometric, through `g x ↦ g y` (composition of 1.1 with a coarse inverse).
- *Commensurability.* Groups with isomorphic finite-index subgroups, modulo finite normal subgroups,
  are quasi-isometric.

**Checks.**

- The infinite dihedral group and `ℤ` are quasi-isometric (index two).
- `ℤ` and `ℤ²` are not quasi-isometric: `ℤ` has two ends and `ℤ²` one (Dictionary §1.5, whose
  quasi-isometry invariance of ends this Check takes as cited there).

*Needs:* §1.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2; Mathlib `Subgroup.FiniteIndex`.

### 1.3 Undistorted subgroups

Define `Subgroup.IsUndistorted H` for a subgroup `H` of a finitely generated group `G`: `H` is
finitely generated and, for some (equivalently every, by Dictionary §1.4) finite generating families
`T` of `H` and `P` of `G`, the inclusion `(H, d_T) → (G, d_P)` is a quasi-isometric embedding; by
Dictionary §1.4 the upper bound is automatic, so the condition is `|h|_T ≤ L |h|_P + C` for `h ∈ H`.
Prove:

- independence of the families; finite subgroups and finite-index subgroups are undistorted (1.2);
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

*Needs:* §1.2; CoarseGeometryOfGroupsDictionary §§1.2, 1.4.

### Examples

Lattices `ℤⁿ ⊂ ℝⁿ`; the infinite dihedral group; `BS(1, 2)`; the Heisenberg group; retracts of free
products.

### Dependencies

Dictionary Layers 1–2; Tau Ceti geodesic spaces. 1.2 needs 1.1; 1.3 needs 1.2.

## Layer 2: geometry of hyperbolic spaces

Throughout, `X` is a geodesic pseudometric space. Geodesics are Tau Ceti's geodesic segments read on
`[0, 1]`, or their unit-speed reparametrizations of Dictionary §1.3; a geodesic triangle is as in
Dictionary §3.1.

### 2.1 Thin triangles, insize and tripods

For a geodesic triangle with vertices `x, y, z` the *internal points* are the points `o_z ∈ [x, y]`,
`o_x ∈ [y, z]`, `o_y ∈ [z, x]` with `d(x, o_z) = d(x, o_y) = (y|z)_x` and similarly at `y` and `z`;
the *insize* is the diameter of `{o_x, o_y, o_z}`; the triangle is *`δ`-thin* if the tripod map to
the comparison tripod (the metric tree with legs `(y|z)_x, (x|z)_y, (x|y)_z`) has fibres of diameter
at most `δ`. Define `IsThinHyperbolicWith X δ` (all geodesic triangles `δ`-thin) and
`IsInsizeHyperbolicWith X δ` (all insizes at most `δ`). Prove that in a geodesic space the four
conditions are equivalent with linear changes of constant: slim, thin and insize hyperbolicity each
imply the others with constants linear in `δ`, and Dictionary §§3.1 and 3.3 already relate slim
triangles to Gromov's inequality (BH III.H.1.17, whose constants are the ones pinned; DK18, Lemma
11.57 and Proposition 11.58 for the tripod approximation).

Prove also, for a Rips `δ`-hyperbolic geodesic space: `(x|y)_p ≤ d(p, [x, y]) ≤ (x|y)_p + 2δ` for
every geodesic `[x, y]` (DK18, Lemma 11.22; the first inequality holds in every geodesic space).

**Checks.**

- In `ℝ` every triangle is `0`-thin with insize `0`.
- In a metric tree the internal points coincide (the centre of the tripod), so insize is `0`; in a
  Euclidean equilateral triangle of side `s` the insize is `s/2`, unbounded in `s`.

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
- For `n = 3` the tree approximation is the tripod of 2.1.

*Needs:* §2.1; CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `SimpleGraph.IsTree`.

### 2.3 Quasiconvex subsets and nearest-point projections

A subset `Y ⊆ X` is *`R`-quasiconvex* (`IsQuasiconvexSet Y R`) if every geodesic with endpoints in
`Y` lies in `Metric.cthickening R Y` (DK18, Definition 11.47). This is the set-level notion; the
Dictionary's `IsQuasiconvex P H K` is the subgroup notion through the vertices of geodesic words,
and 8.1 compares them. Prove, for a Rips `δ`-hyperbolic geodesic space:

- balls are `δ`-quasiconvex; geodesics are `0`-quasiconvex; the union of an `R₁`- and an
  `R₂`-quasiconvex set that meet is `(R₁ + R₂ + δ)`-quasiconvex; the union of the geodesics with
  endpoints in `Y` is `2δ`-quasiconvex (DK18, §11.6 and Exercise 11.48);
- *coarse nearest-point projections.* For nonempty `R`-quasiconvex `Y` and `ε > 0`, any map `π` with
  `d(x, π x) ≤ d(x, Y) + ε` is coarse Lipschitz with constants depending only on `δ, R, ε` (DK18,
  Lemma 11.53), and for `x` with `d(π x, π x') > C(δ, R)` every geodesic `[x, x']` passes within
  `C(δ, R)` of `π x` and `π x'`;
- a subset at finite Hausdorff distance (`Metric.hausdorffEDist ≠ ⊤`) from a quasiconvex set is
  quasiconvex.

**Checks.**

- A horosphere in `ℍ²` (Mathlib's `UpperHalfPlane`, the line `Im z = 1`) is not quasiconvex: the
  geodesic between `−t + i` and `t + i` rises to height `√(t² + 1)`.
- In `ℝ²`, which is not hyperbolic, the boundary of a square is not uniformly quasiconvex as the
  square grows, while in a tree every connected subtree is `0`-quasiconvex.

*Needs:* §2.1; CoarseGeometryOfGroupsDictionary §§3.1, 3.3; Mathlib `Metric.cthickening`,
`Metric.infDist`, `Metric.hausdorffEDist`.

### Examples

Trees; `ℝ`; the hyperbolic plane in Mathlib's normalization; Euclidean triangles as non-examples.

### Dependencies

Dictionary Layer 3 and Tau Ceti geodesic segments. 2.2 and 2.3 need 2.1.

## Layer 3: quasi-geodesics

`X` is a geodesic pseudometric space that is Rips `δ`-hyperbolic. Quasi-geodesics are the
Dictionary's (§1.3), not assumed continuous.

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

This section and 3.3 are self-contained (they use Layer 2, 3.1 and the Dictionary), so either can be
replaced by a citation without touching the statements that use it.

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
- conversely a coarsely connected quasiconvex subset `Y`, with the path metric of its Rips graph at
  scale `C ≥ 2c + 1`, is quasi-isometrically embedded (DK18, Theorem 11.50).

**Checks.**

- The geodesic hypothesis on `X` is needed: the graph of `x ↦ |x|` in `ℝ²` with the restricted
  metric is bi-Lipschitz to `ℝ` but not Gromov hyperbolic. For the points `(±t, t)` and `(±t/2,
  t/2)` the three pair sums are `3t`, `√2 t` and `√10 t`, and the two largest differ by `(√10 − 3)
  t`, unbounded.

*Needs:* §§2.3, 3.2; CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.3.

### 3.4 Local geodesics and the local-to-global principle

A *`k`-local geodesic* is a map `c : [a, b] → X` with `d(c s, c t) = |s − t|` whenever `|s − t| ≤
k`; a *`k`-local `(L, C)`-quasi-geodesic* satisfies the quasi-geodesic inequalities for `|s − t| ≤
k`. Prove:

- *Local geodesics* (`IsLocalGeodesic.isQuasiGeodesic`): if `k > 8δ` then every `k`-local geodesic
  is a `((k + 4δ)/(k − 4δ), 2δ)`-quasi-geodesic and lies in the `2δ`-neighbourhood of every geodesic
  with the same endpoints (BH III.H.1.13); with `k = 6δ`, a `(3, 4δ)`-quasi-geodesic (DK18, Theorem
  11.45).
- *Local quasi-geodesics* (`local_to_global`): for all `δ, L, C` there are `k` and `(L', C')` such
  that every `k`-local `(L, C)`-quasi-geodesic in a Rips `δ`-hyperbolic geodesic space is a global
  `(L', C')`-quasi-geodesic (Gromov 7.2.B; Coornaert–Delzant–Papadopoulos, Chapitre 3, Théorème
  1.4). Route: apply the Morse lemma at scale `k` and the local geodesic statement to a piecewise
  geodesic through points of `c` spaced at scale `k/2`.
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

Layer 2. 3.1 uses Dictionary §1.3 only; 3.2 needs 3.1 and Layer 2; 3.3 and 3.4 need 3.2.

## Layer 4: the Gromov boundary

`X` is a Gromov hyperbolic pseudometric space with the Dictionary's sequential boundary `∂X`,
extended Gromov product and bordification topology (§3.2). From 4.1 on, `X` is also proper and
geodesic.

### 4.1 Compactness and the ray model

For proper geodesic `δ`-hyperbolic `X` prove:

- *Rays reach every boundary point.* Every `ξ ∈ ∂X` is the class of `n ↦ ρ(n)` for a geodesic ray
  `ρ` from any given base point; the Dictionary's map from asymptote classes of rays to `∂X` is a
  bijection (DK18, Lemma 11.103), and asymptotic rays from a common point are at distance at most
  `8δ` eventually uniformly (DK18, Lemma 11.75). Route: Arzelà–Ascoli for geodesics from `p` to `xₙ`
  (properness), with Mathlib's `ProperSpace`.
- *Compactness.* `X̄` is compact and `∂X` is closed in it; `X̄` is sequentially compact through the
  ray model; `X` is dense in `X̄` (DK18, Theorem 11.104 for the topology; Lemma 11.76 and Corollary
  11.79 for the neighbourhood bases).
- *Bi-infinite geodesics.* Any two distinct points of `∂X` are joined by a geodesic line, and any
  point of `X` and point of `∂X` by a geodesic ray (DK18, Lemma 11.74); geodesic lines with the same
  endpoints are at Hausdorff distance at most `2δ`; ideal triangles are `5δ`-slim (DK18, §11.11, the
  ideal triangles and their centroids, Corollary 11.89).
- The topology of the visual boundary through rays, with neighbourhood bases `{ρ' : d(ρ(t), ρ'(t)) ≤
  k for t ≤ R}` (DK18, the topology `T_{x,k}` of §11.11), agrees with the Dictionary's Gromov
  topology through the bijection (DK18, Theorem 11.104).

**Checks.**

- Properness is needed for compactness: the tree obtained by joining a centre `0` to each `n ≥ 1` by
  a segment of length `n` is geodesic and `0`-hyperbolic but not proper; the tips `xₙ` satisfy
  `(x_m|x_n)_0 = 0` for `m ≠ n`, so no subsequence converges in `X̄`, which is not compact.
- `∂ℝ` has two points, and `ℝ̄` is the two-point compactification (Dictionary §3.2 Check).

*Needs:* §§2.1, 2.2, 3.2; CoarseGeometryOfGroupsDictionary §3.2; Mathlib `ProperSpace`,
`CompactSpace`, `Metric.hausdorffEDist`; Tau Ceti `TauCeti.IsGeodesicSegment`.

### 4.2 Visual metrics

For `X` proper geodesic `δ`-hyperbolic with base point `p`, prove: there is `ε₀ > 0` depending only
on `δ` such that for every `0 < ε ≤ ε₀` there is a metric `ρ_ε` on `∂X` with `(3 − 2e^{2εδ'})
e^{−ε(ξ|η)_p} ≤ ρ_ε(ξ, η) ≤ e^{−ε(ξ|η)_p}`, where `δ'` is the Gromov-form constant (BH III.H.3.21;
Ghys–de la Harpe, Chapitre 7, §3). Its topology is the Dictionary's; in particular `∂X` is compact
metrizable (`TopologicalSpace.MetrizableSpace`, `CompactSpace`). Changing `p` changes `ρ_ε` by a
bi-Lipschitz map. Route: the chain construction `ρ_ε(ξ, η) = inf Σ e^{−ε(ξᵢ|ξᵢ₊₁)_p}` and the lower
bound by induction on chain length.

**Checks.**

- For the Cayley tree of the free group on `a, b` and `p = 1`, `e^{−(ξ|η)_1}` is already an
  ultrametric (`ε = 1` works, `δ = 0`), the cylinder sets being its balls.

*Needs:* §4.1; CoarseGeometryOfGroupsDictionary §3.2; Mathlib `MetricSpace`,
`TopologicalSpace.MetrizableSpace`.

### 4.3 Boundary extension of quasi-isometries

Prove `QuasiIsometry.boundaryHomeomorph`: a quasi-isometry `f : X → Y` between proper geodesic
hyperbolic spaces induces a homeomorphism `f_∞ : ∂X → ∂Y`, sending the class of `(xₙ)` to the class
of `(f xₙ)`, such that `f ∪ f_∞ : X̄ → Ȳ` is continuous at every boundary point; `(g ∘ f)_∞ = g_∞ ∘
f_∞`, close maps have equal extensions, and `id_∞ = id` (DK18, Theorem 11.108). Consequences:

- the boundary `∂G` of a hyperbolic group does not depend on the finite generating family, through
  the identity map, `G`-equivariantly (DK18, §11.15; the statement the Dictionary §4.3 cites);
- for a geometric action of `G` on a proper geodesic hyperbolic space `X`, the extension of an orbit
  map (1.1) is a `G`-equivariant homeomorphism `∂G ≃ₜ ∂X`;
- an isometry of `X` acts on `∂X` by the extension, agreeing with the Dictionary's action.

Route. The extended Gromov product satisfies `(f x | f y)_{f p} ≥ L⁻¹(x|y)_p − A` for constants
depending on `δ, L, C`, by the Morse lemma applied to geodesic triangles (DK18, proof of Theorem
11.108).

**Checks.**

- `n ↦ n` is a quasi-isometry `ℤ → ℝ` and its extension is the identity of the two-point boundary;
  `x ↦ −x` on `ℝ` swaps the two points.
- TeichmullerGeometry §5.2 applies this to an isomorphism of cocompact surface groups, obtaining an
  equivariant homeomorphism of `S¹` with `φ ∘ γ = α(γ) ∘ φ`; that equivariance is the functoriality
  stated here applied to the orbit maps.
- GeometricTopology §7.2 (Mostow rigidity) extends equivariant quasi-isometries of `ℍⁿ` to `Sⁿ⁻¹`
  through this statement and 4.5.

*Needs:* §§3.2, 4.1; CoarseGeometryOfGroupsDictionary §§1.2, 3.2, 4.3; §1.1.

### 4.4 The boundary of a hyperbolic group

For a hyperbolic group `G` prove (DK18, Lemma 11.130):

- `∂G` is empty iff `G` is finite, has exactly two points iff `G` is virtually infinite cyclic, and
  otherwise is infinite, perfect and of the cardinality of the continuum;
- if `|∂G| ≥ 3`, the kernel of the action of `G` on `∂G` is the largest finite normal subgroup of
  `G`;
- every infinite hyperbolic group contains an element of infinite order (Ghys–de la Harpe, Chapitre
  8, §3), to be proved following the cited proof.

**Checks.**

- `∂ℤ` and `∂(ℤ × ℤ/2)` have two points. The infinite dihedral group acts on its two boundary points
  with kernel its infinite cyclic subgroup of translations, which is not finite: the hypothesis
  `|∂G| ≥ 3` in the kernel statement is needed.

*Needs:* §§3.4, 4.1, 4.3; CoarseGeometryOfGroupsDictionary §§1.5, 4.1, 4.3; Mathlib
`IsVirtuallyCyclic`, `Cardinal.continuum`.

### 4.5 Examples of boundaries

Prove:

- *Trees.* For a locally finite simplicial tree with unit edges, viewed through its vertex set with
  the graph metric (Mathlib `SimpleGraph.dist`), `∂T` is the set of ends (Dictionary §1.5, Mathlib
  `SimpleGraph.end`), homeomorphically for the end topology.
- *Free groups.* For `n ≥ 2`, `∂(FreeGroup (Fin n))` is homeomorphic to the Cantor set
  (`Cardinal`-free form: a nonempty compact metrizable perfect totally disconnected space, by
  Brouwer's characterization, which is stated here as a target for compact metrizable spaces).
- *Hyperbolic space.* `ℍⁿ`, in GeometricTopology's model, is Gromov hyperbolic with the constant of
  `ℍ²` (every geodesic triangle lies in a totally geodesic copy of `ℍ²`), and `∂ℍⁿ ≃ₜ Sⁿ⁻¹` through
  the ball model, geodesic rays from the centre corresponding to unit vectors. For `n = 2` this is
  stated for Mathlib's `UpperHalfPlane` and Tau Ceti's `TauCeti.PoincareDisc`, with the Dictionary's
  §3.1 Check giving the constant.
- *Cocompact groups.* A discrete group acting properly discontinuously and cocompactly by isometries
  on `ℍⁿ` is hyperbolic with `∂Γ ≃ₜ Sⁿ⁻¹` (1.1, 4.3); in particular the fundamental group of a
  closed hyperbolic manifold (GeometricTopology §7.1).
- *Surface groups.* For `g ≥ 2`, Tau Ceti's `TauCeti.SurfaceGroup.Orientable g 0` is hyperbolic with
  boundary a circle, through the side pairing of the regular hyperbolic `4g`-gon with angles
  `2π/4g`, to which FuchsianOrbifolds §2.3 (Poincaré's polygon theorem) applies.

**Checks.**

- `∂ℤ²` is not defined: `ℤ²` is not hyperbolic (Dictionary §4.1 Check).
- `∂(ℤ/2 ∗ ℤ/3)` is a Cantor set: `PSL(2, ℤ)` is virtually free of rank two.

*Needs:* §§4.1–4.4, §1.1; CoarseGeometryOfGroupsDictionary §§1.5, 3.1, 3.2, 4.3; GeometricTopology
§7.1; FuchsianOrbifolds §2.3; Mathlib `UpperHalfPlane`, `SimpleGraph.end`, `Metric.sphere`; Tau Ceti
`TauCeti.PoincareDisc`, `TauCeti.SurfaceGroup.Orientable`.

### Examples

`ℝ`, trees and free groups, `ℍⁿ`, closed hyperbolic manifolds, surface groups, `PSL(2, ℤ)`.

### Dependencies

Layer 3 and Dictionary §3.2. 4.2 needs 4.1; 4.3 needs 4.1 and Layer 1; 4.4 needs 4.3; 4.5 needs
4.1–4.4, GeometricTopology §7.1 and FuchsianOrbifolds §2.3.

## Layer 5: hyperbolic groups

### 5.1 Hyperbolicity of groups

Prove:

- `Group.isHyperbolic_iff`: for every finite generating family `P` of `G`, `Group.IsHyperbolic G`
  iff `P.IsHyperbolicWith δ` for some `δ`; the Dictionary's §4.1 form (some finite generating set)
  is equivalent. Route: the word metric is `½`-dense and isometrically embedded in the Cayley
  graph's vertex set; apply 3.3 to the vertex form of the Dictionary's §4.1 and to Dictionary §1.4.
- hyperbolicity of groups is a quasi-isometry invariant; hence it passes to and from finite-index
  subgroups and across finite kernels (1.2);
- a group acting geometrically on a geodesic Gromov hyperbolic space is hyperbolic, and a hyperbolic
  group acts geometrically on no geodesic space that is not hyperbolic (1.1, 3.3; DK18, Observation
  11.125);
- a product `G × H` of two infinite finitely generated groups is not hyperbolic.

**Checks.**

- `ℤ × ℤ/2` is hyperbolic: the hypothesis that both factors are infinite is needed.
- `ℤ` with the family `(1)` is `0`-hyperbolic, while for the family `(1, 2)` the base point `0` and
  the points `1, 3, 2` give `(1|3)_0 = (3|2)_0 = 1` and `(1|2)_0 = 1/2`, forcing `δ ≥ 1/2`: the
  constant depends on the family, its existence does not.

*Needs:* §§1.1, 1.2, 3.3; CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1.

### 5.2 Dehn presentations and the linear isoperimetric inequality

For a presentation `P : Group.Presentation G ι` (Mathlib) define `P.IsDehn`: every nontrivial
reduced word `w ∈ P.lift.ker` contains a subword `u` such that `u v⁻¹` is a cyclic conjugate of a
relator or its inverse for some word `v` with `|v| < |u|`. Define the area of `w ∈ P.lift.ker` as
the least `n` such that `w` is a product of `n` conjugates of relators and their inverses
(`Presentation.area`). Prove:

- *Dehn presentations exist* (DK18, Lemma 11.150; BH III.Γ.2.6): for a `δ`-hyperbolic group with
  finite generating family `P` and Rips constant `δ`, the relators "all words of length at most
  `12δ` that represent `1`" (with `δ` replaced by `max δ 1`) form a finite Dehn presentation, which
  is DK18's constant;
- *linear isoperimetric inequality*: for a Dehn presentation, `area w ≤ |w|`; hence every hyperbolic
  group is finitely presented (`Group.IsFinitelyPresented`, DK18, Corollary 11.148) and satisfies a
  linear isoperimetric inequality for every finite presentation (DK18, Theorem 11.146, Corollary
  11.149: changing the finite presentation changes area by a linear amount);
- a nonempty word all of whose subwords of length at most `k` are geodesic, `k > 8δ`, represents a
  nontrivial element (3.4; this is the step behind the first item).

**Checks.**

- The free group on its basis with no relators is Dehn, vacuously; `⟨a | a²⟩` is a Dehn presentation
  of `ℤ/2`.
- `⟨a, b | aba⁻¹b⁻¹⟩` is not Dehn: `aⁿbⁿa⁻ⁿb⁻ⁿ` has area `n²`.

*Needs:* §§3.4, 5.1; Mathlib `Group.Presentation`, `Group.IsFinitelyPresented`, `FreeGroup.reduce`,
`FreeGroup.norm`.

### 5.3 The word and conjugacy problems

For a finite generating family `P : Group.Generators G (Fin n)` of a hyperbolic group prove:

- *word problem* (`Group.IsHyperbolic.computablePred_wordProd_eq_one`): the predicate `w ↦
  P.wordProd w = 1` on `List (Fin n × Bool)` is `ComputablePred`; route: Dehn's algorithm for a Dehn
  presentation from 5.2, which terminates since each step shortens the word;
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

For a finite generating family `P` and `d ≥ 0`, define the *Rips complex* `ripsComplex P d : SSet`
(Mathlib's simplicial sets): its `k`-simplices are the maps `Fin (k + 1) → G` whose values are
pairwise at `d_P`-distance at most `d`, with faces and degeneracies by precomposition; `G` acts on
the left by simplicial automorphisms. Prove:

- *the cone lemma* (BH III.Γ.3.23; DK18, Theorem 11.211): for a Rips `δ`-hyperbolic group and `d ≥
  4δ + 2`, every finite simplicial subset of `ripsComplex P d` is contained in a cone, a simplicial
  subset of the form `{v} ∗ K'`; consequently `ripsComplex P d` is acyclic (integral homology
  `SSet.homologyFunctor ℤ n` that of a point) and its geometric realization (`SSet.toTop`) is
  contractible (`ContractibleSpace`): every compact subset lies in a finite subcomplex, which is
  null-homotopic in the realization of its cone, so the realization is weakly contractible, and
  Whitehead's theorem for geometric realizations of simplicial sets, proved in this section, gives
  contractibility;
- the action of `G` on the nondegenerate simplices has finite stabilizers and finitely many orbits
  in each dimension, and nondegenerate simplices have dimension at most `|B(1, d)| − 1`;
- *finiteness.* A hyperbolic group is of type `FP_∞` over `ℤ` (FinitenessAndDualityOfGroups §1.2,
  `IsOfTypeFPn ℤ G ⊤`): the normalized chains of `ripsComplex P d` form a finite-length resolution
  of `ℤ` by finite sums of permutation modules `ℤ[G/F]` with `F` finite, each of type `FP_∞` over
  `ℤG` because finite groups are (FinitenessAndDualityOfGroups §1.2 Check); a torsion-free
  hyperbolic group is of type `FL` over every commutative ring, with `cd_ℤ G ≤ |B(1, d)| − 1`; a
  virtually torsion-free hyperbolic group has finite virtual cohomological dimension
  (FinitenessAndDualityOfGroups §§1.6, 4.1);
- *Euler characteristics.* For a virtually torsion-free hyperbolic group, the Euler characteristic
  of FinitenessAndDualityOfGroups §4.4 is defined; for a closed orientable surface group of genus
  `g` it is `2 − 2g`.

**Checks.**

- For `ℤ` with `{1}` and `d = 1`, `ripsComplex` is the ordered nerve of the line with vertices `ℤ`,
  contractible; for `d = 2` its realization is still contractible while for `ℤ²` with `d = 1` (the
  square grid, `ℤ²` not hyperbolic) the realization is the plane graph of the grid with no
  `2`-simplices, and has nontrivial `H₁`.
- For a finite group and `d ≥ diam`, `ripsComplex` is the full simplex on `G`.

*Needs:* §§2.1, 5.1; FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1, 4.4; Mathlib `SSet`,
`SSet.homologyFunctor`, `SSet.toTop`, `ContractibleSpace`.

### 5.5 Finite subgroups

Prove for a hyperbolic group `G` (DK18, Theorem 11.212; BH III.Γ.3.2):

- every finite subgroup `F` is conjugate into the ball `B(1, 4δ + 2)` (Rips constant, finite family
  `P`): route through quasi-centres, the set of points minimizing the radius of the orbit `F · 1`,
  which has diameter at most `4δ + 2` (BH III.Γ.3.3) and is `F`-invariant;
- hence `G` has finitely many conjugacy classes of finite subgroups, and the orders of finite
  subgroups are bounded (`∃ N, ∀ F finite, Nat.card F ≤ N`); in particular every torsion subgroup is
  of bounded exponent, and is finite by 6.4.

**Checks.**

- In `ℤ/2 ∗ ℤ/2` there are two conjugacy classes of nontrivial finite subgroups.
- An infinite direct sum of copies of `ℤ/2` has infinitely many conjugacy classes of finite
  subgroups and is not hyperbolic (not finitely generated).

*Needs:* §§2.1, 5.1; CoarseGeometryOfGroupsDictionary §1.4; Mathlib `Subgroup`, `IsConj`.

### Examples

Free groups, `ℤ/2 ∗ ℤ/2`, `ℤ × ℤ/2`, surface groups, `ℤ²` as a non-example.

### Dependencies

Layers 1–4. 5.2 needs 3.4 and 5.1; 5.3 needs 5.2; 5.4 needs 5.1 and FinitenessAndDualityOfGroups
Layers 1 and 4; 5.5 needs 5.1.

## Layer 6: elements and elementary subgroups

`G` is a hyperbolic group with a finite generating family `P`.

### 6.1 Elements of infinite order

Define the stable translation length `τ(g) = lim |gⁿ|_P / n` (the limit exists by subadditivity,
Mathlib `Subadditive.lim`). Prove:

- `τ(g) > 0` iff `g` has infinite order; the map `n ↦ gⁿ` is then a quasi-isometric embedding `ℤ →
  (G, d_P)`, so `⟨g⟩` is undistorted and quasiconvex (BH III.Γ.3.10, 3.15, as cited in DK18, Remark
  11.128);
- `τ` takes rational values with bounded denominator (Gromov, 8.5.S; BH III.Γ.3.17) and is
  conjugation invariant;
- an element of infinite order is loxodromic for the action on `∂G` (Dictionary `IsLoxodromic`): it
  fixes exactly the two points `g^{±∞} = lim gⁿ`, and `gⁿ ξ → g^{+∞}` uniformly on compact subsets
  of `∂G ∖ {g^{−∞}}` (north–south dynamics); an element of finite order is not loxodromic;
- `Λ⟨g⟩ = {g^{+∞}, g^{−∞}}`, and two elements of infinite order have equal or disjoint fixed-point
  pairs.

**Checks.**

- In the free group on `a, b`, `τ(ab) = 2` and `τ(aba⁻¹) = 1`, agreeing with the translation length
  on the Cayley tree (FreeGroupsAndLimitGroups §4.6 Check).
- In `BS(1, 2)` the element `a` has infinite order and `τ(a) = 0`, so `BS(1, 2)` is not hyperbolic.

*Needs:* §§3.2, 4.1, 5.1; CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2; FreeGroupsAndLimitGroups
§4.6; Mathlib `Subadditive`, `orderOf`.

### 6.2 Centralizers and virtually cyclic subgroups

Prove (BH III.Γ §3; DK18, items 2, 3 and 5 of the list after Problem 11.127, citing BH):

- for `g` of infinite order, `⟨g⟩` has finite index in `Subgroup.centralizer {g}`; the centralizer
  is virtually infinite cyclic;
- `G` has no subgroup isomorphic to `Multiplicative (ℤ × ℤ)`; every abelian subgroup is finite or
  virtually infinite cyclic, and so is every solvable subgroup;
- an infinite cyclic normal subgroup `N = ⟨g⟩` has finite index: `G` normalizes `⟨g⟩`, so fixes
  `{g^{+∞}, g^{−∞}}` and lies in `E(g)` (6.3);
- if `gᵐ` and `hⁿ` are conjugate with `g` of infinite order, the conjugator lies in the
  commensurator of `⟨g⟩` (6.3).

Route for the first item: a commuting `h` moves the quasi-geodesic line `n ↦ gⁿ` to one at bounded
distance, so by the Morse lemma `h` lies within `R(δ, g)` of `⟨g⟩`; there are finitely many cosets
meeting a ball.

**Checks.**

- In a free group the centralizer of `g ≠ 1` is the infinite cyclic group of its maximal root
  (FreeGroupsAndLimitGroups §1.6), and `⟨g⟩` has index the exponent of `g` over its root.
- The integral Heisenberg group contains `ℤ²` and is not hyperbolic.

*Needs:* §§3.2, 6.1; FreeGroupsAndLimitGroups §1.6; Mathlib `Subgroup.centralizer`,
`IsVirtuallyCyclic`, `IsSolvable`.

### 6.3 Maximal elementary subgroups

For `g` of infinite order define `E(g)` as the stabilizer of the pair `{g^{+∞}, g^{−∞}} ⊆ ∂G`.
Prove:

- `E(g) = {h : ∃ n ≠ 0, h gⁿ h⁻¹ = g^{±n}}` (Ol'shanskii, Lemma 1.16); `E(g)` is virtually infinite
  cyclic, contains every virtually cyclic subgroup containing `g`, and is the commensurator of `⟨g⟩`
  in `G`;
- *almost malnormality*: for `h ∉ E(g)`, `E(g) ∩ h E(g) h⁻¹` is finite;
- `E(g)` is quasiconvex; its finite subgroups are bounded by 5.5.

**Checks.**

- In `FreeGroup (Fin 2)`, `E(a²) = ⟨a⟩`, malnormal.
- In `ℤ × ℤ/2`, `E((1, 0))` is the whole group.

*Needs:* §§4.4, 6.1, 6.2; Mathlib `MulAction.stabilizer`, `Subgroup.Commensurable.commensurator`,
`IsVirtuallyCyclic`.

### 6.4 Ping-pong of loxodromics and the Tits alternative

Prove:

- *independent loxodromics.* If `g, h` have infinite order and disjoint fixed-point pairs, there is
  `N` with `⟨g^N, h^N⟩` free of rank two and quasiconvex; route: north–south dynamics (6.1) and Tau
  Ceti's ping-pong lemma `TauCeti.FreeGroup.injective_lift_of_ping_pong_pair` on `∂G`,
  quasiconvexity by 3.4 applied to the reduced words;
- a non-elementary hyperbolic group contains independent loxodromics, and the pairs of fixed points
  of loxodromics are dense in `∂G × ∂G`;
- *the Tits alternative.* Every subgroup `H ≤ G` is finite, or virtually infinite cyclic, or
  contains `FreeGroup (Fin 2)` (Gromov 8.2.F; DK18, item 4 of the list after Problem 11.127, citing
  BH); in particular an infinite torsion subgroup does not exist (Ghys–de la Harpe, Chapitre 8,
  Corollaire 36), and amenable subgroups of `G` are virtually cyclic;
- a non-elementary hyperbolic group, as a discrete group, is not amenable (Tau Ceti
  `TauCeti.not_amenable_of_injective_freeGroup`).

**Checks.**

- In `PSL(2, ℤ) ≅ ℤ/2 ∗ ℤ/3` the squares of the images of `[[1, 2], [0, 1]]` and `[[1, 0], [2, 1]]`
  generate a free group (Mathlib's `Matrix.SpecialLinearGroup` and the classical ping-pong).
- `ℤ × ℤ/2` is elementary: every pair of infinite-order elements has the same fixed points.

*Needs:* §§3.4, 4.4, 6.1, 6.3; Tau Ceti `TauCeti.FreeGroup.injective_lift_of_ping_pong_pair`,
`TauCeti.not_amenable_of_injective_freeGroup`; Mathlib `FreeGroup`, `IsVirtuallyCyclic`.

### Examples

Free groups, `ℤ × ℤ/2`, `PSL(2, ℤ)`, `BS(1, 2)` and the Heisenberg group as non-examples.

### Dependencies

Layers 3–5. 6.2 needs 6.1; 6.3 needs 6.2 and 4.4; 6.4 needs 6.1 and 6.3.

## Layer 7: convergence dynamics and limit sets

### 7.1 The action on the boundary is a uniform convergence action

Define `IsUniformConvergenceAction G Y`: `IsConvergenceAction G Y` (Dictionary §5.1) and the action
on `distinctTriples G Y` is cocompact (Dictionary §2.1, `IsCocompactAction`) (DK18, Definition
11.131). Prove:

- *Freden, Tukia* (DK18, Theorem 11.132): for a proper geodesic hyperbolic space `X` with `|∂X| ≥ 3`
  and an isometric action of `G` on `X`, the action is geometric iff the induced action on `∂X` is a
  uniform convergence action. Route: the coarse centre map from distinct triples to `X` (DK18,
  Corollary 11.89, centroids of ideal triangles of diameter at most `60δ`) is equivariant and proper
  with bounded fibres.
- Hence a non-elementary hyperbolic group acts on `∂G` as a uniform convergence group, with finite
  kernel (DK18, Corollary 11.133; 4.4), and every point of `∂G` is conical (Dictionary §5.2) for
  this action.
- The convergence property (Dictionary `HasConvergenceProperty`) holds for the action of every
  hyperbolic group on `∂G`, with collapsing pairs `(lim gₙ⁻¹, lim gₙ)` (Freden).

**Checks.**

- The free group acting on its boundary: Dictionary §5.4 Check shows every point conical by hand;
  here it follows from the theorem.
- The hypothesis `|∂X| ≥ 3` is needed for the converse: the trivial group acting on `X = ℝ` induces
  a uniform convergence action on the two points of `∂ℝ` (there are no distinct triples, so the
  quotient is empty and compact), yet the action on `ℝ` is not cobounded.

*Needs:* §§4.1, 4.3, 4.4; CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2.

### 7.2 Limit sets of subgroups

For `H ≤ G` hyperbolic, prove:

- `ΛH` (Dictionary `limitSet H (∂G)`) is the set of limits in `Ḡ` of sequences of pairwise distinct
  elements of `H`; it depends only on the commensurability class of `H` up to finite index, and
  `Λ(gHg⁻¹) = g ΛH`;
- `ΛH` is empty iff `H` is finite, has two points iff `H` is virtually infinite cyclic, and
  otherwise is perfect; for infinite `H` it is the unique minimal nonempty closed `H`-invariant
  subset of `∂G` (Coornaert, Theorem 5.1, as stated in Halder–Sardar, Lemma 3.10);
- a point `ξ ∈ ∂G` is a *conical limit point* of `H` if some (equivalently every) geodesic ray to
  `ξ` has points within a bounded distance of infinitely many elements of `H`; this agrees with the
  Dictionary's dynamical conical points of §5.2 for the action of `H` on `∂G`.

**Checks.**

- `Λ⟨g⟩ = {g^{±∞}}` (6.1).
- For the normal closure `N` of `a` in `FreeGroup (Fin 2)`, `ΛN = ∂G` although `N` has infinite
  index; `N` is not quasiconvex (Dictionary §4.2 Check), consistent with 8.2.

*Needs:* §§4.1, 6.1, 7.1; CoarseGeometryOfGroupsDictionary §§5.1, 5.2.

### 7.3 Bowditch's characterization

Prove `isHyperbolic_of_isUniformConvergenceAction` (Bowditch, *A topological characterisation of
hyperbolic groups*, Main Theorem; DK18, Theorem 11.134): if `Y` is a perfect compact metrizable
space with more than one point and `G` acts faithfully on `Y` as a uniform convergence group, then
`G` is hyperbolic and there is a `G`-equivariant homeomorphism `Y ≃ₜ ∂G`. With 7.1 this gives the
characterization: a group is non-elementary hyperbolic iff it acts on some perfect compact
metrizable space with more than one point as a uniform convergence group with finite kernel.

Route (Bowditch): from the uniform convergence action construct the annulus systems on `Y`, prove
that the resulting quasimetric on distinct triples is hyperbolic, and identify its boundary with
`Y`. The route is written out from Bowditch's paper in the section's implementation.

**Checks.**

- `PSL(2, ℤ)` acting on `ℝ ∪ {∞}` is a convergence action that is not uniform: parabolic points are
  not conical.

*Needs:* §§7.1, 7.2; CoarseGeometryOfGroupsDictionary §§2.1, 5.1; Mathlib
`TopologicalSpace.MetrizableSpace`, `PerfectSpace`.

### Examples

Free groups and surface groups acting on their boundaries; `PSL(2, ℤ)` on the circle.

### Dependencies

Layers 4 and 6. 7.2 needs 7.1; 7.3 needs 7.1 and 7.2.

## Layer 8: quasiconvex subgroups

`G` is a hyperbolic group with finite generating family `P`; quasiconvex subgroups are the
Dictionary's `IsQuasiconvex P H K`.

### 8.1 Quasiconvexity, undistortedness and independence of generators

Prove (DK18, Theorems 11.49, 11.50 and Remark 11.128; BH III.Γ §3; Halder–Sardar, Proposition 4.1):

- for `H ≤ G` the following are equivalent: `H` is quasiconvex for `P`; `H` is quasiconvex for every
  finite generating family; `H` is a `K`-quasiconvex subset (2.3) of the Cayley graph's vertex set
  for some `K`; `H` is finitely generated and undistorted (1.3);
- quasiconvex subgroups are hyperbolic and finitely presented;
- finite subgroups, finite-index subgroups and cyclic subgroups are quasiconvex; a quasiconvex
  subgroup of a quasiconvex subgroup is quasiconvex; `H` is quasiconvex iff a finite-index subgroup
  of `H` is.

**Checks.**

- The fibre subgroup of a closed fibred hyperbolic 3-manifold group is finitely generated and not
  quasiconvex (its limit set is all of `∂G`); stated as a remark, the example belonging to
  GeometricallyFiniteKleinianGroups.

*Needs:* §§1.3, 2.3, 3.3, 5.1, 6.1; CoarseGeometryOfGroupsDictionary §4.2.

### 8.2 Intersections and limit sets

Prove:

- intersections of finitely many quasiconvex subgroups are quasiconvex (GMRS, Lemma 2.7), and `Λ(H₁
  ∩ ⋯ ∩ Hₙ) = ΛH₁ ∩ ⋯ ∩ ΛHₙ` (GMRS, Lemma 2.6);
- for `H` quasiconvex, every geodesic line with both ends in `ΛH` lies within `D(δ, K)` of `H`
  (Halder–Sardar, Proposition 4.1(9), from BH III.H.1.7), every point of `ΛH` is a conical limit
  point of `H`, and `H ∪ ΛH` is closed in `Ḡ`;
- *quasiconvex subgroups act cocompactly on their limit sets*: for quasiconvex `H` with `|ΛH| ≥ 3`,
  `H` acts on `ΛH` as a uniform convergence group (7.1 applied to `H`, through 4.3);
- conversely (Swenson, main theorem), a subgroup every point of whose limit set is conical, with
  uniform bounds, is quasiconvex;
- `ΛH = ∂G` for quasiconvex `H` iff `H` has finite index (GMRS, Lemma 2.9 with `L = G`).

**Checks.**

- In `FreeGroup (Fin 2)`, `⟨a⟩ ∩ ⟨b⟩ = 1` and `Λ⟨a⟩ ∩ Λ⟨b⟩ = ∅`.
- The intersection statement for limit sets fails without quasiconvexity: in a closed fibred
  hyperbolic 3-manifold group, the fibre group `F` and a cyclic subgroup `⟨t⟩` transverse to it have
  `ΛF ∩ Λ⟨t⟩ = Λ⟨t⟩ ≠ ∅ = Λ(F ∩ ⟨t⟩)` (remark, as in 8.1).

*Needs:* §§7.1, 7.2, 8.1; Mathlib `Subgroup.inf`.

### 8.3 Commensurators and limit-set stabilizers

Prove for an infinite quasiconvex `H`:

- if `H ≤ L ≤ G` and `ΛL = ΛH`, then `[L : H] < ∞` (GMRS, Lemma 2.9); in particular `H` has finite
  index in `Stab_G(ΛH)` and in its commensurator `Subgroup.Commensurable.commensurator H`, which
  equals `Stab_G(ΛH)` (Kapovich–Short; GMRS, Lemma 2.9 and the remark after it);
- `H` has finite index in its normalizer; an infinite normal quasiconvex subgroup has finite index;
- for `H` maximal in its limit set and `g ∉ H`, `g ΛH ⊄ ΛH` (GMRS, Lemma 2.10).

**Checks.**

- `⟨a²⟩` in `FreeGroup (Fin 2)` has commensurator `⟨a⟩`, of index `2` over it.

*Needs:* §§7.2, 8.2; Mathlib `Subgroup.Commensurable.commensurator`, `Subgroup.normalizer`,
`MulAction.stabilizer`; Tau Ceti `TauCeti/GroupTheory/Commensurable.lean`.

### 8.4 Nowhere density of limit sets

Prove (Halder–Sardar, Lemma 4.2 and Corollary 4.3): if `G` is non-elementary and `H` is quasiconvex
of infinite index, then `ΛH` is nowhere dense in `∂G`; for finitely many quasiconvex subgroups `H₁,
…, Hₘ` of infinite index and a finite `S ⊆ G`, `⋃_{g ∈ S, i} g ΛHᵢ` is nowhere dense, in particular
a proper subset of `∂G`. Route: Halder–Sardar's, by minimality (7.2), north–south dynamics of a
loxodromic of `H` (6.1) and 8.2's last item, then Baire (Mathlib `BaireSpace`, compact Hausdorff).

**Checks.**

- `⟨a⟩ ≤ FreeGroup (Fin 2)`: `Λ⟨a⟩` is two points of the Cantor set.

*Needs:* §§6.1, 7.2, 8.2; Mathlib `BaireSpace`, `IsNowhereDense`.

### Examples

Cyclic and free-factor subgroups of free groups; the normal closure of a generator as a non-example.

### Dependencies

Layers 1–7. 8.2 needs 8.1; 8.3 and 8.4 need 8.2.

## Layer 9: height, width and malnormal cores

### 9.1 Height, width and almost malnormal collections

For `H ≤ G` (any group), elements `g₁, …, gₙ` are *essentially distinct* if the cosets `gᵢH` are
pairwise distinct. Define (GMRS, Definitions 0.1–0.3; AGM16, Definition 3.23, whose left-coset
convention is used):

- `Subgroup.height H : ℕ∞`: `0` if `H` is finite, otherwise the supremum of the `n` for which there
  are essentially distinct `g₁, …, gₙ` with `⋂ gᵢ H gᵢ⁻¹` infinite;
- `Subgroup.width H : ℕ∞`: `0` if `H` is finite, otherwise the supremum of the `n` for which there
  are essentially distinct `g₁, …, gₙ` with `gᵢ H gᵢ⁻¹ ∩ gⱼ H gⱼ⁻¹` infinite for all `i, j`;
- `IsAlmostMalnormal H`: `H ∩ gHg⁻¹` is finite for every `g ∉ H`; a finite family `(H₁, …, Hₘ)` is
  an *almost malnormal collection* if `Hᵢ ∩ g Hⱼ g⁻¹` is finite unless `i = j` and `g ∈ Hᵢ`.

Prove: height `≤` width; an infinite almost malnormal subgroup has height and width `1`; malnormal
(`TauCeti.IsTISubgroup`) implies almost malnormal; finite-index subgroups of `G` have finite height
and width; an infinite normal subgroup of infinite index has infinite height; for `G₀ ≤ G` of finite
index and `H₀ = H ∩ G₀`, the height of `H₀` in `G₀` is at most that of `H` in `G` (AGM16, Lemma
3.24).

**Checks.**

- The essential-distinctness clause matters: without it the single conjugate `H` repeated `n` times
  would give every infinite subgroup infinite height.
- In `BS(1, 2)`, `⟨a⟩` has infinite height: any finitely many conjugates meet in an infinite group
  (GMRS, introduction).

*Needs:* Tau Ceti `TauCeti.IsTISubgroup`; Mathlib `Subgroup`, `ENat`.

### 9.2 Quasiconvex subgroups have finite width

Prove (GMRS):

- *double coset bound* (GMRS, Lemma 1.2): if `H` is `K`-quasiconvex in a `δ`-hyperbolic group and a
  shortest element of `HgH` has length `> 2K + 2δ`, then `H ∩ g⁻¹Hg` consists of elements of length
  `< 2K + 8δ + 2`, so is finite;
- *finite height* (GMRS, Theorem 2.2; Agol, Corollary A.33) and *finite width* (GMRS, Main Theorem)
  of quasiconvex subgroups of hyperbolic groups.

**Checks.**

- The fibre group of a fibred hyperbolic 3-manifold group, normal of infinite index, has infinite
  height, so the quasiconvexity hypothesis is needed (remark, as in 8.1).

*Needs:* §§8.1, 8.2, 9.1.

### 9.3 Infinite intersections of conjugates

For `H` quasiconvex in hyperbolic `G` of height `n`, prove (AGM09, Lemma 3.4 and Corollary 3.5):
there are finitely many `H`-conjugacy classes of subgroups `H ∩ H^{g₂} ∩ ⋯ ∩ H^{gⱼ}` with `j ≤ n`
and `1, g₂, …, gⱼ` essentially distinct; each is quasiconvex (8.2) and has finite index in its
commensurator in `H` and in `G` (8.3).

**Checks.**

- For `H` almost malnormal and infinite, the only infinite such intersection up to `H`-conjugacy is
  `H` itself.

*Needs:* §§8.2, 8.3, 9.2.

### 9.4 The malnormal core and the induced peripheral structure

Define, for `H` quasiconvex in hyperbolic `G` (Agol, Definition A.5): the *malnormal core* `D` of
`H`, obtained by choosing one subgroup per `H`-conjugacy class of minimal infinite intersections of
9.3, replacing it by its commensurator in `H`, and discarding `H`-conjugate repetitions; and the
*induced peripheral structure* `P`, obtained by replacing each `D ∈ D` by its commensurator in `G`
and discarding `G`-conjugate repetitions. Prove (Agol, Remark A.6):

- `D` is a finite almost malnormal collection of quasiconvex subgroups of `H`, and `P` is a finite
  almost malnormal collection of quasiconvex subgroups of `G`;
- each element of `D` or `P` contains some infinite `H ∩ H^{g₂} ∩ ⋯ ∩ H^{gⱼ}` with finite index;
- replacing `H` by a commensurable subgroup does not change the set of elements of `G` conjugate
  into a member of `P`;
- if `H` is almost malnormal and infinite, `D = (H)` and `P = (Comm_G H)`.

That `G` is hyperbolic relative to `P` and `H` relative to `D` is
RelativelyHyperbolicGroupsAndDehnFilling's (its relatively quasiconvex and induced peripheral
structure statements, AGM09 Proposition 3.12).

**Checks.**

- For `H = ⟨a⟩ ≤ FreeGroup (Fin 2)`, malnormal: `D = (⟨a⟩)`, `P = (⟨a⟩)`.

*Needs:* §§8.3, 9.3.

### Examples

Malnormal cyclic subgroups of free groups; `⟨a⟩ ≤ BS(1, 2)` as a non-example.

### Dependencies

Layer 8. 9.1 needs only Tau Ceti and Mathlib; 9.2 needs 9.1 and Layer 8; 9.3 needs 9.2; 9.4 needs
9.3.

## Layer 10: ping-pong and quasiconvex free products

`G` is hyperbolic with a finite generating family `P`, `δ` a Gromov-form constant.

### 10.1 Ping-pong for quasiconvex subgroups

Prove `isQuasiconvex_sup_of_far` (Gitik's ping-pong): for all `δ, K` there is `C(δ, K)` such that if
`A, B` are `K`-quasiconvex subgroups, `L = A ∩ B`, and every element of `(A ∖ L) ∪ (B ∖ L)` is at
`d_P`-distance more than `C` from `L`, then the natural map `A ∗_L B → G` is injective and its image
`⟨A, B⟩` is quasiconvex (Gitik, *Ping-pong on negatively curved groups*, main theorem, in this
form). Route: a reduced word in `A ∗_L B`, written with shortest coset representatives, traces a
`k`-local quasi-geodesic with `k` growing with `C`; apply 3.4.

**Checks.**

- In `FreeGroup (Fin 2)`, `A = ⟨a³⟩`, `B = ⟨b³⟩`: `L = 1`, every nontrivial element is at distance
  `≥ 3`, and `⟨a³, b³⟩ ≅ A ∗ B` is quasiconvex.
- The distance hypothesis is needed: in `ℤ`, `A = 2ℤ` and `B = 3ℤ` give `L = 6ℤ`, the element `2 ∈ A
  ∖ L` is at distance `2` from `L`, and `A ∗_L B`, which is nonabelian, does not inject into `ℤ`.

*Needs:* §§3.4, 8.1, 8.2; Mathlib `Monoid.PushoutI`; FreeGroupsAndLimitGroups §4.5.

### 10.2 Free products of conjugates

Prove `exists_conj_free_product` (the ping-pong input to Agol's Lemma 4.1): let `G` be
non-elementary hyperbolic, `H₀, H₁, …, Hₘ` quasiconvex subgroups of infinite index, and `F ⊆ G ∖ H₀`
finite. Then there are `g₁, …, gₘ ∈ G` such that `H = ⟨H₀, H₁^{g₁}, …, Hₘ^{gₘ}⟩` is quasiconvex, `F
∩ H = ∅`, and `H` is the fundamental group of a tree of groups (FreeGroupsAndLimitGroups §4.1) with
vertex groups `H₀, H₁^{g₁}, …, Hₘ^{gₘ}` and finite edge groups; if the `Hᵢ` are torsion-free, `H` is
their free product. Proved here.

Route. By 8.4 choose loxodromics `k₁, …, kₘ` (6.4, density of fixed pairs) with pairwise distinct
fixed points outside `⋃ ΛHᵢ`; for large `n`, `gᵢ = kᵢⁿ` makes the double cosets between the
successive subgroups long, so 10.1 applies inductively (with GMRS, Lemma 1.2, bounding the
intersections), and the elements of `F`, of bounded length, are not in `H` because every element of
`H ∖ H₀` has a long normal form.

**Checks.**

- With `G = FreeGroup (Fin 2)`, `H₀ = ⟨a⟩`, `H₁ = ⟨a⟩`, `F = {b}`: `g₁ = b³` gives `⟨a, b⁻³ a b³⟩ ≅
  ℤ ∗ ℤ`, quasiconvex, not containing `b`.
- Infinite index is needed: with `H₁ = G`, `H ⊇ H₁^{g₁} = G` meets every nonempty `F`.

*Needs:* §§6.4, 8.4, 9.2, 10.1; FreeGroupsAndLimitGroups §§4.1, 4.2.

### Examples

Powers of generators in free groups; `ℤ/2 ∗ ℤ/3`.

### Dependencies

Layers 3, 6 and 8. 10.2 needs 10.1.

## Layer 11: combination theorems

Graphs of groups, their fundamental groups and Bass–Serre trees are FreeGroupsAndLimitGroups'
(§§4.1–4.10); amalgams and HNN extensions are Mathlib's `Monoid.PushoutI` and `HNNExtension`
(FreeGroupsAndLimitGroups §4.5).

### 11.1 Quasi-isometrically embedded vertex groups

Prove (AGM16, Lemma 3.20): if a finitely generated group `G` is the fundamental group of a finite
graph of groups with finitely generated vertex and edge groups whose edge groups are
quasi-isometrically embedded in `G`, then the vertex groups are quasi-isometrically embedded in `G`.
Route: a geodesic word in `G` between two points of a vertex group `A_v` follows a path in the
Bass–Serre tree (FreeGroupsAndLimitGroups §4.7) that leaves and returns to the vertex `v` through
edge cosets; replace each excursion by a quasi-geodesic in the edge group, of comparable length by
the edge hypothesis. No hyperbolicity is used.

**Checks.**

- In `BS(1, 2)` the edge group `⟨a⟩` is distorted, and the vertex group `⟨a⟩` is distorted too: the
  hypothesis on edge groups is needed.

*Needs:* §1.3; FreeGroupsAndLimitGroups §§4.1, 4.2, 4.7.

### 11.2 The Bestvina–Feighn combination theorem

For an amalgam `G = A ∗_C B` or HNN extension `G = A ∗_C` (with the two inclusions `C → A`) with `A,
B` hyperbolic and the inclusions of `C` quasi-isometric embeddings, define the *annuli flare*
condition: there are `λ > 1` and `m ≥ 1` such that for every `ρ` there is `H(ρ)` with the following
property. A `ρ`-thin annulus of length `2m` is a sequence `c_{−m}, …, c_m` of elements of `C` with
`c_{i+1} = xᵢ cᵢ' xᵢ⁻¹`, where each `cᵢ'` is the image of `cᵢ` under the appropriate inclusion, the
`xᵢ` alternate between `A ∖ C` and `B ∖ C` (amalgam) or are stable letters times elements of `A`
(HNN) and have length at most `ρ`; it must satisfy `λ |c₀| ≤ max(|c_{−m}|, |c_m|)` whenever `|c₀| ≥
H(ρ)`. Prove (Bestvina–Feighn, *A combination theorem for negatively curved groups*, main theorem in
the annuli flare form; the general finite graph of groups form follows by induction over edges):

- if annuli flare, `G` is hyperbolic;
- *malnormal amalgams*: if `C` is quasiconvex in `A` and in `B` and almost malnormal in `A` or in
  `B`, annuli flare, so `A ∗_C B` is hyperbolic (Bestvina–Feighn, corollary of the main theorem);
- *HNN*: if `C` and `tCt⁻¹` are quasiconvex in `A` and the pair is conjugately separated (for `a ∈
  A`, `C ∩ a tCt⁻¹ a⁻¹` and `C ∩ aCa⁻¹` for `a ∉ C` are finite), `A ∗_C` is hyperbolic;
- *acylindrical graphs of groups*: a finite graph of hyperbolic groups with quasiconvex edge groups
  whose action on the Bass–Serre tree is `k`-acylindrical (segments of length `> k` have finite
  stabilizer) has hyperbolic fundamental group (Kapovich 2001, from Bestvina–Feighn).

The tree of Cayley graphs used in the proof is built in the section's implementation from the
Bass–Serre tree; the general theory of graphs of spaces is CubicalHierarchiesAndCombination's and is
not used.

**Checks.**

- `ℤ ∗_ℤ ℤ` with both inclusions the identity is `ℤ`, hyperbolic, though `C` is not almost
  malnormal: the malnormality hypothesis is sufficient, not necessary.
- `ℤ² = ℤ ∗_ℤ` (HNN with trivial twisting) has annuli that do not flare and is not hyperbolic.
- The double of a closed hyperbolic surface group along a maximal cyclic subgroup is hyperbolic
  (malnormal amalgam).

*Needs:* §§3.4, 5.1, 8.1, 9.1; FreeGroupsAndLimitGroups §§4.1, 4.5, 4.7, 4.9; Mathlib
`Monoid.PushoutI`, `HNNExtension`.

### 11.3 Quasiconvexity of vertex and edge groups

Prove:

- (Mitra, *Height in splittings of hyperbolic groups*, Theorem 4.6) if `G` is hyperbolic and splits
  as `A ∗_C B` or `A ∗_C` with `A, B, C` hyperbolic and the inclusions of `C` quasi-isometric
  embeddings, then `C` is quasiconvex in `G` iff `C` has finite height in `G`;
- (Kapovich 2001; AGM16, Lemma 3.20 with 8.1) in the situations of 11.2's last three items, the edge
  groups have finite height (they are almost malnormal or acylindrically embedded), hence are
  quasiconvex in `G`, and the vertex groups are quasiconvex in `G` by 11.1 and 8.1.

**Checks.**

- A closed hyperbolic 3-manifold fibring over the circle splits as an HNN extension of a surface
  group along itself, with distorted edge group of infinite height (remark, as in 8.1): finite
  height is what fails.

*Needs:* §§8.1, 9.1, 9.2, 11.1, 11.2.

### Examples

Doubles of surface groups along cyclic subgroups; `BS(1, 2)` and `ℤ²` as non-examples.

### Dependencies

Layers 1, 3, 5, 8 and 9; FreeGroupsAndLimitGroups Layer 4. 11.2 needs 11.1's setting; 11.3 needs
11.1 and 11.2.

## Downstream consumers

- **RelativelyHyperbolicGroupsAndDehnFilling**: convergence actions on boundaries (7.1), limit sets
  and conical points (7.2), Bowditch's characterization (7.3) as the absolute case of Yaman's
  theorem, quasiconvex subgroups (Layer 8), height and the induced peripheral structure (9.2–9.4),
  local-to-global quasi-geodesics (3.4).
- **GeometricallyFiniteKleinianGroups**: the boundary and its examples (4.1–4.5), limit sets of
  subgroups (7.2), quasiconvexity and its equivalences (8.1, 8.2).
- **CATZeroSpacesPartII**: the ray model of the boundary (4.1), to which its §12.3 adds the
  comparison of the cone topology with the Gromov topology.
- **CATZeroCubeComplexes**: quasiconvex subgroups (Layer 8) and the boundary (Layer 4) for Sageev's
  construction and the Bergeron–Wise criterion.
- **RightAngledArtinGroupsAndSpecialCubeComplexes**: quasiconvexity and height (Layers 8–9).
- **CubicalHierarchiesAndCombination**: combination theorems and quasiconvexity of vertex groups
  (Layer 11).
- **CubulatedHyperbolicGroupsAreVirtuallySpecial**: the malnormal core and induced peripheral
  structure (9.4, Agol Definition A.5), finite height (9.2, Agol Corollary A.33), conjugate free
  products (10.2, Agol Lemma 4.1), Bestvina–Feighn and quasiconvexity of vertex groups (11.2, 11.3,
  Agol Theorem 3.1, AGM16 Lemma 3.20).
- **SurfaceSubgroupsOfHyperbolicThreeManifolds**, **SeifertFiberedSpacesAndGraphManifolds**,
  **HyperbolizationOfHakenManifolds**: hyperbolic groups, quasiconvexity and boundaries as
  vocabulary with theorems (Layers 4–8).
- **TeichmullerGeometry** (§5.2) and **GeometricTopology** (§7.2, Mostow rigidity): boundary
  extension of equivariant quasi-isometries (4.3) and the boundaries of `ℍⁿ` and surface groups
  (4.5).
- **FinitenessAndDualityOfGroups**: hyperbolic groups as examples of type `FP_∞` and of finite vcd
  (5.4).

## Scope and ownership

This roadmap owns the theorems about absolute Gromov hyperbolicity of spaces and groups: the
Švarc–Milnor lemma and undistorted subgroups (Layer 1); thin triangles, polygons, tree
approximation, quasiconvex sets and projections (Layer 2); taming, the Morse lemma, quasi-isometry
invariance and the local-to-global principle (Layer 3); compactness of the bordification, the ray
model, visual metrics, boundary extension of quasi-isometries and examples of boundaries (Layer 4);
independence of generators, Dehn presentations, the word and conjugacy problems, the Rips complex
and finite subgroups (Layer 5); translation length, centralizers, `E(g)`, ping-pong of loxodromics
and the Tits alternative (Layer 6); uniform convergence on the boundary, limit sets of subgroups and
Bowditch's characterization (Layer 7); quasiconvex subgroups (Layer 8); height, width, malnormal
cores and induced peripheral structures (Layer 9); ping-pong of quasiconvex subgroups (Layer 10);
and the combination theorems of Bestvina–Feighn, Kapovich and Mitra with AGM16 Lemma 3.20 (Layer
11).

Not restated, used from CoarseGeometryOfGroupsDictionary: every definition listed in the
Conventions, and the facts the Dictionary proves (one base point suffices; the four-point condition,
Gromov's inequality and slim triangles are equivalent, with `3δ`; quasiconvex subgroups are finitely
generated; the convergence property implies convergence; limit sets are closed). The Dictionary's
"not treated" list routes the Švarc–Milnor lemma to QuasiIsometries
(https://github.com/TauCetiProject/TauCetiRoadmap/pull/6800, its §§4.3–4.4) and the Morse lemma and
quasi-isometry invariance of hyperbolicity to HyperbolicGroups
(https://github.com/TauCetiProject/TauCetiRoadmap/pull/6802, its §§3.1, 3.2 and 4.2). Those pull
requests are open; this roadmap proves the three statements in 1.1, 3.2 and 3.3, each written as a
self-contained section whose statement is all that later sections use, so that each becomes a
citation of #6800 or #6802 if those land first. The other statements the Dictionary cites without
proof (boundary extension, the ray model, Tukia's theorem, quasiconvexity versus undistortedness)
are proved in 4.3, 4.1, 7.1 and 8.1.

Left to other roadmaps:

- RelativelyHyperbolicGroupsAndDehnFilling: everything relative to peripheral subgroups, including
  geometrically finite convergence actions, Yaman's theorem, relative quasiconvexity, that `G` is
  hyperbolic relative to the induced peripheral structure of 9.4, and Dehn filling.
- CATZeroSpacesPartII: that `CAT(κ)` spaces with `κ < 0` are Gromov hyperbolic (its §3.5, BH
  III.H.1.2), the flat plane theorem (its §11.3, BH III.H.1.5), and the cone topology on the visual
  boundary of a CAT(0) space with its comparison with the Gromov topology (its §12.3, which uses
  4.1).
- GeometricallyFiniteKleinianGroups: the Kleinian side (`∂Γ ≅ Ĉ` for cocompact Kleinian groups,
  geometrically finite ⇔ quasiconvex, quasi-Fuchsian limit sets), and the fibre-subgroup remarks of
  8.1, 8.2 and 9.2.
- CubicalHierarchiesAndCombination: graphs of spaces and hierarchies;
  CubulatedHyperbolicGroupsAreVirtuallySpecial: Agol's Theorem A.31 (height equals multiplicity),
  Lemma 4.1 itself and Theorem 3.1 itself.
- FreeGroupsAndLimitGroups: graphs of groups, Bass–Serre theory, free-group centralizers, and the
  `ℝ`-tree and Rips machine material used for limit groups.

Prior art and overlap. Besides the routing above, the open pull requests #6800 and #6802, from a
series following *Office Hours with a Geometric Group Theorist*, overlap as follows: #6800 also
proves the finite-index and finite-kernel consequences of Švarc–Milnor (here 1.2); #6802 also proves
the equivalence of the four-point and slim-triangle conditions (here Dictionary §3.1, with 2.1
adding thin triangles and insize), independence of generators and invariance under geometric actions
(here 5.1), local geodesics (here 3.4), Dehn presentations, finite presentability, the linear area
bound and the word problem (here 5.2, 5.3), and quasi-isometrically embedded cyclic subgroups,
virtually cyclic centralizers and the absence of `ℤ²` (here 6.1, 6.2). In the same series
DehnFunctions (https://github.com/TauCetiProject/TauCetiRoadmap/pull/6801) touches 5.2, EndsOfGroups
(https://github.com/TauCetiProject/TauCetiRoadmap/pull/6803) touches 4.5, and AsymptoticDimension
(https://github.com/TauCetiProject/TauCetiRoadmap/pull/6805, its §4.3) proves that hyperbolic groups
have finite asymptotic dimension, which is not treated here. InjectiveMetricSpacesAndTightSpans
(https://github.com/TauCetiProject/TauCetiRoadmap/pull/3911, its §4.5) proves Lang's theorem that
the tight span of a `δ`-hyperbolic space is `δ`-hyperbolic and within `δ` of the space; it gives
another contractible proper cocompact model for a hyperbolic group, which 5.4 does not use. This
roadmap cites all of these as prior art and depends on none of them.

Not treated here: Stallings' theorem and accessibility; quasi-isometric rigidity (Tukia's theorem on
uniformly quasiconformal groups, Sullivan, Schwartz); asymptotic cones and the subquadratic
isoperimetric characterization; small cancellation theory and random groups; automatic and
biautomatic structures; residual finiteness and separability of hyperbolic groups
(ResidualFinitenessAndSubgroupSeparability and the cubulation roadmaps); acylindrical hyperbolicity;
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
- `GroupTheory/SpecificGroups/VirtuallyCyclic.lean`: `IsVirtuallyCyclic`;
  `GroupTheory/Commensurable.lean`: `Subgroup.Commensurable.commensurator`; `Subgroup.centralizer`,
  `Subgroup.normalizer`, `Subgroup.FiniteIndex`, `Subgroup.index`, `IsSolvable`, `orderOf`,
  `MulAction.stabilizer`.
- `GroupTheory/CoprodI.lean`: `Monoid.CoprodI.lift_injective_of_ping_pong`,
  `FreeGroup.injective_lift_of_ping_pong`; `GroupTheory/PushoutI.lean`: `Monoid.PushoutI`;
  `GroupTheory/HNNExtension.lean`: `HNNExtension`.
- `Computability/Partrec.lean` and `Computability/Primrec.lean`: `ComputablePred`, `Primcodable`.
- `AlgebraicTopology/SimplicialSet/*`: `SSet`, `SSet.toTop`; `SSet.homologyFunctor` as used by
  FinitenessAndDualityOfGroups; `Topology/Homotopy/HomotopyGroup.lean`: `HomotopyGroup`.
- `Topology/MetricSpace/HausdorffDistance.lean`: `Metric.hausdorffEDist`, `Metric.infDist`;
  `Topology/MetricSpace/Thickening.lean`: `Metric.cthickening`; `ProperSpace`, `CompactSpace`,
  `TopologicalSpace.MetrizableSpace`, `PerfectSpace`, `BaireSpace`, `IsNowhereDense`,
  `ProperlyDiscontinuousSMul`, `IsIsometricSMul`.
- `Analysis/Complex/UpperHalfPlane/Metric.lean`: `UpperHalfPlane`, `UpperHalfPlane.cosh_dist`;
  `Combinatorics/SimpleGraph/*`: `SimpleGraph.mulCayley`, `SimpleGraph.dist`, `SimpleGraph.IsTree`,
  `SimpleGraph.end`; `Analysis/Subadditive.lean`: `Subadditive`.
- Open pull requests followed in shape: mathlib4#43723 (`Metric.IsHyperbolicWith`,
  `Metric.IsHyperbolic`, file `Topology/MetricSpace/Hyperbolic.lean`) and mathlib4#44339
  (`Group.Generators.IsHyperbolicWith`, `Group.IsHyperbolic`, file
  `Geometry/Group/Hyperbolic.lean`).

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsGeodesicSegment`,
  `TauCeti.IsGeodesicSpace`, `TauCeti.IsLengthSpace`.
- `TauCeti/GroupTheory/FreeGroup/PingPong.lean`:
  `TauCeti.FreeGroup.injective_lift_of_ping_pong_pair`,
  `TauCeti.FreeGroup.injective_lift_of_ping_pong_zpow`; used in 6.4.
- `TauCeti/GroupTheory/Amenable/FreeGroup.lean`: `TauCeti.not_amenable_of_injective_freeGroup`; used
  in 6.4.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup` (malnormal); used in 9.1.
- `TauCeti/GroupTheory/Commensurable.lean`: commensurators under injective maps; used in 8.3.
- `TauCeti/GroupTheory/SurfaceGroup/Basic.lean`: `TauCeti.SurfaceGroup.Orientable`; used in 4.5.
- `TauCeti/Analysis/Complex/Conformal/Poincare/MetricSpace.lean`: `TauCeti.PoincareDisc`; used in
  4.5.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.1 close maps; §1.2 coarse Lipschitz maps, quasi-isometric embeddings and quasi-isometries; §1.3
  quasi-geodesics; §1.4 word metrics, `dist_cayleySimpleGraph`, `wordLength_le_iSup_mul_wordLength`;
  §1.5 ends; §1.6 coarse equivalences (a Check of 1.1).
- §2.1 `IsCocompactAction`, `IsCoboundedAction`; §2.2 `IsMetricallyProperAction`,
  `IsGeometricAction`, `isGeometricAction_iff`.
- §3.1 `IsHyperbolicWith`, `IsRipsHyperbolicWith`, `isHyperbolicWith_two_mul_of_basepoint`; §3.2 the
  sequential boundary, extended Gromov product, bordification topology, geodesic rays and the map
  from rays to the boundary; §3.3 `isHyperbolicWith_three_mul`, `isRipsHyperbolicWith_three_mul`.
- §4.1 hyperbolic groups; §4.2 `IsQuasiconvex`, `IsQuasiconvex.exists_prod_eq`; §4.3 the boundary of
  a hyperbolic group.
- §5.1 `distinctTriples`, `IsConvergenceAction`, `HasConvergenceProperty`, `limitSet`; §5.2
  `IsLoxodromic`, conical points.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §1.1 conjugacy in free groups (5.3); §1.6 centralizers in free groups (6.2 Check); §4.1
  `GraphOfGroups`; §4.2 `GraphOfGroups.π₁`; §4.5 comparison with `Monoid.PushoutI` and
  `HNNExtension`; §4.6 `GTree` and translation length; §4.7 `GraphOfGroups.bassSerreTree`; §4.9 the
  elliptic–hyperbolic dichotomy. Used in Layers 5, 6, 10 and 11.

### From TauCetiRoadmap.FinitenessAndDualityOfGroups

- §1.2 `IsOfTypeFPn`, type `FL`; §1.6 finite-index subgroups; §4.1 virtual cohomological dimension;
  §4.4 Euler characteristics. Used in 5.4.

### From TauCetiRoadmap.GeometricTopology

- §7.1 hyperbolic space `ℍⁿ` (`TauCeti.UpperHalfSpace`, the ball model) and closed hyperbolic
  manifolds as quotients by cocompact discrete groups. Used in 4.5.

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
  11 (1998), 643–667.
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
- [Git99] R. Gitik, *Ping-pong on negatively curved groups*, J. Algebra 217 (1999), 65–72.
- [BF92] M. Bestvina and M. Feighn, *A combination theorem for negatively curved groups*, J.
  Differential Geom. 35 (1992), 85–101; *Addendum and correction*, J. Differential Geom. 43 (1996),
  783–788.
- [Kap01] I. Kapovich, *The combination theorem and quasiconvexity*, Internat. J. Algebra Comput. 11
  (2001), 185–216.
- [Mit04] M. Mitra, *Height in splittings of hyperbolic groups*, Proc. Indian Acad. Sci. Math. Sci.
  114 (2004), 39–54; arXiv:math/0403125; Theorem 4.6.
- [AGM09] I. Agol, D. Groves and J. F. Manning, *Residual finiteness, QCERF, and fillings of
  hyperbolic groups*, Geom. Topol. 13 (2009), 1043–1073; arXiv:0802.0709v2; Lemma 3.4, Corollary
  3.5.
- [AGM16] I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special
  quotient theorem*, Forum Math. Pi 4 (2016); arXiv:1405.0726; Definition 3.23, Lemmas 3.20, 3.24.
- [Agol] I. Agol, *The virtual Haken conjecture* (with an appendix by I. Agol, D. Groves and J.
  Manning), Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810; Theorem 3.1, Lemma 4.1, Definition
  A.5, Remark A.6, Corollary A.33.
- Prior art: TauCetiRoadmap pull requests #6800 (QuasiIsometries), #6801 (DehnFunctions), #6802
  (HyperbolicGroups), #6803 (EndsOfGroups), #6805 (AsymptoticDimension), following M. Clay and D.
  Margalit (eds.), *Office Hours with a Geometric Group Theorist*, Princeton University Press
  (2017); #3911 (InjectiveMetricSpacesAndTightSpans), after U. Lang, *Injective hulls of certain
  discrete metric spaces and groups*, J. Topol. Anal. 5 (2013), 297–331.
