<!--tauceti-status:v1 {"roadmap":"MatroidKazhdanLusztigPolynomials","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"a named parallel relation with its equivalence laws and a simplification proved simple","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"general [t] and [t²] formulas in flat-pair counts (§2.2); direct-sum multiplicativity of Q and Q = 1 for Boolean matroids (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"uniform generating function (§3.2); braid characteristic product, braid recurrence, generating function and Stirling flat counts (§3.3)","state":"partial"}],"readme_sha":"7daf193fa674848dfe2014a0e4ca9314459c2aa04768fe1fb15d1273abc269ba","roadmap":"MatroidKazhdanLusztigPolynomials","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: MatroidKazhdanLusztigPolynomials

This file documents the status of the MatroidKazhdanLusztigPolynomials roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the matroid Kazhdan–Lusztig polynomial exists, is unique, and depends only on the lattice of flats. Layers 0 and 2 are mostly done. Layer 0 still lacks a named simplification, and Layer 2 lacks the general linear and quadratic coefficient formulas and the product formula for Q. In Layer 3 the uniform recursion is done, but the generating functions and the braid recurrences have not begun.

### Named results

- **Existence and uniqueness of the matroid Kazhdan–Lusztig polynomial** — a family satisfying rank-zero normalisation, the strict half-degree bound and the flat recursion [exists](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Existence.html#TauCeti.exists_isKL) and is [unique](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniqueness.html#TauCeti.isKL_unique) on finite loopless matroids (EPW Theorem 2.2).
- **The characteristic-polynomial cancellation** — in positive rank, the sum over flats F of the reversed χ of M|F times χ of M/F is zero ([`Matroid.sum_reflect_characteristicPolynomial_restrict_mul_contract`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/CharacteristicPolynomial/Interval.html#Matroid.sum_reflect_characteristicPolynomial_restrict_mul_contract)). This is EPW Lemma 2.1.
- **Multiplicativity over direct sums** — the Kazhdan–Lusztig polynomial of M ⊕ N is the product of those of M and N ([`Matroid.kazhdanLusztigPolynomial_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Sum.html#Matroid.kazhdanLusztigPolynomial_sum)).
- **Reciprocity for the inverse Kazhdan–Lusztig polynomial** — (−t)^r Q_M(t⁻¹) equals the signed sum over flats of Q of M|F, times t^(r − rk F), times the reversed χ of M/F ([`Matroid.neg_one_pow_mul_reflect_inverseKazhdanLusztigPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Inverse/Reciprocity.html#Matroid.neg_one_pow_mul_reflect_inverseKazhdanLusztigPolynomial)). Together with the degree bound and normalisation, this [characterises Q uniquely](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Inverse/Reciprocity.html#TauCeti.isInvKL_unique), as BHMPW Remark 1.16 states.
- **The uniform coefficient recursion** — the coefficients of P_{m,d} for U_{d,m+d} in degrees 2i < d satisfy EPW's binomial–multinomial recursion with the range condition restored ([`TauCeti.coeff_uniformKazhdanLusztigPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniform.html#TauCeti.coeff_uniformKazhdanLusztigPolynomial)). It yields the [closed form 1 + (C(m+d, m+1) − (m+d))t](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniform.html#TauCeti.uniformKazhdanLusztigPolynomial_eq_one_add) at ranks three and four.

### Notable definitions and infrastructure

- **The lattice of flats** [`Matroid.Flat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Lattice.html#Matroid.Flat) is a graded, upper-semimodular, locally finite lattice, and each of its intervals [is the flat lattice of an interval minor](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Interval.html#Matroid.Flat.iccOrderIso).
- **The Kazhdan–Lusztig function** [`Matroid.kazhdanLusztigIncidence`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Incidence.html#Matroid.kazhdanLusztigIncidence) places P of (M↾G)／F at each pair F ≤ G. It is a unit of the incidence algebra, and its sign-twisted inverse is [the inverse function](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Inverse/Basic.html#Matroid.inverseKazhdanLusztigIncidence). The recursion and reciprocity become convolution identities.
- **Reversal on polynomial incidence algebras** [`IncidenceAlgebra.reflect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Reflect.html#IncidenceAlgebra.reflect) reverses each entry in degree ρ b − ρ a. Under degree bounds it is multiplicative, which turns reciprocity for the inverse family into uniqueness of inverses.

### Roadmap coverage

Layer 1 is done. That covers the §1.1 cancellation, existence, uniqueness, and invariance under lattice isomorphism, relabelling and restriction to parallel-class representatives.

Layer 0 is partial. The flat lattice, interval minors, direct-sum isomorphisms (including those for the restrictions and contractions of a sum) and the representative-restriction isomorphism are all in place. A named parallel relation with its equivalence laws, and a simplification proved simple, were not found.

Layer 2 is partial:

- §2.1 is done, both for χ and for P.
- §2.2 has the constant coefficient and P = 1 up to rank two. The general formulas for [t]P and [t²]P in flat-pair counts W_(i,j) were not found.
- §2.3 is done except for direct-sum multiplicativity of Q and Q = 1 for Boolean matroids. Done here are the inverse, the strict-chain expansion, the degree bound, reciprocity, uniqueness, and the constant term (−1)^r μ with its positivity.

Layer 3 is partial:

- §3.1 is done: the uniform matroid, its characteristic polynomial, the recursion and the linear coefficient.
- §3.2 has not begun.
- §3.3 has only the flat–partition isomorphism [`Matroid.Flat.braidOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic/Partition.html#Matroid.Flat.braidOrderIso) and the rank/block count.

## The frontier

- **Inverse family on direct sums (§2.3)** — prove Q_(M₁⊕M₂) = Q_M₁·Q_M₂, and hence Q = 1 for Boolean matroids. The proof for P on the product flat lattice is the model.
- **Linear and quadratic coefficients (§2.2)** — prove [t]P_M = W_(0,d−1) − W_(0,1) and the five-term formula for [t²]P_M from the coefficient recursion [`Matroid.coeff_kazhdanLusztigPolynomial_of_two_mul_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Existence.html#Matroid.coeff_kazhdanLusztigPolynomial_of_two_mul_lt). Flat-pair counts are needed first.
- **Parallel classes and simplification (§0.1)** — define parallelism on nonloops and build a simplification proved simple. Invariance of P and Q under restriction to representatives is already proved.
- **Uniform generating function (§3.2)** — prove the formal identity for Φ_m in ℤ[t,t⁻¹][[u]] from the uniform recursion. This needs power-series substitution and binomial-series identities.
- **Braid characteristic product and recurrence (§3.3)** — prove χ_(M_n) = ∏_(j<n)(t − j) on the partition flats, then the restriction and contraction descriptions by block type. Related ingredients exist elsewhere in the tree: [flat counts S(n, j) for a linear model of the complete graphic matroid](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Linear/CompleteGraph.html#Matroid.IsLinearMatroid.card_flat_eRk_eq_completeGraphVector), and the [chromatic polynomial of the complete graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Basic.html#SimpleGraph.chromaticPolynomial_top). Neither is yet tied to the cycle matroid used here.
