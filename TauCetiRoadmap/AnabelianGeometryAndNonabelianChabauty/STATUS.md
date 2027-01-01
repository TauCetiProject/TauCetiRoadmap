<!--tauceti-status:v1 {"roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gauge witnesses of §0.37 for cocycles (continuity, uniqueness); finer twisting and kernel interfaces (§§0.9, 0.21–0.24, 0.26, 0.30–0.31, 0.36) not checked item by item","state":"partial"},{"id":"Layer 1","remaining":"tangential fibre functors and the arithmetic path torsor P(b, x) with its cocycle class (§1.1); étale paths and the arithmetic exact sequence exist","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"apply the splitting classification to π₁(X) → Γ_k for Sect(X/k) ≅ H¹(Γ_k, Δ); section map of rational points, Kummer comparison, section conjecture","state":"partial"}],"readme_sha":"31b64dbf03e8e88c25f07b4f9aa3a4c212f43096622f7490d3d1dd28a3c864bd","roadmap":"AnabelianGeometryAndNonabelianChabauty","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: AnabelianGeometryAndNonabelianChabauty

This file documents the status of the AnabelianGeometryAndNonabelianChabauty roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, continuous nonabelian cohomology, is nearly done. It has torsors, both exact sequences of pointed sets, twisting, inflation–restriction, the finite-quotient colimit and the central connecting map to H². Layer 7 has only its group-theoretic core, the classification of sections of an extension by H¹. Layers 1–6 have not begun, so none of the roadmap's three main theorems has started.

### Named results

- **Classification of torsors by H¹** — when G acts continuously on a group A that need not be commutative, (G, A)-torsors up to isomorphism correspond to H¹(G, A), and a torsor's class is trivial exactly when it has a G-fixed point. This is Kim's Proposition 1 ([`torsorClassEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/TopologicalTorsor.html#TauCeti.NonabelianH1.torsorClassEquiv)).
- **Classification of splittings by H¹** — fix a continuous splitting s of an extension 1 → N → E → G → 1 of topological groups. Continuous splittings up to N-conjugacy then correspond to H¹(G, N), with G acting through s, naturally in the extension ([`continuousNonabelianH1Equiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/NonabelianH1.html#GroupExtension.Splitting.continuousNonabelianH1Equiv)).
- **Nonabelian inflation–restriction** — for a normal subgroup N of G, inflation identifies H¹(G/N, Aᴺ) with the classes of H¹(G, A) that restrict trivially to N, with no compactness needed ([`inflNeutralEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Inflation.html#TauCeti.NonabelianH1.inflNeutralEquiv)).
- **The exact sequences of pointed sets** — the first is for a subgroup that need not be normal, with a connecting map from invariant cosets ([`map_eq_one_iff_mem_range_connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/InvariantCosets.html#TauCeti.NonabelianH1.map_eq_one_iff_mem_range_connecting)). The second is for 1 → A′ → A → A″ → 1, and it describes each fibre of H¹(G, A) → H¹(G, A″) through the twisted kernel ([`orbitRelQuotientTwistEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientTwistEquiv)).
- **Central extensions and the connecting map to H²** — take a central extension 1 → M → B → C → 1 with continuous cocycle lifts. The natural [obstruction map](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Central/Obstruction.html#TauCeti.NonabelianH1.IsGroupExtension.obstruction) H¹(G, C) → H²(G, M) vanishes exactly on the image of H¹(G, B). The fibres of H¹(G, B) → H¹(G, C) are H¹(G, M)-orbits, and they are principal homogeneous when the twisted invariants vanish ([`centralFiberEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Central/Action.html#TauCeti.NonabelianH1.IsGroupExtension.centralFiberEquiv)).

### Notable definitions and infrastructure

- **The twist by a cocycle** — a copy of A on which g acts by x ↦ c(g)(g·x)c(g)⁻¹ ([`Twist`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Twist.html#TauCeti.NonabelianH1.Twist)). Twisting moves any class to the base point, and its invariants are the gauge stabilizer of c ([`fixedPointsEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Gauge.html#TauCeti.NonabelianH1.Twist.fixedPointsEquivStabilizer)).
- **The twisted transporter** — the set of t with t⁻¹·aᵢ·αᵢ(t) = bᵢ for every i ([`twistedTransporter`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/TwistedTransporter.html#TauCeti.twistedTransporter)). When nonempty, it is a translate of the [twisted centralizer](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/TwistedTransporter.html#TauCeti.twistedCentralizer). Specialised to cocycles, this gives the gauge-witness statement of §0.37.
- **Semilinear torsors** — topological right A-torsors with g(p·a) = (gp)·(ga), the model for path torsors ([`IsSemilinearTorsor`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Torsor/Semilinear.html#TauCeti.IsSemilinearTorsor)).

### Roadmap coverage

**Layer 0** is partial but nearly complete.
- *Done:* the abelian comparison; descent, inflation and the [finite-quotient colimit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/FiniteQuotient/Basic.html#TauCeti.NonabelianH1.finiteQuotientIsColimit); connecting cocycles; twisting, the twisted kernel and normal-subgroup exactness; the central action and δ²; torsors, both exact sequences and inflation–restriction; the stabilizer half of §0.37.
- *Remaining in §0.37:* the gauge-witness half exists only in the general transporter form above.
- *Not matched item by item:* the finer twisting and kernel interfaces (§§0.9, 0.21–0.24, 0.26, 0.30–0.31, 0.36).

**Layer 7** is partial. The abstract classification of sections by H¹ is done, but nothing specific to Galois sections of a variety is.

**Layers 1–6** are untouched. Searches for tangential fibre functors, arithmetic path torsors, unipotent fundamental groups, Selmer varieties, Chabauty–Kim loci and p-adic heights find nothing that realizes them.

## The frontier

- **Section classes of a variety (§7.1)** — the tree already has the arithmetic exact sequence for the étale fundamental group ([`arithmeticExactSequence_gal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/ArithmeticExactSequence.html#TauCeti.FiniteEtaleScheme.arithmeticExactSequence_gal)). It also has the [section of a rational point](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/ArithmeticExactSequence.html#TauCeti.FiniteEtaleScheme.rationalPointSection), unique up to geometric conjugation. Combining these with the splitting classification would give Sect(X/k) ≅ H¹(Γ_k, Δ) and the section map on rational points.
- **The space of gauge witnesses (§0.37)** — specialise the twisted transporter to cocycles as a subtype equivalence with the stabilizer, with continuity in both directions. Also prove that the witness is unique exactly when the stabilizer is trivial.
- **Kim's Proposition 2 decomposition** — the single central step is in place, with fibres principal homogeneous under H¹(G, M). It remains to iterate it along the lower central series of a unipotent group, with continuous sections.
- **Arithmetic paths (Layer 1, §1.1)** — étale paths and the outer Galois action exist. Still missing are tangential fibre functors, the path torsor P(b, x) with its Galois action, and its cocycle class.
- **Algebraic versus topological torsors (Layer 4, §4.4)** — the torsor classification covers topological torsors only. The effective filtered torsor descent that the README relies on is not present.
