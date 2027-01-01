<!--tauceti-status:v1 {"roadmap":"CombinatorialConvexPolytopes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"vertex figures (§1.2): the section at a vertex is a polytope whose faces correspond to the faces through that vertex, with rank lowered by one","state":"partial"},{"id":"Layer 2","remaining":"face numbers and facets are undefined; the Euler–Poincaré relation (2.1) comes first","state":"untouched"},{"id":"Layer 3","remaining":"simplicial and simple polytopes are undefined; faces of simplicial polytopes (3.1) is the first target","state":"untouched"}],"readme_sha":"84f9ce585eacf7237062d2d6cd10d738c975cf892d0018c762e439fd57dda6bf","roadmap":"CombinatorialConvexPolytopes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: CombinatorialConvexPolytopes

This file documents the status of the CombinatorialConvexPolytopes roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for vertex figures. Convex polytopes, their faces, and the graded face lattice with the diamond property are all in place. Layers 2 and 3 (the Euler relation, angles, three-dimensional bounds, simplicial and simple polytopes, the upper bound theorem) have not begun.

### Named results

- **The diamond property** — if two nested faces of a convex polytope in a finite-dimensional space differ in rank by two, exactly two faces lie strictly between them ([`Set.IsConvexPolytope.ncard_Ioo_eq_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/FaceLattice.html#Set.IsConvexPolytope.ncard_Ioo_eq_two)); equivalently, the face lattice is [thin](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/FaceLattice.html#Set.IsConvexPolytope.isThin_face).
- **The face lattice is graded by rank** — the faces of a polytope carry a grading by rank with the empty face in grade zero, and a cover raises the rank by exactly one ([`Set.IsConvexPolytope.gradeMinOrderFace`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/FaceLattice.html#Set.IsConvexPolytope.gradeMinOrderFace), [`Set.IsConvexPolytope.faceRank_eq_add_one_of_covBy`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/FaceLattice.html#Set.IsConvexPolytope.faceRank_eq_add_one_of_covBy)).
- **A ridge lies in exactly two facets** — in a convex polyhedron with finite-dimensional affine hull, a nonempty face of codimension two is contained in exactly two facets ([`IsExposed.ncard_setOf_facet_containing_eq_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/Face/Ridge.html#IsExposed.ncard_setOf_facet_containing_eq_two)). This is what the diamond property is proved from, and in dimension three it is the fact that every edge lies on two facets.
- **Faces are spanned by their vertices** — a face of a polytope, and more generally any convex extreme subset, is the convex hull of the vertices of the polytope it contains ([`Set.IsConvexPolytope.convexHull_inter_extremePoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/Basic.html#Set.IsConvexPolytope.convexHull_inter_extremePoints)).
- **Polytopes are bounded polyhedra** — in a finite-dimensional real normed space the convex polytopes are exactly the bounded convex polyhedra ([`Set.isConvexPolytope_iff_isConvexPolyhedron_and_isBounded`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/Basic.html#Set.isConvexPolytope_iff_isConvexPolyhedron_and_isBounded)).

### Notable definitions and infrastructure

- **Convex polytopes** ([`Set.IsConvexPolytope`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/Defs.html#Set.IsConvexPolytope)), the convex hull of a finite set, with the empty set included. They are shown to agree with Mathlib's polytopes of a convex space and to contain the lattice polytopes, so later layers can be stated once for all of these.
- **Faces and their rank** ([`Set.Face`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Exposed/Face.html#Set.Face), [`Set.faceRank`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Exposed/Face.html#Set.faceRank)) are defined for any set, as its exposed subsets ordered by inclusion, with intersection as meet. This grading is the one the roadmap's Eulerian statement 2.2 asks for.
- **Lower intervals are face lattices** ([`TauCeti.IsConvexPolyhedron.iicOrderIsoFace`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/Face/Lattice.html#TauCeti.IsConvexPolyhedron.iicOrderIsoFace)): the faces of a polyhedron lying inside a face `F` are the face lattice of `F`. This is the induction step the Euler and Eulerian arguments need for intervals `[∅, F]`.

### Roadmap coverage

Layer 1 is partial. §1.1 is done as a collection of separate lemmas rather than the single packaged `faces_spec`: a polytope is a compact polyhedron with finitely many vertices and faces, exposed points are vertices, faces are polytopes spanned by their vertices, and a face of a face is a face through the existing polyhedron lemma `IsExposed.trans_of_isConvexPolyhedron`. §1.3 is done. §1.2, vertex figures, is absent: the tree index has nothing for it. Layers 2 and 3 are untouched. The tree index has no face numbers, facet predicate, Euler–Poincaré relation for polytopes, polygon angle sum, Descartes' theorem, simplicial or simple polytopes, `h`-vectors, polytope shellings, cyclic polytopes or upper bound theorem.

## The frontier

- **Vertex figures (§1.2)** — all of it remains: the hyperplane section at a vertex is a polytope whose faces correspond to the faces through that vertex, with the rank lowered by one. The diamond property no longer needs it, but 2.2, the dual bound in 2.3, 3.3 and 3.6 still do.
- **Faces of simplicial polytopes (§3.1)** — its prerequisites in Layer 1 and the facet theory of polyhedra are now available. What remains is the definition of a simplicial polytope and the statement that every proper face is a simplex whose vertex subsets span faces of the right rank.
- **Face numbers and the Euler–Poincaré relation (§2.1)** — the count of faces by dimension and the facet predicate are not yet defined. The relation is to be transported from RandomTessellations §1.3. Its `k`-faces exist ([`TauCeti.faces`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Tessellation/Basic.html#TauCeti.faces)), but a search of the tree index finds no Euler relation for polytopes there yet, so this waits on that supplier or on a direct proof.
- **The face lattice is Eulerian (§2.2)** — Tau Ceti has [`TauCeti.IsEulerian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/EulerianPoset.html#TauCeti.IsEulerian) and [Dehn–Sommerville for Eulerian posets](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/DehnSommerville.html#TauCeti.IsEulerian.dehn_sommerville), and the face lattice now has the grading they require. The proof still needs §2.1 and vertex figures.
- **Face-number bounds for 3-polytopes (§2.3)** — "each edge lies in exactly two facets" is now available through the ridge theorem. The bounds still need §2.1 and the notions of simplicial and simple polytopes.
