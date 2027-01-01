<!--tauceti-status:v1 {"roadmap":"IntegerPolyhedraAndTotalUnimodularity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"9ef01981283e792128fce6778474bf82f25c0fad6821f6fe10578426a73196cf","roadmap":"IntegerPolyhedraAndTotalUnimodularity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: IntegerPolyhedraAndTotalUnimodularity

This file documents the status of the IntegerPolyhedraAndTotalUnimodularity roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target of the roadmap is now proved, so all four layers are done. That covers integrality of vertices, the three characterisations of total unimodularity (the equality form, Hoffman–Kruskal and Ghouila-Houri), the classes of totally unimodular matrices with the bipartite incidence characterisation, and both bipartite matching polytopes.

### Named results

- **The Hoffman–Kruskal theorem** — an integer matrix `A` is totally unimodular if and only if, for every integer vector `b`, every vertex of `{x | x ≥ 0, A x ≤ b}` is integral ([`Matrix.isTotallyUnimodular_iff_forall_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/HoffmanKruskal.html#Matrix.isTotallyUnimodular_iff_forall_extremePoints)).
- **The equality form of Veinott and Dantzig** — an integer matrix with `r` rows and real rank `r` has all its `r × r` minors in `{0, 1, −1}` exactly when, for every integral `b`, every vertex of `{x ≥ 0 | A x = b}` is integral ([`Matrix.forall_det_mem_iff_forall_extremePoints_partitionPolyhedron`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/Unimodular.html#Matrix.forall_det_mem_iff_forall_extremePoints_partitionPolyhedron)). It is stated over the library's existing partition polyhedron, which is the same set as the roadmap's `realFibre`.
- **Ghouila-Houri's characterisation** — an integer matrix, with arbitrary index sets, is totally unimodular exactly when every finite set of rows can be signed so that the signed row sum has entries in `{0, 1, −1}` ([`Matrix.isTotallyUnimodular_iff_forall_finset_signs`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/GhouilaHouri.html#Matrix.isTotallyUnimodular_iff_forall_finset_signs)).
- **Bipartite graphs and their incidence matrices** — a simple graph, on any vertex type, is bipartite exactly when its incidence matrix over `ℤ` is totally unimodular ([`SimpleGraph.isTotallyUnimodular_incMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IncMatrix/TotallyUnimodular.html#SimpleGraph.isTotallyUnimodular_incMatrix_iff)).
- **The bipartite matching and perfect matching polytopes** — for a finite bipartite graph, the nonnegative edge vectors with sum at most `1` at each vertex form the convex hull of the matchings ([`SimpleGraph.IsBipartite.setOf_incMatrix_le_one_eq_convexHull`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polytope.html#SimpleGraph.IsBipartite.setOf_incMatrix_le_one_eq_convexHull)). Those with sum exactly `1` form the convex hull of the perfect matchings ([`SimpleGraph.IsBipartite.setOf_incMatrix_eq_one_eq_convexHull`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polytope.html#SimpleGraph.IsBipartite.setOf_incMatrix_eq_one_eq_convexHull)).

### Notable definitions and infrastructure

- **Integrality of vertices** — if `A` is totally unimodular and `b` is integral, every vertex of `{x | A x ≤ b}` is integral ([`Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.html#Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints)), and a linear function that attains its maximum there also attains it at an integer point. All the "only if" directions in Layer 2 rest on this.
- **The vertex criterion** — a feasible point of `{x | A x ≤ b}` is a vertex exactly when the rows tight there annihilate no nonzero direction ([`Matrix.mem_extremePoints_iff_forall_tight`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.html#Matrix.mem_extremePoints_iff_forall_tight)). Its specialisation to `{x ≥ 0 | A x = b}` says a point is a vertex exactly when no nonzero kernel vector of `A` vanishes on its zero coordinates ([`Matrix.mem_extremePoints_partitionPolyhedron_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/Unimodular.html#Matrix.mem_extremePoints_partitionPolyhedron_iff)). Every converse in Layer 2 builds a vertex on a nonsingular minor using these.
- **Signed incidence matrices** — a matrix with at most one `1` and at most one `−1` in each column, and zeros elsewhere, is totally unimodular ([`Matrix.isTotallyUnimodular_of_col_eq_indicator_sub_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyUnimodular.html#Matrix.isTotallyUnimodular_of_col_eq_indicator_sub_indicator)). This is target 3.1, and the interval matrices of the Layer 3 Example are covered as well.

### Roadmap coverage

All four layers are done. Layer 1 (1.1–1.3) is done. Layer 2 is done: 2.1, the equality form, is now proved, alongside 2.2 (Hoffman–Kruskal) and 2.3 (Ghouila-Houri). Layer 3 is done: 3.1 is the signed-incidence theorem and 3.2 the bipartite characterisation. Layer 4 is done with both 4.1 and 4.2. The one departure from the roadmap is that 2.1 is stated over the existing partition polyhedron rather than a verbatim copy of `realFibre`. The two define the same set, so the target is met.

## The frontier

- **No roadmap targets remain.** Every numbered target in Layers 1–4 is proved.
- **The directed-multigraph Example of Layer 3** — this is an illustration, not a target. It asks for total unimodularity of the vertex–arrow incidence matrix of an arrow family `Q : V → V → Type*`, loops included. 3.1 supplies the content. A search of the library found the oriented incidence matrix of a simple graph ([`SimpleGraph.isTotallyUnimodular_orientedIncMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IncMatrix/Oriented.html#SimpleGraph.isTotallyUnimodular_orientedIncMatrix)) but no statement for arrow families.
- **The `(I A)` Example of Layer 2** — also an illustration. Applying the equality form to `(I A)` would show that `A` is totally unimodular exactly when every vertex of `{(s, x) ≥ 0 | s + A x = b}` is integral. No such corollary was found in the library.
