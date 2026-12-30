<!--tauceti-status:v1 {"roadmap":"TableauAlgorithms","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"skew Knuth reading word; Knuth-invariance of standardization; dual Greene, shapes, Erdős–Szekeres, counts (§1.3); P(xw) = x → P(w) and row–column commutation","state":"partial"},{"id":"Layer 2","remaining":"cone paths (§2.2); jeu de taquin equivalence, slide growth diagrams, Δ and evacuation by reflection, tableau promotion (§§2.1, 2.3–2.5)","state":"partial"},{"id":"Layer 3","remaining":"involution and odd-column counts (§3.1), dual RSK (§3.2), inversion poset layers (§3.3)","state":"partial"}],"readme_sha":"205fc0d3dfeef937f0fe4ccce67d611254984f099d2252b05f9ebabfd1711841","roadmap":"TableauAlgorithms","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: TableauAlgorithms

This file documents the status of the TableauAlgorithms roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: promotion and evacuation of linear extensions, with Schützenberger's theorem. Layers 1 and 3 are substantially done. The Knuth classes, standardization, the first row, column insertion, symmetric RSK and Fomin's growth diagram of a permutation are all in. The Greene-type invariants, dual RSK and the involution counts are still open. In Layer 2 only the chain description of skew tableaux exists. Jeu de taquin has not begun, and I found no slides of skew tableaux anywhere in the tree.

### Named results

**Schützenberger's theorem** — for a finite poset, evacuation and dual evacuation of linear extensions are involutions, `∂^p = ε* ∘ ε` and `∂ ∘ ε ∘ ∂ = ε`: [`promotion_pow_eq_dualEvacuation_mul_evacuation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Promotion/Basic.html#TauCeti.LinExt.promotion_pow_eq_dualEvacuation_mul_evacuation), [`evacuation_mul_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Promotion/Basic.html#TauCeti.LinExt.evacuation_mul_self), [`promotion_mul_evacuation_mul_promotion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LinearExtension/Promotion/Basic.html#TauCeti.LinExt.promotion_mul_evacuation_mul_promotion).

**Knuth classes are insertion classes** — two words are Knuth equivalent exactly when they have the same insertion tableau, and each class contains the reading word of exactly one tableau: [`knuthEquiv_iff_robinsonSchensted_fst_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.knuthEquiv_iff_robinsonSchensted_fst_eq), [`existsUnique_isTableauRows_knuthEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.existsUnique_isTableauRows_knuthEquiv).

**The plactic monoid is the monoid of tableaux** — taking insertion tableaux is a bijection from the plactic monoid onto tableaux, under which the product inserts the reading word of the second tableau into the first: [`Plactic.equivTableauRows`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/KnuthEquiv.html#TauCeti.Plactic.equivTableauRows).

**Fomin's growth diagram of a permutation** — the shapes obtained by inserting the letters below `k` among the first `i` letters satisfy Fomin's local rules, the rules determine the diagram, and inverting the permutation reflects it: [`IsRSKGrowth.eq_rskGrowth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Growth.html#Equiv.Perm.IsRSKGrowth.eq_rskGrowth), [`rskGrowth_inv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Growth.html#Equiv.Perm.rskGrowth_inv).

**Symmetric RSK** — a two-line array is symmetric exactly when its insertion and recording tableaux coincide, so symmetric arrays correspond to single tableaux: [`robinsonSchenstedKnuth_fst_eq_snd_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Symmetry.html#TauCeti.robinsonSchenstedKnuth_fst_eq_snd_iff), [`robinsonSchenstedKnuthSymmetricEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Symmetry.html#TauCeti.robinsonSchenstedKnuthSymmetricEquiv).

### Notable definitions and infrastructure

- **Insertion with its inverse.** [Column insertion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/ColumnInsertion.html#TauCeti.colInsert) is dual row insertion into the columns. Reverse insertion from a corner makes [row insertion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Basic.html#TauCeti.rowInsertEquiv) and [dual row insertion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/DualRowInsertion.html#TauCeti.dualRowInsertEquiv) bijections onto pairs of a tableau and a corner.
- **Skew tableaux as chains.** Standard skew tableaux are [saturated chains in Young's lattice](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/StandardTableau/Skew/Chain.html#TauCeti.SkewStandardYoungTableau.chainEquiv), semistandard ones are [chains of horizontal strips](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/Chain.html#TauCeti.BoundedSkewSSYT.chainEquiv) recording the content, and standard skew tableaux are [linear extensions of the skew cells](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/PPartition.html#TauCeti.SkewStandardYoungTableau.linearExtensionEquiv).
- **The plactic monoid** [`Plactic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Plactic.html#TauCeti.Plactic), the quotient of the free monoid by the Knuth relations, with weak inequalities for repeated letters.

### Roadmap coverage

- **Layer 0 is done.** §0.1 and §0.2 are both in, including promotion by the sliding chain, the recursion for evacuation, duality and naturality.
- **Layer 1 is partial.**
  - §1.1 is done except for the Knuth reading word of skew tableaux.
  - §1.2 is done except two things: that standardization preserves Knuth equivalence, and the statement about the standardization of skew tableaux.
  - Of §1.3 only the first row is in. The dual Greene theorem, the shape criteria, Erdős–Szekeres and the counts by longest subsequence are not.
  - §1.4 has dual row insertion, column insertion and the reverse insertions. Still missing are `P(x w) = x → P(w)` and the commutation of row and column insertion.
- **Layer 2 is partial.** §2.2 is done except for the cone-path equivalence. §§2.1 and 2.3–2.5 have not begun.
- **Layer 3 is partial.**
  - §3.1 has symmetric RSK, but not the involution count or the odd-column count.
  - §3.2 (dual RSK) has not begun.
  - §3.3 has the growth diagram and its local rules, but not the inversion poset and its layers.

## The frontier

- **Column insertion and the insertion tableau (§1.4).** Column insertion is defined. What remains is that the reading word of `x → T` is Knuth equivalent to `x` followed by that of `T`, hence `P(x w) = x → P(w)`, and that row and column insertion commute.
- **Dual RSK (§3.2).** Dual row insertion and its inverse bijection at corners are in place. What remains is to define `RSK*` on `0`-`1` matrices, prove the bijection onto pairs with `Pᵗ` and `Q` tableaux, and derive the count `Σ_ξ K_(ξᵗ μ) K_(ξ ν)`.
- **Involutions and fixed points (§3.1).** Symmetric RSK and the involution criterion are available. Still missing: `Σ f^λ` counts involutions, and the trace of a symmetric matrix is the number of odd columns of its tableau.
- **Greene invariants (§1.3).** The tree has no `maxUnionLength` or dual Greene theorem. I also could not find Greene's theorem for increasing subsequences, which the README expects from SchurWeyl §7.1.
- **Jeu de taquin (Layer 2).** This is blocked on the slides and rectification of skew tableaux that SchurWeyl §7.1 is to supply. I found neither in the tree. The skew Knuth reading word of §1.1, as the reverse of the existing [`readingWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/SkewTableau/Basic.html#TauCeti.SkewSemistandardYoungTableau.readingWord), can be done now.
