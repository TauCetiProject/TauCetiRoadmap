<!--tauceti-status:v1 {"roadmap":"LinearAutoencodersAndPCA","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3, fibres are GL_p-orbits exactly at rank min(p, n); 1.4, hidden-neuron symmetries insufficient for p ≥ 2","state":"partial"},{"id":"Layer 2","remaining":"critical points (2.1), Eckart–Young minimum and minimizers (2.2), no spurious local minima (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"Davis–Kahan stability of the minimizers for one hidden unit (3.1)","state":"untouched"}],"readme_sha":"8ffebe3d24cbcfbae63239b1f8ff407aa8d2c27d72a64f52a8c5505764813e5b","roadmap":"LinearAutoencodersAndPCA","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: LinearAutoencodersAndPCA

This file documents the status of the LinearAutoencodersAndPCA roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is half done. Over any field, the realized maps and the coefficient image of the linear autoencoder are identified, and the coefficient image is shown to be the determinantal variety. The fibre results 1.3 and 1.4 are still open. Nothing has landed for the loss landscape (Layer 2) or the stability of the one-hidden-unit optimum (Layer 3).

### Named results

- **The neurovariety of the linear autoencoder is the determinantal variety** — the image of `(A, B) ↦ BA` is the zero locus of the `(p + 1) × (p + 1)` minors of the generic `n × n` matrix ([`range_productCoefficients`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.range_productCoefficients)). As a consequence it is Zariski closed ([`isAlgebraicImage_productCoefficients`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.isAlgebraicImage_productCoefficients)) and equals its neurovariety ([`neurovariety_productCoefficients`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.neurovariety_productCoefficients)).
- **Realized maps of a width-`p` autoencoder** — the network realizes exactly the linear maps `x ↦ Mx` with `M` of rank at most `p` ([`realizedFunctions_linearAutoencoder`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.realizedFunctions_linearAutoencoder)), and it realizes every linear map once `p ≥ n` ([`realizedFunctions_linearAutoencoder_of_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.realizedFunctions_linearAutoencoder_of_le)).
- **Determinantal varieties as rank loci** — a matrix lies in the zero locus of the ideal of `t`-minors of the generic matrix exactly when its rank is less than the size of `t` ([`Matrix.uncurry_mem_zeroLocus_determinantalIdeal_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Closed.html#Matrix.uncurry_mem_zeroLocus_determinantalIdeal_iff)). This is a general matrix fact, independent of networks.

### Notable definitions and infrastructure

- **The linear autoencoder** ([`linearAutoencoder`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.linearAutoencoder)) — defined as the composite of two bias-free dense layers. Because of this, the neuromanifold library's notions of realized functions, fibres and identifiability apply to it directly. The Layer 2 loss will be defined on top of it.
- **The coefficient map** ([`productCoefficients`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Basic.html#TauCeti.Neuromanifold.productCoefficients)) — sends a parameter `(A, B)` to the entries of `BA`. It is the map whose image is studied algebraically.

### Roadmap coverage

Layer 1 is partial: 1.1 (realized maps) and 1.2 (the determinantal variety) are done, and 1.3 (fibres as `GL_p`-orbits exactly at rank `min(p, n)`) and 1.4 (hidden-neuron symmetries are insufficient for `p ≥ 2`) are untouched. Layers 2 and 3 are untouched: no critical-point classification, Eckart–Young minimum, minimizer characterization, absence of spurious local minima or Davis–Kahan stability statement has landed.

## The frontier

- **Fibres and `GL_p` (1.3)** — define the `GL_p` action `(A, B) ↦ (CA, BC⁻¹)` and prove that identifiability modulo it holds exactly when `rank(BA) = min(p, n)`. The case `p ≤ n` should follow from the existing uniqueness of exact-rank factorizations. The case `p > n` needs a direct-sum argument, and the case of smaller rank needs an explicit second orbit.
- **Hidden-neuron symmetries are not enough (1.4)** — for `n ≥ 1` at maximal rank, show that permutations and rescalings give identifiability exactly when `p ≤ 1`. This depends on 1.3 and on reading the network as a linear multilayer perceptron.
- **Critical points of the square loss (2.1)** — define the loss and the notion of a critical point. Then show that critical points correspond to orthogonal projections commuting with `Σ`, in both directions. This is the entry point to Layer 2 and depends only on the network definition.
- **Global minimum and minimizers (2.2)** — prove that the least loss is the Eckart–Young value `λ_{p+1} + ⋯ + λ_n`, and that under a spectral gap the minimizers are characterized by `BAX = PX`. The planned route rests on the principal-subspace optimality theorem of MathematicalStatisticsNonparametric 8.3. Whether that theorem is available is not established here.
- **No spurious local minima (2.3) and stability (3.1)** — these come after 2.1 and 2.2. 3.1 also needs the leading-eigenvector perturbation bound of MathematicalStatisticsHighDimensional 8.1.
