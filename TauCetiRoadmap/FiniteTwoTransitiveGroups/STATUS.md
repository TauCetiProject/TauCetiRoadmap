<!--tauceti-status:v1 {"roadmap":"FiniteTwoTransitiveGroups","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 sharp transitivity and order counting; §1.3 the three obstructions to higher transitivity","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"rest of §3.4 (degree, order, ovoid, not 3-transitive) and the alternating, PSL, PSU, Ree and Sp_2m(2) families","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"b2f9102e3a27b8855b8d6fbf51148559f49245bd3e62a7c7864faa8d1d1f85ad","roadmap":"FiniteTwoTransitiveGroups","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: FiniteTwoTransitiveGroups

This file documents the status of the FiniteTwoTransitiveGroups roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The double-coset part of Layer 1 (§1.1) is done, and the first family of Layer 3 has started: the Suzuki groups are proved 2-transitive and faithful on the cosets of their Borel subgroup. This is the first report for the roadmap, and the evidence available covers only this one change. For the other parts of Layers 1 and 3, and for Layers 2, 4 and 5, it is not established here whether anything has landed.

### Named results

- **The double coset criterion** — a group is doubly transitive on the cosets of `H` exactly when every element outside `H` lies in a single double coset `HgH`, that is `G = H ∪ HgH` for every `g ∉ H` ([`Subgroup.isMultiplyPretransitive_two_quotient_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/DoubleCoset.html#Subgroup.isMultiplyPretransitive_two_quotient_iff)).
- **Tits's rank-one criterion** — if `U ≤ B` and `G = B ∪ UnB`, then `G` is doubly transitive on `G ⧸ B` and `U` is transitive on the other cosets ([`Subgroup.isMultiplyPretransitive_two_quotient_of_mem_or_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/DoubleCoset.html#Subgroup.isMultiplyPretransitive_two_quotient_of_mem_or_mem_doubleCoset)).
- **The point count from a rank-one decomposition** — if the `U`-factor in `unb` is also unique, then `U` is regular on the cosets other than `B` and there are `1 + |U|` cosets. This is the formula that will give the degrees of the Suzuki, Ree and unitary actions ([`Subgroup.natCard_quotient_eq_one_add_natCard_of_mem_or_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/DoubleCoset.html#Subgroup.natCard_quotient_eq_one_add_natCard_of_mem_or_mem_doubleCoset)).
- **2-transitivity of the Suzuki groups** — `Sz(2^(2m+1))` with `m ≥ 1` is doubly transitive on the cosets of its Borel subgroup, by the rank-one criterion applied to its Bruhat decomposition ([`TauCeti.Suzuki.isMultiplyPretransitive_two_suzukiGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/TwoTransitive/Suzuki.html#TauCeti.Suzuki.isMultiplyPretransitive_two_suzukiGroup)).

### Notable definitions and infrastructure

- **Faithfulness on cosets** — `G` acts faithfully on `G ⧸ H` exactly when the normal core of `H` is trivial ([`Subgroup.faithfulSMul_quotient_iff_normalCore_eq_bot`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Quotient.html#Subgroup.faithfulSMul_quotient_iff_normalCore_eq_bot)). The "`G` normalizes `T`" convention needs a faithful action, so every coset model in Layers 3 and 4 will use this. Its first application is the [faithful Suzuki action](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/TwoTransitive/Suzuki.html#TauCeti.Suzuki.faithfulSMul_suzukiGroup).

### Roadmap coverage

Layer 1 is partial. §1.1 is complete, including the inversion `B ∪ BnU ⇒ B ∪ Un⁻¹B`. For §1.2 (sharp transitivity and counting) and §1.3 (the three obstructions to higher transitivity), the evidence shows nothing. Layer 3 is partial: only the first item of §3.4 is done, namely the Suzuki group's 2-transitive, faithful action. The rest of §3.4 and all of §§3.1–3.3, 3.5 and 3.6 are not established here. Layers 2 (semilinear and transitive linear groups), 4 (the eleven further cases) and 5 (the table and the classification propositions) cannot be judged from the available material.

## The frontier

- **The Suzuki group's degree and order** — show that the unipotent subgroup is regular on the non-Borel cosets with order `q²`. The rank-one point count then gives `q² + 1` points and `|Sz(q)| = q²(q² + 1)(q − 1)`. Every ingredient except the facts about the unipotent subgroup is now in place.
- **Sharp transitivity and counting (§1.2)** — the divisibility `n.descFactorial k ∣ |G|` and the characterisation of sharp `k`-transitivity by order. These are needed for the exact degrees of transitivity throughout Layers 3 and 4.
- **The three obstructions (§1.3)** — unequal orbits, regular normal subgroups of point stabilizers, and transitive stabilizers. These stand between 2-transitivity and the "not 3-transitive" half of each target, including the Suzuki groups. The second obstruction depends on PrimitiveGroupSocles §1.4.
- **`PSL_d(q)` on projective space (§3.2)** — the rank-one criterion now applies directly to `PGL₂` with its upper triangular Borel subgroup, as the Layer 1 example describes. This is the natural next family.
- **The Suzuki–Tits ovoid** — identify the coset action with the action on the orbit in `ℙ³` of the Borel-fixed point.
