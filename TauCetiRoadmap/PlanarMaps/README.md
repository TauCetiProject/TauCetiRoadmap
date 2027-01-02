# Roadmap: planar maps: enumeration and bijections with labelled trees

**Summary.** A planar map is a connected graph drawn on the sphere, considered up to
orientation-preserving homeomorphism. This roadmap treats maps combinatorially: a map is a finite
set of darts (half-edges) with two permutations, the rotation `σ` around vertices and the
fixed-point-free involution `α` pairing the two darts of an edge; the faces are the cycles of
`φ = σ ∘ α`. A map with `n` darts is thus a Tau Ceti permutation triple whose second permutation
is a fixed-point-free involution, and its Euler characteristic, connectedness, genus and rooted
rigidity are those of the triple. The edge orbits give the underlying multigraph. Two
constructions supply the enumerative and probabilistic results below. Labelled trees encode
pointed maps and their distances. Deleting the root edge decomposes a planar map with a
distinguished outer face and gives Tutte's equation for bipartite disk partition functions.

Headline theorems:

- **Maps are permutation triples.** Maps on any finite dart type are equivalent to Tau Ceti's
  permutation triples whose second permutation is a fixed-point-free involution, compatibly with
  the root, the faces and their degrees, relabelling and the Euler characteristic; so a connected
  map has `V − E + F = 2 − 2g ≤ 2` for an integer genus `g ≥ 0` (Tau Ceti's theorem for triples).
- **Tutte's formula.** For `n ≥ 1` there are `2 · 3ⁿ (2n)! / (n! (n + 2)!)` rooted planar maps
  with `n` edges, and as many rooted planar quadrangulations with `n` faces. More generally the
  number of rooted planar maps with `nₖ` faces of degree `2k` for each `k`, `F` faces and
  `N = Σ k nₖ ≥ 1` edges is `2 · N! / ((N + 2 − F)! Π nₖ!) · Π C(2k − 1, k − 1)^nₖ`.
- **Krikun's formula.** For `m ≥ 1` and `p ≥ 0` (not both `m = 1`, `p = 0`), the number of rooted
  triangulations of an `m`-gon with simple boundary and `p` inner vertices, loops and multiple
  edges allowed, is `4^(p−1) (2m + 3p − 5)!! m C(2m, m) / (p! (2m + p − 1)!!)`.
- **Tutte's root-edge decomposition.** Deleting the root edge either splits the map into an
  ordered pair of disks or merges the outer face with the face across the root. Both operations
  have inverses on rooted classes, including when a component is a single vertex. Counting by
  edge number and outer degree gives Tutte's recurrence for the perimeter polynomial. For bipartite
  disks of half-perimeter `ℓ ≥ 1`, with weights on their inner faces, this gives
  `Wℓ = Σ_{k≥1} qₖ W_{ℓ+k−1} + Σ_{i+j=ℓ−1} Wᵢ Wⱼ`, with `W₀ = 1`.
- **Geodesic slices.** The boundary distances from the root vertex of a bipartite disk give a
  Dyck word. Cutting the disk along descending geodesics gives one slice per down-step.
  At height `i` this slice has depth at most `i`. The construction preserves inner faces,
  yielding the disk partition as a sum of products of bounded-slice partitions (4.7).
- **Minimal 3-orientations.** A rooted simple planar triangulation has a unique orientation
  of its inner edges with outdegree three at inner vertices, zero at outer vertices, and no
  counterclockwise directed cycle. This orientation selects a spanning tree. Its contour word
  with paired stems is the code of the triangulation with that tree by a shuffle of two Dyck
  words, and so determines the rooted triangulation (3.6).
- **Cori–Vauquelin–Schaeffer.** For `n ≥ 1`, rooted planar quadrangulations with `n` faces and a
  marked vertex `v*` are in bijection with pairs (labelled plane tree with `n` edges, sign `±1`).
  The root label is `ℓ([]) = 0` and labels change by at most `1` along edges. The label of a
  vertex, minus the minimal label, plus `1`, is its distance to `v*`. The minimum label along
  the tree path gives a lower bound on the distance between two tree vertices, and the minima
  along their contour arcs give upper bounds.
- **Bouttier–Di Francesco–Guitter and Janson–Stefánsson.** For `n ≥ 1`, rooted pointed bipartite
  planar maps with `n` edges are in bijection with pairs (labelled mobile with `n` edges, sign), a
  face of degree `2k` becoming a black vertex of degree `k`; mobiles are in bijection with plane trees with
  `n` edges, black vertices of degree `k` becoming vertices with `k` children and white vertices
  becoming leaves, and labelled mobiles with *bridge-labelled* plane trees (the labels of the
  children of a vertex, read from the vertex, go down by at most `1` per step and end at the
  vertex's own label). For a root oriented away from `v*`, the root face becomes the root vertex of
  the tree.
- **Boltzmann maps.** Take face weights `0 ≤ qₖ < ∞` for `k ≥ 1` with `qₖ > 0` for some `k ≥ 2`
  (the weight hypothesis (W) of the Conventions), and let `Zₙ₊₁(w)` be the total weight of plane trees with
  `n + 1` vertices for the weights `w₀ = 1` and `wₖ = C(2k − 1, k − 1) qₖ`, `k ≥ 1`. For every
  `n ≥ 1` with `Zₙ₊₁(w) > 0`, the plane tree coding a rooted pointed bipartite map with `n`
  edges, drawn with probability proportional to the product of `q(deg f / 2)` over its faces `f`,
  is the simply generated tree with weights `w` and `n + 1` vertices; for the other `n` no map with
  `n` edges has positive weight. Let `Z` be the total weight of all plane trees, so `Z > 1` by
  (W). When `Z < ∞`, the tree is in addition a Bienaymé–Galton–Watson (BGW) tree with offspring
  law `p₀ = 1/Z` and `pₖ = wₖ Z^(k−1)` for `k ≥ 1`,
  conditioned on its size. Without conditioning on `n`, maps with at least one edge have total
  weight `2 (Z − 1)`; when `1 < Z < ∞`, the tree of such a map drawn with probability
  proportional to its weight is that BGW tree conditioned to have at least one edge. The mobile
  itself is an alternating two-type tree. For `n ≥ 1`, a uniform rooted pointed quadrangulation
  with `n` faces is coded by a geometric BGW tree conditioned to have `n + 1` vertices. Given
  the tree, the label increments are independent and uniform in `{−1, 0, 1}`.

The roadmap builds on Mathlib's permutations and their cycles; on Tau Ceti's permutation triples
of the BelyiMaps area (0.1–0.6), whose relabelling action, connectedness, automorphisms, Euler
characteristic and genus are implemented and are the ones of maps here; and on
BienaymeGaltonWatsonTrees, whose plane trees, product weights, simply generated trees, BGW law and
size-conditioned law it uses unchanged for every tree in Layers 2–4; and on GeometricTopology,
whose code of a rooted sphere map with a distinguished spanning tree by a shuffle of two Dyck
words decodes the blossoming tree of a simple triangulation. The topological side (drawing a
combinatorial map on a surface, the Heffter–Edmonds–Ringel correspondence between cellular
drawings and rotation systems, Euler's formula for graphs embedded in surfaces, planarity of
graphs) is outside this roadmap. The relations with
the topology of surfaces, with GeometricTopology and with Foams and LinkDiagrams
are each stated once, in Scope and ownership.

Layer 1 defines combinatorial maps and their invariants. Layer 2 builds labelled trees, the
successor closure, and the Cori–Vauquelin–Schaeffer, Bouttier–Di Francesco–Guitter and
Janson–Stefánsson bijections with the reading of distances from labels. Layer 3 gives Tutte's
bijection and census, counts maps with prescribed face degrees, proves Krikun's formula,
decomposes rooted maps by deleting the root edge, and constructs the minimal 3-orientation of a
simple triangulation and opens it into a blossoming tree. Layer 4 identifies the laws of the tree codings of pointed Boltzmann maps
and enumerates bipartite disks by root deletion and by their boundary distances.

## How to read the build

Each numbered target ends with a *Needs:* line naming the targets and suppliers that its statement
and route use; every claim carries a source locator in parentheses or says that it is proved here.
`LGM` is the lecture notes of Le Gall and Miermont, `CS` Chassaing–Schaeffer, `CV` Cori–Vauquelin,
`BDG` Bouttier–Di Francesco–Guitter, `MM` Marckert–Miermont, `JS` Janson–Stefánsson, `Mz17` and
`Mz18` the two articles of Marzouk, `KM` Kortchemski–Marzouk and `K` Krikun.
`T` and `TO` refer to Tutte's census and his paper on oriented maps, `SF` to Miermont's
Saint-Flour lectures, and `C` to Curien's Peccot lectures. Page numbers follow the editions
listed under References. `Suggested.lean` declares every
Lean name that this README gives as the roadmap's own and states a selection of the targets; its
header lists which targets are stated there and which only here.

## Conventions

- **Maps are permutation triples.** A map with `n` darts is a Tau Ceti
  `TauCeti.PermutationTriple n` `t` (BelyiMaps 0.1) with `IsMapTriple t`: `t.σ1` is a
  fixed-point-free involution. Its rotation is `σ = t.σ0`, its edge involution `α = t.σ1`, and
  `t.σinf = (α σ)⁻¹`.
- **Other dart types.** The constructions of Layers 2 and 3 produce maps whose darts are pairs
  (`D × Bool`, `{d // A d} × Bool`). There a map is a `CombinatorialMap D` on a finite type `D`
  with decidable equality, with fields `σ`, `α` (`Equiv.Perm D`), `α_involutive` and `α_free`,
  read as a map triple through the equivalence `equivMapTriple e` for a numbering
  `e : D ≃ Fin n` (1.1). Only this one comparison is used; its compatibility with the invariants
  is stated in 1.2 and with relabelling and roots in 1.3.
- **Faces.** The face permutation is `facePerm = σ * α`, so `φ d = σ (α d)`: cross the edge of
  `d`, then turn to the next dart around the vertex reached. Vertices, edges and faces are the
  cycles of `σ`, `α`, `φ`, fixed points included, as quotients by Mathlib's
  `Equiv.Perm.SameCycle.setoid`; they are counted with Tau Ceti's `TauCeti.orbitCount`. A dart `d`
  starts at the vertex of `d` and lies in the face of `d`; degrees are cycle lengths,
  `Function.minimalPeriod`. Since `α φ α = α σ = σinf⁻¹`, the face of `d` is the `σinf`-cycle of
  `α d`, with the same length. Loops and multiple edges are allowed everywhere except in 3.6,
  which assumes a simple triangulation.
- **The three-permutation design.** A combinatorial-map structure proposed to Mathlib and discussed
  on the Lean Zulip has three fields `vertexPerm`, `edgePerm`, `facePerm`
  on the darts, with `edgePerm` a fixed-point-free involution and
  `facePerm * edgePerm * vertexPerm = 1`. This roadmap keeps two fields, `σ` and `α`, and derives
  the faces, because a map is read as a Tau Ceti `PermutationTriple`, whose constructor `ofTwo`
  produces the third permutation from the first two. Under `toPermutationTriple e`, that design's
  `vertexPerm`, `edgePerm` and `facePerm` are `σ0`, `σ1` and `σinf` respectively, and its relation
  is Tau Ceti's `σinf * σ1 * σ0 = 1`. Its `facePerm` is therefore `σinf = σ0⁻¹ σ1`, the transport
  of `σ⁻¹ α`, and not this roadmap's `facePerm = σ * α`; by the previous item the face of `d` is
  the `σinf`-cycle of `α d`, so face counts and degrees agree. That design calls a map planar when
  `V − E + F = 2`; `IsPlanar` here also requires connectedness (Check in 1.2).
- **Degenerate maps.** Connectivity of a permutation triple requires a sheet, and rooting
  requires a dart. The vertex map has one vertex and no darts. In 3.5 it is a separate
  perimeter-zero disk, with one boundary corner for gluing, and has disk weight one in 4.6.
  MM's convention in 4.3 also assigns the vertex map weight one.
  - Check: on `Fin 2` with `α` the swap, `σ = 1` is the single edge (`V = 2`, `F = 1`, one face
    of degree `2`) and `σ` the swap is the loop (`V = 1`, `φ = 1`, two faces of degree `1`).
    Taking the faces to be the cycles of `σ` would give the loop one face.
- **Orientation.** `σ` turns clockwise. For a plane tree drawn as a map (1.7), `φ` is the contour
  exploration and `σ d` is the next dart from the same vertex in contour order. Layer 2 uses
  this orientation throughout. For a rooted map, mirror the rotations and reverse the root
  dart to preserve the root face under the face correspondence of the mirror image (1.4); 4.4
  uses this for the root face. At a fixed root dart, the mirror selects the original face on
  the opposite side of the root edge. For a labelled
  mobile, reversing the cyclic orders with the labels fixed can violate the clockwise unit-drop
  condition (2.5).
- **Rooting and counting.** A rooted map is a map with a distinguished dart, the root; a pointed
  map has in addition a distinguished vertex. Maps with `n` edges are counted on the dart type
  `Fin (2n)` rooted at `0`, up to relabellings `τ ∈ Perm D` that fix the root
  (`relabel τ` conjugates `σ` and `α`, which on triples is Tau Ceti's action `τ • t`); these
  classes are `RootedClass` and `PointedRootedClass`. For a connected map a root-fixing
  relabelling onto itself is the identity (BelyiMaps 0.4, through 1.3), so classes are counted by
  dividing labelled maps by `(2n − 1)!`. This is the usual notion of rooted map (LGM,
  Definition 5.2, p. 29).
- **Planar.** `IsConnected`, `eulerChar` and `genus` are those of the triple (Tau Ceti), and
  `eulerChar = V − E + F` (1.2). `IsPlanar` means connected with `V − E + F = 2`. Plane trees are
  planar maps with one face (`IsTree`). Bipartite means a two-colouring of vertices that every edge
  changes.
- **Trees.** Finite plane trees are BienaymeGaltonWatsonTrees' plane trees, written `PlaneTree`:
  Tau Ceti's `TauCeti.PlaneTree` with unit labels (rose trees with Ulam–Harris addresses, children
  numbered from `1`); `size` counts vertices, so a tree with `n` edges has
  `size = n + 1`. Labels are integers. A mobile is a plane tree whose even-depth vertices are white
  (the root among them) and odd-depth vertices black.
- **Two label rules.** A *labelling* (2.1, the Cori–Vauquelin–Schaeffer tree) changes by at most
  `1` along each edge, so the one-edge tree has three. A *bridge labelling* (2.6, the
  Janson–Stefánsson tree) makes the children's labels, minus the parent's, a bridge with steps
  `≥ −1` that ends at `0`, so the one-edge tree has one. "Uniform labels" on a JS tree always means
  a uniform bridge labelling.
- **Weights.** Face weights are `q : ℕ → ℝ≥0∞`, `q k` the weight of a face of degree `2k`; faces of
  odd degree get weight `0`. `N(k) = C(2k − 1, k − 1)` is the number of labellings around a black
  vertex of degree `k` (2.5), and the number of bridge labellings of the children of a vertex with
  `k` children (2.6). Probability-level identities are stated in `ℝ≥0∞`, as
  BienaymeGaltonWatsonTrees does. A probability law on a set of maps or trees is the weight divided
  by the total weight of the set, and is asserted only when that total lies in `(0, ∞)`.
  In 4.6 the outer face of a disk is distinguished and only the inner faces receive weights.
- **The weight hypothesis (W).** `q k < ∞` for every `k ≥ 1` (KM, p. 29, takes real weights), and
  `q k > 0` for some `k ≥ 2` (MM, p. 4). Under (W), `Z > 1` for the total JS weight `Z` of 4.1:
  besides the one-vertex tree, of weight `w₀ = 1`, the tree whose root has `k` leaf children has
  weight `wₖ = N(k) qₖ > 0` (`one_lt_jsPartition`). Every statement of 4.1–4.4 that involves `Z`,
  the Boltzmann law `P(q)`, the offspring laws of 4.2–4.3 or the conditionings of 4.4 assumes (W)
  unless stated with weaker hypotheses. The all-weight identities include `sum_boltzmannWeight`,
  `tsum_classWeightOfEdges`, `tsum_classWeight`, `map_boltzmannLawOfEdges`,
  `boltzmannWeight_mirror`, `exists_mirrorReverse_involution` and the disk equation of 4.6.
  The bound `one_lt_jsPartition` needs only `q k > 0` for some `k ≥ 2`. The conditioning of
  `P(q)` on size in 4.1 uses `1 < Z < ∞` and `Zₙ₊₁(w) > 0`. The fibre law of 4.2 uses a tree of
  positive mass under the fixed-size law. The edges-and-vertices bullet of 4.4 needs only
  `q k < ∞` for `k ≥ 1`. BienaymeGaltonWatsonTrees' `simplyGeneratedLaw` is the zero measure
  when its size weight `Zₙ₊₁(w)` is zero or infinite.
- **Bienaymé–Galton–Watson.** BGW abbreviates Bienaymé–Galton–Watson. The BGW tree is
  BienaymeGaltonWatsonTrees' `bgwLaw`; PopulationDynamics' `IsGaltonWatson` is the BGW process of
  its generation sizes.
- **Junk values.** `genus` is `((2 − χ)/2).toNat` and means the genus only for connected maps;
  natural subtraction is truncated; `Nat.doubleFactorial 0 = 1`. Each statement carries the
  hypotheses that exclude degenerate cases.

## Layer 1: combinatorial maps

### 1.1 Maps and their cells

Define `IsMapTriple t` for `t : TauCeti.PermutationTriple n` (`t.σ1` a fixed-point-free
involution), `CombinatorialMap`, `toPermutationTriple e` for a numbering `e : D ≃ Fin n` (Tau
Ceti's `PermutationTriple.ofTwo` of the transported `σ` and `α`, whose third component is
`(α σ)⁻¹`), the equivalence `equivMapTriple e` between `CombinatorialMap D` and the map triples of
degree `n`, `facePerm`, the orbit types `Vertex`, `Edge` and `Face`, their projections
`vertexOf`, `edgeOf` and `faceOf`,
`vertexCount`, `edgeCount`, `faceCount`, `vertexDegree` and `faceDegree`. Prove:

- `2 · edgeCount = |D|` (`two_mul_edgeCount`), since every cycle of `α` has two darts; the sums of
  the vertex degrees over vertices and of the face degrees over faces are both `|D|`;
  `vertexOf d = vertexOf d'` iff `d`, `d'` lie in one `σ`-cycle; the face of `d` visits the
  vertices of `d, φ d, φ² d, …` in order;
- **the underlying multigraph** `multigraph : Graph M.Vertex M.Edge` has the full vertex and edge
  sets. Its edge `edgeOf d` links `vertexOf d` to `vertexOf (α d)` (`isLink_edgeOf`). Two darts
  give the same edge iff they agree or are opposite (`edgeOf_eq_iff`). Every link is witnessed by
  a dart with the indicated endpoints, so a loop is precisely an edge whose two darts start at
  the same vertex (`isLoopAt_edgeOf_iff`). The cardinality of `Edge` is `edgeCount` by the
  definition of `orbitCount`. These are Tutte's vertices, edges and incidences
  (TO, §2, p. 987). His dual rotation `Pθ` in §3 is our `φ = σ α`;
- **the comparison of cells with triples** (the cell clauses of `toPermutationTriple_spec`), for
  every numbering `e`: the vertices, edges and faces of `M` are counted by `orbitCount` of `σ0`,
  `σ1`, `σinf`; the face of `d` is the `σinf`-cycle of `e (α d)`, and vertex and face degrees are
  the corresponding cycle lengths. Route: `orbitCount` is invariant under conjugation, inversion,
  commutation of a product and change of type (`orbitCount_conj`, `Equiv.Perm.orbitCount_inv`,
  `orbitCount_mul_comm`, `Equiv.orbitCount_permCongr`, Tau Ceti), with
  `σinf = (α σ)⁻¹ = α φ⁻¹ α`. (Proved here.)

The remaining clauses of `toPermutationTriple_spec` are stated where their objects are defined:
Euler characteristic and connectedness in 1.2, relabelling and rooted automorphisms in 1.3. The
equivalence `equivMapTriple` and these clauses form this roadmap's **general dart-level
equivalence**: any finite dart type, any genus, connected or not. Its relation with the sphere maps
of GeometricTopology 4.14 is stated in Scope and ownership. The carrier `CombinatorialMap` and its
map `toPermutationTriple` are this roadmap's, because every later layer's combinatorics uses them,
whatever surface realizes the map; their relation with presentations of surfaces by generalized
maps is also stated in Scope and ownership.

**Checks.**

- The single edge and the loop of the Conventions: `E = 1` for both, and the face degrees sum to
  `2 = |D|`. The single edge has triple `(1, (0 1), (0 1))`: `σinf` has one cycle, one face.
- On `Fin 4`, take `α = (0 1)(2 3)` and `σ = (0 2)(1 3)`. The edges of `0` and `2` both
  link the vertex `{0,2}` to the vertex `{1,3}`. They are distinct because `2` is neither `0`
  nor `α 0 = 1`. The two sides of the resulting digon therefore give two different edge
  coordinates in the cycle-space calculation of 1.5.
- `D = Fin 4`, `α = (0 1)(2 3)`, `σ = (0 1 2 3)`: `φ = (0 2)` and `1`, `3` fixed, so `V = 1`,
  `E = 2`, `F = 3` (two loops side by side, the "figure eight"). Here `σinf = (α σ)⁻¹ = (1 3)`,
  with fixed points `0`, `2`: the face `{0, 2}` of `φ` is the `σinf`-cycle `{α 0, α 2} = {1, 3}`,
  and the fixed faces `1`, `3` of `φ` are the fixed points `α 1 = 0`, `α 3 = 2`. Reading the face
  of `d` as the `σinf`-cycle of `d` itself would pair `0` with nothing and `1` with `3`.
- The trivial triple of degree `2` (Tau Ceti's `1`) is not a map triple: its `σ1 = 1` has fixed
  points.

*Needs:* Mathlib `Graph`, `Graph.IsLink`, `Graph.IsLoopAt`, `Equiv.Perm`, `Equiv.Perm.SameCycle.setoid`, `Function.minimalPeriod`,
`Equiv.permCongr`; Tau Ceti (BelyiMaps 0.1) `TauCeti.PermutationTriple`,
`TauCeti.PermutationTriple.ofTwo`, `TauCeti.PermutationTriple.ext_of_two`; Tau Ceti (BelyiMaps 0.5)
`TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `TauCeti.orbitCount_mul_comm`,
`Equiv.orbitCount_permCongr`.

### 1.2 Connectedness, Euler characteristic, genus

Define `IsConnected`, `eulerChar` and `genus` of a `CombinatorialMap D` as those of its triple for
the numbering `Fintype.equivFin D`, and `IsPlanar` (connected with `eulerChar = 2`). Then:

- **invariants of the triple** (the invariant clauses of `toPermutationTriple_spec`), for every
  numbering `e`: the Euler characteristic of the triple does not depend on `e` and equals
  `V − E + F`, and the triple is connected iff `M` is. Route: two numberings differ by a
  permutation of `Fin n`, whose action preserves the Euler characteristic
  (`TauCeti.PermutationTriple.eulerChar_smul`) and connectedness
  (`TauCeti.PermutationTriple.isConnected_smul_iff`); the cell counts of 1.1. (Proved here.)
- **Euler's inequality** (`IsConnected.eulerChar_le_two`): a connected map has `χ ≤ 2`, `χ` is
  even, and `χ = 2 − 2 · genus`. These are Tau Ceti's `IsConnected.eulerChar_le_two`,
  `even_eulerChar` and `IsConnected.two_sub_two_mul_genus` for the triple of the map (BelyiMaps),
  and are not proved again.
- For a map with `c` connected components, `χ ≤ 2c`: Tau Ceti's
  `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`, the components being the
  monodromy orbits.

**Checks.**

- The figure eight of 1.1 has `χ = 1 − 2 + 3 = 2` and is planar. With `σ = (0 2 1 3)` instead, `φ`
  is the single cycle `(0 3 1 2)`: `V = 1`, `E = 2`, `F = 1`, `χ = 0`, genus `1` (the torus with
  one vertex).
- Two disjoint single edges on `Fin 4`: `χ = 4 > 2`; the inequality needs connectedness, and
  `genus` is then the junk value `0`.
- A sphere map plus a disjoint torus map is not planar although `χ = 2`: on `Fin 6`, take the
  single edge on `{0, 1}` (`α = (0 1)`, `σ` fixing `0` and `1`) and the torus above shifted to
  `{2, 3, 4, 5}` (`α = (2 3)(4 5)`, `σ = (2 4 3 5)`). Then `φ = (0 1)(2 5 3 4)`, `V = 2 + 1`,
  `E = 1 + 2`, `F = 1 + 1`, and `χ = 3 − 3 + 2 = 2 + 0 = 2`, but the map is not connected. A
  definition of planarity by `χ = 2` alone would call it planar; `IsPlanar` requires
  connectedness, and `genus` is again the junk value `0`.
- The single edge and the loop have genus `0`; their triples have Euler characteristic `2`, while
  the trivial triple of degree `2` has `4` (Tau Ceti's `TauCeti.PermutationTriple.eulerChar_one`).

*Needs:* 1.1; Tau Ceti `TauCeti.PermutationTriple.isConnected_smul_iff` (BelyiMaps 0.2),
`TauCeti.PermutationTriple.IsConnected` (BelyiMaps 0.4), `TauCeti.PermutationTriple.eulerChar`, `TauCeti.PermutationTriple.eulerChar_smul`,
`TauCeti.PermutationTriple.genus`, `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, `TauCeti.PermutationTriple.even_eulerChar`,
`TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus`, `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`, `TauCeti.PermutationTriple.eulerChar_one`
(BelyiMaps 0.6); Mathlib `Fintype.equivFin`.

### 1.3 Relabelling, rooting and pointing

Define `relabel τ` (conjugation of `σ` and `α` by `τ ∈ Perm D`), `transport e` (the same
conjugation along a bijection `e : D ≃ D'` of dart types, which places the maps built on pairs of
darts in Layers 2 and 3 on `Fin (2n)`), `RootedClass P r` (maps with
property `P` modulo relabellings fixing the root `r`) and `PointedRootedClass P r` (pairs of a map
and a dart `p` marking the vertex of `p`, modulo relabellings fixing `r` and carrying the marked
vertex to the marked vertex). Prove:

- relabelling is an action of `Perm D` preserving `V`, `E`, `F`, degrees, connectedness and genus;
- **relabelling and roots on triples** (the last two clauses of `toPermutationTriple_spec`), for
  every numbering `e`: `relabel τ` is carried to Tau Ceti's action by `e.permCongr τ` (BelyiMaps
  0.2), and `relabel τ M = M` with `τ r = r` iff `e.permCongr τ` lies in the triple's
  `automorphismGroup` and fixes the sheet `e r`. Route: `smul_σ0`, `smul_σ1`, `ext_of_two` and
  `mem_automorphismGroup_iff`. (Proved here.)
- **rooted maps have no symmetry**: if `M` is connected, `relabel τ M = M` and `τ r = r`, then
  `τ = 1` (LGM, Proposition 5.1, p. 29). This is Tau Ceti's
  `eq_one_of_mem_automorphismGroup_of_apply_eq` (BelyiMaps 0.4: an automorphism of a triple with
  transitive monodromy fixing a sheet is the identity), applied through the previous clause, and
  is not proved again;
- **counting** (`natCard_rootedClass_mul`): for a property `P` of connected maps invariant under
  relabelling, `#RootedClass P r · (|D| − 1)! = #{M | P M}`, because the stabilizer of `r`, of order
  `(|D| − 1)!`, acts freely on these maps. The same holds for pointed classes with the number of
  pairs (map, vertex). (Proved here, from the rigidity above.)

**Checks.**

- `n = 1`: both maps on `Fin 2` are planar and `(2 − 1)! = 1`: two rooted planar maps (T, (5.1),
  p. 254: the single edge and the loop).
- The loop has the nontrivial automorphism `τ = swap`, which fixes no dart: rooting kills it, and
  as an unrooted map the loop has `2/|Aut| = 1` rooting.
- `n = 2`: there are `9 · 3! = 54` labelled planar maps on `Fin 4`; dividing by `4!` instead of
  `3!` would not give an integer.

*Needs:* 1.1, 1.2; Tau Ceti (BelyiMaps 0.2, 0.4) the action `TauCeti.PermutationTriple.smul_σ0`, `TauCeti.PermutationTriple.smul_σ1`,
`TauCeti.PermutationTriple.ext_of_two`, `TauCeti.PermutationTriple.automorphismGroup`,
`TauCeti.PermutationTriple.mem_automorphismGroup_iff`, `TauCeti.PermutationTriple.eq_one_of_mem_automorphismGroup_of_apply_eq`,
`TauCeti.PermutationTriple.IsConnected.isPretransitive`; Mathlib `MulAction`, `Quot`, `Nat.card`, `Nat.factorial`,
`Equiv.permCongr`.

### 1.4 Duality and the mirror image

Define `dual`: same darts and edges, rotation `φ`. Its face permutation is `σ` (since
`φ α = σ α α = σ`), so the dual of the dual is the map itself, vertices and faces are exchanged,
`χ`, the genus and connectedness are preserved, and the dual of a rooted map is rooted at the same
dart (`dual_dual_and_counts`). Planar maps are closed under duality, and so are rooted planar maps
with `n` edges. (Proved here.)

Define the **mirror image** `mirror M = (σ⁻¹, α)` (`CombinatorialMap.mirror`): the same darts and
edges, with every rotation reversed. Prove `mirror_spec`. The mirror is an involution and commutes
with relabelling (1.3). Its face permutation is `σ⁻¹ α = α φ⁻¹ α`, since `φ⁻¹ = α σ⁻¹`. Thus `α`
sends each mirror face to the original face with reversed cycle order, and at a fixed dart `d`
the mirror face has the degree of the original face of `α d`. Rooting the mirror at `α ρ`
therefore sends its root face to the original face of `ρ`. Each dart in the reversed face starts
at the end vertex of its corresponding original dart, so the boundary visits the same vertices
in reverse cyclic order. The mirror has the same vertices (the cycles of `σ⁻¹` are those of
`σ`), the same face count and Euler characteristic, and it is planar iff `M` is. (Proved here.)
Its bipartite and distance identities are in 1.5 and 1.6, and its weight in 4.4.

**Checks.**

- The dual of the single edge (`σ = 1`) has `σ* = φ = α`: it is the loop, with `V = 1`, `F = 2`.
- The figure eight (`V = 1`, `F = 3`) is dual to the path of two edges (`V = 3`, `F = 1`), whose
  middle vertex is the outer face; trees are exactly the duals of planar maps with one vertex.
- The mirror of the figure eight of 1.1 (`σ = (0 1 2 3)`) has rotation `(0 3 2 1)` and face
  permutation `(1 3)`, with `0` and `2` fixed. The dart `0` lies in a mirror face of degree `1`,
  the degree of the face of `α 0 = 1` in `M`. Its own face in `M`, `{0, 2}`, has degree `2`, so
  reading the mirror face of `d` as the original face of `d` would fail here.

*Needs:* 1.1, 1.2, 1.3.

### 1.5 Bipartite maps, quadrangulations, triangulations with a boundary

Define `IsBipartite`, `IsQuadrangulation` (every face of degree `4`) and
`IsSimpleBoundaryTriangulation r m`: the face of `r` (the hole) has degree `m`, every other face
degree `3`, and the darts `r, φ r, …, φ^(m−1) r` start at `m` distinct vertices. Prove:

- `IsPlanar.isBipartite_iff`: a planar map is bipartite iff all its faces have even degree (LGM,
  Proposition 5.2, p. 30, stated there without proof). Route (proved here), over `𝔽₂` on the
  edges of `multigraph` (1.1). Let `∂ : 𝔽₂^Edge → 𝔽₂^Vertex` send the coordinate vector of
  `edgeOf d` to the sum of the coordinate vectors of `vertexOf d` and `vertexOf (α d)` (`0`
  for a loop), and let `Z = ker ∂` be the cycle space. The kernel of the transpose consists of
  vertex functions that agree across every edge. Its dimension is one on a connected map, since
  `σ` and `α` act transitively on the darts. Thus `rank ∂ = V − 1` and `dim Z = E − V + 1`.
  The boundary `b(f) ∈ 𝔽₂^E` of a face `f` counts each edge
  once for each dart of `f` on it, modulo `2`. It lies in `Z`, and its weight `|b(f)|` has the
  parity of `deg f`, an edge with both darts in `f` contributing `0`.
  - A relation `Σ a(f) b(f) = 0` over the faces puts the coefficient `a(f(d)) + a(f(α d))`
    on the edge of `d`, where `f(d)` is the face of `d`. The relations are therefore the face
    functions that are constant across every edge. Since
    `⟨φ, α⟩ = ⟨σ, α⟩` is transitive, only `0` and the all-ones vector remain, and the `b(f)` span a
    space of dimension `F − 1`.
  - Euler's formula gives `E − V + 1 = F − 1`, so the `b(f)` span `Z`.
  - A two-colouring is a `c ∈ 𝔽₂^V` whose coboundary is the all-ones vector `𝟙 ∈ 𝔽₂^E`. The
    image of the coboundary is `Z^⊥` (it is the transpose of `∂`). So the map is bipartite iff
    `⟨𝟙, b(f)⟩ = |b(f)| ≡ deg f` is even for every face `f`.
- a planar quadrangulation with `n` faces has `2n` edges and `n + 2` vertices and is bipartite
  (LGM, p. 30); a planar map with all faces of degree `3`, `F` faces, has `3F/2` edges;
- a **planar** simple-boundary triangulation of the `m`-gon with `p` inner vertices (vertices not
  on the hole) has `2m + 3p − 3` edges and `m + 2p − 2` triangles, for `(m, p) ≠ (1, 0)`, by
  Euler's formula: `2E = m + 3(F − 1)` and `V = m + p`;
- `isBipartite_mirror_iff`: the mirror image of 1.4 is bipartite iff `M` is, since a colouring
  is constant along `σ` iff it is constant along `σ⁻¹`. The mirror also preserves a simple
  boundary: by `mirror_spec` the face of `α ρ` in the mirror visits the vertices of the face of
  `ρ` in reverse cyclic order, so they are distinct iff the original ones are. (Proved here.)

**Checks.**

- The torus of 1.2 (`σ = (0 2 1 3)`) has one face of degree `4` but its two loops prevent any
  two-colouring: planarity is needed in the first statement.
- The loop of the Conventions (`σ = α = (0 1)` on `Fin 2`) is planar, with two faces of degree
  `1`, and is not bipartite: `c (σ 0) = c 0` and `c (α 0) ≠ c 0` contradict each other. On dart
  edges, `E = V = 1` and `F = 2`. Then `dim Z = 1 = F − 1`, and each `b(f)` is the loop, of odd
  weight. Its simple graph (1.6) is one isolated vertex, with cycle space `0`. A route through that
  graph would find no odd cycle and wrongly conclude that the loop is bipartite.
- Two disjoint triangles, one of whose faces is the hole, satisfy `IsSimpleBoundaryTriangulation`
  with `m = 3` and `p = 3`, but have `E = 6`, not `2m + 3p − 3 = 12`: planarity (here,
  connectedness) is needed in the last statement.
- The single edge is the simple-boundary triangulation of the `2`-gon with no triangle
  (K, p. 3, the base case of the decomposition). The path of two edges has one face of degree `4`
  visiting its middle vertex twice: not a simple boundary.
- A triangle: `m = 3`, `p = 0`, `3` edges, `1` triangle.
- Split the quadrilateral `ABCD` along `AC`, with outer face `(AB BC CD DA)` and root `AB`, where
  `AB` denotes the dart from `A` to `B`. The mirror at `AB` selects the triangle `(AB BC CA)`
  of degree `3`. At the reversed root `BA` it selects the outer face `(BA AD DC CB)` of degree
  `4`, still with four distinct boundary vertices.

*Needs:* 1.1, 1.2, 1.4; Mathlib `ZMod`, `LinearMap.ker`, `Module.finrank`.

### 1.6 Graph distance

Define `graph`, the simple graph on vertices in which two distinct vertices are adjacent when an
edge joins them (Mathlib's `SimpleGraph.fromRel`), and `dist`, its `SimpleGraph.dist`. The two
graphs agree on adjacency between distinct vertices (`graph_adj_iff`). Prove:

- `isConnected_iff_graph_connected`: the map is connected iff `graph` is connected. A dart move
  by `σ` stays at the same vertex and a move by `α` traverses an edge. Conversely a path lifts to
  dart moves by rotating at each intermediate vertex to reach the next edge (TO, 2.1, p. 987).
  Both connectedness predicates require a nonempty carrier.
- `isEdgeCut_singleton_iff_dual_isLoopAt`: in a planar map, the singleton `{edgeOf d}` is an
  edge cut of `multigraph` iff the dual edge is a loop. The cut of a vertex set records the
  coboundary of its indicator over `𝔽₂`. The singleton therefore lies in the cut space iff its
  coordinate is zero on every cycle. By 1.5 it suffices to test face boundaries. This coordinate
  vanishes on all of them exactly when the two darts belong to the same face, which is the
  loop condition in the dual of 1.4. (Proved here.)
- Relabelling preserves distances, and so does the mirror image of 1.4 (`dist_mirror`), which
  has the same vertices and edges. In a connected bipartite map the distances to a fixed vertex
  `v` of two adjacent vertices differ by exactly `1` (MM, p. 4).

**Checks.**

- The single edge: distance `1` between its two vertices. A loop does not create an adjacency.
- The single edge is the cut of either endpoint and its dual edge is a loop. In the digon
  of 1.1 the distance between the two vertices is still `1`, but separating the vertices cuts
  both parallel edges. Each dual edge has two different incident vertices.
- The torus example of 1.2 has one face and one vertex. Both dual edges are loops, while every
  set of vertices has empty edge boundary. This checks the planarity hypothesis in the bridge criterion.
- In the figure eight every distance is `0` (one vertex).
- Two disjoint single edges, `v` an end of the first: both ends of the second are at Mathlib's
  junk distance `0` from `v`, so the parity statement needs connectedness.

*Needs:* 1.1, 1.2, 1.4, 1.5; Mathlib `Graph.Adj`, `Graph.IsEdgeCut`, `SimpleGraph.fromRel`, `SimpleGraph.dist`,
`SimpleGraph.Connected`.

### 1.7 Plane trees as maps

A plane tree `t` with `n ≥ 1` edges is the map on `Fin (2n)` read from the address-valued contour
`a = t.contourAddresses = (a₀, …, a₂ₙ)` (BienaymeGaltonWatsonTrees 2.3, `PlaneTree.contourAddresses`,
whose depths are `PlaneTree.contour` by `PlaneTree.contourAddresses_spec`): dart `i` is the step
from `aᵢ` to `aᵢ₊₁`, `φ i = i + 1 mod 2n`, `α i` is the unique `j` with
`(aⱼ, aⱼ₊₁) = (aᵢ₊₁, aᵢ)` (the same pair of consecutive addresses in reverse order: the step
crossing the same edge backwards), and `σ = φ α`; it is rooted at `0`, the step from the root `[]`
to its first child `[1]`. Write `contourAddr t i` for `aᵢ` and `IsContourMap t T` for "`T` is this
map": `t` has `n + 1` vertices, `φ` is `finRotate (2n)`, and `α` satisfies the condition above. A
predicate keeps the proof that `α` is a fixed-point-free involution out of the definition. Prove
`isContourMap_spec`. Its clauses:
- every plane tree with `n + 1` vertices has exactly one contour map, so `α` is a fixed-point-free
  involution (every edge is crossed exactly once in each direction);
- this map is a tree (`IsTree`: planar with one face);
- distinct trees have distinct contour maps, and every tree map on `Fin (2n)` is a contour map
  after a relabelling fixing `0`.

So the contour map induces a bijection between plane trees with `n + 1` vertices and
`RootedClass IsTree 0` on `Fin (2n)`; hence `natCard_rootedClass_isTree`: there are `catalan n`
rooted trees with `n` edges, by BienaymeGaltonWatsonTrees 2.6. Under this bijection the vertex of
dart `i` is the address `aᵢ`, whose degree is its number of neighbours. The vertices of `t` are
the `σ`-cycles, the root vertex is that of dart `0`, and the dart `σ d` is the next dart from the
same vertex in contour order. (LGM, p. 31, for the embedding of a plane tree; proved here.)

**Checks.**

- `n = 1`: the contour addresses are `([], [1], [])`, so `α = (0 1)`, `φ = (0 1)` and `σ = φ α = 1`:
  the single edge, the only rooted tree; the loop has two faces and is not a tree.
- `n = 2`: `catalan 2 = 2` rooted trees, the path rooted at an end and the path rooted at its
  middle vertex.

*Needs:* 1.2, 1.3; BienaymeGaltonWatsonTrees 1.1 (`PlaneTree`, `PlaneTree.size`,
`PlaneTree.degreeAt`), 2.3
(`PlaneTree.contourAddresses`, `PlaneTree.contourAddresses_spec`), 2.6 (`card_planeTree_size`);
Mathlib `catalan`, `finRotate`.

### 1.8 Deleting and contracting an edge

Let `M` be a `CombinatorialMap D`, connected or not, of any genus, with rotation `σ`, edge
involution `α` and face permutation `φ = σ α`. Define:

- `componentCount`, the number of orbits on `D` of the group generated by `σ` and `α` (the
  monodromy orbits of 1.2, one for each connected component), and the **total genus**
  `totalGenus`, the natural number `c − χ / 2` for `c = componentCount` and `χ = eulerChar`. The
  empty map has `c = χ = 0` and total genus `0`.
- `IsFirstReturn π p ρ`: the permutation `ρ` of the darts satisfying `p` sends each such dart `x`
  to the first of `π x, π² x, …` that satisfies `p`. Every permutation `π` of a finite type has
  exactly one first-return map to each predicate.
- For a dart `d` whose reversal `α d` does not lie in the `σ`-cycle of `d`, so that the edge
  `e = {d, α d}` is not a loop, put `D′ = D ∖ {d, α d}`, which `α` preserves, and let `τ` be the
  transposition of `d` and `α d`. `IsEdgeDeletion M d M′` says that `M′` is a map on `D′` whose
  edge involution is the restriction of `α` and whose rotation is the first-return map of `σ`
  to `D′`: the deletion `M ∖ e`. `IsEdgeContraction M d M′` says the same with the first-return
  map of `σ τ` in place of that of `σ`: the contraction `M / e`, whose rotation at the merged
  vertex runs through the darts of the two ends of `e`, in their cyclic orders.
- `δ ∈ {0, 1, 2}`, the number of darts among `d` and `α d` that `σ` fixes, that is, the number of
  ends of `e` of degree `1`.

Prove `two_mul_totalGenus`: `2 · totalGenus = 2c − χ` in `ℤ`, so the total genus is a natural
number with no truncation, and it equals `genus` when `M` is connected. Prove
`edgeDeletion_spec` and `edgeContraction_spec`. Their clauses, for a non-loop edge `e = {d, α d}`:

- **existence**: `M ∖ e` and `M / e` exist and are unique;
- **cells of the deletion**: it has one edge fewer, `vertexCount M − δ` vertices, and
  `faceCount M + 1 − δ` faces when `d` and `α d` lie in one face, `faceCount M − 1 − δ` otherwise;
- **cells of the contraction**: it has one edge fewer, `vertexCount M − 1` vertices and
  `faceCount M` faces, except when both ends of `e` have degree `1`, where it has
  `vertexCount M − 2` vertices and `faceCount M − 1` faces;
- **total genus**: `totalGenus (M ∖ e) ≤ totalGenus M ≤ totalGenus (M ∖ e) + 1`, with
  `totalGenus (M ∖ e) = totalGenus M` when `d` and `α d` lie in different faces; and
  `totalGenus (M / e) = totalGenus M`.

Deleting `e` lowers the number of components by one when `δ = 2`, keeps it when `δ = 1`, and
raises it by at most one when `δ = 0`, which happens only when `e` is a bridge; contracting `e`
keeps it unless `e` with its two ends is a component, which disappears.

Route.

- *Faces.* The face permutation of `M ∖ e` is the first-return map of `τ φ` to `D′`, and that of
  `M / e` is the first-return map of `φ`: evaluate the new rotation after `α` at a dart whose
  image under `φ` lies in `e`. Multiplying on the left by the transposition `τ` joins the cycles of
  `d` and `α d` when they differ and splits their common cycle otherwise (Tau Ceti
  `TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle`,
  `TauCeti.orbitCount_swap_mul_of_sameCycle`, the darts being distinct since `α` has no fixed
  point). A first-return map removes `d` and `α d` from their cycles and loses only the cycles
  contained in `{d, α d}`. Those of `τ φ` are the `δ` fixed points: `d` when `σ` fixes `α d`, and
  `α d` when `σ` fixes `d`. `φ` has a cycle inside `{d, α d}` only when `σ` fixes both darts, and
  it is then the `2`-cycle `(d α d)`.
- *Vertices and edges.* The first-return map of `σ` removes `d` and `α d` from their `σ`-cycles
  and drops the cycles of length one. `σ τ` merges the `σ`-cycles of `d` and `α d` into one
  (Tau Ceti `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle`), which loses `d` and `α d`
  and disappears only when both ends have degree `1`. Both maps lose the edge `e`.
- *Components.* The face through `d` of a bridge crosses to the side of `α d` and can come back
  only along `α d`, so the two darts of a bridge lie in one face. `δ ≥ 1` puts `d` and `α d` in
  one face as well, since `φ d = α d` when `σ` fixes `α d`, and `φ (α d) = d` when `σ` fixes `d`.
- *Total genus.* `χ` is even and at most `2c` (Tau Ceti
  `TauCeti.PermutationTriple.even_eulerChar`,
  `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`, the components being the
  monodromy orbits as in 1.2), which gives `two_mul_totalGenus`; for a connected map `c = 1` and
  the total genus is `genus` (`IsConnected.eulerChar_le_two`). Substitute the counts in
  `c − χ / 2`: when `δ = 0` and `d`, `α d` lie in one face, deletion raises `χ` by `2` and `c` by
  `0` or `1`; in every other case of deletion, and for contraction, the total genus is unchanged.

The rotation of `M ∖ e` is the surviving rotation of 3.5: for the root edge of a rooted planar
disk that is not a loop, `nextAfterRootDeletion` is its first-return map.

Tau Ceti's ribbon graphs (`TauCeti/Combinatorics/RibbonGraph/Contraction.lean`) multiply in the
opposite order: for the rotation `ρ = σ`, their faces are the cycles of `α * ρ = α σ`, conjugate
to `φ` by `α`, and contracting `e` there gives the rotation `swap d (α d) * ρ = τ σ` and keeps `d`
and `α d` as fixed points of the involution `τ α`. Since `τ` fixes `D′` pointwise and `σ τ = τ (τ σ) τ`, the first-return maps of `σ τ` and
`τ σ` to `D′` agree, so removing the two darts from that contraction gives `M / e`, and
`TauCeti.isPretransitive_closure_swap_mul_swap_mul` (contracting a non-loop edge of a connected
ribbon graph leaves it connected) gives, on the component of `e`, the clause on the components of
`M / e`.

**Checks.**

- *The single edge* deletes and contracts to the empty map: `F = 1 + 1 − 2 = 0` and
  `F = 1 − 1 = 0`, with total genus `0` before and after.
- *The triangle* has two faces, and the two darts of each edge lie in different faces. Deleting
  an edge leaves the path on three vertices, with `2 − 1 = 1` face and total genus `0`.
  Contracting one leaves a digon, with two faces and total genus `0`.
- *Deletion can lower the total genus.* On `Fin 6`, join two vertices by three edges with the same
  cyclic order of the edges at both ends: one face, `χ = 2 − 3 + 1 = 0` and total genus `1`.
  Deleting an edge leaves a digon with `1 + 1 − 0 = 2` faces and total genus `0`; contracting it
  leaves one vertex with two loops, one face and total genus `1`. With opposite cyclic orders the
  map is planar, with three faces.
- *Components.* Deleting the middle edge of the path on four vertices (one face, `δ = 0`) leaves
  two single edges: `F` goes from `1` to `2`, `χ` from `2` to `4` and `c` from `1` to `2`, so the
  total genus stays `0`. On this disconnected result `genus` is the truncation of
  `(2 − 4) / 2 = −1`, a junk value: the total genus, not `genus`, is the invariant that deletion
  controls.
- *Loops are excluded.* For the single loop, `σ = α` is the transposition of its two darts, `φ` is
  the identity and `F = 2`, with `d` and `α d` in different faces and `δ = 0`. Removing both darts
  leaves the empty map with `F = 0`, which is neither the `F − 1 − δ = 1` of the deletion formula
  nor the `F = 2` of the contraction formula.
- On 20,000 random maps with at most six edges, every one of the 80,116 non-loop deletions and
  contractions satisfies all the clauses (computed).

*Needs:* 1.1, 1.2; Mathlib `Equiv.swap`, `Subgroup.closure`, `MulAction.orbitRel`; Tau Ceti
`TauCeti.orbitCount_swap_mul_add_one_of_not_sameCycle`, `TauCeti.orbitCount_swap_mul_of_sameCycle`,
`TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle`,
`TauCeti.isPretransitive_closure_swap_mul_swap_mul`,
`TauCeti.PermutationTriple.even_eulerChar`,
`TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits` (BelyiMaps 0.6).

### Examples

- The tetrahedron as a map on `Fin 12`: `V = 4`, `E = 6`, `F = 4`, every face of degree `3`; its
  dual is a tetrahedron.
- The cube is a planar quadrangulation with `6` faces, `12` edges and `8 = 6 + 2` vertices; it is
  bipartite.

### Dependencies

Layer 1 uses Mathlib's permutations, cycles, group actions, linear algebra over `ZMod 2`,
multigraphs, edge cuts and simple graphs, Tau Ceti's orbit counts and permutation triples (BelyiMaps 0.1–0.6), and
BienaymeGaltonWatsonTrees 1.1, 2.3 and 2.6. Inside the layer: 1.2 uses 1.1; 1.3 uses 1.1 and 1.2;
1.4 uses 1.1, 1.2 and 1.3; 1.5 uses 1.1, 1.2 and 1.4; 1.6 uses 1.1, 1.2, 1.4 and 1.5; 1.7 uses 1.2
and 1.3. Each clause of
`toPermutationTriple_spec` is stated in the item that defines its objects (1.1 cells, 1.2
invariants, 1.3 relabelling and roots), so every item uses only earlier items.

## Layer 2: labelled trees and bijections

### 2.1 Labelled trees

Define `IsLabelling t ℓ` for a plane tree `t` and `ℓ : List ℕ → ℤ` on addresses: `ℓ [] = 0`, a
vertex and its child have labels differing by at most `1`, and `ℓ = 0` off the vertices of `t`;
`LabelledTree n`, the labelled trees with `n` edges. Define `IsWellLabelling` (root label `1`,
positive labels, same edge condition) and `WellLabelledTree n` (CS, §3.1, p. 7). Define
`IsLabelledTreeMap T ℓ r` for a tree drawn as a map (1.7) with labels on darts: constant around
vertices, differing by at most `1` along `α`, and `0` at the root. Prove
`exists_labelling_equiv_increments`: for a fixed tree, a labelling corresponds bijectively to the
vector of increments `ℓ(u) − ℓ(parent(u)) ∈ {−1, 0, 1}` indexed by nonroot vertices `u`.
The inverse sums the increments along each path from the root. Thus `natCard_labelledTree`
counts `3ⁿ · catalan n` labelled trees with `n` edges (LGM, proof of Corollary 5.6, p. 34).
The bijection of 1.7 carries labelled trees to classes of labelled tree maps. With
`contourLabel t ℓ i = ℓ (contourAddr t i)`, the label of the vertex at which dart `i` starts (LGM,
p. 31), the contour map of a labelled tree is a labelled tree map rooted at `0`
(`isLabelledTreeMap_of_isContourMap`). These are the labels of
the CVS bijection (2.3) only. The one-type tree of the Janson–Stefánsson bijection carries the
bridge labellings of 2.6, a different finite set on the same plane trees.

**Checks.**

- `n = 1`: the child has label `−1`, `0` or `1`: three labelled trees. Two well-labelled trees
  (child label `1` or `2`). The same tree has one bridge labelling (2.6), child label `0`, so a
  sample of "uniform labels" must say which of the two sets it is drawn from.
- `ℓ` is a total function on addresses: without the normalization `ℓ = 0` off the vertices of `t`,
  its values outside the tree would be unconstrained and `LabelledTree 1` infinite. A function on
  the vertex subtype would need no normalization (three choices on the one-edge tree); the total
  form is chosen to match BienaymeGaltonWatsonTrees' address functions.

*Needs:* 1.7; BienaymeGaltonWatsonTrees 1.1 (`PlaneTree.vertices`, `PlaneTree.size`), 2.6.

### 2.2 The successor closure

Let `T` be a tree drawn as a map, rooted at `r`, with labels `ℓ` on darts constant around
vertices, and `A` a set of active darts stable under `σ`. The rooted statements below assume
that `r` is active, so that `A` is nonempty and the closure has a root. Corners are darts; the
contour is `φ`. For an active corner `d`,
its successor is the first active corner `φᵏ d`, `k ≥ 1`, with label `ℓ d − 1` (`closureSucc`
returns `k`), or none if there is no such corner (LGM, §5.4.2, p. 31:
`s(i) = inf{j > i : ℓ(eⱼ) = ℓ(eᵢ) − 1}`; Mz17, §2.3, p. 7; JS, (2.2), p. 7). The closure (`closureMap`) has darts
`{d // A d} × Bool` and one edge per active corner `d`, from `d` (end `true`) to its successor or
to an extra vertex `v*` (end `false`); `α` exchanges the ends (`boolFlip`). Its rotation
`closureRotation` is, clockwise:

- around the vertex of an active corner: inside the corner `j`, the arriving ends `(i, false)` of
  the corners `i` with successor `j`, by increasing contour distance from `i` to `j`, then the
  departing end `(j, true)`; then the corner `σ j` (`closureArrival` finds the arrivals);
- around `v*`: the ends `(i, false)` of the corners without successor, in decreasing contour
  order.

Assume the **unit-drop condition**: for every active corner `d`, the next active corner after `d`
in contour order has label at least `ℓ d − 1`. Then the successor of `d` is the first active
corner after `d` with any label below `ℓ d`, and the `j`-th successor is the first active corner
after `d` with label `ℓ d − j`. Under this condition the rotation above is the planar drawing of
LGM, Lemma 5.3, p. 31, written on darts: arcs do not cross (if `e₁, e₂, s(e₁), s(e₂)` occurred in
this cyclic order, the condition would give `ℓ e₂ ≥ ℓ e₁` and `ℓ s(e₁) ≥ ℓ e₂`, contradicting
`ℓ s(e₁) = ℓ e₁ − 1`; LGM, proof of Lemma 5.3, p. 32), the arc of a corner leaves it before the
arcs that arrive there, and `v*` lies outside every region cut off by an arc. Both instances
satisfy the condition: for labelled trees, with all corners active, consecutive corners are the
ends of one tree edge; for mobiles, with white corners active, consecutive white corners are
consecutive white neighbours `uⱼ`, `uⱼ₊₁` of one black vertex (2.5). The rotation is a
permutation in both (`bijective_closureRotation_tree` here, `bijective_closureRotation_mobile` in
2.5); `closureMap` takes this as an
argument. To compare with `RootedClass` and `PointedRootedClass`, the closure, rooted at an end of
the arc of the active root corner `r`, is transported along an equivalence
`{d // A d} × Bool ≃ Fin (2 |A|)` sending its root to `0`; the class does not depend on the
equivalence. (Proved here.)

**Checks.**

- The labelled tree with one edge and child label `1`: corner `1` has successor `0`, corner `0`
  none; the closure has `V = 3`, `E = 2`, one face of degree `4`: the path `v* — root — child`.
- The cherry (root with two children of label `1`): the rotation at the root is `(0, true)`,
  `(1, false)`, `(2, true)`, `(3, false)`, alternating arcs to `v*` and to the leaves, and the
  closure has two faces of degree `4`, each containing one leaf. A rotation that listed both arcs
  to `v*` consecutively at the root would put both leaves in one face, of degree `6`, beside a face
  of degree `2`.
- A tree vertex with `k` corners and `a` arriving arcs has degree `k + a` in the closure: `2 + 2`
  at the root of the cherry.
- Without the unit-drop condition arcs can cross: a star with four leaves, only the leaves
  active, with labels `1, 3, 0, 2` in contour order, has arcs `1 → 0` and `3 → 2` whose ends
  interleave on the boundary of the tree face (the drop from `3` to `0` is the violation).
- On the one-edge tree, `A = ∅` is stable under `σ` and satisfies the unit-drop condition
  vacuously, but its closure has no dart: no vertex represents `v*` and there is no root to send
  to `0`. The hypothesis that `r` is active excludes it.

*Needs:* 1.1, 1.7, 2.1; Mathlib `Equiv.ofBijective`, `List.find?`.

### 2.3 The Cori–Vauquelin–Schaeffer bijection

For a labelled tree map with `n ≥ 1` edges and `ε ∈ Bool`, the CVS map is the closure of 2.2 with
all corners active, rooted at `(r, !ε)` (the arc of the root corner, oriented towards the root
corner for `ε = true`) and pointed at `v*`. Prove:

- `closureMap_tree_isPlanar_isQuadrangulation`: it is a planar quadrangulation with `n` faces,
  `2n` edges and `n + 2` vertices, the vertices other than `v*` being those of the tree (LGM,
  Lemmas 5.3 and 5.4, pp. 31–33);
- **the CVS bijection** (`exists_cvs_equiv`): this induces a bijection from
  `LabelledTree n × Bool` to the classes of rooted pointed planar quadrangulations with `n` faces,
  `PointedRootedClass` on `Fin (4n)` (LGM, Theorem 5.5, p. 33). The forward map is the closure of
  2.2 on the contour map of the tree (1.7), carried to `Fin (4n)` by `transport e` for any
  numbering `e` sending the root `(r, !ε)` to `0`, and pointed at `v*`, the vertex of
  `(d₀, false)` for a corner `d₀` of minimal label; it is fully specified. Given `hn : 1 ≤ n`,
  `IsCVSEquiv hn f` states that `f` is this map, and `exists_cvs_equiv` that such an `f` exists.
  The specification takes the proof that the closure rotation is bijective. 4.5 consumes this
  predicate. Route: by the case analysis of LGM, proof of Lemma 5.4, pp. 32–33, each face of
  the closure contains exactly
  one tree edge. The **inverse** is explicit. Label the vertices of a pointed quadrangulation by
  their distance to `v*`. A face is *confluent* if its labels in `φ`-order are
  `(l, l + 1, l, l + 1)` and *simple* if they are `(l + 2, l + 1, l, l + 1)` read from its unique
  vertex of maximal label (CS, §3.2, Property 2, p. 8); these are the only cases, by 1.6. In a
  confluent face draw the edge joining its two corners of label `l + 1`. In a simple face, listed
  as darts `d, φ d, φ² d, φ³ d` from the dart `d` at the maximal vertex, draw the edge from the
  vertex of `d` to the vertex of `φ³ d = φ⁻¹ d`: the edge runs parallel to the side `φ⁻¹ d` of the
  face that arrives at the maximal vertex. This is the **mirror image** of CS's selection rule
  "the edge leaving `v` with `f` on its left" (CS, §3.3, p. 8, and Figure 5): with `σ` clockwise,
  the walk along `φ` keeps its face on its left, so the side `φ⁻¹ d` has the face on its left and
  the drawn edge, which leaves the maximal vertex along the reverse of that side, has the face on
  its **right**. This choice agrees with the closure in 2.2 (Check below). Reversing the
  rotations of a pointed quadrangulation preserves its distances and takes each quadrangular
  face to a quadrangular face. Reflecting CS's selection and its spanning-tree argument gives
  a spanning tree of the vertices other than `v*` (CS, §3.3, Proposition 1, pp. 8–9, whose proof
  does not use the root), labelled by distance minus the distance of the tree root. The root
  arc of the quadrangulation joins labels `h` and `h + 1`; the tree is rooted at the first tree
  edge after the root arc, clockwise around its endpoint of label `h + 1`, because in the rotation
  of 2.2 the departing end `(j, true)` immediately precedes the tree dart `j` (proved here; CS,
  §3.3, p. 8, roots the rooted form at "the first selected edge around the endpoint of the
  root"); and `ε = true` iff the root dart starts at the endpoint of label `h`. The two
  constructions are inverse (CS, §3.4 and the proof of Proposition 2, p. 11, in the rooted form;
  LGM, Theorem 5.5).

**Checks.**

- `n = 1`: the three labelled trees and two signs give `6` pointed rooted quadrangulations with one
  face, `3` per rooted one (the path of two edges, `2` rooted classes, `3` vertices).
- `n = 2`: `2 · 9 · 2 = 36 = 4 · 9`, the `9` rooted quadrangulations with two faces times their
  `4` vertices.
- The inverse rule, on the cherry with labels `0` (root `r`) and `−1, −1` (leaves `a`, `c`,
  darts `0 : r → a`, `2 : r → c`): the closure has the two simple faces
  `(0, true), (1, true), (3, false), (2, false)` on the vertices `r, a, v*, c` and
  `(0, false), (2, true), (3, true), (1, false)` on `a, r, c, v*`. Its two intermediate vertices
  `a`, `c` are distinct. The first face contains the tree edge `r c`, joining `r` to the vertex of
  `φ³ d = (2, false)`; the second contains `r a`, the vertex of `φ³ d = (0, false)`. Joining `r` to
  the vertex of `φ d` instead would draw `r a` in the first face and `r c` in the second: the same
  two edges, each in the face that does not contain it, so the test is face by face. That rule
  (CS's handedness in this orientation) does not invert the closure of 2.2.

*Needs:* 1.3, 1.5, 1.6, 1.7, 2.1, 2.2.

### 2.4 Distances read from labels

In the CVS quadrangulation of a labelled tree, prove `closureMap_tree_dist`: the vertex of a tree
corner `d` is at distance `ℓ d − min ℓ + 1` from `v*` (LGM, Proposition 5.8, p. 34), and any two
vertices satisfy `d(u, v) ≥ |ℓ(u) − ℓ(v)|` (LGM, (17), p. 35). Route: the chain of successors of a
corner is a path to `v*` of length `ℓ − min ℓ + 1`, and labels change by exactly `1` along every arc.
Prove the contour upper bound `closureMap_tree_dist_le_contour_min`,
`d(u, v) ≤ ℓ(u) + ℓ(v) − 2 m + 2`. Here `m` is the minimum over the directed contour interval
from a corner `e` of `u` to a corner `e'` of `v`, including both endpoints. In the Lean statement
`e' = φᵏ e` with `0 ≤ k < faceDegree e`, and the minimum runs over `φⁱ e` for `0 ≤ i ≤ k`.
Exchanging the corners gives the bound on the other contour arc when the corners are distinct
(LGM, Proposition 5.9(i), p. 35). Route: by
the unit-drop condition of 2.2, the first corner `e''` of `[e, e']` of minimal label `m` is the
`(ℓ(e) − m)`-th successor of `e`, and `s(e'')`, which lies outside `[e, e']`, is the
`(ℓ(e') − m + 1)`-st successor of `e'`; the two successor chains meet there (LGM, proof of
Proposition 5.9 (i), p. 35). In the terminal case `m = min ℓ`, the corner `e''` has no successor
(`closureSucc` returns `none`): its arc ends at `v*`, and so does the chain of `e'`, after
`ℓ(e) − m + 1` and `ℓ(e') − m + 1` arcs; the chains meet at `v*` with the same total length (LGM,
§5.4.2, p. 31, adjoins the corner `e∞` at `v*` for this case).

Prove the tree-path lower bound (cactus bound) `closureMap_tree_dist_ge_path_min`. For tree
vertices `u, v`, let `b` be the minimum label on their unique path in the tree. Then
`ℓ(u) + ℓ(v) − 2 b ≤ d(u, v)` in the quadrangulation. A corner with vertex `w` participates in
this minimum exactly when `d_T(u, w) + d_T(w, v) = d_T(u, v)`, using the graph distance of the
original tree. For a minimizer at an endpoint, the label-difference bound suffices. For an
interior minimizer `w`, each component of the tree with `w` removed occupies a contour interval
between visits to `w`. An arc joining different components passes a corner of `w` in its
successor search. If the starting label exceeds `b + 1`, the contour must first reach the
preceding integer label before it can reach `b`, so the arc would already have ended.
Consequently any quadrangulation path from `u` to `v` encounters a label at most `b`, whether
it passes through `w`, through `v*`, or between components. Apply the label-difference bound
to the two segments (LGM, Proposition 5.9(ii), pp. 35–36). This estimate is
used to identify the equivalence relation in the scaling limit (LGM, proof of Theorem 7.2, p. 45).

By the pointed-distance identity, the number of
vertices at distance `k ≥ 1` from `v*` is
the number of tree vertices of label `min ℓ + k − 1` (LGM, p. 35). The pointed-distance formula,
label-difference bound and contour upper bound for the BDG closure are in 2.5.

**Checks.**

- The tree with one edge and child label `1`: distances `1` (root) and `2` (child) to `v*`; with
  child label `0`, both are at distance `1`.
- Without the `+ 1`, the minimal-label vertices would be at distance `0`, the distance of `v*` to
  itself.
- Give a root of label `0` three leaf children in contour order with labels `1, 1, −1`. The
  unique tree path between the first two leaves has minimum `0`, so the cactus bound gives
  `d ≥ 2` although the endpoint labels agree. Their successor arcs both end at the root, so
  `d = 2`. The global minimum `−1` would incorrectly give `d ≥ 4`. The contour interval from
  the first leaf to the second has minimum `0` and the reverse interval has minimum `−1`,
  giving upper bounds `4` and `6` respectively.

*Needs:* 1.6, 2.2, 2.3.

### 2.5 Mobiles and the Bouttier–Di Francesco–Guitter bijection

A labelled mobile with `n` edges is a plane tree with `n` edges, coloured by parity of depth, with
integer labels on white vertices, root label `0`, such that around every black vertex `u` with
white parent `u₀` and white children `u₁, …, uₖ₋₁`, `ℓ(uⱼ₊₁) ≥ ℓ(uⱼ) − 1` for all `j`,
indices mod `k` (JS, (2.1), p. 6; MM, (8), p. 16, where black vertices carry the label of their
parent). `IsMobileMap T c ℓ r` states this for a tree drawn as a map, with colour `c`, the
constraint reading `ℓ(α d) − 1 ≤ ℓ(α (σ d))` at every black dart `d`, and black darts carrying the
junk label `0`, so that a labelling is determined by its values on white darts. The constraint is
the unit-drop condition of 2.2 for the white corners: the white corner following a white corner of
`uⱼ` in contour order is a corner of `uⱼ₊₁`, through the black vertex between them. On a plane
tree, `IsMobileLabelling t ℓ` states the same rule on addresses: root label `0`, the cyclic
condition around each black vertex (its parent `u.dropLast` read as `u₀`), and the junk label `0`
on black vertices and off the vertices of `t`. `LabelledMobile n` is the type of labelled mobiles
with `n` edges, and `contourColour t i` colours dart `i` of the contour map (1.7) white iff it
starts at even depth. Define `mobileLabelCount t`, the product over black vertices of
`N(k) = C(2k − 1, k − 1)`. Prove:

- the number of labellings of a mobile is `mobileLabelCount t` (`natCard_mobileLabelling`; MM,
  (11), p. 18; JS, (2.5)–(2.6), p. 8), by counting the compositions of the increments around each
  black vertex;
- the contour map of a labelled mobile, with `contourColour` and `contourLabel` (2.1), is a mobile
  map rooted at `0` (`isMobileMap_of_isContourMap`; proved here);
- `bijective_closureRotation_mobile`: with the white corners active, the closure rotation of 2.2
  is a permutation, since the white corners satisfy the unit-drop condition (proved here);
- `bdg_closureMap`: the closure of 2.2 with the white corners active is a planar bipartite map with
  `n` edges, whose vertices are the white vertices and `v*`, and whose faces are in bijection with
  the black vertices, a black vertex of degree `k` giving a face of degree `2k` (BDG, §§2.1–2.3;
  MM, Proposition 6, p. 17; Mz17, §2.3, pp. 7–8);
- **distances** (`bdg_closureMap_dist` for the distance to `v*`): the vertex of a white corner `d`
  is at distance `ℓ d − min ℓ + 1` from `v*` (JS, (2.4), p. 7; MM, Proposition 6, p. 17), so two
  white vertices satisfy `d(u, v) ≥ |ℓ(u) − ℓ(v)|` by the triangle inequality, and
  `d(u, v) ≤ ℓ(u) + ℓ(v) − 2 min ℓ + 2`, the minimum over the white corners between corners `e` of
  `u` and `e'` of `v`, by the successor-chain route of 2.4 applied to the white corners, which
  satisfy the unit-drop condition (proved here);
- **the BDG bijection** (`exists_bdg_equiv`): rooted at `(r, !ε)`, as in 2.3 (the arc of the root
  corner `r`, oriented towards `r` for `ε = true`, that is away from `v*`), this is a bijection
  from `LabelledMobile n × Bool` to the classes of rooted pointed planar bipartite maps with `n`
  edges, `PointedBipartiteClass` (`PointedRootedClass` on `Fin (2n)`) (BDG, §2.4; JS, §2, p. 6;
  Mz17, §2.3, p. 8). Given `hn : 1 ≤ n`, `IsBDGEquiv hn f` states that `f` is this map. It sends
  `(x, ε)` to the closure of the contour map of `x` with the white corners active, carried to `Fin (2n)` by `transport e`
  for any numbering `e` sending `(r, !ε)` to `0`, and pointed at `v*`, the vertex of
  `(d₀, false)` for a white corner `d₀` of minimal label. The specification takes the proofs that
  the contour map is a mobile map and that the closure rotation is bijective. Layer 4 consumes
  this predicate. Route:
  the inverse of BDG, §2.1: label vertices by distance to `v*`,
  and in each face of degree `2k` join a new black vertex to the `k` corners followed clockwise by
  a smaller label; BDG, §2.3, proves that the result is a tree and that the constructions are
  inverse.
- **the root face** (a clause of `bdg_closureMap`): the face bijection `f` sends the first black
  child of the white root, the vertex of `α r`, to the face of the dart `(r, false)`. Hence for
  `ε = true` the root face is the face of that black vertex, of degree twice its degree. Route
  (proved here): `φ (r, false) = σ (r, true)`. Clockwise around the root vertex, the closure
  rotation of 2.2 places the tree dart `r`, which leads to the first black child, between
  `(r, true)` and its successor `σ (r, true)`. So the face of `(r, false)` contains the corner
  where that black vertex is attached. For `ε = false` the root dart is `(r, true) = α (r, false)`,
  and no clause selects its face. 4.4 handles that orientation by the mirror image followed by
  root reversal, which exchanges the signs and keeps the root-face degree. Mz18, p. 8,
  property (iii), states the identification in its own conventions (negative maps, root face to
  the right of the root edge).

**Checks.**

- A mobile whose black vertices all have degree `2` is a labelled tree with every edge subdivided;
  the constraint around a degree-`2` black vertex is `|ℓ(u₁) − ℓ(u₀)| ≤ 1`, `N(2) = 3`, and the
  BDG closure is the CVS closure of 2.3.
- A black vertex of degree `1` (a leaf) gives a face of degree `2`, with `N(1) = 1` labelling.
- `k = 3`: `N(3) = C(5, 2) = 10` triples of increments `≥ −1` adding to `0`.
- A white root of label `0` and two white grandchildren of labels `2, 1` around its only black
  child give cyclic steps `2, −1, −1`. Reflecting the tree with labels fixed reads `0, 1, 2` and
  gives steps `1, 1, −2`, violating the unit-drop condition.
- The one-edge mobile (a white root and a black leaf) has `mobileLabelCount = 1`. Without the junk
  label on black darts, its black dart could carry any integer and the labellings of `IsMobileMap`
  would be infinitely many.
- The root face, on the mobile `node [leaf, node [leaf]]` with all labels `0`: a white root `W`,
  a first black child `B₁` that is a leaf, and a second black child `B₂` with one white child `w`.
  Its contour darts are `0 : W → B₁`, `1 : B₁ → W`, `2 : W → B₂`, `3 : B₂ → w`, `4 : w → B₂` and
  `5 : B₂ → W`. The white corners are `0`, `2` and `4`, and none has a successor. The closure
  rotation is `(0T 2T)(4T)(0F 4F 2F)`, and its faces are `(0F 2T)`, of degree `2`, and
  `(0T 4F 4T 2F)`, of degree `4`. The face of `(0, false)` is the face of `B₁`, of degree
  `2 · 1`, as the clause states. The face of `(0, true)` has degree `4`, the face of `B₂`.
  Quadrangulations cannot test the clause, since all their faces have degree `4`.

*Needs:* 1.3, 1.5, 1.6, 1.7, 2.1, 2.2, 2.4; BienaymeGaltonWatsonTrees 1.1 (`PlaneTree.degreeAt`).

### 2.6 The Janson–Stefánsson bijection

Define `jsWhite`, `jsChain` and `jsWhiteList` by mutual recursion: the tree of a white vertex `w`
whose black children are `b₁, …, bₘ` is the chain `b₁ → b₂ → ⋯ → bₘ → w`, in which each `bᵢ` has
as children first the trees of its own white children, in order, then the next element of the
chain as last child; a white leaf gives the one-vertex tree. This is the bijection of JS, §3,
p. 11, written recursively: the children of a white vertex become the vertices of a rightmost path
(JS, Appendix, p. 34; Mz17, §2.4, pp. 8–9). Prove `jsWhite_bijective`: `jsWhite` is a bijection of
plane trees preserving the number of vertices, sending white vertices to leaves and, for every
`k ≥ 1`, the black vertices with `k − 1` children (degree `k`) to as many vertices with `k`
children.

**Bridge labellings.** Define `IsBridgeLabelling t ℓ` for `ℓ : List ℕ → ℤ` and the type
`BridgeLabelledTree n`. The conditions are:

- the root label is `ℓ [] = 0`;
- at every vertex `u` with `k ≥ 1` children, put `x₀ = 0` and `xⱼ = ℓ(u j) − ℓ(u)` for
  `1 ≤ j ≤ k`. Then `xⱼ − xⱼ₋₁ ≥ −1` for every `j`, and `xₖ = 0`: the last child carries the
  label of its parent;
- `ℓ = 0` off the vertices of `t`, as in 2.1.

This is the labelling of one-type trees of Mz18, §2.2, (1), p. 6, and of Mz17, §2.2, p. 7. Prove:

- `natCard_bridgeLabelling`: a plane tree has `Πᵤ N(kᵤ)` bridge labellings, the product running
  over the vertices with `kᵤ ≥ 1` children. The tuples `(x₁, …, xₖ)` form the set `Bₖ⁺` of
  Mz18, (1), whose cardinality is `N(k) = C(2k − 1, k − 1)` (Mz17, Remark 2, (7)–(8), p. 13;
  Mz18, §2.4, p. 9). The tuples at distinct vertices are independent, and the labels are their
  partial sums along ancestral lines. So a uniform bridge labelling has independent uniform
  increment tuples, the tuple at `u` in `Bₖ⁺` with `k = kᵤ`.
- **labels through `jsWhite`** (`natCard_bridgeLabelling_jsWhite` for the count). Give each black
  vertex the label of its white parent. Then a mobile labelling of `t` (2.5) becomes a bridge
  labelling of `jsWhite t`, bijectively (Mz17, §2.4, p. 9). At a black vertex `b` with white
  parent `u₀` and white children `u₁, …, uₖ₋₁`, the children of `b` in `jsWhite t` are the
  trees of `u₁, …, uₖ₋₁`, whose roots carry the labels `ℓ(u₁), …, ℓ(uₖ₋₁)`, and then the
  continuation of the chain, which carries `ℓ(u₀)`. So `xⱼ = ℓ(uⱼ) − ℓ(u₀)` and `xₖ = 0`. The
  mobile constraint `ℓ(uⱼ₊₁) ≥ ℓ(uⱼ) − 1`, indices mod `k`, is `xⱼ₊₁ − xⱼ ≥ −1` with
  `x₀ = xₖ = 0`. Both sides are counted by `N(k)` at each black vertex of degree `k`, which is
  `mobileLabelCount t`.
- **label sequences.** Let `c₀, …, c₂ₙ` be the contour sequence of the mobile. Its *white
  contour sequence* is `c◦ₖ = c₂ₖ` for `0 ≤ k ≤ n`, with `n + 1` terms. It ends with the
  closing visit `c◦ₙ = c◦₀`, the white root (Mz17, §2.2, p. 6). In dart terms, `c◦ₖ` is the
  white vertex of the white dart `φ^(2k) r` for `k < n`. These `n` white darts carry `n` labels,
  and the closing visit repeats the root label `0` at index `n`. Then
  `(ℓ(c◦₀), …, ℓ(c◦ₙ))` is the label sequence `(ℓ(u₀), …, ℓ(uₙ))` of the `n + 1` vertices of
  `jsWhite t` in depth-first order (Mz17, Lemma 1, p. 10, indexed by `j ∈ {0, …, N}`). Without
  the closing visit, the two sequences would have different lengths. Since a bridge labelling is
  determined by its values on the vertices, this identity specifies the bijection of labellings:
  `IsJSLabellingEquiv t g` states that `g` satisfies it, with the white contour sequence
  `contourAddr t (2k)`, `0 ≤ k ≤ n`, and `exists_mobileLabelling_equiv_bridgeLabelling` that such
  a `g` exists. 4.2 consumes this predicate.

The composite of 2.5 and `jsWhite` is a bijection from `BridgeLabelledTree n × Bool` to rooted
pointed planar bipartite maps with `n` edges, the sign orienting the root edge as in 2.5 (Mz18,
§2.3, pp. 7–8, where the sign is fixed by restricting to negative maps; KM, §5.2, p. 30,
"2-to-1"). Leaves correspond to the vertices other than `v*`, internal vertices with `k` children
to faces of degree `2k`, and the numbers of edges agree. The root of `jsWhite t` is the first
black child `b₁` of the white root (the chain starts there), with `deg b₁` children. By the
root-face clause of 2.5, for `ε = true` the root face corresponds to the root vertex of the
one-type tree, and its half-degree is the number of children of that root
(`faceDegree_root_closureMap_mobile`: the face of `(r, false)` in the closure of the contour map
of a mobile `t` has degree `2 · (jsWhite t).degreeAt []`; proved here; Mz18, p. 8, property (iii),
in its conventions).

**Checks.**

- The path `node [node [leaf]]` (white, black, white) is sent to the cherry `node [leaf, leaf]`:
  two white vertices, two leaves; the black vertex of degree `2` gets `2` children.
- Conversely the cherry `node [leaf, leaf]`, read as a mobile (a white root with two black
  leaves), is sent to the path `node [node [leaf]]`: `b₁` has the single child `b₂`, which has the
  single child `w`; one white vertex, one leaf.
- The mobile `node [node [leaf, leaf]]` (one black vertex of degree `3`) is sent to
  `node [leaf, leaf, leaf]`: three white vertices, three leaves, and the black vertex of degree `3`
  has `3` children.
- One edge: the only bridge-labelled tree is `node [leaf]` with child label `0`, while the rooted
  pointed bipartite maps with one edge are two (the single edge, pointed at either end): the
  composite needs the factor `Bool`. The labelling of 2.1 would allow three child labels here and
  give `6`, not `2`.
- Bridge counts: `N(2) = 3` (the first child of two has label `−1`, `0` or `1`, the second `0`)
  and `N(3) = 10` (`x₁ = −1, 0, 1, 2` leave `4, 3, 2, 1` values of `x₂ ∈ [x₁ − 1, 1]`).
- The mobile `node [leaf, node [leaf]]` of 2.5 is sent to `node [node [leaf, leaf]]`. The root is
  `B₁`, with one child, `B₂`. `B₂` has two children, `w` and then the continuation `W`. Its
  `3` mobile labellings (`ℓ(w) ∈ {−1, 0, 1}`) become the `3` bridge labellings, with
  `x₁ = ℓ(w)` and `x₂ = 0` at `B₂`. The root has `1` child, the half-degree of the face of `(0, false)`.
  The white contour sequence is `(W, W, w, W)` (white darts `0`, `2`, `4`, then the closing
  visit), with labels `(0, 0, ℓ(w), 0)`. The depth-first order of the image is `B₁, B₂, w, W`,
  with labels `(0, 0, ℓ(w), 0)` too.
- Closing visit, one edge: the mobile `node [leaf]` has one white dart, so its white-dart label
  list is `[0]`. Its image `node [leaf]` has `2` vertices with depth-first labels `[0, 0]`. The
  white contour sequence `(c◦₀, c◦₁) = (W, W)` has labels `[0, 0]`, and these match.

*Needs:* 1.7, 2.5; BienaymeGaltonWatsonTrees 1.1 (`PlaneTree.leaf`, `PlaneTree.vertices`,
`PlaneTree.degreeAt`), 2.1 (`PlaneTree.degrees`), 2.2 (`PlaneTree.heights`).

### Examples

- Uniform quadrangulations: the CVS bijection is the BDG bijection on mobiles with black vertices
  of degree `2`, and `jsWhite` sends such a mobile with `n` black vertices to a full binary tree with
  `n` internal vertices.
- The maps with `N` edges all of whose faces have degree `2` (`N` parallel edges between two
  vertices), pointed at one vertex: their mobiles are stars, a white root with `N` black leaves,
  with one labelling, and `jsWhite` sends the star to the path with `N` edges.

### Dependencies

Layer 2 uses Layer 1 and BienaymeGaltonWatsonTrees 1.1, 2.1, 2.2 and 2.6. Item by item: 2.1 uses
1.7; 2.2 uses 1.1, 1.7 and 2.1; 2.3 uses 1.3, 1.5, 1.6, 1.7, 2.1 and 2.2; 2.4 uses 1.6, 2.2 and
2.3; 2.5 uses 1.3, 1.5, 1.6, 1.7, 2.1, 2.2 and 2.4; 2.6 uses 1.7 and 2.5. Every item uses only earlier
items.

## Layer 3: enumeration

### 3.1 Tutte's bijection between maps and quadrangulations

For a map `M` on `D`, define `quadRotation` and `quadrangulation` on `D × Bool`: one edge per
corner `d` of `M`, from the vertex of `d` (end `(d, true)`) to a new vertex placed in the face of
`d` (end `(d, false)`); the rotation is `σ` around the old vertices and `φ⁻¹` around the new ones.
Prove `quadrangulation_spec`: it is a quadrangulation, with `V + F` vertices, `2E` edges and `E`
faces, the Euler characteristic of `M`, connected iff `M` is and planar iff `M` is; its faces are
the cycles `(d, true) → (φ⁻¹ d, false) → (σ φ⁻¹ d, true) → (φ⁻¹ σ φ⁻¹ d, false)`, of length `4`
because `σ φ⁻¹ = σ α σ⁻¹` is a fixed-point-free involution; each face contains one edge of `M`.
Rooting the quadrangulation at `(r, true)`, prove `exists_rootedClass_equiv_quadrangulation`:
there is a bijection from rooted planar maps with `n` edges (`RootedClass` on `Fin (2n)`) to
rooted planar quadrangulations with `n` faces (`RootedClass` on `Fin (2n) × Bool`, rooted at
`(0, true)`) sending the class of `M` to the class of `quadrangulation M` (LGM, §5.4.1, p. 30; T,
§5, p. 254, through bicubic maps). Route: the class of `quadrangulation M` depends only on the
class of `M`, since `quadrangulation (relabel τ M) = relabel (τ × id) (quadrangulation M)`; the
inverse colours the vertices
of a planar quadrangulation by the parity of their distance to the root vertex (1.5, 1.6) and draws
in each face the diagonal joining its two corners of the root's colour (LGM, p. 30).

**Checks.**

- The single edge and the loop are both sent to the path of two edges, with the middle vertex new
  in the first case and old in the second: the two rooted quadrangulations with one face.
- The quadrangulation of the dual (1.4) has rotations `φ` and `σ⁻¹`: exchanging the two ends of
  every edge, it is the mirror image of the quadrangulation of `M`, the two colours exchanged.

*Needs:* 1.2, 1.3, 1.4, 1.5, 1.6.

### 3.2 Tutte's formula

Prove `tutte_quadrangulations`: for `n ≥ 1`, `(n + 2)` times the number of rooted planar
quadrangulations with `n` faces is `2 · 3ⁿ · catalan n` (LGM, Corollary 5.6, p. 34), and
`tutte_planarMaps`: the same holds for rooted planar maps with `n` edges, which are therefore
`2 · 3ⁿ (2n)! / (n! (n + 2)!)` in number (T, (5.1), p. 254). Route: by 2.3 the pointed rooted
quadrangulations are in bijection with `LabelledTree n × Bool`, of size `2 · 3ⁿ · catalan n` by 2.1;
by 1.3 every rooted quadrangulation with `n` faces, having `n + 2` vertices, gives `n + 2` pointed
classes; then 3.1. This is the bijective proof of LGM, Corollary 5.6; CS, §3.1, p. 7, credits CV
with the first encoding of maps by well-labelled trees.

Prove also **Schaeffer's rooted form**: rooted planar quadrangulations with `n` faces are in
bijection with `WellLabelledTree n`, the profile of distances from the root vertex becoming the
label distribution (CS, Theorem 1, p. 7). Hence `natCard_wellLabelledTree`:
`(n + 2) · #WellLabelledTree n = 2 · 3ⁿ · catalan n` (CS, (2), p. 7), from the count of
quadrangulations above. Route: the inverse rule of 2.3 with `v*` the root vertex, keeping the raw
distances to `v*` as labels instead of shifting them: the root arc joins `v*` (label `0`) to a
vertex of label `1`, which is the tree root, so the tree root has label `1` and all labels are
positive, as `IsWellLabelling` requires.

**Counting by distance.** Write `aᵢ(n) = positiveLabelCount i n` for the trees of 2.1 with
`n` edges whose labels become positive after adding `i` at each vertex. Their root now has label
`i`. Prove `positiveLabelCount_rec`: `a₀(n) = 0`, `aᵢ(0) = 1` for `i ≥ 1`, and the ordinary
generating series `Rᵢ(t) = Σₙ aᵢ(n)tⁿ` satisfy

```text
Rᵢ = 1 + t Rᵢ (Rᵢ₋₁ + Rᵢ + Rᵢ₊₁),    i ≥ 1.
```

The Lean target gives the finite convolution for each coefficient. For a nontrivial tree,
remove its first child subtree and its attaching edge. The remaining ordered tree has root
label `i`. The removed subtree has root label `i−1`, `i` or `i+1`. Reattaching it in first
position is the inverse. In the descending-root CVS correspondence, the root tail has distance
`1 − min ℓ` from the marked vertex for the original root-zero labelling, and `1 − min ℓ ≤ i`
exactly when shifting the labels by `i` makes them positive. Thus `aᵢ(n)` counts
rooted pointed quadrangulations with `n ≥ 1` faces, descending root and root-tail distance at
most `i`. This cardinal equality is the target `positiveLabelCount_eq_natCard_descendingRoot` of
4.7, stated there with the descending root of the slice gluing. Subtracting consecutive counts
gives the number at exact distance `i`. This is the quadrangulation specialization of 4.7.
[Fusy, lecture III, pp. 11–16](https://monge.univ-eiffel.fr/~fusy/Talks/PlanarMaps3.pdf#page=11).

**Checks.**

- `n = 1, 2, 3, 4`: `2, 9, 54, 378` (T, p. 254, which lists `A(x) = 2x + 9x² + 54x³ + 378x⁴ + ⋯`).
- Without the factor `n + 2` the right-hand side counts pointed maps: `6` for `n = 1`.
- `n = 1`: `3 · 2 = 6 = 2 · 3`, the two well-labelled trees of 2.1.
- With two edges the counts at heights `1, 2, 3` are `9, 17, 18`. At height two only the
  two-edge chain with two negative increments reaches zero. Height three admits all labellings.

*Needs:* 1.3, 1.5, 2.1, 2.3, 2.4, 3.1; Mathlib `catalan`.

### 3.3 Bipartite maps with prescribed face degrees

Let `nₖ ≥ 0` be the number of faces of degree `2k` for `k ≥ 1`, `F = Σ nₖ`, `N = Σ k nₖ ≥ 1`.
Prove `card_rootedClass_faceDegrees`: the number of rooted planar maps with these face degrees,
times `(N + 2 − F)! Π nₖ!`, is `2 · N! · Π N(k)^nₖ`. Route: by 2.5 and 2.6 the pointed rooted
maps are in bijection with triples (sign, plane tree with `N + 1` vertices of which `nₖ` have `k`
children and `N + 1 − F` are leaves, bridge labelling), the bridge labellings being
`Π N(k)^nₖ` in number by `natCard_bridgeLabelling` (2.6); by
BienaymeGaltonWatsonTrees 2.5, `(N + 1)` times the number of such trees is the number of words of length
`N + 1` with these letter counts, `(N + 1)! / ((N + 1 − F)! Π nₖ!)`; and a rooted map has
`N + 2 − F` vertices (1.3). (Mz17, §§2.3–2.4, pp. 7–8, for the two bijections with prescribed
degrees; the count is proved here.) Under planar duality this is Tutte's census of rooted
Eulerian maps with prescribed vertex degrees (Schaeffer, eq. (1.9)).

**Rerooting by face degree.** In any relabelling-invariant family of connected maps on a fixed
dart type, suppose each map has exactly `c` faces of degree `b`. Prove
`card_rootedClass_rootFaceDegree`: the number of rooted classes with root face of degree `b`,
multiplied by the number of darts, equals `b c` times the total number of rooted classes.
For each unrooted isomorphism class the automorphism group acts freely on its darts (1.3).
It also acts freely on the `b c` darts of the specified faces. Counting the two sets of
orbits gives the identity, including for an empty family. (Proved here.)

For the face counts above and `N ≥ 1`, the fraction with root face of degree `2p` is
`p nₚ / N` whenever the family is nonempty. To count disks with given inner-face degrees and
perimeter `2p > 0`, add one face of degree `2p` to the inner-face counts before applying this
identity. Each root selects its own outer face, including when several faces have that degree.

**Checks.**

- Quadrangulations, `n₂ = n`, `N = 2n`, `F = n`: `2 (2n)! 3ⁿ / ((n + 2)! n!)`, Tutte's formula of
  3.2 again.
- All faces of degree `2`, `n₁ = N`: `2 N! / (2! N!) = 1`, the necklace of `N` parallel edges.
- One digon and one quadrangle give six rooted classes with three edges. Two have the digon as
  root face and four have the quadrangle, in proportion to the two and four incident darts.
- A single face of degree `6` (`n₃ = 1`): `N = 3`, `F = 1`, `V = 4`, the trees with three edges,
  `2 · 6 · 10 / (4! · 1) = 5 = catalan 3`. Omitting the sign factor `2` would give `5/2`.

*Needs:* 1.3, 1.5, 2.5, 2.6; BienaymeGaltonWatsonTrees 2.1 (`PlaneTree.degrees`), 2.5
(`injective_rotate_degrees`).

### 3.4 Krikun's formula for triangulations with a simple boundary

Prove `krikun`: for `m ≥ 1`, `p ≥ 0`, `(m, p) ≠ (1, 0)`, the number `C` of rooted planar
triangulations of the `m`-gon with simple boundary, `p` inner vertices and `n = 2m + 3p − 3` edges
(`IsSimpleBoundaryTriangulation`, rooted at a dart of the hole) satisfies
`4 · p! · (2m + p − 1)!! · C = 4^p · (2m + 3p − 5)!! · m · C(2m, m)` (K, Theorem 1 with `r = 0`,
p. 2, where `n = 2m + 3k` with `k = p − 1`). Loops and multiple edges are allowed (K, p. 2). Route:
removing the triangle on the inner side of the root edge either uncovers an inner vertex (one edge
fewer, boundary one longer) or touches the boundary and splits the map in two (K, §2.1, (A) and
(B), p. 3); this gives `C(n, m) = [n = 1, m = 2] + C(n − 1, m + 1) + Σ C(n₁, m₁) C(n₂, m₂)` over
`n₁ + n₂ = n − 1`, `m₁ + m₂ = m + 1` (K, Lemma 2.1, equation (2), p. 4, the single edge being the
`2`-gon with no triangle, p. 3), and the closed form satisfies this recursion and the base case
(K, §§3 and 4).

**Checks.**

- `p = 0`: `m = 3, 4, 5` give `1, 2, 5`, the Catalan numbers counting triangulations of a polygon;
  `m = 2` gives `1`, the single edge.
- `m = 2`, `p = 1`: `C = 3`: the inner vertex joined to both boundary vertices, or a loop at one
  boundary vertex enclosing the inner vertex joined to it, at either boundary vertex.
- `m = 1`, `p = 1`: `C = 1`, a loop enclosing one vertex joined to the boundary vertex.
- `(m, p) = (1, 0)` would need `−1` edges; the hypothesis excludes it.

*Needs:* 1.3, 1.5; Mathlib `Nat.doubleFactorial`, `Nat.choose`.

### 3.5 Deleting and reinserting the root edge

Let `DiskClass n b` consist of rooted planar maps with `n` edges whose outer face, the face of
the root dart `r`, has degree `b`. Its boundary is the full face walk with repeated vertices and
edges allowed. Adjoin the single vertex at `(n,b) = (0,0)` with its unique gluing corner.
For `n > 0` use the rooted classes of 1.3. All face degrees, including odd degrees, are allowed.
(SF, §2.1, pp. 25–27, Fig. 2.1. C, §2.1, p. 17, takes the face on the right. Our outer face
is on the left and its boundary walk follows the cycles of `φ = σ α`.)

Prove `exists_rootEdgeDeletion_equiv` on rooted classes. Its target `DiskDeletion` records the
following alternatives, and `IsRootEdgeDeletion` specifies the surviving darts, their rotations
and their roots. On a disk with `n+1` edges and outer
degree `b ≥ 1`, put `s = α r`. Remove both darts. Pair surviving darts as before, and at each
vertex rotate to the next surviving dart in its old cyclic order (TO, §4). There are two cases.

- If `r` and `s` lie on the same face, their edge is a bridge. The portions of the outer face
  after `s` and after `r` bound the components at the tail and head of `r`, respectively. Return
  the two disks in that order. Their sizes satisfy `n₁ + n₂ = n` and `b₁ + b₂ + 2 = b`. Root
  each at the first dart on its portion, taking the vertex disk for an empty portion.
  The inverse joins the two root corners by a new bridge directed from the first to the second.
- If the faces are distinct, let `d ≥ 1` be the degree of the face of `s`. Return `d` and a
  disk with `n` edges and outer degree `b + d − 2`. Start its boundary at the old tail, reading
  the `d − 1` surviving darts of the face of `s` and then the `b − 1` surviving darts of the
  outer face. For the inverse, draw the root edge from the root corner to the corner reached
  after those first `d − 1` steps. The split point refers to a corner occurrence, so repeated
  visits to a vertex cause no ambiguity. An empty first or second portion inserts a monogon on
  the corresponding side. With two empty portions the insertion makes a loop at the vertex disk.

Show that the surviving rotations and these roots determine the outputs up to root-preserving
relabelling. The induced face walks identify the surviving inner faces and their degrees. In
the bridge case they are distributed between the two disks. In the merge case precisely the
face of `s` leaves the inner-face list. Gluing restores the two deleted darts, their place in
the rotations, and the original root. This gives both inverse laws and a finite counting
recursion by number of edges. For bipartite input every component is bipartite and every face
has even degree. Conversely, joining two bipartite disks by a bridge preserves bipartiteness,
and in the merge inverse an even `d` puts the two chosen corners an odd number of steps apart
along the boundary. This restricts the decomposition to the bipartite disks of 4.6.

**Tutte's equation by edge count.** Let `a(n,b) = #DiskClass n b` and form the polynomial
`Aₙ(u) = Σ_{b=0}^{2n} a(n,b) uᵇ` (`diskPerimeterPolynomial`). Prove
`diskPerimeterPolynomial_tutte`, the coefficient of each edge count in Chapuy's Tutte equation
(§2.1, Theorem 6, pp. 11–12), equivalently Schaeffer's eq. (1.11) with face marker `y = 1`.
Its initial value is `A₀ = 1` and its recurrence is

```text
Aₙ₊₁(u) = u² Σ_{i=0}^n Aᵢ(u) Aₙ₋ᵢ(u)
         + Σ_{b=0}^{2n} a(n,b) (u + u² + ⋯ + uᵇ⁺¹).
```

In the bridge insertion the new edge contributes two boundary darts. Inserting a non-bridge
in a disk of degree `b` gives one insertion for each new outer degree from `1` to `b+1`.
The sum stops at `2n` because every boundary dart belongs to the map. This polynomial form
keeps evaluation at `u = 1` defined at every size. For `n ≥ 1`, `Aₙ(1)` counts the rooted
maps of 3.2.

**Checks.**

- The single edge has outer degree two. Its bridge gives the ordered pair of vertex disks.
  The single loop has outer degree one. The face across it is a monogon and its deletion gives
  one vertex disk in the merge case.
- For a path of two edges, rooting an end edge towards the middle gives a vertex disk followed
  by a single-edge disk. Reversing the root exchanges the two components. Its outer face visits
  the middle twice, so it tests the general-boundary convention.
- Two parallel edges between two vertices have two digon faces. Deleting the root merges those
  faces into the degree-two face of the single edge. Reinsertion after one boundary step recovers
  the parallel edge.
- `A₁ = u + u²` separates the loop and the single edge. The next polynomial is
  `A₂ = 2u + 2u² + 3u³ + 2u⁴`, whose coefficients sum to the nine rooted two-edge maps.

*Needs:* 1.1–1.6 for edge incidence, relabelling, planarity, face walks and bipartiteness.
Mathlib supplies `Polynomial.monomial`, `Polynomial.X` and finite sums.

### 3.6 Minimal 3-orientations and the blossoming-tree opening

For a map `M` rooted at a dart `r`, take `faceOf r` as the outer face.
`IsSimpleTriangulation r` requires planarity, simplicity of the entire incidence multigraph
and a triangulation with a simple outer boundary of length three. Its `innerGraph r` retains
all vertices and deletes the three outer edges. An `IsOuterVertex r` is incident to the root
face. An `IsThreeOrientation r o` is a Tau Ceti orientation of the inner graph with outdegree
zero at every outer vertex and three at every other vertex. The triangle with no inner vertices
is included. Fusy IV, pp. 21–22, uses this inner-edge convention. With all edges present, direct
the outer triangle with the bounded disk on its right, so each outer vertex has outdegree one
(Albenque II, pp. 78–82). Fusy II, pp. 82–86, instead prescribes indegrees; reversing the
orientations exchanges the two degree conventions.

Prove `existsUnique_minimalThreeOrientation`: each rooted simple triangulation has exactly
one 3-orientation without a counterclockwise directed simple cycle. The test
`HasCounterclockwiseInnerCycle` uses the actual embedding. Take a cyclic sequence of at least
three darts with distinct initial vertices and successive endpoints matching. Each dart must
follow the chosen inner-edge orientation (`FollowsInnerOrientation`). In the dual, cross any
edge outside the cycle (`DualStepAvoiding`). The cycle is counterclockwise iff the face on the
left of its first dart cannot reach the outer face by these steps. This criterion applies also
to cycles enclosing several triangular faces. Rotating the sequence preserves the side. In
fact the cycle separates the dual into two connected sets of faces, with the left faces on one
side and the right faces on the other (TO, §11, Theorems 11.2–11.3). This cycle-separation
statement and its independence of starting dart are part of the target's basic theory.

**Route.** Euler and triangle incidence give exactly three inner edges per inner vertex in
the total count. For any set of vertices, adjoin the three outer vertices and take the induced
simple plane graph. On `i + 3` vertices, where `i` are inner, it has at most `3i + 3` edges
by the planar edge bound. To prove the bound on this dart model, restrict rotations to the
retained edges in each nontrivial component (TO, §4 and 7.2). The component of the outer
triangle has at least three vertices, so Euler and the face-degree sum give at most
`3V − 6` edges there. Each other component has at most `3V` edges, including singleton and
single-edge components. Three of the retained edges are outer edges. The original set thus spans at most `3i` inner edges.
These are exactly the sum and subset conditions in Tau Ceti's
`Graph.exists_orientation_outdegree_eq_iff`; they give a 3-orientation (Fusy II, pp. 82–85).

For minimality use the cycle-flip argument (Felsner, *Lattice Structures from Planar Graphs*,
§2.1, Lemma 1, and §2.2, Lemma 10). Reversing a directed simple cycle preserves all outdegrees.
For a finite termination argument, choose in the full dual a path from the outer face to each
face. Sum their signed crossings with the oriented inner edges, counting a crossing from right
to left as positive and one from left to right as negative. Reversing a counterclockwise cycle
decreases the sum by twice the number of faces on its bounded side: on each path the signed
crossings of that cycle telescope to the indicator of its endpoint lying inside. There are only
finitely many orientations. For uniqueness, the edges on which two 3-orientations disagree
have equal in- and outdegrees at every vertex when directed by the first orientation. If any
such edge exists, this difference contains a directed simple cycle, counterclockwise in one
of the two orientations.

**Opening the oriented triangulation.** Extend the minimal inner-edge orientation by directing the
outer triangle with the disk on its right. Every vertex can reach the root: otherwise the nonempty
set of vertices unable to reach the outer triangle would be inner and closed under outgoing
edges. For a set of size `s` this would require `3s` internal edges, exceeding the simple
planar edge bound (with `s = 1, 2` checked directly). The outer cycle then leads to the root.
The extension is still minimal: a directed path on the outer triangle cannot leave it and its
only cycle is clockwise.

Define `triangulationOpening` by the clockwise traversal of Albenque–Poulalhon, §2.3,
Proposition 2.5. The root corner precedes `r` clockwise, so the first dart is `r`. At the first
encounter with an edge, cut it if the current dart is outgoing and emit an opening stem
(`+`); otherwise keep it and emit a tree descent (`D`). On the second encounter emit respectively
a closing stem (`−`) or a tree return (`U`). For a kept edge the next dart is `σ (α d)`;
for a cut edge it is `σ d`. After exactly `|Darts|` visits, the traversal returns to `r`
and partitions all edges into a spanning tree and the cut edges, numbering `V − 1` and
`F − 1` respectively (`triangulationOpening_spec`). The clockwise contour of the tree with
stems visits each dart once. In particular crossing a kept edge on first encounter traverses
it against its orientation, from the parent to the child.

**The opening as a tree-rooted contour code.** GeometricTopology 4.14 codes a rooted connected
sphere map on darts with a distinguished spanning tree by its contour word. The letters `a` and
`A` record the first and second visits of a tree edge, `b` and `B` those of any other edge, and
the code is a bijection onto shuffles of a Dyck word in `a, A` with a Dyck word in `b, B`. Here
the code starts at the **root corner**, the corner of the root vertex just before `r` in
clockwise order, so that the first dart read is `r`. It turns **clockwise**: after a tree dart
`d` it reads `σ (α d)`, after any other dart `σ d`. The text of 4.14 does not fix the direction
of the tour. The clockwise code of `M` is the counterclockwise code of the mirror image
`mirror M` (1.4) from the same corner, letter by letter, and the mirror has the same darts,
edges and spanning trees, so the bijection holds for either direction. Prove the
**opening–contour identification**: under `D ↦ a`,
`U ↦ A`, `+ ↦ b` and `− ↦ B`, the word of `triangulationOpening` is this code of `M`, rooted at
`r`, with the spanning tree of `triangulationOpening_spec`. Route (proved here): by induction
along the tour, both traversals read the same dart at each step. An edge is first met by an
outgoing dart exactly when it ends among the cut edges, and the two next-dart rules agree.
GeometricTopology has no Lean carrier for this code at the pin, so the identification is stated
in this README and not in `Suggested.lean` (Exact supplier contracts).

Recover the map using only the word. In `blossomPairs` run one stack on `D,U` and another on
`+,−`, retaining their original positions; each returning letter pairs with the last unmatched
opening letter of its own kind. The union of the two matchings gives `α` on the word positions.
If position `i` carries a tree letter, set `σ (α i) = i+1`; at a stem set `σ i = i+1`, with
indices cyclic. Position zero is the root. This is the predicate `IsBlossomClosure`, the decoder
of the code of 4.14 written on this roadmap's darts. The output of the traversal closes to the
input (the last clause of `triangulationOpening_spec`). If two canonical openings give the same
word, matching the dart at each position carries one triangulation to the other, root to root
(`triangulationOpening_injective`). Both statements follow from the identification and 4.14,
not from a separate argument. The word is the code of the tree-rooted map, so its two
projections are Dyck words: both scans end with empty stacks and neither underflows, and the
decoder of 4.14 rebuilds the rotation and the edge involution as `IsBlossomClosure` states. Two
equal words are two equal codes, so the bijection of 4.14 gives a root-preserving isomorphism
of the two tree-rooted maps. The comparison of dart carriers in Scope and ownership turns it
into `e : D ≃ D'` with `e r = r'` and `M.transport e = N`. For the spanning-tree partition see
Albenque–Poulalhon, Theorem 2.3, Corollary 2.4 and Proposition 2.5, pp. 9–12, which also give
the noncrossing matching of the stems.

**Checks.** The triangle has the unique empty inner-edge orientation. In the tetrahedron all
three inner edges point from the sole inner vertex to the outer vertices. In the octahedron
rooted on a triangular face, the other three vertices form an inner triangle. The six edges
joining the two triangles must all point outwards from the inner vertices, leaving exactly
one outgoing triangle edge per inner vertex. There are two 3-orientations; precisely the one
with the inner triangle clockwise satisfies the theorem. For the other orientation the
left face is the central triangle, isolated from the outer face in the dual after forbidding
the three cycle edges.

**Opening checks.** Label the outer triangle `A,B,C` in counterclockwise order and root at
`A → C` with the outer face on the left. The triangle gives `+ D D − U U`: the tree pairs are
`(1,5), (2,4)` and the stem pair is `(0,3)`, in zero-based positions. For the tetrahedron put its
fourth vertex inside that triangle. The word is `+ D + + U D − D − − U U`. Both projections
are balanced; the tree has three edges and the closure restores the three cut edges. These
examples distinguish crossing before turning at a tree edge from turning in place at a stem.
Read as the code of 4.14, the triangle's word is `b a a B A A`: the Dyck word `a a A A` at
positions `1, 2, 4, 5` shuffled with the Dyck word `b B` at positions `0, 3`.

*Needs:* 1.1–1.3 for incidence, Euler characteristic and rooted relabelling, 1.4 for duality
and the mirror image, 1.5 for the simple boundary and facial cycles; GeometricTopology 4.14 for
the contour code of a rooted sphere map with a distinguished spanning tree and its bijection
onto shuffles of two Dyck words. Mathlib supplies `Graph.Simple`, `Graph.restrict` and
`Relation.ReflTransGen`. Tau Ceti supplies `Graph.Orientation`, `Graph.Orientation.outdegree`
and `Graph.exists_orientation_outdegree_eq_iff`. This item owns the map-side cycle test, the
canonical orientation, the spanning tree its opening selects and the opening–contour
identification for simple triangulations. Reconstruction and injectivity come from 4.14.

### Examples

- Rooted planar maps with `5` edges: `2 · 243 · 42 / 7 = 2916`.
- Bipartite maps with two hexagonal faces (`N = 6`, `F = 2`): `2 · 720 · 100 / (6! · 2) = 100`.

### Dependencies

Layer 3 uses Layers 1 and 2, BienaymeGaltonWatsonTrees 2.1 and 2.5, and GeometricTopology 4.14.
Item by item: 3.1 uses 1.2–1.6; 3.2 uses 1.3, 1.5, 2.1, 2.3, 2.4 and 3.1; 3.3 uses 1.3, 1.5, 2.5
and 2.6; 3.4 uses 1.3 and 1.5. The root-edge bijection in 3.5 uses 1.1–1.6 independently of the
labelled-tree counts. The minimal orientation in 3.6 uses the incidence graph, duality, mirror
image and outer face of 1.1–1.5 and Tau Ceti's prescribed-outdegree criterion. Its opening is
read as the contour code of GeometricTopology 4.14, whose bijection gives reconstruction and
injectivity.

## Layer 4: Boltzmann maps

### 4.1 Boltzmann weights, partition functions and admissibility

Define `boltzmannWeight q M`, the product of `q(deg f / 2)` over the faces `f` of `M` (`0` if a
face has odd degree; MM, (1), p. 4; JS, (1.1), p. 2), `jsWeight q` (`w₀ = 1`, `wₖ = N(k) qₖ`; JS,
(1.4), p. 3), `jsPartition q`, the
total JS weight `Z` of all plane trees, and `IsAdmissible q`: `Z < ∞`. Prove:

- `sum_boltzmannWeight` (every `q`, an identity in `ℝ≥0∞`): summing over the labelled planar maps
  on `Fin (2n)`, each once per vertex,
  `Σ V(M) W(M) = (2n − 1)! · 2 · Zₙ₊₁(w)`, where `Zₙ₊₁(w)` is BienaymeGaltonWatsonTrees'
  `partitionFunction` over trees with `n + 1` vertices. The BDG and JS bijections give the class
  sum below, and 1.3 gives the factor `(2n − 1)!` from root-fixing dart labellings.
- with `g(x) = Σ wₖ x^k`: `Z` is finite iff `z = g(z)` has a solution in `(0, ∞)`, and then `Z` is
  the least one (JS, (A.5)–(A.6), p. 32); equivalently `f(z) = 1 − 1/z` has a solution, where
  `f(x) = Σₖ N(k + 1) qₖ₊₁ x^k`, and `Z` is the solution with `Z² f'(Z) ≤ 1` (MM, Proposition 1,
  p. 5; JS, (A.7)), where `f'(Z)` is the left derivative of `f` at `Z` when `Z` is the radius of
  convergence of `f` (MM, p. 5);
- `one_lt_jsPartition`: if `qₖ > 0` for some `k ≥ 2`, then `Z > 1`. The one-vertex tree has
  weight `w₀ = 1`, and the tree whose root has `k` leaf children has weight `wₖ = N(k) qₖ > 0`, so
  `Z ≥ 1 + wₖ > 1`. For `q ≡ 0`, only the one-vertex tree has positive weight, so `Z = 1`.
  (Proved here.)

**Class weights and normalized laws.** Let `𝓜` (`PointedBipartiteMap`) be the set of rooted pointed
planar bipartite maps with at least one edge, the disjoint union over `n ≥ 1` of the
`PointedBipartiteClass` of 2.5. The weight `classWeight q c` of a class is the weight of its
representatives, invariant under relabelling (1.3). The Lean definition takes the supremum of
the representative weights.

- `tsum_classWeightOfEdges`: for every `q` and every `n ≥ 1`, the class weights on maps with
  `n` edges sum to `2 Zₙ₊₁(w)` (JS, (2.7)–(2.9), p. 8, and (3.1), p. 12). The two signs give the
  factor of `2`, and the labelling count gives the product of `N(k)` over the black vertices.
- `tsum_classWeight`: for every `q`, the class weights on `𝓜` sum to `2 (Z − 1)`, by summing
  the fixed-size identity and accounting for the tree of size one, of weight `1`.
- `boltzmannLawOfEdges q` gives each class its weight divided by `2 Zₙ₊₁(w)` when
  `0 < Zₙ₊₁(w) < ∞`. The **Boltzmann law** `P(q)` (`boltzmannLaw q`) gives each class in `𝓜`
  its weight divided by `2 (Z − 1)` when `1 < Z < ∞`, as holds under (W) and admissibility.
  The Lean definitions give the zero measure when the respective normalizer is `0` or `∞`.
- `map_boltzmannLawOfEdges_eq_cond`: under `1 < Z < ∞` and `Zₙ₊₁(w) > 0`, embed the classes
  with `n` edges into `PointedBipartiteMap` as the fibre of size `n`. The pushforward of
  `boltzmannLawOfEdges q` is `P(q)` conditioned on that fibre. Its global probability before
  conditioning is `2 Zₙ₊₁(w) / (2 (Z − 1))`. (Proved here.)

MM's law on pointed maps with a distinguished edge oriented away from the point, the vertex map
included with weight `1`, has total weight `Z` (MM, p. 4). It is used in 4.3.

**Checks.**

- Quadrangulations, `q₂ = a`, other `qₖ = 0`: `g(z) = 1 + 3a z²`, admissible iff `a ≤ 1/12`;
  `Z = 2` at `a = 1/12`, and `Z = 3/2` at `a = 2/27` (`2Z² − 9Z + 9 = 0`, least root).
- Only `q₁ > 0`: `g(z) = 1 + q₁ z` has the fixed point `Z = 1/(1 − q₁) > 1` for `q₁ < 1`, and
  the offspring law `(1 − q₁) δ₀ + q₁ δ₁` then has mean `q₁ < 1`. For `q₁ ≥ 1` there is no
  positive finite fixed point, so digon-only weights admit no critical law. Every map of
  positive weight has all faces of degree `2`. Hence `F = E`, and Euler's formula gives two vertices.
  (W), which asks for `qₖ > 0` with `k ≥ 2`, excludes this case, following MM, p. 4.
- All `qₖ = 0` (excluded by (W)): `g(z) = 1` and `Z = 1`, the one-vertex tree being the only
  tree of positive weight. Every map with an edge has a face, of weight `0`, so the total weight
  `2 (Z − 1)` of `𝓜` is `0` and the Lean definition gives `boltzmannLaw q = 0`. On the tree
  side the offspring law of 4.2 is `δ₀`, and the event "at least one edge" has probability `0`, so the BGW tree cannot be
  conditioned on it. Reading "`Z > 1`" from the one-vertex tree alone would miss this case.
- For `q ≡ 1`, `Z = ∞` since the path of every size has weight `1`. The Lean definition gives
  `boltzmannLaw q = 0`. At one edge the single-edge map has two rooted pointed classes of weight
  `1`, and `boltzmannLawOfEdges q` gives each mass `1/2`.

*Needs:* 1.3, 2.5, 2.6, 3.3; BienaymeGaltonWatsonTrees 4.1 (`PlaneTree.weight`, `partitionFunction`);
Mathlib `ProbabilityTheory.cond`.

### 4.2 The Janson–Stefánsson tree is a BGW tree

Define `jsOffspringLaw q`. The mass at zero is `p₀ = 1/Z`. For `k ≥ 1`, the mass is
`pₖ = Z^(k−1) N(k) qₖ` (JS, (A.8), p. 32; Mz18, (2), p. 9, with its convention `q₀ = 1`).
Prove `jsOffspringLaw_spec`: for admissible `q` satisfying (W) it is a probability measure (JS, (A.9)),
with `p₀ = 1/Z < 1`; the BGW tree of
BienaymeGaltonWatsonTrees 3.1 equals a finite tree `t` with probability `w(t)/Z` (JS, (A.10), p. 32), so
it is almost surely finite and its offspring law has mean `g'(Z) ≤ 1`; it is critical iff
`Z² f'(Z) = 1` (JS, (A.13), p. 33; MM, Definition 1, p. 5); for every `n` its size-conditioned law
(BienaymeGaltonWatsonTrees 4.2) with `n + 1` vertices is `simplyGeneratedLaw (jsWeight q) (n + 1)` (JS,
(3.1), p. 12, Remark A.1, p. 33; BienaymeGaltonWatsonTrees 4.3). Both sides are probability laws
iff `Zₙ₊₁(w) > 0`, and are the zero measure of BienaymeGaltonWatsonTrees otherwise, so the
identity is a statement about a conditioned tree only for those `n`. Consequently, for every
`n ≥ 1` with `Zₙ₊₁(w) > 0`, under `P(q)` conditioned on `n` edges the JS tree of the map has the
law of this size-conditioned BGW tree by the conditioning identity of 4.1. On maps, prove
`map_boltzmannLawOfEdges` (every `q`): for a BDG bijection `f` (`IsBDGEquiv hn f`, 2.5),
`c ↦ jsWhite (tree of f⁻¹ c)` carries `boltzmannLawOfEdges q` to
`simplyGeneratedLaw (jsWeight q) (n + 1)`. Both sides are probability laws when
`0 < Zₙ₊₁(w) < ∞`. The Lean definitions give the zero measure on both sides when
`Zₙ₊₁(w)` is `0` or `∞`. The probability-law formula is JS, (2.7)–(2.9), p. 8, and (3.1),
p. 12, and Mz18, §2.4, p. 9, treats critical weights. The weight of the class `f (x, ε)` is the
product of `q(k)` over the black vertices of `x` of degree `k` (`bdg_closureMap`, 2.5). The labellings of a mobile number
`mobileLabelCount` (2.5), and `jsWhite` turns black vertices of degree `k` into vertices with `k`
children (2.6).

Prove `cond_boltzmannLawOfEdges_eq_map_uniformOn_bridgeLabelling`: given a JS tree of positive
mass under the fixed-size law, the joint law of its bridge labelling and sign is uniform on the
product of its `Πᵤ N(kᵤ)` bridge labellings with the two signs. Each pair has the same class
weight by the face-degree correspondence. The Lean statement transports this uniform law back
to the map classes by BDG (`IsBDGEquiv hn f`) and by the correspondence `g` of 2.6 between the
labels of the white contour sequence of the mobile and those of the Janson–Stefánsson tree
(`IsJSLabellingEquiv t g`), so that the bridge labelling is the image of the mobile labelling of
the map (JS, (2.8), p. 8, for mobile labels and sign, and Mz18, §2.4, p. 9, for bridge labels).

Under (W) and admissibility, the JS tree under `P(q)` is the BGW tree conditioned to have at least
two vertices, an event of probability `1 − p₀ = 1 − 1/Z`, positive because `1 < Z < ∞` under (W)
and admissibility (`map_boltzmannLaw`, for a family of BDG bijections `f n`, one for each number
`n + 1` of edges; JS, (A.9)–(A.10), p. 32, with the identity on maps with `n` edges).

**Checks.**

- Quadrangulations at `a = 1/12`: `q₂ = 1/12` and all other weights of positive index are zero;
  then `p₀ = p₂ = 1/2`, the critical binary law. For `a < 1/12` the mean `g'(Z) = 6aZ` is less
  than `1`.
- `pₖ = wₖ Z^k` without the factor `Z⁻¹` would have total mass `Z ≠ 1`.
- A size of zero weight: quadrangulations, `q₂ = a > 0` and the other `qₖ = 0`. A map with only
  faces of degree `4` has `2E = 4F`, so an even number of edges. On the tree side `wₖ = 0` for
  `k ∉ {0, 2}`, a tree with only binary and leaf vertices has an odd number of vertices, and
  `Zₙ₊₁(w) = 0` for odd `n`. For odd `n` there is no map with `n` edges of positive weight, no
  conditioned law on maps, and `simplyGeneratedLaw (jsWeight q) (n + 1)` is the zero measure. The
  case `n = 1` is the `W(C) = 0` Check of 4.4.

*Needs:* 2.5, 2.6, 4.1; BienaymeGaltonWatsonTrees 1.3 (`PlaneTree.toLocallyFinite`), 3.1 (`bgwLaw`),
3.4 (`bgwLaw_singleton`), 4.1 (`partitionFunction`, `simplyGeneratedLaw`), 4.2
(`sizeConditionedLaw`), 4.3 (`sizeConditionedLaw_tiltedLaw`); PopulationDynamics 1.1 (`offspringMean`);
Mathlib `ProbabilityTheory.cond` and `ProbabilityTheory.uniformOn`.

### 4.3 The two-type law of the mobile

Define `twoTypeWeight μ₀ μ₁ t`, the product of `μ₀{kᵤ}` over even-depth vertices and `μ₁{kᵤ}` over
odd-depth ones (MM, (6), p. 14). For probability laws `μ₀`, `μ₁` with means `m₀`, `m₁`,
nondegenerate (`μ₀(1) + μ₁(1) < 2`) and with `m₀ m₁ ≠ 0`, these weights sum to `1` over finite
trees iff `m₀ m₁ ≤ 1` (MM, §2.2, p. 13, hypotheses, and Proposition 5, p. 15); this general
criterion is cited, not targeted. Define the **Boltzmann pair** `whiteOffspringLaw q`,
`μ₀(k) = Z⁻¹ (1 − Z⁻¹)^k`, which is Mathlib's `geometricMeasure` with parameter `1/Z` (mass
`p (1 − p)^k`), and `blackOffspringLaw q`, `μ₁(k) = pₖ₊₁/(1 − p₀)`, whose normalizer
`1 − p₀ = 1 − 1/Z` is positive under (W) (`one_lt_jsPartition`). Prove, for admissible `q`
satisfying (W):

- `twoTypeWeight_eq_bgwLaw_jsWhite`: the two-type weight of a mobile equals the BGW probability of
  its JS tree (JS, Appendix, pp. 33–34);
- `tsum_twoTypeWeight`: the two-type weights of the Boltzmann pair sum to `1`. Route: by the first
  statement and the bijectivity of `jsWhite` (2.6), the sum is `P(T finite)` for the BGW tree of
  4.2 (BienaymeGaltonWatsonTrees 3.3), which is `1` since its mean `g'(Z) ≤ 1` and `p₁ < 1`,
  because `p₀ = 1/Z > 0` (PopulationDynamics 1.4). This is the case of MM, Proposition 5, needed
  here, with its hypotheses checked.

With 2.5 this is MM, Proposition 7, p. 17: under MM's law on pointed maps with a distinguished edge
(the vertex map included, 4.1), the tree of the mobile is the alternating two-type BGW tree with
these laws (`μ₁(k) = Z^k N(k + 1) qₖ₊₁ / f(Z)` there), the labels around each black vertex being
uniform among the `N(k)` admissible ones; it is critical iff `q` is critical.

**Checks.**

- Quadrangulations at `a = 1/12` (`Z = 2`): `μ₀(k) = 2^(−k−1)` and `μ₁ = δ₁`: the geometric BGW
  tree with every edge subdivided, consistent with 4.5.
- Quadrangulations at `a = 2/27` (`Z = 3/2`): `μ₀(0) = 1/Z = 2/3`, the probability of the vertex
  map under MM's law, as Mathlib's geometric law with parameter `1/Z = 2/3` gives; the parameter
  `1 − 1/Z = 1/3` would give `1/3`. At `Z = 2` the two parameters coincide and hide the error.
- `μ₀ = μ₁ = δ₁` has `m₀ m₁ = 1`, yet every finite tree has a leaf and so weight `0`: the
  nondegeneracy hypothesis of MM is needed in the general criterion.

*Needs:* 2.5, 2.6, 4.1, 4.2; BienaymeGaltonWatsonTrees 1.1 (`PlaneTree.vertices`,
`PlaneTree.degreeAt`), 1.3 (`PlaneTree.toLocallyFinite`), 3.1 (`bgwLaw`), 3.3 (`bgwLaw_isFinite`);
PopulationDynamics 1.4 (`extinctionProb_eq_one_iff`); Mathlib `ProbabilityTheory.geometricMeasure`.

### 4.4 Conditionings by vertices, edges and faces

Under 2.5–2.6, a map with `n − 1` edges, `n` faces or `n + 1` vertices corresponds to a JS tree
with `n` vertices, `n` internal vertices or `n` leaves, respectively (Mz18, §2.4, p. 9, and
properties (i)–(iv), pp. 7–8; KM, §5.2, pp. 30–31). For a set `C ⊆ 𝓜` of maps write `W(C)` for its
total weight; each law below is `W` restricted to `C` divided by `W(C)`, and is asserted only when
`0 < W(C) < ∞`. Prove:

- **faces and vertices** (admissible `q` satisfying (W)): for `C` the maps with `n` faces (resp. `n + 1`
  vertices), the law is `P(q)` conditioned on `C`, and the map is coded by the BGW tree `T` of 4.2
  conditioned (`ProbabilityTheory.cond`) on the event `{T ≠ leaf} ∩ {T has n internal vertices}`
  (resp. `{T ≠ leaf} ∩ {T has n leaves}`), with a uniform bridge labelling (2.6) and an
  independent uniform sign (Mz18, §2.4, p. 9). The condition `T ≠ leaf` comes from 4.2: under `P(q)` the JS tree is the BGW
  tree conditioned on `T ≠ leaf`, since `𝓜` excludes the vertex map. This event has positive
  probability iff `W(C) > 0`, because `W(C) = 2 Z · P(event)`;
- **the mirror image and root reversal** (for every map and every `q`):
  - `boltzmannWeight_mirror`: `boltzmannWeight q (mirror M) = boltzmannWeight q M`, since `α`
    carries the faces of the mirror image of 1.4 onto those of `M` with their degrees
    (`mirror_spec`).
  - The **root sign** `rootSign` of a class of `PointedBipartiteClass` (2.5) is `true` iff its
    root dart `ρ` ends farther from the marked vertex `v*` than it starts,
    `d(v*, vertexOf (α ρ)) = d(v*, vertexOf ρ) + 1`. For the BDG image of `(x, ε)` it is `ε`
    (2.5).
  - `mirrorReverse` is the mirror image followed by root reversal on a representative,
    `(σ, α, ρ, v*) ↦ (σ⁻¹, α, α ρ, v*)`, with the reversed root moved back to `0` by the
    transposition `swap 0 (α 0)`. Prove `exists_mirrorReverse_involution`: it induces an
    involution of `PointedBipartiteClass` that exchanges the two signs and preserves the
    root-face degree and `classWeight q` for every `q`. (Proved here; the route is in the next
    item.)
- **the root face** (admissible `q` satisfying (W), so that `P(q)` is defined, 4.1): under `P(q)` the half-degree of the root face has the law
  `pₖ / (1 − p₀)`, `k ≥ 1`, for either sign. Route (proved here), in three steps.
  - Under `P(q)` the JS tree is the BGW tree conditioned on `T ≠ leaf` (4.2), that is on a root
    with at least one child, and the sign `ε` is independent of it.
  - For `ε = true` the root dart is `(r, false)`, oriented away from `v*`. Its face is the face of
    the first black child of the white root (root-face clause of 2.5). That child is the root of
    the JS tree, and the half-degree is its number of children (2.6).
  - For `ε = false` the root dart is `ρ = (r, true)`, and the previous step does not apply to it.
    Use the **mirror image** `mirror M = (σ⁻¹, α)` (`CombinatorialMap.mirror`, 1.4) followed by
    **root reversal**, that is, the involution `(σ, α, ρ, v*) ↦ (σ⁻¹, α, α ρ, v*)` on rooted
    pointed maps (`mirrorReverse`, `exists_mirrorReverse_involution`). Its properties:
    - *Signs.* In a bipartite map the two ends of an edge are at distances to `v*` that differ
      by exactly `1` (MM, p. 4). The sign `rootSign` is read from them: `ε = true` iff the root
      dart ends farther from `v*` than it starts, `d(v*, vertexOf (α ρ)) = d(v*, vertexOf ρ) + 1`
      (2.5). The mirror alone, with the same root `ρ`, keeps the sign, because it has the same
      vertices, edges and distances (`mirror_spec`, `dist_mirror`). Replacing `ρ` by `α ρ`
      exchanges the two ends, so the involution exchanges the two signs.
    - *Root face.* By `mirror_spec` the face permutation of the mirror is `σ⁻¹ α = α φ⁻¹ α`. So
      the face of a dart `d` in the mirror has the degree of the face of `α d` in the map. For
      `d = α ρ`, the new root face has the degree of the old root face.
    - *Weight.* `d ↦ α d` carries the faces of the mirror onto those of the map with
      their degrees, so the mirror has the same weight `W` (`boltzmannWeight_mirror`), and it is
      planar and bipartite iff the map is (`mirror_spec`, `isBipartite_mirror_iff`).
    - *Classes.* On `Fin (2n)` rooted at `0`, the reversed root `α 0` is moved back to `0` by the
      transposition `τ = swap 0 (α 0)`. The class of `(M, p)` goes to the class of
      `(relabel τ (mirror M), τ p)`. This is well defined. If `(M', p')` is `(M, p)` relabelled by
      `μ` with `μ 0 = 0`, then `α' μ = μ α`, and the mirror commutes with relabelling
      (`mirror_spec`). So the two images differ by the relabelling `τ' μ τ` with
      `τ' = swap 0 (α' 0)`, and it sends `0` to `τ' (μ (α 0)) = τ' (α' 0) = 0`. The new edge
      involution `τ α τ` still sends `0` to `α 0`, so applying the map twice returns `(M, p)`
      (`mirror (mirror M) = M`).

    So the involution is a weight-preserving bijection from the maps of `𝓜` with `ε = false`
    onto those with `ε = true` that keeps the root-face degree. The two sign classes have equal
    weight, and under `P(q)` given either sign the half-degree of the root face has the law of
    the previous step.

  Mz18, p. 8, property (iii) and the remark after property (iv), gives the same two steps in
  its own conventions: there the mirror, which "preserves positivity or negativity", exchanges
  the faces on the two sides of the root edge, and root reversal passes between the two signs.
  Mz18 states the law `p` itself, whose atom `p₀ = 1/Z` is the vertex map of MM's convention,
  absent from `𝓜`;
- **edges and vertices** (every `q` with `q k < ∞` for `k ≥ 1`, the first half of (W)):
  for `n ≥ 2` and `C` the
  maps with `n − 1` edges and `K + 1` vertices (so `n − K` faces), `W(C)` is finite, `C` being
  finite, and
  for `W(C) > 0` the map is coded by the tree with law
  `ProbabilityTheory.cond (simplyGeneratedLaw (jsWeight q) n) {t | t.degrees.count 0 = K}` (the
  simply generated tree with `n` vertices and `K` leaves), with a uniform bridge labelling (2.6)
  and an independent uniform sign (KM, §5.1, p. 30, which imposes `W(C) > 0`, and §5.2, p. 31). For admissible `q`
  it is the BGW tree of 4.2 conditioned on `n` vertices and `K` leaves (4.2). For `q ≡ 1`, which
  is not admissible (4.1), the law on maps is uniform on `C` (KM, p. 30).

(Proved here from 2.5, 2.6, 4.2 and the product form of the weights.)

**Checks.**

- Quadrangulations: `n` faces is `2n` edges and `n + 2` vertices, and the JS tree has `n` internal
  vertices, `n + 1` leaves and `2n + 1` vertices, three descriptions of one conditioning.
- With `q ≡ 1`, `n = 3`, `K = 1`: the bipartite maps with `2` edges and `2` vertices are the double
  edges, with `2` faces of degree `2`; their trees have `3` vertices and `1` leaf, the path, which
  has simply generated weight `w₁ w₁ w₀ = 1` and probability `1`.
- Root face, quadrangulations at `a = 1/12`: every face has half-degree `2`, and
  `p₂ / (1 − p₀) = (1/2)/(1/2) = 1`; the law `p = ½ δ₀ + ½ δ₂` would give half-degree `0` with
  probability `1/2`.
- Root reversal, on the closure of the mobile `node [leaf, node [leaf]]` of 2.5 (labels `0`).
  Its rotation is `(0T 2T)(4T)(0F 4F 2F)`, the last cycle being `v*`, and every white vertex is
  at distance `1` from `v*`. Rooted at `ρ = (0, true)`, the root goes from `W` to `v*`, so
  `ε = false`, and its face `(0T 4F 4T 2F)` has degree `4`. The mirror has rotation
  `(0T 2T)(4T)(0F 2F 4F)` and faces `(0T 2F)` and `(0F 2T 4F 4T)`. With the same root `(0, true)`
  it still goes from `W` to `v*`, so the sign stays `ε = false`, and the root face changes to
  `(0T 2F)`, of degree `2`. So the mirror alone does not reach the case `ε = true`. With the
  reversed root `(0, false)` it goes from `v*` to `W`, so `ε = true`, and its face
  `(0F 2T 4F 4T)` has degree `4`, the old root-face degree.
- `q₂ = 1/12`, all other `qₖ = 0`: every map with one edge has a face of degree `2`, so
  `W(C) = 0` for `C` the maps with one edge and there is no conditioned law, while the
  unconditioned `P(q)` exists.
- Two vertices, `q₁ = 1/4`, `q₂ = 1/24`, all other `qₖ = 0`: `g(z) = 1 + z/4 + z²/8` has least
  fixed point `Z = 2` and `p = (1/2, 1/4, 1/4)`. A tree with one leaf is a chain of `j` unary
  vertices, of BGW probability `(1/4)^j / 2`. The two-vertex maps with `j ≥ 1` edges have weight
  `2 (1/4)^j`, in total `2/3 > 0`, and their trees are the chains with `j ≥ 1`. Conditioning on
  one leaf alone would give the one-vertex tree (`j = 0`), which codes no map in `𝓜`, the
  probability `3/4`; conditioning also on `T ≠ leaf` gives `P(j) = 3 (1/4)^j`, `j ≥ 1`, the law of
  the number of edges under `P(q)` given two vertices.
- Quadrangulations (`q₂ > 0` only) with `n = 1`: the one-vertex tree has one leaf and positive
  probability, but no map has two vertices and only faces of degree `4`; the event
  `{T ≠ leaf} ∩ {one leaf}` has probability `0`, matching `W(C) = 0`.

*Needs:* 1.3, 1.4, 1.5, 1.6, 2.5, 2.6, 4.1, 4.2; BienaymeGaltonWatsonTrees 2.1 (`PlaneTree.degrees`),
3.1 (`bgwLaw`), 4.1 (`simplyGeneratedLaw`); Mathlib `ProbabilityTheory.cond`, `Equiv.swap`.

### 4.5 Uniform quadrangulations as conditioned BGW trees

Prove `map_uniformOn_labelledTree`: under the uniform law on `LabelledTree n`, the tree has the law
`sizeConditionedLaw (geometricMeasure (1/2)) (n + 1)`, the uniform plane tree with `n + 1`
vertices (BienaymeGaltonWatsonTrees 4.4). For `n ≥ 1`, a uniform rooted pointed quadrangulation
with `n` faces is the CVS image of a uniform labelled tree and an independent uniform sign
(2.3). It also has the law of a uniform rooted quadrangulation with a vertex chosen uniformly
(LGM, Corollary 5.7, p. 34).

Prove `map_cond_uniformOn_quadrangulation_increments`: for the CVS bijection `f`
(`IsCVSEquiv hn f`, 2.3), under the uniform law on rooted pointed quadrangulations with `n` faces
and given the CVS tree of the quadrangulation, the label increments along its edges have the
product of uniform laws on `{−1, 0, 1}` (LGM, p. 24). Each labelling
occurs with both signs and the same weight. The equivalence of 2.1 gives the conditional labels
by summing the increments from the root.

Through 2.5–2.6 the same quadrangulation is coded by the BGW tree with offspring law
`½ δ₀ + ½ δ₂` conditioned to have `2n + 1` vertices (4.2 at `a = 1/12`). More generally, a uniform
rooted pointed bipartite map with prescribed face degrees is coded by a uniform plane tree with the
corresponding child counts, a uniform bridge labelling (2.6) and a uniform sign (Mz17,
§§2.3–2.4, pp. 7–9, and Remark 2, p. 13, which notes that the number of bridge labellings is
constant over trees with given child counts).
(Proved here.)

**Checks.**

- `n = 1`: the three labelled trees and two signs give the `6` pointed rooted quadrangulations of
  2.3, each with probability `1/6`. The tree is the single edge and each increment has
  probability `1/3`.
- `n = 2`: the two trees with three vertices have probability `1/2` each, as under the geometric
  law conditioned on three vertices (BienaymeGaltonWatsonTrees 4.4, Checks); Poisson offspring would give
  `2/3` and `1/3`.

*Needs:* 2.1, 2.3, 2.6, 4.2; BienaymeGaltonWatsonTrees 4.2 (`sizeConditionedLaw`), 4.4
(`sizeConditionedLaw_geometric`); Mathlib `ProbabilityTheory.uniformOn`, `ProbabilityTheory.geometricMeasure`,
`ProbabilityTheory.cond`, `MeasureTheory.Measure.pi`.

### 4.6 Tutte's equation for bipartite disks

For half-perimeter `ℓ`, sum over **unpointed rooted bipartite** disks of full perimeter `2ℓ`,
of every finite size. Give a disk weight `diskInnerWeight`, the product of `qₖ` over its
inner faces of degree `2k`, with multiplicity. Relabelling preserves the root face, the other
face orbits and their degrees, so any representative gives the same product. The vertex disk has weight one. Write
`Wℓ = diskPartition q ℓ` for their total in `ℝ≥0∞` (C, §§2.1, 2.3.1, (2.6)–(2.7),
pp. 17, 21). Deleting the factor of the outer face from the product works also when its
weight is zero. For comparison, summing the weight of a rooted map over all choices of a
point multiplies it by its vertex count (1.3, 4.1).

Prove `diskPartition_tutte` for every `q : ℕ → ℝ≥0∞`. One has `W₀ = 1` and, for `ℓ ≥ 1`,

```text
Wℓ = Σ_{k≥1} qₖ W_{ℓ+k−1} + Σ_{i+j=ℓ−1} Wᵢ Wⱼ .
```

First prove `diskInnerWeight_rootEdgeDeletion` for the deletion relation of 3.5. In the
face-discovery case, an inner face of degree `2k` contributes the factor `qₖ` times the
weight of the remaining disk. An odd exposed degree contributes zero. In the bipartite case
the new boundary has degree `2ℓ + 2k − 2`. In the bridge case the two ordered components carry
disjoint sets of inner faces, so their weights multiply. Sum this identity over the inverse
bijection and over all sizes. Nonnegative
extended-real sums allow this rearrangement without a finiteness hypothesis. When
`0 < Wℓ < ∞`, division by `Wℓ` gives the probabilities of the two kinds of deletion and
their perimeter parameters (C, (2.9), p. 22 and Proposition 7, p. 31).

**Checks.**

- With `q₂ > 0` and every other weight zero, the single-edge disk of perimeter two has no
  inner face and weight one. Weighting its outer face as in 4.1 would give `q₁ = 0`.
- If all inner-face weights vanish, the surviving disks have one face, hence are plane trees
  with `ℓ` edges (1.7), including the vertex case. The equation reduces to the Catalan
  convolution, giving `W₀, W₁, W₂, W₃ = 1, 1, 2, 5`.

*Needs:* 1.3, 1.5, 1.7, 3.5 and 4.1 for the comparison with all-face weights. Mathlib supplies
nonnegative extended-real sums and their product rule.

### 4.7 Bipartite disks cut along geodesics

Take the unpointed bipartite disks of 4.6 at full perimeter `2ℓ`. For a positive-size disk,
let `o` be the tail of its root dart `r`. Read the vertices of the outer face at
`r, φ r, …, φ^(2ℓ) r`, including both visits to the root corner. Their distances to `o`
start and end at zero and change by exactly one at each edge (1.6). This gives a Dyck word
of semilength `ℓ`. The vertex disk gives the empty word. Repeated visits along the boundary
are indexed by their corner occurrences. The origin is fixed by the root, so no pointing
factor enters the count. (Bouttier–Guitter, *Planar maps and continued fractions*, §2.3,
Fig. 3, p. 12, and Appendix A, Fig. 16, pp. 40–41, with their distance parameter `d = 0`.)

**Elementary slices.** A `GeodesicSlice` of depth `i ≥ 1` is a rooted bipartite disk of outer
degree `2i`. Write its base dart as `B → C`. The outer walk starts with the base, goes from
`C` to an apex `A` in `i−1` steps, then from `A` to `B` in `i` steps. The two sides are
geodesics in the slice and have only their apex in common. The short side is the unique
shortest dart path from `C` to `A`; parallel darts can give distinct shortest paths with the
same vertex sequence. In the single-edge disk, `C = A`, the short side has length zero,
and the two boundary darts traverse the same edge. Count this depth-one slice of weight
one as a single choice among the `BoundedSlice` objects of depths `1 ≤ i ≤ m` for
every `m ≥ 1`. There is no slice of depth zero.
(Bouttier–Guitter, Appendix A, Fig. 16; for these intrinsic boundary conditions and the
one-edge convention in the quadrangular case, Guitter, *The distance-dependent two-point
function of quadrangulations*, §2.1, pp. 215–216.)

**The finite cut and its inverse.** Prove `exists_diskSlice_equiv`, a bijection on rooted classes between the disks of
perimeter `2ℓ` and the Dyck words of semilength `ℓ` carrying, at each down-step from height
`m`, one bounded slice of depth at most `m`. Its word records the actual distances above.
Its cut returns the original boundary dart as the base of its piece at each down-step,
and matches the inner faces of the pieces with the inner faces of the disk, preserving
their degrees. Consequently the bijection restricts to every fixed multiset of inner-face
degrees, and hence to each finite edge count since `n = ℓ + Σₖ k nₖ` for inner-face counts
`nₖ`. (Bouttier–Guitter, Appendix A, pp. 40–42.)

For the cut, use a descending geodesic toward `o` at each boundary corner. Our outer face
is on the left of the root dart, the mirror of the source's clockwise walk around the
outer face. At the corner of the outgoing boundary dart `e`, take the first descending dart
in the order `σ⁻¹e, σ⁻²e, …, e`. After taking `a`, scan in the same direction starting just
after its reverse `α a`. At distance zero the path ends. This convention tests the base
of a down-step last. Cut along these extremal geodesics. For a down-step `B → C` from height
`m`, the distinct initial portions of the two paths end at their common suffix toward `o`.
The resulting sides have lengths `i` and `i−1`, with apex at height `m−i`; the degenerate
filling is the depth-one single edge. Cutting separates copies of a seam and keeps every
inner face on one piece. Up-steps have no slice to choose.

Conversely, start at a single vertex and keep a path from it to the current boundary vertex.
For an up-step, add one edge to a fresh vertex and extend this path. For a down-step from
height `m` with slice of depth `i`, glue the long side of the slice along the last `i` edges
of the path, identifying its apex with the vertex at height `m−i`. Replace this part by the
short side, and use the base as the next boundary dart. The path is empty again at the end.
The extremal choice in the cut and uniqueness on the short side recover the glued seams,
including the folds at trivial slices. Root at the first boundary dart when `ℓ > 0`.

**Disk weights.** Put `Rₘ = boundedSlicePartition q m`, the sum of `diskInnerWeight q`
over bounded slices. In particular `R₀ = 0`. For arbitrary `q : ℕ → ℝ≥0∞`,
`diskPartition_dyck` gives the following identity, with `D` ranging over the Dyck words
of semilength `ℓ`.

```text
Wℓ = Σ_D Π_{j a down-step of D} R_{height just before step j}.
```

Each inner face contributes its weight in exactly one piece. Sum the product identity
for the cut over rooted classes, then factor the independent sums over slice choices.
The finite Dyck sum and the nonnegative sums over slice sizes need no admissibility
hypothesis. In the formal inner-face series the same identity holds coefficientwise by
the face correspondence. (Bouttier–Guitter, §§2.1 and 2.3, Fig. 3, and Appendix A.)

**Exact depth and pointing.** Prove `exists_geodesicSlice_pointed_equiv`: for `n, i ≥ 1`,
depth-`i` slices with `n+i` edges correspond to pointed rooted bipartite maps with `n` edges
whose root tail and head have distances `i` and `i−1` from the point. This is
`IsDescendingRootAt i`: the root sign `rootSign` of 4.4 is `false` and the root tail is at
distance `i`, so by the parity of 1.6 the head is at distance `i − 1`. Glue the long side
to the base followed by the short side. The base projects to the root, the apex to the
point, and every inner face becomes a face of the closed map with its original degree.
Cutting the canonical geodesic starting with the root reverses the gluing.
`geodesicSlice_empty_spec` singles out the depth-one, one-edge slice as the unique slice with
as many edges as its depth, so every other slice of depth `i` has `n + i` edges with `n ≥ 1`.
The exceptional slice is excluded from the gluing, whose closed map needs `n ≥ 1` edges. It
supplies the constant term `1` of `R₁`, and so of every `Rₘ` with `m ≥ 1`, separately (Bouttier–Guitter,
Appendix A, p. 41, which adds this conventional term to `r₁`).
[Bouttier–Guitter, Appendix A, p. 41, and Fig. 17, p. 42](https://arxiv.org/pdf/1007.0419v3#page=41).

**Quadrangulation specialization.** Prove
`positiveLabelCount_eq_natCard_descendingRoot`: for `n ≥ 1` and every `i`, `aᵢ(n)` is the
number of classes of `PointedBipartiteClass` with `2n` edges that are quadrangulations and
satisfy `IsDescendingRootAt j` for some `j ≤ i`. Route: by 2.3 with the sign `ε = false`, the
root dart `(r, true)` runs from the tree root along the arc of the root corner, so it descends,
and by 2.4 its tail is at distance `1 − min ℓ` from `v*`. Then `1 − min ℓ ≤ i` exactly when
`0 < i + ℓ(u)` at every vertex `u`, that is when shifting the labels by `i` makes them positive
(Bouttier–Guitter, §2.3, p. 11, shift the labels of a mobile in the same way). A planar
quadrangulation is bipartite (1.5), and renumbering `Fin (4n)` as `Fin (2 · 2n)` carries the
classes of 2.3 onto the quadrangulations among the classes of `PointedBipartiteClass`.

Then set `q₂ = t` and every other face weight to zero, and prove
`boundedSlicePartition_quadrangulations`, which identifies `Rᵢ` with
`Σₙ aᵢ(n) tⁿ` for `i ≥ 1`. By `exists_geodesicSlice_pointed_equiv` at each depth `j ≤ i`, the
slices with `n ≥ 1` inner quadrangles are counted by the previous target, and each inner
quadrangle contributes one power of `t`. The one-edge slice supplies the constant term
`aᵢ(0) = 1`.
[Fusy, lecture III, pp. 11–16](https://monge.univ-eiffel.fr/~fusy/Talks/PlanarMaps3.pdf#page=11).

**Checks.**

- At `ℓ = 0` the unique empty decoration gives `W₀ = 1`. The words of lengths two and four
  give `W₁ = R₁` and `W₂ = R₁² + R₂ R₁`. With every inner-face weight zero only the
  depth-one single edge survives at each down-step, giving the plane trees of 1.7.
- Give each inner quadrangle weight `t` and every other inner-face degree weight zero.
  At first order `R₁ = 1 + 2t + O(t²)` and `R₂ = 1 + 3t + O(t²)`
  (Guitter, §2.2, (2), p. 217). Thus among the nine perimeter-four disks with one inner
  quadrangle, four have distance profile `0,1,0,1,0` and five have profile `0,1,2,1,0`.
  Replacing the down-step height bound by a requirement of exact depth loses the constant
  term for the second profile.
- A square with an extra copy of one inner-facing boundary edge on the short side of a
  candidate depth-two slice has two one-edge geodesics from `C` to `A`. Counting vertex
  sequences would incorrectly admit it as a slice.
- For `α = (0 1)(2 3)(4 5)`, `σ = (0 2)(1 4 3)(5)` and root `0`, the outer walk is
  `(0 4 5 3)` and the inner face is the digon `(1 2)`. At corner `4` both darts `1`
  and `3` lead to the origin. Scanning by `σ⁻¹` selects `1`, the reverse of the first
  boundary step. The two down-steps give the one-edge slice and the slice carrying the digon.
- One face: the only planar bipartite map with two edges and all faces of degree `4` is the
  path `A — B — C`. Its descending pointed classes are `A → B` pointed at `B` (tail at distance
  `1`), `A → B` pointed at `C` (distance `2`) and `B → A` pointed at `A` (distance `1`). So
  `positiveLabelCount_eq_natCard_descendingRoot` gives `a₁(1) = 2` and `a₂(1) = 3`, the one-edge
  trees with child label in `{0, 1}` and in `{−1, 0, 1}`. The double edge is excluded by its
  two faces of degree `2`.

*Needs:* 1.1, 1.5 and 1.6 for darts, face walks, distance and bipartite parity, 2.5 for
`PointedBipartiteClass`, 3.5 for general boundary disks and the vertex disk, 4.1 for
`classWeight`, 4.4 for the root sign, 4.6 for inner-face weights and disk partition sums.
The quadrangulation specialization uses 2.3, 2.4 and 3.2. Mathlib supplies `DyckWord`,
finite products and nonnegative extended-real sums.

### Examples

- Uniform `2p`-angulations with `n ≥ 1` faces, for `p ≥ 1` and weights supported at `p` with
  `0 < qₚ < ∞`: the JS tree has `n` vertices with `p` children and `(p − 1) n + 1` leaves,
  and is uniform among such trees. For `p ≥ 2`, at the critical value of `qₚ` the offspring
  law is `p₀ δ₀ + (1 − p₀) δₚ` with mean `1`, so `p₀ = 1 − 1/p`. The digon case is the
  subcritical or inadmissible case of 4.1.
- Weights `qₖ = c^k` for `k ≥ 1` and real `c > 0`: for `0 ≤ x < 1/(4c)`, the binomial series
  gives `g(x) = 1 + Σ_{k≥1} C(2k − 1, k − 1) (c x)^k = (1 + (1 − 4cx)^(−1/2))/2`.
  The series diverges at `1/(4c)` and beyond, so `q` is admissible iff `g(z) = z` has a root
  in `(0, 1/(4c))`. For `c = 0`, all positive-index weights vanish, `g(x) = 1` and `Z = 1`.

### Dependencies

Layer 4 uses Layers 1–3, BienaymeGaltonWatsonTrees 1.1, 1.3 (`PlaneTree.toLocallyFinite`), 2.1,
3.1, 3.3, 3.4 and 4.1–4.4, and PopulationDynamics 1.1 and 1.4. Item by item:
4.1 uses 1.3, 2.5, 2.6 and 3.3; 4.2 uses 2.5, 2.6 and 4.1; 4.3
uses 2.5, 2.6, 4.1 and 4.2; 4.4 uses 1.3, 1.4, 1.5, 1.6, 2.5, 2.6, 4.1 and 4.2; 4.5 uses 2.1,
2.3, 2.6 and 4.2. The disk equation in 4.6 uses the finite decomposition of 3.5. The slice
decomposition in 4.7 uses the map distances of 1.6, the pointed classes of 2.5, the disks of
3.5, the class weights of 4.1, the root sign of 4.4 and the weights of 4.6. Its
quadrangulation specialization also uses 2.3, 2.4 and the positive-label counts of 3.2.

## Downstream consumers

- **Metric scaling limits.** The contour and label laws of 2.3–2.6 and 4.2–4.5 are inputs to
  the joint invariance principles for discrete snakes. For quadrangulations, the two contour
  arcs in 2.4 control pairwise distances, and the lower bound along the tree path enters the
  identification of the limiting metric quotient (LGM, §§6–7, especially the proof of Theorem 7.2).
- **Peeling and local limits.** The decomposition in 3.5 and disk weights in 4.6 supply one
  step of a bipartite Boltzmann exploration. Iteration requires an explored map with marked
  holes, a rule choosing the next boundary edge, and gluing independent disks of the specified
  perimeters. In Curien's exploration the holes have simple, pairwise vertex-disjoint boundaries,
  while the disks filling them may have pinch points (C, §§3.1–3.2). Local convergence also
  requires finite-radius rooted map neighborhoods retaining rotations and edge multiplicities,
  and their locally finite limits
  (C, §1.2 and Theorem 8). For triangulations, 3.4 supplies the simple-boundary census with
  loops and parallel edges allowed.
- **Random walks.** The edge incidence of 1.1 retains each outgoing dart. Choosing an incident
  dart uniformly counts parallel edges separately and counts both ends of a loop.
- **Enumeration by connectivity.** The multigraph and rooted corners supply the data for
  decomposing a map into its nonseparable root block and its attachments (T, §6, (6.3)).
  The angular bijection of 3.1 is the starting point for the correspondences of 2-connected
  maps with simple bicoloured quadrangulations, and 3-connected maps with irreducible
  bicoloured quadrangulations (Fusy, §1.5, with its size conventions).

## Scope and ownership

This roadmap owns the oriented dart carrier `CombinatorialMap`, its map `toPermutationTriple` to
permutation triples, the map-triple condition (`IsMapTriple`) and the equivalence from oriented
maps on arbitrary finite dart types to map triples (1.1). The reason is mathematical: every later
layer's combinatorics uses them, whatever surface realizes the map. It develops their vertices,
edges, faces, incidence multigraph and degrees, rooted and pointed classes with the counting of
classes, duality, bipartite maps, quadrangulations, triangulations with simple boundary, and the
graph distance of a map (Layer 1); plane trees drawn as maps (1.7); labelled, well-labelled and
mobile labellings of plane trees, the successor closure, and the Cori–Vauquelin–Schaeffer,
Bouttier–Di Francesco–Guitter and Janson–Stefánsson bijections with distances read from labels
(Layer 2). Layer 3 owns Tutte's bijection and formula, counts with prescribed face degrees and
root-face degree, Krikun's formula, and reversible root-edge deletion for finite disks with
general boundary. It also owns positive-label counts by height, the embedded minimal
3-orientation of a simple triangulation, the spanning tree its blossoming-tree opening selects,
and the identification of that opening with the contour code of GeometricTopology 4.14. Layer 4
owns Boltzmann weights on bipartite maps, admissibility, the one-type
and two-type laws of their tree codings, conditionings by size, uniform quadrangulations,
Tutte's unpointed bipartite disk equation with inner-face weights, and the geodesic slice
decomposition refining those disk weights by boundary distances.

Stated elsewhere and used here:

- BienaymeGaltonWatsonTrees owns finite plane trees, their Ulam–Harris addresses, the contour and the
  depth-first word (1.1, 2.1–2.3), the enumeration of trees and the rotation of words (2.5, 2.6),
  the embedding of finite trees into locally finite trees (1.3), the BGW law and its product
  formula (3.1, 3.4), product weights, simply generated trees,
  size conditioning, tilting and uniform plane trees (4.1–4.4). Every tree here is its
  `PlaneTree`, and every tree law is its `bgwLaw`, `simplyGeneratedLaw` or `sizeConditionedLaw`;
  the alternating two-type weight of 4.3 is defined here only for mobiles and is identified with
  its one-type BGW law at once.
- PopulationDynamics owns `offspringMean` (1.1) and the extinction criterion (1.4).
- **BelyiMaps (implemented in Tau Ceti).** Permutation triples (hypermaps) with their relabelling
  action, monodromy group, connectedness and automorphism group (0.1–0.4), cycle counts and their
  invariance (0.5), and Euler characteristic and genus (0.6). Here a map with `n` darts is a triple
  whose `σ1` is a fixed-point-free involution; Euler's inequality (1.2) and the rigidity of rooted
  maps (1.3, from 0.4) are Tau Ceti's theorems for that triple, and nothing here restates them.
- Mathlib owns permutations, cycles, group actions, multigraphs, simple graphs and their distance, Catalan
  numbers, double factorials and the geometric law.
- **GeometricTopology 4.14** owns rooted connected oriented sphere maps on darts with a
  distinguished spanning tree, their contour code (`a`, `A` on tree edges, `b`, `B` on the
  others) and its bijection onto shuffles of two Dyck words. Section 3.6 uses that bijection
  for the spanning tree selected by the minimal 3-orientation: the opening word is the code, read
  clockwise from the root corner with `D, U, +, −` for `a, A, b, B`, and the reconstruction and
  injectivity of the opening follow from it. Section 3.6 owns the minimal orientation, the tree
  it selects and this identification, not the code. Comparison of the dart carriers: 4.14
  compares its sphere maps with `TauCeti.BipartiteRibbonGraph` and `TauCeti.PermutationTriple`,
  by a white vertex of degree two on each edge, with `σinf` as face permutation and the vertex
  map as a separate terminal map, and uses the code for the bound `16^s` on sphere maps with
  `s` edges, from which it bounds the knot counts. Its
  comparison with triples and this roadmap's **general dart-level equivalence**
  (`equivMapTriple` and `toPermutationTriple_spec`, 1.1–1.3: any finite dart type, any genus,
  connected or not) send a map to the same triple `(σ, α, (α σ)⁻¹)`, so on rooted connected
  planar maps with at least one edge the two comparisons agree, and a map of 3.6 is a sphere map
  of 4.14 with the same darts. Its terminal one-vertex map corresponds to the perimeter-zero disk
  of 3.5.

Related roadmaps, compared here and not used:

- **The topology of maps.** The topological side of maps is outside this roadmap:
  drawing a combinatorial map on a surface and identifying its cells, the Heffter–Edmonds–Ringel
  correspondence between cellular drawings and rotation systems, Euler's formula for graphs
  embedded in a surface, generalized maps and non-orientable surfaces, the classification of
  surfaces, and the planarity of graphs (Kuratowski, Wagner, the five-colour theorem). Here planar
  means connected with `V − E + F = 2`, and no statement refers to a surface. The oriented dart
  carrier `CombinatorialMap` and its map `toPermutationTriple` to permutation triples are this
  roadmap's (1.1). A presentation of surfaces by generalized maps converts to and from this
  carrier and cites 1.1 for it. The conversion from
  a generalized map to `CombinatorialMap` needs a closed surface with a chosen orientation. Here
  `equivMapTriple` identifies oriented dart maps with triples whose second permutation is a
  fixed-point-free involution.
- **Foams 2.4 and LinkDiagrams 1.6.** The componentwise Euler test for the rotation systems of
  compatibly planar webs, and the disc/band models of planar diagram codes whose boundary cycles are
  the faces, are narrower targets on rotations and edge involutions, built there on Tau Ceti's
  triple and ribbon-graph comparisons; nothing here uses or restates them.

Not treated here: scaling limits of maps (the Brownian map, Gromov–Hausdorff convergence of
maps); local limits of maps (the uniform infinite planar quadrangulation and triangulation);
peeling processes; maps of positive genus beyond the definitions of Layer 1 (their enumeration,
the Marcus–Schaeffer and Chapuy bijections); non-orientable maps; triangulations with several holes
(the general case of K, Theorem 1); non-bipartite Boltzmann maps and the BDG bijection for
Eulerian maps; the quadratic method and matrix integrals; non-separable maps and Tutte's census of
`c`-nets; multitype branching processes beyond the alternating two-type weight of 4.3.

## Exact supplier contracts

### From Mathlib

- `DyckWord`, `DyckStep` and `DyckWord.semilength`
  (`Mathlib/Combinatorics/Enumerative/DyckWord.lean`) for the words in 4.7.
- `Graph.Simple`, `Graph.restrict` and `Relation.ReflTransGen` for the spanning inner-edge
  graph and the dual path test in 3.6.

- `Equiv.Perm`, `Equiv.Perm.SameCycle` and `Equiv.Perm.SameCycle.setoid`
  (`Mathlib/GroupTheory/Perm/Cycle/Basic.lean`); `Function.minimalPeriod`
  (`Mathlib/Dynamics/PeriodicPts/Defs.lean`); `Equiv.permCongr`, `Equiv.ofBijective`
  (`Mathlib/Logic/Equiv/Defs.lean`); `finRotate` (`Mathlib/Logic/Equiv/Fin/Rotate.lean`);
  `Fintype.equivFin`; `Equiv.swap`, for the root reversal on classes in 4.4.
- `Subgroup.closure`, `MulAction.IsPretransitive`, `MulAction.orbitRel`.
- `ZMod 2`, `LinearMap.ker` and `Module.finrank`, for the cycle space over `𝔽₂` in 1.5.
- `Graph`, `Graph.IsLink`, `Graph.IsLoopAt`, `Graph.Adj`
  (`Mathlib/Combinatorics/Graph/Basic.lean`) and `Graph.IsEdgeCut`
  (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`), for edge incidence and the bridge criterion.
- `SimpleGraph.fromRel` (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`), `SimpleGraph.dist`
  (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`) and `Finset.inf'` for the label minima in 2.4.
- `tsum_prod`, `ENNReal.tsum_mul_left` and `ENNReal.tsum_mul_right` for the sums in 4.6.
- `Polynomial.monomial` and `Polynomial.X` for perimeter polynomials in 3.5.
- `catalan` (`Mathlib/Combinatorics/Enumerative/Catalan/Basic.lean`), `Nat.doubleFactorial`
  (`Mathlib/Data/Nat/Factorial/DoubleFactorial.lean`), `Nat.choose`, `Nat.factorial`, `Nat.card`.
- `ProbabilityTheory.uniformOn` (`Mathlib/Probability/UniformOn.lean`),
  `ProbabilityTheory.geometricMeasure` (`Mathlib/Probability/Distributions/Geometric.lean`),
  `ProbabilityTheory.cond`, `MeasureTheory.Measure.sum`, `MeasureTheory.Measure.dirac` and
  `MeasureTheory.Measure.pi`.

### From Tau Ceti

- `Graph.Orientation` and `Graph.Orientation.outdegree` on a graph with labelled edges,
  and `Graph.exists_orientation_outdegree_eq_iff`
  (`TauCeti/Combinatorics/Graph/Orientation/Hakimi.lean` and its imports). Section 3.6
  applies the existence criterion to the graph of inner edges before using the embedding
  to select the minimal orientation.

- BelyiMaps 0.1–0.4, `TauCeti/Combinatorics/PermutationTriple/Basic.lean`:
  `TauCeti.PermutationTriple n` (`σ0`, `σ1`, `σinf` with `σinf * σ1 * σ0 = 1`), `TauCeti.PermutationTriple.ofTwo`,
  `TauCeti.PermutationTriple.ofTwo_σ0`, `TauCeti.PermutationTriple.ofTwo_σ1`, `TauCeti.PermutationTriple.ofTwo_σinf`, `TauCeti.PermutationTriple.ext_of_two`; the action of `Equiv.Perm (Fin n)` by
  simultaneous conjugation, with `TauCeti.PermutationTriple.smul_σ0`, `TauCeti.PermutationTriple.smul_σ1`, `TauCeti.PermutationTriple.isConnected_smul_iff`; `IsConnected`
  (`n ≠ 0` and transitive monodromy), `TauCeti.PermutationTriple.IsConnected.isPretransitive`; `TauCeti.PermutationTriple.automorphismGroup`,
  `TauCeti.PermutationTriple.mem_automorphismGroup_iff`, and `TauCeti.PermutationTriple.eq_one_of_mem_automorphismGroup_of_apply_eq` (an automorphism
  of a triple with transitive monodromy fixing a sheet is the identity).
- BelyiMaps 0.5, `TauCeti.orbitCount σ`, the number of cycles of `σ` with fixed points, with
  `TauCeti.orbitCount_one`, `TauCeti.orbitCount_conj`, `TauCeti.orbitCount_mul_comm`, `Equiv.Perm.orbitCount_inv` (inversion)
  and `Equiv.orbitCount_permCongr` (change of type) (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`).
- BelyiMaps 0.6, `TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean`: `TauCeti.PermutationTriple.eulerChar`
  (`orbitCount σ0 + orbitCount σ1 + orbitCount σinf − n`), `TauCeti.PermutationTriple.eulerChar_smul`, `TauCeti.PermutationTriple.even_eulerChar`,
  `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits`, `genus`,
  `TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus`, `TauCeti.PermutationTriple.eulerChar_one`.
- `TauCeti.PlaneTree` with `leaf`, `size`, `vertices` and `degreeAt`
  (`TauCeti/Combinatorics/Tree/Plane/Address.lean` and its imports): with unit labels, the plane
  trees of BienaymeGaltonWatsonTrees 1.1. `TauCeti.LocallyFiniteTree` and `TauCeti.prune`
  (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`), and `MeasureTheory.Measure.offspringMean`
  (`TauCeti/Probability/GaltonWatson/Kernel.lean`): the locally finite trees and the pruning of
  BienaymeGaltonWatsonTrees 1.3, and the mean of PopulationDynamics 1.1.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

Its `Suggested.lean` is not imported. `Suggested.lean` writes the plane trees of 1.1 as Tau Ceti's
(above) and restates, with the same meaning, the definitions its statements use:
`PlaneTree.contourAddresses` (with `PlaneForest.childContourAddresses`), `PlaneTree.degrees`,
`PlaneTree.heights`, `PlaneTree.weight`, `PlaneTree.toLocallyFinite`, `partitionFunction`,
`simplyGeneratedLaw`, `sizeConditionedLaw` and `bgwLaw`. Nothing else listed below is restated.

- 1.1: `PlaneTree` (`node : List PlaneTree → PlaneTree`), `PlaneTree.leaf`, `PlaneTree.vertices`
  (Ulam–Harris addresses in depth-first order, children from `1`), `PlaneTree.size` (vertices),
  `PlaneTree.degreeAt`.
- 1.3: `PlaneTree.toLocallyFinite`.
- 2.1: `PlaneTree.degrees`; 2.2: `PlaneTree.heights`; 2.3: `PlaneTree.contour`,
  `PlaneTree.contourAddresses` (the addresses visited by the contour) and
  `PlaneTree.contourAddresses_spec` (its depths are `contour`; the `i`-th vertex is first visited
  at step `2i − Hᵢ`).
- 2.5: `injective_rotate_degrees` (trees of size `n` with a marked index ↔ words `w` of length `n`
  with `w.sum + 1 = n`); 2.6: `card_planeTree_size` (`catalan (n − 1)` trees with `n` vertices,
  for `1 ≤ n`).
- 3.1: `bgwLaw ν`; 3.3: `bgwLaw_isFinite` (the BGW tree is finite with the extinction
  probability); 3.4: `bgwLaw_singleton` (`P(T = t) = Π ν{kᵤ(t)}`).
- 4.1: `PlaneTree.weight`, `partitionFunction`, `simplyGeneratedLaw` (the zero measure when the
  partition function is `0` or `∞`); 4.2: `sizeConditionedLaw`; 4.3: `tiltedLaw`,
  `sizeConditionedLaw_tiltedLaw`; 4.4: `sizeConditionedLaw_geometric`.

### From TauCetiRoadmap.PopulationDynamics

Not imported: `Suggested.lean` uses Tau Ceti's `MeasureTheory.Measure.offspringMean`, defined as
1.1 defines `offspringMean`.

- 1.1: `offspringMean ν = ∫⁻ k, k ∂ν`.
- 1.4: `extinctionProb_eq_one_iff` (extinction is almost sure iff the mean is at most `1` and
  `ν {1} ≠ 1`).

### From TauCetiRoadmap.GeometricTopology

- 4.14 (*Counting knots*, the paragraph on the upper bound): rooted connected oriented sphere
  maps given by dart rotations and a fixed-point-free involution, loops and parallel edges
  allowed, with a distinguished spanning tree; their contour code, with `a`, `A` for the first
  and second visits of a tree edge and `b`, `B` for those of the other edges; and the theorem
  that this code is a bijection onto shuffles of two Dyck words. Section 3.6 reads
  its opening word as this code for the tree selected by the minimal 3-orientation, and derives
  `triangulationOpening_injective` and the closure clause of `triangulationOpening_spec` from the
  bijection. GeometricTopology's `Suggested.lean` declares nothing for 4.14 at this pin, so
  nothing is imported. The missing carrier is the tree-rooted sphere map, a rooted map on darts
  with a distinguished spanning tree, together with its contour code into shuffles of two Dyck
  words. For this reason the opening–contour identification of 3.6 is stated in this README and
  not in `Suggested.lean`.

## Prior work

This section is secondary: it records an existing formalization as a cited source and does not
specify the targets above. random-trees-lean (github.com/igor-kortchemski/random-trees-lean), tag
`v1.0.1`, commit `3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0, has two directories
outside its default import that concern this roadmap. `BGW/RandomMaps` encodes maps as rotation
systems on `Fin (2m)` with its own rooted, pointed and oriented cells; its modules are not listed
in the library's result index, and almost all of them are `Aux` modules. `BGW/Multitype/TwoType`
has alternating two-type trees and the Janson–Stefánsson map on plane trees; its result index
lists `BGW.Multitype.TwoType.Basic` and `BGW.Multitype.TwoType.JansonStefansson`, and not
`BGW.Multitype.TwoType.GeometricReduction` or `BGW.Multitype.TwoType.GeometricDegrees`. The table names non-`Aux` entry points and says
where a result lives only in an `Aux` module.

| Item | Declarations (module) |
| --- | --- |
| 1.2 | `BGW.RandomMaps.card_orbitClass_add_card_orbitClass_le`, Euler's inequality `2 (V + F) ≤ |D| + 4` for a fixed-point-free involution `α` and a permutation `σ` generating a transitive action, that is for a connected map (`BGW.RandomMaps.ScoopAuxEuler`, an `Aux` module, its only home) |
| 1.5 | `BGW.RandomMaps.PlanarRotationSystem.IsBipartite` gives the same colouring predicate, and `BGW.RandomMaps.bipartitePlanarRotationEquiv` compares two carriers that already require bipartiteness (`BGW.RandomMaps.PlanarRotationComparison`). The even-face characterization is a target of 1.5. |
| 2.5, 2.6 | `BGW.RandomMaps.bdgjsMap`, `BGW.RandomMaps.bdgjsTree`, `BGW.RandomMaps.bdgjsTree_bdgjsMap`, `BGW.RandomMaps.bdgjsMap_bdgjsTree`, `BGW.RandomMaps.bdgjs_faceDegree` (`BGW.RandomMaps.LabelledMobile`): the composite of the BDG and JS bijections, with labelled one-type trees, resting on the `Aux` modules `BGW.RandomMaps.LabelledMobileAux*` (the JS part in `BGW.RandomMaps.LabelledMobileAuxJS`, which imports `BGW.Multitype.TwoType.JansonStefansson`) |
| 2.5 (distances) | `BGW.RandomMaps.bdgjs_shiftedLabel_eq_dist` (`BGW.RandomMaps.LabelledMobile`) |
| 2.6 | `BGW.Multitype.TwoType.jsCollapseEven`, `BGW.Multitype.TwoType.jsExpandEven`, `BGW.Multitype.TwoType.size_jsCollapseEven` (`BGW.Multitype.TwoType.JansonStefansson`); `BGW.Multitype.TwoType.jsCollapseEquiv` (`BGW.Multitype.TwoType.GeometricReduction`); `BGW.Multitype.TwoType.count_zero_degrees_jsCollapseEven`, `BGW.Multitype.TwoType.count_succ_degrees_jsCollapseEven` (`BGW.Multitype.TwoType.GeometricDegrees`): the clauses of `jsWhite_bijective`, the white vertices being those of even depth |
| 3.4 | `BGW.RandomMaps.SimpleBoundaryTriangulation`, `BGW.RandomMaps.krikunSimpleBoundaryCoefficient`, `BGW.RandomMaps.simpleBoundaryTriangulationCount_eq_krikunSimpleBoundaryCoefficient` (`BGW.RandomMaps.SimpleBoundaryTriangulationEnumeration`, resting on `Aux` modules) |
| 4.1, 4.4 | `BGW.RandomMaps.bdgjs_weight`, `BGW.RandomMaps.bdgjs_law` (`BGW.RandomMaps.LabelledMobile`): the weight identity map by map, and the law on the maps with `n − 1` edges and `K + 1` vertices (the edges-and-vertices bullet of 4.4), for `2 ≤ n` |
| 4.3 | `BGW.Multitype.TwoType.twoTypeWeight` (`BGW.Multitype.TwoType.Basic`); `BGW.Multitype.TwoType.coe_twoTypeWeight_geometric_jsCollapseEven`, `BGW.Multitype.TwoType.tsum_twoTypeWeight_geometric_eq` (`BGW.Multitype.TwoType.GeometricReduction`) give the product-weight identity underlying `twoTypeWeight_eq_bgwLaw_jsWhite` for weights `a bᵏ` at even depth and arbitrary weights at odd depth. The private theorem `tsum_twoTypeWeight_even_eq_one` (`BGW.Multitype.TwoType.ExceptionalRootTransferMassAux`) proves normalization for strictly positive critical pairs. Section 4.3 covers the Boltzmann pair for every admissible weight sequence satisfying (W), including subcritical laws and laws with zero entries. |

The library has no statement of Tutte's formula, of the CVS bijection, of Tutte's bijection, of
the count of 3.3 or of duality.

**What this roadmap takes from the library.** The library's author is the author of this roadmap,
and the library is released under Apache-2.0.

- *Names.* Comparing final identifiers, with the root namespace ignored (`BGW` there,
  `TauCetiRoadmap.PlanarMaps` here), some declarations of `Suggested.lean` share their name with a
  library declaration.
  - The same notion on the library's rotation systems: `facePerm`, `faceDegree` and `IsBipartite`
    (`BGW.RandomMaps.PlanarRotationSystem.facePerm`,
    `BGW.RandomMaps.PlanarRotationSystem.faceDegree` and
    `BGW.RandomMaps.PlanarRotationSystem.IsBipartite`).
  - The same notion on another carrier: `faceOf`, `faceDegree` and `graph` for polygon
    dissections (`BGW.Combinatorics.Dissection`), and `twoTypeWeight` and `jsChain` for
    alternating two-type trees (`BGW.Multitype.TwoType`).
  - Different objects: `LabelledTree` (Cayley's labelled trees, as simple graphs on `Fin k`,
    `BGW.Combinatorics.LabelledTreeCount`), `Vertex` (the vertices of a plane tree), `vertexCount`
    (the number of vertices of a tree), `mirror` (the mirror image of a plane tree), and
    private helpers named `relabel`.
  - The private `contourLabel` in `BGW.RandomMaps.ScoopAuxSplitTree` returns an exterior corner
    or a component. This roadmap's `contourLabel` returns an integer label.
  - `LabelledMobile` is a declaration here and a module name in the library
    (`BGW.RandomMaps.LabelledMobile`).
- *Statements.* The library uses connected genus-zero rotation systems on `Fin (2m)` and
  counts maps by their numbers of edges and vertices together. Its weights are in `ℝ≥0` and its
  laws are probability mass functions. Its plane trees use a W-type with zero-based addresses
  and carry a root type in the two-type theory.
- *Code.* `IsConnected.eulerChar_le_two` applies Tau Ceti's theorem for permutation triples.
  `natCard_bridgeLabelling_jsWhite` follows from the labelling equivalence and the mobile count.
  The edge-orbit and incidence lemmas of 1.1 and the adjacency comparison of 1.6 have direct
  proofs. The other theorem targets use `sorry`. The equivalence `equivMapTriple` and the
  constructions on darts, including the field obligations of `multigraph`, are independent
  of the library. The following definitions use the same direct formulas as the library.
  - `facePerm` (`σ * α`, written `edge.trans vertex` there);
  - `Vertex` and `Face` (the quotient by `Equiv.Perm.SameCycle.setoid`, the library's
    `BGW.RandomMaps.OrbitClass`);
  - `vertexOf` and `faceOf` (the quotient map `Quotient.mk`, the library's `BGW.RandomMaps.orbit`);
  - `IsBipartite` (a Boolean colouring constant along `σ` and changed by `α`);
  - `jsWeight` (the library's `BGW.RandomMaps.mobileTheta`: `1` at `0`, and `C(2k − 1, k − 1) qₖ`
    at `k ≥ 1`).

  `jsChain` has the recursion of the library's `BGW.Multitype.TwoType.jsChain` (the empty chain
  is a leaf, and each element receives the rest of the chain as its last child). There, however,
  it receives subtrees that are already transformed, and `BGW.Multitype.TwoType.jsCollapseEven`
  is defined through `BGW.PlaneTree.fold` on the W-type, where here `jsWhite`, `jsChain` and
  `jsWhiteList` are mutually recursive on a nested inductive type. The other shared names have
  different bodies: `faceDegree` is a `Function.minimalPeriod` here and the size of an orbit
  there, and `twoTypeWeight` is a product over the vertex list of masses of measures here and a
  `BGW.PlaneTree.fold` of `ℝ≥0` weights there.

## References

Page numbers are those printed in the specified editions of the lecture notes, journal
articles and arXiv preprints.

- W. T. Tutte, *Combinatorial oriented maps*, Canad. J. Math. 31 (1979), 986–1004,
  §§2–4, §7.2 and §11, Theorems 11.2–11.3 (TO). [Journal article](https://doi.org/10.4153/CJM-1979-091-3).
- G. Miermont, *Aspects of random maps*, Saint-Flour lecture notes, draft of 9 October 2014,
  §2.1, Fig. 2.1 and §2.3, Proposition 2.3.8 (SF).
  [Author's notes](https://perso.ens-lyon.fr/gregory.miermont/coursSaint-Flour.pdf).
- N. Curien, *Peeling random planar maps*, preliminary Peccot lecture notes, §§1.2, 2.1–2.3,
  3.1–3.2 and 4.2 (C). [Author's notes](https://www.imo.universite-paris-saclay.fr/~nicolas.curien/cours/peccot.pdf).
- É. Fusy, *Counting unrooted maps using tree-decomposition*, Séminaire Lotharingien de
  Combinatoire 54A (2007), article B54Al, §1.5.
  [Author's copy](https://monge.univ-eiffel.fr/~fusy/Articles/Fusy_unrooted_long.pdf#page=7).
- É. Fusy, *Planar maps: bijections and applications*, AEC summer school, 2018.
  [Lecture III, distance-refined quadrangulations](https://monge.univ-eiffel.fr/~fusy/Talks/PlanarMaps3.pdf#page=11)
  and [lecture IV, orientations on triangulations](https://monge.univ-eiffel.fr/~fusy/Talks/PlanarMaps4.pdf#page=21).
  [Lecture II, prescribed degrees and feasibility](https://monge.univ-eiffel.fr/~fusy/Talks/PlanarMaps2.pdf#page=82).
- S. Felsner, *Lattice Structures from Planar Graphs*, Electronic J. Combin. 11 (2004), R15,
  §§2.1–2.2, Lemmas 1 and 10. [Paper](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/EJC/Volume_11/PDF/v11i1r15.pdf#page=8).
- M. Albenque, *Orientations and the combinatorics of planar maps*, Lyon, 2017, lecture II,
  opening, closure and simple triangulations. [Author's slides](https://www.irif.fr/~malbenque/slides/Albenque_Lyon_2.pdf#page=74).
- M. Albenque and D. Poulalhon, *Generic method for bijections between blossoming trees
  and planar maps*, arXiv:1305.1312v3, §§2.1–2.3, Theorem 2.3, Corollary 2.4 and Proposition 2.5.
  [Paper](https://arxiv.org/pdf/1305.1312v3#page=9).
- G. Chapuy, *An introduction to map enumeration*, lecture notes of 5 September 2014,
  §2.1, Theorem 6. [Author's notes](https://www.irif.fr/~chapuy/AEC/coursHagenberg.pdf#page=12).
- G. Schaeffer, *Planar maps*, in the *Handbook of Enumerative Combinatorics*, eqs. (1.9)
  and (1.11) in the author's version. [Author's chapter](https://www.lix.polytechnique.fr/~schaeffe/Biblio/HB.pdf#page=29).
- J. Bouttier and E. Guitter, *Planar maps and continued fractions*, arXiv:1007.0419v3,
  §2.3, Fig. 3, and Appendix A, Figs. 16–17,
  for the boundary distance path and the slice decomposition.
  [Paper](https://arxiv.org/pdf/1007.0419v3#page=40).
- E. Guitter, *The distance-dependent two-point function of quadrangulations*, Ann. Inst. H.
  Poincaré D 4 (2017), §§2.1–2.2, pp. 215–217. [Paper](https://www.numdam.org/item/AIHPD_2017__4_2_213_0.pdf#page=4).
- J.-F. Le Gall and G. Miermont, *Scaling limits of random trees and planar maps*, Clay
  Mathematics Proceedings 15 (2012), 155–211; read in arXiv:1101.4856v2 (24 July 2012),
  https://arxiv.org/abs/1101.4856v2, §§5–7 (LGM).
- P. Chassaing and G. Schaeffer, *Random planar lattices and integrated superBrownian excursion*,
  Probab. Theory Related Fields 128 (2004), 161–212; read in arXiv:math/0205226v1,
  https://arxiv.org/abs/math/0205226v1 (CS).
- R. Cori and B. Vauquelin, *Planar maps are well labeled trees*, Canad. J. Math. 33 (1981),
  1023–1042 (CV).
- J. Bouttier, P. Di Francesco and E. Guitter, *Planar maps as labeled mobiles*, Electron. J.
  Combin. 11 (2004), Research Paper 69, 27 pp.; read in arXiv:math/0405099v3,
  https://arxiv.org/abs/math/0405099v3, §2 (BDG).
- J.-F. Marckert and G. Miermont, *Invariance principles for random bipartite planar maps*, Ann.
  Probab. 35 (2007), 1642–1705; read in arXiv:math/0504110v3, https://arxiv.org/abs/math/0504110v3
  (MM).
- S. Janson and S. Ö. Stefánsson, *Scaling limits of random planar maps with a unique large face*,
  Ann. Probab. 43 (2015), 1045–1081; read in arXiv:1212.5072v2, https://arxiv.org/abs/1212.5072v2
  (JS).
- C. Marzouk, *Scaling limits of random bipartite planar maps with a prescribed degree sequence*,
  Random Structures Algorithms 53 (2018), 448–503; read in arXiv:1612.08618v2,
  https://arxiv.org/abs/1612.08618v2 (Mz17).
- C. Marzouk, *On scaling limits of planar maps with stable face-degrees*, ALEA Lat. Am. J.
  Probab. Math. Stat. 15 (2018), 1089–1122; read in arXiv:1803.07899v1,
  https://arxiv.org/abs/1803.07899v1 (Mz18).
- I. Kortchemski and C. Marzouk, *Large deviation local limit theorems and limits of
  biconditioned trees and maps*, arXiv:2101.01682v3 (9 June 2021),
  https://arxiv.org/abs/2101.01682v3 (KM).
- M. Krikun, *Explicit enumeration of triangulations with multiple boundaries*, arXiv:0706.0681v2
  (17 July 2007), https://arxiv.org/abs/0706.0681v2 (K).
- W. T. Tutte, *A census of planar maps*, Canad. J. Math. 15 (1963), 249–271 (T).
  [Journal article](https://doi.org/10.4153/CJM-1963-029-x).
