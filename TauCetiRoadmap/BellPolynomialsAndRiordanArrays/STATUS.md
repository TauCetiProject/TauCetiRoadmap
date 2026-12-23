<!--tauceti-status:v1 {"roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"partialBell and completeBell with the block-size count, multinomial formula, homogeneity, recurrence, powers and binomial convolution","state":"untouched"},{"id":"Layer 5","remaining":"Faà di Bruno, multiplicativity of Bell matrices, the inverse moment–cumulant formula and special values; all wait on Layer 4","state":"untouched"},{"id":"Layer 6","remaining":"expRiordanArray, its fundamental theorem and product, toExpMatrix, and the Pascal, Stirling, Lah and Bell arrays","state":"untouched"}],"readme_sha":"f0a414482ccf8e2cd8f20cdc877e02f209540f98756083c75a71b1724abe3208","roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: BellPolynomialsAndRiordanArrays

This file documents the status of the BellPolynomialsAndRiordanArrays roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Riordan-array half is complete. Layers 1–3 (Riordan arrays, the Riordan group and its subgroups, and `A`- and `Z`-sequences up to Rogers' theorem) are proved. The Bell-polynomial half, Layers 4–6, has not begun: there are no Bell polynomials, no Faà di Bruno formula, no cumulants and no exponential Riordan arrays.

### Named results

- **Rogers' theorem**: a lower triangular matrix with unit diagonal is the matrix of an element of the Riordan group if and only if it has an `A`-sequence. The source's hypothesis `a₀ ≠ 0` is derived here rather than assumed ([`exists_toMatrix_eq_iff_exists_aSequence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.exists_toMatrix_eq_iff_exists_aSequence)).
- **The fundamental theorem of Riordan arrays**: if `h(0) = 0`, then `∑ₖ d_{n,k} aₖ = [tⁿ] d A(h)` for every power series `A`. The product law `(d, h)(e, g) = (d · e(h), g(h))` follows from it ([`sum_riordanArray_mul_coeff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.sum_riordanArray_mul_coeff), [`sum_riordanArray_mul_riordanArray`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.sum_riordanArray_mul_riordanArray)).
- **The `Z`-sequence**: a matrix with unit diagonal has exactly one `Z`-sequence. For a group element its generating function satisfies `d (1 − t Z(h)) = d(0)` ([`existsUnique_zSequence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.existsUnique_zSequence), [`d_mul_one_sub_X_mul_subst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.RiordanGroup.d_mul_one_sub_X_mul_subst)).
- **Truncation**: the upper left `N × N` blocks of Riordan matrices multiply as the group elements do, for every `N` ([`submatrix_toMatrix_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup.submatrix_toMatrix_mul)).
- **The Appell–Lagrange factorisation**: the Appell subgroup is normal, and every element factors as `(d, h) = (d, t)(1, h)` ([`exists_mem_appellSubgroup_mul_mem_lagrangeSubgroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup.exists_mem_appellSubgroup_mul_mem_lagrangeSubgroup)).

### Notable definitions and infrastructure

- **The Riordan group** ([`RiordanGroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup)) is the semidirect product of the units of `R⟦t⟧` by the opposite of the composition group of formal coordinates. Because it is built this way, the group axioms and the inverse `(1/d(h̄), h̄)` come from Mathlib's semidirect-product API. A faithful matrix representation is proved on top. This is the object that Layer 6's exponential matrices and the FiniteOperatorCalculus roadmap will act through.
- **The `A`-series** ([`aSeries`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.RiordanGroup.aSeries)) is `A = t/h̄`. It is characterised as the unique solution of `h = t A(h)`, which is the form that Lagrange inversion consumes.
- **The Lagrange embedding** ([`lagrangeHom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup.lagrangeHom)), `h ↦ (1, h̄)`, is an injective homomorphism from formal coordinates onto the Lagrange subgroup.

### Roadmap coverage

Layers 1, 2 and 3 are done. Every named target is in the tree, including the Bell-subgroup factorisation `(d, h) = (td/h, t)(h/t, h)` and the Appell isomorphism with `R⟦t⟧ˣ`. Layers 4, 5 and 6 are untouched. A search of the tree finds no `partialBell`, `completeBell`, Faà di Bruno formula for power series, moment–cumulant formula, `expRiordanArray` or `toExpMatrix`.

## The frontier

- **Partial Bell polynomials (4.1–4.3)**: define `MvPolynomial.partialBell` as a sum over set partitions. Then prove that `Multiset.bell` counts partitions with given block sizes, the multinomial formula, and homogeneity, weight and scaling. Layer 4 depends only on Mathlib and on the exponential generating function `egf` of [ExponentialFormulaAndLabelledStructures], which is already in the tree ([`TauCeti.egf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf)).
- **The recurrence and powers (4.4–4.5)**: prove `B_{n+1,k+1} = ∑ᵣ (n choose r) x_{r+1} B_{n−r,k}` and `n! [tⁿ] gᵏ = k! B_{n,k}(g)` over every commutative ring. Then define complete Bell polynomials and prove their binomial convolution. The powers theorem feeds both 5.1 and 6.4.
- **Faà di Bruno and Bell matrices (5.1–5.2)**: prove `hₙ = ∑ₖ fₖ B_{n,k}(g)` for `h = f(g)`, and the multiplicativity `B(f ∘ g) = B(g) B(f)`. Both wait on Layer 4.
- **The inverse moment–cumulant formula (5.3)**: over a `ℚ`-algebra, `egf μ = exp(egf κ)` if and only if `κₙ = ∑ₖ (−1)^(k−1)(k − 1)! B_{n,k}(μ)`. This waits on Layer 4.
- **Exponential Riordan arrays (Layer 6)**: define `expRiordanArray` and prove its fundamental theorem and product, then build `toExpMatrix` on the existing Riordan group. The 6.4 identifications (Pascal, Stirling and Bell matrix) need Layer 4 and the Stirling suppliers.
