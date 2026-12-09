<!--tauceti-status:v1 {"roadmap":"NonintersectingPathsAndLGV","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the path matrix and vertex-disjoint systems (1.1) and the lemma det_pathMatrix (1.2); only the simple-paths step is in","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9c7f7dc3b3dbd652562135b424f05b8225cbaa6913e658ecb57b23dc549c0c1b","roadmap":"NonintersectingPathsAndLGV","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: NonintersectingPathsAndLGV

This file documents the status of the NonintersectingPathsAndLGV roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nothing headline has landed yet. Layer 1, the Lindström–Gessel–Viennot lemma, has only the first step of its proof route, that paths in a finite path space are simple. The binomial, Catalan and flagged-tableau layers have not begun.

### Notable definitions and infrastructure

- **Paths in a finite path space are simple** — [`Quiver.Path.vertices_nodup_of_finite`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/FinitePaths.html#Quiver.Path.vertices_nodup_of_finite): when there are only finitely many paths between two vertices, each of them visits every vertex at most once, even if the quiver has directed cycles elsewhere. This is step 1 of the route to the lemma. It is what lets the lemma assume only finite path sets rather than acyclicity, and it keeps the path-swapping involution among simple paths.
- **Finiteness passes to inner segments** — [`Quiver.Path.finite_of_comp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/FinitePaths.html#Quiver.Path.finite_of_comp): if there are finitely many paths from `a` to `d`, and there are fixed paths from `a` to `b` and from `c` to `d`, then there are finitely many paths from `b` to `c`. This carries the finiteness hypothesis from a source–sink pair to the pieces of a path between them.

### Roadmap coverage

Layer 1 is partial in a narrow sense. The supporting fact behind step 1 of 1.2 is proved, but nothing else is: neither the path matrix, vertex-disjoint systems and `disjointWeight` of 1.1, nor the lemma `det_pathMatrix` of 1.2. Layer 2 (the lattice-path crossing step, total nonnegativity of the Pascal matrix and the positivity criterion for binomial minors), Layer 3 (the Gessel–Viennot Catalan determinant and the three Catalan Hankel determinants) and Layer 4 (the flagged skew tableau determinant) are untouched.

## The frontier

- **The path matrix and vertex-disjoint systems (1.1)**: define `pathMatrix`, `IsVertexDisjoint` and `disjointWeight` with their small API (nil paths at coinciding endpoints, vanishing for repeated sources or sinks) and the `n = 0` check. This needs only Mathlib.
- **The Lindström–Gessel–Viennot lemma (1.2)**: the expansion of the determinant over typed families and the sign-reversing involution of steps 2–5. The rule for choosing the intersecting pair must be the one in the README; the choice printed in Krattenthaler's survey is not an involution. Step 1 is now available. This needs 1.1.
- **The Gessel–Viennot Catalan determinant (3.1)**: this needs only Mathlib (Vandermonde and triangular determinants), so it can proceed in parallel with Layer 1. The Hankel evaluations of 3.2 follow from it and need the copied `hankelDet`.
- **The crossing step and binomial determinants (Layer 2)**: the plane lattice-path crossing argument can be proved now. Total nonnegativity of `(C(i, j))` and the positivity criterion wait on 1.2.
- **Flagged skew tableaux (4.1)**: this waits on 1.2 and the crossing step. The tableau carrier already exists in Tau Ceti.
