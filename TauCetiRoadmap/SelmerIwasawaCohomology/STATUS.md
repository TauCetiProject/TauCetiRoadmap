<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomology","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"S-unit Kummer (0.9), the G_{F,S} case of 0.10, cup/Shapiro (0.11), restriction and corestriction for the 0.8 composite","state":"partial"},{"id":"Layer 2","remaining":"2.12a finiteness, local H¹ comparison and annihilators; saturation on T (2.6); compact/rational 2.7; coranks; Poitou-Tate; Selmer complexes","state":"partial"},{"id":"Layer 2A","state":"untouched"},{"id":"Layer 3","remaining":"everything except the algebraic form of 3.21, starting with Iwasawa cohomology (3.1)","state":"partial"},{"id":"Layer 4","remaining":"4.13-4.14 dual/Tate-line parts, criticality (4.15), 4.29 rows at 2 and q not dividing n, crystalline conditions, main-conjecture statements","state":"partial"}],"readme_sha":"d6a77e002e306c8afb0ca46085a1a3089e1528b4c3a4003eac1f330850a41dbf","roadmap":"SelmerIwasawaCohomology","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SelmerIwasawaCohomology

This file documents the status of the SelmerIwasawaCohomology roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done: p-adic Kummer theory and weak semisimplicity are there, but S-units and cup products are not. In Layer 2 the Selmer-structure interface, change of conditions, the unramified and Greenberg conditions, and now the abelian-variety Kummer descent sequence are in place. Coranks, Poitou–Tate and Selmer complexes have not begun. Layer 3 has only the Fitting–characteristic comparison, Layer 4 has its first archimedean and congruent-number pieces, and nothing has landed for Layer 2A.

### Named results

- **The φ-descent sequence for abelian varieties** — for an isogeny φ : A → B over a number field K, the sequence `0 → B(K)/φA(K) → Sel_φ(A/K) → ker(Ш(A/K) → Ш(B/K)) → 0` is exact: [on the left](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Selmer.html#TauCeti.AlgebraicGeometry.AbelianVariety.numberFieldKummerSelmerMap_injective), [in the middle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Selmer.html#TauCeti.AlgebraicGeometry.AbelianVariety.exact_numberFieldKummerSelmerMap_numberFieldSelmerShaMap) and [on the right](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Selmer.html#TauCeti.AlgebraicGeometry.AbelianVariety.numberFieldSelmerShaMap_surjective). Here `Sel_φ(A/K)` is cut out by local Kummer conditions at every place.
- **p-adic Kummer theory** — for every field K in which p is invertible, [continuous `H¹(G_K, ℤ_p(1))` is isomorphic to the multiplicative completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Cohomology.html#TauCeti.padicKummerCohomologyEquiv) `(Kˣ)^`.
- **Rubin's Lemma I.5.3** — for a T₁ `G_{K,S}`-module, the classes inflated into `H¹(G_K, M)` are [exactly those unramified at every finite place outside S](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Unramified/Inflation.html#TauCeti.RestrictedRamification.range_explicitMap1_restrictionS).
- **Fitting equals characteristic** — over `R⟦X⟧`, with R a DVR with finite residue field, a finitely generated torsion module with no nonzero finite submodule [has equal Fitting and characteristic ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/FiniteSubmodules.html#TauCeti.Iwasawa.fittingIdeal_eq_charIdeal_of_forall_finite_eq_bot) (§3.21).
- **Integral lifting of weak semisimplicity** — suppose an endomorphism over a DVR is weakly semisimple modulo the uniformizer and its generic fixed space is no smaller than its residual one. Then it [is weakly semisimple integrally and generically](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/IntegralLifting.html#Module.End.isWeaklySemisimple_and_finrank_eq_of_residueField) (§0.13).

### Notable definitions and infrastructure

- **Selmer structures and abstract descent** — [`TopSelmerStructure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure) carries local conditions on continuous `H¹`. For a short exact sequence of coefficients, discrete Selmer structures have a descent sequence [exact in the middle](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Descent.html#TauCeti.ContCohomology.SelmerStructure.exact_descentConnecting_descentMap) and at both ends.
- **Galois cohomology of abelian varieties** — the geometric points form a [discrete Galois module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Points/Galois.html#TauCeti.AlgebraicGeometry.AbelianVariety.pointRep) whose `H¹` [is torsion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Points/Cohomology.html#TauCeti.AlgebraicGeometry.AbelianVariety.isAddTorsion_H1_pointCoeff). Its [Kummer map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Kummer.html#TauCeti.AlgebraicGeometry.AbelianVariety.kummerMap) is natural in the field and in commutative squares. Ш is defined both with fixed coefficients and as the [classical group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha/Classical.html#TauCeti.AlgebraicGeometry.AbelianVariety.classicalSha), the first injecting into the second.
- **Groups of finite cotype and alternating pairings** — an abelian p-group with finite p-torsion [is `(ℚ_p/ℤ_p)^r` times a finite group](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/FiniteCotype.html#IsAddPGroup.exists_addEquiv_pi_padicQuotient_prod_quotient). An alternating pairing with zero radical over a PID [pairs the elementary divisors](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ElementaryDivisors/Torsion.html#LinearMap.IsAlt.exists_linearEquiv_prod_self). Both prepare for the structure of `Ш[p^∞]` and for parity.

### Roadmap coverage

**Layer 0 is partial.** §§0.4–0.7, 0.12 and 0.13 are done. §0.8 is done, including its check over ℚ, apart from restating restriction and corestriction for the composite. §0.10 is done for the full `G_K`. Searches found nothing for the S-unit identification (§0.9) or for the §0.11 compatibilities.

**Layer 2 is partial.** §§2.1–2.5 and 2.8 are done. §2.6 has the divisibility of conditions on W but not the saturation of conditions on T. §2.7 is done for discrete coefficients, and §2.9 has Rubin's lemma. §2.12a has its carriers, the Kummer map, `Sel_φ(A/K)`, the descent sequence and the finite-cotype decomposition. It still lacks Selmer finiteness, the local `H¹` comparison and the annihilators. §2.13 has its algebraic duality. Searches found nothing for ordinary filtrations (§2.8a), coranks (§2.11), Poitou–Tate (§§2.19–2.20) or Selmer complexes (§2.21 onward).

**Layer 3 is partial.** Only §3.21 holds, in algebraic form; no Iwasawa cohomology (§3.1) was found.

**Layer 4 is partial.** §4.13 has the realisation, and §4.14 has the Gamma factors and their order formula. §4.29 has the local Kummer images at ℝ and at odd primes dividing n, and §4.11 has the inverse-different comparison. Crystalline conditions, criticality (§4.15) and the main-conjecture statements were not found.

**Layer 2A is untouched.**

## The frontier

- **Finiteness in §2.12a** — prove that `Sel_φ(A/K)` is finite, by identifying the local Kummer images outside S with unramified classes. Then `Ш(A/K)[n]` is finite, and the finite-cotype decomposition applies to `Ш[p^∞]`.
- **Classical comparison of Ш** — show that the injection of the fixed-coefficient Ш into the classical group is onto. This is the local `H¹` comparison, by smooth approximation at finite places.
- **All-place Kummer annihilators (§2.12a)** — show that the local images for φ and its dual isogeny are exact annihilators under local Tate duality. This depends on ArithmeticGaloisDuality §D7.6.
- **Completing the local Kummer table (§4.29)** — compute the image at 2, which depends on n mod 8, and at odd primes not dividing n.
- **Iwasawa cohomology (§3.1)** — build the corestriction-limit complex and its `R⟦Γ⟧`-module structure. Layer 3 depends on it.
