<!--tauceti-status:v1 {"roadmap":"FiniteTwoTransitiveGroups","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 sharp transitivity and order counting; elementary abelian (not just prime exponent) form of the regular-subgroups obstruction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Suzuki degree, order, ovoid and not 3-transitive; the PSL, PSU, Ree and Sp_2m(2) families","state":"partial"},{"id":"Layer 4","remaining":"exact transitivity of the Mathieu groups and Co3; HS on 176, PSL2(11) on 11, A7 on 15, the group of order 1512 on 28","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b2f9102e3a27b8855b8d6fbf51148559f49245bd3e62a7c7864faa8d1d1f85ad","roadmap":"FiniteTwoTransitiveGroups","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: FiniteTwoTransitiveGroups

This file documents the status of the FiniteTwoTransitiveGroups roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for §1.2: the double-coset tools and all three obstructions to higher transitivity are proved. Layers 3 and 4 have started. The Suzuki groups and `Co3` are proved 2-transitive, and `M22` is proved doubly transitive. In none of these cases is the exact degree of transitivity proved yet. Nothing has been found for the semilinear groups of Layer 2 or the classification statements of Layer 5.

### Named results

- **The double coset criterion** — `G` is doubly transitive on `G ⧸ H` exactly when `G = H ∪ HgH` for every `g ∉ H` ([`Subgroup.isMultiplyPretransitive_two_quotient_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/DoubleCoset.html#Subgroup.isMultiplyPretransitive_two_quotient_iff)).
- **Tits's rank-one criterion** — a decomposition `G = B ∪ UnB` with `U ≤ B` makes `G` doubly transitive on `G ⧸ B`. If the `U`-factor is unique, there are `1 + |U|` cosets ([`Subgroup.natCard_quotient_eq_one_add_natCard_of_mem_or_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/DoubleCoset.html#Subgroup.natCard_quotient_eq_one_add_natCard_of_mem_or_mem_doubleCoset)).
- **The obstructions to higher transitivity** — let `T` be a normal subgroup of `G` and `T_s` its pointwise stabilizer of `k` points. If `G` is `(k + 1)`-transitive, the orbits of `T_s` off `s` all have the [same size](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/FixingSubgroup.html#Subgroup.ncard_orbit_fixingSubgroup_eq). If `G` is `(k + 2)`-transitive, then a `T_s` that moves a point is [transitive](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/FixingSubgroup.html#Subgroup.isPretransitive_ofFixingSubgroup_of_normal) there, and a [regular normalized subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/TwoTransitive/FixingSubgroup.html#Subgroup.exists_prime_pow_eq_one_of_regular_of_le_normalizer) of it has prime exponent.
- **2-transitivity of the Suzuki groups** — `Sz(2^(2m+1))`, `m ≥ 1`, is doubly transitive on the cosets of its Borel subgroup ([`TauCeti.Suzuki.isMultiplyPretransitive_two_suzukiGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/TwoTransitive/Suzuki.html#TauCeti.Suzuki.isMultiplyPretransitive_two_suzukiGroup)).
- **`Co3` on 276 points** — the ATLAS model of the third Conway group is 2-transitive ([`TauCeti.Sporadic.Co3.instIsMultiplyPretransitive`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Orbits.html#TauCeti.Sporadic.Co3.instIsMultiplyPretransitive)).

### Notable definitions and infrastructure

- **Faithfulness on cosets** — `G` acts faithfully on `G ⧸ H` exactly when the normal core of `H` is trivial ([`Subgroup.faithfulSMul_quotient_iff_normalCore_eq_bot`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Quotient.html#Subgroup.faithfulSMul_quotient_iff_normalCore_eq_bot)). Every coset model in Layers 3 and 4 needs this criterion, and the [faithful Suzuki action](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/TwoTransitive/Suzuki.html#TauCeti.Suzuki.faithfulSMul_suzukiGroup) uses it.
- **The stabilizer chain of `Co3`** — a base of six points, with orders computed at every level. The two-point stabilizer has [order 6531840](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Orbits.html#TauCeti.Sporadic.Co3.card_stabilizerChain_two) and [an orbit of 162](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Orbits.html#TauCeti.Sporadic.Co3.orbit_stabilizerChain_two) points. These are the numbers §4.5 asks for.

### Roadmap coverage

Layer 1 is partial. §1.1 and §1.3 are done. In §1.3, the regular-subgroups statement gives prime exponent, not the elementary abelian conclusion. §1.2 (the divisibility by `n.descFactorial k` and sharp transitivity) has nothing in the tree. Layer 2 is untouched: the tree has no `semilinearGroup`, `specialLinearInt` or one-dimensional semilinear groups. Layer 3 is partial. Per the README, §3.1 is covered by Mathlib's alternating-group declarations, and the Suzuki group is 2-transitive and faithful. The Suzuki degree, order, ovoid and the "not 3-transitive" half are missing. So are the `PSL`, `PSU`, Ree and `Sp_2m(2)` families. Layer 4 is partial. `Co3` is 2-transitive with the right stabilizer orders, and [`M22` is doubly transitive](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/TwentyTwo/Basic.html#TauCeti.Sporadic.M22.isMultiplyPretransitive_two). The other Mathieu models are only known to be transitive. Nothing has landed for `HS` on 176 points, `PSL₂(11)` on 11 points, `A₇` on 15 points or the group of order 1512. Layer 5 is untouched: the tree has no `AlmostSimpleRow` or classification statements.

## The frontier

- **`Co3` exactly 2-transitive** — this needs the second two-point-stabilizer orbit, of size 112, and then the unequal-orbits obstruction. Only the orbit of 162 is in the tree.
- **The Mathieu groups' exact transitivity** — 3-transitivity of `M22`, and the 4- and 5-transitivity of `M11`, `M12`, `M23` and `M24`. After that, the stabilizer orbit sizes and quaternion stabilizers feed the §1.3 obstructions, which are now available. Sharp transitivity also needs §1.2.
- **Sharp transitivity and counting (§1.2)** — `n.descFactorial k ∣ |G|` and the characterisation of sharp `k`-transitivity by order. Neither is in the tree.
- **The Suzuki group's degree and order** — show that the unipotent subgroup is regular of order `q²` on the non-Borel cosets. The rank-one count then gives `q² + 1` points, and the obstructions give "not 3-transitive".
- **`PSL_d(q)` on projective space (§3.2)** — the rank-one criterion and the [2-transitivity of `GL₂` on the projective line](https://taucetiproject.org/docs/TauCeti/Topology/Compactification/OnePoint/ProjectiveLine.html#OnePoint.instIsMultiplyPretransitiveGL) are both available. No `PSL` target has landed.
