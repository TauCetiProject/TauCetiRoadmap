<!--tauceti-status:v1 {"roadmap":"NumberFieldEnumeration","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the explicit cardinality bound on candidates n B from section 1.1","state":"partial"},{"id":"Layer 2","remaining":"Martinet's relative Hunter theorem and relative candidates (2.2); the list in every degree and the prefix characterization (2.3)","state":"partial"}],"readme_sha":"a9c3b0898ad4aad670ea5ec3de6c0d2bd1735ca493515c216a33404ad6f1cdd4","roadmap":"NumberFieldEnumeration","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: NumberFieldEnumeration

This file documents the status of the NumberFieldEnumeration roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the explicit count of candidates. Layer 2 is complete in prime degree: the list of canonical polynomials of the fields of degree n and |discr| ≤ D is proved equal to the Hunter image. Composite degree has its first step, the subfield dichotomy, but Martinet's relative Hunter theorem, the list in every degree and the LMFDB prefix characterization have not begun.

### Named results

- **Hunter's theorem** — if Γ bounds Hermite's constant in rank n − 1, every number field of degree n ≥ 2 contains an algebraic integer θ ∉ ℚ with 0 ≤ Tr θ ≤ n/2 and T₂(θ) ≤ Tr(θ)²/n + Γ·(|discr K|/n)^(1/(n−1)) ([`hunter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.hunter)).
- **The complete list in prime degree** — for n prime and Γ admissible in rank n − 1, the canonical polynomials of the fields of degree n and |discr| ≤ D are exactly those of the stem fields of the Hunter candidates, filtered by discriminant ([`hunterImage_eq_canonicalPolys_of_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.hunterImage_eq_canonicalPolys_of_prime)). It rests on [Hunter completeness in prime degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Completeness.html#TauCeti.NumberField.exists_mem_hunterCandidates_of_prime).
- **Classification by the canonical polynomial** — two number fields have the same polredabs polynomial exactly when they are isomorphic over ℚ ([`polredabs_eq_polredabs_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_eq_polredabs_iff)), and the polynomial exists and is unique.
- **The subfield dichotomy** — either a Hunter candidate defines K, or K has a nontrivial maximal proper intermediate field F with |discr F|^[K:F] ≤ D ([`exists_mem_hunterCandidates_or_subfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Subfield.html#TauCeti.NumberField.exists_mem_hunterCandidates_or_subfield)). This is the entry point to composite degree.
- **Comparison with the effective count** — the number of fields of degree n and |discr| ≤ D, up to isomorphism, is at most the explicit Hermite–Minkowski bound for subfields of ℂ ([`ncard_canonicalPolys_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.ncard_canonicalPolys_le)).

### Notable definitions and infrastructure

- **The canonical polynomial** ([`polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs)): the defining polynomial least by T₂, then |disc|, then signed coefficients, as in LMFDB. Every list in Layer 2 is a set of these.
- **The list and the Hunter image** ([`canonicalPolys`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.canonicalPolys), [`hunterImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CanonicalPolys.html#TauCeti.NumberField.hunterImage)): the first is defined over all number fields, the second is computed from a finite set of polynomials. The completeness theorems are equalities between them.
- **The coefficient bound from T₂** ([`norm_coeff_le_choose_mul_complexT2_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/CoeffBound.html#Polynomial.Monic.norm_coeff_le_choose_mul_complexT2_rpow)): ‖a_k‖ ≤ C(n,k)·(T₂/n)^(k/2) for monic complex polynomials, by Maclaurin's inequality. The explicit candidate count and finiteness of the relative candidates both need it.

### Roadmap coverage

**Layer 1 is partial, but only barely.** §1.2 and §1.3 are done, and in §1.1 the T₂ norms, the candidate sets and their finiteness, the element-to-polynomial formula, the all-real-roots identity, Maclaurin's bound and the coefficient bound are proved. The explicit cardinality bound card ≤ ∏ (2⌊C(n,k)(B/n)^(k/2)⌋ + 1) is not in the tree index. **Layer 2 is partial.** §2.1 is done. In §2.2 only the subfield dichotomy is proved, with the discriminant divisibility it uses ([`discr_pow_finrank_dvd_discr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/Basic.html#TauCeti.NumberField.discr_pow_finrank_dvd_discr)). The relative Hunter theorem, `relT2`, `relCandidates`, `relativeBound` and completeness over a maximal subfield are absent from the tree index. In §2.3, the prime-degree part is done: both sets, their finiteness and monotonicity, the cases of degree zero and one, the prime-degree equality and the count comparison. The list in every degree (`relativeImage`, `hunter_relativeImage_eq_canonicalPolys`) and `prefix_characterization` are not in the index.

## The frontier

- **The prefix characterization**: prove `prefix_characterization`, which says the fields with LMFDB prefix d.r.D are the members of `canonicalPolys d D` with r real roots and field discriminant D, together with its prime-degree form through the Hunter image. Everything it consumes is in hand, including [`HasLMFDBIntrinsicLabel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/IntrinsicLabel.html#TauCeti.NumberField.HasLMFDBIntrinsicLabel).
- **Martinet's relative Hunter theorem**: run the argument of §1.3 again on 𝓞K/𝓞F with the projected T₂ form, whose determinant is |discr K|/(m'^m·|discr F|), and reduce the relative trace into a set of residue representatives. The dichotomy already supplies the maximal subfield F.
- **Relative candidates and completeness over a maximal subfield**: define `relT2`, `relCandidates` and `relativeBound`, and prove the candidates finite from the coefficient bound. Finiteness does not wait for anything; `exists_mem_relCandidates_of_maximal` needs the relative Hunter theorem.
- **The complete list in every degree**: `hunter_relativeImage_eq_canonicalPolys`, by strong induction on the degree. It is blocked on the two items above.
- **The explicit candidate count**: the product bound on `candidates n B`, the last open item of §1.1.
