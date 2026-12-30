<!--tauceti-status:v1 {"roadmap":"ControlledPermutationNetworks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bits, ActsWithin, extension, finite width, copies along injections and descent to a finite set","state":"untouched"},{"id":"Layer 2","remaining":"controlled toggles and NOT/CNOT/Toffoli gates (2.2); scratch-controlled permutations (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Toffoli words for many-bit controlled toggles with borrowed bits","state":"untouched"},{"id":"Layer 4","remaining":"parity of narrow gates, affine group, generation of Sym/Alt by gates, one borrowed bit","state":"untouched"},{"id":"Layer 5","remaining":"5.4 controlled-toggle factorisation, 5.5 switch count, 5.7 additive factorisations, 5.8 partitions, bijection transport","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"906bf01b89dcca65e7b65bb3de2c83f3d6c1e1ea7281d3cd764990ec190e8a1d","roadmap":"ControlledPermutationNetworks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: ControlledPermutationNetworks

This file documents the status of the ControlledPermutationNetworks roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of Layer 5 is proved: halving a permutation of Y × 𝔽₂, switches and layers, rearrangeable networks of depth 2n − 1 and the counting lower bound. The toggles of Layer 2.1 are also proved. The bit-string side has not begun. That covers permutations acting within a set of bits, controlled NOT, CNOT and Toffoli gates, borrowed bits, parity and generation, decoders and tables, and the comparison with sorting networks and circuits.

### Named results

- **Rearrangeable networks of depth 2n − 1.** Every finite set with at most 2^n points carries a network of 2n − 1 layers of disjoint switches, each layer with at most 2^(n−1) switches, that realises every permutation ([`exists_rearrangeable_length_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Rearrangeable.html#TauCeti.PermutationNetwork.exists_rearrangeable_length_eq)).
- **The counting lower bound.** A rearrangeable network on X has at least ⌈log₂ |X|!⌉ switches, because a network with s switches realises at most 2^s permutations ([`clog_factorial_le_numSwitches`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Basic.html#TauCeti.PermutationNetwork.Rearrangeable.clog_factorial_le_numSwitches)).
- **Halving a permutation.** For Y finite, toggles placed before and after any permutation of Y × 𝔽₂ give a permutation that keeps the second coordinate. The proof goes through Hall's theorem ([`exists_toggle_mul_mul_toggle_mem_fiberSubgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Toggle.html#Equiv.Perm.exists_toggle_mul_mul_toggle_mem_fiberSubgroup)). In factored form, every permutation is a toggle, then a permutation of each copy of Y, then a toggle ([`exists_eq_toggle_mul_prodCongrLeft_mul_toggle`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Toggle.html#Equiv.Perm.exists_eq_toggle_mul_prodCongrLeft_mul_toggle)). Both toggles can be chosen to fix the two points over a fixed point ([`exists_toggle_mul_mul_toggle_mem_fiberSubgroup_of_apply_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Toggle.html#TauCeti.exists_toggle_mul_mul_toggle_mem_fiberSubgroup_of_apply_eq)).

### Notable definitions and infrastructure

- **Networks and their settings.** A [network](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Basic.html#TauCeti.PermutationNetwork) is a list of sets of switches. The [settings](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Basic.html#TauCeti.PermutationNetwork.settings) of a layer form an abelian group of involutions of order 2^k, and their products are what the network [realises](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Basic.html#TauCeti.PermutationNetwork.Realizes). The additive factorisations of 5.7 are meant to be built on these groups.
- **Toggles.** The [toggles](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Toggle.html#TauCeti.toggle) of Y × 𝔽₂ form an injective homomorphic image of 𝔽₂^Y, and that image is exactly the [subgroup keeping the first coordinate](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Toggle.html#TauCeti.range_toggleHom). This is §2.1 in full, and it is the form that the controlled toggles of 2.2 and 5.4 will specialise.
- **Unions over fibres.** Layerwise unions of networks over the fibres of a map [realise exactly](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationNetwork/Fiber.html#TauCeti.PermutationNetwork.realizes_ofFn_fiberUnion_iff) the fibre-preserving permutations whose restrictions the pieces realise. This is the gluing step of 5.3, and it is the natural input to the first claim of 5.8.

### Roadmap coverage

Layer 5 is partial. 5.1, 5.3 and 5.6 are done. Most of 5.2 is done, but transport of networks along a bijection is not found in the tree. Nothing realises 5.4 (the factorisation into 2n − 1 controlled toggles of bit strings), 5.5 (the switch count N log₂ N − N + 1, `exists_rearrangeable_numSwitches_eq`), 5.7 (additive factorisations) or 5.8 (partitions). Layer 2 is partial: 2.1 is done, but the controlled toggles, the NOT, CNOT and Toffoli gates (2.2) and scratch-controlled permutations (2.3) are not found. Layers 1, 3, 4, 6, 7 and 8 are untouched. The tree index has nothing for `ActsWithin`, Toffoli words, borrowed bits, gate generation, address-selected words, decoders or tables of permutations.

## The frontier

- **Bit strings and controlled toggles (Layers 1 and 2.2).** `Bits`, `ActsWithin` and `controlledToggle` are needed before anything on the gate side, and before 5.4. The halving theorem already supplies the mathematics of 5.4.
- **The factorisation into 2n − 1 controlled toggles and the normalised switch count (5.4, 5.5).** Remaining: the bit-string recursion through the halving with l_n(0) = 0, and the count N log₂ N − N + 1 that it gives. These depend on 2.2.
- **Additive factorisations and partitions (5.7, 5.8).** These need only the settings groups and the depth-(2n − 1) theorem that are already proved, so they can be built now. Layers 6 and 7 consume them.
- **Toffoli words with borrowed bits (Layer 3).** Not begun. It needs only 2.2.
- **Parity and generation (Layer 4).** Not begun. Remaining: evenness of gates on fewer bits, the alternating-group generation from four bits on, and every permutation with one borrowed bit. It uses Layer 3 and the 3-transitivity of the affine group from FiniteTwoTransitiveGroups.
