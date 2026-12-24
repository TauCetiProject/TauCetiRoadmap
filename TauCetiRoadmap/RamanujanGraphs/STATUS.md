<!--tauceti-status:v1 {"roadmap":"RamanujanGraphs","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: two real-rooted polynomials of one degree are commonly interlaced iff every convex combination is real-rooted","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 weighted real-rootedness over signings and the good signing; 3.3 existence of connected bipartite Ramanujan graphs","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"treeWalkCount is defined; 5.1's closed-walk inequality, the Kesten–McKay moments, McKay's theorem and Serre's theorem remain","state":"partial"}],"readme_sha":"67674ea3dd1ecdefde39a13e61faad54e787941976f3b697b99dee166ed2129d","roadmap":"RamanujanGraphs","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: RamanujanGraphs

This file documents the status of the RamanujanGraphs roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Real stability (Layer 2) is done, and with it the real-rootedness of the expected characteristic polynomials that drive the Marcus–Spielman–Srivastava argument. The interlacing families theorem and the Bilu–Linial 2-lift spectrum are also proved. The two-polynomial interlacing criterion (1.2) is still open, so the good signing and the existence of bipartite Ramanujan graphs have not started. Layer 5 has only its tree walk counts, and Layer 4 is untouched.

### Named results

- **Real-rootedness of expected rank-one updates**: for a real symmetric `D`, real vectors `aᵢ`, `bᵢ` and probabilities `pᵢ ∈ [0, 1]`, the average of `det(xI + D + Σ_{i∈S} aᵢaᵢᵀ + Σ_{i∉S} bᵢbᵢᵀ)` over independent random subsets `S` is real-rooted. This is MSS Theorem 6.6, here without positive semidefiniteness of `D` ([`Matrix.IsSymm.splits_sum_prod_charpoly`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#Matrix.IsSymm.splits_sum_prod_charpoly)).
- **The Bilu–Linial theorem**: over every commutative ring, the characteristic polynomial of the adjacency matrix of a 2-lift is that of `G` times that of the signed adjacency matrix. So the lift's spectrum is the old spectrum together with the signed one ([`SimpleGraph.charpoly_adjMatrix_twoLift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/TwoLift.html#SimpleGraph.charpoly_adjMatrix_twoLift)).
- **The interlacing families theorem**: if every member of a family indexed by assignments has positive leading coefficient, and the partial sums at each level are commonly interlaced, then some member has every root at most a root of the total sum. This is MSS Theorem 4.4, without their equal-degree hypothesis ([`exists_isRoot_le_of_isInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.exists_isRoot_le_of_isInterlacingFamily)).
- **Real stability of determinantal polynomials**: for any real symmetric `D`, the polynomial `det(xI + D + Σ yᵢ aᵢaᵢᵀ)` is real stable ([`Matrix.IsSymm.isRealStable_det`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#Matrix.IsSymm.isRealStable_det)).
- **Directional derivatives preserve real stability**: `p + α∂ⱼp + β∂ₖp` is real stable whenever `p` is and `α, β ≥ 0`. The proof avoids Borcea–Brändén ([`MvPolynomial.IsRealStable.add_pderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable.add_pderiv)).

### Notable definitions and infrastructure

- **The 2-lift** ([`SimpleGraph.twoLift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/TwoLift.html#SimpleGraph.twoLift)) of `G` along a signing is the graph on `V × Bool` built from the signs. Its projection to `G` is a covering, so it preserves degrees and regularity. This is the operation that the existence theorem iterates.
- **Interlacing families** ([`TauCeti.IsInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.IsInterlacingFamily)) are built on partial sums over assignments and on common interlacing.
- **Tree walk counts** ([`TauCeti.treeWalkCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TreeWalkCount.html#TauCeti.treeWalkCount)) count the walks from the root of the `d`-regular tree by length and final height. Their recursion and vanishing lemmas are in place, and the closed-walk numbers `t_ℓ` behind all of Layer 5 are the height-zero values.

### Roadmap coverage

Layer 2 is done: the three closure properties (2.1) and the real-rootedness theorem (2.2) are proved. Layer 1 is partial: the interlacing families theorem (1.1) is done, but the two-polynomial criterion `commonlyInterlaced_pair_iff` (1.2) does not appear in the tree index. Layer 3 is partial. The 2-lift spectrum (3.1) is done, along with the regularity of lifts. Nothing turns up for weighted real-rootedness over signings, the good signing (3.2) or the existence theorem (3.3). Layer 5 is partial only in the weakest sense: the definition behind 5.1 is there, but none of 5.1–5.4 is proved. Layer 4, the non-backtracking error term, is untouched.

## The frontier

- **Common interlacing of two polynomials (1.2)**: two real-rooted polynomials of one degree with positive leading coefficients are commonly interlaced exactly when every convex combination is real-rooted. This is now the only missing piece from Layers 1–2 that 3.2 needs. The forward direction uses the converse of Cauchy interlacing (EigenvalueAndSingularValueInequalities 3.4).
- **Weighted real-rootedness over signings (3.2, first item)**: this should be a specialisation of the 2.2 theorem with `aₑ = e_u − e_v`, `bₑ = e_u + e_v` and `D` minus the degree matrix. It does not need 1.2 and can proceed now.
- **A good signing (3.2)**: some signing has every eigenvalue at most a root of the matching polynomial. It needs 1.2 and the first item. The Godsil–Gutman identity it relies on is already in the tree ([`SimpleGraph.sum_charpoly_signedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Charpoly.html#SimpleGraph.sum_charpoly_signedAdjMatrix)).
- **Closed walks versus the tree (5.1)**: in a `d`-regular graph, `(A^ℓ)_(vv) ≥ t_ℓ`, with equality when the ball of radius `⌊ℓ/2⌋` about `v` is acyclic. The injection from tree move sequences to walks remains, plus the acyclic-ball argument for equality. Milestones 5.2–5.4 all need it, though the Kesten–McKay moments (5.2) need only the definition.
- **Bipartite Ramanujan graphs of every degree (3.3)**: this waits on 3.2. It also needs the `2√(d − 1)` root bound for the matching polynomial (MatchingPolynomial 4.2) and IharaZetaFunction's `IsRamanujan`. Neither appears in the tree index under the roadmap's names, so they may be upstream blockers. The same `IsRamanujan` predicate blocks Layer 4.
