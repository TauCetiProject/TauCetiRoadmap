<!--tauceti-status:v1 {"roadmap":"SymmetricPolynomialsAndBinaryForms","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"waringCoeff and its integrality, then Waring's formula in the e and in the h","state":"untouched"},{"id":"Layer 3","remaining":"the alternating-group decomposition g + hΔ (3.3); 3.1-3.2 exist as MvPolynomial Vandermonde lemmas, not under IsAlternating","state":"partial"},{"id":"Layer 4","remaining":"∏ dᵢ = |G|, rank over a parameter system, Jacobians over every field, converse CST, ∑ dᵢ = n + N","state":"untouched"},{"id":"Layer 5","remaining":"forms and their SLₙ-invariants, finite generation, raising/lowering kernel, Cayley-Sylvester, Hermite reciprocity, small binary forms","state":"untouched"}],"readme_sha":"1de9ab620193b12c9a4e20ecedbefdc79e3472684529bb48ec8ae80b74608818","roadmap":"SymmetricPolynomialsAndBinaryForms","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SymmetricPolynomialsAndBinaryForms

This file documents the status of the SymmetricPolynomialsAndBinaryForms roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the complete homogeneous symmetric polynomials and the power sums are now proved to be polynomial presentations of the symmetric polynomials. In Layer 3, the division of antisymmetric polynomials by the Vandermonde product is already in the tree under its own names, but the invariants of the alternating group are not. Waring's formula (Layer 2) and the invariant theory of Layers 4 and 5 have not begun, although much of the supporting infrastructure they name exists.

### Named results

- **Algebraic independence of the complete homogeneous polynomials** — over every commutative ring, h₁, …, hₙ are algebraically independent when n is at most the number of variables ([`TauCeti.hsymmAlgHom_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/AlgHom.html#TauCeti.hsymmAlgHom_injective)).
- **The fundamental theorem for the hₖ** — over every commutative ring, the symmetric polynomials in n variables form the polynomial algebra R[h₁, …, hₙ] ([`TauCeti.hsymmAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/AlgHom.html#TauCeti.hsymmAlgEquiv)).
- **Algebraic independence of the power sums** — p₁, …, pₙ are algebraically independent whenever n! is a non-zero-divisor, in particular over ℤ ([`TauCeti.psumAlgHom_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/AlgHom.html#TauCeti.psumAlgHom_injective)).
- **The power sums do not generate over ℤ** — in two variables, e₂ is not in ℤ[p₁, p₂], so the unit hypothesis for generation is needed ([`TauCeti.esymm_two_notMem_adjoin_psum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/AlgHom.html#TauCeti.esymm_two_notMem_adjoin_psum)).
- **Antisymmetric polynomials are Vandermonde times symmetric** — if 2 is regular, a polynomial that every permutation multiplies by its sign is the Vandermonde product times a symmetric polynomial ([`MvPolynomial.exists_isSymmetric_eq_vandermonde_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Discriminant.html#MvPolynomial.exists_isSymmetric_eq_vandermonde_mul)). Together with the [regularity of the Vandermonde product](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Discriminant.html#MvPolynomial.isRegular_vandermonde), this gives the roadmap's 3.2 in substance.

### Notable definitions and infrastructure

- **Triangular substitutions** — [`TauCeti.aeval_surjective_of_varSeq_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/VarSeq.html#TauCeti.aeval_surjective_of_varSeq_mem) shows that a substitution Yᵣ ↦ Eᵣ is surjective when each Yᵣ can be recovered from Eᵣ and the lower terms. Both Layer 1 injectivity proofs reduce to Mathlib's elementary presentation through it.
- **The Jacobian of basic invariants in characteristic zero** — for a faithful action, the [exact Jacobian formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/Hyperplane/Jacobian.html#Representation.exists_jacobian_eq_algebraMap_mul_prod_dual_inertia_sub_one) writes the Jacobian as a nonzero scalar times a product over the reflecting hyperplanes. Separately, [`Representation.jacobian_ne_zero_of_surjective_aeval`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/Jacobian.html#Representation.jacobian_ne_zero_of_surjective_aeval) gives its nonvanishing. These are the characteristic-zero precursors of 4.3 and 4.5.
- **Hilbert's finiteness for linearly reductive bialgebras** — [`TauCeti.ComoduleAlgebra.fg_coinvariants_symmetricAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/LinearlyReductive.html#TauCeti.ComoduleAlgebra.fg_coinvariants_symmetricAlgebra) is the engine that 5.1 is meant to specialise to forms.

### Roadmap coverage

**Layer 1** is done. Its targets are both algebraic independence statements and the failure of integral generation by the power sums, together with the generation API. (1.3 and 1.4 are API or restatements, not targets.)

**Layer 3** is partial. Divisibility by the Vandermonde product and the "Δ times symmetric" statement exist as `MvPolynomial` lemmas, though not under the roadmap's `IsAlternating`. The alternating-group decomposition g + hΔ of 3.3 was searched for and not found. The discriminant identities of 3.4 are Checks.

**Layers 2, 4 and 5** are untouched. No Waring coefficient, partition-indexed expansion of pₖ, degree identity, converse Chevalley–Shephard–Todd theorem, or form invariant (`FormIndex`, `formInvariants`, Cayley–Sylvester, Hermite reciprocity) appears in the tree.

## The frontier

- **Waring's formula (Layer 2)** — define the coefficient k(ℓ − 1)!/∏ mᵢ!, prove its integrality, then prove both partition expansions of pₖ in the eⱼ and in the hⱼ. Newton's identity for the hₖ that the h-form needs is [available](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/PowerSum.html#TauCeti.mul_hsymm_eq_sum).
- **Invariants of the alternating group (3.3)** — when 2 is invertible and n ≥ 2, every Aₙ-invariant is g + hΔ for unique symmetric g, h. This follows quickly from the existing Vandermonde division. Stating 3.1–3.2 under `IsAlternating` would also align the names.
- **Product of the degrees and the rank over a parameter system (4.1, 4.2)** — ∏ dᵢ = |G| over every field, and the rank ∏ dᵢ of Sym W over a homogeneous system of parameters. Neither is in the tree.
- **Jacobians over every field, then the converse and the sum of degrees (4.3–4.5)** — the Jacobian nonvanishing exists only in characteristic zero. The converse of Chevalley–Shephard–Todd and ∑ dᵢ = n + N wait on the arbitrary-field Jacobian lemmas of 4.3.
- **Hilbert's finiteness for forms (5.1)** — define forms with their SLₙ-invariants and specialise the linearly reductive finiteness theorem. The binary-form results of 5.2–5.4 build on this.
