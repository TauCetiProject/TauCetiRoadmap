<!--tauceti-status:v1 {"roadmap":"NeukirchUchida","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the correspondence F ↦ F^σ, arithmetic-equivalence consequences (needs Bauer and Perlis) and the normal-field theorem","state":"untouched"},{"id":"Layer 1","remaining":"§1.3, the auxiliary Galois extension with group 𝔽_p[H]^{n+1} ⋊ H, waiting on proper solutions of embedding problems over ℚ","state":"partial"},{"id":"Layer 2","remaining":"equivariant embeddings at finite level and the passage to the limit","state":"untouched"},{"id":"Layer 3","remaining":"existence, uniqueness, the absolute/outer/ambient forms and the corollaries","state":"untouched"}],"readme_sha":"964ee6a378aedb43634791b195ca0f0120631619741e7d21056bb5ed4fc16df0","roadmap":"NeukirchUchida","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: NeukirchUchida

This file documents the status of the NeukirchUchida roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group-ring algebra of Layer 1 is in place except for the auxiliary extension. The twisted augmentation ideals and both halves of Uchida's coefficient count are proved. Nothing has landed for corresponding fields (Layer 0), Uchida's lemma (Layer 2) or the Neukirch–Uchida theorem and its corollaries (Layer 3).

### Named results

- **The membership criterion for twisted augmentation ideals** — for a finite subgroup `S` and a character `χ`, an element `x` of `k[G]` lies in `I(S, χ)` exactly when `e_χ x = 0`, where `e_χ = Σ_{s ∈ S} χ(s)⁻¹ s` ([`Subgroup.mem_twistedAugmentationIdeal_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Augmentation/Twisted.html#Subgroup.mem_twistedAugmentationIdeal_iff)).
- **The characterisation by quotients** — `I(S, χ)` is the smallest subspace stable under left multiplication by `S` on whose quotient `S` acts through `χ`. This is the form §2.1 uses to identify the groups `B_{j,i}` ([`Subgroup.isLeast_twistedAugmentationIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Augmentation/Twisted.html#Subgroup.isLeast_twistedAugmentationIdeal)).
- **The coefficient count, twisted part** — `h (g − c) ∈ I(S, χ)` if and only if `hg = sh` for some `s ∈ S` with `χ(s) = c`. This is an equivalence, stronger than the implication §1.2 asks for ([`Subgroup.single_mul_single_sub_mem_twistedAugmentationIdeal_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Augmentation/Twisted.html#Subgroup.single_mul_single_sub_mem_twistedAugmentationIdeal_iff)).
- **The coefficient count, augmentation part** — when the characteristic is `0` or at least `#T`, `h Σ_{t ∈ T} (t − 1) ∈ I(S, 1)` if and only if `hTh⁻¹ ≤ S`. This covers the README's hypothesis `p ≡ 1 mod #H` ([`Subgroup.single_mul_sum_mem_twistedAugmentationIdeal_one_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Augmentation/Twisted.html#Subgroup.single_mul_sum_mem_twistedAugmentationIdeal_one_iff)).

### Notable definitions and infrastructure

- **Twisted augmentation ideals** — `I(S, χ) = Σ_{s ∈ S} (s − χ(s)) k[G]`, a right ideal stable under `S`, over any field. For the trivial character of the whole group it is the augmentation ideal. It is the language in which steps 4–6 of §2.1 are phrased ([`Subgroup.twistedAugmentationIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Augmentation/Twisted.html#Subgroup.twistedAugmentationIdeal)).
- **Coinvariant kernels of character twists** — for any representation, the coinvariant kernel of the twist by `χ⁻¹` is the least stable submodule on whose quotient the group acts through `χ`. The twisted augmentation ideal is the special case of the left-regular action ([`Representation.isLeast_coinvariantsKer_charTwist_inv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Coinvariants/CharTwist.html#Representation.isLeast_coinvariantsKer_charTwist_inv)).
- **Suppliers already in the tree** — Layers 0 and 3 can start from several existing results: the class [`TauCeti.IsSolvablyClosed`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SolvablyClosed.html#TauCeti.IsSolvablyClosed), with the embedding of solvable Galois extensions; almost conjugacy of subgroups, [`Subgroup.AlmostConjugate`](https://taucetiproject.org/docs/TauCeti/GroupTheory/AlmostConjugate.html#Subgroup.AlmostConjugate); and an infinite Galois correspondence, [`TauCeti.IsProfiniteGaloisGroup.intermediateFieldEquivClosedSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/IsProfiniteGaloisGroup.html#TauCeti.IsProfiniteGaloisGroup.intermediateFieldEquivClosedSubgroup).

### Roadmap coverage

Layer 1 is partial. §1.1 (membership and the quotient characterisation) and §1.2 (the coefficient count) are done. §1.3, the Galois extension `M/ℚ` with group `𝔽_p[H]^{n+1} ⋊ H`, has not begun. Layers 0, 2 and 3 are untouched. A search of the tree finds no correspondence `F ↦ F^σ` under an isomorphism of Galois groups, no Galois-closure or conjugacy consequences of arithmetic equivalence, no equivariant embeddings and no form of the Neukirch–Uchida theorem.

## The frontier

- **The correspondence of subextensions (§0.1)** — the order isomorphism `F ↦ F^σ` carried by a continuous isomorphism `σ : G(Ω_K/K) ≃ₜ* G(Ω_L/L)`, with preservation of degrees and Galois-ness and the induced `σ̄` on finite quotients. It needs only the Galois correspondence and no other roadmap, so it is the nearest open target.
- **The auxiliary extension (§1.3)** — this completes Layer 1. It is blocked on InverseGaloisAndArithmeticFundamentalGroups §IG.4.3, proper solutions of embedding problems with kernel `𝔽_p[G]^n` over `ℚ`. The tree has finite embedding problems and their solutions, but no such proper solutions over number fields.
- **Arithmetic equivalence (§0.2)** — equal Galois closures and conjugate elements for fields with equal Dedekind zeta functions. This waits on Bauer's and Perlis' theorems (FiniteGroupInvariants §7.4), which a search of the tree does not find.
- **Uchida's lemma (Layer 2)** — the equivariant embeddings at finite level and the passage to the limit. They need all of Layers 0 and 1, and for hypothesis (E) the arithmetic equivalence of corresponding fields from DecompositionGroupsOfNumberFields §4.3.
- **The Neukirch–Uchida theorem (Layer 3)** — existence, uniqueness, and the absolute, outer and ambient forms. These follow from Layer 2 together with DecompositionGroupsOfNumberFields §§0.6, 1.3 and 4.1.
