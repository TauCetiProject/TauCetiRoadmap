# Progress log: CharacterizationsOfTheNormalLaw

An append-only record of what landed on the CharacterizationsOfTheNormalLaw roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"abe013468576dad3dcaf72a40a63cae81f466fb2","prs":[59492],"roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
## CharacterizationsOfTheNormalLaw: 2026-12-14 to 2026-12-14 (`abe0134` to `12b6876`)

The roadmap's first result is its §2.1, "a tail recursion gives all moments" (TauCeti#59492). The tail of a real random variable is `N(x) = P(|X| ≥ x)`. Suppose that for every `q ∈ (0, 1)` the inequality `N(Cx) ≤ q N(x)` holds for all large `x`. Then [`memLp_of_tail_le_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.memLp_of_tail_le_mul) shows that `X` has finite moments of every finite order. It is stated for an almost everywhere measurable function on any finite measure space, which is slightly more general than the README's law on `ℝ`. The proof runs through [a polynomial decay bound](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.isBigO_measureReal_le_abs_of_tail_le_mul), `N(x) = O(x^(-a))` for every `a`. The degenerate dilations `C ≤ 1` are handled separately: there the tail [vanishes eventually](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.eventually_measureReal_le_abs_eq_zero_of_tail_le_mul). An elementary [dilation lemma](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Archimedean/Dilation.html#TauCeti.le_of_mem_Ici_of_map_mul_le) carries a bound on `[x₁, Cx₁)` to all of `[x₁, ∞)`.

This is the moment step that the Darmois–Skitovich theorem and the sample-mean characterization both open with, applied to the maximum `maxᵢ |Xᵢ|`. None of the named characterizations has landed yet. Cramér's decomposition theorem, Marcinkiewicz's theorem and the rest of Layer 2 are still to come.
