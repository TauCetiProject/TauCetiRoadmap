<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomology","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"henselization A^h of Huber rings and G_A(U) along rational subsets, uniqueness in Gabber's test, Sections 2.2-2.6 incl. Zariski-Riemann vanishing","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","remaining":"analytic interpretation of radial regions, tame coverings of the disc, disc and annulus cohomology, smooth families (10.5-10.6)","state":"partial"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"cc9d912fa8dc06baad2b3a194714c26c4972d3bb8625acb6bc1a8c5884d60e1a","roadmap":"ClassicalAdicEtaleCohomology","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: ClassicalAdicEtaleCohomology

This file documents the status of the ClassicalAdicEtaleCohomology roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Section 2.1 of Layer 2, the henselian theory of Huber rings, is done except for henselization itself. That section now includes the class of henselian Huber rings and their unit criterion on Spa(A, A⁺). Layer 10 has its discs and annuli, but only as sets. None of the cohomological headlines is established here, from Zariski–Riemann vanishing to duality and disc cohomology. Layers 1, 3–9 and 11 have not been assessed.

### Named results

- **Independence of the henselian datum** — for an open subring B of A° in any Huber ring A, (B, B ∩ A°°) is henselian exactly when (A°, A°°) is. This is Huber's equivalence of henselian conditions, with no completeness hypothesis ([`henselianRing_comap_topologicallyNilpotentIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Independence.html#TauCeti.Huber.henselianRing_comap_topologicallyNilpotentIdeal_iff)).
- **Complete Huber rings are henselian** — in a complete Hausdorff Huber ring, (A°, A°°) is a henselian pair, so every henselian datum is one ([`isHenselian_of_completeSpace`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Basic.html#TauCeti.Huber.isHenselian_of_completeSpace)).
- **The unit criterion on the adic spectrum (Wedhorn 7.51–7.52)** — over a henselian Huber pair, every proper ideal lies in the support of a point of Spa(A, A⁺). So an element is a unit exactly when no point vanishes on it ([`isUnit_iff_forall_mem_spa_notMem_supp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Support.html#TauCeti.ValuationSpectrum.isUnit_iff_forall_mem_spa_notMem_supp)).
- **Gabber's root criterion for henselian pairs** — (R, I) is henselian exactly when I lies in the Jacobson radical and every polynomial Tⁿ(T − 1) + (terms with coefficients in I) has a root in 1 + I ([`henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/RootCriterion.html#TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add)).
- **Valuation rings with separably closed fraction field are strictly henselian** — this is one ingredient for Zariski–Riemann vanishing ([`ValuationRing.isStrictlyHenselianLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/IntegrallyClosed.html#TauCeti.ValuationRing.isStrictlyHenselianLocalRing)).

### Notable definitions and infrastructure

- **Henselian Huber rings** ([`IsHenselian`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/IsHenselian.html#TauCeti.Huber.IsHenselian)) — this is the hypothesis that replaces completeness. It covers discrete and complete rings, can be tested on a pair of definition or a pseudouniformizer, and gives the open unit group and closed maximal ideals. The results on supports and rational covers of Spa are now stated under it.
- **Standard rational refinements (Wedhorn 7.53–7.54)** — over a henselian Huber pair, every open cover of Spa(A, A⁺) is refined by a standard rational cover ([`exists_span_eq_top_forall_rationalSubset_subset_of_isOpen_of_iUnion_eq_univ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/RationalSubset/Refinement.html#TauCeti.ValuationSpectrum.exists_span_eq_top_forall_rationalSubset_subset_of_isOpen_of_iUnion_eq_univ)). This reduces cover arguments to finite generating sets.
- **Closed and open discs and annuli** ([`closedDisc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.closedDisc), [`openAnnulus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Open.html#TauCeti.ValuationSpectrum.openAnnulus)) — these are defined by valuative inequalities at every rank and are relatively open via rational subsets. The punctured disc is [exhausted by closed annuli](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.iUnion_closedAnnulus_pow).

### Roadmap coverage

**Layer 2 is partial.** In Section 2.1 the following are done:

- the permanence lemmas;
- Gabber's test in both directions;
- algebraic completeness of rings of definition of complete rings;
- independence of the henselian datum;
- the class of henselian Huber rings and its unit criterion.

Section 2.1 still lacks the uniqueness clause of Gabber's test, the henselization A^h of a Huber ring and the henselization G_A(U) along rational subsets. A search of the tree found no special subsets or Zariski–Riemann vanishing, so Sections 2.2–2.6 are not established here.

**Layer 10 is partial.** Sections 10.1–10.2 are done at the level of sets. Not yet done: their analytic interpretation, tame coverings of the disc (10.3), disc and annulus cohomology (10.4), and Sections 10.5–10.6 on smooth families.

**Layers 1, 3–9 and 11 are unassessed.** The supplied material gives no evidence about their milestones either way.

## The frontier

- **Henselization of Huber rings, A^h** — this needs the Huber topology on A ⊗_D D^h, the universal property for henselian targets, and the unchanged completion. Its algebraic input, the henselization of a pair, is now in the tree as [`Henselization.algebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselization/Algebra.html#TauCeti.Henselization.algebra).
- **Henselization along rational subsets, G_A(U)** — this needs Spa(G_A(U)) ≅ U, the factorization for henselian targets landing in U, and agreement with the completed rational localization. It follows A^h. The unit criterion that makes f(s) a unit for henselian targets is in place.
- **Uniqueness in Gabber's test** — the root in 1 + I is unique. This is a small, self-contained gap in Section 2.1.
- **Disc and annulus cohomology (10.3–10.4)** — tame coverings of the closed disc, H⁰ = Z/n for the closed disc, and H¹ of the closed annulus generated by the Kummer class of the coordinate. These need the analytic étale site and the coefficient sheaves of Layer 1.
- **Zariski–Riemann vanishing (2.4)** — this is stated in `Suggested.lean`. It needs the Zariski–Riemann locus as a limit of normal models, and étale = Zariski on normal schemes with separably closed function field.
