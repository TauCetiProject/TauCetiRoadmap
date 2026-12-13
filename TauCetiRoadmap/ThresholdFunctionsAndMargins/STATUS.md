<!--tauceti-status:v1 {"roadmap":"ThresholdFunctionsAndMargins","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 sign-representation and threshold degree; 1.3 linear threshold iff threshold degree at most one","state":"partial"},{"id":"Layer 2","remaining":"thresholdDegree_symmetric and the parity corollary, after Layer 1.2","state":"untouched"},{"id":"Layer 3","remaining":"Walsh coefficients, Chow's theorem in degree k, and Chow's theorem for the neuron","state":"untouched"},{"id":"Layer 4","remaining":"4.2 the affine margin as half the hull distance; 4.3 the perceptron bound (R/γ⋆)²","state":"partial"}],"readme_sha":"2eb76419ab99ab0962ae1bd7756501e3c03da24bd1baf51d17ce5fb5d9b9dc73","roadmap":"ThresholdFunctionsAndMargins","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ThresholdFunctionsAndMargins

This file documents the status of the ThresholdFunctionsAndMargins roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four layers have their foundations. The maximum-margin theorem of Layer 4 (item 4.1) is proved, uniqueness included, and the single neuron and linear threshold functions of Layer 1 (item 1.1) are in place. Threshold degree, the symmetric-function formula, Chow's theorem, the affine margin and the perceptron bound have not begun.

### Named results

- **The maximum margin is the distance to the hull** ([`isGreatest_margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin)). Over directions of norm at most one, the largest least inner product with a nonempty finite family of points in a real inner product space equals the distance from the origin to the family's convex hull.
- **Uniqueness of the maximizing direction** ([`eq_inv_norm_smul_of_margin_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.eq_inv_norm_smul_of_margin_eq)). If a point of the hull has positive norm and a direction in the unit ball reaches that norm as its margin, the direction is that point rescaled to unit length. So the homogeneous maximum-margin separator is unique when the distance is positive.
- **Linear threshold functions by weights** ([`isLinearThreshold_iff_exists_weights`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Threshold.html#TauCeti.isLinearThreshold_iff_exists_weights)). A Boolean function is computed by the neuron exactly when it tests a weighted sum of its bits plus a bias for strict positivity.

### Notable definitions and infrastructure

- **The single neuron** ([`neuron`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Neuron.html#TauCeti.Neuromanifold.MLPSpec.neuron)). This is the depth-one perceptron of the Neuromanifold library, whose output is [a weighted sum plus a bias](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Neuron.html#TauCeti.Neuromanifold.MLPSpec.neuronOutput_eq_sum). Layers 1 and 3 read Boolean functions off this specification.
- **Linear threshold functions** ([`IsLinearThreshold`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Threshold.html#TauCeti.IsLinearThreshold)). These are the functions the neuron computes, with output zero read as false. This is the left-hand side of the planned identification with threshold degree at most one.
- **The margin** ([`margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.margin)). This is the least inner product of a direction with a finite family. Its order lemmas, attainment and scaling are what the affine margin and the perceptron bound will reuse.

### Roadmap coverage

Layer 1 is partial: 1.1 (the neuron, its affine output, linear threshold functions) is done, while 1.2 (sign-representation and threshold degree) and 1.3 (linear threshold equals threshold degree at most one) have not landed. Layer 4 is partial: 4.1 is done in full, and 4.2 (the affine margin) and 4.3 (the perceptron bound) remain. Layers 2 (threshold degree of symmetric functions, parity) and 3 (Chow's theorem) are untouched.

## The frontier

- **The affine margin (4.2).** Define the affine margin and prove that, with both labels present, its maximum is half the distance between the two class hulls. The route repeats 4.1 on differences of hull points and needs only Mathlib.
- **Threshold degree (1.2).** Define sign-representation and threshold degree, and show that threshold degree is attained and at most `n`. This needs `boolVec` and the multilinear representation `existsUnique_represents` from DecisionTreeComplexity 2.1.
- **The neuron computes exactly threshold degree at most one (1.3).** This needs 1.2 and a perturbation of the bias to remove zeros of the output on the cube.
- **The perceptron bound (4.3).** Bound the number of perceptron updates by `(R/γ⋆)²` and show that this beats every bound Novikoff's theorem gives on the sample. It rests on 4.1, which is done, and on the perceptron and Novikoff's bound from OnlineLearningAndLittlestoneDimension 3.1–3.2.
- **Symmetric threshold degree and Chow's theorem (Layers 2–3).** Prove that the threshold degree of a symmetric function is its number of sign changes, with Minsky and Papert's parity bound as a corollary. Then prove Chow's theorem in degree `k` and for the neuron. These need 1.2 and 1.3, the symmetrization of DecisionTreeComplexity 4.1, and the Walsh coefficients and Plancherel identity of BooleanFunctionAnalysis 1.1–1.3.
