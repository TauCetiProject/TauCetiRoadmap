<!--tauceti-status:v1 {"roadmap":"PolynomialPartitioningAndIncidences","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 the equal-mass polynomial ham sandwich theorem via the Veronese map, and §1.4 exists_bisecting_polynomial with its finite-set form","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"af063859a31826bc81d36459d5bef16dc66a9a77c7a839508b741f7dce587e8c","roadmap":"PolynomialPartitioningAndIncidences","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PolynomialPartitioningAndIncidences

This file documents the status of the PolynomialPartitioningAndIncidences roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the definitional base of Layer 1 is in place: sign sets of a real polynomial and bisection of measures and finite sets, with their basic theory (§§1.1–1.2). None of the headline theorems has landed. The polynomial ham sandwich theorem, the partitioning theorem and the incidence bounds are all still open, and Layers 2 and 3 have not begun.

### Named results

No headline theorem of the roadmap is proved yet. These are the most substantial results so far:

- **Bisection of a finite set is bisection of its counting measure** — [`bisectsFinset_iff_bisects_sum_dirac`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Bisection.html#MvPolynomial.bisectsFinset_iff_bisects_sum_dirac). This is the bridge that will deduce the finite-set ham sandwich theorem from the measure version.
- **Bisection as equal mass** — [`bisects_iff_measure_posSet_eq_measure_negSet`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Bisection.html#MvPolynomial.bisects_iff_measure_posSet_eq_measure_negSet). For a finite measure that does not charge the zero set, a polynomial bisects exactly when its two open sides have equal measure.
- **Uniform convergence from coefficient convergence** — [`tendstoUniformlyOn_eval_of_tendsto_coeff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/MvPolynomial/UniformConvergence.html#MvPolynomial.tendstoUniformlyOn_eval_of_tendsto_coeff). Polynomials of bounded degree whose coefficients converge also converge uniformly on compact sets, which the limiting argument of §1.4 needs.
- **A zero set is everything only for the zero polynomial** — [`zeroSet_eq_univ_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.zeroSet_eq_univ_iff), over an infinite integral domain.

### Notable definitions and infrastructure

- **Sign sets** — [`posSet`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.posSet), [`negSet`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.negSet) and [`zeroSet`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.zeroSet). The two sides are open, the zero set is closed, all three are measurable and together they partition space. Their behaviour under negation, scaling and products is what the induction over sign classes in Layer 2 will use.
- **Bisection** — [`Bisects`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Bisection.html#MvPolynomial.Bisects) for measures and [`BisectsFinset`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Bisection.html#MvPolynomial.BisectsFinset) for finite sets. Both use the inequality form, so a bisection need not split the mass evenly, and both are stable under negation and nonzero scaling. This is the form in which the ham sandwich theorem is stated for measures with atoms.
- **The hyperplane ham sandwich theorem** — [`TauCeti.ham_sandwich`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/HamSandwich.html#TauCeti.ham_sandwich). The supplier result that §1.3 consumes is already in the tree, so the Veronese route is not waiting on it.

### Roadmap coverage

Layer 1 is partial. §1.1 (sign sets, including uniform convergence) and §1.2 (bisection) are done. A search of the tree finds nothing for §1.3, the equal-mass theorem for measures that vanish on hypersurfaces, or for §1.4, `exists_bisecting_polynomial` and its finite-set corollary. Layers 2 and 3 are untouched: the tree holds no sign classes of a family, no partitioning theorem, no counts of lines or circles against a zero set, and no incidence count, degrees of freedom or unit-distance bound.

## The frontier

- **Polynomial ham sandwich for hypersurface-null measures (§1.3).** This is the next step: push the measures forward along the Veronese map and apply [`TauCeti.ham_sandwich`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/HamSandwich.html#TauCeti.ham_sandwich). The Veronese map into `EuclideanSpace ℝ (Fin M)` has to be built first. Its corollary for measures absolutely continuous with respect to Lebesgue measure is also needed.
- **Polynomial ham sandwich for arbitrary finite measures and finite sets (§1.4).** What remains is the smoothing by ball averages, the compactness argument on the unit sphere of coefficients and Fatou's lemma. Uniform convergence and the counting-measure bridge are already proved.
- **Sign classes (§2.1).** This depends only on §1.1 and can start now, in parallel with the ham sandwich work.
- **Lines and circles against a zero set (§2.4).** This also depends only on §§1.1 and 2.1 and on existing line-restriction lemmas, not on the ham sandwich theorem.
- **Incidences and the elementary bounds (§3.1).** These use only Mathlib, according to the README, and are independent of all the polynomial work.
