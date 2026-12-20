<!--tauceti-status:v1 {"roadmap":"HilbertModularSurfaces","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 unit dichotomy, §0.3 projective groups and index, §0.4 quotient, §0.5 canonical two-form; only §0.2's principal-polarizability predicate found","state":"partial"},{"id":"Layer 1","remaining":"integrality and orbit invariance of 𝔐, 𝔐 ∣ 𝔑, coprime representatives; §1.1 beyond Γ₀; cusp classification, count and types (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"§2.2 basis independence and §4.17a comparison; CuspDatum and its cycle (§2.3); resolution theorem; §2.5 on cusp data, genus, K·S; §§2.6–2.7","state":"partial"},{"id":"Layer 3","remaining":"§3.9 done; elliptic points, CM-order counts, rotation factors and type distribution (§§3.1–3.8); resolution and the record (§§3.10–3.11)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"f734d680aa2b7890a2fccc934b715e85de1c34162dd105bc9dd45dc324836d6b","roadmap":"HilbertModularSurfaces","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: HilbertModularSurfaces

This file documents the status of the HilbertModularSurfaces roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The arithmetic of Hirzebruch–Jung continued fractions is nearly complete. The rational expansion (§2.1) and the local Chern data of elliptic singularities (§3.9) are done, and §2.2 is done apart from basis independence of the period and the comparison with the ideal-class cycle. Negative definiteness of the cusp cycle is proved for periods of reduced elements. The cusp data, the geometric resolutions, the global invariants, the classification and the LMFDB record have not begun.

### Named results

- **The multiplier of the period generates the positive multipliers** — for reduced w in a real quadratic field, the totally positive units preserving ℤ + ℤw are exactly the powers of the product ε = w₁⋯w_d of the complete quotients over one period ([`IsReduced.multiplierUnits_eq_zpowers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/MultiplierUnits.html#TauCeti.HirzebruchJung.IsReduced.multiplierUnits_eq_zpowers)).
- **Negative definiteness of the cusp cycle** — the cycle of rational curves with self-intersections −bᵢ, read off any number of copies of the period of a reduced element, has negative definite intersection form, because such a period always contains a digit at least 3 ([`IsReduced.posDef_neg_cycleIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cycle.html#TauCeti.HirzebruchJung.IsReduced.posDef_neg_cycleIntersectionMatrix)).
- **Periodicity of Hirzebruch–Jung expansions of quadratic irrationals** — if the two conjugates of w differ, its stream w ↦ 1/(⌈v₁w⌉ − w) eventually becomes reduced. From a reduced element the stream is purely periodic, with every digit at least 2 ([`exists_isReduced_hjStream`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.exists_isReduced_hjStream), [`IsReduced.mem_periodicPts`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung/Quadratic.html#TauCeti.HirzebruchJung.IsReduced.mem_periodicPts)).
- **The adjunction equations determine the local Chern cycle** — on the string of a type (q; 1, r), the rational cycle with Z·Cⱼ = bⱼ − 2 for every curve is exactly Hirzebruch's Z built from the points Pᵢ ([`intersectionMatrix_mulVec_eq_iff_eq_chernCoefficients`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType.intersectionMatrix_mulVec_eq_iff_eq_chernCoefficients)).
- **Reversal symmetry of rational expansions** — when rr′ ≡ 1 mod n, the expansion of n/r′ is the expansion of n/r reversed ([`hjExpansion_reverse`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjExpansion_reverse)).

### Notable definitions and infrastructure

- **Totally positive multiplier units** ([`Submodule.multiplierUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TotallyPositive.html#Submodule.multiplierUnits)) — the group U_M⁺ for any ℤ-submodule of a field. A cusp datum of §2.3 is a lattice M with a finite-index subgroup V of this group, and the repetition k is that index.
- **The cycle intersection matrix** ([`cycleIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Cycle.html#TauCeti.cycleIntersectionMatrix)) — one matrix that covers the nodal curve, the doubly meeting pair and the cycle graph on three or more curves. It carries the criterion that a cycle with weights at most −2 is negative definite exactly when one weight is at most −3.
- **Rotation types and their resolution strings** ([`RotationType`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/RotationType.html#TauCeti.RotationType), [`stringPlumbing`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/String.html#TauCeti.stringPlumbing)) — the combinatorics of ℂ²/⟨(ζ_q, ζ_q^r)⟩, supplying the local terms c and ℓ of Hirzebruch's Chern-number formula (§4.4).

### Roadmap coverage

- **Layer 2 is partial.** §2.1 is done. §2.2 is done except for three things: independence of the period from the reduced basis up to rotation, the convex-hull description, and the comparison with AutomorphicSpectralTheory §4.17a. §2.5's matrix and negative definiteness hold for reduced periods with any repetition, but are not attached to a cusp datum. The arithmetic genus 1 and K·Sᵢ = bᵢ − 2 are missing. No `CuspDatum` and nothing from §§2.3, 2.4, 2.6 or 2.7 was found.
- **Layer 3 is partial.** §3.9 is done. Nothing from §§3.1–3.8 or 3.10–3.11 was found.
- **Layers 0 and 1 are partial.** In Layer 0, §0.2's [principal-polarizability predicate](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PrincipalPolarizability.html#TauCeti.HilbertModular.IsPrincipallyPolarizable) is in the tree, with its narrow-class invariance. The unit dichotomy of §0.1, the projective groups, the quotient and the canonical two-form were not located. In Layer 1, §1.2 has its definitions and scaling laws only.
- **Layers 4–7 are untouched.** Searches for Siegel's formula, the Kodaira-dimension sets and the surface record found nothing.

## The frontier

- **Basis independence of the period (§2.2)** — prove that two reduced bases of the same lattice give periods that differ by a cyclic rotation. The comparison with the maximal-order cycle needs AutomorphicSpectralTheory §4.17a.
- **The cycle of a cusp datum (§2.3)** — define `CuspDatum` as a rank-two lattice with a finite-index subgroup of its multiplier units, with its repetition k and its resolution cycle. The level-one values of k also need the cusp types of §1.5.
- **Finishing §2.5 on cusp data** — transfer the negative definiteness above to `CuspDatum.resolutionCycle`. Add the invariance of the matrix under cyclic relabelling and reversal, the arithmetic genus 1 of the cycle, and K·Sᵢ = bᵢ − 2. The last needs adjunction from SchemeAndStackFoundations §5.10.
- **Dual cusps (§2.7)** — show that the digit-minus-three sums of a lattice and of its mixed-sign rescaling are opposite. This needs §2.3 and the basis independence above.
- **Siegel's formula for ζ_F(−1) (§4.2)** — an independent starting point that nothing in the tree yet addresses.
