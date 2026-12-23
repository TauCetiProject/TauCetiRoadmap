<!--tauceti-status:v1 {"roadmap":"GlaubermanZStar","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isolation, the odd/even dihedral dichotomy, fusion and descent (§0.2), and the Sylow weak-closure equivalence (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"⟨t^G⟩ = [G,⟨t⟩]·⟨t⟩, the isolated-involution lifting step of §1.2, and the minimal-counterexample reductions of §1.3","state":"partial"},{"id":"Layer 2","remaining":"the rest of §2.1 (U, C_Q(U), transport to S), the trivial-intersection configuration, the induction isometry, and the quaternion case §2.5","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7de13f0a627346f0ab4c1d6ab30900a2083abecc81f4ded1494366aba95e273b","roadmap":"GlaubermanZStar","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: GlaubermanZStar

This file documents the status of the GlaubermanZStar roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The target subgroup `Z*(G)` and most of Layer 1's characterisations and transport lemmas are in place, proved for an arbitrary prime. Layer 2 has its cyclic-Sylow case, §2.2. Layer 0 has only the elementary identities for two involutions, and isolation is not yet defined. The generalized quaternion case of Brauer–Suzuki, the block-theoretic constancy theorem, the character-value contradiction and the Z* theorem itself have not begun.

### Named results

- **The cyclic case of the Brauer–Suzuki theorem**: if a Sylow `2`-subgroup of a finite group is cyclic, then `Z*(G) = G` ([`IsCyclic.zStar_two_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/CyclicSylow.html#IsCyclic.zStar_two_eq_top)). It is the specialisation of a statement for a cyclic Sylow `p`-subgroup with `p` the smallest prime divisor of `|G|` ([`IsCyclic.zStar_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/CyclicSylow.html#IsCyclic.zStar_eq_top)).
- **Abelian `2`-groups with one involution are cyclic**: this is the cyclicity step that §2.2 and §2.5 use, together with its form for the abelian `2`-subgroups of a group with a unique involution ([`IsPGroup.isCyclic_of_subsingleton_orderOf_eq_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Cyclic/PrimeTorsion.html#IsPGroup.isCyclic_of_subsingleton_orderOf_eq_two), [`IsPGroup.isCyclic_subgroup_of_subsingleton_orderOf_eq_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Cyclic/PrimeTorsion.html#IsPGroup.isCyclic_subgroup_of_subsingleton_orderOf_eq_two)).
- **The existence form of `Z*`**: `t ∈ Z*_p(G)` exactly when some normal subgroup of order prime to `p` contains every commutator `g t g⁻¹ t⁻¹`. At `p = 2`, [its odd-order version](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_two_iff_exists_odd) is the conclusion every headline theorem is to have ([`mem_zStar_iff_exists_normal`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_iff_exists_normal)).
- **The centralizer factorisation**: a `p`-element `t` lies in `Z*_p(G)` iff `G = C_G(t) · O_{p'}(G)`, which is the roadmap's equivalence (a) ⇔ (c) ([`mem_zStar_iff_centralizer_sup_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_iff_centralizer_sup_eq_top)).
- **Descent and lifting through `p'`-quotients**: for a normal subgroup `N` of order prime to `p`, the image of `t` lies in `Z*_p(G ⧸ N)` iff `t ∈ Z*_p(G)` ([`mk_mem_zStar_quotient_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mk_mem_zStar_quotient_iff)).

### Notable definitions and infrastructure

- **`Z*_p(G)`**: [`TauCeti.zStar`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.zStar), the preimage of the centre of `G ⧸ O_{p'}(G)`. It is characteristic, contains the centre and the core, and restricts to subgroups, which gives the induction of §1.3 most of the transport it needs.
- **Normal complements and the core**: [a normal `p`-complement is the `p'`-core](https://taucetiproject.org/docs/TauCeti/GroupTheory/PiCore.html#Subgroup.IsComplement'.piCore_compl_singleton_eq), and [a commutative Sylow subgroup with a normal complement gives `Z*_p(G) = G`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/CyclicSylow.html#Subgroup.IsComplement'.zStar_eq_top).
- **Generalized quaternion groups**: the library already has much of §2.1 for `QuaternionGroup`. This includes [its unique involution](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Quaternion/Basic.html#TauCeti.orderOf_eq_two_quaternionGroup_iff), the cyclic rotation subgroup of index two, inverted by the elements outside it, and [recognition from dicyclic generators](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Quaternion/Basic.html#TauCeti.quaternionGroupMulEquiv).

### Roadmap coverage

Layer 1 is partial. All of §1.1's equivalences (a)–(d) are in, but the identity `⟨t^G⟩ = [G, ⟨t⟩] · ⟨t⟩` is not established. Of §1.2, lifting, images and restriction are in. The isolated-involution step is missing, and none of the §1.3 minimal-counterexample reductions has landed. Layer 0 is partial: it has only the two-involution identities of §0.3, with no isolation, fusion, descent or Sylow equivalence. Layer 2 is partial. §2.2 is done apart from its rank-one corollary, which needs §2.5. Much of §2.1 is available in the library, but it lacks the order-four subgroup `U`, its centralizer and the equality `[Q, Q] = ⟨a 2⟩`, and nothing transports these facts to a Sylow subgroup. §2.3–§2.5 have not begun. Layers 3, 4 and 5 are untouched.

## The frontier

- **Isolation and the dihedral case analysis (§0.1, §0.3)**: define isolated involutions and prove the odd/even dichotomy for `orderOf (t w)` from the existing conjugation formula. Everything in §0.2, §0.4 and §1.3 waits on this.
- **Sylow form of isolation and descent (§0.2, §0.4)**: prove that isolation is equivalent to weak closure in a Sylow `2`-subgroup, then prove descent to quotients `G ⧸ N` with `t ∉ N` and product conjugacy. These feed the last item of §1.2 and Layer 4.
- **The rest of §2.1 and the trivial-intersection set (§2.3)**: the subgroup `U` of order four, `C_Q(U) = X`, transport along `S ≃* Q`, and then the configuration `C = C_G(U)`, `H = N_G(U)`, `K`. The cyclic case now supplies the normal `2`-complement of `C`.
- **The minimal counterexample (§1.3)**: reduce a counterexample to `O(G) = 1`, `⟨t^G⟩ = G` and no nontrivial normal `2`-subgroup. This needs Layer 0 and the remaining item of §1.2.
- **Layers 2.4–4**: the induction isometry, principal-block constancy and the orthogonality contradiction. These rest on OddOrderTheorem F2 and on block theory from ModularCharactersAndBlocks, and neither has been supplied to this roadmap yet.
