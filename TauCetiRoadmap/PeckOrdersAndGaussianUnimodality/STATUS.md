<!--tauceti-status:v1 {"roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"assemble the Proctor structure on L(m, n) (4.3) from the proved criterion and content identity, then its Peck property (4.4) and Sylvester's theorem (4.5)","state":"partial"}],"readme_sha":"f0205fe23aed175d88d828d3eb8b8a870c19e008c6e8ff53bc1e5131a7dde2d7","roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PeckOrdersAndGaussianUnimodality

This file documents the status of the PeckOrdersAndGaussianUnimodality roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear-algebraic theory is done. Layers 1–3 are complete: Peck orders and the Sperner property, Stanley's criterion, and Proctor's sl₂ criterion with its product construction. Layer 4 is partial. Young's lattice, its rank-generating function and the explicit sl₂ operators exist. What remains is to combine the two proved halves of the commutator identity, then derive the Peck property of `L(m, n)` and Sylvester's theorem.

### Named results

- **Stanley's criterion** — a finite graded order is Peck if some order-raising operator `U` makes each power `U^{R−2i}` a bijection from level `i` onto level `R − i`. It is proved over any nontrivial commutative ring, through disjoint saturated chains extracted from nonzero minors ([`Module.End.IsOrderRaising.isPeck_of_bijOn`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Stanley.html#Module.End.IsOrderRaising.isPeck_of_bijOn)).
- **Proctor's criterion** — over a field of characteristic zero, a finite graded order carrying a raising and lowering pair whose commutator is the grading operator `H_R` is Peck of total rank `R` ([`Module.End.IsProctorStructure.isPeck`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure.isPeck)).
- **Products of Proctor orders are Peck** — the Kronecker sum of two Proctor structures is one on the product, so the product order is Peck of rank `r + s` ([`Module.End.IsProctorStructure.isPeck_prod`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Product.html#Module.End.IsProctorStructure.isPeck_prod)).
- **The bijectivity theorem for sl₂** — if `H, E, F` satisfy the sl₂ relations, then `E^k` maps the `(−k)`-eigenspace of `H` bijectively onto its `k`-eigenspace, without complete reducibility. This is the hard-Lefschetz step inside Proctor's criterion ([`TauCeti.Sl2.bijOn_e_pow_eigenspace_neg`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Lefschetz.html#TauCeti.Sl2.bijOn_e_pow_eigenspace_neg)).
- **The rank-generating function of Young's lattice** — summing `t^|λ|` over the partitions in an `m × n` box gives the Gaussian polynomial `[m+n m]` ([`TauCeti.YoungBox.sum_X_pow_grade_eq_gaussianPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/RankGeneratingFunction.html#TauCeti.YoungBox.sum_X_pow_grade_eq_gaussianPoly)).

### Notable definitions and infrastructure

- **Proctor structures.** A pair of order-raising and order-lowering operators whose commutator is the [grading operator](https://taucetiproject.org/docs/TauCeti/Order/Grade/Operator.html#TauCeti.gradeOp) `e_x ↦ (2·grade x − R) e_x`. Such pairs are [sl₂-triples](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure.isSl2Triple) for the commutator Lie bracket. Every hypothesis of Layers 3 and 4 is phrased in terms of this structure ([`Module.End.IsProctorStructure`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure)).
- **Paths from minors.** A nonzero minor of `A^n` gives a family of length-`n` paths from its columns to its rows, matched up to a permutation. This is the Cauchy–Binet step that turns full rank into disjoint saturated chains ([`Matrix.exists_embedding_of_det_submatrix_pow_ne_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Paths.html#Matrix.exists_embedding_of_det_submatrix_pow_ne_zero)).
- **Young's lattice and its operators.** `L(m, n)` is modelled as antitone sequences of parts with the pointwise order. Its covers are [exactly the additions of one box](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Basic.html#TauCeti.YoungBox.covBy_iff_exists_addCell). It carries the weighted [add-box operator](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.raising) and the [remove-box operator](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.lowering) of 4.3.

### Roadmap coverage

**Layers 1, 2 and 3 are done.**
- Layer 1 has the Peck predicate, the Sperner property and the chain check.
- Layer 2 has disjoint saturated chains in both the injective and the surjective cases, across any number of levels, together with Stanley's criterion.
- Layer 3 has the grading operator and Proctor structures as sl₂-triples (3.1), the bijectivity theorem (3.2) and Proctor's criterion (3.3). It also has the Kronecker-sum product (3.4), and a Proctor structure on every chain `Fin (t + 1)` (3.5), stated as an existence result.

**Layer 4 is partial.**
- 4.1 and 4.2 are done.
- For 4.3, the operators are defined and shown to be order-raising and order-lowering. Two results are proved: the pair is a Proctor structure [exactly when the corner sums differ correctly](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.isProctorStructure_raising_lowering_iff), and the [content identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/CornerWeights.html#TauCeti.YoungBox.sum_addable_sub_sum_removable) `∑_addable − ∑_removable = mn − 2|λ|`. The index holds no theorem stating the conclusion outright.
- The Peck property of `L(m, n)` (4.4) and Sylvester's theorem (4.5) are not in the index.

## The frontier

- **The sl₂ structure on `L(m, n)` (4.3)** — combine the Proctor-structure criterion for the Young operators with the content identity, and state that the add-box and remove-box operators form a Proctor structure of total rank `mn`. Both ingredients are proved.
- **`L(m, n)` is Peck (4.4)** — once 4.3 is stated, this is one application of Proctor's criterion.
- **Sylvester's theorem (4.5)** — derive the symmetry and unimodality of the coefficients of `[n k]` from 4.4 and the rank-generating function. The degree formula `natDegree [n k] = k(n − k)` is also still needed. The index has the polynomial symmetry [`[n n−k] = [n k]`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.html#TauCeti.gaussianPoly_symm), but no degree lemma.
