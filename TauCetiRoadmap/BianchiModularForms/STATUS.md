<!--tauceti-status:v1 {"roadmap":"BianchiModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"component groups and commensurability, cusp stabiliser structure, the index formula, Ford regions, the class-number-one cusp count, finite presentation","state":"partial"},{"id":"Layer 1","remaining":"translation-subgroup description and Eisenstein dimension of 1.2; weights, finiteness, the total space, integral structures","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7a094ea89a53a6637d44ef0ccf12872d9062b102c27cfb95dda3558b3b8375e7","roadmap":"BianchiModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: BianchiModularForms

This file documents the status of the BianchiModularForms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations have started. Cuspidal cohomology is defined, with its kernel description, and the level-one cusps are identified with the ideal classes. The Eisenstein dimension count, the component groups and everything from harmonic forms (Layer 2) onward have not begun. This is the first report on this roadmap, and its evidence is the work recorded here.

### Named results

- **Cusps of the Bianchi group are the ideal classes**: for a group between the images of `SL₂(A)` and `GL₂(A)` in `GL₂(K)`, the ideal class of a point gives a bijection from the orbits on `ℙ¹(K)` to the class group, so `GL₂(𝓞_K)` and `SL₂(𝓞_K)` have exactly `h_K` cusps ([`orbitRelQuotientEquivClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.orbitRelQuotientEquivClassGroup)).
- **Finiteness of cusps**: if the class group is finite, any subgroup of `GL₂(K)` that meets the image of `GL₂(A)` in a finite-index subgroup of that image has finitely many cusps ([`finite_orbitRel_quotient_of_relIndex_range_map_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.finite_orbitRel_quotient_of_relIndex_range_map_ne_zero)).
- **Cuspidal cohomology as a kernel**: `H¹_cusp(Γ, A)` is the intersection over all cusps of the kernels of restriction to the cusp stabilisers, which is the roadmap's definition in 1.2 ([`cuspidalH1_eq_iInf_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1_eq_iInf_ker)).
- **Finite-index subgroups detect cuspidality**: with torsion-free coefficients, a class is cuspidal exactly when it vanishes on some finite-index subgroup of each cusp stabiliser ([`mem_cuspidalH1_iff_of_relIndex_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.mem_cuspidalH1_iff_of_relIndex_ne_zero)).
- **Counting unimodular vectors modulo an ideal**: in a Dedekind domain with finite quotient `R ⧸ I`, there are `N(I)ⁿ ∏_{𝔭 ∣ I} (1 − N𝔭⁻ⁿ)` unimodular vectors in `(R ⧸ I)ⁿ`. This is the count behind `#ℙ¹(𝓞_K/𝔫)` ([`card_isUnimodular_quotient_mul_prod_absNorm_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Totient.html#Ideal.card_isUnimodular_quotient_mul_prod_absNorm_pow)).

### Notable definitions and infrastructure

- **Cuspidal characters and cuspidal cohomology** ([`cuspidalHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalHom), [`cuspidalH1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Cohomology/Cuspidal.html#TauCeti.Bianchi.cuspidalH1)) are defined for any `Γ ≤ GL₂(K)` and any trivial coefficient module, and are matched with each other. Every arithmetic layer of the roadmap is built on this space.
- **The ideal class of a point of projective space** ([`idealClass`](https://taucetiproject.org/docs/TauCeti/RingTheory/ClassGroup/ProjectiveLine.html#Projectivization.idealClass)) is the class of the fractional ideal spanned by the coordinates, and `GL(ι, A)` does not change it. It is the invariant that sorts cusps by ideal class, which 0.4 and the multi-component total space of 1.5 both need.
- **Restriction as precomposition** ([`H1IsoOfIsTrivial_hom_map`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Functoriality.html#groupCohomology.H1IsoOfIsTrivial_hom_map)): along any group homomorphism, the induced map on trivial-coefficient `H¹` is precomposition of characters. This covers the restriction statement of 1.1.

### Roadmap coverage

Layer 0 is partial. The level-one cusp classification and the finiteness criterion for cusps are proved, and so is the counting input to the 0.1 index formula. This evidence does not show the index formula itself, the component groups and their commensurability (0.2), discreteness and Ford regions (0.3), the structure of cusp stabilisers (0.4), the class-number-one cusp count (0.5) or finite presentation (0.6). Layer 1 is partial. 1.1 is covered. 1.2 has its definitions and its one-cusp-per-orbit reduction, but neither the translation-subgroup description nor the Eisenstein dimension formula. 1.3–1.7 are untouched. Layers 2–9 are untouched: harmonic forms, Eichler–Shimura–Harder, Hecke operators, newforms, `L`-functions, twists, elliptic curves and modular symbols.

## The frontier

- **Cusp stabilisers (0.4)**: show that the stabiliser of `∞` in `Γ₀(𝔫, 𝔞)` is `{(a, b; 0, d) : a, d ∈ 𝓞_Kˣ, b ∈ 𝔞⁻¹}` and that each stabiliser contains its rank-two translation lattice with finite index. With the finite-index criterion above, that gives the translation-subgroup description of `H¹_cusp` in 1.2.
- **Component groups and commensurability (0.2)**: define `Γ₀(𝔫, 𝔞)` and prove that it meets the image of `GL₂(𝓞_K)` with finite index. The cusp finiteness theorem then applies to every component group. This rests on the pseudobasis and Steinitz results of ClassicalArithmeticCompletion §7.0.
- **The index formula (0.1)**: `[GL₂(𝓞_K) : Γ₀(𝔫)] = #ℙ¹(𝓞_K/𝔫) = N𝔫 ∏_{𝔭 ∣ 𝔫}(1 + 1/N𝔭)`. The counting is done. What remains is surjectivity of reduction `SL₂(𝓞_K) → SL₂(𝓞_K/𝔫)` and transitivity on `ℙ¹(𝓞_K/𝔫)`. The new lemma on lifting unimodular rows through elementary matrices points that way, but this evidence does not settle the statement.
- **The Eisenstein dimension (1.2)**: `finrank_H1_sub_cuspidal` in `Suggested.lean` says that `dim H¹ − dim H¹_cusp` is the number of cusps whose stabilisers contain no rotation. It needs the stabiliser structure above, finite dimensionality (1.4, from finite generation in 0.6) and the boundary Lagrangian argument of ALS.4.1.
- **The total space over ideal classes (1.5)**: the sum of cuspidal cohomology over the components, with the central operators `S_𝔟`. This needs the component groups of 0.2.
