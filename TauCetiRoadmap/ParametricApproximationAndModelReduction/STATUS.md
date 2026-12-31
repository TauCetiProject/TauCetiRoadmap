<!--tauceti-status:v1 {"roadmap":"ParametricApproximationAndModelReduction","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"§8.1 bit extraction (exists_bitExtraction) and §8.2 the 6/n² rate (exists_reluClass_lipBall_approx); the Besov headline awaits Besov spaces on the cube","state":"partial"}],"readme_sha":"47c8c18e3189af9f83bcb8646ca31fa491dde5e775e9989eb8f9a7c4be8b2a53","roadmap":"ParametricApproximationAndModelReduction","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: ParametricApproximationAndModelReduction

This file documents the status of the ParametricApproximationAndModelReduction roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Seven of the eight layers are done: widths and the weak greedy algorithm, sparse Taylor approximation, weighted POD, empirical interpolation, balanced truncation, rational interpolation by projection and the stochastic Galerkin method. Deep ReLU approximation (Layer 8) has its VC-dimension lower bound, the network classes Υ^(W,L) and the piecewise linear step. It does not have bit extraction or the super-convergence rate.

### Named results

- **The DeVore–Petrova–Wojtaszczyk product inequality** — in a real Hilbert space, a block of squared weak greedy errors is bounded by the first error of the block and a Kolmogorov width. As a consequence, polynomial and exponential width rates transfer to greedy errors ([`prod_greedyError_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GreedyRates.html#TauCeti.prod_greedyError_sq_le), [`greedyError_le_of_widths_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GreedyRates.html#TauCeti.greedyError_le_of_widths_le_rpow)).
- **Sparse Taylor approximation** — take a uniformly coercive affine family with operator norms in ℓᵖ. Its Taylor coefficients are in ℓᵖ, the series sums unconditionally on the closed unit polydisc, and the n largest terms give the uniform rate (n + 1)^(1 − 1/p) (Cohen–DeVore, Theorem 3.9 (i) and Corollary 3.10) ([`exists_taylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/SparseTaylor.html#TauCeti.exists_taylorCoeff)).
- **The balanced truncation error bound** — for a Hurwitz, square-root balanced system, truncating to the first r coordinates changes the transfer function at every imaginary frequency by at most twice the sum of the discarded Hankel singular values ([`norm_transferFunction_sub_balancedTruncation_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Control/BalancedTruncation.html#Matrix.norm_transferFunction_sub_balancedTruncation_le)). The truncated system is itself Hurwitz ([`isHurwitz_balancedTruncation`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Control/BalancedTruncation.html#Matrix.isHurwitz_balancedTruncation)).
- **The VC-dimension lower bound** — if the positivity sets of a class F have VC dimension at most m, some f in the unit ball of Lip 1 is far from every g ∈ F in sup distance on [0, 1], by at least the roadmap's 1/(2m + 3) ([`exists_lipBall_far_of_vcDimSet_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/VCLowerBound.html#TauCeti.exists_lipBall_far_of_vcDimSet_le)).
- **Well-posedness of stochastic Galerkin** — with a uniformly bounded and coercive random coefficient, the averaged problem has a unique solution on every closed subspace of L²(Θ, P; U) (Sullivan, Theorem 12.13) ([`existsUnique_stochasticGalerkin`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Stochastic.html#TauCeti.existsUnique_stochasticGalerkin)).

### Notable definitions and infrastructure

- **The Kolmogorov n-width** ([`kolmogorovWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.kolmogorovWidth)) is the quantity in which every Layer 1 rate is stated. It measures rank with `Module.rank`, so infinite-dimensional subspaces are correctly excluded. Its model example is now computed: for nonincreasing positive semi-axes, the [widths of an ellipsoid](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/EllipsoidWidth.html#HilbertBasis.kolmogorovWidth_ellipsoid) in the coordinates of any Hilbert basis are its semi-axes.
- **Transfer functions of descriptor systems** ([`transferFunction`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/TransferFunction.html#Matrix.transferFunction)) are used both by the interpolation results of Layer 6 and by the error bound of Layer 5.
- **The ReLU classes Υ^(W,L)** ([`reluClass`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/DeepNarrow.html#TauCeti.reluClass)) are the functions computed by networks with L hidden layers of width W. They are closed under composition and monotone in depth and width. They already contain the continuous piecewise linear functions in width 3 ([DeVore–Hanin–Petrova, Proposition 3.9](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/DeepNarrow.html#TauCeti.AffineOffFinset.exists_mem_reluClass_three_eqOn)), which is the first half of the route to the 6/n² rate.

### Roadmap coverage

Layers 1 through 7 are done. Layer 1 has now discharged its ellipsoid check as well: the ellipsoid is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HilbertBasis/Ellipsoid.html#HilbertBasis.isCompact_ellipsoid) when its semi-axes tend to zero, and its widths are its semi-axes. Layer 5's error bound is stated for the complexified transfer function, under a different name from the README's `norm_realTransfer_sub_le`. Layer 8 is partial. §8.3 is done. §8.1 has the class `reluClass` but not bit extraction. §8.2 has the piecewise linear step but not the rate, and its Besov headline has no Lean statement yet.

## The frontier

- **Bit extraction (§8.1)**: a network in Υ^(11, 15n+2) that interpolates a ±1 walk at the points i/n² and moves by at most 1 between nodes. A search of the tree finds nothing for it, and the rest of Layer 8 depends on it.
- **Super-convergence (§8.2)**: the rate 6/n² on the unit ball of Lip 1 in Υ^(11, 16n+2). The piecewise linear interpolant in Υ^(3,n) is available, so what remains is bit extraction and the encoding of the residual as a walk.
- **The Besov headline (§8.2)**: the roadmap gives it no Lean name, because the pinned libraries have no Besov space on the cube. It waits on ClassicalApproximationSpaces for that space and on ReLUNetworkExpressivity for Yarotsky's products.
