# Progress log: UnimodularTriangulationsAndKnudsenMumfordWaterman

An append-only record of what landed on the UnimodularTriangulationsAndKnudsenMumfordWaterman roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b2a17a67faf3c89e7b8887d6e403fb549bdff10a","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16649"],"roadmap":"UnimodularTriangulationsAndKnudsenMumfordWaterman","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## UnimodularTriangulationsAndKnudsenMumfordWaterman: 2026-12-18 to 2026-12-19 (`b2a17a6` to `9c8134d`)

The one contribution in this window proves that the index of a face of a lattice simplex divides the index of the simplex ([`latticeIndex_dvd_of_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.latticeIndex_dvd_of_subset)), milestone 1.2 of the roadmap (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16649). The statement takes an affinely independent set of lattice points and any subset of it. Index reduction and the gluing of canonical triangulations both use it to control the indices of lower-dimensional faces.

The proof follows the roadmap's route. The edge lattice of the face is the part of the simplex's edge lattice that is parallel to the face ([`edgeLattice_inf_directionLattice_of_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/LatticeIndex.html#Submodule.edgeLattice_inf_directionLattice_of_subset)), and a group-theoretic divisibility of relative indices finishes it ([`Subgroup.relIndex_dvd_of_le_right`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Index/Basic.html#Subgroup.relIndex_dvd_of_le_right)). Along the way the edge lattice is identified with the integer vector span of the points, and the vector span of a finite set is described by weights summing to zero.
