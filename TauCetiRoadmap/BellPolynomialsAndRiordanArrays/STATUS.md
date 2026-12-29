<!--tauceti-status:v1 {"roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"partialBell and completeBell, the Multiset.bell count, multinomial formula, homogeneity, recurrence, powers over every ring, binomial convolution","state":"untouched"},{"id":"Layer 5","remaining":"Faà di Bruno with Bell polynomials, multiplicativity of Bell matrices, special values, and 5.3 restated via partialBell; all wait on Layer 4","state":"partial"},{"id":"Layer 6","remaining":"expRiordanArray, its fundamental theorem and product, toExpMatrix, and the Pascal, Stirling, Lah and Bell arrays","state":"untouched"}],"readme_sha":"145dd8762bc8b2355472aea93f5f40eebce5f0a2d272958de770b0231129c555","roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: BellPolynomialsAndRiordanArrays

This file documents the status of the BellPolynomialsAndRiordanArrays roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Riordan-array half is complete: Layers 1–3 are proved, up to Rogers' theorem and the `Z`-sequence. The moment–cumulant formula of Layer 5 is now proved too, but in set-partition form, because the Bell polynomials themselves do not exist yet. Layer 4 (partial and complete Bell polynomials) and Layer 6 (exponential Riordan arrays) have not begun.

### Named results

- **The moment–cumulant formula**: over a commutative ring, `μ` is the block-product sum of `κ` exactly when `κ` is the cumulant sequence of `μ`. In exponential generating functions this is `egf μ = exp(egf κ)`. The explicit inverse `κₙ = ∑ₖ (−1)^(k−1) (k−1)! ∑_{P, k blocks} ∏ μ_{|B|}` and the Möbius form are proved with it ([`eq_blockProductSum_iff_eq_cumulantSeq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.eq_blockProductSum_iff_eq_cumulantSeq), [`egf_eq_subst_exp_iff_eq_cumulantSeq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.egf_eq_subst_exp_iff_eq_cumulantSeq), [`cumulantSeq_eq_sum_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.cumulantSeq_eq_sum_Icc)).
- **Rogers' theorem**: a lower triangular matrix with unit diagonal is the matrix of an element of the Riordan group if and only if it has an `A`-sequence ([`exists_toMatrix_eq_iff_exists_aSequence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.exists_toMatrix_eq_iff_exists_aSequence)).
- **The fundamental theorem of Riordan arrays**: if `h(0) = 0`, then `∑ₖ d_{n,k} aₖ = [tⁿ] d A(h)`, and the product law `(d, h)(e, g) = (d · e(h), g(h))` follows ([`sum_riordanArray_mul_coeff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.sum_riordanArray_mul_coeff)).
- **The `Z`-sequence**: a matrix with unit diagonal has exactly one `Z`-sequence. For a group element, its generating function satisfies `d (1 − t Z(h)) = d(0)` ([`existsUnique_zSequence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.existsUnique_zSequence)).
- **The Appell–Lagrange factorisation**: the Appell subgroup is normal, and every element factors as `(d, h) = (d, t)(1, h)` ([`exists_mem_appellSubgroup_mul_mem_lagrangeSubgroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup.exists_mem_appellSubgroup_mul_mem_lagrangeSubgroup)).

### Notable definitions and infrastructure

- **The Riordan group** ([`RiordanGroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup)) is a semidirect product of the units of `R⟦t⟧` by the opposite of the composition group of formal coordinates. Its group law and the inverse `(1/d(h̄), h̄)` come from the semidirect-product API, and it has a faithful matrix representation whose truncations multiply correctly. Layer 6's exponential matrices will be built on it.
- **The cumulant sequence** ([`cumulantSeq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.cumulantSeq)) is defined for any sequence and commutes with ring homomorphisms. Its exponential generating function is the logarithm of that of the moments. The additivity of cumulants under binomial convolution is also proved.
- **The compositional formula** ([`egf_sum_finpartition_eq_subst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_sum_finpartition_eq_subst)), `egf(∑_π f(|π|) ∏ g(|B|)) = (egf f)(egf g)`, is the set-partition form of Faà di Bruno summed over `k`. With the `k`-block exponential formula [`factorial_mul_coeff_egf_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow), it supplies most of the combinatorics that Layers 4 and 5 need. Both are owned by ExponentialFormulaAndLabelledStructures and SymbolicMethodAndCombinatorialClasses.

### Roadmap coverage

- **Layers 1, 2 and 3 are done.**
- **Layer 5 is partial.** The headline of 5.3, the inverse moment–cumulant formula, is proved with `B_{n,k}(μ)` written out as a sum over partitions into `k` blocks. Its Möbius-form and additivity corollaries are proved as well. Still missing are:
  - the Faà di Bruno formula with Bell polynomials over every commutative ring (5.1);
  - the multiplicativity of Bell matrices (5.2);
  - the special values (5.4);
  - the restatement of 5.3 through `partialBell`.
- **Layers 4 and 6 are untouched.** A search of the tree finds no `partialBell`, `completeBell`, `expRiordanArray` or `toExpMatrix`, and no counting interpretation of `Multiset.bell`.

## The frontier

- **Partial Bell polynomials (4.1–4.3)**: define `MvPolynomial.partialBell` as the sum over partitions of `Fin n` into `k` blocks. Then prove relabelling, boundary values, the block-size count `Multiset.bell`, the multinomial formula, homogeneity, weight and scaling. Grouping partitions by their number of parts is already in the tree ([`sum_finpartition_eq_sum_range_card_parts`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Finpartition.html#Finset.sum_finpartition_eq_sum_range_card_parts)).
- **The recurrence and powers over every ring (4.4–4.5)**: the `k`-block exponential formula already gives `n! [tⁿ] gᵏ = k! B_{n,k}(g)` in unfolded form for `egf`s over a `ℚ`-algebra. What remains is to state it with `partialBell` and extend it to every commutative ring through universal coefficients. After that come the recurrence, `completeBell` and its binomial convolution.
- **Restating 5.3 with Bell polynomials**: once `partialBell` exists, the target `egf_eq_subst_exp_iff` should follow from [`cumulantSeq_eq_sum_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.cumulantSeq_eq_sum_Icc) by unfolding the definition.
- **Faà di Bruno and Bell matrices (5.1–5.2, 5.4)**: prove `hₙ = ∑ₖ fₖ B_{n,k}(g)` for `h = f(g)` over every commutative ring, then `B(f ∘ g) = B(g) B(f)`, then the special values. All of these wait on the powers theorem of 4.4.
- **Exponential Riordan arrays (Layer 6)**: define `expRiordanArray`, prove its conjugation, fundamental theorem and product, and build `toExpMatrix` on the existing Riordan group. The Pascal and Stirling arrays need only 6.1 and the existing column generating functions. The Bell-matrix identification needs 4.4.
