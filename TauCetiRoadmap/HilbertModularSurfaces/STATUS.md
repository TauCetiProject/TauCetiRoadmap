<!--tauceti-status:v1 {"roadmap":"HilbertModularSurfaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 unit dichotomy, §0.3 projective groups and index, §0.4 quotient, §0.5 canonical two-form; only §0.2's predicate found","state":"partial"},{"id":"Layer 1","remaining":"§1.2 done for Γ₀; §1.1 for the other groups; cusp classification, count and types (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"§2.2 convex-hull statement and §4.17a comparison; CuspDatum and its cycle (§2.3); resolution theorem; §2.5 on cusp data, genus, K·S; §§2.6–2.7","state":"partial"},{"id":"Layer 3","remaining":"§3.9 done; elliptic points, CM-order counts, rotation factors and type distribution (§§3.1–3.8); resolution and the record (§§3.10–3.11)","state":"partial"},{"id":"Layer 4","remaining":"the identity ζ_F(−1) = siegelZetaMinusOne D (§4.2); the surface (§4.1); volume, Chern numbers, irregularity, Noether, cusp forms (§§4.3–4.9)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7ab6651170633f656ed95ff019a92276a4a1b31037d640ddf3b4edf15c91be7b","roadmap":"HilbertModularSurfaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HilbertModularSurfaces

This file documents the status of the HilbertModularSurfaces roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The arithmetic of Hirzebruch–Jung continued fractions is essentially complete. §2.1 and §3.9 are done, and §2.2 lacks only the convex-hull statement and the comparison with the ideal-class cycle. The cusp invariants of §1.2 are done for Γ₀. Both sides of Siegel's formula for ζ_F(−1) exist but have not been joined. No cusp datum, geometric resolution, surface, classification input or LMFDB record has been built.

### Named results

- **Basis independence of the period** — two positively oriented bases of the same lattice in a real quadratic field, both with reduced quotient, have Hirzebruch–Jung periods that agree up to cyclic rotation. ([`IsOriented.isRotated_hjPeriod`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Lattice.html#TauCeti.HirzebruchJung.IsOriented.isRotated_hjPeriod)).
- **The fundamental multiplier of a lattice** — for a lattice ℤx + ℤy with x/y reduced, the totally positive units preserving it are exactly the powers of ε = w₁⋯w_d, the product of the complete quotients over one period ([`IsReduced.multiplierUnits_span_eq_zpowers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/MultiplierUnits.html#TauCeti.HirzebruchJung.IsReduced.multiplierUnits_span_eq_zpowers)).
- **Negative definiteness of the cusp cycle** — the cycle of rational curves with self-intersections −bᵢ, read off any number of copies of a reduced period, has negative definite intersection form ([`IsReduced.posDef_neg_cycleIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cycle.html#TauCeti.HirzebruchJung.IsReduced.posDef_neg_cycleIntersectionMatrix)).
- **The level ideal of a cusp divides the level** — the ideal 𝔐 = 𝔑 + c(𝔟𝔰)⁻¹ is integral and constant on Γ₀(𝔑, 𝔟)-orbits, and it divides 𝔑 ([`cuspLevelIdealOfPoint_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspLevelIdealOfPoint_dvd)).
- **The value ζ_K(−1) of a quadratic Dedekind zeta function** — it equals B₂,χ_D / 24 ([`dedekindZetaC_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/Quadratic.html#TauCeti.LFunctions.dedekindZetaC_neg_one)).

### Notable definitions and infrastructure

- **Totally positive multiplier units** ([`Submodule.multiplierUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TotallyPositive.html#Submodule.multiplierUnits)) — the group U_M⁺ of any ℤ-submodule of a field, unchanged by rescaling the submodule. A cusp datum of §2.3 is a lattice together with a finite-index subgroup of this group.
- **The cycle intersection matrix** ([`cycleIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cycle.html#TauCeti.cycleIntersectionMatrix)) — one matrix for cycles of every length, with the criterion that, when all weights are at most −2, the form is negative definite exactly when some weight is at most −3.
- **Siegel's value** ([`siegelZetaMinusOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/SiegelSum.html#TauCeti.HilbertModular.siegelZetaMinusOne)) — the finite sum (1/60) Σ σ₁((D − b²)/4). It has the denominator bound 60 and positivity exactly from D = 4, and the roadmap's fourteen values from D = 5 to D = 44 are checked.

### Roadmap coverage

- **Layer 2 is partial.** §2.1 is done. §2.2 is done except for two things: the convex-hull statement (the three-term relation and the corner lemma are in place) and the comparison with AutomorphicSpectralTheory §4.17a. The orientation predicate and the existence and uniqueness of reduced bases from §2.3 exist, but `CuspDatum`, its repetition and its resolution cycle do not. §2.5's negative definiteness holds for reduced periods but is not attached to a cusp datum, and the arithmetic genus and K·Sᵢ are missing. Nothing from §§2.4, 2.6 or 2.7 was found.
- **Layer 1 is partial.** §1.2 is done for Γ₀(𝔑, 𝔟): orbit invariance of the cusp ideal class and of 𝔐, integrality, 𝔐 ∣ 𝔑, and coprime representatives. The other groups of §1.1 and the classification, count and types of §§1.3–1.5 were not found.
- **Layers 0 and 3 are partial.** Layer 0 has only §0.2's [principal-polarizability predicate](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PrincipalPolarizability.html#TauCeti.HilbertModular.IsPrincipallyPolarizable). Layer 3 has §3.9, the local Chern data of [rotation types](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType), and nothing else.
- **Layer 4 is partial.** It has both sides of §4.2 but not the identity between them. Nothing from §4.1 or §§4.3–4.9 was found.
- **Layers 5–7 are untouched.**

## The frontier

- **Siegel's formula (§4.2)** — prove ζ_F(−1) = siegelZetaMinusOne D, the Cohen–Zagier rewriting of B₂,χ_D / 24 as a sum over representations D = b² + 4ac.
- **The cycle of a cusp datum (§2.3)** — define `CuspDatum` and its repetition k, its resolution cycle, length and sum. Basis independence of these now follows from the rotation theorem above. The level-one values of k need the cusp types of §1.5.
- **Finishing §2.5 on cusp data** — transfer negative definiteness to the resolution cycle of a cusp datum, and add invariance under relabelling, the arithmetic genus 1 and K·Sᵢ = bᵢ − 2. The last needs adjunction from SchemeAndStackFoundations §5.10.
- **Classification of cusps (§1.3)** — with §1.2 complete, the parametrization of cusp orbits by (𝔰, 𝔐, ā, c̄) is the next cusp target. It also needs the projective groups of §0.3.
- **The unit dichotomy (§0.1)** — the fundamental unit, its norm and the index [R^×_{>0} : R^{×2}] ∈ {1, 2}. No degree-two statement of this was found.
