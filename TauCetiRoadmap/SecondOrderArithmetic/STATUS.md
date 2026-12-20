<!--tauceti-status:v1 {"roadmap":"SecondOrderArithmetic","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1 term-lifting and Entails.realize; formula hierarchy (0.2); RCA₀/ACA₀ axioms and characterizations (0.3); one-sorted translation (0.4)","state":"partial"},{"id":"Layer 1","remaining":"Turing ideals and REC, binary trees and Scott sets, jump ideals and ARITH","state":"untouched"},{"id":"Layer 2","remaining":"internal arithmetic, pairing and β-coding, sequences and trees, primitive recursion, bounded Σ⁰₁ comprehension, WKL₀","state":"untouched"},{"id":"Layer 3","remaining":"ω-model characterizations (trace characterizations exist as groundwork), Kleene tree, low basis, separations, normal forms","state":"untouched"},{"id":"Layer 4","remaining":"coded ℤ, ℚ, ℝ in RCA₀, Archimedean field axioms, nested intervals, Specker sequence, coded continuous functions","state":"untouched"}],"readme_sha":"233701d1a5fba1fbfa70eaa49b9f3df62687f2350e6bdf0e0a58b0b67d76277c","roadmap":"SecondOrderArithmetic","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SecondOrderArithmetic

This file documents the status of the SecondOrderArithmetic roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two-sorted language and its extensional semantics (target 0.1) are now nearly complete, so Layer 0 has begun. The formula hierarchy, the theories RCA₀ and ACA₀, and the one-sorted translation are not yet in the tree. Layers 1–4 have not begun. The only work beyond Layer 0 is computability groundwork for the ω-model bridge of 3.1.

### Named results

- **First-order formulas keep their meaning in second-order syntax**: a first-order formula embedded into monadic second-order syntax holds in a second-order model exactly when it holds in the underlying first-order structure ([`realize_toSecondOrder`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Semantics.html#FirstOrder.Language.BoundedFormula.realize_toSecondOrder)). Language homomorphisms likewise preserve second-order satisfaction along expansions ([`realize_onSecondOrderBoundedFormula`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Semantics.html#FirstOrder.Language.LHom.realize_onSecondOrderBoundedFormula)).
- **Turing reducibility via arithmetic traces**: one set is Turing reducible to another exactly when some single-oracle program has valid computation traces relative to the second set that output 1 on the first set and 0 off it ([`turingReducible_oracle_iff_exists_validTrace`](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.turingReducible_oracle_iff_exists_validTrace)).
- **Σ⁰₁ predicates via arithmetic traces**: a predicate is Σ⁰₁ relative to Z exactly when it is the set of inputs on which some program has a valid trace relative to Z ([`isSigma_one_iff_exists_validTrace`](https://taucetiproject.org/docs/TauCeti/Computability/Hierarchy/One.html#TauCeti.ArithmeticalHierarchy.isSigma_one_iff_exists_validTrace)).

### Notable definitions and infrastructure

- **Monadic second-order formulas with Henkin semantics**: the language has [bounded formulas](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Basic.html#TauCeti.SecondOrder.BoundedFormula) over any Mathlib first-order language, with number and set variables. An [extensional model](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Semantics.html#TauCeti.SecondOrder.Model) pairs a carrier with a nonempty collection of subsets, and set quantifiers range only over that collection. Entailment, satisfiability, and substitution, weakening and closure lemmas complete the toolkit. Every later axiom scheme will be stated in this syntax.
- **L₂, ω-models and the standard model**: the arithmetic language [L₂](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/L2.html#TauCeti.SecondOrderArithmetic.L2) has standard numerals and bounded number quantifiers. The [ω-model](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/Basic.html#TauCeti.SecondOrderArithmetic.omegaModel) (ℕ, S) is defined for any nonempty S. Together these are where Layers 1 and 3 meet.
- **Valid computation traces**: a [valid trace](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.ValidTrace) is a finite list of (program, input, output) entries, each justified by one instruction from earlier entries with explicitly bounded witnesses. It turns halting relative to an oracle into a bounded arithmetic condition, which is the form the Σ⁰₁ and Δ⁰₁ definability bridge needs.

### Roadmap coverage

Layer 0 is partial. Most of 0.1 is done: the syntax, the derived connectives, the first-order embedding and language-homomorphism actions, L₂ and its finite signature, the variable-management combinators with their realization lemmas, models, coded sets, entailment, `CompatibleArith`, `omegaModel` and `stdModel`. A search of the tree finds no `SecondOrder.Term.lift1` or `liftEnd`, and no lemma that a model witnesses satisfiability. It also finds no `Entails.realize`, which the README ties to the 0.4 Löwenheim–Skolem transport. 0.2 has not begun (no `IsSetQF`, `IsArithLevel` or `IsSigma00`), nor has 0.3 (no `basicAxioms`, `RCA0` or `ACA0`), nor 0.4. Layers 1–4 are untouched. The tree has no Turing ideals, Scott sets, jump ideals, `REC` or `ARITH`, no internal coding or `WKL`, no Kleene tree or low basis theorem, and no coded reals. The trace characterizations support 3.1 but prove none of its milestones.

## The frontier

- **The formula hierarchy (0.2)**: the set-quantifier-free and Σ⁰ₖ/Π⁰ₖ predicates, Σ⁰₁/Π⁰₁ duality, closure combinators and prenex normal form. This is unblocked now that 0.1 has landed.
- **RCA₀ and ACA₀ (0.3)**: the basic axioms and the induction and comprehension schemes, the five semantic characterization lemmas, and the theorem that the standard model satisfies ACA₀. This needs 0.2.
- **Turing ideals and `REC` (1.1)**: define Turing ideals and prove the closure properties and that `REC` is the unique minimum. This needs only Mathlib and the join and oracle API already in the tree.
- **Scott sets and jump ideals (1.2–1.3)**: binary trees, Scott sets, jump ideals, and `ARITH` as the minimum jump ideal. Showing that jump ideals are Scott sets needs a relativized Kleene basis theorem, and the tree does not have one.
- **The one-sorted translation (0.4)**: translate into Mathlib's model theory, then transfer compactness and downward Löwenheim–Skolem. The last 0.1 item, `Entails.realize`, waits on this.
