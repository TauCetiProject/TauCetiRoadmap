<!--tauceti-status:v1 {"roadmap":"Forcing","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the witness principle for unbounded quantifiers (item 5), from the Collection bound on candidate names","state":"partial"},{"id":"Layer 7","remaining":"ccc and κ-cc preservation of cardinals and cofinalities; material no-new-sequences over a ZFC ground","state":"partial"},{"id":"Layer 8","remaining":"ground-internal ccc of Fn(I, 2), Cohen real and not-CH, collapse inside a ground, measure algebra and random forcing","state":"partial"},{"id":"Layer 9","remaining":"quotient forcing for complete embeddings in an extension, two-step iteration, M[G*H] = M[G][H], two-step ccc","state":"partial"}],"readme_sha":"c7f1ba1545260e11dc521117d19375c74b24f782122fd8913424e22700bbb1bc","roadmap":"Forcing","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: Forcing

This file documents the status of the Forcing roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–5 are done. This includes the forcing theorem and preservation of ZFC for filters generic over a transitive ground. The Boolean comparison lacks only the witness principle for unbounded quantifiers. Cardinal preservation, Cohen and random forcing inside a ground, and two-step iteration have not begun.

### Named results

- **Preservation of ZFC** — for a preorder coded in a transitive model M of ZF satisfying Choice and a filter G generic over M, the extension M[G] is a model of ZFC ([`CodedPreorder.model_zfc_extension`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/ZFC.html#TauCeti.Forcing.CodedPreorder.model_zfc_extension)). Without Choice in M it is a [model of ZF](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/ZFC.html#TauCeti.Forcing.CodedPreorder.model_zf_extension).
- **The truth lemma for ground-generic filters** — a formula holds in M[G] exactly when some condition in G forces it ([`CodedPreorder.realize_toExtension_iff_exists_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Truth.html#TauCeti.Forcing.CodedPreorder.realize_toExtension_iff_exists_forces)).
- **Definability of forcing** — for each bounded formula of set theory, forcing over the ground names is definable over the ground ([`CodedPreorder.definable_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Forces.html#TauCeti.Forcing.CodedPreorder.definable_forces)).
- **Forcing is the Boolean value** — p forces φ exactly when the image of p in the completion lies below the Boolean value of φ over the relabelled names ([`CompletionMap.forces_iff_le_truth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Completion.html#TauCeti.Forcing.CompletionMap.forces_iff_le_truth)).
- **The product lemma over a ground** — a product filter is generic over M exactly when its first factor G is generic over M and its second meets every dense set lying in M[G] ([`CodedPreorder.isGeneric_map_prodOrderIso_prod_iff`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Prod.html#TauCeti.Forcing.CodedPreorder.isGeneric_map_prodOrderIso_prod_iff)).

### Notable definitions and infrastructure

- **The canonical ground-name domain** ([`CodedPreorder.groundNames`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.groundNames)) consists of the names decoded from name codes in M. Its quantifiers reduce to quantifiers over codes in M, which is what makes forcing definable. The same reduction lets Collection in M [bound the candidate names](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Replacement.html#TauCeti.Forcing.CodedPreorder.exists_mem_forall_forces_exists_mem) for Replacement.
- **The ground-internal Boolean value** ([`CodedPreorder.internalTruth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.internalTruth)) of a formula is the regular cut of the conditions forcing it, as an element of RO(P)^M. It [equals the external Boolean value](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/InternalTruth.html#TauCeti.Forcing.CodedPreorder.coe_internalTruth), so the material and Boolean branches meet without assuming external completeness.
- **The approximation lemma under a chain condition in the ground** ([`IsChainCondition.exists_mem_superset_subset_prod_not_isInjFunc`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Approximation.html#TauCeti.Forcing.CodedPreorder.IsChainCondition.exists_mem_superset_subset_prod_not_isInjFunc)) covers a function in M[G] between ground sets by a ground relation, none of whose sections receives an injection of κ in M.

### Roadmap coverage

- **Done:** Layers 0–5.
- **Layer 6** is done except at the end of item 5. The [witness principle](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Mixing.html#TauCeti.Forcing.CodedPreorder.exists_forall_forces_of_forall_exists_mem) covers quantifiers bounded by a ground set of name codes or by a ground name. The Collection bound on candidate names now exists, but no witness principle for unbounded quantifiers is stated.
- **Layer 7** has the order-level items: deciding antichains, Boolean distributivity and no new short sequences, equivariance, and homogeneous decision. It also has value covers and the approximation lemma under a κ-chain condition in the ground. Preservation of cardinals and cofinalities under ccc and κ-cc is missing, and so is material no-new-sequences over a ZFC ground.
- **Layer 8** has external Knaster and weak homogeneity for finite partial functions, external `<κ`-closed collapse conditions with generic surjections, and finite partial functions coded in a ground. Still missing are ccc of Fn(I, 2) inside the ground, the Cohen real and failure of CH, collapse inside a ground, and random forcing.
- **Layer 9** has order-level products, projections, complete embeddings and Knaster productivity. Over a ground it has the product lemma in both directions, and for projections coded in M it has generic images and the [quotient lemma](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Projection.html#TauCeti.Forcing.CodedPreorder.isGeneric_map_subtype_of_isProjection). Still missing are quotient forcing for complete Boolean embeddings in an extension, two-step iteration, M[G*H] = M[G][H], and two-step ccc.

## The frontier

- **ccc preserves cardinals** (Layer 7, item 2): the approximation lemma, preservation of ZFC and the ground's [ℵ₁](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Countable.html#ZFSet.IsTransitive.exists_mem_isOrdinal_forall_not_isInjFunc_omega0), with uncountable cofinality there, are in place. The preservation theorem for ground cardinals and cofinalities is not, nor is its κ-cc form.
- **Cohen forcing inside a ground** (Layer 8): this needs `M ⊨ "Fn(I, 2) is ccc"`, by a Δ-system argument run inside M, and then that the generic real is not in M. Failure of CH for countable grounds also needs cardinal preservation.
- **Two-step iteration** (Layer 9, items 3–5): build P * Q̇ from a ground name for a forcing with a weakest condition, collecting names into an actual ground set. Then prove the factorization and M[G*H] = M[G][H]. Its inputs, the product and quotient lemmas over a ground, have landed.
- **The unbounded witness principle** (Layer 6, item 5): combine the Collection bound on candidate names with the bounded witness principle over a ZFC ground.
- **Random forcing** (Layer 8): no forcing-side measure algebra, ground adapter for Borel codes, or random real has landed.
