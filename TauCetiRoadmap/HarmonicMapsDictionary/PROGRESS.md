# Progress log: HarmonicMapsDictionary

An append-only record of what landed on the HarmonicMapsDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"57ec705467f2abc77c655b6e2c57586fcd8a46a7","prs":[74678],"roadmap":"HarmonicMapsDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
## HarmonicMapsDictionary: 2026-12-29 to 2026-12-29 (`57ec705` to `e2c8ac2`)

The first result of this roadmap to land is its four-point theorem (§2.4): [a geodesic pseudometric space satisfying Gromov's four-point condition is CAT(0)](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/FourPoint.html#TauCeti.FourPointCondition.isCATZeroSpace) (TauCeti#74678). The proof follows the README's route. The four-point condition applied to two points, a metric midpoint between them and a third point bounds the distance from the third point to the midpoint, and squaring that bound gives the CN inequality. A supporting lemma does the segment geometry: under the four-point condition, [the distances from a point to the two endpoints of a tree segment determine its distance to every point of the segment](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/Basic.html#TauCeti.FourPointCondition.dist_eq_max_of_mem_treeSegment).

The library already shows that [a preconnected four-point space is geodesic](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/FourPoint.html#TauCeti.FourPointCondition.isGeodesicSpace), so together the two results make every ℝ-tree CAT(0), and every complete one a Hadamard space, which is what §2.3 needs. No declaration states that combination yet, and the tripod check of §2.4 is not recorded. Nothing else in the roadmap has started. Its own energies, tension field, Hopf differential, Korevaar–Schoen densities and later layers do not appear in the library.
