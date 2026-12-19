<!--tauceti-status:v1 {"roadmap":"KazhdanLusztigCombinatorics","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 bar involution, twisted convolution, Eulerian/Möbius identities and S₃ check; §1.3 KL existence/uniqueness/recurrence; §1.4 inverse KL family","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"53e1907c614b31d1ffc8f7285cc29a3b8fe58af8ce4761890efef87afdf03e10","roadmap":"KazhdanLusztigCombinatorics","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: KazhdanLusztigCombinatorics

This file documents the status of the KazhdanLusztigCombinatorics roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The R-polynomial family exists. Bruhat intervals are finite (§1.1), and the R-polynomials of an arbitrary Coxeter system are constructed, unique and given their descent recursion, degree and constant term (§1.2). §1.2's bar-involution identities, Eulerian identity and Möbius identity are still open. The Kazhdan–Lusztig family, its inverse, and Layers 2 and 3 have not begun.

### Named results

**[Existence and uniqueness of the R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#CoxeterSystem.existsUnique_rConditions)** — exactly one family of integer polynomials is zero outside Bruhat order, one on the diagonal, and satisfies R(u,v) = R(us,vs) or q·R(us,vs) + (q−1)·R(u,vs) at a right descent s of v. This is Björner–Brenti Theorem 5.1.1 (TauCeti#59191).

**[The R-polynomials in the Hecke algebra](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#CoxeterSystem.basisTw_repr_inverse_Tw_inv)** — over ℤ[v, v⁻¹] with T_s² = (v − v⁻¹)T_s + 1, the coefficient of T_u in the inverse of T_(w⁻¹) is (−1)^(ℓ(u)+ℓ(w)) v^(ℓ(u)−ℓ(w)) R(u,w)(v²). This is where existence comes from, and it settles that the recursion does not depend on the choice of descent.

**[Degree of the R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Degree.html#TauCeti.RConditions.isMonicOfDegree)** — on comparable endpoints R(u,v) is monic of degree ℓ(v) − ℓ(u), with [constant coefficient (−1)^(ℓ(v)−ℓ(u))](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RConditions.html#TauCeti.RConditions.coeff_zero). As a result, [R(u,v) vanishes exactly outside Bruhat order](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#CoxeterSystem.rPolynomial_eq_zero_iff).

**[Finiteness of Bruhat intervals](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat.html#CoxeterSystem.interval_finite)** — every closed Bruhat interval is finite, even in an infinite Coxeter group, and is empty when its endpoints are incomparable.

### Notable definitions and infrastructure

**[The R-polynomial conditions](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RConditions.html#TauCeti.RConditions)** — the support, normalization and right-descent recursion, packaged as a structure whose solutions form a subsingleton. Through [any solution equals the R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#TauCeti.RConditions.eq_rPolynomial), any later family can be identified with R by checking the recursion. That is the route §2.1's R̃ comparison needs.

**[The R-polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/RPolynomial.html#CoxeterSystem.rPolynomial)** — the concrete family, defined by Hecke-algebra coefficients. The convolutions of §1.3 and the enumerators of Layers 2 and 3 will be stated against it.

**[The locally finite order on Bruhat order](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Bruhat.html#CoxeterSystem.bruhatLocallyFiniteOrder)** — gives Bruhat intervals as finite sets. That makes interval sums and Mathlib's incidence algebra and Möbius function available for §§1.2–1.4.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. In §1.2, existence, uniqueness, the descent recursion, monicity, degree, the constant coefficient and R(e,s) = q − 1 are proved. The rest of §1.2 has not landed: the bar involution as a map, the twisted-convolution identity, reciprocal symmetry, the Eulerian and Möbius consequences, and the S₃ check R(e,w₀) = q³ − 2q² + 2q − 1. A search of the tree turned up none of these. §1.3 (Kazhdan–Lusztig existence, uniqueness and recurrence) and the newly specified §1.4 (inverse Kazhdan–Lusztig polynomials via the incidence algebra) have nothing. Layers 2 and 3 are untouched. No R̃ family, distinguished masks, reflection orders, chain formula or lattice-path enumerators were found in the tree.

## The frontier

- **Twisted convolution and the Eulerian/Möbius identities (§1.2)** — prove Σ(−1)^d(u,a) R(u,a)R(a,v) = δ(u,v) and reciprocal symmetry. Then set q = 0 to get Σ(−1)^ℓ(a) = 0 on nontrivial intervals and μ(u,v) = (−1)^d(u,v). The README routes this through a semilinear bar involution with bar² = id. The new description of R as coefficients of the inverse of T_(w⁻¹) is the natural starting point, but no bar map is in the tree yet.
- **The S₃ check (§1.2)** — R(e,w₀) = q³ − 2q² + 2q − 1, now a finite computation with the recursion.
- **The R̃ normalization (§2.1)** — the positive enumerator with recursion R̃(us,vs) + q·R̃(u,vs) and the identity R(u,v)(v²) = v^d R̃(u,v)(v − v⁻¹). It depends only on the R-family, so it can start now, ahead of §1.3.
- **Kazhdan–Lusztig existence and uniqueness (§1.3)** — the truncation construction, including the proof that the upper coefficients satisfy the reciprocal relation, P(u,v)(0) = 1 and the μ-corrected right-descent recurrence. It needs the twisted-convolution and Eulerian identities above. §1.4's inverse family then follows from §1.3.
- **Reflection orders and the positive-root/reflection bijection (§2.3)** — largely independent of the polynomial work, but it consumes positive roots and the sign criterion from RootSystems §§1.1–1.2.
