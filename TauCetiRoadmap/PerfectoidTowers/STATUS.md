<!--tauceti-status:v1 {"roadmap":"PerfectoidTowers","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer P8","remaining":"finite-quotient chart (P8.13); P8.3-P8.12, P8.14-P8.21: quotient v-sheaf, perfectoid invariants, categorical and global quotients, good towers, closed loci","state":"partial"},{"id":"Layer P9","remaining":"P9.2-P9.13: completed structure sheaves, pro-etale Galois towers, the Cech descent datum and all descent theorems","state":"partial"}],"readme_sha":"f393bb83c98e5bb2998a76571fe13177774127934c548642e3a229494ab079bb","roadmap":"PerfectoidTowers","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: PerfectoidTowers

This file documents the status of the PerfectoidTowers roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affinoid starting point of the quotient theory is done: the invariant Huber pair of a finite group action, and Hansen's homeomorphism between the orbit space of Spa(A, A⁺) and the spectrum of the invariants. So is the existence of G-clean neighbourhoods, the first step towards closed perfectoid loci. The continuous-cochain foundations of the descent layer are complete. Perfectoid invariants, quotients of spaces, good towers, structure sheaves, Galois towers and every descent theorem have not begun.

### Named results

- **Hansen's orbit-space theorem** — a finite group G of any order may act on a Tate ring by continuous automorphisms preserving A⁺. Restricting valuations is then an open quotient map whose fibres are the G-orbits, and it induces |Spa(A, A⁺)|/G ≅ |Spa(A^G, A^{+G})| ([`invariantSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.invariantSpectrumHomeomorph)).
- **Conjugacy of extensions of valuations** — let a finite group act on L fixing K, with a fixed field purely inseparable over K. Then two valuation subrings of L with the same restriction to K are conjugate ([`ValuationSubring.exists_smul_eq_of_comap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Galois.html#ValuationSubring.exists_smul_eq_of_comap_eq)).
- **Existence of clean neighbourhoods** (Hansen–Johansson, Lemma 5.2) — for a finite group acting continuously on a Hausdorff space, every neighbourhood of x contains an open one that is stable under the stabiliser of x and disjoint from its other translates ([`exists_isGClean`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.exists_isGClean)).
- **Inhomogeneous cochains compute continuous cohomology** — for a locally compact group acting jointly continuously on X, the cohomology of C(Gⁿ, X) is Mathlib's continuous cohomology ([`continuousInhomogeneousCochainsHomologyIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Comparison.html#TopRep.continuousInhomogeneousCochainsHomologyIso)). The identification is [natural in the group and the coefficients](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Map.html#TopRep.continuousInhomogeneousCochainsHomologyIso_hom_naturality), and for discrete coefficients it matches the explicit H¹ and H² of continuous cocycles.
- **Continuous cochains into an inverse limit** — for a limit of topological representations, C(G•, lim Tₙ) is the limit of the complexes C(G•, Tₙ) ([`isLimitContinuousInhomogeneousCochainsCone`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/InverseLimit.html#TopRep.isLimitContinuousInhomogeneousCochainsCone)). Surjections onto discrete coefficients [stay surjective on cochains](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Map.html#TopRep.continuousInhomogeneousCochainsMap_f_surjective_of_discrete).

### Notable definitions and infrastructure

- [`invariantPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.invariantPair), the Huber pair (A^G, A⁺ ∩ A^G). It is a Tate pair for any group order, because the [orbit product](https://taucetiproject.org/docs/TauCeti/RingTheory/Invariant/Basic.html#TauCeti.orbitProd) of a pseudouniformiser is an invariant one. Every quotient in Layer P8 is built on it.
- [`IsGClean`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.IsGClean), together with the [contracted product](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.CleanContracted) G ×^{H_x} U. Through the [injectivity criterion](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.isGClean_iff_injective), these are the local model for the finite-quotient chart.
- [`continuousInhomogeneousCochainsMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Map.html#TopRep.continuousInhomogeneousCochainsMap), the cochain map c ↦ f ∘ c ∘ φⁿ induced by a group homomorphism and a coefficient map. This is the functoriality that the Čech descent datum of P9.5 needs.

### Roadmap coverage

Layer P8 is partial. P8.1 (the invariant Huber pair) and P8.2 (the orbit-space homeomorphism) are done. P8.13 has its Lean targets, the clean-neighbourhood predicate and its existence theorem, together with the contracted product and injectivity criterion. Its restricted orbit relation and the finite-quotient chart (Hansen–Johansson, Theorem 5.3) have not landed. P8.3–P8.12 and P8.14–P8.21 are untouched: the quotient v-sheaf, perfectoid invariants, categorical and global quotients, Zariski-closed embeddings, analytic separation, good towers and closed loci. Layer P9 is partial. P9.0 is done: the inverse-limit comparison of complexes, surjectivity for discrete coefficients, and the comparison with continuous cohomology. So are the cochain-level P9.5 adapters for naturality and for discrete compatibility in degrees 0–2. The Čech descent datum itself and P9.2–P9.4, P9.6–P9.13 are untouched.

## The frontier

- **The finite-quotient chart (rest of P8.13)** — define the restricted orbit relation and prove Hansen–Johansson's Theorem 5.3. This identifies the quotient near a point with the quotient by its stabiliser on a clean neighbourhood. All of its topological input is now in place.
- **Categorical quotients of v-ringed spaces (P8.6)** — the quotient object and its universal property. It needs only the AdicSpaces layer 3 foundations, and every space-level quotient in P8 depends on it.
- **Adic quotients with invertible group order (P8.9)** — Hansen's Theorem 3.3. Its orbit-space input is available, so it waits on P8.6.
- **Invariants of a perfectoid Tate ring (P8.4)** — A^G is perfectoid for any |G|, with (A^G)♭ = (A♭)^G. It needs perfectoid Tate rings from PerfectoidSpaces P1, and P8.5 follows it.
- **The Čech descent datum (P9.5)** — the cochain side is ready. The datum itself needs the pro-étale Galois towers of P9.4 and the completed structure sheaves of P9.2, which rest on the PerfectoidSpaces pro-étale site (P7.16).
