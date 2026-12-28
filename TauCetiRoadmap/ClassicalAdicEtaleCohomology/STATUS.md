<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomology","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"functoriality and completion of A^h; G_A(U) along rational subsets; Gabber uniqueness; Zariski-Riemann vanishing; Sections 2.2, 2.3, 2.5, 2.6","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","remaining":"analytic interpretation of radial regions, tame coverings of the disc, disc and annulus cohomology, smooth families (10.5-10.6)","state":"partial"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"c85c1e9374a196587e813f7fa1af099e647a7fa2f531883854561d418b60deb5","roadmap":"ClassicalAdicEtaleCohomology","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: ClassicalAdicEtaleCohomology

This file documents the status of the ClassicalAdicEtaleCohomology roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Section 2.1 of Layer 2 is nearly finished: it has the henselian theory of Huber rings, and the henselization of a Huber ring or Huber pair together with its universal property. Section 2.4 has Huber's local isomorphism lemma, but Zariski–Riemann vanishing is not there. Layer 10 has its discs and annuli, but only as sets. No cohomological headline has been established. Layers 1, 3–9 and 11 have not been assessed.

### Named results

- **Huber's local isomorphism lemma** — take a normal integral scheme with separably closed function field and a map Y → X that is surjective on stalks. Every étale map to Y is then a local isomorphism, so the étale and Zariski sheaves on Y agree ([`isLocalIso_of_etale_of_isSepClosed_functionField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Etale/LocalIso.html#AlgebraicGeometry.Scheme.Hom.isLocalIso_of_etale_of_isSepClosed_functionField), [`isEquivalence_etaleToZariskiPushforward_of_isSepClosed_functionField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/ZariskiComparison.html#AlgebraicGeometry.Scheme.Hom.isEquivalence_etaleToZariskiPushforward_of_isSepClosed_functionField)).
- **The universal property of the henselization of a Huber ring** — every continuous map from A to a henselian Huber ring extends uniquely to Aʰ. So Aʰ does not depend on the pair of definition, and A is its own henselization exactly when it is henselian ([`existsUnique_continuous_ringHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Henselization.html#TauCeti.Huber.PairOfDefinition.Henselization.existsUnique_continuous_ringHom)).
- **Independence of the henselian datum** — let B be an open subring of A° in any Huber ring A. Then (B, B ∩ A°°) is henselian exactly when (A°, A°°) is, with no completeness hypothesis ([`henselianRing_comap_topologicallyNilpotentIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Independence.html#TauCeti.Huber.henselianRing_comap_topologicallyNilpotentIdeal_iff)).
- **The unit criterion on the adic spectrum (Wedhorn 7.51)** — over a henselian Huber pair, an element is a unit exactly when no point of Spa(A, A⁺) vanishes on it ([`isUnit_iff_forall_mem_spa_notMem_supp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Support.html#TauCeti.ValuationSpectrum.isUnit_iff_forall_mem_spa_notMem_supp)).
- **Gabber's root criterion for henselian pairs** — (R, I) is henselian exactly when I lies in the Jacobson radical and every polynomial Tⁿ(T − 1) + (terms with coefficients in I) has a root in 1 + I ([`henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/RootCriterion.html#TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add)).

### Notable definitions and infrastructure

- **Henselian Huber rings** ([`IsHenselian`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/IsHenselian.html#TauCeti.Huber.IsHenselian)) — this hypothesis replaces completeness. It covers discrete and complete rings.
- **The henselization of a Huber pair** ([`Pair.henselization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Henselization.html#TauCeti.Huber.Pair.henselization)) — this is (Aʰ, (A⁺)ʰ). Its plus ring is the smallest ring of integral elements containing A⁺, and it is universal among maps to henselian Huber pairs.
- **Closed and open discs and annuli** ([`closedDisc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.closedDisc), [`openAnnulus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Open.html#TauCeti.ValuationSpectrum.openAnnulus)) — these are defined by valuative inequalities at every rank.

### Roadmap coverage

**Layer 2 is partial.** Most of Section 2.1 is done:

- the permanence lemmas and Gabber's test in both directions;
- independence of the henselian datum;
- henselian Huber rings and their unit criterion;
- the henselization Aʰ, with clauses (i), (ii) and (iv);
- the pair version (A, A⁺)ʰ, including its description as an integral closure.

Section 2.1 still lacks four things:

- functoriality of Aʰ;
- the completion isomorphism Â ≅ (Aʰ)^, although its ingredient for pairs, [comparing the completions of R and its henselization](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/Quotient.html#TauCeti.Henselization.completionEquiv), is in the tree;
- the uniqueness clause of Gabber's test;
- henselization G_A(U) along rational subsets.

In Section 2.4 the local isomorphism lemma is done. A search found the Zariski–Riemann space, but no description of the Zariski–Riemann space as a limit of models, and no vanishing theorem. A search for special subsets (2.2) also found nothing. Sections 2.2, 2.3, 2.5 and 2.6 are not established.

**Layer 10 is partial.** Sections 10.1–10.2 are done at the level of sets. Searches found none of the rest: their analytic interpretation, tame coverings and Kummer generators (10.3), disc and annulus cohomology (10.4), and smooth families (10.5–10.6).

**Layers 1, 3–9 and 11 are unassessed.**

## The frontier

- **Henselization along rational subsets, G_A(U)** — what remains is Spa(G_A(U)) ≅ U, factorization for henselian targets landing in U, and agreement with the completed rational localization. Both inputs, the universal property of (A, A⁺)ʰ and the unit criterion, are in place.
- **Functoriality and completion of Aʰ** — what remains is the induced map Aʰ → A′ʰ with its identity and composition laws, and the isomorphism Â ≅ (Aʰ)^. The pair-level completion comparison already exists.
- **Zariski–Riemann vanishing (2.4)** — the étale–Zariski comparison it needs on the models is now proved. What remains is the Zariski–Riemann locus as a limit of projective integral models (Huber's Lemma 2.1), and the vanishing argument itself.
- **Uniqueness in Gabber's test** — the root in 1 + I is unique.
- **Disc and annulus cohomology (10.3–10.4)** — this means tame coverings of the closed disc, H⁰ = Z/n for the closed disc, and H¹ of the closed annulus generated by the Kummer class of the coordinate. It needs the analytic étale site and the coefficient sheaves of Layer 1.
