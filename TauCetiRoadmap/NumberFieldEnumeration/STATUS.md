<!--tauceti-status:v1 {"roadmap":"NumberFieldEnumeration","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the explicit cardinality bound on candidates n B from section 1.1","state":"partial"},{"id":"Layer 2","remaining":"the relative Hunter theorem and relative candidates (2.2), and canonicalPolys, hunterImage and the complete-list theorems (2.3)","state":"partial"}],"readme_sha":"a9c3b0898ad4aad670ea5ec3de6c0d2bd1735ca493515c216a33404ad6f1cdd4","roadmap":"NumberFieldEnumeration","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: NumberFieldEnumeration

This file documents the status of the NumberFieldEnumeration roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the explicit count of candidates. Hunter's theorem, the canonical (polredabs) polynomial with its classification of fields, and the coefficient bounds from T₂ are all proved. In Layer 2, completeness in prime degree and for primitive fields (§2.1) is done. The relative Hunter theorem of §2.2 and the complete lists of §2.3 have not begun.

### Named results

- **Hunter's theorem**: if Γ bounds Hermite's constant in rank n − 1, every number field of degree n ≥ 2 contains an algebraic integer θ ∉ ℚ with 0 ≤ Tr θ ≤ n/2 and T₂(θ) ≤ Tr(θ)²/n + Γ·(|discr K|/n)^(1/(n−1)) ([`hunter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.hunter)).
- **Hunter completeness in prime degree**: if [K : ℚ] is prime, |discr K| ≤ D and Γ is admissible in rank [K : ℚ] − 1, some Hunter candidate defines K ([`exists_mem_hunterCandidates_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Completeness.html#TauCeti.NumberField.exists_mem_hunterCandidates_of_prime)). The [primitive-field form](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Completeness.html#TauCeti.NumberField.exists_mem_hunterCandidates_of_forall_eq_bot_or_eq_top) gives the same conclusion in any degree when K has no proper intermediate field.
- **Classification by the canonical polynomial**: two number fields have the same canonical polynomial exactly when they are isomorphic over ℚ ([`polredabs_eq_polredabs_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_eq_polredabs_iff)). Existence and uniqueness are also proved ([`exists_polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.exists_polredabs), [`polredabs_unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_unique)).
- **Maclaurin's inequality**: for nonnegative reals, the k-th elementary symmetric mean is at most the k-th power of the arithmetic mean ([`esymm_div_choose_le_sum_div_card_pow_of_nonneg`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/NewtonMaclaurin.html#Multiset.esymm_div_choose_le_sum_div_card_pow_of_nonneg)). The full chain of inequalities between symmetric means is also proved.
- **The coefficient bound from T₂**: a monic complex polynomial of degree n has ‖a_k‖ ≤ C(n,k)·(T₂/n)^(k/2) ([`norm_coeff_le_choose_mul_complexT2_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CoeffBound.html#Polynomial.Monic.norm_coeff_le_choose_mul_complexT2_rpow)). An integer form is also proved, and §2.2's relative candidates are specified through this bound.

### Notable definitions and infrastructure

- **The T₂ norm of a polynomial** ([`Polynomial.t2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#Polynomial.t2)): the sum of the squared absolute values of the complex roots. The [embedding-sum formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#NumberField.RingOfIntegers.sum_norm_sq_embeddings_eq_finrank_mul_t2) ties it to T₂ of an element, so that Hunter's element bounds its own minimal polynomial.
- **The canonical polynomial** ([`polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs)): the defining polynomial that is least by T₂, then |disc|, then signed coefficients. Layer 2's lists are stated in terms of it.
- **Hunter candidates** ([`hunterCandidates`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Completeness.html#TauCeti.NumberField.hunterCandidates)): the irreducible monic integer polynomials whose T₂ is at most [Hunter's bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Completeness.html#TauCeti.NumberField.hunterBound) and whose discriminant is a square times a number at most D. They form a finite set, monotone in D and Γ, and are the input set for the prime-degree list.

### Roadmap coverage

**Layer 1 is partial, but only barely.** §1.2 and §1.3 are done. In §1.1, the T₂ norms, the candidate sets and their finiteness, the element-to-polynomial formula, the all-real-roots identity, Maclaurin's bound and the coefficient bound are all proved. What remains is the explicit cardinality bound card ≤ ∏ (2⌊C(n,k)(B/n)^(k/2)⌋ + 1). No separate proof that Γ = 1 is admissible in rank 1 was found. **Layer 2 is partial.** §2.1 (Hunter's bound, the candidates, their API, and completeness in prime degree and for primitive fields) is done. §2.2 (the subfield dichotomy, Martinet's relative Hunter theorem, relative candidates) and §2.3 (`canonicalPolys`, `hunterImage`, the list equalities, the count comparison and the prefix characterization) are untouched. The relative-discriminant tower they consume is available ([`relDiscr_tower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/Relative.html#TauCeti.NumberField.relDiscr_tower)).

## The frontier

- **The complete list in prime degree**: define `canonicalPolys` and `hunterImage` and prove `hunterImage_eq_canonicalPolys_of_prime` with `canonicalPolys_finite`. Prime-degree completeness and the classification theorem are both in hand, so this is now a deduction.
- **The explicit candidate count**: the product bound on `candidates n B` is the last open item of §1.1, and the coefficient bound it needs has landed.
- **The subfield dichotomy**: `exists_mem_hunterCandidates_or_subfield`. Either a Hunter candidate defines K, or K has a proper subfield F with |discr F|^[K:F] ≤ D. The second case follows from the relative-discriminant tower.
- **Martinet's relative Hunter theorem**: rerun the Hunter argument on 𝓞K/𝓞F with the projected T₂ form. Then define relative candidates, prove them finite using the coefficient bound, and prove completeness over a maximal proper subfield.
- **The complete list in every degree**: `hunter_relativeImage_eq_canonicalPolys` by strong induction on the degree, followed by `ncard_canonicalPolys_le` and the LMFDB prefix characterization. This is blocked on the relative theorem.
