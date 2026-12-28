<!--tauceti-status:v1 {"roadmap":"UniversalApproximation","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: NoHomogeneousVanishingOn, polynomial_mem_span_ridgePolynomial_iff, the Vostrecov–Kreines theorem and the 2-D infinite-lines criterion","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the L²(μ) step representation of f − f(0) (4.4, third bullet) and Barron's theorem (4.5)","state":"partial"}],"readme_sha":"6ec64a3c30bfa23a64e63b6c3fc9a49cfde390acc71ea16f6c7f4c54c0ad3565","roadmap":"UniversalApproximation","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: UniversalApproximation

This file documents the status of the UniversalApproximation roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Three of the five headlines are proved: the Leshno–Lin–Pinkus–Schocken theorem, Hornik's theorem and Maurey's lemma. The theorem of Vostrecov and Kreines has its first step and Barron's theorem has most of its inputs, but neither is proved.

### Named results

- **The theorem of Leshno, Lin, Pinkus and Schocken** — for a continuous activation σ on a nontrivial real inner product space, one-hidden-layer networks are dense on compact sets exactly when σ is not a polynomial function ([`denseOnCompacts_shallowNetFunctions_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Universal.html#TauCeti.denseOnCompacts_shallowNetFunctions_iff)). It combines univariate density, the reduction to one variable and the non-universality of polynomial activations (TauCeti#57407).
- **Hornik's theorem** — continuous, bounded, nonconstant activations are universal on every real inner product space ([`denseOnCompacts_shallowNetFunctions_of_bounded`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Universal.html#TauCeti.denseOnCompacts_shallowNetFunctions_of_bounded)). Cybenko's theorem is proved for activations with any two finite, distinct limits at ±∞ ([`denseOnCompacts_shallowNetFunctions_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Universal.html#TauCeti.denseOnCompacts_shallowNetFunctions_of_tendsto)).
- **Maurey's lemma** — if f is a convex combination of points of norm at most b, some average of k of them lies within squared distance (b² − ‖f‖²)/k of f ([`maurey_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_convexHull)). There is also a version for the closed convex hull, which is the form Barron's theorem uses ([`maurey_closure_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_closure_convexHull)).
- **Density of ridge functions** — sums of functions x ↦ h(⟪a, x⟫) with h continuous are dense on compact sets of every real inner product space ([`denseOnCompacts_span_ridge`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge.html#TauCeti.denseOnCompacts_span_ridge)).
- **Powers of linear forms and vanishing homogeneous polynomials** — x ↦ ⟪c, x⟫^m lies in the span of the powers ⟪a, x⟫^m with a ∈ Ω exactly when every homogeneous polynomial of degree m vanishing on Ω vanishes at c ([`pow_inner_mem_span_pow_inner_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/InnerProductSpace.html#OrthonormalBasis.pow_inner_mem_span_pow_inner_iff)). This is the first theorem of 2.3 and the algebraic core of the Vostrecov–Kreines criterion.

### Notable definitions and infrastructure

- **Networks and density on compact sets**: [`ShallowNet`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.ShallowNet), [`DenseOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts) and [`closureOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.closureOnCompacts). The closure on compact sets is the space A(σ) in which the univariate argument runs.
- **Ridge spans with prescribed directions** ([`ridgeSpan`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RidgeFunction.html#TauCeti.ridgeSpan)). The span depends only on the lines through Ω, and its behaviour under unions and on constants is proved. This is the object of the Vostrecov–Kreines theorem.
- **The Barron norm** ([`barronNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron.html#TauCeti.barronNorm)), normalized so that the Gaussian has norm 2. A function of finite Barron norm is [Lipschitz with that constant](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron.html#TauCeti.abs_sub_le_norm_sub_mul_barronNorm).

### Roadmap coverage

- **Layers 1 and 3** are done, 3.1 through 3.5.
- **Layer 2** is partial.
  - 2.1 and 2.2 are done.
  - In 2.3, `ridgeSpan` with its listed properties and the first theorem (`pow_inner_mem_span_pow_inner_iff`) are done.
  - The tree has nothing for the rest of 2.3: no `NoHomogeneousVanishingOn` predicate, no ridge-polynomial criterion `polynomial_mem_span_ridgePolynomial_iff`, no Vostrecov–Kreines theorem, no two-dimensional infinite-lines criterion, and neither corollary.
- **Layer 4** is partial.
  - 4.1–4.3 are done, as are the first two bullets of 4.4.
  - The step representation of f − f(0) in L²(μ) (third bullet of 4.4) and Barron's theorem (4.5) are not in the tree.

## The frontier

- **The homogeneous-vanishing condition and the ridge-polynomial criterion (2.3)**:
  - Define `NoHomogeneousVanishingOn` and prove its basic properties: it does not depend on the orthonormal basis, it is monotone, it depends only on the lines through Ω, and it behaves as stated under unions.
  - Then prove `polynomial_mem_span_ridgePolynomial_iff`. Its "if" direction reduces to the first theorem, which has landed.
- **The theorem of Vostrecov and Kreines (2.3)**:
  - "If" is the first theorem together with Weierstrass on intervals, plus 2.1.
  - "Only if" needs the integration-by-parts argument: apply the differential operator q(∂) to a normed bump function and pair it against ridge functions.
- **The two-dimensional criterion (2.3)**: in dimension 2, density holds exactly when the directions span infinitely many lines. This follows from Vostrecov–Kreines once it lands, together with root counting for binary forms.
- **The step representation (4.4, third bullet)**: for μ carried by the ball of radius r, place x ↦ f(x) − f(0) in L²(μ) inside the closed convex hull of ±2rC times Heaviside steps. Fourier inversion and the Barron norm are in place. What remains is the cosine-derivative computation and passing the integral into the closed hull.
- **Barron's theorem (4.5)**: once the step representation lands, this is assembly from the closed-hull Maurey lemma and the sigmoidal step limits, both of which are proved.
