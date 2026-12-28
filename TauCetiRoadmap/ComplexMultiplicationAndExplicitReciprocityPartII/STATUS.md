<!--tauceti-status:v1 {"roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Artin expansion, Colmez functional Z̃ and h_Col; Faltings-height side of §0.2; analytic average of §0.3; IndividualColmez predicate §0.4","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Hodge line ω₀ on Y₀ for §2.6; crystalline, Breuil–Kisin and de Rham realizations §§2.1–2.5, 2.7–2.8","state":"partial"},{"id":"Layer 3","remaining":"ramification scaling of partition length (§3.2); corrected length formula §3.3; determinant section §3.1; conductor functional and comparisons §§3.4–3.8","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"5e43da2f58e08b92ee1b668891ee8c095a6abcdf404d0d1f1fee2bf5cc185ffa","roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ComplexMultiplicationAndExplicitReciprocityPartII

This file documents the status of the ComplexMultiplicationAndExplicitReciprocityPartII roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial and the rest have not started. In Layer 0, the character theory is in place: the spaces CM⁰ and H_CM and the average CM character of §0.3. Layer 0 has no analytic side yet, meaning Colmez's functional, h_Col and height linearity. In Layer 2 the algebra of the standard CM quadratic line is done. Layer 3 has begun with the partition quotient of §3.2. No carriers for Layers 1, 4 and 9–13 turn up in the tree.

### Named results

- **The average CM character** — for a CM field of degree 2d, the averaged overlaps of all 2^d CM types sum to 2^(d−1)(d + Ind χ), with χ the quadratic character of the stabilizer of a conjugate pair of embeddings. This is the character identity of §0.3 in Artin form ([`TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/QuadraticCharacter.html#TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField)).
- **The overlap span is a proper subspace of CM⁰** — every element of H_CM vanishes at complex conjugation but the constant function 1 does not, so total heights cannot determine a functional on all of CM⁰ ([`TauCeti.CMClassFunction.overlapSpan_lt_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Span.html#TauCeti.CMClassFunction.overlapSpan_lt_top)).
- **Induction scaling of overlap characters** — inducing a CM type along a finite extension K/F multiplies its overlap character on the absolute Galois group by [K : F]. This is the character half of §0.2 ([`TauCeti.CMType.galoisAverageOverlap_induced_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Induced.html#TauCeti.CMType.galoisAverageOverlap_induced_algebraMap)).
- **Finite length of partition quotients** — if B is free of finite rank over A, C is a Noetherian domain of dimension at most one and M is a finite B-module, then every partition quotient of C ⊗_A M has finite C-length ([`TauCeti.PartitionQuotient.isFiniteLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient.html#TauCeti.PartitionQuotient.isFiniteLength)).

### Notable definitions and infrastructure

- **CM⁰**, the locally constant class functions a with a(σ) + a(cσ) constant ([`TauCeti.CMClassFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/ClassFunction.html#TauCeti.CMClassFunction)). Each of its elements comes from a finite Galois quotient in which c is central, which lets Artin-character arguments run on finite groups.
- **The overlap span H_CM** ([`TauCeti.CMClassFunction.overlapSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Span.html#TauCeti.CMClassFunction.overlapSpan)). A linear map on it is determined by its values on the averaged overlaps, which is exactly the uniqueness that height linearity (§0.2) and the IndividualColmez predicate (§0.4) need.
- **The partition quotient** of C ⊗_A M along a set of embeddings ([`TauCeti.PartitionQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient.html#TauCeti.PartitionQuotient)). It comes with its universal property, functoriality and complement symmetry, and it is the local module whose length §3.3 computes.

### Roadmap coverage

Layer 0 is partial. §0.1 has CM⁰, the overlaps, their averages and H_CM, including inversion invariance, vanishing at c and properness. Still missing are the Artin expansion, Colmez's functional Z̃ and h_Col. §0.2 has the induction scaling and product additivity of overlap characters, but not the Faltings-height side. §0.3 is done as a character identity, but its analytic consequence is not, and §0.4 is untouched. Layer 2 is partial: the algebra of §2.6 is done, but the Hodge line ω₀ on the CM model is not, and §§2.1–2.5 and 2.7–2.8 have nothing. Layer 3 is partial. §3.2 is done apart from the ramification-index scaling of length under C′/C and the quadratic length check. §3.1 and §§3.3–3.8 have nothing. Layers 1, 4 and 9–13 are untouched. Tree searches for their carriers found nothing: total reflex pairs, the CM height torus, Faltings heights of CM abelian varieties, GSpin special divisors, relative class-number growth.

## The frontier

- **The corrected partition length (§3.3)** — prove that length M(Υ) = Σ v_C(ηπ − η′π) over η ∈ Υ, η′ ∉ Υ on each monogenic local factor. This builds directly on the partition quotient. The ramification-index scaling left over from §3.2 is still needed too.
- **Colmez's functional and the analytic average (§§0.1, 0.3)** — define Z̃ via finite-image Artin characters and set h_Col = Z̃(a⁰_Φ). Then apply it to the Artin-form character identity. This needs regularity and nonvanishing at 0 of odd Artin L-functions from AnalyticNumberTheoryPartI, and the conductor D_E/D_F of Ind χ.
- **The Hodge line ω₀ (rest of §2.6)** — realize the existing quadratic line as Fil¹ of the de Rham realization on the CM model Y₀. This needs the finite étale CM models of §1.3 and the CM bundles of §2.4.
- **The total reflex pair (§§1.5–1.6)** — construct E♯ and Φ♯ and prove that their overlap character is the average (1/(2d))Σ a⁰_Φ. The induction and product results for overlap characters are ready for this. §3.1's determinant section also depends on this construction.
- **Height linearity on H_CM (§0.2)** — the uniqueness half is now available on the overlap span. Existence is blocked on stable Faltings heights of CM abelian varieties, which the roadmap's signature file lists as missing.
