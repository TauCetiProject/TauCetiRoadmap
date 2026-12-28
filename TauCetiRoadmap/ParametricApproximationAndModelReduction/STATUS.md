<!--tauceti-status:v1 {"roadmap":"ParametricApproximationAndModelReduction","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.3 error bound for Hurwitz systems without assumed pencil invertibility; a packaged posDef_gramians for both Gramians","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"§8.1 bit extraction and §8.2 the 6/n² super-convergence rate","state":"partial"}],"readme_sha":"4329f634fd18eba1e283ee9fc48f4736afd606bda3b3776d0bc5de1091dc49c5","roadmap":"ParametricApproximationAndModelReduction","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ParametricApproximationAndModelReduction

This file documents the status of the ParametricApproximationAndModelReduction roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the eight layers are done. They cover widths and the weak greedy algorithm, sparse Taylor approximation, weighted POD, empirical interpolation, rational interpolation by projection and the stochastic Galerkin method (Layers 1–4, 6, 7). Balanced truncation (Layer 5) now has Hankel singular values and stability, but its error bound is not yet stated for Hurwitz systems. Deep ReLU approximation (Layer 8) has its VC-dimension lower bound, but not bit extraction or the super-convergence rate.

### Named results

- **The DeVore–Petrova–Wojtaszczyk product inequality** — in a real Hilbert space, a block of squared weak greedy errors is bounded by the first error of the block and a Kolmogorov width. From it follow the transfers of polynomial and exponential width rates to greedy errors ([`prod_greedyError_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GreedyRates.html#TauCeti.prod_greedyError_sq_le), [`greedyError_le_of_widths_le_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GreedyRates.html#TauCeti.greedyError_le_of_widths_le_rpow)).
- **Sparse Taylor approximation** — for a uniformly coercive affine family with operator norms in ℓᵖ, the Taylor coefficients are in ℓᵖ, the series sums unconditionally on the closed unit polydisc, and n largest terms give the uniform rate (n + 1)^(1 − 1/p) (Cohen–DeVore, Theorem 3.9 (i) and Corollary 3.10) ([`exists_taylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/SparseTaylor.html#TauCeti.exists_taylorCoeff)).
- **Stability of balanced truncation** — if the retained and discarded Hankel singular values are disjoint, truncating a stable balanced system leaves one that is stable, controllable and observable ([`stable_balanced_truncation`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/GramianTruncation.html#Matrix.stable_balanced_truncation)).
- **The VC-dimension lower bound** — if the positivity sets of a class F have VC dimension at most m, some f in the unit ball of Lip 1 is at sup distance at least 1/(2m + 1) on [0, 1] from every g ∈ F ([`exists_lipBall_far_of_vcDimSet_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/VCLowerBound.html#TauCeti.exists_lipBall_far_of_vcDimSet_le)).
- **Well-posedness of stochastic Galerkin** — with a uniformly bounded and coercive random coefficient, the averaged problem has a unique solution on every closed subspace of L²(Θ, P; U) (Sullivan, Theorem 12.13) ([`existsUnique_stochasticGalerkin`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Stochastic.html#TauCeti.existsUnique_stochasticGalerkin)).

### Notable definitions and infrastructure

- **The Kolmogorov n-width** ([`kolmogorovWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/KolmogorovWidth.html#TauCeti.kolmogorovWidth)) is the object every Layer 1 rate is stated in. It measures rank with `Module.rank`, so infinite-dimensional subspaces are correctly excluded.
- **Transfer functions of descriptor systems** ([`transferFunction`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/TransferFunction.html#Matrix.transferFunction)) are shared by the interpolation results of Layer 6 and the error bound of Layer 5.
- **Recursive Taylor coefficients** ([`paramTaylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/SparseTaylor.html#TauCeti.paramTaylorCoeff)) are defined by coefficient comparison in the affine equation. They are characterised uniquely by that recursion, and they also arise as derivatives divided by factorials, which is what lets Cauchy estimates drive the ℓᵖ summability.

### Roadmap coverage

Layers 1, 2, 3, 4, 6 and 7 are done. Of Layer 1's checks, the ellipsoid example dₙ = aₙ is still not formalised. Layer 2 was completed by the summability of Taylor coefficients and the sparse rate, on top of §§2.1–2.2 and [Stechkin's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Stechkin.html#TauCeti.tsum_rpow_compl_le). Layer 5 is partial. It has the following:

- **Hankel singular values.** The characteristic polynomial of P Q [factors](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Diagonal.html#Matrix.charpoly_mul_transpose_self_mul_mul_transpose_self) as ∏ (X − ηᵢ²), and the ηᵢ are [positive](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/HankelSingularValues.html#Matrix.IsControllable.diagonal_entry_pos_of_lyapunov) for controllable and observable systems.
- **Positive definite Gramians.** The tree has the [Gramian criterion](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/ReachabilityGramian.html#Matrix.posDef_reachabilityGramian_iff) for the reachability Gramian of a stable system.
- **Square-root balancing and stability of the truncation.**
- **An error bound for a diagonally balanced system.** It assumes invertible pencils.

Layer 8 is partial: §8.3 is done, while §§8.1–8.2 have not begun.

## The frontier

- **The error bound for Hurwitz systems (§5.3)**: the [existing bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TransferError.html#Matrix.norm_transferFunction_sub_transferFunction_submatrix_castLE_le) has to be combined with the new stability theorem. That means deriving invertibility of the pencils on the imaginary axis from the Hurwitz hypothesis, and stating ‖H(iω) − Hᵣ(iω)‖ ≤ 2 Σ ηⱼ for every real ω, as `norm_realTransfer_sub_le` asks.
- **Bit extraction (§8.1)**: the ReLU network that interpolates a ±1 walk at the points i/n² is the entry point to the rest of Layer 8. Nothing for it, or for the class `reluClass`, is in the tree.
- **Super-convergence (§8.2)**: the rate 6/n² for the unit ball of Lip 1 follows once bit extraction is available. The Besov headline has no Lean name, because the pinned libraries have no Besov space on the cube.
- **Positive definite Gramians as stated (§5.1)**: the controllability side is in the tree through the reachability Gramian. A packaged `posDef_gramians` for both P and Q of a Hurwitz, controllable and observable system is still not stated.
- **The ellipsoid check (§1.1)**: dₙ = aₙ for the ℓ² ellipsoid is the one Layer 1 check not yet formalised.
