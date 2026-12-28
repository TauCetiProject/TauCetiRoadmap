<!--tauceti-status:v1 {"roadmap":"SieveMethodsAndRookTheory","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: descent-set determinants (2.16)–(2.17) and their q-analogues (2.20)–(2.21)","state":"partial"},{"id":"Layer 2","remaining":"§2.2: the Garsia–Milne involution principle (bijection Fix τ → Fix τ' by first exit)","state":"partial"},{"id":"Layer 3","remaining":"hit numbers and Thm 2.3.1, ménage board and Touchard, Ferrers factorization (Thm 2.4.1, Cor 2.4.2–2.4.3), rook equivalence (Thm 2.4.4, Cor 2.4.5)","state":"partial"}],"readme_sha":"f2be7359fe62d2ee43570baf143a10367467471ea28eadb1543459649fa4c6bc","roadmap":"SieveMethodsAndRookTheory","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: SieveMethodsAndRookTheory

This file documents the status of the SieveMethodsAndRookTheory roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the descent-set determinants of §1.4. Layer 2 is done except for the Garsia–Milne involution principle. Layer 3 has its foundations: rook numbers, rook polynomials and the consecutive-free subset counts are in, but hit numbers, the ménage formula, the Ferrers factorization and rook equivalence are not.

### Named results

- **The sieve formula** — the weight of the objects with none of the properties is the alternating sum, over sets Y of properties, of the weight of the objects having every property in Y (Stanley (2.5)): [`exactWeight_empty_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight_empty_eq_sum).
- **The determinantal sieve** — when the "at most" weights factor along the gaps of a cut sequence, the exact weight is the determinant of those factors (Stanley, Proposition 2.2.6). The proof goes through the subset expansion of a unit Hessenberg determinant: [`exactWeight_eq_mul_det`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DeterminantalSieve.html#TauCeti.exactWeight_eq_mul_det).
- **Inclusion–exclusion without signs** — the objects with no property, together with the pairs (x, Y) with Y an odd-size subset of the properties of x, are in explicit bijection with the pairs with Y of even size. This yields (2.30): [`exactWeight_empty_add_sum_odd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SignReversingInvolution/Sieve.html#TauCeti.exactWeight_empty_add_sum_odd).
- **Sieve equivalence** — bijections `X ≃ X'` and `Y ≃ Y'`, with Y finite, give an explicit bijection between the complements by iterating a return map until it first leaves Y' (Gordon; Stanley (2.33)): [`Equiv.bijOn_firstExit_sieveReturn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SieveEquivalence.html#Equiv.bijOn_firstExit_sieveReturn).
- **Rook numbers are matching numbers** — the number of ways to place k nonattacking rooks on a board equals the number of k-edge matchings of its bipartite row–column graph: [`Finset.rookNumber_eq_matchingCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/BoardGraph.html#Finset.rookNumber_eq_matchingCount).

### Notable definitions and infrastructure

- **Property-count weights** — [`exactWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight), [`atLeastWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.atLeastWeight) and [`atMostWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.atMostWeight), Stanley's `f_=`, `f_≥` and `f_≤`. The determinantal sieve, the signless sieve and, eventually, the hit-number identities are all phrased in these terms.
- **First exit along an orbit** — [`Function.firstExit`](https://taucetiproject.org/docs/TauCeti/Dynamics/FirstExit.html#Function.firstExit) is the first point of a forward orbit that satisfies a predicate. A general bijection theorem for it, [`Set.BijOn.firstExit`](https://taucetiproject.org/docs/TauCeti/Dynamics/FirstExit.html#Set.BijOn.firstExit), drives sieve equivalence and is the natural tool for the involution principle.
- **Rook numbers and rook polynomials** — [`Finset.rookNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Basic.html#Finset.rookNumber) and [`Finset.rookPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Rook/Basic.html#Finset.rookPolynomial) for arbitrary boards in a product. They come with the cell recurrence, invariance under relabelling and transposition, and multiplicativity over boards that share no row or column, which is what hit numbers and Ferrers boards will be built on.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1–§1.3 are done. That covers the inversion formulas, the polynomial sieve, the symmetric case with [the inverse Pascal matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Binomial.html#TauCeti.Matrix.inv_of_choose), Proposition 2.2.2 as [an iterated forward difference](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.card_filter_eq_empty_eq_fwdDiff_iter), cut sequences and the determinantal sieve.
- §1.4 is still open: I found no descent-set determinants and no q-analogues.

**Layer 2 is partial.**
- §2.1 is done.
- From §2.2, sieve equivalence and (2.34) are done, but the involution principle is not: I found no bijection from the fixed points of one sign-reversing involution to those of another.

**Layer 3 is partial.**
- §3.1 is done.
- From §3.3, the linear and circular consecutive-free counts, Lemma 2.3.4 in both forms, are done.
- Not yet in: hit numbers (§3.2); the ménage board and Touchard's formula; the column-height boards and Theorem 2.4.1 with Corollaries 2.4.2–2.4.3 (§3.4).
- In §3.5, the count of [Young diagrams with a prescribed multiset of `rowLen j + j`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/YoungDiagram.html#YoungDiagram.ncard_setOf_map_rowLen_add_eq) is in, but it is not yet connected to rook equivalence.

## The frontier

- **The involution principle (§2.2)** — what remains is the Garsia–Milne bijection: `x ↦ firstExit (f ∘ τ ∘ f⁻¹ ∘ τ')` from `Fix τ` onto `Fix τ'`, together with its `Equiv`. The first-exit bijection theorem is already there, so this should be short.
- **Hit numbers and Theorem 2.3.1 (§3.2)** — still needed: `hitNumber`, the marked-hit count `Σ_j C(j, k) N_j = r_k (n − k)!`, and the polynomial form (2.22)–(2.23). These need only §3.1.
- **The ménage problem (§3.3)** — the subset counts are in. Still needed: the ménage board, its rook numbers `#K(2n, k)` and Touchard's formula. This waits on §3.2.
- **The Ferrers factorization and rook equivalence (§3.4–§3.5)** — still needed: `columnBoard`, Theorem 2.4.1 in the falling-factorial basis, the staircase and Stirling numbers, and Corollary 2.4.3. Joining Corollary 2.4.3 to the existing Young-diagram count would give Theorem 2.4.4.
- **Descent-set determinants (§1.4)** — still needed: `β_n(S)` as determinants of binomial coefficients (2.16)–(2.17) and of Gaussian binomials (2.20)–(2.21). The determinantal sieve, [the descent classes](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Class.html#TauCeti.betaDescent) and their [multinomial formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Class.html#Composition.alphaDescent_eq_multinomial) are already in the tree. The q-version also needs the inversion generating function of words.
