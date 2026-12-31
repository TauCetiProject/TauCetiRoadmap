<!--tauceti-status:v1 {"roadmap":"TableauAlgorithms","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"Knuth-invariance of standardization (§1.2); counts of permutations by longest increasing/decreasing subsequence (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"JdtEquiv, rect = P(reading word), restriction and relabelling (§2.1); slide growth diagrams (§2.3); Δ and evacuation by reflection (§2.4); tableau promotion (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"involution and odd-column counts (§3.1); dual RSK bijection and Kostka count (§3.2); inversion poset layers (§3.3)","state":"partial"}],"readme_sha":"205fc0d3dfeef937f0fe4ccce67d611254984f099d2252b05f9ebabfd1711841","roadmap":"TableauAlgorithms","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: TableauAlgorithms

This file documents the status of the TableauAlgorithms roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: promotion and evacuation of linear extensions, with Schützenberger's theorem. Layer 1 is done apart from two items. The Knuth classes, the plactic monoid, Greene's theorem in both forms, Erdős–Szekeres and insertion from both ends of a word are all in. Layers 2 and 3 are partial. Skew tableaux are chains and cone paths, slides preserve Knuth classes, and dual RSK is defined, but jeu de taquin equivalence, evacuation of tableaux and the matrix bijections and counts have not begun.

### Named results

**Schützenberger's theorem** — for a finite poset, evacuation and dual evacuation of linear extensions are involutions, with `∂^p = ε* ∘ ε` and `∂ ∘ ε ∘ ∂ = ε`: [`promotion_pow_eq_dualEvacuation_mul_evacuation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Promotion/Basic.html#TauCeti.LinExt.promotion_pow_eq_dualEvacuation_mul_evacuation), [`promotion_mul_evacuation_mul_promotion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Promotion/Basic.html#TauCeti.LinExt.promotion_mul_evacuation_mul_promotion).

**Knuth classes are insertion classes** — two words are Knuth equivalent exactly when they have the same insertion tableau, so the plactic monoid is in bijection with tableaux: [`knuthEquiv_iff_robinsonSchensted_fst_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.knuthEquiv_iff_robinsonSchensted_fst_eq), [`Plactic.equivTableauRows`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.Plactic.equivTableauRows).

**Greene's theorem and its dual** — the largest union of `k` weakly increasing subsequences of a word has as many letters as the first `k` rows of its insertion tableau, and the largest union of `k` strictly decreasing ones as many as its first `k` columns: [`maxUnionLength_le_eq_sum_rowLen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/GreeneTheorem.html#List.maxUnionLength_le_eq_sum_rowLen), [`maxUnionLength_gt_eq_sum_colLen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/GreeneTheorem.html#List.maxUnionLength_gt_eq_sum_colLen).

**The Erdős–Szekeres theorem** — a word longer than `pq` has a weakly increasing subsequence longer than `p` or a strictly decreasing one longer than `q`: [`lt_maxUnionLength_or_lt_maxUnionLength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/GreeneTheorem.html#List.lt_maxUnionLength_or_lt_maxUnionLength).

**Fomin's growth diagram of a permutation** — the local rules determine the diagram, inverting the permutation reflects it, and its two far edges are the chains of the insertion and recording tableaux: [`IsRSKGrowth.eq_rskGrowth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Growth.html#Equiv.Perm.IsRSKGrowth.eq_rskGrowth), [`rskGrowth_inv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Growth.html#Equiv.Perm.rskGrowth_inv), [`initialDiagram_snd_fst_rsk_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/SaturatedChain.html#Equiv.Perm.initialDiagram_snd_fst_rsk_apply).

### Notable definitions and infrastructure

- **Insertion from both ends.** Putting a letter in front of a word column inserts it, `P(x w) = x → P(w)` ([`robinsonSchensted_cons_fst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/ColumnInsertion.html#TauCeti.robinsonSchensted_cons_fst)), and [row and column insertion commute](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/ColumnInsertion.html#List.IsTableauRows.rowInsert_colInsert).
- **The skew Knuth reading word and slides.** The [Knuth reading word](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/KnuthReadingWord.html#TauCeti.SkewSemistandardYoungTableau.knuthReadingWord) of a skew tableau determines it within its shape. A single inward [slide](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/Slide/Basic.html#TauCeti.SkewSemistandardYoungTableau.slide) [preserves its Knuth class](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/Slide/KnuthEquiv.html#TauCeti.SkewSemistandardYoungTableau.knuthEquiv_knuthReadingWord_slide).
- **The triangle of shapes.** For a word of natural numbers, [`shapeTriangle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Triangle.html#List.shapeTriangle) obeys [Fomin's local rule](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Triangle.html#List.covBy_and_covBy_shapeTriangle_iff) for letters occurring once, and its row `k = 0` determines the word up to Knuth equivalence.

### Roadmap coverage

- **Layer 0 is done.**
- **Layer 1 is partial.** §§1.1 and 1.4 are done. §1.2 lacks only the Knuth invariance of standardization, for which I found no declaration. §1.3 lacks only the counts of permutations by longest subsequence.
- **Layer 2 is partial.**
  - §2.2 is done, now including the [cone-path equivalence](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/StandardTableau/ConePath.html#TauCeti.StandardYoungTableau.conePathEquiv) and its count.
  - §2.1 has only the Knuth invariance of a single slide.
  - §2.4 has the triangle of shapes for words with its local rule, but not `Δ`, the large-letter lemma in rectification form, or the reflection.
  - §§2.3 and 2.5 have not begun.
- **Layer 3 is partial.**
  - §3.1 has symmetric RSK, but neither the involution count nor the odd-column count.
  - §3.2 has dual RSK with its shape, tableau and content properties and `Pᵗ = P(reverse)`, but not the bijection or the Kostka count.
  - §3.3 has the growth diagram, but not the inversion poset and its layers.

## The frontier

- **Dual RSK as a bijection (§3.2).** What remains is to restrict to `0`-`1` matrices, prove that `A ↦ (P, Q)` is a bijection onto pairs with `Pᵗ` and `Q` tableaux, using the reverse dual row insertion already in place, and derive `Σ_ξ K_(ξᵗ μ) K_(ξ ν)`.
- **Jeu de taquin equivalence (§2.1).** Slides and their Knuth invariance exist. What remains: define `JdtEquiv`, prove `rect T = P(knuthReadingWord T)`, the staircase tableau `T_w`, restriction to `[a, b)`, relabelling and descent invariance. I found no rectification in the tree; the README expects it from SchurWeyl §7.1.
- **Involutions and fixed points (§3.1).** `Σ f^λ` counts involutions, and the trace of a symmetric matrix is the number of odd columns of its tableau.
- **Evacuation by reflection and tableau promotion (§§2.3–2.5).** The triangle of shapes is ready. Missing are `Δ`, the growth diagrams of slides and the identification with Layer 0's promotion. I found no evacuation of tableaux in the tree, so this waits on SchurWeyl §7.2 or on a local definition.
- **Remaining small items.** These are the Knuth invariance of standardization (§1.2), the counts by longest subsequence (§1.3) and the layers of the inversion poset (§3.3).
