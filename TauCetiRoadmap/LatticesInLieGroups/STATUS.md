<!--tauceti-status:v1 {"roadmap":"LatticesInLieGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"HasFiniteCovolume, towers, products, compact kernels, proper orbit maps, the compactness criterion and the closed-orbit theorem","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the nilpotent-envelope form of Zassenhaus and the Kazhdan–Margulis theorem with its covolume lower bound","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"dbfa584579db55fc658a5b958f16df526bbdce345d84485fc1b1879809ec275e","roadmap":"LatticesInLieGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: LatticesInLieGroups

This file documents the status of the LatticesInLieGroups roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Zassenhaus neighbourhood theorem of Layer 3 is proved for every Lie group, over any nontrivially normed field. Layer 1 has the finite-index and commensurability calculus of lattices and one closed-orbit lemma, but none of its headline theorems. The Chabauty topology, Kazhdan–Margulis, Borel density and the solvable and semisimple-quotient theory of Layers 2, 4 and 5 have not begun.

### Named results

- **Zassenhaus neighbourhoods in Lie groups.** Every Lie group has a neighbourhood of the identity such that, for every discrete subgroup, the elements lying in it generate a nilpotent group. This is the first statement of §3.1. It is proved for groups that are `C¹` over `ℝ` or `ℂ` and analytic over other fields, with no linearity, connectedness or finite-dimensionality assumed ([`exists_mem_nhds_one_isNilpotent_closure_of_lieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Zassenhaus.html#ModelWithCorners.exists_mem_nhds_one_isNilpotent_closure_of_lieGroup)).
- **Covolume under finite index.** If a subgroup has finite index in a discrete subgroup, its covolume is the index times the covolume of the larger group ([`covolume_op_eq_relIndex_mul_covolume_op`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Lattice/Commensurable.html#Subgroup.covolume_op_eq_relIndex_mul_covolume_op)). A discrete subgroup containing a lattice is a lattice ([`IsLattice.of_ge`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Lattice/Commensurable.html#Subgroup.IsLattice.of_ge)).
- **Commensurable subgroups are uniform lattices together.** This gives the §1.1 statement that uniformity is a commensurability invariant ([`Commensurable.isUniformLattice_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Lattice/Commensurable.html#Subgroup.Commensurable.isUniformLattice_iff)).
- **Intersections of closed orbits.** If two subgroups have closed Baire orbits through a point, so does their intersection. This is the conclusion of Shah's Lemma 2.2 in §1.2 ([`MulAction.isClosed_orbit_inf`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Orbit/Intersection.html#MulAction.isClosed_orbit_inf)).

### Notable definitions and infrastructure

- **The commutator in a chart.** The commutator map has zero strict derivative at the identity in coordinates, and the derivatives of multiplication and of power maps are computed there ([`hasStrictFDerivAt_extChartAt_commutatorElement`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/PowerMap.html#ModelWithCorners.hasStrictFDerivAt_extChartAt_commutatorElement)). This replaces the logarithm bound in the roadmap's sketch, and it is what lets the Zassenhaus argument run without an exponential map.
- **Nilpotence from vanishing iterated commutators.** A subgroup is nilpotent when its generators' iterated commutators of some fixed length are all trivial ([`isNilpotent_closure_of_commutatorElement_mem`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Nilpotent/Closure.html#Subgroup.isNilpotent_closure_of_commutatorElement_mem)). This is the group-theoretic end of the Zassenhaus proof, and it will be reused for the nilpotent-envelope form.

### Roadmap coverage

Layer 1 is partial. From §1.1, the finite-index, commensurability and conjugation statements are in the tree. Still missing are `HasFiniteCovolume` with its identification with lattices, towers, products and compact kernels. From §1.2 only the closed-orbit intersection lemma is in. The proper-orbit-map criterion, the smallest closed subgroup with a closed orbit, the compactness criterion, the closed-orbit theorem and the normal-subgroup equivalence are all missing. Layer 3 is partial: the first form of the Zassenhaus theorem is done, while its connected-nilpotent-envelope form and all of §3.2 (Kazhdan–Margulis and the lower bound on covolumes) are missing. Layers 2, 4 and 5 are untouched. The tree index has no Chabauty topology on closed subgroups, no Borel density or Zariski-density result for subgroups of finite covolume, and no radical, semisimple quotient, Mostow or Auslander theorem for Lie groups.

## The frontier

- **The closed-orbit theorem and the compactness criterion.** For a discrete `Γ` and a closed `H` with `H ∩ Γ` a lattice in `H`, the set `HΓ` is closed. A subset of `G/Γ` is relatively compact exactly when its conjugates avoid a fixed neighbourhood of the identity. Both are open. The compactness criterion comes first, and the closed-orbit theorem follows from it. The proper-map lemma [`IsProperMap.isCompact_closure_image_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Maps/Proper/CompactClosure.html#IsProperMap.isCompact_closure_image_iff) is already available.
- **`HasFiniteCovolume` and its calculus.** The definition, its agreement with lattices for discrete subgroups, towers and products are not yet stated. Towers need Weil's formula in stages from AnalyticNumberTheoryPartII §5.3k. Layer 4 is stated for subgroups of finite covolume and depends on this.
- **Zassenhaus with a nilpotent envelope.** The small elements of a discrete subgroup should lie in a connected nilpotent immersed subgroup. This is what Auslander's theorem in §5.3 consumes. It needs the integral-subgroup machinery of RepresentationTheory/LieGroups.
- **Kazhdan–Margulis.** For connected semisimple groups without compact factors, every discrete subgroup has a conjugate missing a fixed identity neighbourhood, so covolumes are bounded below. It rests on §3.1, which is now in place, and also on Chabauty's theorem (§2.3), which has not begun.
- **The Chabauty topology.** The topology on closed subgroups induced from the Fell topology is not yet built. It depends on the Fell topology from RandomClosedSetsAndBooleanModels §1.1.
