<!--tauceti-status:v1 {"roadmap":"Forcing","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"item 5: agreement of generic unions along the dense embedding of finite binary sequences","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"formula coding, the definability schema Force(φ), the truth lemma for ground-generic filters over the canonical ground names","state":"partial"},{"id":"Layer 5","remaining":"ground inclusion, transitivity, ordinals, inductive-set name, Separation, Replacement, Power Set, Foundation, Choice; only pair and union names exist","state":"partial"},{"id":"Layer 6","remaining":"item 5: ground-internal truth values; the quotient identification specialised to ground-generic filters over ground names","state":"partial"},{"id":"Layer 7","remaining":"ccc and κ-cc preservation of cardinals and cofinalities; material no-new-sequences over a ZFC ground","state":"partial"},{"id":"Layer 8","remaining":"ground-internal ccc of Fn(I, 2), Cohen extension and not-CH, collapse inside a ground, the measure algebra and random forcing","state":"partial"},{"id":"Layer 9","remaining":"product genericity, projections, two-step iteration, M[G*H] = M[G][H], two-step ccc preservation","state":"partial"}],"readme_sha":"d2b34eae119542412bf8abd4195cd2fa6237cef763bb4958ffea40eb556fe571","roadmap":"Forcing","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: Forcing

This file documents the status of the Forcing roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The order kernel, the Boolean completion and the Boolean-valued universe (Layers 0, 2 and 3) are done. Formula forcing, a truth lemma for filters meeting stated tests, and the formula-by-formula comparison with Boolean values are in. The forcing theorem over a ZFC ground is not, because definability of forcing has not begun. Everything that needs it, from ZFC preservation to the applications inside a ground and product genericity, is partial at best.

### Named results

- **The truth lemma** — for a subname-closed family of poset names and a filter meeting a formula's truth tests, the formula holds in the extension by valuation exactly when some condition in the filter forces it ([`PName.realize_toExtension_iff_exists_forces`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Extension.html#TauCeti.Forcing.PName.realize_toExtension_iff_exists_forces)).
- **Forcing is the Boolean value** — p forces φ exactly when the image of p in the completion lies below the Boolean value of φ, with the quantifiers ranging over the relabelled names ([`CompletionMap.forces_iff_le_truth`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/PName/Completion.html#TauCeti.Forcing.CompletionMap.forces_iff_le_truth)).
- **Łoś's theorem for the Boolean-valued universe** — for a full domain of names and an ultrafilter, the quotient satisfies a formula exactly when the formula's Boolean value lies in the ultrafilter ([`FilterQuotient.realize_mk_iff_truth_mem`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/BName/FilterQuotient.html#TauCeti.Forcing.BName.FilterQuotient.realize_mk_iff_truth_mem)).
- **Generic filters over countable grounds** — if a transitive ground is countable, every condition lies in a filter meeting every dense set coded in the ground ([`CodedPreorder.exists_mem_isGeneric_codedDenseSets`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Generic.html#TauCeti.Forcing.CodedPreorder.exists_mem_isGeneric_codedDenseSets)).
- **The Knaster property of finite partial functions** — when every coordinate takes countably many values, the forcing has the Knaster property, and so is ccc, over any coordinate set ([`FinitePartialFunction.isKnaster`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/FinitePartialFunction/ChainCondition.html#TauCeti.Forcing.FinitePartialFunction.isKnaster)).

### Notable definitions and infrastructure

- **The canonical ground-name domain** ([`CodedPreorder.groundNames`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Name.html#TauCeti.Forcing.CodedPreorder.groundNames)) consists of the poset names decoded from name codes in the ground. It is closed under subnames and contains the check and generic names: the family the forcing theorem will range over.
- **The separative quotient** ([`SeparativeQuotient`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/SeparativeQuotient.html#TauCeti.Forcing.SeparativeQuotient)) has its universal property and is forcing equivalent to the original preorder. A [generic-filter correspondence](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/SeparativeQuotient.html#TauCeti.Forcing.SeparativeQuotient.genericFilterOrderIso) passes between the two presentations. Its dense embedding into the completion finishes Layer 2.
- **The ground-internal completion** ([`internalCompletion`](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/RegularCompletion.html#TauCeti.Forcing.CodedPreorder.internalCompletion)) is the subalgebra of RO(P) cut out by regular cuts coded in the ground. A ground-generic filter now [generates an ultrafilter on it](https://taucetiproject.org/docs/TauCeti/SetTheory/Forcing/CodedPreorder/Generic.html#TauCeti.Forcing.CodedPreorder.isPrime_map_internalCompletionMap).

### Roadmap coverage

- **Done:** Layers 0, 2 and 3. Layer 0 gained maximal antichains, dense-map filter transport, the separative quotient and restriction below a condition.
- **Layer 1** is done except for one part of item 5. Finite sequences embed densely and restriction gives coordinate projections, but the generic unions are not yet compared.
- **Layer 4** is partial. Items 2–4 and 7 are in: ground names, formula forcing and generic existence. Formula coding, the definability schema, and the truth lemma for ground-generic filters over the ground names remain.
- **Layer 5** has only names for the empty set, pairs, singletons and unions.
- **Layer 6** has items 1–4 and the quotient-equals-extension identification for filters meeting stated tests. The internal truth values of item 5 remain.
- **Layer 7** has its order-level items, the material deciding antichain, ccc bounds on possible values, forcing equivariance and homogeneous decision. Cardinal and cofinality preservation and material no-new-sequences are still to come.
- **Layer 8** has external Cohen results and external collapse conditions. Ground-internal versions and random forcing beyond external Borel codes are missing.
- **Layer 9** has only the productivity of chain conditions.

## The frontier

- **Definability of forcing** (Layer 4, items 1 and 5): formula coding and the translation φ ↦ Force(φ) with its correctness over the ground. This makes the truth tests ground-coded, which yields the truth lemma for ground-generic filters over the canonical ground names. Layer 5's Separation and Layer 6's internal truth values both wait on it.
- **The generic extension and ZFC** (Layer 5): ground inclusion, transitivity and equality of ordinals, a name for an inductive set, then Separation, Replacement, Power Set, Foundation and Choice.
- **ccc preserves cardinals** (Layer 7, item 2): the material deciding antichain and the countable bound on possible values are in place. The preservation theorem itself needs the ground-generic truth lemma and the ground's cardinal computation.
- **Cohen forcing inside a ground** (Layer 8, Cohen items 1, 3 and 4): ccc of Fn(I, 2) as a statement of the ground, by an internal Δ-system argument, then the new real, the cardinal count and the failure of CH for countable grounds.
- **Product genericity** (Layer 9, item 1): coordinate projections of product filters and mutual genericity. Two-step iteration has not begun.
