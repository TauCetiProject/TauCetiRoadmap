<!--tauceti-status:v1 {"roadmap":"QuadraticCharactersAndReduction","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"4a5fa9662214dd1d0166bd582d9fde113dc4b7ab381e92527c6bba073cc59a6a","roadmap":"QuadraticCharactersAndReduction","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: QuadraticCharactersAndReduction

This file documents the status of the QuadraticCharactersAndReduction roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. Every quadratic Dirichlet character now has its primitive discriminant at every level, which completes Layer 1. Layers 2–4 were already done: reduction of `ℤ[ω]` modulo every `m`, Frobenius over finite fields with the integral Frobenius congruence, and the complex embeddings with their coordinate bound.

### Named results

- **The primitive discriminant of a quadratic character** — every quadratic Dirichlet character of nonzero level agrees at the integers prime to its level with the character of exactly one fundamental discriminant `D` with `|D|` equal to its conductor. That `D` is `χ(−1)` times the conductor, and the result holds for values in any commutative ring (Montgomery–Vaughan, Theorem 9.13; [`existsUnique_isFundamentalDiscr_apply_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#MulChar.IsQuadratic.existsUnique_isFundamentalDiscr_apply_eq)).
- **The quadratic characters at a prime power** — at an odd prime power they are the principal character and the lifted Legendre character ([`isQuadratic_iff_eq_one_or_eq_changeLevel_quadraticChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/OddPrimePower/Quadratic.html#DirichletCharacter.isQuadratic_iff_eq_one_or_eq_changeLevel_quadraticChar)). At level `2^k` they are the principal character and the lifts of `χ₄`, `χ₈` and `χ₈′` ([`isQuadratic_iff_of_level_two_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Classification.html#DirichletCharacter.isQuadratic_iff_of_level_two_pow)).
- **The conductor product formula** — the conductor of a Dirichlet character is the product of the conductors of its local factors ([`conductor_eq_prod_conductor_localFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LocalFactor.html#DirichletCharacter.conductor_eq_prod_conductor_localFactor)).
- **The integral Frobenius congruence** — if `r` is not a square modulo the prime `p`, then `(u + v√r)^p ≡ u − v√r (mod p)` coefficientwise in `ℤ[√r]`. The hypothesis is sharp, including at `p = 2` ([`frobenius_congruence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/Frobenius.html#QuadraticAlgebra.frobenius_congruence)).
- **The coordinate bound for complex embeddings** — every `ℚ`-algebra map `σ : ℚ[√r] → ℂ` satisfies `‖σ(u + vω)‖ ≤ |u| + |v|√|r|`, for every rational `r` ([`norm_embedding_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/EmbeddingBound.html#QuadraticAlgebra.norm_embedding_le)).

### Notable definitions and infrastructure

- **The local factor of a Dirichlet character** — [`localFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LocalFactor.html#DirichletCharacter.localFactor) restricts a character to each prime-power part of its level. This reduces quadraticity and conductors to prime-power levels.
- **The quotient `ℤ[ω]/(m)`** — [`quotientSpanNatCastEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/Reduction.html#QuadraticAlgebra.quotientSpanNatCastEquiv) identifies it with the quadratic algebra over `ℤ/m` for every `m`, including `0` and `1`. Cardinality, coordinate rectangles and the Frobenius congruence are all read through it.
- **The nonsquare dictionary** — [`apply_natCast_eq_neg_one_iff_not_isSquare`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#DirichletCharacter.apply_natCast_eq_neg_one_iff_not_isSquare) turns a character value `χ(p) = −1` at an odd prime into the statement that `D` is not a square modulo `p`. This is the link from Layer 1 to the hypothesis of Layer 3.

### Roadmap coverage

All four layers are done. In Layer 1, §§1.1–1.3 give both local classifications with their conductors and counts, the equivalence of real and quadratic characters, and the conductor product. §1.4 now has existence and uniqueness of `D` at every level, the sign `χ(−1)`, [naturality under change of level](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/PrimitiveDiscriminant.html#DirichletCharacter.natAbs_eq_conductor_changeLevel_and_forall_isCoprime_iff), the unique squarefree radicand, and the Legendre values at odd primes not dividing the level. Layer 2 covers the kernel, the quotient and the cardinality `m²` for every `m`, coordinate rectangles, and the index-two comparison, which is an isomorphism modulo odd `m` and fails modulo `2`. Layer 3 covers the trichotomy, the Frobenius identities and the integral congruence. Its scalar-extension remark is now proved as well ([`forall_pow_card_eq_star_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/FiniteField.html#QuadraticAlgebra.forall_pow_card_eq_star_algebraMap_iff)). Layer 4 covers the two embeddings, their exhaustiveness for every rational `r`, coordinate recovery, the signature and the norm comparison.

## The frontier

- **No open milestone** — every target the README lists is proved. The supplied material shows no remaining gap, except that the roadmap's Lean names (`exists_unique_fundamental_discriminant` and others) differ from the library's.
- **Downstream use** — the README records no consumer on main. AnalyticNumberTheoryPartI §0.34c proves special cases of §3.3 and §4.1 inside its own argument, and the general forms here could replace them.
