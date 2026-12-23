<!--tauceti-status:v1 {"roadmap":"ThresholdFunctionsAndMargins","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"thresholdDegree_symmetric (degree = number of sign changes) and the parity corollary","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2 the affine margin as half the hull distance; 4.3 the perceptron bound (R/γ⋆)²","state":"partial"}],"readme_sha":"2eb76419ab99ab0962ae1bd7756501e3c03da24bd1baf51d17ce5fb5d9b9dc73","roadmap":"ThresholdFunctionsAndMargins","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: ThresholdFunctionsAndMargins

This file documents the status of the ThresholdFunctionsAndMargins roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. The neuron computes exactly the functions of threshold degree at most one, and Chow's theorem holds both in degree k and for the neuron. Layer 4 is partial: the maximum-margin theorem is proved, but the affine margin and the perceptron bound are not. Layer 2, the threshold degree of symmetric functions and parity, has not begun.

### Named results

- **Chow's theorem for the single neuron** — a function computed by the neuron is the only function with values in [-1, 1] that has its mean and its Walsh coefficients on singletons, even when the affine output vanishes on the cube. The roadmap only asks this for ±1-valued competitors ([`eq_neuronSign_of_walshCoeff_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Chow.html#TauCeti.eq_neuronSign_of_walshCoeff_eq)).
- **Chow's theorem in degree k** — a sign-valued function with the sign of a function of degree at most k is determined, among sign-valued functions, by its Walsh coefficients of degree at most k ([`eq_of_walshCoeff_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BooleanCube/Chow.html#TauCeti.eq_of_walshCoeff_eq)).
- **Linear threshold equals threshold degree at most one** — a Boolean function is computed by the single neuron, with output zero read as false, exactly when some real polynomial of total degree at most one sign-represents it ([`isLinearThreshold_iff_thresholdDegree_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.isLinearThreshold_iff_thresholdDegree_le_one)).
- **The maximum margin is the distance to the hull** — over directions of norm at most one, the largest least inner product with a nonempty finite family equals the distance from the origin to its convex hull ([`isGreatest_margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin)). When that distance is positive, the maximizing direction is unique ([`eq_inv_norm_smul_of_margin_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.eq_inv_norm_smul_of_margin_eq)).

### Notable definitions and infrastructure

- **Threshold degree** ([`thresholdDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.thresholdDegree)) is the least total degree of a polynomial that [sign-represents](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/SignRepresentation.html#TauCeti.SignRepresents) the function. It is shown to be attained and to be at most the number of variables, so it is never the junk value. This is the quantity Layer 2 computes for symmetric functions.
- **The neuron's sign function** ([`neuronSign`](https://taucetiproject.org/docs/TauCeti/Combinatorics/BooleanFunction/Chow.html#TauCeti.neuronSign)) reads the neuron's output on the ±1 cube as a ±1-valued function. This puts the neuron in the setting of the Walsh characters and Plancherel's identity.
- **The margin** ([`margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.margin)) is the least inner product of a direction with a finite family. Its attainment, comparison and scaling lemmas are what the affine margin and the perceptron bound will reuse.

### Roadmap coverage

Layer 1 is done: the neuron and linear threshold functions (1.1), sign-representation and threshold degree (1.2), and the identification with threshold degree at most one (1.3). Layer 3 is done: the Walsh characters (3.1), Chow's theorem in degree k (3.2) and Chow's theorem for the neuron (3.3). Layer 4 is partial: 4.1 is done, uniqueness included, while the affine margin (4.2) and the perceptron bound (4.3) have not landed. Layer 2 is untouched: the tree index holds neither the symmetric-function formula nor a parity threshold-degree result.

## The frontier

- **Threshold degree of symmetric functions (2.1).** Prove that a function of the Hamming weight has threshold degree equal to its number of sign changes. The upper bound is an explicit product of shifted weight polynomials. The lower bound needs the symmetrization of DecisionTreeComplexity 4.1 and a root count for the resulting univariate polynomial. Its prerequisite 1.2 is now done.
- **Parity (2.2).** Show that parity on n bits has threshold degree n, and hence, by the now-proved 1.3, is not a linear threshold function for n ≥ 2. This is Minsky and Papert's theorem. It follows from 2.1, and the roadmap also gives a direct orthogonality proof.
- **The affine margin (4.2).** Define the affine margin of a labelled sample and prove that, with both labels present, its maximum is half the distance between the two class hulls. The route repeats 4.1 on differences of hull points and needs only Mathlib.
- **The perceptron bound (4.3).** Bound the number of perceptron updates by (R/γ⋆)² and show that γ⋆ gives the best bound Novikoff's theorem gives on the sample. Both inputs are in the tree: 4.1 here, and [Novikoff's bound](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron/Basic.html#TauCeti.card_perceptronUpdates_le) from OnlineLearningAndLittlestoneDimension.
