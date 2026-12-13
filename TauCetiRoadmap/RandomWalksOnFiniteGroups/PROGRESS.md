# Progress log: RandomWalksOnFiniteGroups

An append-only record of what landed on the RandomWalksOnFiniteGroups roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"adf43c27ddf8e1595de47319d12bf0af27cc197d","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#9061"],"roadmap":"RandomWalksOnFiniteGroups","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## RandomWalksOnFiniteGroups: 2026-12-01 to 2026-12-05 (`adf43c2` to `68e6e89`)

The first work on this roadmap is the Diaconis–Shahshahani [upper bound lemma](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.four_mul_sq_tvDist_div_two_le_re_plancherelSum): for any probability measure ν on a finite group, four times the squared total variation distance to the uniform law is at most the real part of the [Plancherel sum](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.plancherelSum), a sum over the nontrivial irreducible complex characters χ of χ(1) Σ ν(h)ν(k)χ(hk⁻¹) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/9061). It comes with [Plancherel's identity](https://taucetiproject.org/docs/TauCeti/Probability/FiniteGroup/UpperBoundLemma.html#MeasureTheory.Measure.card_mul_sum_sq_sub_inv_card_eq_plancherelSum), which says |G| times the squared ℓ² distance from ν to uniform equals that sum. This completes item 2.1 of the roadmap.

Two general ingredients sit outside the roadmap's own file. In the character table there is now [Plancherel's identity in character form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Table.html#TauCeti.sum_characterDegree_mul_sum_sum_mul_irreducibleCharacter_mul_inv), a consequence of column orthogonality. In total variation there is a [Cauchy–Schwarz bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.tvDist_sq_le_card_mul_sum_sq) comparing the distance on a finite type with the ℓ² distance. The lemma is stated for a single measure. Its form for convolution powers of a class function (item 2.2), and the convolution powers themselves, have not landed yet.
