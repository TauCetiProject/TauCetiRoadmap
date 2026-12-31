# Progress log: DifferentialPosets

An append-only record of what landed on the DifferentialPosets roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d844737e85ff7dd0ea85a6a33bc9309eb80e59f9","prs":[69081],"roadmap":"DifferentialPosets","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
## DifferentialPosets: 2026-12-25 to 2026-12-25 (`d844737` to `a95df79`)

The roadmap's first layer has landed in one piece (TauCeti#69081). It defines [`r`-differential posets](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Basic.html#TauCeti.IsDifferential) by Stanley's axioms, and proves [Stanley's characterization](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.isDifferential_iff_downOp_upOp_sub): a graded poset with a least element and finite principal down-sets is `r`-differential exactly when the up and down operators on integer-valued functions satisfy `DU − UD = r·I`. Both directions are proved, including the converse that recovers the axioms from the identity. The forward direction is also available on its own as [the commutation relation](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Operator.html#TauCeti.IsDifferential.downOp_upOp).

The same work proves that two distinct elements have [at most one common lower cover](https://taucetiproject.org/docs/TauCeti/Order/DifferentialPoset/Basic.html#TauCeti.IsDifferential.encard_commonLowerCovers_le_one), and likewise at most one common upper cover. Around these results sit the counting consequences of the axioms, among them the fact that the bottom has exactly `r` upper covers, and the operator API: additivity, values on basis vectors, the duality that swaps `U` and `D` under the order dual, and the formulas that express `DU` and `UD` through common covers. Nothing from the later layers (rank levels, chain and Hasse-walk counts, the spectrum of two levels, products, Young's lattice) is in the tree yet.
