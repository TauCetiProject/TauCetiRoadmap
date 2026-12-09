<!--tauceti-status:v1 {"roadmap":"RobustnessCertificates","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Lipschitz bounds for affine and activation layers, the PSD form of the l2 operator-norm bound, and the product bound for MLPSpec (2.1, 2.2)","state":"partial"},{"id":"Layer 3","remaining":"the LipSDP matrix, its soundness, Schur form and product-point feasibility (3.2), and the multilayer version (3.3)","state":"partial"},{"id":"Layer 4","remaining":"attained bounds for monotone activations and the margin certificates of 4.2","state":"partial"},{"id":"Layer 5","remaining":"one-hidden-layer CROWN soundness and its closed-form l-infinity minimum (5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e0927f0cc61099e6d1fe558331d9faa4f2e6ff3e7b4daa86c440d64ae8af328c","roadmap":"RobustnessCertificates","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RobustnessCertificates

This file documents the status of the RobustnessCertificates roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, margin certificates, is done, including exact certified radii for affine classifiers in ℓ² and ℓ∞. Layers 3, 4 and 5 have each finished their first, single-component target: slope restrictions, interval bounds through affine layers and perceptrons, and ReLU envelopes. None of the network-level certificates has landed: the product Lipschitz bound, LipSDP, the interval-bound margin criterion and one-hidden-layer CROWN. Neither have the rational `LDLᵀ` certificates or the worked example.

### Named results

- **The Lipschitz-margin certificate** — if the logits are `L`-Lipschitz in ℓ² and every gap at `x` is at least `m > 0` with `√2·L·ε ≤ m`, the classifier is certified on the `ε`-ball about `x`. This is Tsuzuku–Sato–Sugiyama's Proposition 1 ([`certifiedOn_ball_of_lipschitzWith`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.certifiedOn_ball_of_lipschitzWith)). Per-pair and sup-norm forms are also proved.
- **The exact certificate for affine classifiers** — for `r > 0`, an affine classifier is certified on the `r`-ball if and only if every gap is positive and at least `r` times the dual norm of the difference of the two class functionals ([`certifiedOn_ball_affine_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Affine.html#TauCeti.certifiedOn_ball_affine_iff)). As a result, the certified radius is the least truncated gap over that dual norm ([`certifiedRadius_affine`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Affine.html#TauCeti.certifiedRadius_affine)).
- **Certified radii of a linear layer** — for `y ↦ W y + b`, the dual norm is the ℓ² norm of the row difference on Euclidean inputs ([`certifiedRadius_mulVec_ofLp_add`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Affine.html#TauCeti.certifiedRadius_mulVec_ofLp_add)) and its ℓ¹ norm on sup-norm inputs ([`certifiedRadius_mulVec_add`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Affine.html#TauCeti.certifiedRadius_mulVec_add)).
- **The incremental quadratic constraint** — for an activation slope-restricted in `[α, β]` and nonnegative weights, the weighted sum of `(Δy − αΔu)(βΔu − Δy)` is nonnegative. This is Fazlyab et al.'s Lemma 1, proved for any signed `α`, `β` ([`SlopeRestricted.sum_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/SlopeRestricted.html#TauCeti.SlopeRestricted.sum_nonneg)).
- **Soundness of the CROWN neuron relaxation** — on `[l, u]`, the output coefficient times the chosen linear relaxation is at most the output coefficient times ReLU ([`mul_crownRelax_le`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/ReluEnvelope.html#TauCeti.mul_crownRelax_le)).

### Notable definitions and infrastructure

- **The robustness predicate and certified radius** — [`CertifiedOn`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.CertifiedOn) and the [certified radius](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/Margin.html#TauCeti.certifiedRadius), valued in `ℝ≥0∞`. Every later certificate is stated in terms of these.
- **Slope restriction** — [`SlopeRestricted`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/SlopeRestricted.html#TauCeti.SlopeRestricted) covers ReLU, tanh and leaky ReLU (for every real slope `c`). Slope restriction in `[0, K]` is proved equivalent to being monotone and `K`-Lipschitz ([`slopeRestricted_zero_iff_monotone_and_lipschitzWith`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/SlopeRestricted.html#TauCeti.slopeRestricted_zero_iff_monotone_and_lipschitzWith)).
- **The per-neuron CROWN choice** — [`crownRelax`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Robustness/ReluEnvelope.html#TauCeti.crownRelax) chooses the slope and intercept for each sign case. Envelope lemmas show that the upper chord is the least affine upper bound. It is the input to the one-hidden-layer bound of 5.2.

### Roadmap coverage

Layer 1 (1.1–1.3) is done. Layer 3 is partial: 3.1 is done, but the LipSDP matrix, its soundness, its Schur form and the multilayer version (3.2, 3.3) are open. Layer 5 is also partial: 5.1 is done, and the one-hidden-layer soundness and its closed-form ℓ∞ minimum (5.2) are open. Layer 4 is partial on the strength of the current source, though these results did not land in this window. That source contains the interval bounds of an affine layer with soundness and coordinatewise exactness, and their propagation through every prefix of an `MLPSpec` with monotone activations. The margin criteria of 4.2 are absent. Layer 2 is partial only in that tanh is now known to be 1-Lipschitz. The layer and perceptron Lipschitz bounds and the semidefinite form of `‖W‖₂² ≤ λ` are open. Layer 6 is untouched. The source has positive-definite `LDL` facts but not the semidefinite factorization.

## The frontier

- **One-hidden-layer CROWN (5.2)** — define `Λ` and `κ` from `crownRelax`, prove `Λ·x + κ ≤ c·f(x)` on the input set, and compute its minimum over an ℓ∞ ball. The pre-activation bounds enter only as a hypothesis, so nothing else blocks it.
- **Interval-bound margin certificates (4.2)** — derive the elementary output-box criterion and the specification-layer gap bound from the existing interval bound propagation. That monotone activations attain both box bounds is also open.
- **LipSDP for one hidden layer (3.2)** — define the block matrix `M(ρ, t)` and prove soundness by adding the incremental quadratic constraint to its quadratic form. The Schur form and product-point feasibility follow; the comparison needs 2.1.
- **Network Lipschitz bounds (2.1, 2.2)** — prove that affine layers are `‖W‖₂`- and `‖W‖_∞`-Lipschitz, that `‖W‖₂² ≤ λ` iff `λ•1 − WᵀW ⪰ 0`, that coordinatewise activations inherit the scalar constant, and that `MLPSpec` realizations satisfy the product bound.
- **Rational `LDLᵀ` certificates and the worked example (Layer 6)** — 6.1 needs only Mathlib and can start now. 6.2 needs every earlier layer, including LipSDP and CROWN.
