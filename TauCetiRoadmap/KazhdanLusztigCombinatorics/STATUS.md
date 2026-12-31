<!--tauceti-status:v1 {"roadmap":"KazhdanLusztigCombinatorics","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 comparison with the finite-Weyl KL family of SpringerResolutionAndCharacteristicCycles §11.3","state":"partial"},{"id":"Layer 2","remaining":"§2.3 directed Bruhat graph, increasing-label paths and the increasing-path formula for R̃","state":"partial"},{"id":"Layer 3","remaining":"§3.2 descent compositions of Bruhat paths and Brenti's formula for P − q^d P(1/q)","state":"partial"}],"readme_sha":"53e1907c614b31d1ffc8f7285cc29a3b8fe58af8ce4761890efef87afdf03e10","roadmap":"KazhdanLusztigCombinatorics","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: KazhdanLusztigCombinatorics

This file documents the status of the KazhdanLusztigCombinatorics roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the comparison with a finite-Weyl basis that another roadmap owns. Layer 1 covers the R-polynomials, the Kazhdan–Lusztig polynomials with their descent recurrence, the inverse family and every listed example. Layers 2 and 3 are partial, and both stop at the same place. Reflection orders and Brenti's lattice-path polynomials are in, but increasing Bruhat paths are not, so neither the increasing-path formula for R̃ nor Brenti's formula for P exists yet.

### Named results

**[Existence and uniqueness of Kazhdan–Lusztig polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/PPolynomial.html#CoxeterSystem.existsUnique_pConditions)** — for any Coxeter system there is exactly one family with these properties: it is supported on Bruhat order, equals one on the diagonal, has 2·deg P(u,v) < ℓ(v) − ℓ(u) on strict intervals, and satisfies q^d P(u,v)(1/q) = Σ R(u,a)P(a,v). Its constant term is one (Björner–Brenti Theorem 5.1.4).

**[The Kazhdan–Lusztig recurrence](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Recurrence.html#CoxeterSystem.pPolynomial_eq_of_isRightDescent)** — at a right descent s of v, P(u,v) = q^(1−c)P(us,vs) + q^c P(u,vs) − Σ μ(z,vs) q^((ℓ(v)−ℓ(z))/2) P(u,z) (Theorem 5.1.7). The proof reads it off the product C_w C_s in the Hecke algebra.

**[The nonrecursive chain formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/ChainTruncation.html#CoxeterSystem.pPolynomial_eq_sum_strictChains_modByMonic)** — for u ≠ v, P(u,v) is a signed sum over strict Bruhat chains of the nested truncated R-polynomials R_C, cut off below half the length difference (Theorem 5.5.2, Corollary 5.5.3).

**[Inverse Kazhdan–Lusztig polynomials](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/QPolynomial.html#CoxeterSystem.qPolynomial_eq_sum_strictChains)** — Q(u,v) is the signed sum of products of P along strict Bruhat chains. Q is [unique](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/QPolynomial.html#CoxeterSystem.existsUnique_qConditions) for the two signed convolution identities with P, has constant term one, and its coefficients vanish whenever 2i ≥ ℓ(v) − ℓ(u).

**[Deodhar's formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Distinguished.html#CoxeterSystem.deodhar)** — R̃(u,v) is a sum of powers of q over the distinguished masks of a reduced word for v whose product is u. It holds in infinite Coxeter groups too.

### Notable definitions and infrastructure

**[The Kazhdan–Lusztig basis](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis/Basic.html#CoxeterSystem.kazhdanLusztigBasis)** — the bar-invariant triangular basis of the Hecke algebra over ℤ[v, v⁻¹]. Its [coordinates are v^(ℓ(x)−ℓ(w)) P(x,w)(v²)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis/Polynomial.html#CoxeterSystem.kazhdanLusztigBasis_eq_sum), which turns Hecke-algebra identities into polynomial ones.

**[The bijection between positive roots and reflections](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/Reflection/Basic.html#CoxeterSystem.posGeometricRootsEquiv)** — β = ρ(w)αᵢ ↦ w sᵢ w⁻¹, for any Coxeter system, with the sign criterion for ℓ(w t_β) < ℓ(w). On top of it, [reflection orders](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/Reflection/Order.html#CoxeterSystem.IsReflectionOrder) are defined by convex betweenness and [always exist](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/Reflection/Order.html#CoxeterSystem.exists_isReflectionOrder). These are the labels that increasing paths need.

**[Brenti's polynomials Ψ_α](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/CompositionPolynomial.html#Composition.psiPolynomial) and [Υ_α](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/CompositionPolynomial.html#Composition.upsilonPolynomial)** — signed sums over unit-step lattice paths, indexed by compositions. They come with their refinement inversions and the [truncation recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/CompositionPolynomial.html#Composition.psiPolynomial_single_append). Brenti's formula would sum them over Bruhat paths.

### Roadmap coverage

**Layer 1 is partial, with one gap.**
- §1.1, §1.2 and §1.4 are done. §1.2 includes the S₃ value [R(e, w₀) = q³ − 2q² + 2q − 1](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/SymmetricGroup.html#TauCeti.rPolynomial_one_revPerm_three).
- §1.3 is done for general Coxeter systems.
- The gap is the identification of P with the finite-Weyl Kazhdan–Lusztig family of SpringerResolutionAndCharacteristicCycles §11.3. A search of the tree finds no such finite-Weyl basis.

**Layer 2 is partial.**
- §2.1 and §2.2 are done.
- §2.3 has the root/reflection bijection, reflection orders with their existence and conjugation laws, and the lexicographic example.
- §2.3 lacks the directed Bruhat graph, increasing-label paths and the formula R̃(u,v) = Σ_Δ q^length(Δ).

**Layer 3 is partial.**
- §3.1 is done, including its worked example on e < st.
- §3.3 is done: P is one on comparable pairs of S₃, and [P(2134, 4231)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/SymmetricGroup.html#TauCeti.pPolynomial_2134_4231) = [P(1324, 3412)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/SymmetricGroup.html#TauCeti.pPolynomial_1324_3412) = 1 + q in S₄.
- §3.2 has Ψ, Υ, their inversions, the recursion and the small values.
- §3.2 lacks descent compositions of Bruhat paths, the parity bound and Brenti's formula for P − q^d P(1/q).

## The frontier

- **Increasing Bruhat paths (§2.3)** — define the directed Bruhat graph x → xt for reflections t with ℓ(x) < ℓ(xt), labelled by a reflection order. Then prove that R̃(u,v) counts increasing paths by q^length, with independence from the order coming from the comparison with §2.1. The bijection and the reflection orders this needs are in place.
- **Brenti's lattice-path formula (§3.2)** — attach to each Bruhat path its descent composition and prove the parity of d − length(Δ). Then prove P − q^d P(1/q) = Σ_Δ q^((d−length Δ)/2) Υ_C(Δ). The formula needs the paths of §2.3; Ψ and Υ and their identities are ready.
- **Finite-Weyl comparison (§1.3)** — identify P with the Kazhdan–Lusztig polynomials of SpringerResolutionAndCharacteristicCycles §11.3. This is blocked until that roadmap supplies its basis. The general-Coxeter half, which expresses C_w in terms of P(x,w)(v²), is done.
