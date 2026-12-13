<!--tauceti-status:v1 {"roadmap":"SatisfiabilityComplexity","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"width-two closure of resolution and encard_derivable_le (1.1), the implication-chain criterion (1.2), majority closure (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"446078ba652056577e99a66f7ece6507c8d0250419ef4ffa6d19fead8dbac30e","roadmap":"SatisfiabilityComplexity","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SatisfiabilityComplexity

This file documents the status of the SatisfiabilityComplexity roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. One lemma toward Layer 1's bound on the resolution closure has landed. None of the headline theorems has been started: the Aspvall–Plass–Tarjan criterion, the Ben-Sasson–Wigderson width–size relations, the pigeonhole lower bound and Cook–Levin. The complexity half (Layers 4 and 5) is untouched.

### Notable definitions and infrastructure

- **Variables of derivable clauses**: [every variable of a clause derivable from a formula occurs in that formula](https://taucetiproject.org/docs/TauCeti/Logic/Propositional/Resolution.html#TauCeti.Propositional.Derivable.vars_subset). It confines the resolution closure of a formula with `n` variables to clauses over its `2 n` literals. That is half of what the counting bound of target 1.1 needs.

### Roadmap coverage

Layer 1 is partial. The variable-containment fact from 1.1 is proved. Still missing are the width-two closure of resolution, the closure bound `encard_derivable_le`, the implication relation with its satisfiability criterion (1.2) and the majority characterization (1.3). Layers 2 (Horn sets and renamings), 3 (width, tree size and the pigeonhole bound), 4 (polynomial time, pairing, P, NP and reductions) and 5 (codes of formulas, Cook–Levin, 3-SAT, the tractable fragments and the conflict graph) are untouched.

## The frontier

- **The resolution closure bound (1.1)**: prove that a resolvent of two clauses of width at most two has width at most two. Combined with the variable-containment lemma, this bounds the closure by `2 n² + n + 1` clauses through `Finset.card_powersetCard`. Everything else in Layer 1 and Layer 3's comparison of width with length builds on this.
- **The two-literal satisfiability criterion (1.2)**: define the implication relation of a clause set and prove `satisfiable_iff_not_reflTransGen_implies`. The finite case follows from 1.1 and the infinite case from compactness in PropositionalSatisfiability.
- **Polynomial-time composition (4.1)**: `nonempty_tm2ComputableInPolyTime_comp` on Mathlib's stack machines. Layer 4 depends on no other layer, so it can start in parallel. The README asks that the composite machine be built once, as data, and shared with CertifiedPermutationComputation, which plans the same construction.
- **Width and tree size (3.1)**: define `CNF.width`, `WidthDerivable` and `TreeDerivable`, and prove that subsumption preserves both bounds. This is what Ben-Sasson–Wigderson (3.2, 3.3) need.
- **The conflict graph (5.5)**: the equivalence of satisfiability with independent sets of prescribed size uses only clause semantics and Mathlib's simple graphs, so it is independent of the machine model and can be done at any time.
