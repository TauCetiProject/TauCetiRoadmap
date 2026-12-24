<!--tauceti-status:v1 {"roadmap":"PotentialGamesAndPriceOfAnarchy","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: closed-path and four-cycle characterizations of exact potential games; the worked examples","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"0221593c8f9921367ed1aa0ef7f2665c201acaa94e6143c172e80b193b30378e","roadmap":"PotentialGamesAndPriceOfAnarchy","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: PotentialGamesAndPriceOfAnarchy

This file documents the status of the PotentialGamesAndPriceOfAnarchy roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headline theorems are now in place. Layer 2 (Rosenthal's theorem) and Layer 5 (nonatomic congestion games, from Wardrop equilibria to the bound `4/3`) are done. Layer 1 is done except for the closed-path characterization of exact potential games. Nothing has landed for smoothness or the bound `5/2` (Layers 3 and 4).

### Named results

- **The Monderer–Shapley theorems on improvement paths** — with finitely many profiles, a game has the finite improvement property exactly when it has a real-valued generalized ordinal potential ([`hasFiniteImprovementProperty_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.hasFiniteImprovementProperty_iff)), and such a game has a pure Nash equilibrium ([`exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential)).
- **Rosenthal's theorem** — Rosenthal's potential is an exact potential of every congestion game, for arbitrary resource costs ([`isExactPotential_rosenthalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Congestion.html#TauCeti.CongestionGame.isExactPotential_rosenthalPotential)). It follows that a congestion game with finitely many profiles, and at least one, has a pure Nash equilibrium ([`exists_isPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/Congestion.html#TauCeti.CongestionGame.exists_isPureNashEquilibrium)).
- **Beckmann's characterization of Wardrop equilibria** — with continuous latencies a feasible minimizer of Beckmann's potential is a Wardrop equilibrium ([`isWardrop_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.isWardrop_of_isMinOn)), and with nondecreasing latencies every equilibrium is a minimizer ([`isMinOn_of_isWardrop`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.isMinOn_of_isWardrop)). So an equilibrium exists whenever the demands can be met ([`exists_isWardrop`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.exists_isWardrop)).
- **Uniqueness of equilibrium latencies** — with nondecreasing latencies, and no continuity assumed, any two Wardrop equilibria give every resource the same latency ([`latency_load_eq_of_isWardrop`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.latency_load_eq_of_isWardrop)). Hence they have the same total latency, and with strictly increasing latencies the same loads.
- **The Roughgarden–Tardos bound** — with affine latencies with nonnegative coefficients, a Wardrop equilibrium has total latency at most `4/3` times that of any feasible flow ([`totalLatency_le_of_affine`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.totalLatency_le_of_affine)).

### Notable definitions and infrastructure

- **Exact, ordinal and generalized ordinal potentials** ([`IsExactPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsExactPotential)) — each implies the next. An exact potential game decomposes as a coordination game plus a dummy game ([`isExactPotential_iff_sub_update_eq`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.isExactPotential_iff_sub_update_eq)). This is the interface into which Rosenthal's potential plugs.
- **Nonatomic congestion games** ([`NonatomicGame`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame)), with feasible flows, loads, route latencies, Beckmann's potential and Wardrop's variational inequality ([`sum_latency_mul_sub_nonneg`](https://taucetiproject.org/docs/TauCeti/GameTheory/NonatomicGame.html#TauCeti.NonatomicGame.IsWardrop.sum_latency_mul_sub_nonneg)). The variational inequality is the single tool behind uniqueness, minimality and the `4/3` bound.
- **A supporting line for primitives of monotone functions** ([`MonotoneOn.mul_sub_le_intervalIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/Basic.html#MonotoneOn.mul_sub_le_intervalIntegral)) — this holds even where the integrand jumps. It is what lets the minimality of equilibria be proved without continuity.

### Roadmap coverage

Layer 1 is partial. Milestones 1.1 and 1.2 are proved, and 1.3 is not: a search of the tree finds no `deviateAlong`, `pathCostChange` or closed-path or four-cycle characterization. Its worked examples (matching pennies and the separating two-by-two games, in cost form) are also absent. Layers 2 and 5 are done. Rosenthal's theorem and the social cost formula are proved, and so are all of 5.1–5.4. Only their worked examples are missing: the two-player congestion game, and Pigou's and Braess's networks. Layers 3 and 4 are untouched: the tree has no smoothness notion, no `socialCost` for cost games and no `5/2` bound.

## The frontier

- **Closed paths of deviations (1.3)** — define `deviateAlong` and `pathCostChange`, and prove that a game has an exact potential iff every closed path has cost change zero, then iff every two-player four-cycle does. This uses only 1.1, which is in place.
- **The smoothness bound (3.1–3.2)** — define `(λ, μ)`-smoothness, prove the bound `λ/(1 − μ)` for pure equilibria, then extend it to coarse correlated equilibria. The coarse correlated equilibria of RegretMinimizationAndEquilibria ([`IsCoarseCorrelatedEq`](https://taucetiproject.org/docs/TauCeti/GameTheory/CorrelatedEquilibrium/Defs.html#TauCeti.IsCoarseCorrelatedEq)) are already in the tree.
- **Smoothness of affine congestion games and the bound `5/2` (4.1–4.2)** — the congestion-game side is ready: the social cost formula and the load estimate under one deviation ([`load_update_le`](https://taucetiproject.org/docs/TauCeti/GameTheory/Congestion.html#TauCeti.CongestionGame.load_update_le)) are proved. This waits on Layer 3.
- **Worked examples** — Pigou's and Braess's networks attaining `4/3`, the step-latency variant with no equilibrium, and the two-player congestion game with equilibria of social costs `3` and `4`.
- **Layer 1 examples** — matching pennies and the two-by-two games showing that the inclusions between the three potential notions are strict.
