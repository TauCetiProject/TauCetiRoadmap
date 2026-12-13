<!--tauceti-status:v1 {"roadmap":"RamanujanGraphs","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: two real-rooted polynomials of one degree are commonly interlaced iff every convex combination is real-rooted","state":"partial"},{"id":"Layer 2","remaining":"2.2: real-rootedness of expected characteristic polynomials of independent rank-one updates (splits_sum_prod_charpoly)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"treeWalkCount is defined; 5.1's closed-walk inequality, the Kesten–McKay moments, McKay's theorem and Serre's theorem remain","state":"partial"}],"readme_sha":"67674ea3dd1ecdefde39a13e61faad54e787941976f3b697b99dee166ed2129d","roadmap":"RamanujanGraphs","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: RamanujanGraphs

This file documents the status of the RamanujanGraphs roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** About half of the polynomial machinery of Marcus–Spielman–Srivastava is built. The interlacing families theorem (1.1) and the three closure properties of real stability (2.1) are proved, but the two-polynomial interlacing criterion (1.2) and the expected characteristic polynomials of rank-one updates (2.2) are not. Layer 5 has its first definition, the tree walk counts, and no theorem yet. Nothing has landed for 2-lifts, the existence of bipartite Ramanujan graphs or the Ihara counts.

### Named results

- **The interlacing families theorem**: if every member of a family indexed by assignments has positive leading coefficient, and the partial sums at each level are commonly interlaced, then some member has every root at most a root of the total sum. This is MSS Theorem 4.4, proved without their equal-degree hypothesis ([`exists_isRoot_le_of_isInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.exists_isRoot_le_of_isInterlacingFamily)).
- **One level of an interlacing family**: a finite, commonly interlaced family with positive leading coefficients has a member whose roots all lie below a root of the family's sum (MSS Lemma 4.2; [`exists_isRoot_le_of_commonlyInterlaced`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#TauCeti.exists_isRoot_le_of_commonlyInterlaced)).
- **Real stability of determinantal polynomials**: for any real symmetric `D`, positive semidefinite or not, the polynomial `det(xI + D + Σ yᵢ aᵢaᵢᵀ)` is real stable ([`Matrix.IsSymm.isRealStable_det`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#Matrix.IsSymm.isRealStable_det)).
- **Directional derivatives preserve real stability**: `p + α∂ⱼp + β∂ₖp` is real stable whenever `p` is and `α, β ≥ 0`. The proof is elementary and avoids the Borcea–Brändén characterization ([`MvPolynomial.IsRealStable.add_pderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable.add_pderiv)).
- **Real specialisation**: a real stable polynomial that is monic in `x` becomes real-rooted in `x` once every other variable is set to a real value. The proof avoids Hurwitz's theorem ([`MvPolynomial.IsRealStable.splits_map_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable.splits_map_eval)).

### Notable definitions and infrastructure

- **Real stability** ([`MvPolynomial.IsRealStable`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable)) means non-vanishing on the product of open upper half-planes, so the zero polynomial is excluded. It is closed under products and contains the variables and the nonzero constants, which is enough to start the rank-one-update argument of 2.2.
- **Interlacing families** ([`TauCeti.IsInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.IsInterlacingFamily)) are built on partial sums over assignments and on common interlacing. The signings of 3.2 will instantiate this interface with `S k = ℤˣ`.
- **Tree walk counts** ([`TauCeti.treeWalkCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TreeWalkCount.html#TauCeti.treeWalkCount)) count the length-`ℓ` walks from the root of the `d`-regular tree that end at distance `h`, without building an infinite graph. The roadmap's recursion holds as lemmas, and the counts vanish at the wrong parity or when the height exceeds the length. The closed-walk numbers `t_ℓ` that Layer 5 is built on are the `h = 0` values.

### Roadmap coverage

Layers 1 and 2 are partial. In Layer 1, 1.1 is done and 1.2 (`commonlyInterlaced_pair_iff`) is missing. In Layer 2, 2.1 is done and 2.2 (`splits_sum_prod_charpoly`) is missing. Layer 5 is partial only in the weakest sense: the definition behind 5.1 has landed, but none of its milestones is proved. That leaves out the closed-walk comparison, the Kesten–McKay moments, McKay's theorem and Serre's theorem. Layers 3 and 4 are untouched: nothing has landed for the 2-lift spectrum, the good signing, the existence theorem or the non-backtracking error term.

## The frontier

- **Closed walks versus the tree (5.1)**: in a `d`-regular graph, `(A^ℓ)_(vv) ≥ t_ℓ`, with equality when the ball of radius `⌊ℓ/2⌋` about `v` is acyclic. The counts and their recursion are in place. What remains is the stack-based injection from tree move sequences to walks in `G`, plus the acyclic-ball argument for equality. Milestones 5.2–5.4 all need this.
- **Real-rootedness of expected rank-one updates (2.2)**: every tool from 2.1 is in place. What remains is the matrix-determinant-lemma step, which shows that `det(A + u a aᵀ)` is affine in `u`, and the induction that writes the weighted sum as a specialisation of derivatives applied to the stable determinantal polynomial.
- **Common interlacing of two polynomials (1.2)**: for monic polynomials of equal degree, common interlacing is equivalent to every convex combination being real-rooted. The forward direction uses the converse of Cauchy interlacing (EigenvalueAndSingularValueInequalities 3.4), and the reverse direction uses Tau Ceti's continuity of roots.
- **The Kesten–McKay moments (5.2)**: this defines the measure and checks that its moments are `t_ℓ`, using the non-backtracking polynomials and a trigonometric substitution. It needs only the definition from 5.1, so it can proceed in parallel with the 5.1 theorem.
- **The Bilu–Linial 2-lift spectrum (3.1), then a good signing and bipartite Ramanujan graphs (3.2–3.3)**: 3.1 is independent of Layers 1–2 and needs only `signedAdjMatrix` from MatchingPolynomial. The existence theorem waits on 1.2, 2.2 and 3.1.
