# Progress log: LengthSpacesAndPointedLimitsDictionary

An append-only record of what landed on the LengthSpacesAndPointedLimitsDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2963bdf34c9ba741cbfc3cc35591f81de2d1b3f2","prs":[74492],"roadmap":"LengthSpacesAndPointedLimitsDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## LengthSpacesAndPointedLimitsDictionary: 2026-12-29 to 2026-12-29 (`2963bdf` to `400c973`)

The dictionary's first entry is written: pointed Gromov–Hausdorff convergence of arbitrary, noncompact metric spaces along a filter (TauCeti#74492). An `(R, ε)`-approximation, [`IsPointedApprox`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#TauCeti.IsPointedApprox), is a map that fixes the base points, distorts distances on the source ball of radius `R` by at most `ε`, and comes within `ε` of every point of the slightly smaller target ball. A family [converges](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#Filter.PointedGHConverges) when every radius and error eventually admit such approximations, and it suffices to [test radius `n` with error `1/n`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#Filter.pointedGHConverges_iff_nat). The one structural lemma is that an approximation [restricts to smaller balls](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/Pointed.html#TauCeti.IsPointedApprox.restrict) at the price of any error larger than twice the original one.

That is the definition and its unfolding, and nothing yet built on it. The rest of the API that §1.1 asks for is not there: passage to finer filters, constant families, isometry invariance and the comparison with Dong–Song's approximations. Nor are the equivalent coupling and correspondence forms, uniqueness of proper limits, the ball criterion, the capped distance, the measured version or ultralimits. Layers 2 to 5 (rescalings and tangent cones, Euclidean cones, piecewise Riemannian complexes, Carnot–Carathéodory distances) have not begun.
