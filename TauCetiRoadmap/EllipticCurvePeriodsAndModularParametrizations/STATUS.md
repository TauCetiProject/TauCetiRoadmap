<!--tauceti-status:v1 {"roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.6 real equations (component count, least positive real period, lattice shapes) and the §1.4 identification with integrals of ω","state":"partial"},{"id":"Layer 2","remaining":"local periods at real and complex places, the global period, the Néron lattice and isogeny comparison","state":"untouched"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"714d03fa0b7cb85bc91692bb6f361cffabcb6654c2e0bb774323363687158d4e","roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurvePeriodsAndModularParametrizations

This file documents the status of the EllipticCurvePeriodsAndModularParametrizations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is in place. A complex Weierstrass equation has a period lattice pinned by g₂ and g₃, with its discriminant, j-invariant, scaling law and behaviour under complex conjugation all proved. Still missing from Layer 1 are the real-curve theory of §1.6 and an explicit identification of the lattice with the integrals of ω. Layers 2, 4 and 5 have not begun. It is unclear how much of Layer 3 exists, since analytic-continuation material for elliptic L-series lives in the elliptic-curves development.

### Named results

- **The period lattice is pinned by g₂ and g₃** — a complex elliptic curve's period lattice is exactly the lattice Λ with g₂(Λ) = c₄/12 and g₃(Λ) = c₆/216, the uniqueness half of §1.1 ([`WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.html#WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq)).
- **Discriminant and j-invariant from the lattice** — the curve's Δ is g₂³ − 27g₃² and its j is 1728g₂³/(g₂³ − 27g₃²), computed on the period lattice (§1.2; [`WeierstrassCurve.Δ_eq_of_periodLattice_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.html#WeierstrassCurve.Δ_eq_of_periodLattice_eq), [`WeierstrassCurve.j_eq_of_periodLattice_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.html#WeierstrassCurve.j_eq_of_periodLattice_eq)).
- **The covolume scaling law** — a change of variables with scaling factor u multiplies the covolume of the period lattice by |u|², the form in which §1.3 feeds the local periods ([`WeierstrassCurve.covolume_variableChange_periodLattice`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.html#WeierstrassCurve.covolume_variableChange_periodLattice)).
- **Complex conjugation of the period lattice** — the conjugate curve's lattice is the conjugate lattice, with the same covolume, so a complex place's period will not depend on the embedding chosen to represent it (§1.5; [`WeierstrassCurve.mem_periodLattice_map_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Conjugation.html#WeierstrassCurve.mem_periodLattice_map_conj), [`WeierstrassCurve.covolume_periodLattice_map_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Conjugation.html#WeierstrassCurve.covolume_periodLattice_map_conj)).
- **Real curves have conjugation-stable lattices** — when the equation has real coefficients, its period lattice is closed under complex conjugation, the starting point for §1.6 ([`WeierstrassCurve.conj_mem_periodLattice_map_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Conjugation.html#WeierstrassCurve.conj_mem_periodLattice_map_algebraMap_iff)).

### Notable definitions and infrastructure

- **The period lattice itself.** `WeierstrassCurve.periodLattice` is defined as the lattice whose Weierstrass model maps to the curve by a change of variables with u = 1. It comes with discreteness and full-rank instances and with the uniformization of the curve's points, as a topological group, by ℂ modulo the lattice (`WeierstrassCurve.nonempty_continuousAddEquiv_periodLattice`). Every statement above is about this object.
- **Conjugate period pairs.** Period pairs carry an involutive [complex conjugation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Pair.html#PeriodPair.instInvolutiveStar) under which the lattice sums G_k, and with them g₂ and g₃, conjugate. This is the lattice-side input to §1.5.
- **The covolume of a basis.** The lattice of a period pair has covolume |Im(conj ω₁ · ω₂)| ([`PeriodPair.covolume_lattice`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Pair.html#PeriodPair.covolume_lattice)). This is the basis formula that the complex local period of §2.3 will use.

### Roadmap coverage

Layer 1 is partial. Sections 1.1, 1.2, 1.3 and 1.5 are in place: the definition with existence and uniqueness, the discriminant and j, the lattice and covolume scaling laws, and conjugation. Section 1.6 has not begun: there is no real-component count, no least positive real period, and no rectangular or rhombic shape theorem. For §1.4, the definition is normalized so that it should be the lattice of periods of ω, but a theorem identifying it with the image of γ ↦ ∫_γ ω is not established here. Layers 2 (local and global periods, the Néron lattice, isogeny comparison), 4 (optimality, modular degree, Manin constant, Stevens' curve) and 5 (Faltings-height lattice formulas) are untouched. Layer 3 is unassessed. None of its named definitions (analytic rank, leading coefficient, analytic order of Ш) appear here, but adjacent L-series continuation material exists elsewhere in the library, and that material has not been mapped against §3.3.

## The frontier

- **Real equations (§1.6).** Define the real-component count and the least positive real period, prove that the real line meets the lattice in the multiples of that period, and prove the rectangular and rhombic shape theorems by the sign of Δ. Conjugation stability, now proved, is the needed input.
- **Identification with the periods of ω (§1.4).** State and prove that the period lattice is the image of H₁(E(ℂ), ℤ) under integration of the invariant differential. This depends on the ModularCurvesPartII normalized-differential contract.
- **The comparison with the integral real period (§1.6).** Show that the component count times the least positive real period equals the integral form `realPeriod` already in the elliptic-curves development. This is the bridge to Layer 2's real local period.
- **Local and global periods (§§2.1–2.5).** These are definitions plus scaling laws, and they become routine once §1.6 lands. The covolume scaling and conjugation invariance needed for complex places are already available.
- **The Néron lattice and isogenies (§§2.6–2.7).** Build on the existing reduced minimal model. The Néron multiplier needs the Néron mapping property, which is not addressed by anything here.
