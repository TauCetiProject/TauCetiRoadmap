<!--tauceti-status:v1 {"roadmap":"RamanujanGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: two real-rooted polynomials of one degree are commonly interlaced iff every convex combination is real-rooted","state":"partial"},{"id":"Layer 2","remaining":"2.2: real-rootedness of expected characteristic polynomials of independent rank-one updates (splits_sum_prod_charpoly)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8a39a66f0e4660c52bf436ac994932a6e6b66f3fe1d6dd70a2c35a94e82550e1","roadmap":"RamanujanGraphs","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: RamanujanGraphs

This file documents the status of the RamanujanGraphs roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The polynomial machinery of Marcus–Spielman–Srivastava is half built. The interlacing families theorem (1.1) and the three closure properties of real stability (2.1) are proved. The two-polynomial interlacing criterion (1.2) and the expected characteristic polynomials of rank-one updates (2.2) are not. Nothing has landed for 2-lifts, the existence of bipartite Ramanujan graphs, the Ihara counts, or the regular tree and the Kesten–McKay law.

### Named results

- **The interlacing families theorem** — if every member of a family indexed by assignments has positive leading coefficient and the partial sums at each level are commonly interlaced, then some member has every root at most a root of the total sum. This is MSS Theorem 4.4, proved without their equal-degree hypothesis ([`exists_isRoot_le_of_isInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.exists_isRoot_le_of_isInterlacingFamily)).
- **One level of an interlacing family** — a finite commonly interlaced family with positive leading coefficients has a member whose roots all lie below a root of the family's sum (MSS Lemma 4.2; [`exists_isRoot_le_of_commonlyInterlaced`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#TauCeti.exists_isRoot_le_of_commonlyInterlaced)).
- **Real stability of determinantal polynomials** — for any real symmetric `D`, not necessarily positive semidefinite, the polynomial `det(xI + D + Σ yᵢ aᵢaᵢᵀ)` is real stable ([`Matrix.IsSymm.isRealStable_det`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#Matrix.IsSymm.isRealStable_det)).
- **Directional derivatives preserve real stability** — `p + α∂ⱼp + β∂ₖp` is real stable whenever `p` is and `α, β ≥ 0`. The proof is elementary and avoids the Borcea–Brändén characterization ([`MvPolynomial.IsRealStable.add_pderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable.add_pderiv)).
- **Real specialisation** — a real stable polynomial that is monic in `x` becomes real-rooted in `x` when every other variable is set to a real value. The proof avoids Hurwitz's theorem ([`MvPolynomial.IsRealStable.splits_map_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable.splits_map_eval)).

### Notable definitions and infrastructure

- **Real stability** ([`MvPolynomial.IsRealStable`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/RealStable.html#MvPolynomial.IsRealStable)) means non-vanishing on the product of open upper half-planes, so the zero polynomial is excluded. It is closed under products and contains the variables and nonzero constants, which is enough to start the rank-one-update argument of 2.2.
- **Interlacing families** ([`TauCeti.IsInterlacingFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.IsInterlacingFamily)) are built on [partial sums](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Family.html#TauCeti.partialSum) over assignments and on [common interlacing](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#TauCeti.CommonlyInterlaced). This is the interface that the signings of 3.2 will instantiate with `S k = ℤˣ`.
- **Sorted roots** ([`Polynomial.sortedRoots`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#Polynomial.sortedRoots)) list the real roots with multiplicity in nonincreasing order, which lets "the `j`-th largest root" be stated without junk values.

### Roadmap coverage

Layers 1 and 2 are partial. In Layer 1, 1.1 is done and 1.2 (`commonlyInterlaced_pair_iff`) is missing. In Layer 2, 2.1 is done and 2.2 (`splits_sum_prod_charpoly`) is missing. Layers 3, 4 and 5 are untouched: no declaration for the 2-lift spectrum, the good signing, the existence theorem, the non-backtracking error term, the tree walk counts, the Kesten–McKay moments, McKay's theorem or Serre's theorem has landed.

## The frontier

- **Real-rootedness of expected rank-one updates (2.2)** — every tool from 2.1 is in place. What remains is the matrix-determinant-lemma step, which shows that `det(A + u a aᵀ)` is affine in `u`, and the induction that writes the weighted sum as a specialisation of derivatives applied to the stable determinantal polynomial.
- **Common interlacing of two polynomials (1.2)** — the equivalence between common interlacing and real-rootedness of every convex combination, for monic polynomials of equal degree. The forward direction uses the converse of Cauchy interlacing (EigenvalueAndSingularValueInequalities 3.4). The reverse direction uses Tau Ceti's continuity of roots.
- **The Bilu–Linial 2-lift spectrum (3.1)** — the characteristic polynomial of a 2-lift is that of `G` times that of the signed adjacency matrix. It is independent of Layers 1–2 and needs only `signedAdjMatrix` from MatchingPolynomial.
- **A good signing and bipartite Ramanujan graphs of every degree (3.2–3.3)** — these wait on 1.2, 2.2 and 3.1. They also use the Godsil–Gutman average and the root bound from MatchingPolynomial, the degree-multiplicity count from SpectralGraphBounds, and the Ramanujan–Riemann-hypothesis equivalence from IharaZetaFunction.
- **The tree and the Ihara counts (Layers 4–5)** — these are independent of the interlacing work. The tree walk counts and the closed-walk inequality (5.1) are a self-contained entry point that 5.2–5.4 all need.
