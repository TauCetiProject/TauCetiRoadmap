# Progress log: MinimalModelProgramDictionary

An append-only record of what landed on the MinimalModelProgramDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b3467f5ea369b16f79880717dac10ad615170563","prs":[74514],"roadmap":"MinimalModelProgramDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## MinimalModelProgramDictionary: 2026-12-29 to 2026-12-29 (`b3467f5` to `400c973`)

The first work on this roadmap is the arithmetic behind the class T singularities of Layer 8. The criterion for class T presentations, [`dvd_sq_iff_exists_classT`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Surfaces/CyclicQuotient/ClassT.html#TauCeti.CyclicQuotient.dvd_sq_iff_exists_classT), says that a class T presentation of a cyclic quotient type exists exactly when its order divides the square of the sum of its weights. Alongside it, [`coprime_classT_weight`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Surfaces/CyclicQuotient/ClassT.html#TauCeti.CyclicQuotient.coprime_classT_weight) proves milestone 8.2 (i), that the weight dna − 1 is prime to the order dn², and it does so without assuming a is prime to n. A companion lemma, [`coprime_of_dvd_succ_sq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Surfaces/CyclicQuotient/ClassT.html#TauCeti.CyclicQuotient.coprime_of_dvd_succ_sq), shows that any weight passing the divisibility test is prime to the order (TauCeti#74514).

All three results are statements about integers. The geometry is not there yet: cyclic quotient singularities have not been defined as quotients of the affine plane by μ_n, and T-singularities and the ℚ-Gorenstein families they are defined through have not been defined either. Nothing has landed yet for the other nine layers.
