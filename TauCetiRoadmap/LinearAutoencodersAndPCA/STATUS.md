<!--tauceti-status:v1 {"roadmap":"LinearAutoencodersAndPCA","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 Eckart–Young least value and minimizers under a gap (principalProjection, isMinOn_loss_iff); 2.3 no spurious local minima, no local maxima","state":"partial"},{"id":"Layer 3","remaining":"3.1 Davis–Kahan stability of the p = 1 minimizers; waits only on 2.2","state":"untouched"}],"readme_sha":"8ffebe3d24cbcfbae63239b1f8ff407aa8d2c27d72a64f52a8c5505764813e5b","roadmap":"LinearAutoencodersAndPCA","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: LinearAutoencodersAndPCA

This file documents the status of the LinearAutoencodersAndPCA roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the realized maps, the determinantal neurovariety, the fibre criterion for `GL_p` and the insufficiency of hidden-neuron symmetries are all proved. Layer 2 is partial: the critical points of the square loss are classified, but the Eckart–Young minimum, the minimizers and the absence of spurious local minima are not there. Layer 3 has not begun.

### Named results

- **Identifiability modulo `GL_p`** — over any field, the fibre through `(A, B)` is exactly its orbit under `(A, B) ↦ (CA, BC⁻¹)` if and only if `BA` has rank `min(p, n)` ([`identifiableAt_glSetoid_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Fiber.html#TauCeti.Neuromanifold.identifiableAt_glSetoid_iff)).
- **Hidden-neuron symmetries are not enough** — for `n ≥ 1`, at a parameter of maximal rank, permutations and rescalings of hidden neurons exhaust the fibre exactly when `p ≤ 1` ([`identifiableAt_hiddenSymmetrySetoid_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/HiddenSymmetry.html#TauCeti.Neuromanifold.identifiableAt_hiddenSymmetrySetoid_iff)). For `p ≥ 2` they fail at every parameter with a nonzero encoder ([`not_identifiableAt_hiddenSymmetrySetoid_of_two_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/HiddenSymmetry.html#TauCeti.Neuromanifold.not_identifiableAt_hiddenSymmetrySetoid_of_two_le)).
- **Critical points are projections commuting with the second-moment matrix** — at a critical point, the orthogonal projection `P` onto the column space of `B` commutes with `XXᴴ`, the network sends the data to `PX`, and the loss is `tr(XXᴴ) − tr(PXXᴴ)` ([`IsLinearAutoencoderCriticalPoint.exists_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.IsLinearAutoencoderCriticalPoint.exists_isStarProjection)). Conversely, every such projection of rank at most `p` is `BA` at a critical point ([`exists_isLinearAutoencoderCriticalPoint_of_isStarProjection`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.exists_isLinearAutoencoderCriticalPoint_of_isStarProjection)).
- **The neurovariety is the determinantal variety** — the image of `(A, B) ↦ BA` is the zero locus of the `(p + 1) × (p + 1)` minors, so it is Zariski closed ([`range_productCoefficients`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.range_productCoefficients)).
- **Realized maps** — a width-`p` autoencoder realizes exactly the linear maps of rank at most `p` ([`realizedFunctions_linearAutoencoder`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.realizedFunctions_linearAutoencoder)).

### Notable definitions and infrastructure

- **The square loss** ([`linearAutoencoderLoss`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Loss.html#TauCeti.Neuromanifold.linearAutoencoderLoss)) — the summed squared reconstruction error. It is identified with `‖X − BAX‖²` and with a trace, and its expansion along lines is computed. Together these are the quadratic-in-`t` calculations that 2.3's second-variation argument needs.
- **Critical points** ([`IsLinearAutoencoderCriticalPoint`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/CriticalPoint.html#TauCeti.Neuromanifold.IsLinearAutoencoderCriticalPoint)) — defined by vanishing directional derivatives. It is shown to be equivalent to the vanishing of both partial gradients and of the Fréchet derivative for the Frobenius norm, which is the form that 2.3's local-extremum arguments start from.
- **The `GL_p` symmetry** ([`glSetoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Fiber.html#TauCeti.Neuromanifold.glSetoid)) — its classes are the orbits, and they lie in the realization fibres. This is the relation in which 2.2's remark on minimizer orbits will be stated.

### Roadmap coverage

Layer 1 is done: 1.1 through 1.4 are all proved. Layer 2 is partial: 2.1 (critical points, both directions) is done. 2.2 (the least value `λ_{p+1} + ⋯ + λ_n`, `principalProjection`, the characterization of minimizers under a gap) and 2.3 (every local minimum is global, and there is no local maximum) have no declarations in the autoencoder modules. Layer 3 (3.1) is untouched.

## The frontier

- **The Eckart–Young minimum (2.2, lower bound and attainment)** — prove that the least loss is the sum of the eigenvalues of `XXᴴ` beyond index `p`. The planned route uses `fpca_optimal` from MathematicalStatisticsNonparametric, which a search of the tree index did not find. The README's alternative route has more support: Tau Ceti already has the [Eckart–Young–Mirsky theorem in the Frobenius norm](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.isLeast_rankApproximation_frobenius_sq) and the [singular-value Hoffman–Wielandt inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HoffmanWielandt/Singular.html#LinearMap.sum_sq_singularValues_sub_le_sq_frobenius_apply_sub). Combined with the critical-value formula from 2.1, these should give the bound.
- **Minimizers under a spectral gap (2.2, `isMinOn_loss_iff`)** — define `principalProjection` and show that, when exactly `p` eigenvalues are at least `c`, the minimizers are the pairs with `BAX = PX`. The uniqueness step needs either `fpca_optimal`'s gap clause or a direct Pythagoras argument.
- **No spurious local minima and no local maxima (2.3)** — needs 2.2's least value. The second-variation computations can build on the loss's expansion along lines, which is already in place.
- **Stability for one hidden unit (3.1)** — the Davis–Kahan input is available as [`IsSelfAdjoint.leading_eigenvector_perturbation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeadingEigenvector/Perturbation.html#IsSelfAdjoint.leading_eigenvector_perturbation). What remains is 2.2's `isMinOn_loss_iff`, which is the only blocker.
