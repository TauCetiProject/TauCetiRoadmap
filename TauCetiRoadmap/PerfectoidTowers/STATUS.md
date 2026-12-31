<!--tauceti-status:v1 {"roadmap":"PerfectoidTowers","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer P8","remaining":"P8.5 beyond characteristic p and its plus rings; P8.3, P8.6-P8.12, P8.14-P8.21: quotient v-sheaf, categorical and global quotients, good towers, closed loci","state":"partial"},{"id":"Layer P9","remaining":"P9.2-P9.8, P9.11-P9.13 and the sheaf forms of P9.9-P9.10: structure sheaves, Galois towers, Cech datum, descent theorems","state":"partial"}],"readme_sha":"bc630ae6daaeafbb38166094d3546d9ffeb71c03640ed450d9a0a77998fad98d","roadmap":"PerfectoidTowers","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PerfectoidTowers

This file documents the status of the PerfectoidTowers roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affinoid core of the quotient theory is done. That covers the invariant Huber pair, Hansen's orbit-space homeomorphism, perfectoidness of finite-group invariants and the tilt of those invariants. Invariants commute with rational localisation, but so far only in characteristic p. On the descent side, the continuous-cochain foundations and the affine finite-level character line are in place. Quotients of spaces, good towers, structure sheaves, Galois towers and the sheaf-level descent theorems have not begun.

### Named results

- **Perfectoid invariants** (Kedlaya–Liu, Theorem 3.3.26) — if a finite group of any order acts on a perfectoid Tate ring by continuous ring automorphisms, the fixed subring is perfectoid ([`IsPerfectoidTateRing.fixedPoints`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Invariant.html#TauCeti.Perfectoid.IsPerfectoidTateRing.fixedPoints)).
- **Tilting commutes with invariants** — for a finite continuous action, the tilt of the invariant pair is isomorphic, as a Huber pair, to the invariant pair of the tilt, and the underlying rings match by fixed compatible root sequences ([`tiltInvariantPairIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Pair/Invariant.html#TauCeti.Huber.Pair.tiltInvariantPairIso)).
- **Invariants commute with rational localisation in characteristic p** (Caraiani–Gulotta–Johansson, Proposition 2.1.3 and Remark 2.1.4) — for any finite group acting on a perfect complete Tate ring, A^G⟨T/s⟩ → A⟨T/s⟩^G is a topological ring isomorphism ([`isHomeomorph_ratLocFixedPointsHom_of_perfectRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/RationalLocalization/Invariant.html#TauCeti.Huber.isHomeomorph_ratLocFixedPointsHom_of_perfectRing)).
- **Hansen's orbit-space theorem** — for a finite group acting continuously on a Tate ring and preserving A⁺, restricting valuations gives |Spa(A, A⁺)|/G ≅ |Spa(A^G, A^{+G})| ([`invariantSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.invariantSpectrumHomeomorph)).
- **The finite-level character line** — for a free action of a finite group on B, the twisted invariants of a cocycle are a finite projective B^G-module of rank one at every prime ([`rankAtStalk_twistedInvariants`](https://taucetiproject.org/docs/TauCeti/RingTheory/Invariant/Twisted.html#TauCeti.rankAtStalk_twistedInvariants)).

### Notable definitions and infrastructure

- [`invariantPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.invariantPair) is the Huber pair (A^G, A⁺ ∩ A^G), Tate for any group order. Every quotient in Layer P8 is built on it.
- The [comparison A^G⟨T/s⟩ → A⟨T/s⟩^G](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/LocalizationTopology/Invariant.html#TauCeti.Huber.ratLocFixedPointsHom) comes with the extended action on A⟨T/s⟩ and with [a criterion that makes it an isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/LocalizationTopology/Invariant.html#TauCeti.Huber.isHomeomorph_ratLocFixedPointsHom_of_denseRange) once the source is uniform and the image is dense. This reduces the general P8.5 statement to a density argument.
- [Inhomogeneous cochains compute continuous cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Comparison.html#TopRep.continuousInhomogeneousCochainsHomologyIso), naturally in group and coefficients, and continuous cochains commute with inverse limits. This is the cochain side of the Čech descent datum.

### Roadmap coverage

Layer P8 is partial.

- **Done:** P8.1, P8.2 and P8.13. P8.13's chart uses invariant subsets rather than the README's restricted orbit relation.
- **Done in substance:** P8.4. Both perfectoidness and the tilt comparison are proved, but the bundled pair is a Huber-pair isomorphism rather than the README's *Perfectoid.PairCat.invariants*, and the README's p-group step takes a different route.
- **Partial:** P8.5 holds only in characteristic p, and its plus-ring clause is open.
- **Untouched:** P8.3, P8.6–P8.12 and P8.14–P8.21. The tree has ring-level finite étale torsor towers, but nothing on P8.12's perfectoid-space statement.

Layer P9 is partial.

- **Done:** P9.0, together with the cochain-level P9.5 adapters.
- **Partial:** P9.9 has its algebraic `twistedInvariants`, but its sheaf is not built. P9.10 has its affine character line and change-of-level comparison, but its sheaf, gluing and reconstruction statements are open.
- **Untouched:** P9.2–P9.4, the Čech datum of P9.5, P9.6–P9.8 and P9.11–P9.13.

## The frontier

- **Invariants and rational localisation for perfectoid pairs (rest of P8.5)** — prove density of the comparison in mixed characteristic, by tilting to the proved characteristic-p case, and the plus-ring isomorphism. Both use rational localisation of perfectoid pairs from PerfectoidSpaces (P2.3).
- **Categorical quotients of v-ringed spaces (P8.6)** — construct the quotient object and prove its universal property. Every space-level quotient in P8 depends on it.
- **Adic quotients with invertible group order (P8.9)** — this is Hansen's Theorem 3.3. Its orbit-space input is available, so it waits on P8.6.
- **Twisted character sheaves (rest of P9.9)** — sheafify the twisted invariants over a pro-étale tower and prove the completed-tensor invariant comparisons. This needs the completed coefficient sheaves of P9.2.
- **The Čech descent datum (P9.5)** — the cochain side is ready. The datum itself needs the pro-étale Galois towers of P9.4, which rest on the PerfectoidSpaces pro-étale site (P7.16).
