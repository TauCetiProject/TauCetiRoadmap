<!--tauceti-status:v1 {"roadmap":"FinitenessAndDualityOfGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"colimit criteria 1.1(b)-(c) and 1.5, finitely presented implies FP_2, change of coefficients, FP vs FL, and 1.6-1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aef85137c0a07d20339478bde9147c84362df678b60a5c4e5263c92970b4be79","roadmap":"FinitenessAndDualityOfGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: FinitenessAndDualityOfGroups

This file documents the status of the FinitenessAndDualityOfGroups roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on the finiteness types of groups, is under way. Its definitions, the implications between the types, the low-degree characterisations and the basic examples are proved. The colimit criteria are done only in degree zero, and the stability results (finite index, extensions, amalgams) have not started. Nothing from Layers 2–9 is visible yet.

### Named results

- **The Bieri–Eckmann characterisation of type FP**: a group is of type FP over R exactly when it is of type FP_∞ and the trivial module has finite projective dimension over RG ([`isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE)).
- **FP_1 is finite generation**: over a nontrivial ring, a group is of type FP_1 if and only if it is finitely generated. The proof goes through finite generation of the augmentation ideal ([`isOfTypeFPn_one_iff_fg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFPn_one_iff_fg)).
- **Brown's colimit criterion for finite generation**: a module is finitely generated exactly when Hom out of it commutes injectively with directed colimits, and equivalently when it kills every directed system with zero colimit. This is the degree-zero case of the criterion the layer is built around ([`finite_iff_mono_colimit_post_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteGeneration.html#ModuleCat.finite_iff_mono_colimit_post_preadditiveCoyoneda), [`finite_iff_isZero_colimit_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteGeneration.html#ModuleCat.finite_iff_isZero_colimit_preadditiveCoyoneda)).
- **The infinite cyclic group is of type FL**: it has the length-one free resolution given by multiplication by g − 1 ([`isOfTypeFL_of_forall_mem_zpowers`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFL_of_forall_mem_zpowers)).
- **Finite groups**: a finite group is of type FP_∞ over any noetherian ring, and of type FP over a ring in which its order is invertible, because the trivial module then splits off RG by averaging ([`isOfTypeFPn_top_of_finite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFPn_top_of_finite), [`isOfTypeFP_of_invertible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFP_of_invertible)).

### Notable definitions and infrastructure

- **The finiteness types** [`IsOfTypeFPn`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFPn), [`IsOfTypeFP`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFP) and [`IsOfTypeFL`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFL) are defined directly as pseudocoherence, finite projective dimension and finite free resolution of the trivial module. As a result, the module-level theory supplied elsewhere in Tau Ceti applies to them without translation. Every later layer is stated in terms of these definitions.
- **The augmentation onto the trivial module** ([`augmentationToTrivial`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/Augmentation/Basic.html#Representation.augmentationToTrivial)) is a surjection of RG-modules whose kernel is the augmentation ideal. This is the first step of every resolution of the trivial module, and the step that the inductive arguments of 1.1 and 1.5 peel off.
- **Transport along ring isomorphisms** for pseudocoherence, finite free resolutions and finite projective dimension. This is what makes the types invariant under isomorphisms of groups.

### Roadmap coverage

Layer 1 is partial. The definitions of 1.2 are done, together with invariance, monotonicity, FP_∞ as FP_n for all n, the Bieri–Eckmann characterisation of FP, and most of the Checks. The comparison of FP with FL through stably free top terms is not there. From 1.1, only part (a) on finite generation is done. In 1.3, the chain of implications FL ⇒ FP ⇒ FP_∞ ⇒ FP_n is done, but change of coefficients is not. In 1.4, parts (a) and (b) are done, but (c), that finitely presented groups are of type FP_2, is not. Sections 1.5–1.8 (the group criterion, finite index, extensions and products, amalgams and free groups) have not started. Layers 2–9 are untouched.

## The frontier

- **The colimit criterion in all degrees (1.1(b)–(c))**: finite presentation and n-pseudocoherence characterised by directed colimits of Ext. The finite-generation case is the base of the induction along the kernel of a free cover. Once this is done, the group finiteness criterion 1.5 follows by transport through the identification of group cohomology with Ext.
- **Finitely presented groups are of type FP_2 (1.4(c))**: this needs only that the cellular classifying-space resolution has finitely generated terms in degrees at most 2. The README names that resolution as already available in Tau Ceti.
- **Change of coefficients and FP versus FL (1.3, 1.2)**: base change of partial free resolutions along R → R′, and the stably-free criterion for an FP group to be FL.
- **Finite index, extensions and amalgams (1.6–1.8)**: 1.6 rests on restriction of scalars for pseudocoherence. Sections 1.7 and 1.8 also need the criterion 1.5, together with the Hochschild–Serre spectral sequence and Bass–Serre trees from CohomologyOfGroups and FreeGroupsAndLimitGroups.
- **Cohomological dimension (Layer 2) and the Hattori–Stallings rank (Layer 7)**: neither has started. Layer 7 does not depend on Layers 2–6, so it can start in parallel from the Hattori–Stallings trace that the README names as supplied.
