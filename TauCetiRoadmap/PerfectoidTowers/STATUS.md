<!--tauceti-status:v1 {"roadmap":"PerfectoidTowers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer P8","remaining":"P8.4 p-group case and tilt comparison; P8.3, P8.5-P8.12, P8.14-P8.21: quotient v-sheaf, categorical and global quotients, good towers, closed loci","state":"partial"},{"id":"Layer P9","remaining":"P9.2-P9.13: completed structure sheaves, pro-etale Galois towers, the Cech descent datum and all descent theorems","state":"partial"}],"readme_sha":"f393bb83c98e5bb2998a76571fe13177774127934c548642e3a229494ab079bb","roadmap":"PerfectoidTowers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PerfectoidTowers

This file documents the status of the PerfectoidTowers roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affinoid starting point of the quotient theory is done: the invariant Huber pair and Hansen's orbit-space homeomorphism. So is the topological local model for closed perfectoid loci, from clean neighbourhoods through the finite-quotient chart. Perfectoid invariants are partly proved: everything except the p-group case in mixed characteristic and the tilt comparison. The continuous-cochain foundations of descent are complete. Quotients of spaces, good towers, structure sheaves, Galois towers and every descent theorem have not begun.

### Named results

- **Hansen's orbit-space theorem** — for a finite group of any order acting on a Tate ring by continuous automorphisms preserving A⁺, restricting valuations induces |Spa(A, A⁺)|/G ≅ |Spa(A^G, A^{+G})| ([`invariantSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.invariantSpectrumHomeomorph)).
- **The finite-quotient chart** (Hansen–Johansson, Theorem 5.3) — near a point x, the quotient X/G looks like the quotient of a G-clean neighbourhood by the stabiliser of x: W/H_x ≅ (⋃ g·W)/G, an open piece of X/G ([`IsGClean.orbitRelQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/FiniteQuotientChart.html#TauCeti.MulAction.IsGClean.orbitRelQuotientHomeomorph)). Its input, that [clean neighbourhoods exist](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.exists_isGClean) in any Hausdorff space with a finite group action, is Lemma 5.2.
- **Perfectoid invariants of order prime to p** — if p does not divide |G|, the fixed subring of a perfectoid Tate ring is perfectoid ([`fixedPoints_of_not_dvd_card`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.IsPerfectoidTateRing.fixedPoints_of_not_dvd_card)). The same holds for every finite group in characteristic p, and in general the question [reduces to a Sylow p-subgroup](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.IsPerfectoidTateRing.fixedPoints_of_sylow).
- **Conjugacy of extensions of valuations** — under a finite group whose fixed field is purely inseparable over K, two valuation subrings with the same restriction to K are conjugate ([`ValuationSubring.exists_smul_eq_of_comap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Galois.html#ValuationSubring.exists_smul_eq_of_comap_eq)).
- **Inhomogeneous cochains compute continuous cohomology** — for a locally compact group acting jointly continuously, the cohomology of C(Gⁿ, X) is Mathlib's continuous cohomology, naturally in group and coefficients ([`continuousInhomogeneousCochainsHomologyIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Comparison.html#TopRep.continuousInhomogeneousCochainsHomologyIso)).

### Notable definitions and infrastructure

- [`invariantPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.invariantPair), the Huber pair (A^G, A⁺ ∩ A^G). It is Tate for any group order, and its power-bounded subring is now identified with the invariant power-bounded elements of A. Every quotient in Layer P8 is built on it.
- [Orbit spaces of open slices](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Quotient.html#SubMulAction.orbitRelQuotientHomeomorphClosure): an open H-invariant set S whose G-translates meet it only through H has S/H homeomorphic to the quotient of its saturation by G. This general statement carries the finite-quotient chart and its [pulled-back form](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/FiniteQuotientChart.html#TauCeti.MulAction.IsGClean.preimageInterHomeomorph) along an equivariant map.
- [Continuous cochains into an inverse limit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/InverseLimit.html#TopRep.isLimitContinuousInhomogeneousCochainsCone) form the limit of the cochain complexes, and they are functorial in group and coefficients. This is the cochain side of the Čech descent datum.

### Roadmap coverage

Layer P8 is partial. P8.1 (the invariant Huber pair), P8.2 (the orbit-space homeomorphism) and P8.13 (clean neighbourhoods and the finite-quotient chart) are done. P8.13's chart uses invariant subsets in place of the README's restricted orbit relation, whose small Checks are not stated. P8.4 is partial: invariants are perfectoid in characteristic p and when p ∤ |G|, and the general case reduces to Sylow subgroups. The Frobenius step for p-groups, the general theorem and the tilt comparison (A^G)♭ = (A♭)^G remain. P8.3, P8.5–P8.12 and P8.14–P8.21 are untouched. The tree has ring-level finite étale torsors, but nothing yet on the perfectoid-space statement of P8.12. Layer P9 is partial. P9.0 is done, as are the cochain-level P9.5 adapters for naturality and for discrete coefficients in degrees 0–2. The Čech descent datum itself and P9.2–P9.4 and P9.6–P9.13 are untouched.

## The frontier

- **Perfectoid invariants for p-groups (rest of P8.4)** — prove that every element of (A^G)° is a p-th power modulo u^p for a p-group G. The invariant pseudouniformiser u it needs [is already constructed](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.exists_isPseudoUniformizer_fixedPoints_pow_dvd_natCast). With the Sylow reduction this gives the theorem for every finite group. The tilt comparison (A^G)♭ = (A♭)^G is a separate target.
- **Invariants and rational localisation (P8.5)** — A^G⟨T/s⟩ ≅ A⟨T/s⟩^G for perfectoid pairs. It needs the full P8.4 together with rational localisation of perfectoid pairs from PerfectoidSpaces.
- **Categorical quotients of v-ringed spaces (P8.6)** — the quotient object and its universal property. Every space-level quotient in P8 depends on it.
- **Adic quotients with invertible group order (P8.9)** — Hansen's Theorem 3.3. Its orbit-space input is available, so it waits on P8.6.
- **The Čech descent datum (P9.5)** — the cochain side is ready. The datum itself needs the pro-étale Galois towers of P9.4 and the completed structure sheaves of P9.2, which rest on the PerfectoidSpaces pro-étale site (P7.16).
