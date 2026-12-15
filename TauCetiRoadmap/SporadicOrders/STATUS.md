<!--tauceti-status:v1 {"roadmap":"SporadicOrders","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"9ab92c1b6014d945a78dcf8ac61bca990499a08ca57d16a58de612ffd46ac587","roadmap":"SporadicOrders","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: SporadicOrders

This file documents the status of the SporadicOrders roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. The general theory of stabilizer chains is in place, all ten ATLAS models have their exact orders, and each of the ten presented groups maps onto its model, which gives it the matching lower bound on its size. Only the upper bounds that would make these maps isomorphisms are still missing, and the README assigns those to CFSGBasicProperties.

### Named results

- **The stabilizer-chain order formula** — the order of a permutation group is the product of its basic-orbit lengths times the order of the last pointwise stabilizer, with no finiteness hypothesis ([`Subgroup.prod_ncard_orbit_mul_card_stabilizerChain`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Chain.html#Subgroup.prod_ncard_orbit_mul_card_stabilizerChain)).
- **The orders of the five Mathieu models** — M₁₁, M₁₂, M₂₂, M₂₃ and M₂₄ have orders 7920, 95040, 443520, 10200960 and 244823040 ([`card_M11`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/Eleven.html#TauCeti.Sporadic.card_M11), [`card_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Order.html#TauCeti.Sporadic.card_M24)).
- **The orders of the five larger models** — J₁, J₂, Higman–Sims, McLaughlin and Co₃ have orders 175560, 604800, 44352000, 898128000 and 495766656000. The largest is the degree-276 model of Co₃, whose six basic orbits 276, 275, 162, 56, 45 and 16 run along a proved base ([`card_J1`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Janko/One/Order.html#TauCeti.Sporadic.card_J1), [`card_HS`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/HigmanSims/Order.html#TauCeti.Sporadic.card_HS), [`card_McL`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/McLaughlin/Order.html#TauCeti.Sporadic.card_McL), [`card_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.card_Co3)).
- **Every presented group maps onto its model** — in all ten cases the transcribed relators hold of permutations that generate the model, so no presentation collapses. For Co₃ the presentation is Djoković's, on seven involutions ([`exists_surjective_M24`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.html#TauCeti.Sporadic.exists_surjective_M24)).
- **Lower bounds on all ten presented groups** — each presented group, if finite, has at least as many elements as its model ([`le_natCard_group_M11`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/Eleven.html#TauCeti.Sporadic.le_natCard_group_M11), [`le_natCard_group_Co3`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Order.html#TauCeti.Sporadic.le_natCard_group_Co3)).

### Notable definitions and infrastructure

- **Orders from sifting checks** — if lists of stabilizer-chain elements pass two finite checks that `decide` can run, the group's order is the product of the list lengths ([`Subgroup.natCard_eq_prod_length_of_siftCheck`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Sift.html#Subgroup.natCard_eq_prod_length_of_siftCheck)). This is how the Mathieu orders were proved.
- **Bases from rigidity** — a relation-preserving map that fixes some seed points also fixes every point that its relations to lower-rank points determine ([`Function.apply_eq_self_of_rank`](https://taucetiproject.org/docs/TauCeti/Logic/Function/Rigidity.html#Function.apply_eq_self_of_rank)). Combined with invariant graph data, this proves a base without a full sift. It was used for J₂, Higman–Sims and McLaughlin.
- **Schreier's lemma along a stabilizer chain** — explicit Schreier generators, finite when the generating set and the orbit are, generate each pointwise stabilizer from generators of the one before it ([`Subgroup.stabilizerChain_succ_eq_closure_schreierGenerators`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Stabilizer/Schreier.html#Subgroup.stabilizerChain_succ_eq_closure_schreierGenerators)).

### Roadmap coverage

All three layers are done. **Layer 0** has the order formula, the description of orbits of generated groups, membership along a base, and a Tau Ceti form of Schreier's lemma. **Layer 1** has all ten carriers and all ten orders. The README's transcription checks are now proved for every model: each has the orders of `a`, `b` and `a * b` stated (for example [`Co3.orderOf_a_mul_b`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Three/Basic.html#TauCeti.Sporadic.Co3.orderOf_a_mul_b)), and each lies in the alternating group of its degree (for example [`M24.le_alternatingGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.html#TauCeti.Sporadic.M24.le_alternatingGroup)). **Layer 2** has all ten surjections, each with nontriviality and the size corollary. The end theorems live in `TauCeti.Sporadic`, not in the README's `TauCetiRoadmap.SporadicOrders`.

## The frontier

- **Upper bounds on the presented groups** — a surjection does not show that the presented group is finite, because the free group also maps onto the model. The tree index has no upper bound or isomorphism for any of the ten presented groups. The README leaves these to CFSGBasicProperties, which can now use every carrier, order and surjection from here.
