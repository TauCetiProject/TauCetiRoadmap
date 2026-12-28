<!--tauceti-status:v1 {"roadmap":"SporadicOrders","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"21e9716918047f87327822c83f7540d8772d21834af2556098dad9c60adaf880","roadmap":"SporadicOrders","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SporadicOrders

This file documents the status of the SporadicOrders roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. The general stabilizer-chain theory, the ten ATLAS models with their proved orders, the stabilizer of a letter in M₂₄ with its table of fixed letters, and the surjections from all ten presented groups onto their models are all in the tree. What remains lies downstream, chiefly the upper bounds on the presented groups that CFSGBasicProperties owns.

### Named results

- **The stabilizer-chain order formula** — the order of a permutation group is the product of its basic-orbit lengths times the order of the last pointwise stabilizer, with no finiteness hypothesis ([`Subgroup.prod_ncard_orbit_mul_card_stabilizerChain`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Chain.html#Subgroup.prod_ncard_orbit_mul_card_stabilizerChain)).
- **The orders of the ten models** — from M₁₁ of order 7920 and [M₂₄](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Order.html#TauCeti.Sporadic.card_M24) of order 244823040 up to the degree-276 model of Co₃, of order 495766656000 = 276 · 275 · 162 · 56 · 45 · 16 ([`card_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.card_Co3)).
- **Fixed letters in a letter stabilizer of M₂₄** — the stabilizer of any letter has order 10200960 ([`card_stabilizer_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Stabilizer.html#TauCeti.Sporadic.card_stabilizer_M24)), and in it the order of an element determines how many letters it fixes, from 8 for an involution to 1 for orders 14, 15 and 23 ([`card_fixedBy_stabilizer_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Stabilizer.html#TauCeti.Sporadic.card_fixedBy_stabilizer_M24)). This is the input the K3 surfaces roadmap was waiting on.
- **Every presented group maps onto its model** — in all ten cases the transcribed relators hold of permutations that generate the model, so no presentation collapses ([`exists_surjective_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.html#TauCeti.Sporadic.exists_surjective_M24)).
- **Lower bounds on the presented groups** — each of the ten presented groups, if finite, has at least as many elements as its model ([`le_natCard_group_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.le_natCard_group_Co3)).

### Notable definitions and infrastructure

- **Orders from sifting checks** — if lists of stabilizer-chain elements pass two finite checks that `decide` can run, the group's order is the product of the list lengths ([`Subgroup.natCard_eq_prod_length_of_siftCheck`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Sift.html#Subgroup.natCard_eq_prod_length_of_siftCheck)). The Mathieu orders were proved this way.
- **Bases from rigidity** — a relation-preserving map that fixes some seed points also fixes every point determined by its relations to lower-rank points ([`Function.apply_eq_self_of_rank`](https://taucetiproject.org/docs/TauCeti/Logic/Function/Rigidity.html#Function.apply_eq_self_of_rank)). This proves that points form a base without a full sift, as for McLaughlin and J₂.
- **Fixed points of a p-th power** — for a prime p, g^p fixes as many points as g plus a nonnegative multiple of p, when g^p fixes finitely many ([`MulAction.exists_natCard_fixedBy_pow_eq_add_mul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/FixedBy.html#MulAction.exists_natCard_fixedBy_pow_eq_add_mul)). It is the congruence that the planned route uses to exclude mixed element orders in the M₂₄ stabilizer.

### Roadmap coverage

**Layer 0** is done: the order formula, orbits of generated groups, and membership along a base, with Schreier's lemma along a stabilizer chain as a supporting tool. **Layer 1** is done: all ten carriers and orders, the transcription checks (generator orders, and each model lying in the alternating group of its degree), and item 1.3, the letter stabilizer of M₂₄ and its fixed-letter table. **Layer 2** is done: all ten surjections, each with nontriviality and the size corollary.

## The frontier

- **Upper bounds on the presented groups** — owned by CFSGBasicProperties, not this roadmap. For M₁₁, M₁₂ and J₁ the presented groups have exactly their models' orders ([`natCard_group_M11`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.natCard_group_M11), [`natCard_group_J1`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Janko/One/Recognition.html#TauCeti.SporadicName.natCard_group_J1)). The tree index has no such bound for M₂₂, M₂₃, M₂₄, J₂, Higman–Sims, McLaughlin or Co₃. For Co₃ a first step is in place: the subgroup of the presented group generated by five of its seven generators [has at most 384 elements](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Conway/Three/Tower/Card.html#TauCeti.Sporadic.natCard_closure_co3Gen_acefg_le).
- **Sporadic groups beyond the ten** — not targets of this README, but the same method is already in use. The Fischer group Fi₂₂ has a 3510-point model [of order 64561751654400](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Fischer/TwentyTwo/Order.html#TauCeti.Sporadic.card_Fi22) and a [surjection from its presented group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Fischer/TwentyTwo/Presentation.html#TauCeti.Sporadic.exists_surjective_Fi22) onto that model, whose relator check now has one lemma per relator. If further groups are to be tracked here, the README would need to name them.
