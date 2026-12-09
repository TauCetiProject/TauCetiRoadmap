# Progress log: ThresholdFunctionsAndMargins

An append-only record of what landed on the ThresholdFunctionsAndMargins roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1849033bb1bbec9e33517d2a821189bbe96f581e","prs":[48441,52611],"roadmap":"ThresholdFunctionsAndMargins","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## ThresholdFunctionsAndMargins: 2026-11-29 to 2026-12-05 (`1849033` to `1b93b9e`)

The margin layer now has its first theorem: [the maximum margin is the distance to the hull](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin), which says that over directions in the closed unit ball, the largest least inner product with a nonempty finite family of points equals the distance from the origin to the family's convex hull (TauCeti#48441). It comes with [uniqueness of the maximizing direction](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.eq_inv_norm_smul_of_margin_eq): when that distance is positive, the only maximizer is the nearest point of the hull rescaled to unit length. Around these sits a small working API for [the margin](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.margin) itself, covering attainment at a point of the family, comparison with inner products, and scaling.

At the other end of the roadmap, the single neuron is now the depth-one perceptron of the Neuromanifold library, and its [output](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Neuron.html#TauCeti.Neuromanifold.MLPSpec.neuronOutput) is shown to be [a weighted sum of the inputs plus a bias](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Neuron.html#TauCeti.Neuromanifold.MLPSpec.neuronOutput_eq_sum). [Linear threshold functions](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Threshold.html#TauCeti.IsLinearThreshold) are the Boolean functions the neuron computes, with output zero read as false. They are [characterised by weights and a bias](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Threshold.html#TauCeti.isLinearThreshold_iff_exists_weights) without reference to the perceptron machinery (TauCeti#52611).

Much is still missing. Sign-representation and threshold degree are not yet defined, so the equivalence between linear threshold functions and threshold degree at most one is still open. Neither the symmetric-function degree formula nor Chow's theorem has been started, and the affine margin and the perceptron bound are not there yet.
