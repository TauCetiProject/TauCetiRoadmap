<!--tauceti-status:v1 {"roadmap":"TableauAlgorithms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: promotion and evacuation of linear extensions and Schützenberger's theorem","state":"partial"},{"id":"Layer 1","remaining":"skew Knuth reading word, Knuth-class uniqueness and plactic bijection, small-letter lemma; §§1.2–1.4","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"involution count and odd columns (§3.1), dual RSK (§3.2), inversion poset and RSK growth diagrams (§3.3)","state":"partial"}],"readme_sha":"205fc0d3dfeef937f0fe4ccce67d611254984f099d2252b05f9ebabfd1711841","roadmap":"TableauAlgorithms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: TableauAlgorithms

This file documents the status of the TableauAlgorithms roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The swap operators on linear extensions (§0.1) are done, and so is most of the Knuth-class part of §1.1. Half of the symmetric-matrix part of Layer 3 is already in the library. Promotion and evacuation, standardization, Greene invariants, column insertion, all of Layer 2 (jeu de taquin, chains, growth diagrams), dual RSK and the permutation growth diagram have not begun.

### Named results

**The reading word of the insertion tableau.** Every word is Knuth equivalent to the Knuth reading word of its insertion tableau: [`knuthEquiv_rowsKnuthReadingWord_robinsonSchensted`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.knuthEquiv_rowsKnuthReadingWord_robinsonSchensted). It follows that words with the same insertion tableau are Knuth equivalent.

**Recovering a tableau from its reading word.** Inserting the reading word of a tableau returns the tableau, so the reading word is injective on tableaux of all shapes together: [`robinsonSchensted_rowsKnuthReadingWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#List.IsTableauRows.robinsonSchensted_rowsKnuthReadingWord), [`injOn_rowsKnuthReadingWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.injOn_rowsKnuthReadingWord).

**Stanley's promotion-word identities.** In any monoid whose `τ_i` square to one and commute at distance, `γ_j² = (γ*_j)² = 1`, `δ_j γ_j δ_j = γ_j` and `δ_j^(j+1) = γ_j γ*_j`: [`deltaWord_pow_succ_eq_gammaWord_mul_gammaStarWord`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/PromotionWord.html#TauCeti.deltaWord_pow_succ_eq_gammaWord_mul_gammaStarWord). This is the algebraic content of Schützenberger's theorem.

**Transitivity of the swap action.** Any two linear extensions of a finite poset are related by a word in the `τ_i`. Equivalently, the Coxeter group acts transitively: [`isPretransitive_range_promotionGroupHom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/PromotionGroup.html#TauCeti.LinExt.isPretransitive_range_promotionGroupHom).

**Symmetric RSK.** A two-line array is symmetric exactly when its insertion and recording tableaux coincide: [`robinsonSchenstedKnuth_fst_eq_snd_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Symmetry.html#TauCeti.robinsonSchenstedKnuth_fst_eq_snd_iff). With [`robinsonSchenstedKnuthSymmetricEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Symmetry.html#TauCeti.robinsonSchenstedKnuthSymmetricEquiv), this makes symmetric arrays correspond to single tableaux.

### Notable definitions and infrastructure

- **The plactic monoid** [`Plactic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Plactic.html#TauCeti.Plactic) is the quotient of the free monoid by the congruence the Knuth relations generate. That congruence is shown to be [Knuth equivalence](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Plactic.html#List.KnuthEquiv) of words, with weak inequalities so that repeated letters work. Monotone relabelling and deletion above or below a threshold are already available for the small-letter lemma.
- **The swap operators** [`LinExt.tau`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Tau.html#TauCeti.LinExt.tau) and the homomorphism [`promotionGroupHom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/PromotionGroup.html#TauCeti.LinExt.promotionGroupHom) give the setting in which promotion and evacuation become words in the `τ_i`.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 is done. §0.2 has not begun: the tree has no promotion or evacuation of linear extensions.
- **Layer 1 is partial.** §1.1 is done except for three things:
  - the Knuth reading word of skew tableaux;
  - uniqueness of the tableau in a Knuth class, with the bijection from the plactic monoid onto tableaux and its product;
  - the small-letter lemma.

  Of §1.2 only the existing monotone-relabelling law [`robinsonSchensted_map`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/RobinsonSchensted.html#TauCeti.robinsonSchensted_map) is there. §§1.3–1.4 (dual Greene, the first row, Erdős–Szekeres, column insertion) are not begun.
- **Layer 2 is untouched.** The tree has no jeu de taquin equivalence, no chain equivalences, no growth diagrams and no triangle of shapes.
- **Layer 3 is partial.** The first two bullets of §3.1 are in the library. The involution count, the fixed-point and odd-column count, dual RSK (§3.2) and the inversion poset with Fomin's growth diagram (§3.3) are not.

## The frontier

- **Promotion and evacuation of linear extensions (§0.2).** Define `∂` by the sliding chain and `ε` recursively, and show they are the actions of `δ_(p−1)` and `γ_(p−1)`. Schützenberger's theorem then follows from the word identities already proved.
- **Small-letter lemma (§1.1).** Deletion preserves Knuth equivalence, but the statement about the insertion tableau of the letters below `k` is not in the tree.
- **Knuth classes and the plactic bijection (§1.1).** This needs the converse: Knuth equivalent words have the same insertion tableau. It is the SchurWeyl §7.1 supplier, and I could not find it in the tree. With it, uniqueness and the bijection from the plactic monoid onto tableaux are short.
- **Knuth reading word of skew tableaux (§1.1).** Define it as the reverse of the existing Littlewood–Richardson [`readingWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/Basic.html#TauCeti.SkewSemistandardYoungTableau.readingWord). This is the entry point to Layer 2, which also waits on SchurWeyl's slides.
- **Involutions and fixed points (§3.1).** Symmetric RSK is available. What remains is to show that `Σ f^λ` counts involutions and that the trace of a symmetric matrix is the number of odd columns of its tableau.
