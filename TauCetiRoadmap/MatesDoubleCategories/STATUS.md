<!--tauceti-status:v1 {"roadmap":"MatesDoubleCategories","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"M1","remaining":"M1.4: the Delta_top-op to Delta_bot duality and the four walking-adjunction hom-category isomorphisms with simplex models","state":"partial"},{"id":"M2","state":"done"},{"id":"M3","state":"done"},{"id":"M4","remaining":"identify extraction of the represented mates isomorphism with the ordinary Kelly-Street isomorphism; compatibility with expansion/extraction","state":"partial"}],"readme_sha":"f6e527de65b3cc468d3ef8726cfa96c5e7742886bdaa93ae60aad111db8a6f2a","roadmap":"MatesDoubleCategories","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: MatesDoubleCategories

This file documents the status of the MatesDoubleCategories roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved: mates give a represented double isomorphism between left- and right-adjoint squares in an arbitrary bicategory. The strict comparison M2 is complete. Two pieces remain open. The walking adjunction lacks its simplex models of the four hom-categories, and the strict Kelly–Street isomorphism has not been tied to the general theorem through extraction.

### Named results

- **The mates double isomorphism** — for any bicategory, taking mates on every path boundary is a strict double isomorphism from L(K) to R(K) with strict two-sided inverse, the identity on objects and generators ([`matesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Right/Basic.html#TauCeti.Bicategory.matesDoubleIso)). It also preserves the chosen horizontal and vertical composites and their comparison cells ([`representedMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Representation.html#TauCeti.Bicategory.representedMatesDoubleIso)).
- **The Kelly–Street isomorphism** — in a strict bicategory, mates give a strict double isomorphism between the ordinary double categories of left- and right-adjoint squares ([`ordinaryMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Ordinary.html#TauCeti.Bicategory.ordinaryMatesDoubleIso)). In `Cat` it acts by the ordinary mate ([`toNatTrans_mates_map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Cat.html#TauCeti.Bicategory.rightAdjointDoubleCategory.toNatTrans_mates_map)).
- **Expansion and extraction are inverse** — extracting squares from the expansion of a strict double category recovers it up to double isomorphism ([`extractExpandIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Comparison.html#TauCeti.StrictDoubleCategory.extractExpandIso)). Expanding what was extracted from a represented implicit double category with strict derived bicategories recovers it as well ([`expandExtractIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Extraction.html#TauCeti.ImplicitDoubleCategory.Representation.expandExtractIso)). Both are natural in functors.
- **Universal property of the walking adjunction** — strict 2-functors out of the Schanuel–Street walking adjunction correspond to functors on its free paths together with a fully specified adjunction ([`liftEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Universal.html#TauCeti.WalkingAdjunction.liftEquiv)).
- **The cut duality** — the opposite of the augmented simplex category is isomorphic to the category of endpoint-preserving maps, extending the Gabriel–Zisman functor to the empty ordinal ([`cutIsoCat`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/CutDuality.html#TauCeti.AugmentedSimplexCategory.cutIsoCat)).

### Notable definitions and infrastructure

- **Represented implicit double categories** ([`ImplicitDoubleCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory), [`Representation`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory.Representation)) — path-boundary cells with chosen composites, from which horizontal and vertical bicategories are derived with their coherence proved, not assumed. This is the presentation in which weak double structures become strict.
- **The 2-cell dual of a bicategory** ([`Co`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Co.html#TauCeti.Bicategory.Co)) — reverses every hom-category and transfers strictness. It lets the vertical globular cells of L(K) and R(K) be compared with Mathlib's bicategory of adjunctions.
- **Coherent path evaluation** ([`Paths`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Path/Strict.html#TauCeti.Bicategory.Paths)) — the strict path 2-category over any bicategory, with genuine 2-cells and rebracketing comparisons. It is what makes the cell types of L(K) and R(K) well defined.

### Roadmap coverage

M2 and M3 are done. M2 has expansion, extraction, both comparison isomorphisms with naturality, the quintet example and the free-bicategory strictness check. M3 has path evaluation, L(K), R(K), the 2-cell dual, the identity-adjunction mate formula and the represented mates isomorphism. M1 is partial: M1.1–M1.3 are in place, and so are M1.4's universal property, endpoint subcategories, generation result and cut duality. The duality Δ_topᵒᵖ ≅ Δ_bot and the four hom-category isomorphisms with their horizontal-composition formulas are missing. M4 is partial: strictness of both structures, the ordinary Kelly–Street isomorphism and the `Cat` consistency test are proved. That isomorphism is built directly from quintets, however, and is not yet shown to be extraction applied to M3's isomorphism.

## The frontier

- **Kelly–Street as a specialization of M3** — show that extracting the represented mates isomorphism gives the ordinary one, and prove its compatibility with the expansion/extraction comparisons. All ingredients are already proved.
- **Hom-categories of the walking adjunction** — the isomorphisms of hom(+,+), hom(−,−), hom(−,+) and hom(+,−) with Δ₊, Δ₊ᵒᵖ, Δ_top and Δ_bot, with explicit inverses. Needs compatibility with vertical composition and all eight horizontal composition functors, plus the unit/counit checks. The generation theorem already supplies the normal-form half.
- **Top/bottom duality** — Δ_topᵒᵖ ≅ Δ_bot via adjoints of the endpoint-preserving order maps. Needed for the off-diagonal hom-category formulas.
