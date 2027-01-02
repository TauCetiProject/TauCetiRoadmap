<!--tauceti-status:v1 {"roadmap":"CondensationInRandomTrees","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: tail asymptotic P(ξ \u003e k) ∼ k pₖ/θ for MassRV masses, the moment dichotomy, and laws with a prescribed mean","state":"partial"},{"id":"Layer 2","remaining":"§2.1 DDSConditions and the linear-excess local estimate; the MassRV case of the §2.3 criterion; §2.4 deletion in the linear range","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2965742f76c3ab95e4fd2dadecf5dc38dfde7ad0e75344e2a44cd2494e73e68a","roadmap":"CondensationInRandomTrees","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: CondensationInRandomTrees

This file documents the status of the CondensationInRandomTrees roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done apart from the tail, moment and prescribed-mean results of §1.2. Three parts of it are complete: the finite identities for a word conditioned on its sum (§1.1), the ratio and Potter estimates for regularly varying masses (§1.2), and local subexponentiality up to Kesten's bound (§1.3). Layer 2 is partial: the residual word and the total-variation deletion criterion are proved, and the local large deviation estimate is not. Layers 3–7 have not begun.

### Named results

- **Kesten's bound**: for a law on ℕ with subexponential masses and any ε > 0, the atom at k of a sum of r independent letters is at most C(1+ε)^r pₖ, uniformly in r and for all large k. ([`SubexponentialMass.exists_eventually_forall_sumMass_le`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/ConvolutionPower.html#TauCeti.Condensation.SubexponentialMass.exists_eventually_forall_sumMass_le))
- **Deletion of the largest letter in total variation**: suppose the residual weight of an independent word of length n − 1 is at least 1 − ε with probability tending to one. Then the word conditioned on its sum, with its largest letter removed, approaches n − 1 independent letters in total variation. Its maximum is also unique with probability tending to one ([`tendsto_sumCond_real_existsUnique`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/DeletionCriterion.html#TauCeti.Condensation.tendsto_sumCond_real_existsUnique)). ([`tendsto_tvDist_map_swapDrop_sumCond`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/DeletionCriterion.html#TauCeti.Condensation.tendsto_tvDist_map_swapDrop_sumCond))
- **The exact law of the residual word**: on the event of a unique maximum, the conditioned word's residual word is u with probability equal to the residual weight of u times its independent mass. The maximizer's position is uniform and independent of u ([`sumCond_real_firstMax_swapDrop_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SwapDrop.html#TauCeti.Condensation.sumCond_real_firstMax_swapDrop_unique)). ([`sumCond_real_swapDrop_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SwapDrop.html#TauCeti.Condensation.sumCond_real_swapDrop_unique))
- **Subexponentiality and the middle of the convolution**: long-tailed masses are subexponential exactly when the middle part of the self-convolution is o(pₖ) for every cutoff tending to infinity. A dyadic lower bound is a sufficient condition, and through it regularly varying masses are [subexponential](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/MassRV.html#TauCeti.Condensation.MassRV.subexponentialMass). ([`LongTailedMass.subexponentialMass_iff_forall_isLittleO`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SubexponentialMass.html#TauCeti.Condensation.LongTailedMass.subexponentialMass_iff_forall_isLittleO))
- **The prefix formula**: given that the word sums to k, a prefix of sum j ≤ k has probability equal to the product of its masses, times the remaining atom at k − j, divided by the atom at k. ([`sumCond_real_take`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond_real_take))

### Notable definitions and infrastructure

- **The conditioned word law** [`sumCond`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumCond) and its atom [`sumMass`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SumConditioning.html#TauCeti.Condensation.sumMass). Every estimate of Layers 1, 2 and 5 is stated about these two objects.
- **Regularly varying masses** [`MassRV`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/MassRV.html#TauCeti.Condensation.MassRV). Its transfer from real regular variation to masses on ℕ is done, including uniform ratios along floors and [Potter's bounds for mass ratios](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/MassRV.html#TauCeti.Condensation.MassRV.eventually_forall_div_mem_Icc).
- **The swap-and-drop map** [`swapDrop`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SwapDrop.html#TauCeti.Condensation.swapDrop) and the [`residualWeight`](https://taucetiproject.org/docs/TauCeti/Probability/Condensation/SwapDrop.html#TauCeti.Condensation.residualWeight). They turn the deletion of the maximum into a density against the independent word.

### Roadmap coverage

Layer 1 is partial. §1.1 and §1.3 are done; §1.3 includes qᵣ(k) ∼ r pₖ, the subexponentiality of r-fold sums and Kesten's bound. §1.2 has the definition, eventual positivity, uniform ratios, uniqueness of θ and the discrete Potter bounds. The index holds no tail asymptotic P(ξ > k) ∼ k pₖ/θ for masses, no moment dichotomy and no law with a prescribed mean. Layer 2 is partial: §2.2 is done, and the general criterion of §2.3 is proved. The index has no `MassRV` specialisation of the §2.3 criterion, no `DDSConditions`, no linear-excess estimate (§2.1) and no deletion throughout the linear range (§2.4). Layers 3–7 are untouched: the index has no tree weights or tilt domain, allocation laws, extended trees, cyclic-word results, degree-count conditioning or Cauchy-boundary deficit.

## The frontier

- **Tails, moments and prescribed means (§1.2)**: prove P(ξ > k) ∼ k pₖ/θ from the Potter bounds by integrating the step function of mass ratios, then the moment dichotomy and the realisation of every mean 0 < m ≤ 1 when the profile's series converges.
- **The §2.3 criterion under `MassRV`**: assume qₙ(sₙ) ∼ n p_{bₙ}, a residual value asymptotic to bₙ and a maximum that is o(bₙ). Derive the residual-weight hypothesis from the uniform ratios. All the inputs are now proved.
- **The linear-excess local estimate (§2.1)**: define `DDSConditions`, prove it from `MassRV` for 1 < κ < θ, and prove qₙ(s) ∼ n p_{⌊s−nm⌋} uniformly for s − nm ≥ an through tightness, truncated exponential moments and a union bound.
- **Deletion throughout the linear range (§2.4)**: this follows from §2.1 and the proved criterion. It gives the shortest route to §5.1.
- **Weight regimes and allocations (§§3.1–3.2)**: they are independent of Layers 1–2 beyond §1.1, and nothing for them has landed.
