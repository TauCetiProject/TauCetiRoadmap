<!--tauceti-status:v1 {"roadmap":"MultiquadraticPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"general theorems 2.1-2.5: composite sign identity, positive prime discriminants, two-square criterion, J square iff D sum of two squares, 3 mod 4 obstruction","state":"partial"},{"id":"Layer 3","remaining":"restriction agreement with the nonsquare (MetaplecticAutomorphicForms 7.20a) and Biro (7.32-trace) form characters, absent from pinned libraries","state":"partial"}],"readme_sha":"06a814521e84036cde1719a9d77cd6d18b83630160b746e2348fb364cde77b69","roadmap":"MultiquadraticPartII","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: MultiquadraticPartII

This file documents the status of the MultiquadraticPartII roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done: the narrow defect of a quadratic field is identified, and the size of a narrow genus is known. Layer 3 is done except for its two restriction agreements. Layer 2 now has its ℚ(√34) boundary example, but none of its general sign and arithmetic criteria.

### Named results

- **The exact narrow defect** — for a quadratic field of either signature, a narrow class becomes trivial in the ordinary class group exactly when it is 1 or J, the narrow class of (θ) ([`toClassGroup_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/NarrowClassGroup.html#NumberField.NarrowClassGroup.toClassGroup_eq_one_iff)). Consequently a narrow character descends to the class group, and uniquely, exactly when it kills J ([`existsUnique_comp_toClassGroup_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/NarrowClassGroup.html#NumberField.NarrowClassGroup.existsUnique_comp_toClassGroup_eq_iff)).
- **The genus count** — every genus contains exactly h⁺(D)/2^(r−1) narrow classes, where r is the number of prime discriminants dividing D. This holds for either signature ([`card_genusFiber_mul_two_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/TwoRank.html#TauCeti.Multiquadratic.card_genusFiber_mul_two_pow)).
- **The evaluation law for form genus characters** — when δ is a fundamental divisor of the discriminant, the form character equals the Kronecker character at every represented integer prime to δ. This includes negative values, imprimitive forms and square discriminants ([`binaryFormGenusChar_eq_of_represents`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/BinaryForm.html#TauCeti.Multiquadratic.binaryFormGenusChar_eq_of_represents)).
- **Form characters are ideal characters** — at a positive fundamental discriminant, the character of `[a,b,c]` is χ_t of the narrow class of its coefficient ideal when a > 0, and of J times that class when a < 0 ([`binaryFormGenusChar_eq_genusCharFunNarrowClassGroupHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/CoefficientIdeal.html#TauCeti.Multiquadratic.binaryFormGenusChar_eq_genusCharFunNarrowClassGroupHom)).
- **A nontrivial defect invisible to real characters** — in ℚ(√34), J is a square but J ≠ 1, so h⁺ = 2h, yet every real narrow character descends to the class group ([`isSquare_mkPrincipal_gen_of_minpoly_eq_X_sq_sub_thirty_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/ThirtyFour/NarrowClassGroup.html#TauCeti.Multiquadratic.isSquare_mkPrincipal_gen_of_minpoly_eq_X_sq_sub_thirty_four), [`card_narrowClassGroup_eq_two_mul_card_classGroup_of_minpoly_eq_X_sq_sub_thirty_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/ThirtyFour/NarrowClassGroup.html#TauCeti.Multiquadratic.card_narrowClassGroup_eq_two_mul_card_classGroup_of_minpoly_eq_X_sq_sub_thirty_four)).

### Notable definitions and infrastructure

- **The total form genus character** — [`binaryFormGenusChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/BinaryForm.html#TauCeti.Multiquadratic.binaryFormGenusChar) is defined on every integral binary form, with no hypothesis on the discriminant. Its zero law and its invariance under substitution, scaling and negation let it serve as a weight on forms.
- **The coefficient ideal of a form** — for a form of discriminant D = ω², the integral combinations of a and (−b+ω)/2 form an invertible fractional ideal of norm |a| ([`exists_fractionalIdeal_forall_mem_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/CoefficientIdeal.html#TauCeti.NumberField.exists_fractionalIdeal_forall_mem_iff)).
- **A negative Pell insolubility criterion** — if a Pell solution a has a.y² < 2(a.x − 1), then x² − dy² = −1 has no integer solution ([`not_exists_sq_sub_mul_sq_eq_neg_one_of_y_sq_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Pell/Negative.html#Pell.Solution₁.not_exists_sq_sub_mul_sq_eq_neg_one_of_y_sq_lt)). This is how J ≠ 1 is proved for d = 34.

### Roadmap coverage

Layers 0 and 1 are done. Layer 0 has the kernel {1, J}, the fibres {A, JA}, the quotient isomorphism, unique descent, and the real-case criterion that J = 1 exactly when some unit has norm −1. Layer 1 has the genus count. Layer 3 is partial. The extension, its evaluation and invariance laws, and the comparison with the narrow ideal character (3.2) are proved, but neither restriction agreement has landed. Layer 2 is partial, and only in its D = 136 check of 2.4: J is a square, J ≠ 1 and h⁺ = 2h there. No general Layer 2 theorem appears in the tree. Missing are the composite sign identity for every subset t (2.1), the positivity criterion for prime discriminants (2.2), the two-square criterion (2.3), the general statement that J is a square exactly when D is a sum of two squares (2.4), and the obstruction from a prime p ≡ 3 (mod 4) (2.5).

## The frontier

- **The composite sign identity (2.1)** — prove χ_t(J) = sign δ for every subset t. The roadmap derives it from the existing value of the genus characters on J and the product law.
- **Positive prime discriminants (2.2)** — prove that every factor is positive exactly when no prime ≡ 3 (mod 4) divides D. This is elementary and needs no field.
- **The two-square criterion (2.3)** — specialize Mathlib's `Nat.eq_sq_add_sq_iff` to positive fundamental discriminants, using that each odd prime divides such a D exactly once.
- **J in the principal genus, and the obstruction (2.4, 2.5)** — combine 2.2 and 2.3 with `isSquare_mkPrincipal_gen_iff` to get the general criterion. Then use Layer 0 to show J ≠ 1 and h⁺ = 2h when a prime p ≡ 3 (mod 4) divides D, with d = 3, 7 and 2 as the checks.
- **Restriction agreements (3.1)** — show that the total form character agrees with the nonsquare and Biró characters on their domains. This is blocked: the README notes that those characters are absent from the pinned libraries, so the agreements cannot yet be stated.
