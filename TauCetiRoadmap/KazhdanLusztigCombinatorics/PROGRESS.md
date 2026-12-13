# Progress log: KazhdanLusztigCombinatorics

An append-only record of what landed on the KazhdanLusztigCombinatorics roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5c91b296f97da3ebabecb6ca19b612007f1a1042","prs":[57489],"roadmap":"KazhdanLusztigCombinatorics","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
## KazhdanLusztigCombinatorics: 2026-12-10 to 2026-12-10 (`5c91b29` to `fd6b18a`)

The first work on this roadmap is the finiteness of Bruhat intervals, the target of §1.1: [every closed Bruhat interval is finite](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat.html#CoxeterSystem.interval_finite), for any Coxeter system and even when W is infinite, with the interval simply empty when its endpoints are incomparable (TauCeti#57489). It rests on the finiteness of [every principal lower set](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat.html#CoxeterSystem.finite_setOf_bruhatLE), and is packaged as a [locally finite order structure on Bruhat order](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat.html#CoxeterSystem.bruhatLocallyFiniteOrder), which is what lets Mathlib's incidence algebra and Möbius function be used on Bruhat intervals. No R-polynomials or Kazhdan–Lusztig polynomials exist yet; the Eulerian and Möbius identities that §1.1 points toward belong to §1.2, after R is constructed.
