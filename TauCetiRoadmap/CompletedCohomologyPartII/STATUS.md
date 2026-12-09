<!--tauceti-status:v1 {"roadmap":"CompletedCohomologyPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F","remaining":"integral and Schikhof duality, compact tensors and continuous derived functors, relative transfer, locally analytic vectors, leading-rank estimates","state":"untouched"},{"id":"Layer 0","remaining":"open-uniform pro-p basis and reductive specialization in 0.1; coherent support tower, tame coherence, non-neat model, test towers, Betti and trace comparisons","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d01f67a1842ff7875bbc5bc15953b8a368df5f3b9c96e33320a3bae7730c16a6","roadmap":"CompletedCohomologyPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CompletedCohomologyPartII

This file documents the status of the CompletedCohomologyPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the bottom of Layer 0, with the generic part of the level index (§0.1). It covers compact open subgroups, their common refinements, cofinality of neighbourhood bases and transport by automorphisms, all for abstract topological groups. None of the headline theorems has begun: the finite free Iwasawa model, finiteness and torsion, Hochschild–Serre descent and the completed Hecke algebra are all open. No other layer has landed work.

### Named results

- **The cofinality criterion for levels**: in a locally profinite group, a monotone codirected family of compact open subgroups is initial among all compact open subgroups exactly when it is a neighbourhood basis of the identity. This is the "finality of a normal basis" that §0.1 asks for, stated in the inclusion order rather than its opposite ([`TauCeti.CompactOpenSubgroup.initial_functor_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactOpenSubgroup.html#TauCeti.CompactOpenSubgroup.initial_functor_iff)).
- **Levels below K₀ suffice**: the compact open subgroups contained in a fixed one form an initial subcategory, so a tower over a fixed compact open K₀ computes the same colimit as the full level index ([`TauCeti.CompactOpenSubgroup.initial_functor_coe_Iic`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactOpenSubgroup.html#TauCeti.CompactOpenSubgroup.initial_functor_coe_Iic)).
- **A descending normal basis below a level**: in a first countable nonarchimedean group, every compact open K₀ contains a descending sequence of compact open subgroups that are normalized by K₀ and form a basis at the identity. This sequence supplies the finite deck quotients K₀/U that Layer 4 will need ([`TauCeti.CompactOpenSubgroup.exists_hasAntitoneBasis_conj_smul_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/CompactOpenSubgroup.html#TauCeti.CompactOpenSubgroup.exists_hasAntitoneBasis_conj_smul_eq)).

### Notable definitions and infrastructure

- **Compact open subgroups as levels**: a meet-semilattice under intersection, with a top element when the group is compact, nonempty in a locally profinite group, and with an additive version. This is the indexing poset for every colimit over p-levels ([`TauCeti.CompactOpenSubgroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/CompactOpenSubgroup.html#TauCeti.CompactOpenSubgroup)). The supplied material does not say whether it is the same as the compact-open carrier of SmoothRepresentationsOfLocalGroups SR.0.
- **Transport of levels by automorphisms**: a topological group isomorphism induces an order isomorphism on compact open subgroups. Continuous automorphisms therefore act on levels by taking images, which gives conjugation reindexing and its composition law. Conjugation by an element of the normalizer fixes the level ([`TauCeti.ContinuousAut.instMulActionCompactOpenSubgroup`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/CompactOpenSubgroup.html#TauCeti.ContinuousAut.instMulActionCompactOpenSubgroup)).

### Roadmap coverage

Layer 0 is partial, and the work so far sits entirely in §0.1. Common refinement by intersection, finality of a neighbourhood basis and transport with its composition law hold for general topological groups. Three parts of §0.1 have not landed:

- the open-uniform pro-p basis, including the p = 2 powerful convention;
- the specialization to the local points of the reductive group;
- the link to the SR.0 carrier.

§§0.2–0.7 are untouched: the coherent support diagram, tame coherence, non-neat realisation, the modular and compact test towers, the Betti comparison and trace normalisation. Layer F and Layers 1–8 are untouched; no declaration for any of their targets has landed in the work reported so far.

## The frontier

- **The open-uniform normal basis (§0.1)**: show that the power subgroups U^{p^r} of an open normal uniform subgroup form a normal pro-p basis of K₀, and prove their finality with the criterion above. This needs the open-uniform theorem of NoncommutativeAndEquivariantIwasawa §0.2.
- **The arithmetic level index (§0.1)**: instantiate the index at the compact opens of ∏_{v∣p} G(F_v). Conjugation must stay a reindexing transport rather than an indexing arrow, and same-lattice actions must be restricted to H_int.
- **The coherent arithmetic tower (§0.2)**: assemble the ordinary, compact-support and boundary complexes of ArithmeticLocallySymmetricSpaces into one diagram with pullback, reduction and the support triangle. This is the first point where arithmetic enters, and it needs the ALS finite-level models.
- **Fixed-exponent colimits (§1.1)**: the refinement finality now available is exactly what is needed to compute these colimits along a normal basis. The cohomology of an actual tower still waits on §0.2.
- **Layer F foundations**: integral compact–discrete and Schikhof duality (F.1) and relative transfer on finite CW pairs (F.3) use no arithmetic tower and could proceed in parallel. They need PadicLocalLanglandsForGL2Qp §§0.1 and 0.3 and AlgebraicTopology §5.3 respectively.
