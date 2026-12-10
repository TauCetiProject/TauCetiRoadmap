<!--tauceti-status:v1 {"roadmap":"GSp4NonregularModularityLifting","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 weight/Frobenius dictionary, §0.3 CG lifting datum, §0.4 tame levels and neat prime q, §0.5 Klingen Taylor–Wiles refinements","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"494cd050ce7cc92ce7b4105f468fdb1097e2c205334318df1a96bd2593eddd9c","roadmap":"GSp4NonregularModularityLifting","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: GSp4NonregularModularityLifting

This file documents the status of the GSp4NonregularModularityLifting roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Formalisation has only just begun. The nondegenerate ordinary-root condition of Layer 0 (§0.1) is done; the rest of Layer 0 and every later layer have no formal content yet in the supplied record, so none of the three end theorems (minimal R=T in weight (a,2), the ordinary families theorem, weight-(2,2) lifting) is in reach yet.

### Notable definitions and infrastructure

- **Nondegenerate ordinary roots** — [`IsNondegenerateOrdinaryRoots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.IsNondegenerateOrdinaryRoots) says that (α²−1)(β²−1)(α−β)(α²β²−1) ≠ 0, the Calegari–Geraghty hypothesis on the roots at p that the minimal R=T theorem carries. It is stated over any ring. In a ring without zero divisors it [splits into the four exclusions](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.isNondegenerateOrdinaryRoots_iff) α² ≠ 1, β² ≠ 1, α ≠ β, α²β² ≠ 1. It is [symmetric in α and β](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#TauCeti.IsNondegenerateOrdinaryRoots.symm), and an [injective ring map preserves and reflects it](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/GSp4/NondegenerateOrdinaryRoots.html#RingHom.isNondegenerateOrdinaryRoots_map_iff_of_injective). So the CG lifting datum of §0.3 can use it as given and carry it through extensions of the residue field.

### Roadmap coverage

Layer 0 is partial. §0.1 is done: all three of its interfaces are covered, and they are stated over rings rather than fields. Its worked checks over 𝔽₁₁ do not appear as declarations. Still open in Layer 0: the weight and Frobenius dictionary (§0.2), the CG lifting datum (§0.3), the minimal tame levels with the neat auxiliary prime q (§0.4) and the Klingen Taylor–Wiles refinements (§0.5). Layers 1–11 are untouched: the selected Hecke images, singular-weight interpolation, Hasse transfer, Fourier doubling, minimal deformations, Klingen level control, selected balance, conditional minimal lifting, ordinary families, higher-Hida patching and the weight-two lifting theorem. Most of these depend on imported roadmaps (GlobalGaloisDeformations, DeformationAndDerivedPatchingAlgebra, IntegralHeckeAndGaloisDeterminants, PadicFamiliesPartII and others), and this record does not establish how far those have progressed.

## The frontier

- **The CG lifting datum (§0.3)** — bundle p ≥ 5, the weight a (a = 2 or 4 ≤ a < p−1), an odd, absolutely irreducible r̄ with multiplier ε̄^(1−a), nondegenerate ordered roots and the ordinary local basis at p, together with CG Assumptions 4.1–4.3 kept as three separate image conditions. It needs the supplied representation and deformation objects from ArithmeticGaloisRepresentations, GlobalGaloisDeformations and LocalGaloisDeformationRings.
- **The weight and Frobenius dictionary (§0.2)** — fix ε of Hodge–Tate weight −1 and geometric Frobenius, Ω(k,r) = ω(k+r,r) with Pilloni's infinity parameter, and the BCGP dual-spin normalization. It imports its spin/multiplier conversion from IntegralHeckeAndGaloisDeterminants IHG.3a–IHG.3b.
- **Klingen Taylor–Wiles refinements (§0.5)** — four distinct Frobenius roots labelled compatibly with the symplectic pairing, plus the extra product separation αβ ≠ γδ. Most of this is combinatorics on roots in the style of §0.1, but the existence of auxiliary primes comes from GlobalGaloisDeformations R04.5–R04.6.
- **Minimal tame levels and the neat prime q (§0.4)** — the local compact subgroups for each ramification type, the diamond group Δ_Q and its intermediate covers. This depends on the ShimuraCompactifications and AutomorphicBundles suppliers for integral models.
- **Joint ordinary root selectors (§1.2)** — the selected summand on which T_{p,1} − (α+β) and Q_{p,2} − αβ are both topologically nilpotent. Its finite-level form, using Mathlib's generalized eigenspaces, looks approachable before the actual Hecke images of §1.1 exist.
