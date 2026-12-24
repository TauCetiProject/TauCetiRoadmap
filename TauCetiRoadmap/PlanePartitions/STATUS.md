<!--tauceti-status:v1 {"roadmap":"PlanePartitions","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the plane partition carrier, solid diagrams and row conjugation, the box model, MacMahon's box formula on it, and the lozenge tilings of a hexagon","state":"untouched"},{"id":"Layer 2","remaining":"reverse semistandard tableaux, the merge bijection, the trace generating function and MacMahon's generating function, symmetric plane partitions","state":"untouched"},{"id":"Layer 3","remaining":"the Hillman–Grassl correspondence (§3.2) and the hook generating functions of reverse plane partitions (§3.3)","state":"partial"}],"readme_sha":"6b0b1ae84c09ea91342ba1f92770fb8f9a082f03b57c35b68a3086c41943fb91","roadmap":"PlanePartitions","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: PlanePartitions

This file documents the status of the PlanePartitions roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening section of Layer 3 has landed: reverse plane partitions with their finiteness and their three basic equivalences. The Hillman–Grassl correspondence, the hook generating functions, and all of Layers 1 and 2 (the plane partition carrier, the box and lozenge results, reverse tableaux, the merge bijection and MacMahon's generating function) have not begun.

### Notable definitions and infrastructure

- **Reverse plane partitions** — [`TauCeti.ReversePlanePartition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition) is a filling of a Young diagram that weakly increases along rows and columns, extended by zero off the diagram, with its [size](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.size) and the [finiteness of each shape and size](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.finite_size_eq). These are the objects the Hillman–Grassl map acts on, and the finiteness makes every coefficient of the hook generating functions a `Nat.card`.
- **The shift to positive fillings** — [`shiftEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.shiftEquiv) adds one on every cell and [raises the size by |μ|](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.size_shiftEquiv). It is the step that will turn the first hook identity of §3.3 into the second, for positive reverse plane partitions.
- **Semistandard tableaux as reverse plane partitions** — [`ssytEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.ssytEquiv) subtracts the row index, and [the entry sums differ by n(μ)](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.sum_eq_size_ssytEquiv_add). It ties the hook generating function here to the stable principal specialization of Schur functions that SymmetricFunctions owns, and gives the [finiteness of semistandard tableaux of fixed shape and sum](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#SemistandardYoungTableau.finite_sum_eq). The [transpose](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/ReversePlanePartition.html#TauCeti.ReversePlanePartition.transposeEquiv) onto the transposed shape completes §3.1.

### Roadmap coverage

Layer 3 is partial: §3.1 is done, while §3.2 (the Hillman–Grassl map and its inverse) and §3.3 (the hook generating functions) have nothing in the tree. Layers 1 and 2 are untouched. The tree has no plane partition carrier on finitely supported arrays over ℕ × ℕ, no solid diagrams or row conjugation, no box equivalence or lozenge-tiling bijection, no reverse semistandard tableaux and no merge. Some suppliers are in place, though. SymmetricFunctions' MacMahon box formula for antitone maps on a rectangle, [`TauCeti.sum_planePartition_mul_prod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/PlanePartition.html#TauCeti.sum_planePartition_mul_prod), is there, along with Tau Ceti's hook lengths and the lozenge-tiling lattice. Its `TauCeti.PlanePartition` is the box model of that supplier, not this roadmap's §1.1 carrier.

## The frontier

- **The Hillman–Grassl map (§3.2)** — define the path algorithm and its reverse insertion on `ReversePlanePartition μ`, and prove that each step removes exactly one hook length, that `|π| = Σ_u a(u) h(u)`, and that the map is a bijection onto `μ.cells → ℕ`. Everything it needs, §3.1 and `YoungDiagram.hookLength` with `card_hook`, is now present.
- **The hook generating functions (§3.3)** — `(Σ_n #{π | |π| = n} qⁿ) · ∏_u (1 − q^(h(u))) = 1`, and its positive variant with `q^(|μ|)` via the shift. Blocked only on §3.2.
- **The plane partition carrier (§1.1)** — the antitone finitely supported arrays on ℕ × ℕ with size, trace, shape, transpose and finiteness of each size. Everything else in Layers 1 and 2 waits on it.
- **The box model and MacMahon's formula (§§1.3–1.4)** — once §1.1 exists, transport the supplier's box formula, `TauCeti.sum_planePartition_mul_prod`, through the restriction and zero-extension equivalence.
- **Reverse semistandard tableaux (§2.1)** — `ReverseSSYT μ`, its bounded version, and complementation onto `TauCeti.BoundedSSYT`. This is independent of Layer 1 and is the first step towards the merge bijection and MacMahon's generating function.
