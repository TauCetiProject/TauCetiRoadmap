<!--tauceti-status:v1 {"roadmap":"NumberFieldEnumeration","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"relativeBound, completeness over a maximal subfield (exists_mem_relCandidates_of_maximal), and the list in every degree (relativeImage, hunter_relativeImage_eq_canonicalPolys)","state":"partial"}],"readme_sha":"a9c3b0898ad4aad670ea5ec3de6c0d2bd1735ca493515c216a33404ad6f1cdd4","roadmap":"NumberFieldEnumeration","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: NumberFieldEnumeration

This file documents the status of the NumberFieldEnumeration roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done in prime degree, including the LMFDB prefix characterization, and Martinet's relative Hunter theorem now stands. What remains for composite degree is the relative bound, completeness over a maximal subfield and the list in every degree.

### Named results

- **Hunter's theorem and Martinet's relative form** — for F ⊆ K, with Γ admissible in rank [K : ℚ] − [F : ℚ] and R a set of residues of 𝓞F modulo [K : F], K has an algebraic integer θ ∉ F with Tr_{K/F} θ ∈ R and T₂(θ) ≤ (1/[K:F])·T₂_F(Tr θ) + Γ·(|discr K|/([K:F]^m·|discr F|))^(1/(n−m)) ([`hunter_relative`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.hunter_relative)). Its case F = ℚ is [Hunter's theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.hunter).
- **The complete list in prime degree** — for n prime and Γ admissible in rank n − 1, the canonical polynomials of the fields of degree n and |discr| ≤ D are exactly those of the stem fields of the Hunter candidates, filtered by discriminant ([`hunterImage_eq_canonicalPolys_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.hunterImage_eq_canonicalPolys_of_prime)).
- **The prefix characterization** — the canonical polynomials of the fields with LMFDB prefix d.r.D are the members of the degree-d list with r real roots whose stem field has field discriminant D ([`prefix_characterization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Prefix.html#TauCeti.NumberField.prefix_characterization)). In prime degree the same filter can be applied to the Hunter image instead ([prime-degree form](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Prefix.html#TauCeti.NumberField.prefix_characterization_of_prime)).
- **Classification by the canonical polynomial** — two number fields have the same polredabs polynomial exactly when they are isomorphic over ℚ ([`polredabs_eq_polredabs_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_eq_polredabs_iff)).
- **The subfield dichotomy** — either a Hunter candidate defines K, or K has a nontrivial maximal proper intermediate field F with |discr F|^[K:F] ≤ D ([`exists_mem_hunterCandidates_or_subfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Subfield.html#TauCeti.NumberField.exists_mem_hunterCandidates_or_subfield)).

### Notable definitions and infrastructure

- **The canonical polynomial and the two lists** ([`polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs), [`canonicalPolys`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.canonicalPolys), [`hunterImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.hunterImage)). The canonical polynomial is the LMFDB-style choice of a defining polynomial. The first list ranges over all number fields, while the second is computed from a finite set. Every completeness theorem says the two are equal.
- **Relative T₂ and relative candidates** ([`relT2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#Polynomial.relT2), [`relCandidates`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/RelativeCandidates.html#TauCeti.NumberField.relCandidates)). The relative norm of a polynomial over 𝓞F has a coefficient bound, and the candidates are finite. A minimal polynomial is a candidate exactly when the element generates the extension and the T₂ sum over embeddings is within the bound. Together these are the input to completeness over a maximal subfield.
- **An integral basis adapted to a subfield** ([`exists_basis_sum_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/Basic.html#NumberField.RingOfIntegers.exists_basis_sum_algebraMap)). Any ℤ-basis of 𝓞F extends to one of 𝓞K. This gives the lattice 𝓞K/𝓞F on which the relative Hunter argument runs.

### Roadmap coverage

**Layer 1 is done.** The T₂ norms, Maclaurin's bound, the coefficient bound, the element-to-polynomial formula, the canonical polynomial and Hunter's theorem are all proved. The candidate count [`ncard_candidates_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CandidateCount.html#TauCeti.NumberField.ncard_candidates_le) is stated as a product of the numbers of choices for each coefficient. **Layer 2 is partial.** §2.1 is done. In §2.3, everything in prime degree is done: the lists, finiteness, the starting cases, the count comparison and the prefix characterization. In §2.2, the subfield dichotomy, the relative Hunter theorem, `relT2` and `relCandidates` are proved. `relativeBound` and `exists_mem_relCandidates_of_maximal` are not in the tree index. Neither is the list in every degree (`relativeImage`, `hunter_relativeImage_eq_canonicalPolys`).

## The frontier

- **The relative bound**: define `relativeBound F r D Γ R` as the supremum over R of the trace term plus the discriminant term, and prove it increases with D and R. Nothing blocks this.
- **Completeness over a maximal subfield**: prove `exists_mem_relCandidates_of_maximal`. If F is maximal in K, the relative Hunter element generates K over F, and its relative minimal polynomial lies in `relCandidates F [K:F] (relativeBound …)`. The relative Hunter theorem and the candidate-membership criterion are in hand; only the bound is missing.
- **The complete list in every degree**: define `relativeImage` and prove `hunter_relativeImage_eq_canonicalPolys` by strong induction on the degree. This is blocked on the item above.
