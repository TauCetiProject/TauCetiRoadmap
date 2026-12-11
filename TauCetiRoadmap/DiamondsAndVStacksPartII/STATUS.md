<!--tauceti-status:v1 {"roadmap":"DiamondsAndVStacksPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer D7","remaining":"D7.1-D7.4, D7.6, D7.8-D7.11 and the finer point classification of D7.7; most need Spd and small v-sheaves","state":"partial"},{"id":"Layer D8","remaining":"scheme-theoretic v-sheaves, the reduction adjunction and formally adic morphisms; needs the perfectoid v-site","state":"untouched"},{"id":"Layer D9","remaining":"the perfectoid clause of D9.1, then specializing v-sheaves, prekimberlites and formal neighbourhoods (D9.2-D9.14)","state":"partial"},{"id":"Layer D10","remaining":"Scholze-Weinstein recovery and v-closures; needs formal schemes and their v-sheaves","state":"untouched"},{"id":"Layer D11a","remaining":"valuative prekimberlites, kimberlites and tubes","state":"untouched"},{"id":"Layer D11b","remaining":"richness, quotient maps and Gleason's connected-components theorem","state":"untouched"},{"id":"Layer D11c","remaining":"pi-adic kimberlites, the specialization-triple theorem and the normality criterion","state":"untouched"}],"readme_sha":"3ca56a7fdcf573dd98957de6e30410a075a614813c0c2023c7bb736c88e4f553","roadmap":"DiamondsAndVStacksPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: DiamondsAndVStacksPartII

This file documents the status of the DiamondsAndVStacksPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The specialization theorem for Tate Huber pairs (D9.1) is proved, apart from its perfectoid clause, and so is the core of Gleason's olivine spectrum (D7.7). These are the parts of the roadmap that can be built on adic spectra alone. Everything that needs the perfectoid v-site and small v-sheaves has not begun: the comparisons with |Spd| and X^⋄, the reduction functor, the recovery theorems and kimberlites.

### Named results

- **The specialization theorem for Tate Huber pairs** — the map x ↦ {a ∈ A⁺ : |a(x)| < 1} from Spa(A, A⁺) to the primes of A⁺ containing A°° is surjective, spectral and closed (Gleason, Proposition 4.2). This is the roadmap's only headline statable with the current APIs: [`exists_tate_specialization`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Specialization.html#TauCeti.ValuationSpectrum.exists_tate_specialization).
- **The olivine spectrum of a Tate pair is its adic spectrum** — over a Tate ring the first projection Spo(A, A⁺) → Spa(A, A⁺) is a homeomorphism (Gleason, Proposition 2.13): [`toSpaHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Olivine/Basic.html#TauCeti.OlivineSpectrum.toSpaHomeomorph).
- **Completion invariance of the olivine spectrum** — pulling back along the completion map identifies Spo(Â, Â⁺) with Spo(A, A⁺) (Gleason, Proposition 2.10): [`completionHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Olivine/Completion.html#TauCeti.OlivineSpectrum.completionHomeomorph).
- **Centres of points of a Tate adic spectrum** — a prime of A⁺ is the centre of some point of Spa(A, A⁺) exactly when it contains every topologically nilpotent element of A⁺. This is the core of surjectivity: [`forall_isTopologicallyNilpotent_mem_iff_exists_mem_spa`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Center.html#TauCeti.ValuationSpectrum.forall_isTopologicallyNilpotent_mem_iff_exists_mem_spa).
- **A largest prime in a compact set of a valuation spectrum** — a nonempty compact subset of Spec V, for V a valuation ring, contains a prime that is a specialization of all its other points. This is D7.5, stated for a compact subset rather than the image of a quasicompact space: [`exists_isGreatest_of_isCompact`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/ValuationRing.html#PrimeSpectrum.exists_isGreatest_of_isCompact).

### Notable definitions and infrastructure

- [The olivine spectrum](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Olivine/Basic.html#TauCeti.OlivineSpectrum) consists of pairs of a point of Spa(B, B⁺) and a vertical generization of rank at most one, topologized by classical and analytic localizations. It is the space that D7.8 will identify with |Spd(B, B⁺)| and that D7.9 and D7.11 work on.
- [The specialization map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Specialization.html#TauCeti.ValuationSpectrum.specialization) to the [reduction spectrum](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Specialization.html#TauCeti.ValuationSpectrum.reductionSpectrum) is natural in the pair, which is what D9.4 needs in order to descend it to specializing v-sheaves.
- A theory of vertical generizations in the valuation spectrum: they form a chain, the trivial valuation of the support is always one, and analytic points have a height-one coarsening (Wedhorn, Remark 7.42(2)). The olivine spectrum is built on this.

### Roadmap coverage

D7 and D9 are partial. In D7, the valuation-ring lemma D7.5 is done and the olivine spectrum D7.7 is largely done. D7.1–D7.4, D7.6 and D7.8–D7.11 have not been started. In D9, D9.1 is done except for the clause saying specialization is a homeomorphism on strictly totally disconnected perfectoid spaces. Everything from D9.2 onwards is untouched. D8, D10, D11a, D11b and D11c are untouched. Every headline in those layers needs the perfectoid v-site, small v-sheaves or formal-scheme diamondification. The roadmap's own target file says none of these are available at the pinned versions.

## The frontier

- **Finish the olivine spectrum (D7.7).** The recorded declarations do not include the finer classification of points (meromorphic, formal, discrete microbial), the exact statement that a fibre has two points precisely over discrete microbial points, or the specialization and deformation ideals.
- **The olivine spectrum computes |Spd(B, B⁺)| (D7.8).** The olivine side is ready. What remains is the continuous bijection from |Spd(B, B⁺)| and the cases where it is a homeomorphism. This needs Spd and its underlying-space functor from DiamondsAndVStacks, and D7.9 and D7.11 depend on it.
- **The perfectoid clause of D9.1.** Specialization should be a homeomorphism for strictly totally disconnected Spa(R, R⁺). This is blocked until perfectoid spaces and DiamondsAndVStacks D1.4 are available.
- **Finite universal homeomorphisms preserve completed residue fields (D7.1).** This is a statement about adic spaces locally of finite type, not v-sheaves. It needs the finite morphisms of AdicSpacesPartII rather than any new site.
- **The reduction adjunction (D8.3) and everything downstream.** Scholze–Weinstein recovery, v-closures, kimberlites and the connected-components theorem all wait on scheme-theoretic v-sheaves and diamondification. These are library constructions, not single definitions.
