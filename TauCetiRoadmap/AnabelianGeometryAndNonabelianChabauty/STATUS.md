<!--tauceti-status:v1 {"roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"δ² on H¹ classes (§§0.27–0.28), inflation–restriction exactness (§0.35), abelian finite-quotient transport (§0.19); twisting and kernel sections unassessed","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"461ddc6d21389e9bb072f5a0c98e2888e79951e0a2e3b60fb88e2595fa294f95","roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: AnabelianGeometryAndNonabelianChabauty

This file documents the status of the AnabelianGeometryAndNonabelianChabauty roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, continuous nonabelian cohomology, is partly done. It has the torsor classification, the finite-quotient colimit, the abelian comparison, the exact sequence of pointed sets for a subgroup, and the central H² obstruction at the level of cochains. That obstruction does not yet descend to a map on H¹ classes, and inflation–restriction exactness is not established. Layers 1–7 are unassessed, so none of the three main theorems is proved.

### Named results

- **Classification of torsors by H¹** — for a topological group G acting continuously on a possibly noncommutative topological group A, the (G, A)-torsors up to isomorphism correspond bijectively to continuous H¹(G, A), and a torsor's class is trivial exactly when it has a G-fixed point. This is Kim's Proposition 1 ([`torsorClassEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.torsorClassEquiv), [`ofTorsor_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.ofTorsor_eq_one_iff)).
- **The exact sequence of pointed sets** — for an equivariant subgroup embedding A → B, not necessarily normal, the sequence Bᴳ → (B/A)ᴳ → H¹(G, A) → H¹(G, B) is exact at each term, and the fibres of the connecting map are the Bᴳ-orbits on invariant cosets ([`map_eq_one_iff_mem_range_connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.map_eq_one_iff_mem_range_connecting), [`connecting_eq_connecting_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.connecting_eq_connecting_iff)).
- **The central obstruction to lifting a cocycle** — for a central extension of B by M with the kernel embedded topologically, the defect of a continuous lift gives a class in continuous H²(G, M). The class does not depend on the lift, and it vanishes exactly when the cocycle lifts to B ([`H2pi_eq_zero_iff_exists_cocycle_lift`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralDefect.html#TauCeti.NonabelianH1.H2pi_eq_zero_iff_exists_cocycle_lift), [`H2pi_eq_of_forall_eq_defect_central_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralDefect.html#TauCeti.NonabelianH1.H2pi_eq_of_forall_eq_defect_central_mul)).
- **The nonabelian finite-quotient colimit theorem** — for compact G and discrete coefficients U, H¹(G, U) is the filtered colimit of the H¹(G/N, U^N) over open normal N, along injective refinement maps ([`finiteQuotientIsColimit`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient.html#TauCeti.NonabelianH1.finiteQuotientIsColimit)).
- **The canonical additive comparison** — for commutative coefficients, nonabelian H¹ of `Multiplicative M` is the additive continuous H¹ as a pointed set, naturally in compatible pairs of maps ([`additiveEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Abelian.html#TauCeti.NonabelianH1.additiveEquiv)).

### Notable definitions and infrastructure

- **Semilinear torsors** — topological right A-torsors whose G-action satisfies g(p·a) = (gp)·(ga). Path torsors will be modelled on these ([`IsSemilinearTorsor`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Torsor/Semilinear.html#TauCeti.IsSemilinearTorsor)).
- **The connecting map on invariant cosets** — sends an invariant coset [b] to the class of g ↦ b⁻¹(g·b). It is what kernel and subgroup arguments, such as Kim's induction up the lower central series, will use ([`connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.connecting)).
- **The positive defect** — the 2-cochain b(g)·g(b(h))·b(gh)⁻¹ of any lift. It is the differential d¹ in additive coefficients, and it is the cochain from which δ² will be built ([`defect`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CentralDefect.html#TauCeti.NonabelianH1.defect)).

### Roadmap coverage

Layer 0 is partial. These parts have proofs:

- the abelian comparison (§§0.2, 0.15);
- the quotient transition maps and the finite-quotient colimit (§§0.17–0.18);
- the central H² bridge and lift exactness, which are the second half of §0.19;
- connecting cocycles (§0.20);
- the torsor classification (§0.33);
- the invariant-coset exact sequence (§0.34).

Several parts are still missing: the abelian finite-quotient transport in the first half of §0.19, the map δ² on classes (§§0.27–0.28) and inflation–restriction exactness (§0.35). The reports so far do not establish the state of the twisting, kernel and gauge sections (§§0.3–0.14, 0.21–0.32, 0.36–0.37). Layers 1–7 are unassessed: nothing reported so far bears on them.

## The frontier

- **The connecting map to H² on classes (§§0.27–0.28)** — the obstruction exists for a fixed cocycle and lift. What remains is to show that gauge-equivalent cocycles give the same class, to prove naturality for morphisms of central sequences, and to build the H¹(G, Z)-action on fibres from §0.27(a) and (c). That last piece is the input to Kim's Proposition 2 decomposition.
- **Nonabelian inflation–restriction exactness (§0.35)** — show that a class comes from G/N exactly when its restriction to N is trivial, and deduce the inflation-induced finite-quotient equivalence. The refinement and inflation results are its direct inputs.
- **Abelian finite-quotient transport (§0.19, first half)** — for profinite G and discrete additive M, match nonabelian inflation and refinement with the existing additive ones.
- **Arithmetic path torsors (Layer 1, §1.1)** — the torsor classification is what sends a rational point to its class in nonabelian Galois cohomology. This needs the étale fundamental group and its exact sequence from EtaleCohomologyFoundations.
- **Algebraic versus topological torsors (Layer 4, §4.4)** — the classification here is for topological torsors. The README routes geometric path torsors through an effective filtered affine comparison, and none of that is present yet.
