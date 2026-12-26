<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomology","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"S-unit Kummer (0.9), the G_{F,S} case of 0.10, cup/Shapiro (0.11), restriction and corestriction for the 0.8 composite","state":"partial"},{"id":"Layer 2","remaining":"abelian Kummer/Selmer and descent (2.12a), saturation (2.6), compact/rational 2.7, coranks, Poitou-Tate, Selmer complexes","state":"partial"},{"id":"Layer 2A","state":"untouched"},{"id":"Layer 3","remaining":"everything except the algebraic form of 3.21, starting with Iwasawa cohomology (3.1)","state":"partial"},{"id":"Layer 4","remaining":"4.13-4.14 dual/Tate-line parts, criticality (4.15), 4.29 rows at 2 and q not dividing n, crystalline conditions, main-conjecture statements","state":"partial"}],"readme_sha":"d6a77e002e306c8afb0ca46085a1a3089e1528b4c3a4003eac1f330850a41dbf","roadmap":"SelmerIwasawaCohomology","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SelmerIwasawaCohomology

This file documents the status of the SelmerIwasawaCohomology roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done: p-adic Kummer theory and weak semisimplicity, but not S-units or cup products. Layer 2 has the Selmer-structure interface, change of conditions, the unramified and Greenberg conditions, duality for Selmer data, a descent sequence, and the carriers for abelian varieties, including Sha. Coranks, Poitou–Tate and Selmer complexes are not there yet. In Layer 3 only the Fitting–characteristic comparison has landed. Layer 4 has its first archimedean and congruent-number pieces, and Layer 2A has not begun.

### Named results

- **p-adic Kummer theory** — for every field K in which p is invertible, [continuous `H¹(G_K, ℤ_p(1))` is isomorphic to the multiplicative completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Cohomology.html#TauCeti.padicKummerCohomologyEquiv) `(Kˣ)^`. When the power-class quotients are discrete, the isomorphism is [a homeomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Homeomorphism.html#TauCeti.padicKummerCohomologyContinuousLinearEquiv).
- **Rubin's Lemma I.5.3** — for a T₁ `G_{K,S}`-module, the inflated classes in `H¹(G_K, M)` are [exactly those unramified at every finite place outside S](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Unramified/Inflation.html#TauCeti.RestrictedRamification.range_explicitMap1_restrictionS). As a result, Selmer groups over `G_{K,S}` sit inside `H¹(K, M)`.
- **Fitting equals characteristic** — over `R⟦X⟧`, with R a DVR with finite residue field, a finitely generated torsion module with no nonzero finite submodule [has equal Fitting and characteristic ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/FiniteSubmodules.html#TauCeti.Iwasawa.fittingIdeal_eq_charIdeal_of_forall_finite_eq_bot). This is §3.21, deduced from the [projective-dimension-one case](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Divisorial.html#TauCeti.Iwasawa.fittingIdeal_eq_divisorialCharIdeal) over noetherian integrally closed domains.
- **Integral lifting of weak semisimplicity** — suppose an endomorphism of a finite free module over a DVR is weakly semisimple modulo the uniformizer, and its generic fixed space is no smaller than its residual one. Then it [is weakly semisimple integrally and generically](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/IntegralLifting.html#Module.End.isWeaklySemisimple_and_finrank_eq_of_residueField) (Liu–Tian–Xiao–Zhang–Zhu, Lemma 2.1.5).
- **Pole order of the Hodge Gamma factor** — at each integer, the real-place Gamma factor of an archimedean realisation [has meromorphic order equal to minus its integer pole count](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/GammaFactor.html#TauCeti.Hodge.ArchimedeanRealization.meromorphicOrderAt_hodgeGammaFactor_hodgeGammaFactors). A matching statement holds at complex places (§4.14).

### Notable definitions and infrastructure

- **Selmer structures and descent** — [`TopSelmerStructure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure) carries local conditions on continuous `H¹`, and the [change-of-conditions sequence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SelmerData/ChangeOfConditions.html#TauCeti.SelmerData.exact_inclusion_localConditionComparison) is proved. Discrete Selmer structures now have a descent sequence for a short exact sequence of coefficients, [exact in the middle](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Descent.html#TauCeti.ContCohomology.SelmerStructure.exact_descentConnecting_descentMap) and at both ends.
- **Sha of an abelian variety** — the geometric points form a [discrete Galois module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Points/Galois.html#TauCeti.AlgebraicGeometry.AbelianVariety.pointRep). The [Tate–Shafarevich group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.sha) is defined over all places, is identified with Mathlib's, and is functorial, with `[n]` acting as multiplication by n.
- **The unramified condition** — the [unramified condition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Unramified.html#TauCeti.ContinuousCohomology.unramifiedCondition) is the kernel of restriction to inertia. For discrete modules it is the image of inflation, and over local fields it is the [Frobenius coinvariants of `M^{I_K}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/Cohomology.html#TauCeti.unramifiedH1AddEquivCoinvariants).

### Roadmap coverage

**Layer 0 is partial.** §§0.4–0.7, 0.12 and 0.13 are done. §0.8 is done apart from restating restriction and corestriction for the composite, and §0.10 is done for the full `G_K`. Searches found nothing for the S-unit identification (§0.9) or for the §0.11 compatibilities.

**Layer 2 is partial.** §§2.1–2.5 and 2.8 are done. §2.7 is done for discrete coefficients, §2.9 has Rubin's lemma, and §2.13 has its algebraic duality. §2.12a has its point, Galois-module and Sha carriers. Its Kummer map, `Sel_φ(A/K)`, finiteness and annihilators are missing. Searches found nothing for saturation (§2.6), ordinary filtrations (§2.8a), coranks (§2.11), Poitou–Tate (§§2.19–2.20) or Selmer complexes (§2.21 onward).

**Layer 3 is partial.** §3.21 holds in its algebraic form. No Iwasawa cohomology (§3.1) or later machinery was found.

**Layer 4 is partial.** §4.13 has the realisation and its diagonal multiplicities, and §4.14 has the Gamma factors and their order formula. §4.29 has the local Kummer images at ℝ and at odd primes dividing n. §4.11 has the inverse-different comparison of duals, but not the crystalline annihilators.

**Layer 2A is untouched.**

## The frontier

- **Abelian Kummer and Selmer groups (§2.12a)** — define the Kummer map `B(K)/φA(K) → H¹(K, A[φ])` and `Sel_φ(A/K)`. Then specialise the new abstract descent sequence to `0 → B(K)/φA(K) → Sel_φ → ker(Ш(A) → Ш(B)) → 0`.
- **Completing the local Kummer table (§4.29)** — compute the image at 2, which depends on n mod 8, and at odd primes not dividing n. Parity itself needs Cassels–Tate.
- **Criticality and Tate duals (§§4.13–4.15)** — add direct sums, the Tate-dual realisation and the Tate line. Prove the dual pole-order formula, and then define `r_V` and Greenberg criticality.
- **Compatibilities of p-adic Kummer theory (§0.8)** — restate restriction, and corestriction against the norm, for the composite isomorphism. The limit-map versions already exist.
- **Iwasawa cohomology (§3.1)** — the corestriction-limit complex and its `R⟦Γ⟧`-module structure, on which the rest of Layer 3 depends.
