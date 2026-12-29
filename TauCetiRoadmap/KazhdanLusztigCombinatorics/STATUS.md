<!--tauceti-status:v1 {"roadmap":"KazhdanLusztigCombinatorics","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 S₃ check R(e,w₀) = q³−2q²+2q−1; §1.3 comparison with the finite-Weyl KL family of SpringerResolutionAndCharacteristicCycles §11.3","state":"partial"},{"id":"Layer 2","remaining":"§2.3 positive-root/reflection bijection, reflection orders and the increasing-path formula for R̃","state":"partial"},{"id":"Layer 3","remaining":"§3.2 lattice-path polynomials Ψ, Υ and Brenti's formula; §3.3 S₃ and S₄ checks of P","state":"partial"}],"readme_sha":"53e1907c614b31d1ffc8f7285cc29a3b8fe58af8ce4761890efef87afdf03e10","roadmap":"KazhdanLusztigCombinatorics","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: KazhdanLusztigCombinatorics

This file documents the status of the KazhdanLusztigCombinatorics roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for one example and the comparison with a finite-Weyl basis owned by another roadmap. That covers the R-polynomials, the Kazhdan–Lusztig polynomials with their descent recurrence, and the inverse family. Layer 2 has the positive R̃ enumerator and Deodhar's formula, but no reflection orders or increasing paths. Layer 3 has its chain formula but not its lattice-path formula or the small symmetric-group checks.

### Named results

**[Existence and uniqueness of Kazhdan–Lusztig polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PPolynomial.html#CoxeterSystem.existsUnique_pConditions)** — for any Coxeter system, exactly one family is supported on Bruhat order, is one on the diagonal, satisfies 2·deg P(u,v) < ℓ(v) − ℓ(u) on strict intervals, and satisfies q^d P(u,v)(1/q) = Σ R(u,a)P(a,v). Its [constant term is one](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PPolynomial.html#CoxeterSystem.pPolynomial_coeff_zero) on comparable pairs (Björner–Brenti Theorem 5.1.4).

**[The Kazhdan–Lusztig recurrence](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Recurrence.html#CoxeterSystem.pPolynomial_eq_of_isRightDescent)** — at a right descent s of v, P(u,v) = q^(1−c)P(us,vs) + q^c P(u,vs) − Σ μ(z,vs) q^((ℓ(v)−ℓ(z))/2) P(u,z), Theorem 5.1.7. It is derived from the product formula for C_w C_s in the Hecke algebra.

**[The nonrecursive chain formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/ChainTruncation.html#CoxeterSystem.pPolynomial_eq_sum_strictChains_modByMonic)** — for u ≠ v, P(u,v) is the signed sum over strict Bruhat chains of the nested truncated R-polynomials R_C, truncated below half the length difference. This is Theorem 5.5.2 and Corollary 5.5.3, by way of the [chain formula for P − q^d P(1/q)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/ChainTruncation.html#CoxeterSystem.pPolynomial_sub_reflect_eq_sum_strictChains).

**[Inverse Kazhdan–Lusztig polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/QPolynomial.html#CoxeterSystem.qPolynomial_eq_sum_strictChains)** — Q(u,v) is the signed sum of products of P along strict Bruhat chains. The family is [unique](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/QPolynomial.html#CoxeterSystem.existsUnique_qConditions) for the two signed convolution identities with P, and its [coefficients vanish in degrees i with 2i ≥ ℓ(v) − ℓ(u)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/QPolynomial.html#CoxeterSystem.qPolynomial_coeff_eq_zero).

**[Deodhar's formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Distinguished.html#CoxeterSystem.deodhar)** — R̃(u,v) is a sum of powers of q over the distinguished masks of a reduced word for v whose product is u. It holds even in infinite Coxeter groups.

### Notable definitions and infrastructure

**[The Kazhdan–Lusztig basis](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis/Basic.html#CoxeterSystem.kazhdanLusztigBasis)** — the bar-invariant, triangular basis of the Hecke algebra over ℤ[v, v⁻¹]. Its [coordinates are now identified](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis/Polynomial.html#CoxeterSystem.kazhdanLusztigBasis_eq_sum) with v^(ℓ(x)−ℓ(w)) P(x,w)(v²). This is what turns Hecke-algebra identities into polynomial ones, as in the recurrence.

**[Strict chains](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/StrictChain.html#TauCeti.strictChains)** — the finite lists a = a₀ < ⋯ < a_m = b in a locally finite order, with a path expansion of incidence-algebra powers. Both the inverse family and the Layer 3 chain formula are sums over them.

**[The tilde-R polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RtPolynomial.html#CoxeterSystem.rtPolynomial)** — the positive enumerators in ℕ[q], tied to R by a Laurent identity. They are what the increasing-path formula of §2.3 would count.

### Roadmap coverage

**Layer 1 is partial, with two gaps.**
- §1.1 is done.
- §1.2 is done, including the [R-inversion formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.sum_rPolynomial_mul_rPolynomial) and the [Bruhat Möbius function](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.mu_eq_neg_one_pow). The exception is the S₃ value R(e,w₀) = q³ − 2q² + 2q − 1: a search finds only the R̃ value q³ + q.
- §1.3 is done for general Coxeter systems: existence, uniqueness, P(0) = 1, the μ-corrected recurrence and the coordinates of the Kazhdan–Lusztig basis. What remains is the identification with the finite-Weyl family of SpringerResolutionAndCharacteristicCycles §11.3. A search finds no finite-Weyl Kazhdan–Lusztig basis to compare with.
- §1.4 is done as its acceptance clause states it: incidence inverse, both convolution laws, strict-chain formula, Q(0) = 1 and the half-degree bound, plus Q = 1 on intervals of length at most two.

**Layer 2 is partial.** §2.1 and §2.2 are done, but §2.3 has nothing: a search finds no reflection orders, no root/reflection bijection and no increasing-path formula.

**Layer 3 is partial.** §3.1 is done, though its worked example on e < s₁s₂ is not recorded. §3.2 (Ψ, Υ and Brenti's formula) and §3.3 (S₃ and S₄ values of P) have nothing in the tree.

## The frontier

- **Reflection orders and increasing paths (§2.3)** — the positive-root/reflection bijection, reflection orders and R̃ as a sum over increasing Bruhat paths. It consumes RootSystems §§1.1–1.2, and §3.2 depends on it.
- **Lattice paths and descent compositions (§3.2)** — Ψ_α and Υ_α, their refinement inversions and truncation recursion, and Brenti's path formula for P − q^d P(1/q). It needs §2.3; the §3.1 chain formula it parallels is in place.
- **Small symmetric-group checks (§§1.2, 3.1, 3.3)** — R(e,w₀) in S₃, P = 1 on S₃, P = 1 + q at the two S₄ pairs, and the signed sum 1 − q² on e < s₁s₂. Everything they need is present.
- **Finite-Weyl comparison (§1.3)** — identify P with the Kazhdan–Lusztig polynomials of SpringerResolutionAndCharacteristicCycles §11.3. This is blocked until that roadmap supplies its basis. The general-Coxeter half, C_w in terms of P(x,w)(v²), is done.
