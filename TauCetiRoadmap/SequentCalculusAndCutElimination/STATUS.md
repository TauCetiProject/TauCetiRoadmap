<!--tauceti-status:v1 {"roadmap":"SequentCalculusAndCutElimination","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"ca4ac5e4816c5ac22907f0ca387e9209eb4a88ddda97f1013f2ccea3fbaca4f5","roadmap":"SequentCalculusAndCutElimination","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SequentCalculusAndCutElimination

This file documents the status of the SequentCalculusAndCutElimination roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target the roadmap set itself is now in the tree: Gentzen's calculus with equality and its structural lemmas, soundness and completeness of the cut-free calculus for sequents and for theories, syntactic cut elimination with the tower bound and the subformula property, and Herbrand's theorem in both its forms. The only gaps are worked examples, not theorems.

### Named results

- **Soundness and completeness of LK** — a sequent has a derivation exactly when it is valid, and [every valid sequent, over an arbitrary language, has one without cuts](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.exists_cutRank_eq_zero_of_valid). Cut is therefore admissible by a semantic argument too ([`nonempty_lkDerivation_iff_valid`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.nonempty_lkDerivation_iff_valid)).
- **Completeness for theories** — a theory entails a sentence, in Mathlib's sense, exactly when finitely many of its axioms derive the sentence without cuts ([`models_iff_exists_cutRank_eq_zero`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.models_iff_exists_cutRank_eq_zero)).
- **Cut elimination with a height bound** — a derivation of cut rank `c` and height `h` becomes a cut-free derivation of the same sequent whose height is at most a tower of `c` twos topped by `h`, as in Gallier's Theorem 6.4.1, here for a calculus with equality ([`exists_cutRank_eq_zero_height_le`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/CutElimination.html#TauCeti.SequentCalculus.LKDerivation.exists_cutRank_eq_zero_height_le)).
- **Herbrand's theorem** — for quantifier-free `φ`, `∃ x₁ … xₖ, φ` is valid exactly when some finite disjunction of instances of `φ` is valid ([`isValid_exs_iff_exists_isValid_disjunction`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Herbrand.html#FirstOrder.Language.BoundedFormula.IsQF.isValid_exs_iff_exists_isValid_disjunction)). When `φ` has no equations, "valid" can be strengthened to "tautology" ([`isValid_exs_iff_exists_isTautology_disjunction`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Herbrand.html#FirstOrder.Language.BoundedFormula.IsQF.isValid_exs_iff_exists_isTautology_disjunction)).
- **The subformula property** — in a cut-free derivation every formula is atomic or an instance of a subformula of the end sequent. Atoms are exempt because the equality rules introduce new ones ([`subformula_property`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation.subformula_property)).

### Notable definitions and infrastructure

- **The calculus** — [`LKDerivation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation) is Gentzen's LK with equality on Mathlib's first-order formulas, with finite sets as sequents. Every derivation carries a height and a cut rank. Its height-preserving structural lemmas, from [substitution with weakening](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Structural.html#TauCeti.SequentCalculus.LKDerivation.exists_subst) to the inversion lemmas, carry both cut elimination and the consistency property.
- **The consistency property of unrefutable sets** — [`unrefutableConsistencyProperty`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/ConsistencyProperty.html#TauCeti.SequentCalculus.unrefutableConsistencyProperty) gathers the [Henkin sentences](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Henkin.html#FirstOrder.Language.BoundedFormula.toHenkin) of finite sets that have no cut-free refutation. It is the bridge to the infinitary model existence theorem, and completeness is built on it.
- **Language maps on derivations** — [mapping a derivation along a language map](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/LanguageMap.html#TauCeti.SequentCalculus.LKDerivation.exists_map) keeps its height and cut rank. Together with the fact that a formula mentions only finitely many symbols, this lets completeness pass from countable sublanguages to an arbitrary language.

### Roadmap coverage

All four layers are done. Layer 1 has instances and depth, the derivations and every structural lemma (1.1–1.3). Layer 2 has soundness, the consistency property of unrefutable sets, completeness of the cut-free calculus, and completeness for theories (2.1–2.4). Layer 3 has the reduction lemma, rank lowering, cut elimination with the tower bound, and the subformula property (3.1–3.4). Layer 4 has validity, disjunctions and tautologies, and both forms of Herbrand's theorem (4.1–4.3). Example modules exist for the derivations, the structural lemmas, the consistency property, instances, subformulas, validity and cut elimination. The tree has none for completeness or Herbrand's theorem.

## The frontier

- **Worked checks for Herbrand's theorem** — the README's examples are the two-instance Herbrand disjunction for `∃x (P(x) → P(f(x)))`, the drinker formula (which has no Herbrand disjunction), and `∃x (x = x)` (valid, but not tautological). None of them appears in an example module.
- **Worked checks for completeness** — `s = t, P(s) ⇒ P(t)` and Peirce's law with cut-free derivations, and the completeness-for-theories checks of 2.4. The tree has no example module for completeness, though some of these may sit in the derivation examples.
- **Beyond this roadmap** — its stated scope is exhausted. The README explicitly leaves out the natural next steps: the midsequent theorem, Craig and Beth interpolation via cut-free proofs, and Herbrand's theorem for universal theories. Taking any of them up would need a new roadmap.
