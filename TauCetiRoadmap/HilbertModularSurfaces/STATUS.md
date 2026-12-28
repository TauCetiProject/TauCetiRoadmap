<!--tauceti-status:v1 {"roadmap":"HilbertModularSurfaces","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 fundamental unit ε, its norm, D and integral basis; §0.3 projective groups and index; §0.4 quotient; §0.5 canonical two-form","state":"partial"},{"id":"Layer 1","remaining":"§1.1 for the other groups; classification, count and types of cusps (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"§2.2 convex hull and §4.17a; general Γ₀(𝔑) repetition; resolution theorem §2.4; genus and K·S in §2.5; §§2.6–2.7","state":"partial"},{"id":"Layer 3","remaining":"§3.9 done; elliptic points, CM-order counts, rotation factors and types (§§3.1–3.8); resolution and record (§§3.10–3.11)","state":"partial"},{"id":"Layer 4","remaining":"§4.2 done; the surface (§4.1); volume index factors (§4.3); Chern numbers, irregularity, Noether, cusp forms (§§4.4–4.9)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7ab6651170633f656ed95ff019a92276a4a1b31037d640ddf3b4edf15c91be7b","roadmap":"HilbertModularSurfaces","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: HilbertModularSurfaces

This file documents the status of the HilbertModularSurfaces roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Siegel's formula for ζ_F(−1) (§4.2) is proved. The cusp datum and its resolution cycle (§2.3) are built on a complete arithmetic of Hirzebruch–Jung continued fractions. Layers 0–4 are each partial. Cusp classification and cusp types, elliptic points, the geometric surface and its resolution, the Chern numbers, and Layers 5–7 have not begun.

### Named results

- **Siegel's formula** — for a real quadratic field of discriminant D, ζ_K(−1) = (1/60) Σ σ₁((D − b²)/4), with the sum over b² < D and b ≡ D mod 2. It is stated for the continued zeta function ([`dedekindZetaC_neg_one_eq_siegelZetaMinusOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Siegel/Formula.html#TauCeti.HilbertModular.dedekindZetaC_neg_one_eq_siegelZetaMinusOne)) and for any continuation analytic at −1 ([`dedekindZeta_neg_one_eq_siegel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Siegel/Formula.html#TauCeti.HilbertModular.dedekindZeta_neg_one_eq_siegel)).
- **The functional equation of the Dedekind zeta function** — proved for every number field ([`dedekindZetaC_one_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/FunctionalEquation.html#TauCeti.LFunctions.dedekindZetaC_one_sub)). Over a totally real field it gives ζ_K(−1) in terms of ζ_K(2), the second form of the volume in §4.3.
- **Invariance of the cusp cycle** — the resolution cycles read from two reduced bases of a cusp datum differ only by a cyclic relabelling ([`IsReducedBasis.isRotated_resolutionCycle`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Cusp/Datum.html#TauCeti.HilbertModular.CuspDatum.IsReducedBasis.isRotated_resolutionCycle)). The repetition k is the least power of the fundamental multiplier lying in V.
- **Negative definiteness of the cusp cycle** — the intersection form of the resolution cycle of any cusp datum is negative definite, so the cycle contracts to a normal singularity ([`IsReducedBasis.posDef_neg_cycleIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Cusp/Datum.html#TauCeti.HilbertModular.CuspDatum.IsReducedBasis.posDef_neg_cycleIntersectionMatrix)).
- **The fundamental multiplier of a lattice** — for a lattice ℤx + ℤy with x/y reduced, the totally positive units preserving it are exactly the powers of the product of the complete quotients over one period ([`IsReduced.multiplierUnits_span_eq_zpowers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/MultiplierUnits.html#TauCeti.HirzebruchJung.IsReduced.multiplierUnits_span_eq_zpowers)).

### Notable definitions and infrastructure

- **Cusp data** ([`CuspDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Cusp/Datum.html#TauCeti.HilbertModular.CuspDatum)) — a rank-two lattice M together with a finite-index subgroup V of its totally positive multiplier units. It carries a repetition, a period, a cycle length and a cycle sum, and the level-one data G(I, R^×_{>0}) and G(I, R^{×2}) are defined. It is the object that §§1.5, 2.4 and 2.6 will feed into.
- **The cusp ideal and the level ideal** ([`cuspLevelIdealOfPoint`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Cusp/Ideal.html#TauCeti.HilbertModular.cuspLevelIdealOfPoint)) — invariants of the orbits of Γ₀(𝔑, 𝔟) on ℙ¹(F), the input to the classification of cusps.
- **The positive unit square index** — over a quadratic field, [R^×_{>0} : R^{×2}] is decided by whether a unit of norm −1 exists ([`square_relIndex_totallyPositiveIntegerUnits_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/PositiveUnitIndex.html#TauCeti.NumberField.square_relIndex_totallyPositiveIntegerUnits_of_finrank_eq_two)). Multiplying h by this index gives h⁺ over any totally real field.

### Roadmap coverage

- **Layer 2 is partial.** §2.1 and §2.3 are done, except that the general Γ₀(𝔑)_𝔟 repetition, as the order of ε⁺ modulo 𝔐 + 𝔑/𝔐, was not found. §2.2 lacks only the convex-hull statement and the comparison with AutomorphicSpectralTheory §4.17a. In §2.5, negative definiteness holds on cusp data, but the arithmetic genus 1 and K·Sᵢ = bᵢ − 2 were not found. Nothing from §§2.4, 2.6 or 2.7 was found.
- **Layer 4 is partial.** §4.2 is done, and the functional-equation half of §4.3 is in place. The surface (§4.1), the volume with its index factors, and §§4.4–4.9 were not found.
- **Layer 0 is partial.** §0.2 has the principal-polarizability predicate with its narrow-class API and h⁺ = h·[R^×_{>0} : R^{×2}]. §0.1 has the index dichotomy, but no fundamental unit ε > 1 at v₁, reconstruction of F from D or integral basis was found. Nothing from §§0.3–0.5 was found.
- **Layers 1 and 3 are partial.** Layer 1 has §1.2 for Γ₀(𝔑, 𝔟) only. Layer 3 has §3.9, the local Chern data of [rotation types](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType).
- **Layers 5–7 are untouched.**

## The frontier

- **Finishing §2.5** — the arithmetic genus 1 of the cusp cycle and K·Sᵢ = bᵢ − 2. The second needs adjunction from SchemeAndStackFoundations §5.10.
- **Cusp types (§1.5)** — show that each cusp of the four groups is of type G(M, V) as tabulated. This would let the level-one data already defined become the actual cusps, and would give the general repetition of §2.3. It needs the classification of §1.3, which in turn needs the projective groups of §0.3.
- **The rest of §0.1** — the fundamental unit ε > 1 at v₁, its norm, and the generators ⟨ε²⟩ and ⟨ε⁺⟩. The index statement is already in place.
- **Volume (§4.3)** — with ζ_F(−1) and the functional equation in place, what remains is the index [Γ¹(1) : Γ], which needs the level index and projective groups of §0.3.
- **The convex-hull description (§2.2)** — the three-term relation and the corner lemma are in place. The statement itself and the §4.17a comparison remain.
