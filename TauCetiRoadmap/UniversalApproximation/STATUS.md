<!--tauceti-status:v1 {"roadmap":"UniversalApproximation","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"packaging only: state Vostrecov–Kreines as the single equivalence denseOnCompacts_ridgeSpan_iff and the union corollary for density","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6ec64a3c30bfa23a64e63b6c3fc9a49cfde390acc71ea16f6c7f4c54c0ad3565","roadmap":"UniversalApproximation","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: UniversalApproximation

This file documents the status of the UniversalApproximation roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five headline theorems are proved: Leshno–Lin–Pinkus–Schocken, Hornik, Vostrecov–Kreines, Maurey and Barron. Every layer's milestones are in the tree. What remains is packaging: Vostrecov–Kreines is proved as two one-directional theorems, and one of its corollaries is not stated.

### Named results

- **Barron's theorem.** Take a continuous integrable f on a finite-dimensional space whose Fourier transform has an integrable first moment, any sigmoidal activation and any probability measure carried by the ball of radius r. Then m hidden units approximate f in L² with squared error at most (2r · barronNorm f)²/m ([`exists_shallowNet_lintegral_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron/Approximation.html#TauCeti.exists_shallowNet_lintegral_sq_le)). Its input is the step representation: f − f(0) lies in the closed convex hull of scaled Heaviside steps in L²(μ) ([`mem_closure_convexHull_step_of_ae_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron/StepRepresentation.html#TauCeti.mem_closure_convexHull_step_of_ae_eq)).
- **The theorem of Leshno, Lin, Pinkus and Schocken.** For a continuous activation on a nontrivial real inner product space, one-hidden-layer networks are dense on compact sets exactly when the activation is not a polynomial function ([`denseOnCompacts_shallowNetFunctions_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Universal.html#TauCeti.denseOnCompacts_shallowNetFunctions_iff)).
- **Hornik's theorem.** Continuous, bounded, nonconstant activations are universal on every real inner product space ([`denseOnCompacts_shallowNetFunctions_of_bounded`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Universal.html#TauCeti.denseOnCompacts_shallowNetFunctions_of_bounded)). Cybenko's theorem is proved for any two finite, distinct limits at ±∞.
- **The theorem of Vostrecov and Kreines.** Ridge functions with directions in Ω are dense on compact sets exactly when no nonzero homogeneous polynomial vanishes on Ω. Necessity is [`noHomogeneousVanishingOn_of_denseOnCompacts_ridgeSpan`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge/Necessity.html#OrthonormalBasis.noHomogeneousVanishingOn_of_denseOnCompacts_ridgeSpan). Sufficiency is [`denseOnCompacts_ridgeSpan_of_forall_eval_eq_zero_imp_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge/Plane.html#OrthonormalBasis.denseOnCompacts_ridgeSpan_of_forall_eval_eq_zero_imp_eq_zero), whose hypothesis is that no nonzero polynomial vanishes on the lines through Ω, an equivalent form of the condition. In the plane this becomes [density exactly when Ω spans infinitely many lines](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge/Plane.html#TauCeti.denseOnCompacts_ridgeSpan_iff_infinite_lines).
- **Maurey's lemma.** If f is in the convex hull of points of norm at most b, some average of k of them lies within squared distance (b² − ‖f‖²)/k of f ([`maurey_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_convexHull)). The closed-hull version ([`maurey_closure_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Maurey.html#TauCeti.maurey_closure_convexHull)) is the form Barron's theorem uses.

### Notable definitions and infrastructure

- **Networks and density on compact sets.** The objects are [`ShallowNet`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Basic.html#TauCeti.ShallowNet), [`DenseOnCompacts`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.DenseOnCompacts) and the [closure on compact sets](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/CompactConvergence/Dense.html#TauCeti.closureOnCompacts). Every density statement of the roadmap is phrased with them.
- **The homogeneous-vanishing condition** ([`NoHomogeneousVanishingOn`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Homogeneous/Vanishing.html#OrthonormalBasis.NoHomogeneousVanishingOn)). It is independent of the orthonormal basis, depends only on the lines through Ω, and holds for a union exactly when it holds for one of the pieces. This makes the Vostrecov–Kreines criterion checkable.
- **The Barron norm** ([`barronNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Barron/Basic.html#TauCeti.barronNorm)), normalized so that the Gaussian has norm 2. It is the Lipschitz constant of f and sets the constant in Barron's rate.

### Roadmap coverage

- **Layers 1, 3 and 4** are done. Layer 4 includes the step representation, which is stated for every finite measure carried by the ball.
- **Layer 2** is done.
  - 2.1 and 2.2 are done.
  - 2.3 is done: `ridgeSpan`, the vanishing condition and its listed properties, and all four theorems, including [Pinkus's ridge-polynomial criterion](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Ridge.html#OrthonormalBasis.polynomial_mem_span_ridgePolynomial_iff).
  - The finite-lines corollary is [proved](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Shallow/Ridge/Plane.html#TauCeti.not_denseOnCompacts_ridgeSpan_of_finite_lines).
  - Two caveats. The third theorem is not stated as the single equivalence `denseOnCompacts_ridgeSpan_iff`. The union corollary for density appears only as the union property of the vanishing condition.

## The frontier

- **The Vostrecov–Kreines equivalence as one statement.** Combine necessity, sufficiency and the equivalence between the homogeneous form and the all-polynomials-on-lines form ([`noHomogeneousVanishingOn_iff_forall_eq_zero_of_eval_univ_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Homogeneous/Vanishing.html#OrthonormalBasis.noHomogeneousVanishingOn_iff_forall_eq_zero_of_eval_univ_smul)) into `denseOnCompacts_ridgeSpan_iff`. All the parts are proved.
- **The union corollary (2.3).** The statement is that the ridge span of Ω₁ ∪ Ω₂ is dense on compact sets exactly when one of the two spans is. It follows directly from the equivalence above and the union property of the vanishing condition, both of which are in place.
- **The exact polynomial gap (1.3 checks).** The gap for polynomial activations is shown to be positive, but the value 2^(−2d−1) in the roadmap's checks is not computed. This is a check, not a milestone.
