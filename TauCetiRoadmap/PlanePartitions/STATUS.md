<!--tauceti-status:v1 {"roadmap":"PlanePartitions","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"lozenge tilings of the hexagon (§1.5); the lattice and Perm (Fin 3) action of §1.2; the one-row equivalence with partitions (§1.1)","state":"partial"},{"id":"Layer 2","remaining":"the merge bijection (§2.2), the trace and MacMahon generating functions (§2.3), symmetric plane partitions (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"the Hillman–Grassl inverse insertion and bijectivity (§3.2)","state":"partial"}],"readme_sha":"6b0b1ae84c09ea91342ba1f92770fb8f9a082f03b57c35b68a3086c41943fb91","roadmap":"PlanePartitions","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: PlanePartitions

This file documents the status of the PlanePartitions roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** MacMahon's box formula on plane partitions and both hook generating functions of reverse plane partitions are proved, so two of the roadmap's three main theorems hold as stated. All three layers are partial. The lozenge tilings, the merge bijection, the trace generating functions and the bijectivity of the Hillman–Grassl map have not begun.

### Named results

- **MacMahon's box formula** — the size polynomial of the plane partitions with at most a rows, b columns and parts at most c, times `∏_(i<a) ∏_(j<b) [i + j + 1]_q`, equals `∏_(i<a) ∏_(j<b) [i + j + c + 1]_q`, for all sides including zero ([`TauCeti.PlanePartition.boxPoly_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/MacMahon.html#TauCeti.PlanePartition.boxPoly_mul_prod)). At q = 1 it gives [the number of plane partitions in a box](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/MacMahon.html#TauCeti.PlanePartition.card_isInBox_mul_prod).
- **The hook generating function of reverse plane partitions** — `(Σ_π q^|π|) · ∏_(u ∈ μ) (1 − q^(h(u))) = 1` for every Young diagram μ ([`YoungDiagram.powerSeriesMk_natCard_reversePlanePartition_mul_prod_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/ReversePlanePartition.html#YoungDiagram.powerSeriesMk_natCard_reversePlanePartition_mul_prod_hookLength)). It is proved through the stable principal specialization of Schur functions, not through the Hillman–Grassl bijection the roadmap intends.
- **Its positive variant** — with every entry at least one, the same product equals `q^|μ|` ([`YoungDiagram.powerSeriesMk_natCard_isPositive_reversePlanePartition_mul_prod_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/ReversePlanePartition.html#YoungDiagram.powerSeriesMk_natCard_isPositive_reversePlanePartition_mul_prod_hookLength)).
- **Principal specialization by reverse tableaux** — at `x_i = q^i` the Schur polynomial of μ in N variables is the size generating function of the reverse semistandard tableaux of shape μ with entries below N ([`TauCeti.aeval_pow_diagramSchurPoly_eq_sum_boundedReverseSSYT`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/ReverseTableau.html#TauCeti.aeval_pow_diagramSchurPoly_eq_sum_boundedReverseSSYT)).

### Notable definitions and infrastructure

- **The plane partition carrier** — [`TauCeti.PlanePartition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Basic.html#TauCeti.PlanePartition), the finitely supported antitone arrays on ℕ × ℕ with size, trace, shape, transpose, symmetry and [finitely many of each size](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Basic.html#TauCeti.PlanePartition.finite_size_eq). Every count in Layers 1 and 2 is the cardinality of a subtype of it.
- **Solid diagrams and the box model** — [the equivalence with finite lower sets of ℕ³](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Solid.html#TauCeti.PlanePartition.solidEquiv), together with row conjugation, gives the box lemma and the symmetries of the box. [Restriction to the rectangle](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Box.html#TauCeti.PlanePartition.boxEquiv) is how SymmetricFunctions' formula reached plane partitions, and it is also the input the lozenge-tiling bijection will need.
- **The Hillman–Grassl map** — [`hillmanGrassl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HillmanGrassl.html#TauCeti.ReversePlanePartition.hillmanGrassl) runs the path algorithm of EC2. Each path has as many cells as the hook of the recorded cell, the recorded cells come in the stated order, and [`|π| = Σ_u a(u) h(u)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HillmanGrassl.html#TauCeti.ReversePlanePartition.size_eq_sum_hillmanGrassl) holds.

### Roadmap coverage

**Layer 1 is partial.** §§1.3–1.4 are done: the box lemma, the box equivalence, the complement, palindromy, symmetry under the two side swaps, and MacMahon's formula. Most of §1.1 is done, but the equivalence between one-row plane partitions and `Σ n, Nat.Partition n` is not in the tree. §1.2 has solid diagrams as an equivalence onto finite lower sets, together with row conjugation. The pointwise order, the order isomorphism, the distributive lattice and the `Equiv.Perm (Fin 3)` action are missing. §1.5, the lozenge tilings, is untouched.

**Layer 2 is partial.** §2.1 is done. Of §2.2 only the diagram with prescribed Frobenius coordinates, in its sorted-list form, is present ([`YoungDiagram.ofFrobeniusCoordinates`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Frobenius/OfCoordinates.html#YoungDiagram.ofFrobeniusCoordinates)). The merge, §2.3 and §2.4 are untouched.

**Layer 3 is partial.** §3.1 and §3.3 are done. §3.2 has the forward map and its size identity, but not the inverse insertion or bijectivity.

## The frontier

- **Hillman–Grassl bijectivity (§3.2)** — define the reverse path and insertion (`hgRevPath`, `hgInsert`, `hillmanGrasslInv`) and prove that `hillmanGrassl` is a bijection onto `μ.cells → ℕ`. The forward theory is in place, and finishing this would also give the hook generating functions the bijective proof the roadmap asks for.
- **The merge bijection (§2.2)** — `merge ν P Q` with Stanley's (7.98): trace `|ν|`, size `|P| + |Q| + |ν|`, rows and columns read off from `Q(0, 0)` and `P(0, 0)`, and transpose swapping P and Q. Its ingredients are all present: reverse tableaux, row conjugation and Frobenius coordinates from lists.
- **The trace generating function and MacMahon's generating function (§§2.3–2.4)** — these need the merge, plus RSK for matrices of natural numbers with its transpose symmetry, which comes from SchurWeyl §7.2.
- **Lozenge tilings of the hexagon (§1.5)** — the region `H(a, b, c)`, the tiling `T(π)`, its bijectivity, and the transported count. The box model and Tau Ceti's triangular-lattice tilings ([`TauCeti.IsTiling`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Lozenge/Tiling.html#TauCeti.IsTiling)) are both available.
- **The rest of §§1.1–1.2** — the one-row equivalence with partitions, the distributive lattice of plane partitions, and the action of the coordinate permutations.
