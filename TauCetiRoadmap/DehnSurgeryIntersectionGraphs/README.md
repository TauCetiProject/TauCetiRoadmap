# Roadmap: intersection graphs in Dehn surgery, the Gordon–Luecke theorem and Property P

**Summary.** Let `M` be a compact orientable `3`-manifold with a torus boundary component `T`, and
let `α`, `β` be slopes on `T` at distance `Δ = Δ(α, β)`, the minimal number of intersections of
curves of the two slopes. Closed surfaces `P̂` in the filling `M(α)` and `Q̂` in `M(β)`, each
meeting the core of the filling solid torus transversely, cut down to punctured surfaces `P` and
`Q` in `M`, and the arcs of `P ∩ Q` form two labelled graphs, `G_P` in `P̂` and `G_Q` in `Q̂`, with
fat vertices the capping discs. Combinatorial configurations in one graph (Scharlemann cycles,
great webs, sets of faces representing all sign types) become submanifolds of the other filling
(punctured lens spaces, summands with finite nonzero first homology, essential spheres meeting the
core fewer times). This roadmap builds that machinery and proves with it the theorems on surgery on
knots in `S³` that it was invented for.

The headline theorems are these.

- **Nontrivial surgery on a nontrivial knot is never `S³`** (Gordon–Luecke). Let `K` be a smooth
  knot in `S³` that is not smoothly ambient isotopic to the unknot, and `Φ` any solid-torus
  neighbourhood of `K`. Every Dehn filling of the exterior of `Φ` along a slope other than the
  meridian is not homeomorphic to `S³`. With GeometricTopology §8.1's extension argument this gives
  that knots in `S³` are determined by their complements.
- **Reducible surgeries.** If a Dehn filling of the exterior of a nontrivial knot in `S³` is
  reducible, it has a lens space as a connected summand (Gordon–Luecke) and its slope is integral,
  that is, at distance one from the meridian (Gordon–Luecke). In particular every homology sphere
  obtained by surgery on a knot in `S³` is irreducible.
- **The combinatorial dichotomies.** For planar surfaces with no boundary-parallel arcs of
  intersection: if `Δ ≥ 2`, one of the graphs has a Scharlemann cycle (Culler–Gordon–Luecke–Shalen);
  if `Δ = 1`, either `G_Q` has a Scharlemann cycle or the faces of `G_P` represent all types
  (Gordon–Luecke); with Parry's theorem that all types implies torsion, a set of faces representing
  all types bounds, together with a disc in `Q̂` and the filling solid torus, a summand with finite
  nonzero first homology.
- **Compressing surfaces under filling** (Culler–Gordon–Luecke–Shalen). If an essential torus in
  `M` compresses in two fillings at distance at least two, it cobounds a cable space with `T`; and
  if two fillings contain essential spheres coming from essential planar surfaces of `M`, then
  `Δ ≤ 1` or one of them has a lens space summand.
- **Property P.** For every smooth knot `K ⊂ S³` not smoothly ambient isotopic to the unknot, no
  Dehn filling of the exterior of any solid-torus neighbourhood along a slope other than the
  meridian is simply connected. This is the pinned proposition
  `TauCeti.KronheimerMrowkaPropertyPTheorem`, proved here from the Gordon–Luecke theorem and the
  Poincaré conjecture (Kronheimer–Mrowka, p. 296, record this derivation).

The roadmap has six layers: fillings and graphs of intersection (Layer 1); the algebra of sign types
and the directed graphs that search for faces representing them (Layer 2); cycles, webs and the
combinatorial dichotomies (Layer 3); the topology of faces (Layer 4); thin position of knots in
`S³` (Layer 5); and knots in `S³` (Layer 6), ending with Property P.

GeometricTopology supplies the knot exterior, Dehn filling along a slope with its uniqueness and
smooth structure (§5.2), Alexander's theorem, Dehn's lemma and the loop theorem (§8.1), the prime
decomposition (§8.2), incompressible surfaces (§8.3), and Brown's collaring theorem and the smooth
structures of `3`-manifolds (§§2.1 and 11.2), from which §6.1 derives the taming of locally flat
surfaces. Poincare3D supplies the Poincaré conjecture in its topological form
(§15.1). CerfTheory supplies the local models of births, deaths and crossings in one-parameter
families of functions (§§2.1–2.5). Tau Ceti supplies slopes, framed boundary tori, Dehn fillings of
knot exteriors, solid-torus neighbourhoods, lens spaces, and the propositions
`TauCeti.HasPropertyP` and `TauCeti.KronheimerMrowkaPropertyPTheorem`.

## Conventions

- **Manifolds** are compact, orientable and smooth unless they are fillings of the exterior of an
  arbitrary solid-torus neighbourhood, which are topological spaces; §6.1 identifies those fillings
  with fillings of smooth knot exteriors. `M` denotes a compact connected orientable `3`-manifold
  and `T` a torus component of `∂M`.
- **Slopes** are Tau Ceti's `TauCeti.Slope`: classes of primitive elements of `H₁(T; ℤ)` modulo
  sign. On a framed torus (`TauCeti.FramedBoundaryTorus`) the slope of `pμ + qλ` has value `p/q`
  (`TauCeti.FramedBoundaryTorus.slopeEquiv`), the meridian is `∞`. The **distance** of slopes with
  primitive representatives `a, b` is `Δ(a, b) = |det(a, b)|` in any basis (§1.1). A slope is
  **integral** for a knot in `S³` when it is at distance one from the meridian, that is, when its
  value in any framing with that meridian is an integer.
- **The preferred framing.** For a knot `K ⊂ S³` the **preferred framing** of the boundary torus of
  its exterior is Tau Ceti's `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`: the
  meridian `μ_K` with the longitude that is null-homologous in the exterior, the convention of
  GeometricTopology §5.2 for `S³_{p/q}(K)`. The framing of a solid-torus neighbourhood,
  `TauCeti.IsSolidTorusNeighborhood.framedBoundaryTorus`, has the same meridian and in general
  another longitude. Surgery coefficients, the statements that read homology off the value of a
  slope (the order of `H₁`, homology spheres, the `0`-filling) and the examples labelled by a
  coefficient take values in the preferred framing; distance, the meridian and integrality are the
  same in every framing with meridian `μ_K`.
- **Fillings.** `M(α)` is the filling of `M` along `α`: a solid torus `V_α` glued to `T` so that the
  boundary of a meridian disc of `V_α` has slope `α` (`TauCeti.DehnFilling`). `K_α` is the core of
  `V_α`, a knot in `M(α)` with exterior `M`. For a knot `K ⊂ S³` with exterior `M_K`, `μ_K` is its
  meridian, so `M_K(μ_K) = S³`.
- **Surfaces in fillings.** `P̂ ⊂ M(α)` is a closed surface meeting `K_α` transversely in
  `p ≥ 1` points, and `P = P̂ ∩ M` is the punctured surface it leaves; likewise `Q̂ ⊂ M(β)`, `q`
  and `Q`. A sphere is **essential** if it bounds no ball; a manifold is **reducible** if it
  contains an essential sphere and **irreducible** otherwise (`TauCeti.IsSphereBoundsBall`). A
  planar surface in `M` is **essential** if it is incompressible and is not a boundary-parallel
  disc or annulus.
- **Lens spaces** are the closed `3`-manifolds `L(k, l)` with `k ≥ 2` (Tau Ceti's
  `TauCeti.LensSpace`): their fundamental group is cyclic of order `k`, so `S³` and `S¹ × S²` are
  not lens spaces, as in Culler–Gordon–Luecke–Shalen §2.0. A **punctured lens space** is a lens
  space with the interiors of finitely many disjoint balls removed.
- **Graphs.** `G_P` and `G_Q` are the labelled fat-vertex graphs of §1.3. Vertices of one graph are
  the labels of the other. The `q`-intervals are the pairs `(i, i + 1)` of consecutive labels modulo
  `q`. Two vertices are **parallel** if they have the same sign and **antiparallel** otherwise.
- **Types.** For a finite set `L`, an `L`-type is a function `τ : L → {±1}`; types `τ` and `−τ`
  are identified wherever representation is concerned (§2.1).
- **Heights.** `S³` is the unit sphere of `ℝ⁴`, `h` is the last coordinate and `±∞` are its poles;
  `S³ ∖ {±∞}` is identified with `S² × ℝ` by `h` and the radial projection, and the level spheres
  are `h⁻¹(t)`.

## Layer 1: fillings, surfaces in standard position and intersection graphs

### 1.1 Slopes, distance and fillings

Define the distance of two slopes. For a free `ℤ`-module `H` of rank two, the distance `Δ(s, t)` is
`|det(a, b)|` for primitive representatives `a` of `s` and `b` of `t`, the determinant taken in any
basis; for a framed torus, the distance of slopes of values `p/q` and `r/u` is `|pu − qr|`, and the
distance from the meridian `∞` to `p/q` is `|q|`. Prove:

- `Δ` is well defined (independent of signs and of the basis, by `det` of a matrix in `GL₂(ℤ)`
  being `±1`), symmetric, zero exactly on the diagonal, and invariant under every automorphism of
  `H`; `Δ(s, t) = 1` if and only if representatives of `s` and `t` form a basis of `H`.
- For slopes `α ≠ β` on a torus `T`, simple closed curves of slopes `α` and `β` can be isotoped to
  meet transversely in exactly `Δ(α, β)` points, all of the same sign for any orientations, and no
  fewer: `Δ` is the minimal geometric intersection number (Farb–Margalit, *A Primer on Mapping
  Class Groups*, Chapter 1, for the curves of `T²`; the isotopy of `T` by linear maps of the
  universal cover realises the minimum).
- The value of a slope at distance `Δ` from the meridian of a knot in `S³` has denominator `±Δ` in
  every framing with that meridian; it is integral exactly when `Δ = 1`.

Fillings of a compact `M` along slopes of a boundary torus `T` are GraphManifolds §1.4's
`M(s) = M ∪_φ (D² × S¹)`, well defined up to homeomorphism and agreeing with Tau Ceti's
`TauCeti.DehnFilling` for knot exteriors; for knot exteriors GeometricTopology §5.2 supplies the
uniqueness of `M(α)` up to homeomorphism fixing `M` for every gluing of slope `α`, the smooth
structure, and `H₁(S³_{p/q}(K)) ≅ ℤ/p`. Prove the two facts about fillings used throughout: the
filling `M(α)` contains `M` as the exterior of `K_α`, with `α` the meridian of `K_α`; and for a knot
in `S³`, a filling along a slope at distance `Δ` from the meridian has `H₁` of order `|p|` where
`p/q` is the value of the slope in the preferred framing, so for `Δ ≥ 2` the filling has finite
first homology unless `p = 0`, and `p = 0` forces `Δ = 1`.

**Checks.**

- In `ℤ²`, `Δ((1, 0), (0, 1)) = 1`, `Δ((2, 1), (1, 1)) = 1` and `Δ((1, 2), (5, 2)) = 8`, while
  `(1, 0)` and `(−1, 0)` give distance `0`: they are the same slope (by evaluation).
- The slopes `1/2` and `5/2` on the unknot are at distance `2` from the meridian and their fillings
  are `S³` and `L(5, 2)` (GeometricTopology §5.4's check): distance alone does not see the knot.
- The slope `0` is at distance `1` from `∞`, and the slope `1/n` is at distance `|n|` from `∞` and
  `1` from `0`.
- Let the unknot have a solid-torus neighbourhood whose longitude is `λ₀ + μ`, `λ₀` the preferred
  longitude. The slope of value `0` in that framing is the class `μ + λ₀`, of preferred value `1`,
  and its filling is `S³`, with `H₁ = 0`; the order `|p|` read off the value `0/1` in that framing
  would give `H₁ ≅ ℤ`.

*Needs:* GraphManifolds §1.4 (Dehn filling of a compact `3`-manifold along a slope),
GeometricTopology §5.2 (fillings, uniqueness along a slope, homology of fillings),
GeometricTopology §1.7.2 (curves on the torus); Tau Ceti `TauCeti.Slope`, `TauCeti.IsPrimitive`,
`TauCeti.FramedBoundaryTorus`, `TauCeti.DehnFilling`, `TauCeti.IsSolidTorusNeighborhood`,
`TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`; Mathlib `Matrix.det`,
`Matrix.GeneralLinearGroup`.

### 1.2 Punctured surfaces in standard position

Let `P̂ ⊂ M(α)` and `Q̂ ⊂ M(β)` be as in *Conventions*, with `P = P̂ ∩ M`, `Q = Q̂ ∩ M`. Prove that,
after isotopies of `P̂` in `M(α)` and `Q̂` in `M(β)` that do not change `p` and `q`:

- **(A1)** `P̂ ∩ V_α` is a union of `p` meridian discs of `V_α` and `Q̂ ∩ V_β` a union of `q`
  meridian discs of `V_β`, so each component of `∂P` is a curve of slope `α` and each component
  of `∂Q` a curve of slope `β`;
- **(A2)** `P` and `Q` are transverse, and each component of `∂P` meets each component of `∂Q` in
  exactly `Δ(α, β)` points.

Then `P ∩ Q` is a finite union of circles and properly embedded arcs. Condition **(A3)** is that no
arc of `P ∩ Q` is boundary-parallel in `P` or in `Q`: no arc `γ` cobounds a disc with an arc of `∂P`
(or of `∂Q`). Prove the standard ways of reaching (A3) (Gordon, *Combinatorial methods*, §2;
Culler–Gordon–Luecke–Shalen §2.5, Lemma 2.5.1):

- If `P̂` is an essential sphere in `M(α)` and `p` is minimal among essential spheres in `M(α)`,
  then `P` is incompressible and boundary-incompressible in `M`; then no arc of `P ∩ Q` is
  boundary-parallel in `P` (an outermost such arc gives a boundary compression of `P`, hence a
  compression), and after an isotopy no circle of `P ∩ Q` bounds a disc in `Q`. Minimality also
  gives `|S ∩ K_α| ≥ p` for every essential sphere `S ⊂ M(α)` transverse to `K_α`
  (Gordon–Luecke, *Reducible manifolds*, p. 387).
- The same holds with the roles exchanged when `Q̂` is essential and `q` minimal.
- When `P̂` separates `M(α)`, the signs of the vertices `1, …, p` (in the order of their boundary
  curves along `T`) alternate, so `p` is even; this holds for every sphere in `S³` and, by
  `H₁(M(α); ℚ) = 0`, for every sphere in a filling of a knot exterior in `S³` other than the slope
  `0`.

The case of a level sphere in a thin presentation, where (A3) is the content of thin position, is
Layer 5's.

**Checks.**

- The boundary of a regular neighbourhood of a meridian disc of `K ⊂ S³`, capped off, is a sphere
  meeting `K` twice and bounding a ball: the minimality statement needs `P̂` essential.
- A closed curve meets a separating sphere transversely an even number of times, consistent with
  `p` even in the third item.

*Needs:* §1.1; GeometricTopology §8.1 (Dehn's lemma, the loop theorem, Alexander's theorem),
GeometricTopology §8.2 (irreducibility), GeometricTopology §8.3 (incompressible surfaces),
GeometricTopology §3.3 (isotopy extension); Tau Ceti `TauCeti.IsIncompressible`,
`TauCeti.IsSphereBoundsBall`.

### 1.3 Labelled fat-vertex graphs and graph pairs

Define the combinatorial objects of the theory, independent of the topology.

- A **fat-vertex graph in the sphere** is a finite combinatorial map: a finite set of vertices, a
  finite set of darts with a map to the vertices, a permutation `σ` of the darts preserving that map
  and cyclic on the darts at each vertex (their cyclic order), and a fixed-point-free involution `ι`
  (the two ends of each edge); its boundary cycles are the orbits of `σ ∘ ι`, together with one
boundary cycle for each vertex with no darts (an isolated vertex). Each connected
  component is planar, `V − E + F = 2` with `F` its number of boundary cycles, and each component
  other than one is placed in a boundary cycle of another, the placements forming a tree. The faces
  are the regions of the sphere this describes: a graph with `c` components has
  `F_total − (c − 1)` faces and satisfies `V − E + F = 1 + c`. A **graph in a disc**
  (Culler–Gordon–Luecke–Shalen §2.5, p. 278) adds boundary darts, ends of boundary edges on the
  boundary circle in a given cyclic order. A face is a **disc face** when it is simply connected, that is, its boundary is a single cycle of the map
  and it contains no other component. **Corners** are the consecutive dart pairs at a vertex along
  a face. Two edges are **parallel** if they cobound a disc face with two corners (a bigon), and a
  **parallel family** is a maximal chain of mutually parallel edges.
- A **labelling** with `q` labels assigns to each vertex `v` a sign `ε(v) = ±1` and to each dart at
  `v` a label in `ZMod q`, such that `v` has `Δq` darts and the label increases by `ε(v)` from each
  dart to the next in the cyclic order: around a positive vertex the labels `1, …, q` occur `Δ`
  times anticlockwise, around a negative vertex clockwise. Each label `x` carries a **parity**
  `±1`, and the **character** of the dart with label `x` at `v` is `parity(x) · ε(v)`.
- A **graph pair** `(G_P, G_Q)` consists of a labelled graph `G_P` with `p` vertices and labels
  `ZMod q`, a labelled graph `G_Q` with `q` vertices and labels `ZMod p`, the parity of a label of
  one graph being the sign of the corresponding vertex of the other, and a bijection between their
  edges such that an edge of `G_P` joining label `x` at vertex `i` to label `x'` at vertex `i'`
  corresponds to an edge of `G_Q` joining label `i` at vertex `x` to label `i'` at vertex `x'`. It
  satisfies the **parity rule**: every edge joins darts of opposite character; equivalently, an
  edge of `G_P` joins parallel vertices exactly when the corresponding edge of `G_Q` joins
  antiparallel vertices. A **trivial loop** is a disc face with exactly one edge.

A connected fat-vertex graph with at least one edge is Tau Ceti's `TauCeti.BipartiteRibbonGraph`,
with the darts as its edges, the vertices as its black vertices with rotation `σ`, and the edges as
its white vertices, all of degree two, with rotation `ι`. Its faces, the orbits of
`TauCeti.BipartiteRibbonGraph.facePerm = (ι ∘ σ)⁻¹`, correspond under `ι` to the boundary cycles,
`TauCeti.BipartiteRibbonGraph.eulerChar` is `V − E + F`, and planarity is genus `0`
(`TauCeti.BipartiteRibbonGraph.IsConnected.two_sub_two_mul_genus`). This section adds to that
carrier the isolated vertices, the placement of components in faces, the boundary darts of a graph
in a disc, and the labels, signs and edge correspondence of graph pairs.

Prove the realisation theorem: surfaces satisfying (A1) and (A2) of §1.2 determine a graph pair,
with the fat vertices the discs `P̂ ∖ int P` and `Q̂ ∖ int Q`, the edges the arc components of
`P ∩ Q`, the labels the numbers of the boundary components of the other surface in their order
along `T`, and the signs those of the intersection points of `K_α` with `P̂` and of `K_β` with
`Q̂`; the parity rule follows from the orientability of `M`, `P` and `Q`, and (A3) holds exactly
when neither graph has a trivial loop (Gordon, *Combinatorial methods*, §2, pp. 3–5;
Gordon–Luecke, *Knots are determined by their complements*, §2.0, pp. 385–387). When `P` is a
punctured disc whose outer boundary lies on another boundary component of `M`, the same
construction gives a graph in a disc whose boundary edges are the arcs of `P ∩ Q` with an end on
the outer boundary (Culler–Gordon–Luecke–Shalen, pp. 277–278).

Prove the Euler-characteristic bookkeeping that the counts of Layers 3 and 4 use: for a fat-vertex
graph in a closed surface `S` with all faces discs, `V − E + F = χ(S)`, and in general
`V − E + Σ_f χ(f) = χ(S)` summed over the faces.

**Checks.**

- No graph pair has `p = q = 1` and `Δ ≥ 1`: every edge of `G_P` would join two darts with label
  `1` at the single vertex, of equal character, against the parity rule. Topologically, `∂P` and
  `∂Q` would be single curves of slopes `α ≠ β` both bounding in `M`; when `∂M = T` this is
  impossible, the kernel of `H₁(T; ℚ) → H₁(M; ℚ)` having rank one.
- A single vertex with no edges in the sphere has one boundary cycle, by the convention for
  isolated vertices, and one face, and `V − E + F = 1 − 0 + 1 = 2`; without that convention
  `σ ∘ ι` has no orbits and the count would be `1`. Two isolated vertices have `c = 2` and one
  face, the region around both, so `2 − 0 + 1 = 3 = 1 + c`, while the boundary cycles counted per
  component would give `4`. Isolated vertices occur in the subgraphs of §3.4 (all vertices of
  `G_P` with only some of its edges).
- If the vertices of `G_P` all have the same sign and the labels alternate in parity, the parity
  rule forces every edge of `G_P` to join labels of opposite parity; so with `q = 2` and `Δ = 1`
  each edge joins the label `1` at one end to the label `2` at the other.

*Needs:* §§1.1, 1.2; Tau Ceti `TauCeti.BipartiteRibbonGraph`,
`TauCeti.BipartiteRibbonGraph.facePerm`, `TauCeti.BipartiteRibbonGraph.eulerChar`,
`TauCeti.BipartiteRibbonGraph.IsConnected.two_sub_two_mul_genus`; Mathlib `Equiv.Perm`,
`Equiv.Perm.cycleType`, `ZMod`.

### 1.4 Glass's index lemma

Let `Ω` be a directed graph (a combinatorial map as in §1.3 with each edge oriented) in a closed
surface `S`. For a vertex `v`, let `s(v)` be the number of switches around `v`, changes of
orientation between consecutive edges, and for a face `f` let `s(f)` be the number of switches
around `∂f`. Define `I(v) = 1 − s(v)/2` and `I(f) = χ(f) − s(f)/2`. Prove Glass's lemma,
`Σ_v I(v) + Σ_f I(f) = χ(S)` (Glass, *A combinatorial analog of the Poincaré index theorem*;
Gordon, *Combinatorial methods*, Lemma 5.3): every corner contributes exactly one switch to the
sum of the `s(v)` and the `s(f)`, and the number of corners is twice the number of edges. Record
the consequences used: a vertex of positive index is a sink or a source, and a face of positive
index is a disc whose boundary is a directed cycle.

**Checks.**

- A single directed cycle of length `n` in the sphere: each vertex has `s(v) = 2` and index `0`;
  the two faces are discs with `s(f) = 0` and index `1`; the total is `2 = χ(S²)`.
- A single vertex with a loop in the sphere: `s(v) = 2`, index `0`; the two faces have index `1`
  each, total `2`.

*Needs:* §1.3.

## Layer 2: types and the directed graphs that search for them

### 2.1 Types, representation and Parry's theorem

For a positive integer `n`, an `n`-type is a function `τ : Fin n → {±1}`. An integer vector
`a ∈ ℤⁿ` **represents** `τ` if `Σ |aᵢ| ≥ 2` and there is `η = ±1` with `sign aᵢ = η τᵢ` for every
`i` with `aᵢ ≠ 0`. A set `A ⊆ ℤⁿ` **represents all types** if every `n`-type is represented by an
element of `A`. Prove:

- `a` represents `τ` if and only if it represents `−τ`; adding a zero coordinate preserves
  representing all types, so the notion depends only on the coordinates used (Gordon,
  *Combinatorial methods*, §3).
- **Parry's theorem.** If `A ⊆ ℤⁿ` represents all types, there is `A₀ ⊆ A` such that
  `ℤⁿ / ⟨A₀⟩` has a nonzero torsion element (Parry, *All types implies torsion*, Theorem,
  pp. 871–872; Gordon, *Combinatorial methods*, Theorem 3.1). Parry's form discards from `A` the
  vectors with `Σ |aᵢ| ≤ 1` (zero and the `±eᵢ`), replaces what remains, `A'`, by `A' ∪ −A'`, and
  asks that every closed orthant of `ℝⁿ` meet it; prove the equivalence and then his argument:
  assuming every quotient `ℤⁿ / ⟨A₀⟩` torsion-free, a maximal linearly independent subset of `A`
  spans a direct summand, and the orthant condition is contradicted.
- **The basis lemma.** If `A ⊆ ℤⁿ` represents all types, then either `A` contains `n` elements
  linearly independent over `ℝ`, or some `A₁ ⊆ A` represents all types and has a coordinate that
  vanishes on all of `A₁` (Gordon–Luecke, *Reducible manifolds*, Lemma 4.4, p. 397). Hence a
  minimal set of representatives of all types contains a basis of `ℝ^{c(A)}`, `c(A)` the number of
  coordinates used (Gordon, *Combinatorial methods*, Lemma 3.2).

**Checks.**

- `{(k, 0, …, 0)}` with `|k| ≥ 2` represents all types, and `ℤⁿ/⟨(k, 0, …, 0)⟩` has torsion `ℤ/k`.
- `{(1, 0, 1), (−1, 1, 0), (1, 1, −1)}` represents all `3`-types (Gordon's example): the types up
  to sign are `+++`, `−++`, `+−+`, `++−`, represented by `(1, 0, 1)`, `(−1, 1, 0)`, `(1, 0, 1)` and
  `(1, 1, −1)`; the determinant of the three vectors is `−3`, so the quotient is `ℤ/3`.
- `A = {(1, 2, 1), (−1, 1, 1), (1, −1, 2), (1, 1, −1)}` is a minimal set of representatives of all
  types with `ℤ³/⟨A⟩ = 0` (Gordon, *Combinatorial methods*, §3): `A₀` in Parry's theorem cannot in
  general be chosen to represent all types.
- `(1, 0, 0)` represents no type, since `Σ|aᵢ| = 1`: without the condition `Σ|aᵢ| ≥ 2`,
  `{(1, 0, 0)}` would represent all `3`-types while `ℤ³/⟨(1, 0, 0)⟩ ≅ ℤ²` is torsion-free.

*Needs:* Mathlib `Submodule.span`, `Module.IsTorsionFree`, `LinearIndependent`, `Matrix.det`,
`Int.sign`.

### 2.2 Faces representing types

Let `(G_P, G_Q)` be a graph pair (§1.3) and `L` a nonempty set of labels of `G_P`. The `L`-intervals
are the arcs between consecutive elements of `L` around a fat vertex; `G(L)` is the subgraph of
`G_P` of edges with at least one endpoint label in `L`, and a label not in `L` at an end of an edge
of `G(L)` is an **exceptional** label. Each corner of a disc face `D` of `G(L)` lies in a unique
`L`-interval, and summing these intervals with the signs of their vertices gives `[D] ∈ ℤ^L`.
Define: `D` **represents** the `L`-type `τ` if `[D]` represents `τ` (§2.1) and no `L`-interval is a
corner of `D` at two vertices of opposite sign (the coherence condition); `G(L)` represents `τ` if
some disc face does (Gordon, *Combinatorial methods*, §4 and §5; Gordon–Luecke, *Knots are
determined by their complements*, §2.0, p. 387, whose definition is the same).

Define the directed graph `Γ(τ)`: its vertices are the fat vertices of `G(L)` and one dual vertex
in each face, its edges join each dual vertex to the fat vertices on the boundary of the face, and
the edge at the fat vertex `v` in the `L`-interval `λ` points into `v` if `τ(λ) · ε(v) = +1` and out
of `v` otherwise. Define the clockwise and anticlockwise **switch labels** `C(τ)` and `A(τ)`, the
labels between oppositely oriented edges, and the **derivative** of a nontrivial type, the
`C(τ)`-type `dτ` whose value on a `C(τ)`-interval is the sign of the unique element of `A(τ)` it
contains. Prove (Gordon, *Combinatorial methods*, §5; Gordon–Luecke, *Knots are determined by
their complements*, §§2.1–2.4):

- A disc face `D` of `G(L)` represents `τ` if and only if its dual vertex is a sink or a source of
  `Γ(τ)` (Gordon, Proposition 5.2).
- For a nontrivial `τ`, `|C(τ)| = |A(τ)| ≥ 1`, each fat vertex of `Γ(τ)` has `2Δ|C(τ)|` switches,
  the faces of `Γ(τ)` correspond to the edges of `G(L)`, and those of index `1` to the switch
  edges, the edges both of whose labels lie in `C(τ)` or both in `A(τ)`.
- Any disc face of `G(C(τ))` representing `dτ` contains a disc face of `G(L)` representing `τ`
  (Gordon, Proposition 5.5): apply §1.4 to the double of the face along its boundary, and exclude
  anticlockwise switch edges inside by the parity rule and the definition of `dτ`.
- The relative derivative and the stars of Gordon–Luecke (§§2.1–2.4: stars, graphs with dual
  orientation, the index count of their Lemma 2.3.2, pushing back sinks and sources, their Lemma
  2.4.1 and Corollary 2.4.2) in the generality of sets of labels `L(v)` varying with the vertex,
  which the induction of §3.3 needs.

**Checks.**

- For `q = 6` and `τ = (+, −, +, −, −, −)` on the intervals `(1,2), …, (6,1)`, `C(τ) = {2, 4}` and
  `A(τ) = {1, 3}` (Gordon, Figure 9).
- For `q = 16` and Gordon's type `τ = + − + + − + − − + − + + + − − +`,
  `C(τ) = {2, 5, 7, 10, 14}` and `A(τ) = {3, 6, 9, 11, 16}`. The derivatives depend on the
  parities of the labels: with the labels `2, 3, 9, 11` of parity `+` and `6, 7, 16` of parity `−`
  (the orientations drawn in Gordon's Figure 12), `dτ = (+, −, +, +, −)` on the intervals
  `(2, 5), (5, 7), (7, 10), (10, 14), (14, 2)`, so `C(dτ) = {5, 14}` and `A(dτ) = {2, 7}`, and
  `d²τ` is the `{5, 14}`-type `(−, +)` on `(5, 14), (14, 5)`, with `C = {5}`, `A = {14}`. With
  alternating parities (odd labels `+`) the first derivative is the same but `d²τ = (+, −)`, with
  `C = {14}`, `A = {5}` (by evaluation).
- The trivial type has no switch labels; a disc face represents it exactly when all its vertices
  are parallel.

*Needs:* §§1.3, 1.4, 2.1.

## Layer 3: cycles, webs and the combinatorial dichotomies

### 3.1 Scharlemann cycles and great cycles

Let `G` be one graph of a graph pair, in a sphere or a disc. An **`x`-cycle** is a cycle of edges
through parallel vertices that can be oriented so that each edge has label `x` at its tail; a
**great `x`-cycle** is one such that all vertices of `G` in one of the discs it bounds are parallel
to it; a **Scharlemann cycle** is an `x`-cycle bounding a disc whose interior meets no edge, that
is, a disc face. Its edges all have the same two labels `x, x + 1` at their ends (or `x, x − 1`),
the **label pair**, and its **order** is its number of edges. Prove (Culler–Gordon–Luecke–Shalen,
§2.6, pp. 287–293):

- A subgraph in which every vertex has an edge with label `x` to a parallel vertex contains an
  `x`-cycle in each component (Lemma 2.6.1).
- A graph with a great cycle has a Scharlemann cycle (Lemma 2.6.2), by induction on the number of
  edges inside the cycle.
- If some vertex `x` of the other graph is joined, for each vertex `y` of this graph, by an edge
  with label `y` at `x` to an antiparallel vertex, this graph has a great `x`-cycle (Lemma 2.6.3).
- A parallel family of more than `n/2` edges joining parallel vertices, `n` the number of vertices
  of the other graph, contains a Scharlemann cycle (Corollary 2.6.7).
- In a graph without trivial loops, a Scharlemann cycle has order at least two, and the two labels
  of its label pair are antiparallel vertices of the other graph, adjacent along `T`.
- If the vertices of the other graph alternate in sign along `T` (the separating case of §1.2), an
  `x`-face, a disc face of the subgraph of edges with an end labelled `x` all of whose vertices are
  parallel, contains a Scharlemann cycle (Gordon–Luecke, *Reducible manifolds*, Lemma 2.2, p. 388).

**Checks.**

- A cycle of two parallel vertices joined by two edges with labels `x` at the tails and `x + 1` at
  the heads, bounding an empty disc, is a Scharlemann cycle of order two.
- A loop would be a Scharlemann cycle of order one; the absence of trivial loops is what forces
  order at least two, which is what makes the lens spaces of §4.1 nontrivial.
- With `p = q = 2` and `Δ = 1`, the graph pair in which `G_P` is two antiparallel vertices joined
  by a bigon and `G_Q` two positive vertices joined by a bigon satisfies the parity rule. The bigon
  of `G_P` is a parallel family of `2 > q/2` edges, but a cycle through antiparallel vertices is no
  `x`-cycle, so `G_P` has no Scharlemann cycle: the family must join parallel vertices. The bigon
  of `G_Q`, joining parallel vertices, is a Scharlemann cycle.

*Needs:* §1.3.

### 3.2 The dichotomy for distance at least two

Let `(G_P, G_Q)` be graphs in discs or spheres arising as in §1.3 (Culler–Gordon–Luecke–Shalen §2.5:
`P_α` a punctured compressing disc or a punctured sphere), without trivial loops. Prove
(Culler–Gordon–Luecke–Shalen, §§2.5–2.6):

- Proposition 2.5.6. If `Δ ≥ 2`, then either `G_P` or `G_Q` contains a Scharlemann cycle, or
  every vertex of one of them is the end of a boundary edge (p. 283); with Addendum 2.5.7, the
  boundary edges can be chosen so that their labels are parallel vertices.
- Proposition 2.5.8. If `Δ ≥ 3`, then either one graph contains a Scharlemann cycle or there
  are boundary edges parallel in both graphs (p. 283).
- The supporting lemmas of §2.6: condition `(*)` and Lemma 2.6.3 above, the index count on
  extremal components, and Lemmas 2.6.4–2.6.6 with Corollary 2.6.7.

For graphs in spheres there are no boundary edges, so `Δ ≥ 2` gives a Scharlemann cycle in `G_P`
or in `G_Q`. The proof uses only the graph pair and the absence of trivial loops, not the
incompressibility of the surfaces (Gordon–Luecke, *Only integral Dehn surgeries*, proof of Lemma
2.2, p. 98; Gordon, *Combinatorial methods*, Theorem 6.4).

**Checks.**

- The hypothesis `Δ ≥ 2` is needed: Gordon notes graph pairs of spheres with `Δ = 1` in which
  neither graph has a Scharlemann cycle (*Combinatorial methods*, remark after Theorem 6.4), which
  is why §3.3 is needed.

*Needs:* §§1.3, 1.4, 3.1.

### 3.3 The dichotomy for distance one

Let `(G_P, G_Q)` be a graph pair of planar surfaces in spheres with `Δ = 1` and no trivial loops.
Prove Gordon–Luecke's Proposition 2.0.1: either `G_Q` contains a Scharlemann cycle or `G_P`
represents all `{1, …, q}`-types (*Knots are determined by their complements*, §2, pp. 385–407).
Follow their route:

- **x-cycle existence** (Lemma 2.5.1): for a nontrivial `L`-type `τ` and a star `T` with
  `L(T) = L`, `[T] = τ`, if `C(T)` and `A(T)` each consist of labels of one parity and `G(L)` does
  not represent `τ`, then `G_Q` contains an `x`-cycle with vertices in `C(T)` or in `A(T)`; the
  proof is the index count of §1.4.
- Good corners and good cycles (§§2.6–2.7).
- **The main induction** (Proposition 2.8.1): for a disc `D` in `Q̂` that is the complement of a
  small disc missing `G_Q` or the disc bounded by an `x`-cycle of `G_Q`, with `L` the set of
  vertices of `G_Q` in `int D` and `|L| ≥ 2`, if `G_Q` has no Scharlemann cycle then `G(L)`
  represents all `L`-types or `G_P` contains a Scharlemann cycle, by induction on the number of
  `x`-cycles in `int D`, with the trivial and nontrivial types treated separately and Lemma 2.8.2
  for the degenerate cases. A Scharlemann cycle of `G_P` represents all types, so the first case of
  Proposition 2.8.1 is Proposition 2.0.1.

The great `x`-cycles that the induction produces are converted into Scharlemann cycles by §3.1
(their Lemma 2.0.2 is Culler–Gordon–Luecke–Shalen's Lemma 2.6.2).

**Checks.**

- A Scharlemann cycle of `G_P` with label pair `{i, i + 1}` has all its corners equal to the
  interval `(i, i + 1)` at parallel vertices, so `[D] = ±k e_{(i,i+1)}` with `k ≥ 2`, which
  represents every type (§2.1, first check).
- The statement is asymmetric: it places the Scharlemann cycle in `G_Q` and the representatives
  in `G_P`, and §6.2 uses it with `G_P` the graph whose faces lie in `S³`.

*Needs:* §§1.3, 1.4, 2.2, 3.1.

### 3.4 Webs and great webs

Let `(G_P, G_Q)` be a graph pair (§1.3) without trivial loops, `G_P` in the closed surface `P̂` and
`G_Q` in `Q̂`. A **`k`-web** in `G_Q` is a subgraph `Λ` with at least one vertex, all of whose
vertices have the same sign, such that at most `k` dart ends of `G_Q` at vertices of `Λ` are not
ends of edges of `Λ`. It is **great** if it lies in the interior of a disc `D_Λ ⊂ Q̂` every vertex
of `G_Q` in which is a vertex of `Λ`. Prove (Gordon, *Combinatorial methods*, §§5–6):

- Theorem 5.1. If `Δ > 1 − χ(P̂)/p`, then either `G_P` represents all types or `G_Q` contains a
  `(p − χ(P̂))`-web. Route: the trivial type by an Euler count on the subgraph of `G_P` of edges
  joining parallel vertices; a nontrivial type `τ` with `C(τ)` and `A(τ)` each of one sign by
  Glass's lemma applied to `Γ(τ)` (Lemma 5.4); a general nontrivial type by passing to derivatives
  `τ₀ = ±τ, τ₁ = ±dτ₀, …` until both sign conditions hold, then pulling representatives back by
  §2.2's Proposition 5.5.
- Theorem 5.6. If moreover `Q̂` is a sphere, then either `G_P` represents all types or `G_Q`
  contains a great `(p − χ(P̂))`-web, by induction on the number of vertices of `G_Q` in the disc
  bounded by a web that are not vertices of it, with the derivative relativised to the labels in
  that disc (Gordon refers to Gordon–Luecke, *Dehn surgeries on knots creating essential tori I*,
  proof of Theorem 2.5, and to Gordon–Luecke, *Knots are determined by their complements*, §2).
- A great `(p − 2)`-web in `G_Q` contains a Scharlemann cycle when `P̂` is a sphere: at least two
  labels `i` have every occurrence at every vertex of `Λ` at an end of an edge of `Λ`; leaving each
  vertex by such an edge gives an `i`-cycle, and an innermost one in `D_Λ` is a Scharlemann cycle
  (Gordon, proof of Theorem 6.2). Hence, for spheres `P̂`, `Q̂` and `Δ ≥ 1`, either `G_P`
  represents all types or `G_Q` contains a Scharlemann cycle (Gordon, Theorem 6.3).

**Checks.**

- If all points of `Q̂ ∩ K_β` have the same sign, which is possible only for a non-separating
  `Q̂`, then `G_Q` itself is a `0`-web: every dart end lies on an edge of `G_Q`.
- For a sphere `P̂`, `1 − χ(P̂)/p = 1 − 2/p < 1`, so Theorem 5.1 applies for every `Δ ≥ 1`; for a
  torus `P̂` it needs `Δ > 1`.
- Both hypotheses on the graphs are needed. Take `p = q = 2`, `Δ = 1`, both surfaces spheres, `G_P`
  two vertices of one sign, each with a loop joining its labels `1` and `2`, neither loop inside
  the other, and `G_Q` two vertices of opposite signs joined by an edge labelled `1` at both ends
  and one labelled `2` at both ends; every edge joins darts of opposite character, so this is a
  graph pair. The disc faces of `G_P` are its two trivial loops, with `[D] = ±e_λ` and
  `Σ|aᵢ| = 1`, so `G_P` represents no type; `G_Q` has no `x`-cycle, hence no Scharlemann cycle, and
  a web of one vertex leaves `2 > p − χ(P̂) = 0` dart ends unused. So the three statements above
  fail for this pair. If the empty subgraph were a web, it would be a great `0`-web, in a disc
  missing `G_Q`: Theorems 5.1 and 5.6 would hold for every graph pair, and this great
  `(p − 2)`-web would contain no Scharlemann cycle.

*Needs:* §§1.3, 1.4, 2.2, 3.1, 3.3.

### 3.5 Webs at distance at least two

Let `G` be one graph of a graph pair of spheres with `Δ ≥ 2`. An **`x`-web** in `G` is a connected
subgraph `Σ` with all vertices parallel and a vertex `y₀` such that every occurrence of the label
`x` at every other vertex of `Σ`, and at least one at `y₀`, is an end of an edge of `Σ`; it is
**great** if a disc bounded by it contains only vertices of the sign of `Σ` (Gordon–Luecke,
*Reducible manifolds*, §2, p. 390). If a great `k`-web of §3.4 has a label `x` all of whose
occurrences at all its vertices are on edges of the web, each component of the web is a great
`x`-web. Prove, assuming that the other graph has at least four vertices and that they alternate
in sign along `T` (the separating case of §1.2):

- Theorem 2.3. A great `x`-web in `G` gives two Scharlemann cycles on distinct label pairs
  (pp. 390–391): every face of the web inside its disc is an `x`-face and contains a Scharlemann
  cycle by §3.1; if all of them had the same label pair, an Euler count in the disc, using that the
  number of edges of the web is at least `2V − 1` because each vertex carries the label `x` at
  least `Δ ≥ 2` times and, by the parity rule, no edge between parallel vertices has the label `x`
  at both ends, produces an `x`-face with no Scharlemann cycle. Gordon (*Combinatorial methods*,
  sketch of proof of Theorem 6.5) applies the theorem when the other graph has `p ≥ 4` vertices,
  using of the distance only `Δ ≥ 2`; the count uses `Δ` only through the bound
  `E ≥ (V − 1)Δ + 1 ≥ 2V − 1`.

**Checks.**

- Four labels are needed. Let `G` be two positive vertices joined by four edges, each labelled `1`
  at one end and `2` at the other, the labels alternating around each vertex, and the other graph
  two vertices of opposite signs joined by the four corresponding edges, with `Δ = 2`: a graph pair
  without trivial loops. `G` itself is a great `1`-web, and its four bigons are Scharlemann cycles,
  all on the one label pair `{1, 2}`. In §6.4 the case `p = 2` is treated separately.
- With `Δ = 1` a vertex carries the label `x` once, the count gives only `E ≥ V`, and the theorem is
  not claimed.

*Needs:* §§1.3, 3.1, 3.4.

## Layer 4: the topology of faces

### 4.1 Scharlemann cycles and lens space summands

Let `D` be a Scharlemann cycle of order `k ≥ 2` in `G_P` with label pair `{i, i + 1}`, whose edges
lie in a disc `E ⊂ Q̂` (automatic when `Q̂` is a sphere), with `int D ∩ E = ∅`. Let `H_{(i,i+1)}`
be the part of `V_β` between the meridian discs bounded by the components `i` and `i + 1` of `∂Q`.
Prove that a regular neighbourhood `N(E, D)` of `E ∪ H_{(i,i+1)} ∪ D` is a punctured lens space with
fundamental group `ℤ/k` (Gordon, *Combinatorial methods*, Theorem 4.1; Culler–Gordon–Luecke–Shalen,
Lemma 2.5.2(b), pp. 280–281: a `0`-handle, a `1`-handle and a `2`-handle running `k` times over it).
Prove the consequences (Gordon, §4, (Sa)–(Sd); Culler–Gordon–Luecke–Shalen, Lemma 2.5.2(a)):

- **(Sa)** If `Q̂` is a Heegaard sphere of `M(β)`, in particular a level sphere of `S³`, then
  `M(β)` has a lens space summand. The hypothesis `int D ∩ E = ∅` is reached by disc exchanges:
  each circle of `int D ∩ Q̂` bounds a disc in `Q̂ ∖ (vertices i, i + 1)`, and an innermost-disc
  argument replaces `D` by a disc with the same boundary and interior disjoint from
  `E ∪ H_{(i,i+1)}` (Gordon–Luecke, *Only integral Dehn surgeries*, proof of Lemma 2.2, p. 99).
- **(Sc)** If `Q̂` is an essential sphere with `q` minimal, `Q̂` decomposes `M(β)` as `M' # L` with
  `L` a lens space.
- Surgering `Q̂ ∪ A`, `A` the annulus of `T` between the components `i, i + 1` of `∂Q`, along `D`
  gives a surface `Q̂'` homeomorphic to `Q̂` meeting `K_β` in `q − 2` points; so **(Sb)**, **(Sd)**: a
  Scharlemann cycle contradicts minimality of `q` among incompressible surfaces of positive genus,
  or among `ℚ`-essential spheres (spheres bounding no rational homology ball).
- If `Q̂` is non-separating and `q` minimal among non-separating spheres, `G_P` has no Scharlemann
  cycle (Gordon–Luecke, *Reducible manifolds*, Lemma 2.1, p. 388).
- **Two Scharlemann cycles.** If `P̂` is an essential sphere in `M(α)` with `p ≥ 3` minimal and
  separating, `G_Q` cannot contain Scharlemann cycles on distinct label pairs: the two punctured
  lens spaces they give are disjoint, and the boundary of one is an essential sphere meeting `K_α`
  in at most `p − 2` points (Gordon–Luecke, *Reducible manifolds*, Theorem 2.4, p. 391).

**Checks.**

- A Scharlemann cycle of order `2` gives a punctured `ℝP³ = L(2, 1)`, which cannot embed in `S³`
  since `S³` has no lens space summand by Alexander's theorem.
- Lens space summands do occur in fillings: `S³_6(T(2, 3)) ≅ L(2, 1) # L(3, 1)`
  (GeometricTopology §5.4's check).

*Needs:* §§1.2, 1.3, 3.1; GeometricTopology §8.1 (Alexander's theorem, innermost-disc arguments),
GeometricTopology §8.2 (connected sums and prime decomposition); Tau Ceti `TauCeti.LensSpace`,
`TauCeti.IsConnectedSumOf`.

### 4.2 Faces representing all types

Let `𝒟` be a set of disc faces of `G_P` representing all types, whose edges lie in a disc
`E ⊂ Q̂`. Let `c(𝒟)` be the set of `q`-intervals occurring as corners of faces of `𝒟`, and
`N(E, 𝒟)` a regular neighbourhood of `E ∪ ⋃_{λ ∈ c(𝒟)} H_λ ∪ ⋃ 𝒟`, with a handle decomposition with
one `0`-handle, the `1`-handles `H_λ` and `2`-handles `𝒟`, whose attaching words are read off the
corners with the signs of the vertices. Prove (Gordon, *Combinatorial methods*, §4):

- Lemma 4.2. Some `𝒟' ⊆ 𝒟` represents all types and all its faces lie locally on one side of
  `Q̂`, by partitioning the intervals according to the sides of `Q̂` at the two ends of `H_λ`.
- Theorem 4.3. Some `𝒟' ⊆ 𝒟` has its faces on one side of `Q̂`, `H₁(N(E, 𝒟'))` finite and
  nonzero, and `∂N(E, 𝒟') ≅ S²`. Route: take `𝒟` minimal; by §2.1's basis lemma some `𝒟'` has
  `{[D] : D ∈ 𝒟'}` a basis of `ℝ^{c(𝒟)}`, so `H₁(N')` is finite and `∂N'` a sphere; by Parry's
  theorem some `𝒟₀ ⊆ 𝒟` has `H₁(N(E, 𝒟₀))` with torsion; if `H₁(N') = 0`, Mayer–Vietoris for the
  homology ball `N'` containing `N₀` contradicts this torsion.
- **(Ta)** If `Q̂` is a Heegaard sphere of `M(β)`, then `M(β)` has a connected summand with finite
  nonzero first homology; **(Tc)** if `Q̂` is an essential sphere, it decomposes `M(β)` as `M' # N`
  with `H₁(N)` finite and nonzero; **(Tb)**, **(Td)** as (Sb), (Sd).
- **Disc exchange.** When `Q̂` is a Heegaard sphere, `int 𝒟 ∩ E = ∅` is reached as in §4.1: for each
  arc or circle of `int 𝒟 ∩ E`, the partition argument of Lemma 4.2 keeps a subset representing all
  types with corners on one side, and innermost-disc surgery removes the circles (Gordon, end of §4).

**Checks.**

- The minimal set `A` of §2.1's third check has `ℤ³/⟨A⟩ = 0`, so the conclusion `H₁ ≠ 0` of
  Theorem 4.3 is not a consequence of the algebra of the boundary words alone; Gordon's remark after
  Theorem 4.3 makes this point, and the topology (the spheres `∂N`) is what supplies it.
- `S³` has no summand with finite nonzero first homology, by Alexander's theorem: so (Ta) excludes
  sets of faces of `G_P` representing all types when `Q̂` is a level sphere of `S³`.

The first homology of a handlebody with one `0`-handle and `1`-handles `H_λ`, with `2`-handles
attached along words in the `H_λ`, is the cokernel of the matrix of exponent sums of the words;
prove this here, by van Kampen and abelianisation.

*Needs:* §§2.1, 2.2, 4.1; GeometricTopology §8.1, GeometricTopology §8.2; Mathlib `AddCommGroup`,
`Module.Finite`, `FundamentalGroup`.

### 4.3 Compressing surfaces under Dehn filling

Let `M` be compact, connected, orientable and irreducible, with `∂M ⊇ T ∪ S`, `S` incompressible in
`M` (Culler–Gordon–Luecke–Shalen, §2.4). If `S` compresses in `M(r₁)` and `M(r₂)`, choose
compressing discs meeting the filling solid tori in meridian discs with the fewest punctures; the
punctured discs `P₁`, `P₂` are incompressible and give graphs in discs as in §1.3. Prove
(Culler–Gordon–Luecke–Shalen, pp. 275–286):

- Lemmas 2.5.1–2.5.5: no trivial loops; a Scharlemann cycle gives a compressing disc with two fewer
  punctures (2.5.2(a)) and a lens space summand (2.5.2(b)); if `P_α` is an annulus then `Δ ≤ 1` or
  `M ≅ T × I` (2.5.3); boundary edges parallel in both graphs give an annulus from `S` to a slope at
  distance one from both, or `M ≅ T × I` (2.5.4); `2n_β` parallel boundary edges give two parallel
  in both graphs (2.5.5).
- Theorem 2.4.2. If `S` compresses in `M(r₁)` and `M(r₂)`, then `Δ ≤ 2`, or `M` contains an
  annulus from `S` to a slope at distance one from both, or `M ≅ T × I`.
- Theorem 2.4.3. An annulus from `S` to a slope `r₀` of `T` makes `S` compress in `M(r₀)`, keeps
  it incompressible in `M(r)` for `Δ(r, r₀) > 1` unless `M ≅ T × I`, and makes `M(r₁) ≅ M(r₂)`
  whenever `Δ(rᵢ, r₀) = 1` (Dehn twist along the annulus).
- Theorem 2.4.4. If `S` is a torus compressing in `M(r₁)` and `M(r₂)`, then `Δ ≤ 1`, or `M` is a
  cable space, or `M ≅ T × I`. Theorem 2.4.5. Disjoint `S₁`, `S₂` compressing in `M(r₁)`,
  `M(r₂)` respectively force `Δ ≤ 1`.
- Theorem 2.4.6 and Corollary 2.4.7. If `P₁`, `P₂` are essential planar surfaces with
  boundary slopes `r₁`, `r₂` (for instance if `M(r₁)` and `M(r₂)` are reducible), then `Δ ≤ 1` or
  `M(r₁)` or `M(r₂)` has a lens space summand.
- Theorem 2.0.1. If an essential torus `S` in `int M` compresses in `M(r)` and `M(s)`, then
  `Δ(r, s) ≤ 1` or `S` and `∂M` cobound a cable space; Theorem 2.0.2. If `dim H₁(M; ℚ) > 1` and
  `M(r)`, `M(s)` have cyclic first homology and are not Haken, then `Δ(r, s) ≤ 1`.

**Cable spaces** are GraphManifolds §3.2's `C(p, q)`, `q ≥ 2`; a
closed `3`-manifold is **Haken** if it is irreducible and contains an incompressible surface
(GeometricTopology §8.3). The incompressibility of a surface in `T² × I` used for Lemma 2.5.3 is
Waldhausen's: a connected incompressible surface in `F × I`, other than a sphere or a disc, disjoint
from `F × {1}` is a boundary-parallel annulus or parallel to `F × {0}` (Waldhausen, *On irreducible
3-manifolds which are sufficiently large*, Proposition 3.1, as cited by Culler–Gordon–Luecke–Shalen,
p. 286). For `F` a torus the closed case is GeometricTopology §8.1's product theorem, that a closed
incompressible torus in the interior of `T² × [0, 1]` cobounds with `T² × {0}` a region homeomorphic
to `T² × [0, 1]`; prove here the case with boundary.

**Checks.**

- In the cable space `C(p, q)` with `q ≥ 2`, the inner torus compresses in infinitely many fillings
  of the outer one (Culler–Gordon–Luecke–Shalen, remark after Theorem 2.4.4), so the cable space
  alternative of Theorem 2.0.1 cannot be dropped.
- For the exterior of the unknot, a solid torus, `dim H₁(M; ℚ) = 1`, so Theorem 2.0.2 does not
  apply, consistent with its infinitely many cyclic fillings `L(p, q)`.

*Needs:* §§1.2, 1.3, 3.1, 3.2, 4.1; GraphManifolds §1.4 (fillings of `M`), GraphManifolds §3.2
(cable spaces); GeometricTopology §8.1, GeometricTopology §8.3 (incompressible surfaces, Haken
manifolds), GeometricTopology §1.7.2 (Dehn twists); Tau Ceti `TauCeti.IsIncompressible`.

## Layer 5: thin position

### 5.1 Morse presentations and thin presentations

Let `K` be a smooth knot in `S³` (`TauCeti.SmoothCircleEmbedding`) missing the poles `±∞`, with
`h|K` a Morse function with distinct critical values: a **Morse presentation**. Every knot is
smoothly isotopic to one: Morse functions on the circle are dense (Tau Ceti's
`ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`), distinct critical values are reached
by the bump perturbations of CerfTheory §1.2, nondegenerate critical points persist under small
perturbations (MorseTheory §1.3), and a perturbation `g` of `h ∘ K` is realised by moving `K`
vertically in `S² × ℝ` by `g − h ∘ K`. Choose level spheres `S₁, …, S_m` one between each pair of consecutive
critical values; the **complexity** is `Σ |Sᵢ ∩ K|`, and a **thin presentation** is a Morse
presentation of minimal complexity in the isotopy class of `K` (Gabai, *Foliations and the topology
of 3-manifolds III*, §4; Gordon–Luecke, *Knots are determined by their complements*, §1, pp. 373–374).
Given a smooth tubular neighbourhood `N(K)` meeting each level sphere `S` near `K` in meridian
discs, the **level surface** of `S` is `S ∖ int N(K) ⊂ M_K`, a planar surface with meridional
boundary. A **middle slab** is a family of level surfaces between adjacent critical values `a < b`
with `a` a local minimum and `b` a local maximum of `h|K` (Gordon–Luecke, *Knots are determined by
their complements*, §1, p. 375). Prove:

- Every Morse presentation has a middle slab: the lowest critical point is a minimum and the highest
  a maximum.
- Each `Sᵢ ∩ K` has an even number of points, and a level sphere separates `M_K`, so the vertices of
  the graph of a level surface alternate in sign (§1.2).
- Every knot has a thin presentation, the complexities being natural numbers.

**Checks.**

- The unknot as a round circle meeting `h` in one maximum and one minimum has complexity `2`, the
  minimum possible for a nonempty knot.
- A presentation of a two-bridge knot with both minima below both maxima has complexity
  `2 + 4 + 2 = 8` (by evaluation).

*Needs:* MorseTheory §1.1, MorseTheory §1.2, MorseTheory §1.3; CerfTheory §1.2;
GeometricTopology §1.5 (tubular neighbourhoods), GeometricTopology §5.1 (exteriors); Tau Ceti
`TauCeti.SmoothCircleEmbedding`, `ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`.

### 5.2 High and low discs

Let `F` be the intersection with `M_K` of a sphere in `S³` meeting `N(K)` in meridian discs, which
separates `M_K` into a part above and a part below, and `F'` a properly embedded surface meeting `F`
transversely, each boundary component of `F` meeting each of `F'` algebraically and geometrically
the same number of times. A disc `Δ ⊂ F'` cobounded by an arc `α ⊂ F ∩ F'` and an arc of `∂F'`,
containing no other arc of `F ∩ F'`, is a **high disc** if it lies above `F` and a **low disc** if
below; `F` is then **low** (respectively **high**) with respect to `F'` (Gordon–Luecke, *Knots are
determined by their complements*, §1, p. 374). Prove Lemma 1.1: a level surface of a thin
presentation of a nontrivial knot is not both high and low with respect to the same surface or to
two disjoint surfaces. Route: extend `F` radially to the level sphere; the arcs of `∂Δ±` on `∂M_K`
become arcs of `K`, which the discs isotope onto arcs in the level sphere; either the two arcs have
the same ends and `K` is the unknot, or a small perturbation lowers the complexity.

**Checks.**

- For the unknot in a presentation with one maximum and one minimum, the level surface is an annulus
  which is both high and low with respect to the punctured spanning disc: the level sphere cuts the
  disc into an upper and a lower half, a high and a low disc. Nontriviality is needed.

*Needs:* §5.1; GeometricTopology §8.1 (a knot bounding a disc is the unknot).

### 5.3 A thin level surface against a given surface

Let `K ⊂ S³` be nontrivial and `P` a planar surface in `M_K` whose boundary curves have a slope
`α ≠ μ_K`, incompressible and boundary-incompressible. Prove: there is a level surface `Q` of a
thin presentation of `K`, in a middle slab, such that `P` and `Q` satisfy (A1)–(A2) of §1.2 and no
arc of `P ∩ Q` is boundary-parallel in `P` or in `Q` (Gabai, *Foliations and the topology of
3-manifolds III*, §4(A), as stated by Gordon–Luecke, *Knots are determined by their complements*,
pp. 373 and 412, and *Only integral Dehn surgeries*, Lemma 2.1, p. 98; Gordon, *Combinatorial
methods*, §2, case (a) against (b), which notes that Gabai's argument is written for `S³` and a
level sphere). Route: sweep the level
surfaces of a middle slab across `P`; at the bottom of the slab the level surface is high with
respect to `P` and at the top low (or the reverse), and the two cannot hold at once by §5.2, so at
some generic level neither does, which is the absence of boundary-parallel arcs in `P`; the
absence in `Q` comes from the boundary-incompressibility of `P`.

**Checks.**

- The hypotheses are met by nontrivial examples: the cabling annulus of a cable knot is an essential
  planar surface of integral, non-meridional slope.
- A level surface in a middle slab of a nontrivial knot has at least four boundary components: if
  it had two, the knot would have one minimum below the slab and, the next critical point being a
  maximum that closes the two strands, one maximum, so it would be the unknot.

*Needs:* §§1.2, 5.1, 5.2.

### 5.4 Cerf families of level surfaces and the planar surfaces of an `S³` filling

A one-parameter family of embedded surfaces `F(λ)`, `λ ∈ [0, 1]`, in `S³ ∖ {±∞}` is **Cerf with
respect to `h`** if it extends to a collar outside and has a collar inside its boundary on which
`h` has no critical points, `h|F(λ)` is Morse for all but finitely many `λ`, at each exceptional
`λ` there is exactly one birth–death point or exactly one pair of critical points at one value, and
the branches of the graphic are never vertical, nor horizontal at a singularity (Gordon–Luecke,
*Knots are determined by their complements*, pp. 374–375). Prove that every smooth family with
collars free of critical points is approximated by a Cerf family: realise a perturbation `g_λ` of
the functions `h|F(λ)` by moving `F(λ)` vertically in `S² × ℝ` by `g_λ`, and choose `g_λ` by the
generic approximation of paths of functions of CerfTheory §2.5 with the collars kept fixed. The
triad hypotheses of CerfTheory (the function constant on the boundary) fail for `h|F(λ)`, so the
argument is run on the surface cut along the collars, with the local models of births, deaths and
crossings from CerfTheory §§2.1–2.4, which are local and do not use the triad boundary. That gives
every condition but the slopes of the graphic. No branch is vertical: the graphic is an immersion
with semicubical cusps (CerfTheory §2.4), and at a cusp of normal form `c(λ) + x³ + σ(λ)x`
(CerfTheory §2.2) its tangent has slope `c′(λ₀)`. The slopes at the finitely many singular points
(the speeds of the two values at a crossing, `c′(λ₀)` at a cusp) are made nonzero by one more
perturbation `a(λ)β`, with `β` equal to `1` near the critical points and `0` on the collars and `a`
small: it adds `a(λ)` to every critical value and `a′(λ)` to every slope, changes neither the
critical points nor the coincidences of values, and `a′` at the singular parameters is chosen to
avoid the finitely many values that make a slope zero.

Prove Gordon–Luecke's Proposition 1: if `K ⊂ S³` is nontrivial and `M_K(n) ≅ S³` for a slope
`n ≠ μ_K` at distance `Δ` from `μ_K`, then there are planar surfaces `P` and `Q` in `M_K` with
`∂P` curves of slope `n` and `∂Q` curves of slope `μ_K`, satisfying (A1)–(A3) of §1.2, where `Q` is
a level surface in a thin presentation of `K` and `P` a level surface in a thin presentation of the
core `K_n` of the filling in the second copy of `S³` (pp. 373–385, Lemmas 1.2–1.11). Route: take
middle slabs `P × I` and `Q × I` (Lemma 1.2), with `P(0)` high and `P(1)` low with respect to some
`Q(μ₀)` and symmetrically, and the family `P(λ)` Cerf; study the square of parameters `(λ, μ)` and
the regions where `P(λ)` is high or low with respect to `Q(μ)` and conversely, and use §5.2 to find
a parameter where no arc is boundary-parallel in either surface (Lemmas 1.3–1.11).

**Checks.**

- The proposition gives `Q` a level surface of a thin presentation of `K`, which is what §6.2 needs
  for (Sa) and (Ta): its capped-off sphere is a Heegaard sphere of `S³`.

*Needs:* §§1.2, 5.1, 5.2, 5.3; CerfTheory §2.1, CerfTheory §2.2, CerfTheory §2.3, CerfTheory §2.4,
CerfTheory §2.5; GeometricTopology §3.3 (isotopy extension).

## Layer 6: knots in the three-sphere

### 6.1 Solid-torus neighbourhoods of smooth knots

Let `K` be a smooth knot in `S³` and `Φ : D² × S¹ → S³` any solid-torus neighbourhood of `K`
(`TauCeti.IsSolidTorusNeighborhood`), whose boundary torus need not be locally flat. Prove: for
every slope `s` of the exterior of `Φ` and every filling `F : TauCeti.DehnFilling h s Y`, there is a
smooth tubular neighbourhood `N` of `K` (GeometricTopology §1.5), a slope `s'` of its exterior with
`s' = μ_N` exactly when `s` is the meridian of `Φ`, and a homeomorphism from `Y` to a filling of
`S³ ∖ int N` along `s'`. Route:

- **Shrinking.** For `0 < r < 1`, `Φ_r(z, w) = Φ(rz, w)` is a solid-torus neighbourhood of `K`
  whose boundary torus lies in the open set `Φ(int D² × S¹)`, on which `Φ` is an open embedding,
  so it is locally flat. The region `Φ({r ≤ |z| ≤ 1} × S¹)` is a product `T² × [r, 1]`, and gluing it
  to the exterior of `Φ` along the boundary torus gives the exterior of `Φ_r`. A filling of the
  exterior of `Φ` is a filling of the exterior of `Φ_r` along the corresponding slope, by absorbing
  a collar of the filling solid torus: both are the exterior with a product `T² × I` glued along
  the boundary torus, and the homeomorphism is the identity on the exterior.
- **Comparison with a smooth tube.** Choose `N` inside the interior of the image of `Φ_r`. The
  region `W` between `∂N` and `∂Φ_r` is a compact `3`-manifold in
  `Φ_r((D² ∖ 0) × S¹) ≅ T² × (0, 1]`; both boundary tori are locally flat and separating, so the
  taming lemma below, applied to their union in the open set `Φ((int D² ∖ 0) × S¹)`, carries them
  onto smooth tori by a homeomorphism, and `∂N` is incompressible in `T² × (0, 1]` since its
  meridian and longitude generate `π₁`. By GeometricTopology §8.1's product theorem, applied in
  `T² × [ε, 1]` for small `ε > 0` with the end `T² × {1}`, `W ≅ T² × [0, 1]`, with the meridian of
  `N` going to the meridian of `Φ_r` (each bounds a disc meeting `K` once).

Prove the **taming lemma** that the comparison uses: if `X` is a smooth `3`-manifold without
boundary and `S ⊂ X` a compact surface, locally flat and two-sided (as is a surface each of whose
components separates `X`, and every sphere), then a homeomorphism of `X` isotopic to the identity
carries `S` onto a smooth surface. Route: `S` is bicollared (Brown's theorem, GeometricTopology
§2.1); a smooth structure on `S` (GeometricTopology §11.2.1) times that of `(−1, 1)` is a smooth
structure on the open bicollar, which extends to a smooth structure `X'` on `X` agreeing with it
near `S` (the relative form of GeometricTopology §11.2); and the identity `X' → X` is isotopic to a
diffeomorphism (GeometricTopology §11.2), which carries `S` onto a smooth surface.

Conclude that every statement about fillings of exteriors of smooth tubular neighbourhoods
transfers to every solid-torus neighbourhood, with the meridian preserved; and that a filling `Y`
with `¬ TauCeti.IsSphereBoundsBall Y`, which contains a locally flat sphere bounding no ball, is
homeomorphic to a filling of the exterior of `N` that contains a smooth sphere bounding no ball and
transverse to the core of the filling solid torus (by the taming lemma, then general position).
This is the essential sphere from which §§6.3 and 6.4 start.

**Checks.**

- GeometricTopology §5.3's wild example, a standard solid torus about the unknot with an Alexander
  horned ball attached along a boundary disc, has fillings equal to those of the unknot, including
  `L(5, 2)` along the non-integral slope `5/2`; it is consistent with this section, which identifies
  them with fillings of a smooth tube. Its exterior is not a manifold, so the identification is of
  fillings, not of exteriors.
- The shrinking `Φ_r` is needed: `Φ` itself may have a wild boundary torus, and then
  `S³ ∖ Φ(int D² × S¹)` is not homeomorphic to the exterior of `N`.

*Needs:* GeometricTopology §8.1 (the product theorem for tori in `T² × [0, 1]`),
GeometricTopology §1.5 (tubular neighbourhoods), GeometricTopology §2.1 (Brown's collaring
theorem), GeometricTopology §5.2 (uniqueness of fillings along a slope), GeometricTopology §11.2
(existence relative to a closed subset and uniqueness of smooth structures on `3`-manifolds),
GeometricTopology §11.2.1 (smooth structures on surfaces);
Tau Ceti `TauCeti.IsSphereBoundsBall`, `TauCeti.IsSolidTorusNeighborhood`, `TauCeti.SolidTorus`,
`TauCeti.SolidTorus.boundaryInclusion`, `TauCeti.knotExterior`, `TauCeti.DehnFilling`,
`TauCeti.IsLocallyFlat`, `TauCeti.IsTubularNeighborhood`.

### 6.2 Nontrivial surgery on a nontrivial knot is not the three-sphere

Prove Gordon–Luecke's Theorem 2 (*Knots are determined by their complements*, p. 371, proved on
p. 373): if `K` is a smooth knot in `S³` not smoothly ambient isotopic to the unknot, then for
every solid-torus neighbourhood `Φ` of `K`, every slope `s` other than the meridian of `Φ` and every filling
`F : TauCeti.DehnFilling h s Y`, `Y` is not homeomorphic to `S³`. Route:

- By §6.1, take `Φ` a smooth tubular neighbourhood; the exterior `M_K` is irreducible (Alexander,
  GeometricTopology §8.1) and its boundary is incompressible since `K` is knotted.
- Suppose `M_K(n) ≅ S³` with `Δ = Δ(n, μ_K) ≥ 1`. §5.4 gives `P` and `Q` with (A1)–(A3), `P̂` a
  level sphere of the second `S³` and `Q̂` a level sphere of the first.
- If `Δ ≥ 2`, §3.2 gives a Scharlemann cycle in `G_P` or in `G_Q`, and (Sa) of §4.1 gives a lens
  space summand of `M_K(μ_K) = S³` or of `M_K(n) = S³`.
- If `Δ = 1`, §3.3 gives a Scharlemann cycle in `G_Q`, hence a lens space summand of `M_K(n)`, or
  `G_P` represents all types, hence by (Ta) of §4.2 a summand of `M_K(μ_K) = S³` with finite nonzero
  first homology.
- Each conclusion contradicts Alexander's theorem: every sphere in `S³` bounds balls on both sides,
  so every summand of `S³` is `S³`.

This route uses neither the cyclic surgery theorem nor the third section of Gordon–Luecke: Parry's
theorem (§2.1) with §4.2 replaces their Proposition 3.2 and the induction on middle slabs, as
their remark on p. 408 records; Gordon's proof of the theorem (*Combinatorial methods*, Theorem
6.2, through great webs) likewise excludes faces representing all types by (Ta), that is, by
Parry's theorem. The complement form, that
knots with homeomorphic exteriors are carried onto each other by a homeomorphism of `S³`, is
GeometricTopology §8.1's deduction from this section.

**Checks.**

- The unknot has `S³` fillings along every slope `1/n` (GeometricTopology §5.3's check):
  nontriviality is needed.
- The `+1` filling of the right-handed trefoil is the Poincaré homology sphere, with `π₁` the binary
  icosahedral group of order `120`: the theorem is not a statement about homology, since every
  filling of slope value `±1` is a homology sphere.

*Needs:* §§1.1, 1.2, 3.2, 3.3, 4.1, 4.2, 5.4, 6.1; GeometricTopology §8.1 (Alexander's theorem,
knots with group `ℤ`), GeometricTopology §5.1 (exteriors); Tau Ceti `TauCeti.DehnFilling`,
`TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.unknot`.

### 6.3 Reducible surgeries have lens space summands

Prove Gordon–Luecke's Theorem 3 and Corollary 3.1 (*Knots are determined by their complements*,
pp. 371–372, proved on p. 373): if a filling `M_K(α)` of a nontrivial knot in `S³` is reducible, it
has a lens space as a connected summand; hence every homology sphere obtained by surgery on a knot
in `S³` is irreducible, and in particular prime. In the generality of §6.2: for every solid-torus
neighbourhood `Φ` of `K` and every filling `Y` of its exterior with
`¬ TauCeti.IsSphereBoundsBall Y`, `Y` carries a smooth structure in which it is a connected sum
(`TauCeti.IsConnectedSumOf`) of a lens space `TauCeti.LensSpace m ℓ`, `m ≥ 2`, and a closed smooth
`3`-manifold. Route: by §6.1 take `Φ` a smooth tubular neighbourhood and an essential sphere `P̂`
in `M_K(α)` with `p` minimal; it gives an essential planar surface `P` of slope `α` (§1.2); §5.3
gives a thin level surface `Q` with (A1)–(A3); for `Δ(α, μ_K) ≥ 2`, §3.2 and (Sa), (Sc) of §4.1
give a lens space summand of `M_K(α)`, a Scharlemann cycle in `G_P` being excluded in `S³`; for
`Δ = 1`, §3.3 and §4.2 do the same, representatives of all types in `G_P` being excluded in `S³`.
A lens space summand has `H₁ = ℤ/k`, `k ≥ 2`, so a homology sphere has none.

**Checks.**

- `S³_6(T(2, 3)) ≅ L(2, 1) # L(3, 1)` is reducible and has lens space summands.
- The unknot's `0`-filling `S¹ × S²` is reducible with no lens space summand: nontriviality is
  needed, `S¹ × S²` not being a lens space in this roadmap's convention.

*Needs:* §§1.2, 3.2, 3.3, 4.1, 4.2, 5.3, 6.1; GeometricTopology §8.2 (prime decomposition), Tau Ceti
`TauCeti.IsSphereBoundsBall`, `TauCeti.IsConnectedSumOf`, `TauCeti.LensSpace`.

### 6.4 Reducible surgeries are integral

Prove Gordon–Luecke's Theorem 1 (*Only integral Dehn surgeries can yield reducible manifolds*,
p. 97): if a filling of the exterior of a nontrivial knot `K ⊂ S³` along `α` is reducible, then
`Δ(α, μ_K) = 1`, that is, the slope is integral. Follow Gordon's route for `p ≥ 4`
(*Combinatorial methods*, sketch of proof of Theorem 6.5(2)); the case `p = 2`, where Gordon
reduces a cable knot to its companion, is excluded here directly by the annulus lemma below.

- Suppose `Δ ≥ 2`. Then `H₁(M_K(α))` is finite (§1.1), so the essential sphere `P̂` of §6.1,
  chosen with `p` minimal, separates and `p` is even (§1.2). Let `Q` be a thin level surface as in
  §5.3.
- **The annulus lemma.** Prove: if `K ⊂ S³` is nontrivial and `A ⊂ M_K` is an essential annulus
  whose boundary slope `γ` is not `μ_K`, then `Δ(γ, μ_K) = 1`. The lemma is proved here, from
  GeometricTopology §§4.11, 5.4, 8.1 and 8.4 (torus knots, Seifert fibred knot exteriors,
  Alexander's theorem and Dehn's lemma, uniqueness of Seifert fibrations). Route: `∂A` cuts
  `∂M_K` into annuli `A₁`, `A₂`, and `A` cuts `M_K` into `X₁`, `X₂` with `∂Xᵢ = A ∪ Aᵢ`; let `V`
  be the filling solid torus, around whose core a curve of slope `γ` winds `Δ = Δ(γ, μ_K)` times. A
  torus in `S³` compresses on one side, since `π₁(T²)` cannot inject into both sides by van
  Kampen, and bounds a solid torus on that side (compress it by Dehn's lemma and apply
  Alexander's theorem, GeometricTopology §8.1). If `Xᵢ` is a solid torus, the core of `A` winds
  `wᵢ ≥ 2` times around it: `wᵢ = 0` compresses `A`, and `wᵢ = 1` makes `A` parallel to `Aᵢ`.
  Apply this to `∂X₁` and `∂X₂`. If both `Xᵢ` are solid tori, `M_K` is Seifert fibred over the
  disc with exceptional fibres of orders `w₁`, `w₂` and regular fibre the core of `A`, so `K` is a
  torus knot `T(m, n)` (GeometricTopology §5.4), its exterior's Seifert fibration is unique
  (GeometricTopology §8.4), and its regular fibre on `∂M_K` has slope `mn`, the linking number of
  `T(m, n)` with a parallel copy on the standard torus: `Δ = 1`. If `X₁` is a solid torus and `X₂`
  is not, the other side `X₁ ∪_{A₁} V` of `∂X₂` is a solid torus, while its fundamental group
  `⟨x, y | x^{w₁} = y^Δ⟩` maps onto the nonabelian `ℤ/w₁ * ℤ/Δ` when `Δ ≥ 2`: so `Δ = 1`. If
  neither is a solid torus, `X₂ ∪_{A₂} V` is a solid torus; its group is the amalgam of `π₁(X₂)`
  and `ℤ` over the core of `A`, which injects into both since `A` is incompressible, and an
  amalgam over a subgroup proper in both factors is nonabelian, so `π₁(X₂) ≅ ℤ` (generated by the
  core when `Δ ≥ 2`, and cyclic and infinite when `Δ = 1`); then `∂X₂` compresses in `X₂` by
  Dehn's lemma,
  and `X₂`, irreducible as a submanifold of `M_K` bounded by a torus, is a solid torus, a
  contradiction.
- **Annuli.** If `p = 2`, `P` is an annulus, incompressible by §1.2, and not boundary-parallel:
  a parallelism to an annulus of `∂M_K`, together with the part of `V_α` between the two meridian
  discs, would be a ball bounded by `P̂`. The annulus lemma gives `Δ = 1`, against `Δ ≥ 2`.
- **`p ≥ 4`.** Neither a Scharlemann cycle nor a set of faces representing all types exists in
  `G_P`, whose faces lie in `S³` (§§4.1, 4.2). By §3.4 (Theorem 5.6, with `P̂` and `Q̂` spheres, and
  (Ta) excluding the first alternative) `G_Q` contains a great `(p − 2)`-web `Λ`; some label has all
  its `Δ` occurrences at every vertex of `Λ` on edges of `Λ`, so §3.5 gives two Scharlemann cycles
  of `G_Q` on distinct label pairs, which §4.1 excludes since `P̂` is a minimal separating essential
  sphere.

**Checks.**

- For the `(2, 3)` torus knot the reducible filling is along the integral slope `6`, at distance
  `1` from the meridian, which is also the slope of its cabling annulus.
- The annulus lemma needs `γ ≠ μ_K`: the decomposing annulus of a connected sum `K₁ # K₂` of
  nontrivial knots is essential with meridional boundary slope, at distance `0` from `μ_K`.
- The unknot's `0`-filling `S¹ × S²` is reducible along an integral slope, and its fillings along
  slopes at distance `2` from the meridian, such as `L(5, 2)` along `5/2`, are irreducible:
  the theorem holds for the unknot too, but the route above uses nontriviality.

*Needs:* §§1.1, 1.2, 3.4, 3.5, 4.1, 4.2, 5.3, 6.1; GeometricTopology §4.11 (torus knots),
GeometricTopology §5.4 (Seifert fibred knot exteriors are torus-knot exteriors),
GeometricTopology §8.1 (Alexander's theorem, Dehn's lemma), GeometricTopology §8.2,
GeometricTopology §8.4 (uniqueness of Seifert fibrations).

### 6.5 Property P

Prove that every smooth knot in `S³` that is not smoothly ambient isotopic to the unknot has
Property P: the pinned proposition `TauCeti.KronheimerMrowkaPropertyPTheorem`. In plain terms: let
`K : S¹ → S³` be a smooth embedding into the unit sphere of `ℝ⁴` that is not smoothly ambient
isotopic to a great circle, let `Φ : D² × S¹ → S³` be an embedding onto a neighbourhood of `K` with
`Φ(0, w) = K(w)` that maps the open solid torus onto an open set, and let `Y` be obtained from
`S³ ∖ Φ(int D² × S¹)` by gluing `D² × S¹` along a homeomorphism of boundary tori that does not carry
`∂D² × {1}` to a curve isotopic, with either orientation, to `Φ(∂D² × {1})`. Then `Y` is not simply
connected.

Route: by §6.1, `Y` is homeomorphic to a filling of the exterior of a smooth tubular neighbourhood
along a non-meridional slope, which is a closed connected smooth `3`-manifold (GeometricTopology
§5.2); if it were simply connected it would be homeomorphic to `S³` by the Poincaré conjecture in
its topological form, Poincare3D §15.1's `nonempty_homeomorph_sphere_three`, contradicting §6.2.
This is the derivation that Kronheimer and Mrowka record (*Witten's conjecture and Property P*,
p. 296); their gauge-theoretic proof is a second route, not used here.

GeometricTopology §5.3's `property_P` and `gordon_luecke_theorem` are the cases of this section and
of §6.2 for neighbourhoods with locally flat boundary torus, with nontriviality stated through the
singleton link; the two nontriviality hypotheses agree by Tau Ceti's
`TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic.singleton_iff`.

**Checks.**

- The unknot does not have Property P (`TauCeti.not_hasPropertyP_unknot`: its `1`-filling is
  `L(1; 1, 1)`, simply connected), so the nontriviality hypothesis is needed.
- The `0`-filling of any knot has `H₁ ≅ ℤ`, so it is not simply connected for elementary reasons;
  the content of Property P is in the slopes `p/q` with `p ≠ 0`, where the filling is a rational
  homology sphere.
- The wild neighbourhood of §6.1's first check is covered: the proposition quantifies over every
  solid-torus neighbourhood, and its fillings are those of a smooth tube.

*Needs:* §§6.1, 6.2; Poincare3D §15.1; GeometricTopology §5.2; Tau Ceti `TauCeti.HasPropertyP`,
`TauCeti.KronheimerMrowkaPropertyPTheorem`, `TauCeti.not_hasPropertyP_unknot`; Mathlib
`SimplyConnectedSpace`.

## Scope and ownership

This roadmap owns:

- the distance of slopes, punctured surfaces in standard position, labelled fat-vertex graphs, graph
  pairs and the parity rule, and Glass's index lemma (Layer 1);
- sign types, Parry's theorem, the basis lemma, faces representing types, the directed graphs
  `Γ(τ)` and derivative types (Layer 2);
- Scharlemann cycles, great cycles, webs and the combinatorial dichotomies of
  Culler–Gordon–Luecke–Shalen (Propositions 2.5.6, 2.5.8), Gordon–Luecke (Proposition 2.0.1, and
  Theorem 2.3 of *Reducible manifolds*) and Gordon (Theorems 5.1, 5.6) (Layer 3);
- the topology of Scharlemann cycles and of faces representing all types, and
  Culler–Gordon–Luecke–Shalen's Theorems 2.0.1, 2.0.2 and 2.4.2–2.4.6 on compressing surfaces under
  filling (Layer 4);
- Morse and thin presentations of knots in `S³`, high and low discs, and the construction of the
  planar surfaces of Gordon–Luecke's Proposition 1 (Layer 5);
- the proof of the Gordon–Luecke filling theorem for every solid-torus neighbourhood, lens space
  summands of reducible surgeries, the integrality of reducible surgeries, and the proof of
  Property P (Layer 6). These are the proofs of record: GeometricTopology §§5.3 and 8.1 cite §6.2
  for the proof of the Gordon–Luecke theorem they state, and §5.3 cites §6.5 for Property P.
- the taming lemma of §6.1, that a locally flat two-sided compact surface in a smooth `3`-manifold
  is carried onto a smooth surface by a homeomorphism isotopic to the identity. Its subject is
  GeometricTopology's Layer 11; it is stated here and derived from GeometricTopology §§2.1, 11.2
  and 11.2.1.

The following belong elsewhere.

- Dehn filling of a general compact `3`-manifold along a slope of a boundary torus, and cable
  spaces, are GraphManifolds' (§§1.4 and 3.2), consumed as stated.
- GeometricTopology §5.3 states `property_P` and `gordon_luecke_theorem` for neighbourhoods with
  locally flat boundary torus, and §8.1 states the filling theorem and deduces from it that knots
  are determined by their complements. Their statements and the deduction of the complement form
  (`gordon_luecke`) stay there; §§6.2 and 6.5 here prove the filling theorem and Property P for
  every solid-torus neighbourhood, which contain those statements, and GeometricTopology consumes
  them as stated, citing these sections for their proofs.
- The cyclic surgery theorem (GeometricTopology §5.4), Culler–Gordon–Luecke–Shalen's Theorem 2.0.3
  with Addendum 2.0.4 and their Proposition 2.5.9, the handle addition lemma of their §2.1, and
  Culler–Shalen theory are not proved here: they concern cyclic fillings and boundary slopes, and
  §6.2 does not use them.
- Gabai's Property R (GeometricTopology §5.3, `property_R`, and the pinned
  `TauCeti.GabaiPropertyRTheorem`) is not a target of this roadmap. §6.3 implies it: a `0`-filling
  has `H₁ ≅ ℤ`, which has no direct summand `ℤ/k` with `k ≥ 2`, so a reducible `0`-filling is
  impossible (Gordon–Luecke, *Knots are determined by their complements*, Corollary 3.2), and
  `S¹ × S²` is reducible.
- The Poincaré conjecture is Poincare3D's (§15.1), consumed as stated.
- Fillings producing essential tori (Gordon–Luecke, *Dehn surgeries on knots creating essential
  tori I*, `Δ ≤ 2` for non-satellite knots), the cabling conjecture, and Gordon–Luecke's theorem
  that two reducible fillings of an irreducible manifold are at distance at most one (*Reducible
  manifolds*, Theorems 1.1, 1.2, whose §§4–5 use Culler–Gordon–Luecke–Shalen's Theorem 2.0.3) are
  not part of this roadmap; §3.5 takes only the webs of that paper's §2.
- The Kronheimer–Mrowka gauge-theoretic proof of Property P (instanton Floer homology, Witten's
  conjecture) is not part of this roadmap.
- Generic one-parameter families of functions are CerfTheory's (§§2.1–2.5); §5.4 adapts them to
  height functions on moving surfaces.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`: `Matrix.det`;
  `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`: `Matrix.GeneralLinearGroup`.
- `Mathlib/LinearAlgebra/Span/Defs.lean`: `Submodule.span`;
  `Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`: `LinearIndependent`;
  `Mathlib/Algebra/Module/Torsion/Free.lean`: `Module.IsTorsionFree`; Lean core: `Int.sign`.
- `Mathlib/GroupTheory/Perm/Cycle/Type.lean`: `Equiv.Perm.cycleType`; `Mathlib/Data/ZMod/Defs.lean`:
  `ZMod`.
- `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean`: `SimplyConnectedSpace`;
  `Mathlib/Topology/Homeomorph/Defs.lean`: `Homeomorph`.
- `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`;
  `Mathlib/Topology/MetricSpace/Pseudo/Defs.lean`: `Metric.sphere`.

### From Tau Ceti

- `TauCeti/LowDimTopology/DehnSurgery/Slope.lean`: `TauCeti.Slope`, `TauCeti.IsPrimitive`,
  `TauCeti.Slope.mk`, `TauCeti.BoundaryTorus`, `TauCeti.FramedBoundaryTorus` with `coord`,
  `meridian`, `longitude`, `slopeEquiv`, `value_meridian`.
- `TauCeti/LowDimTopology/DehnSurgery/Filling.lean`: `TauCeti.DehnFilling`,
  `TauCeti.IsSolidTorusNeighborhood.meridianDehnFilling`, `TauCeti.DehnFilling.transHomeomorph`.
- `TauCeti/LowDimTopology/SeifertFibration.lean`: `TauCeti.SolidTorus`;
  `TauCeti/LowDimTopology/SolidTorusNeighborhood/Basic.lean`:
  `TauCeti.SolidTorus.boundaryInclusion`, `TauCeti.IsSolidTorusNeighborhood`;
  `TauCeti/LowDimTopology/DehnSurgery/Framing.lean`:
  `TauCeti.IsSolidTorusNeighborhood.framedBoundaryTorus`;
  `TauCeti/LowDimTopology/DehnSurgery/SeifertFraming.lean`:
  `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`, the framing whose longitude is
  null-homologous in the knot complement;
  `TauCeti/LowDimTopology/SolidTorusNeighborhood/Exterior.lean`: `TauCeti.knotExterior`.
- `TauCeti/LowDimTopology/DehnSurgery/NontrivialKnot.lean`: `TauCeti.HasPropertyP`,
  `TauCeti.KronheimerMrowkaPropertyPTheorem`, `TauCeti.not_hasPropertyP_unknot`,
  `TauCeti.KronheimerMrowkaPropertyPTheorem.isEmpty_homeomorph_sphere`,
  `TauCeti.GabaiPropertyRTheorem`.
- `TauCeti/KnotTheory/SmoothCircle.lean`: `TauCeti.SmoothCircleEmbedding`, `TauCeti.unknot`;
  `TauCeti/KnotTheory/SmoothLink/AmbientIsotopy.lean`:
  `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic.singleton_iff`;
  `TauCeti/Geometry/Manifold/SmoothEmbedding/SmoothAmbientIsotopy/Basic.lean`:
  `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`.
- `TauCeti/Geometry/Manifold/Irreducible.lean`: `TauCeti.IsSphereBoundsBall`;
  `TauCeti/Geometry/Manifold/LocallyFlat/Basic.lean`: `TauCeti.IsLocallyFlat`;
  `TauCeti/AlgebraicTopology/FundamentalGroup/Incompressible.lean`: `TauCeti.IsIncompressible`;
  `TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`: `TauCeti.IsConnectedSumOf`;
  `TauCeti/Geometry/Manifold/TubularNeighborhood/Basic.lean`: `TauCeti.IsTubularNeighborhood`;
  `TauCeti/AlgebraicTopology/UniversalCover/LensSpace/Basic.lean`: `TauCeti.LensSpace`;
  `TauCeti/Geometry/Manifold/Instances/LensSpace.lean`: its smooth structure,
  `TauCeti.LensSpace.instChartedSpace` and `TauCeti.LensSpace.instIsManifold`.
- `TauCeti/Geometry/Manifold/Morse/Generic/Relative.lean`:
  `ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`.
- `TauCeti/Combinatorics/RibbonGraph/Basic.lean`: `TauCeti.BipartiteRibbonGraph` with `facePerm`,
  `eulerChar` and `IsConnected`; `TauCeti/Combinatorics/RibbonGraph/Genus.lean`:
  `TauCeti.BipartiteRibbonGraph.genus`,
  `TauCeti.BipartiteRibbonGraph.IsConnected.two_sub_two_mul_genus`. A connected fat-vertex graph of
  §1.3 above with at least one edge is such a graph, its edges being white vertices of degree two;
  isolated vertices, placements of components in faces, labels, signs and the edge correspondence
  of graph pairs are §1.3's.

### From TauCetiRoadmap.GeometricTopology

- §1.5: smooth tubular neighbourhoods of knots, with locally flat boundary torus.
- §1.7.2: simple closed curves and Dehn twists on the torus.
- §2.1: Brown's collaring theorem, a two-sided locally flat closed hypersurface is bicollared.
- §3.3: isotopy extension.
- §4.11: torus knots `T(m, n)`.
- §5.1: the exterior of a knot. §5.2: Dehn filling along a slope, its uniqueness up to
  homeomorphism for every gluing, its smooth structure, `H₁(S³_{p/q}(K)) ≅ ℤ/p`, and the fillings
  of the unknot.
- §8.1: Alexander's theorem, Dehn's lemma, the loop theorem, the knot-group theorem, and the
  product theorem: a closed incompressible torus in the interior of `T² × [0, 1]` cobounds with
  `T² × {0}` a region homeomorphic to `T² × [0, 1]`. §8.2: prime
  decomposition. §8.3: incompressible surfaces and Haken manifolds. §8.4: Seifert fibred spaces,
  uniqueness of Seifert fibrations.
- §11.2: a topological `3`-manifold has a smooth structure, which may be prescribed near a closed
  subset, unique up to diffeomorphism, and a homeomorphism between smooth `3`-manifolds is
  isotopic to a diffeomorphism. §11.2.1: every surface has a smooth structure.

### From TauCetiRoadmap.GraphManifolds

- §1.4: Dehn filling `M(s)` of a compact `3`-manifold along a slope of a boundary torus, well
  defined up to homeomorphism and agreeing with `TauCeti.DehnFilling` for knot exteriors.
- §3.2: the cable spaces `C(p, q)`, `q ≥ 2`.

### From TauCetiRoadmap.Poincare3D

- §15.1: `nonempty_homeomorph_sphere_three`, a compact Hausdorff simply connected topological
  `3`-manifold is homeomorphic to `S³`.

### From TauCetiRoadmap.CerfTheory

- §1.2: bump perturbations separating critical values.
- §§2.1–2.4: the local models of birth–death points, of paths through them and of crossings, and
  the graphic of a generic path of functions. §2.5: generic approximation of paths of functions,
  by jet transversality and separation of critical values.

### From TauCetiRoadmap.MorseTheory

- §§1.1–1.3: model transport, critical points and Morse indices, and persistence of nondegenerate
  critical points under small perturbations.

## References

- M. Culler, C. McA. Gordon, J. Luecke and P. B. Shalen, *Dehn surgery on knots*, Ann. of Math.
  125 (1987), 237–300: Chapter 2, §2.0 (Theorems 2.0.1, 2.0.2, pp. 264–265), §2.4 (Theorems
  2.4.2–2.4.6, Corollary 2.4.7, pp. 275–277), §2.5 (Lemmas 2.5.1–2.5.5, Proposition 2.5.6,
  Addendum 2.5.7, Proposition 2.5.8, pp. 277–286), §2.6 (Lemmas 2.6.1–2.6.6, Corollary 2.6.7,
  pp. 287–297).
- L. Glass, *A combinatorial analog of the Poincaré index theorem*, J. Combin. Theory Ser. B 15
  (1973), 264–268.
- D. Gabai, *Foliations and the topology of 3-manifolds III*, J. Differential Geom. 26 (1987),
  479–536: §4(A).
- C. McA. Gordon, *Combinatorial methods in Dehn surgery*, in *Lectures at KNOTS '96*, Series on
  Knots and Everything 15, World Scientific (1997), [arXiv:math/9704223](https://arxiv.org/abs/math/9704223):
  §2, §3 (Theorem 3.1, Lemma 3.2), §4 (Theorem 4.1, Lemma 4.2, Theorem 4.3), §5 (Theorem 5.1,
  Proposition 5.2, Lemma 5.3, Lemma 5.4, Proposition 5.5, Theorem 5.6), §6 (Theorems 6.1–6.5).
- C. McA. Gordon and J. Luecke, *Only integral Dehn surgeries can yield reducible manifolds*, Math.
  Proc. Cambridge Philos. Soc. 102 (1987), 97–101: Theorem 1, Lemmas 2.1, 2.2, §3.
- C. McA. Gordon and J. Luecke, *Knots are determined by their complements*, J. Amer. Math. Soc. 2
  (1989), 371–415, [doi:10.1090/S0894-0347-1989-0965210-7](https://doi.org/10.1090/S0894-0347-1989-0965210-7):
  Theorems 2, 3, Corollary 3.1, Propositions 1, 2, §1 (Lemmas 1.1–1.11), §2 (Proposition 2.0.1,
  Lemma 2.5.1, Proposition 2.8.1), §3.
- C. McA. Gordon and J. Luecke, *Dehn surgeries on knots creating essential tori I*, Comm. Anal.
  Geom. 3 (1995), 597–644: proof of Theorem 2.5, as cited by Gordon, *Combinatorial methods*, §5.
- C. McA. Gordon and J. Luecke, *Reducible manifolds and Dehn surgery*, Topology 35 (1996),
  385–409: p. 387, Lemmas 2.1, 2.2 (p. 388), Theorems 2.3, 2.4 (pp. 390–391), Lemma 4.4 (p. 397).
- P. B. Kronheimer and T. S. Mrowka, *Witten's conjecture and Property P*, Geom. Topol. 8 (2004),
  295–310: p. 296.
- W. Parry, *All types implies torsion*, Proc. Amer. Math. Soc. 110 (1990), 871–875: Theorem.
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968),
  56–88: Proposition 3.1, as cited by Culler–Gordon–Luecke–Shalen, p. 286.
- B. Farb and D. Margalit, *A Primer on Mapping Class Groups*, Princeton University Press, 2012:
  Chapter 1.
