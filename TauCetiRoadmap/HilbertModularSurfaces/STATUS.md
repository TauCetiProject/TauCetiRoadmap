<!--tauceti-status:v1 {"roadmap":"HilbertModularSurfaces","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"integrality and orbit invariance of 𝔐, 𝔐 ∣ 𝔑, coprime representatives; §1.1 for non-Γ₀ groups; cusp classification, count and types (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"§2.2's multiplier unit and basis independence; cusp-datum cycles, Hirzebruch's resolution theorem, cycle intersection matrix, cusp contributions, dual cusps (§§2.3–2.7)","state":"partial"},{"id":"Layer 3","remaining":"§3.9 done; elliptic points, CM-order counts, rotation factors and type distribution (§§3.1–3.8); resolution and the record (§§3.10–3.11)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"b1e0d8aa8673c2bbf85245684c11e0b07c049098d828ca412588a453e9dfdfbb","roadmap":"HilbertModularSurfaces","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: HilbertModularSurfaces

This file documents the status of the HilbertModularSurfaces roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two arithmetic pieces are complete. One is the rational Hirzebruch–Jung continued fraction (§2.1). The other is the local Chern data of the elliptic-point singularities (§3.9). The quadratic-irrational expansion (§2.2) is partial: periodicity is proved, but the multiplier unit is not. The cusp invariants of §1.2 are defined, but their main properties are not proved. Nothing here establishes the arithmetic frame, the geometric resolutions, the global invariants, the classification or the LMFDB record.

### Named results

- **The adjunction equations determine the local Chern cycle** — on the Hirzebruch–Jung string of a type (q; 1, r), the rational cycle with Z·Cⱼ = bⱼ − 2 for every curve is exactly Hirzebruch's Z built from the points Pᵢ ([`intersectionMatrix_mulVec_eq_iff_eq_chernCoefficients`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType.intersectionMatrix_mulVec_eq_iff_eq_chernCoefficients)).
- **Swap invariance of the local Chern square** — c(q; 1, r′) = c(q; 1, r) when rr′ ≡ 1 mod q, because the swap reverses the string. The roadmap's table of values for c and ℓ is covered ([`IsSwap.localChernSelfIntersection_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType.IsSwap.localChernSelfIntersection_eq)).
- **Periodicity of Hirzebruch–Jung expansions of quadratic irrationals** — if the two conjugates of w differ, the stream w ↦ 1/(⌈v₁w⌉ − w) eventually becomes reduced. From a reduced element it is purely periodic, with every digit at least 2 ([`exists_isReduced_hjStream`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.exists_isReduced_hjStream), [`IsReduced.mem_periodicPts`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.IsReduced.mem_periodicPts)).
- **Reversal symmetry of rational expansions** — when rr′ ≡ 1 mod n, the expansion of n/r′ is the expansion of n/r reversed ([`hjExpansion_reverse`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjExpansion_reverse)).
- **Diagonal dominance implies negative definiteness** — take a connected plumbing graph. If every weight plus degree is at most 0, and strictly below 0 at least once, then the intersection form is negative definite ([`isNegativeDefinite_of_preconnected_of_weight_add_degree_nonpos`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/DiagonalDominance.html#TauCeti.PlumbingGraph.isNegativeDefinite_of_preconnected_of_weight_add_degree_nonpos)).

### Notable definitions and infrastructure

- **Rotation types and their resolution strings** ([`RotationType`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType), [`stringPlumbing`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/String.html#TauCeti.stringPlumbing)) — these package the combinatorics of the singularity ℂ²/⟨(ζ_q, ζ_q^r)⟩. They supply the local terms c and ℓ that Hirzebruch's formula for the Chern numbers (§4.4) consumes.
- **The quadratic Hirzebruch–Jung stream and its period** ([`hjStream`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.hjStream), [`hjPeriod`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.hjPeriod)) — these give the cyclic digit sequence that the cusp resolution cycle of §2.3 repeats.
- **The cusp ideal and the level ideal** ([`cuspIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspIdeal), [`cuspLevelIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspLevelIdeal)) — the fractional ideals 𝔰 and 𝔐 that index the cusp classification and count (§§1.3–1.4).

### Roadmap coverage

- **Layer 2 is partial.** §2.1 is done. From §2.2, the stream, reducedness, eventual reduction, pure periodicity and digits at least 2 are proved. Still missing from §2.2 are the multiplier unit ε_M⁺ as the product of the complete quotients, the multiplier-unit group, independence of the period from the basis, and the comparison with AutomorphicSpectralTheory §4.17a. Nothing from §§2.3–2.7 is established.
- **Layer 3 is partial.** §3.9 is done, including negative definiteness, the adjunction equations, swap invariance and the tabulated values. §§3.1–3.8 and 3.10–3.11 have nothing.
- **Layer 1 is partial.** §1.2 has its definitions and scaling laws only.
- **Layers 0 and 4–7 are unassessed.** No work for them appears in the reports so far, and earlier library work has not been surveyed.

## The frontier

- **The multiplier unit of a period (§2.2)** — prove that the product w₁⋯w_d of the complete quotients over one period is the fundamental totally positive unit of the multiplier ring of ℤ + ℤw. Also prove that the period depends only on the lattice, up to cyclic rotation. The comparison with the maximal-order cycle needs AutomorphicSpectralTheory §4.17a.
- **The cycle of a cusp datum (§2.3)** — define `CuspDatum`, its repetition k and its resolution cycle. This needs the rest of §2.2 and the cusp types of §1.5.
- **Negative definiteness of the cusp cycle (§2.5)** — when dk ≥ 3, each curve has weight −bᵢ and degree 2. The diagonal-dominance criterion above then applies once a period is shown to contain a digit greater than 2. The cases dk = 1 and dk = 2 are explicit matrices. This depends on §§2.3–2.4.
- **The rest of the cusp-ideal API (§1.2)** — prove 𝔑 ⊆ 𝔐 ⊆ R, invariance on cusp orbits, and the existence of representatives with 𝔰 coprime to 𝔑. Orbit invariance needs §1.1 for groups beyond Γ₀.
- **Siegel's formula for ζ_F(−1) (§4.2)** — the README names it as an independent starting point. It is not yet known whether this has been started.
