<!--tauceti-status:v1 {"roadmap":"DiscreteAndEuclideanGeometryDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.1–1.8 (triangles, regular, convex, tangential, cyclic and bicentric polygons, rectangles) and §1.10 (ellipse eccentricity)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7fcda34d3454fa8f634b957f1f84fd16bcbbad5af286fe326f429dac3fe349c1","roadmap":"DiscreteAndEuclideanGeometryDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: DiscreteAndEuclideanGeometryDictionary

This file documents the status of the DiscreteAndEuclideanGeometryDictionary roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The hypocycloid section of Layer 1 (§1.9) is done, and with it one of the README's four deep facts. Nothing else in the roadmap realises its targets yet. The rest of Layer 1 (triangles, regular and convex polygons, rectangles, tangential, cyclic and bicentric polygons, the ellipse) is open, and Layers 2 to 7 have not begun.

### Named results

- **Injectivity of the hypocycloid map** — for n ≥ 3, Φ_n(z) = z + z¹⁻ⁿ/(n − 1) is one-to-one on |z| ≥ 1 ([`hypocycloidMap_injOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.hypocycloidMap_injOn)).
- **The hypocycloid is a Jordan curve** — for n ≥ 3, the image of the unit circle under Φ_n is a simple closed curve ([`isJordanCurve_hypocycloid`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.isJordanCurve_hypocycloid)).
- **The hypocycloid region is the filled hull** — the complement of Φ_n(|z| > 1) is the filled hull of the hypocycloid, and its interior is a Jordan domain with the hypocycloid as frontier ([`hypocycloidRegion_eq_filledHull`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.hypocycloidRegion_eq_filledHull), [`isJordanDomain_interior_hypocycloidRegion`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.isJordanDomain_interior_hypocycloidRegion)).
- **The rolling-circle description** — a point of a circle of radius r rolling inside a circle of radius nr traces (n − 1)r times the hypocycloid ([`rollingCircle_eq_mul_hypocycloidMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.rollingCircle_eq_mul_hypocycloidMap)).
- **The equation of the astroid** — the four-cusped hypocycloid, scaled by 3/4, is the curve |x|^{2/3} + |y|^{2/3} = 1 ([`image_hypocycloid_four_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.image_hypocycloid_four_eq)).

### Notable definitions and infrastructure

- **The hypocycloid and its region** — [`hypocycloid`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.hypocycloid) and [`hypocycloidRegion`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Hypocycloid.html#TauCeti.hypocycloidRegion) are defined on ℂ and match the acceptance test's statements. The Riemann-sphere form of the region, with Φ_n(∞) = ∞, has no declaration; the README treats the two forms as equal.
- **A criterion for the outside of a bounded set** — in a real normed space of dimension at least two, an unbounded preconnected set that misses a bounded K and has its frontier in K is the complement of K's filled hull ([`eq_compl_filledHull_of_frontier_subset`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/FilledHull.html#TauCeti.eq_compl_filledHull_of_frontier_subset)). It applies to any curve presented as the boundary of a conformal image of the exterior disc.

### Roadmap coverage

Layer 1 is partial: §1.9 is done, Checks included, and §§1.1–1.8 and §1.10 are untouched. The tree index has no isosceles, obtuse or subequilateral triangles, regular polygons, rectangles, convex, tangential, cyclic or bicentric polygons, and no ellipse eccentricity. Layers 2 (translational tilings), 3 (parallelohedra), 4 (density, autocorrelation, diffraction), 5 (Descartes configurations and Apollonian packings), 6 (frameworks and generic rigidity) and 7 (ionic crystals) are untouched. A search for their key notions (tiles, weak periodicity, parallelohedra, autocorrelation, hyperuniformity, oriented circles, the Descartes form, the Apollonian group, the rigidity matrix, generic placements, periodic charges, ionic energy) finds nothing. Some supplier infrastructure does exist, for example the linear matroids behind §6.3 and Tau Ceti's convex polyhedra behind §1.6 and §3.1, but the sections themselves are not yet stated.

## The frontier

- **The rest of Layer 1's triangles and polygons (§§1.1–1.8)** — none of these definitions or their Checks exist yet. They need only Mathlib's Euclidean geometry and Tau Ceti's convex polyhedra and simple polygons.
- **Eccentricity of an ellipse (§1.10)** — the definition, its well-definedness, the focal characterisation and similarity invariance all remain. The Agreement item also needs the curve of EllipticIntegrals §8.1.
- **Descartes' circle theorem and its converse (§§5.1–5.3)** — oriented circles of the Riemann sphere, their bends, Descartes configurations and the theorem that their bend quadruples are exactly the Descartes quadruples. The Apollonian group and the swap-orbit theorem of §5.5 build on these.
- **Generic rigidity (§§6.1–6.4)** — the rigidity matrix, generic placements and the theorem that independence at a generic placement equals independence at some placement, with the one-dimensional forest characterisation. The row matroid of §6.3 can be built on the existing linear matroids.
- **Ionic crystal energy (§§7.1–7.2)** — periodic charge distributions, independence of the energy from the period, and the Laplace-mixture formula, which draws on Tau Ceti's completely monotone functions.
