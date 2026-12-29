<!--tauceti-status:v1 {"roadmap":"SecondOrderArithmetic","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"one-sorted translation with compactness and Löwenheim–Skolem (0.4); 0.1 term lifts lift1/liftEnd, Theory.Model.isSatisfiable, Entails.realize","state":"partial"},{"id":"Layer 1","remaining":"binary trees and Scott sets (1.2); jump ideals and ARITH (1.3), needing a relativized Kleene basis theorem","state":"partial"},{"id":"Layer 2","remaining":"pairing and β-coding, sequences and trees, primitive recursion, bounded Σ⁰₁ comprehension and Π⁰₁ induction, WKL₀ (2.2–2.6)","state":"partial"},{"id":"Layer 3","remaining":"ω-model characterizations (recModel and trace lemmas exist as groundwork), Kleene tree, low basis, separations, normal forms","state":"untouched"},{"id":"Layer 4","remaining":"coded ℤ, ℚ, ℝ in RCA₀, Archimedean field axioms, nested intervals, Specker sequence, coded continuous functions","state":"untouched"}],"readme_sha":"233701d1a5fba1fbfa70eaa49b9f3df62687f2350e6bdf0e0a58b0b67d76277c","roadmap":"SecondOrderArithmetic","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SecondOrderArithmetic

This file documents the status of the SecondOrderArithmetic roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for the one-sorted translation (0.4) and a few small 0.1 items. The language, the formula hierarchy and the theories RCA₀ and ACA₀ are all in the tree. Layers 1 and 2 have each finished their first target: Turing ideals with `REC` (1.1), and elementary arithmetic in models of RCA₀ (2.1). Scott sets, jump ideals, internal coding, WKL₀ and all of Layers 3 and 4 have not begun.

### Named results

- **The standard model satisfies ACA₀**: (ℕ, P(ℕ)) satisfies arithmetical comprehension and second-order induction, and therefore RCA₀ ([`stdModel_models_ACA0`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/Axioms.html#TauCeti.SecondOrderArithmetic.stdModel_models_ACA0)).
- **ACA₀ extends RCA₀**: every model of ACA₀ is a model of RCA₀, with Σ⁰₁ induction obtained from arithmetical comprehension and set induction ([`models_RCA0_of_models_ACA0`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Subsystems/Basic.html#TauCeti.SecondOrderArithmetic.models_RCA0_of_models_ACA0)).
- **REC is the least Turing ideal**: the computable sets form a Turing ideal contained in every other ([`isLeast_REC`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/TuringIdeal.html#TauCeti.SecondOrderArithmetic.isLeast_REC)).
- **Prenex normal form**: every arithmetical L₂-formula has a prenex form that is Σ⁰ₖ for an explicit `k` ([`isSigma0_toPrenex`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Prenex.html#TauCeti.SecondOrder.BoundedFormula.IsSetQF.isSigma0_toPrenex)) and is equivalent to the original in every L₂-model ([`realize_toPrenex`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Prenex.html#TauCeti.SecondOrder.BoundedFormula.realize_toPrenex)).
- **Euclidean division in RCA₀**: in any model of the basic axioms and Σ⁰₀ induction, every number has a quotient and remainder by any nonzero divisor, and they are unique ([`exists_eq_mul_add`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Subsystems/Arithmetic.html#TauCeti.SecondOrderArithmetic.L2.exists_eq_mul_add)).

### Notable definitions and infrastructure

- **The arithmetical hierarchy as one inductive**: [`IsArithLevel`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Hierarchy.html#TauCeti.SecondOrder.BoundedFormula.IsArithLevel) indexes Σ⁰ₖ and Π⁰ₖ by a polarity bit over a [Σ⁰₀ matrix](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Syntax/Hierarchy.html#TauCeti.SecondOrder.BoundedFormula.IsSigma00), so one proof by induction handles both classes. Weakening, substitution, level-preserving connectives and a negation-pushing duality map keep downstream definability arguments away from raw de Bruijn syntax.
- **Axiom schemes with semantic characterizations**: induction, bounding, comprehension, Δ⁰ₖ comprehension and separation instances each come with a lemma that reads off what they say about coded sets. An example is [`satisfies_caInstance`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/Subsystems/Basic.html#TauCeti.SecondOrder.Model.satisfies_caInstance), "the set defined by φ is coded in M". These lemmas are the interface the ω-model characterizations of 3.1 will use.
- **Valid computation traces**: a [valid trace](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.ValidTrace) is a finite list of (program, input, output) entries, each justified by one instruction from earlier entries with bounded witnesses. It turns halting relative to an oracle into a bounded arithmetic condition, and it already characterizes [Turing reducibility](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.turingReducible_oracle_iff_exists_validTrace). This is the groundwork for the Σ⁰₁ definability bridge of 3.1.

### Roadmap coverage

Layer 0 is partial. 0.2 and 0.3 are done, including the README's checks that every ω-model satisfies the basic axioms and full induction and that (ℕ, {∅}) fails Δ⁰₁ comprehension. 0.1 is done apart from three items, none of which a search of the tree turns up: the term-lifting combinators `lift1`/`liftEnd`, the lemma that a model of a theory makes it satisfiable, and `Entails.realize`. 0.4 has not begun: there is no one-sorted translation, compactness or Löwenheim–Skolem for the two-sorted logic. Layer 1 is partial: 1.1 is done, and binary trees, Scott sets, jump ideals and `ARITH` (1.2–1.3) are absent. Layer 2 is partial: 2.1 is done, and pairing, β-coding, sequences, primitive recursion, bounded Σ⁰₁ comprehension and WKL₀ (2.2–2.6) are absent. Layer 3 is untouched. The ω-model [(ℕ, REC)](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/TuringIdeal.html#TauCeti.SecondOrderArithmetic.recModel) is defined and the trace characterizations exist, but none of its milestones is proved. Layer 4 is untouched.

## The frontier

- **ω-models of RCA₀ (3.1, first part)**: prove `omegaModel S ⊨ RCA₀ ↔ IsTuringIdeal S` and that `recModel` is the least ω-model of RCA₀. Both sides are now in place. The missing piece is the definability bridge, which would turn valid traces into Σ⁰₁ L₂-formulas and Δ⁰₁ definitions into Turing reductions.
- **Pairing and finite-set coding (2.2)**: the quadratic pairing map, divisibility and relative primality, and Gödel's β-coding of bounded sets in any model of RCA₀. This builds directly on the 2.1 arithmetic.
- **Binary trees and Scott sets (1.2)**: tree predicates on `List α` via Mathlib's `Descriptive.tree`, `IsScottSet`, and `isScottSet_univ`. This needs only 1.1.
- **Jump ideals and ARITH (1.3)**: proving that jump ideals are Scott sets needs a relativized Kleene basis theorem, and the tree does not have one.
- **The one-sorted translation (0.4)**: translate into Mathlib's model theory and transfer compactness and downward Löwenheim–Skolem. `Entails.realize` waits on this.
