<!--tauceti-status:v1 {"roadmap":"AutomorphicBundlesPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Levi torsor, dual-Weyl coefficients, integral coherent complexes, Matlis coherent homology and the finite-coefficient Serre duality headline","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ddaba87a1ebd46c64e2d7710cd30a6364adc91716d5014bbcc2597a02fb80b41","roadmap":"AutomorphicBundlesPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: AutomorphicBundlesPartII

This file documents the status of the AutomorphicBundlesPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the coefficient algebra at the bottom of Layer 1 has landed: Matlis self-duality for the quotients O/(a) of a discrete valuation ring, compatible with reduction. None of Layer 1's geometric milestones is proved, including the finite-coefficient Serre duality headline, which the roadmap's `Suggested.lean` states but leaves unproved. Layers 2 to 8 have not begun.

### Named results

- **Matlis self-duality of O/(a)** — for a ≠ 0, the quotient A = O/(a) is isomorphic as an A-module to its Matlis dual Hom_O(A, K/O), with x sent to y ↦ yx/a mod O. Its inverse is evaluation at 1. This is the identification Aₙ ≃ Hom_O(Aₙ, E/O) that §1.5 and §1.6 rely on ([`quotientEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.quotientEquivMatlisDual)).
- **Self-duality and reduction** — for ab ≠ 0, the self-dualities at a and at ab turn the Matlis dual of the reduction O/(ab) → O/(a) into multiplication by b. This makes the duality compatible along the coefficient tower Aₙ → Aₘ ([`map_factor_quotientEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.map_factor_quotientEquivMatlisDual)).

### Notable definitions and infrastructure

- **Linear duals over O/(a) as Matlis duals.** For any O/(a)-module N, [`dualEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.dualEquivMatlisDual) identifies Hom_{O/(a)}(N, O/(a)) with Hom_O(N, K/O) by dividing values by a. It is natural in N and respects the O/(a)-action. This is the comparison the Conventions call for when an Aₙ-linear dual complex meets Matlis homology, and it lets the Aₙ-linear form of Serre duality in §1.6 be read as the Matlis-dual coherent homology of §1.5.

### Roadmap coverage

Layer 1 is partial. Of its six sections, only the coefficient self-duality in the API of §1.5 (and used in §1.6) is in place. The integral de Rham Levi torsor (§1.1), the dual-Weyl coefficients and Siegel weight dictionary (§§1.2–1.3), the perfect integral coherent complexes (§1.4), coherent homology itself (§1.5) and finite-coefficient Serre duality (§1.6) have not landed. Layers 2 through 8 are untouched: equivariant perfect models, cohomological correspondences and solid completion, Hecke normalization, integral vanishing and localization, the automorphic comparison, singular weights, and boundary and cuspidal decomposition. `Suggested.lean` records that none of their headlines can yet be stated against the pinned APIs.

## The frontier

- **Coherent homology over a DVR (§1.5).** With the coefficient self-duality in hand, what remains is to define H_i(Y, F⊗Aₙ) as the Matlis dual of H^i(Y, F^∨⊗ω⊗Aₙ), with the contragredient deck action, its functoriality, and adjointness of finite étale pullback and trace.
- **Finite-coefficient Serre duality (§1.6).** This is stated for every n ≥ 0 and every integer degree, but not proved. It needs the smooth dualizing identification f^!Aₙ = ω[d] and proper coherent duality, which the roadmap expects from SchemeAndStackFoundations §§2.6–2.8 and 2.18–2.21 and DeformationAndDerivedPatchingAlgebra §§7.1–7.9.
- **Integral coherent complexes (§1.4).** RΓ of the canonical and subcanonical extensions, their perfectness over O and derived base change to Aₙ all remain. The perfectness and base change are to come from EnhancedDerivedSheaves E1.9, applied under proper, flat, finite-presentation hypotheses.
- **The integral Levi torsor and its coefficients (§§1.1–1.3).** Nothing has landed. These need the deep-level toroidal models from ShimuraCompactifications 7.19–7.31 and the integral dual-Weyl lattices of ReductiveGroups §10B.
- **Equivariant perfect models (Layer 2).** This layer has not begun. According to `Suggested.lean`, the pins lack a scheme finite-étale torsor with a descended coherent coefficient and equivariant derived global sections, so the headline cannot yet be stated.
