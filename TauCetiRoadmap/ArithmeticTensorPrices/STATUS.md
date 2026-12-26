<!--tauceti-status:v1 {"roadmap":"ArithmeticTensorPrices","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"closedness of the dual group (1.1); the sup-norm, ellipsoid, Gaussian and mesh forms (1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"independence of the field (2.2), common denominators (2.4), the adelic covering exists_mem_closedBalls (2.5)","state":"partial"},{"id":"Layer 3","remaining":"the Frobenius form 3.3(b), flattenings of products of labels (3.4), sharpness (3.5)","state":"partial"},{"id":"Layer 4","remaining":"modularity of flattening ranks, flatRank_le_of_dyadicLE (4.2)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"block families (8.2), local and cut prices (8.4), geometric prices (8.5)","state":"partial"},{"id":"Layer 9","remaining":"sums, labels, wires and moving legs (9.2); prices for the trivial absolute value (9.3)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"656436767b5d24f9598147df0b044901fe54496b7cfe27af6fc6e7f16173811d","roadmap":"ArithmeticTensorPrices","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: ArithmeticTensorPrices

This file documents the status of the ArithmeticTensorPrices roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two headline statements are proved: transference for additive subgroups and the rank bound under two errors. Layers 1–4 and 8–9 are partial, each with its foundations in place. Layers 5–7 and 10–12 have not begun: the crossing rule, tables, block discounts, elementary divisors, the archimedean obstruction and the product-formula bounds.

### Named results

- **The transference theorem for additive subgroups** — if ⟨y, x⟩ lies within 1/8 of ℤ for every dual vector y of norm at most H, then x lies within n²/H of Γ. Γ may be any additive subgroup, neither discrete nor spanning ([`exists_mem_norm_sub_le_of_forall_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Transference/Euclidean.html#ZLattice.exists_mem_norm_sub_le_of_forall_dual)).
- **The rank under a small and a divisible error** — if I_N = Z + G + E with Z in p^(−b)ℤ, G in p^qℤ and E of small ℓ¹ size, then Z has rank at least (qN − ε₁·log_p e)/(q + b), with ε₁ the ℓ¹ size of E. The Lean statement imposes the ℓ¹ condition row by row ([`le_rank_of_add_add_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/TwoErrors.html#Matrix.le_rank_of_add_add_eq_one)).
- **Divisible minors** — a matrix of small rank plus a matrix in an ideal has its determinant in a computable power of that ideal, which is the arithmetic input to the rank bound ([`det_add_mem_pow_of_rank_map_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/IdealDivisibility.html#Matrix.det_add_mem_pow_of_rank_map_le)).
- **Small scalars** — the adelic Minkowski lemma with closed bounds: radii of large enough weighted sum admit a nonzero a ∈ K inside every local ball ([`exists_ne_zero_forall_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Minkowski/SmallScalar.html#TauCeti.GlobalNumberFields.exists_ne_zero_forall_norm_le)).
- **The logarithmic Euclidean height splits over the places** — h₂ is the archimedean size arch plus the logarithms of the largest degree-normalised absolute values at the finite places ([`logb_height2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Arakelov/Arch.html#TauCeti.logb_height2)). With the degree-normalised product formula ([`finsum_log_normAbs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/Height.html#TauCeti.GlobalNumberFields.finsum_log_normAbs)), this is 2.1.

### Notable definitions and infrastructure

- **The two-error comparison ⪯₂** ([`DyadicLE`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/DyadicLE.html#TauCeti.CoordTensor.DyadicLE)): powers of X are P-close to few dyadic restrictions of the same powers of Y. It is shown to be reflexive and implied by dyadic restriction, all that 4.2 needs from it.
- **Flexible prices** ([`IsFlexiblePrice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/FlexiblePrice.html#TauCeti.IsFlexiblePrice)): functions on tensors over a nonarchimedean valued field, additive under ⊗ and not increased by integral restrictions. The entry size is one, every flexible price lies above it, and simple tensors have forced values. This is the base on which local, cut and geometric prices are to be built.
- **The soft maximum on ℝ ∪ {−∞}** ([`softMax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum/WithBot.html#TauCeti.softMax)), with associativity, homogeneity and the mean bound. Local prices and samples rely on these laws.

### Roadmap coverage

- **Layer 1** is partial, with the transference theorem done. The closedness of Γ* is not in the tree index, and neither are the sup-norm, ellipsoid, Gaussian and mesh forms 1.3–1.5. The primitive-dual-vector splitting of 1.1 is proved.
- **Layer 2** has 2.1 and 2.3. Independence of the field (2.2), common denominators (2.4) and the adelic covering `exists_mem_closedBalls` (2.5) are not in the index.
- **Layer 3** has 3.1, all of 3.2 and 3.3(a). The Frobenius form 3.3(b), the flattening form 3.4 and the sharpness examples 3.5 remain.
- **Layer 4** has 4.1. The modularity of flattening ranks (4.2) remains.
- **Layer 8** has the soft maximum (8.1) and flexible prices (8.3). Block families, local and cut prices, and geometric prices (8.2, 8.4, 8.5) are absent.
- **Layer 9** has 9.1. Parts 9.2–9.3 wait on local prices.
- **Layers 5–7 and 10–12** are untouched. A search found no crossing-rule terms, tables, block discounts, rectangular elementary divisors, `HasArchObstruction`, `HeightInequality` or `IsSample`.

## The frontier

- **Modularity of flattening ranks (4.2, `flatRank_le_of_dyadicLE`)**: every input is now present: ⪯₂, the unit-determinant bound of 3.2(b) and the flattening rank. What remains is the contradiction argument of the route.
- **Block families, local prices and cut prices (8.2, 8.4)**: `IsBlockFamily`, `IsLocalPrice`, `cutPrice` and `isLocalPrice_cutPrice`. These sit on the landed soft maximum and flexible prices, and they unlock 9.2–9.3 and the forced values of Layer 10.
- **Elementary divisors over a valuation ring (10.1)**: the square Smith normal form over valuation rings is in the library. What remains is the rectangular factorisation M = U·D·V, the minors characterisation and the perturbation clause.
- **The corollaries of transference (1.3–1.5)**: the sup-norm and ellipsoid forms follow formally from the proved theorem, and the Gaussian form follows from the ellipsoid form. Mesh separation also needs integral bases and trace duals.
- **The adelic covering (2.5)**: small scalars and the density of K in the finite adeles are present. The covering-radius transference of GeometryOfNumbersAndQuadraticArithmetic 4.4.14 (`covering_dual_transference`) is not in the tree index, and that blocks this target.
