<!--tauceti-status:v1 {"roadmap":"Forcing","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Replacement (item 4), Choice, and packaging the axioms as preservation of the ZFC theory","state":"partial"},{"id":"Layer 6","remaining":"internal mixing and witness principles for the ground-internal Boolean values (item 5)","state":"partial"},{"id":"Layer 7","remaining":"ccc and κ-cc preservation of cardinals and cofinalities; material no-new-sequences over a ZFC ground","state":"partial"},{"id":"Layer 8","remaining":"ground-internal ccc of Fn(I, 2), Cohen real and not-CH, collapse inside a ground, measure algebra and random forcing","state":"partial"},{"id":"Layer 9","remaining":"genericity over the first extension, quotient forcing in an extension, two-step iteration, M[G*H] = M[G][H], two-step ccc","state":"partial"}],"readme_sha":"03f464d0f2312d8922d2465d687dc837da2b31cf409356e4537c6f8be4d0557a","roadmap":"Forcing","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: Forcing

This file documents the status of the Forcing roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–4 are done. The forcing theorem now holds for filters generic over a transitive ZF ground, and the extension satisfies every ZF axiom except Replacement. Choice is also still missing. The Boolean comparison lacks only internal mixing. Cardinal preservation, Cohen and random forcing inside a ground, and two-step iteration have not begun.

### Named results

- **The truth lemma for ground-generic filters**: over a transitive model M of ZF and a filter G generic over M, a formula holds in M[G] exactly when some condition in G forces it ([`CodedPreorder.realize_toExtension_iff_exists_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Truth.html#TauCeti.Forcing.CodedPreorder.realize_toExtension_iff_exists_forces)). Over a countable ground, this makes forcing [the same as truth in every generic extension](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Truth.html#TauCeti.Forcing.CodedPreorder.forces_iff_forall_realize_toExtension).
- **Definability of forcing**: for each bounded formula of set theory, forcing over the ground names is definable over the ground ([`CodedPreorder.definable_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Forces.html#TauCeti.Forcing.CodedPreorder.definable_forces)). It is a per-formula schema, as the roadmap asks.
- **Forcing is the Boolean value**: p forces φ exactly when the image of p in the completion lies below the Boolean value of φ over the relabelled names ([`CompletionMap.forces_iff_le_truth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Completion.html#TauCeti.Forcing.CompletionMap.forces_iff_le_truth)).
- **Power Set in the generic extension**: a family of subset names, bounded in the ground, shows that M[G] satisfies Power Set ([`CodedPreorder.realize_powerSet_extension`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/PowerSet.html#TauCeti.Forcing.CodedPreorder.realize_powerSet_extension)). [Separation](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Separation.html#TauCeti.Forcing.CodedPreorder.realize_separation_extension) holds there too.
- **Łoś's theorem for the Boolean-valued universe**: for a full domain of names and an ultrafilter, the quotient satisfies a formula exactly when the formula's Boolean value lies in the ultrafilter ([`FilterQuotient.realize_mk_iff_truth_mem`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/BName/FilterQuotient.html#TauCeti.Forcing.BName.FilterQuotient.realize_mk_iff_truth_mem)).

### Notable definitions and infrastructure

- **The canonical ground-name domain** ([`CodedPreorder.groundNames`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.groundNames)) consists of the names decoded from name codes in the ground. Its quantifiers reduce to quantifiers over codes in M, which is what makes forcing definable.
- **The ground-internal Boolean value** ([`CodedPreorder.internalTruth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.internalTruth)) of a formula is the regular cut of the conditions that force it, as an element of RO(P)^M. Inside RO(P) it [equals the external Boolean value](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.coe_internalTruth), so the material and Boolean branches meet without assuming the decoded internal algebra is externally complete.
- **Projections and complete embeddings** ([`IsProjection`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/Projection.html#TauCeti.Forcing.IsProjection), [`IsCompleteEmbedding`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CompleteEmbedding.html#TauCeti.Forcing.IsCompleteEmbedding)) carry the order-level quotient lemma: a filter is generic along a projection exactly when its image and its restriction to the quotient are generic.

### Roadmap coverage

- **Done:** Layers 0–4. Layer 4 closed with per-formula definability of forcing and the truth lemma for ground-generic filters.
- **Layer 5** is partial. Item 1 is in, with transitivity coming from the [subname-closed form](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Extension.html#TauCeti.Forcing.PName.SubnameClosed.mem_extension_of_mem). Extensionality, Empty Set, Pairing, Union, Infinity, Separation, Power Set and Foundation hold in the extension. Replacement, Choice and their packaging as the ZFC theory remain.
- **Layer 6** is done except for the internal mixing and witness principles of item 5.
- **Layer 7** has the order-level items, deciding antichains, equivariance and homogeneous decision. It also has a cover of possible values under a κ-chain condition stated in the ground. Cardinal preservation and material no-new-sequences are missing.
- **Layer 8** has external Cohen and collapse results and finite partial functions coded in a ground. Everything else is missing: ccc of Fn(I, 2) in the ground, the Cohen real and failure of CH, collapse inside a ground, and random forcing.
- **Layer 9** has product filters and the product lemma, productivity of the Knaster property, projections, complete embeddings and the splitting of Cohen conditions along complementary coordinates, all at the order level.

## The frontier

- **Replacement and Choice in the extension** (Layer 5, items 4 and 6): collect candidate names in the ground for a forced functional relation, then build a ground well-ordering of the names. These close ZFC preservation.
- **ccc preserves cardinals** (Layer 7, item 2): the cover of possible values under a chain condition stated in the ground and the ground-generic truth lemma are in place. The preservation theorem itself is not.
- **Cohen forcing inside a ground** (Layer 8): Fn(I, J) is now coded in M. What remains is `M ⊨ "Fn(I, 2) is ccc"`, which needs a Δ-system lemma run inside M, and then that the generic real is not in M. Failure of CH for countable grounds also needs ZFC preservation and the cardinal-preservation theorem.
- **Genericity over the first extension** (Layer 9, items 1–3): the order-level quotient lemma is in. Material genericity of the second factor over M[G], quotient forcing in an extension, and the two-step iteration have not been stated.
- **Random forcing** (Layer 8): no forcing-side measure algebra, ground adapter for Borel codes, or random real has landed.
