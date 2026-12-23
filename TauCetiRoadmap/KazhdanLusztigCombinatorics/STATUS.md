<!--tauceti-status:v1 {"roadmap":"KazhdanLusztigCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 S₃ check of R; §1.3 μ-corrected recurrence and KL-basis comparison; §1.4 inverse KL family","state":"partial"},{"id":"Layer 2","remaining":"§2.3 positive-root/reflection bijection, reflection orders and the increasing-path formula for R̃","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"53e1907c614b31d1ffc8f7285cc29a3b8fe58af8ce4761890efef87afdf03e10","roadmap":"KazhdanLusztigCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KazhdanLusztigCombinatorics

This file documents the status of the KazhdanLusztigCombinatorics roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The R-polynomial and Kazhdan–Lusztig polynomial families of an arbitrary Coxeter system are constructed, unique and normalized. The bar involution, the R-inversion formula and the Eulerian and Möbius identities for Bruhat intervals are proved. The positive R̃ enumerator and Deodhar's formula are done. Still open: the μ-corrected recurrence for P, the inverse family of §1.4, reflection orders and increasing paths, and all of Layer 3.

### Named results

**[Existence and uniqueness of Kazhdan–Lusztig polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PPolynomial.html#CoxeterSystem.existsUnique_pConditions)** — for any Coxeter system, exactly one family is supported on Bruhat order, is one on the diagonal, satisfies 2·deg P(u,v) < ℓ(v) − ℓ(u) on strict intervals, and satisfies q^d P(u,v)(1/q) = Σ_(u≤a≤v) R(u,a)P(a,v). Its [constant term is one](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PPolynomial.html#CoxeterSystem.pPolynomial_coeff_zero) on comparable pairs. This is Björner–Brenti Theorem 5.1.4 (TauCeti#61720).

**[The inversion formula for R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.sum_rPolynomial_mul_rPolynomial)** — Σ_(u≤a≤v) (−1)^(ℓ(a)−ℓ(u)) R(u,a)R(a,v) = δ(u,v). It follows from bar² = id once the [bar involution is written in R-polynomial coordinates](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.basisTw_repr_bar_Tw).

**[The Möbius function of Bruhat order](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.mu_eq_neg_one_pow)** — μ(u,v) = (−1)^(ℓ(v)−ℓ(u)). It is derived from the fact that [Bruhat intervals are Eulerian](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Inversion.html#CoxeterSystem.sum_neg_one_pow_length_eq_zero), which in turn comes from setting q = 0 in the inversion formula, as the README requires.

**[Deodhar's formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Distinguished.html#CoxeterSystem.deodhar)** — R̃(u,v) is a sum of powers of q over the distinguished masks of a reduced word for v with product u. It holds [even in an infinite Coxeter group](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Distinguished.html#CoxeterSystem.finite_distinguishedMasks), where these masks form a finite set (TauCeti#62202).

**[Existence and uniqueness of the R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#CoxeterSystem.existsUnique_rConditions)** — the unique family with Bruhat support, diagonal one and the two-case right-descent recursion. It is [monic of degree ℓ(v) − ℓ(u)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Degree.html#TauCeti.RConditions.isMonicOfDegree) and [reciprocally symmetric](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Reciprocity.html#CoxeterSystem.reflect_rPolynomial).

### Notable definitions and infrastructure

**[The bar map on the Hecke algebra](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Bar.html#CoxeterMatrix.HeckeAlgebra.bar)** — the semilinear ring endomorphism sending T_s to its inverse. It is an involution, and it drives both the R-inversion formula and the comparison with a Kazhdan–Lusztig basis.

**[The Kazhdan–Lusztig conditions](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PConditions.html#TauCeti.PConditions)** — support, diagonal, strict degree bound and reciprocal identity, packaged as a structure whose solutions form a subsingleton. To identify any other family with P, it is enough to check these conditions, which is how a comparison with a Hecke-algebra basis would go.

**[The tilde-R polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RtPolynomial.html#CoxeterSystem.rtPolynomial)** — the positive enumerators in ℕ[q], tied to R by [a Laurent identity](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RtPolynomial.html#CoxeterSystem.toLaurent_expand_rPolynomial_eq). They are what the path enumerators of §2.3 and §3.2 will count.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. §1.2 is done except the S₃ check R(e,w₀) = q³ − 2q² + 2q − 1: the tree holds only the R̃ value q³ + q, and a search found no statement of the R value. In §1.3, existence by truncation, uniqueness, the degree bound and P(0) = 1 are done. Two parts of §1.3 are missing. The first is the μ-corrected right-descent recurrence of Theorem 5.1.7. The second is the comparison with the Kazhdan–Lusztig basis, C′_y = Σ v^(ℓ(x)−ℓ(y)) P(x,y)(v²) H_x. §1.4, the inverse Kazhdan–Lusztig family, has nothing in the tree. Layer 2 is partial. §2.1 (R̃, its recursion, parity, degree, the Laurent identity and the S₃ check) and §2.2 (distinguished masks, prefix bijections and Deodhar's formula) are done. §2.3 has nothing: no reflection orders, no positive-root/reflection bijection and no increasing-path formula. Layer 3 is untouched. A search turned up no chain enumerator R_C, no lattice-path polynomials Ψ and Υ, and no S₄ checks.

## The frontier

- **The Kazhdan–Lusztig recurrence (§1.3)** — prove the right-descent recurrence P(u,v) = q^(1−c)P(us,vs) + q^c P(u,vs) − Σ μ(z,vs) q^((ℓ(v)−ℓ(z))/2) P(u,z), with parity compatibility of the half-exponents settled first. Everything it consumes is now in place.
- **Inverse Kazhdan–Lusztig polynomials (§1.4)** — the incidence-algebra inverse J of P, both convolution laws, the strict-chain formula for Q, Q(0) = 1 and the strict half-degree bound. Its inputs are present: P, P(0) = 1 and the Bruhat Möbius function.
- **Chains and truncation (§3.1)** — the signed chain enumerator for P(u,v) − q^d P(u,v)(1/q) and the nonrecursive formula for P. It needs only §1.3, so it can start now.
- **Comparison with the Kazhdan–Lusztig basis (§1.3)** — the tree has a [Kazhdan–Lusztig basis](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis.html#CoxeterSystem.kazhdanLusztigBasis) of the Hecke algebra over ℤ[v, v⁻¹], characterized by bar-invariance and triangularity. No theorem yet identifies its coordinates with P(x,y)(v²), and nothing yet compares it with the finite-Weyl basis of SpringerResolutionAndCharacteristicCycles §11.3.
- **Reflection orders and increasing paths (§2.3)** — the positive-root/reflection bijection, reflection orders and R̃ as a sum over increasing Bruhat paths. It consumes RootSystems §§1.1–1.2, and §3.2's lattice-path formula depends on it.
