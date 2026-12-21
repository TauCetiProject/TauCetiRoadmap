<!--tauceti-status:v1 {"roadmap":"SporadicOrders","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.3: the order 10200960 of a letter stabilizer in M24, and the table of fixed letters by element order","state":"partial"},{"id":"Layer 2","state":"done"}],"readme_sha":"21e9716918047f87327822c83f7540d8772d21834af2556098dad9c60adaf880","roadmap":"SporadicOrders","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: SporadicOrders

This file documents the status of the SporadicOrders roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory (Layer 0) and the surjections from the presented groups (Layer 2) are done, and all ten ATLAS models have their proved orders. Layer 1 is now partial only because the README has added a new target: the order of the stabilizer of a letter in M₂₄, and the number of letters each of its elements fixes, given as a function of the element's order. Nothing toward that target is in the tree yet.

### Named results

- **The stabilizer-chain order formula** — the order of a permutation group is the product of its basic-orbit lengths times the order of the last pointwise stabilizer, with no finiteness hypothesis ([`Subgroup.prod_ncard_orbit_mul_card_stabilizerChain`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Chain.html#Subgroup.prod_ncard_orbit_mul_card_stabilizerChain)).
- **The orders of the five Mathieu models** — M₁₁, M₁₂, M₂₂, M₂₃ and M₂₄ have orders 7920, 95040, 443520, 10200960 and 244823040 ([`card_M11`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/Eleven.html#TauCeti.Sporadic.card_M11), [`card_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Order.html#TauCeti.Sporadic.card_M24)).
- **The orders of the five larger models** — J₁, J₂, Higman–Sims, McLaughlin and Co₃ have orders 175560, 604800, 44352000, 898128000 and 495766656000. The largest is the degree-276 model of Co₃, with basic orbits 276, 275, 162, 56, 45 and 16 along a proved base ([`card_McL`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/McLaughlin/Order.html#TauCeti.Sporadic.card_McL), [`card_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.card_Co3)).
- **Every presented group maps onto its model** — in all ten cases the transcribed relators hold of permutations that generate the model, so no presentation collapses ([`exists_surjective_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.html#TauCeti.Sporadic.exists_surjective_M24)).
- **Lower bounds on all ten presented groups** — each presented group, if finite, has at least as many elements as its model ([`le_natCard_group_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.le_natCard_group_Co3)).

### Notable definitions and infrastructure

- **Orders from sifting checks** — if lists of stabilizer-chain elements pass two finite checks that `decide` can run, the group's order is the product of the list lengths ([`Subgroup.natCard_eq_prod_length_of_siftCheck`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Sift.html#Subgroup.natCard_eq_prod_length_of_siftCheck)). The Mathieu orders were proved this way.
- **Bases from rigidity** — a relation-preserving map that fixes some seed points also fixes every point that its relations to lower-rank points determine ([`Function.apply_eq_self_of_rank`](https://taucetiproject.org/docs/TauCeti/Logic/Function/Rigidity.html#Function.apply_eq_self_of_rank)). Combined with invariants of a preserved relation, such as common-neighbour counts relative to anchors ([`commonNeighborCount_apply_of_mem_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/InvariantRelation.html#TauCeti.commonNeighborCount_apply_of_mem_iff)), this proves that points form a base without a full sift.
- **Schreier's lemma along a stabilizer chain** — explicit Schreier generators, finite when the generating set and the orbit are, generate each pointwise stabilizer from generators of the one before it ([`Subgroup.stabilizerChain_succ_eq_closure_schreierGenerators`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Schreier.html#Subgroup.stabilizerChain_succ_eq_closure_schreierGenerators)).

### Roadmap coverage

**Layer 0** is done: the order formula, the description of orbits of generated groups, and membership along a base. **Layer 2** is done: all ten surjections, each with nontriviality and the size corollary. **Layer 1** is partial. Its first two items are complete: all ten carriers and all ten orders, with the README's transcription checks (generator orders, and each model lying in the alternating group of its degree) proved for every model. Its new third item, the stabilizer of a letter in M₂₄, is not begun. A search of the tree index finds the ingredients the README names, such as the transitivity of the model ([`M24.isPretransitive`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.html#TauCeti.Sporadic.M24.isPretransitive)), but no statement of the stabilizer's order, no Sylow subgroups of it, and no table of fixed letters.

## The frontier

- **The order of a letter stabilizer in M₂₄** — prove that the stabilizer of any letter has order 10200960. Per the README, this follows from transitivity, the index-of-stabilizer lemma and the proved order of M₂₄, so it should be the nearest target.
- **Fixed letters as a function of order** — prove that every element of a letter stabilizer has one of the twelve orders 1, 2, 3, 4, 5, 6, 7, 8, 11, 14, 15, 23, and fixes the number of letters the README's table assigns to that order. The planned route exhibits Sylow subgroups of orders 128, 9, 5, 7, 11 and 23 and checks their elements, then rules out the remaining mixed orders by counting cycle lengths. The K3 surfaces roadmap is waiting on this result.
- **Upper bounds on the presented groups** — owned downstream by CFSGBasicProperties, not here. For M₁₁, M₁₂ and J₁ it is now done: the presented groups are isomorphic to their models and have exactly the models' orders ([`natCard_group_M11`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.natCard_group_M11), [`natCard_group_J1`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Janko/One/Recognition.html#TauCeti.SporadicName.natCard_group_J1)). The tree index has no matching upper bound for the other seven of the ten.
