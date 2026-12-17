<!--tauceti-status:v1 {"roadmap":"Forcing","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"formula coding, Force(φ) for compound formulas (atomic case done), the truth lemma for ground-generic filters over the canonical ground names","state":"partial"},{"id":"Layer 5","remaining":"transitivity as a stated theorem, inductive-set name, Separation, Replacement, Power Set, Foundation, Choice","state":"partial"},{"id":"Layer 6","remaining":"item 5: ground-internal truth values and their identification with the external evaluator","state":"partial"},{"id":"Layer 7","remaining":"ccc and κ-cc preservation of cardinals and cofinalities; material no-new-sequences over a ZFC ground","state":"partial"},{"id":"Layer 8","remaining":"ground-internal ccc of Fn(I, 2), Cohen extension and not-CH, collapse inside a ground, the measure algebra and random forcing","state":"partial"},{"id":"Layer 9","remaining":"genericity over the first extension, projections, two-step iteration, M[G*H] = M[G][H], two-step ccc preservation","state":"partial"}],"readme_sha":"d2b34eae119542412bf8abd4195cd2fa6237cef763bb4958ffea40eb556fe571","roadmap":"Forcing","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: Forcing

This file documents the status of the Forcing roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done: the order kernel, finite conditions, the Boolean completion and the Boolean-valued universe. Formula forcing, its truth lemma for filters meeting stated tests, and the comparison with Boolean values are in. The material extension over a transitive ZF ground contains the ground and the generic filter and has the ground's ordinals. Definability of forcing covers atomic formulas only, so the ground-generic truth lemma and ZFC in the extension are still open.

### Named results

- **The truth lemma** — for a subname-closed family of poset names and a filter meeting a formula's truth tests, the formula holds in the extension by valuation exactly when some condition in the filter forces it ([`PName.realize_toExtension_iff_exists_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Extension.html#TauCeti.Forcing.PName.realize_toExtension_iff_exists_forces)).
- **Forcing is the Boolean value** — p forces φ exactly when the image of p in the completion lies below the Boolean value of φ over the relabelled names ([`CompletionMap.forces_iff_le_truth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Completion.html#TauCeti.Forcing.CompletionMap.forces_iff_le_truth)).
- **Łoś's theorem for the Boolean-valued universe** — for a full domain of names and an ultrafilter, the quotient satisfies a formula exactly when the formula's Boolean value lies in the ultrafilter ([`FilterQuotient.realize_mk_iff_truth_mem`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/BName/FilterQuotient.html#TauCeti.Forcing.BName.FilterQuotient.realize_mk_iff_truth_mem)).
- **The extension has the ordinals of the ground** — over a transitive model of ZF, a von Neumann ordinal is the valuation of a ground name exactly when it lies in the ground ([`CodedPreorder.exists_mem_groundNames_mk_val_eq_iff`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.exists_mem_groundNames_mk_val_eq_iff)).
- **Generic filters over countable grounds** — if a transitive ground is countable, every condition lies in a filter meeting every dense set coded in the ground ([`CodedPreorder.exists_mem_isGeneric_codedDenseSets`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Generic.html#TauCeti.Forcing.CodedPreorder.exists_mem_isGeneric_codedDenseSets)).

### Notable definitions and infrastructure

- **The canonical ground-name domain** ([`CodedPreorder.groundNames`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.groundNames)) consists of the poset names decoded from name codes in the ground. It is closed under subnames and contains the check and generic names, and every transitive ZF model that contains the ground and the filter [contains them all](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Extension.html#TauCeti.Forcing.CodedPreorder.mk_val_mem_of_subset).
- **Atomic forcing coded in the ground**: for ground names, the conditions forcing membership, and likewise equality, form [a set coded in the ground](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Atomic.html#TauCeti.Forcing.CodedPreorder.isCoded_setOf_forcesMem). This is the base case of the definability schema.
- **The ground-internal completion** ([`internalCompletion`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/RegularCompletion.html#TauCeti.Forcing.CodedPreorder.internalCompletion)) is the subalgebra of RO(P) cut out by regular cuts coded in the ground. Ground-generic filters generate ultrafilters on it.

### Roadmap coverage

- **Done:** Layers 0–3. Layer 1 closed with the dense embedding of finite sequences into finite partial functions on ℕ, with matching generic unions.
- **Layer 4** is partial. Items 2–4 and 7 are in, and item 5 has its atomic case. Formula coding, Force(φ) for compound formulas, and the truth lemma for ground-generic filters over the ground names remain.
- **Layer 5** has most of item 1: ground inclusion, the generic filter, equal ordinals, rank bounds and minimality. It also has names for the empty set, pairs and unions. Transitivity of the extension is not stated as a theorem of its own. The inductive-set name, Separation, Replacement, Power Set, Foundation and Choice are not begun.
- **Layer 6** lacks only item 5's ground-internal truth values.
- **Layer 7** has its order-level items, deciding antichains, equivariance and homogeneous decision. Cardinal preservation and material no-new-sequences are missing.
- **Layer 8** has external Cohen and collapse results and external Borel codes. Ground-internal ccc of Fn(I, 2), the Cohen extension and failure of CH, collapse inside a ground, and random forcing are missing.
- **Layer 9** has product filters, an order-level product lemma, the failure of mutual genericity for a filter's square, and productivity of the Knaster property.

## The frontier

- **Definability of forcing** (Layer 4, items 1 and 5): the atomic relations are coded in the ground. What remains is formula coding and the induction φ ↦ Force(φ) through connectives and quantifiers. That yields the ground-generic truth lemma, which Layer 5's Separation and Layer 6's internal truth values need.
- **ZFC in the extension** (Layer 5): an inductive-set name, then Separation once definability is in, Replacement and Power Set by bounding names in the ground, then Foundation and Choice.
- **ccc preserves cardinals** (Layer 7, item 2): deciding antichains and the bounds on possible values are in place. The theorem itself needs the ground-generic truth lemma.
- **Cohen forcing inside a ground** (Layer 8): ccc of Fn(I, 2) as a statement of the ground, then cardinal preservation and the failure of CH for countable grounds.
- **Product genericity over the first extension** (Layer 9, item 1): the order-level product lemma is in. The material statement, genericity of the second factor over M[G], is not yet stated. Projections and iteration have not begun.
