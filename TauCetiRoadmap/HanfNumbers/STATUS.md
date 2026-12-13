<!--tauceti-status:v1 {"roadmap":"HanfNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Skolem tower and sk sentence, EM sources and Skolem templates, the term model and truth lemma, stretching with exact cardinality","state":"partial"},{"id":"Layer 3","remaining":"reduction to a countable Skolemized setting, isSkolemTemplate_of_approximated, source extraction, morley_hanf and the omitting-types corollaries","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"423be6d8e5d186444e9dee1bdf8bec8a8ed70d219630b5317eb2d1c91932ac95","roadmap":"HanfNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HanfNumbers

This file documents the status of the HanfNumbers roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The partition calculus (Layer 0) and the theory of indiscernibles and templates (Layer 1) are done. Layer 3 has its Hanf-number vocabulary and the whole approximation argument, but Layer 2 has only the first Skolem stage, so the Morley–Hanf theorem itself is not proved. The beth ladder and the small-model theory (Layers 4 and 5) have not begun.

### Named results

- **The Erdős–Rado theorem** — for infinite κ, [`ℶₙ(κ)⁺ → (κ⁺)ⁿ⁺¹_κ`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/ErdosRado.html#Cardinal.erdos_rado): any colouring of increasing (n+1)-tuples by at most κ colours has a homogeneous set of size κ⁺. The colour bound is a cardinal, not two colours, which is what the witness lemmas need.
- **Erdős–Rado for beth numbers** — [`ℶ_(α+n)⁺ → (ℶ_α⁺)ⁿ⁺¹_{ℶ_α}`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/ErdosRado.html#Cardinal.erdos_rado_beth), the form in which the approximation lemmas use the theorem.
- **The end-homogeneity theorem** — a well-order of size at least `(2^λ)⁺` coloured by at most λ colours [has an end-homogeneous subset of size λ⁺](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/EndHomogeneous.html#TauCeti.exists_isEndHomogeneousOn). This is the Erdős–Rado tree argument, and the induction step of the main theorem.
- **Indiscernibility as self-realization** — a sequence is indiscernible for a set of Lω₁ω formulas [exactly when it realizes its own template](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/Template.html#FirstOrder.Language.isIndiscernibleOn_iff_realizesOn_templateOf) on that set.
- **The ω-complete assignment from cofinal approximation** — a cofinally approximated condition [extends to a total, ω-complete truth assignment](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/Hanf/Approximation.html#FirstOrder.Language.IsCofinallyApproximated.exists_total) on any countable set of formulas. This is the substance of the roadmap's `exists_total_of_cofinallyApproximated`, built on the [decision lemma](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/Hanf/Approximation.html#FirstOrder.Language.IsCofinallyApproximated.decide) and the disjunction and conjunction witness lemmas.

### Notable definitions and infrastructure

- **The partition relation** [`κ → (λ)ⁿ_μ`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Partition/Basic.html#Cardinal.PartitionRel) quantifies over colour types of any cardinality up to μ. Its order-free form lets a result proved on well-orders apply to every linear order of the same size.
- **Ehrenfeucht–Mostowski templates** ([`EMTemplate`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/EM/Template.html#FirstOrder.Language.EMTemplate)) record as data the truth values that an indiscernible sequence gives its increasing tuples. They come with coherence, realization and the Morley seed, and they are the interface that the stretching layer will consume.
- **The Hanf number** ([`hanfNumber`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/Hanf/Defs.html#FirstOrder.Language.hanfNumber)) of a sentence is its least Hanf bound, counting only nonempty models. It is invariant under injective language maps, which the reduction to a countable Skolemized language will rely on.

### Roadmap coverage

Layers 0 and 1 are done, including the pigeonhole principles, the Morley seed's cardinality bound and the height counterexample. Layer 2 is partial: the one-stage Skolem language and Skolem expansion exist. The recursive tower with its closed countable fragment, the Skolem axiom sentence, Ehrenfeucht–Mostowski sources, Skolem templates, the term model with its truth lemma and stretching are all absent. Layer 3 is partial. Hanf bounds (3.1), the four approximation lemmas (3.3) and the total ω-complete assignment are done. The reduction to a countable Skolemized setting (3.2), `isSkolemTemplate_of_approximated`, the extraction of a source, `morley_hanf` and the omitting-types corollaries are not. Layers 4 and 5 are untouched.

## The frontier

- **The Skolem tower** (2.1) — iterate the existing one-stage Skolem language into `L*` with a countable closed fragment `Γ*`, the Skolem axiom sentence, and `Γ*`-elementarity of substructures. This depends on the InfinitaryModelExistence interfaces (IME 0.1, 0.4, 1.2, 2.2).
- **The Ehrenfeucht–Mostowski term model** (2.2–2.3) — EM sources, Skolem templates and the truth lemma `realize_em_iff`. Layer 1 supplies everything on the template side.
- **Stretching with exact cardinality** (2.4) — `exists_emModel` and `exists_emModel_card_eq`, which are what turn a source into models of every infinite cardinality.
- **The Morley–Hanf theorem** (3.2, 3.4) — the approximation side is ready. What remains is the reduction to a countable Skolemized language, reading the ω-complete assignment as a Skolem template, extracting a source, and then `exists_model_card_eq_of_forall_beth` and `morley_hanf`. All of these wait on Layer 2.
- **The beth ladder** (4.2) — the ladder sentences and their maximal models need only Lω₁ω syntax and Mathlib, so they can start now. Highly order-transitive orders (5.1) are likewise independent. Only the upper bound in `Hanf(Lω₁ω) = ℶ_ω₁` waits on `morley_hanf`.
