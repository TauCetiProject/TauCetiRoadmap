# Roadmap: link diagrams, Reidemeister moves and movies of classical links

**Summary.** A classical link diagram is recorded here as a planar oriented PD-code: finitely many
crossings, each with four half-edges in cyclic order and an over/under datum, half-edges glued in
pairs by arcs, finitely many crossing-free circles, and an orientation. This roadmap develops the
theory of these diagrams that does not depend on any particular link invariant, and connects them
with smooth links in `ℝ³` and with link cobordisms in `ℝ³ × [0, 1]`. On the combinatorial side it
builds the circles of every smoothing state and their transports, link components and words of
Reidemeister moves, marks and based moves, the merge-or-split behaviour of adjacent states,
disc/band models of planar codes, partial and vertex resolution, the local planar calculus of
diagrams with boundary, and the planar move relation. On the geometric side it realizes codes as
diagrams in the plane and links in `ℝ³`, identifies faces with complement regions and fixes the
orientation dictionaries, builds a common finite-dimensional relative general-position and
ambient-extension floor, and proves the relative labelled Reidemeister theorem. Finally it builds
the category of collared link cobordisms in `S³ × [0, 1]` and its affine chart in `ℝ³ × [0, 1]`,
and the movies of plane diagrams with their realization as cobordisms.

The headline theorems are these.

- *Planar moves.* Every generating Reidemeister move preserves and reflects planarity, so a
  Reidemeister equivalence between planar oriented PD-codes passes through planar codes only, and
  the planar move relation agrees with Reidemeister equivalence on planar codes.
- *Plane realization.* Every planar PD-code is realized by a finite diagram in the plane with
  exactly its crossings as transverse double points, with the crossing sign given by the
  determinant of the over- and under-strand directions; for a connected crossing-bearing code the
  complement regions are its faces. These realizations correspond to generic smooth immersions of
  the circle family after a controlled smoothing.
- *The relative labelled Reidemeister theorem.* Two realized plane diagrams with finite component
  labels are related by a simultaneous smooth ambient isotopy of their links in `ℝ³`, fixed on any
  prescribed generic germs, if and only if they are related by a finite word of supported planar
  isotopies and oriented first, second and third moves, with explicit component and endpoint
  transports; every finite labelled smooth link in `ℝ³` has a generic diagram representative.
- *Braid closures.* The geometric closure of a braid word is a smooth labelled link whose diagram
  is the native PD closure, with every crossing-free circle of the empty word counterclockwise.

Tau Ceti supplies the floor: PD-codes, planarity, Reidemeister moves, resolution circles,
components, marks, vertex resolution and braid closures, and smooth links, diffeotopies and the
Morse–Sard theorem. GeometricTopology supplies smooth links, diagrams and Reidemeister's theorem
(its Layer 4) and collars, gluing and tubular neighbourhoods (its Layer 1); this roadmap proves
their labelled, relative extension. DifferentialGeometry supplies orientations and flows, and
ConformalMapping Jordan separation. KhovanovHomology builds its complexes, Reidemeister invariance
and cobordism maps on all three layers; KnottedSurfaceMovies carries the diagrams and movies to
thickened surfaces and proves the movie theorem there; Foams, DiagrammaticCoherence and
EquivariantGlNLinkHomology use the local planar calculus and the plane geometry.

Layer 1 is combinatorial: circles, components, move words, marks, adjacent states, disc/band
models, resolution, the local planar calculus and the planar move relation. Layer 2 realizes codes
in the plane and in `ℝ³`, builds the general-position and ambient-extension floor, proves the
relative labelled Reidemeister theorem, closes braids geometrically, compares the native moves
with plane events and constructs based connected sums. Layer 3 builds collared link cobordisms,
the affine chart and movies of plane diagrams. The movie presentation theorem for these
cobordisms, and everything that uses it, lies outside this roadmap (KnottedSurfaceMovies Layer 4,
KhovanovHomology Layer 7).

## Conventions

1. **Diagrams.** A diagram is a `TauCeti.OrientedPDCode n` whose underlying code satisfies
   `TauCeti.PDCode.IsPlanar`. It keeps its crossing order, its orientation and all its
   crossing-free components, and every statement about circles, merges, splits or plane
   realizations carries the planarity hypothesis. Half-edges, arc matchings, smoothings and
   crossing signs are Tau Ceti's: `TauCeti.PDCode.smoothingTurn`, `TauCeti.PDCode.smoothingChoice`
   and `TauCeti.OrientedPDCode.crossingSign`. A state is a function `Fin n → Bool`; at a positive
   crossing the `A`-smoothing (`true`) is the oriented smoothing, as in Tau Ceti's
   `TauCeti.OrientedPDCode.seifertState`, and at a negative crossing it is the other one.
2. **Plane, space and surfaces.**

   | Item | Convention |
   | --- | --- |
   | Projection | `ℝ³ → ℝ²`, `(x, y, z) ↦ (x, y)`; at a crossing the strand with larger `z` is over |
   | Crossing sign | Positive exactly when `det(over-strand direction, under-strand direction) > 0` |
   | Plane orientation | Standard orientation of `ℝ²`; a crossing-free circle's `true` bit means counterclockwise and `false` clockwise |
   | Smooth links | `TauCeti.SmoothLinkEmbedding`, the empty link included, with simultaneous ambient isotopy `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic` |
   | Cobordisms | Smooth oriented compact surfaces in `S³ × [0, 1]` and `ℝ³ × [0, 1]`, with marked boundary links and collars |
   | Surface boundary | Outward-normal-first, `∂Σ = −L₀ ⊔ L₁`; at a regular slice `(u, v)` is positive for a surface tangent vector with `dt(u) > 0` |

   The surface slice convention is `(time, link)`; Jacobsson (*An invariant of link cobordisms
   from Khovanov homology*) uses `(link, time)`, and every geometric orientation comparison
   translates this reversal explicitly.
3. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.LinkDiagrams`; every other target of this roadmap is described in
   prose. Library declarations are written with their full names.

## Layer 1: circles, moves and the local planar calculus

### 1.1 Resolution circles of a state

For a state `s : Fin n → Bool` of a PD-code `D`, the crossing-bearing circles are
`TauCeti.PDCode.CrossingCircle D s`, the quotient of the half-edges by the equivalence relation
generated by `TauCeti.PDCode.CircleStep D s`, which follows either the arc matching `D.edgePair`
or the smoothing `D.smoothingTurn (D.smoothingChoice s)`. The resolution circles are
`TauCeti.PDCode.ResolvedCircle D s`, the crossing-bearing circles together with
`Fin D.crossinglessComponentCount`, one label for each crossing-free component. The facts used
below are Tau Ceti's:

- the circle type is finite with decidable equality, and two half-edges give the same circle
  exactly when they are related by the generated relation, independently of the representatives;
- `TauCeti.PDCode.crossingCircleEquiv` identifies the crossing-bearing circles with the directed
  traversal classes of `TauCeti.PDCode.statePerm D s` modulo reversal; reversal has no fixed class
  (`TauCeti.PDCode.isPerfectMatching_stateCycleReversal`, using both perfect matchings), so every
  circle, the degenerate circles through two half-edges included, carries exactly two directed
  cycles (`TauCeti.PDCode.two_mul_card_crossingCircle`);
- the number of resolution circles is the native loop count,
  `TauCeti.PDCode.card_resolvedCircle : Fintype.card (D.ResolvedCircle s) = D.stateLoopCount s`,
  and it is at least one when `D` has a crossing (`TauCeti.PDCode.one_le_card_resolvedCircle`).

*Needs:* Tau Ceti `TauCeti.PDCode.CircleStep`, `TauCeti.PDCode.CrossingCircle`,
`TauCeti.PDCode.ResolvedCircle`, `TauCeti.PDCode.crossingCircleEquiv`,
`TauCeti.PDCode.two_mul_card_crossingCircle`, `TauCeti.PDCode.card_resolvedCircle`,
`TauCeti.PDCode.one_le_card_resolvedCircle`.

**Checks.**
- For the closure of the positive two-strand braid `σ₁³` (the right-handed trefoil, three
  positive crossings), the all-`A` state has two circles, each state with one `B`-smoothing has
  one, each state with two has two, and the all-`B` state has three. A count of directed traversal
  cycles instead of circles would give four and six at the two extreme states.
- For the one-crossing kink, the smoothing that cuts off the loop has two circles and the other
  has one. The cut-off loop meets only two half-edges, joined both by an arc and by the
  smoothing; both of its directed cycles are fixed points of the state permutation, and it is one
  circle, not two.

### 1.2 Transport of circles

A transport of resolution circles is Tau Ceti's `TauCeti.PDCode.SmoothingEquiv D s D' s'`: a
bijection of half-edges intertwining the arc matchings and the smoothings, with a bijection of the
crossing-free labels. It has identities, inverses and composites
(`TauCeti.PDCode.SmoothingEquiv.refl`, `.symm`, `.trans`) with their laws, and it induces the
bijection of resolution circles `TauCeti.PDCode.SmoothingEquiv.resolvedCircleCongr`, compatible
with identities, inverses and composites and with the circles through each crossing. Its
instances cover relabelling of half-edges and crossings (`TauCeti.PDCode.SmoothingEquiv.relabel`),
reading a crossing from another slot (`TauCeti.PDCode.SmoothingEquiv.rotateCrossing`), the mirror,
which exchanges each state with its complement (`TauCeti.PDCode.SmoothingEquiv.mirror`), and
permutations of the crossing-free labels (`TauCeti.PDCode.SmoothingEquiv.crossinglessPerm`); the
same transports for all states at once are `TauCeti.PDCode.ResolutionEquiv`, and disjoint union is
`TauCeti.PDCode.disjointUnionResolvedCircleEquiv`. Every adapter to an actual diagram in this
roadmap supplies the bijection of crossing-free circles explicitly, as the structure requires.

*Needs:* Tau Ceti `TauCeti.PDCode.SmoothingEquiv` and its instances listed above,
`TauCeti.PDCode.ResolutionEquiv`, `TauCeti.PDCode.disjointUnionResolvedCircleEquiv`.

**Checks.**
- The mirror transport pairs the state `s` of `D` with the complementary state of the mirror. For
  the trefoil of §1.1, the all-`A` state of `D` (two circles) is carried to the all-`B` state of the
  mirror, which also has two circles; a transport keeping the state would compare two circles
  with the three of the mirror's all-`A` state, and no bijection exists.

### 1.3 Link components and words of moves

The components of an oriented PD-code are Tau Ceti's `TauCeti.OrientedPDCode.Component`: the
classes of outgoing half-edges under `TauCeti.OrientedPDCode.componentPermOutgoing`, together with
the crossing-free labels; their number is the native component count
(`TauCeti.OrientedPDCode.card_component`). They are transported by
`TauCeti.OrientedPDCode.componentEquiv`, with identities and composites, and in particular along
relabelling and mirror (`TauCeti.OrientedPDCode.relabelComponentEquiv`,
`TauCeti.OrientedPDCode.mirrorComponentEquiv`). The crossing-free labels are decorated by
`TauCeti.OrientedPDCode.CrossinglessLabeling`, a function to `Bool` whose multiset is the
orientation multiset `crossinglessComponents`; such labellings exist, and any two differ by a
permutation of the labels.

Construct component bijections for every generator of `TauCeti.OrientedPDCode.IsReidemeisterMove`:
relabelling, reading a crossing from another slot, the first move on an arc
(`TauCeti.OrientedPDCode.reidemeisterOne`) and on a crossing-free circle
(`TauCeti.OrientedPDCode.adjoinKink`), the second move between two arcs, an arc and a circle, and
two circles (`TauCeti.OrientedPDCode.insertClasp`, `TauCeti.OrientedPDCode.insertCircleClasp`,
`TauCeti.OrientedPDCode.adjoinTwoCircleClasp`), and the third move
(`TauCeti.OrientedPDCode.reidemeisterThree`). The moves that turn a crossing-free circle into a
crossing-bearing component carry that circle's label to the new component's traversal class.
Prove the identity and composition laws.

Define the *move data* of a generator: the generator together with all its parameters (the
half-edges, Booleans, the clasp's face or component witness, the triangle hypothesis). Define finite
*move words*, sequences of move data traversed forwards or backwards with matching endpoints, with
a forgetful map to `TauCeti.OrientedPDCode.IsReidemeisterMove` on each letter and to
`TauCeti.OrientedPDCode.ReidemeisterEquiv` on each word; prove that every Reidemeister equivalence
is the image of a word. Component transports, and every later transport along moves (the complex
transports of KhovanovHomology Layer 4 among them), are defined on words and keep the chosen data
and path. Layer 2 supplies the realized plane geometry, orientations and component data, and §2.9
constructs the comparison words between native moves and supported plane events.

*Needs:* Tau Ceti `TauCeti.OrientedPDCode.Component`, `TauCeti.OrientedPDCode.componentEquiv`,
`TauCeti.OrientedPDCode.CrossinglessLabeling`, `TauCeti.OrientedPDCode.IsReidemeisterMove` and its
constructors, `TauCeti.OrientedPDCode.ReidemeisterEquiv`; Mathlib `Relation.EqvGen`.

**Checks.**
- The first move on a crossing-free circle replaces a crossing-free component by a
  crossing-bearing one: the component count stays one, while the crossing-free count drops from
  one to zero. A component bijection that sent crossing-free labels to crossing-free labels
  would have no target.
- The trefoil closure of §1.1 has one component and the closure of `σ₁²` (the Hopf link) has two:
  `TauCeti.OrientedPDCode.componentPermOutgoing` has one and two orbits.

### 1.4 Marks and based moves

A mark on a PD-code is Tau Ceti's `TauCeti.PDCode.Mark D`: an arc, given by a half-edge up to the
arc matching (`TauCeti.PDCode.Mark.onArc`), or a crossing-free label
(`TauCeti.PDCode.Mark.onCircle`). In each state it selects the resolution circle through it,
`TauCeti.PDCode.Mark.resolvedCircle`, compatibly with saddles, transports
(`TauCeti.PDCode.SmoothingEquiv.markCongr`) and disjoint unions.

Construct *based moves*: move data (§1.3) together with a mark on the source, and the transported
mark on the target, given explicitly for every generator, including the position of the mark when a
move subdivides the marked arc (the first move on an arc and the second move cut arcs into pieces;
the mark goes to a specified piece). Construct the *slide* comparison of two marks on the two arcs
meeting at a crossing along one strand, as data (KhovanovHomology §5.9 consumes it). Prove the
identity and composition laws for based words. Layer 2 supplies the comparison of a mark with a
point of the realized link.

*Needs:* §1.3; Tau Ceti `TauCeti.PDCode.Mark`, `TauCeti.PDCode.Mark.resolvedCircle`,
`TauCeti.PDCode.SmoothingEquiv.markCongr`.

### 1.5 Adjacent states, merges and splits

For two states `s`, `t` that differ exactly at the crossing `c`, the circles through `c` are
`TauCeti.PDCode.circlesAt D s c`, at most two of them, two exactly when slots `0` and `2` of `c`
lie on different circles (`TauCeti.PDCode.card_circlesAt_eq_two_iff`). The circles avoiding `c`
are identified across the edge by `TauCeti.PDCode.unchangedCircleEquiv`, and the saddle
correspondence `TauCeti.PDCode.saddleResolvedCircleMap` maps the circles of `s` onto those of `t`.
Three exterior pairings of the four endpoints at `c` are possible: two circles merge, one circle
splits, or, for a nonplanar code, one circle becomes one circle; at most three circles pass
through `c` in the two smoothings together
(`TauCeti.PDCode.card_circlesAt_add_card_circlesAt_le_three`). For a planar code, defined by the
Euler characteristic of its ribbon graph, every cube edge is a merge or a split
(`TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`), the circle count
changes by exactly one along it, and the parity of `#B-smoothings + #circles` is the same at every
vertex (`TauCeti.PDCode.IsPlanar.card_false_add_stateLoopCount_mod_two_eq`). The finite
combinatorial characterization of planarity is Tau Ceti's as well: a connected code is planar
exactly when the bands of a spanning-tree contraction of its ribbon graph do not interleave
(`TauCeti.PDCode.isPlanar_iff_isNoncrossingMatching`), from the boundary-count lemmas for
one-vertex chord diagrams (two interleaved bands have one boundary cycle, and each further band
raises the count by at most one, so `m` bands with an interleaved pair have fewer than `m + 1`
boundary cycles).

*Needs:* §1.1; Tau Ceti `TauCeti.PDCode.circlesAt`, `TauCeti.PDCode.unchangedCircleEquiv`,
`TauCeti.PDCode.saddleResolvedCircleMap`,
`TauCeti.PDCode.card_circlesAt_add_card_circlesAt_le_three`,
`TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`,
`TauCeti.PDCode.IsPlanar.card_false_add_stateLoopCount_mod_two_eq`,
`TauCeti.PDCode.isPlanar_iff_isNoncrossingMatching`.

**Checks.**
- The one-crossing code whose two arcs join opposite slots (`0` with `2`, `1` with `3`) has one
  vertex, two edges and one face, so Euler characteristic `0`, and is not planar. Each of its two
  states has exactly one circle, so its only cube edge is a one-to-one change: the third exterior
  pairing, which a definition of the edge maps by "merge if the count drops, split otherwise"
  would misread as a split.
- In the trefoil of §1.1 every edge changes the circle count by one, and `#B + #circles` is
  `0 + 2`, `1 + 1`, `2 + 2`, `3 + 3`, always even.

### 1.6 Disc/band models of planar codes

On each connected component of the ribbon graph of a planar code, contract a spanning tree
(`TauCeti.PDCode.nonempty_spanningTreeContraction`), retaining the cyclic orders, boundary cycles
and the inverse vertex-expansion data. The contracted one-vertex chord diagram is noncrossing
(§1.5); construct its planar *disc/band model*, a disc with untwisted bands attached along
noninterleaved boundary arcs, and expand the tree again, obtaining a disc/band model of the whole
code whose boundary cycles are the faces. Prove that smoothing a crossing and the local
exterior-matching dictionary of §1.5 preserve this model.

These models are the local diagram carriers. An *open model* is a finite piecewise-affine
realization in an oriented closed disc, with labelled ports on its boundary in a specified cyclic
order and standard boundary collars; its arcs meet the boundary exactly at the ports, each
crossing patch contains exactly its prescribed transverse double point with its over/under label,
and the remaining arc interiors and isolated circles are embedded and pairwise disjoint. Prove
the gluing, relabelling and full-resolution comparisons for these finite models. The case of
empty boundary is the finite PL plane-diagram carrier. Layer 2 compares these models with
arbitrary generic smooth diagrams.

*Needs:* §1.5; Tau Ceti `TauCeti.PDCode.nonempty_spanningTreeContraction`,
`TauCeti.PDCode.isPlanar_iff_isNoncrossingMatching`, `TauCeti.PDCode.toPermutationTriple`;
Mathlib affine maps and convex hulls in `ℝ²`.

**Checks.**
- The standard trefoil code is connected with three crossings, so its ribbon graph has three
  vertices and six edges; a spanning tree has two edges, and the contracted chord diagram has four
  bands and five boundary cycles, the five faces of the trefoil diagram (`3 − 6 + 5 = 2`). Four
  bands with an interleaved pair would have at most three boundary cycles.

### 1.7 Partial resolution and vertex resolution

Define partial resolution at a selected crossing in the local calculus of §1.6, with its
unoriented finite arc and boundary data, and prove its compatibility with the complete state
smoothing of §1.1 and that it preserves the disc/band model. After every other crossing has been
resolved, prove the four-endpoint consequence: for a planar code the exterior pairing at a cube
edge is never the opposite-slot pairing. This is the local form of the merge-or-split theorem of
§1.5 that the planar saddle constructions use.

The vertex resolution, which removes a crossing, is Tau Ceti's
`TauCeti.PDCode.resolveCrossing D c t`: for a crossing `c` of a `PDCode (n + 1)` and a smoothing
`t` it is a `PDCode n`, with the degree-two vertices suppressed, every newly detached
crossing-free circle counted (`TauCeti.PDCode.detachedCircleCount`), and the remaining crossings
relabelled by `c.succAbove`; it is planar when `D` is (`TauCeti.PDCode.IsPlanar.resolveCrossing`),
and its resolution circles are those of the corresponding states of `D`
(`TauCeti.PDCode.resolveCrossingResolvedCircleEquiv`). The orientation choices of oriented skein
inputs belong to their consumers (KhovanovHomology §5.1).

*Needs:* §§1.5–1.6; Tau Ceti `TauCeti.PDCode.resolveCrossing`,
`TauCeti.PDCode.detachedCircleCount`, `TauCeti.PDCode.IsPlanar.resolveCrossing`,
`TauCeti.PDCode.resolveCrossingResolvedCircleEquiv`.

### 1.8 The local planar calculus

Build a finite local planar calculus: objects are finite sets of boundary endpoints with a cyclic
order; a diagram is an open model of §1.6, its crossingless resolutions are matchings of the
endpoints together with isolated circles; diagrams compose by gluing along matched boundary
pieces, and a closed diagram arises from an arbitrary exterior planar closure. Prove that the
circle construction of §1.1 and the saddle correspondences of §1.5 commute with closure and with
gluing. Prove the gluing comparison of the vertex resolution of §1.7: the vertex resolution of a
code at a crossing `c` is the closure of the partial resolution of the one-crossing disc around
`c`. Classify the local configurations: the two-crossing configurations of the faces of a cube of
resolutions and the one-, two- and three-crossing configurations of the Reidemeister moves. Layer 2
compares these models with actual smooth plane diagrams and proves each matching and cyclic-order
dictionary.

*Needs:* §§1.5–1.7; Tau Ceti `TauCeti.PDCode.resolveCrossing` for the gluing comparison.

**Checks.**
- Four endpoints on the boundary of a disc have two crossingless matchings. Closing one of them
  by the same matching in the exterior disc gives two circles, and closing it by the other gives
  one: the circles are the cycles of the glued matching. Counting the arcs of one half instead
  gives two in both cases.

### 1.9 The planar move relation

Construct the planar-restricted move relation: the generators of
`TauCeti.OrientedPDCode.IsReidemeisterMove` between planar codes. Planarity holds in both directions
for every generator: for relabelling, slot rotation, the first move on an arc and on a circle, the
three clasps and the third move these are Tau Ceti's `TauCeti.PDCode.isPlanar_relabel`,
`TauCeti.PDCode.isPlanar_rotateCrossing`, `TauCeti.PDCode.isPlanar_reidemeisterOne`,
`TauCeti.PDCode.isPlanar_adjoinKink_iff`,
`TauCeti.PDCode.isPlanar_insertClasp_iff_face_eq_or_not_mem_orbit`,
`TauCeti.PDCode.isPlanar_insertCircleClasp_iff`, `TauCeti.PDCode.isPlanar_adjoinTwoCircleClasp` and
`TauCeti.PDCode.isPlanar_reidemeisterThree_iff`. Deduce that a Reidemeister equivalence between
planar codes passes through planar codes only, so that the planar relation and
`TauCeti.OrientedPDCode.ReidemeisterEquiv` agree on planar codes. Graph components of the underlying
ribbon graph are kept separate from link components throughout; the clasp generator keeps its exact
clasp-side face equation, and the third move the full `TauCeti.PDCode.HasReidemeisterThreeTriangle`
hypothesis, including its over-strand constraint. The headline is
`isPlanar_iff_of_reidemeisterEquiv`: Reidemeister equivalent oriented PD-codes are planar together.

*Needs:* §1.3; Tau Ceti the planarity lemmas listed above,
`TauCeti.PDCode.faceCount_insertClasp_of_face_ne`,
`TauCeti.PDCode.not_isPlanar_insertClasp_of_face_ne`.

**Checks.**
- The first move on an arc adds one vertex and two edges and one face, so `V − E + F` is unchanged;
  a clasp between two different graph components adds two vertices and four edges, keeps the
  faces and lowers the number of graph components by one, so `V − E + F` drops by `2`, exactly as
  twice the component count does. A clasp inserted across two different faces of one component
  keeps the components and lowers `V − E + F` by `2`, so the result is not planar
  (`TauCeti.PDCode.not_isPlanar_insertClasp_of_face_ne`).

### Examples

- The closure of `σ₁³`, of `σ₁²` and of `σ₁` on two strands: one, two and one components; their
  cube edges are all merges or splits.
- The one-crossing nonplanar code of §1.5, whose single cube edge is neither a merge nor a split.

### Dependencies

Tau Ceti: PD-codes and oriented PD-codes, planarity through the Euler characteristic and the
chord-diagram criterion, resolution circles, their transports, components and marks, the
adjacent-state analysis and vertex resolution, Reidemeister moves with the planarity of every
generator. Mathlib: quotients, finite types, equivalence relations generated by a relation, and
affine geometry of `ℝ²`.

## Layer 2: plane geometry, relative extension and smooth link comparison

This layer uses only Layer 1 and the differential-topology suppliers. Its smooth links are Tau
Ceti's `TauCeti.SmoothLinkEmbedding I M n` (the empty link included) with the simultaneous
ambient-isotopy relation `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`; component labels and
orientations are transported explicitly, and one simultaneous ambient-isotopy witness serves the
whole finite family. The ambient space of the classical comparisons is `ℝ³`; its inclusion in `S³`
is an explicit chart comparison, with the avoidance data of §3.3.

### 2.1 Plane realizations of PD-codes

Construct the smooth plane-diagram adapter from the finite PL models of §1.6: a realized plane
diagram is a native code together with an actual finite realization of its arcs and crossing
patches in `ℝ²`, compatible with the cyclic orders and the over/under data. The spatial projection
is `(x, y, z) ↦ (x, y)`, and at a crossing the strand with larger `z` is over. Prove the
crossing-sign dictionary in these coordinates (a crossing is positive exactly when the determinant
of the over-strand and under-strand directions is positive), with its comparison with
GeometricTopology's presentation interface and with the native `TauCeti.rightHandedTrefoilPDCode`.
Require exactly the recorded transverse double points, with no other intersections, triple points
or tangencies; away from the crossing patches the realized arcs and isolated circles are disjoint.

Prove the equivalence of these realizations with generic smooth immersions of the finite oriented
circle family, after a controlled smoothing. Construct relative polygonalization and smoothing of
the finitely many arcs, by compactness and GeometricTopology's Layer 1 tubular charts, preserving
the crossing patches, the isolated-circle labels and the actual complement regions. The
polygonal-to-smooth comparison uses continuous or PL ambient isotopies and keeps a chosen
controlled smooth rounding; smooth ambient isotopies between two roundings come from the relative
extension of §2.5.

*Needs:* §1.6; GeometricTopology Layer 1 (tubular neighbourhoods) and Layer 4 (diagram
presentations); Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.OrientedPDCode.crossingSign`,
`TauCeti.rightHandedTrefoilPDCode`; Mathlib `EuclideanSpace ℝ (Fin 2)`, smooth immersions.

**Checks.**
- An over-strand along `(1, 0)` at height `z = 1` crossing an under-strand along `(0, 1)` at
  `z = 0` has determinant `1` and is positive; exchanging the heights makes it negative. A
  dictionary taking the strand with smaller `z` as over would reverse every sign and realize
  `TauCeti.rightHandedTrefoilPDCode`, of writhe `3`, as a left-handed trefoil.

### 2.2 Complement regions, faces and orientation

Using ConformalMapping's Layer 5 Jordan separation and filled-hull theory (`TauCeti.filledHull`),
construct the finite dictionary between a realized polygonal diagram, its plane graph and its
complement regions, with the PL-disc and boundary-orientation comparisons. Construct finite
diagonal (ear) triangulations of polygonal regions and their cell refinements from that
separation theorem. For a connected crossing-bearing component identify the native face cycles
(`TauCeti.PDCode.face`) with its complement regions; for disconnected diagrams keep the
containing-region and nesting data instead of identifying individual face cycles with global
regions. Bridges, loops, parallel edges and isolated circles are included.

A simple oriented polygonal circle with vertices `v₁, …, vₖ` is *counterclockwise* when its signed
shoelace sum `Σ det(vᵢ, vᵢ₊₁)` is positive in the standard orientation of `ℝ²`. Prove that the sum
never vanishes, changes sign under reversal, and is invariant under cyclic relabelling and
subdivision, and prove the boundary-orientation dictionary. Define the counterclockwise convention
for controlled smooth roundings by transport and prove its independence of the admissible rounding.
Keep the unbounded region and the relative placement and nesting of split components and
crossing-free circles, described through the realized complement, the empty diagram and its
unbounded region included. Export the forgetful map to the native code, the component labels, the
outer-face dictionary for crossing-bearing components, and transport under actual plane ambient
isotopies; when a relabelling or a slot rotation is realized geometrically, keep the actual
ambient-isotopy witness.

*Needs:* §2.1; ConformalMapping Layer 5 (Jordan separation, filled hulls); Tau Ceti
`TauCeti.filledHull`, `TauCeti.PDCode.face`; Mathlib `Matrix.det`, `Finset.sum`.

**Checks.**
- The square `(0,0), (1,0), (1,1), (0,1)` has shoelace sum `0 + 1 + 1 + 0 = 2 > 0` and is
  counterclockwise; reversed, the sum is `−2`. Subdividing the edge from `(1,0)` to `(1,1)` at
  `(1, ½)` replaces `det((1,0),(1,1)) = 1` by `½ + ½`.

### 2.3 Orientation bits of crossing-free circles

For every native circle constructor (Tau Ceti's `TauCeti.OrientedPDCode.adjoinCircle`, the circle
moves `TauCeti.OrientedPDCode.adjoinKink`, `TauCeti.OrientedPDCode.insertCircleClasp`,
`TauCeti.OrientedPDCode.adjoinTwoCircleClasp`, and the braid closure of §2.7), prove the
translation of its orientation bit from its outgoing-slot orientation data, its local frame and the
placement of its bounded side. In the arc-left-to-right circle-clasp frame, with the first slot
`0` west and the second slot `1` west, `o = true` traverses the upper arc left to right and the
lower arc right to left: the small-lune circle is clockwise, while the enclosing-circle placement
is counterclockwise; for `o = false` both conclusions are reversed. Every comparison between
constructor parameters and plane-adapter bits keeps the placement data. Construct the orientation
translations and component maps for each supported geometric event, keeping the unaffected
component bijections and the explicit changed-component incidences. This layer owns these frame,
bit and placement dictionaries; §2.9 owns their comparison words with native moves. A raw native
circle generator need not be a single supported plane second-move event in every chosen
realization. Construct explicit geometric comparison movies for changes of the outer region or of
the nesting of components.

*Needs:* §§1.3, 2.2; Tau Ceti `TauCeti.OrientedPDCode.adjoinCircle` and the circle-move
constructors.

### 2.4 Relative general position

Construct a common finite-dimensional relative general-position floor for the one-parameter link
comparison of §2.6 and the two-parameter movie comparisons built on it (KnottedSurfaceMovies
§4.2, KhovanovHomology §7.5). For each fixed finite jet
order and sheet bound, construct the finite-jet and multijet evaluation maps for compact smooth
families of the given link or surface embeddings; the collision strata and normal forms specific to
each theorem are constructed in its own section. Build finite polynomial and bump perturbations in
one common finite-dimensional parameter space for those bounds, and prove that evaluation is a
submersion at every distinct-point configuration, deriving the polynomial degree bound by finite
jet interpolation at those points (Golubitsky–Guillemin, *Stable Mappings and Their
Singularities*, §II.4, Theorem 4.13, for multijet transversality).

Exhaust the critical and failure loci in countably many configuration charts by compact pieces.
Construct each bad-stratum incidence manifold and its projection to the parameter space, and prove
that failure of slice transversality is equivalent to criticality of the projection. Apply Tau
Ceti's Morse–Sard theorem `TauCeti.interior_image_criticalPoints_eq_empty` on these
finite-dimensional charts, with the sufficient regularity bound `dim(source)² + 1`, met by
smoothness; compact critical pieces then have closed images with empty interior, hence nowhere
dense. Apply finite-dimensional Baire (`dense_iInter_of_isOpen`) to obtain one generic parameter in
every sufficiently small parameter ball, simultaneously for all the configuration charts. Treat
coincident-point strata and mixed configurations with prescribed collar jets separately, checking
the corresponding relative transversality conditions. Construct the local projection and family
adapters against native smooth charts, bump functions, and the finite-dimensional implicit-function
and Sard theorems with their actual hypotheses. This floor is entirely finite-dimensional and
independent of any link invariant and of the movie relations.

*Needs:* Tau Ceti `TauCeti.interior_image_criticalPoints_eq_empty`; Mathlib
`dense_iInter_of_isOpen`, `ContDiffBump`, the implicit-function theorem; DifferentialGeometry
Layer 3; GeometricTopology Layer 1.

### 2.5 Relative ambient extension

Construct the relative ambient-extension adapter. Consume the finite-dimensional
maximal-integral-curve smoothness, flow-domain openness and escape results of DifferentialGeometry
§§3.2, 3.3 and 3.5 and GeometricTopology's Layer 1 tubular neighbourhoods. For joint
finite-dimensional parameter dependence, adjoin stationary parameter coordinates and the
evolution-time coordinate to the vector field, keeping its finite-time confinement and endpoint
extension hypotheses. For compact smooth families of embeddings fixed on specified open germs,
construct parameter-dependent tubular and slice extensions of their velocity, using finite local
inverse-function charts, partitions of unity and compact cutoffs. Prove one compact spatial
support and joint smoothness, and construct the extension in time from endpoint-constant germs.
Prove that the time-dependent flow exists on the whole compact parameter interval, from that
support and the maximal-flow continuation and escape criterion.

Bundle the result as Tau Ceti's `TauCeti.Diffeotopy`, with the original velocity equation along
every component, the identity on the fixed germs and simultaneous component transport. Construct
the jointly smooth inverse by reverse evolution and uniqueness. For the suspended field `(1, V)`,
prove confinement on each compact time band; its time component is constant, and the coordinate
preserved by the diffeotopy is evolution time, distinct from the physical height of a movie.
Include the parameter-family version and the subdivision and composition laws (Hirsch,
*Differential Topology*, Ch. 8, §1, Theorems 1.3–1.4). §3.2 constructs the separate boundary
jet, collar and cylindrical-end adapters before applying this boundaryless flow construction.

*Needs:* DifferentialGeometry §§3.2, 3.3, 3.5; GeometricTopology Layer 1; Tau Ceti
`TauCeti.Diffeotopy`; Mathlib smooth partitions of unity and the inverse-function theorem.

### 2.6 The relative labelled Reidemeister theorem

Prove the relative finite-labelled smooth one-parameter projection theorem in `ℝ³`. Its endpoints
are realized plane diagrams (§2.1) with finite component labels and orientation-compatible
parametrizations. Given one simultaneous smooth ambient isotopy, make its parameter constant near
the endpoints and use §§2.4–2.5 to construct a small generic perturbation preserving the endpoints
and any prescribed generic fixed germs. Prove the local normal forms of planar isotopy and of the
first, second and third moves, with all orientations and over-strand possibilities, and a finite
event subdivision. Export an actual supported plane-move word with its component and endpoint
transports. Prove the converse by constructing simultaneous smooth ambient realizations of the
supported moves. Construct generic representatives and chosen comparison isotopies for arbitrary
finite labelled smooth links, and prove the polygonal-to-smooth comparison with its relative
parametrization laws (Lickorish, *An Introduction to Knot Theory*, Ch. 1, for the PL theorem).
Compare this labelled relative theorem with GeometricTopology's geometric and diagram presentation
definitions, and export its oriented, framing-forgotten, single-component specialization after
forgetting the component label, with the comparison of its presentations.

*Needs:* §§2.1–2.5; GeometricTopology Layer 4 (diagrams and Reidemeister's theorem); Tau Ceti
`TauCeti.SmoothLinkEmbedding`, `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`.

### 2.7 Geometric braid closures

Construct the chosen smooth geometric closure of every native braid word `TauCeti.BraidWord`:
strands run upward at increasing rightward positions, with disjoint nested return arcs on the
left. Build the corresponding plane diagram and spatial PL realization with crossing heights, and
then its controlled smooth rounding as a finite native `TauCeti.SmoothLinkEmbedding`, keeping the
component labelling and orientation-compatible parametrizations. Prove its comparison with the
native PD closure `TauCeti.BraidWord.closure`, including unused strands and the cases of the
empty word and of no strands. The single-component case admits GeometricTopology's knot
presentation comparison; the general closure is a labelled link.

*Needs:* §§2.1–2.2; Tau Ceti `TauCeti.BraidWord.closure`, `TauCeti.BraidWord.closure_nil`,
`TauCeti.SmoothLinkEmbedding`.

**Checks.**
- The closure of the empty word on `k` strands is `TauCeti.OrientedPDCode.unlink` of `k` copies
  of `true` (`TauCeti.BraidWord.closure_nil`); geometrically each strand goes up on the right and
  returns down on the left, so each circle is counterclockwise, which is the meaning of `true` in
  the conventions. Return arcs on the right would make every bit clockwise.

### 2.8 Reparametrizing circles

For each orientation-preserving smooth diffeomorphism of the standard circle, construct an
increasing smooth period-one lift `F : ℝ → ℝ`, and interpolate by `(1 − ρ(t))x + ρ(t)F(x)` with
endpoint-constant `ρ`. Prove positive derivative, descent to the native circle and a jointly smooth
inverse by the finite-dimensional inverse-function theorem, and reuse Tau Ceti's
`TauCeti.SmoothEmbedding.compDiffeomorph`. Apply the relative extension of §2.5 to a finite family
of these embedded circle isotopies at once, and export one ambient `TauCeti.Diffeotopy` satisfying
the pointwise `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic` equation for all component
parameters. Keep the chosen lifts and paths as comparison data, with component permutations recorded
separately.

*Needs:* §2.5; Tau Ceti `TauCeti.SmoothEmbedding.compDiffeomorph`, `TauCeti.Diffeotopy`,
`TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`.

### 2.9 The dictionary of moves

Construct the dictionary between GeometricTopology's diagram relation, the native
`TauCeti.OrientedPDCode.IsReidemeisterMove` and the geometric moves of the plane-diagram adapter of
§2.1, with the placement hypotheses and actual move words needed to compare the three equivalence
relations and the geometric witness of each plane event. Every local plane move keeps its actual
changing disc, the specified diagram inside it and the identification of the unchanged exterior;
the disc contains no further split component or isolated circle, and this empty-disc witness is
supplied in addition to the intrinsic face condition. Abstract planarity of a code is kept separate
from admissibility of a move in a fixed plane realization; when only an existence comparison is
required, supply compatible placements and their comparison movies explicitly.

*Needs:* §§1.9, 2.1–2.3; GeometricTopology Layer 4 (the diagram relation).

### 2.10 Based connected sum of codes

In a link of several components the marked component is part of the data. Construct
the oriented based connected sum on native codes, with the plane-placement, labelled mark and
comparison data of §§2.1–2.3. A crossing-bearing mark is an actual marked arc, represented by its
outgoing half-edge; a crossing-free mark is a labelled occurrence of the orientation multiset, not
merely a Boolean value. Supply a compatible exposed plane placement: the marked arcs or circle
portions lie on the specified exterior faces or a common complementary region, and a standard
untwisted rectangular band is embedded in that actual region with oriented ends and empty
interior; an intrinsic native face is not by itself this band witness. Construct the needed based
comparison movies from the original plane placements. The operation is parameterized by these
data; prove its independence through based comparison maps that keep the band and outer-region
data.

For two crossing-bearing marks, form the oriented disjoint union
`TauCeti.OrientedPDCode.disjointUnion`, choose the first marked outgoing endpoint `p` and the second
marked incoming endpoint `q`, and apply the reconnection `TauCeti.OrientedPDCode.reconnect p q`;
the orientation of the unchanged half-edges is compatible because the new pairs are
outgoing/incoming, and the crossing and over-strand blocks are kept. If exactly one selected
component is crossing-free, remove that labelled circle occurrence and lengthen the other marked
arc, keeping the crossing matching of the disjoint union. If both are crossing-free, remove the two
marked occurrences and insert the one oriented output-circle occurrence fixed by the band
presentation. Construct the occurrence-label bijections, the output mark and the maps of the
untouched components in every case. Prove planarity of these constructions (from Tau Ceti's
`TauCeti.PDCode.isPlanar_disjointUnion`), their comparison with the standard geometric oriented
connected sum, the decrease of the component count by one, and additivity of `n₊` and `n₋` for the
actual input and output codes.

*Needs:* §§1.3–1.4, 2.1–2.3; Tau Ceti `TauCeti.OrientedPDCode.disjointUnion`,
`TauCeti.OrientedPDCode.reconnect`, `TauCeti.PDCode.isPlanar_disjointUnion`.

### Examples

- The plane realization of `TauCeti.rightHandedTrefoilPDCode`: three positive crossings and five
  complement regions, one of them unbounded, matching its five faces (`3 − 6 + 5 = 2`).
- The closure of `σ₁³` on two strands as a smooth knot, and of the empty word on two strands as the
  two-component unlink with both circles counterclockwise.

### Dependencies

Layer 1 (§§1.3–1.4, 1.6, 1.9). GeometricTopology Layers 1 and 4; DifferentialGeometry Layer 2 and
§§3.2, 3.3, 3.5; ConformalMapping Layer 5. Tau Ceti: smooth links and their ambient isotopy,
diffeotopies, smooth embeddings and their reparametrization, the Morse–Sard theorem, filled hulls,
braid closures, disjoint union and reconnection of oriented codes. Mathlib: Baire category, bump
functions, the implicit- and inverse-function theorems, and affine geometry of `ℝ²` and `ℝ³`.

## Layer 3: link cobordisms and movies of plane diagrams

### 3.1 Collared link cobordisms

Construct the carrier of link cobordisms: for smooth links `L₀`, `L₁` (finite families
`TauCeti.SmoothLinkEmbedding` with component labels and parametrizations), a *link cobordism* is a
compact smooth oriented surface embedded in `S³ × [0, 1]` (and, through §3.3, in `ℝ³ × [0, 1]`),
meeting the two ends exactly in `L₀ × {0}` and `L₁ × {1}`, with boundary parametrizations by the
source and target link families and product collars matching those parametrizations. The boundary
orientation is outward-normal-first, `∂Σ = −L₀ ⊔ L₁` (Conventions). Define equivalence by
boundary-fixed ambient isotopies preserving the prescribed collar germs. Construct identities,
collar-compatible composition and its comparison isotopies, keeping simultaneous component labels
and the incoming and outgoing boundary orientation signs; prove the category laws by collar
rescaling and that composition is well defined on the isotopy quotient. Construct the forgetful
comparison with plain embedded surfaces using GeometricTopology's Layer 1 gluing, and these
decorations and relative equivalences against that plain carrier. The boundary markings here are
the component-labelled boundary parametrizations; the marks of §1.4 are separate data.

The knot case is Tau Ceti's `TauCeti.KnotCobordism K₀ K₁` in collared form: a connected orientable
surface embedded in `Sⁿ × ℝ`, compact over `Sⁿ × [0, 1]` and equal near the two ends to the
cylinders over the images of `K₀` and `K₁`. The carrier here differs in allowing links with
labelled components and disconnected surfaces, and in recording an orientation of `Σ` and the
boundary parametrizations. Prove the comparison in `S³`: a Tau Ceti knot cobordism with an
orientation of its surface inducing `−K₀ ⊔ K₁` restricts over `S³ × [0, 1]` to a link cobordism
between the two one-component links, and a connected link cobordism between one-component links
extends along its product collars to a Tau Ceti knot cobordism.

The objects of the movie category of §3.4 are the realized plane diagrams of §2.1, carrying the
corresponding native labelled smooth links and their orientation-compatible parametrizations, so
their prescribed endpoint projections are generic; the generic representatives and comparison
isotopies of §2.6 compare them with arbitrary smooth links, keeping the chosen generic endpoints.

*Needs:* §§2.1, 2.6; GeometricTopology Layer 1 (collars and gluing along the boundary);
DifferentialGeometry Layer 2 (orientations) and Layer 5 (boundary orientation); Tau Ceti
`TauCeti.SmoothEmbedding`, `TauCeti.SmoothLinkEmbedding`, `TauCeti.KnotCobordism`.

**Checks.**
- The product cobordism `L × [0, 1]` with its product collars is the identity, and composing it
  with any `Σ` and rescaling the collars recovers `Σ` up to the equivalence; with
  `∂Σ = L₀ ⊔ L₁` instead of `−L₀ ⊔ L₁`, the product cylinder of an oriented knot would not be an
  oriented cobordism from the knot to itself.

### 3.2 Collars, cylindrical ends and ambient extension

For neat embedded surfaces construct collar straightening relative to the marked boundary: from the
actual collar coordinates and the transverse normal-coordinate derivative, build a
boundary-preserving local displacement and its smooth parameter-family extension, proving the
required inverse-function and cutoff estimates in those coordinates. Construct the boundary and
collar extension data used by the ambient extension of §2.5, including the matching jets and the
open collar coordinate formulas.

For a product-collared surface in `ℝ³ × [0, 1]`, attach constant cylindrical ends at both boundary
links, giving a proper smooth boundaryless embedding in `ℝ³ × ℝ` with closed image, with its
compact-family version. Extend fixed-collar embedding isotopies constantly over the ends, so that
the velocity vanishes on open neighbourhoods of the physical heights `0` and `1` and on the tails.
Apply the closed-submanifold tube and slice construction to the extended surface and the velocity
extension of §2.5 to its compact moving core; choose its ambient compact support away from the
fixed hyperplane neighbourhoods and extend the field by zero there. Apply the finite-dimensional
flow results of DifferentialGeometry §§3.2, 3.3 and 3.5 in boundaryless `ℝ⁴`, prove finite-band
confinement and construct the smooth inverse evolution. Uniqueness fixes the open hyperplane
neighbourhoods and shows that forward and inverse evolution preserve the closed slab; restrict the
jointly smooth total maps to the product boundary model of the slab to obtain an actual
`TauCeti.Diffeotopy` (its generic spatial model with corners allows this model), and prove that it
realizes the original isotopy and fixes the marked collars. For isotopies between product-collared
surfaces, straighten relative to their endpoint collar germs and fixed marked boundary; prove the
relative-family version, and compare boundary-fixed isotopy with the fixed-collar equivalence,
keeping the choices and their comparison isotopies.

*Needs:* §§2.5, 3.1; DifferentialGeometry §§3.2, 3.3, 3.5; GeometricTopology Layer 1 (tubular
neighbourhoods); Tau Ceti `TauCeti.Diffeotopy`.

### 3.3 The affine chart

Construct the category of compact surfaces in `ℝ³ × [0, 1]` by affine-chart restriction of
§§3.1–3.2, supplying the point at infinity, the chart and the avoidance of its cylinder, and prove
that pullback preserves embeddings, boundary identifications, collars, isotopies, identities and
gluing, keeping these chart data under composition. Identify the round `S³` with `{(v, w) ∈ ℝ³ × ℝ :
‖v‖² + w² = 1}` in the standard coordinate order and fix the point at infinity `p = (0, 0, 0, 1)`.
Use the chart `φ(v, w) = v/(1 − w)`, with inverse `y ↦ (2y/(1 + ‖y‖²), (‖y‖² − 1)/(1 + ‖y‖²))`;
prove that the denominators are nonzero on the specified domains and construct the restricted smooth
diffeomorphism. Compare it with Mathlib's `stereographic'` through its actual orthonormal-coordinate
identification: the comparison is `1/2` times an orthogonal map `U` (Mathlib's `stereographic` has
numerator `2`); construct `U` from the chosen bases and track its determinant, whose sign the
positive scale does not fix. Prove the restricted smoothness and inverse laws.

Orient `S³` outward-normal-first in standard oriented `ℝ⁴`, and `ℝ³` by its standard basis. Prove
that the chart preserves orientation: at the south pole the tangent basis `(e₀, e₁, e₂)` is
positive and the derivative is `1/2` times the identity; extend the sign over the connected domain.
Transport link and surface orientations through this chart. Fix this point and chart for the
category. All surface traces avoid the infinity cylinder, and the chosen ambient comparison
isotopies fix a neighbourhood of it, so that their restrictions are actual affine ambient
diffeotopies. Using the relative velocity extension of §2.5, prove that a compact surface-isotopy
trace avoiding the cylinder admits such a witness, with the boundary and collar conditions.

*Needs:* §§2.5, 3.1–3.2; Mathlib `stereographic'`, `EuclideanSpace`, `Metric.sphere`;
DifferentialGeometry Layer 2.

**Checks.**
- The inverse lands on the sphere: `‖2y‖² + (‖y‖² − 1)² = (1 + ‖y‖²)²`, and `φ` of it is `(2y/(1 +
  ‖y‖²)) / (2/(1 + ‖y‖²)) = y`. At the south pole `(0, 0, 0, −1)` the chart is `v ↦ v/2` to first
  order, so its derivative is `½·id`. The chart `v/(1 + w)` would instead send the south pole to
  infinity.

### 3.4 Local events and movies

A *local event* is a first, second or third Reidemeister move, a birth, a death or a saddle in a
specified changing disc. Two local events are *distant* when their actual changing discs are
disjoint, each modification is the identity outside its own disc, and the other disc lies in that
unchanged exterior before and after the event; the common exterior and boundary identifications
are kept. Construct finite movies on the plane-diagram adapter of §2.1, from actual planar
isotopies and these local events, with explicit source and target diagrams, orientations, boundary
markings and composition. Birth and death events specify the actual complementary region and local
disc, and the crossing-free bits of the plane adapter have the counterclockwise meaning of the
conventions; use the placement-sensitive translation of native circle constructors of §2.3 and the
move dictionary of §2.9, keeping the unaffected and changed component incidences. Construct the
realization of movies as link cobordisms (§3.1).

*Needs:* §§2.1–2.3, 2.9, 3.1.

### Examples

- The product cobordism over the unknot (the identity), the saddle movie from the unknot to the
  two-component unlink, and the movie birth then death, realized as a sphere in `ℝ³ × [0, 1]`.

### Dependencies

Layer 2 (§§2.1–2.3, 2.5–2.6, 2.9). GeometricTopology Layer 1; DifferentialGeometry Layer 2,
§§3.2, 3.3, 3.5 and Layer 5. Tau Ceti: smooth embeddings and links, diffeotopies, knot cobordisms.
Mathlib: the stereographic projection, Euclidean spaces and spheres.

## Downstream consumers

- [KhovanovHomology](../KhovanovHomology/README.md) builds its complexes on Layer 1 throughout,
  uses §2.2 for the linking count, §§2.6, 2.8 and 2.9 for invariance under smooth ambient isotopy,
  §2.7 for torus links, §2.10 for the connected-sum isomorphism, and §§2.4–2.6 and Layer 3 for its
  movie presentation and cobordism maps.
- [KnottedSurfaceMovies](../KnottedSurfaceMovies/README.md) uses the open models of §§1.5–1.6, the
  plane realizations and orientations of §§2.1–2.2, the general-position floor, ambient extension
  and one-parameter normal forms of §§2.4–2.6, and the cobordisms, affine chart and movies of
  §§3.1, 3.3 and 3.4, and carries them to thickened surfaces.
- [Foams](../Foams/README.md) uses the finite planar calculus of §§1.6 and 1.8, and the plane
  realizations, complement and boundary-orientation dictionaries, controlled smoothing and relative
  extension of §§2.1, 2.2 and 2.5.
- [DiagrammaticCoherence](../DiagrammaticCoherence/README.md) uses the relative general-position
  floor, the relative ambient extension and the labelled smooth projection and Reidemeister
  comparison of §§2.4–2.6, and the polygonal–smooth comparison of §2.1.
- [EquivariantGlNLinkHomology](../EquivariantGlNLinkHomology/README.md) uses the open models and
  local planar calculus of §§1.6 and 1.8, the planar move relation and its dictionary (§§1.9,
  2.9) and the affine chart (§3.3).
- [SurfacesInFourManifolds](../SurfacesInFourManifolds/README.md) identifies its neat surfaces in
  `S³ × [0, 1]` with the link cobordisms of §3.1 and uses the collars, affine chart and movies of
  §§3.2–3.4.

## Scope and ownership

**This roadmap owns** the theory of classical link diagrams built on the Tau Ceti floor listed
below that does not depend on a link invariant: move words, component bijections and based moves
(§§1.3–1.4); the disc/band models, PL disc models, partial resolution and local planar calculus
(§§1.6–1.8); the planar move relation (§1.9); plane realizations, complement regions, faces and
orientation dictionaries, the orientation bits of crossing-free circles, the relative
general-position floor, relative ambient extension, the relative labelled Reidemeister theorem,
geometric braid closures, reparametrization of circles, the dictionary between native, geometric
and plane moves, and based connected sums of codes (Layer 2); and the carrier of collared link
cobordisms in `S³ × [0, 1]` and `ℝ³ × [0, 1]`, collar straightening and cylindrical ends, the
affine chart, and local events and movies of plane diagrams with their realization as cobordisms
(Layer 3).

**Already in the library and used by name.** Tau Ceti has, and this roadmap consumes without
planning again: oriented PD-codes, planarity through the Euler characteristic and its
chord-diagram criterion, Reidemeister moves and equivalence with the planarity of every generator,
components and crossing-free labellings, resolution circles with their count and transports,
marks, the adjacent-state analysis and the merge-or-split theorem for planar codes, and vertex
resolution (§§1.1–1.2, 1.5, 1.7, 1.9); smooth links and their ambient isotopy, diffeotopies,
reparametrization of smooth embeddings, the Morse–Sard theorem, filled hulls, braid closures,
disjoint union and reconnection of codes (Layer 2); and collared knot cobordisms (§3.1). The exact
declarations are listed under the supplier contracts.

**Owned elsewhere.**

- [GeometricTopology](../GeometricTopology/README.md) owns the geometric link and diagram carriers
  and presentation definitions, Reidemeister's theorem (§4.2), braid closures (§4.2.3), and
  collars, tubes and gluing (Layer 1). Layer 2 here is the finite-labelled, relative extension of
  its geometric-to-diagram comparison: its inputs from GeometricTopology are the carrier and
  presentation definitions, and the additional labelled, relative and actual-plane comparisons are
  built here. GeometricTopology Layer 6 states concordance; the general collared link cobordisms
  are §3.1's.
- [DifferentialGeometry](../DifferentialGeometry/README.md) owns manifold, pullback and product
  orientations (Layer 2), boundary orientation (Layer 5) and flows (§§3.2, 3.3, 3.5); the link,
  surface and chart sign comparisons are built here.
- [ConformalMapping](../../Completed/ConformalMapping/README.md) owns Jordan separation and the
  filled-hull topology (Layer 5); the finite polygonal and native-face adapters are §2.2's.
- [KhovanovHomology](../KhovanovHomology/README.md) owns Khovanov homology and every construction
  that uses it, including the diagram linking count of its §5.5 and the crossing number of its
  §6.5; it also owns the movie presentation theorem in `ℝ³ × [0, 1]` with its numbered movie moves
  (§7.5) and the movie Euler count (§7.6).
- [KnottedSurfaceMovies](../KnottedSurfaceMovies/README.md) owns diagrams and movies on compact
  surfaces other than the plane, and the movie theorem relative to the boundary in thickened
  surfaces.

## Exact supplier contracts

### From Mathlib

- *Combinatorics.* `Relation.EqvGen`, `Finset.sum`, `Matrix.det`.
- *Analysis and topology.* `EuclideanSpace`, `Metric.sphere`, `stereographic'`, `ContDiffBump`,
  `dense_iInter_of_isOpen` (Baire: a countable intersection of dense open sets is dense).

### From Tau Ceti

- *PD-codes.* `TauCeti.PDCode`, `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar` (Euler
  characteristic of the ribbon graph), `TauCeti.PDCode.face`, `TauCeti.PDCode.toPermutationTriple`,
  `TauCeti.PDCode.nonempty_spanningTreeContraction`,
  `TauCeti.PDCode.isPlanar_iff_isNoncrossingMatching`, `TauCeti.PDCode.isPlanar_disjointUnion`,
  `TauCeti.PDCode.smoothingTurn`, `TauCeti.PDCode.smoothingChoice`, `TauCeti.PDCode.statePerm`,
  `TauCeti.PDCode.stateLoopCount`, `TauCeti.OrientedPDCode.crossingSign`,
  `TauCeti.OrientedPDCode.disjointUnion`, `TauCeti.OrientedPDCode.reconnect`,
  `TauCeti.OrientedPDCode.adjoinCircle`, `TauCeti.OrientedPDCode.unlink`,
  `TauCeti.OrientedPDCode.seifertState`, `TauCeti.rightHandedTrefoilPDCode`.
- *Reidemeister moves.* `TauCeti.OrientedPDCode.IsReidemeisterMove`,
  `TauCeti.OrientedPDCode.ReidemeisterEquiv`, the constructors
  `TauCeti.OrientedPDCode.reidemeisterOne`, `TauCeti.OrientedPDCode.adjoinKink`,
  `TauCeti.OrientedPDCode.insertClasp`, `TauCeti.OrientedPDCode.insertCircleClasp`,
  `TauCeti.OrientedPDCode.adjoinTwoCircleClasp`, `TauCeti.OrientedPDCode.reidemeisterThree`,
  `TauCeti.PDCode.HasReidemeisterThreeTriangle`, and the planarity lemmas
  `TauCeti.PDCode.isPlanar_relabel`, `TauCeti.PDCode.isPlanar_rotateCrossing`,
  `TauCeti.PDCode.isPlanar_reidemeisterOne`, `TauCeti.PDCode.isPlanar_adjoinKink_iff`,
  `TauCeti.PDCode.isPlanar_insertClasp_iff_face_eq_or_not_mem_orbit`,
  `TauCeti.PDCode.isPlanar_insertCircleClasp_iff`, `TauCeti.PDCode.isPlanar_adjoinTwoCircleClasp`,
  `TauCeti.PDCode.isPlanar_reidemeisterThree_iff`,
  `TauCeti.PDCode.faceCount_insertClasp_of_face_ne`,
  `TauCeti.PDCode.not_isPlanar_insertClasp_of_face_ne`.
- *Circles, components and marks.* `TauCeti.PDCode.CircleStep`, `TauCeti.PDCode.CrossingCircle`,
  `TauCeti.PDCode.ResolvedCircle`, `TauCeti.PDCode.crossingCircleEquiv`,
  `TauCeti.PDCode.isPerfectMatching_stateCycleReversal`,
  `TauCeti.PDCode.two_mul_card_crossingCircle`, `TauCeti.PDCode.card_resolvedCircle`,
  `TauCeti.PDCode.one_le_card_resolvedCircle`, `TauCeti.PDCode.SmoothingEquiv` with `.refl`,
  `.symm`, `.trans`, `.resolvedCircleCongr`, `.relabel`, `.rotateCrossing`, `.mirror`,
  `.crossinglessPerm`, `TauCeti.PDCode.ResolutionEquiv`,
  `TauCeti.PDCode.disjointUnionResolvedCircleEquiv`, `TauCeti.PDCode.circlesAt`,
  `TauCeti.PDCode.card_circlesAt_eq_two_iff`, `TauCeti.PDCode.unchangedCircleEquiv`,
  `TauCeti.PDCode.saddleResolvedCircleMap`,
  `TauCeti.PDCode.card_circlesAt_add_card_circlesAt_le_three`,
  `TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`,
  `TauCeti.PDCode.IsPlanar.card_false_add_stateLoopCount_mod_two_eq`,
  `TauCeti.PDCode.resolveCrossing`, `TauCeti.PDCode.detachedCircleCount`,
  `TauCeti.PDCode.IsPlanar.resolveCrossing`, `TauCeti.PDCode.resolveCrossingResolvedCircleEquiv`,
  `TauCeti.OrientedPDCode.Component`, `TauCeti.OrientedPDCode.card_component`,
  `TauCeti.OrientedPDCode.componentPermOutgoing`, `TauCeti.OrientedPDCode.componentEquiv`,
  `TauCeti.OrientedPDCode.relabelComponentEquiv`, `TauCeti.OrientedPDCode.mirrorComponentEquiv`,
  `TauCeti.OrientedPDCode.CrossinglessLabeling`, `TauCeti.PDCode.Mark`, `TauCeti.PDCode.Mark.onArc`,
  `TauCeti.PDCode.Mark.onCircle`, `TauCeti.PDCode.Mark.resolvedCircle`,
  `TauCeti.PDCode.SmoothingEquiv.markCongr`.
- *Braids, smooth links and geometry.* `TauCeti.BraidWord`, `TauCeti.BraidWord.closure`,
  `TauCeti.BraidWord.closure_nil`, `TauCeti.SmoothLinkEmbedding`,
  `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`, `TauCeti.SmoothEmbedding`,
  `TauCeti.SmoothEmbedding.compDiffeomorph`, `TauCeti.KnotCobordism` (a connected orientable
  surface in `Sⁿ × ℝ`, compact over the slab, with cylindrical ends over the images of two knots),
  `TauCeti.Diffeotopy`, `TauCeti.interior_image_criticalPoints_eq_empty` (Morse–Sard on
  finite-dimensional charts), `TauCeti.filledHull`.

### From TauCetiRoadmap.GeometricTopology

Layer 1 (§§1.1, 1.3 and 1.5: collars, gluing along the boundary, tubular neighbourhoods) and Layer 4
(§4.2: diagrams, their realization as links and Reidemeister's theorem; §4.2.3: braid closures).
They are consumed in §§2.1, 2.4–2.5 and 3.1–3.2 (Layer 1) and in §§2.1, 2.6, 2.7 and 2.9
(Layer 4).

### From TauCetiRoadmap.DifferentialGeometry

Layer 2 (orientations of manifolds, pullbacks and products), §§3.2, 3.3 and 3.5 (maximal flows,
completeness and time-dependent flows in finite dimensions) and Layer 5 (boundary orientation),
consumed in §§2.4–2.5 and 3.1–3.3.

### From TauCetiRoadmap.ConformalMapping

Layer 5 (Jordan separation and filled hulls of Jordan curves), consumed in §2.2.

## References

- M. Golubitsky and V. Guillemin,
  [Stable Mappings and Their Singularities](https://doi.org/10.1007/978-1-4615-7904-5),
  §II.4, Theorem 4.13, for multijet transversality; the relative finite-parameter, fixed-collar and
  collision-stratum adapters are §2.4's.
- M. W. Hirsch, [Differential Topology](https://doi.org/10.1007/978-1-4684-9449-5),
  Ch. 8 §1, Theorems 1.3–1.4, for compact-submanifold isotopy extension; the finite-family support
  and the collar and slab adapters are §§2.5 and 3.2.
- W. B. R. Lickorish, *An Introduction to Knot Theory*, Ch. 1, for the PL Reidemeister theorem; its
  smooth, labelled, relative comparison is §2.6.
- M. Jacobsson, [An invariant of link cobordisms from Khovanov
  homology](https://arxiv.org/abs/math/0206303), Algebr. Geom. Topol. 4 (2004), 1211–1251, for the
  `(link, time)` slice convention translated in Convention 2.
