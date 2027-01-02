<!--tauceti-status:v1 {"roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"optionally name the explicit chain operators (v + 1)(t − v) of 3.5; only existence is stated","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"f0205fe23aed175d88d828d3eb8b8a870c19e008c6e8ff53bc1e5131a7dde2d7","roadmap":"PeckOrdersAndGaussianUnimodality","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: PeckOrdersAndGaussianUnimodality

This file documents the status of the PeckOrdersAndGaussianUnimodality roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit is reached, and all four layers are done. Sylvester's theorem on the symmetry and unimodality of Gaussian coefficients is proved as the roadmap intends: Young's lattice `L(m, n)` carries an explicit sl₂ structure, so it is Peck by Proctor's criterion, which itself rests on Stanley's criterion. What remains is small: the chain operators of 3.5 appear only through an existence statement.

### Named results

- **Sylvester's theorem** — the coefficients of the Gaussian polynomial `[n k]` do not decrease up to the middle index `k(n − k)/2`. They are also [symmetric about the middle](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Unimodality.html#TauCeti.coeff_gaussianPoly_symm), and the polynomial has [degree `k(n − k)`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Unimodality.html#TauCeti.natDegree_gaussianPoly) ([`TauCeti.monotoneOn_coeff_gaussianPoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Unimodality.html#TauCeti.monotoneOn_coeff_gaussianPoly)).
- **Young's lattice is Peck** — the partitions that fit in an `m × n` box, ordered by containment, form a Peck order of total rank `mn`. So they are rank-symmetric, rank-unimodal and strongly Sperner ([`TauCeti.YoungBox.isPeck`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.isPeck)).
- **Stanley's criterion** — a finite graded order is Peck if some order-raising operator `U` makes each power `U^{R−2i}` a bijection from level `i` onto level `R − i`. The proof extracts disjoint saturated chains from nonzero minors ([`Module.End.IsOrderRaising.isPeck_of_bijOn`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Stanley.html#Module.End.IsOrderRaising.isPeck_of_bijOn)).
- **Proctor's criterion** — over a field of characteristic zero, a finite graded order is Peck of total rank `R` if it carries a raising and lowering pair whose commutator is the grading operator `H_R`. Products of such orders are [again Peck](https://taucetiproject.org/docs/TauCeti/Order/Peck/Product.html#Module.End.IsProctorStructure.isPeck_prod) ([`Module.End.IsProctorStructure.isPeck`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure.isPeck)).
- **The bijectivity theorem for sl₂** — if `H, E, F` satisfy the sl₂ relations, then `E^k` maps the `(−k)`-eigenspace of `H` bijectively onto its `k`-eigenspace. The proof does not use complete reducibility ([`TauCeti.Sl2.bijOn_e_pow_eigenspace_neg`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Lefschetz.html#TauCeti.Sl2.bijOn_e_pow_eigenspace_neg)).

### Notable definitions and infrastructure

- **Proctor structures.** These are pairs of order-raising and order-lowering operators whose commutator is the [grading operator](https://taucetiproject.org/docs/TauCeti/Order/Grade/Operator.html#TauCeti.gradeOp). They are [sl₂-triples](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure.isSl2Triple) for the commutator bracket. Every hypothesis of Layers 3 and 4 is phrased through them ([`Module.End.IsProctorStructure`](https://taucetiproject.org/docs/TauCeti/Order/Peck/Proctor.html#Module.End.IsProctorStructure)).
- **The sl₂ structure on Young's lattice.** The add-box operator gives a cell of content `k` the weight `(n − k)(m + k)`, and the remove-box operator has unit weights. Together they form a [Proctor structure of total rank `mn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.isProctorStructure_raising_cornerWeight_lowering). This uses the [content identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/CornerWeights.html#TauCeti.YoungBox.sum_addable_sub_sum_removable) `∑_addable − ∑_removable = mn − 2|λ|`.
- **The rank-generating function of `L(m, n)`.** Summing `t^|λ|` over the lattice [gives `[m+n m]`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/RankGeneratingFunction.html#TauCeti.YoungBox.sum_X_pow_grade_eq_gaussianPoly). This is what turns the Peck property into statements about Gaussian coefficients.

### Roadmap coverage

All four layers are done.

- **Layer 1** has the Peck predicate and the Sperner property. It also has both checks: the two-element chain, and the [hourglass](https://taucetiproject.org/docs/TauCeti/Examples/Order/Peck.html#TauCeti.Examples.Peck.Hourglass.not_isPeck), which is rank-symmetric but not Peck.
- **Layer 2** has disjoint saturated chains in the injective and surjective cases, and Stanley's criterion. Both checks are formalised. One is the order whose consecutive matchings exist but whose [`U²` is not injective](https://taucetiproject.org/docs/TauCeti/Examples/Order/Peck.html#TauCeti.Examples.Peck.MatchedNonPeck.not_injOn_up_pow_two), and which is not Peck. The other is the two-element chain, with an explicit operator.
- **Layer 3** has 3.1 to 3.5. The Proctor structure on a chain `Fin (t + 1)` is stated only [as an existence result](https://taucetiproject.org/docs/TauCeti/Order/Peck/Chain.html#TauCeti.exists_isProctorStructure_fin), not with the roadmap's explicit weights `(v + 1)(t − v)`.
- **Layer 4** has 4.1 to 4.5: the lattice, its rank-generating function, its sl₂ structure, its Peck property and Sylvester's theorem. The numerical checks in 4.2 and 4.5, such as the coefficients of `[6 3]`, have no named declaration in the index. The example modules may hold them as unnamed examples, but that cannot be confirmed from here.

## The frontier

- **Explicit chain operators (3.5)** — state the operators `U e_v = (v + 1)(t − v) e_{v+1}` and `D e_{v+1} = e_v` on `Fin (t + 1)` by name, and add the `Fin 3` check. Only their existence is recorded now. Nothing downstream depends on this.
- **The Sperner property of `L(m, n)`** — this is a one-line corollary of [the Peck property](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BoxLattice/Operators.html#TauCeti.YoungBox.isPeck) and the [general Sperner bound](https://taucetiproject.org/docs/TauCeti/Order/Peck/Basic.html#TauCeti.IsPeck.card_le_of_isAntichain). The index holds no statement specialised to Young's lattice. It would be a convenience, not a gap in the roadmap.
- **Numerical checks** — the rank numbers of `L(2, 2)` and `L(3, 4)`, and the coefficients of `[6 3]` and `[8 4]`, are not visible as named declarations. Someone should confirm whether the example modules hold them.
