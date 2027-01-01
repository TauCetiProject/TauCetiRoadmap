# Progress log: EmbeddedContactHomologyDictionary

An append-only record of what landed on the EmbeddedContactHomologyDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"98e5a2383a6abba2d8ebec46acd743670fcb7cfe","prs":[74792],"roadmap":"EmbeddedContactHomologyDictionary","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
## EmbeddedContactHomologyDictionary: 2026-12-30 to 2026-12-30 (`98e5a23` to `454fb9b`)

This window's only work is a piece of combinatorics on finitely supported functions, the counting behind the roadmap's finiteness of orbit sets below an action bound (TauCeti#74792). For positive weights in an Archimedean monoid, [`Finsupp.finite_weight_lt_iff`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/Weight.html#Finsupp.finite_weight_lt_iff) says there are finitely many multiplicity functions of weight below a cutoff exactly when finitely many indices lie below it. [`Finsupp.finite_weight_lt_and_forall_le_one_iff`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/Weight.html#Finsupp.finite_weight_lt_and_forall_le_one_iff) is the admissible version: with multiplicity at most one on a chosen set of indices, which play the part of the hyperbolic orbits, finiteness holds exactly when finitely many indices lie below the cutoff and each index outside the set has a multiple that does not. The existing natural-weight finiteness lemma now also holds in infinitely many variables. None of this is yet stated for orbit sets: the roadmap has no orbit-set type yet, and its own objects, from the mapping-torus theorem of Layer 1 to the ECH index, have not begun.
