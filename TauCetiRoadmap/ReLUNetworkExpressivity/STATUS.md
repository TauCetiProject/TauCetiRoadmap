<!--tauceti-status:v1 {"roadmap":"ReLUNetworkExpressivity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition, parallel sums, depth padding and affine networks (1.1); finite maxima of affine maps and the selection characterization (1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.3: a continuous univariate function affine off nonempty s is computed with one hidden layer of |s| + 1 units","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cc9ee5a040b41b5bfd9230336dfd3b513b50ba74230ff589949d4befc34a3415","roadmap":"ReLUNetworkExpressivity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ReLUNetworkExpressivity

This file documents the status of the ReLUNetworkExpressivity roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The forward direction of the roadmap is in place: ReLU networks compute continuous piecewise linear functions, and a univariate network has at most the product of (width + 1) over its hidden layers as its number of affine pieces. Layers 1 and 4 are partial because their network-building results are missing. Nothing has yet landed for the Wang–Sun representation, logarithmic depth, the tent map, Telgarsky's separation or Yarotsky's approximation.

### Named results

- **Networks compute continuous piecewise linear functions** — a scalar function computed by a ReLU network agrees with a continuous affine map on each cell of a finite cover of the input space by convex polyhedra. This is the first half of Arora et al.'s exact representation theorem. [`isPiecewiseAffineOn_of_reluNetComputes`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/PiecewiseAffine.html#TauCeti.isPiecewiseAffineOn_of_reluNetComputes)
- **The piece-counting bound in one variable** — a network on ℝ with hidden widths d₁, …, d_(L−1) is affine off fewer than (d₁ + 1)⋯(d_(L−1) + 1) points. This is the counting input that Telgarsky's separation needs. [`exists_affineOffFinset_card_lt_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/AffinePieces.html#TauCeti.exists_affineOffFinset_card_lt_prod)
- **Piecewise-affine perceptrons** — any multilayer perceptron whose hidden activations are coordinatewise and piecewise affine has a piecewise-affine realization on the whole input space. The ReLU result above is the special case where every activation is the rectifier. [`MLPSpec.isPiecewiseAffineOn_realize`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/PiecewiseAffine.html#TauCeti.Neuromanifold.MLPSpec.isPiecewiseAffineOn_realize)

### Notable definitions and infrastructure

- **ReLU networks and the functions they compute** — [`reluSpec`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Basic.html#TauCeti.reluSpec) specializes Tau Ceti's multilayer perceptrons to the rectifier. [`ReLUNetComputes`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Basic.html#TauCeti.ReLUNetComputes) says that some parameters of a network with given widths realize a scalar function everywhere. Every theorem in the roadmap is stated through it.
- **The breakpoint calculus for functions on ℝ** — functions that are affine off a finite set are closed under sums, differences, scalar multiples and finite sums. [Applying the rectifier](https://taucetiproject.org/docs/TauCeti/Analysis/Real/AffineOffFinset.html#TauCeti.AffineOffFinset.exists_card_le_max_zero) adds at most |s| + 1 new breakpoints, one on each interval where the function is not constant. This calculus drives the piece count, and it is what 4.3 and 5.2 will build on.

### Roadmap coverage

Layer 1 is partial. The definitions of 1.1 are in place, along with the piecewise-affinity of the coordinatewise rectifier from 1.2 and the theorem of 1.3. The network constructions of 1.1 are not yet established: composition, parallel sums, depth padding and affine functions at every depth. Neither are the finite maxima of affine maps or the selection characterization from 1.2. Layer 4 is partial. The breakpoint calculus of 4.1 and the bound of 4.2 are proved, but the one-hidden-layer representation of 4.3 is not. Layers 2, 3, 5 and 6 are untouched: none of their named theorems or modules appears in the supplied material.

## The frontier

- **The network toolkit of 1.1** — prove composition, parallel sums and depth padding for ReLU networks, and that affine functions are computed at every depth ≥ 1. Layers 3, 5 and 6 all build their networks from these.
- **One hidden layer suffices in one variable (4.3)** — a continuous g that is affine off a nonempty set s should be computed by a network of depth 2 with |s| + 1 hidden units. This needs the parallel sums from 1.1.
- **The tent map and its iterates (5.1)** — define Δ, prove the closed form for Δ^m on [0, 1] and its breakpoint count, and build the width-3 network that computes it. The width-3 network depends on the 1.1 toolkit.
- **Telgarsky's separation (5.2–5.3)** — with 4.2 now available, what remains is the integral lower bound in 5.2 and the arithmetic in 5.3 that combines it with the piece count.
- **Maxima of affine maps as sums of small maxima (2.1)** — the Radon-partition induction of Hertrich et al. This is the entry point to the Wang–Sun representation and, through Layer 3, to the converse half of the exact representation theorem.
