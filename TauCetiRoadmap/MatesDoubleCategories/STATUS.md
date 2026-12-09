<!--tauceti-status:v1 {"roadmap":"MatesDoubleCategories","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"M1","remaining":"the assembled walking-adjunction example with the README's checks (whiskered units as [0] → [1], unit insertions, non-representability)","state":"partial"},{"id":"M2","state":"done"},{"id":"M3","state":"done"},{"id":"M4","remaining":"compatibility of the strict mates isomorphism with expansion; the extraction side is proved","state":"partial"}],"readme_sha":"f6e527de65b3cc468d3ef8726cfa96c5e7742886bdaa93ae60aad111db8a6f2a","roadmap":"MatesDoubleCategories","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: MatesDoubleCategories

This file documents the status of the MatesDoubleCategories roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved. In an arbitrary bicategory, mates give a represented double isomorphism between left- and right-adjoint squares, and the strict Kelly–Street isomorphism is identified with what extraction makes of it. M2 and M3 are complete. The walking adjunction now has simplex models of all four hom-categories and a formula for all eight horizontal composites. Two things remain: the assembled worked example in M1.4, and the expansion side of one compatibility statement in M4.

### Named results

- **The mates double isomorphism**: for any bicategory, taking mates on every path boundary is a strict double isomorphism from L(K) to R(K) ([`matesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Right/Basic.html#TauCeti.Bicategory.matesDoubleIso)). It also preserves the chosen composites and their comparison cells ([`representedMatesDoubleIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Representation.html#TauCeti.Bicategory.representedMatesDoubleIso)).
- **The Kelly–Street isomorphism as a specialization**: in a strict bicategory, extracting the represented mates isomorphism gives exactly the ordinary isomorphism of adjoint-square double categories, as an equality of strict double isomorphisms. Its square map is the bicategorical mate equivalence ([`extract_mates_trans_extractOrdinaryIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Adjunction/Comparison.html#TauCeti.Bicategory.extract_mates_trans_extractOrdinaryIso)).
- **Expansion and extraction are inverse**: each round trip between strict double categories and represented implicit ones with strict derived bicategories returns a double-isomorphic structure. Both comparisons are natural in functors ([`extractExpandIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Comparison.html#TauCeti.StrictDoubleCategory.extractExpandIso), [`expandExtractIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Expansion/Extraction.html#TauCeti.ImplicitDoubleCategory.Representation.expandExtractIso)).
- **Simplex models of the walking adjunction**: the mixed hom-categories are strictly isomorphic to Δ_bot and Δ_top ([`botSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Simplex/Bot.html#TauCeti.WalkingAdjunction.botSimplexIso), [`topSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/Simplex/Top.html#TauCeti.WalkingAdjunction.topSimplexIso)). The endo-hom-categories are realized by Δ₊ and Δ₊ᵒᵖ, and the negative one is also realized by the interval category Δ_∂, with (gf)ⁿ ↦ [n] ([`intervalSimplexIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/MinusSimplex/Interval.html#TauCeti.WalkingAdjunction.intervalSimplexIso)). Each inverse is the concrete ordinal interpretation.
- **Horizontal composition in the simplex models**: each of the eight horizontal composition functors is the realization of a simplicial operation with its factors reversed. That operation is ordinal sum, endpoint gluing, interval gluing, or the disjoint bottom/top ordinal sum. The last of these, for hom(−,+) × hom(+,−) → hom(−,−), arrived most recently ([`botTopOrdinalSum_comp_uncut_comp_minusSimplex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/WalkingAdjunction/MinusSimplex/DisjointSum.html#TauCeti.WalkingAdjunction.botTopOrdinalSum_comp_uncut_comp_minusSimplex), TauCeti#54886).

### Notable definitions and infrastructure

- **Represented implicit double categories** ([`ImplicitDoubleCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DoubleCategory/Implicit/Basic.html#TauCeti.ImplicitDoubleCategory)): cells on path boundaries, with chosen composites. The coherence of their derived bicategories is proved, not assumed. In this presentation the weak mates structure becomes a strict isomorphism.
- **The 2-cell dual of a bicategory** ([`Co`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Co.html#TauCeti.Bicategory.Co)): it reverses hom-categories and transfers strictness. This identifies the vertical globular cells of L(K) and R(K) with reversed conjugate pairs of adjunctions.
- **The two finite-ordinal dualities**: the cut duality Δ₊ᵒᵖ ≅ Δ_∂ ([`cutIsoCat`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/CutDuality.html#TauCeti.AugmentedSimplexCategory.cutIsoCat)) and the top/bottom duality Δ_topᵒᵖ ≅ Δ_bot ([`topBotIsoCat`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/TopBotDuality.html#TauCeti.SimplexCategory.topBotIsoCat)). Cut takes opposite ordinal sum to [interval concatenation](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplexCategory/EndpointPreserving/Monoidal.html#TauCeti.SimplexCategory.EndpointPreserving.tensor_comp_cut). Together the dualities let every mixed composite be written as a gluing of ordinals.

### Roadmap coverage

- **Done:** M2 and M3. In M1, M1.1–M1.3 are done.
- **Mostly done: M1.4.** It has the following:
  - the universal property and generation result;
  - the endpoint subcategories and both dualities;
  - all four hom-category models;
  - formulas for all eight horizontal composites, stated as equalities of two-variable functors.
- **Missing from M1.4:** no single worked example yet collects the README's checks. These are the unit as ∅ → [0], the whiskered units as the two maps [0] → [1], and non-representability. M1 therefore stays partial.
- **Partial: M4.** It is done except for the expansion side of its compatibility statement. Extraction is shown compatible with the mates isomorphism, but no separate statement records the expansion side.

## The frontier

- **The walking-adjunction example**: assemble the README's M1.4 checks into one example. Some pieces exist, such as the counit as the unique map [1] → [0] in Δ_∂ and the empty endopath as [0]. Still unrecorded here:
  - the whiskered units g ◁ η and η ▷ f as the two endpoint-preserving maps [0] → [1];
  - the two unit insertions into (fg)²;
  - recovery of the full adjunction under the universal extension;
  - the proof that the walking adjunction is not representable.
- **Expansion compatibility in M4**: state that the strict mates isomorphism is compatible with M2's expansion comparison, alongside the extraction result already proved.
- **Kelly–Street on an explicit square**: M4's example asks for the strict isomorphism computed on a square and its two pastings. This record does not show it as a standalone example.
