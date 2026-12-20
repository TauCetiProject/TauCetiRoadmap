<!--tauceti-status:v1 {"roadmap":"AutomorphicBundlesPartII","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51","ts":"2026-12-10T15:31:02Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Levi torsor and dual-Weyl coefficients (§§1.1–1.3), integral coherent complexes (§1.4), deck action and étale trace on coherent homology, Serre duality (§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"33c50408fcc3238fd9def37a8fef77e38f429173df147c3df6e859d1e0dbbe1f","roadmap":"AutomorphicBundlesPartII","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51"}-->
# Status: AutomorphicBundlesPartII

This file documents the status of the AutomorphicBundlesPartII roadmap up until `4b0afec` (2026-12-10T15:31:02Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The coefficient algebra is in place, and coherent homology over a discrete valuation ring (§1.5) is defined and compared with linear duals, though its deck action and étale trace are not. The finite-coefficient Serre duality headline, the integral Levi torsor and the integral coherent complexes are not proved, and Layers 2 to 8 have not begun.

### Named results

- **Matlis self-duality of O/(a)** — for a ≠ 0, the quotient A = O/(a) is isomorphic as an A-module to its Matlis dual Hom_O(A, K/O), with x sent to y ↦ yx/a mod O and inverse given by evaluation at 1. This is the identification Aₙ ≃ Hom_O(Aₙ, E/O) that §§1.5–1.6 rely on ([`quotientEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.quotientEquivMatlisDual)).
- **Self-duality and reduction** — for ab ≠ 0, the self-dualities at a and at ab turn the Matlis dual of the reduction O/(ab) → O/(a) into multiplication by b, so the duality is compatible along the coefficient tower ([`map_factor_quotientEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.map_factor_quotientEquivMatlisDual)).
- **Coherent homology as a linear dual** — for a ≠ 0, coherent homology H_i(Y, F ⊗ O/(a)) is identified with the O/(a)-linear dual of the cohomology of the Serre-dual coefficient reduced modulo a, naturally in F ([`equivDual`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.equivDual)).
- **Length and vanishing of coherent homology** — over a principal ideal domain that is not a field, in particular a discrete valuation ring, coherent homology has the same length as the cohomology it dualizes ([`length_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.length_eq)) and vanishes exactly when that cohomology does ([`subsingleton_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.subsingleton_iff)).

### Notable definitions and infrastructure

- **Coherent homology.** [`CoherentHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology) is the Matlis dual Hom_O(Hⁱ(Y, Hom(F, Ωᵈ_{Y/O}) ⊗ O/(a)), K/O) for a sheaf of modules F on a scheme Y over O. It is [functorial in F](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.map), and evaluation against cohomology is natural. This is the left-hand object of the comparison that finite-coefficient Serre duality is meant to deliver in §1.6.
- **Linear duals over O/(a) as Matlis duals.** [`dualEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.dualEquivMatlisDual) identifies Hom_{O/(a)}(N, O/(a)) with Hom_O(N, K/O) by dividing values by a, naturally in N. This is the comparison the Conventions require whenever an Aₙ-linear dual meets Matlis homology, and it is what `equivDual` is built on.
- **Reduction modulo a scalar for sheaves of modules.** [Induced maps M/fM → N/fN](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/ScalarQuotient.html#AlgebraicGeometry.Scheme.Modules.scalarQuotientMap) are compatible with projections and with the reductions M/gM → M/fM. The cohomology of M/aM carries an O/(a)-module structure and [is killed by a](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/ScalarQuotient.html#AlgebraicGeometry.Scheme.Modules.isTorsionBy_cohomology_scalarQuotient).

### Roadmap coverage

Layer 1 is partial. §1.5 is largely done: the definition, its functoriality, the comparison with linear duals and the vanishing check have landed, but the contragredient deck action and the adjointness of finite étale pullback and trace have not. The coefficient self-duality of Aₙ is in place. The integral de Rham Levi torsor (§1.1), the dual-Weyl coefficients and the Siegel weight dictionary (§§1.2–1.3), the perfect integral coherent complexes (§1.4) and finite-coefficient Serre duality (§1.6) have not landed. Layers 2 through 8, from equivariant perfect models to the boundary and cuspidal decomposition, are untouched.

## The frontier

- **Deck action and étale trace on coherent homology (§1.5).** What remains is the contragredient deck action λ ↦ λ∘δ⁻¹, the invariance ⟨δλ, δx⟩ = ⟨λ, x⟩, and the adjointness of finite étale pullback and trace under evaluation.
- **Finite-coefficient Serre duality (§1.6).** This is stated for every n ≥ 0 and every integer degree in `Suggested.lean`, but not proved. It needs the smooth dualizing identification f^!Aₙ = ω[d] and proper coherent duality, which the roadmap expects from SchemeAndStackFoundations §§2.6–2.8 and 2.18–2.21 and DeformationAndDerivedPatchingAlgebra §§7.1–7.9.
- **Integral coherent complexes (§1.4).** RΓ of the canonical and subcanonical extensions, their perfectness over O and derived base change to Aₙ all remain. The perfectness and base change are to come from EnhancedDerivedSheaves E1.9, under proper, flat, finite-presentation hypotheses.
- **The integral Levi torsor and its coefficients (§§1.1–1.3).** Nothing has landed. These need the deep-level toroidal models of ShimuraCompactifications 7.19–7.31 and the integral dual-Weyl lattices of ReductiveGroups §10B.
- **Equivariant perfect models (Layer 2).** This layer has not begun. According to `Suggested.lean`, the pins lack a scheme finite-étale torsor with a descended coherent coefficient and equivariant derived global sections, so its headline cannot yet be stated.
