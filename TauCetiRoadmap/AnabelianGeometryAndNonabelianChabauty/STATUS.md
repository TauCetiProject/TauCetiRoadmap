<!--tauceti-status:v1 {"roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"inflation-restriction exactness, exact sequences of pointed sets, the central H2 obstruction and abelian finite-quotient transport; earlier extent unassessed","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"e91d8339342f0a5b6e84f42c1115135e603159639b4b09780bce2ce865b00ee0","roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AnabelianGeometryAndNonabelianChabauty

This file documents the status of the AnabelianGeometryAndNonabelianChabauty roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, continuous nonabelian cohomology, is partly in place. This report confirms its torsor classification, its finite-quotient colimit theorem and its comparison with abelian continuous cohomology. This is the roadmap's first report, so the extent of earlier Layer 0 work is unclear: the new results are stated in terms of an existing H¹ carrier with inflation and twisting. Nothing here bears on Layers 1–7, so none of the three main theorems can be reported as proved.

### Named results

- **Classification of torsors by H¹** — for a topological group G acting continuously on a possibly noncommutative topological group A, isomorphism classes of (G, A)-torsors are in bijection with continuous H¹(G, A). Two torsors have the same class exactly when they are isomorphic, and a torsor's class is trivial exactly when it has a G-fixed point. This is Kim's Proposition 1 ([`torsorClassEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.torsorClassEquiv), [`ofTorsor_eq_ofTorsor_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.ofTorsor_eq_ofTorsor_iff), [`ofTorsor_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.ofTorsor_eq_one_iff)).
- **The nonabelian finite-quotient colimit theorem** — for compact G and discrete coefficients U, H¹(G, U) is the filtered colimit, in types, of the groups H¹(G/N, U^N) over open normal subgroups N, with inflation as the colimit maps ([`finiteQuotientIsColimit`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient.html#TauCeti.NonabelianH1.finiteQuotientIsColimit)).
- **Injectivity of refinement** — the maps between the H¹ of finer and coarser finite quotients are injective, and they send only the base point to the base point ([`transition_injective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Inflation.html#TauCeti.NonabelianH1.transition_injective)).
- **The canonical additive comparison** — for commutative coefficients M, nonabelian H¹ of `Multiplicative M` is the additive continuous H¹ as a pointed set. The comparison is natural in compatible pairs of maps and identifies the invariants as well ([`additiveEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Abelian.html#TauCeti.NonabelianH1.additiveEquiv), [`additiveEquiv_map`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Abelian.html#TauCeti.NonabelianH1.additiveEquiv_map)).

### Notable definitions and infrastructure

- **Semilinear torsors and their isomorphisms** — a topological right A-torsor whose G-action satisfies g(p·a) = (gp)·(ga). This is the carrier that path torsors will be modelled on ([`IsSemilinearTorsor`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Torsor/Semilinear.html#TauCeti.IsSemilinearTorsor), [`TorsorEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Torsor/Semilinear.html#TauCeti.TorsorEquiv)).
- **The torsor model of a cocycle** — a copy of A on which g acts by x ↦ c(g)·g(x). It realises every class as a torsor and gives the inverse of the classification ([`TorsorModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.Cocycle.TorsorModel)).
- **The finite-quotient diagram** — the H¹ of the open normal quotients, with refinement maps between them. This is the shape on which profinite comparisons are made ([`finiteQuotientDiagram`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient.html#TauCeti.NonabelianH1.finiteQuotientDiagram)).

### Roadmap coverage

Layer 0 is partial. Four parts now have proofs here:

- the abelian comparison (§§0.2, 0.15);
- the quotient transition maps (§0.17);
- the finite-quotient colimit (§0.18);
- the torsor classification (§0.33).

Whether the rest of Layer 0 has landed is not established here: the exact sequences of pointed sets, central obstructions and the connecting map to H², inflation–restriction exactness, and the kernel and twisting machinery. Layers 1–7 are unassessed: étale K(π,1) schemes and arithmetic paths, unipotent fundamental groups, anabelian reconstruction, Selmer varieties, Chabauty–Kim finiteness, quadratic Chabauty and the section-conjecture frontier.

## The frontier

- **Nonabelian inflation–restriction exactness (§0.35)** — show that a class is inflated from G/N exactly when its restriction to N is trivial, and deduce the inflation-induced finite-quotient equivalence. The refinement and inflation results above are its direct inputs. It is not established here whether this landed earlier.
- **Abelian finite-quotient transport (§0.19)** — for profinite G and discrete additive M, match nonabelian inflation and refinement with the additive ones through the new comparison. This identifies the new colimit with the existing additive one and opens the central H² bridge.
- **Exact sequence of pointed sets and central obstructions (§§0.27–0.28, §0.34)** — the coset action for a closed equivariant subgroup, the connecting map to H² for central extensions, and the obstruction on gauge classes.
- **Arithmetic path torsors (Layer 1, §1.1)** — the torsor classification is what will send a rational point to its class in nonabelian Galois cohomology. That needs the étale fundamental group and its exact sequence from EtaleCohomologyFoundations, and nothing here bears on Layer 1.
- **Algebraic versus topological torsors (Layer 4, §4.4)** — the classification above is for topological torsors with equivariant homeomorphisms. The README routes its use for geometric path torsors through an effective filtered affine comparison that keeps the coaction and filtration. None of that is present yet.
