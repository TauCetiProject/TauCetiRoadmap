<!--tauceti-status:v1 {"roadmap":"Chebotarev","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","state":"done"},{"id":"Layer 14","state":"done"}],"readme_sha":"1bcf8cd418e90a2ca63deaa31cf45b86dde345837f59fec31d1ce14933652c39","roadmap":"Chebotarev","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: Chebotarev

This file documents the status of the Chebotarev roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit has been reached. Over an arbitrary number field the library proves the Chebotarev density theorem in three forms: Dirichlet density, natural density and prime counting. It also proves the splitting-type, non-Galois and arithmetic-progression corollaries and the roadmap's acceptance tests. All fourteen layers are done, and recent work has restated existing results rather than adding milestones.

### Named results

- **The Chebotarev density theorem** — for a finite Galois extension `L / K` of number fields and a conjugacy class `C` of `Gal(L/K)`, the primes of `𝓞 K` with Frobenius class `C` have Dirichlet density `#C / #Gal(L/K)` ([`hasDirichletDensity_frobeniusPrimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.html#NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet)).
- **Natural-density Chebotarev** — the same primes have natural density `#C / #Gal(L/K)`, measured against a prime ideal theorem for `K` that the development proves for itself ([`hasNaturalDensity_frobeniusPrimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PrimeCounting/FrobeniusPrimeCount.html#NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet)).
- **The Chebotarev prime number theorem** — `π_C(x)` is asymptotic to `(#C / #Gal(L/K)) Li(x)` ([`frobeniusPrimeCount_isEquivalent_logIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PrimeCounting/FrobeniusPrimeCount.html#NumberField.Chebotarev.frobeniusPrimeCount_isEquivalent_logIntegral)). The proof starts from the abelian case of `ψ_C(x) / x → #C / #Gal(L/K)` and passes through `ϑ_C`.
- **Chebotarev for splitting types** — for `E = L^H`, the primes of `K` whose residue degrees in `E` form the multiset `μ` have density equal to the proportion of `Gal(L/K)` acting on the cosets of `H` with cycle type `μ`. This holds in both Dirichlet density ([`hasDirichletDensity_setOf_map_inertiaDeg_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/SplittingType.html#NumberField.Chebotarev.hasDirichletDensity_setOf_map_inertiaDeg_eq)) and natural density ([`hasNaturalDensity_setOf_map_inertiaDeg_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplittingType.html#NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq)). In particular, the completely split primes have natural density `1/[L:K]` ([`hasNaturalDensity_frobeniusPrimeSet_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplitsCompletely.html#NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet_one)).
- **Dirichlet's theorem on primes in arithmetic progressions** — for `m ≠ 0` and `a` a unit mod `m`, the primes `p ≡ a (mod m)` have Dirichlet density `1 / φ(m)` ([`hasDirichletDensity_primesCongruent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/PrimesCongruent.html#NumberField.Chebotarev.hasDirichletDensity_primesCongruent)) and natural density `1 / φ(m)` ([`hasNaturalDensity_primesCongruent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/PrimeCounting/PrimesCongruent.html#NumberField.Chebotarev.hasNaturalDensity_primesCongruent)).

### Notable definitions and infrastructure

- **The Frobenius prime set** ([`frobeniusPrimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/FrobeniusPrimeSet.html#NumberField.Chebotarev.frobeniusPrimeSet)) — the common carrier for every density and counting statement. It assigns no class to a ramified prime, so outside a finite set any splitting condition becomes a finite disjoint union of its fibres.
- **The cyclotomic analytic input** — for `F = K(μ_m)` and a nontrivial character `χ` of `Gal(F/K)`, the continued character series has no zeros on `Re s = 1` ([`cyclotomicCharacterSeriesC_ne_zero_of_re_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/GaloisCharacter/Cyclotomic/Nonvanishing.html#NumberField.Chebotarev.cyclotomicCharacterSeriesC_ne_zero_of_re_eq_one)). This yields cyclotomic Chebotarev ([`hasDirichletDensity_cyclotomicFrobenius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/Cyclotomic.html#NumberField.Chebotarev.hasDirichletDensity_cyclotomicFrobenius)), the starting point of the crossing route.
- **The cyclic fixed-field fibre count** ([`fixedField_frobenius_fiber_card`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/FixedField/FiberCount.html#NumberField.Chebotarev.fixedField_frobenius_fiber_card)) — over an unramified prime with Artin class `C` represented by `σ`, the primes of `L^⟨σ⟩` with relative Frobenius `σ` number exactly `#G / (#C · orderOf σ)`. This is the step that reduces general Chebotarev to the cyclic case.

### Roadmap coverage

All fourteen layers are done. The density spine, Layers 1 to 10, runs from powers of conjugacy classes and Frobenius fibres, through prime sums, cyclotomic characters, continuation, nonvanishing and cyclotomic density, to the auxiliary prime, the fixed-field fibre, and the abelian and general density theorems. The counting spine, Layers 11 to 14, covers `ψ_C`, `ϑ_C` and `π_C`, the weighted transfer package, natural density and the consistency theorems. Named witnesses discharge the acceptance tests.

## The frontier

- **Nothing remains on the roadmap as written.** Every layer's milestones are proved, so what is left is consolidation rather than new mathematics.
- **Interface names** — the README still calls the character weight `cyclotomicCharacterWeight`, but the library has only [`galoisCharacterWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/GaloisCharacter/Weight.html#MonoidHom.galoisCharacterWeight) and no alias under the README's name. Either the README should change or an alias should be added.
- **Effective Chebotarev** — error terms, zero-free regions and the exceptional-zero contribution are out of scope by design. They belong to the Zeros of L-functions roadmap, which consumes this roadmap's `ψ_C`, `ϑ_C` and `π_C`.
