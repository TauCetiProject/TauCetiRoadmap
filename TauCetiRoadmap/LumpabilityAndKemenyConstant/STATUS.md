<!--tauceti-status:v1 {"roadmap":"LumpabilityAndKemenyConstant","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"IsLumpableFrom, the time-reversal sufficient condition (2.1) and the Burke–Rosenblatt converse (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"charpoly of P − Π (3.1), the eigenvalue formula for trace Z (3.2), Hunter's bound (3.3), lumping lowers Kemeny's constant (3.4)","state":"untouched"}],"readme_sha":"7befb83790baabaebb697587840a7a0b942204d70354099b42009b17bf358a75","roadmap":"LumpabilityAndKemenyConstant","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: LumpabilityAndKemenyConstant

This file documents the status of the LumpabilityAndKemenyConstant roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, strong lumpability, is done: the Kemeny–Snell criterion, the lumped path law, what a lumped chain inherits and the divisibility of characteristic polynomials are all proved. Nothing has landed for Layer 2 (lumping from one initial law) or for Layer 3 (Kemeny's constant and the spectrum).

### Named results

- **The Kemeny–Snell criterion.** A chain is strongly lumpable along `f` exactly when any two states in the same block have the same probability of stepping into every block ([`isStronglyLumpable_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.isStronglyLumpable_iff)). It is proved for a measurable state space and a countable target with measurable singletons, which is more general than the finite setting of the roadmap.
- **The lumped path law.** If a kernel `κ'` records the block probabilities of `κ`, then the image path of the chain of `κ`, started from any initial measure `ν`, is the chain of `κ'` started from `ν.map f` ([`IsLumping.map_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.map_markovChainLaw)).
- **What a lumping inherits.** Lumping sends stationary laws to stationary laws ([`IsLumping.invariant_map`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.invariant_map)) and reversing measures to reversing measures ([`IsLumping.isReversible_map`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.isReversible_map)). Along an onto map it also preserves irreducibility ([`IsLumping.isIrreducible`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.isIrreducible)).
- **The spectrum of a lumped chain.** For a finite chain lumped along an onto map, the characteristic polynomial of the lumped transition matrix divides that of the original. So the lumped eigenvalues are eigenvalues of `P`, counted with at most their multiplicities ([`IsLumping.charpoly_dvd`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.charpoly_dvd)).

### Notable definitions and infrastructure

- **Lumpings and strong lumpability.** [`IsLumping`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping) is the block-transition identity `κ x (f⁻¹{t}) = κ' (f x) {t}`. [`IsStronglyLumpable`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsStronglyLumpable) is Kemeny and Snell's path-law definition. Layers 2 and 3 are stated in terms of these two.
- **The block-indicator intertwining.** [`IsLumping.transitionMatrix_mul_indicator`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Lumpability.html#ProbabilityTheory.Kernel.IsLumping.transitionMatrix_mul_indicator) proves `P U = U P̂` for the block-membership matrix `U`. It is how the lumped spectrum is compared with the original, and Layer 3.4 will reuse it through the divisibility.

### Roadmap coverage

Layer 1 is done: milestones 1.1–1.4 are all in the tree. The worked examples in its checks, such as the square and the cube lumped onto Ehrenfest chains, were not found in the tree. Layer 2 is untouched. There is no `IsLumpableFrom`, no sufficient condition through the time reversal, and no Burke–Rosenblatt converse. Layer 3 is untouched as the roadmap states it. The library does have a set-level description of [the spectrum of `P − Π`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/SpectralRadius.html#ProbabilityTheory.Kernel.spectrum_transitionMatrix_sub_stationaryMatrix) for irreducible chains, alongside the fundamental matrix and the eigenvalue bound `|λ| ≤ 1`. None of the characteristic-polynomial identity, the eigenvalue formula, Hunter's bound or the lumping comparison was found.

## The frontier

- **The characteristic polynomial of `P − Π` (3.1).** It remains to prove `(X − 1) χ_(P − Π) = X χ_P` for any probability `π`. The rank-one perturbation lemma [`Matrix.charpoly_add_vecMulVec_of_mulVec_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/RankOne.html#Matrix.charpoly_add_vecMulVec_of_mulVec_eq_smul) and the fact that `P` fixes the constant vector are both in place. Of the open items, this one looks the shortest.
- **The eigenvalue formula (3.2).** Two things remain: that `1` is a simple root of `χ_P` for an irreducible chain, and that `trace Z = Σ 1/(1 − λ)` over the other roots with multiplicity. Both depend on 3.1. The invertibility of `I − P + Π` is already available.
- **Lumping from the stationary law (2.1).** Neither `IsLumpableFrom` nor the time-reversal sufficient condition exists yet. The prefix-law characterisation of the path law that the route needs is in the tree.
- **The Burke–Rosenblatt theorem (2.2).** For a chain reversible with respect to a law of full support, it remains to show that lumping from that law forces the block condition. It needs 2.1's definition, and it closes with the Kemeny–Snell criterion, which is now proved.
- **Hunter's bound and lumping lowers Kemeny's constant (3.3, 3.4).** Both remain: the bound `(n − 1)/2 ≤ trace Z` with its permutation equality case, and the drop of at least `(n − m)/2` under lumping. Both wait on 3.2. 3.4 will also use the divisibility from Layer 1. Its hitting-time reading through HittingAndCoverTimes 2.3 (`sum_mul_meanHittingTime_eq_trace`) was not found in the tree.
