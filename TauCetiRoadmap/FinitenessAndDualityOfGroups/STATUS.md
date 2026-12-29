<!--tauceti-status:v1 {"roadmap":"FinitenessAndDualityOfGroups","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1(c) Ext colimit criterion, 1.5 group criterion, FP vs FL via stably free, 1.7 extensions and products, 1.8(a)-(b) amalgams and HNN","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aef85137c0a07d20339478bde9147c84362df678b60a5c4e5263c92970b4be79","roadmap":"FinitenessAndDualityOfGroups","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: FinitenessAndDualityOfGroups

This file documents the status of the FinitenessAndDualityOfGroups roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on the finiteness types of groups, is mostly done. Proved so far: the definitions and implications, change of coefficients, the low-degree results including finitely presented ⇒ FP_2, finite-index stability, free groups of finite rank, and parts (a) and (b) of Brown's colimit criterion. The Ext-level criterion and its group version, extensions, products and amalgams are still open. Layers 2–9 have not begun.

### Named results

- **Finitely presented groups are of type FP_2** — over every commutative ring, read off the cellular classifying-space resolution of a finite presentation ([`isOfTypeFPn_two_of_isFinitelyPresented`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/FinitelyPresented.html#TauCeti.isOfTypeFPn_two_of_isFinitelyPresented)).
- **Finite-index invariance of FP_n** — for H of finite index in G, H is of type FP_n exactly when G is, and types FP and FL pass down to H ([`isOfTypeFPn_subgroup_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/FiniteIndex.html#TauCeti.isOfTypeFPn_subgroup_iff)).
- **Free groups of finite rank are of type FL** — the trivial module has the length-one free resolution sending the s-th basis vector to s − 1 ([`isOfTypeFL_freeGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/FreeGroup.html#TauCeti.isOfTypeFL_freeGroup)).
- **The Bieri–Eckmann characterisation of type FP** — FP is FP_∞ together with finite projective dimension of the trivial module ([`isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFP_iff_isOfTypeFPn_top_and_hasProjectiveDimensionLE)). Alongside it, over a nontrivial ring a group is of type FP_1 exactly when it is [finitely generated](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.isOfTypeFPn_one_iff_fg).
- **Brown's colimit criterion for finite presentation** — a module is finitely presented exactly when Hom out of it commutes with directed colimits ([`finitePresentation_iff_isIso_colimit_post_preadditiveCoyoneda`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FinitePresentation/Directed.html#ModuleCat.finitePresentation_iff_isIso_colimit_post_preadditiveCoyoneda)). This is 1.1(b); the finite-generation case (a) is proved too.

### Notable definitions and infrastructure

- **The finiteness types** [`IsOfTypeFPn`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFPn), [`IsOfTypeFP`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFP) and [`IsOfTypeFL`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.html#TauCeti.IsOfTypeFL) are pseudocoherence, finite projective dimension and finite free resolution of the trivial module. Module-level base change and descent therefore transfer to groups directly, which is how [change of coefficients](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/FinitenessConditions/BaseChange.html#TauCeti.IsOfTypeFPn.baseChange) along any R → R′ was obtained.
- **Fox calculus** — the [Fox derivatives](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/FoxDerivative.html#MonoidAlgebra.foxDerivative) on the group ring of a free group, with the fundamental formula and a [basis of the augmentation ideal by the elements s − 1](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/FoxDerivative.html#MonoidAlgebra.basisKerAugmentationFreeGroup). They are what proves exactness of the free-group resolution.
- **The based cellular chain complex over the group ring**, whose terms are [finitely generated free in the dimensions with finitely many cells](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/Covering.html#TauCeti.finite_cellularChainComplexRep_X). It turns finite skeleta of a classifying space into finiteness types.

### Roadmap coverage

Layer 1 is partial. Done:

- 1.1(a) and (b);
- 1.2, except the comparison of FP with FL through stably free top terms;
- 1.3 in full, both the implications and change of coefficients;
- 1.4 in full;
- 1.6 in full;
- 1.8(c).

Still open are 1.1(c), 1.5, 1.7 (extensions and products) and 1.8(a)–(b) (amalgams and HNN extensions). Layers 2–9 are untouched. The index has no cohomological or homological dimension of discrete groups; the cohomological dimension it does have is for profinite groups. It also has no geometric dimension, duality groups, group Euler characteristics, Swan's theorem or Farrell cohomology. The Hattori–Stallings trace and complete resolutions of totally acyclic complexes are present as infrastructure for Layers 7 and 9.

## The frontier

- **The Ext-level colimit criterion (1.1(c))**: this characterises n-pseudocoherence through directed colimits of Ext. What remains is the induction along the kernel of a free cover, using the long exact Ext sequence. The group criterion 1.5 then follows through the identification of group cohomology with Ext. 1.5(d)–(e), the product form, is a separate Tor argument.
- **Products and extensions (1.7)**: the product case (b) needs only the tensor product of resolutions over R and is independent of 1.5. The extension case (a) needs 1.5(c) and the Hochschild–Serre spectral sequence.
- **Amalgams and HNN extensions (1.8(a)–(b))**: the cokernel and product lemmas for pseudocoherence are present ([`IsPseudoCoherentOver.cokernel`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/PseudoCoherent/TwoOutOfThree.html#TauCeti.Huber.IsPseudoCoherentOver.cokernel)). What is missing is the Bass–Serre exact sequences of permutation modules and induction along R[A] → R[G].
- **FP versus FL (1.2)**: show that an FP group is of type FL exactly when the top term of a finite resolution is stably free, by padding with free summands and the generalised Schanuel lemma.
- **Cohomological dimension (Layer 2) and the Hattori–Stallings rank (Layer 7)**: neither has started. Layer 7 does not depend on Layers 2–6, and it starts from the [Hattori–Stallings trace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Trace/GroupRing/Basic.html#LinearMap.hattoriStallingsGroupTrace), which is present.
