<!--tauceti-status:v1 {"roadmap":"ReLUNetworkExpressivity","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: global piecewise-affinity of finite maxima/minima of affine maps, and the selection characterization","state":"partial"},{"id":"Layer 2","remaining":"2.2 convex parts and difference-of-convex decomposition; 2.3 the Wang–Sun representation","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.2 the integral lower bound against functions with few pieces; 5.3 Telgarsky's separation","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cc9ee5a040b41b5bfd9230336dfd3b513b50ba74230ff589949d4befc34a3415","roadmap":"ReLUNetworkExpressivity","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ReLUNetworkExpressivity

This file documents the status of the ReLUNetworkExpressivity roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The univariate theory is complete through Layer 4. Networks compute continuous piecewise linear functions, a univariate network's affine pieces are bounded by the product of its widths plus one, and one hidden layer represents every univariate continuous piecewise linear function. The network toolkit, the tent map and the first step of the Wang–Sun representation are in place. Still missing: the general Wang–Sun representation, logarithmic depth, the multivariate converse, Telgarsky's integral bound and separation, and all of Yarotsky's approximation.

### Named results

- **Networks compute continuous piecewise linear functions** — a scalar function computed by a ReLU network is piecewise affine on a finite cover of the input space by convex polyhedra. This is the first half of Arora et al.'s exact representation theorem. [`isPiecewiseAffineOn_of_reluNetComputes`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/PiecewiseAffine.html#TauCeti.isPiecewiseAffineOn_of_reluNetComputes)
- **The piece-counting bound in one variable** — a network on ℝ with hidden widths d₁, …, d_(L−1) is affine off fewer than (d₁ + 1)⋯(d_(L−1) + 1) points. [`exists_affineOffFinset_card_lt_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/AffinePieces.html#TauCeti.exists_affineOffFinset_card_lt_prod)
- **One hidden layer suffices in one variable** — a continuous function on ℝ that is affine off a nonempty finite set s is computed by a depth-2 network with |s| + 1 hidden units (Arora et al., Theorem 2.2). [`reluNetComputes_of_affineOffFinset`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/OneHiddenLayer.html#TauCeti.reluNetComputes_of_affineOffFinset)
- **The iterated tent map** — Δ^m is computed with depth m + 1 and width 3, and it is affine off no set of fewer than 2^m + 1 points, so depth buys exponentially many pieces. [`reluNetComputes_tent_iterate`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Tent.html#TauCeti.reluNetComputes_tent_iterate), [`le_card_of_affineOffFinset_tent_iterate`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Tent.html#TauCeti.le_card_of_affineOffFinset_tent_iterate)
- **Maxima of affine maps as sums of small maxima** — a finite maximum of affine functions on an n-dimensional space is an integer combination of maxima of at most n + 1 of them (Hertrich et al., Theorem 4.1). [`Finset.exists_sup'_affineMap_eq_sum_intCast_mul_sup'`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/AffineMax.html#Finset.exists_sup'_affineMap_eq_sum_intCast_mul_sup')

### Notable definitions and infrastructure

- **ReLU networks and the maps they realize** — [`ReLUNetComputes`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Basic.html#TauCeti.ReLUNetComputes) for scalar functions and [`ReLUNetRealizes`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Basic.html#TauCeti.ReLUNetRealizes) for maps ℝⁿ → ℝᵐ. Every theorem in the roadmap is stated through these, and the vector-valued form is what makes composition of networks expressible.
- **The network toolkit** — [composition](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Constructions.html#TauCeti.ReLUNetRealizes.comp), [parallel networks](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Constructions.html#TauCeti.ReLUNetRealizes.parallel), depth padding and affine maps at every depth. These are the building blocks for the logarithmic-depth maxima of Layer 3 and the Yarotsky networks of Layer 6.
- **The breakpoint calculus on ℝ** — [a function affine off a finite set](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/ReLU/Breakpoints.html#TauCeti.AffineOffFinset) is one that agrees with an affine map on every open interval missing the set. Such functions are closed under linear combinations, and [applying the rectifier](https://taucetiproject.org/docs/TauCeti/Analysis/Real/AffineOffFinset.html#TauCeti.AffineOffFinset.exists_card_le_max_zero) adds at most one breakpoint per non-constant interval. This drives the piece count, and it is what 5.2 will use.

### Roadmap coverage

Layer 4 is done: the breakpoint calculus (4.1), the piece count (4.2) and the one-hidden-layer representation (4.3). Layer 1 is done except for part of 1.2. The network constructions of 1.1, the piecewise-affinity of the coordinatewise rectifier and the theorem of 1.3 are proved. The tree does have the local form [`Finset.isPLOn_infAffine`](https://taucetiproject.org/docs/TauCeti/Topology/PL/FiniteInf.html#Finset.isPLOn_infAffine) of piecewise-affinity for finite minima. What it lacks is the global form for finite maxima and minima of affine maps, and the selection characterization. Layer 2 is partial: 2.1 is proved, but the convex-part and difference-of-convex results of 2.2 and the Wang–Sun representation of 2.3 are not. Layer 5 is partial: 5.1 is complete, while the integral bound of 5.2 and the separation of 5.3 are absent. Layers 3 and 6 are untouched.

## The frontier

- **Few pieces are far from many oscillations (5.2)** — prove ∫₀¹ |Δ^m − g| ≥ (2^(m−1) − 1 − 2|s|)/2^(m+3) for g affine off s. The closed form, breakpoints and dyadic values of Δ^m are all available.
- **Telgarsky's separation (5.3)** — once 5.2 is in place, what remains is arithmetic: combine it with the piece count of 4.2 and the width-3 network for Δ^(L²+2).
- **Maxima with logarithmic depth (3.1)** — compute the maximum of 2^k affine maps with depth k + 1 using max(a, b) = σ(a − b) + σ(b) − σ(−b). The composition and parallel constructions it needs are proved.
- **Convex parts and the Wang–Sun representation (2.2–2.3)** — prove that a convex piecewise affine function is the maximum of its full-dimensional pieces, and the difference-of-convex decomposition. Combined with 2.1, these give the signed sum of maxima of n + 1 maps and, through 3.1, the converse half of the exact representation theorem (3.2).
- **Yarotsky's approximation of the square (6.1–6.2)** — define f_m = x − Σ Δ^s/4^s, prove the error bound 4^(−(m+1)) on [0, 1], and build the width-5 network. The tent-map layer this rests on is complete.
