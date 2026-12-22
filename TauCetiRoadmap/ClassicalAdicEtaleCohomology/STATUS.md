<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"universal property, completion and plus ring of A^h; G_A(U) along rational subsets; uniqueness in Gabber's test; Sections 2.2-2.6 incl. Zariski-Riemann vanishing","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","remaining":"analytic interpretation of radial regions, tame coverings of the disc, disc and annulus cohomology, smooth families (10.5-10.6)","state":"partial"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"c85c1e9374a196587e813f7fa1af099e647a7fa2f531883854561d418b60deb5","roadmap":"ClassicalAdicEtaleCohomology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ClassicalAdicEtaleCohomology

This file documents the status of the ClassicalAdicEtaleCohomology roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Section 2.1 of Layer 2 is done. It contains the henselian theory of Huber rings, now including the henselization Aʰ as a henselian Huber ring. Still missing from Section 2.1 are the universal property and completion statements for Aʰ, and henselization along rational subsets. Layer 10 has its discs and annuli, but only as sets. No cohomological headline has been established. Layers 1, 3–9 and 11 have not been assessed.

### Named results

- **Independence of the henselian datum** — for an open subring B of A° in any Huber ring A, (B, B ∩ A°°) is henselian exactly when (A°, A°°) is. This is Huber's equivalence of henselian conditions, with no completeness hypothesis ([`henselianRing_comap_topologicallyNilpotentIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Independence.html#TauCeti.Huber.henselianRing_comap_topologicallyNilpotentIdeal_iff)).
- **A Huber ring is its own henselization exactly when it is henselian** — the canonical map A → Aʰ is an isomorphism of topological rings if and only if A is henselian. In particular, complete Huber rings are unchanged by henselization ([`isHomeomorph_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Henselization.html#TauCeti.Huber.PairOfDefinition.Henselization.isHomeomorph_algebraMap_iff)).
- **The unit criterion on the adic spectrum (Wedhorn 7.51–7.52)** — over a henselian Huber pair, every proper ideal lies in the support of a point of Spa(A, A⁺). So an element is a unit exactly when no point vanishes on it ([`isUnit_iff_forall_mem_spa_notMem_supp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Support.html#TauCeti.ValuationSpectrum.isUnit_iff_forall_mem_spa_notMem_supp)).
- **Gabber's root criterion for henselian pairs** — (R, I) is henselian exactly when I lies in the Jacobson radical and every polynomial Tⁿ(T − 1) + (terms with coefficients in I) has a root in 1 + I ([`henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/RootCriterion.html#TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add)).
- **Valuation rings with separably closed fraction field are strictly henselian** — this is one ingredient for Zariski–Riemann vanishing ([`ValuationRing.isStrictlyHenselianLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/IntegrallyClosed.html#TauCeti.ValuationRing.isStrictlyHenselianLocalRing)).

### Notable definitions and infrastructure

- **Henselian Huber rings** ([`IsHenselian`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/IsHenselian.html#TauCeti.Huber.IsHenselian)) — this is the hypothesis that replaces completeness. It covers discrete and complete rings, and the results on supports in Spa are stated under it.
- **The henselization of a Huber ring** ([`Henselization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Henselization.html#TauCeti.Huber.PairOfDefinition.Henselization)) — this is Aʰ = A ⊗_{A₀} A₀ʰ, built from a pair of definition (A₀, I). Its [ring of definition is the henselization of the pair (A₀, I)](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Henselization.html#TauCeti.Huber.PairOfDefinition.Henselization.ringOfDefinitionEquiv), and it is the input for henselization along rational subsets.
- **Closed and open discs and annuli** ([`closedDisc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.closedDisc), [`openAnnulus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Open.html#TauCeti.ValuationSpectrum.openAnnulus)) — these are defined by valuative inequalities at every rank and are relatively open via rational subsets.

### Roadmap coverage

**Layer 2 is partial.** Section 2.1 has the following:

- the permanence lemmas;
- Gabber's test in both directions;
- independence of the henselian datum;
- the class of henselian Huber rings and its unit criterion;
- the henselization Aʰ, with clauses (i) and (iv).

Section 2.1 still lacks four things:

- the uniqueness clause of Gabber's test;
- the universal property of Aʰ, its functoriality and the isomorphism of completions;
- the plus-ring version (A, A⁺)ʰ;
- henselization G_A(U) along rational subsets.

A search found Zariski–Riemann preliminaries on valuation subrings but no special subsets and no Zariski–Riemann vanishing, so Sections 2.2–2.6 are not established.

**Layer 10 is partial.** Sections 10.1–10.2 are done at the level of sets. Not yet done: their analytic interpretation, tame coverings of the disc (10.3), disc and annulus cohomology (10.4), and smooth families (10.5–10.6).

**Layers 1, 3–9 and 11 are unassessed.** Searches for pseudo-adic supports, nearby cycles, universal compactifications and taut spaces found nothing, but that does not settle these layers.

## The frontier

- **Universal property of Aʰ** — every continuous map from A to a henselian Huber ring should factor uniquely through A → Aʰ. This would make Aʰ independent of the pair of definition. Functoriality, the completion isomorphism and (A, A⁺)ʰ also remain.
- **Henselization along rational subsets, G_A(U)** — this needs Spa(G_A(U)) ≅ U, factorization for henselian targets landing in U, and agreement with the completed rational localization. It requires the universal property of Aʰ. The unit criterion that makes f(s) a unit is already in place.
- **Uniqueness in Gabber's test** — the root in 1 + I is unique. This is a small, self-contained gap.
- **Zariski–Riemann vanishing (2.4)** — this is stated in `Suggested.lean`. It needs the Zariski–Riemann locus as a limit of normal models, and the fact that étale cohomology agrees with Zariski cohomology on normal schemes with separably closed function field.
- **Disc and annulus cohomology (10.3–10.4)** — tame coverings of the closed disc, H⁰ = Z/n for the closed disc, and H¹ of the closed annulus generated by the Kummer class of the coordinate. These need the analytic étale site and the coefficient sheaves of Layer 1.
