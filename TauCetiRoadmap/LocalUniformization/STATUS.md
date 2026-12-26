<!--tauceti-status:v1 {"roadmap":"LocalUniformization","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 domination and the NS14 composite lemma; §0.3 Abhyankar inequality for Noetherian local domains with its equality clauses; §0.4 comparison","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2f2f5ba0fab7ed37cdbe051cea1005793d0f9942fb3c7824a97a611f5e4c6395","roadmap":"LocalUniformization","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: LocalUniformization

This file documents the status of the LocalUniformization roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the height and rational-rank section of Layer 0 (§0.2) is proved. The rest of Layer 0, including the Abhyankar inequality for Noetherian local domains, is open. Layers 1–7 have not begun: none of the roadmap's own definitions (domination, local blow-ups, the forms of local uniformization) exist yet.

### Named results

- **Height is at most rational rank** — the Krull dimension of a valuation ring is bounded by the rank over ℤ of its value group ([`ValuationSubring.ringKrullDim_le_rank_valueGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.ringKrullDim_le_rank_valueGroup)).
- **Additivity of rational rank along a coarsening** — for valuation rings `R ≤ S` of the same field, the rank of `Γ_R` is the rank of `Γ_S` plus the rank of the convex kernel of `Γ_R → Γ_S`. This is the roadmap's `rr(Γ_V) = rr(H) + rr(Γ_V/H)` ([`ValuationSubring.rank_valueGroup_eq_add_rank_convexKerMapOfLE`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.rank_valueGroup_eq_add_rank_convexKerMapOfLE)).
- **Additivity of rational rank along a composite** — the composite `W ∘ V̄` of a valuation with a valuation of its residue field has rational rank `rr(Γ_W) + rr(Γ_V̄)` ([`ValuationSubring.rank_valueGroup_comapResidue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.rank_valueGroup_comapResidue)).
- **Convex chains bound the rank** — an ordered abelian group with a strict chain of `n` convex subgroups has rank at least `n` over ℤ, which is the group-theoretic content of the height bound ([`TauCeti.ConvexSubgroup.natCast_le_rank_of_strictMono`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Group/ConvexSubgroup/Rank.html#TauCeti.ConvexSubgroup.natCast_le_rank_of_strictMono)).

### Notable definitions and infrastructure

- **Rank-nullity for commutative groups** — for a surjection `G → N`, the rank of `G` is the rank of `N` plus the rank of the kernel. Every additivity statement above rests on it ([`MonoidHom.rank_additive_eq_of_surjective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/AdditiveRank.html#MonoidHom.rank_additive_eq_of_surjective)).
- **Composites of valuations and centres**, which Layer 0 takes from its suppliers. The [composite](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Composite/Basic.html#ValuationSubring.comapResidue) of a valuation ring with a valuation of its residue field and the [centre of a valuation](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Center.html#Valuation.centerIdeal) on a subring are both in the tree. So is the [Abhyankar inequality for valued field extensions](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Abhyankar.html#Valuation.HasExtension.lift_rank_add_lift_trdeg_le), which the route to §0.3 uses.

### Roadmap coverage

Layer 0 is partial. §0.2 is done. Three parts are still missing:
- §0.1: no `Dominates` predicate, and no Novacoski–Spivakovsky lemma on the centre of the coarser valuation in a composite.
- §0.3: no form of the Abhyankar inequality for Noetherian local domains, and none of its equality clauses.
- §0.4: no comparison with the function-field inequality.

Layers 1–7 are untouched. The tree index has nothing for the associated graded ring of a regular local ring, monomial valuations of regular local rings, local blow-ups along a valuation, any form of local uniformization, Perron transforms or positive bases, smooth models of Abhyankar valuations, or the reduction to height one.

## The frontier

- **Domination and composites (§0.1)** — define `Dominates V R`, and prove that in a composite `V = W ∘ V̄` dominating `R`, the coarser `W` dominates `R_p` at its centre `p` and `V̄ ∩ κ(p)` dominates `R/p`. Centres and composites are already available, so this is the natural next step. It is also needed for both §0.3 and Layer 2.
- **The Abhyankar inequality for local rings (§0.3)** — `rr(Γ_V) + trdeg(κ_V/κ_R) ≤ dim R`, with the equality clauses (`Γ_V` free, `κ_V` finitely generated). It needs §0.1, the §0.2 results above, and the dimension inequality from IntegralClosureOfIdealsAndReductionsPartII. A search of the tree index found no form of the dimension inequality, so that prerequisite may block the route.
- **The associated graded ring of a regular local ring (§1.1)** — that `gr_m R` is a polynomial ring over `κ_R`, and the expansion lemma with unit coefficients. One general ingredient exists: for an ideal generated by a weakly regular sequence, [`gr_I R` is the symmetric algebra of `I/I²`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/AssociatedGraded/SymmetricAlgebra.html#RingTheory.Sequence.IsWeaklyRegular.symmetricAlgebraHom_bijective). The specialisation to regular local rings and the expansion lemma remain.
- **Monomial valuations of regular local rings (§1.2)** — existence, uniqueness and minimality of the real monomial valuation in every residue characteristic. The tree has a [monomial valuation on multivariate power series](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Valuation.html#TauCeti.monomialValuation) with natural-number weights. The roadmap's statement, for a regular local ring with real weights, is absent.
- **Local blow-ups along a valuation (§2.1)** — `IsLocalBlowup`, and its identification with the chart of a blow-up at the centre of `V`. Beyond §0.1 it needs only `Ideal.affineBlowup` and the centre ideal.
