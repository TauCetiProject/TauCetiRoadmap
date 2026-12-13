<!--tauceti-status:v1 {"roadmap":"SequentCalculusAndCutElimination","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the consistency property of unrefutable sets, completeness of the cut-free calculus, and completeness for theories (2.2-2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Herbrand's theorem and its equality-free tautological form (4.2, 4.3), blocked on completeness 2.3","state":"partial"}],"readme_sha":"ca4ac5e4816c5ac22907f0ca387e9209eb4a88ddda97f1013f2ccea3fbaca4f5","roadmap":"SequentCalculusAndCutElimination","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SequentCalculusAndCutElimination

This file documents the status of the SequentCalculusAndCutElimination roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The calculus and its structural lemmas (Layer 1) and syntactic cut elimination with the tower bound and the subformula property (Layer 3) are done. Soundness is proved, but completeness of the cut-free calculus, for single sequents or for theories, has not been proved. Herbrand's theorem has its definitions and the bridge between validity and tautology, but not the theorem itself.

### Named results

- **Cut elimination with a height bound** — every derivation of cut rank `c` and height `h` can be replaced by a cut-free derivation of the same sequent of height at most a tower of `c` twos topped by `h`, as in Gallier's Theorem 6.4.1, here for a calculus with equality ([`exists_cutRank_eq_zero_height_le`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/CutElimination.html#TauCeti.SequentCalculus.LKDerivation.exists_cutRank_eq_zero_height_le)).
- **The reduction lemma** — a single cut on `A` between derivations of cut rank at most some `c ≥ depth A` can be removed without raising the cut rank, at height at most `h₁ + h₂ + 1`. The extra `1` pays for the second cut an implication needs ([`exists_cutRank_le_height_le_of_cut`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/CutElimination.html#TauCeti.SequentCalculus.LKDerivation.exists_cutRank_le_height_le_of_cut)).
- **The subformula property** — in a cut-free derivation every formula is atomic or an instance of a subformula of the end sequent. Atomic formulas are exempt because the equality rules introduce new ones ([`subformula_property`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation.subformula_property)).
- **Soundness of LK** — a derivable sequent holds in every structure, on a carrier in any universe, under every assignment ([`LKDerivation.sound`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Soundness.html#TauCeti.SequentCalculus.LKDerivation.sound)).
- **Validity is tautology for equality-free formulas** — a quantifier-free formula without equations is valid exactly when it is true under every truth assignment to its atoms, proved through the free structure on terms. This is the step that turns Herbrand's theorem into its tautological form ([`isValid_iff_isTautology`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Valid.html#FirstOrder.Language.BoundedFormula.isValid_iff_isTautology)).

### Notable definitions and infrastructure

- **The calculus** — [`LKDerivation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation) is Gentzen's LK with equality on Mathlib's first-order formulas. Sequents are finite sets, equality enters through reflexivity and replacement rules, and every derivation has a [height](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation.height) and a [cut rank](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation.cutRank) for the cut elimination argument to measure.
- **Height-preserving structural lemmas** — [substitution with weakening](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Structural.html#TauCeti.SequentCalculus.LKDerivation.exists_subst), the inversion lemmas such as [inversion of right implication](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Structural.html#TauCeti.SequentCalculus.LKDerivation.exists_impR_inversion), and the [identity lemma](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Structural.html#TauCeti.SequentCalculus.LKDerivation.exists_cutRank_eq_zero_of_mem). They carried the reduction lemma, and they are the contrapositive rules the planned consistency property needs.
- **Instances of formulas** — [`inst`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Instance.html#FirstOrder.Language.BoundedFormula.inst) fills the bound positions of a formula with terms, without capture, and keeps the formula's [depth](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Instance.html#FirstOrder.Language.BoundedFormula.depth). The quantifier rules, the subformula property and the statement of Herbrand's theorem are all written in terms of instances.

### Roadmap coverage

Layers 1 and 3 are done: instances and depth, the derivations, and all the structural lemmas (1.1–1.3), then the reduction lemma, the rank-lowering step, cut elimination with the tower bound, and the subformula property (3.1–3.4). Layer 2 is partial. Soundness (2.1) is proved, but the consistency property of unrefutable sets (2.2), completeness of the cut-free calculus (2.3) and completeness for theories (2.4) have not landed, so cut admissibility is known only through Layer 3. Layer 4 is partial. The definitions of 4.1 (validity, disjunctions, truth assignments, tautologies, equality-free formulas) are in place, but neither form of Herbrand's theorem (4.2, 4.3) has been proved.

## The frontier

- **The consistency property of unrefutable sets (2.2)** — show that finite sets of sentences of `L[[ℕ]]` with no cut-free refutation satisfy every clause of Tau Ceti's `ConsistencyProperty`. Each clause is the contrapositive of a rule or of an inversion lemma, and all of those are now available.
- **Completeness of the cut-free calculus (2.3)** — every valid sequent has a derivation without cuts. This needs 2.2, the restriction of a sequent to the countable sublanguage of its symbols, and Tau Ceti's model existence theorem.
- **Completeness for theories (2.4)** — `T ⊨ᵇ φ` exactly when some finite part of `T` derives `φ` without cuts. Once 2.3 is in place, this is short work with Mathlib's `Theory.models_iff_finset_models`.
- **Herbrand's theorem (4.2)** — `∃x⃗ φ` with `φ` quantifier-free is valid exactly when some finite disjunction of instances of `φ` is valid. The subformula property is ready. What remains is completeness (2.3), to get a cut-free derivation of `⇒ φ.exs`, and the induction that collects the witnessing terms.
- **Herbrand's theorem for equality-free formulas (4.3)** — given 4.2, this should need little beyond the existing equivalence of validity and tautology. Disjunctions of instances of a quantifier-free, equality-free formula are again quantifier-free and equality-free.
