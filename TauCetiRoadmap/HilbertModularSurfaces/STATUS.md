<!--tauceti-status:v1 {"roadmap":"HilbertModularSurfaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"integrality and orbit invariance of 𝔐, 𝔐 ∣ 𝔑, coprime representatives; §1.1 for non-Γ₀ groups; cusp classification, count and types (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","remaining":"§2.1 done; quadratic-irrational periods (§2.2), cusp-datum cycles, Hirzebruch's resolution theorem and the cusp contributions (§§2.3–2.7)","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a384ac4e55d30a753fc8e6a30363f5656a02e818cea882a2714f7add342720af","roadmap":"HilbertModularSurfaces","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HilbertModularSurfaces

This file documents the status of the HilbertModularSurfaces roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the first report for this roadmap, so it can only assess work visible in this window. Inside Layer 2, the rational Hirzebruch–Jung continued fraction (§2.1) is complete. Inside Layer 1, the cusp invariants 𝔰 and 𝔐 (§1.2) are defined, but their main properties are not yet proved. Nothing here establishes the arithmetic frame, the elliptic points, the global invariants, the classification or the LMFDB record. Earlier library work that may bear on those layers has not been surveyed.

### Named results

- **Reversal symmetry of Hirzebruch–Jung expansions** — when rr′ ≡ 1 mod n, the expansion of n/r′ is the expansion of n/r reversed. Geometrically, this is the same cyclic quotient singularity with its two tangent factors swapped ([`hjExpansion_reverse`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjExpansion_reverse)).
- **Evaluation of the expansion** — for r < n, the digit list evaluates back to n/r. Every digit is at least 2, and any nonempty list of digits at least 2 evaluates to a number greater than 1 ([`hjEval_hjExpansion`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjEval_hjExpansion)).
- **The matrix form** — for coprime r < n, the product of T^b S in SL(2, ℤ) over the digits has first column (n, r), and the digits can be read back from that column ([`hjMatrix_hjExpansion_col0`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjMatrix_hjExpansion_col0)).
- **Comparison with regular continued fractions** — for 0 < r < n, the minus expansion is Hirzebruch's conversion of the partial quotients of Mathlib's regular continued fraction of n/r ([`hjExpansion_eq_regToHJ_of_genContFract`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjExpansion_eq_regToHJ_of_genContFract)).
- **Scaling invariance of the level ideal** — rescaling a cusp representative (a, c) by a nonzero x leaves 𝔐 unchanged and multiplies 𝔰 by (x) ([`cuspLevelIdeal_mul_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspLevelIdeal_mul_mul)).

### Notable definitions and infrastructure

- **The Hirzebruch–Jung expansion of a rational** ([`hjExpansion`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/HirzebruchJung.html#TauCeti.HirzebruchJung.hjExpansion)) is defined for every pair (n, r) and is empty outside 0 < r < n. It is exactly the string that §3.9 needs for resolving elliptic points, so the local Chern data can now be built on it.
- **The cusp ideal and the level ideal** ([`cuspIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspIdeal), [`cuspLevelIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspLevelIdeal)) are the fractional ideals that the cusp classification of §1.3 and the cusp count of §1.4 are indexed by.
- **The Euclidean list of partial quotients** ([`euclidQuotients`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Euclidean.html#TauCeti.euclidQuotients)) is a finite list for n/r and is identified with Mathlib's `GenContFract.of`. It connects the minus and regular expansions.

### Roadmap coverage

- **Layer 2 is partial.** §2.1 is done: termination, digits at least 2, evaluation, common scaling, reversal, the matrix form and the comparison with Mathlib. Nothing from §§2.2–2.7 is established here: quadratic-irrational periods, the cycle of a cusp datum, Hirzebruch's resolution theorem, the intersection matrix, cusp contributions and dual cusps. The worked values in §2.1, such as `hjExpansion 12 5 = [3,2,3]`, do not appear as named results.
- **Layer 1 is partial.** §1.2 has its definitions and the scaling laws. Still missing are the integrality of 𝔐, the divisibility 𝔐 ∣ 𝔑, invariance on cusp orbits and coprime representatives, together with §§1.1 and 1.3–1.5.
- **Layers 0 and 3–7 are unassessed.** Nothing for them landed in this window, and there is no earlier report to carry forward.

## The frontier

- **Local Chern data of rotation types (§3.9)** — §3.9 depends only on §2.1, so it is now unblocked. What remains is to define the string of a type (q; 1, r) as `hjExpansion q r`, build its plumbing chain and the Chern cycle Z, and check the tabulated values of c(q; 1, r) and ℓ(q; 1, r). The swap invariance should follow from the reversal symmetry above. It also needs Tau Ceti's `PlumbingGraph`.
- **Periods of quadratic irrationals (§2.2)** — this needs the stream w ↦ 1/(⌈v₁w⌉ − w), proofs that the stream is eventually reduced and that reduced elements expand purely periodically, and the identification of the product of complete quotients with the fundamental totally positive multiplier. Suggested.lean already states the definitions. The comparison with the maximal-order ideal-class cycle requires AutomorphicSpectralTheory §4.17a.
- **The rest of the cusp-ideal API (§1.2)** — this means proving 𝔑 ⊆ 𝔐 ⊆ R, hence 𝔐 ∣ 𝔑, and finding a representative with 𝔰 coprime to 𝔑. Orbit invariance needs the cusp orbits of §1.1 for groups beyond Γ₀.
- **The cycle of a cusp datum (§2.3)** — this needs §2.2 and the cusp types of §1.5.
- **Siegel's formula for ζ_F(−1) (§4.2)** — the README names this as an independent starting point. This report has not assessed whether it has been started.
