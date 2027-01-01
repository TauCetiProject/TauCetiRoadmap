<!--tauceti-status:v1 {"roadmap":"LocalWeakConvergenceOfGraphs","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 the rooted space (record, Polishness, localDist, bounded-degree compactness) and §1.3 laws determined by cylinders","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"42a604850a21d12faecaecc1dffc86f563703ae1c13561cfad0769768cd3f36f","roadmap":"LocalWeakConvergenceOfGraphs","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: LocalWeakConvergenceOfGraphs

This file documents the status of the LocalWeakConvergenceOfGraphs roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 1, finite observations of rooted balls, has landed. The rooted space, with its topology and laws determined by balls, has not, and neither has any of Layers 2–6.

### Named results

- **Equal observations are rooted ball isomorphisms** — two rooted models have the same code, even at different radii, exactly when their induced closed balls are isomorphic by a map matching the roots and the visible marks ([`traceAt_eq_traceAt_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.traceAt_eq_traceAt_iff)).
- **Restriction of observations** — the code at radius r determines the code at every smaller radius ([`traceAt_restrict`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.traceAt_restrict)). This is the coherence that the record of §1.2 needs.
- **Forgetting the mark** — the unmarked code is a function of the marked one ([`exists_forgetMark`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.exists_forgetMark)). A mark leaves the code unchanged exactly when it lies outside the ball ([`traceAt_some_eq_traceAt_none_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.traceAt_some_eq_traceAt_none_iff)).

### Notable definitions and infrastructure

- **The observation code** — [`Model.traceAt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.traceAt) is the least number of a labelled presentation on `Fin k` of the induced ball, with a root and at most one mark, and [the minimum is attained](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.html#TauCeti.LocalWeakConvergence.Model.exists_presentation). Rooted isomorphism classes are thereby turned into natural-number coordinates, so the rooted space can be built inside Baire space.
- **Induced-ball geometry** — positive-radius induced balls [are connected](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/InducedBall.html#SimpleGraph.connected_induce_ball) and preserve root distances. Concentric balls [flatten canonically](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/InducedBall.html#SimpleGraph.induceBallIso), and the root component of a locally finite graph [is countable](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Metric.html#SimpleGraph.countable_connectedComponentMk_supp).

### Roadmap coverage

Layer 1 is partial. §1.1 is done: the model, the presentations, the code, attainment, the isomorphism characterisation, restriction, forgetting the mark, and the supporting facts on finite, connected, distance-preserving balls. §§1.2–1.3 are not there. A search of the tree index finds no record map, `Rooted` space, `localDist`, compactness for bounded degree, or cylinder criterion for weak convergence. Layers 2 (empirical laws, Benjamini–Schramm convergence, the two-root criterion), 3 (mass transport and unimodularity), 4 (address graphs, `forgetOrder`, patterns and the Poisson and Kesten tree laws), 5 (binomial random graphs and the giant) and 6 (uniform labelled trees) are untouched. The index holds nothing named for any of them.

## The frontier

- **The rooted space (§1.2)** — define the record of codes by radius and the space `Rooted` as its range. Prove that equal records mean isomorphic root components by the subsequence argument, and that the range is closed, giving a Polish space. Then build the ultrametric `localDist` and compactness for bounded degree. §1.1 supplies everything this needs.
- **Laws determined by balls (§1.3)** — uniqueness of probability laws from their cylinder masses, and the cylinder criterion for weak convergence. Needs §1.2.
- **Ordered trees to graphs (§4.1)** — `addressGraph` and `forgetOrder` from locally finite plane trees, and the homeomorphism of tree classes with coherent shape sequences. This depends on §§1.1–1.2 and the MarkovBranchingTrees supplier. The plane-tree projection [`forgetPlane`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/ForgetOrder.html#TauCeti.PlaneTree.forgetPlane) already exists on the tree side.
- **Empirical laws (§2.1)** — `empirical`, `annealed` and `BenjaminiSchramm`, with the ball-frequency criterion. Needs §1.3.
- **The weighted Prüfer identity (§6.1)** — the degree-weighted tree count depends only on the Prüfer correspondence, not on the rooted space, so it could proceed in parallel. Nothing for it is in the index yet.
