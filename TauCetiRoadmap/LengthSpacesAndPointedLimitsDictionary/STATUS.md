<!--tauceti-status:v1 {"roadmap":"LengthSpacesAndPointedLimitsDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the rest of the 1.1 API; 1.2 coupling forms, 1.3 uniqueness of proper limits, 1.4 ball criterion, 1.5 capped distance, 1.6 measured version, 1.7 ultralimits","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"a4fbb417d02af69ac7de8acc667f3075b4744f5a3030e053a8a68949de3208ca","roadmap":"LengthSpacesAndPointedLimitsDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: LengthSpacesAndPointedLimitsDictionary

This file documents the status of the LengthSpacesAndPointedLimitsDictionary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening definition of Layer 1 exists: pointed Gromov–Hausdorff convergence along a filter, built from pointed `(R, ε)`-approximations. None of the roadmap's headline statements is proved yet: uniqueness of proper limits, the ball criterion, the capped distance, ultralimits, Euclidean cones, piecewise Riemannian complexes and the Rashevskii–Chow theorem are all still to come. Layers 2 to 5 have not begun.

### Notable definitions and infrastructure

- **Pointed approximations** — [`IsPointedApprox`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#TauCeti.IsPointedApprox) is a map that fixes the base point, distorts distances on the source ball of radius `R` by at most `ε`, and comes within `ε` of every point of the target ball of radius `R − ε`. Its [restriction lemma](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#TauCeti.IsPointedApprox.restrict) passes to smaller balls at any error larger than twice the original one. That is sharper than the `3ε` the README plans for, and it is the estimate the routes of 1.2 and 1.3 consume.
- **Pointed Gromov–Hausdorff convergence** — [`PointedGHConverges`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#Filter.PointedGHConverges) works along an arbitrary filter, with source spaces that vary with the index and are arbitrary metric spaces. A [sequential test](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#Filter.pointedGHConverges_iff_nat) reduces convergence to radius `n` and error `1/n`. Every later layer is phrased in terms of this definition: tangent and asymptotic cones, the cone comparisons and the metric of a sub-Riemannian manifold.
- **Adjacent marked limits** — The tree also holds a separate "marked" Gromov–Hausdorff convergence of compact spaces, built on correspondences, whose own uniqueness theorem for proper limits of closed balls is [`exists_isometryEquiv_of_markedGHConverges_cofinal_closedBalls`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Marked/Proper/Uniqueness.html#TauCeti.exists_isometryEquiv_of_markedGHConverges_cofinal_closedBalls). It is not this roadmap's notion and does not discharge 1.3, but it may shorten that proof.

### Roadmap coverage

Layer 1 is partial. §1.1 has its definitions and their unfolding lemmas. Its remaining API is missing: finer filters, constant families, isometry invariance, density and completion, and the Dong–Song comparison. §1.2 to §1.7 have nothing (searches for the coupling and correspondence forms, `exists_isometryEquiv`, `pointedGHConverges_iff_closedBall`, the capped distance, the measured version and pointed ultralimits find nothing). Layers 2, 3, 4 and 5 are untouched. The index has no rescaled spaces or tangent cones in the metric sense, no Euclidean cone metric, no piecewise Riemannian metric on simplicial complexes, and no bracket-generating families or Carnot–Carathéodory distance. The suppliers that 1.3 and 1.4 name are in place: [`exists_isometric_ultrafilter_limit`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Isometry/CompactLimit.html#TauCeti.exists_isometric_ultrafilter_limit), [`Isometry.surjective_of_compactSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Isometry/Group.html#Isometry.surjective_of_compactSpace) and the length-space curve lemma.

## The frontier

- **Uniqueness of proper pointed limits (1.3)** — Prove that two proper limits of one family along a nontrivial filter are isometric by a base-point-preserving isometry. The restriction lemma and the ultrafilter-limit and compact-surjectivity suppliers it needs all exist.
- **The rest of the §1.1 API** — Show that convergence passes to finer filters, that a constant family converges, that convergence is invariant under pointed isometries and passes to dense subsets and completions, and prove the comparison with Dong–Song's approximations for length-space limits.
- **Common-space and correspondence forms (1.2)** — Prove the three-way equivalence. This includes the metric coupling of a relation of bounded distortion, which is to be proved here at arbitrary universes.
- **The ball criterion (1.4)** — Prove that for a length-space limit, pointed convergence is the convergence of closed balls of every radius. Only the length structure of the limit is used.
- **Rescaled spaces and tangent cones (2.1–2.2)** — Construct the rescaled metric and define tangent cones. Uniqueness of the tangent cone waits on 1.3.
