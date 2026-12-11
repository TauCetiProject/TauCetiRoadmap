<!--tauceti-status:v1 {"roadmap":"MatesDoubleCategories","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"M1","state":"done"},{"id":"M2","state":"done"},{"id":"M3","state":"done"},{"id":"M4","state":"done"}],"readme_sha":"f6e527de65b3cc468d3ef8726cfa96c5e7742886bdaa93ae60aad111db8a6f2a","roadmap":"MatesDoubleCategories","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: MatesDoubleCategories

This file documents the status of the MatesDoubleCategories roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved, and all four layers are done. In any bicategory, mates give a represented double isomorphism between left- and right-adjoint squares. In the strict case this is the Kelly–Street isomorphism, reached through both extraction and expansion. The walking adjunction has its universal property, its simplex models and now its normal form. The remaining work is API detail and an audit of individual README checks, which the truncated facts have not allowed.

### Named results

- **The mates double isomorphism**: for any bicategory, taking mates on every path boundary gives a strict double isomorphism from L(K) to R(K) ([`matesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Right/Basic.html#TauCeti.Bicategory.matesDoubleIso)). The isomorphism also preserves the chosen composites and comparison cells ([`representedMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Representation.html#TauCeti.Bicategory.representedMatesDoubleIso)), and its inverse is the original inverse mate on every path boundary ([`representedMatesDoubleIso_inv_map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Representation.html#TauCeti.Bicategory.representedMatesDoubleIso_inv_map)).
- **The Kelly–Street isomorphism as a specialization**: in a strict bicategory, extracting the represented mates isomorphism gives exactly the ordinary isomorphism of adjoint-square double categories ([`extract_mates_trans_extractOrdinaryIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Comparison.html#TauCeti.Bicategory.extract_mates_trans_extractOrdinaryIso)). On the expansion side, the represented mates isomorphism commutes with the expanded ordinary comparisons ([`representedMates_trans_expandOrdinaryIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Expansion.html#TauCeti.Bicategory.representedMates_trans_expandOrdinaryIso)). Both are equalities of full double isomorphisms.
- **The universal property of the walking adjunction**: specified adjunctions in a strict 2-category correspond to strict 2-functors out of the walking adjunction ([`adjunctionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Universal.html#TauCeti.WalkingAdjunction.adjunctionEquiv)). For an arbitrary bicategory, they correspond to generator-preserving functors into its path presentation ([`pathsAdjunctionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Represented.html#TauCeti.WalkingAdjunction.pathsAdjunctionEquiv)).
- **Simplex models of the walking adjunction**: the four hom-categories are strictly isomorphic to Δ₊, Δ₊ᵒᵖ (also Δ_∂), Δ_top and Δ_bot ([`botSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Simplex/Bot.html#TauCeti.WalkingAdjunction.botSimplexIso), [`intervalSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/MinusSimplex/Interval.html#TauCeti.WalkingAdjunction.intervalSimplexIso)). Each of the eight horizontal composites is realized by a simplicial operation with its factors reversed.
- **The walking adjunction's normal form**: every 2-cell factors as whiskered counit deletions followed by whiskered unit insertions, and that factorization [is unique](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/NormalForm.html#TauCeti.WalkingAdjunction.normalForm_unique). This shows the hom descriptions have exactly the stipulated relations.

### Notable definitions and infrastructure

- **Represented implicit double categories** ([`ImplicitDoubleCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory)): cells sit on path boundaries, and composites are chosen. This is what makes the weak mates structure a strict isomorphism, and it also covers non-representable cases such as the walking adjunction.
- **The 2-cell dual of a bicategory** ([`Co`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Co.html#TauCeti.Bicategory.Co)): it identifies the vertical globular cells of L(K) and R(K) with reversed conjugate pairs.
- **The path presentation of a bicategory**: evaluation is [fully faithful on 2-cells](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Globular/Path/Basic.html#TauCeti.Bicategory.Paths.fullyFaithfulPathEvaluation), and specified adjunctions transfer between B and its [path bicategory](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Globular/Path/Adjunction.html#TauCeti.Bicategory.Paths.pathAdjunctionEquiv). This lets results about strict path 2-categories be read back in an arbitrary bicategory.

### Roadmap coverage

All four layers are done. M1 has strict and implicit double categories, implicit 2-categories with adjunction transfer, and the walking adjunction with its universal property, simplex models, horizontal composites, worked example and now its normal-form result. M2's expansion and extraction are mutually inverse up to natural double isomorphism. M3's mates isomorphism is in, now with its inverse formulas and preservation of the path-concatenation comparisons. M4 recovers Kelly–Street through both extraction and expansion and includes the concrete `Cat` computation.

## The frontier

- **A check-by-check audit**: no README milestone is visibly open. The facts for recent windows are truncated, though, so this record has not matched each listed check to a specific declaration. An example is M4's strictness checks on parenthesized composite adjunctions. Confirming that coverage is the natural closing step.
- **Pseudofunctorial universal property**: for a non-strict bicategory, the walking adjunction's universal property is stated through the strict path presentation, not as pseudofunctors into the bicategory itself. The README does not ask for more, so this is optional.
