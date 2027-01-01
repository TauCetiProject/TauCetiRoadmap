<!--tauceti-status:v1 {"roadmap":"SaturationAndQuantifierElimination","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"κ-saturated extensions for uncountable κ and size bounds (0.3); finite structures and the ℕ, ℚ, ℝ checks (0.1); the ℚ-ultrapower check (0.4)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"elementary extension pairs (2.2); the (ℤ, \u003c) and dense-linear-order elimination checks","state":"partial"},{"id":"Layer 3","remaining":"zGroupLang and Presburger elimination, completeness and prime model for ℤ-groups (3.3); definability in ℤ-groups (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a731b8919ba1e178b2006ad7ea54ceae328f199e1c2fcb9469e1889c11ee02a8","roadmap":"SaturationAndQuantifierElimination","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SaturationAndQuantifierElimination

This file documents the status of the SaturationAndQuantifierElimination roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Back-and-forth families (Layer 1) are done. Quantifier elimination and model completeness (Layer 2) lack only the elementary extension pairs and two checks. Saturation (Layer 0) has universality, uniqueness and Keisler's theorem, but saturated extensions exist only for κ = ℵ₀. Among ordered abelian groups (Layer 3), the divisible case is finished and Presburger's theorem has not begun. Decidability (Layer 4) has not begun.

### Named results

- **Quantifier elimination for divisible ordered abelian groups**: the theory of nontrivial divisible ordered abelian groups eliminates quantifiers (Marker §3.1; [`hasQuantifierElimination_doag`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/OrderedGroup/Divisible.html#FirstOrder.Language.Theory.hasQuantifierElimination_doag)). It is also [complete](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/OrderedGroup/Divisible.html#FirstOrder.Language.Theory.isComplete_doag) and model complete, so its models are exactly the groups elementarily equivalent to `ℚ`, and `ℝ` is one of them.
- **Universality and uniqueness of saturated structures**: a κ-saturated structure contains an elementary copy of every elementarily equivalent structure of size at most κ ([`IsSaturated.nonempty_elementaryEmbedding`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Universality.html#FirstOrder.Language.IsSaturated.nonempty_elementaryEmbedding)). Two such structures that are both κ-saturated of size at most κ are [isomorphic](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Universality.html#FirstOrder.Language.IsSaturated.nonempty_equiv).
- **Keisler's theorem**: over a countable language, an ultraproduct along an ultrafilter that is not countably complete is ℵ₁-saturated ([`Ultraproduct.isSaturated_aleph_one_product`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Ultraproduct.html#FirstOrder.Language.Ultraproduct.isSaturated_aleph_one_product)).
- **The saturated extension test**: a theory eliminates quantifiers if embeddings of finitely generated substructures into ℵ₀-saturated models extend by one element ([`hasQuantifierElimination_of_isSaturated_extend`](https://taucetiproject.org/docs/TauCeti/ModelTheory/QuantifierElimination/Saturated.html#FirstOrder.Language.Theory.hasQuantifierElimination_of_isSaturated_extend)). The converse also holds.
- **The atomic diagram criterion**: a theory is model complete exactly when `T ∪ diag(M)` is complete for every nonempty model `M` ([`isModelComplete_iff_forall_isComplete_union_atomicDiagram`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness/Diagram.html#FirstOrder.Language.Theory.isModelComplete_iff_forall_isComplete_union_atomicDiagram)). It sits beside [Robinson's test](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.isModelComplete_tfae) and the [uniqueness of model companions](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness/Companion.html#FirstOrder.Language.Theory.IsModelCompanion.models_iff).

### Notable definitions and infrastructure

- **ℵ₀-saturated elementary extensions** ([`exists_elementaryEmbedding_isSaturated_aleph0`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Existence.html#FirstOrder.Language.exists_elementaryEmbedding_isSaturated_aleph0)) are built by iterating the one-step realizing extension along a chain and applying [Tarski's chain lemma](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelExistence/ElementaryEmbedding.html#FirstOrder.Language.DirectLimit.elementaryOf). This is what the saturated extension test uses. The same pattern, run for longer, will give the general κ case.
- **Model completeness** ([`IsModelComplete`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.IsModelComplete)) quantifies over nonempty models. Examples built on the empty order show that the hypothesis is needed. LogicAndDefinabilityInNumberTheory and PadicallyClosedFields build on it.
- **The first-order theories of ordered groups**: [ordered abelian groups](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/OrderedGroup/Theory.html#FirstOrder.Language.Theory.orderedAbelianGroup), the divisible ones, and [`ℤ`-groups](https://taucetiproject.org/docs/TauCeti/ModelTheory/Algebra/OrderedGroup/Theory.html#FirstOrder.Language.Theory.zGroup), with two-way bridges to `IsOrderedMonoid`, `RootableBy` and [`IsPresburgerGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/Presburger.html#TauCeti.IsPresburgerGroup). These are the value-group theories AxKochenErshov and PadicallyClosedFields need.

### Roadmap coverage

Layer 1 is done.

Layer 2 is partial. 2.1 and 2.3–2.7 are complete, including the diagram criterion of 2.5. 2.2 lacks the elementary extension pairs. Among the checks, the empty-order example and the failure of model completeness for `ℤ` as an ordered group are in. Missing are the failure of quantifier elimination for `(ℤ, <)` and the dense-linear-order elimination.

Layer 0 is partial. 0.2 is done, including the countable uniqueness theorem, and 0.4 is done apart from its `ℚ`-ultrapower check. 0.1 has n-types and partial types, and models of dense linear orders are ℵ₀-saturated. It lacks finite structures and the negative checks on `(ℕ, <)`, `(ℚ, <)` and `(ℝ, <)`. 0.3 has the chain lemma and the ℵ₀ case, but not arbitrary κ or the size-bounded forms.

Layer 3 is partial. 3.1 and 3.2 are done. 3.3 has the algebra of `ℤ`-groups and their first-order theory in `orderedGroup`, but no Presburger language `zGroupLang`, no elimination, no completeness and no prime model. 3.4 is untouched.

Layer 4 is untouched. A search found no recursively enumerable or decidable theories and no coding of derivations.

## The frontier

- **Presburger elimination (3.3)**: define `zGroupLang` with `ϖ` and the divisibility predicates, prove that the theory of `ℤ`-groups eliminates quantifiers there, and derive completeness, the prime model `Multiplicative ℤ` and `Γ ≅[orderedGroup] ℤ ↔ IsPresburgerGroup Γ`. The theories and the saturated extension test are in place. 3.4 follows.
- **κ-saturated extensions for every κ (0.3)**: replace the `ℕ`-indexed chain with a chain of regular length at least κ, then prove the size-bounded forms. AxKochenErshov needs saturated models beyond ℵ₀.
- **Elementary extension pairs (2.2)**: the last criterion of the Mathlib series, with its finitely generated and `< κ`-generated variants.
- **The saturation and elimination checks (0.1, 0.4, 2.x)**: finite structures are saturated, `(ℕ, <)` is not ℵ₀-saturated, `(ℚ, <)` and `(ℝ, <)` are not ℵ₁-saturated, the `ℚ`-ultrapower, and the `(ℤ, <)` and dense-linear-order elimination checks.
- **Decidability (Layer 4)**: computability of negation, substitution and sentence codes; a `Primcodable` coding of LK derivations; then "complete and recursively enumerable implies decidable". The divisible ordered abelian groups are complete now, so they would be the first application.
