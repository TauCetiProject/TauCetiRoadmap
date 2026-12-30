<!--tauceti-status:v1 {"roadmap":"RulerAndCompassConstructions","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 (ruler-and-compass predicate, constructibleField, isRulerCompassConstructible_iff); §1.2 restated for constructibleField","state":"partial"},{"id":"Layer 2","remaining":"§2.1 as inclusion into constructibleField; §2.2 totient criterion, exp_mem_constructibleField_iff_totient and Gauss–Wantzel","state":"partial"}],"readme_sha":"9a21c55dbce5d7fe99d36e9f9f9df23eb1e647b12bff29ce56978cf7f9b10e24","roadmap":"RulerAndCompassConstructions","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: RulerAndCompassConstructions

This file documents the status of the RulerAndCompassConstructions roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The field theory behind both layers is in place over a general base field: towers of square roots, the fact that their degrees are powers of two, and the equivalence between Galois extensions of `2`-power degree and towers. Nothing geometric has begun. No ruler-and-compass constructibility predicate or `constructibleField` exists, and neither does the totient number theory or the Gauss–Wantzel theorem.

### Named results

- **Galois `2`-extensions are square-root towers** — if `2 ≠ 0` in `K`, a Galois extension `E / K` is obtained by successively adjoining square roots exactly when `[E : K]` is a power of two; this is the content of §2.1 in both directions ([`IntermediateField.isSquareRootTower_iff_exists_finrank_eq_two_pow`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Galois.html#IntermediateField.isSquareRootTower_iff_exists_finrank_eq_two_pow)).
- **Towers exhaust the square-root closure** — an element lies in some tower of square roots exactly when it lies in every intermediate field containing the square roots of its elements. This is the general form of the tower half of §1.2 ([`IntermediateField.exists_isSquareRootTower_mem_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Basic.html#IntermediateField.exists_isSquareRootTower_mem_iff)), and there is a subfield version over `ℚ` in characteristic zero ([`Subfield.exists_isSquareRootTower_mem_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Basic.html#Subfield.exists_isSquareRootTower_mem_iff)).
- **Degrees in a tower are powers of two** — every element of a tower of square roots has a minimal polynomial of degree `2ᵏ` ([`IntermediateField.IsSquareRootTower.exists_natDegree_minpoly_eq_two_pow`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Basic.html#IntermediateField.IsSquareRootTower.exists_natDegree_minpoly_eq_two_pow)).
- **Roots of unity in towers** — when `2 ≠ 0` and the `n`-th cyclotomic polynomial is irreducible over `K`, this statement says when a primitive `n`-th root of unity lies in a tower of square roots; from its documentation summary alone it is not clear whether it already states the totient form of §2.2 ([`IsPrimitiveRoot.exists_isSquareRootTower_mem_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Galois.html#IsPrimitiveRoot.exists_isSquareRootTower_mem_iff)).

### Notable definitions and infrastructure

- **Towers of square roots** — an intermediate field built from `K` by finitely many steps `F ↦ F(x)` with `x² ∈ F`, stated inductively and shown equivalent to the README's explicit sequences `β₀, …, β_{r−1}`. Because towers are finite, integral and stable under images and composita, the constructible field can be described as their union once it is defined ([`IntermediateField.IsSquareRootTower`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SquareRootTower/Basic.html#IntermediateField.IsSquareRootTower)).

### Roadmap coverage

Both layers are partial, and in the same way: the general field theory is done, and none of the roadmap's own objects exist yet. In Layer 1, §1.1 is untouched, since the tree index has no ruler-and-compass predicate, no `constructibleField` and no geometry-equals-algebra theorem. §1.2 has its algebra in general form, with the tower characterization and the power-of-two degree, but not yet stated for `constructibleField`, and the degree-`3` checks (`∛2`, `cos(2π/9)`) are not established. In Layer 2, the content of §2.1 is proved as the Galois-tower equivalence above, but not yet as an inclusion into `constructibleField`. §2.2 is open: searches for the totient criterion and for Gauss–Wantzel found nothing.

## The frontier

- **`constructibleField` and its tower characterization** — define the smallest subfield of `ℂ` closed under square roots, then derive `mem_constructibleField_iff_exists_tower` and `exists_natDegree_minpoly_eq_two_pow` from the general tower results, which should now be short corollaries.
- **Galois `2`-extensions inside `constructibleField`** — `le_constructibleField_of_finrank_eq_two_pow` should follow from the Galois-tower equivalence once `constructibleField` exists.
- **The totient criterion** — `Nat.totient_eq_two_pow_iff`: `φ(n)` is a power of `2` exactly when `n` is `2ᵏ` times distinct Fermat primes. This is pure number theory and does not depend on anything else in the roadmap.
- **The algebraic Gauss–Wantzel statement** — `exp_mem_constructibleField_iff_totient`. It may largely reduce to the roots-of-unity tower statement above together with irreducibility of cyclotomic polynomials over `ℚ`, and it needs `constructibleField`.
- **Ruler and compass** — the `IsRulerCompassConstructible` predicate and `isRulerCompassConstructible_iff` (§1.1). This is the only genuinely geometric part: explicit constructions for field operations and square roots, and the induction showing that intersection points stay in the field. It is a prerequisite for the final Gauss–Wantzel theorem in `Suggested.lean`.
