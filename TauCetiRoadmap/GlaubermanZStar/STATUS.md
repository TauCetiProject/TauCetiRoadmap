<!--tauceti-status:v1 {"roadmap":"GlaubermanZStar","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isolation, the odd/even dihedral dichotomy, fusion and descent (§0.2), and the Sylow weak-closure equivalence (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"⟨t^G⟩ = [G,⟨t⟩]·⟨t⟩, the isolated-involution lifting step of §1.2, and the minimal-counterexample reductions of §1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6917db56b69b7d50f0cc56b1e67bb719995c45fba290d2b2f803d92d801a4d64","roadmap":"GlaubermanZStar","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: GlaubermanZStar

This file documents the status of the GlaubermanZStar roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's target subgroup `Z*(G)` is in place, along with most of Layer 1's characterisations and transport lemmas, and they are proved for an arbitrary prime rather than only for `p = 2`. Layer 0 has only the elementary identities for two involutions. The Brauer–Suzuki theorem, the block-theoretic constancy theorem, the character-value contradiction and the Z* theorem itself have not begun.

### Named results

- **The existence form of `Z*`** — an element `t` lies in `Z*_p(G)` exactly when some normal subgroup of order prime to `p` contains every commutator `g t g⁻¹ t⁻¹`. At `p = 2`, [its odd-order version](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_two_iff_exists_odd) is the conclusion that every headline theorem of the roadmap is to have ([`mem_zStar_iff_exists_normal`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_iff_exists_normal)).
- **The centralizer factorisation** — a `p`-element `t` lies in `Z*_p(G)` iff `G = C_G(t) · O_{p'}(G)`, which is the roadmap's equivalence (a) ⇔ (c) ([`mem_zStar_iff_centralizer_sup_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_iff_centralizer_sup_eq_top)).
- **Descent and lifting through `p'`-quotients** — for a normal subgroup `N` of order prime to `p`, the image of `t` lies in `Z*_p(G ⧸ N)` iff `t ∈ Z*_p(G)` ([`mk_mem_zStar_quotient_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mk_mem_zStar_quotient_iff)).

### Notable definitions and infrastructure

- **`Z*_p(G)`** — [`TauCeti.zStar`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.zStar), the preimage of the centre of `G ⧸ O_{p'}(G)`, with the core taken as Tau Ceti's `piCore {p}ᶜ G`. It is characteristic, contains the centre and the core, and restricts to subgroups ([`subgroupOf_zStar_le`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.subgroupOf_zStar_le)). Together these give the induction of §1.3 most of the transport it needs.
- **The two-involution identities** — the first involution [inverts the product](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Basic.html#TauCeti.conj_mul_eq_inv_of_mul_self_eq_one), and [the conjugation formula](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Basic.html#TauCeti.mul_zpow_conj_of_mul_self_eq_one) `(ab)^(-j) a (ab)^j = a (ab)^(2j)` holds. Every dihedral argument in §0.3 starts from these.

### Roadmap coverage

Layer 1 is partial. Of §1.1, the definition and the equivalences (a) ⇔ (b) ⇔ (c) ⇔ (d) are in (the commutator form is [`mem_zStar_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_iff)). The identity `⟨t^G⟩ = [G, ⟨t⟩] · ⟨t⟩` is not established. Of §1.2, lifting through odd quotients, images under surjections and restriction to subgroups are in. The isolated-involution step for a normal subgroup containing `t^G` is not, and none of the §1.3 minimal-counterexample reductions has landed. Layer 0 is partial: only the basic identities of §0.3 have landed, with no definition of isolation and no fusion, descent or Sylow equivalence. Layers 2–5 are untouched.

## The frontier

- **Isolation and the dihedral case analysis (§0.1, §0.3)** — define isolated involutions and prove the odd/even order dichotomy for `orderOf (t w)`, using the new conjugation formula. Everything in §0.2, §0.4 and §1.3 waits on this.
- **Sylow form of isolation (§0.4)** — show that weak closure of `t` in a Sylow `2`-subgroup is equivalent to isolation, then derive that `C_G(t)` contains a Sylow `2`-subgroup.
- **Descent of isolation and fusion in overgroups (§0.2)** — show that an isolated involution stays isolated in quotients `G ⧸ N` with `t ∉ N`, and prove product conjugacy. Both are inputs to Layer 1's last transport lemma and to Layer 4.
- **The minimal counterexample (§1.3)** — reduce a counterexample to `O(G) = 1`, `⟨t^G⟩ = G` and no nontrivial normal `2`-subgroup. This needs Layer 0 together with the remaining §1.2 item.
- **Layers 2–4** — Brauer–Suzuki, principal-block constancy and the orthogonality contradiction. These rest on block theory from ModularCharactersAndBlocks (M1–M8) and on F2 of OddOrderTheorem. Nothing has been supplied to this roadmap from those yet.
