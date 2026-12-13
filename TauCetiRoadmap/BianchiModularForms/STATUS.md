<!--tauceti-status:v1 {"roadmap":"BianchiModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Steinitz classification of level pairs (0.2), Ford regions (0.3), rank-two cusp translations (0.4), class-number-one cusp count (0.5), finite presentation (0.6)","state":"partial"},{"id":"Layer 1","remaining":"the Eisenstein dimension formula of 1.2; weights, finite dimensionality, the total space, integral structures, the Γ₁–Γ₀ comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"279ff77d5c882bc8c173a3febea6484bfc45a29ceb7b7bf3c6f8e4a63564cdd2","roadmap":"BianchiModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: BianchiModularForms

This file documents the status of the BianchiModularForms roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groups and cusps of Layer 0 and the cuspidal part of Layer 1 are mostly in place. The level index formula, the component groups and their commensurability, the stabiliser of `∞`, and the description of cuspidal cohomology by translations are all proved. Discreteness and Ford regions, finite presentation, the class-number-one cusp count, the Eisenstein dimension, and everything from harmonic forms (Layer 2) onward have not begun.

### Named results

- **The index formula** — over a Dedekind domain, the index of `Γ₀(I)` in `GL₂(A)` is `N(I) ∏_{𝔭 ∣ I} (1 + 1/N𝔭)` ([`index_eq_absNorm_mul_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DedekindDomain.html#TauCeti.GL2K0.index_eq_absNorm_mul_prod)). It comes from [identifying the index with `#ℙ¹(A ⧸ I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Index.html#TauCeti.GL2K0.index_eq_card) by lifting unimodular rows to bottom rows of `GL₂(A)`, rather than by the `SL₂` route the README proposes.
- **Cusps of the Bianchi group are the ideal classes** — for a group between the images of `SL₂(A)` and `GL₂(A)`, the ideal class of a point gives a bijection from its cusps to the class group, so the level-one group has `h_K` cusps ([`orbitRelQuotientEquivClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.orbitRelQuotientEquivClassGroup)).
- **Commensurability of component groups** — any two groups `Γ₀(𝔫, 𝔞)` and `Γ₀(𝔪, 𝔟)` are commensurable in `GL₂(K)` ([`commensurable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Commensurable.html#TauCeti.Gamma0Component.commensurable)). Consequently [every component group has finitely many cusps](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Basic.html#TauCeti.Gamma0Component.finite_orbitRel_quotient).
- **The stabiliser of `∞`** — in `Γ₀(𝔫, 𝔞)` it is `{(a, b; 0, d) : a, d ∈ Aˣ, b ∈ 𝔞⁻¹}` ([`mem_stabilizer_infty_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Stabilizer.html#TauCeti.Gamma0Component.mem_stabilizer_infty_iff)). At every cusp of any subgroup of a component group, [the translations have index dividing `#Aˣ²`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Stabilizer.html#TauCeti.Gamma0Component.relIndex_map_toGL_lineStab_dvd).
- **Cuspidality is detected by translations** — for a subgroup of a component group and torsion-free trivial coefficients, a class in `H¹` is cuspidal exactly when it restricts to zero on the translations at every cusp ([`mem_cuspidalH1_iff_lineStab`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Translation.html#TauCeti.Bianchi.mem_cuspidalH1_iff_lineStab)). This is the translation-subgroup description that 1.2 asks for.

### Notable definitions and infrastructure

- **Cuspidal cohomology** ([`cuspidalH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1)) is defined for any `Γ ≤ GL₂(K)` with trivial coefficients, and is [the common kernel of the restrictions to the cusp stabilisers](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1_eq_iInf_ker). It is the carrier that every later layer reads from.
- **The component groups** ([`Gamma0Component`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component)) are the groups `Γ₀(𝔫, 𝔞)` of the Conventions. They are identified with lattice-pair stabilisers, their principal component is `Γ₀(𝔫)`, and they are related by diagonal conjugation. These are the pieces of the total space of 1.5.
- **The congruence levels `K₀(I)` and `K₁(I)`** ([`GL2K0`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.html#TauCeti.GL2K0)) are defined over any commutative ring. The lower-right character makes [`[K₀(I) : K₁(I)] = #(A ⧸ I)ˣ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.html#TauCeti.GL2K1.relIndex_GL2K0_eq_card_units), which is the diamond quotient that 1.7 needs.

### Roadmap coverage

Layer 0 is partial:

- **0.1** has the levels, the `Γ₀/Γ₁` unit quotient and the index formula. No `SL₂`-level group `Γ₀ˢᴸ(𝔫)` and no definitions of the bad primes turned up in the tree.
- **0.2** is done except for the classification of level pairs by Steinitz class.
- **0.4** has the stabiliser of `∞`, translations of finite index at every cusp, and finiteness of cusps. It does not yet have the rank-two statement or the exact diagonal-ratio image at a general cusp.
- **0.3, 0.5 and 0.6** (discreteness and Ford regions, the class-number-one cusp count, finite presentation) are untouched.

Layer 1 is partial. 1.1 is done, and 1.2 is done except for the Eisenstein dimension formula. 1.3–1.7 are untouched. Layers 2–9, from harmonic forms to modular symbols, are untouched.

## The frontier

- **Translation lattices at every cusp (0.4)**: show that the translations at an arbitrary cusp form a rank-two lattice, and describe the actual finite image of the diagonal ratio `a/d`. The finite-index and conjugation statements are already proved.
- **The Eisenstein dimension (1.2)**: `finrank_H1_sub_cuspidal` in `Suggested.lean` counts the cusps whose stabilisers contain no rotation. It needs the rank-two statement above and finite dimensionality of `H¹` (1.4), which the README derives from finite generation (0.6).
- **The class-number-one cusp count (0.5)**: the parametrisation of the cusps of `Γ₀(𝔫)` by pairs `(𝔡, ū)`. The reduction and cusp-orbit inputs are in place.
- **Level pairs by Steinitz class (0.2)**: level-`𝔫` pairs of fixed Steinitz class form one `GL₂(K)`-orbit, with orbit set `Cl(K)`. This rests on ClassicalArithmeticCompletion §7.0. It is also needed for the central operators of 1.5.
- **Discreteness, Ford regions and finite presentation (0.3, 0.6)**: the image in `PSL(2, ℂ)`, Swan's finite-sidedness and the presentations. These open the route to 1.4 and to the fundamental domains of 9.4.
