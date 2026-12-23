<!--tauceti-status:v1 {"roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: rho as the least upper bound of the l2 operator-norm ratio over finitely supported f","state":"partial"},{"id":"Layer 2","remaining":"Dirichlet-form identities of 2.1; the expansion inequalities 1 - sqrt(1 - Phi^2) \u003c= 1 - rho \u003c= Phi (2.2); Kesten's criterion (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b05bbcd66a33457f3967f077e9f36e9eeefe25415a89acc2a459244de1e3e51c","roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: KestenAmenabilityAndSpectralRadius

This file documents the status of the KestenAmenabilityAndSpectralRadius roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for its last item, the identification of ρ(μ) as an operator norm (1.3). Layer 2 has its definitions and the Følner-set comparison (2.3), but not the expansion inequalities or Kesten's criterion. Layer 3, on free groups and cogrowth, has not begun.

### Named results

- **Convergence of even return probabilities** — for any nonnegative, summable, symmetric μ on any group, p_(2n)^(1/(2n)) converges to the spectral radius ρ(μ) = limsup p_n^(1/n). This is item 1.2, proved without a mass-one or generating hypothesis ([`tendsto_returnProb_two_mul_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/SpectralRadius.html#TauCeti.tendsto_returnProb_two_mul_rpow)).
- **Expansion and Følner sets** — if μ is nonnegative and summable and its support generates G, the expansion constant Φ(μ) vanishes exactly when G has Følner sets. This is item 2.3, the bridge from expansion to amenability ([`expansionConst_eq_zero_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Expansion.html#TauCeti.expansionConst_eq_zero_iff_hasFoelnerSets)).
- **Young's inequality for discrete convolution** — ‖μ ⋆ f‖₂ ≤ ‖μ‖₁‖f‖₂ for summable μ and square-summable f on a group. This is the convolution bound of item 1.1, which items 1.3 and 2.2 also need ([`l2Norm_ringConvolution_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/DiscreteConvolution.html#DiscreteConvolution.l2Norm_ringConvolution_le)).
- **Log-convexity of even return probabilities** — for symmetric μ, p_(j+n)² ≤ p_(2j) p_(2n), by Cauchy–Schwarz for convolution powers ([`sq_returnProb_add_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/L2.html#TauCeti.sq_returnProb_add_le)). It complements supermultiplicativity p_j p_n ≤ p_(j+n) ([`returnProb_mul_returnProb_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.returnProb_mul_returnProb_le)).

### Notable definitions and infrastructure

- **The spectral radius of a walk** ([`walkSpectralRadius`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.walkSpectralRadius)) — ρ(μ) = limsup p_n^(1/n), built on the return probabilities p_n = μ^{*n}(1). It is defined for real step functions with arbitrary support, which is the generality items 1.2 and 1.3 ask for.
- **The expansion constant** ([`expansionConst`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Expansion.html#TauCeti.expansionConst)) — the infimum over finite nonempty K of the edge boundary Σ_s μ(s)|sK ∖ K| divided by |K|. It uses left translates, matching the library's Følner sets, and is the quantity the two inequalities of 2.2 compare with ρ.
- **The monoid-algebra bridge** ([`MonoidAlgebra.convPow_coeff`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#MonoidAlgebra.convPow_coeff)) — for finitely supported μ, convolution powers are coefficient functions of ring powers. This is how Layer 3's word counting and its pushforwards along homomorphisms are meant to use Layers 1 and 2.

### Roadmap coverage

Layer 1 is partial. Items 1.1 (including its ℓ² norm, convolution bound and self-adjointness) and 1.2 are done, and 1.3, ρ as the least upper bound of ‖μ * f‖₂/‖f‖₂, is open: the tree index has no such statement. Layer 2 is partial. The definitions of 2.1 and the theorem of 2.3 are done. The Dirichlet-form identities of 2.1, the expansion inequalities of 2.2 and Kesten's criterion (2.4) have no counterpart in the tree index. Layer 3 is untouched: there is no free-group step measure, no free-group value, no cogrowth and no Grigorchuk criterion.

## The frontier

- **The operator norm (1.3)** — prove that ρ(μ) is the least upper bound of ‖μ * f‖₂/‖f‖₂ over nonzero finitely supported f. Everything the README's route uses is now in place: 1.2, the ℓ² bound and the self-adjointness of convolution. It gates 2.2 and through it Kesten's criterion.
- **The Dirichlet form (rest of 2.1)** — prove ‖f‖₂² − ⟨μ * f, f⟩ = E(f) for finitely supported f, and E(1_K) = edgeBoundary μ K. These do not need 1.3, so this work can proceed now.
- **The expansion inequalities (2.2)** — prove 1 − √(1 − Φ²) ≤ 1 − ρ ≤ Φ for every symmetric step measure, via the Rayleigh quotient and the coarea argument. Needs 1.3 and the Dirichlet form.
- **Kesten's criterion (2.4)** — once 2.2 is in, ρ = 1 ⇔ Φ = 0 ⇔ Følner sets ⇔ amenability is a short chain, since 2.3 and [`amenable_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_hasFoelnerSets) are already in the tree.
- **The free-group spectral radius (3.1)** — prove ρ = √(2k − 1)/k for the simple walk on F_k. By the README it needs only 1.1 and the monoid-algebra bridge, both done. Still needed: the walk `freeGroupStep`, the sphere recursion, the power-series identity and the Cauchy–Hadamard step.
