<!--tauceti-status:v1 {"roadmap":"FiniteAffineBoundTightening","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"e2aee643f407d79d1f80e394be34963ce69f2e6ad41135d1f92074d29e83dc89","roadmap":"FiniteAffineBoundTightening","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: FiniteAffineBoundTightening

This file documents the status of the FiniteAffineBoundTightening roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, from joint interval arithmetic to the bounded presolve application, and all seven headline milestones are proved. Recent work has only extended the API: explicit endpoint formulas for the step, and the variable box with its limit written as an intersection of iterates. Nothing within the roadmap's stated scope is visibly missing.

### Named results

- **Tightening loses no solutions**: every point `(x, Ax)` in the initial box lies in every public iterate of the simultaneous step ([`graph_survives`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Operator.html#TauCeti.AffineBoundTightening.graph_survives)).
- **Feasibility is ordered fixedness**: an assignment is feasible for the corrected Belotti–Cafieri–Lee–Liberti linear program exactly when it is the canonical assignment of an ordered box fixed by the step ([`isFeasible_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/LinearProgram.html#TauCeti.AffineBoundTightening.isFeasible_iff)).
- **The limit is the greatest fixed box**: if every iterate is nonempty, the endpoints converge to an ordered fixed box inside the initial one that contains every ordered fixed box. Nonemptiness of every iterate is equivalent to feasibility of the program ([`actual_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Limit.html#TauCeti.AffineBoundTightening.actual_limit), [`run_nonempty_iff_lp`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Optimum.html#TauCeti.AffineBoundTightening.run_nonempty_iff_lp)).
- **The unique full-width optimum**: under the same hypothesis, the limit with its products is the only feasible assignment of largest total variable-and-row width. Variable width alone would not single it out ([`unique_full_width_optimum`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Optimum.html#TauCeti.AffineBoundTightening.unique_full_width_optimum)).
- **Presolve preservation and infeasibility**: for `Ax ≤ r` on `[l,u]` with an arbitrary extra set and integrality conditions, infeasibility of the program rules out every feasible point, with no hypothesis on the iterates. Under nonempty iterates, the limiting variable box has the same feasible points and the same minimisers for every objective ([`source_preservation`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Source.html#TauCeti.AffineBoundTightening.source_preservation), [`sourceSet_inter_initial_eq_empty`](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Source.html#TauCeti.AffineBoundTightening.sourceSet_inter_initial_eq_empty)).

### Notable definitions and infrastructure

- The [simultaneous step](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Operator.html#TauCeti.AffineBoundTightening.step) is a contraction, monotone for endpoint containment and continuous. It now has an explicit [membership characterisation](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Operator.html#TauCeti.AffineBoundTightening.mem_Icc_step_iff), so a single step can be computed without unfolding the clip/up/down pipeline.
- The [feasibility predicate of the linear program](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/LinearProgram.html#TauCeti.AffineBoundTightening.IsFeasible) writes the constraints directly from the matrix and the initial box, with independent product unknowns. This makes it an affine description of the fixed boxes.
- The [endpoint limit](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Limit.html#TauCeti.AffineBoundTightening.endpointLimit) takes coordinatewise suprema and infima of the raw iterates. Its variable box is [the intersection of the iterates' variable boxes](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Limit.html#TauCeti.AffineBoundTightening.variableBox_endpointLimit_eq_iInter), the set-level form used by the presolve application.

### Roadmap coverage

All five layers are done. Layer 1 covers the joint boxes, their public interval form, and signed products and row images with attained extrema. Layer 2 covers the step and its iterates, including persistence of invalidity and the two-row one-step check. Layer 3 covers the linear program, including the [four-row fixed box with no graph point](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Examples.html#TauCeti.AffineBoundTightening.Examples.fourRow_feasible_without_graph_point). Layer 4 covers the limit and the optimum, including the [never-stabilising `1/a^k` example](https://taucetiproject.org/docs/TauCeti/Analysis/AffineBoundTightening/Examples.html#TauCeti.AffineBoundTightening.Examples.twoRow_width_tendsto_and_no_stabilization). Layer 5 covers the bounded application, including the examples with nonlinear and integer restrictions. Two suggested names landed under different identifiers: `lp_iff_fixed` is `isFeasible_iff`, and `source_infeasible` is `sourceSet_inter_initial_eq_empty`.

## The frontier

- **Nothing remains within scope.** Every numbered target and its checks are in the tree. Further work would extend the roadmap rather than complete it.
- **Sequential tightening**: row-by-row propagation is excluded. A proved two-row example shows that it gives different iterates, but the tree has no theorem relating the two procedures.
- **Infinite endpoints and unbounded sources**: all bounds are finite reals. The README excludes extended-real bounds, and nothing in the tree treats them.
- **Finite termination**: the `1/a^k` example shows that the iteration need not terminate. A termination result would need extra hypotheses, such as rational or integral data, which the roadmap excludes.
- **Nonlinear propagation and integer rounding**: the application keeps nonlinear and integer restrictions only by intersection. Propagating through them lies outside this roadmap.
