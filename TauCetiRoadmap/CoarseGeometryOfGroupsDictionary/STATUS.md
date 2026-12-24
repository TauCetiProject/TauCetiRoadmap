<!--tauceti-status:v1 {"roadmap":"CoarseGeometryOfGroupsDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"quasi-isometries and their two forms (1.2), quasi-geodesics (1.3), ends (1.5), bornologous maps and coarse equivalences (1.6)","state":"partial"},{"id":"Layer 2","remaining":"cocompactness of cellular actions with finitely many cell orbits; finite-index subgroups of geometrically acting groups act geometrically","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1de298ef4c54f35e9b4f13406d4ea87a8f6c244daf49b9b645c3cb9403d74861","roadmap":"CoarseGeometryOfGroupsDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: CoarseGeometryOfGroupsDictionary

This file documents the status of the CoarseGeometryOfGroupsDictionary roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are partly in place. The characterisation of geometric actions on proper spaces and the basic word-metric facts are proved, and close and coarse Lipschitz maps are defined. Quasi-isometries, quasi-geodesics, ends and coarse equivalences are still missing. Nothing has begun from Gromov hyperbolicity onward (Layers 3–7).

### Named results

- **The characterisation of geometric actions**: on a nonempty proper pseudometric space, an isometric action is metrically proper and cobounded exactly when it is properly discontinuous and cocompact ([`isGeometricAction_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.isGeometricAction_iff)). There is also a version with a compact orbit space in place of cocompactness ([`isGeometricAction_iff_compactSpace_orbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.isGeometricAction_iff_compactSpace_orbitRelQuotient)).
- **Metric properness is proper discontinuity**: on a proper pseudometric space the two notions agree for every action ([`isMetricallyProperAction_iff_properlyDiscontinuousSMul`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.isMetricallyProperAction_iff_properlyDiscontinuousSMul)).
- **Cocompactness is compactness of the orbit space**: this holds for actions by homeomorphisms on weakly locally compact spaces ([`isCocompactAction_iff_compactSpace_orbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Cocompact.html#TauCeti.isCocompactAction_iff_compactSpace_orbitRelQuotient)). On proper spaces cocompact and cobounded agree.
- **Cayley-graph distance is word length**: for every generating family, finite or not, the graph distance from g to h is the word length of g⁻¹h ([`Group.Generators.dist_cayleySimpleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Cayley/WordMetric.html#Group.Generators.dist_cayleySimpleGraph)).
- **Change of generators**: for a finite family P and any family Q, the Q-length is at most the largest Q-length of a P-generator times the P-length ([`wordLength_le_iSup_mul_wordLength`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/WordMetric/Basic.html#Group.Generators.wordLength_le_iSup_mul_wordLength)). So two finite families give bi-Lipschitz word metrics.

### Notable definitions and infrastructure

- **The word-metric synonym** [`Group.Generators.WithWordMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/WordMetric/Space.html#Group.Generators.WithWordMetric) carries the word metric of a chosen family as a normed group, without making it a global instance on the group. It is a proper space when the family is finite. This is where the later hyperbolic-group layer would state hyperbolicity.
- **Geometric actions** [`IsGeometricAction`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.IsGeometricAction) are isometric, metrically proper and cobounded actions on a nonempty space. Metric properness is the roadmap's chosen definition, so the notion also behaves correctly on spaces that are not proper.
- **Close and coarse Lipschitz maps** ([`Metric.CloseWith`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Coarse/Close.html#Metric.CloseWith), [`Metric.CoarseLipschitzWith`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Coarse/Lipschitz.html#Metric.CoarseLipschitzWith)) are the constants-tracking predicates on which quasi-isometries are to be built. Closeness is shown to be an equivalence relation, and coarse Lipschitz maps compose and preserve closeness.

### Roadmap coverage

Layer 1 is partial. 1.1 (close maps, with its checks) is done. 1.4 has the Cayley-graph distance, finite balls, change of generators and Lipschitz homomorphisms. 1.2 has only coarse Lipschitz maps: quasi-isometric embeddings, quasi-isometries and their two equivalent forms are not in the tree. 1.3 (quasi-geodesics), 1.5 (ends) and 1.6 (bornologous maps, coarse embeddings and coarse equivalences) are untouched. Layer 2 is partial. Cocompact, cobounded, metrically proper and geometric actions are defined, with the orbit-space and proper-space characterisations. Cellular actions with finitely many cell orbits and the finite-index subgroup statement are not found. Layers 3–7 are untouched: searching for Gromov or Rips hyperbolicity, the Gromov boundary, hyperbolic groups, quasiconvex subgroups, convergence actions, loxodromic elements, fine graphs and propagation found nothing in this roadmap's sense.

## The frontier

- **Quasi-isometries (1.2)**: define quasi-isometric embeddings and quasi-isometries on top of coarse Lipschitz maps and closeness, and prove the two forms equivalent with the README's constants. The word-metric change of generators then upgrades to "quasi-isometry type is independent of the finite generating family".
- **Gromov hyperbolicity (3.1, 3.3)**: define δ-hyperbolicity via Gromov's inequality, and prove that one base point suffices with constant 2δ and that slim triangles and Gromov's inequality match with constant 3δ. This needs only Mathlib's Gromov product and Tau Ceti's geodesic segments, not the rest of Layer 1.
- **Coarse embeddings and equivalences (1.6)**: these are bornologous maps and their control-function characterisation, and they depend only on 1.1 and 1.2.
- **Cellular actions and finite-index subgroups (2.1, 2.2)**: what remains is the CW-complex criterion for cocompactness and the statement that a finite-index subgroup of a geometrically acting group acts geometrically.
- **Ends of a finitely generated group (1.5)**: count ends by infinite complementary components and show a group has 0 ends exactly when it is finite.
