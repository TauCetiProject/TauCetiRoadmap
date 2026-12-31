<!--tauceti-status:v1 {"roadmap":"BianchiModularForms","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Steinitz classification of level pairs (0.2), discreteness, Ford regions and volume (0.3), rank-two cusp lattices (0.4), cusp count (0.5), finite presentation (0.6)","state":"partial"},{"id":"Layer 1","remaining":"the Eisenstein dimension formula of 1.2; weights, finite dimensionality, the total space, integral structures, the Γ₁–Γ₀ comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"279ff77d5c882bc8c173a3febea6484bfc45a29ceb7b7bf3c6f8e4a63564cdd2","roadmap":"BianchiModularForms","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: BianchiModularForms

This file documents the status of the BianchiModularForms roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the group theory of Layer 0 and the cuspidal part of Layer 1 is in place. That covers the level index formula, the component groups and their commensurability, the stabiliser of `∞`, the projective index-two comparison, and the description of cuspidal cohomology by translations. Still to come are discreteness and Ford regions, finite presentation, the class-number-one cusp count, the Eisenstein dimension, and everything from harmonic forms (Layer 2) onward.

### Named results

- **The index formula**: over a Dedekind domain, the index of `Γ₀(I)` in `GL₂(A)` is `N(I) ∏_{𝔭 ∣ I} (1 + 1/N𝔭)` ([`index_eq_absNorm_mul_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DedekindDomain.html#TauCeti.GL2K0.index_eq_absNorm_mul_prod)). It is proved by lifting unimodular rows, not by the README's `SL₂` route.
- **Cusps of the Bianchi group are the ideal classes**: for a group between the images of `SL₂(A)` and `GL₂(A)`, the ideal class of a point gives a bijection from its cusps to the class group ([`orbitRelQuotientEquivClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.orbitRelQuotientEquivClassGroup)), so the level-one group has `h_K` cusps.
- **Commensurability of component groups**: any two groups `Γ₀(𝔫, 𝔞)` and `Γ₀(𝔪, 𝔟)` are commensurable in `GL₂(K)` ([`commensurable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Commensurable.html#TauCeti.Gamma0Component.commensurable)). It follows that [every component group has finitely many cusps](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Basic.html#TauCeti.Gamma0Component.finite_orbitRel_quotient).
- **The `GL₂`/`SL₂` index is two**: over an imaginary quadratic field, the projective `SL₂` image has index two in the projective image of every component group, at every level ([`relIndex_map_bianchiGLMap_detOnePart_of_isTotallyComplex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Component.html#TauCeti.Gamma0Component.relIndex_map_bianchiGLMap_detOnePart_of_isTotallyComplex)). Over a general number field [the index is `2^(r+1)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Component.html#TauCeti.Gamma0Component.relIndex_map_bianchiGLMap_detOnePart).
- **Cuspidality is detected by translations**: for a subgroup of a component group with torsion-free trivial coefficients, a class in `H¹` is cuspidal exactly when it restricts to zero on the translations at every cusp ([`mem_cuspidalH1_iff_lineStab`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Translation.html#TauCeti.Bianchi.mem_cuspidalH1_iff_lineStab)). The proof uses [the stabiliser of `∞`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Stabilizer.html#TauCeti.Gamma0Component.mem_stabilizer_infty_iff) and the fact that translations have finite index at every cusp.

### Notable definitions and infrastructure

- **Cuspidal cohomology** ([`cuspidalH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1)) is defined for any `Γ ≤ GL₂(K)` with trivial coefficients, as the common kernel of the restrictions to the cusp stabilisers. Every later layer reads from it.
- **The component groups** ([`Gamma0Component`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component)) are the groups `Γ₀(𝔫, 𝔞)` of the Conventions. They are identified with lattice-pair stabilisers, related by diagonal conjugation, and are the pieces of the total space of 1.5.
- **The action of `GL₂(K)` on `ℍ³`** ([`bianchiGLMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/GeneralLinear.html#TauCeti.bianchiGLMap)) is a homomorphism to `PSL₂(ℂ)` whose kernel is the scalars, and it extends the Bianchi homomorphism on `SL₂(𝓞_K)`. Discreteness, covolume and harmonic forms will be stated against it.

### Roadmap coverage

Layer 0 is partial:

- **0.1** has the levels, the `Γ₀/Γ₁` unit quotient and the index formula. The `SL₂`-level appears only as the determinant-one part of the principal component, and no definition of the bad primes turned up in the tree.
- **0.2** is done except for the classification of level pairs by Steinitz class.
- **0.3** has only its unit bookkeeping: the determinant [identifies the quotient by scalars and the `SL₂` part with `Aˣ/Aˣ²`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Projective.html#TauCeti.Gamma0Component.quotientEquivUnitSquareClasses), generated by `diag(ζ, 1)`, and the index is two. The tree holds discreteness of the image of `SL₂(𝓞_K)` and a fundamental domain for `PSL₂(ℤ[i])`, but neither discreteness of the component images, nor Ford regions for general `K`, nor the volume formula.
- **0.4** has the stabiliser of `∞`, finite-index translations at every cusp, and finiteness of cusps. The rank-two statement at a general cusp and the exact diagonal-ratio image are still missing.
- **0.5 and 0.6** are untouched.

Layer 1 is partial. 1.1 is done, and 1.2 is done except for the Eisenstein dimension formula. 1.3–1.7 are untouched. Layers 2–9 are untouched.

## The frontier

- **Translation lattices at every cusp (0.4)**: prove that the translations at an arbitrary cusp form a rank-two lattice, and determine the finite image of `a/d`. Cohomology of a cusp torus with [`H¹` of dimension two](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/CuspTorus.html#TauCeti.Bianchi.finrank_H1_eq_two_of_unipotent_of_linearIndependent) is already in the tree, ready for the boundary count.
- **The Eisenstein dimension (1.2)**: `finrank_H1_sub_cuspidal` in `Suggested.lean` is still unproved. It needs the rank-two statement above and finite dimensionality of `H¹` (1.4), which comes from finite generation (0.6).
- **Discreteness and covolume of the component images (0.3)**: with commensurability, the index-two comparison and the discreteness of the image of `SL₂(𝓞_K)` all in place, what remains is to transfer discreteness and finite covolume and to derive `vol(G) = vol(P)/2`. Ford regions, Swan's finite-sidedness and then finite presentation (0.6) are a larger step.
- **The class-number-one cusp count (0.5)**: the parametrisation of the cusps of `Γ₀(𝔫)` by pairs `(𝔡, ū)`.
- **Level pairs by Steinitz class (0.2)**: level-`𝔫` pairs of fixed Steinitz class form one `GL₂(K)`-orbit, with orbit set `Cl(K)`. It rests on ClassicalArithmeticCompletion §7.0 and feeds 1.5.
