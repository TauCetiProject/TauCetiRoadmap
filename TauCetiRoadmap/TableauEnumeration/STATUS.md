<!--tauceti-status:v1 {"roadmap":"TableauEnumeration","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 skew descents and principal specializations, §1.3 Cauchy expansions, §1.4 items 2–4, the §1.5 Narayana count, the §1.1 longest-subsequence refinement","state":"partial"},{"id":"Layer 2","remaining":"§2.2 item 6 (border strips with given row lengths, translates) and item 7 (staircase Schur function in odd power sums)","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"d6e75d3e4831e8a02df9a9718f7c28299ae3e5b74c531a2103e505c5c0294b33","roadmap":"TableauEnumeration","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: TableauEnumeration

This file documents the status of the TableauEnumeration roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The character layer is done except for two side results, and the core of the descent layer is in place: RSK carries descents to the tableaux, which gives the counts of pairs of descent sets and the double Eulerian identity. Descents of skew tableaux, the quasisymmetric Cauchy expansions and everything about Littlewood–Richardson coefficients by rectification have not begun.

### Named results

- **The Murnaghan–Nakayama rule by border-strip tableaux.** On a straight shape λ, the signed count of border-strip tableaux of type α is the Specht character value χ^λ(ρ), for any ordering α of the parts of ρ ([`skewCharacter_bot_eq_spechtCharValue`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/SkewCharacter.html#TauCeti.skewCharacter_bot_eq_spechtCharValue)).
- **Skew characters as Schur coefficients.** s_μ · p_ρ = Σ_λ χ^(λ/μ)(ρ) s_λ in the ring of symmetric functions ([`of_stableSchur_mul_of_stablePsumPart`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/BorderStrip.html#TauCeti.SymmetricFunction.of_stableSchur_mul_of_stablePsumPart)). Together with the Hall inner product form, this gives independence of the order of the type and the expansion χ^(λ/μ) = Σ_ν c^λ_(μν) χ^ν ([`skewCharacter_eq_sum_natCard_lrTableau_mul_spechtCharValue`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/SkewCharacter.html#TauCeti.skewCharacter_eq_sum_natCard_lrTableau_mul_spechtCharValue)).
- **Pairs of descent sets.** The permutations σ with Des(σ⁻¹) = S and Des(σ) = T number Σ_λ d_λ(S) d_λ(T). The transposed form and the one-descent-set count are also proved ([`card_perm_descentSet_pair`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Descent.html#TauCeti.card_perm_descentSet_pair)).
- **The double Eulerian identity.** The joint distribution of maj(σ⁻¹) and maj(σ) is a sum over partitions λ of products of major-index generating functions of SYT(λ) ([`sum_perm_pow_maj_inv_mul_pow_maj`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Descent.html#TauCeti.sum_perm_pow_maj_inv_mul_pow_maj)).
- **Reverse and ordinary skew tableaux are equinumerous.** For every content and skew shape, fillings that weakly decrease along rows and strictly decrease down columns are as many as semistandard ones ([`natCard_reverseSkewTableau_content_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Symmetric.html#TauCeti.natCard_reverseSkewTableau_content_eq)).

### Notable definitions and infrastructure

- **Border-strip tableaux** ([`BorderStripTableau`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/BorderStripTableau.html#TauCeti.BorderStripTableau)) are chains of rim hooks. They can be split off at their first hook, which turns statements about skew characters into the one-hook rim-hook rule.
- **Descents of the RSK tableaux.** The recording tableau carries the descents of σ and the insertion tableau those of σ⁻¹ ([`descents_snd_snd_rsk_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Schensted/Descent.html#Equiv.Perm.descents_snd_snd_rsk_apply)). Every descent count over permutations in Layer 1 passes through this.
- **Two-row tableaux as Dyck words.** The standard tableaux of shape (n, n) correspond to Dyck words ([`dyckWordEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/DyckWord.html#TauCeti.StandardYoungTableau.dyckWordEquiv)), and under this correspondence descents become peaks.

### Roadmap coverage

**Layer 2** is partial. §2.1 on reverse skew tableaux is done, including the comparison with straight shapes and complementation. §2.2 items 1–5 are done. Item 6 is open: border strips with prescribed row lengths, unique up to translation. Item 7 is open: the staircase Schur function in the odd power sums. The tree has rim hooks determined by size and bottom row, but not the row-length construction.

**Layer 1** is partial. In §1.1, the descents of the RSK tableaux and the three descent-set counts are done; the refinement by longest increasing and decreasing subsequences is not found. In §1.4, item 1 is done and items 2–4 (the hook-length form and the product and exponential generating functions) are not found. In §1.5, descents are identified with peaks, but the Narayana count of tableaux is not stated. §1.2 (descent symmetry and principal specializations on skew shapes) and §1.3 (quasisymmetric expansions of the Cauchy elements) are not found.

**Layer 3** is untouched. The tree has no rectification count, BZ patterns or intertwining numbers. It also has no jeu de taquin equivalence, which §3.1 needs from TableauAlgorithms.

## The frontier

- **The Narayana count for two-row tableaux (§1.5).** What remains is to combine [peaks are descents](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/DyckWord.html#TauCeti.StandardYoungTableau.numPeaks_toDyckWord) with [Dyck words counted by peaks](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#TauCeti.card_dyckWord_numPeaks), then sum over k to recover f^(n,n).
- **The closed forms of the double Eulerian identity (§1.4 items 2–4).** The hook-length form should follow from item 1 and [the major-index formula](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MajorIndex.html#YoungDiagram.sum_pow_majorIndex_mul_prod_hookLength). The product and exponential series also need the skew principal specialization of §1.2.
- **The last two character results (§2.2 items 6–7).** These are the construction of a border strip with given row lengths, with uniqueness up to translation, and the vanishing of χ^δ on types with an even part.
- **Descents on skew shapes and the Cauchy expansions (§§1.2–1.3, §1.1 refinement).** Gessel's expansion of skew Schur functions and the stable principal specialization of F_α are in the tree as suppliers. The descent symmetry on skew shapes, ps_q(s_(λ/μ)) and the expansion (ι ⊗ ι)(C_n) still have to be stated and proved.
- **The rectification count (§3.1).** This is blocked on jeu de taquin equivalence and rectification of skew tableaux from TableauAlgorithms and SchurWeyl §7.1, neither of which appears in the tree. §§3.2–3.3 come after it.
