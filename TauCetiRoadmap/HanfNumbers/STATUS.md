<!--tauceti-status:v1 {"roadmap":"HanfNumbers","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"union L* and Γ*, Skolem axiom sentence, Γ*-elementarity, term-model cardinality and functoriality, exists_emModel and its exact-cardinality form","state":"partial"},{"id":"Layer 3","remaining":"reduction to a countable Skolemized setting, isSkolemTemplate_of_approximated, source extraction, morley_hanf and the omitting-types corollaries","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"423be6d8e5d186444e9dee1bdf8bec8a8ed70d219630b5317eb2d1c91932ac95","roadmap":"HanfNumbers","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HanfNumbers

This file documents the status of the HanfNumbers roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The partition calculus (Layer 0) and the theory of indiscernibles and templates (Layer 1) are done. Layer 2 now has the Ehrenfeucht–Mostowski term model with its truth lemma, but its Skolem tower stops at the finite stages and stretching is absent. Layer 3 has its approximation half but not the Morley–Hanf theorem. The beth ladder and the small-model theory (Layers 4 and 5) have not begun.

### Named results

- **The Erdős–Rado theorem** — for infinite κ, [`ℶₙ(κ)⁺ → (κ⁺)ⁿ⁺¹_κ`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/ErdosRado.html#Cardinal.erdos_rado): any colouring of increasing (n+1)-tuples by at most κ colours has a homogeneous set of size κ⁺. The [beth form](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/ErdosRado.html#Cardinal.erdos_rado_beth) is the one the approximation lemmas use.
- **The end-homogeneity theorem** — a well-order of size at least `(2^λ)⁺` coloured by at most λ colours [has an end-homogeneous subset of size λ⁺](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/EndHomogeneous.html#TauCeti.exists_isEndHomogeneousOn). This is the tree argument behind Erdős–Rado.
- **The truth lemma for Ehrenfeucht–Mostowski models** — for a Skolem template Φ on a fragment containing equality and every relational atom, a member [holds in `EM(J, Φ)` at classes of terms exactly when Φ declares it true there](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/TermModel.html#FirstOrder.Language.EMTemplate.EMModel.realize_mk_iff). As a consequence, the skeleton of the model [is an Ehrenfeucht–Mostowski source](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/TermModel.html#FirstOrder.Language.EMTemplate.EMModel.isEMSource_skeleton).
- **Sources give Skolem templates** — the template of an Ehrenfeucht–Mostowski source over an infinite order [is a Skolem template](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/SkolemTemplate.html#FirstOrder.Language.IsEMSource.exists_isSkolemTemplate_templateOf). This is the roadmap's `isSkolemTemplate_templateOf`, and one half of the passage between sources and term models.
- **The ω-complete assignment from cofinal approximation** — a cofinally approximated condition [extends to a total, ω-complete truth assignment](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/Hanf/Approximation.html#FirstOrder.Language.IsCofinallyApproximated.exists_total) on any countable set of formulas. This is the approximation half of the Morley–Hanf construction.

### Notable definitions and infrastructure

- **Ehrenfeucht–Mostowski templates** ([`EMTemplate`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/Template.html#FirstOrder.Language.EMTemplate)) record the truth values that an indiscernible sequence gives its increasing tuples. [Skolem templates](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/SkolemTemplate.html#FirstOrder.Language.EMTemplate.IsSkolemTemplate) are the ones a term model can be built from.
- **The Ehrenfeucht–Mostowski model** [`EM(J, Φ)`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/TermModel.html#FirstOrder.Language.EMTemplate.EMModel) is the term model over any linear order J. This is the roadmap's single construction for stretching in Layer 2, extraction in Layer 3 and the small models of Layer 5.
- **The Skolem successor family** ([`skolemSuccFragment`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/SkolemTower/Basic.html#FirstOrder.Language.skolemSuccFragment)) is the negation-substitution closure of a stage's formulas together with their witness axioms. It feeds the [finite stages of the Skolem tower](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/SkolemTower/Stage.html#FirstOrder.Language.SkolemStage.tower), each of which [is countable](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/SkolemTower/Stage.html#FirstOrder.Language.SkolemStage.countable_functions_and_formulas_tower).

### Roadmap coverage

Layers 0 and 1 are done. Layer 2 is partial:
- **Present:** sources and Skolem templates (2.2), with the source-to-template direction; the term model, its truth lemma, its satisfaction of the template's sentences, the indiscernibility of its skeleton, and that skeleton as a source (2.3, and `isEMSource_em` of 2.4).
- **Absent from 2.1:** the union language `L*` with its fragment `Γ*`, the Skolem axiom sentence `sk(Γ₀)`, and `Γ*`-elementarity of substructures.
- **Absent from 2.3:** the cardinality bound and functoriality of the term model.
- **Absent from 2.4:** the stretching theorems `exists_emModel` and `exists_emModel_card_eq`.

Layer 3 is partial. Hanf bounds, the approximation lemmas and the total ω-complete assignment are done. Not done: the reduction to a countable Skolemized setting, `isSkolemTemplate_of_approximated`, source extraction, `morley_hanf` and the omitting-types corollaries. Layers 4 and 5 are untouched.

## The frontier

- **Completing the Skolem tower** (2.1) — take the union of the finite stages to get `L*` and `Γ*`, form the Skolem axiom sentence, expand structures to models of it, and prove that substructures are `Γ*`-elementary.
- **Size and functoriality of the term model** (2.3) — bound `#EM(J, Φ)` by `max(ℵ₀, #J, #functions)`, get equality when the language is countable and the skeleton is injective (which is [already proved](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/TermModel.html#FirstOrder.Language.EMTemplate.EMModel.skeleton_injective)), and show that order embeddings induce elementary embeddings.
- **Stretching** (2.4) — `exists_emModel` and `exists_emModel_card_eq`. The template, the truth lemma and the injectivity of the skeleton are all in place, so what is missing is mainly the cardinality bound above.
- **The Morley–Hanf theorem** (3.2, 3.4) — reduce to a countable Skolemized language, read the ω-complete assignment as a Skolem template, extract a source, then prove `morley_hanf`. This needs the completed tower and stretching.
- **The beth ladder and order-transitive orders** (4.2, 5.1) — these depend only on Lω₁ω syntax and can start now. Only the upper bound in `Hanf(Lω₁ω) = ℶ_ω₁` waits on `morley_hanf`.
