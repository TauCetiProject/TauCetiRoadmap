<!--tauceti-status:v1 {"roadmap":"GlaubermanZStar","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the explicit description of ⟨a, b⟩ as dihedral of order 2m (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"⟨t^G⟩ = [G,⟨t⟩]·⟨t⟩ (§1.1) and the Sylow dichotomy of §1.3 item 4","state":"partial"},{"id":"Layer 2","remaining":"U, C_Q(U), [Q,Q] and transport in §2.1; the trivial-intersection configuration, characters on K and the quaternion case §2.3–§2.5","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7de13f0a627346f0ab4c1d6ab30900a2083abecc81f4ded1494366aba95e273b","roadmap":"GlaubermanZStar","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: GlaubermanZStar

This file documents the status of the GlaubermanZStar roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pure group theory is nearly done. Isolation, its Sylow form and the fusion lemmas of Layer 0 are in. Layer 1's `Z*(G)` and its order induction down to the core-free, normally generated minimal counterexample are in too. Layer 2 has only its cyclic case. The generalized quaternion case of Brauer–Suzuki, the block-theoretic constancy theorem, the character-value contradiction and the Z* theorem itself have not begun.

### Named results

- **The Sylow characterisation of isolation** — an involution in a Sylow `2`-subgroup `S` is isolated exactly when it is the only one of its conjugates in `S` (Guralnick–Tong-Viet–Tracey, Theorem 5.1), which makes it central in `S` and puts a Sylow subgroup in its centralizer ([`Sylow.isIsolatedInvolution_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Isolated.html#Sylow.isIsolatedInvolution_iff)).
- **The odd-product criterion** — an involution is conjugate to an isolated involution `t` exactly when its product with `t` has odd order. This is the dihedral input to fusion in overgroups, descent and product conjugacy ([`IsIsolatedInvolution.isConj_iff_odd_orderOf_mul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Isolated.html#TauCeti.IsIsolatedInvolution.isConj_iff_odd_orderOf_mul)).
- **The order induction for Z*** — if no group has a minimal counterexample, every isolated involution lies in `Z*(G)`. Such a counterexample has `O(G) = 1`, `⟨t^G⟩ = G` and no nontrivial normal `2`-subgroup ([`mem_zStar_of_forall_not_isMinimalZStarCounterexample`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/MinimalCounterexample.html#TauCeti.IsIsolatedInvolution.mem_zStar_of_forall_not_isMinimalZStarCounterexample), [`IsMinimalZStarCounterexample.eq_bot_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/MinimalCounterexample.html#TauCeti.IsMinimalZStarCounterexample.eq_bot_of_isPGroup)).
- **The cyclic case of the Brauer–Suzuki theorem** — if a Sylow `2`-subgroup is cyclic then `Z*(G) = G`. It is proved as a statement for every prime that is the smallest divisor of `|G|` ([`IsCyclic.zStar_two_eq_top`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/CyclicSylow.html#IsCyclic.zStar_two_eq_top)).
- **The existence form of `Z*`** — `t ∈ Z*(G)` exactly when some normal subgroup of odd order contains every commutator `g t g⁻¹ t⁻¹`. This is the form the headline theorems conclude with ([`mem_zStar_two_iff_exists_odd`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.mem_zStar_two_iff_exists_odd)).

### Notable definitions and infrastructure

- **Isolated involutions**: [`TauCeti.IsIsolatedInvolution`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Isolated.html#TauCeti.IsIsolatedInvolution). It is stable under conjugation, isomorphism and restriction, and it passes to quotients, where [centralizers map onto centralizers](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Isolated.html#TauCeti.IsIsolatedInvolution.map_centralizer). This is the hypothesis every later layer carries.
- **`Z*_p(G)`**: [`TauCeti.zStar`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ZStar/Basic.html#TauCeti.zStar), the preimage of the centre of `G ⧸ O_{p'}(G)`. It comes with the centralizer factorisation `G = C_G(t) · O(G)` and transport through quotients and subgroups.
- **Induction from trivial-intersection sets**: the library can turn [a trivial-intersection set into Dade data with trivial complements](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Dade/Basic.html#TauCeti.IsTISet.dadeDatum), and [induction from such a set preserves norms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Induction/TrivialIntersection.html#TauCeti.isometry_ind_of_isTISet). These are the generic inputs §2.3–§2.4 ask OddOrderTheorem F2 for.

### Roadmap coverage

**Layer 0** is done except for one statement. The explicit description of `⟨a, b⟩` as dihedral of order `2m`, with every element `(ab)^i` or `a(ab)^i`, is not proved. Every other item of §0.1–§0.4 is in the tree.

**Layer 1** is partial. All of §1.1's equivalences and all of §1.2 are in, including the isolated lifting step. §1.3 has the induction principle and reductions 1, 2, 3 and 5. Two items are missing: the identity `⟨t^G⟩ = [G, ⟨t⟩] · ⟨t⟩` and reduction 4's Sylow dichotomy as a separate statement.

**Layer 2** is partial. §2.2 is done apart from its rank-one corollary. §2.1 has the quaternion group's order, rotations, centre and unique involution. It lacks `U`, `C_Q(U) = X`, `[Q, Q] = ⟨a 2⟩` and the transport to a Sylow subgroup. §2.3–§2.5 have not begun.

**Layers 3, 4 and 5** are untouched.

## The frontier

- **Close out Layer 1 (§1.1, §1.3 item 4)**: prove `⟨t^G⟩ = [G, ⟨t⟩] · ⟨t⟩`. Then state the dichotomy that `t` is either the unique involution of a Sylow `2`-subgroup or commutes with a non-conjugate involution `s`. Everything needed is in the tree.
- **The rest of §2.1**: the order-four subgroup `U` of the rotations, `C_Q(U) = X`, `[Q, Q] = ⟨a 2⟩`, and transport of all of §2.1 along `S ≃* Q`.
- **The trivial-intersection configuration (§2.3)**: `C = C_G(U)`, `H = N_G(U)`, the set `K`, its trivial-intersection property and the conjugacy of all involutions to `z`. The cyclic case supplies the normal `2`-complement of `C`, and the Dade and induction-isometry machinery above is already available.
- **Characters on `K` and the Brauer–Suzuki contradiction (§2.4–§2.5)**: the class functions `α`, `β`, `f` on `S`, their signed decompositions after induction, and the reduction to a simple group. This also needs the inflation law of ModularCharactersAndBlocks M8 and the Galois action of CharacterTheory §4.4.
- **Layers 3–4**: the criterion `InPrincipalTwoBlock`, principal-block constancy on involution sections and the orthogonality contradiction. The tree has the principal block idempotent and [its defect groups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GroupAlgebra/DefectGroup/Principal.html#TauCeti.isDefectGroup_principalBlockIdempotent_iff). No form of the criterion or of the constancy theorem appears in it, and the modular-system results this step rests on (M1–M8) were not checked here.
