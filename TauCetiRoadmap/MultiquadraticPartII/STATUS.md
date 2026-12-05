<!--tauceti-status:v1 {"roadmap":"MultiquadraticPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"sign identity 2.1, positive prime discriminants 2.2, two-square criterion 2.3, J square iff D a sum of two squares 2.4, and the 3 mod 4 obstruction 2.5","state":"untouched"},{"id":"Layer 3","remaining":"restriction agreement with the nonsquare (MetaplecticAutomorphicForms 7.20a) and Biro (7.32-trace) form characters, absent from pinned libraries","state":"partial"}],"readme_sha":"06a814521e84036cde1719a9d77cd6d18b83630160b746e2348fb364cde77b69","roadmap":"MultiquadraticPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MultiquadraticPartII

This file documents the status of the MultiquadraticPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done: the narrow defect of a quadratic field and the size of a narrow genus are proved. Layer 3 is done except for the two restriction agreements: the genus character of binary forms is defined, and its comparison with the narrow ideal character is proved. Layer 2, the arithmetic criteria for J to lie in the principal genus, has not begun.

### Named results

- **The exact narrow defect** — for a quadratic field of either signature, a narrow class becomes trivial in the ordinary class group exactly when it is 1 or J, the narrow class of (θ) ([`toClassGroup_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/NarrowClassGroup.html#NumberField.NarrowClassGroup.toClassGroup_eq_one_iff)).
- **Unique descent of narrow characters** — a homomorphism out of the narrow class group factors through the ordinary class group, and does so uniquely, exactly when it kills J. The target may be any monoid, not only {±1} ([`existsUnique_comp_toClassGroup_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/NarrowClassGroup.html#NumberField.NarrowClassGroup.existsUnique_comp_toClassGroup_eq_iff)).
- **The genus count** — every genus contains exactly h⁺(D)/2^(r−1) narrow classes, where r is the number of prime discriminants in the factorization of D. This holds for either signature ([`card_genusFiber_mul_two_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/TwoRank.html#TauCeti.Multiquadratic.card_genusFiber_mul_two_pow)).
- **The evaluation law for form genus characters** — when δ is a fundamental divisor of the discriminant, the form character equals the Kronecker character at every represented integer prime to δ. This covers negative values, imprimitive forms and square discriminants ([`binaryFormGenusChar_eq_of_represents`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/BinaryForm.html#TauCeti.Multiquadratic.binaryFormGenusChar_eq_of_represents)).
- **Form characters are ideal characters** — over a real quadratic field with fundamental discriminant D, take a form `[a,b,c]` of discriminant D. Its genus character is χ_t of the narrow class of its coefficient ideal when a > 0, and of J times that class when a < 0 ([`binaryFormGenusChar_eq_genusCharFunNarrowClassGroupHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/CoefficientIdeal.html#TauCeti.Multiquadratic.binaryFormGenusChar_eq_genusCharFunNarrowClassGroupHom)).

### Notable definitions and infrastructure

- **The total form genus character** — [`binaryFormGenusChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/BinaryForm.html#TauCeti.Multiquadratic.binaryFormGenusChar) is defined on every integral binary form, with no discriminant hypothesis. Its zero law ([`binaryFormGenusChar_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/BinaryForm.html#TauCeti.Multiquadratic.binaryFormGenusChar_eq_zero_iff)) and its invariance under substitution, scaling and negation make it usable as a weight on forms.
- **The coefficient ideal of a form** — for a form of discriminant D = ω², the integral combinations of a and (−b+ω)/2 form an invertible fractional ideal of norm |a| ([`exists_fractionalIdeal_forall_mem_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/CoefficientIdeal.html#TauCeti.NumberField.exists_fractionalIdeal_forall_mem_iff)).
- **The class group as a quotient** — the ordinary class group of a quadratic field is identified with the narrow class group modulo ⟨J⟩ ([`quotientZPowersMulEquivClassGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/NarrowClassGroup.html#NumberField.NarrowClassGroup.quotientZPowersMulEquivClassGroup)).

### Roadmap coverage

Layers 0 and 1 are done. Layer 0 has the kernel, the fibres {A, JA}, the quotient isomorphism, unique descent, and the criterion that J = 1 in the real case exactly when a unit has norm −1. Layer 1 has the genus count in both the prime-discriminant form and the ramified-prime form. Layer 3 is partial. The extension, its evaluation, content, empty-factor, scaling, substitution and negation laws, and the comparison with the narrow ideal character (3.2) are all proved. Neither restriction agreement has landed: one would show agreement with the nonsquare character of MetaplecticAutomorphicForms §7.20a, the other with Biró's character from §7.32-trace. Layer 2 is untouched. None of the sign identity χ_t(J) = sign δ for every t (2.1), the arithmetic criteria (2.2–2.4) or the prime-3-mod-4 obstruction (2.5) appears.

## The frontier

- **The composite sign identity (2.1)** — show χ_t(J) = sign δ for every subset t of the factors. The roadmap derives this from the existing singleton value on J and the product law alone.
- **Positive prime discriminants (2.2)** — show that all factors are positive exactly when no prime ≡ 3 (mod 4) divides D. This is elementary and needs no field.
- **The two-square criterion (2.3)** — specialize Mathlib's `Nat.eq_sq_add_sq_iff` to positive fundamental discriminants, using that every odd prime divides such a D only once.
- **J in the principal genus, and the obstruction (2.4, 2.5)** — combine 2.2 and 2.3 with the existing square criterion to show that J is a square exactly when D is a sum of two squares. Then use Layer 0 to deduce J ≠ 1 and h⁺ = 2h when some prime p ≡ 3 (mod 4) divides D.
- **Restriction agreements (3.1)** — show that the total form character agrees with the nonsquare and Biró characters on their domains. These are blocked: the README notes that those supplied characters are absent from the pinned libraries, so the agreements cannot yet be stated against them.
