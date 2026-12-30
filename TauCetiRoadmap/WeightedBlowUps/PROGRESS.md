# Progress log: WeightedBlowUps

An append-only record of what landed on the WeightedBlowUps roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f6563390f0a6f11aedc66a7d7d6b6072b99a1997","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#17783"],"roadmap":"WeightedBlowUps","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## WeightedBlowUps: 2026-12-20 to 2026-12-21 (`f656339` to `02914fb`)

The first work on this roadmap is a step along the Brenner–Schröer route to the Noetherian criterion for multigraded rings (README §0.1), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17783. One direction is now an instance: in a Noetherian graded ring the homogeneous ideals satisfy the ascending chain condition ([`HomogeneousIdeal.wellFoundedGT`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#HomogeneousIdeal.wellFoundedGT)). In the other direction, that chain condition makes the degree-zero part Noetherian ([`isNoetherianRing_gradeZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.isNoetherianRing_gradeZero)) and makes every homogeneous piece a Noetherian module over it ([`isNoetherian_gradeSubmodule`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.isNoetherian_gradeSubmodule)). Neither needs the grading group to be finitely generated, only that degrees cancel on the right. The tool behind both is an order embedding that sends a submodule of a piece to the homogeneous ideal it generates, together with the fact that intersecting that ideal with the piece gives the submodule back ([`spanIdealOrderEmbedding`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.spanIdealOrderEmbedding)).

The equivalence itself is not yet proved. The hard step is still open: showing that the chain condition makes the ring finitely generated over its degree-zero part when the grading group is finitely generated, which goes by reducing to a free group and inducting over quadrants. The statement about subrings supported on a finitely generated submonoid is also open.
