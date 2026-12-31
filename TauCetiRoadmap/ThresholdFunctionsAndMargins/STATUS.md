<!--tauceti-status:v1 {"roadmap":"ThresholdFunctionsAndMargins","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.3: perceptron updates at most (R/γ⋆)² with γ⋆ the distance to the hull of the y i • x i, and optimality among Novikoff bounds","state":"partial"}],"readme_sha":"2eb76419ab99ab0962ae1bd7756501e3c03da24bd1baf51d17ce5fb5d9b9dc73","roadmap":"ThresholdFunctionsAndMargins","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ThresholdFunctionsAndMargins

This file documents the status of the ThresholdFunctionsAndMargins roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done, so the three Boolean-cube summits are all proved: the neuron's functions are those of threshold degree at most one, symmetric functions have the predicted threshold degree, and Chow's theorem holds. Layer 4 is done except for its last item, the perceptron bound in terms of the distance to the hull.

### Named results

- **Threshold degree of symmetric functions** — a Boolean function of the Hamming weight has threshold degree equal to the number of times its value changes between consecutive weights. Its parity case is Minsky and Papert's theorem, recorded as [a single neuron computes parity exactly when there is at most one input bit](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Symmetric.html#TauCeti.isLinearThreshold_parity_iff) ([`thresholdDegree_symmetric`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Symmetric.html#TauCeti.thresholdDegree_symmetric)).
- **Chow's theorem for the single neuron** — a function computed by the neuron is the only function with values in [-1, 1] that has its mean and its Walsh coefficients on singletons, even when the affine output vanishes on the cube. This is slightly more general than the roadmap's ±1-valued competitors ([`eq_neuronSign_of_walshCoeff_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Chow.html#TauCeti.eq_neuronSign_of_walshCoeff_eq)). The degree-k form is [`eq_of_walshCoeff_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Chow.html#TauCeti.eq_of_walshCoeff_eq).
- **Linear threshold equals threshold degree at most one** — a Boolean function is computed by the single neuron, with output zero read as false, exactly when some real polynomial of total degree at most one sign-represents it ([`isLinearThreshold_iff_thresholdDegree_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.isLinearThreshold_iff_thresholdDegree_le_one)).
- **The maximum margin is the distance to the hull** — over directions of norm at most one, the largest least inner product with a nonempty finite family equals the distance from the origin to its convex hull, and the maximizer is unique when that distance is positive ([`isGreatest_margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin)).
- **The maximum affine margin is half the distance between the hulls** — for a ±1-labelled sample with both labels present, the best margin of an affine classifier with weight vector of norm at most one is half the distance between the two class hulls ([`isGreatest_affineMargin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AffineMargin.html#TauCeti.isGreatest_affineMargin)).

### Notable definitions and infrastructure

- **Threshold degree** ([`thresholdDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.thresholdDegree)) is the least total degree of a polynomial that [sign-represents](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.SignRepresents) the function. It is shown to be attained and at most the number of variables, so it is never a junk value, and both the neuron characterisation and the symmetric-function formula are stated through it.
- **The neuron's sign function** ([`neuronSign`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Chow.html#TauCeti.neuronSign)) reads the neuron's output on the ±1 cube as a ±1-valued function, which places the neuron in the setting of Walsh characters and Plancherel's identity.
- **The margin and the affine margin** ([`margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.margin), [`affineMargin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AffineMargin.html#TauCeti.affineMargin)) are the least values over a finite family, with parallel lemmas for attainment, order and scaling. The homogeneous margin's attainment theorem is what the perceptron bound will use.

### Roadmap coverage

Layer 1 is done: the neuron and linear threshold functions (1.1), sign-representation and threshold degree (1.2), and the identification with threshold degree at most one (1.3). Layer 2 is done: the symmetric-function formula (2.1) and its parity consequence (2.2). As the roadmap intends, the latter appears as the neuron's failure to compute parity on two or more bits, not as a separate "degree n" statement. Layer 3 is done: Walsh characters (3.1) and Chow's theorem in degree k (3.2) and for the neuron (3.3). Layer 4 is partial: 4.1 and 4.2 are done, and the perceptron bound (4.3) has not landed. A search of the tree finds Novikoff's bound and the hinge-loss bound, but nothing phrased through the distance to the hull.

## The frontier

- **The perceptron bound (4.3).** Prove that on a finite ±1-labelled sample with norms at most R and positive γ⋆, the distance from the origin to the hull of the points multiplied by their labels, the perceptron makes at most (R/γ⋆)² updates on every sequence. Also show that γ⋆ gives the best bound Novikoff's theorem yields on the sample. Both inputs are in the tree: [the maximum margin theorem](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin) supplies the separator, and [Novikoff's bound](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron/Basic.html#TauCeti.card_perceptronUpdates_le) turns it into an update count.
