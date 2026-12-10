<!--tauceti-status:v1 {"roadmap":"ProfiniteProPGroups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"}],"readme_sha":"53bd065de03d8458d549d580e34beea17b0913b225f138062c31048bce7c6ce3","roadmap":"ProfiniteProPGroups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ProfiniteProPGroups

This file documents the status of the ProfiniteProPGroups roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The summit, the classification of Demushkin groups, is proved in every case and stated as an equivalence. Current work restates and sharpens a finished roadmap and opens no new targets.

### Named results

- **The classification of Demushkin groups** — two Demushkin groups are [isomorphic if and only if](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/NormalForm/Uniqueness.html#TauCeti.IsDemushkin.nonempty_continuousMulEquiv_iff) they have the same rank and their canonical characters have the same image. This covers Labute's Theorems 2, 3, 5 and 6, with [Labute's criterion](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/Criterion.html#TauCeti.isDemushkin_iff_nondegenerate_degreeOneForm) as the entry point: a one-relator group is Demushkin exactly when the degree-one form of its relator is nondegenerate.
- **Tate's theorem** — an infinite Demushkin group has [`cd_p G = 2`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/CohomologicalDimension.html#TauCeti.IsDemushkin.cohomologicalDimensionAt_eq_two). Its cup pairings into `I(χ)/pⁱ` are [perfect on every finite module killed by `pⁱ`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/Duality/Twisted.html#TauCeti.IsDemushkin.dualityMap1_zModTwist_bijective).
- **The open-subgroup theorem** — an [open subgroup of an infinite Demushkin group is Demushkin](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/OpenSubgroup.html#TauCeti.IsDemushkin.openSubgroup), of rank `2 + [G : U](n(G) − 2)`. With the classification, the index and the character image `χ(U)` [fix its isomorphism type](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/NormalForm/OpenSubgroup.html#TauCeti.IsDemushkin.nonempty_continuousMulEquiv_openSubgroup_iff).
- **Serre's theorem at arbitrary rank** — a pro-`p` group has `cd_p ≤ 1` exactly when it is [free pro-`p` on a pointed profinite space](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Algebra/Group/Profinite/Free/Pointed/Serre.html#TauCeti.IsProP.cohomologicalDimensionAt_le_one_iff_exists_convergesToOne_continuousMulEquiv_presentation).
- **The Golod–Shafarevich inequality** — a nontrivial finite `p`-group [satisfies `d(G)² < 4 r(G)`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/GolodShafarevich.html#IsPGroup.sq_topologicalGeneratorRankNat_lt_four_mul_finrank_cohomFp_two). An [analogous inequality holds for finite-dimensional algebras](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/GolodShafarevich.html#TauCeti.card_sq_lt_four_mul_card_of_relations_le_span).

### Notable definitions and infrastructure

- **The Demushkin predicate**: [`TauCeti.IsDemushkin`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/Basic.html#TauCeti.IsDemushkin) agrees with Labute's cup-form definition. Its `q`-invariant and canonical character sort the groups into the normal-form cases.
- **Successive approximation**: [a relator that agrees with a model modulo the lower `p`-series can be moved onto it by an automorphism](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Algebra/Group/Profinite/Free/SuccessiveApproximation/Basic.html#TauCeti.freeProP.exists_continuousMulEquiv_apply_eq_of_range_basisModificationDelta_eq_top) whenever the basis-modification map `δ` is onto. This drives every uniqueness proof in the classification. The image of `δ` is now also [described through exponent sums](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Free/BasisModification/Range.html#TauCeti.freeProP.gradedMk_mem_range_basisModificationDelta_iff) for relators without a `p`-power part.
- **The free profinite group as a left adjoint**: the [free profinite group functor](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Free/Basic.html#TauCeti.freeProfiniteGroup.functor) is [left adjoint to the forgetful functor](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Free/Basic.html#TauCeti.freeProfiniteGroup.adj). The universal property that `LocalFieldsRamification` consumes is therefore available in categorical form, with functoriality in the generators.

### Roadmap coverage

All eleven layers, 0 through 10, are done, from profinite foundations through the supernatural index, profinite Sylow theory, Frattini theory, free and presented pro-`p` groups, cohomological dimension and the central-tower method, to the Demushkin classification and free pro-`C` groups on profinite spaces. Recent work restates or sharpens results that the finished layers already use. It covers the supernatural index in Layer 1, maximal subgroups and Frattini non-generators in Layer 3, and the image of `δ` in Layer 8. In Layer 9 it adds intrinsic forms of the dyadic normal forms, and shows that the orientation image `{±1} × U^(f)` forces [even rank at least four](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/Demushkin/NormalForm/Two/Even/Image.html#TauCeti.IsDemushkin.three_lt_demushkinRank_of_even_of_range_eq_unitsPlusMinus).

## The frontier

- **No named milestone remains open.** Every layer's statements are proved in the library, and the README's errata record the corrected forms of the eight statements found wrong at archiving.
- **Labute's factorizations are unused by the classification.** Theorems 5 and 6 were proved by constrained successive approximation. The factorizations of the relator class in Labute's module complete the README's planned route, but nothing else in the library uses them.
- **Consumers downstream.** `LocalGaloisGroups` named the pro-`p` kernel theorem and lifting along an extension class as its inputs, and both exist. The continuous splitting of pro-`p` extensions over free pro-`p` groups, with prescribed values on generators, is also available.
