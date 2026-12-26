<!--tauceti-status:v1 {"roadmap":"SaturationAndQuantifierElimination","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"κ-saturated extensions via the elementary chain (0.3); universality and uniqueness (0.2); finite structures and the ℕ, ℚ, ℝ checks (0.1)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"elementary extension pairs (2.2), the saturated extension test (2.3), the diag(M) criterion for model completeness (2.5)","state":"partial"},{"id":"Layer 3","remaining":"the language and theory of ordered groups, DOAG elimination and completeness, Presburger elimination for ℤ-groups, definability (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a731b8919ba1e178b2006ad7ea54ceae328f199e1c2fcb9469e1889c11ee02a8","roadmap":"SaturationAndQuantifierElimination","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SaturationAndQuantifierElimination

This file documents the status of the SaturationAndQuantifierElimination roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Back-and-forth families (Layer 1) are done. Quantifier elimination and model completeness (Layer 2) now have Robinson's test, both completeness criteria and model companions with their uniqueness. Still missing there are the elementary extension pairs, the saturated extension test and the diagram criterion. Saturation (Layer 0) has Keisler's theorem and the one-step realizing extension, but no κ-saturated extensions and no universality yet. Ordered abelian groups (Layer 3) have only the algebra of `ℤ`-groups. Decidability (Layer 4) has not begun.

### Named results

- **Keisler's theorem**: over a countable language, an ultraproduct along an ultrafilter that is not countably complete, for instance a nonprincipal one on `ℕ`, is ℵ₁-saturated ([`Ultraproduct.isSaturated_aleph_one_product`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Ultraproduct.html#FirstOrder.Language.Ultraproduct.isSaturated_aleph_one_product)).
- **Robinson's test**: a theory is model complete exactly when existential formulas pass down along embeddings of models, or equivalently when every formula reduces to an existential one, or to a universal one (Tent–Ziegler Lem. 3.2.7; [`isModelComplete_tfae`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.isModelComplete_tfae)).
- **Uniqueness of model companions**: two model companions of the same theory have the same consequences (Tent–Ziegler Thm. 3.2.9; [`IsModelCompanion.models_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness/Companion.html#FirstOrder.Language.Theory.IsModelCompanion.models_iff)).
- **The witness-transfer criterion**: a theory eliminates quantifiers once existential witnesses over a common substructure transfer between its models (Tent–Ziegler Thm. 3.2.5; [`hasQuantifierElimination_of_exists_realize_of_embeddings`](https://taucetiproject.org/docs/TauCeti/ModelTheory/QuantifierElimination/Embeddings.html#FirstOrder.Language.Theory.hasQuantifierElimination_of_exists_realize_of_embeddings)).
- **Elementary equivalence from a back-and-forth family**: every member of a back-and-forth family preserves all formulas, so the two structures are elementarily equivalent ([`IsBackAndForth.elementarilyEquivalent`](https://taucetiproject.org/docs/TauCeti/ModelTheory/BackAndForth/Family.html#TauCeti.IsBackAndForth.elementarilyEquivalent)).

### Notable definitions and infrastructure

- **Model completeness** ([`IsModelComplete`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.IsModelComplete)) quantifies over nonempty models, as the roadmap requires. It carries the relative [Łoś–Tarski preservation theorem](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.exists_isUniversal_iff_realize_of_embeddings), and LogicAndDefinabilityInNumberTheory and PadicallyClosedFields build on it.
- **The one-step realizing extension** ([`exists_modelType_elementaryDiagram_forall_typeOf_eq`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Saturation/Existence.html#FirstOrder.Language.exists_modelType_elementaryDiagram_forall_typeOf_eq)): every nonempty structure has an elementary extension realizing all complete one-types over it. This is the successor step of the elementary chain that will produce saturated models.
- **`ℤ`-groups** ([`IsPresburgerGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/Presburger.html#TauCeti.IsPresburgerGroup)) are defined and characterized by a least element above `1` together with `[Γ : Γⁿ] = n`. This is the algebraic side of Presburger's theorem, and the p-valued field work already uses it.

### Roadmap coverage

Layer 1 is done. Layer 2 is partial:

- 2.1, 2.4, 2.6 and 2.7 are complete.
- 2.2 has four of its five criteria and lacks the elementary extension pairs.
- 2.5 has the definition, Robinson's test and [quantifier elimination implies model completeness](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelCompleteness.html#FirstOrder.Language.Theory.HasQuantifierElimination.isModelComplete), but not the characterization through `T ∪ diag(M)`.
- 2.3, the saturated extension test, is untouched.

Layer 0 is partial:

- 0.4, Keisler's theorem, is done, with the principal-ultrapower half of its check. The `(ℕ, <)` and `ℚ`-ultrapower checks are not there.
- 0.1 has n-types and partial types for infinite κ, but not finite structures or the checks on `ℕ`, `ℚ` and `ℝ`.
- 0.2 has only the one-step extension lemma.
- 0.3 has its successor step, and the bridge it names, [`aElementary_firstOrder_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelExistence/ElementaryEmbedding.html#FirstOrder.Language.aElementary_firstOrder_iff), is in the tree. The chain itself and the size-bounded forms are missing.

Layer 3 is partial only in its algebra: the `ℤ`-group definition, the index computation and the lexicographic checks of 3.3 are in, while 3.1, 3.2, Presburger elimination and 3.4 are untouched. Layer 4 is untouched: some formula-coding computability exists elsewhere in Tau Ceti, but none of 4.2–4.4.

## The frontier

- **Saturated elementary extensions (0.3)**: iterate the one-step realizing extension along an elementary chain of regular length at least κ, and pass to the union. The direct-limit lemma [`aElementary_directLimit_of`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelExistence/DirectLimit.html#FirstOrder.Language.aElementary_directLimit_of) and the first-order bridge are both available, so this is assembly. The saturated extension test (2.3) then follows from the witness-transfer criterion.
- **Universality and uniqueness of saturated models (0.2)**: extend partial elementary maps using the one-step extension lemma, then show that small elementarily equivalent structures embed elementarily and that saturated models of the same cardinality are isomorphic. AxKochenErshov needs this.
- **The language of ordered groups and `Theory.doag` (3.1–3.2)**: the theory of ordered abelian groups with its bridge to `IsOrderedMonoid`. After that, the elimination criteria apply to divisible groups and, in `zGroupLang`, to Presburger's elimination.
- **Elementary extension pairs (2.2)**: the last criterion from the Mathlib series, with its finitely generated and `< κ`-generated variants.
- **The diagram criterion (2.5)**: model completeness as completeness of `T ∪ diag(M)` for every model `M`. It builds directly on the model completeness API.
