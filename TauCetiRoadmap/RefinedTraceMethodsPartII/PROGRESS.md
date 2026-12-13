# Progress log: RefinedTraceMethodsPartII

An append-only record of what landed on the RefinedTraceMethodsPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"78d6e5fec3c10f5803009ea51b89535c19457430","prs":[53008,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#9220"],"roadmap":"RefinedTraceMethodsPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## RefinedTraceMethodsPartII: 2026-12-01 to 2026-12-05 (`78d6e5f` to `68e6e89`)

The first work under this roadmap is in its arithmetic layer. The main result is Sylvester's count, [`ncard_cuspCoprimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.ncard_cuspCoprimeSet). For coprime positive a and b, the numbers m in the cusp truncation set that neither a nor b divides number ½(2r+1)(a−1)(b−1). Over a perfect field this will be the length of the cusp K-group K_{2r}, once the cusp layer exists. It rests on the [cusp counting function](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCount) ℓ(a,b,m), the number of solutions of ai + bj = m in positive integers. The key fact about ℓ is its [periodicity](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCount_add_mul), ℓ(a,b,m+ab) = ℓ(a,b,m) + 1. From it come the [size of the truncation set](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.ncard_cuspTruncationSet) S(a,b,r), ½(a+1)(b+1) − 1 + rab, and the exact shape of its quotients by a, b and ab. Inclusion–exclusion over these quotients gives Sylvester's count (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/9220).

The finite-chain-ring index also landed: the [exponent indicator](https://taucetiproject.org/docs/TauCeti/NumberTheory/FiniteChainRing.html#TauCeti.FiniteChainRing.epsilon) ε(i,j′), whose [sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/FiniteChainRing.html#TauCeti.FiniteChainRing.sum_epsilon_eq_mul_sub_one) over 1 ≤ j′ < in is i(n−1). This is the exponent in the ratio q^{i(n−1)} of the orders of odd and even K-groups. Around both came small lemmas on floor and ceiling division and on dividing truncation sets by an integer.

Most of Layer 1 is still missing. That includes the even-vanishing threshold B(p,e,n), restriction of Witt vectors to the coprime part, the p-typical index functions, and the count of cyclic words. Nothing has landed yet in the trace machinery or in the computations themselves.
