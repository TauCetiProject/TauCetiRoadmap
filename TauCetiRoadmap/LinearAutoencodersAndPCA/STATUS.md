<!--tauceti-status:v1 {"roadmap":"LinearAutoencodersAndPCA","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1 rankOne_minimizers_perturbation: combine isMinOn_linearAutoencoderLoss_iff at p = 1 with the matrix Davis–Kahan bound, both already in the tree","state":"untouched"}],"readme_sha":"8ffebe3d24cbcfbae63239b1f8ff407aa8d2c27d72a64f52a8c5505764813e5b","roadmap":"LinearAutoencodersAndPCA","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: LinearAutoencodersAndPCA

This file documents the status of the LinearAutoencodersAndPCA roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. Layer 1 covers the function space, the determinantal neurovariety and the fibre criteria. Layer 2 covers the whole landscape of the square loss: critical points, the Eckart–Young minimum, the minimizers under a gap, and the absence of spurious local minima and of local maxima. Layer 3, stability for one hidden unit, has its matrix inputs in place, but its theorem has not been proved.

### Named results

- **Eckart–Young for the linear autoencoder** — the least square loss at hidden width `p` is `λ_{p+1} + ⋯ + λ_n`, the sum of the eigenvalues of `XXᴴ` beyond the `p` largest. No invertibility is assumed ([`isLeast_linearAutoencoderLoss`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Minimum.html#TauCeti.Neuromanifold.isLeast_linearAutoencoderLoss)).
- **The minimizers under a spectral gap** — suppose exactly `p` eigenvalues are at least `c`. Then the global minimizers are the parameters that send the data to their principal projection, and for full-rank data they form one `GL_p`-orbit ([`isMinOn_linearAutoencoderLoss_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Minimizer.html#TauCeti.Neuromanifold.isMinOn_linearAutoencoderLoss_iff), [`isMinOn_linearAutoencoderLoss_iff_glSetoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Minimizer.html#TauCeti.Neuromanifold.isMinOn_linearAutoencoderLoss_iff_glSetoid)).
- **No spurious local extrema** — a parameter is a local minimum or a local maximum exactly when it is a global minimum, so every other critical point is a saddle ([`isLocalExtr_linearAutoencoderLoss_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/LocalExtr.html#TauCeti.Neuromanifold.isLocalExtr_linearAutoencoderLoss_iff)). This rests on [every local minimum being global](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/LocalMin.html#IsLocalMin.isMinOn_linearAutoencoderLoss) and on there being [no local maximum](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/LocalExtr.html#TauCeti.Neuromanifold.not_isLocalMax_linearAutoencoderLoss) when `p ≥ 1` and the data are nonzero.
- **Critical points and critical values** — at a critical point, the projection onto the column space of `B` commutes with `XXᴴ` and the network sends the data to their projection ([`exists_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.IsLinearAutoencoderCriticalPoint.exists_isStarProjection)). The critical values are [exactly the sums of the eigenvalues outside a set of at most `p` indices](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.image_linearAutoencoderLoss_setOf_isLinearAutoencoderCriticalPoint).
- **Identifiability modulo `GL_p`** — over any field, the fibre through `(A, B)` is a single orbit of `(A, B) ↦ (CA, BC⁻¹)` exactly when `BA` has rank `min(p, n)` ([`identifiableAt_glSetoid_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Fiber.html#TauCeti.Neuromanifold.identifiableAt_glSetoid_iff)). For `p ≥ 2`, permutations and rescalings of hidden neurons do not suffice ([`identifiableAt_hiddenSymmetrySetoid_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/HiddenSymmetry.html#TauCeti.Neuromanifold.identifiableAt_hiddenSymmetrySetoid_iff)).

### Notable definitions and infrastructure

- **The principal projection** ([`principalProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/PrincipalProjection.html#Matrix.principalProjection)) — the spectral projector onto the eigenvalues at least `c`, defined through the functional calculus, so that it does not depend on a choice of eigenbasis. Ky Fan's inequality is proved against it together with [its equality case](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/PrincipalProjection.html#IsStarProjection.mul_principalProjection_eq_of_re_trace_mul_le). That equality case is what gives uniqueness of the minimizers without the planned `fpca_optimal` route.
- **Davis–Kahan in matrix form** ([`Matrix.IsHermitian.leading_eigenvector_perturbation`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/LeadingEigenvector.html#Matrix.IsHermitian.leading_eigenvector_perturbation)) — the leading-eigenvector perturbation bound, stated for real symmetric matrices with an operator-norm hypothesis. Alongside it, [a criterion for exactly one eigenvalue to lie above a threshold](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/LeadingEigenvector.html#Matrix.IsHermitian.card_le_eigenvalues_eq_one) turns its output into the hypothesis of the minimizer theorem at `p = 1`.
- **The square loss and critical points** ([`linearAutoencoderLoss`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Loss.html#TauCeti.Neuromanifold.linearAutoencoderLoss), [`IsLinearAutoencoderCriticalPoint`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.IsLinearAutoencoderCriticalPoint)) — the loss in Frobenius, trace and along-a-line forms, with critical points equivalent to vanishing gradients. All of Layer 2 is phrased in these terms.

### Roadmap coverage

Layer 1 (1.1–1.4) is done. Layer 2 is done:
- 2.1: critical points, in both directions, with the exact set of critical values.
- 2.2: the least value, its attainment, the minimizers under a gap, the form `BA = P` for full-rank data, and the `GL_p`-orbit remark.
- 2.3: local minima are global, and there are no local maxima.

Layer 3 (3.1) is untouched as a milestone. A search of the tree index finds no `rankOne_minimizers_perturbation` or equivalent in the autoencoder modules. The supporting matrix lemmas are present:
- the matrix Davis–Kahan bound;
- uniqueness up to sign of the leading eigenvector;
- the threshold-counting lemmas.

## The frontier

- **Stability of the minimizers for one hidden unit (3.1)** — this is the only milestone left. Combine [`isMinOn_linearAutoencoderLoss_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Minimizer.html#TauCeti.Neuromanifold.isMinOn_linearAutoencoderLoss_iff) at `p = 1` with the matrix Davis–Kahan bound and the one-eigenvalue criterion. Two things remain to show: that the principal projection at the top eigenvalue is `θθᵀ` for the original and for the perturbed data, and that the perturbed unit vector `θ̂` obeys the stated bound. Nothing blocks it: both inputs are in the tree.
