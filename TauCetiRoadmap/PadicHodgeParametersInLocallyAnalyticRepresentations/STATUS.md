<!--tauceti-status:v1 {"roadmap":"PadicHodgeParametersInLocallyAnalyticRepresentations","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 refinement presentation R_D, s_D; inclusion of H_j in Hom_{P_j,g′} (§0.2); both need supplier carriers for 𝔈, Q, ζ_w, κ_w","state":"partial"},{"id":"Layer 1","remaining":"§§1.2–1.6: gluing, every-refinement compatibility, Ding's comparison theorem t_D, kernel dimension and transversality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7abd1fbbf25e3fbc49ad9ebb6ed30bb7c4e903daf13dba754690ab260edd171e","roadmap":"PadicHodgeParametersInLocallyAnalyticRepresentations","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: PadicHodgeParametersInLocallyAnalyticRepresentations

This file documents the status of the PadicHodgeParametersInLocallyAnalyticRepresentations roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The purely combinatorial and linear-algebraic parts are essentially complete: the endpoint refinement families (§0.1), the Levi-centre spanning theorem (§0.3) and the kernel multiplicity coefficient (§1.1). The character-space dimensions of §0.2 are also proved. Nothing that involves 𝔈, Q, Ding's comparison map t_D or π_min(D) has begun, since these need carriers from the supplier roadmaps that the tree does not yet contain.

### Named results

- **Dimension of the character space** — the continuous additive characters K^× → E form a space of dimension 1 + [K : ℚ_p], and the smooth ones are the multiples of the normalised valuation ([`finrank_continuousAddHom_units`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AdditiveCharacter.html#TauCeti.finrank_continuousAddHom_units), [`locallyConstantAddHom_units_eq_span`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AdditiveCharacter.html#TauCeti.locallyConstantAddHom_units_eq_span)).
- **Levi-centre spanning, and the failure of directness** — every tuple is a constant tuple plus block tuples, so the centre and the block characters span H_T ([`range_const_sup_iSup_range_blockTuple`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/BlockTuple.html#TauCeti.range_const_sup_iSup_range_blockTuple)). For n ≥ 2 and a nontrivial coefficient group the sum is [not independent](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/BlockTuple.html#TauCeti.not_iSupIndep_range_const_blockTuple), which records the correction to Ding's printed (3.43) as a theorem.
- **The block-permutation lemma** — a permutation in the Weyl group of the Levi of P_j moves any refinement into the end or start family ([`exists_mem_stabilizer_mul_mem_endFamily_union_startFamily`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.exists_mem_stabilizer_mul_mem_endFamily_union_startFamily)). This is the step that §1.3 will use to extend t_D from the endpoint refinements to all of them.
- **The start family as a coset** — left translation by any permutation sending n to 1 [carries the end family onto the start family](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.smul_endFamily_eq_startFamily).
- **The kernel multiplicity coefficient** — c_n = 2^n − n(n+1)/2 − 1 [as an integer](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/KernelMultiplicity.html#TauCeti.cast_kernelMultiplicityCoeff). It satisfies [the recursion c_{n+1} = 2c_n + n(n−1)/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/KernelMultiplicity.html#TauCeti.kernelMultiplicityCoeff_succ) and [vanishes exactly in rank at most two](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/KernelMultiplicity.html#TauCeti.kernelMultiplicityCoeff_eq_zero_iff).

### Notable definitions and infrastructure

- **The logarithmic derivative of a character** — [`addLogDeriv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AdditiveCharacter.html#TauCeti.addLogDeriv) sends a continuous character to the unique ℚ_p-linear map that it agrees with, after the logarithm, near 1. It is surjective, and its kernel is the smooth characters. This is what turns questions about H_char into linear algebra over K.
- **Block tuples** — [`blockTuple`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/BlockTuple.html#TauCeti.blockTuple) is the general, coefficient-agnostic form of §0.2's block characters. Over the character space, the block tuples at j [have dimension 2(1 + [K : ℚ_p])](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/CharacterSpace.html#TauCeti.finrank_range_blockTuple_continuousAddHom_units) and the constant tuples [have dimension 1 + [K : ℚ_p]](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/CharacterSpace.html#TauCeti.finrank_range_const_continuousAddHom_units).
- **The end family as a point stabiliser** — [`endFamily_eq_stabilizer`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.endFamily_eq_stabilizer) and [its identification with S_{n−1}](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Refinement.html#TauCeti.endFamilyMulEquiv) give the group-theoretic form of the induction on n.

### Roadmap coverage

Layer 0 is partial. §0.1 and §0.3 are done. §0.2 is done except for one claim: that each H_j lies in Hom_{P_j,g′}(T(K), E), which is the hypothesis for the parabolic Weyl transport. §0.4, the refinement presentation by R_D and s_D, has not begun. Layer 1 is partial: §1.1 is done, and §§1.2–1.6 (the gluing, every-refinement compatibility, the comparison theorem, the kernel dimension and transversality) have not begun. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **The inclusion of block characters into Hom_{P_j,g′} (§0.2)** — this is the last item of §0.2. It needs the parabolic character space of TriangulineVarietyAndItsLocalModel §11.8, and the tree index has no carrier for it.
- **The refinement presentation (§0.4)** — this needs 𝔈 and ζ_w from LocallyAnalyticRepresentationsOfLocalGroups, and Q, Q_w and κ_w from TriangulineVarietyAndItsLocalModel. No such carriers appear in the tree. The only trianguline material present concerns conditions on parameters: generic, regular and ordinary.
- **Ding's comparison theorem and its kernel (§§1.2–1.6)** — the combinatorial inputs are ready: the endpoint families, the block-permutation lemma, the spanning theorem and c_n. The theorem waits on the same supplier carriers as §0.4. Once t_D exists, the kernel dimension c_n·[K : ℚ_p] is rank–nullity.
- **The minimal representation π_min(D) (Layer 2)** — it is built from Ker(t_D), so it cannot start before Layer 1.
- **The Artinian algebra A_D (Layer 5)** — this needs only Layer 1, apart from its last step. It also requires deformation rings from LocalGaloisDeformationRings and a completed Bernstein centre from SmoothRepresentationsOfLocalGroups, so it is no nearer than the comparison theorem.
