<!--tauceti-status:v1 {"roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Artin expansion, Colmez functional Z̃ and h_Col; Faltings-height side of §0.2; analytic average of §0.3; IndividualColmez predicate §0.4","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Hodge line ω₀ on Y₀ for §2.6; crystalline, Breuil–Kisin and de Rham realizations §§2.1–2.5, 2.7–2.8","state":"partial"},{"id":"Layer 3","remaining":"ramification scaling (§3.2); monogenic decomposition of general B (§3.3); determinant section §3.1; conductor functional and comparisons §§3.4–3.8","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"5cd1fd0fc2eda1fa9e899fb938c750666a1c2e8ffe3d2cee096922547a03127b","roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: ComplexMultiplicationAndExplicitReciprocityPartII

This file documents the status of the ComplexMultiplicationAndExplicitReciprocityPartII roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial and the rest have not started. Layer 0 has its character theory, including the average CM character of §0.3, but nothing analytic: no Colmez functional and no height linearity. In Layer 2 the algebra of the standard CM quadratic line is done. Layer 3 has the partition quotient of §3.2 and, now, the corrected partition length of §3.3 for products of monogenic algebras. The tree has nothing for Layers 1, 4 and 9–13.

### Named results

- **The average CM character** — for a CM field of degree 2d, the averaged overlaps of all 2^d CM types sum to 2^(d−1)(d + Ind χ), with χ the quadratic character of the stabilizer of a conjugate pair of embeddings. This is the character identity of §0.3 in Artin form ([`TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/QuadraticCharacter.html#TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField)).
- **The corrected partition length** — if π generates B over A and C is a domain, the partition quotient along Υ has length Σ ord_C(ηπ − η′π) over η ∈ Υ, η′ ∉ Υ. This is the sign-corrected formula of §3.3 ([`TauCeti.PartitionQuotient.length_eq_sum_ord`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient/Monogenic.html#TauCeti.PartitionQuotient.length_eq_sum_ord)). It extends to finite products of monogenic algebras, where pairs of embeddings through different factors contribute nothing ([`TauCeti.PartitionQuotient.length_pi_eq_sum_ord`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient/Pi.html#TauCeti.PartitionQuotient.length_pi_eq_sum_ord)).
- **Finite length of partition quotients** — if B is free of finite rank over A, C is a Noetherian domain of dimension at most one and M is a finite B-module, then every partition quotient of C ⊗_A M has finite C-length ([`TauCeti.PartitionQuotient.isFiniteLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient.html#TauCeti.PartitionQuotient.isFiniteLength)).
- **The overlap span is a proper subspace of CM⁰** — every element of H_CM vanishes at complex conjugation, but the constant function 1 does not. So total heights cannot determine a functional on all of CM⁰ ([`TauCeti.CMClassFunction.overlapSpan_lt_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Span.html#TauCeti.CMClassFunction.overlapSpan_lt_top)).

### Notable definitions and infrastructure

- **CM⁰**, the locally constant class functions a with a(σ) + a(cσ) constant ([`TauCeti.CMClassFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/ClassFunction.html#TauCeti.CMClassFunction)). Each element factors through a finite Galois quotient, so Artin-character arguments run on finite groups.
- **The overlap span H_CM** ([`TauCeti.CMClassFunction.overlapSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Span.html#TauCeti.CMClassFunction.overlapSpan)). A linear map on it is determined by its values on the averaged overlaps. That is the uniqueness needed by height linearity (§0.2) and by the IndividualColmez predicate (§0.4).
- **The partition quotient** of C ⊗_A M along a set of embeddings ([`TauCeti.PartitionQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/TensorProduct/PartitionQuotient.html#TauCeti.PartitionQuotient)). It comes with its universal property, functoriality and a splitting over finite products, and §3.5 will read its length as a conductor.

### Roadmap coverage

Layer 0 is partial. §0.1 has CM⁰, the overlaps, their averages and H_CM, but not the Artin expansion, Colmez's functional Z̃ or h_Col. §0.2 has the character side but not the Faltings-height side. §0.3 holds as a character identity, without its analytic consequence. §0.4 is untouched. Layer 2 is partial: §2.6 has its algebra but not the Hodge line ω₀ on the CM model, and §§2.1–2.5 and 2.7–2.8 have nothing. Layer 3 is partial. §3.2 is done except for the ramification-index scaling of length under C′/C and the stated quadratic check. §3.3 is done for M = B when B is given as a finite product of monogenic algebras, including the discriminant form, but a general B is not yet decomposed into such factors. §3.1 and §§3.4–3.8 have nothing. Layers 1, 4 and 9–13 are untouched.

## The frontier

- **Finishing §§3.2–3.3** — decompose a finite product of complete DVRs into monogenic local factors after unramified splitting, so that the product length formula applies to the README's B. Also prove that a finite extension C′/C multiplies length by its ramification index.
- **The local conductor functional and conductor values (§§3.4–3.5)** — define μ_p by Artin conductor exponents on finite quotients of Γ_ℚp. Then show that the partition length equals (e_P/2)(μ_p(a_Υ) + μ_p(a_Υᶜ)). The length side is now in place; the conductor side needs AnalyticNumberTheoryPartI §2.2a.
- **Colmez's functional and the analytic average (§§0.1, 0.3)** — define Z̃ via finite-image Artin characters, set h_Col = Z̃(a⁰_Φ) and apply it to the Artin-form character identity. This needs regularity and nonvanishing at 0 of odd Artin L-functions, and the conductor D_E/D_F of Ind χ.
- **The total reflex pair (§§1.5–1.6)** — construct E♯ and Φ♯ and prove that their overlap character is the average (1/(2d))Σ a⁰_Φ. §§3.1 and 3.7 depend on it.
- **The Hodge line ω₀ (rest of §2.6)** — realize the existing quadratic line as Fil¹ of the de Rham realization on the CM model Y₀. This needs the finite étale CM models of §1.3 and the CM bundles of §2.4.
