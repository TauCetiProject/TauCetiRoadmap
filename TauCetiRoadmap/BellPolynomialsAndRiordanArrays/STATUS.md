<!--tauceti-status:v1 {"roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.2: multiplicativity B(f ∘ g) = B(g) B(f) of Bell matrices over every commutative ring, and its inverse-matrix corollary","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"145dd8762bc8b2355472aea93f5f40eebce5f0a2d272958de770b0231129c555","roadmap":"BellPolynomialsAndRiordanArrays","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: BellPolynomialsAndRiordanArrays

This file documents the status of the BellPolynomialsAndRiordanArrays roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the six layers are done: the Riordan arrays and their group (Layers 1–3), the partial and complete Bell polynomials (Layer 4), and the exponential Riordan arrays (Layer 6). Layer 5 is done except for one theorem, the multiplicativity of Bell matrices over every commutative ring.

### Named results

- **The Faà di Bruno formula** — over every commutative ring, if `g(0) = 0` then the exponential coefficients of `f(g)` are `hₙ = ∑ₖ fₖ B_{n,k}(g₁, g₂, …)`. It rests on the powers theorem `n! [tⁿ] gᵏ = k! B_{n,k}(g)`, which holds over the same rings ([`PowerSeries.factorial_mul_coeff_subst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/BellPolynomial/Basic.html#PowerSeries.factorial_mul_coeff_subst)).
- **The moment–cumulant formula** — over a commutative `ℚ`-algebra, `egf μ = exp(egf κ)` exactly when `κₙ = ∑ₖ (−1)^(k−1) (k−1)! B_{n,k}(μ₁, μ₂, …)`. The forward form `μₙ = Yₙ(κ)` holds over any commutative ring ([`egf_eq_subst_exp_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.egf_eq_subst_exp_iff), [`forall_eq_eval_completeBell_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.forall_eq_eval_completeBell_iff)).
- **Rogers' theorem** — a lower triangular matrix with unit diagonal is the matrix of an element of the Riordan group if and only if it has an `A`-sequence ([`exists_toMatrix_eq_iff_exists_aSequence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/ASequence.html#TauCeti.exists_toMatrix_eq_iff_exists_aSequence)).
- **The fundamental theorem of exponential Riordan arrays** — if `f(0) = 0`, then `∑ₖ [g, f]_{n,k} aₖ = n! [tⁿ] g · (egf a)(f)`. The product law `[g, f][e, l] = [g · e(f), l(f)]` follows, as in the ordinary case ([`sum_expRiordanArray_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Exponential/Basic.html#TauCeti.sum_expRiordanArray_mul), [`sum_riordanArray_mul_coeff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Basic.html#TauCeti.sum_riordanArray_mul_coeff)).
- **The Bell matrix** — for `g(0) = 0` the exponential Riordan array `[1, g]` has entries `B_{n,k}(g₁, g₂, …)`. This connects the two halves of the roadmap ([`expRiordanArray_one_eq_eval_partialBell`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Exponential/Basic.html#TauCeti.expRiordanArray_one_eq_eval_partialBell)).

### Notable definitions and infrastructure

- **The partial Bell polynomials** ([`MvPolynomial.partialBell`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/BellPolynomial/Basic.html#MvPolynomial.partialBell)) are defined over a commutative semiring as sums over set partitions, together with the complete Bell polynomials `Yₙ`. They come with the multinomial formula through Mathlib's `Multiset.bell`, which the tree now shows counts partitions with given block sizes. Commuting with coefficient maps lets identities proved in a universal domain descend to every ring.
- **The Riordan group with two faithful representations** ([`RiordanGroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Group.html#TauCeti.RiordanGroup)) is a semidirect product of the units of `R⟦t⟧` by the opposite of the composition group. It acts by ordinary matrices and, through [`toExpMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RiordanArray/Exponential/Group.html#TauCeti.RiordanGroup.toExpMatrix), by exponential matrices. In both cases the truncations to `N × N` blocks multiply as the group does.
- **The cumulant sequence** ([`cumulantSeq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Cumulant.html#TauCeti.cumulantSeq)) is defined for any sequence. Its Möbius form over the partition lattice and its additivity under binomial convolution are proved.

### Roadmap coverage

- **Layers 1, 2, 3, 4 and 6 are done.** This includes the prose corollaries of Layer 6: the exponential `A`-sequence recurrence, the truncations of exponential matrices, and the signed Stirling and Lah arrays. Layer 4 includes the count of maps with prescribed fibre sizes.
- **Layer 5 is done except for 5.2.** Faà di Bruno (5.1), the moment–cumulant formula in Bell-polynomial form (5.3) and all five special values (5.4) are proved. A search of the tree finds no multiplicativity theorem `B_{n,k}(f(g)) = ∑ⱼ B_{n,j}(g) B_{j,k}(f)` (the roadmap's `PowerSeries.eval_partialBell_subst`). The inverse-matrix corollary `B(ḡ) = B(g)⁻¹` is not there either.

## The frontier

- **Multiplicativity of Bell matrices (5.2)**: prove `B_{n,k}(f(g)) = ∑_{j ≤ n} B_{n,j}(g) B_{j,k}(f)` for `g(0) = 0` over every commutative ring. The tools are all in the tree: the powers theorem, Faà di Bruno, and `map_partialBell` for the route through universal coefficients over a characteristic-zero domain. Over a `ℚ`-algebra, an alternative is to combine the product law of exponential Riordan arrays with the Bell-matrix identification.
- **The inverse Bell matrix**: once 5.2 is in place, take `f = ḡ` to get `B(ḡ) = B(g)⁻¹` when `g'(0)` is a unit. Stirling orthogonality, `B(eᵗ − 1) B(log(1 + t)) = 1`, is then a special case. This is also the "Bell matrices multiply" corollary of 6.4.
