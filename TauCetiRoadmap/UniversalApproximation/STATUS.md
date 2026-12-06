<!--tauceti-status:v1 {"roadmap":"UniversalApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"density of ridge functions via Stone–Weierstrass, then the reduction to one variable","state":"untouched"},{"id":"Layer 3","remaining":"smoothing and derivative arguments for univariate density, then the LLPS characterization and Hornik's theorem","state":"untouched"},{"id":"Layer 4","remaining":"Maurey's lemma, sigmoidal step approximation, the Barron norm and step representation, Barron's theorem","state":"untouched"}],"readme_sha":"7fcff7f8b5056daa03e21819588419112ee60b3a968b1403083fd414d3a5654d","roadmap":"UniversalApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: UniversalApproximation

This file documents the status of the UniversalApproximation roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. It covers networks, density on compact sets, and the failure of polynomial activations. Layers 2 to 4 have not begun: ridge functions, the univariate density argument, and Maurey's lemma and Barron's theorem. None of the four headline theorems is proved yet, but the "only if" direction of the Leshno–Lin–Pinkus–Schocken characterization is.

### Named results

- **Polynomial activations are not universal** — on any nontrivial real inner product space, networks with a polynomial activation are not dense on compact sets ([`not_denseOnCompacts_shallowNetFunctions_of_polynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Polynomial.html#TauCeti.not_denseOnCompacts_shallowNetFunctions_of_polynomial)). This is the "only if" half of the characterization in 3.4.
- **The degree gap** — with activation of degree at most d, the monomial of degree d + 1 keeps a positive uniform distance from every network on a unit segment ([`exists_pos_forall_exists_le_abs_sub_shallowNetFunctions_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Polynomial.html#TauCeti.exists_pos_forall_exists_le_abs_sub_shallowNetFunctions_smul)). Only positivity is proved; the exact value 2^(−2d−1) is not.
- **Weierstrass on compact sets** — real polynomial functions are dense on every compact subset of the line ([`denseOnCompacts_polynomial_eval`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Polynomial.html#TauCeti.denseOnCompacts_polynomial_eval)). Layer 3 will need this when all monomials are approximable.

### Notable definitions and infrastructure

- **One-hidden-layer networks** ([`ShallowNet`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.ShallowNet)) and their realizations ([`shallowNetFunctions`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.shallowNetFunctions)), shown to be [the span of the constants and single activated affine units](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.shallowNetSubmodule_eq_span). The family is closed under dilations, translations and pullback along an inner product. That closure is what the reduction to one variable in 2.2 and the rescaling arguments of Layer 3 rely on. On Euclidean space a network [agrees with the depth-two perceptron](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/MLP.html#TauCeti.ShallowNet.realize_toMLPParameters) of the neuromanifold library.
- **Density on compact sets** ([`DenseOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts)) asks for uniform approximation of functions merely continuous on the compact set. It has a [transitivity lemma](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts.of_approx) for approximating twice. On normal Hausdorff spaces it is [equivalent to density in the compact-open topology](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.dense_iff_denseOnCompacts), by Tietze.

### Roadmap coverage

Layer 1 is done. 1.1 has the network structure, the span description, dilation and translation invariance, and the perceptron, zero-activation and identity-activation checks. 1.2 has the definition, the transitivity lemma, the compact-open equivalence, and Weierstrass. 1.3 has non-density for polynomial activations, together with the observation that a trivial input space is dense for every activation. Layers 2, 3 and 4 are untouched: no ridge-function density, no reduction to one variable, no smoothing or derivative argument, and no Maurey lemma, sigmoidal-step approximation or Barron norm.

## The frontier

- **Density of ridge functions (2.1)** — the span of exponentials x ↦ exp⟪a, x⟫ is a point-separating subalgebra, and Stone–Weierstrass on each compact set gives the result. It needs only Mathlib, and it unblocks 2.2.
- **Reduction to one variable (2.2)** — univariate density implies density on every inner product space. It needs 2.1 and uses the inner-product pullback that already exists.
- **Univariate density for non-polynomial activations (3.1–3.3)** — this is the hard core: Riemann sums for convolutions, difference quotients for monomials, and the bump-function limit forcing σ to be a polynomial. Together with 2.2 and the landed 1.3, it yields the full Leshno–Lin–Pinkus–Schocken characterization and Hornik's theorem.
- **Maurey's lemma (4.1–4.2)** — this is independent of Layers 2 and 3 and needs only finite convex combinations and an expanded square. It is a natural parallel lane.
- **Barron's theorem (4.3–4.5)** — this needs the Barron norm, Fourier inversion for it, and the step representation in L²(μ), on top of Maurey's lemma. It is the furthest target.
