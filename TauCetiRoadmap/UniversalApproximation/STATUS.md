<!--tauceti-status:v1 {"roadmap":"UniversalApproximation","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"density of ridge functions via Stone–Weierstrass, the reduction to one variable, and the Vostrecov–Kreines criterion for prescribed directions","state":"untouched"},{"id":"Layer 3","remaining":"monomials from derivatives (3.2), univariate density (3.3), then the LLPS characterization and Hornik's theorem","state":"partial"},{"id":"Layer 4","remaining":"Maurey's lemma, sigmoidal step approximation, the Barron norm and step representation, Barron's theorem","state":"untouched"}],"readme_sha":"6ec64a3c30bfa23a64e63b6c3fc9a49cfde390acc71ea16f6c7f4c54c0ad3565","roadmap":"UniversalApproximation","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: UniversalApproximation

This file documents the status of the UniversalApproximation roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: it gives networks, density on compact sets, and the failure of polynomial activations. Layer 3 has begun with its smoothing step (3.1), and Layers 2 and 4 have not begun. None of the five headline theorems is proved yet. The "only if" direction of the Leshno–Lin–Pinkus–Schocken characterization is proved.

### Named results

- **Polynomial activations are not universal** — on any nontrivial real inner product space, networks with a polynomial activation are not dense on compact sets ([`not_denseOnCompacts_shallowNetFunctions_of_polynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Polynomial.html#TauCeti.not_denseOnCompacts_shallowNetFunctions_of_polynomial)). This is the "only if" half of 3.4.
- **The degree gap** — with an activation of degree at most d, the monomial of degree d + 1 stays a positive uniform distance from every network on a unit segment ([`exists_pos_forall_exists_le_abs_sub_shallowNetFunctions_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Polynomial.html#TauCeti.exists_pos_forall_exists_le_abs_sub_shallowNetFunctions_smul)). Only positivity is proved; the exact value 2^(−2d−1) is not.
- **Smoothing stays in the closure** — for a continuous activation σ and an integrable φ with compact support, univariate networks approximate the convolution φ ⋆ σ uniformly on compact sets ([`convolution_mem_closureOnCompacts_shallowNetFunctions`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Convolution.html#TauCeti.convolution_mem_closureOnCompacts_shallowNetFunctions)). With [invariance under rescaling](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Convolution.html#TauCeti.compAffine_mem_closureOnCompacts_shallowNetFunctions) this covers what 3.1 asks for.
- **Weierstrass on compact sets** — real polynomial functions are dense on every compact subset of the line ([`denseOnCompacts_polynomial_eval`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Polynomial.html#TauCeti.denseOnCompacts_polynomial_eval)). Layer 3 needs this once every monomial is approximable.

### Notable definitions and infrastructure

- **One-hidden-layer networks** ([`ShallowNet`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.ShallowNet)) and the functions they realize ([`shallowNetFunctions`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.shallowNetFunctions)), shown to be [the span of the constants and single activated affine units](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.shallowNetSubmodule_eq_span). The family is closed under dilations, translations and pullback along an inner product, which is what the reduction to one variable and the rescaling arguments rely on.
- **Density on compact sets** ([`DenseOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts)) asks for uniform approximation of functions that are merely continuous on the compact set. On normal Hausdorff spaces it is [equivalent to density in the compact-open topology](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.dense_iff_denseOnCompacts).
- **The closure on compact sets** ([`closureOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.closureOnCompacts), with [a submodule version](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#Submodule.closureOnCompacts)) is the set of functions a family approximates on every compact set. It [contains its uniform-on-compacts limits](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.mem_closureOnCompacts_of_tendstoUniformlyOn). For univariate networks it is the space A(σ) of Layer 3, where the difference-quotient argument of 3.2 will take place.

### Roadmap coverage

Layer 1 is done (1.1–1.3), including non-density for polynomial activations and the observation that a trivial input space is dense for every activation. Layer 3 is partial. Smoothing (3.1) is done, along with the three structural facts about A(σ): it is a subspace, it is invariant under rescaling, and it is closed under compact convergence. Monomials from derivatives (3.2), univariate density (3.3), the characterization (3.4) and Hornik's theorem (3.5) are not done. Layer 2 is untouched: there is no ridge-function density, no reduction to one variable, and nothing from the newly specified prescribed-directions part (2.3). Layer 4 is untouched: there is no Maurey lemma, sigmoidal-step approximation or Barron norm.

## The frontier

- **Monomials from derivatives and univariate density (3.2–3.3)** — next, prove that difference quotients put t ↦ t^k ψ^(k)(θ) in A(σ), and then use the bump-function limit that forces σ to be a polynomial. The infrastructure for A(σ) and the convolution input are now in place, so only Mathlib is needed.
- **Density of ridge functions and the reduction to one variable (2.1–2.2)** — Stone–Weierstrass for the span of x ↦ exp⟪a, x⟫, then substitute univariate networks into each ridge term. Together with 3.3 and the landed 1.3, this yields the Leshno–Lin–Pinkus–Schocken characterization (3.4) and Hornik's theorem (3.5).
- **The theorem of Vostrecov and Kreines (2.3)** — ridge functions with directions in Ω are dense if and only if no nonzero homogeneous polynomial vanishes on Ω. The route goes through linear duality for homogeneous polynomials and integration by parts, and it needs 2.1.
- **Maurey's lemma (4.1–4.2)** — it is independent of Layers 2 and 3 and needs only finite convex combinations, so it can be worked on in parallel.
- **Barron's theorem (4.3–4.5)** — it needs the Barron norm, Fourier inversion for it, and the step representation in L²(μ), on top of Maurey's lemma. It is the furthest target.
