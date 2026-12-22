<!--tauceti-status:v1 {"roadmap":"FinitenessAndDualityOfGroups","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1(c) Ext colimit criterion and 1.5, finitely presented implies FP_2, change of coefficients, FP vs FL, and 1.6-1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aef85137c0a07d20339478bde9147c84362df678b60a5c4e5263c92970b4be79","roadmap":"FinitenessAndDualityOfGroups","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: FinitenessAndDualityOfGroups

This file documents the status of the FinitenessAndDualityOfGroups roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on the finiteness types of groups, is partly done. The definitions, the implications between the types, the low-degree characterisations, the basic examples and Brown's colimit criterion in degrees zero and one are proved. Still missing from Layer 1 are the Ext-level criterion, the group finiteness criterion, change of coefficients and the stability results. Nothing from Layers 2–9 is visible yet.

### Named results

- **The Bieri–Eckmann characterisation of type FP**: a group is of type FP over R exactly when it is of type FP_∞ and the trivial module has finite projective dimension over RG ([`isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE)).
- **FP_1 is finite generation**: over a nontrivial ring, a group is of type FP_1 if and only if it is finitely generated. The proof goes through finite generation of the augmentation ideal ([`isOfTypeFPn_one_iff_fg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFPn_one_iff_fg)).
- **Brown's colimit criterion for finite generation and finite presentation**: a module is finitely generated exactly when Hom out of it commutes injectively with directed colimits ([`finite_iff_mono_colimit_post_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteGeneration.html#ModuleCat.finite_iff_mono_colimit_post_preadditiveCoyoneda)). It is finitely presented exactly when Hom out of it commutes bijectively with them ([`finitePresentation_iff_isIso_colimit_post_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FinitePresentation/Directed.html#ModuleCat.finitePresentation_iff_isIso_colimit_post_preadditiveCoyoneda)). These are parts (a) and (b) of 1.1.
- **The infinite cyclic group is of type FL**: it has the length-one free resolution given by multiplication by g − 1 ([`isOfTypeFL_of_forall_mem_zpowers`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFL_of_forall_mem_zpowers)).
- **Finite groups**: a finite group is of type FP_∞ over any noetherian ring ([`isOfTypeFPn_top_of_finite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFPn_top_of_finite)). It is of type FP when its order is invertible, because the trivial module then splits off RG by averaging ([`isOfTypeFP_of_invertible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFP_of_invertible)).

### Notable definitions and infrastructure

- **The finiteness types** [`IsOfTypeFPn`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFPn), [`IsOfTypeFP`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFP) and [`IsOfTypeFL`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFL) are defined directly as pseudocoherence, finite projective dimension and finite free resolution of the trivial module. As a result, Tau Ceti's module-level theory applies to them without translation.
- **Finite presentability through the Hom functor**: in a preadditive category, an object is finitely presentable exactly when its abelian-group-valued Hom functor preserves filtered colimits ([`isFinitelyPresentable_iff_preservesFilteredColimitsOfSize_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/Preadditive.html#CategoryTheory.isFinitelyPresentable_iff_preservesFilteredColimitsOfSize_preadditiveCoyoneda)). This lets the module criteria be phrased with directed systems, as the roadmap states them, rather than with arbitrary filtered ones.
- **The augmentation onto the trivial module** ([`augmentationToTrivial`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/Augmentation/Basic.html#Representation.augmentationToTrivial)) is the first step of every resolution of the trivial module, and the step that the inductive arguments of 1.1 and 1.5 peel off.

### Roadmap coverage

Layer 1 is partial. The following parts are done:

- the definitions of 1.2, with invariance, monotonicity, FP_∞ as FP_n for all n, the Bieri–Eckmann characterisation, and most of the Checks;
- parts (a) and (b) of 1.1;
- the chain FL ⇒ FP ⇒ FP_∞ ⇒ FP_n of 1.3;
- parts (a) and (b) of 1.4.

Still missing are part (c) of 1.1, the comparison of FP with FL through stably free top terms, change of coefficients, the result that finitely presented groups are of type FP_2, and all of 1.5–1.8. Layers 2–9 are untouched. A search of the index found no cohomological dimension of discrete groups, geometric dimension, duality groups, Euler characteristics of groups or Farrell cohomology. The Hattori–Stallings trace and complete resolutions that the later layers draw on are present as supplied infrastructure.

## The frontier

- **The Ext-level colimit criterion (1.1(c))**: this characterises n-pseudocoherence by directed colimits of Ext. With (a) and (b) in place, what remains is the induction along the kernel of a free cover, using the long exact Ext sequence. The group finiteness criterion 1.5 then follows by identifying group cohomology with Ext.
- **Finitely presented groups are of type FP_2 (1.4(c))**: this needs only that the cellular classifying-space resolution has finitely generated terms in degrees at most 2. The README names that resolution as already available.
- **Change of coefficients and FP versus FL (1.3, 1.2)**: change of coefficients is base change of partial free resolutions along R → R′. The index has base change for pseudocoherence only along flat maps ([`IsPseudoCoherentOver.baseChange`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/PseudoCoherent/BaseChange.html#TauCeti.Huber.IsPseudoCoherentOver.baseChange)), so the split-exactness argument of the README is still needed. FP versus FL is the stably free criterion for an FP group to be of type FL.
- **Finite index, extensions and amalgams (1.6–1.8)**: 1.6 rests on restriction of scalars for pseudocoherence. Sections 1.7 and 1.8 also need 1.5, together with the Hochschild–Serre spectral sequence and Bass–Serre trees.
- **Cohomological dimension (Layer 2) and the Hattori–Stallings rank (Layer 7)**: neither has started. Layer 7 does not depend on Layers 2–6, and the [Hattori–Stallings trace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Trace/GroupRing/Basic.html#LinearMap.hattoriStallingsGroupTrace) it starts from is present.
