<!--tauceti-status:v1 {"roadmap":"UnimodularTriangulationsAndKnudsenMumfordWaterman","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: the range of a toric integral lattice is an IsFullLattice; the latticePoints/coe_latticePoints vocabulary of 1.3","state":"partial"},{"id":"Layer 2","remaining":"2.1 regular refinements; 2.3 lattice polygons (needs a unimodularity predicate for triangulations)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"eba9e229e1d4308e301fb38f29d6885fe9d4ce3323fa6a2ec62cd1ad497655f6","roadmap":"UnimodularTriangulationsAndKnudsenMumfordWaterman","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: UnimodularTriangulationsAndKnudsenMumfordWaterman

This file documents the status of the UnimodularTriangulationsAndKnudsenMumfordWaterman roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are mostly there: the index of a lattice simplex, the unimodularity of empty triangles, divisibility of face indices and the existence of full regular triangulations are all proved. Regular refinements, lattice polygons and the integral-lattice bridge are still open. Canonical triangulations of dilations (Layer 3) and index reduction with the Knudsen–Mumford–Waterman theorem itself (Layer 4) have not begun.

### Named results

- **Empty triangles are unimodular** — a set of at most three points whose convex hull meets the lattice only in those points has index one, in every dimension and without assuming affine independence ([`latticeIndex_eq_one_of_card_le_three`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/EmptyLatticeSimplex.html#Submodule.latticeIndex_eq_one_of_card_le_three)).
- **The index of a face divides the index of the simplex** — for an affinely independent set of lattice points, every subset has index dividing that of the whole set ([`latticeIndex_dvd_of_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.latticeIndex_dvd_of_subset)).
- **Full regular triangulations** — every lattice polytope has a regular lattice triangulation whose vertices are exactly its lattice points, proved over any Archimedean ordered field ([`exists_isRegular_vertices_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Triangulation/Lattice.html#Submodule.IsLatticePolytope.exists_isRegular_vertices_eq)).
- **The index in coordinates** — on the standard lattice of `ι → ℝ`, the index is the relative index of the corresponding groups of integer vectors, computed in `ι → ℤ` ([`latticeIndex_span_int_basisFun`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.latticeIndex_span_int_basisFun)).

### Notable definitions and infrastructure

- **The index of a lattice simplex** ([`latticeIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.latticeIndex)) is the relative index of the edge lattice in the direction lattice, so a lower-dimensional simplex is measured in its own lattice. It transports along injective maps ([`latticeIndex_eq_relIndex_of_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.latticeIndex_eq_relIndex_of_injective)).
- **Lattice triangulations** ([`IsLatticeTriangulation`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Triangulation/Lattice.html#Submodule.IsLatticeTriangulation)) are built on Mathlib's geometric simplicial complexes, together with [`IsLatticePolytope`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Polytope/Lattice.html#Submodule.IsLatticePolytope). Both are preserved by suitable affine images, which is what the reduction to full-dimensional polytopes in 4.4 needs.
- **Regular complexes** ([`IsRegular`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SimplicialComplex/Regular.html#Geometry.SimplicialComplex.IsRegular)) come with a lower-faces construction from heights ([`ofHeights`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SimplicialComplex/Regular.html#Geometry.SimplicialComplex.ofHeights)). That construction is the natural tool for the height arguments in 2.1, 3.1 and 4.1.

### Roadmap coverage

Layer 1 is done except for 1.4. In 1.4 the toric library shows that the range of an integral lattice is a `ℤ`-lattice in Mathlib's discrete sense ([`isZLattice`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.html#TauCeti.Toric.IsIntegralLattice.isZLattice)), but the roadmap's `IsFullLattice` statement does not appear. 1.3 holds in substance through the coordinate index formula, but its `latticePoints`/`intCoe` vocabulary is not introduced. Layer 2 is partial: full regular triangulations (2.2) are done, while regular refinements (2.1) and lattice polygons (2.3) are not found, and neither is a unimodularity predicate for triangulations. Layers 3 and 4 are untouched: the index holds no canonical cells, canonical refinement, integer decomposition, box points, index reduction or Knudsen–Mumford–Waterman statement.

## The frontier

- **Lattice polygons (2.3)** — both ingredients, 1.1 and 2.2, are in place. What remains is a unimodularity predicate for lattice triangulations and the short argument that every face of a full triangulation in dimension at most two is an empty simplex of at most three points.
- **Integer decomposition (3.3)** — the proof needs only index one and affine independence, so it is reachable now once a unimodularity predicate exists. It does not depend on the rest of Layer 3.
- **Integral lattices are full lattices (1.4)** — the toric library already writes the range as the `ℤ`-span of a real basis ([`range_eq_span`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.html#TauCeti.Toric.IsIntegralLattice.range_eq_span)). Only the `IsFullLattice` conclusion remains, which should follow from Mathlib's lemma that the span of a basis is a full lattice.
- **Regular refinements (2.1)** — not begun. It is the regularity engine behind 3.2, 4.1 and 4.2, so it gates everything past Layer 2.
- **Canonical triangulation of a dilated simplex (3.1)** — not begun. The Kuhn cells it copies exist in TopologicalCombinatorics ([`kuhnCells`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Cells.html#TauCeti.TopologicalCombinatorics.kuhnCells)); whether their triangulation property is proved there could not be confirmed from the index.
