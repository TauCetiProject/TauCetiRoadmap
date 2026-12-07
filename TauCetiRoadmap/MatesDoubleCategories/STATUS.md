<!--tauceti-status:v1 {"roadmap":"MatesDoubleCategories","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"M1","remaining":"M1.4: horizontal composite hom(-,+) x hom(+,-) -\u003e hom(-,-), full two-variable forms of the other mixed composites, and the assembled walking-adjunction example","state":"partial"},{"id":"M2","state":"done"},{"id":"M3","state":"done"},{"id":"M4","remaining":"compatibility of the strict mates isomorphism with expansion; the extraction side is proved","state":"partial"}],"readme_sha":"f6e527de65b3cc468d3ef8726cfa96c5e7742886bdaa93ae60aad111db8a6f2a","roadmap":"MatesDoubleCategories","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: MatesDoubleCategories

This file documents the status of the MatesDoubleCategories roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved: in an arbitrary bicategory, mates give a represented double isomorphism between left- and right-adjoint squares. The strict Kelly–Street isomorphism is now identified with what extraction makes of it. M2 and M3 are complete. What remains is in M1.4, where the walking adjunction's hom-categories now have their simplex models but not every horizontal-composition formula, plus one compatibility statement in M4.

### Named results

- **The mates double isomorphism**: for any bicategory, taking mates on every path boundary is a strict double isomorphism from L(K) to R(K) ([`matesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Right/Basic.html#TauCeti.Bicategory.matesDoubleIso)). It also preserves the chosen composites and their comparison cells ([`representedMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Representation.html#TauCeti.Bicategory.representedMatesDoubleIso)).
- **The Kelly–Street isomorphism as a specialization**: in a strict bicategory, extracting the represented mates isomorphism gives exactly the ordinary isomorphism of adjoint-square double categories, as an equality of strict double isomorphisms ([`extract_mates_trans_extractOrdinaryIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Comparison.html#TauCeti.Bicategory.extract_mates_trans_extractOrdinaryIso), [`ordinaryMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Ordinary.html#TauCeti.Bicategory.ordinaryMatesDoubleIso)). Its square map is the bicategorical mate equivalence.
- **Expansion and extraction are inverse**: going from a strict double category to its expansion and back recovers it up to double isomorphism. The same holds in the other direction for represented implicit double categories with strict derived bicategories. Both comparisons are natural in functors ([`extractExpandIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Comparison.html#TauCeti.StrictDoubleCategory.extractExpandIso), [`expandExtractIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Extraction.html#TauCeti.ImplicitDoubleCategory.Representation.expandExtractIso)).
- **Simplex models of the walking adjunction**: the mixed hom-categories hom(+,−) and hom(−,+) are strictly isomorphic to Δ_bot and Δ_top. Their inverses are the concrete ordinal interpretations ([`botSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Simplex/Bot.html#TauCeti.WalkingAdjunction.botSimplexIso), [`topSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Simplex/Top.html#TauCeti.WalkingAdjunction.topSimplexIso)). The endo-hom-categories are realized by Δ₊ and Δ₊ᵒᵖ (TauCeti#53646).
- **The two finite-ordinal dualities**: the cut duality Δ₊ᵒᵖ ≅ Δ_∂ ([`cutIsoCat`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/CutDuality.html#TauCeti.AugmentedSimplexCategory.cutIsoCat)) and the top/bottom duality Δ_topᵒᵖ ≅ Δ_bot, the latter built from adjoint order maps ([`topBotIsoCat`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/TopBotDuality.html#TauCeti.SimplexCategory.topBotIsoCat)).

### Notable definitions and infrastructure

- **Represented implicit double categories** ([`ImplicitDoubleCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory), [`Representation`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory.Representation)): path-boundary cells with chosen composites, whose derived bicategories have their coherence proved, not assumed. This is the presentation in which the weak mates structure becomes a strict isomorphism.
- **The 2-cell dual of a bicategory** ([`Co`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Co.html#TauCeti.Bicategory.Co)): reverses hom-categories and transfers strictness. It lets the vertical globular cells of L(K) and R(K) be identified with reversed conjugate pairs of adjunctions.
- **Kleisli presentations from adjunctions** ([`kleisliIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/KleisliComparison.html#CategoryTheory.Adjunction.kleisliIso)): if a left adjoint is bijective on objects, its target is strictly isomorphic to the Kleisli category of the induced monad. This is how hom(+,−) and Δ_bot are both shown to be the Kleisli category of adjoining a bottom vertex.

### Roadmap coverage

M2 and M3 are done. M4 is done except for one item: extraction is proved compatible with the mates isomorphism, but no separate statement records the expansion side of the compatibility the README asks for. M1.1–M1.3 are done. M1.4 has the following:

- the universal property, the endpoint subcategories and the generation result;
- both dualities and all four hom-category models;
- horizontal-composition formulas for most composites.

M1 is therefore partial. As far as this record shows, the composite hom(−,+) × hom(+,−) → hom(−,−) has no formula. Two other mixed composites, into hom(+,+) and into hom(+,−), are described only through objects and whiskerings, not as full two-variable functors. This window's declaration record is truncated, so some of this may already exist.

## The frontier

- **The last horizontal composite**: describe hom(−,+) × hom(+,−) → hom(−,−) in Δ₊ᵒᵖ, presumably via the cut duality. The [disjoint bottom/top ordinal sum](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/EndpointPreserving/DisjointSum.html#TauCeti.SimplexCategory.botTopOrdinalSum) into Δ_∂ is already in place for this.
- **Two-variable forms of the mixed composites**: upgrade the whiskering formulas for the composites into hom(+,+) and hom(+,−) to statements about the full horizontal-composition functor, as was done for the other cases.
- **Expansion compatibility in M4**: state that the strict mates isomorphism is compatible with M2's expansion comparison, alongside the extraction result already proved.
- **The walking-adjunction example**: collect the README's checks into one worked example computing all four hom-categories. These include the unit as ∅ → [0], the whiskered units as the two maps [0] → [1], and non-representability.
