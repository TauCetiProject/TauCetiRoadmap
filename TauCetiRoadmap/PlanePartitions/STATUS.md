<!--tauceti-status:v1 {"roadmap":"PlanePartitions","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: pointwise order, order isomorphism with finite lower sets, distributive lattice, and the Equiv.Perm (Fin 3) action","state":"partial"},{"id":"Layer 2","remaining":"§2.3 untouched (matrix equivalence, trace, bounded-rows and MacMahon generating functions); §2.4's equivalence onto symmetric matrices","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"6b0b1ae84c09ea91342ba1f92770fb8f9a082f03b57c35b68a3086c41943fb91","roadmap":"PlanePartitions","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: PlanePartitions

This file documents the status of the PlanePartitions roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's three main theorems are proved: MacMahon's box formula, together with its lozenge-tiling count, and the Hillman–Grassl correspondence, so Layer 3 is done. The first main theorem, the trace generating function of plane partitions with bounded rows and columns, is still missing, along with MacMahon's generating function. Its symmetric analogue is proved. Layers 1 and 2 are partial.

### Named results

- **The Hillman–Grassl correspondence** — the path algorithm is a bijection from the reverse plane partitions of shape μ onto `μ.cells → ℕ`, inverted by insertion along reverse paths, with `|π| = Σ_u a(u) h(u)` ([`TauCeti.ReversePlanePartition.hillmanGrassl_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HillmanGrassl/Bijective.html#TauCeti.ReversePlanePartition.hillmanGrassl_bijective)).
- **MacMahon's box formula** — the size polynomial of the plane partitions in the a × b × c box, times `∏_(i<a) ∏_(j<b) [i + j + 1]_q`, is `∏_(i<a) ∏_(j<b) [i + j + c + 1]_q`, for all sides including zero ([`TauCeti.PlanePartition.boxPoly_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/MacMahon.html#TauCeti.PlanePartition.boxPoly_mul_prod)).
- **Plane partitions in a box are lozenge tilings of a hexagon** — sending π to the lozenges seen on its stack of cubes is a bijection onto the tilings of the hexagon with sides a, b, c, a, b, c ([`TauCeti.PlanePartition.boxTiling_bijOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Hexagon.html#TauCeti.PlanePartition.boxTiling_bijOn)), so [the number of tilings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Hexagon.html#TauCeti.card_isTiling_hexRegion_mul_prod) is MacMahon's product.
- **The merge bijection** — merging the columns of two reverse tableaux of a common shape ν as Frobenius coordinates is a bijection onto plane partitions, with trace |ν|, size `|P| + |Q| + |ν|`, and transpose exchanging P and Q ([`TauCeti.ReverseSSYT.merge_bijective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Merge.html#TauCeti.ReverseSSYT.merge_bijective)).
- **The trace generating function of symmetric plane partitions** — with at most r rows, `(Σ q^(tr π) x^|π|) · ∏_(i<r) (1 − q x^(2i+1)) · ∏_(i<j<r) (1 − q² x^(2(i+j+1))) = 1` ([`TauCeti.PlanePartition.powerSeriesMk_sum_natCard_isSymmetric_numRows_le_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Symmetric/GeneratingFunction.html#TauCeti.PlanePartition.powerSeriesMk_sum_natCard_isSymmetric_numRows_le_mul_prod)). The product over all symmetric plane partitions is also proved, degree by degree ([`trunc_powerSeriesMk_natCard_isSymmetric_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Symmetric/GeneratingFunction.html#TauCeti.PlanePartition.trunc_powerSeriesMk_natCard_isSymmetric_mul_prod)).

### Notable definitions and infrastructure

- **The plane partition carrier** — [`TauCeti.PlanePartition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Basic.html#TauCeti.PlanePartition), finitely supported antitone arrays on ℕ × ℕ with size, trace, shape and transpose. [Solid diagrams](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Solid.html#TauCeti.PlanePartition.solidEquiv) identify it with the finite lower sets of ℕ³.
- **The height function of a plane partition** — [`lozengeHeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/LozengeTiling.html#TauCeti.PlanePartition.lozengeHeight) reads the surface of the stack of cubes as a height function on the triangular lattice. It links plane partitions to the height-function theory of lozenge tilings, through which the tiling bijection is proved.
- **Merging a tableau with itself** — [`mergeSelfEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PlanePartition/Symmetric/Merge.html#TauCeti.ReverseSSYT.mergeSelfEquiv) identifies symmetric plane partitions with single reverse tableaux of all shapes, refined by trace and number of rows. It is the input to the symmetric generating functions.

### Roadmap coverage

**Layer 3 is done**: reverse plane partitions (§3.1), the Hillman–Grassl bijection with its inverse (§3.2), and both hook generating functions (§3.3). The [bijective hook-weighted count](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/ReversePlanePartition.html#YoungDiagram.natCard_reversePlanePartition_eq_natCard_weight_hookLength) is in the tree.

**Layer 1 is partial.** §1.1, §§1.3–1.4 and §1.5 are done, including the one-row equivalence and the tiling bijection and count. §1.2 has solid diagrams and row conjugation, but no order on plane partitions, no order isomorphism, no distributive lattice and no `Equiv.Perm (Fin 3)` action.

**Layer 2 is partial.** §2.1 and §2.2 are done, including the bounded merge. §2.4's generating functions are proved, but the equivalence onto symmetric matrices that it asks for is not in the tree. §2.3 is untouched: the tree has no equivalence onto matrices `Fin r × Fin c →₀ ℕ`, no trace generating function for r rows and c columns, no generating function for at most r rows, and no MacMahon generating function.

## The frontier

- **The trace generating function (§2.3)** — the r × c equivalence onto matrices with `tr π = Σ A` and `|π| = Σ A(i, j)(i + j + 1)`, then the product `∏ (1 − q x^(i+j+1))`. The roadmap's route composes the bounded merge, which is in place, with complementation and RSK for matrices of natural numbers from SchurWeyl §7.2.
- **MacMahon's generating function and the bounded-rows product (§2.3)** — these follow from the trace generating function by letting c and then r grow, degree by degree.
- **The symmetric-matrix equivalence (§2.4)** — the generating functions are proved, but the equivalence the section states is not. It would come from restricting the §2.3 equivalence at c = r, using the transpose symmetry of RSK.
- **The lattice and the coordinate permutations (§1.2)** — the pointwise order, solid diagrams as an order isomorphism onto finite lower sets, the distributive lattice, and the `Equiv.Perm (Fin 3)` action whose two transpositions act as the transpose and as row conjugation.
