<!--tauceti-status:v1 {"roadmap":"UniversalApproximation","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: ridgeSpan, NoHomogeneousVanishingOn, the power/homogeneous-polynomial duality and the Vostrecov–Kreines criterion","state":"partial"},{"id":"Layer 3","remaining":"monomials from derivatives (3.2), univariate density (3.3), then the LLPS characterization (3.4) and Hornik's theorem (3.5)","state":"partial"},{"id":"Layer 4","remaining":"the L²(μ) step representation of f − f(0) (4.4, third bullet) and Barron's theorem (4.5)","state":"partial"}],"readme_sha":"6ec64a3c30bfa23a64e63b6c3fc9a49cfde390acc71ea16f6c7f4c54c0ad3565","roadmap":"UniversalApproximation","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: UniversalApproximation

This file documents the status of the UniversalApproximation roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Two of the five headlines are now proved: Maurey's lemma in both forms. The other three, the Leshno–Lin–Pinkus–Schocken theorem, Hornik's theorem and Barron's theorem, each have most of their inputs in place but are not proved. The Vostrecov–Kreines criterion for prescribed directions has not begun.

### Named results

- **Maurey's lemma** — if f is a convex combination of points of norm at most b, then for every k ≥ 1 some average of k of those points lies within squared distance (b² − ‖f‖²)/k of f ([`maurey_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_convexHull)). There is also a version for the closed convex hull ([`maurey_closure_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_closure_convexHull)), which is the form Barron's theorem uses.
- **Density of ridge functions** — on every real inner product space, sums of functions x ↦ h(⟪a, x⟫) with h continuous are dense on compact sets ([`denseOnCompacts_span_ridge`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge.html#TauCeti.denseOnCompacts_span_ridge)).
- **Reduction to one variable** — if the univariate networks with activation σ are dense on compact subsets of ℝ, then so are the networks on any input space ([`denseOnCompacts_shallowNetFunctions_of_real`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge.html#TauCeti.denseOnCompacts_shallowNetFunctions_of_real)).
- **Polynomial activations are not universal** — on a nontrivial input space, networks with a polynomial activation are not dense on compact sets ([`not_denseOnCompacts_shallowNetFunctions_of_polynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Polynomial.html#TauCeti.not_denseOnCompacts_shallowNetFunctions_of_polynomial)). This is the "only if" half of the Leshno–Lin–Pinkus–Schocken theorem.
- **Sigmoidal units approximate steps** — for a sigmoidal σ and a finite measure μ, the units σ(λ(⟪w, x⟫ + b) + √λ) converge to the step 1[⟪w, x⟫ + b ≥ 0] in L^p(μ) for every finite p ([`IsSigmoidal.tendsto_eLpNorm_unit_sub_step`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Sigmoidal.html#TauCeti.IsSigmoidal.tendsto_eLpNorm_unit_sub_step)).

### Notable definitions and infrastructure

- **One-hidden-layer networks** ([`ShallowNet`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.ShallowNet)) and [the functions they realize](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.shallowNetFunctions). The realized functions form the span of the constants and single affine units, and they are closed under dilation, translation and pullback along an inner product.
- **Density and closure on compact sets** ([`DenseOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts), [`closureOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.closureOnCompacts)). The closure contains its uniform-on-compacts limits. For univariate networks it is the space A(σ) of Layer 3.
- **The Barron norm** ([`barronNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron.html#TauCeti.barronNorm)), defined as ∫ 2π‖ξ‖‖𝓕f(ξ)‖ dξ. Its normalization is confirmed by the Gaussian, whose Barron norm is 2. When the first moment is integrable there is [Fourier inversion](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FirstMoment.html#Continuous.fourierInv_fourier_eq_of_integrable_norm_mul), and f is [Lipschitz with the Barron norm as constant](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron.html#TauCeti.abs_sub_le_norm_sub_mul_barronNorm).

### Roadmap coverage

**Layer 1** is done (1.1–1.3).

**Layer 2** is partial. Ridge-function density (2.1) and the reduction to one variable (2.2) are done. Nothing from 2.3 is in the tree: there is no `ridgeSpan`, no `NoHomogeneousVanishingOn`, no duality between powers of linear forms and homogeneous polynomials, and no Vostrecov–Kreines theorem.

**Layer 3** is partial. Smoothing (3.1) is done, together with the structural facts about A(σ). Monomials from derivatives (3.2), univariate density (3.3), the characterization (3.4) and Hornik's theorem (3.5) are not in the tree.

**Layer 4** is partial:
- Maurey's lemma in both forms (4.1–4.2) is done.
- Sigmoidal activations and their step limits (4.3) are done.
- From 4.4, the first two bullets are done: integrability of 𝓕f with inversion, and the bound |f(x) − f(0)| ≤ ‖x‖·C, which is proved in its stronger Lipschitz form.
- Still missing are the third bullet of 4.4, the step representation in L²(μ), and Barron's theorem (4.5).

## The frontier

- **Monomials from derivatives and univariate density (3.2–3.3)**:
  - 3.2 is to prove that difference quotients put t ↦ t^k ψ^(k)(θ) in A(σ).
  - 3.3 then uses the bump-function limit to force σ to be a polynomial.
  - The convolution input and the A(σ) infrastructure are in place.
- **The Leshno–Lin–Pinkus–Schocken theorem and Hornik's theorem (3.4–3.5)**: both halves of the argument are otherwise present. The "only if" half and the reduction to one variable are proved, so once 3.3 lands this is assembly. Hornik's theorem then follows.
- **The step representation (4.4, third bullet)**: place x ↦ f(x) − f(0) in L²(μ) inside the closed convex hull of ±2rC times Heaviside steps, for μ carried by the ball of radius r. Fourier inversion and the Barron norm are now available, so what remains is the cosine-derivative computation and passing the integral into the closed hull.
- **Barron's theorem (4.5)**: with the step representation, this assembles the closed-hull Maurey lemma and the sigmoidal step limits, both of which have landed.
- **The theorem of Vostrecov and Kreines (2.3)**: not begun. It needs `ridgeSpan`, the homogeneous-polynomial duality, and the integration-by-parts argument for "only if". It builds on 2.1, which has landed.
