# Progress log: PotentialGamesAndPriceOfAnarchy

An append-only record of what landed on the PotentialGamesAndPriceOfAnarchy roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"26236223653ba654a6d4924e043d3ff897cdd638","prs":[57337],"roadmap":"PotentialGamesAndPriceOfAnarchy","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
## PotentialGamesAndPriceOfAnarchy: 2026-12-10 to 2026-12-10 (`2623622` to `fd6b18a`)

The roadmap opened with the theorems of Monderer and Shapley on potential games (TauCeti#57337). With finitely many profiles, a cost game has the finite improvement property, that every sequence of strict unilateral improvements is finite, exactly when it has a real-valued generalized ordinal potential ([`hasFiniteImprovementProperty_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.hasFiniteImprovementProperty_iff)), and any game with such a potential and at least one profile has a pure Nash equilibrium ([`exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.exists_isPureNashEquilibrium_of_isGeneralizedOrdinalPotential)). The converse direction builds an ℕ-valued potential by counting the profiles reachable by improvement steps.

Around these sit the definitions of [exact](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsExactPotential), ordinal and generalized ordinal potentials and the implications between them, together with the structure of exact potentials: a profile is an equilibrium exactly when no deviation lowers the potential, an exact potential game is a coordination game plus a dummy game ([`isExactPotential_iff_sub_update_eq`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.isExactPotential_iff_sub_update_eq)), and with finitely many players two exact potentials differ by a constant ([`exists_eq_add_const`](https://taucetiproject.org/docs/TauCeti/GameTheory/Potential.html#TauCeti.IsExactPotential.exists_eq_add_const)). Not yet here: the closed-path and four-cycle characterizations of exact potential games, and the worked examples (matching pennies, the prisoner's dilemma) that the roadmap asks for.
