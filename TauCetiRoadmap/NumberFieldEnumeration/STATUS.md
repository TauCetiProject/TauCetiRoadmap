<!--tauceti-status:v1 {"roadmap":"NumberFieldEnumeration","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Maclaurin's inequality, the coefficient bound norm_coeff_le_of_complexT2 and the explicit candidate count of section 1.1","state":"partial"},{"id":"Layer 2","remaining":"everything, starting with hunterBound, hunterCandidates and prime-degree completeness","state":"untouched"}],"readme_sha":"a9c3b0898ad4aad670ea5ec3de6c0d2bd1735ca493515c216a33404ad6f1cdd4","roadmap":"NumberFieldEnumeration","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: NumberFieldEnumeration

This file documents the status of the NumberFieldEnumeration roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is largely proved. Hunter's theorem holds, the canonical (polredabs) polynomial exists, is unique and classifies number fields up to isomorphism, and T₂ with finiteness of bounded-T₂ candidates is in place. The explicit coefficient bounds of §1.1 are still missing. Layer 2, which turns these into complete lists of fields of bounded discriminant, has not begun.

### Named results

- **Hunter's theorem** — if Γ bounds Hermite's constant in rank n − 1, every number field of degree n ≥ 2 contains an algebraic integer θ ∉ ℚ with 0 ≤ Tr θ ≤ n/2 and T₂(θ) ≤ Tr(θ)²/n + Γ·(|discr K|/n)^(1/(n−1)) ([`hunter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.hunter)).
- **Classification by the canonical polynomial** — two number fields have the same canonical polynomial exactly when they are isomorphic over ℚ ([`polredabs_eq_polredabs_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_eq_polredabs_iff)).
- **Existence and uniqueness of the canonical polynomial** — every number field has a defining polynomial of least key (T₂, then |disc|, then signed coefficients), and that polynomial does not depend on the choice of minimiser ([`exists_polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.exists_polredabs), [`polredabs_unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs_unique)).
- **The T₂ Gram determinant** — in any ℤ-basis of the ring of integers, the Gram determinant of the T₂ form is |discr K|. This is the lattice input to Hunter's argument ([`det_gram_t2Vector`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Hunter.html#TauCeti.NumberField.det_gram_t2Vector)).
- **Finiteness of the candidate sets** — there are only finitely many monic integer polynomials of given degree and T₂ at most B, proved from the bound |α|² ≤ B on each root ([`candidates_finite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#TauCeti.NumberField.candidates_finite)).

### Notable definitions and infrastructure

- **The T₂ norm of a polynomial** ([`Polynomial.t2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#Polynomial.t2)) — the sum of squared absolute values of the complex roots. It is tied to the T₂ norm of an element by the [embedding-sum formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/T2.html#NumberField.RingOfIntegers.sum_norm_sq_embeddings_eq_finrank_mul_t2), which is what lets Hunter's element bound its minimal polynomial.
- **Defining polynomials** ([`definingPolys`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/DefiningPolys.html#TauCeti.NumberField.definingPolys)) — the minimal polynomials of integral primitive elements, characterised intrinsically and already enough to [classify fields](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/DefiningPolys.html#TauCeti.NumberField.definingPolys_eq_iff_nonempty_algEquiv). Each presents its field as the stem field ℚ[X]/(P), the model Layer 2's Hunter image is built on.
- **The canonical polynomial** ([`polredabs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#TauCeti.NumberField.polredabs)) — the key-minimal defining polynomial, with its [lexicographic key](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Enumeration/Polredabs.html#Polynomial.polredabsKey) shown to determine a monic polynomial. It is the name Layer 2's lists are stated in.

### Roadmap coverage

**Layer 1 is partial.** §1.2 (defining polynomials, the key, existence, uniqueness, isomorphism invariance, monicity and irreducibility) and §1.3 (Hunter's theorem) are done. In §1.1 the T₂ norms and their algebraic API are proved, as are candidate sets and their finiteness, the element-to-polynomial formula and the all-real-roots identity T₂ = a₁² − 2a₂. Maclaurin's symmetric-mean inequality, the coefficient bound `norm_coeff_le_of_complexT2` and the explicit cardinality bound on candidates are not established. Of the worked checks, only the canonical polynomial of ℚ (namely X) is evidenced. That Γ = 1 is admissible in rank 1 is not separately established here. **Layer 2 is untouched**: no Hunter bound, Hunter candidates, relative Hunter theorem or canonical list has landed.

## The frontier

- **Coefficient bounds from T₂** — prove Maclaurin's inequality and `norm_coeff_le_of_complexT2` to finish §1.1, along with the explicit count of candidates. Finiteness itself does not need them, but §2.2's relative candidate finiteness is specified through this coefficient bound.
- **Prime-degree completeness** — define `hunterBound` and `hunterCandidates` and prove `exists_mem_hunterCandidates_of_prime` and its primitive-field form. Hunter's theorem and the T₂ formula are in hand. The remaining input is the index formula disc P = (index θ)²·discr K, which the roadmap takes from Number Field Arithmetic §3.3.
- **The complete list in prime degree** — `hunterImage_eq_canonicalPolys_of_prime`, together with `canonicalPolys_finite`. These follow from prime-degree completeness and the classification theorem above.
- **Martinet's relative Hunter theorem** — rerun the Hunter argument on the lattice 𝓞K/𝓞F with the projected T₂ form. Define relative candidates and prove completeness over a maximal proper subfield. This needs the relative discriminant tower from Number Field Arithmetic §§4.1–4.2.
- **The complete list in every degree** — `hunter_relativeImage_eq_canonicalPolys` by strong induction on the degree, then the comparison `ncard_canonicalPolys_le` with the effective Hermite–Minkowski count. This is blocked on the two preceding items.
