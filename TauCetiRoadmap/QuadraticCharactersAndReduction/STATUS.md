<!--tauceti-status:v1 {"roadmap":"QuadraticCharactersAndReduction","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"4a5fa9662214dd1d0166bd582d9fde113dc4b7ab381e92527c6bba073cc59a6a","roadmap":"QuadraticCharactersAndReduction","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: QuadraticCharactersAndReduction

This file documents the status of the QuadraticCharactersAndReduction roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. Every quadratic Dirichlet character has its primitive discriminant at every level (Layer 1), `ℤ[ω]` is reduced modulo every `m` (Layer 2), Frobenius is described over finite fields and gives the integral Frobenius congruence (Layer 3), and the complex embeddings come with their coordinate bound (Layer 4).

### Named results

- **The primitive discriminant of a quadratic character** — every quadratic Dirichlet character of nonzero level agrees at the integers prime to its level with the character of exactly one fundamental discriminant `D` with `|D|` equal to its conductor. That `D` is `χ(−1)` times the conductor, and the result holds for values in any commutative ring (Montgomery–Vaughan, Theorem 9.13; [`existsUnique_isFundamentalDiscr_apply_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#MulChar.IsQuadratic.existsUnique_isFundamentalDiscr_apply_eq)).
- **The quadratic characters at a prime power** — at an odd prime power they are the principal character and the lifted Legendre character ([`isQuadratic_iff_eq_one_or_eq_changeLevel_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/OddPrimePower/Quadratic.html#DirichletCharacter.isQuadratic_iff_eq_one_or_eq_changeLevel_quadraticChar)). At level `2^k` they are the principal character and the lifts of `χ₄`, `χ₈` and `χ₈′` ([`isQuadratic_iff_of_level_two_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Classification.html#DirichletCharacter.isQuadratic_iff_of_level_two_pow)).
- **The trichotomy for quadratic algebras** — over a field `K`, the algebra `K[X]/(X² − bX − a)` is `K × K`, a field, or the ring of dual numbers, according as the polynomial has two distinct roots in `K`, none, or a double root ([`trichotomy`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Trichotomy.html#QuadraticAlgebra.trichotomy)).
- **The integral Frobenius congruence** — if `r` is not a square modulo the prime `p`, then `(u + v√r)^p ≡ u − v√r (mod p)` coefficientwise in `ℤ[√r]`. The hypothesis is sharp, including at `p = 2` ([`frobenius_congruence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/Frobenius.html#QuadraticAlgebra.frobenius_congruence)).
- **The coordinate bound for complex embeddings** — every `ℚ`-algebra map `σ : ℚ[√r] → ℂ` satisfies `‖σ(u + vω)‖ ≤ |u| + |v|√|r|`, for every rational `r` ([`norm_embedding_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/EmbeddingBound.html#QuadraticAlgebra.norm_embedding_le)).

### Notable definitions and infrastructure

- **The local factor of a Dirichlet character** — [`localFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LocalFactor.html#DirichletCharacter.localFactor) restricts a character to each prime-power part of its level. This reduces quadraticity and conductors to prime-power levels, and gives the conductor as the product of the local conductors ([`conductor_eq_prod_conductor_localFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LocalFactor.html#DirichletCharacter.conductor_eq_prod_conductor_localFactor)).
- **The quotient `ℤ[ω]/(m)`** — [`quotientSpanNatCastEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/Reduction.html#QuadraticAlgebra.quotientSpanNatCastEquiv) identifies it with the quadratic algebra over `ℤ/m` for every `m`, including `0` and `1`. Cardinality, coordinate rectangles and the Frobenius congruence are all read through it.
- **The nonsquare dictionary** — [`apply_natCast_eq_neg_one_iff_not_isSquare`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#DirichletCharacter.apply_natCast_eq_neg_one_iff_not_isSquare) turns a character value `χ(p) = −1` at an odd prime into the statement that `D` is not a square modulo `p`. This links Layer 1 to the hypothesis of Layer 3.

### Roadmap coverage

All four layers are done. Layer 1 has both local classifications with their conductors and counts, the equivalence of real and quadratic characters, the conductor product, and the discriminant theorem at every level, with the sign `χ(−1)`, [naturality under change of level](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#DirichletCharacter.natAbs_eq_conductor_changeLevel_and_forall_isCoprime_iff), the squarefree radicand and the Legendre values. Layer 2 has the kernel, the quotient with `m²` elements for every `m`, coordinate rectangles, and the index-two comparison, an isomorphism modulo odd `m` that fails modulo `2`. Layer 3 has the trichotomy, now for general monic quadratics over any field, with the even-cardinality control ([`isEmpty_quadraticAlgebra_algEquiv_prod_of_even_card`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Trichotomy.html#FiniteField.isEmpty_quadraticAlgebra_algEquiv_prod_of_even_card)). It also has the Frobenius identities ([`pow_card_eq_star`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/FiniteField.html#QuadraticAlgebra.pow_card_eq_star)), the scalar-extension remark ([`forall_pow_card_eq_star_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/FiniteField.html#QuadraticAlgebra.forall_pow_card_eq_star_algebraMap_iff)) and the integral congruence. Layer 4 has the two embeddings, the fact that they are the only ones for every rational `r`, coordinate recovery, the signature and the norm comparison.

## The frontier

- **No open milestone** — every target the README lists is proved. The only mismatch in the supplied material is that some of the roadmap's Lean names, such as `exists_unique_fundamental_discriminant`, differ from the library's.
- **Downstream use** — the README records no consumer on main. AnalyticNumberTheoryPartI §0.34c proves special cases of §3.3 and §4.1 inside its own argument, and the general forms here could replace them.
