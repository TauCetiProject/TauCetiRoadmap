<!--tauceti-status:v1 {"roadmap":"SieveMethodsAndRookTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"f2be7359fe62d2ee43570baf143a10367467471ea28eadb1543459649fa4c6bc","roadmap":"SieveMethodsAndRookTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SieveMethodsAndRookTheory

This file documents the status of the SieveMethodsAndRookTheory roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of all three layers is now in the tree. That covers weighted inclusion–exclusion through the descent-set determinants and their q-analogues, the sieve by involutions through the Garsia–Milne involution principle, and rook theory through Touchard's formula and the Goldman–Joichi–White count of rook-equivalent Ferrers boards.

### Named results

- **Touchard's formula** — for n ≥ 2, the number of permutations w of `{0, …, n − 1}` with w(i) ≠ i and w(i) ≠ i + 1 (mod n) is `Σ_k (−1)^k (2n/(2n − k)) C(2n − k, k) (n − k)!`, with the division proved exact. It is derived from the hit polynomial of the ménage board: [`hitNumber_menageBoard_zero`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Menage.html#TauCeti.hitNumber_menageBoard_zero).
- **The Ferrers factorization** — for weakly increasing column heights b, the rook numbers are the coefficients of `∏ᵢ (x + bᵢ − i)` in the falling-factorial basis (Goldman–Joichi–White; Stanley, Theorem 2.4.1): [`sum_rookNumber_mul_descPochhammer_columnBoard`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Ferrers.html#TauCeti.sum_rookNumber_mul_descPochhammer_columnBoard).
- **Counting rook-equivalent Ferrers boards** — the Young diagrams with the rook numbers of a given one are counted by a product of multiset coefficients (Stanley, Theorem 2.4.4): [`ncard_setOf_rookNumber_cells_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Equivalence.html#YoungDiagram.ncard_setOf_rookNumber_cells_eq). Exactly one of them [has distinct row lengths](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Equivalence.html#YoungDiagram.existsUnique_rookNumber_cells_eq_and_strictAntiOn).
- **The involution principle** — two sign-reversing involutions and a sign-preserving bijection between their sets yield an explicit bijection between their fixed-point sets, found by iterating until the first exit (Garsia–Milne; Stanley (2.32)): [`bijOn_firstExit_fixedPoints`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SignReversingInvolution/InvolutionPrinciple.html#TauCeti.SignReversingInvolution.bijOn_firstExit_fixedPoints).
- **Permutations with a given descent set, by inversions** — `Σ_{D(w) = S} q^{inv(w)}` is the determinant `det [[n − sᵢ, s_{j+1} − sᵢ]_q]` of Gaussian binomials (Stanley (2.21)): [`sum_descentSubset_eq_pow_card_inversions_eq_det_gaussianBinomial_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Determinant.html#TauCeti.sum_descentSubset_eq_pow_card_inversions_eq_det_gaussianBinomial_sub). At q = 1 this gives the binomial determinants (2.16)–(2.17).

### Notable definitions and infrastructure

- **Property-count weights** — [`exactWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight) and its "at least" and "at most" companions, Stanley's `f_=`, `f_≥` and `f_≤`. The sieve formulas, the determinantal sieve and the descent-set determinants are all stated in their terms.
- **Hit numbers and hit polynomials** — [`Finset.hitNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/HitNumber.html#Finset.hitNumber) counts the permutations by how many cells of a board they hit. With the marked-hit count, it gives [Theorem 2.3.1](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/HitNumber.html#Finset.hitPolynomial_eq_sum_rookNumber_mul_factorial), the bridge from rook numbers to restricted permutations.
- **Arcs of a set partition** — [`Finpartition.arcs`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Arcs.html#Finpartition.arcs), the pairs of consecutive points in a block, identifies [set partitions of a chain with order matchings](https://taucetiproject.org/docs/TauCeti/Order/Partition/Arcs.html#Finpartition.equivIsOrderMatching). This is what turns rook placements on the staircase into set partitions, and so gives its Stirling rook numbers.

### Roadmap coverage

All three layers are done.

- **Layer 1**: §§1.1–1.3 were already complete. §1.4 now has the binomial determinants (2.16)–(2.17) with the denominators cleared, the product forms of (2.20), and both q-determinants of (2.21). As the roadmap specifies, Stanley's forms with denominators over ℚ are not stated.
- **Layer 2**: sieve equivalence was already in. It is now joined by the involution principle and its [`Equiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SignReversingInvolution/InvolutionPrinciple.html#TauCeti.SignReversingInvolution.fixedPointsEquiv).
- **Layer 3**: §3.1 and the consecutive-free counts were already in. It now also has:
  - hit numbers with Theorem 2.3.1 and (2.23);
  - the ménage board, its rook numbers `#K(2n, k)` and Touchard's formula;
  - the Ferrers factorization in both the column-height and the Young-diagram form;
  - Corollary 2.4.2, with its bijection to set partitions;
  - Corollary 2.4.3;
  - Theorem 2.4.4 and Corollary 2.4.5.

## The frontier

- **No milestone remains.** Each statement the README asks for has a declaration that realises it. The ménage results exclude n = 1, as the README's own checks require.
- **Downstream use** — the README names LabelledPosetsAndRankSelection as the consumer of the inversion-weighted descent-class formulas. The column-height Ferrers factorization is the form that normal ordering in the Weyl algebra uses. The README places both outside this roadmap.
