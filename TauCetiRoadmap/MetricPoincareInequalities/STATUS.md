<!--tauceti-status:v1 {"roadmap":"MetricPoincareInequalities","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"two-map constant γ⁺ (§1.1(b)), instances (§1.1(c)), symmetrisation and two-map spectral formula (§1.2(c)–(d′)), most of §1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"27650e0c43d92b23d4550624fd0fc3db31284dbf497f59dfd93c57b60dd7c34a","roadmap":"MetricPoincareInequalities","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: MetricPoincareInequalities

This file documents the status of the MetricPoincareInequalities roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partly done. The Poincaré constant is defined, the real and Hilbert-target identification with the spectral gap is proved, and some of its calculus is in place. The two-map constant and most of the calculus are still missing. Layers 2, 3 and 4 (CN spaces and midpoint averaging, comparison and lazy walks, and graph products) have not begun.

### Named results

- **The Poincaré constant for real targets is the reciprocal spectral gap.** Take the transition matrix of a Markov kernel on a finite set and a probability measure that is not a point mass. Then γ₂(ℝ) = 1/γ, where γ is the spectral gap, with 1/0 = ∞. This is §1.2(a): [`poincareConst_real_eq_inv_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Hilbert.html#ProbabilityTheory.Kernel.poincareConst_real_eq_inv_spectralGap).
- **Hilbert targets reduce to real ones.** For the exponent 2, every nonzero real inner product space has the same constant as ℝ, for any real square matrix and weight vector. This is §1.2(b): [`poincareConst_innerProductSpace_eq_real`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Hilbert.html#Matrix.poincareConst_innerProductSpace_eq_real).
- **The Hilbert-target spectral identity.** Combining the two gives γ₂(H) = 1/γ, the roadmap's first headline theorem: [`poincareConst_innerProductSpace_eq_inv_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Hilbert.html#ProbabilityTheory.Kernel.poincareConst_innerProductSpace_eq_inv_spectralGap).
- **The optimal constant is attained.** When the constant is finite, it satisfies the inequality that defines it: [`pairEnergy_le_toReal_poincareConstKernel_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Basic.html#Matrix.pairEnergy_le_toReal_poincareConstKernel_mul).

### Notable definitions and infrastructure

- **Energies for an arbitrary kernel on the target.** [`pairEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Basic.html#TauCeti.pairEnergy) and [`kernelEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Basic.html#Matrix.kernelEnergy) are stated for two maps, with the one-map energies as the diagonal case. That is the form the two-map constant and Layer 4 will need. They are identified with twice the variance and twice the Dirichlet form, matching the normalisation the roadmap fixes.
- **The Poincaré constant of a kernel.** [`poincareConstKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Basic.html#Matrix.poincareConstKernel) is an infimum in [0, ∞], and [`poincareConst`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MetricPoincare/Basic.html#Matrix.poincareConst) is its case for the kernel dᵖ. The API covers the bound and the infimum characterisation, and the exact conditions for the constant to be 0 or ∞. It also checks the roadmap's examples: complete resampling has constant 1 and the identity chain has constant ∞.

### Roadmap coverage

Layer 1 is partial. §1.1(a) and the one-map half of §1.1(d) are done. §1.1(b) is missing: no two-map constant `twoMapPoincareConst` or kernel version appears in the tree. So are the identifications of §1.1(c) with the constants of Mendel–Naor, multigraphs, Kondo–Toyoda and Naor–Silberman. §1.2(a) and (b) are done. §1.2(c) (adjoint and symmetrisation) and §1.2(d)/(d′) (the two-map spectral formula and `zeroSumSpectralRadius`) are missing. Of §1.3, only isometric embeddings of the target and pullback of a kernel are proved. Still missing are bi-Lipschitz maps, scaling, completion, ℓᵖ products, domination, laziness and edge completion. Layers 2, 3 and 4 are untouched: the tree holds no CN midpoint structure, Fréchet variance, permutation kernel, midpoint runs, Cesàro average or two-map product bound for this roadmap. The CN inequality from the CATZeroSpaces supplier is available for them.

## The frontier

- **The two-map constant γ⁺ (§1.1(b), (d)).** Define `twoMapPoincareConst` and its kernel version on top of the existing two-map energies. Then prove that γ_p ≤ γ⁺_p, that a finite γ⁺ is attained, and the dichotomy that γ⁺ is 0 or at least 1. Everything in Layer 4 depends on it.
- **The rest of the calculus (§1.3).** This means bi-Lipschitz targets, completion, ℓᵖ products, the domination lemma, and the scaling γ_p((1−a)I + aQ) = γ_p(Q)/a. Laziness and domination feed §3.9 directly.
- **Symmetrisation and the two-map spectral formula (§1.2(c), (d′)).** Prove the adjoint identity of energies for stationary π. Then prove γ⁺₂(A) = 1/(1 − λ(A)) for symmetric stochastic A, which needs the zero-sum spectral radius as a new definition.
- **CN spaces and one midpoint round (§§2.4–2.5).** Layer 2 can start now. It needs the `IsCNMidpoint` structure, the Fréchet variance and `midpointRound`, and the CN inequality and CAT(0) API from CATZeroSpaces are already in the tree.
- **The instance dictionary (§1.1(c)).** Identify the constants with those of Mendel–Naor, Kondo–Toyoda and Naor–Silberman. This mostly unfolds definitions, but it is what lets downstream roadmaps cite the literature's constants.
