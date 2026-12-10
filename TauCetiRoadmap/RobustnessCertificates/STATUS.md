<!--tauceti-status:v1 {"roadmap":"RobustnessCertificates","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Lipschitz bounds for affine and activation layers, the PSD form of the l2 operator-norm bound, and the product bound for MLPSpec (2.1, 2.2)","state":"partial"},{"id":"Layer 3","remaining":"multilayer LipSDP for MLPSpec with product-point feasibility (3.3)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the worked example comparing exact, product, LipSDP, interval and CROWN radii (6.2)","state":"partial"}],"readme_sha":"e0927f0cc61099e6d1fe558331d9faa4f2e6ff3e7b4daa86c440d64ae8af328c","roadmap":"RobustnessCertificates","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: RobustnessCertificates

This file documents the status of the RobustnessCertificates roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three certificate families now have working certificates. Layer 1 (margin certificates), Layer 4 (interval bound propagation) and Layer 5 (one-hidden-layer CROWN) are done. LipSDP is done for one hidden layer, and the semidefinite `LDLᵀ` factorization behind rational certificates has landed. The open work is the network Lipschitz bounds of Layer 2, multilayer LipSDP and the worked example that compares the four radii.

### Named results

- **The Lipschitz-margin certificate** — if the logits are `L`-Lipschitz in ℓ² and every gap at `x` is at least `m > 0` with `√2·L·ε ≤ m`, the classifier is certified on the `ε`-ball. This is Tsuzuku–Sato–Sugiyama's Proposition 1, with per-pair and sup-norm forms ([`certifiedOn_ball_of_lipschitzWith`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.certifiedOn_ball_of_lipschitzWith)).
- **The exact certificate for affine classifiers** — an affine classifier is certified on the `r`-ball exactly when every gap is positive and at least `r` times the dual norm of the difference of the class functionals. So its certified radius is a least ratio of gap to dual norm ([`certifiedRadius_affine`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Affine.html#TauCeti.certifiedRadius_affine)).
- **The LipSDP Lipschitz bound** — for a one-hidden-layer network with activation slope-restricted in `[α, β]`, positive semidefiniteness of `M(ρ, t)` makes the network `√ρ`-Lipschitz in ℓ². This is Fazlyab et al.'s Theorem 1, for signed `α ≤ β` ([`lipschitzWith_of_posSemidef_lipSDPMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/LipSDP.html#TauCeti.lipschitzWith_of_posSemidef_lipSDPMatrix)). For `α = 0` the product-of-norms point is feasible, so LipSDP is never worse than the product bound ([`posSemidef_lipSDPMatrix_product_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/LipSDP.html#TauCeti.posSemidef_lipSDPMatrix_product_bound)).
- **The CROWN certificate** — the backward linear bound of a one-hidden-layer ReLU network is sound. Its closed-form minimum over an ℓ∞ box certifies the box when it is positive for every competing class ([`certifiedOn_Icc_of_crownBound`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Crown.html#TauCeti.certifiedOn_Icc_of_crownBound)).
- **The `LDLᴴ` factorization of a semidefinite matrix** — over a star-ordered field, a matrix is positive semidefinite if and only if it is `L·diag d·Lᴴ` with `L` lower unitriangular and `d ≥ 0` ([`posSemidef_iff_exists_LDL`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosSemidef/LDL.html#Matrix.posSemidef_iff_exists_LDL)). Over ℚ this gives exact witnesses, and [`map_ratCast`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosSemidef/LDL.html#Matrix.PosSemidef.map_ratCast) carries them to ℝ.

### Notable definitions and infrastructure

- **The robustness predicate and certified radius** — [`CertifiedOn`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.CertifiedOn) and the [certified radius](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.certifiedRadius), valued in `ℝ≥0∞`. Every certificate in the roadmap is stated in their terms.
- **The LipSDP matrix** — [`lipSDPMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/LipSDP.html#TauCeti.lipSDPMatrix), with its block decomposition and quadratic-form identity. These make the Schur form and the per-pair gap bound short corollaries, and are the template for the multilayer matrix of 3.3.
- **The specification layer for interval bounds** — [`ibpGapBounds`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/IntervalBound.html#TauCeti.Neuromanifold.MLPSpec.ibpGapBounds) bounds each gap by running the last affine layer on row differences. It is sound and never worse than subtracting output-box bounds, so it is the interval certificate the worked example needs.

### Roadmap coverage

Layers 1, 4 and 5 are done. Layer 4 covers interval propagation through every `MLPSpec` prefix with monotone activations, per-layer exactness of the propagated bounds, and both the elementary and specification-layer margin certificates. Layer 5 covers ReLU envelopes and one-hidden-layer CROWN with its ℓ∞ minimum. Layer 3 is partial. Slope restrictions (3.1) and all of 3.2 are done: soundness, the per-pair form, the Schur form and product-point feasibility. The last two are proved for any `β`, not only `β = 1`. Multilayer LipSDP (3.3) is open. Layer 6 is partial: the rational semidefiniteness certificates of 6.1 are in, and the worked example 6.2 is not. Layer 2 remains partial. Only the scalar Lipschitz facts for activations such as tanh are in place. The Lipschitz bounds for affine layers, the semidefinite form of `‖W‖₂² ≤ λ` and the product bound for `MLPSpec` (2.1, 2.2) are open.

## The frontier

- **Network Lipschitz bounds (2.1, 2.2)** — show that affine layers are `‖W‖₂`- and `‖W‖_∞`-Lipschitz, that `‖W‖₂² ≤ λ` iff `λ•1 − WᵀW ⪰ 0`, that coordinatewise activations inherit the scalar constant, and that `MLPSpec` realizations satisfy the product bound. Nothing upstream blocks this. It is the last missing input for 6.2.
- **The worked example (6.2)** — compute and compare the exact, product, LipSDP, interval and CROWN radii for the two-neuron network. Every input except 2.2 is in place. The product bound also needs `‖W₁‖₂` computed as the golden ratio.
- **Multilayer LipSDP (3.3)** — state the stacked matrix for `MLPSpec`, prove soundness from the one-layer quadratic-form argument, and show that the telescoping product point is feasible.
