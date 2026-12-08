<!--tauceti-status:v1 {"roadmap":"BianchiModularForms","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"commensurability and Steinitz classification in 0.2, the index formula, Ford regions, cusp stabilisers, the class-number-one cusp count, finite presentation","state":"partial"},{"id":"Layer 1","remaining":"translation-subgroup description and Eisenstein dimension of 1.2; weights, finiteness, the total space, integral structures","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"4d0a1e58348e46652de35923c3f04eb275bbc26b7a804d07d6a33337e8117c84","roadmap":"BianchiModularForms","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: BianchiModularForms

This file documents the status of the BianchiModularForms roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations have started. Cuspidal cohomology is defined, with its kernel description. The level-one cusps are identified with the ideal classes, and the component groups `Γ₀(𝔫, 𝔞)` are defined and identified as lattice-pair stabilisers. Commensurability, cusp stabilisers, the index formula, the Eisenstein dimension count, and everything from harmonic forms (Layer 2) onward have not begun.

### Named results

- **Cusps of the Bianchi group are the ideal classes** — for a group between the images of `SL₂(A)` and `GL₂(A)` in `GL₂(K)`, the ideal class of a point gives a bijection from the orbits on `ℙ¹(K)` to the class group, so the level-one group has exactly `h_K` cusps ([`orbitRelQuotientEquivClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.orbitRelQuotientEquivClassGroup)).
- **Finiteness of cusps** — if the class group is finite, any subgroup of `GL₂(K)` that meets the image of `GL₂(A)` in a finite-index subgroup of that image has finitely many cusps ([`finite_orbitRel_quotient_of_relIndex_range_map_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.finite_orbitRel_quotient_of_relIndex_range_map_ne_zero)).
- **Component groups are lattice-pair stabilisers** — for an invertible fractional ideal `𝔞`, `Γ₀(𝔫, 𝔞)` is exactly the stabiliser in `GL₂(K)` of `A ⊕ 𝔞 ⊇ A ⊕ 𝔞𝔫` ([`stabilizer_lattice_inf_stabilizer_lattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component.stabilizer_lattice_inf_stabilizer_lattice)).
- **Cuspidal cohomology as a kernel** — `H¹_cusp(Γ, A)` is the intersection over all cusps of the kernels of restriction to the cusp stabilisers, which is the roadmap's definition in 1.2 ([`cuspidalH1_eq_iInf_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1_eq_iInf_ker)).
- **Counting unimodular vectors modulo an ideal** — in a Dedekind domain with finite quotient `R ⧸ I`, there are `N(I)ⁿ ∏_{𝔭 ∣ I} (1 − N𝔭⁻ⁿ)` unimodular vectors in `(R ⧸ I)ⁿ`, the count behind `#ℙ¹(𝓞_K/𝔫)` ([`card_isUnimodular_quotient_mul_prod_absNorm_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Totient.html#Ideal.card_isUnimodular_quotient_mul_prod_absNorm_pow)).

### Notable definitions and infrastructure

- **Cuspidal characters and cuspidal cohomology** ([`cuspidalHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalHom), [`cuspidalH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1)) are defined for any `Γ ≤ GL₂(K)` and any trivial coefficient module. For torsion-free coefficients [finite-index subgroups of the stabilisers suffice](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.mem_cuspidalH1_iff_of_relIndex_ne_zero) to test cuspidality.
- **The component groups** ([`Gamma0Component`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component)) are the groups `Γ₀(𝔫, 𝔞)` of the Conventions. The principal one is [the image of `Γ₀(𝔫)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component.map_GL2K0), and [conjugation by `diag(1, x)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component.map_conj_diagGL) moves between components in the same ideal class. They are the pieces of the total space of 1.5.
- **The ideal class of a point of projective space** ([`idealClass`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.idealClass)) is the class of the fractional ideal spanned by the coordinates; it is the invariant that sorts cusps by ideal class.

### Roadmap coverage

Layer 0 is partial. The level-one cusp classification, the finiteness criterion for cusps and the counting input to the 0.1 index formula are proved. In 0.2 the component groups are defined, identified with lattice-pair stabilisers and with `Γ₀(𝔫)` at the principal component, and related to one another by diagonal conjugation. Missing are commensurability of components and the classification of level pairs by Steinitz class. The index formula itself, discreteness and Ford regions (0.3), cusp stabilisers (0.4), the class-number-one cusp count (0.5) and finite presentation (0.6) are not shown. Layer 1 is partial. 1.1 is covered. 1.2 has its definitions and its reductions, but neither the translation-subgroup description nor the Eisenstein dimension formula. 1.3–1.7 are untouched. Layers 2–9, from harmonic forms to modular symbols, are untouched.

## The frontier

- **Commensurability of component groups (0.2)**: prove that `Γ₀(𝔫, 𝔞)` meets the image of `GL₂(𝓞_K)` in a subgroup of finite index in both. The cusp-finiteness theorem then applies to every component group.
- **Cusp stabilisers (0.4)**: show that the stabiliser of `∞` in `Γ₀(𝔫, 𝔞)` is `{(a, b; 0, d) : a, d ∈ 𝓞_Kˣ, b ∈ 𝔞⁻¹}` and that each cusp stabiliser contains a rank-two translation lattice with finite index. With the finite-index criterion for cuspidality, this gives the translation-subgroup description of `H¹_cusp` in 1.2.
- **Level pairs by Steinitz class (0.2)**: level-`𝔫` pairs of fixed Steinitz class form one `GL₂(K)`-orbit, with orbit set `Cl(K)`. This rests on the pseudobasis and invariant-factor results of ClassicalArithmeticCompletion §7.0.
- **The index formula (0.1)**: `[GL₂(𝓞_K) : Γ₀(𝔫)] = #ℙ¹(𝓞_K/𝔫)`. The counting is done. Surjectivity of reduction `SL₂(𝓞_K) → SL₂(𝓞_K/𝔫)` and transitivity on `ℙ¹(𝓞_K/𝔫)` remain.
- **The Eisenstein dimension (1.2)**: `finrank_H1_sub_cuspidal` in `Suggested.lean` says that `dim H¹ − dim H¹_cusp` is the number of cusps whose stabilisers contain no rotation. It needs the stabiliser structure above and finite dimensionality (1.4).
