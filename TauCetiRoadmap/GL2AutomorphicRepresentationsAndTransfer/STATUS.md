<!--tauceti-status:v1 {"roadmap":"GL2AutomorphicRepresentationsAndTransfer","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R16.0","state":"untouched"},{"id":"Layer R16.1","remaining":"R16.1.4 rank-two Iwasawa and Cartan coordinates; R16.1.6 finite-level functions; R16.1.5 restricted-Haar normalization and reductive comparison","state":"partial"},{"id":"Layer R16.2","remaining":"nonarchimedean classification and newvectors (R16.2.1-R16.2.12, R16.2.14-R16.2.16); complex and unitary-dual parts of R16.2.13","state":"partial"},{"id":"Layer R16.3","state":"untouched"},{"id":"Layer R16.4","state":"untouched"},{"id":"Layer R16.5","state":"untouched"},{"id":"Layer R16.6","state":"untouched"},{"id":"Layer R17.1","remaining":"the supplied local correspondence of R17.1.1, factors and conductors of R17.1.2, and R17.1.4","state":"partial"},{"id":"Layer R17.2","state":"untouched"},{"id":"Layer R17.3","remaining":"R17.3.1 global JL and R17.3.2-R17.3.13 beyond compactness and discrete spectrum; unit criterion on L_{n,s}; R17.3.8b-d","state":"partial"},{"id":"Layer R17.4","state":"untouched"},{"id":"Layer R17.5","remaining":"R17.5.0 at the absolute level (W_F abelianization, quasicharacters, local maps, inflation); R17.5.1-R17.5.17","state":"partial"},{"id":"Layer R17.6","state":"untouched"}],"readme_sha":"df2097b37f600c423f1767cf85e1de10dac58c31f800421b151b4d2872a0ff4a","roadmap":"GL2AutomorphicRepresentationsAndTransfer","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: GL2AutomorphicRepresentationsAndTransfer

This file documents the status of the GL2AutomorphicRepresentationsAndTransfer roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. R16.1 lacks only its rank-two coordinates and finite-level automorphic functions. R17.1 has the classification of quaternion algebras, the invariant swap and the explicit character identities, but not the general local correspondence. R17.3 has the compactness and discrete spectrum for quaternion division algebras, but not global Jacquet–Langlands. R16.2 has only its real-place models. Local factors, cuspidal GL₂ representations, trace comparisons and base change have not begun.

### Named results

- **The real Jacquet–Langlands character identity.** For k ≥ 2, the character of the discrete series D_k on matching elliptic elements is minus the character of Sym^{k−2} ⊗ Nrd^s of ℍˣ. Every irreducible finite-dimensional representation of ℍˣ has this form ([`hasSum_discreteSeriesGKModule_neg_integral_character_hamiltonSymPower`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DiscreteSeries/GL2/JacquetLanglands.html#TauCeti.hasSum_discreteSeriesGKModule_neg_integral_character_hamiltonSymPower)).
- **The Steinberg character identity.** The Steinberg character of GL₂(K) is −1 at elliptic elements, so χ∘Nrd on D× and St ⊗ χ(det) satisfy the character identity of R17.1.1 ([`hasMatchingCharacter_ofLinearCharacter_charTwist_steinberg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Quaternion/Matching/Character.html#TauCeti.QuaternionAlgebra.hasMatchingCharacter_ofLinearCharacter_charTwist_steinberg)).
- **The discrete spectrum of a quaternion division algebra.** Fujisaki's lemma makes D×\D(𝔸)¹ compact, and the resulting L² space decomposes discretely with finite multiplicities ([`isDiscretelyDecomposable_centralWeightSubrepresentation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Adelic/Spectrum.html#TauCeti.QuaternionAlgebra.isDiscretelyDecomposable_centralWeightSubrepresentation)).
- **Chevalley's power congruence theorem.** In a finitely generated subgroup of K×, a congruence away from any given finite set of places forces an n-th power. It yields finite-order Hecke characters with prescribed components at finitely many places ([`Subgroup.chevalley_power_congruence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/RayClass/Chevalley.html#Subgroup.chevalley_power_congruence)).
- **Quaternion algebras are determined by their ramification.** Two symbol algebras over a number field are isomorphic exactly when they ramify at the same places. Ramification sets are exactly the even-sized sets of finite and real places ([`nonempty_algEquiv_iff_ramifiedPlaces_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Classification.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_iff_ramifiedPlaces_eq)).

### Notable definitions and infrastructure

- **The global Weil group.** W_K is the inverse limit of the relative Weil extensions, which represent the fundamental class, and its image in the absolute Galois group is dense. Transition maps, local Weil maps into each W_{L/K}, and the identification of the topological abelianization of W_{L/K} with C_K are in the tree ([`GlobalWeilGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/WeilGroup/Basic.html#TauCeti.ClassFieldTheory.GlobalWeilGroup)).
- **The L² space with central character.** L²(Z(𝔸)GLₙ(K)\GLₙ(𝔸), ω) is a Hilbert space, and right translation on it is unitary and strongly continuous. This is the carrier of R16.1.5 and of the discrete-spectrum statements ([`CentralCharacterL2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AutomorphicForms/CentralCharacterL2.html#TauCeti.CentralCharacterL2)).
- **Mixed adelic levels and h_v.** The open compact subgroup of GL₂(𝔸_f) takes K₀ or K₁ at each place, and the Hecke element h_v has q_v + 1 cosets away from the level. ([`mixedLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/Product.html#IsDedekindDomain.FiniteAdeleRing.mixedLevel)).

### Roadmap coverage

- **R16.1 is partial.** R16.1.3, R16.1.7 and R16.1.8 are done. R16.1.5 has unimodularity, the invariant quotient measure and the L² carrier. It still lacks the restricted-Haar normalization and the comparison with the reductive realization. No rank-two statements for R16.1.4 or R16.1.6 were found.
- **R17.1 is partial.** R17.1.5 is done, with the classification, the realization theorem and the invariant swap. R17.1.3 is done in its explicit form. R17.1.1 and R17.1.2 have the matching bijection on conjugacy classes and the character identity for Steinberg twists. The local correspondence itself, the factors and conductors of R17.1.2, and all of R17.1.4 are missing.
- **R17.3 is partial.** It has the compactness, the discrete spectrum, the description of the characters of D×(𝔸) trivial on D× as χ∘Nrd, and most of R17.3.8a. The correspondence R17.3.1 and its consequences are missing, and R17.3.8b–d have not been found.
- **R17.5 is partial.** R17.5.0 is largely present at the level of the relative groups. R17.5.1–R17.5.17 are untouched.
- **R16.2 is partial.** The real (𝔤𝔩₂, O(2)) models of R16.2.13 are present: the principal series with its irreducibility criterion, D_k, and the limit D₁. The nonarchimedean classification and newvectors are missing.
- **Untouched:** R16.0, R16.3–R16.6, R17.2, R17.4 and R17.6.

## The frontier

- **The Steinberg projector difference (R17.2.1).** Trace distributions, character values and the Steinberg character now exist. The projector ζχ and its trace values are not in the tree.
- **R17.5.0 at the absolute level.** Still to do: the abelianization of W_F with C_F and its quasicharacters with Hecke quasicharacters, local Weil maps into W_F itself, and the inflation API for finite-image representations. The relative statements are all available.
- **Rank-two coordinates and finite-level functions (R16.1.4, R16.1.6).** The GL₂ statement B(F_v)K_v with δ_B, and the restriction of K_f-fixed automorphic forms to Γᵢ\GL₂(F_∞), have not been found.
- **The general local correspondence (R17.1.1, R17.1.2, R17.1.4).** This is supplied by PadicLocalLanglandsForGL2Qp §6.9. The factors and conductors of R17.1.2 also wait on the Steinberg parameter of R16.3.2, which is untouched.
- **Quaternionic level forms (R17.3.8b–d).** The coefficient modules are ready. The level-form module, the classical forms and their Hecke operators are still missing.
