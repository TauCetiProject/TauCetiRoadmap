<!--tauceti-status:v1 {"roadmap":"PerfectoidTowers","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer P8","remaining":"P8.3-P8.21: quotient v-sheaf, perfectoid invariants, categorical and global quotients, good towers, closed perfectoid loci","state":"partial"},{"id":"Layer P9","remaining":"P9.0 inverse-limit comparison of complexes; P9.2-P9.13: structure sheaves, Galois towers, Cech datum and all descent theorems","state":"partial"}],"readme_sha":"f393bb83c98e5bb2998a76571fe13177774127934c548642e3a229494ab079bb","roadmap":"PerfectoidTowers","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PerfectoidTowers

This file documents the status of the PerfectoidTowers roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affinoid starting point of the quotient theory is done. That means the invariant Huber pair of a finite group action and Hansen's homeomorphism between the orbit space of Spa(A, A⁺) and the spectrum of the invariants. The descent layer has only its continuous-cochain comparison. Perfectoid invariants, quotients of spaces, good towers, closed perfectoid loci and every descent theorem have not begun.

### Named results

- **Hansen's orbit-space theorem** — let a finite group G of any order act on a Tate ring by continuous automorphisms preserving A⁺. Restricting valuations is then an open quotient map with the G-orbits as fibres, and it induces |Spa(A, A⁺)|/G ≅ |Spa(A^G, A^{+G})| ([`invariantSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.invariantSpectrumHomeomorph)). A relative form for any Tate ring R → A whose image contains the invariants is [`orbitRelQuotientHomeomorphOfIsInvariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Invariant/Quotient.html#TauCeti.Huber.Pair.Hom.orbitRelQuotientHomeomorphOfIsInvariant).
- **Conjugacy of extensions of valuations** — let a finite group act on L fixing K, with a fixed field that is purely inseparable over K. Then two valuation subrings of L with the same restriction to K are conjugate ([`ValuationSubring.exists_smul_eq_of_comap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Galois.html#ValuationSubring.exists_smul_eq_of_comap_eq)). The same holds on the valuation spectrum, where the fibres of Spv L → Spv K are the orbits ([`comap_algebraMap_eq_comap_algebraMap_iff_of_fixedPoints_le`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/ValuationSpectrum/Galois.html#TauCeti.ValuationSpectrum.comap_algebraMap_eq_comap_algebraMap_iff_of_fixedPoints_le)).
- **Continuous valuations over the invariants** — every continuous valuation on the invariants extends to a continuous valuation on A ([`surjOn_comap_algebraMap_cont_of_isInvariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/ValuationSpectrum/Invariant.html#TauCeti.ValuationSpectrum.surjOn_comap_algebraMap_cont_of_isInvariant)). Conversely, a valuation is continuous once its restriction is ([`Valuation.isContinuous_of_isContinuous_comap_of_isInvariant`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Continuous/Invariant.html#Valuation.isContinuous_of_isContinuous_comap_of_isInvariant)).
- **The integral closure of the invariant plus ring** — when G preserves A⁺, A⁺ is the integral closure of A^{+G} in A, because each element is a root of its orbit polynomial ([`integralClosure_map_invariantPair_plus`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.integralClosure_map_invariantPair_plus)). Alongside it, (A^G)° = A° ∩ A^G ([`powerBoundedSubring_fixedPoints`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.powerBoundedSubring_fixedPoints)).
- **Inhomogeneous cochains compute continuous cohomology** — take a locally compact group acting jointly continuously on X. Then the cohomology of the complex C(Gⁿ, X) is Mathlib's continuous cohomology ([`continuousInhomogeneousCochainsHomologyIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Comparison.html#TopRep.continuousInhomogeneousCochainsHomologyIso)). This is more general than the profinite case the roadmap asks for.

### Notable definitions and infrastructure

- [`invariantPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Pair/Invariant.html#TauCeti.Huber.invariantPair), the Huber pair (A^G, A⁺ ∩ A^G). It is a Tate pair for any finite group order, and it is functorial in equivariant maps and in subgroups. Every quotient in the first layer is built on it.
- [`orbitProd`](https://taucetiproject.org/docs/TauCeti/RingTheory/Invariant/Basic.html#TauCeti.orbitProd), the product ∏ g·a over the group. It turns any pseudouniformiser into an invariant one, which is how the invariants inherit a Tate structure without dividing by |G|.
- [`continuousInhomogeneousCochains`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Inhomogeneous/Basic.html#TopRep.continuousInhomogeneousCochains), the explicit cochain model that the Čech descent datum of P9.5 is meant to be identified with.

### Roadmap coverage

In Layer P8, P8.1 (the invariant Huber pair, including the README-only clauses on power-bounded elements, integral closure, functoriality and extensions of valuations) and P8.2 (the orbit-space homeomorphism, with its full-preimage, rational-subset and continuous-valuation clauses) are done. P8.3–P8.21 are untouched: the quotient v-sheaf, perfectoid invariants, categorical quotients, global quotients, good towers and closed loci. Layer P9 is partial. P9.0's comparison with continuous cohomology is done. Its inverse-limit comparison exists only as an equivalence of continuous maps, not yet of cochain complexes. P9.2–P9.13 are untouched.

## The frontier

- **Categorical quotients of v-ringed spaces (P8.6)** — the quotient object and its universal property. It needs only the AdicSpaces layer 3 foundations and Mathlib, and every space-level quotient in P8 depends on it.
- **Adic quotients with invertible group order (P8.9)** — Hansen's Theorem 3.3, `exists_isCategoricalQuotient_of_invertible_order`. Its orbit-space input is now available, so it waits only on P8.6.
- **Invariants of a perfectoid Tate ring (P8.4)** — A^G is perfectoid for any |G|, with (A^G)♭ = (A♭)^G and the Frobenius argument for p-groups. It needs perfectoid Tate rings from PerfectoidSpaces P1. P8.5 (invariants commute with rational localisation) follows it.
- **The rest of P9.0** — identify continuous cochains into an inverse limit with the limit of the cochain complexes, and prove surjective transitions for finite discrete coefficients. The P9.5 adapters for naturality and for compatibility with the discrete cochain equivalences in degrees 0–2 are also still to do.
- **The quotient v-sheaf of the invariants (P8.3)** — present Spd(A^G, A^{+G}) as the coequalizer of Spd(A, A⁺) × G ⇉ Spd(A, A⁺). It is blocked on the DiamondsAndVStacks layers D2 and D5.
