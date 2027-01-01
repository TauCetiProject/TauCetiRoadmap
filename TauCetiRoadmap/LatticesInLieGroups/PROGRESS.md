# Progress log: LatticesInLieGroups

An append-only record of what landed on the LatticesInLieGroups roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"bbc04e8767532ab27fd6bee909bdf03d8fb7fcd5","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#24313"],"roadmap":"LatticesInLieGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
## LatticesInLieGroups: 2026-12-31 to 2026-12-31 (`bbc04e8` to `fedcf53`)

The roadmap's first named theorem is in: every Lie group has a Zassenhaus neighbourhood, a neighbourhood of the identity such that, for every discrete subgroup, the elements lying in it generate a nilpotent group ([`exists_mem_nhds_one_isNilpotent_closure_of_lieGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Zassenhaus.html#ModelWithCorners.exists_mem_nhds_one_isNilpotent_closure_of_lieGroup), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/24313). It is more general than the roadmap asks. The base field is any nontrivially normed field and the group only needs to be `C¹` over `ℝ` or `ℂ` and analytic otherwise, so `p`-adic Lie groups are covered, and no linearity, connectedness or finite dimension is assumed. Instead of the logarithm estimate the roadmap sketches, the proof uses the fact that in a chart the commutator has zero derivative at the identity ([`hasStrictFDerivAt_extChartAt_commutatorElement`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/PowerMap.html#ModelWithCorners.hasStrictFDerivAt_extChartAt_commutatorElement)). So a commutator of small elements is at most half as far from the identity as its second entry, and discreteness kills all long iterated commutators.

The supporting work is a little calculus. It gives a strict-differentiability lemma at the smoothness threshold, a chart criterion for strict derivatives of maps on products, and the computation of the derivatives of multiplication and of power maps in coordinates. What is still missing from the Zassenhaus section is its second form, in which the small elements of a discrete subgroup lie in a connected nilpotent immersed subgroup. Auslander's theorem needs that form.
