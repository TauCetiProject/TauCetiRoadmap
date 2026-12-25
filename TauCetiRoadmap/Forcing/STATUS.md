<!--tauceti-status:v1 {"roadmap":"Forcing","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Replacement (item 4) and packaging the axioms as preservation of the ZFC theory","state":"partial"},{"id":"Layer 6","remaining":"the witness principle for quantifiers not bounded by a ground set of name codes (item 5)","state":"partial"},{"id":"Layer 7","remaining":"ccc and κ-cc preservation of cardinals and cofinalities; material no-new-sequences over a ZFC ground","state":"partial"},{"id":"Layer 8","remaining":"ground-internal ccc of Fn(I, 2), Cohen real and not-CH, collapse inside a ground, measure algebra and random forcing","state":"partial"},{"id":"Layer 9","remaining":"second factor generic over M[G] from product genericity, quotient forcing in an extension, two-step iteration, M[G*H] = M[G][H], two-step ccc","state":"partial"}],"readme_sha":"03f464d0f2312d8922d2465d687dc837da2b31cf409356e4537c6f8be4d0557a","roadmap":"Forcing","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: Forcing

This file documents the status of the Forcing roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–4 are done. The forcing theorem holds for filters generic over a transitive ZF ground, and the extension satisfies every ZFC axiom except Replacement. The Boolean comparison lacks only the unbounded witness principle. Several things have not begun: cardinal preservation, Cohen and random forcing inside a ground, and two-step iteration.

### Named results

- **The truth lemma for ground-generic filters**: over a transitive model M of ZF and a filter G generic over M, a formula holds in M[G] exactly when some condition in G forces it ([`CodedPreorder.realize_toExtension_iff_exists_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Truth.html#TauCeti.Forcing.CodedPreorder.realize_toExtension_iff_exists_forces)). Over a countable ground, this makes forcing [the same as truth in every generic extension](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Truth.html#TauCeti.Forcing.CodedPreorder.forces_iff_forall_realize_toExtension).
- **Definability of forcing**: for each bounded formula of set theory, forcing over the ground names is definable over the ground ([`CodedPreorder.definable_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Forces.html#TauCeti.Forcing.CodedPreorder.definable_forces)).
- **Choice in the generic extension**: if a transitive ZF ground satisfies Choice, so does M[G] for every ground-generic G ([`CodedPreorder.realize_choice_extension`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Choice.html#TauCeti.Forcing.CodedPreorder.realize_choice_extension)). It joins [Power Set](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/PowerSet.html#TauCeti.Forcing.CodedPreorder.realize_powerSet_extension), Separation and the easier axioms.
- **Forcing is the Boolean value**: p forces φ exactly when the image of p in the completion lies below the Boolean value of φ over the relabelled names ([`CompletionMap.forces_iff_le_truth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Completion.html#TauCeti.Forcing.CompletionMap.forces_iff_le_truth)).
- **The product lemma over a ground**: if G is generic over M and H meets every dense set lying in M[G], the product filter is generic over M ([`CodedPreorder.isGeneric_map_prodOrderIso_prod`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Prod.html#TauCeti.Forcing.CodedPreorder.isGeneric_map_prodOrderIso_prod)).

### Notable definitions and infrastructure

- **The canonical ground-name domain** ([`CodedPreorder.groundNames`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.groundNames)) consists of the names decoded from name codes in the ground. Its quantifiers reduce to quantifiers over codes in M, which is what makes forcing definable.
- **The ground-internal Boolean value** ([`CodedPreorder.internalTruth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.internalTruth)) of a formula is the regular cut of the conditions that force it, as an element of RO(P)^M. Inside RO(P) it [equals the external Boolean value](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.coe_internalTruth). This lets the material and Boolean branches meet without assuming external completeness.
- **The approximation lemma under a chain condition in the ground** ([`IsChainCondition.exists_mem_superset_subset_prod_not_isInjFunc`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Approximation.html#TauCeti.Forcing.CodedPreorder.IsChainCondition.exists_mem_superset_subset_prod_not_isInjFunc)): a partial function in M[G] between ground sets is covered by a ground relation, none of whose sections receives an injection of κ in M. This is the step that cardinal preservation consumes.

### Roadmap coverage

- **Done:** Layers 0–4.
- **Layer 5** is partial. Every ZF axiom except Replacement holds in the extension, and Choice does too over a ground with Choice. Replacement, and packaging the axioms as a model of the concrete ZFC theory, remain.
- **Layer 6** is done except at the end of item 5. A [mixing lemma](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Mixing.html#TauCeti.Forcing.CodedPreorder.forcesEq_decodeName_mixCode) for ground-coded names and a [witness principle](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Mixing.html#TauCeti.Forcing.CodedPreorder.exists_forall_forces_of_forall_exists_mem) have landed. The witness principle covers quantifiers bounded by a ground set of name codes, or by a ground name. No unbounded form, with witnesses bounded by Collection, is stated.
- **Layer 7** has the order-level items, deciding antichains, equivariance and homogeneous decision. It also has the cover of possible values and the approximation lemma under a κ-chain condition stated in the ground. Cardinal and cofinality preservation and material no-new-sequences are missing.
- **Layer 8** has external Cohen and collapse results and finite partial functions coded in a ground. Still missing are ccc of Fn(I, 2) inside the ground, the Cohen real and failure of CH, collapse inside a ground, and random forcing.
- **Layer 9** has order-level products, projections, complete embeddings and the quotient lemma, along with productivity of Knaster. Over a ground it has the coded product and one direction of the product lemma. Genericity of the second factor over M[G], quotient forcing in an extension, and two-step iteration remain.

## The frontier

- **Replacement in the extension** (Layer 5, item 4): collect a ground set of candidate names for a forced functional relation and build the image name. With it the ZFC packaging closes, since Choice is in.
- **ccc preserves cardinals** (Layer 7, item 2): the approximation lemma and the ground-generic truth lemma are in place. The preservation theorem for ground cardinals and cofinalities is not.
- **The converse product lemma** (Layer 9, item 1): from product genericity, derive that the second coordinate is generic over M[G], not just over M. Quotient forcing in an extension and the two-step iteration follow it.
- **Cohen forcing inside a ground** (Layer 8): this needs `M ⊨ "Fn(I, 2) is ccc"`, by the Δ-system argument run inside M, and then that the generic real is not in M. Failure of CH for countable grounds also needs Replacement and the cardinal-preservation theorem.
- **Random forcing** (Layer 8): no forcing-side measure algebra, ground adapter for Borel codes, or random real has landed.
