# Progress log: LocalUniformization

An append-only record of what landed on the LocalUniformization roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1789ec58ec3a532fcf7f94f92d802b4ab0de927e","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#17403"],"roadmap":"LocalUniformization","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
## LocalUniformization: 2026-12-19 to 2026-12-21 (`1789ec5` to `08f33bc`)

The roadmap's first piece is the bound on height by rational rank from Layer 0: the [height of a valuation is at most its rational rank](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.ringKrullDim_le_rank_valueGroup), meaning the Krull dimension of a valuation ring is bounded by the rank over ℤ of its value group (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17403). With it comes the fact that rational rank is additive. It is additive [along a coarsening](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.rank_valueGroup_eq_add_rank_convexKerMapOfLE): for valuation rings `R ≤ S`, the rank of `Γ_R` is the rank of `Γ_S` plus the rank of the kernel of `Γ_R → Γ_S`. It is also additive [along a composite](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.rank_valueGroup_comapResidue) with a valuation of the residue field.

Underneath are two facts about groups. One is [rank-nullity for commutative groups](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/AdditiveRank.html#MonoidHom.rank_additive_eq_of_surjective). The other is the order-theoretic form of the height bound: a [strict chain of n convex subgroups forces rank at least n](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/ConvexSubgroup/Rank.html#TauCeti.ConvexSubgroup.natCast_le_rank_of_strictMono), because elements taken between successive members of the chain are linearly independent. Together these complete the roadmap's §0.2. They are inputs to the Abhyankar inequality for Noetherian local domains, which has not landed. Neither have the statements on domination and centres that open the layer.
