<!--tauceti-status:v1 {"roadmap":"WeightsInEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"tensor, determinant and twist weights; the §1.4 induction formula; §1.5 characters; the §1.6 equivalence for representations; the §§1.7–1.8 comparisons","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e810bbbe2c7e110b13559dc18811a7b6159a4ef81ed71eb2496d4e6a5615284d","roadmap":"WeightsInEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: WeightsInEtaleCohomology

This file documents the status of the WeightsInEtaleCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has started. Its numerical core is in place: the purity, chosen-embedding purity and integral-polynomial predicates of §1.2, with the subquotient, extension, direct-sum and duality behaviour of §1.3. Layers 2–6 have not begun. None of the three main theorems has been reached: purity at good reduction, the Ramanujan bound of Suggested.lean, or the local theorem for Hilbert modular forms.

### Named results

- **Purity along a short exact sequence** — given an exact sequence 0 → σ → ρ → τ → 0 of representations, ρ is pure of weight w outside T exactly when it is unramified there and σ and τ are both pure of weight w ([`isPureOutside_iff_of_exact`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.isPureOutside_iff_of_exact)). The same holds for ι-purity.
- **Weight of the dual** — a representation's dual is pure of weight w exactly when the representation is pure of weight −w, because geometric Frobenius acts on the dual by the inverse eigenvalues ([`isPureOutside_dual_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.isPureOutside_dual_iff)).
- **Uniqueness of the weight** — a pure representation of positive rank has only one weight once some place lies outside the exceptional set. Rank zero is excluded on purpose, because it is pure of every weight ([`IsPureOutside.unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.IsPureOutside.unique)).
- **The cyclic-block determinant** — if a linear map cycles through f summands of equal rank, its characteristic polynomial is that of its f-th power on one summand with X^f substituted for X. This is the linear algebra behind the §1.4 induction formula ([`charpoly_eq_expand_charpoly_restrict_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/CyclicBlock.html#LinearMap.charpoly_eq_expand_charpoly_restrict_pow)).
- **The quartic with no Weil-number root** — no root of X⁴ − X³ − X² − X + 1 is a Weil number, since one of its conjugates lies on the unit circle and another is a real number greater than 1. This is the README's example separating chosen-embedding purity from all-embeddings purity ([`not_isWeilNumber_of_aeval_…`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Embedding.html#TauCeti.not_isWeilNumber_of_aeval_X_pow_four_sub_X_pow_three_sub_X_sq_sub_X_add_one_eq_zero)).

### Notable definitions and infrastructure

- **Purity outside a set of places** ([`IsPureOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.IsPureOutside)): the representation is unramified away from T, and every Frobenius eigenvalue there is a Weil number of weight w. It is equivalent to the README's form, in which each Frobenius element is a pure endomorphism ([`isPureOutside_iff_isPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity/Operations.html#Representation.isPureOutside_iff_isPure)).
- **Purity for a chosen embedding** ([`IsIotaPureOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.IsIotaPureOutside)): a real weight read through one complex embedding, with no claim that the eigenvalues are algebraic.
- **Integral Frobenius polynomials** ([`HasIntegralCharpolyOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Purity.html#Representation.HasIntegralCharpolyOutside)): the condition that each Frobenius characteristic polynomial comes from a monic polynomial in ℤ[X].

### Roadmap coverage

Layer 1 is partial. §1.2 is done in the numerical form: the three predicates are defined and stable under enlarging T, all-embeddings purity implies chosen-embedding purity, and weights are unique. The trivial representation, rank zero and character lines are worked out. The adapter to actual number-field places is not established here. §1.3 has subquotients, extensions, direct sums and duals for both purity predicates, but only direct sums for integral polynomials. Tensor products, determinants, Tate twists and the rational-integrality lemma for subquotients are missing. §1.4 has the cyclic-block determinant but neither the restriction statement nor the induction formula. §1.6 has the Weil-number embedding criteria and the quartic, but not the equivalence for representations. Of the §1.1 checks, only the trivial-representation polynomial is established. §§1.5, 1.7 and 1.8 are untouched. Layers 2 through 6 are untouched.

## The frontier

- **Remaining operations on weights (§1.3)** — tensor products add weights, determinants multiply them by the rank, and Tate twists shift them by −2n. The integral-polynomial family also needs tensor products, determinants, nonpositive twists, and the subquotient lemma, which needs a rationality hypothesis.
- **Restriction and induction (§1.4)** — prove that P_v of an induced representation is the product of P_u(τ; X^f) over the places u above v. The determinant identity is ready. What is missing is continuous induction and decomposition groups from ArithmeticGaloisRepresentations Layer 1 and §§2.1–2.2.
- **Every embedding versus a chosen embedding (§1.6)** — prove that a representation is pure in the all-embeddings sense exactly when it is ι-pure for every ι. The reverse direction must derive algebraicity from DeligneWeightsAndPurity §0.6. The quartic still has to be realised as a character that is ι-pure of weight zero for one embedding.
- **Characters of ℤ̂ with transcendental eigenvalue (§1.5)** — build the continuous character with a prescribed unit as eigenvalue. The README names `TauCeti.zHat.existsUnique_lift` as the input.
- **Good reduction (Layer 2)** — show that H¹ of an abelian variety with good reduction is pure of weight 1 with integral polynomials. According to the README, this needs rational adic cohomology with its Galois action, Frobenius and specialization maps, which Mathlib's integral pro-étale cohomology does not supply.
