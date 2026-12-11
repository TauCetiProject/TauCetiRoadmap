<!--tauceti-status:v1 {"roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"δ² on H¹ classes (§§0.27–0.28) and inflation–restriction exactness (§0.35); twisting, kernel and gauge sections unassessed","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a2c019a74be0c2752e1e96d6ae9be6cc5532bf915b0c2b5ad4076c159ebff859","roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: AnabelianGeometryAndNonabelianChabauty

This file documents the status of the AnabelianGeometryAndNonabelianChabauty roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, continuous nonabelian cohomology, is partly done. It has the torsor classification, the exact sequence of pointed sets for a subgroup, the finite-quotient colimit in both its nonabelian and abelian forms, and the central H² obstruction at the level of cochains. That obstruction has not yet been made into a map on H¹ classes, and inflation–restriction exactness has not been proved. Layers 1–7 are unassessed, so none of the three main theorems is proved.

### Named results

- **Classification of torsors by H¹** — for a topological group G acting continuously on a topological group A that need not be commutative, (G, A)-torsors up to isomorphism correspond bijectively to continuous H¹(G, A), and a torsor's class is trivial exactly when the torsor has a G-fixed point. This is Kim's Proposition 1 ([`torsorClassEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.torsorClassEquiv), [`ofTorsor_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.ofTorsor_eq_one_iff)).
- **The exact sequence of pointed sets** — for an equivariant subgroup embedding A → B, not necessarily normal, the sequence Bᴳ → (B/A)ᴳ → H¹(G, A) → H¹(G, B) is exact at each term, and the fibres of the connecting map are the Bᴳ-orbits on invariant cosets ([`map_eq_one_iff_mem_range_connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.map_eq_one_iff_mem_range_connecting), [`connecting_eq_connecting_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.connecting_eq_connecting_iff)).
- **The central obstruction to lifting a cocycle** — for a central extension of B by M whose kernel is embedded topologically, the defect of a continuous lift gives a class in continuous H²(G, M). The class does not depend on the lift, and it vanishes exactly when the cocycle lifts to B ([`H2pi_eq_zero_iff_exists_cocycle_lift`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralDefect.html#TauCeti.NonabelianH1.H2pi_eq_zero_iff_exists_cocycle_lift)).
- **The nonabelian finite-quotient colimit theorem** — for compact G and discrete coefficients U, H¹(G, U) is the filtered colimit of the H¹(G/N, U^N) over open normal N, along refinement maps that are injective ([`finiteQuotientIsColimit`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient.html#TauCeti.NonabelianH1.finiteQuotientIsColimit)).
- **The abelian comparison and its finite-quotient transport** — for commutative coefficients, nonabelian H¹ is the additive continuous H¹ as a pointed set ([`additiveEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Abelian.html#TauCeti.NonabelianH1.additiveEquiv)). The comparison also respects inflation, refinement and descent. As a result, for compact G and discrete M, the additive H¹(G, M) is the colimit of sets of the H¹(G/U, Mᵁ) along additive inflation ([`isColimitForgetExplicitFiniteQuotientCocone1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient/Abelian.html#TauCeti.NonabelianH1.isColimitForgetExplicitFiniteQuotientCocone1)).

### Notable definitions and infrastructure

- **Semilinear torsors** — topological right A-torsors whose G-action satisfies g(p·a) = (gp)·(ga). Path torsors will be modelled on these ([`IsSemilinearTorsor`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Torsor/Semilinear.html#TauCeti.IsSemilinearTorsor)).
- **The connecting map on invariant cosets** — sends an invariant coset [b] to the class of g ↦ b⁻¹(g·b). Kernel and subgroup arguments will use it, including Kim's induction up the lower central series ([`connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.connecting)).
- **The positive defect** — the 2-cochain b(g)·g(b(h))·b(gh)⁻¹ of any lift. In additive coefficients it is the differential d¹, and δ² will be built from it ([`defect`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralDefect.html#TauCeti.NonabelianH1.defect)).

### Roadmap coverage

Layer 0 is partial. These parts are proved:

- the abelian comparison (§§0.2, 0.15);
- quotient transitions and the finite-quotient colimit (§§0.17–0.18);
- all of §0.19, which covers both the abelian finite-quotient transport and the central H² bridge with lift exactness;
- connecting cocycles (§0.20);
- the torsor classification (§0.33);
- the invariant-coset exact sequence (§0.34).

The map δ² on classes (§§0.27–0.28) and inflation–restriction exactness (§0.35) are missing. The reports so far do not establish the state of the twisting, kernel and gauge sections (§§0.3–0.14, 0.21–0.32, 0.36–0.37). Equivariant isomorphisms of coefficients do induce bijections on H¹, which is part of the coefficient functoriality there. Layers 1–7 are unassessed, because nothing reported so far bears on them.

## The frontier

- **The connecting map to H² on classes (§§0.27–0.28)** — the obstruction exists for a fixed cocycle and lift. What remains is to show that gauge-equivalent cocycles give the same class, to prove naturality for morphisms of central sequences, and to build the H¹(G, Z)-action on fibres. That action is the input to the decomposition in Kim's Proposition 2.
- **Nonabelian inflation–restriction exactness (§0.35)** — show that a class comes from G/N exactly when its restriction to N is trivial, and deduce the inflation-induced finite-quotient equivalence. The inflation, refinement and descent results already present are its direct inputs.
- **Arithmetic path torsors (Layer 1, §1.1)** — the torsor classification is what sends a rational point to its class in nonabelian Galois cohomology. This needs the étale fundamental group and its exact sequence from EtaleCohomologyFoundations.
- **Algebraic versus topological torsors (Layer 4, §4.4)** — the classification here is for topological torsors. The README routes geometric path torsors through an effective filtered torsor descent, and none of that is present yet.
