<!--tauceti-status:v1 {"roadmap":"SequentCalculusAndCutElimination","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"worked checks only: cut-free derivations of s = t, P(s) ⇒ P(t) and Peirce's law, and the 2.4 checks","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"ca4ac5e4816c5ac22907f0ca387e9209eb4a88ddda97f1013f2ccea3fbaca4f5","roadmap":"SequentCalculusAndCutElimination","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SequentCalculusAndCutElimination

This file documents the status of the SequentCalculusAndCutElimination roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target the roadmap set itself is in the tree: Gentzen's calculus with equality and its structural lemmas, soundness and completeness of the cut-free calculus for sequents and for theories, syntactic cut elimination with the tower bound and the subformula property, and Herbrand's theorem in both its forms. Herbrand's theorem now has its worked examples too. What remains is a few worked checks, not theorems.

### Named results

- **Soundness and completeness of LK** — a sequent has a derivation exactly when it is valid, and [every valid sequent, over an arbitrary language, has one without cuts](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.exists_cutRank_eq_zero_of_valid). So cut is also admissible by a semantic argument ([`nonempty_lkDerivation_iff_valid`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.nonempty_lkDerivation_iff_valid)).
- **Completeness for theories** — a theory entails a sentence, in Mathlib's sense, exactly when finitely many of its axioms derive the sentence without cuts ([`models_iff_exists_cutRank_eq_zero`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Completeness.html#TauCeti.SequentCalculus.models_iff_exists_cutRank_eq_zero)).
- **Cut elimination with a height bound** — a derivation of cut rank `c` and height `h` becomes a cut-free derivation of the same sequent. Its height is at most a tower of `c` twos topped by `h`, as in Gallier's Theorem 6.4.1, but here for a calculus with equality ([`exists_cutRank_eq_zero_height_le`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/CutElimination.html#TauCeti.SequentCalculus.LKDerivation.exists_cutRank_eq_zero_height_le)).
- **Herbrand's theorem** — for quantifier-free `φ`, `∃ x₁ … xₖ, φ` is valid exactly when some finite disjunction of instances of `φ` is valid ([`isValid_exs_iff_exists_isValid_disjunction`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Herbrand.html#FirstOrder.Language.BoundedFormula.IsQF.isValid_exs_iff_exists_isValid_disjunction)). When `φ` has no equations, "valid" can be strengthened to "tautology" ([`isValid_exs_iff_exists_isTautology_disjunction`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Herbrand.html#FirstOrder.Language.BoundedFormula.IsQF.isValid_exs_iff_exists_isTautology_disjunction)). Worked examples show that both hypotheses are needed: the drinker formula fails quantifier-freeness and `∃x (x = x)` fails equality-freeness (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17473).
- **The subformula property** — in a cut-free derivation every formula is atomic or an instance of a subformula of the end sequent. Atoms are exempt because the equality rules introduce new ones ([`subformula_property`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation.subformula_property)).

### Notable definitions and infrastructure

- **The calculus** — [`LKDerivation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Derivation.html#TauCeti.SequentCalculus.LKDerivation) is Gentzen's LK with equality on Mathlib's first-order formulas, with finite sets as sequents. Every derivation carries a height and a cut rank. Its height-preserving structural lemmas, from [substitution with weakening](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Structural.html#TauCeti.SequentCalculus.LKDerivation.exists_subst) to the inversion lemmas, support both cut elimination and the consistency property.
- **The consistency property of unrefutable sets** — [`unrefutableConsistencyProperty`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/ConsistencyProperty.html#TauCeti.SequentCalculus.unrefutableConsistencyProperty) collects the [Henkin sentences](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/Henkin.html#FirstOrder.Language.BoundedFormula.toHenkin) of finite sets that have no cut-free refutation. It connects the calculus to the infinitary model existence theorem, and completeness is built on it.
- **Language maps on derivations** — [mapping a derivation along a language map](https://taucetiproject.org/docs/TauCeti/ModelTheory/SequentCalculus/LanguageMap.html#TauCeti.SequentCalculus.LKDerivation.exists_map) keeps its height and cut rank. A formula also mentions only finitely many symbols, and together these let completeness pass from countable sublanguages to an arbitrary language.

### Roadmap coverage

All four layers are done. Layer 1 has instances and depth, the derivations and every structural lemma (1.1–1.3). Layer 2 has soundness, the consistency property of unrefutable sets, completeness of the cut-free calculus, and completeness for theories (2.1–2.4). Layer 3 has the reduction lemma, rank lowering, cut elimination with the tower bound, and the subformula property (3.1–3.4). Layer 4 has validity, disjunctions and tautologies, and both forms of Herbrand's theorem (4.1–4.3). There are example modules for the derivations, the structural lemmas, the consistency property, instances, subformulas, validity, cut elimination and now Herbrand's theorem. There is none for completeness.

## The frontier

- **Worked checks for completeness** — the README asks for cut-free derivations of `s = t, P(s) ⇒ P(t)` and of Peirce's law, and for the completeness-for-theories checks of 2.4. The tree has no example module for completeness, and no example mentions Peirce's law.
- **Cut-rank examples** — Layer 3's examples also ask for `¬¬p ⇒ ¬¬p`, `¬¬p ⇒ p` and Peirce's law, with their heights at each cut rank. A cut-elimination example module exists, but it is unclear whether it covers these sequents, and Peirce's law does not appear in it.
- **Beyond this roadmap** — its stated scope is exhausted. The README explicitly leaves out the natural next steps: the midsequent theorem, Craig and Beth interpolation via cut-free proofs, and Herbrand's theorem for universal theories. Taking any of them up would need a new roadmap.
