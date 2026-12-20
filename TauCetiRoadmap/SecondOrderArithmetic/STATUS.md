<!--tauceti-status:v1 {"roadmap":"SecondOrderArithmetic","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"two-sorted L₂ syntax and extensional semantics, formula hierarchy, RCA₀/ACA₀ axioms, one-sorted translation","state":"untouched"},{"id":"Layer 1","remaining":"Turing ideals and REC, binary trees and Scott sets, jump ideals and ARITH","state":"untouched"},{"id":"Layer 2","remaining":"internal arithmetic, pairing and β-coding, sequences and trees, primitive recursion, bounded Σ⁰₁ comprehension, WKL₀","state":"untouched"},{"id":"Layer 3","remaining":"ω-model characterizations (trace characterizations of ≤_T and Σ⁰₁ exist as groundwork), Kleene tree, low basis, separations, normal forms","state":"untouched"},{"id":"Layer 4","remaining":"coded ℤ, ℚ, ℝ in RCA₀, Archimedean field axioms, nested intervals, Specker sequence, coded continuous functions","state":"untouched"}],"readme_sha":"650a7b30ae4daf2a3d9e0adfd0458e310835a22dd1df871686f759c6ebd6e1cc","roadmap":"SecondOrderArithmetic","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: SecondOrderArithmetic

This file documents the status of the SecondOrderArithmetic roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer of this roadmap has begun. The tree has no two-sorted language L₂, no formal systems RCA₀, WKL₀ or ACA₀, no ω-model ideals and no coded number systems. The only work so far is computability groundwork for the ω-model bridge of 3.1: an arithmetic characterization of relative computation by finite computation traces.

### Named results

- **Turing reducibility via arithmetic traces**: one set is Turing reducible to another exactly when some single-oracle program has valid computation traces relative to the second set that output 1 on the first set and 0 off it ([`turingReducible_oracle_iff_exists_validTrace`](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.turingReducible_oracle_iff_exists_validTrace)).
- **Σ⁰₁ predicates via arithmetic traces**: a predicate is Σ⁰₁ relative to Z exactly when it is the set of inputs on which some program has a valid trace relative to Z ([`isSigma_one_iff_exists_validTrace`](https://taucetiproject.org/docs/TauCeti/Computability/Hierarchy/One.html#TauCeti.ArithmeticalHierarchy.isSigma_one_iff_exists_validTrace)).

### Notable definitions and infrastructure

- **Valid computation traces**: a valid trace is a finite list of (program, input, output) entries, each justified by one instruction from earlier entries with explicitly bounded witnesses ([`ValidTrace`](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.ValidTrace)). Soundness, completeness, determinism and the use principle are all proved. The definition turns halting relative to an oracle into a bounded arithmetic condition, which is the form the Σ⁰₁ and Δ⁰₁ definability bridge needs.

### Roadmap coverage

All five layers are untouched. A search of the tree finds no second-order syntax, no formula hierarchy and no ω-models (Layer 0). It finds no Turing ideals, Scott sets, jump ideals, `REC` or `ARITH` (Layer 1), and no internal pairing, β-coding or `WKL` (Layer 2). Nothing from Layer 3 is there either: no ω-model characterizations, no Kleene tree, no low basis theorem and no separations. Layer 4 has no coded integers, rationals or reals. The trace characterizations support 3.1 but do not prove any of its milestones. The suppliers from `ComputabilityTheory` that the README names are all present: [`Set.join`](https://taucetiproject.org/docs/TauCeti/Computability/Join.html#Set.join), [`Set.jump`](https://taucetiproject.org/docs/TauCeti/Computability/Jump/Basic.html#Set.jump), low sets and [`Set.not_low_jump`](https://taucetiproject.org/docs/TauCeti/Computability/Jump/Low.html#Set.not_low_jump), Post's theorem, and the inseparable [`diagonalFiber`](https://taucetiproject.org/docs/TauCeti/Computability/Inseparable.html#TauCeti.diagonalFiber).

## The frontier

- **Turing ideals and `REC` (1.1)**: define Turing ideals and prove they contain every computable set, that principal ideals and increasing unions are ideals, and that `REC` is the unique minimum. This needs only Mathlib and the join and oracle API already in the tree.
- **Scott sets and jump ideals (1.2–1.3)**: binary trees over `List Bool`, Scott sets, jump ideals and `ARITH` as the minimum jump ideal through Post's theorem. Jump ideals being Scott sets needs a relativized Kleene basis theorem (leftmost path computable in the jump), which is not in the tree.
- **The two-sorted language and its semantics (0.1–0.2)**: monadic second-order formulas over Mathlib's `FirstOrder.Language`, extensional models with `CodedSet`, and the arithmetical hierarchy with its definability combinators. Every later syntactic layer depends on these.
- **RCA₀ and ACA₀ (0.3)**: the axiom schemes, the five semantic characterization lemmas, and the standard model satisfying ACA₀.
- **The definability bridge (3.1, first item)**: use the trace characterizations to show that c.e.-in-Y and Turing-reducible-to-Y sets are exactly those that are Σ⁰₁- and Δ⁰₁-definable in an ω-model with parameter Y. This is blocked on 0.1–0.3.
