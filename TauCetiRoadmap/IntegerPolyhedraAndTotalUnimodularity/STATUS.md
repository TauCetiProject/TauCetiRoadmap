<!--tauceti-status:v1 {"roadmap":"IntegerPolyhedraAndTotalUnimodularity","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 the equality form for full-row-rank matrices over realFibre, and 2.3 Ghouila-Houri's signing characterisation","state":"partial"},{"id":"Layer 3","remaining":"3.1 total unimodularity with at most one 1 and one -1 per column, then 3.2 bipartite incidence matrices","state":"untouched"},{"id":"Layer 4","remaining":"the bipartite matching and perfect matching polytopes, after 3.2","state":"untouched"}],"readme_sha":"9ef01981283e792128fce6778474bf82f25c0fad6821f6fe10578426a73196cf","roadmap":"IntegerPolyhedraAndTotalUnimodularity","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: IntegerPolyhedraAndTotalUnimodularity

This file documents the status of the IntegerPolyhedraAndTotalUnimodularity roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the vertex criterion, integrality of vertices and integral optima are all proved. In Layer 2, the Hoffman–Kruskal theorem is proved, but the equality form and Ghouila-Houri's characterisation are not. Nothing has landed yet for the classes of totally unimodular matrices (Layer 3) or the bipartite matching polytopes (Layer 4).

### Named results

- **The Hoffman–Kruskal theorem** — an integer matrix `A` is totally unimodular if and only if, for every integer vector `b`, every vertex of `{x | x ≥ 0, A x ≤ b}` is integral. It is proved in the roadmap's vertex form ([`Matrix.isTotallyUnimodular_iff_forall_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/HoffmanKruskal.html#Matrix.isTotallyUnimodular_iff_forall_extremePoints), TauCeti#53877).
- **Integrality of vertices** — if `A` is totally unimodular and `b` is integral, every vertex of `{x | A x ≤ b}` has integer coordinates ([`Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.html#Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints)). The same holds with the constraints `x ≥ 0` added ([`Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/HoffmanKruskal.html#Matrix.IsTotallyUnimodular.integral_of_mem_extremePoints_nonneg)).
- **Integral optima** — for such `A` and `b`, a linear function that attains its maximum on `{x | A x ≤ b}` also attains it at an integer point. Attainment is a hypothesis, as the roadmap intends, not a conclusion ([`Matrix.IsTotallyUnimodular.exists_integral_isMaxOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.html#Matrix.IsTotallyUnimodular.exists_integral_isMaxOn)).
- **The vertex criterion** — a feasible point of `{x | A x ≤ b}` is a vertex exactly when the rows tight there annihilate no nonzero direction ([`Matrix.mem_extremePoints_iff_forall_tight`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/IntegralVertex.html#Matrix.mem_extremePoints_iff_forall_tight)).

### Notable definitions and infrastructure

- **Vertices of the nonnegative polyhedron** — a feasible `x ≥ 0` is a vertex exactly when the tight rows, together with its zero coordinates, annihilate no nonzero direction ([`Matrix.mem_extremePoints_nonneg_iff_forall_tight`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/HoffmanKruskal.html#Matrix.mem_extremePoints_nonneg_iff_forall_tight)). A companion result builds a vertex on the columns of any nonsingular minor ([`Matrix.mem_extremePoints_nonneg_of_isUnit_det_submatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Polyhedron/HoffmanKruskal.html#Matrix.mem_extremePoints_nonneg_of_isUnit_det_submatrix)). This is the construction the routes of the equality form and the converse of Hoffman–Kruskal rely on.
- **Unit minors** — a nonsingular square submatrix of a totally unimodular matrix has determinant `±1` ([`Matrix.IsTotallyUnimodular.isUnit_det_submatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/TotallyUnimodular.html#Matrix.IsTotallyUnimodular.isUnit_det_submatrix)). This is the adjugate step that turns a tight square system into an integer solution.

### Roadmap coverage

Layer 1 is done (1.1, 1.2 and 1.3). Layer 2 is partial: 2.2, the Hoffman–Kruskal theorem, is proved, while 2.1 (the equality form over `realFibre` for matrices of full row rank) and 2.3 (Ghouila-Houri) are not established. Layers 3 and 4 are untouched: neither the column-sign class, nor the incidence-matrix characterisation of bipartite graphs, nor the matching and perfect matching polytopes has landed.

## The frontier

- **Ghouila-Houri's characterisation (2.3)** — both directions remain. The only roadmap prerequisite was integrality of vertices, which is now proved. The "only if" direction also needs total unimodularity of the stacked constraint matrix built from `Mᵀ`, `−Mᵀ` and unit rows.
- **At most one `1` and one `−1` per column (3.1)** — the determinant induction is entirely open. It depends only on Mathlib and unblocks everything after it.
- **Bipartite incidence matrices (3.2)** — the parity argument on a shortest odd closed walk remains. It waits on 3.1.
- **The equality form (2.1)** — `forall_det_mem_iff_forall_extremePoints_realFibre` is not stated yet. The pre-existing integral-basic-solution lemma [`Matrix.exists_natCast_mulVec_eq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NonnegSolution.html#Matrix.exists_natCast_mulVec_eq_of_nonneg) may cover part of the "only if" direction. Whether it does is not established here.
- **Matching and perfect matching polytopes (4.1, 4.2)** — both remain. They need 3.2. The integrality input they use, 1.2, is already in place.
