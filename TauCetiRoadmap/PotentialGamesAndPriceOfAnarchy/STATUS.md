<!--tauceti-status:v1 {"roadmap":"PotentialGamesAndPriceOfAnarchy","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: closed-path and four-cycle characterizations of exact potential games; the worked examples","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"0221593c8f9921367ed1aa0ef7f2665c201acaa94e6143c172e80b193b30378e","roadmap":"PotentialGamesAndPriceOfAnarchy","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: PotentialGamesAndPriceOfAnarchy

This file documents the status of the PotentialGamesAndPriceOfAnarchy roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, potential games, is done except for its third milestone: the theorems of Monderer and Shapley on improvement paths and pure equilibria are proved, but the closed-path characterization of exact potential games is not. Nothing has landed for congestion games, smoothness, or the price-of-anarchy bounds of Layers 2–5.

### Named results

- **The Monderer–Shapley characterization of the finite improvement property** — with finitely many profiles, every sequence of strict unilateral improvements is finite exactly when the game has a real-valued generalized ordinal potential ([`hasFiniteImprovementProperty_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.hasFiniteImprovementProperty_iff)); the potential is built by counting reachable profiles ([`exists_isGeneralizedOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.HasFiniteImprovementProperty.exists_isGeneralizedOrdinalPotential)).
- **Existence of pure Nash equilibria in potential games** — a game with finitely many profiles, at least one profile, and a generalized ordinal potential has a pure Nash equilibrium ([`exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential)). This is the step Rosenthal's theorem in Layer 2 will feed into.
- **The coordination-plus-dummy decomposition** — `Φ` is an exact potential exactly when each `C i − Φ` ignores player `i`'s own strategy, so an exact potential game is a coordination game plus a dummy game ([`isExactPotential_iff_sub_update_eq`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.isExactPotential_iff_sub_update_eq)).
- **Uniqueness of exact potentials** — with finitely many players, two exact potentials of one game differ by a constant ([`exists_eq_add_const`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsExactPotential.exists_eq_add_const)).

### Notable definitions and infrastructure

- **The three kinds of potential**: [`IsExactPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsExactPotential), [`IsOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsOrdinalPotential) and [`IsGeneralizedOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsGeneralizedOrdinalPotential), with each implying the next. With an exact potential, a profile is an equilibrium exactly when no deviation lowers the potential. This is the interface Rosenthal's potential will plug into.
- **Improvement steps and the finite improvement property**: [`IsImprovementStep`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsImprovementStep) and [`HasFiniteImprovementProperty`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.HasFiniteImprovementProperty). The latter is shown equivalent to well-foundedness of the reversed step relation, so arguments can proceed by well-founded induction.

### Roadmap coverage

Layer 1 is partial: milestones 1.1 (potentials, their implications, the equilibrium criterion, the decomposition, uniqueness up to a constant) and 1.2 (improvement paths and pure equilibria) are proved, while 1.3 (closed paths and four-cycles) is untouched. The worked examples (matching pennies, the prisoner's dilemma, the two-by-two separating games) are not established here. Layers 2 (Rosenthal's theorem), 3 (smoothness and coarse correlated equilibria), 4 (the bound `5/2`) and 5 (Wardrop equilibria, Beckmann's potential and the bound `4/3`) are untouched.

## The frontier

- **Closed paths of deviations (1.3)** — define `deviateAlong` and `pathCostChange`, and prove that a game has an exact potential iff every closed path has cost change zero, then iff every two-player four-cycle does. No finiteness is needed, and it uses only Layer 1.1.
- **Rosenthal's theorem (2.1)** — define congestion games and Rosenthal's potential, prove it is exact for arbitrary resource costs, and get pure equilibria from the existence theorem above. Everything it needs from Layer 1 is now in place.
- **Wardrop equilibria and Beckmann's potential (5.1–5.3)** — Layer 5 is independent of the other layers and can start now. It needs Mathlib's interval integrals and minima of continuous functions on compact sets.
- **The smoothness bound (3.1–3.2)** — `(λ, μ)`-smoothness and the bound `λ/(1 − μ)` for coarse correlated equilibria. This needs the simplex and coarse correlated equilibria of RegretMinimizationAndEquilibria.
- **Layer 1 examples** — matching pennies and the separating two-by-two games, which show that the inclusions between the three potential notions are strict.
