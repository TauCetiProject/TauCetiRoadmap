<!--tauceti-status:v1 {"roadmap":"FiniteAffineBoundTightening","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"e2aee643f407d79d1f80e394be34963ce69f2e6ad41135d1f92074d29e83dc89","roadmap":"FiniteAffineBoundTightening","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: FiniteAffineBoundTightening

This file documents the status of the FiniteAffineBoundTightening roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are in place, from joint interval arithmetic to the bounded presolve application, and all seven headline milestones of the roadmap are proved. The work covers the preservation of graph points, the link between the linear program and fixed boxes, and the conditional greatest limit with its unique full-width optimum. It also covers unconditional infeasibility and the preservation of feasible sets and minimisers for bounded problems. Nothing in the roadmap's stated scope is visibly missing.

### Named results

- **Tightening loses no solutions**: every point `(x, Ax)` in the initial box lies in every public iterate of the simultaneous step ([`graph_survives`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Operator.html#TauCeti.AffineBoundTightening.graph_survives)).
- **Feasibility is ordered fixedness**: an assignment satisfies the affine constraints of the corrected Belotti–Cafieri–Lee–Liberti program exactly when it is the canonical assignment of an ordered box fixed by the step. Consequently an infeasible program rules out every enclosed graph point ([`isFeasible_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/LinearProgram.html#TauCeti.AffineBoundTightening.isFeasible_iff)).
- **The limit is the greatest fixed box**: if every iterate is nonempty, the iterates converge in the product topology to an ordered fixed box inside the initial one, and this box contains every ordered fixed box. Nonemptiness of every iterate is equivalent to feasibility of the program ([`actual_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Limit.html#TauCeti.AffineBoundTightening.actual_limit), [`run_nonempty_iff_lp`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Optimum.html#TauCeti.AffineBoundTightening.run_nonempty_iff_lp)).
- **The unique full-width optimum**: under the same hypothesis, the limit with its products is feasible and is the only assignment of largest total variable-and-row width. A proved example shows that variable width alone has two distinct maximisers ([`unique_full_width_optimum`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Optimum.html#TauCeti.AffineBoundTightening.unique_full_width_optimum)).
- **Presolve preservation**: for `Ax ≤ r` on `[l,u]` with an arbitrary extra set and integrality conditions, the limiting variable box has the same feasible points and, for every objective, the same minimisers. This needs nonempty iterates ([`source_preservation`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Source.html#TauCeti.AffineBoundTightening.source_preservation)).

### Notable definitions and infrastructure

- The [simultaneous step](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Operator.html#TauCeti.AffineBoundTightening.step) is proved to contract, to be monotone for endpoint containment and to be continuous. Because all rows read the same incoming box, the limit argument reduces to monotone convergence of real sequences plus continuity.
- The [feasibility predicate of the linear program](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/LinearProgram.html#TauCeti.AffineBoundTightening.IsFeasible) writes the constraints down directly from the matrix and the initial box, with independent product unknowns. This makes the program a plain affine description of the fixed boxes rather than an optimisation oracle.
- The [endpoint limit](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Limit.html#TauCeti.AffineBoundTightening.endpointLimit) takes coordinatewise suprema and infima of the actual raw iterates. It is the single construction behind the convergence, greatestness, optimum and preservation theorems.

### Roadmap coverage

Layers 1 and 2 are done. They cover the joint boxes and their public interval form, signed products and row images with exact attained extrema, and the clip/up/down operator. They also include the raw and public iterates and the containment of every fixed box in every iterate. Layer 3 is done, including the singleton graph assignment and the four-row fixed box with [no graph point](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Examples.html#TauCeti.AffineBoundTightening.Examples.fourRow_feasible_without_graph_point). Layer 4 is done, including the never-stabilising `1/a^k` example and the comparison with variable-only width. Layer 5 is done, including the [unconditional infeasibility certificate](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Source.html#TauCeti.AffineBoundTightening.sourceSet_inter_initial_eq_empty) and the attained-minimiser example with nonlinear and integer restrictions. Two suggested names landed under different identifiers: `lp_iff_fixed` is `isFeasible_iff`, and `source_infeasible` is `sourceSet_inter_initial_eq_empty`.

## The frontier

- **Nothing remains within scope.** Every numbered target and its checks appear among the landed declarations. Any further work extends the roadmap rather than completing it.
- **Sequential tightening**: row-by-row propagation is excluded. The proved two-row example shows that it gives different iterates from the simultaneous step, but no theorem relates the two.
- **Infinite endpoints and unbounded sources**: all bounds here are finite reals. Extending the step and the limit to extended-real bounds is excluded by the README and has not started.
- **Finite termination**: the `1/a^k` example shows that the iteration need not terminate. Any termination result would need extra hypotheses, such as integrality or rational data, which the roadmap excludes.
- **Nonlinear propagation and integer rounding**: the application keeps nonlinear and integer restrictions only by intersection. Propagating through them is outside this roadmap.
