<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"henselian Huber-ring class and unit criterion, henselization A^h and G_A(U), converse Gabber test, Sections 2.2-2.6 incl. Zariski-Riemann vanishing","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","remaining":"analytic interpretation of radial regions, tame coverings of the disc, disc and annulus cohomology, smooth-family constructibility","state":"partial"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"d2dc033c83a778b9bf656b144129fc95cd028fc1ed6405209252fd4d9e2ebb03","roadmap":"ClassicalAdicEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ClassicalAdicEtaleCohomology

This file documents the status of the ClassicalAdicEtaleCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the henselian theory of Huber rings in Section 2.1 of Layer 2 has landed, and Layer 10 has discs and annuli as subsets of Spa(A, A⁺). None of the cohomological headlines is established here, from Zariski–Riemann vanishing to duality and disc cohomology, and Layers 1, 3–9 and 11 have not been assessed.

### Named results

- **Independence of the henselian datum** — let B be an open subring of the power-bounded elements A° of any Huber ring A. Then (B, B ∩ A°°) is henselian exactly when (A°, A°°) is, and on a fixed B the choice of open topologically nilpotent ideal does not matter. This is Huber's equivalence of henselian conditions, with no completeness hypothesis ([`henselianRing_comap_topologicallyNilpotentIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Independence.html#TauCeti.Huber.henselianRing_comap_topologicallyNilpotentIdeal_iff)).
- **Complete Huber rings are henselian** — in a complete Hausdorff Huber ring, every open subring of A° is henselian along every ideal of topologically nilpotent elements. In particular (A°, A°°) is a henselian pair ([`henselianRing_of_isOpen_subring`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Henselian/Basic.html#TauCeti.Huber.henselianRing_of_isOpen_subring)).
- **Henselian pairs under universal homeomorphisms** — if Spec R → Spec B is a universal homeomorphism, then (B, I) is henselian exactly when (R, IR) is. Since nil quotients are universal homeomorphisms, henselianity passes across quotients by nil ideals ([`Ideal.henselianRing_map_iff_of_isUniversalHomeomorphism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/UniversalHomeomorphism.html#Ideal.henselianRing_map_iff_of_isUniversalHomeomorphism)).
- **Valuation rings with separably closed fraction field are strictly henselian** — more generally, so is any integrally closed local domain with separably closed fraction field ([`ValuationRing.isStrictlyHenselianLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/IntegrallyClosed.html#TauCeti.ValuationRing.isStrictlyHenselianLocalRing)).
- **Annular exhaustion of the punctured disc** — for a topologically nilpotent ϖ, the closed annuli ϖⁿ ≤ |T| ≤ b exhaust the punctured closed disc. The roadmap computes the cohomology of the punctured disc through this exhaustion ([`iUnion_closedAnnulus_pow`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.iUnion_closedAnnulus_pow)).

### Notable definitions and infrastructure

- **Closed discs and annuli** ([`closedDisc`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.closedDisc), [`closedAnnulus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Basic.html#TauCeti.ValuationSpectrum.closedAnnulus)) are defined by valuative inequalities on Spa(A, A⁺) at every rank. A closed annulus is an intersection of two rational subsets for arbitrary radii, so it is relatively open with no unit hypothesis.
- **Open discs and annuli** ([`openAnnulus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Radial/Open.html#TauCeti.ValuationSpectrum.openAnnulus)) are unions of increasing closed stages and depend only on the cofinality of the radius families.
- **Transfer along a common ideal** — if a ring map restricts to a bijection I → I′, then (A, I) and (A′, I′) are henselian together. This lets henselianity move between rings of definition that share an ideal such as ϖⁿ⁺¹B₀′ ([`RingHom.henselianRing_iff_of_bijOn`](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/CommonIdeal.html#RingHom.henselianRing_iff_of_bijOn)).

### Roadmap coverage

**Layer 2 is partial.** Section 2.1 has its permanence results, the independence of the henselian datum and the henselianity of complete Huber rings. Only the root-existence direction of Gabber's polynomial test is visible. Several parts of Section 2.1 are not established here: the converse of that test, algebraic completeness of rings of definition, the class of henselian Huber rings with its unit criterion, and henselization of Huber rings and along rational subsets. Sections 2.2–2.6, including Zariski–Riemann vanishing, are also not established here. **Layer 10 is partial.** Sections 10.1–10.2 are done at the level of sets. Not established: their analytic interpretation over a complete field, tame coverings of the disc (10.3), the cohomology of discs and annuli with and without supports (10.4), and constructibility in smooth families (10.5). **Layers 1, 3–9 and 11 are unassessed:** this snapshot has no evidence about them either way.

## The frontier

- **Henselian Huber rings and their henselization** — the remaining Section 2.1 targets. They are the Prop-valued class "(A°, A°°) is henselian", the unit criterion (1 + A°° ⊆ A^×, maximal ideals closed), and the henselization A^h with its universal property and unchanged completion. A^h needs henselization of pairs from `SchemeAndStackFoundations`.
- **Henselization along rational subsets** — G_A(U) for U = R(T/s), with Spa(G_A(U)) ≅ U and completion equal to the completed rational localisation. It follows A^h.
- **Gabber's polynomial test, converse and uniqueness** — the roots-near-1 direction is available. What remains is the characterization of henselian pairs by that test and the uniqueness of the root.
- **Disc and annulus cohomology (10.3–10.4)** — tame finite étale coverings of the closed disc are trivial, the closed disc has H⁰ = Z/n and nothing higher, and H¹ of the closed annulus is Z/n, generated by the Kummer class of the coordinate. Prerequisites are the analytic étale site from `AdicEtaleGeometry` and the coefficient sheaves of Layer 1.
- **Zariski–Riemann vanishing (2.4)** — stated in `Suggested.lean`. It needs the description of the Zariski–Riemann locus as a limit of normal models, and étale = Zariski on normal schemes with separably closed function field. The strict henselianity of such valuation rings is one ingredient now available.
