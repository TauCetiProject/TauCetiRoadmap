<!--tauceti-status:v1 {"roadmap":"PerfectoidTowers","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer P8","remaining":"P8.4 tilt comparison (A^G)♭ = (A♭)^G and bundled pair; P8.3, P8.5-P8.12, P8.14-P8.21: quotient v-sheaf, categorical and global quotients, good towers, closed loci","state":"partial"},{"id":"Layer P9","remaining":"P9.2-P9.13: completed structure sheaves, pro-etale Galois towers, the Cech descent datum and all descent theorems","state":"partial"}],"readme_sha":"bc630ae6daaeafbb38166094d3546d9ffeb71c03640ed450d9a0a77998fad98d","roadmap":"PerfectoidTowers","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: PerfectoidTowers

This file documents the status of the PerfectoidTowers roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affinoid starting point of the quotient theory is done. That covers the invariant Huber pair, Hansen's orbit-space homeomorphism and now the full theorem that finite-group invariants of a perfectoid Tate ring are perfectoid. The topological local model for closed perfectoid loci and the continuous-cochain foundations of descent are also done. The tilt comparison for invariants is still open. Quotients of spaces, good towers, structure sheaves, Galois towers and every descent theorem have not begun.

### Named results

- **Perfectoid invariants** (Kedlaya–Liu, Theorem 3.3.26): if a finite group of any order acts on a perfectoid Tate ring by continuous ring automorphisms, the fixed subring is perfectoid ([`IsPerfectoidTateRing.fixedPoints`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.IsPerfectoidTateRing.fixedPoints)). Its mixed-characteristic core is [Frobenius surjectivity for p-group invariants](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.exists_dvd_sub_pow_fixedPoints_of_card_eq_prime_pow), combined with a [Sylow reduction](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.IsPerfectoidTateRing.fixedPoints_of_sylow).
- **Hansen's orbit-space theorem**: let a finite group of any order act on a Tate ring by continuous automorphisms that preserve A⁺. Then restricting valuations induces |Spa(A, A⁺)|/G ≅ |Spa(A^G, A^{+G})| ([`invariantSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.invariantSpectrumHomeomorph)).
- **The finite-quotient chart** (Hansen–Johansson, Theorem 5.3): near a point x, the quotient X/G looks like a G-clean neighbourhood divided by the stabiliser of x, so W/H_x ≅ (⋃ g·W)/G is an open piece of X/G ([`IsGClean.orbitRelQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/FiniteQuotientChart.html#TauCeti.MulAction.IsGClean.orbitRelQuotientHomeomorph)). Its input is Lemma 5.2, which says that [clean neighbourhoods exist](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/CleanNeighbourhood.html#TauCeti.MulAction.exists_isGClean) for any finite group acting on a Hausdorff space.
- **Conjugacy of extensions of valuations**: take a finite group whose fixed field is purely inseparable over K. Two valuation subrings with the same restriction to K are then conjugate ([`ValuationSubring.exists_smul_eq_of_comap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Galois.html#ValuationSubring.exists_smul_eq_of_comap_eq)).
- **Inhomogeneous cochains compute continuous cohomology**: for a locally compact group acting jointly continuously, the cohomology of C(Gⁿ, X) is Mathlib's continuous cohomology, naturally in group and coefficients ([`continuousInhomogeneousCochainsHomologyIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Comparison.html#TopRep.continuousInhomogeneousCochainsHomologyIso)).

### Notable definitions and infrastructure

- [`invariantPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.invariantPair) is the Huber pair (A^G, A⁺ ∩ A^G). It is Tate for any group order, and its power-bounded subring is the invariant part of A°. Every quotient in Layer P8 is built on it.
- [Continuous cochains into an inverse limit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/InverseLimit.html#TopRep.isLimitContinuousInhomogeneousCochainsCone) form the limit of the cochain complexes, and they are functorial in group and coefficients. This is the cochain side of the Čech descent datum.
- Galois descent for vector spaces: let a finite group act faithfully on a field L. Every semilinear representation of it then [has a basis of invariant vectors](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GaloisDescent/InvariantBasis.html#TauCeti.GaloisDescent.exists_basis_forall_smul_eq). This is field-level input for the finite-level comparison of P9.10.

### Roadmap coverage

Layer P8 is partial. P8.1 (the invariant Huber pair), P8.2 (the orbit-space homeomorphism) and P8.13 (clean neighbourhoods and the finite-quotient chart) are done. P8.13's chart uses invariant subsets in place of the README's restricted orbit relation, and that relation's small Checks are not stated. P8.4 is done for perfectoidness, for every finite group. Its p-group Frobenius step is proved from Frobenius surjectivity on A°/p, not in the tilt-parametrised form the README specifies. Still open in P8.4 are the tilt comparison (A^G)♭ = (A♭)^G, the bundled pair with its tilted action, and their Checks. P8.3, P8.5–P8.12 and P8.14–P8.21 are untouched. The tree has ring-level finite étale torsors but nothing yet on the perfectoid-space statement of P8.12. Layer P9 is partial. P9.0 is done, and so are the cochain-level P9.5 adapters for naturality and for discrete coefficients in degrees 0–2. The Čech descent datum itself, P9.2–P9.4 and P9.6–P9.13 are untouched.

## The frontier

- **The tilt of the invariants (rest of P8.4)**: prove (A^G)♭ = (A♭)^G compatibly with ♯, and bundle the invariant perfectoid pair with its tilted action. The README notes that once the perfectoid theorem is available, both follow by taking fixed compatible-root sequences. That theorem is now available.
- **Invariants and rational localisation (P8.5)**: prove A^G⟨T/s⟩ ≅ A⟨T/s⟩^G for perfectoid pairs. Its P8.4 input is now in place, and it uses rational localisation of perfectoid pairs from PerfectoidSpaces (P2.3).
- **Categorical quotients of v-ringed spaces (P8.6)**: construct the quotient object and prove its universal property. Every space-level quotient in P8 depends on it.
- **Adic quotients with invertible group order (P8.9)**: this is Hansen's Theorem 3.3. Its orbit-space input is available, so it waits on P8.6.
- **The Čech descent datum (P9.5)**: the cochain side is ready. The datum itself needs the pro-étale Galois towers of P9.4 and the completed structure sheaves of P9.2. Those rest on the PerfectoidSpaces pro-étale site (P7.16).
